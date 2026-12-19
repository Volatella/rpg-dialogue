-- The Atal'ai Exile: a jungle troll priest cast out for doubting Jammal'an's prophecy, sheltering with the Witherbark.
-- Voice: bibles/exile.md
local P = RPGDialogueAPI:Pack("rpgd.hinterlands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "hl_exile", id = TODO_NPC("Atal'ai Exile"), name = "Atal'ai Exile",
  bible = "bibles/exile.md", role = "priest", tier = "quest",
  communities = { "shadra_alor" }, temper = { "calm", "bitter" }, values = { "wise", "careful", "devout" },
  notices = { "class", "race" },

  impression = {
    first = "He has the cold anger of someone who was right too early.",
    third = "{name} met the Atal'ai Exile, a troll priest banished from the Sunken Temple for doubting Jammal'an the Prophet.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and the loa smile, for once. Sit, and I will tell you what they whisper." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The loa do not favour you today, and neither do I." },
    { id = "g_default", text = "You are brave to come here, or foolish, and in Shadra'Alor the loa do not trouble to tell the two apart." },
    { id = "g_back", when = { metBefore = true }, text = "You return, and the Witherbark have not killed you yet; the loa must find you amusing. Speak quickly, before they reconsider." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, and I am still here, still an exile. Time passes differently for those with nowhere to go, and the spirits of my fathers do not visit an outcast's fire." },
    { id = "g_head", when = { questActive = TODO_QUEST("Jammal'an the Prophet") }, text = "Once Jammal'an has been removed, I stand a chance of returning to my people. Remember that inside the temple, and let the loa guide your blade." },
  },

  notice = {
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "You are a priest, so you know what it is to serve something you cannot see, and to wonder some nights whether it is listening." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear, so far from the islands. Your people also know what it is to be driven from home by those who should have been kin." },
  },

  start = "hello",
  nodes = {
    q4_shadra = {
      lines = {
        { id = "q4_shadra_l", text = "Shadra the spider loa is the Witherbark's mother of venom, and her altar is older than their quarrel with the Wildhammer. She tolerates me the way a spider tolerates a fly that has not yet touched the web, which is to say, for now." },
      },
      choices = {
        { text = "What do the Witherbark ask of her?", next = "q4_shadra2" },
        { text = "I saw the webs on the stairs. They looked fresh.", next = "BACK", reply = "They are fresh, for the Witherbark feed her more than poison now. Priests from Zul'Gurub whisper that Shadra should bow to the Soulflayer, and a loa who bows to Hakkar is eaten by him." },
        { text = "Spiders I can do without. Let me ask another thing.", next = "BACK" },
      },
    },
    q4_shadra2 = {
      lines = {
        { id = "q4_shadra2_l", text = "Poison for their arrows and quiet for their hunts, and lately something more, because priests from Zul'Gurub whisper that Shadra should bow to the Soulflayer. I tell the witch doctors that a loa who bows to Hakkar is eaten by him, and they do not thank me for it." },
      },
      choices = {
        { text = "Keep warning them. Even the Witherbark deserve the truth.", next = "BACK", reply = "Warn them I will, and they will keep scowling, and one day perhaps one of them will listen before the blood priests come.", fx = { align = { light = 1 } } },
        { text = "Let them be eaten, then. They chose their god.", next = "BACK", reply = "You speak as Jammal'an did of those who doubted him. I hope you never learn how quickly a choice like that comes back for you.", fx = { align = { light = -1 } } },
        { text = "Hakkar again. I've heard enough of him for now.", next = "BACK" },
      },
    },
    q4_dragons = {
      lines = {
        { id = "q4_dragons_l", text = "The green dragons who drowned it never truly left, stranger. They sleep in the flooded halls to keep watch over the Atal'ai, and my people whisper that their sleep has gone sour, and that something worse than dreams now rises out of the water." },
      },
      choices = {
        { text = "Sour how? I didn't know dragons dreamed aloud.", next = "q4_dragons2" },
        { text = "I'll leave the dragons to their sleep.", next = "BACK" },
      },
    },
    q4_dragons2 = {
      lines = {
        { id = "q4_dragons2_l", text = "I do not know, and I am a priest who knows a great deal about bad gods, so that frightens me more than Jammal'an ever did. Will you go down there yourself, before the end?" },
        { id = "q4_dragons2_tr", when = { race = "Troll" }, text = "I do not know, cousin, and the loa go quiet when I ask, which frightens me more than Jammal'an ever did. Will you go down there yourself, before the end?" },
      },
      choices = {
        { text = "I'll go, and I'll remember your warning.", next = "BACK", reply = "Then remember this too: strike the sleeper only if you know who is dreaming through it.", fx = { affinity = 1 } },
        { text = "I'm strong enough to go in now.", next = "BACK", when = { minLevel = 50 }, reply = "You may be. Strength is not what the temple tests, but it is a good thing to bring along.", fx = { affinity = 1 } },
        { text = "Not if I can help it.", next = "BACK", reply = "A sensible answer, and a rare one. I wish more of my people had given it." },
      },
    },
    w2_temple = {
      lines = {
        { id = "w2_temple_l", text = "We kept the flames of the Temple of Atal'Hakkar and we read the old texts, the ones written before the Gurubashi broke apart. I was a reader, and the spirits of my fathers spoke to me through those pages. I knew them better than Jammal'an, and that was my crime." },
      },
      choices = {
        { text = "What did the texts say that he didn't want heard?", next = "w2_temple2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w2_temple2 = {
      lines = {
        { id = "w2_temple2_l", text = "That Hakkar devoured those who served him as readily as those who opposed him. The old Gurubashi learned this, and they cast him out with blood. Jammal'an tore those pages from the scrolls and called the rest a prophecy, and the loa wept to see it." },
        { id = "w2_temple2_l1", when = { race = "Troll" }, text = "That Hakkar devoured his servants as readily as his foes. The old Gurubashi, the empire your own tribe once served, cast him out with blood, troll, and Jammal'an tore those pages from the scrolls so no one would remember. The loa remember, whatever the scrolls say." },
      },
      choices = {
        { text = "Then you were right to speak against him.", next = "BACK", reply = "Right, yes. It is a poor comfort among the Witherbark, but it is the only one I have, and the loa have not offered me another.", fx = { align = { light = 1 } } },
        { text = "A god's power is worth the risk of being eaten.", next = "BACK", reply = "So Jammal'an said, and Jammal'an is dead, and the spirits be judging him now. I will not argue with a fool twice.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I was a priest of the Atal'ai, the great tribe of the Swamp of Sorrows, until Jammal'an named me an infidel for doubting his prophecy of Hakkar's return and drove me from the temple. Now I live here with the Witherbark, who do not take kindly to strangers, or to me." },
        { id = "h_bundle", tags = { "news" }, when = { questActive = TODO_QUEST("The Atal'ai Exile") },
          text = "You bring me the summoning artifacts of the Atal'ai? So Jammal'an is leading the disciples of the Chamber of Blood toward their chosen fate, and I wonder whether Hakkar has returned to the temple." },
        { id = "h_bundle_done", when = { questActive = TODO_QUEST("Return to Fel'Zerul") },
          text = "Those artifacts are harmless, and you may tell Fel'Zerul in Stonard so. But if Jammal'an has found the proper fetish enchantment for the ritual, the whole world lies in great peril." },
        { id = "h_head_done", tags = { "news" }, when = { questDone = TODO_QUEST("Jammal'an the Prophet") },
          text = "Jammal'an's reckless trust in false visions led my people to their doom, and now he has joined them. I thought revenge would taste of more than ashes." },
        { id = "h_sunken", tags = { "news" }, when = { cleared = "The Temple of Atal'Hakkar" },
          text = "You have been inside the temple, I can see it in your eyes. Tell me nothing of who you found there; I will not sleep if you do." },
        { id = "h_troll", when = { race = "Troll" },
          text = "A troll who walks with the Horde. My people would call you lost, and perhaps I would have, once, but now I am the lost one." },
      },
      again = {
        { id = "h_again", text = "Quickly. The Witherbark are watching us, and their witch doctors are watching hardest, with one eye on the spirits." },
        { id = "h_again2", text = "An exile has much time and little else, and neither the Witherbark nor the loa ask me anything now." },
      },
      choices = {
        { text = "Why were you exiled?", next = "exile" },
        { text = "What is Jammal'an's prophecy?", next = "prophecy" },
        { text = "Who is Hakkar?", next = "hakkar" },
        { text = "Living among the Witherbark can't be easy.", next = "witherbark" },
        { text = "I'd guess the loa still answer you.", next = "loa", when = { race = "Troll" } },
        { text = "What did a priest of the Atal'ai do, day to day?", next = "w2_temple" },
        { text = "This is Shadra's temple, not Hakkar's. Does she tolerate you?", next = "q4_shadra" },
        { text = "What guards the drowned temple now?", next = "q4_dragons" },
        { text = "I'll leave you in peace.", next = "END" },
      },
    },

    exile = {
      lines = {
        { id = "ex_default", text = "I urged caution. I asked what would happen if the prophecy were nothing but manipulation, a trap laid by something that wanted to be summoned, and for that one question the priests named me an infidel before the loa." },
      },
      choices = {
        { text = "Did anyone else share your doubts?", next = "exile_others" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    exile_others = {
      lines = {
        { id = "eo_default", text = "Some, in whispers, and they whispered more quietly once they saw what was done to me. Fear be a strong mortar, stranger, and Jammal'an builds his temple with it." },
      },
      choices = {
        { text = "Do you want to go home?", next = "exile_home" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    exile_home = {
      big = true,
      lines = {
        { id = "eh_default", text = "If Jammal'an were gone, I might stand a chance of returning, and of freeing my people from Hakkar's grip. If not, then I have made my peace with being Atal'ai no longer, though the peace is thin and the spirits of my fathers do not share it." },
      },
      choices = {
        { text = "Then let me end Jammal'an. Vengeance is owed.", next = "BACK", reply = "You would do this for a stranger, for an exile? Then the loa have not forgotten me entirely, and I will pray they guide your blade.", fx = { align = { light = -1 } } },
        { text = "Go back and reason with them. Blood won't free them.", next = "BACK", reply = "Reason with them? They would feed me to the Soulflayer before I finished my first word. You do not know the Atal'ai, stranger, nor the god they sing to.", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    prophecy = {
      lines = {
        { id = "pr_default", text = "It foretells that the summoning of Hakkar the Soulflayer will grant the Atal'ai immortality, and return the glory of the old empire. Jammal'an believes it utterly, and a man who believes utterly cannot be warned, not by his priests and not by the loa." },
      },
      choices = {
        { text = "You don't believe the prophecy?", next = "prophecy_why" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    prophecy_why = {
      lines = {
        { id = "pw_default", text = "Gods who demand blood rarely pay what they promise, and Hakkar has demanded a great deal of blood. My ancestors learned that once already. It cost them their place in the empire and the favour of the older loa." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    hakkar = {
      big = true,
      lines = {
        { id = "ha_default", text = "The Soulflayer, the blood god, whom the Atal'ai worshipped long ago until his hunger nearly devoured them. The other tribes drove them out for it, and when they raised a temple in the swamp to call him back, the green dragons drowned it, and still they pray to him, deaf to every other spirit." },
      },
      choices = {
        { text = "Some gods ought to stay drowned.", next = "BACK", reply = "Yes, drowned and forgotten, as the other tribes and the loa wished. I said as much at the temple steps, and the scar on my back is what the priests gave me for it.", fx = { align = { order = 1 } } },
        { text = "Power is power. Perhaps they'll master him.", next = "BACK", reply = "Master him? No one masters Hakkar, stranger; he masters you, and then he eats you, soul and all. Do not wish for it.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    witherbark = {
      lines = {
        { id = "wi_default", text = "As a guest they do not want and will not kill, because a priest be a priest, even an outcast one. I tend their sick and speak to their spirits, and they let me sleep at the edge of their fires." },
      },
      choices = {
        { text = "They must be dangerous to you.", next = "witherbark_danger" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    witherbark_danger = {
      lines = {
        { id = "wd_default", text = "To me, less than to you. They hate the Wildhammer for taking their lands and the Revantusk for leaving the old ways, and a stranger is easier to hate than either, for no loa speaks for a stranger." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    loa = {
      lines = {
        { id = "lo_default", text = "Some do, quietly, as if they too fear Jammal'an's ears. The loa remember older bargains than Hakkar's, and I pray to them now and hope they will forgive me the god I served." },
      },
      choices = {
        { text = "The loa forgive those who turn back.", next = "BACK", fx = { affinity = 2 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You listen, and you doubt, and that is a wisdom the loa reward. Jammal'an never understood that." },
    },
    grievance = {
      { id = "dp_gv", text = "You have shown me contempt, and I am already an exile. Do not make me an enemy as well, stranger, for even an outcast keeps a few curses." },
    },
    knows = { { id = "tp_knows", text = "I know the Atal'ai, their temple and their god, more than I would wish to, for I sang his hymns with blood on my hands. Ask, stranger." } },
    background = { { id = "tp_bg", text = "A priest of the Atal'ai, once. Now only an exile, and neither the Witherbark nor the spirits let me forget it." } },
    advice = { { id = "tp_ad", text = "If you enter the temple, do not listen to the singing. Some of it is meant for you, and the Soulflayer is patient." } },
    sunken_temple = { { id = "tp_sunken_temple", text = "The green dragons drowned the Atal'ai temple, and still they worship their god in the swamp. Jammal'an leads them now, and he be mad, and I said so, and that is why I am here." } },
    zul_gurub = { { id = "tp_zul_gurub", text = "The Gurubashi have woken Hakkar in Zul'Gurub, and his priests are spreading his blood through every tribe that will listen. The Witherbark are listening, and I am trying to make them stop before their own loa turn away from them." } },
    darkspear = { { id = "tp_darkspear", text = "The Darkspear are traitors, the Atal'ai say, for siding with the orcs. I think they be the only trolls with any sense left in them." } },
    _none = { { id = "tp_none", text = "How would an exile know such a thing? Ask someone with a home, and loa who still answer." } },
  },
}
