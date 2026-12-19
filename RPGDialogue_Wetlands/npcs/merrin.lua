-- Merrin Rockweaver: Explorers' League digger trapped on the ridge at Whelgar's Excavation Site. Voice: bibles/merrin.md
local P = RPGDialogueAPI:Pack("rpgd.wetlands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "wl_merrin", id = TODO_NPC("Merrin Rockweaver"), name = "Merrin Rockweaver",
  bible = "bibles/merrin.md", role = "scholar", tier = "quest",
  communities = { "menethil" }, temper = { "steady", "sharp" }, values = { "curious", "brave", "loyal" },
  notices = { "class", "race" },

  impression = {
    first = "She talks about her husband Tarrel the way dwarves talk about home.",
    third = "{name} met Merrin Rockweaver, an Explorers' League digger who survived the raptor attack at Whelgar's Excavation Site.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back, friend! Keep low on the ridge, but I'm glad tae see ye." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Keep low on the ridge, an' keep away from me." },
    { id = "g_default", text = "Welcome tae our home away from home, though I wish we'd a bit more hospitality tae offer. Keep low on the ridge, for the raptors watch it." },
    { id = "g_back", when = { metBefore = true }, text = "Back on the ridge! Ormer'll be pleased, though he'll never say it." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, an' we're still here, still diggin' when the raptors let us. Any letters from Menethil in yer pack?" },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "Ye've grown handy since ye first climbed up here. The raptors have noticed, an' so have I." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Word reached us even up here that ye've been helpin' folk. Thank ye, an' if any o' them was my Tarrel, thank ye twice." },
    { id = "g_note", when = { questActive = TODO_QUEST("In Search of The Excavation Team") }, text = "My husband Tarrel will be beside himself by now. Get word back tae him quick, if ye please." },
  },

  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf", origin = "dwarf_explorers_league" },
      text = "A League dwarf! Ye'll know what we've lost down there better than any, an' I'm sorry ye had tae climb up tae see it." },
    { id = "n_priest", cat = "class", when = { class = { "PRIEST", "PALADIN" }, faction = "Alliance" },
      text = "A healer, thank the Light. We've a digger wi' a raptor bite that won't close, an' my bandagin' only goes so far." },
  },

  start = "hello",
  nodes = {
    x6_bones = {
      lines = {
        { id = "x6_bones_l0", text = "If we ever get them out, they'll go tae the Hall o' Explorers in Ironforge, crated in straw, an' some scholar will spend ten years arguin' about what they were. I've my own guess, but the Prospector says a guess isnae a finding." },
      },
      choices = {
        { text = "What's your guess, then?", next = "x6_bones2" },
        { text = "Ten years of League arguing. What's your own guess, then?", next = "x6_bones2", fx = { trait = { witty = 1 } } },
      },
    },
    x6_bones2 = {
      lines = {
        { id = "x6_bones2_l0", text = "Somethin' that walked on four legs an' stood taller than the keep in Menethil, long before there were dwarves in Khaz Modan tae dig it up. The raptors came for the dig the day we found the skull, an' I'll no' say it's connected, but I'll no' say it isnae." },
      },
      choices = {
        { text = "Old bones and angry raptors. Curious.", next = "BACK" },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    x6_supplies = {
      lines = {
        { id = "x6_supplies_l0", text = "A runner from Menethil every few days, when the raptors let one through, wi' lamp oil an' meal from Gruham Rumdnul's shop on the League's account. Derina keeps the ledger, an' I'm told we owe more than a dig's worth o' lamp oil by now." },
      },
      choices = {
        { text = "How do the runners get past the raptors?", next = "x6_supplies2" },
        { text = "The League will pay it. Eventually.", next = "BACK", reply = "Eventually's a long word in the League, an' the diggers eat every day." },
      },
    },
    x6_supplies2 = {
      lines = {
        { id = "x6_supplies2_l0", text = "Quick, an' at noon, when the raptors are sleepin' in the shade, an' wi' a bag o' raw meat tae throw behind them if they're followed. We've lost two bags o' meat an' nae runners, so it's a fair trade so far." },
      },
      choices = {
        { text = "Meat as a decoy. Clever.", next = "BACK" },
        { text = "I'll leave you to your ridge. One more thing.", next = "BACK" },
      },
    },
    w8_rdg = {
      lines = { { id = "w8_rdg_a", text = "Ormer an' Prospector Whelgar, a few diggers wi' raptor bites, an' a lad wi' a red beard who's braver than he's wise. We keep a fire low behind the rocks an' a lookout on the slope, an' we take turns sleepin' when the raptors let us." } },
      choices = {
        { text = "How do you keep the diggers' spirits up?", next = "w8_rdg2" },
        { text = "You should all go back to Menethil.", next = "BACK", reply = "An' leave the bones tae the raptors? Nae chance. We'll hold till the work's done." },
        { text = "I have another question for you, Merrin.", next = "BACK" },
      },
    },
    w8_rdg2 = {
      lines = { { id = "w8_rdg2_a", text = "I read them Tarrel's letters aloud, the soppy bits too, an' they laugh at him till their bellies ache. He'd be mortified, the poor man, but it's done more for this camp than any ale could." } },
      choices = {
        { text = "Don't tell Tarrel I know.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Merrin Rockweaver, Explorers' League, an' one o' the lucky ones. We were uncoverin' rare artifacts down there when the raptors came over the dig, an' now we're trapped on this ridge wi' our hard work lyin' in ruin." },
        { id = "h_found", tags = { "news" }, when = { questActive = TODO_QUEST("In Search of The Excavation Team") },
          text = "Oh, thank the heavens ye're here! Tarrel sent ye, didn't he, the soft-hearted fool, an' I've never been so glad o' him in my life." },
        { id = "h_tarrel", when = { questDone = TODO_QUEST("In Search of The Excavation Team") },
          text = "Tarrel's written back, an' his letter shakes worse than mine did. He says he's tried tae come twice an' turned back at the fork, an' I'm glad o' it, for he'd be raptor food in a day." },
        { id = "h_ormer", tags = { "news" }, when = { questRecent = { TODO_QUEST("Ormer's Revenge"), days = 5 } },
          text = "Ormer's been quieter since ye helped him with the raptors, an' I think it's done him good. He saved the Prospector an' me, an' he's been carryin' the rest o' them ever since." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf! Then ye'll understand why we didnae just run back tae Menethil. Ye don't leave a dig half done, raptors or no raptors." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "A gnome, up here! If ye've any clever way o' keepin' raptors off a dig, I'll hear it gladly." },
      },
      again = {
        { id = "h_again", text = "Keep yer voice down, for they've good ears." },
        { id = "h_again2", text = "There's little else tae do up here but talk an' wait." },
      },
      choices = {
        { text = "Something terrible must have happened at the dig.", next = "attack" },
        { text = "What were you digging for?", next = "dig" },
        { text = "Who held the raptors off?", next = "ormer" },
        { text = "Tarrel misses you.", next = "tarrel", when = { heardLine = "tarrel.h_default" } },
        { text = "I can tend that raptor bite.", next = "heal", when = { class = { "PRIEST", "PALADIN", "DRUID" } } },
        { text = "Who else is up here on the ridge with you?", next = "w8_rdg" },
        { text = "What will become of the big bones you found?", next = "x6_bones" },
        { text = "How do you get supplies up on this ridge?", next = "x6_supplies" },
        { text = "Stay safe, Merrin.", next = "END" },
      },
    },

    attack = {
      lines = {
        { id = "at_default", text = "We'd begun tae find bones, great big ones, an' then the mottled raptors were all over the site before anyone could shout. Many lives were lost, an' Ormer held them off long enough for the Prospector an' me tae reach the ridge." },
      },
      choices = {
        { text = "The raptors must have come for a reason.", next = "attack_why" },
        { text = "Let me take this another way, Merrin.", next = "BACK" },
      },
    },
    attack_why = {
      big = true,
      lines = {
        { id = "aw_default", text = "I'd like tae know that masel'. They'd left us alone for weeks, an' then the day the big bones came up, they came wi' them, as if we'd dug intae somethin' that was theirs." },
      },
      choices = {
        { text = "Then leave the bones in the ground.", next = "BACK", reply = "An' throw away a season's diggin' an' three good dwarves' blood? I'll no' do it, though I'll admit the thought's crossed ma mind on the long nights up here.", fx = { align = { order = -1 } } },
        { text = "Finish the dig. Knowledge is worth the risk.", next = "BACK", reply = "Now there's the League talkin', an' I'm glad tae hear it from someone who isnae trapped on this ridge. It's easier said down there, though, than up here wi' the raptors circlin'.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    dig = {
      lines = {
        { id = "dg_default", text = "Old stonework an' old bones, an' the bones were older than the stone, which had the Prospector very excited. Somethin' huge lived an' died in these hills long before any dwarf set foot in them." },
      },
      choices = {
        { text = "Did you and the Prospector argue about it?", next = "dig_whelgar" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    dig_whelgar = {
      lines = {
        { id = "dw_default", text = "Every day, an' twice on rest days! He wanted the north trench an' I wanted the slope, an' I was right, as it happens, though bein' right is what got us all chased up a ridge." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "explorers_league" } } } },
    },

    ormer = {
      lines = {
        { id = "or_default", text = "So brave, an' he'd hate me sayin' it. He stood between the raptors an' the rest o' us wi' nothin' but a pick an' his own stubbornness, an' he lost friends down there he'll no' talk about." },
      },
      choices = {
        { text = "He doesn't seem to be holding up well.", next = "ormer_how" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ormer_how = {
      lines = {
        { id = "oh_default", text = "Angry, mostly, which is better than grievin' out loud, I suppose. He wants tae go back down an' kill every raptor in the Wetlands, an' if ye've a mind tae help him, he'll take it." },
      },
      choices = { { text = "Let me ask you about something else, Merrin.", next = "BACK" } },
    },

    tarrel = {
      lines = {
        { id = "ta_default", text = "Does he now? He's a weaver in Menethil, gentle as a summer rain an' about as much use in a fight. I've written him every week, an' when the letters stopped, I knew he'd be pacin' the harbour bridge." },
      },
      choices = {
        { text = "You came out here without him?", next = "tarrel_why" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    tarrel_why = {
      big = true,
      lines = {
        { id = "tw_default", text = "The League needed diggers, an' he's no digger, an' I couldnae have stood him watchin' me fret about him the whole time. We agreed I'd write an' he'd wait. A fine plan, it seemed, till the raptors came." },
        { id = "tw_warm", when = { disposition = { min = 65 } },
          text = "Truth be told, I wanted somethin' that was mine, a find wi' my name on it in the League's books. I'll no' tell Tarrel that, an' I'll thank ye no' tae either." },
      },
      choices = {
        { text = "Your work matters. He'll understand.", next = "BACK", reply = "He always has, bless him, an' that's half o' why I married him. I only hope I get the chance tae hear him say so again.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Some things are better kept from a husband.", next = "BACK", reply = "Is that so? Ye've no' met ma Tarrel, then, for he'll know the whole of it the moment he sees ma face, letter or no letter.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    heal = {
      lines = {
        { id = "he_default", text = "Would ye? He's over by the tents, the young one wi' the red beard, an' he's been very brave about it, which means he's been cursin' quietly all night." },
      },
      choices = {
        { text = "I'll see to him now.", next = "BACK", fx = { affinity = 2, standing = { menethil = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "Ye've been a true friend tae the League, an' tae me." },
    },
    grievance = {
      { id = "dp_gv", text = "Ye've been careless on the ridge, an' careless gets diggers killed." },
    },
    knows = { { id = "tp_knows", text = "This dig's mine, an' the hills round it, an' every bone we pulled out o' them. Ask." } },
    background = { { id = "tp_bg", text = "I'm a digger for the Explorers' League an' a weaver's wife, an' I'm better at the first than the second." } },
    advice = { { id = "tp_ad", text = "Never turn yer back on a quiet raptor, for a quiet one's a hungry one." } },
    explorers_league = { { id = "tp_league", text = "We dig where nobody else will, an' sometimes we find out why." } },
    _none = { { id = "tp_none", text = "Couldnae tell ye, I've been on this ridge too long. Ask in Menethil, if ye get back before me." } },
    grim_batol = { { id = "tp_grim_batol", text = "We dug as far east as we dared an' no further, because Grim Batol's past those hills. The League wanted samples, an' I told them tae fetch their own." } },
    uldaman = { { id = "tp_uldaman", text = "Uldaman's the dig every Explorer dreams o', down in the Badlands. They say the titans built it, an' if that's true, half o' what we think we know about dwarves might be wrong." } },
    magni = { { id = "tp_magni", text = "King Magni wants tae know where dwarves came from, an' he's payin' the League tae find out. I like a king wi' questions." } },
  },
}
