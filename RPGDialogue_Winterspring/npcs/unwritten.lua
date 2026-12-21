-- Winterspring folk with no conversation until now: the Remorseful Highborne at Kel'Theril,
-- Grum Redbeard in the Starfall barrow den, and Umaron Stragarelm in Everlook.
local P = RPGDialogueAPI:Pack("rpgd.winterspring")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Remorseful Highborne
---------------------------------------------------------------------------
P:NPC {
  key = "ws_remorseful", id = TODO_NPC("Remorseful Highborne"), name = "Remorseful Highborne",
  role = "questgiver", tier = "quest",
  communities = { "winterspring_wilds" }, temper = { "mournful", "haunted" }, values = { "atonement" },
  impression = {
    first = "A banshee of the Highborne, grieving at the frozen lake of Kel'Theril.",
    third = "{name} met the Remorseful Highborne, a banshee who haunts the Ruins of Kel'Theril and regrets what her people did.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back, mortal, and you still listen. I have waited so long for someone kind; please, come closer." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return, mortal. I have waited long for a listener, but I would rather wait longer than speak to you again." },
    { id = "g_default", text = "You can see me? Then hear me, mortal, for I have waited so long for someone to listen." },
    { id = "g_crystal", when = { questActive = TODO_QUEST("Tormented By the Past") }, text = "That light you carry... the crystal of Zin-Malor. Bring it closer, please. I have not seen it whole since I died." },
    { id = "g_wynd", when = { questActive = TODO_QUEST("Remorseful Highborne") }, text = "Go to Wynd Nightchaser at Starfall. Let him decide what becomes of the crystal, and of us." },
  },
  start = "hello",
  nodes = {
    x8_study = {
      lines = {
        { id = "x8_study_1", text = "The reflections of the moon on still water, and how to draw power from them, for the lake was very still in those days and the moon very bright. We called it a gift from Elune, and we used it to light our towers and to look at ourselves." },
        { id = "x8_study_2", when = { class = "MAGE" }, text = "The moon on still water, and how to draw power from the reflection, child of Dalaran. You would have found it elegant, I think, and you would have been wrong to, as I was. We used it to light our towers and to look at ourselves." },
      },
      choices = {
        { text = "To look at yourselves?", next = "x8_study2" },
        { text = "Moonlight turned to vanity. That's a sad end.", next = "x8_study2" },
        { text = "Leave the old studies. I'll ask another thing.", next = "BACK" },
      },
    },
    x8_study2 = {
      lines = {
        { id = "x8_study2_1", text = "Yes, in mirrors of water, enchanted so that we were always beautiful in them. I spent years perfecting a reflection of my own face, and I cannot remember now what that face looked like. The lake took it when it froze, and I think the lake was right." },
      },
      choices = {
        { text = "Perhaps it's better forgotten.", next = "BACK" },
      },
    },
    x8_feel = {
      lines = {
        { id = "x8_feel_1", text = "A warmth I do not deserve, and then a longing I cannot answer. The living walk by the lake as if it were only ice, and I want to tell each of them what it was, and I want them never to know, and both wishes come at once." },
      },
      choices = {
        { text = "You'd rather they never knew?", next = "x8_feel2" },
        { text = "I'm here now. Tell me what it was.", next = "x8_feel2" },
      },
    },
    x8_feel2 = {
      lines = {
        { id = "x8_feel2_1", text = "It was beautiful, and we did not deserve it, and that is the whole of it. Knowing what was lost is a weight, and I would not put it on anyone who has not earned it. But you came, and you asked, and so I have told you." },
      },
      choices = {
        { text = "Thank you for telling me.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "Once, I was a Highborne sorceress of Kel'Theril. We served Queen Azshara and drew on powers we did not understand, and when the world broke, we paid for it. Now we remain here, bound to the lake." },
        { id = "h_nelf", when = { race = "NightElf" }, text = "You are kaldorei. Your ancestors fought mine in the war that ended everything. I do not blame you for hating us." },
        { id = "h_done", when = { questDone = TODO_QUEST("Remorseful Highborne") }, text = "The others are quieter since the crystal left. I think, perhaps, some of them have finally begun to rest." },
      },
      again = {
        { id = "h_again", text = "Would you know more of the dead?" },
        { id = "h_again2", text = "Time means little to me now, mortal." },
      },
      choices = {
        { text = "What happened here at Kel'Theril?", next = "kel" },
        { text = "What is the crystal of Zin-Malor?", next = "crystal" },
        { text = "What holds you here still?", next = "remain" },
        { text = "Your people destroyed the world. Why should I help you?", next = "hate", when = { race = "NightElf" } },
        { text = "Did you have a name, once?", next = "yname" },
        { text = "Do you remember the city before?", next = "ycity" },
        { text = "What would free you?", next = "yfree" },
        { text = "Is there anything left of the old magic here?", next = "ymagic", when = { class = "MAGE" } },
        { text = "Did you ever see Queen Azshara?", next = "w9_azshara" },
        { text = "What did you study here, before the fall?", next = "x8_study" },
        { text = "What do you feel when the living come to the lake?", next = "x8_feel" },
        { text = "Farewell, spirit.", next = "END" },
      },
    },

    w9_azshara = {
      lines = {
        { id = "w9_azshara_d", text = "Once, across a hall of white marble, and her beauty struck me so that I forgot my own name for an hour. That is how she ruled us, mortal: not by force, but by being so lovely that no one could bear to disappoint her." },
        { id = "w9_azshara_v1", when = { race = "NightElf" }, text = "Once, kaldorei, across a hall of white marble. Your ancestors called her a tyrant, and they were right, but you never stood in her light, and you cannot know how gladly we followed her into the dark." },
      },
      choices = {
        { text = "Would you have followed her anyway?", next = "w9_azshara2" },
        { text = "That is no excuse for what you did.", next = "w9_azshara2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    w9_azshara2 = {
      lines = { { id = "w9_azshara2_d", text = "No, it is not, and I have had ten thousand years to understand that. I would follow her again, I think, if she stood before me now, and that is the true curse of Kel'Theril, that I am sorry and I am not cured." } },
      choices = {
        { text = "Then the sorrow is your atonement.", next = "BACK", fx = { align = { light = 1 } }, reply = "Perhaps. You are kinder than I deserve, mortal." },
        { text = "Some sins can't be atoned for.", next = "BACK", fx = { align = { light = -1 } }, reply = "I know. I have always known. It does not stop me trying." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    kel = {
      lines = { { id = "ke_default", text = "Kel'Theril was a place of learning, where the Highborne studied the arcane by the water's edge. When the Well of Eternity was destroyed, the cold came, and we died here, and no one remembered us." } },
      choices = {
        { text = "Did you know what Azshara intended?", next = "kel2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    kel2 = {
      lines = { { id = "k2_default", text = "Some of us knew, and most of us chose not to see. I was one who chose not to see. That is my shame, and it has outlasted my flesh by ten thousand years." } },
      choices = {
        { text = "Choosing not to see is still a crime.", next = "BACK", reply = "Yes. It is. I know that now.", fx = { align = { light = 1 } } },
        { text = "You were only following your queen.", next = "BACK", reply = "We told ourselves so. It was never enough.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    crystal = {
      lines = { { id = "cr_default", text = "A focus for our power, shattered when Kel'Theril fell. The druids would see it in Fandral Staghelm's hands, and perhaps that is fitting. The Highborne have no right to it now." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    remain = {
      lines = { { id = "re_default", text = "Guilt. It holds us here like a chain. The others are not as sorry as I am; they rage, and they would harm you if they could. Be careful by the water." } },
      choices = { { text = "I'll be careful. Something else.", next = "BACK" } },
    },
    hate = {
      lines = { { id = "ha_default", text = "You should not, for my sake. Do it for the land, so that what was taken from it is not used again by someone worse." } },
      choices = { { text = "For the land, then.", next = "BACK" } },
    },
    yname = {
      lines = {
        { id = "yyname_d", text = "Once. It was a beautiful name, sung at court. I have forgotten it. The water took it with my breath, and I have spent ten thousand years trying to remember the sound." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ycity = {
      lines = {
        { id = "yycity_d", text = "Towers of white stone above the lake, and gardens where the moonflowers bloomed all year. We held feasts that lasted a season. We thought it would never end. Every proud people thinks that." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yfree = {
      lines = {
        { id = "yyfree_d", text = "Perhaps nothing. Perhaps the crystal, if it were cleansed. Perhaps forgiveness, though I do not deserve it. Some say a soul such as mine should simply be destroyed." },
      },
      choices = {
        { text = "Even you can be redeemed.", next = "BACK", reply = "You are kind. I do not know if you are right.", fx = { align = { light = 1 } } },
        { text = "Some sins cannot be forgiven.", next = "BACK", reply = "Yes. I have thought so myself, for ten thousand years.", fx = { align = { light = -1 } } },
      },
    },
    ymagic = {
      lines = {
        { id = "yymagic_v0", when = { class = "MAGE" }, text = "Fragments, like glass in the ice. Do not touch them, child of Dalaran. That is how we began, with a little power and a great deal of curiosity." },
        { id = "yymagic_d", text = "Fragments, like broken glass in the ice. Do not touch them, child of Dalaran. That is how we began, with a little power and a great deal of curiosity." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    azshara = { { id = "ytp_azshara", text = "Queen Azshara. We loved her, and she led us into ruin. I would love her still, if I let myself." } },
    highborne = { { id = "ytp_highborne", text = "We were the Highborne. Now we are only the drowned." } },
    sundering = { { id = "ytp_sundering", text = "The Sundering broke the world, and us with it." } },
  },
}

---------------------------------------------------------------------------
-- Grum Redbeard
---------------------------------------------------------------------------
P:NPC {
  key = "ws_grum", id = TODO_NPC("Grum Redbeard"), name = "Grum Redbeard",
  role = "citizen", tier = "service", race = "Dwarf",
  communities = { "winterspring_wilds" }, temper = { "jovial", "gruff" }, values = { "kin", "comfort" },
  impression = {
    first = "A dwarf making himself at home in a night elf barrow den.",
    third = "{name} met Grum Redbeard, a dwarf who keeps warm in the barrow den at Starfall Village.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Shut the door, friend! Come in, sit by me, and I'll pour ye a warm one, on me!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Shut the door behind ye. It's cold out there, and it's not much warmer in here for ye." },
    { id = "g_default", text = "Shut the door behind ye, if ye can find it! It's cold enough out there to freeze a beard solid." },
    { id = "g_dwarf", when = { race = "Dwarf" }, text = "A dwarf! In Winterspring! Come in, come in, there's a fire and nobody's usin' half of it." },
  },
  start = "hello",
  nodes = {
    xfound = {
      narr = "He rummages in a pack and pulls out a chipped piece of blue stone.",
      lines = { { id = "xfound_default", text = "Bits of carved stone, mostly, and a bowl Jaron swears is ten thousand years old. I think it's a chamber pot. Either way, the League'll want it, and they pay by the pound." } },
      choices = {
        { text = "Should you be taking things from elven ruins?", next = "xtaking" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xtaking = {
      lines = { { id = "xtaking_default", text = "Aye, well, that's the argument, isn't it? The elves say it's their history and we're robbin' it. I say history in a museum's better than history under the snow. Who's right, eh?" } },
      choices = {
        { text = "The elves are right. It's their past.", next = "BACK", reply = "Ach, you sound like the druid who keeps scowlin' at me.", fx = { align = { order = 1 } } },
        { text = "Knowledge belongs to whoever digs it up.", next = "BACK", reply = "Ha! Now there's a proper Explorers' League answer.", fx = { align = { order = -1 } } },
      },
    },
    xdruids = {
      lines = { { id = "xdruids_default", text = "They sleep, mostly, so we get on famous. One woke up last week and asked me what century it was. I told him, and he went back to sleep looking very disappointed." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    xfood = {
      lines = { { id = "xfood_default", text = "I trade with the goblins at Everlook, though they charge a dwarf's ransom for a wheel of cheese. And I've a cask of Thunderbrew hidden in the den that I'll deny havin' to anyone who asks." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    xkin = {
      lines = { { id = "xkin_default", text = "Dun Morogh, born and bred, so I know cold, {g:lad|lass}. But this Winterspring cold is a different beast. It gets into your beard and argues with ye. Sit down and warm yerself!" } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "Grum Redbeard's the name. I came north to poke at the old elven ruins, same as Jaron Stoneshaper, and I've been hidin' in this barrow den from the snow ever since." },
      },
      again = {
        { id = "h_again", text = "Sit by the fire while ye ask, eh?" },
        { id = "h_again2", text = "Aye? Out with it, an' pass me that bottle while ye're at it." },
      },
      choices = {
        { text = "What have you found in the ruins so far?", next = "xfound" },
        { text = "How do you get on with the druids?", next = "xdruids" },
        { text = "How do you eat out here?", next = "xfood" },
        { text = "A fellow dwarf! Where are you from?", next = "xkin", when = { race = "Dwarf" } },

        { text = "Wouldn't you rather be out with Jaron at the ruins?", next = "jaron" },
        { text = "What's a barrow den?", next = "barrow" },
        { text = "Do you miss Ironforge?", next = "ymiss" },
        { text = "Have you seen ghosts here?", next = "yghost" },
        { text = "What's the best find you've made?", next = "ybest" },
        { text = "What do the Winterfall make of you?", next = "w9_furb" },
        { text = "Farewell, Grum.", next = "END" },
      },
    },

    w9_furb = {
      lines = { { id = "w9_furb_d", text = "They used tae leave me be, an' even traded me a fish now an' then for a bit o' bread, but these last months they've turned nasty. Somethin' in their water, the hot-springs dwarf says, an' I've seen the green in their eyes meself, which I didnae like one bit." } },
      choices = {
        { text = "Have they come at you?", next = "w9_furb2" },
        { text = "You should move somewhere safer.", next = "w9_furb2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    w9_furb2 = {
      lines = { { id = "w9_furb2_d", text = "Twice, an' twice I've seen 'em off wi' a frying pan an' some language I'll no' repeat. I'll not leave, mind, for this den's the warmest I've slept in since Dun Morogh, an' I've paid for it in bruises." } },
      choices = {
        { text = "I'll keep the furbolgs off your doorstep.", next = "BACK", reply = "Ye're a good sort. Bring back a fish if they've any left." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    jaron = {
      lines = { { id = "ja_default", text = "Angry ghosts, lad, the ruins are full o' them! I'll dig a nice warm tunnel any day, but I'll no' argue wi' a banshee. Besides, Jaron likes the cold more than any sane dwarf ought tae." } },
      choices = {
        { text = "Somebody has to face those ghosts.", next = "BACK", reply = "Aye, and that somebody can be you, {g:lad|lass}.", fx = { align = { honor = 1 } } },
        { text = "Staying warm is the smarter choice.", next = "BACK", reply = "Ha! A soul after my own heart.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    barrow = {
      lines = { { id = "ba_default", text = "Where the elf druids sleep, so they tell me, deep in their dreams. It's quiet, and it's warm, and the druids don't snore, which is more than I can say for Jaron." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    ymiss = {
      lines = {
        { id = "yymiss_d", text = "Every night, aye, an' twice on cold ones. I miss the Forge, the ale, an' the noise of folk arguin' over nothin'. Out here it's just me an' the wind, an' the wind never loses an argument." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    yghost = {
      lines = {
        { id = "yyghost_d", text = "A pale lady by the lake, weepin'. I didnae stay to ask her what for. Jaron says they're Highborne, the ones who drowned when the world broke. I say they're bad for sleep." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ybest = {
      lines = {
        { id = "yybest_v0", when = { race = "Dwarf" }, text = "A silver comb wi' moonstones, from a drowned house. Dinnae tell the League, {g:kinsman|kinswoman}. I mean tae leave it by the water for the weepin' lady." },
        { id = "yybest_d", text = "A wee silver comb wi' moonstones in it, from a drowned house by the lake. I'll nae sell it. Some night I'll leave it by the water for the weepin' lady, an' maybe she'll stop weepin'." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    kel_theril = { { id = "ytp_kel_theril", text = "Kel'Theril's the old ruins by the lake. Jaron's mad for them. I'm mad to be here at all." } },
    ironforge = { { id = "ytp_ironforge", text = "Ironforge is warm, an' loud, an' a long way from here." } },
    jaron = { { id = "tp_xjaron", text = "Jaron Stoneshaper. Good dwarf, terrible sense. He'll freeze out there one of these days." } },
    everlook = { { id = "tp_xeverlook", text = "Goblin town. Good ale, bad prices, and a sense o' humour about it." } },
  },
}

---------------------------------------------------------------------------
-- Umaron Stragarelm (Everlook)
---------------------------------------------------------------------------
P:NPC {
  key = "ws_umaron", id = TODO_NPC("Umaron Stragarelm"), name = "Umaron Stragarelm",
  role = "citizen", tier = "service", race = "Goblin",
  communities = { "everlook" }, temper = { "shrewd", "chatty" }, values = { "profit" },
  impression = {
    first = "A goblin in Everlook who seems to do nothing and know everything.",
    third = "{name} met Umaron Stragarelm, a goblin of Everlook who watches the trade come and go.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Hey, it's you! My favorite face in Everlook. Come, sit, I've been watching for you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hey, a face I know. Don't mind me, I'm just watching. Watching you, mostly." },
    { id = "g_default", text = "Hey, hey, a new face in Everlook! Don't mind me, I'm just watchin' the money move." },
  },
  start = "hello",
  nodes = {
    xcartel = {
      narr = "He taps the side of his nose and leans closer.",
      lines = { { id = "xcartel_default", text = "Eyes and ears, pal. Who's buyin', who's sellin', and who's sellin' what they shouldn't. Then I write it all down, and somebody in Gadgetzan decides if it matters." } },
      choices = {
        { text = "That sounds like spying.", next = "xspy" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xspy = {
      lines = { { id = "xspy_default", text = "Spying's such an ugly word. I prefer market research. Everybody does it, pal; I just do it out in the open where everybody can see me doin' it. Do you think that's honest, or just clever?" } },
      choices = {
        { text = "Honest enough. You don't hide what you are.", next = "BACK", reply = "See? You get it. I knew I liked you.", fx = { align = { honor = 1 } } },
        { text = "Clever. Honest people don't keep ledgers on neighbours.", next = "BACK", reply = "Ouch. You'd make a terrible goblin, and I mean that kindly.", fx = { align = { honor = -1 } } },
      },
    },
    xdeal = {
      lines = { { id = "xdeal_default", text = "A Timbermaw elder traded forty frostsaber pelts for one music box. One! It played a little tune and spun a little dancer. He cried when he heard it, and I still can't decide who got the better deal." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xleave = {
      lines = { { id = "xleave_default", text = "Leave? Outside are yetis and wildkin and furbolgs with bad tempers. Inside are hot food and gossip. Pal, I'm a goblin; I can do the arithmetic." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    xgoblin = {
      lines = { { id = "xgoblin_default", text = "Sell furs south and boots north, and never the other way. And if Vizzie offers you a drink on the house, check the house. Nothin' in Everlook is ever really free." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "Umaron Stragarelm, at your service, though I don't actually provide any services. I'm here for the Cartel, keepin' an eye on who buys what and who's selling it cheap." },
      },
      again = {
        { id = "h_again", text = "Wanna know somethin' more, pal?" },
        { id = "h_again2", text = "Still here? Good. Talk's cheap, so let's have some." },
      },
      choices = {
        { text = "What does the Cartel want with you here?", next = "xcartel" },
        { text = "What's the biggest deal you've seen here?", next = "xdeal" },
        { text = "Do you ever leave the town?", next = "xleave" },
        { text = "Got any tips for a fellow goblin?", next = "xgoblin", when = { race = "Goblin" } },

        { text = "Who runs Everlook?", next = "who" },
        { text = "Is there really trade worth having in this cold?", next = "cold" },
        { text = "What's the worst deal you've seen?", next = "yworst" },
        { text = "Do you trust anyone in Everlook?", next = "ytrust" },
        { text = "Does anyone ever catch you watching?", next = "ycaught" },
        { text = "What's Everlook's real business?", next = "yreal" },
        { text = "Who actually reads your reports?", next = "w9_reports" },
        { text = "See you around, Umaron.", next = "END" },
      },
    },

    w9_reports = {
      lines = { { id = "w9_reports_d", text = "Some accountant in Gadgetzan with a desk bigger than this inn, pal, who's never seen snow and never will. I send him who bought what and who's sweet on who, and he sends back two words: \"noted\" and, when I'm lucky, \"more.\"" } },
      choices = {
        { text = "Does he ever answer properly?", next = "w9_reports2" },
        { text = "Sounds like a thankless job.", next = "w9_reports2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    w9_reports2 = {
      lines = { { id = "w9_reports2_d", text = "Once, when I told him the Timbermaw were trading honey for steel, he wrote a whole page, all of it numbers. Thankless, sure, but it pays, and nobody in Everlook ever suspects the goblin who does nothing all day." } },
      choices = {
        { text = "I'll keep your secret.", next = "BACK", reply = "Pal, you just became part of the report. Don't worry, you're a good line." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    who = {
      lines = { { id = "wh_default", text = "Innkeeper Vizzie runs the inn, the guards run the gate, and Gadgetzan runs everybody. Everlook's a Steamwheedle town, neutral as can be, and we don't care what color your banner is." } },
      choices = {
        { text = "Neutrality is just greed with good manners.", next = "BACK", reply = "Ha! Maybe so, pal, but greed keeps the peace better than swords do.", fx = { align = { order = -1 } } },
        { text = "A neutral town keeps the peace. That's worth something.", next = "BACK", reply = "Now you're talkin' sense. Somebody's gotta.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    cold = {
      lines = { { id = "co_default", text = "Furs, pal. Frostsaber pelts, chimaera hides, and the stuff the Timbermaw trade for. Folks pay a fortune for 'em down south, and they're up here for the taking." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    yworst = {
      lines = {
        { id = "yyworst_d", text = "A trader sold a crate of 'Timbermaw honey' to a dwarf, and it turned out to be frozen mud. The Timbermaw found out and stopped trading for a month. Cost the Cartel a fortune." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ytrust = {
      lines = {
        { id = "yytrust_d", text = "Trust? Pal, I trust the ledger, and the ledger doesn't trust anybody. But Lunnix is close, and Gogo's close if you pay her first." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ycaught = {
      lines = {
        { id = "yycaught_d", text = "All the time, pal. That's the trick. A goblin who watches openly is just nosy. A goblin who sneaks is a spy. I'm very, very nosy." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yreal = {
      lines = {
        { id = "yyreal_v0", when = { race = "Goblin" }, text = "You know it already, cousin. Furs, Timbermaw beads and anything dug out of the ice. It's a counting house with snow on the roof." },
        { id = "yyreal_d", text = "Furs, pal, furs and Timbermaw trade and anything people dig out of the ice. Everybody thinks it's a little frontier town. It's a counting house with snow on the roof." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    cartel = { { id = "ytp_cartel", text = "The Steamwheedle Cartel keeps the peace in Everlook. Peace is profitable." } },
    everlook = { { id = "ytp_everlook", text = "Everlook is a Steamwheedle town. Neutral ground, high prices, good profits." } },
    steamwheedle = { { id = "tp_xsteam", text = "The Cartel. Everlook, Gadgetzan, Booty Bay and Ratchet. Neutral, profitable, and always watchin'." } },
    timbermaw = { { id = "tp_xtimbermaw", text = "Furbolgs who still have their wits. Good traders, if you've made friends first." } },
  },
}

-- Elder Brightspear: a night elf ancestor honored at the Lunar Festival, at the Ruins of Kel'Theril.
P:NPC {
  key = "ws_elder_brightspear", id = 15606, name = "Elder Brightspear", gender = "female",
  role = "questgiver", tier = "quest",
  communities = { "lunar_elders" }, temper = { "gentle", "melancholy" }, values = { "memory", "faith" },
  notices = { "race" },
  impression = {
    first = "A night elf elder spirit standing in the snow among the broken stones of Kel'Theril.",
    third = "{name} honored Elder Brightspear, a night elf ancestor among the ruins of Kel'Theril.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "So you have found me again in the snow, friend, and that pleases me. Stand with me a while, and remember the wells as they were." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Kel'Theril again. The snow is cold, and I am in no mood to be warmed by you today." },
    { id = "g_default", text = "Peace, traveler. The snow is cold, but the memory of this place is colder." },
    { id = "g_festival", when = { holiday = "lunar" }, text = "The Lunar Festival has come, and you found me even here. That pleases me." },
    { id = "g_honored", when = { questDone = TODO_QUEST("Brightspear the Elder") }, text = "You have honored me once. Carry it well, and keep warm." },
  },
  notice = {
    { id = "n_elf", cat = "race", when = { race = "NightElf" },
      text = "A Kaldorei walks among these ruins. Do you know what they once were?" },
  },
  start = "hello",
  nodes = {
    x8_hb = {
      lines = {
        { id = "x8_hb_1", text = "I see her, and she sees me, though we do not speak. In life I guarded the wells that her people poisoned with their pride, and now she grieves where I once stood watch. Each year I come, and each year she is still here, and I find that I can no longer hate her." },
        { id = "x8_hb_2", when = { race = "NightElf" }, text = "I see her, child, and she sees me, though we do not speak. In life I guarded the wells her people poisoned with pride, and now she grieves where I stood watch. You are kaldorei, and you may find, as I did, that hate wears thin with the years." },
      },
      choices = {
        { text = "You can't bring yourself to hate her?", next = "x8_hb2" },
        { text = "Grief and guard, side by side. That's a strange peace.", next = "x8_hb2" },
        { text = "Leave her to her grief. Let me ask something else.", next = "BACK" },
      },
    },
    x8_hb2 = {
      lines = {
        { id = "x8_hb2_1", text = "Ten thousand years she has remembered, every day, which is more than I could do. I come once a year and go away again, and she has never once left, and that is a kind of penance even an old Sentinel must respect." },
      },
      choices = {
        { text = "Then perhaps that's forgiveness.", next = "BACK", reply = "Perhaps it is. I have not yet decided to call it that." },
      },
    },
    x8_guard = {
      big = true,
      lines = {
        { id = "x8_guard_1", text = "That is a question every Sentinel asks herself on her first watch, child, and her answer decides what kind of guard she will be. Tell me, what would you stand guard over until the end?" },
      },
      choices = {
        { text = "My people, and those who can't defend themselves.", next = "BACK", reply = "You would have been welcome on my wall. Guard them well.", fx = { align = { honor = 1 } } },
        { text = "Myself, first. Nobody else will.", next = "BACK", reply = "An honest answer, and a lonely one. I hope you find others worth guarding.", fx = { align = { honor = -1 } } },
        { text = "What did you guard, Elder?", next = "x8_guard2" },
      },
    },
    x8_guard2 = {
      lines = {
        { id = "x8_guard2_1", text = "The outer wells, as you know, and the families who drew from them. I did not guard the Highborne, and I did not guard the queen. I guarded the ones who carried water, and I have never once regretted the choice." },
      },
      choices = {
        { text = "The ones who carry water. I'll remember that.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "I am Brightspear, an elder of the Kaldorei. I come to Kel'Theril each year at the festival, to remember what was lost here." } },
      again = { { id = "h_again", text = "The snow muffles the old voices, child, and I am glad of a living one." } },
      choices = {
        { text = "What happened at Kel'Theril?", next = "ruins" },
        { text = "What is the Lunar Festival?", next = "festival" },
        { text = "I've come to honor you, Elder.", next = "honor" },
        { text = "What were these ruins, Elder?", next = "highborne", when = { race = "NightElf" } },
        { text = "Did you know the Highborne of Kel'Theril?", next = "yknew" },
        { text = "Do you forgive them?", next = "yforgive" },
        { text = "What would you have me remember?", next = "yremember" },
        { text = "You still carry a spear, even in death?", next = "w9_spear" },
        { text = "Do you see the Remorseful Highborne by the lake?", next = "x8_hb" },
        { text = "What would you stand guard over, if you were me?", next = "x8_guard" },
        { text = "Farewell.", next = "END" },
      },
    },

    w9_spear = {
      lines = { { id = "w9_spear_d", text = "Would you have me stand here empty-handed? I carried one for nine hundred years in life, and the hand does not forget its habits easily. I was a hunter of the moonwell guard at Kel'Theril before it fell, and the spear is the only thing of mine the elders let me keep." } },
      choices = {
        { text = "You guarded this very place?", next = "w9_spear2" },
        { text = "What did you guard against?", next = "w9_spear2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    w9_spear2 = {
      lines = { { id = "w9_spear2_d", text = "I guarded its outer wells, and when the Highborne within brought ruin on themselves, I stood at the gate and watched the light go out of the towers. My spear could not stop it, and I have carried that knowledge longer than the spear." } },
      choices = {
        { text = "You did what you could.", next = "BACK", reply = "Perhaps. It is the festival's gift to believe so, for a night." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ruins = {
      lines = { { id = "r_default", text = "It was a city of the Highborne once, proud and full of magic. Their pride brought the Sundering, and the snow covered what was left." } },
      choices = {
        { text = "The Highborne got what they deserved.", next = "BACK", reply = "Perhaps. But their children did not.", fx = { align = { light = -1 } } },
        { text = "Even the proud deserve to be mourned.", next = "BACK", reply = "Yes. That is why I return.", fx = { align = { light = 1 } } },
        { text = "What became of their children?", next = "children" },
      },
    },
    children = {
      lines = { { id = "ch_default", text = "Some died in the cold, and some walked south and learned humility among us. Many of the Kaldorei you know have Highborne blood, child, though few will admit it." } },
      choices = {
        { text = "Does that shame them?", next = "shame" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    shame = {
      lines = { { id = "sh_default", text = "It should not. Shame belongs to the choice, not the blood, and those children chose the moon and the forest. That is why I honour them here." } },
      choices = { { text = "I understand. Something else.", next = "BACK" } },
    },
    festival = {
      lines = { { id = "f_default", text = "The new year, when the elders walk among the living. Find us, honor us, and you carry a coin of ancestry as a token of our blessing." } },
      choices = { { text = "Thank you. Something else.", next = "BACK" } },
    },
    honor = {
      lines = { { id = "h2_default", text = "Then I accept, and I give you this coin. May the moon light your path through the snow." } },
      choices = { { text = "Thank you, Elder Brightspear.", next = "BACK" } },
    },
    highborne = {
      narr = "She looks at the frozen lake for a long while before answering.",
      lines = { { id = "hb_default", text = "Homes and libraries of the Highborne, before Azshara's madness. Some of them still linger here as ghosts, weeping. Be kind to them if you can." } },
      choices = { { text = "I will, Elder.", next = "BACK" } },
    },
    yknew = {
      lines = {
        { id = "yyknew_d", text = "Some of them, as one knows a neighbour across a river. They were brilliant and cruel and very beautiful, and they did not see the flood coming until it took them." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    yforgive = {
      lines = {
        { id = "yyforgive_d", text = "Forgiveness is not mine to give. They wronged the world, not me alone. But I can mourn them, and I do, for they were Kaldorei once, as I am, and they chose wrongly." },
      },
      choices = {
        { text = "Mourning them is right. They were your people.", next = "BACK", reply = "Yes. The festival teaches that the dead are owed remembrance, all of them.", fx = { align = { light = 1 } } },
        { text = "They chose their fate. Let them be forgotten.", next = "BACK", reply = "Some say so. But forgetting is how such things happen again.", fx = { align = { light = -1 } } },
      },
    },
    yremember = {
      lines = {
        { id = "yyremember_v0", when = { race = "NightElf" }, text = "That pride without wisdom is a fire with no hearth. Our people learned it here at great cost. Remember it, child, for the Kaldorei forget too easily." },
        { id = "yyremember_d", text = "That pride without wisdom is a fire with no hearth. Remember it when you are tempted to think yourself greater than those around you. We all are, sometimes." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    lunar_festival = { { id = "ytp_lunar_festival", text = "The Lunar Festival calls the elders home, if only for a night. I come every year." } },
    kel_theril = { { id = "ytp_kel_theril", text = "Kel'Theril was a city of the Highborne, once. Now it is ice and memory." } },
    elune = { { id = "ytp_elune", text = "Elune watches the living and the dead alike." } },
    _none = { { id = "tp_none", text = "I do not know, child." } },
  },
}

---------------------------------------------------------------------------
-- Priestess of Elune: a generic priestess among Winterspring's snows.
---------------------------------------------------------------------------
P:NPC {
  key = "ws_priestess_elune", id = 12116, name = "Priestess of Elune", gender = "female",
  role = "citizen", tier = "service",
  communities = { "winterspring_wilds" }, temper = { "serene", "grave" }, values = { "Elune", "the old places" },
  impression = {
    first = "A priestess in white and silver stands in the snow, her breath faint in the cold air, her hands folded as if in prayer.",
    third = "{name} spoke with a Priestess of Elune in the snows of Winterspring.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Elune's light on you, friend. The moon shines kindly on you, and I'll look kindly on you too." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Elune's light on you, traveller. The moon watches all, and it sees what you've done." },
    { id = "g_default", text = "Elune's light on you, traveller. Winterspring is cold, but the moon is bright here." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "The moon is up. On nights like this, I can almost hear her singing over the snow." },
    { id = "g_back", when = { metBefore = true }, text = "Elune brings you back, and she sees you, even in the blizzard." },
  },
  start = "hello",
  nodes = {
    xshrines = {
      narr = "She brushes snow from a carved stone at her feet, revealing a crescent moon.",
      lines = { { id = "xshrines_default", text = "The old moonwells and the little altars along the Owl Wing paths. Most are buried, and some are broken. I clear one each day, if the weather allows, and pray over it before it fills again." } },
      choices = {
        { text = "Isn't that a hopeless task?", next = "xhope" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhope = {
      lines = { { id = "xhope_default", text = "Perhaps. But Elune does not ask that a task be finished, only that it be done with love. Some sisters say I should return to Darnassus where I am needed. Should I?" } },
      choices = {
        { text = "Stay. The old places deserve someone faithful.", next = "BACK", reply = "I will stay, and clear another stone tomorrow.", fx = { align = { light = 1 } } },
        { text = "Go home. The living need you more.", next = "BACK", reply = "Perhaps you are right. But not before spring.", fx = { align = { light = -1 } } },
      },
    },
    xcold = {
      lines = { { id = "xcold_default", text = "With prayer, and with very warm boots from the goblins of Everlook. Elune gives warmth to the spirit, but she has never claimed to warm the feet." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    xsaber = {
      lines = { { id = "xsaber_default", text = "The Winterspring frostsabers are sacred to the Sentinels, and Rivern Frostwind breeds them at the cave to the south. They are proud animals. They will let you ride them only if they decide to." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    xpriest = {
      lines = { { id = "xpriest_default", text = "That faith is easier in a warm temple than in the snow. Kneel here with me for one night, and you will learn which of your prayers you truly mean." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    pev_everlook = {
      lines = {
        { id = "pev_everlook_l", narr = "She draws her cloak closer, and something between patience and weariness crosses her face.", text = "They are loud, and they sell frostsaber pelts to anyone who will pay, and they light their fires on stones that were holy before their grandfathers were born. And yet, when a sister of mine came down from the shrines with frostbite, it was a goblin innkeeper who wrapped her feet and asked for nothing. Elune asks me to hold both of those things at once." },
      },
      choices = {
        { text = "Who was the goblin who helped her?", next = "pev_inn" },
        { text = "Do the goblins ever come to the shrines?", next = "pev_shrines" },
        { text = "Even goblins deserve Elune's mercy, priestess.", next = "pev_mercy", fx = { align = { light = 1 } } },
        { text = "Goblins defile these shrines for coin. Drive them out.", next = "pev_drive", fx = { align = { light = -1 } } },
        { text = "Let us speak of something else.", next = "BACK" },
      },
    },
    pev_inn = {
      lines = { { id = "pev_inn_l", text = "Vizzie, who keeps the inn and talks faster than any creature I have ever met. She charged my sister nothing for the bed, then charged me double for the soup, and I believe she thought that made it even. I leave a blessing on her door each time I pass, though I doubt she knows what it is." } },
      choices = {
        { text = "She'd probably charge you for it.", next = "BACK", reply = "She would, if she knew. That is why I do it quietly.", fx = { affinity = 1 } },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    pev_shrines = {
      lines = { { id = "pev_shrines_l", text = "Once, a pair of them came digging in the snow beside the old moonwell, looking for anything of ours they could sell. I did not drive them off. I knelt and prayed aloud for a very long time, and they grew so uncomfortable that they left without their shovels." } },
      choices = {
        { text = "A gentle way to win.", next = "BACK", reply = "Elune's way is often gentle. It is seldom quick.", fx = { affinity = 1 } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    pev_mercy = {
      lines = { { id = "pev_mercy_l", text = "Even goblins, yes, though I confess that some nights the word sticks in my throat. Elune's light falls on Everlook as surely as it falls on Darnassus. If I cannot see her in a goblin's kindness, I have no business tending her shrines." } },
      choices = {
        { text = "That is a hard faith to keep.", next = "BACK", reply = "Here especially. The cold makes every heart a little smaller.", fx = { affinity = 1 } },
        { text = "Something else, then.", next = "BACK" },
      },
    },
    pev_drive = {
      lines = { { id = "pev_drive_l", text = "With what army, traveller? The Sentinels are needed in Ashenvale and Felwood, and Everlook trades with Horde and Alliance alike. Better that I teach them slowly what the old stones are than make enemies of the only people who would find me if I fell in the snow." } },
      choices = {
        { text = "I suppose that is wise.", next = "BACK", reply = "It is practical. Sometimes Elune lets those be the same thing.", fx = { affinity = 1 } },
        { text = "Let's turn to something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I came to Winterspring to tend the old shrines our people built when this land was green. The snow has buried most of them, but Elune remembers where they are." },
      },
      again = { { id = "h_again", text = "The cold makes for short conversations, but not short memories." } },
      choices = {
        { text = "What do you make of the goblins at Everlook?", next = "pev_everlook" },
        { text = "Which shrines do you tend?", next = "xshrines" },
        { text = "How do you endure the cold?", next = "xcold" },
        { text = "Tell me about the frostsabers.", next = "xsaber" },
        { text = "I'm a priest as well. What can I learn here?", next = "xpriest", when = { class = "PRIEST" } },

        { text = "What happened to this land?", next = "land" },
        { text = "What threatens Winterspring now?", next = "threat" },
        { text = "Do you ever lose faith?", next = "yfaith" },
        { text = "Who built these shrines?", next = "ybuilt" },
        { text = "Do the furbolgs trouble you?", next = "yfurbolg" },
        { text = "What do you pray for, here in the snow?", next = "w9_pray" },
        { text = "Elune-adore, priestess.", next = "END" },
      },
    },

    w9_pray = {
      lines = { { id = "w9_pray_d", text = "For the Winterfall, first, that whatever sickness is in their springs may pass and leave them whole. Then for the restless dead of Kel'Theril, who wronged our people, and then for whoever is out on the road in the storm, which tonight may be you." } },
      choices = {
        { text = "You pray for the Highborne?", next = "w9_pray2" },
        { text = "The Winterfall are attacking travellers.", next = "w9_pray2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    w9_pray2 = {
      lines = { { id = "w9_pray2_d", text = "Elune's light falls on the wicked and the good alike, friend, and it is not mine to decide who stands outside it. The Winterfall did not choose their madness, and the Highborne have suffered ten thousand years for theirs." } },
      choices = {
        { text = "Mercy for all is Elune's way.", next = "BACK", fx = { align = { light = 1 } }, reply = "Her way, and the only way I know. The moon does not choose." },
        { text = "Some don't deserve her light.", next = "BACK", fx = { align = { light = -1 } }, reply = "Then pray they find it anyway. That is when it matters most." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    land = {
      lines = { { id = "la_default", text = "Long ago, Winterspring was home to many kaldorei. When the Well fell and the world broke, the cold came down from the mountains. Our people left, and only the ruins stayed behind." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    threat = {
      lines = { { id = "th_default", text = "The Winterfall furbolgs have been poisoned by something from Felwood, and the demons at Darkwhisper Gorge stir. The goblins of Everlook care only for their trade. I pray, and I watch." } },
      choices = {
        { text = "The goblins should help defend this land.", next = "BACK", reply = "They will help, when it is profitable. That is their way.", fx = { align = { order = 1 } } },
        { text = "Let each look after their own.", next = "BACK", reply = "Then who looks after the land itself? Only the moon, it seems.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yfaith = {
      lines = {
        { id = "yyfaith_d", text = "On the longest nights, when the wind howls and the shrines stay buried, yes. Then I sing to Elune anyway, and in the morning the moon is still there. That is enough." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ybuilt = {
      lines = {
        { id = "yybuilt_v0", when = { race = "NightElf" }, text = "Our foremothers, {g:brother|sister}, before the Sundering. They built small shrines along the paths so no traveller walked far from Elune's light. We have forgotten most of them." },
        { id = "yybuilt_d", text = "Priestesses of old, before the Sundering, when Winterspring was a green valley called by another name. They built small shrines along the paths, so travellers would never walk far from Elune's light." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    yfurbolg = {
      lines = {
        { id = "yyfurbolg_v0", when = { class = "DRUID" }, text = "The Timbermaw help me dig, druid. The Winterfall have gone mad with something foul in their drink. You will feel it in the land near their camps, a sickness." },
        { id = "yyfurbolg_d", text = "The Timbermaw leave me in peace, and some of them have helped me dig. The Winterfall, though, have gone mad with something foul in their firewater. I pray for them as much as against them." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    winterspring = { { id = "ytp_winterspring", text = "Winterspring was green once. Elune remembers, even if the snow does not." } },
    elune = { { id = "tp_xelune", text = "The Mother Moon. She watches even this frozen land, and so do I." } },
    frostsabers = { { id = "tp_xsabers", text = "Proud cats of the snow. The Sentinels prize them above all mounts." } },
  },
}

-- Elder Stonespire: an ancestor spirit honoured during the Lunar Festival. In Classic he waits in Everlook, Winterspring, far from his old stones.
P:NPC {
  key = "mul_elder_stonespire", id = 15574, name = "Elder Stonespire", gender = "male",
  role = "questgiver", tier = "quest",
  temper = { "serene", "patient" }, values = { "ancestors", "tradition" },
  notices = { "race", "travel" },
  impression = {
    first = "He stands as still as the stone he was named for, untroubled by the snow.",
    third = "{name} paid respects to Elder Stonespire, an elder spirit honoured at the Lunar Festival.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came through the snow again, young one, and an old stoneworker's heart is warmed by it. Stand with me, and let us remember together." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've come back through the snow. The stones remember everything, child, and they remember how you came before, so honor the old ones properly." },
    { id = "g_default", text = "Welcome, young one. The stones remember everything, and so do I, at least for tonight." },
    { id = "g_festival", when = { holiday = "lunar" }, text = "The moon has turned the year over these cold peaks, child, and the frost has not kept you away. An old stoneworker is glad to see a face that came through the snow to find him." },
    { id = "g_back", when = { metBefore = true }, text = "You return to the stones, and they are glad of it, in their slow way." },
    { id = "g_done", when = { questDone = TODO_QUEST("Stonespire the Elder") }, text = "My coin is already in your keeping. Let it be as steady as the stone." },
  },
  notice = {
    { id = "n_race", cat = "race", when = { race = "Tauren" }, text = "You have the hooves of the plains, child, and they stand well on old ground." },
  },
  start = "hello",
  nodes = {
    hello = {
      narr = "He sets one broad hand against the frozen ground, as if feeling for a heartbeat.",
      lines = { { id = "h_default", text = "I am Elder Stonespire, and I raised the standing stones my people still gather around. I am honoured each Lunar Festival, and this year it has carried me to the snows of Everlook, far from my stones." } },
      again = { { id = "h_again", text = "Child, I have all the patience of rock." } },
      choices = {
        { text = "What do the stones remember, Elder?", next = "ss_stones" },
        { text = "Who were you, in life?", next = "life" },
        { text = "What is the Lunar Festival, Elder?", next = "festival" },
        { text = "I have come to pay my respects.", next = "respects" },
        { text = "My people are new to Kalimdor, Elder.", next = "kin", when = { race = { "Orc", "Troll", "Scourge" } } },
        { text = "Tell me something no one remembers.", next = "ymem" },
        { text = "Should the elders be remembered forever?", next = "yforget" },
        { text = "What happens when the festival ends?", next = "ymoon" },
        { text = "How did you raise the standing stones?", next = "w7_raise" },
        { text = "Rest well, Elder.", next = "END" },
      },
    },
    ss_stones = {
      lines = {
        { id = "sss_default", narr = "He presses a broad, translucent palm against a frost-rimed boulder.", text = "Every hoof that ever crossed them, young one. I carved stone in life, totems for the villages, and I learned to feel the old marks in the rock. These peaks remember the furbolgs singing, the night elves passing, and winters so long the furbolgs still sing about them." },
      },
      choices = {
        { text = "Tell me of those winters.", next = "ss_st_cold" },
        { text = "Do you still carve, as a spirit?", next = "ss_st_carve" },
        { text = "Some memories are best left in the stone.", next = "ss_st_leave", fx = { align = { order = 1 } } },
        { text = "Every memory should be told, even the hard ones.", next = "ss_st_tell", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ss_st_cold = {
      lines = {
        { id = "ssc_default", text = "Winters when the snow buried the trees to their crowns and the frostsabers came down to the furbolg dens to sleep beside them for warmth. The stone remembers that kindness more than the cold." },
      },
      choices = {
        { text = "That's a gentle memory.", next = "BACK", reply = "It is. You understand stone better than most.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ss_st_carve = {
      lines = {
        { id = "ssca_default", text = "Not with my hands. With my patience. On festival nights I sit by one stone and think of the shape inside it, and by next year, the frost has carved a little of that shape for me. The Earth Mother is a fine apprentice." },
      },
      choices = {
        { text = "That's beautiful.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ss_st_leave = {
      lines = {
        { id = "ssl_default", narr = "He nods slowly.", text = "Yes. A carver learns which marks to keep and which to smooth away. Not every memory is a gift to the young." },
      },
      choices = {
        { text = "Wise words.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ss_st_tell = {
      lines = {
        { id = "sst_default", text = "Perhaps you are right. The hard memories are the ones that teach. But choose your listener carefully, young one. A story told too soon is a stone dropped on a sleeping calf." },
      },
      choices = {
        { text = "I'll remember that.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w7_raise = {
      lines = {
        { id = "w7_raise_l1", text = "With ropes of kodo hide, rollers of ironwood, and every tauren of the tribe pulling together on the same song. One stone took a whole summer, and when it stood at last, the youngest calf touched it first, and the oldest elder last." },
      },
      choices = {
        { text = "The youngest goes first? I'd have thought the eldest.", next = "w7_raise2" },
        { text = "That's a lot of work for a stone.", next = "w7_raise3" },
        { text = "I'd like to talk about something else, Elder.", next = "BACK" },
      },
    },
    w7_raise2 = {
      lines = {
        { id = "w7_raise2_l1", text = "A stone is a promise to those who come after. The calf will see it standing the longest, and the elder has already seen enough, so it is right that the young should touch it first." },
        { id = "w7_raise2_l2", when = { race = { "Orc", "Troll", "Scourge" } }, text = "The stone is for those who come after. Your people are new to Kalimdor, so you understand that: what you build here, you build for your young. Let the young touch it first, and your elders last." },
      },
      choices = {
        { text = "A wise custom.", next = "BACK", reply = "It was my mother's. I only carried it on." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w7_raise3 = {
      lines = {
        { id = "w7_raise3_l1", text = "A great deal, child. That is why it still stands. Easy things do not last." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    life = {
      lines = { { id = "l_default", text = "In life I worked stone and kept the high places, where the tauren went to speak with the Earth Mother. My hands set the stones, and my voice taught the young which ones must never be moved." } },
      choices = {
        { text = "And what holds you here now?", next = "holds" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    holds = {
      lines = { { id = "ho_default", text = "My stones hold me, and the hands of those who touch them. A tauren who leans on an old stone to rest is leaning on me, though they rarely know it." } },
      choices = {
        { text = "The old ways deserve honour. I'm glad they're kept.", next = "BACK", reply = "Well said. The old ways are like stones: heavy, slow, and still standing when the tents are gone.", fx = { align = { order = 1 } } },
        { text = "The dead should rest. The living make their own way.", next = "BACK", reply = "The living will make their own way, true. But they will walk it on ground someone else cleared.", fx = { align = { order = -1 } } },
      },
    },
    festival = {
      lines = { { id = "f_default", text = "The Lunar Festival turns the year and honours the elders of every people. The living bring us their respect, and we lend them a little of our long patience in return." } },
      choices = {
        { text = "Why do the elders gather in Moonglade?", next = "moonglade" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    moonglade = {
      lines = { { id = "m_default", text = "Moonglade belongs to the druids and to Elune, and the festival is grandest there. Even a tauren who has never left Mulgore feels the pull of it at the turning of the year." } },
      choices = { { text = "Then I'll look for you there. Something else.", next = "BACK" } },
    },
    respects = {
      lines = { { id = "r_default", text = "Your respect is welcome, young one, and here is the coin of my line in return. Keep it close and keep your footing sure." } },
      choices = {
        { text = "Your memory will be kept, Elder.", next = "END", fx = { affinity = 1 } },
        { text = "Something else first.", next = "BACK" },
      },
    },
    kin = {
      lines = { { id = "k_default", text = "Then walk softly here, and listen to the land before you speak to it. The Horde has given us much, and the Earth Mother welcomes friends of the tauren." } },
      choices = { { text = "I'll remember that. Something else.", next = "BACK" } },
    },

    ymem = {
      lines = {
        { id = "yess_ymem_d", text = "I raised the standing stones on the high ridge with my own hands, three summers of carrying. My sons helped, and the youngest crushed his foot under the third stone. He walked with a limp all his life, and never complained." },
        { id = "yess_ymem_v0", when = { race = "Tauren" }, text = "I raised the standing stones on the high ridge with my own hands, three summers of carrying. You carry the same blood, child, so carry the memory for me as well." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yforget = {
      lines = {
        { id = "yess_yforget_d", text = "A few of the young say the old stones should be moved, so the new roads run straight. Others say a stone set by an elder's hand should never be shifted." },
      },
      choices = {
        { text = "Remember them. The elders guide the living.", next = "BACK", reply = "Then I will stand here a little longer, as my stones do, and gladly. You honour the work of old hands.", fx = { align = { light = 1 } } },
        { text = "Let the dead go. The young need room to grow.", next = "BACK", reply = "Perhaps. But the young build their lodges on stones that were set before they were born, and never ask who set them.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ymoon = {
      lines = {
        { id = "yess_ymoon_d", text = "When the festival ends, I go back into the stone, child, and wait the way a standing stone waits for the next herd to pass. Each year I wonder if anyone will come and lay a hand on me." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    stones = { { id = "yess_tp_stones", text = "A standing stone is a promise to the Earth Mother. My stones have kept theirs for a long time." } },
    high_places = { { id = "yess_tp_high_places", text = "The high places are where the earth comes closest to the sky. Speak softly there." } },

    _none = { { id = "tp_none", text = "The stones do not know that, child, and I know no more than they do." } },
  },
}

-- Everlook Bruiser
P:NPC {
  key = "road_everlook_bruiser", id = TODO_NPC("Everlook Bruiser"), name = "Everlook Bruiser",
  role = "guard", tier = "service",
  impression = {
    first = "His club has a thick mitten on the grip.",
    third = "{name} spoke with Everlook Bruiser.",
  },
  greetings = {
    { id = "g_first", text = "Welcome to Everlook, pal." },
    { id = "g_back", when = { metBefore = true }, text = "Back for a better price, friend?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Welcome to Everlook, pal. If you start trouble in the snow, you're paying for the shovel we use to dig you out." },
        { id = "h_return", when = { metBefore = true }, narr = "His club has a thick mitten on the grip.", text = "Back for a better price, friend?" },
      },
      again = { { id = "h_again", text = "Go ahead, the first question's free." }, { id = "h_more", text = "I'm listening, pal." } },
      choices = {
        { text = "Do you ever put the club down?", next = "detail" },
        { text = "Who's allowed through the gates?", next = "place" },
        { text = "Good luck with business.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Once. Come spring I'm hoping to find it again." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Anybody who's got business with the Cartel and the sense to leave old grudges out in the cold." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "Good luck with business.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That information would cost me more than I could charge you." } } },
}
