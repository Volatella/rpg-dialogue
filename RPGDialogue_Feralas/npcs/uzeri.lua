-- Witch Doctor Uzer'i, Camp Mojache's muisek-binder (0.72.0). Voice: bibles/uzeri.md
-- Darkspear witch doctor; bottles the spirits of beasts for Horde weapons, and enjoys it.
local P = RPGDialogueAPI:Pack("rpgd.feralas")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "uzeri", id = TODO_NPC("Witch Doctor Uzer'i"), name = "Witch Doctor Uzer'i",
  bible = "bibles/uzeri.md", role = "questgiver", tier = "quest",
  communities = { "mojache" }, temper = { "sly", "eager" }, values = { "cunning", "ambitious" },
  notices = { "class", "pet" },
  impression = {
    first = "He once paid for herbs with a dwarf's shrunken head.",
    third = "{name} met Witch Doctor Uzer'i, the Darkspear witch doctor at Camp Mojache who binds the muisek of beasts.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ey, you come back to da witch doctor! Da jars be happy, mon, and so be I, so come in and sit." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it be you again. Mind da jars, mon, and don't touch nothin', because some of dem bite." },
    { id = "g_default", text = "Ah, you come to see da witch doctor. Mind da jars, mon, some of dem are still awake, and one of dem owe me money." },
    { id = "g_vessel", when = { questActive = TODO_QUEST("Testing the Vessel") }, text = "Shrink dem before da spirit run off, mon, or you be catchin' nothin' but a grudge." },
    { id = "g_done", when = { questDone = TODO_QUEST("Weapons of Spirit") }, text = "How dat weapon sit in your hand, mon? It remember every beast you caught for it." },
    { id = "g_away", when = { away = 14 }, text = "You been gone {away}, and da muisek in my jars been restless da whole time. Maybe dey missed you." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Da camp says you been useful, and Uzer'i has a use for useful people." },
    { id = "g_word_deceived", when = { word = "deceived" }, text = "The camp says you told somebody a story that wasn't true. Careful, mon; da spirits hear lies too, and they hold grudges." },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "Ah, a shaman. You talk to spirits nice, and I put dem in jars, so we not gonna agree on everything." },
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Dat {pet} got a strong muisek, I can feel it from here. Don't worry, mon, I'm only lookin'." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Uzer'i, witch doctor of da Darkspear. Da night elves been usin' da power in dis land's creatures for a long, long time, and now it be da Horde's turn." },
        { id = "h_before", when = { questBefore = TODO_QUEST("A Strange Request") },
          text = "Neeru Fireblade in Orgrimmar got a concoction I need, and I promised him somethin' for it. Take him dis, mon, and don't open da sack on da way." },
        { id = "h_return", when = { questDone = TODO_QUEST("A Strange Request"), questBefore = TODO_QUEST("Testing the Vessel") },
          text = "Da herbs are just what I needed, and da vessel is ready. Now we see if it work, and if you do." },
        { id = "h_vessel", tags = { "news" }, when = { questActive = TODO_QUEST("Testing the Vessel") },
          text = "Da wildkin in the Hinterlands, mon, the owlbeasts that once belonged to the elves' moon goddess. Kill them, then shrink dem with the vessel before the muisek escape." },
        { id = "h_hippo", tags = { "news" }, when = { questActive = TODO_QUEST("Hippogryph Muisek") },
          text = "Hippogryphs been loyal to da elves for a long time, and dere spirits are steady. Dat steadiness is what I want in a weapon." },
        { id = "h_mats", when = { questActive = TODO_QUEST("Natural Materials") },
          text = "Logs from da treants, minerals from da giants and dragons, sinew and metal bits from all of dem. You do it alongside da other work, mon, no need to make two trips." },
        { id = "h_weapons", tags = { "news" }, when = { questRecent = { TODO_QUEST("Weapons of Spirit"), days = 3 } },
          text = "Da muisek are sealed in now, forever. Use dat power well, because dey not gonna forgive you if you waste it." },
        { id = "h_troll", when = { race = "Troll" },
          text = "Ah, one of da Darkspear! Den you know da old ways got teeth, and I be sharpenin' dem." },
      },
      again = {
        { id = "h_again", text = "Da jars can wait, mon." },
        { id = "h_again2", text = "Uzer'i likes da curious ones, mon." },
      },
      choices = {
        { text = "What power do you draw from the creatures?", next = "muisek" },
        { text = "What was in the sack you sent Neeru?", next = "head", when = { questDone = TODO_QUEST("A Strange Request") } },
        { text = "Does the Horde truly need that power?", next = "why" },
        { text = "How do you get on with the tauren here?", next = "tauren" },
        { text = "Binding spirits in jars is cruel, Uzer'i.", next = "shaman", when = { class = { "SHAMAN", "DRUID" } } },
        { text = "Is my companion's spirit safe from you?", next = "hunter", when = { class = "HUNTER" } },
        { text = "What work do you have?", next = "BUSINESS" },
        { text = "Which of your jars has the best story, Uzer'i?", next = "w7_jar" },
        { text = "Later, witch doctor.", next = "END" },
      },
    },
    w7_jar = {
      lines = {
        { id = "w7_jar_l1", text = "Dat one on de end, mon, de green one with de crack. A goblin trader's pet monkey, who stole my lunch and my purse in de same afternoon, and den got himself eaten by a cat before I could get it back." },
      },
      choices = {
        { text = "So you caught the monkey's spirit?", next = "w7_jar2" },
        { text = "That seems petty.", next = "w7_jar3" },
        { text = "I'd like to talk about something else, witch doctor.", next = "BACK" },
      },
    },
    w7_jar2 = {
      lines = {
        { id = "w7_jar2_l1", text = "Ya, mon, and he still be owin' me. Every night he rattles de jar and tries to steal from de other spirits, and I laugh, because now he be learnin' what it feels like to be robbed by somebody smarter." },
        { id = "w7_jar2_l2", when = { race = "Troll" }, text = "Ya, and you know how dis goes, Darkspear. A spirit dat owes you be a spirit you keep, until de debt be paid. He rattles de jar at night, and I tell him one more year, mon, one more year." },
      },
      choices = {
        { text = "Fair enough, I suppose.", next = "BACK", reply = "Fair be what de loa decide. Uzer'i only collects." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w7_jar3 = {
      lines = {
        { id = "w7_jar3_l1", text = "Petty? Mon, it was a good lunch. Uzer'i don't forgive easy, and dat monkey don't get let off easy neither." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    muisek = {
      lines = { { id = "m_default", text = "Da muisek is da spirit of a creature, mon, its strength and its anger together. When a beast die violent, da muisek may run off and take a bigger shape, and come back lookin' for whoever killed it." } },
      choices = {
        { text = "So you shrink the body first.", next = "muisek_shrink" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    muisek_shrink = {
      lines = { { id = "ms_default", text = "Dat's da trick! Shrink da creature into da vessel before its spirit get loose, and den it's ours to use as we please. No vengeance, no ghosts, just power in a jar." } },
      choices = {
        { text = "And then into a weapon?", next = "muisek_weapon" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    muisek_weapon = {
      lines = { { id = "mw_default", text = "Into a weapon, yes, with da right logs and stones and sinew to hold it. A blade with a hippogryph's loyalty, or a staff with a mountain giant's patience, dat's worth a few trips into da hills." } },
      choices = { { text = "Let me ask you about something else, Uzer'i.", next = "BACK" } },
    },
    head = {
      lines = { { id = "hd_default", text = "A head, mon, from some poor dwarf I came across in da forest. He was lost, and now he's found, and Neeru was very pleased with him." } },
      choices = {
        { text = "That's ghoulish, even for a witch doctor.", next = "head_stance" },
        { text = "What was a dwarf doing in Feralas?", next = "head_stance" },
      },
    },
    head_stance = {
      big = true,
      lines = { { id = "hs_default", text = "Ghoulish, maybe, but he was explorin', diggin', or stealin' from da old elf ruins, who knows? Dat forest is full of people who don't belong in it, and da forest takes care of some of dem, and I take care of da rest." } },
      choices = {
        { text = "Intruders get what they deserve out there.", next = "BACK", reply = "Ya, dat's da forest's law, mon, and Uzer'i only helps it along when it needs a little push.", fx = { align = { light = -1 } } },
        { text = "A lost traveller deserved better than that.", next = "BACK", reply = "Maybe so, mon, but dis one wasn't lost, he was lookin' for somethin' that wasn't his, and da forest knew it.", fx = { align = { light = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    why = {
      big = true,
      lines = { { id = "w_default", text = "Politeness don't win Kalimdor, mon. Da elves got their moon and their dragons and their ancient trees, and dey been drawin' on dis land since before da Horde had a name." } },
      choices = {
        { text = "The Horde should take whatever strength it can.", next = "BACK", reply = "Now you talkin' like a true child of da Horde, mon, and da loa will smile on you for it.", fx = { align = { order = -1 } } },
        { text = "Some powers are better left alone.", next = "BACK", reply = "Maybe, mon, but da elves don't leave dem alone, so why should Uzer'i be da only one with clean hands?", fx = { align = { order = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    tauren = {
      lines = { { id = "t_default", text = "Da bulls are kind hosts, and dey watch my jars with long faces. Dey not say much, because Thunder Bluff and Sen'jin are friends, but I see dem wonderin'." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    shaman = {
      big = true,
      lines = { { id = "sh_default", text = "Cruel? Da beast is dead already, mon, and its spirit would only come back angry. I give it a purpose instead of a grudge, and dat's kinder than leavin' it to haunt da hills." } },
      choices = {
        { text = "A spirit should go where it's meant to go.", next = "BACK", reply = "Some spirits, ya, mon, but da angry ones never get there, so Uzer'i gives dem somewhere else to go.", fx = { affinity = -1, align = { light = 1 } } },
        { text = "Better a weapon than a haunting. I see that.", next = "BACK", reply = "Ya, mon, you see it now, and dat's more den most of de folk who walk through dis camp with their noses up.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hunter = {
      lines = { { id = "hu_default", text = "Your beast is alive and loyal, and a loyal muisek don't run off, mon. I only catch da wild ones, and only when dey dead, so you and your friend sleep easy." } },
      choices = { { text = "I'll hold you to that.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Darkspear born, witch doctor trained, and sent out here to find what da land got to give. Dat's all you need, mon." } },
    advice = { { id = "tp_ad", text = "Never kill a big beast and walk away whistlin', mon. Somethin' might be followin' you home." } },
    cenarion_circle = { { id = "tp_cc", text = "Da druids would not like my jars, mon, so I don't invite dem over." } },
    voljin = { { id = "tp_voljin", text = "Vol'jin lead the Darkspear well, mon, and he keep us close to the Warchief, which is smart. A troll alone in this world is a troll in a cookpot." } },
    darkspear = { { id = "tp_darkspear", text = "The Darkspear be small in number and big in spirit, mon. We come from the Echo Isles, and one day we be going back there to clean house." } },
    zul_gurub = { { id = "tp_zul_gurub", text = "Zul'Gurub got the Blood God himself wakin' up, and the Gurubashi priests be fools for it. You don't want a god who drinks blood, mon, because he never stop being thirsty." } },
    thrall = { { id = "tp_thrall", text = "The Warchief save the Darkspear from the sea witch and the humans both, and Uzer'i don't forget a debt like that. Uzer'i put a little extra spirit in the weapons for him." } },
    dire_maul = { { id = "tp_dire_maul", text = "The ogres in Dire Maul got all kinds of spirits trapped in that place, old ones, elf ones. Uzer'i would like a jar or two of them, mon, if anybody be brave enough to fetch them." } },
    tyrande = { { id = "tp_tyrande", text = "De night elf priestess think her moon goddess keep her safe. Uzer'i got a little vessel ready for her too, just in case." } },
    _none = { { id = "tp_none", text = "Dat I don't know, mon, and da loa not tellin' me either, no matter how many chickens I offer." } },
  },
}
