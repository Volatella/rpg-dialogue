-- The Dying Archaeologist: the last living man of Dorius Stonetender's unit, slumped by the Altar of Suntara in the Slag Pit. Voice: bibles/dying_archaeologist.md
local P = RPGDialogueAPI:Pack("rpgd.searinggorge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "dying_archaeologist", id = TODO_NPC("Dying Archaeologist"), name = "Dying Archaeologist",
  bible = "bibles/dying_archaeologist.md", role = "questgiver", tier = "quest",
  communities = { "searing_gorge_wilds", "explorers_league" }, temper = { "weary", "urgent" }, values = { "loyal", "dutiful" },
  notices = { "race", "light" },

  impression = {
    first = "He spent his dying breath asking me to help the others.",
    third = "{name} found a dying dwarf archaeologist of Dorius Stonetender's unit beside the Altar of Suntara in the Slag Pit.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye came back, friend, an' I'm glad of it. Sit, if ye can bear the heat, an' I'll talk while I can." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I've not got long, an' I'd rather not spend it on ye." },
    { id = "g_default", when = { ["not"] = { questDone = TODO_QUEST("Rise, Obsidion!") } }, text = "Forget about me, friend, and help the others, for I've not got long and they've got longer to suffer." },
    { id = "g_back", when = { metBefore = true }, text = "Ye came back, and I'm still here, more or less, which surprises me as much as it does ye." },
    { id = "g_freed", when = { questDone = TODO_QUEST("Release Them") }, text = "They're quiet now, the lads, and I can hear the fire again instead of their hammers. Thank ye for that." },
  },

  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf, from home, and I'd hoped one of us would come before the end. Tell Ironforge we found what we came for, and wish we hadn't." },
    { id = "n_light", cat = "light", when = { class = { "PRIEST", "PALADIN" } },
      text = "Don't waste yer prayers on me, friend, for I'm past mending. Save them for the lads at the altar, who need the peace more." },
  },

  start = "hello",
  nodes = {
    q4_thorius = {
      lines = {
        { id = "q4_thorius_l", text = "Kin, an' the steadier of the two, for Thorius stayed in Ironforge keepin' the museum in the Hall of Explorers while Dorius went off chasin' stones. Dorius wrote tae him every week, an' Thorius wrote back every week tellin' him tae come home." },
      },
      choices = {
        { text = "Will Thorius blame himself?", next = "q4_thorius2" },
        { text = "Sounds like Thorius was right to worry.", next = "BACK", reply = "Aye, he was, an' I'll no' be the one tae tell him so." },
        { text = "Let him rest a while. Ask ye another thing?", next = "BACK" },
      },
    },
    q4_thorius2 = {
      lines = {
        { id = "q4_thorius2_l", text = "Aye, he will, for that's his way, an' it'll do him nae good. If ye see him, tell him Dorius was proud tae the end an' never once said 'ye were right', which is the most Stonetender thing a dwarf could do." },
        { id = "q4_thorius2_dw", when = { race = "Dwarf" }, text = "Aye, he will, as any dwarf would, ye know that yerself. If ye see him, tell him Dorius was proud tae the end an' never once said 'ye were right', which is the most Stonetender thing a dwarf could do." },
      },
      choices = {
        { text = "I'll tell him, word for word.", next = "BACK", reply = "Good. Mind ye say it wi' a straight face, or he'll know I said it.", fx = { affinity = 1 } },
        { text = "I'm not sure he'll want to hear that.", next = "BACK", reply = "Maybe no', but he'll need tae, an' that's different." },
      },
    },
    q4_name = {
      lines = {
        { id = "q4_name_l", text = "My name? It doesnae matter much now, friend, an' it's on a list in the Hall of Explorers if anyone goes lookin'. Tell them one of Dorius's diggers held out tae the last, an' they'll know which list tae check." },
      },
      choices = {
        { text = "That's not much of a memorial.", next = "q4_name2" },
        { text = "Names matter. Yours does too.", next = "q4_name2" },
      },
    },
    q4_name2 = {
      lines = {
        { id = "q4_name2_l", text = "Ye're a stubborn one, I'll give ye that. But turn it round, now: what's yer own name, so I've somethin' tae say tae the lads when I see them again?" },
      },
      choices = {
        { text = "I'll give you my name. Tell them it was an honour.", next = "BACK", reply = "{name}, is it? I'll tell them, an' they'll be glad o' the company, wherever they are.", fx = { affinity = 2 } },
        { text = "Names are for the living. Save your breath.", next = "BACK", reply = "Hah. Fair enough, friend, though I've precious little breath left tae save.", fx = { affinity = -1 } },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, when = { ["not"] = { questDone = TODO_QUEST("Rise, Obsidion!") } },
          text = "I was with Dorius Stonetender's unit, digging for the Suntara Stones, and now I'm the only one left breathing, and not for long. The others are still working the altar, even dead, because the power of the Suntara won't let them stop." },
        { id = "h_justice", tags = { "news" }, when = { questActive = TODO_QUEST("Dwarven Justice") },
          text = "Thorius sent ye, didn't he, to see to Dorius's last wish? Then forget about me and free the others, for that's what he'd want and what I want too." },
        { id = "h_release", tags = { "news" }, when = { questActive = TODO_QUEST("Release Them") },
          text = "Northwest, in the hills above the cave, the Twilight's Hammer guard a relic. Bring it here and set it on the altar of Suntara, and the lads can finally lay down their tools." },
        { id = "h_obsidion", tags = { "news" }, when = { questActive = TODO_QUEST("Rise, Obsidion!") },
          text = "It was all a trap, friend, from the very start, and the traitor laughed while it closed on us. Kill him for us, and for Thorius, and kill the thing he's woken too." },
        { id = "h_obsidion_done", tags = { "news" }, when = { questDone = TODO_QUEST("Rise, Obsidion!") },
          text = "Ye did it, then, and the traitor's paid. I can go easy now, I think, though I've said that every hour since ye left." },
        { id = "h_horde", when = { faction = "Horde" },
          text = "Horde, are ye? A week ago I'd have reached for my pick, but I can't lift it now, and the dead at that altar don't care whose side ye're on." },
      },
      again = {
        { id = "h_again", text = "Mind, I may drift off in the middle o' yer question." },
        { id = "h_again2", text = "While I've still got breath for it, aye." },
      },
      choices = {
        { text = "What happened to your unit?", next = "unit" },
        { text = "That altar looks older than anything the Dark Irons ever built.", next = "altar" },
        { text = "Who betrayed you?", next = "traitor", when = { questDone = TODO_QUEST("Release Them") } },
        { text = "Let me tend your wounds.", next = "wounds" },
        { text = "Let me pray over you, at least.", next = "xpray", when = { class = { "PRIEST", "PALADIN", "SHAMAN" } } },
        { text = "What were the Suntara Stones?", next = "w9_stones" },
        { text = "Who is Thorius, to Dorius?", next = "q4_thorius" },
        { text = "What's your name? Someone should remember it.", next = "q4_name" },
        { text = "Rest easy now. Your men are free.", next = "END", when = { questDone = TODO_QUEST("Rise, Obsidion!") } },
        { text = "Rest. I'll see to your men.", next = "END", when = { ["not"] = { questDone = TODO_QUEST("Rise, Obsidion!") } } },
      },
    },

    w9_stones = {
      lines = { { id = "w9_stones_d", text = "Tablets from before the War of the Three Hammers, carved by dwarves who knew the mountain before it caught fire. Dorius believed they'd tell us how the Dark Irons and the rest of us came to be split, an' I believed Dorius, which is how I ended up here." } },
      choices = {
        { text = "Did you find any?", next = "w9_stones2" },
        { text = "Was it worth it?", next = "sa_worth" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    sa_worth = {
      lines = {
        { id = "sa_worth_1", text = "Dorius thought so, an' I followed Dorius intae this gorge, so I've nae right tae say otherwise now. Ask me again when I'm no' bleedin' in the dirt." },
      },
      choices = {
        { text = "Rest now. I'll not press you.", next = "BACK" },
      },
    },
    w9_stones2 = {
      lines = { { id = "w9_stones2_d", text = "A corner of one, the size of my hand, with three words on it I couldnae read. The Hammer took it off me the day they took the rest, an' I'd give my last breath tae know what those three words said." } },
      choices = {
        { text = "Maybe I'll find it for you.", next = "BACK", reply = "Then read it aloud at my grave, friend. That'll do for me." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    unit = {
      lines = {
        { id = "un_default", text = "We came into the Gorge with Dorius, good diggers all, and found the stones were real and the Dark Iron knew it. They took us at the Slag Pit, and they set the lads to work, and when the lads died they kept on working." },
      },
      choices = {
        { text = "Where is Dorius now?", next = "unit_dorius" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    unit_dorius = {
      lines = {
        { id = "ud_default", text = "Dead, I'd guess, or worse, for he went to fetch help and never came back. He'd a good heart, Dorius, too good for the people he trusted, and I'll not say more than that while I'm unsure." },
        { id = "ud_done", when = { questDone = TODO_QUEST("Dwarven Justice") },
          text = "Dead, ye say, and his last letter reached Thorius too late to save him. He went for help and found the traitor instead, and I'm sorry I ever doubted him." },
      },
      choices = {
        { text = "I'll make sure his last wish is kept.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },

    altar = {
      lines = {
        { id = "al_default", text = "Old stone, and holy to somebody, though not to us, and whatever power the Suntara hold, it binds anyone who works for it and doesn't let go. I can feel it pulling at me even now, like a cold hand on my collar." },
      },
      choices = {
        { text = "How does the relic help?", next = "altar_relic" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    altar_relic = {
      lines = {
        { id = "ar_default", text = "The Twilight's Hammer brought it here to bind the altar, so it should unbind it too, if ye set it right. I'm guessing, friend, but I'm a dying man and guessing's all I've got left." },
      },
      choices = {
        { text = "Then I'll take the relic, whatever it costs.", next = "altar_choice" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    altar_choice = {
      lines = {
        { id = "ac_default", text = "The Hammer will fight ye for it, so go with friends if ye have them. And if the relic does something else besides, then at least the lads will be free of it, and that's worth any risk to me." },
      },
      choices = {
        { text = "Their peace is worth the risk. I'll do it.", next = "BACK", reply = "Bless ye, friend, an' the lads will bless ye too, wherever they've gone. Go wi' the stone at yer back.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "I'll do it, but I'll keep the relic if it's useful.", next = "BACK", reply = "Keep it if ye must, but break whatever binds them first. I'll no' rest otherwise, an' I've no' long tae rest.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    traitor = {
      lines = {
        { id = "tr_default", text = "Lathoric the Black, he calls himself now, and he led us into it smiling, and then he called up Obsidion to guard what we'd dug. I'll not tell ye who he was before, friend, because that's for Thorius to hear first." },
      },
      choices = {
        { text = "That name Obsidion sounds like nothing I'd care to meet.", next = "traitor_obsidion" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    traitor_obsidion = {
      lines = {
        { id = "to_default", text = "A great thing of black stone and fire, raised out of the Slag Pit to stand guard for him. Kill Lathoric first if ye can, because I think the beast only wakes properly when its master calls." },
      },
      choices = {
        { text = "Lathoric dies for this. No mercy.", next = "BACK", reply = "Aye, an' I'll no' weep for him. Just mind the beast when its master falls.", fx = { align = { honor = -1 } } },
        { text = "He'll face Ironforge's justice if he yields.", next = "BACK", reply = "Aye, an' that's more than he gave us, an' more than I'd give him. But ye're a better soul than me, an' I'll no' argue.", fx = { align = { honor = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    wounds = {
      lines = {
        { id = "wo_default", text = "Kind of ye, but it's past bandages, friend, for the cut's deep and the heat's in it. Spend yer time on the living and on the lads at the altar, and I'll be well enough content." },
      },
      choices = { { text = "All right. I'll leave the bandages be.", next = "BACK", fx = { affinity = 1 } } },
    },

    xpray = {
      big = true,
      lines = {
        { id = "xp_default", text = "If ye must, then pray for the lads first, for they're still bound and I'm only dying. I was never much for temples, but I'd not mind a kind word said over me by someone who means it." },
      },
      choices = {
        { text = "I'll pray for all of you, bound and dying alike.", next = "BACK", reply = "Thank ye, friend. That's a kindness I'll carry wi' me, wherever I'm goin'.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Prayers won't free your lads. Steel will.", next = "BACK", reply = "Aye, maybe, an' I'll no' fault ye for that. Take the steel, then, an' free them.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "Ye're a good friend tae a dyin' dwarf, an' I'd have been proud tae dig beside ye." },
    },
    grievance = {
      { id = "dp_gv", text = "Ye've been cruel tae a dyin' man, an' there's no glory in that." },
    },
    background = { { id = "tp_ba", text = "A digger of the Explorers' League, and proud of it, though I'd have been prouder still to dig somewhere that didn't kill us." } },
    advice = { { id = "tp_ad", text = "Lathoric was the first to show us the way in, smilin' all the while, so mind whoever's too eager to lead ye, friend." } },
    magni = { { id = "tp_magni", text = "Tell the king, if ye ever see him, that the League died diggin' for him. I think he'd want to know." } },
    uldaman = { { id = "tp_uldaman", text = "I dug at Uldaman before this, an' I thought that was dangerous. I was wrong about a great many things." } },
    dark_iron = { { id = "tp_dark_iron", text = "The Dark Irons found us before we found anythin' worth findin'. Watch the ridges, friend, they're always watchin' back." } },
    blackrock_depths = { { id = "tp_blackrock_depths", text = "The Dark Irons have a whole city under the mountain, I've heard, with a forge that never cools. I'd have liked to see it, from a safe distance." } },
    _none = { { id = "tp_none", text = "I don't know, friend, and I've not the breath to guess." } },
  },
}
