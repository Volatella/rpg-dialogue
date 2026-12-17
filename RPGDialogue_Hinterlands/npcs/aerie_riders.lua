-- Aerie Peak's other folk: Doran Steelwing, a rider who'd rather be fighting trolls than standing about;
-- Kerr Ironsight, who watches the passes; and the Kindfeathers, Claira and Howin, who've lived in the keep
-- longer than most of its gryphons. Voice: bibles/aerie_riders.md
local P = RPGDialogueAPI:Pack("rpgd.hinterlands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "doran", id = TODO_NPC("Doran Steelwing"), name = "Doran Steelwing",
  bible = "bibles/aerie_riders.md", role = "soldier", tier = "service",
  communities = { "aerie_peak" }, temper = { "fierce", "blunt" }, values = { "brave", "loyal" },
  prejudice = { class = "WARLOCK", amount = 12, why = "Gryphon rider; his brother was burned out of the sky by an orc warlock over Grim Batol." },
  notices = { "class", "race" },

  impression = {
    first = "He'd rather be in the air over Jintha'Alor than anywhere else.",
    third = "{name} met Doran Steelwing, a Wildhammer of Aerie Peak with no love for the trolls of the Hinterlands.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hail, friend! Ye've flown hard against the Vilebranch, an' the riders o' the Peak remember it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Keep yer distance from the landin', an' keep out o' the way o' them that does the real fightin'." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "A warlock in Aerie Peak! Keep yer demon off the landin', or I'll throw it off myself." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "I flew against the Horde's warlocks in the Second War, an' I've no' forgotten. What d'ye want?" },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "Ye've flown against the Vilebranch an' brought nothin' foul back wi' ye. I'll drink wi' ye, but I'll no' sit wi' my back tae ye." },
    { id = "g_default", text = "Another face at the Peak. If ye're here tae fight trolls, ye're welcome, an' if ye're here tae sightsee, ye're in the way." },
    { id = "g_warrior", when = { class = "WARRIOR" }, text = "A warrior, by the look o' that shield! Good, we've trolls enough for everyone." },
    { id = "g_back", when = { metBefore = true }, text = "Back again? How many trolls this time? Round up, I won't check." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter. Good, for ye can drop a troll before he throws, an' that's the only kind o' troll I've any use for." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "An Ironforge dwarf, on foot as usual. We'll have ye in a saddle before ye leave, an' ye'll never look at a ram again." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A troll, in Aerie Peak, an' walkin' about free. I'll keep my hand off my hammer, but don't ask me tae smile." },
  },

  start = "hello",
  nodes = {
    w2_bird = {
      lines = {
        { id = "w2_bird_l", text = "Her name's Skyrender, an' she's bitten me more times than any troll's speared me. Agnar raised her from the egg, an' she chose me when I was sixteen by landin' on my head an' refusin' tae move." },
      },
      choices = {
        { text = "Has she ever saved your life?", next = "w2_bird2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w2_bird2 = {
      lines = {
        { id = "w2_bird2_l", text = "Twice over Jintha'Alor, once over the Overlook Cliffs, an' once in the stable when a Bronzebeard visitor tried tae pat her. That last one was his life, mind, no' mine. She's particular about who touches her." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    wing = {
      lines = {
        { id = "wg_default", text = "Six of us, when we're all whole, under Gryphon Master Talonaxe's eye. Kerr Ironsight spots for us from the wall, an' Guthrum Thunderfist keeps the birds fed an' shod, which is a harder job than mine." },
      },
      choices = {
        { text = "A rider's word should hold as fast as a gryphon's grip.", next = "BACK", reply = "Aye, it should, an' at the Peak it does. I've trusted my life tae that many a time.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Lie to the Vilebranch if it gets you past their spears.", next = "BACK", reply = "Lie tae trolls all ye like, but lie tae a rider once an' ye'll walk home from Jintha'Alor.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "And the Thane? Does he still fly?", next = "wing_thane" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    wing_thane = {
      lines = {
        { id = "wt_default", text = "Falstad? Every chance he gets, an' the council has tae near tie him tae his chair tae stop him. He flew in the Second War against the dragons o' the Horde, an' there's no' a rider here who wouldnae follow him off a cliff." },
      },
      choices = {
        { text = "A thane who flies with his riders has earned them.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    lodge = {
      lines = {
        { id = "lg_default", text = "Quel'Danil, aye, north an' east o' here. They were friends of ours once, an' now they'll put an arrow in anyone who comes near, dwarf or troll alike. We fly wide o' the place an' leave them tae their sulkin'." },
      },
      choices = {
        { text = "Grief makes poor neighbours of anyone.", next = "lodge_why" },
        { text = "Old friends who shoot at you aren't friends.", next = "lodge_why" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    lodge_why = {
      lines = {
        { id = "lw_default", text = "I'll no' pretend tae know their minds. Their homeland burned an' they've shut the door on the world since, an' the Thane says tae let them be until they open it. I'll tell ye this, though: they hate the trolls as much as we do." },
      },
      choices = {
        { text = "Then let them be, as the Thane says.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwar = {
      lines = {
        { id = "xw_default", text = "Hah! Now that's the right way round: ye hold them in place, an' we come down on their heads. Find me when the Thane next calls a muster, an' I'll ask for ye by name." },
      },
      choices = {
        { text = "Ask for me, and I'll be there.", next = "BACK", fx = { affinity = 2 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    dd_falling = {
      lines = { { id = "dd_falling_default", text = "Every rider falls once, an' most of us twice, an' a gryphon will dive after ye if it's a good one. The ones who fall a third time are usually showin' off, an' they don't get a fourth." } },
      choices = {
        { text = "Then I'll learn to respect the heights.", next = "BACK", reply = "Good, that's the first lesson, an' the cheapest one ye'll ever get. Off ye go, an' watch yer feet.", fx = { align = { order = 1 } } },
        { text = "Falling's quick. I'll take the risk for the view.", next = "BACK", reply = "Ha! Spoken like a rider who's no' been one long. Ye'd fit right in here, an' that's no' entirely praise.", fx = { align = { order = -1 } } },
        { text = "I have another question for you, Doran.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "My brother's gryphon was burned out o' the sky by an orc warlock's fire over Grim Batol, an' he fell wi' it. Tell me what ye want an' keep yer distance." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "Ye've killed enough trolls that I'll talk tae ye like a rider. Dinnae push yer luck, mind." },
        { id = "h_default", key = true,
          text = "Doran Steelwing. I fly for the Peak, an' I've spent more o' my life starin' down at Witherbark an' Vilebranch than I'd like tae count, an' not one o' them got any prettier for it." },
        { id = "h_dd_falling", when = { deathCause = "falling" },
          text = "Ye fell, didn't ye? I can always tell, for folk who've fallen look at a gryphon the way a drowned man looks at a boat." },
      },
      again = {
        { id = "h_again", text = "What else? Quick, now; I've a patrol over Jintha'Alor an' Skyrender's already pawin' the stones." },
        { id = "h_again2", text = "Aye? Out wi' it, the bird's gettin' restless." },
        { id = "h_again3", text = "Go on, then, but I'll no' promise a long answer." },
      },
      choices = {
        { text = "Why do you hate the trolls so much?", next = "hate" },
        { text = "What's it like riding a gryphon into a fight?", next = "flight" },
        { text = "Which tribe is worst?", next = "worst" },
        { text = "Where do you patrol?", next = "patrol" },
        { text = "Tell me about your gryphon.", next = "w2_bird" },
        { text = "Good hunting, Doran.", next = "END" },
        { text = "You fly with a wing of riders, I take it.", next = "wing" },
        { text = "High elves keep a lodge in these hills.", next = "lodge" },
        { text = "I'd stand a shield line under your gryphons any day.", next = "xwar", when = { class = { "WARRIOR", "PALADIN" } } },
        { text = "I fell off a cliff, Doran. Do riders ever fall?", next = "dd_falling", when = { deathCause = "falling" } },
      },
    },

    hate = {
      lines = { { id = "ha_default", text = "Because they've been throwin' spears at my kin since before I was born, an' they took the Hinterlands for their own long before we came. They want us gone, an' I want them gone, an' that's the whole of it." } },
      choices = {
        { text = "Is there no way to peace with them?", next = "hate_peace" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hate_peace = {
      big = true,
      lines = { { id = "hp_default", text = "Peace wi' folk who'd put ye on an altar? The Thane's tried talkin' once or twice, an' each time we buried the messenger." } },
      choices = {
        { text = "Then there's only the hammer left. Finish them.", next = "BACK", reply = "Aye, the hammer, an' I'll swing it gladly. The Vilebranch have had their chances, an' they spent 'em on altars.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Not all trolls are Vilebranch. Don't damn them all.", next = "BACK", reply = "No' all, aye, an' the Revantusk are proof o' that, even if it galls me. I'll keep my hammer for the Vilebranch.", fx = { align = { light = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    flight = {
      lines = { { id = "fl_default", text = "Like nothin' else in the world. The wind in yer beard, the bird's heart poundin' under ye, an' the trolls lookin' up just as ye come down on them. Ironforge can keep its tunnels." } },
      choices = {
        { text = "I'd like to try it someday.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    worst = {
      big = true,
      lines = { { id = "wo_default", text = "The Vilebranch, wi' their altars an' their priests, an' then the Witherbark close behind. The Revantusk on the coast mostly keep tae themselves, but they're Horde, an' that's reason enough tae watch them." } },
      choices = {
        { text = "The Revantusk leave you be. Leave them be.", next = "BACK", reply = "For now they do, an' I'll return the courtesy. But I'll keep one eye on their boats.", fx = { align = { order = -1 } } },
        { text = "Horde is Horde. Watch them closely.", next = "BACK", reply = "Aye, Horde's Horde, an' the Revantusk would turn on us the moment it suited 'em. I'll watch close.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    patrol = {
      lines = { { id = "pa_default", text = "South over the Overlook Cliffs, east tae the edge o' Jintha'Alor, an' back before the light goes. The Vilebranch have spears that reach higher than ye'd think, so we fly high an' come down fast." } },
      choices = {
        { text = "I'll keep that in mind.", next = "BACK", fx = { affinity = 1, trait = { cautious = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    quel_danil = { { id = "tp_qd", text = "The elves' lodge in the hills. They shoot at all comers these days, so we fly round it an' say nothin'." } },
    background = { { id = "tp_bg", text = "Born at the Peak, an' flyin' since I was tall enough tae reach a saddle. There's no' much more tae tell, unless ye want tae hear about the crashes." } },
    _none = { { id = "tp_none", text = "Don't know, don't care. Ask Fraggar, our shaman; he knows everythin' the spirits whisper." } },
  },
}

P:NPC {
  key = "kerr", id = TODO_NPC("Kerr Ironsight"), name = "Kerr Ironsight",
  bible = "bibles/aerie_riders.md", role = "soldier", tier = "service",
  communities = { "aerie_peak" }, temper = { "watchful", "dry" }, values = { "careful", "loyal" },
  notices = { "class", "stealth" },

  impression = {
    first = "She sized me up before I'd said a word.",
    third = "{name} met Kerr Ironsight, a watchful Wildhammer at Aerie Peak.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "I saw ye comin' a mile off, an' for once I was glad o' it. Come up, then." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I saw ye comin', an' I'd have been happier if ye'd turned round. What d'ye want?" },
    { id = "g_default", text = "I saw ye comin' up the path a good while ago, so don't look so surprised. What d'ye want?" },
    { id = "g_hunter", when = { class = "HUNTER" }, text = "A hunter. Ye've got the eyes for it, I'll give ye that, though mine are better." },
    { id = "g_back", when = { metBefore = true }, text = "Ye again. I watched ye fly in this time; ye sit a gryphon like a sack o' grain." },
  },

  notice = {
    { id = "n_bronze", cat = "race", when = { race = "Dwarf" },
      text = "Ye'll be the lost Bronzebeard I counted comin' up the pass this mornin'. Ye stopped twice tae catch yer breath, an' I'll say nae more about it." },
    { id = "n_party", cat = "travel", when = { party = { size = 3 } },
      text = "I counted yer whole company on the road, an' ye walk too close together. One good spear cast would find two o' ye." },
    { id = "n_stealth", cat = "stealth", when = { stealthed = true },
      text = "Ye can stop sneakin'. I've been watchin' that shadow move for the last minute." },
  },

  start = "hello",
  nodes = {
    w2_strange = {
      lines = {
        { id = "w2_strange_l", text = "A gnome in a flyin' contraption, coughin' smoke, who landed on the wall an' asked me the way tae Booty Bay. I pointed south. He took off north. I've no' seen him since, an' I've no' stopped wonderin'." },
      },
      choices = {
        { text = "Did you report him?", next = "w2_strange2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w2_strange2 = {
      lines = {
        { id = "w2_strange2_l", text = "I wrote him down, same as I write everythin' down. 'One gnome, airborne, lost, harmless.' Talonaxe read it an' laughed for a full minute, an' then he asked me tae count gnomes from now on. I've counted three." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    riders = {
      lines = {
        { id = "ri_default", text = "Better than they'd like. Doran Steelwing dives too early an' gets away wi' it, the young ones bank left when they're frightened, an' Talonaxe hasnae flown a patrol since Sharpbeak was taken, which tells ye all ye need." },
        { id = "ri_home", when = { questDone = TODO_QUEST("Saving Sharpbeak") }, text = "Better than they'd like. Doran Steelwing dives too early an' gets away wi' it, the young ones bank left when they're frightened, an' Talonaxe is flyin' again now Sharpbeak's home, an' the whole wing's the better for it." },
      },
      choices = {
        { text = "A scout should report only what they've truly seen.", next = "BACK", reply = "Aye, an' that's rarer than ye'd think. Half the riders here see trolls in every bush.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Exaggerate the troll numbers, and command sends more riders.", next = "BACK", reply = "An' then the real count comes in short, an' nobody believes ye again. No' clever, that.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you tell them what you see?", next = "riders_tell" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    riders_tell = {
      lines = {
        { id = "rtl_default", text = "I tell Talonaxe, an' he tells them louder. A watcher who lectures the riders finds himself watchin' alone, so I keep my count an' let the gryphon master do the shoutin'." },
      },
      choices = {
        { text = "A sensible division of labour.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    beyond = {
      lines = {
        { id = "by_default", text = "West, the road drops tae the Plaguelands an' on tae Hillsbrad, an' I like nothin' that comes up it. East it's hills an' troll ruins all the way tae the sea, wi' Skulk Rock an' its slimes in the middle an' Seradane up in the north." },
      },
      choices = {
        { text = "What's at Seradane?", next = "beyond_seradane" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    beyond_seradane = {
      lines = {
        { id = "bs_default", text = "Green dragons, round a great tree wi' a door in it that goes nowhere I can see. They were quiet for as long as anyone remembers, but they've turned on folk o' late, an' I mark it in my count as somethin' gone wrong." },
      },
      choices = {
        { text = "I'll keep well clear of it.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xrogue = {
      lines = {
        { id = "xr_default", text = "I saw the grass move where there was nae wind, an' I counted ye as one traveller, on foot, light step. Ye're good, I'll grant ye, but ye cast a shadow like anyone else." },
      },
      choices = {
        { text = "I'll mind my shadow next time.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhunter = {
      lines = {
        { id = "xh_default", text = "Look for where the birds go quiet, for that's where the trolls are. The wolves run the low hills an' the owlbeasts keep tae the thick trees, an' neither will trouble ye half as much as a Witherbark headhunter in the brush." },
      },
      choices = {
        { text = "Where the birds go quiet. Understood.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Kerr Ironsight. I watch the passes an' I count what comes up them, trolls an' travellers an' the odd lost Bronzebeard. Most days, nothin' gets past me." },
        { id = "h_dd_witherbark", when = { killed = { name = "Witherbark", min = 30 } },
          text = "I've watched ye from the air, workin' through the Witherbark villages, an' I counted for a while before I lost track. Ye fight like ye've a grudge, an' I'd no' want tae be the one ye're holdin' it against." },
      },
      again = {
        { id = "h_again", text = "Anythin' else? I've an eye on ye an' the other on that ridge, an' the ridge is winnin'." },
        { id = "h_again2", text = "Go on. I can listen an' watch at once, it's the talkin' that costs me." },
        { id = "h_again3", text = "Aye? Ask, an' I'll keep one eye on ye an' one on the road." },
      },
      choices = {
        { text = "How do you warn the Aerie when something's coming?", next = "ke_signal" },
        { text = "What have you seen lately?", next = "seen" },
        { text = "How did you get your name?", next = "name" },
        { text = "Do the passes ever stay quiet?", next = "quiet" },
        { text = "What do you watch for from the Horde?", next = "horde" },
        { text = "You must know every rider's habits by now.", next = "riders" },
        { text = "What lies beyond the passes you watch?", next = "beyond" },
        { text = "You never saw me come up the pass, did you?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "What would a hunter look for in these hills?", next = "xhunter", when = { class = "HUNTER" } },
        { text = "What's the strangest thing you've seen come up the pass?", next = "w2_strange" },
        { text = "Keep watching, Kerr.", next = "END" },
      },
    },
    ke_signal = {
      lines = {
        { id = "ke_signal_l1", narr = "She taps a battered horn hanging from her belt.", text = "Three short blasts for trolls, one long one for a stranger, an' a gryphon sent screamin' back tae the Aerie if it's worse than either. The Thane's riders can be in the air before the echo's done. We used tae light signal fires as well, but the Witherbark learned tae read them." },
      },
      choices = {
        { text = "The trolls learned to read your fires?", next = "ke_si_read" },
        { text = "What counts as worse than trolls?", next = "ke_si_worse" },
        { text = "Signals should be sent by the book, every time.", next = "ke_si_book", fx = { align = { order = 1 } } },
        { text = "A good watcher trusts her gut over any signal book.", next = "ke_si_gut", fx = { align = { order = -1 } } },
        { text = "Something else caught my eye.", next = "BACK" },
      },
    },
    ke_si_read = {
      lines = { { id = "ke_si_read_l1", text = "Aye, an' they're no' as daft as the Bronzebeards like tae think. One night they lit a fire o' their own on the north ridge, an' half the riders flew off tae chase smoke while a war party came up the south side. We use horns now, an' nobody's lit a fire since." } },
      choices = {
        { text = "Clever trolls. Dangerous ones.", next = "BACK", reply = "Clever enough tae respect, aye. I never said I didnae.", fx = { affinity = 1 } },
        { text = "Something else, then.", next = "BACK" },
      },
    },
    ke_si_worse = {
      lines = { { id = "ke_si_worse_l1", text = "A rider in black, once, on a horse that never seemed tae tire, comin' up the pass in the dark. He turned back the moment I raised the horn, an' nobody at the Aerie could tell me who he was or where he'd come from." } },
      choices = {
        { text = "Did you ever learn who he was?", next = "BACK", reply = "No, an' that's the bit that keeps me up at night.", fx = { affinity = 1 } },
        { text = "Let's leave it there.", next = "BACK" },
      },
    },
    ke_si_book = {
      lines = { { id = "ke_si_book_l1", text = "The Thane would like ye. The book's written in other watchers' blood, an' I follow it most days. Most days." } },
      choices = {
        { text = "And the other days?", next = "BACK", reply = "Those days, I'm still alive tae tell ye about it.", fx = { affinity = 1 } },
        { text = "I've another question.", next = "BACK" },
      },
    },
    ke_si_gut = {
      lines = { { id = "ke_si_gut_l1", narr = "One corner of her mouth twitches.", text = "Dinnae say that tae the Thane, but aye. The book tells ye what tae do once ye've seen a thing, an' the gut tells ye when tae look. I'd sooner stand a watch beside someone wi' a good gut than someone wi' a good memory." } },
      choices = {
        { text = "Your gut's kept you alive this long.", next = "BACK", reply = "That, an' a sharp eye, an' a sharper axe.", fx = { affinity = 1 } },
        { text = "Let's move on.", next = "BACK" },
      },
    },

    seen = {
      lines = { { id = "se_default", text = "Witherbark scouts in the trees below Shadra'Alor, more of them every week, an' Vilebranch fires at night over Jintha'Alor. Somethin' up there's makin' them bold." } },
      choices = {
        { text = "What do you think it is?", next = "seen_think" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    seen_think = {
      big = true,
      lines = { { id = "st_default", text = "Their priests, makin' bargains wi' things they shouldnae. Fraggar, our shaman, says the land's sick around their temples, an' I believe him, but the Thane wants proof before he sends riders." } },
      choices = {
        { text = "Don't wait for proof. Strike now.", next = "BACK", reply = "My heart says the same, an' my hammer's ready. But the Thane wants proof, an' he's the Thane.", fx = { align = { order = -1 } } },
        { text = "The Thane's right. Proof first, then riders.", next = "BACK", reply = "Aye, he is, an' I'll fetch it for him. Then the riders can fly, an' I'll be in front.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    name = {
      lines = { { id = "na_default", text = "My grandmother had it first, an' she could spot an eagle at a mile. I can only manage half a mile, but nobody's brave enough tae tell me I'm no' livin' up tae it." } },
      choices = {
        { text = "Half a mile is impressive enough.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    quiet = {
      big = true,
      lines = { { id = "qu_default", text = "Never, an' when they seem tae, that's when I watch harder. Some o' the young riders think I worry too much, an' I think they'll learn." } },
      choices = {
        { text = "Better too careful than dead.", next = "BACK", reply = "That's my thinkin' exactly, an' it's kept me breathin' through eleven years o' Vilebranch arrows. The young ones'll learn, if I have tae sit on 'em.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Some risk keeps you sharp. Let them learn.", next = "BACK", reply = "They'll learn, aye, the hard way, if they live through the lesson. I'd rather they learned from me.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    horde = {
      lines = { { id = "ho_default", text = "Wind riders from the troll village on the coast, mostly, an' the odd Forsaken poking about the ruins. They keep their distance an' so do we, but I count them all the same." } },
      choices = {
        { text = "Counting them is wise.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Aerie Peak born, Ironsight by blood. I watch, I count, an' I tell the Thane." } },
    _none = { { id = "tp_none", text = "I've no' seen that, an' if I've no' seen it, it didnae happen here." } },
  },
}

P:NPC {
  key = "claira", id = TODO_NPC("Claira Kindfeather"), name = "Claira Kindfeather",
  bible = "bibles/aerie_riders.md", role = "citizen", tier = "service",
  communities = { "aerie_peak" }, temper = { "warm", "chatty" }, values = { "kind", "nature" },
  notices = { "greenness", "pet" },

  impression = {
    first = "She speaks of the gryphons as if they were grandchildren.",
    third = "{name} met Claira Kindfeather, a warm old Wildhammer of Aerie Peak.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There ye are, dear! Come an' stand by me; Howin's wandered off again an' I've been missin' the company." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Say what ye need quickly, dear, for I've Howin tae find an' no time tae spare ye." },
    { id = "g_default", text = "Hello, dear! Come an' stand by me a moment; Howin's off wanderin' again an' I could do wi' the company." },
    { id = "g_back", when = { metBefore = true }, text = "There ye are again! Howin asked after ye, or I think he did; he was mumblin'." },
    { id = "g_pet", when = { pet = { type = "Beast" } }, text = "Oh, an' who's this? {pet}! What a lovely beast. Keep it away from the aviary, though, there's a dear." },
  },

  notice = {
    { id = "n_weary", cat = "weary", when = { durability = { max = 0.3 } },
      text = "Oh, look at the state o' ye, dear. Sit down a moment, an' then go an' see Harggan about those dents before ye go anywhere near a troll." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A wee gnome, all the way up here! Mind the gryphons, dear, for the young ones are curious an' they pick things up." },
    { id = "n_young", cat = "greenness", when = { maxLevel = 45 },
      text = "Ye're young tae be this far into the Hinterlands, dear. Mind the trolls, an' eat properly." },
  },

  start = "hello",
  nodes = {
    folk = {
      lines = {
        { id = "fk_default", text = "Every one, dear, an' most o' their mothers. Thulfram keeps the inn an' frets, Truk keeps the bar an' doesn't, an' Drakk an' Nioma squabble over leather like an old married pair, which Howin an' I find very funny." },
      },
      choices = {
        { text = "And the gryphon master?", next = "folk_talonaxe" },
        { text = "Who should a newcomer speak to first?", next = "folk_first" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    folk_talonaxe = {
      lines = {
        { id = "ft_default", key = true, text = "Talonaxe has a good heart under all that grumblin', an' he loves those birds more than his own beard. He's short wi' my Howin, but he's short wi' everyone, so we don't take it tae heart." },
      },
      choices = {
        { text = "Grumbling men are often the softest.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    folk_first = {
      lines = {
        { id = "ff_default", text = "The Thane, if he's in the hall, for it's only manners. After that, Guthrum Thunderfist at the roost, so the gryphons know yer face, an' then Thulfram for a bed before the riders take them all." },
      },
      choices = {
        { text = "Thank you, Claira. That's a good order.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    riders = {
      lines = {
        { id = "rd_default", text = "They listen because I feed them, dear, an' because I knew most o' them when they couldnae reach a stirrup. Doran's the fiercest an' Kerr's the most careful, an' I tell each tae borrow a little from the other." },
      },
      choices = {
        { text = "That's good counsel for any soldier.", next = "BACK", fx = { affinity = 1 } },
        { text = "Do they take it?", next = "riders_take" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    riders_take = {
      lines = {
        { id = "rt_default", text = "Not once, in all these years! But they come back from patrol an' sit by me anyway, so I'll keep sayin' it until one o' us gives in." },
      },
      choices = {
        { text = "My coin's on you, Claira.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xpet = {
      lines = {
        { id = "xp_default", text = "If the beast has manners, aye. Let {pet} meet them slow an' from the front, an' keep it away from the nestin' ledges, for a broody hen has nae patience at all. Killium at the stables will find it a quiet corner." },
      },
      choices = {
        { text = "Slow and from the front. I'll see to it.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xdwarf = {
      lines = {
        { id = "xdw_default", text = "A cousin, dear, never a stranger. Ye'll find us louder an' the air thinner, an' if a rider teases ye about caves, tease him back about fallin' off, because they all have." },
      },
      choices = {
        { text = "I'll remember that when the teasing starts.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ck_flew = {
      lines = {
        { id = "ck_flew_l", narr = "Her eyes go bright, an' she glances over tae see if Howin's listenin'.", text = "Did I ever! I was the fastest lass at the Peak once, dear, an' I flew a grey hen called Windsong over every hill between here an' the sea. That's how I met Howin, as it happens; he was a lad on foot at the bottom o' the cliffs, an' I very nearly landed on him." },
      },
      choices = {
        { text = "You nearly landed on Howin?", next = "ck_fl_howin" },
        { text = "What became of Windsong?", next = "ck_fl_wind" },
        { text = "The Peak needs its young folk at home.", next = "ck_fl_home", fx = { align = { order = 1 } } },
        { text = "Young folk should fly far while they can.", next = "ck_fl_far", fx = { align = { order = -1 } } },
        { text = "Let's talk about something else, Claira.", next = "BACK" },
      },
    },
    ck_fl_howin = {
      lines = { { id = "ck_fl_howin_l", text = "Flat on his back in the heather, dear, wi' a basket o' eggs he'd been sent tae fetch. Every egg broken, an' he looked up at me an' said I was the best thing that ever fell out o' the sky. I married him the next spring, an' he still tells the story at every feast." } },
      choices = {
        { text = "He sounds like he meant every word.", next = "BACK", reply = "He did, the old charmer, an' he still does.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ck_fl_wind = {
      lines = { { id = "ck_fl_wind_l", text = "She lived a long life an' a good one, an' when she grew too old tae fly, she sat on the high ledge an' watched the young ones go. Her granddaughter's in the aviary now, a cheeky thing wi' the same grey feathers, an' I bring her scraps when Talonaxe isnae lookin'." } },
      choices = {
        { text = "Your secret's safe from Talonaxe with me.", next = "BACK", reply = "Bless ye, dear. He'd scold me for a week.", fx = { affinity = 1 } },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    ck_fl_home = {
      lines = { { id = "ck_fl_home_l", text = "Aye, there's sense in that, an' my mother said the same tae me every time I flew off. Somebody has tae mind the nests an' feed the riders an' remember the old songs. I did my wanderin', then I came home an' did my mindin', an' I'm glad o' both." } },
      choices = {
        { text = "There's room in a life for both.", next = "BACK", reply = "There is, dear, if ye live long enough.", fx = { affinity = 1 } },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    ck_fl_far = {
      lines = { { id = "ck_fl_far_l", text = "That's what I'd have said at yer age, an' I did say it, loudly. See every hill an' every sea, dear, an' then come home an' tell the old folk all about it. The Peak will still be here; it always is." } },
      choices = {
        { text = "I'll come back and tell you, then.", next = "BACK", reply = "Ye'd better, dear. I'll have the kettle on.", fx = { affinity = 1 } },
        { text = "Something else, then.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Claira Kindfeather, an' that's my Howin over there, pretendin' he isnae listenin'. We've lived at the Peak longer than most o' the gryphons, an' we like tae watch the young riders come an' go." },
      },
      again = {
        { id = "h_again", text = "What else, dear? I've all the time in the world." },
        { id = "h_again2", text = "Go on, dear. Howin's only on his second lap, so there's nae hurry." },
        { id = "h_again3", text = "Aye? Ask away, I like the company." },
      },
      choices = {
        { text = "Did you ever ride a gryphon yourself, Claira?", next = "ck_flew" },
        { text = "Tell me about the gryphons.", next = "gryphons" },
        { text = "How long have you lived here?", next = "long" },
        { text = "What does Howin do all day?", next = "howin" },
        { text = "What do you think of the Thane?", next = "thane" },
        { text = "You must know everyone in the keep by now.", next = "folk" },
        { text = "The young riders seem to listen to you.", next = "riders" },
        { text = "Does a gryphon take to a stranger's beast?", next = "xpet", when = { pet = { type = "Beast" } } },
        { text = "An Ironforge dwarf must seem a stranger up here.", next = "xdwarf", when = { race = "Dwarf" } },
        { text = "Goodbye, Claira.", next = "END" },
      },
    },

    gryphons = {
      lines = { { id = "gr_default", text = "Oh, they're darlin's, every one, even the ones that bite. I remember Sharpbeak's mother when she was a chick, an' now Sharpbeak himself has gone missin', an' Talonaxe the gryphon master is beside himself." } },
      choices = {
        { text = "What happened to Sharpbeak?", next = "gryphons_sharp" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    gryphons_sharp = {
      big = true,
      lines = {
        { id = "gs_default", text = "The trolls took him, dear, up tae Jintha'Alor, an' some say he's lost an' we should stop riskin' riders on him. I say ye don't leave a bairn behind, feathers or no." },
        { id = "gs_home", when = { questDone = TODO_QUEST("Saving Sharpbeak") }, text = "He's home now, bless whoever fetched him, but there were plenty who said he was lost an' we should stop riskin' riders. I said ye don't leave a bairn behind, feathers or no." },
      },
      choices = {
        { text = "You're right. Nobody gets left behind.", next = "BACK", reply = "Bless ye, dear, I knew ye'd understand. We'll bring him home, every feather.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "One gryphon isn't worth a rider's life.", next = "BACK", reply = "Maybe no', dear, an' I'll no' send ye where ye'd die for him. But I'll never stop hopin'.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    long = {
      lines = { { id = "lo_default", text = "Since before the Horde came over the sea, dear, an' long before the Thane had his beard. We've seen riders go off tae war an' come back, an' some no' come back, an' the Peak's still here." } },
      choices = {
        { text = "It must have changed a lot.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    howin = {
      lines = { { id = "ho_default", text = "Walks, mostly, round an' round the keep, sayin' hello tae everyone. He says it keeps his legs young, an' I say it keeps him out o' my hair, an' we're both right." } },
      choices = {
        { text = "Sounds like a happy marriage.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    thane = {
      lines = { { id = "th_default", text = "Falstad? A good lad wi' a loud voice. I remember him fallin' off his first gryphon, though I'd thank ye no' tae mention it where he can hear." } },
      choices = {
        { text = "Your secret is safe with me.", next = "BACK", fx = { affinity = 1, trait = { discreet = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Born at the Peak, married at the Peak, an' I'll be buried at the Peak, though no' for a good while yet." } },
    _none = { { id = "tp_none", text = "I wouldnae know, dear. Ask Howin; he'll make somethin' up for ye." } },
  },
}

P:NPC {
  key = "howin", id = TODO_NPC("Howin Kindfeather"), name = "Howin Kindfeather",
  bible = "bibles/aerie_riders.md", role = "citizen", tier = "service",
  communities = { "aerie_peak" }, temper = { "cheerful", "chatty" }, values = { "friendly", "curious" },
  notices = { "race", "class" },

  impression = {
    first = "He said hello to me three times.",
    third = "{name} met Howin Kindfeather, who walks the halls of Wildhammer Keep greeting everyone he meets.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hello again! I remember ye, I'm almost sure of it, an' I remember I liked ye, too." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hello? Ah, it's you. I remember ye now, an' I rather wish I didnae, so say what ye need." },
    { id = "g_default", text = "Hello, hello! Have we met? No matter, we have now. Howin Kindfeather, at yer service." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again! I remember ye, I think. Ye've the look o' someone I've said hello tae." },
  },

  notice = {
    { id = "n_elf", cat = "race", when = { race = "NightElf" },
      text = "A night elf, at the Peak! Ye'll be the tallest thing in the keep that isnae a gryphon, an' I'll be tellin' everyone by supper." },
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "A mage, are ye? We've no' many here, so mind the riders dinnae ask ye tae light their pipes all evenin'." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A Bronzebeard! Come up from under the mountain tae see the sky, have ye? Lovely, isn't it?" },
  },

  start = "hello",
  nodes = {
    hk_fly = {
      lines = {
        { id = "hkt_default", narr = "He stops mid-step, which may be the first time today, and scratches his beard.", text = "Once, an' only the once! Claira took me up on Windsong when we were courtin', tae show me the Peak from the sky. I held on so tight the poor bird had feathers missin' for a week, an' I've kept both feet on the stones ever since." },
      },
      choices = {
        { text = "What did the Peak look like from up there?", next = "hk_view" },
        { text = "What did Windsong think of you?", next = "hk_wind" },
        { text = "Every Wildhammer ought to learn to ride. It's the clan's way.", next = "hk_way", fx = { align = { order = 1 } } },
        { text = "Let a dwarf keep his feet down if he likes.", next = "hk_ground", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hk_view = {
      lines = { { id = "hkview_default", text = "Like a toy keep on a toy mountain, an' I could see every door I'd ever said hello at. That was the only good bit, mind. The rest was wind in my teeth an' Claira laughin' so hard she nearly fell off herself." } },
      choices = {
        { text = "It sounds like a fine memory, all the same.", next = "BACK", reply = "It is now! It wasnae at the time.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hk_wind = {
      lines = { { id = "hkwind_default", text = "She thought I was a sack o' turnips that had learned tae scream, an' she wasnae wrong. After that she'd hiss at me every time I walked past the roost. I brought her a fish every mornin' for a month before she forgave me." } },
      choices = {
        { text = "A fish a day is a fair apology.", next = "BACK", reply = "It is for a gryphon! Claira wanted flowers, which was harder up here.", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hk_way = {
      lines = { { id = "hkway_default", text = "Aye, Talonaxe says the same, usually while lookin' straight at me. I'll grant ye the clan was built on wings. But a keep needs someone on the ground who knows where everyone's gone, an' that's my way." } },
      choices = {
        { text = "Then the ground is lucky to have you.", next = "BACK", reply = "Tell Talonaxe that, would ye? Loudly.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hk_ground = {
      lines = { { id = "hkground_default", text = "Thank ye! That's what I told my father, an' he didnae speak tae me for a season. Claira flies for the both of us in her stories, an' I walk for the both of us in the halls. It's a fair trade." } },
      choices = {
        { text = "It sounds like a good marriage, Howin.", next = "BACK", reply = "The best in the keep, an' I've met everyone in it.", fx = { affinity = 1 } },
        { text = "Something else is on my mind.", next = "BACK" },
      },
    },
    w2_claira = {
      lines = {
        { id = "w2_claira_l", text = "On the roost ladder, forty years back! I was climbin' up, she was climbin' down, an' neither of us would give way, so we stood on the same rung an' talked till the gryphons got hungry an' complained." },
      },
      choices = {
        { text = "Who gave way in the end?", next = "w2_claira2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w2_claira2 = {
      lines = {
        { id = "w2_claira2_l", text = "Neither! I climbed down wi' her, an' then back up wi' her, an' I've been walkin' beside her ever since. She says I followed her home like a lost chick. She's right, an' I'd do it again." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    rounds = {
      lines = {
        { id = "ro_default", text = "All of it, twice before noon! Up past the hall where the Thane shouts, round by Guthrum's roost, down tae Killium's stables, an' back by Harggan's forge for the warm. Every door has someone worth a hello behind it." },
      },
      choices = {
        { text = "What's the best stop on the way?", next = "rounds_best" },
        { text = "Anything odd on your rounds lately?", next = "rounds_odd" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    rounds_best = {
      lines = {
        { id = "rb_default", text = "The roost, when the chicks are hatchin', for there's nothin' in the world so cross as a new gryphon. After that it's Truk's bar, though I only look in, because Claira can smell ale on me from the far wall." },
      },
      choices = {
        { text = "She sounds like a fine lookout herself.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    rounds_odd = {
      lines = {
        { id = "rod_default", text = "Kerr's been up on the wall later than she used tae be, an' Fraggar's been starin' at the east as though it owes him money. When the watcher an' the shaman both go quiet, I'd say the trolls are up tae somethin'." },
      },
      choices = {
        { text = "You notice more than they'd guess.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xclaira = {
      lines = {
        { id = "xc_default", text = "She told ye that, did she? She tells everyone! Thirty years I've said good mornin' tae that dwarf, an' I've had four grunts an' a nod for it, an' I treasure the nod." },
      },
      choices = {
        { text = "A nod from Talonaxe is nearly a speech.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xdwarf = {
      lines = {
        { id = "xd_default", text = "Then ye've found one, cousin! Mind the ledges, for there's nae rail on half o' them, an' dinnae pet a gryphon wi'out askin' the rider. After that it's only stairs, an' ye've stairs in Ironforge." },
      },
      choices = {
        { text = "Stairs I can manage. Lead on.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhunter = {
      lines = {
        { id = "xh_default", text = "Gladly! The silvermane wolves run the hills just east o' the gate, an' the owlbeasts keep tae the trees further on. Drakk the leatherworker will bless ye for a clean owlbeast pelt, an' Agnar Beastamer knows the ground better than I do." },
      },
      choices = {
        { text = "East of the gate, then. Thank you, Howin.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Howin Kindfeather, an' I walk the keep every day, round an' round, sayin' hello tae everyone. Claira says I'm a nuisance, but she's smilin' when she says it." },
        { id = "h_dd_sharpbeak", tags = { "news" }, when = { questDone = TODO_QUEST("Saving Sharpbeak") },
          text = "Ye're the one who brought Sharpbeak home! Claira's no' stopped smilin' since, an' I've been round the keep twice tellin' everyone about it, which is two more times than usual." },
      },
      again = {
        { id = "h_again", text = "What else? I've a few more laps in me, an' half the keep still hasnae had its hello today." },
        { id = "h_again2", text = "Aye? I can talk an' walk on the spot, I've had the practice." },
        { id = "h_again3", text = "Go on, then. Claira says I never run out, an' she's right." },
      },
      choices = {
        { text = "Did you ever learn to fly a gryphon yourself?", next = "hk_fly" },
        { text = "Why do you walk the keep all day?", next = "walk" },
        { text = "Do you know all the gryphons?", next = "gryphons" },
        { text = "What's new at the Peak?", next = "news" },
        { text = "Who do you like best in the keep?", next = "best" },
        { text = "You must see the whole keep on your rounds.", next = "rounds" },
        { text = "I hear Talonaxe owes you a hello.", next = "xclaira", when = { heardLine = "claira.ft_default" } },
        { text = "A Bronzebeard could use a guide up here, Howin.", next = "xdwarf", when = { race = "Dwarf" } },
        { text = "Walk with me a while, and tell me where to hunt.", next = "xhunter", when = { class = "HUNTER" } },
        { text = "Where did you and Claira meet?", next = "w2_claira" },
        { text = "Enjoy your walk, Howin.", next = "END" },
      },
    },

    walk = {
      lines = { { id = "wa_default", text = "Because if ye stop walkin', ye stop, an' I'm no' ready tae stop. Besides, somebody has tae know where everyone is, an' it might as well be me." } },
      choices = {
        { text = "That's wise, Howin.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    gryphons = {
      big = true,
      lines = { { id = "gr_default", text = "Every one, by name an' by temper! Some o' the young riders think a gryphon's just a mount, an' I tell them a gryphon's a friend who lets ye sit on it." } },
      choices = {
        { text = "A gryphon's a friend. The riders should remember that.", next = "BACK", reply = "Aye, that's it exactly! Ye've a gryphon's heart, I can tell. Old Skyfang would've liked ye; he liked everyone who scratched behind his ears.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Gryphons are trained war mounts. Discipline matters more.", next = "BACK", reply = "Discipline matters, aye, but so does a kind word, an' I've seen which one keeps a rider alive. Ye'll learn.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    news = {
      lines = { { id = "ne_default", text = "Rhapsody Shindigger's been brewin' again, out east, an' Thulfram the innkeeper's complainin' about it, an' Truk at the bar is buyin' it on the quiet. Oh, an' the trolls are bein' trolls, but that's no' new." } },
      choices = {
        { text = "You really do know everything here.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    best = {
      lines = { { id = "be_default", text = "Claira, o' course, an' then Thulfram, because he gives me the end o' the loaf. Talonaxe I like least, because he never says hello back." } },
      choices = {
        { text = "Should I tell Talonaxe to say hello?", next = "best_stance" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    best_stance = {
      big = true,
      lines = { { id = "bs_default", text = "Oh, would ye? No, no, he'd only grumble at me more. Mind, a gryphon master has enough on his plate, so maybe I should let him be." } },
      choices = {
        { text = "Let him be. He's got the aviary to run.", next = "BACK", reply = "Aye, ye're right, he's got a hundred birds an' a hundred riders tae fret over. I'll leave him be, for now.", fx = { align = { honor = -1 } } },
        { text = "A hello costs nothing. He owes you one.", next = "BACK", reply = "It does, doesn't it? Maybe I'll say it first, an' see if he answers. Ye've given me courage.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Married tae Claira, which is the best thing I ever did, an' I've walked these halls ever since." } },
    _none = { { id = "tp_none", text = "I don't know that one! Ask Claira; she remembers the things I forget." } },
  },
}
