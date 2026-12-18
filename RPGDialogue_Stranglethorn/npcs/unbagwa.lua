-- Witch Doctor Unbagwa: a jungle troll in the Spirit Den in Mistvale Valley, who calls up Mokk the Savage for a gorilla fang. Voice: bibles/unbagwa.md
local P = RPGDialogueAPI:Pack("rpgd.stranglethorn")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "unbagwa", id = TODO_NPC("Witch Doctor Unbagwa"), name = "Witch Doctor Unbagwa",
  bible = "bibles/unbagwa.md", role = "questgiver", tier = "quest",
  communities = { "stranglethorn" }, temper = { "excitable", "playful" }, values = { "curious", "self-preserving" },
  notices = { "class", "pet" },

  impression = {
    first = "I like him, though I would not stand too near his cave.",
    third = "{name} met Witch Doctor Unbagwa, a jungle troll who speaks with the gorilla spirits in Mistvale Valley.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back, mon! De spirits be happy, and Unbagwa be happy too!" },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. De spirits be grumbling, and Unbagwa be grumbling too." },
    { id = "g_default", text = "Witch Doctor Unbagwa see you coming a long way off, mon, because the spirits whisper when strangers walk in Mistvale." },
    { id = "g_back", when = { ["not"] = { questDone = TODO_QUEST("Stranglethorn Fever") }, metBefore = true }, text = "You come back, mon! You got a fang for Unbagwa this time, or you just visitin'?" },
    { id = "g_away", when = { away = 14 }, text = "You been gone {away}, mon, and the gorillas been loud the whole time. They miss you, maybe, or they just hungry." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "The spirits say somebody be happy with you, mon. Unbagwa happy too, so that be two." },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "Ah, you talk to spirits too, I can tell. Then you know they don't always say what you want, eh?" },
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Your {pet} smell the apes, mon, look at it. Keep it close when Unbagwa start calling, because the big ones don't like company." },
  },

  start = "hello",
  nodes = {
    w8_sp = {
      lines = { { id = "w8_sp_a", text = "Plenty, mon, plenty! The river spirit be grumpy, the tree spirits be gossips, and there be one old panther spirit up the hill who never say nothing, just watch Unbagwa with one yellow eye." } },
      choices = {
        { text = "What does the panther spirit want?", next = "w8_sp2" },
        { text = "Gossiping trees? You're having me on.", next = "BACK", reply = "Unbagwa never have you on, mon. De trees talk all day, and de old panther spirit up de hill be talkin' loudest of all." },
        { text = "The loa speak through many beasts, cousin.", next = "w8_sp2_g", when = { race = "Troll" } },
        { text = "I have another question for you, Unbagwa.", next = "BACK" },
      },
    },
    w8_sp2 = {
      lines = {
        { id = "w8_sp2_a", text = "Unbagwa think it want the Gurubashi to stop making its cousins into monsters in that big city, mon. The priests of Zul'Gurub twist the panther loa, and the old spirit up the hill be very, very angry about it, and Unbagwa don't blame it." },
      },
      choices = {
        { text = "Maybe I'll go and see Zul'Gurub one day.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w8_sp2_g = {
      lines = {
        { id = "w8_sp2_tr", when = { race = "Troll" }, text = "They do, cousin, they do, and you know it in your bones like Unbagwa. That old panther spirit be angry at the Gurubashi priests for twisting its loa in Zul'Gurub, so if you go there, maybe you bring it some peace." },
      },
      choices = {
        { text = "Maybe I'll go and see Zul'Gurub one day.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Witch Doctor Unbagwa, that be me, and this be the Spirit Den, where Unbagwa talk to the spirits of the jungle. The gorilla spirits be the loudest, and the most fun." },
        { id = "h_fever", tags = { "news" }, when = { questActive = TODO_QUEST("Stranglethorn Fever") },
          text = "Unbagwa know what Mokk the Savage like, yes, yes! You bring Unbagwa a gorilla fang, and Unbagwa make him come, but you got to protect Unbagwa from the other gorilla-beasts that come first." },
        { id = "h_fever_done", tags = { "news" }, when = { questDone = TODO_QUEST("Stranglethorn Fever") },
          text = "You got Mokk's heart, and that goblin in Booty Bay be cured, I hear. Unbagwa still got all his arms, too, so it be a good day for everybody but Mokk." },
        { id = "h_troll", when = { race = "Troll" },
          text = "A Darkspear! You come a long way from the Echo Isles, cousin, and you come to see old Unbagwa. Sit, sit, the spirits like a troll's company." },
      },
      again = {
        { id = "h_again", text = "De spirits be listening, mon, and so be Unbagwa." },
        { id = "h_again2", text = "Unbagwa don't mind more questions, mon, he got plenty of answers." },
      },
      choices = {
        { text = "Who's the biggest gorilla in these parts?", next = "mokk" },
        { text = "How do you call the gorillas?", next = "calling" },
        { text = "Doesn't it get lonely out here?", next = "alone" },
        { text = "Do the apes ever hurt you?", next = "danger" },
        { text = "The spirits must tell you many things, Unbagwa.", next = "xshaman", when = { class = { "SHAMAN", "PRIEST" }, race = { "Troll", "Orc", "Tauren" } } },
        { text = "Let my beast stand guard.", next = "xhunter", when = { class = "HUNTER" } },
        { text = "Do any other spirits live in Mistvale besides gorillas?", next = "w8_sp" },
        { text = "I'll be back, witch doctor.", next = "END" },
      },
    },

    mokk = {
      lines = {
        { id = "mo_default", text = "Mokk the Savage, de biggest, angriest gorilla in Mistvale, with a heart dat cure the fever, so the old stories say. The goblins in Booty Bay want his heart, and Mokk want to keep it, and Unbagwa just want to watch." },
      },
      choices = {
        { text = "Does the cure really work?", next = "mokk_cure" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    mokk_cure = {
      lines = {
        { id = "mc_default", text = "It work for the fever, mon, Unbagwa seen it, though it taste so bad most people wish they died instead. The strong heart make the sick blood strong, that be how the spirits say it." },
      },
      choices = {
        { text = "Killing a beast for its heart seems cruel.", next = "mokk_cruel" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mokk_cruel = {
      lines = {
        { id = "mr_default", text = "Maybe, but Mokk kill plenty himself, and de jungle always eat somethin' to feed somethin' else. Unbagwa don't judge, Unbagwa just call." },
      },
      choices = {
        { text = "The jungle's way is the right way.", next = "BACK", reply = "You hear the jungle talking, mon, Unbagwa can tell. Everything here eat and get eaten in the end, and the smart ones just pick when.", fx = { align = { order = 1 } } },
        { text = "We don't have to live by the jungle's rules.", next = "BACK", reply = "Maybe you don't, mon, but the jungle not asking your permission. Unbagwa hope you keep that soft heart when a raptor be chewing on your boot.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    calling = {
      lines = {
        { id = "cl_default", text = "You give Unbagwa a gorilla fang, and the fang remember the gorilla, and the spirits carry the call to every ape in the valley. They come in order, mon: first a big silverback, then Konda, then Mokk himself." },
      },
      choices = {
        { text = "So I'll have to fight all of them.", next = "calling_fight" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    calling_fight = {
      lines = {
        { id = "cf_default", text = "You fight dem, or they fight Unbagwa, and Unbagwa not good at fightin' gorillas. If they get past you, they knock Unbagwa down, and you got to wait for Unbagwa to get back up before tryin' again." },
      },
      choices = {
        { text = "I'll keep them off you.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    alone = {
      lines = {
        { id = "al_default", text = "Lonely? No, mon. De spirits be loud here and de people be quiet, and dat be de best way round. De Skullsplitters and de Bloodscalps don't come in de valley. De apes don't like dem neither." },
      },
      choices = {
        { text = "The other tribes don't bother you?", next = "alone_tribes" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    alone_tribes = {
      lines = {
        { id = "at_default", text = "They think Unbagwa be crazy, mon, and that be the best protection a troll can have. Nobody want to bother the crazy witch doctor with the gorilla friends." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },

    danger = {
      lines = {
        { id = "da_default", text = "All the time, mon! But the apes always come when Unbagwa call, and they always be angry about it, and Unbagwa always get back up eventually. The spirits look after their friends, sort of." },
      },
      choices = {
        { text = "That's a strange kind of friendship.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    xshaman = {
      big = true,
      lines = {
        { id = "xs_default", text = "They tell Unbagwa the jungle be getting restless, mon, with the old Gurubashi ruins whispering and the tribes fighting like hungry dogs over the bones. The gorillas don't care, but the trolls should." },
      },
      choices = {
        { text = "Then the trolls should face it together.", next = "BACK", reply = "Dat be the wise word, mon, and the spirits nod along. Trouble is the tribes too proud to hear it, so maybe the loa got to shout louder.", fx = { align = { honor = 1 } } },
        { text = "Let the tribes rot. Only the strong matter.", next = "BACK", reply = "Hah, you sound like the Gurubashi before they fall, mon, and look where all that strength get them. Unbagwa keep his own head down and his spirits close.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhunter = {
      big = true,
      lines = {
        { id = "xh_default", text = "Good, mon, a beast to fight beasts, Unbagwa like that! Just don't let it eat the fang before Unbagwa use it, because that happen once and Unbagwa still not forgiven that wolf." },
      },
      choices = {
        { text = "My beast fights fair. Let the apes come.", next = "BACK", reply = "Fair, mon, fair, Unbagwa like a beast with manners. Just remember Mokk don't fight fair, so keep it watching the trees.", fx = { align = { light = 1 } } },
        { text = "My beast will tear them apart. Mercy's wasted here.", next = "BACK", reply = "Ooh, you got a hungry one, mon! Good, good, because the apes got no mercy neither, and Unbagwa want that fang more than he want a nice fight.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You be a good friend, mon, and de spirits like you. Dat be rare." },
    },
    grievance = {
      { id = "dp_gv", text = "You be rude, mon, and de spirits not like rude." },
    },
    background = { { id = "tp_ba", text = "Unbagwa be a witch doctor of the jungle, and a friend of the gorilla spirits, and a little bit crazy, they say." } },
    advice = { { id = "tp_ad", text = "Never run from a silverback, mon. Walk slow, and look sorry." } },
    zul_gurub = { { id = "tp_zul_gurub", text = "The trolls of Zul'Gurub be no friends of the gorillas, mon, they hunt them for their blood magic. Unbagwa keep the gorillas safe from them, as best he can." } },
    the_elements = { { id = "tp_the_elements", text = "The spirits of the jungle be strong, mon, and Unbagwa hear them in the trees and in the rain. The gorilla spirits be the loudest, and the friendliest." } },
    booty_bay = { { id = "tp_booty_bay", text = "Unbagwa went to Booty Bay once, and de goblins tried to buy a gorilla from him. Unbagwa not go back, mon." } },
    darkspear = { { id = "tp_darkspear", text = "The Darkspear be good trolls, mon, and they treat the jungle with respect. Unbagwa like them better than the Gurubashi." } },
    _none = { { id = "tp_none", text = "The spirits don't tell Unbagwa about that, so Unbagwa don't know." } },
  },
}
