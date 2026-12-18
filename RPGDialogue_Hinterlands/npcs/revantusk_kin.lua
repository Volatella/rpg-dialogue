-- The Revantusk beyond the village: Elder Torntusk in his Vilebranch cage at the top of Jintha'Alor, and
-- Renn'az, who sells arrows on the village platforms and counts every one. Voice: bibles/revantusk_kin.md
local P = RPGDialogueAPI:Pack("rpgd.hinterlands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "elder_torntusk", id = TODO_NPC("Elder Torntusk"), name = "Elder Torntusk",
  bible = "bibles/revantusk_kin.md", role = "noble", tier = "quest",
  communities = { "revantusk" }, temper = { "proud", "dry" }, values = { "loyal", "wise" },
  notices = { "race" },

  impression = {
    first = "Caged, he still greeted me like a chieftain receiving a guest.",
    third = "{name} found Elder Torntusk of the Revantusk caged at Jintha'Alor, awaiting the Vilebranch altar.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You find old Torntusk again, mon! Come, come, my mate say you be welcome, and I agree with her for once." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You climb all dis way again. My mate keep me close, mon, and I keep my distance from you, so speak quick." },
    { id = "g_cage", when = { ["not"] = { questDone = TODO_QUEST("Return to Primal Torntusk") } }, text = "You climbed all de way up here? Den you either be very brave or very lost, an' I be hopin' for brave." },
    { id = "g_home", when = { questDone = TODO_QUEST("Return to Primal Torntusk") }, text = "You find old Torntusk again, mon. My mate keeps me close since de cage, an' I find I don't mind it." },
    { id = "g_kidnap", when = { questActive = TODO_QUEST("Kidnapped Elder Torntusk!") }, text = "My mate sent you. Course she did; she never could leave a ting alone, an' dat be why I married her." },
    { id = "g_key", when = { questActive = TODO_QUEST("Recover the Key!") }, text = "De key, mon, you got de key? Dis cage be gettin' smaller every day, or I be gettin' bigger." },
    { id = "g_alliance", when = { faction = "Alliance" }, text = "An Alliance face at de top of Jintha'Alor. Strange days, but I be in no position to be choosy about my visitors." },
  },

  notice = {
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear! Your people kept faith with de Horde too, an' paid for it like we did, so you be welcome even in a cage." },
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "An orc, come for an old troll. I fought beside your fathers, young one, back when de Horde first came over de mountains." },
  },

  start = "hello",
  nodes = {
    dd_hexx = {
      lines = { { id = "dd_hexx_default", text = "Blood, mon. Dey think an elder's blood be strong for deir old gods, an' I be old an' Revantusk. Dey wanted to show de forest trolls what happen to tribes who stand with de Horde, an' you showed dem instead." } },
      choices = {
        { text = "The Vilebranch will learn the same lesson again if they come.", next = "BACK", reply = "Dat de talk! De Revantusk remember you, an' we sing you rude songs about de Vilebranch to keep you warm.", fx = { align = { light = -1 } } },
        { text = "I hope some of the Vilebranch turn from those old gods.", next = "BACK", reply = "Hope be cheap, an' I spend it anyway. Maybe one day, but not while dey still keep altars.", fx = { align = { light = 1 } } },
        { text = "Can we turn to something else, Elder?", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Return to Primal Torntusk") } }, key = true,
          text = "I be Elder Torntusk of de Revantusk, an' dis be not my hut. De Vilebranch came in de night an' brought me up here for deir priestess an' her altar, an' she be takin' her time about it." },
        { id = "h_found", tags = { "news" }, when = { questActive = TODO_QUEST("Kidnapped Elder Torntusk!") },
          text = "So my mate found where dey keep me. Good. Now hear me: de cage be locked, an' one of deir keepers carry de key, so dat be de next ting you need." },
        { id = "h_key", when = { questActive = TODO_QUEST("Recover the Key!") },
          text = "Find de one who hold de key, take it from dem, an' bring it back up de stairs. Don't stop to admire de view; it be full of Vilebranch." },
        { id = "h_free", tags = { "news" }, when = { questActive = TODO_QUEST("Return to Primal Torntusk") },
          text = "De door be open! Go back to my mate an' tell her I be comin', but tell her slowly, because she have a temper an' I want to be dere first." },
        { id = "h_after", when = { questDone = TODO_QUEST("Return to Primal Torntusk") },
          text = "I sleep in my own hut again, though I wake up at every drum. You did dat, an' de Revantusk don't forget." },
        { id = "h_horde_old", when = { race = "Orc" },
          text = "De Horde of today be not de Horde I marched with, an' I tank de spirits for dat. Thrall be a better chief dan any I had." },
        { id = "h_dd_hexx", tags = { "news" }, when = { questDone = TODO_QUEST("Wanted: Vile Priestess Hexx and Her Minions") },
          text = "Hexx be dead! De one who wanted my blood on her altar, gone, an' you de one who did it. I tell de whole village, an' den I tell dem again, because old men be allowed." },
      },
      again = {
        { id = "h_again", text = "I got nowhere to be, mon, as you see." },
        { id = "h_again2", text = "Talkin' be better dan listenin' to de drums." },
      },
      choices = {
        { text = "What lies between the Revantusk and the Vilebranch?", next = "tt_vile" },
        { text = "What do the Vilebranch want with you?", next = "vile" },
        { text = "Tell me about the Revantusk.", next = "tribe" },
        { text = "You fought in the old Horde?", next = "war" },
        { text = "Primal Torntusk is waiting for you.", next = "mate", when = { ["not"] = { questDone = TODO_QUEST("Return to Primal Torntusk") } } },
        { text = "What do you think of the Wildhammer?", next = "xwild", when = { faction = "Alliance" } },
        { text = "Who is this priestess who wants your blood?", next = "hexx" },
        { text = "Hold on. I'll get you out.", next = "END", when = { ["not"] = { questDone = TODO_QUEST("Return to Primal Torntusk") } } },
        { text = "Rest well, Elder.", next = "END", when = { questDone = TODO_QUEST("Return to Primal Torntusk") } },
        { text = "Hexx wanted you for her altar, Elder. Why you?", next = "dd_hexx", when = { questDone = TODO_QUEST("Wanted: Vile Priestess Hexx and Her Minions") } },
      },
    },

    tt_vile = {
      lines = {
        { id = "ttv_default", narr = "The old troll's tusks clack as he grinds his teeth.", text = "Blood, mon. Old blood and new. Dey be Amani like us once, all of us forest trolls together. Den de Vilebranch went to de loa of death and hunger, and de Revantusk said no. We been killin' each other since before my grandfather's grandfather." },
      },
      choices = {
        { text = "Could the tribes ever make peace?", next = "tt_vi_peace" },
        { text = "The Revantusk refused? Over what?", next = "tt_vi_refuse" },
        { text = "Pay them back for every Revantusk they killed.", next = "tt_vi_pay", fx = { align = { honor = -1 } } },
        { text = "End the feud. Your children deserve better than old blood.", next = "tt_vi_end", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    tt_vi_peace = {
      lines = {
        { id = "ttvp_default", text = "With de Vilebranch? Dey eat de hearts of deir captives, mon. Peace with dat be like peace with a fever. No. But peace with de Horde, now, dat be somethin' new for us, and I like it better den I thought." },
      },
      choices = {
        { text = "The Horde is glad to have you.", next = "BACK", reply = "Good. We be few, but we fight like many.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    tt_vi_refuse = {
      lines = {
        { id = "ttvr_default", text = "Look at de waves, mon. My people live by de water, fish by de water, die by de water, an' de loa of de sea be old and patient. De Vilebranch loa only want blood, and nothin' that only wants blood ever stops wanting." },
      },
      choices = {
        { text = "That's wise.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    tt_vi_pay = {
      lines = {
        { id = "ttvpa_default", narr = "He nods grimly.", text = "Every Revantusk say dat. My mate say it loudest, since de cage. Go to Jintha'Alor if you want to pay dem back, mon. Bring me a Vilebranch tusk, and I tell my grandchildren your name." },
      },
      choices = {
        { text = "I'll go.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    tt_vi_end = {
      lines = {
        { id = "ttve_default", text = "You talk like a young one, mon, and maybe young ones be right. I won't see it end. But if my grandchildren see it, I'll laugh in de spirit world loud enough for de whole forest to hear." },
      },
      choices = {
        { text = "I hope you get to laugh.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    vile = {
      lines = { { id = "vi_default", text = "Blood, mon, for de dark gods dey pray to on dis hill. An old chieftain's blood be worth more to dem dan a young warrior's, or so deir priestess believe." } },
      choices = {
        { text = "How have you held out so long?", next = "vile_hold" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    vile_hold = {
      big = true,
      lines = { { id = "vh_default", text = "I tell dem stories, loud an' rude, about deir grandmothers. Dey get so angry dey forget to sharpen de knife, an' every day I be alive be one more day for my mate to find me." } },
      choices = {
        { text = "Mocking your captors? That's brave, Elder.", next = "BACK", reply = "Brave, or too old to be scared anymore, mon. Either way, de knife stay dull, an' I stay breathin'.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Clever. I'd have lied to them, promised them anything.", next = "BACK", reply = "Promise dem anything, an' dey keep you longer to get it. No, mon, rude stories be de better way.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    tribe = {
      lines = { { id = "tr_default", text = "We be few, an' we be stubborn, an' we live on the coast because the other tribes want us dead for keepin' faith with de Horde. The Witherbark call us weak an' the Vilebranch call us traitors, an' we call dem both worse." } },
      choices = {
        { text = "What did the Revantusk do to earn such hatred?", next = "tribe_hate" },
        { text = "Why do the Revantusk stand with the Horde?", next = "horde" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    tribe_hate = {
      big = true,
      lines = { { id = "th_default", text = "Family don't finish; dat be what we said. When de Horde lost de war an' de orcs went into de camps, every other forest troll said de Horde be finished. We said de Horde be family. Dat be de whole quarrel." } },
      choices = {
        { text = "Loyalty through defeat is worth more than victory.", next = "BACK", reply = "Ya, it be, mon, an' de Revantusk remember who stood an' who ran. Dat be why we still here.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The others weren't wrong to look after themselves.", next = "BACK", reply = "Maybe not, mon, an' maybe dey still livin' where we be dyin'. But I sleep better, an' dat count for somethin'.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "revantusk" } } },
      },
    },

    war = {
      lines = { { id = "wa_default", text = "When I be young an' my tusks be sharp, yes. De Amani joined de orcs to burn de elves, an' de Revantusk went with dem, an' we came back with fewer warriors every season." } },
      choices = {
        { text = "Do you regret it?", next = "war_regret" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    war_regret = {
      big = true,
      lines = { { id = "wr_default", text = "I regret the dead, an' I regret the warlocks who led the Horde back then, but I don't regret standin' with the orcs. Some of dem be the only friends I ever had who meant it." } },
      choices = {
        { text = "The old Horde did terrible things. You should regret more.", next = "BACK", reply = "Maybe I should, an' maybe I do, on de long nights. But I don't regret de orcs, mon, an' dat be my answer.", fx = { align = { light = 1 } } },
        { text = "War is war. Nobody walks out of it clean.", next = "BACK", reply = "Ya, nobody, mon. I came out with blood on me hands an' a few friends still beside me, an' dat be more dan most.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    mate = {
      lines = { { id = "ma_default", text = "Course she be. She have a spear an' a temper an' a whole village to run, an' she still be countin' de nights I been gone, I know it." } },
      choices = {
        { text = "She's sworn blood on every Vilebranch for this.", next = "mate_blood" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    mate_blood = {
      big = true,
      lines = { { id = "mb_default", text = "Dat be her way. Me, I just want to go home an' eat somethin' dat ain't Vilebranch gruel, but she won't rest until dis hill pay, an' maybe she be right." } },
      choices = {
        { text = "She's right. The Vilebranch have to pay.", next = "BACK", reply = "She be right, mon, an' she always be right, dat be de trouble. I'll get her de Vilebranch, if I must.", fx = { align = { light = -1 } } },
        { text = "Go home and rest, Elder. Vengeance can wait.", next = "BACK", reply = "Ya, dat be what I want too, mon. Tell de Primal dat, an' see what she do to you.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    horde = {
      lines = { { id = "ho_default", text = "When Thrall freed de orcs, we sent runners to him, an' he answered. Friendship an' help both ways, he said, an' so far he kept his word better dan most chiefs I knew." } },
      choices = {
        { text = "Thrall honours his word. That's the new Horde.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    xwild = {
      big = true,
      lines = { { id = "xw_default", text = "Dey fly over our village an' dey throw stones at our boats, an' we throw spears at deir birds. But de Wildhammer never put a Revantusk on an altar, which be more dan I can say for my own cousins." } },
      choices = {
        { text = "Maybe there's room for peace with the Wildhammer.", next = "BACK", reply = "Room, maybe, mon, but de dwarves got to make some too. I'll throw one less spear, if dey throw one less stone.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Old enemies stay enemies. That's just how it is.", next = "BACK", reply = "Ya, dat be de way, mon, and it been de way since before de Horde. Me grandfather threw spears at Wildhammer, an' his grandfather too, an' I don't see de dwarves tryin' to change it.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    hexx = {
      lines = { { id = "hx_default", text = "De Vile Priestess Hexx, an' she sing to her gods every night at de top of dese stairs, loud enough to wake de dead, which be maybe de point. She come to look at me sometimes, de way you look at a pig before de feast." } },
      choices = {
        { text = "She won't get the chance. I'll see to her.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "An old warrior of de Revantusk, too stubborn to die an' too old to run. My mate say dat be de same ting." } },
    revantusk = { { id = "tp_rev", text = "Few, stubborn, loyal. Dat be all you need to know about us, an' all we need to know about ourselves." } },
    _none = { { id = "tp_none", text = "I been in a cage, mon, I don't hear de news. Ask my mate." } },
  },
}

P:NPC {
  key = "rennaz", id = TODO_NPC("Renn'az"), name = "Renn'az", title = "Ammunition Vendor",
  bible = "bibles/revantusk_kin.md", role = "vendor", tier = "service",
  communities = { "revantusk" }, temper = { "watchful", "dry" }, values = { "practical", "careful" },
  notices = { "class", "race" },

  impression = {
    first = "He talks about the Vilebranch the way a farmer talks about weather.",
    third = "{name} bought arrows from Renn'az, the ammunition seller at Revantusk Village.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, me favourite customer be back! Come see, mon, I got new arrows fletched since you left." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hmph, back again. Buy your arrows an' go, an' don't be standin' round my quivers all day." },
    { id = "g_default", text = "Arrows, mon, sharp ones an' rough ones an' quivers to put dem in. What you be needin'?" },
    { id = "g_hunter", when = { class = "HUNTER" }, text = "Hunter, your quiver be lookin' thin! Come, come, Renn'az fix dat." },
    { id = "g_back", when = { metBefore = true }, text = "Back for more? Good. Arrows be de only ting dat always run out, mostly when de Vilebranch come callin'." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Dat quiver be near empty, hunter. An empty quiver in de Hinterlands be a short story." },
    { id = "n_darkspear", cat = "race", when = { race = { "Orc", "Tauren" } },
      text = "De Horde send big ones dis time. Good, de Vilebranch be needin' somethin' big to worry about." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear cousin! Your arrows be from de islands, I see, an' dey fly crooked here because of de wind." },
  },

  start = "hello",
  nodes = {
    rn_old = {
      lines = {
        { id = "rn_old_d", narr = "He sets down a half-fletched arrow and looks toward the hills where Jintha'Alor stands.", text = "Some of dem, mon. We still paint de tusks, an' we still sing at de new moon, an' my grandmother still tell how de empire once rule all dese hills before de elves an' de humans broke it. But de Vilebranch keep de old ways too, an' look what dey be doin' wit' dem up on dat hill." },
      },
      choices = {
        { text = "What did your grandmother tell you about the empire?", next = "rn_gran" },
        { text = "What do you sing at the new moon?", next = "rn_song" },
        { text = "Old ways hold a people together. Keep them.", next = "rn_keep", fx = { align = { order = 1 } } },
        { text = "The empire is dust. Make new ways with the Horde.", next = "rn_new", fx = { align = { order = -1 } } },
        { text = "I have another question, Renn'az.", next = "BACK" },
      },
    },
    rn_gran = {
      lines = { { id = "rn_gran_d", text = "She say de trolls once had cities of stone wit' steps up to de sky, an' armies so big de forest shook when dey walk. She tell it every night like it happen yesterday, an' maybe for her it did, 'cause trolls remember long. Me, I mostly remember she burn de fish every time she tell it." } },
      choices = {
        { text = "Her stories must have been worth the burnt fish.", next = "BACK", reply = "Ya, mon, dey was. I still eat my fish a little black, for her.", fx = { affinity = 1 } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    rn_song = {
      lines = { { id = "rn_song_d", text = "A slow one, mon, for de ones who die since de last moon, so de loa know dey be comin'. De whole village sing it on de platforms, even de Primal, who sing like a wolf wit' a sore throat. Lately we sing it longer, 'cause de Vilebranch give us more names." } },
      choices = {
        { text = "I'd be honoured to hear it one day.", next = "BACK", reply = "Hope you hear it as a guest, mon, an' not as a name." },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    rn_keep = {
      lines = { { id = "rn_keep_d", text = "Dat be what de elders say, an' I nod when dey say it. De paint an' de songs tell a young one who he be when de Vilebranch come screamin' de same old words at him. A troll dat forget his tribe be just a troll wit' a spear, an' de hills got plenty of dose." } },
      choices = {
        { text = "Then keep the paint fresh.", next = "BACK", reply = "Every mornin', mon, right after I sharpen de arrowheads.", fx = { affinity = 1 } },
        { text = "I'd rather speak of something else.", next = "BACK" },
      },
    },
    rn_new = {
      lines = { { id = "rn_new_d", text = "Ha! Don't say dat too loud near de elders, mon, or dey make you sit through de whole song twice. But ya, de empire never sent us wind riders when de Vilebranch came, an' de Horde did. Maybe new ways be what keep dis village standin'." } },
      choices = {
        { text = "The Horde remembers who stands with it.", next = "BACK", reply = "Den Renn'az remember too, mon." },
        { text = "Can we talk about something else?", next = "BACK" },
      },
    },
    w2_fletch = {
      lines = {
        { id = "w2_fletch_l", text = "Gryphon feathers, mon, when the Wildhammer drop dem, 'cause the Vilebranch hate the birds more than they hate us. Dey see the feather comin' an' they duck, an' a duckin' troll can't throw a spear." },
      },
      choices = {
        { text = "Where do you find the feathers?", next = "w2_fletch2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_fletch2 = {
      lines = {
        { id = "w2_fletch2_l", text = "On de shore under the cliffs, where the birds fly over. Some nights a whole gryphon fall there, shot by somebody, an' I take the feathers an' leave the rest for the crabs. The dwarves would not like dat, so you don't tell dem." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    village = {
      lines = {
        { id = "vi_default", text = "Primal Torntusk, first an' last, since dey took de Elder. Smith Slagtree keep de blades sharp, Lard keep de inn an' de pot, an' Katoom bring de fish in. Gorkas fly de wind riders out, so we not be cut off like before." },
      },
      choices = {
        { text = "Arrows should be sold straight, true and at a fair price.", next = "BACK", reply = "Dat be de only way Renn'az sell dem, mon. A bent arrow get a troll killed.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell the bent arrows to whoever's too green to notice.", next = "BACK", reply = "Den dey miss de Vilebranch, an' de Vilebranch don't miss dem. Not on Renn'az's conscience.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "And the mystic?", next = "village_mystic" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    village_mystic = {
      lines = {
        { id = "vm_default", text = "Yayo'jin, she read de bones an' sell de charms, an' she say de Vilebranch priests be callin' on somethin' dey should leave sleepin'. I don't know bones, but I know she never been wrong about de weather." },
      },
      choices = {
        { text = "Then the village should heed her.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    game = {
      lines = {
        { id = "ga_default", text = "Turtles on de shore for de pot, wolves for de hides, an' de big owlbeasts when Huntsman Markhor feel brave. De gryphons too, when de dwarves fly low, but I don't sell arrows long enough for dat." },
      },
      choices = {
        { text = "Markhor leads the hunts?", next = "game_markhor" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    game_markhor = {
      lines = {
        { id = "gm_default", text = "He keep de beasts an' teach de young ones not to shoot each other. He buy my blunt arrows for dem to learn with, an' he bring back half, which be better dan most customers." },
      },
      choices = {
        { text = "A careful teacher saves you arrows.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhunter = {
      lines = {
        { id = "xh_default", text = "Heavy heads for de owlbeasts, 'cause de hide be thick, an' light shafts for de trolls in de trees, 'cause you want to shoot twice. Take both, an' keep dem dry, for de sea air here warp a shaft in a week." },
      },
      choices = {
        { text = "Both kinds, then. Show me.", next = "BUSINESS" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhorde = {
      lines = {
        { id = "xo_default", text = "Well enough, mon. De Horde send warriors an' wind riders, an' ask us only to hold dis shore, which we was doin' anyway. De Primal say a friend who come when you bleedin' be a friend, an' I don't argue with her." },
      },
      choices = {
        { text = "The Horde stands by its own.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Renn'az, an' I sell de arrows dat keep de Vilebranch off our platforms. Every one I sell be one less dey get to climb past." },
      },
      again = {
        { id = "h_again", text = "De arrows don't sell demselves, mon, an' de Vilebranch don't wait for me to finish talkin'." },
        { id = "h_again2", text = "I can fletch an' listen, mon." },
        { id = "h_again3", text = "De tide be slow today, an' so be de trade." },
      },
      choices = {
        { text = "Show me your arrows.", next = "BUSINESS" },
        { text = "Do the Revantusk still keep the old ways of the troll empire?", next = "rn_old" },
        { text = "How often do the Vilebranch come?", next = "raids" },
        { text = "Where do you get your shafts?", next = "wood" },
        { text = "What do you think of the Wildhammer?", next = "wild" },
        { text = "Who else keeps this village standing?", next = "village" },
        { text = "What do the hunters shoot at, besides Vilebranch?", next = "game" },
        { text = "I draw a bow myself. Which arrows for these hills?", next = "xhunter", when = { class = "HUNTER" } },
        { text = "How do the Revantusk like the Horde so far?", next = "xhorde", when = { race = { "Orc", "Tauren", "Scourge" } } },
        { text = "How do you make an arrow the Vilebranch fear?", next = "w2_fletch" },
        { text = "Later, Renn'az.", next = "END" },
      },
    },

    raids = {
      lines = { { id = "ra_default", text = "Not so often since dey took Elder Torntusk, because dey know his mate, de Primal, be waitin' for dem. But dey come at night when dey come, so I keep a quiver by my bed." } },
      choices = {
        { text = "Should the village strike first?", next = "raids_stance" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    raids_stance = {
      big = true,
      lines = { { id = "rs_default", text = "De Primal want to, an' half de village want to with her. Me, I sell arrows either way, but I'd rather sell dem to folk who come home." } },
      choices = {
        { text = "Strike first. Waiting only invites another raid.", next = "BACK", reply = "Ya, de Primal say de same, an' de arrows sell themselves when she do. Strike first, mon.", fx = { align = { order = -1 } } },
        { text = "Hold the walls. A tribe this small can't spend warriors.", next = "BACK", reply = "Dat be sense, mon, an' de Primal don't always like sense. I'll tell her you said it, not me.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    wood = {
      lines = { { id = "wo_default", text = "From the trees by de shore, where the Wildhammer don't fly so low. Feathers from the owls, when the hunters bring dem, an' from the seagulls when they don't." } },
      choices = {
        { text = "Seagull feathers. I'll take your word they fly true.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    wild = {
      lines = { { id = "wi_default", text = "Dey fly over, we shoot at dem, dey fly higher. It be a game, mostly, until somebody hit somebody, an' den it be a war again for a while." } },
      choices = {
        { text = "Should the Revantusk make peace with them?", next = "wild_stance" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    wild_stance = {
      big = true,
      lines = { { id = "ws_default", text = "Peace with de dwarves? De Primal would laugh, an' den she would hit me. But I sell more arrows in war, so maybe I should not be de one to ask." } },
      choices = {
        { text = "Peace would save Revantusk lives. It's worth a try.", next = "BACK", reply = "Worth tryin', maybe, but de Primal hit harder dan you think. I'll keep me arrows, just in case.", fx = { align = { light = 1 } } },
        { text = "The dwarves are enemies. Keep shooting.", next = "BACK", reply = "Ya, keep shootin', mon, an' keep buyin' from Renn'az. Dat be good for everybody but de dwarves.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Revantusk, born an' raised. I make arrows an' sell arrows an' sometimes shoot arrows." } },
    _none = { { id = "tp_none", text = "Don't know, mon. Ask Lard, de innkeeper; he hear everyting." } },
  },
}
