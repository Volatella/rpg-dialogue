-- Ironforge's people a paladin meets: the Hall of Mysteries, the Commons, the gates.
-- Voices: bibles/brandur.md, bibles/john_turner.md, bibles/jordan.md
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Brandur Ironhammer: paladin trainer; sends dwarves to Tiza Battleforge, humans to Rall.
P:NPC {
  key = "brandur", id = TODO_NPC("Brandur Ironhammer"), name = "Brandur Ironhammer", title = "Paladin Trainer",
  bible = "bibles/brandur.md", role = "trainer", tier = "service",
  communities = { "ironforge" }, temper = { "proud" }, values = { "pious", "brave" },
  prejudice = { class = "WARLOCK", amount = 14, why = "Paladin; fought Gul'dan's warlocks in the Second War and watched dwarves burn in fel fire." },
  spiritSensitive = true,
  notices = { "kit", "lock_shadow" },

  impression = {
    first = "He sends the Light's young ones off with a joke about beards.",
    third = "{name} met Brandur Ironhammer, who trains young paladins in Ironforge's Hall of Mysteries.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's yerself. The Light walks wi' ye these days, I can see it plain, an' I'm proud tae have had a hand in yer trainin'." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll teach ye, for the Light is no' mine tae withhold. But I'll be watchin' what ye do wi' it, every step." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "Stop there. I can smell the fel on ye from across the hall, an' I'll no' have it near my initiates." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "My brothers bled tae close the Dark Portal, an' here ye stand wi' the same filth on yer hands. Speak quick." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "Ye've stood in this hall a dozen times an' never once fouled it. I'll no' call ye friend, but I'll hear ye out." },
    { id = "g_hall", text = "The Light keep ye! Are ye here for trainin', or for the warm floor?" },
    { id = "g_human", when = { race = "Human", class = "PALADIN" }, text = "A human paladin up the mountain! Duthorian Rall down in Stormwind will want ye home by supper." },
  },

  notice = {
    { id = "n_kit", cat = "kit", place = "before", when = { class = "PALADIN", durability = { max = 0.25 } },
      text = "Yer plate's in a shameful state. A paladin's armor is a promise tae the people behind ye, so mend it." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The Light's gone quiet in me since ye stepped onto this floor, like a hound that's smelled somethin' it doesnae like. I'll no' turn ye away, but I'll no' offer ye a blessin' either, for I doubt it'd take." },
  },

  start = "hello",
  nodes = {
    opn_crusade = {
      lines = {
        { id = "opn_crusade_q", text = "Some o' the Silver Hand's own went over tae the Scarlet Crusade after Uther fell, an' I trained alongside one or two. They burn the dead an' a fair few o' the livin' with 'em, by the stories comin' south, so tell me what ye make o' them." },
      },
      choices = {
        { text = "A paladin who breaks his oath should lose the right to the Light.", next = "BACK", reply = "Aye, an' many have, for the Light doesnae answer a liar for long.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Oaths bend in war. The Light understands what has to be done.", next = "BACK", reply = "The Light understands, aye, but it doesnae forget, an' neither should ye.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Someone has to hold Lordaeron. At least they're fighting.", next = "opn_crusade_r_admire", fx = { align = { order = 1 }, opinion = { scarlet_crusade = "admire" } } },
        { text = "They're zealots, and they shame the Light.", next = "opn_crusade_r_hate", fx = { affinity = 1, align = { order = -1 }, opinion = { scarlet_crusade = "hate" } } },
        { text = "I pity them. Grief made them that way.", next = "opn_crusade_r_pity", fx = { trait = { kind = 1 }, opinion = { scarlet_crusade = "pity" } } },
        { text = "They'd burn me on sight, Brandur. I know where I stand.", next = "opn_crusade_r_hate", when = { race = "Scourge" }, fx = { opinion = { scarlet_crusade = "hate" } } },
        { text = "I haven't seen enough to judge.", next = "BACK" },
      },
    },
    opn_crusade_r = {
      lines = {
        { id = "opn_crusade_r_default", text = "Then keep yer eyes open when ye go north, an' judge 'em by what they do tae the farmers, no' by what they shout." },
      },
      choices = {
        { text = "Let me take this another way, Brandur.", next = "BACK" },
      },
    },
    opn_crusade_r_admire = {
      lines = {
        { id = "opn_crusade_r_admire", text = "Fightin', aye, an' I'll grant 'em that much. But a paladin's no' measured by how hard he swings; he's measured by who he spares, an' they've stopped sparin' anyone." },
      },
      choices = {
        { text = "Let me ask you about something else, Brandur.", next = "BACK" },
      },
    },
    opn_crusade_r_hate = {
      lines = {
        { id = "opn_crusade_r_hate", text = "Hard words, an' I've thought 'em myself on a bad night. Just mind ye don't hate 'em the way they hate everyone else, or ye're halfway tae wearin' the tabard." },
      },
      choices = {
        { text = "Let me take this another way, Brandur.", next = "BACK" },
      },
    },
    opn_crusade_r_pity = {
      lines = {
        { id = "opn_crusade_r_pity", text = "Aye, that's the right of it, an' it's the hardest thing tae hold ontae when one o' them's comin' at ye wi' a torch. Hold ontae it anyway." },
      },
      choices = {
        { text = "Let me take this another way, Brandur.", next = "BACK" },
      },
    },
    xpt_brandur = {
      big = true,
      lines = { { id = "xpt_brandur_default", text = "Heal them before they ask, an' never tell them they'd have died without ye, because they'll know, an' that does more than any lecture. If they still strut after that, put a wee bit o' salt in their ale." } },
      choices = {
        { text = "I'll tell them plainly when they're wrong. Friends should.", next = "BACK", reply = "Plain's honest, an' I'll no' fault it, but mind ye pick yer moment, because a dwarf told he's wrong in front o' his mates will dig in deeper out o' spite.", fx = { align = { honor = 1 } } },
        { text = "Quiet hints work better. Let them think it was their idea.", next = "BACK", reply = "Ha, ye've a sly streak for a paladin, an' I like it, because I've been lettin' my students think my ideas were theirs for thirty years.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Anythin' that tells folk tae be kind tae each other gets along fine wi' me, whatever name it answers to. The priests'll argue the details, but I've never seen a sermon stop a trogg." } },
      choices = {
        { text = "Every faith that guards the weak walks the same road.", next = "BACK", reply = "That's how I see it. The priests up the stair could stand tae hear it from one o' Elune's folk more often.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Elune is not the Light, and the difference matters.", next = "BACK", reply = "Maybe it does, an' I'll no' pretend tae know the moon as well as ye do, but I've never yet seen a difference that stopped a kindness.", fx = { align = { order = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "That a shield's for others first an' yerself second, an' that holdin' a line is a kind o' prayer. My young ones learn the same from warriors, mind, for there's no paladin alive who couldnae use a lesson in standin' firm." } },
      choices = {
        { text = "A shield is for others first. I believe that.", next = "BACK", reply = "Then ye've the heart o' a paladin already, whatever's on yer tabard, an' my young ones could do worse than watch how ye hold a line.", fx = { align = { light = 1 } } },
        { text = "My shield is for me. Others can carry their own.", next = "BACK", reply = "That's a lonely way tae fight, an' a short one usually, so I hope someone's carryin' a shield for ye when ye find out why.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "In a clean kill an' a fair one, aye, for the Light doesnae ask ye tae spare the boar, only tae waste nothin' an' gloat over nothin'. The best hunters I've known were quiet about it, an' grateful." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "In a clean kill an' a fair one, aye, for the Light only asks ye tae waste nothin' an' gloat over nothin'. An' yer {pet} is a blessin' too, if ye treat it like one, for the Light made the beasts as surely as it made us." },
      },
      choices = {
        { text = "I'll hunt cleanly, and waste nothing.", next = "BACK", reply = "The Light will see it, even if the boar doesnae thank ye. Bring the hide home whole, an' eat the meat wi' a grateful heart.", fx = { align = { light = 1 } } },
        { text = "A hunt's a hunt. I'll leave the Light to priests.", next = "BACK", reply = "Fair enough, the priests have plenty tae do, but ye'll find the Light walks the hills whether ye've asked it along or no'.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Both ask for discipline, an' both will burn ye if ye don't have it. I've fought beside mages in the Second War, an' I'll trust one who keeps their head over a paladin who doesnae." } },
      choices = {
        { text = "Discipline is everything. I'll keep my head, Brandur.", next = "BACK", reply = "Good, because I've seen what happens tae mages who lose it, an' I'd rather no' see it again, least of all in my own city.", fx = { align = { order = 1 } } },
        { text = "Discipline is a cage. Real power comes from letting go.", next = "BACK", reply = "Letting go is how the Dalaran lot ended up in the history books for all the wrong reasons, so hold on a wee bit tighter, if ye'd oblige me.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "The Light judges what ye do, no' what ye wield, an' I've seen some o' yer sort hold a line when braver souls ran. Still, I've buried too many friends tae fel tae welcome it at my table." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "The Light judges what ye do, no' what ye wield, an' I've seen warlocks hold a line when braver souls ran. But I'll be honest wi' ye, the Light in me goes cold wi' that demon standin' a pace from my table, for I've buried too many friends tae fel tae welcome it here." },
      },
      choices = {
        { text = "Then judge me by what I do, Brandur. I'll prove it.", next = "BACK", reply = "I will, gladly, an' I hope ye prove it, because nothin' would please me more than tae be wrong about fel in front o' my students.", fx = { align = { light = 1 } } },
        { text = "The Light has its uses. So does the darkness.", next = "BACK", reply = "That's the kind o' talk that's put a few o' my friends in the ground, so ye'll forgive me if I keep my hammer handy while we talk.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "All the time, an' that's how ye know we both care about it! Rohan says the Light's a thing tae be understood, an' I say it's a thing tae be lived, an' we've been arguin' the point over ale for twenty years wi'out either o' us winnin'." } },
      choices = {
        { text = "Rohan's right. Faith must be understood before it's wielded.", next = "BACK", reply = "Och, ye've joined his side, have ye, an' now I'll never hear the end o' it, so dinnae tell him ye said that, I beg ye.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "You're right, Brandur. Faith is lived, not studied.", next = "BACK", reply = "Ha, ye've a good head on ye, an' I'll be tellin' Rohan ye said so at supper, an' then I'll watch his beard go all prickly.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else, Brandur.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "The Light has use for anyone who does right by their neighbours, an' I've known a rogue or two who did more good in the dark than a dozen paladins in the open. Mind ye, I've known a few who did the opposite, so I'll keep one eye on the candlesticks all the same." },
      },
      choices = {
        { text = "I'll do right by my neighbours, Brandur.", next = "BACK", reply = "Then the Light will do right by ye, an' I'll be glad tae see ye at my door whenever ye like, though ye'll knock first, I hope.", fx = { align = { light = 1 } } },
        { text = "Right and wrong depend on who's paying.", next = "BACK", reply = "That's the sort o' answer that ends wi' a rogue at the bottom o' the canal, so I'd find a better paymaster if I were you.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_pt_brandur", tags = { "news" }, when = { party = { class = "PALADIN" } },
          text = "There's a paladin in yer company, I see, an' {companion} wears it well, beard or no beard. Mind ye keep them humble; the young ones forget the Light shines on the whole company, no' just whoever's holdin' the hammer." },
        { id = "h_default", text = "Brandur Ironhammer, an' I train the Light's young ones here in Ironforge. When they're ready I send the dwarves on tae Tiza Battleforge an' the humans tae Duthorian Rall in Stormwind, for the Light's no' fussy about beards." },
        { id = "h_dwarf", when = { race = "Dwarf", class = "PALADIN" },
          text = "Ye've a dwarf's stubbornness an' a paladin's oath. That's a fine pair, as long as the oath wins the arguments." },
        { id = "h_other", when = { ["not"] = { class = "PALADIN" } },
          text = "Ye're no' one o' mine, but ye're welcome in the Hall all the same. Mind the mages, though; they bite." },
        { id = "h_noble", when = { class = "PALADIN", minLevel = 40 },
          text = "Look at ye, all plate an' purpose! I'll own it, I get a wee bit jealous, an' Tiza says that's my weakness. I'm workin' on it." },
        { id = "h_priest", when = { class = "PRIEST" },
          text = "Ye've come in robes! Ye're in the right hall, then. High Priest Rohan's along the way, pacin' as he does; tell him Brandur sent ye, an' he'll pretend tae know who that is." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage come tae see a paladin? The Light an' the arcane get along better than folk think, if ye don't mind a lecture on the subject." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "I fought Gul'dan's warlocks in the Second War an' watched good dwarves burn in their green fire. Whatever ye want from the Order, ye'll ask for it from where ye stand." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "Ye again. I'll give ye a straight answer, for ye've earned that much, but my hammer's never far from my hand." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "I'll speak wi' ye, because the Light turns nobody away, but I can feel the cold comin' off ye, an' I'll no' pretend I'm comfortable." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Ye swing an axe, I see! The Light loves a strong arm as much as a strong heart, an' ye'd be welcome among my young ones." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Ye've the high snows on ye, hunter! The Light shines on the high snows as well as on the Hall, an' I'd no' be surprised if it walks wi' ye out there." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "Ye've the wild about ye, druid! The Light's no' fussy about beards, an' I'm told nature's no' fussy about fur or skin, so we've that in common." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "A rogue in the Hall o' Mysteries! Dinnae worry, the Light's no' fussy about who comes in, though it's a wee bit fussy about who goes out wi' the candlesticks." },
      },
      again = {
        { id = "h_again", text = "Anythin' else? The Light's patient, but my students aren't." },
        { id = "h_again2", text = "My students can drill without me a wee while, so fire away." },
      },
      choices = {
        { text = "Train me.", next = "BUSINESS", when = { class = "PALADIN" } },
        { text = "Who's Tiza Battleforge?", next = "tiza" },
        { text = "How did dwarves come to the Light?", next = "light" },
        { text = "What does a paladin owe the Light, trainer?", next = "owe", when = { class = "PALADIN" } },
        { text = "The Light isn't the only power in the mountain.", next = "shaman", when = { race = "Dwarf", class = "SHAMAN" } },
        { text = "How do the Light and the arcane get along?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Is there anything the Light refuses to forgive, Brandur?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "What can a warrior learn from your paladins, Brandur?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Does the Light have a place in the hunt, Brandur?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Do paladins and priests ever argue about faith, Brandur?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Do you think the Light and Elune get along, Brandur?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Does the Light have any use for rogues, Brandur?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "How do I keep a paladin humble, sir?", next = "xpt_brandur", when = { party = { class = "PALADIN" } } },
        { text = "Farewell.", next = "END" },
      },
    },
    tiza = {
      lines = {
        { id = "tz_default", key = true, text = "Tiza's one o' our most respected. She gives the young ones the Tome o' Divinity, then sends 'em tae help someone who cannae repay it, an' her husband Muiredon tests the rest." },
      },
      choices = {
        { text = "How does he test them?", next = "tiza_muiredon" },
        { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "tome_of_divinity" } } },
      },
    },
    tiza_muiredon = {
      lines = {
        { id = "tm_default", text = "In the field, though he's laid up just now. He an' Narm Faulk went spyin' on the Dark Irons south o' Helm's Bed Lake an' only Muiredon came back walkin', an' still the Senate wants proof they're there at all." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "dark_iron" } } } },
    },
    light = {
      lines = {
        { id = "li_default", text = "From the humans, {g:lad|lass}. The Silver Hand took a few o' us in after the Second War, an' more after the Third, when it needed hands. We brought hammers; they brought prayers." },
      },
      choices = {
        { text = "And now?", next = "light_now" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    light_now = {
      lines = {
        { id = "ln_default", text = "Now Ironforge trains its own, here in the Hall, wi' the same oaths an' better beer." },
      },
      choices = {
        { text = "What do you make of the Scarlet Crusade?", next = "opn_crusade" },
        { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    owe = {
      lines = {
        { id = "ow_default", text = "Everythin' ye've got, an' it'll ask for it at the worst moment, usually when ye're tired an' the fella in front o' ye has an axe. The oath doesnae care that ye're tired; that's why it's an oath." },
        { id = "ow_hand", when = { origin = "dwarf_silver_hand" },
          text = "Ye know the answer already, for yer family took the oath after the Second War, when the Silver Hand came recruitin' through the Ward. Everythin' ye've got, an' the Hand's gone now, so ye owe it on yer own." },
        { id = "ow_human", when = { race = "Human" },
          text = "Everythin' ye've got, same as us. Ye'll have heard it said grander in Stormwind, but Duthorian Rall an' I agree on that much, an' we agree on very little." },
      },
      choices = {
        { text = "The oath comes before my own life.", next = "BACK", reply = "That's the heart o' it. But live a good long while first, for the oath gets more use from a livin' paladin.", fx = { align = { light = 1 }, affinity = 2 } },
        { text = "The oath serves people. When it doesn't, I'll choose people.", next = "BACK", reply = "That's a dangerous thought, an' maybe a true one, an' I've had it myself on the bad days, so just make sure it's people ye're choosin', an' no' yerself.", fx = { align = { order = -1 } } },
        { text = "And when I fail it?", next = "owe_fail" },
      },
    },
    owe_fail = {
      lines = {
        { id = "of_default", text = "Then ye get up an' take it again, an' ye don't make a song about it. Every paladin in this Hall has knelt an' started over at least once, an' the ones who say they havenae are fibbin'." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { affinity = 1 } } },
    },
    shaman = {
      big = true,
      lines = {
        { id = "sm_default", text = "So I'm told, an' now I'm hearin' it from ye. I'll no' call it heresy, for the Light never said it was alone in the world, but I'll ask ye plain: when the stone talks tae ye, does it ever tell ye tae be kind?" },
        { id = "sm_listener", when = { origin = "dwarf_stone_listener" },
          text = "Ye're the one they talk about in the Mystic Ward, the lass or lad wi' an ear tae the walls. I'll no' call it heresy, but I'll ask ye plain: does the stone ever tell ye tae be kind?" },
      },
      choices = {
        { text = "The stone doesn't judge. That's why I trust it.", next = "BACK", reply = "Maybe that's a comfort, an' maybe it's a lack, for I'd want somethin' that tells me when I've done wrong, but I'll no' judge yer stone for it.", fx = { align = { light = -1 }, affinity = -1 } },
        { text = "Kindness is mine to bring. The stone gives strength.", next = "BACK", reply = "That's a fine answer, an' it means ye'd make a decent paladin if ye ever got tired o' talkin' tae rocks, so keep bringin' it.", fx = { align = { light = 1 }, affinity = 2 } },
        { text = "I have another question for you, trainer.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "The Light's servants hear plenty in this hall, an' I've kept my ears open. Ask me about any o' this." },
    },
    background = { { id = "tp_bg", text = "I'm a paladin o' the Silver Hand an' a trainer in the Hall. I've sent more young ones up tae Tiza than I can count, an' I can count." } },
    advice = { { id = "tp_ad", text = "Mend yer armor before ye pray. The Light hears ye either way, but the troll's quicker." } },
    tome_of_divinity = { { id = "tp_tome", text = "Tiza teaches the Tome o' Divinity here an' Rall teaches it in Stormwind. It's the same book, just in different accents." } },
    holy_light = { { id = "tp_holy_light", text = "The Light's a plain thing at heart: ye stand up for folk who cannae stand up for themselves, an' ye mean it. The rest is sermons, an' I give a few o' those too." }, { id = "tp_holy_light2", when = { class = "PALADIN" }, text = "Ye know it already, I'd wager, in yer arms when ye swing an' in yer chest when ye stand fast. The Light's no' a book; it's a beard that grows on the inside." } },
    scourge = { { id = "tp_scourge", text = "The dead are the Light's oldest enemy an' its plainest, an' there's nae question which side ye're on. Every paladin o' this hall will see the north sooner or later." } },
    silver_hand = { { id = "tp_silver_hand", text = "Uther's order did right by the world until the plague, an' there's still a few o' them scattered through the Hinterlands an' the north. Them as are left are worth ten men each." } },
    scarlet_crusade = { { id = "tp_scarlet_crusade", text = "Zealots, an' good men gone sour wi' grief. They fight the dead, aye, but they've started burnin' the livin' too, an' that's no' the Light I teach." } },
    _none = { { id = "tp_none", text = "That's no' a matter for the Hall o' Mysteries. Ask up in the Commons." } },
  },
}

-- John Turner: always in Ironforge, always collecting for the Stormwind orphans.
P:NPC {
  key = "john_turner", id = TODO_NPC("John Turner"), name = "John Turner",
  bible = "bibles/john_turner.md", role = "citizen", tier = "quest",
  communities = { "ironforge" }, temper = { "steady" }, values = { "kind", "generous" },
  notices = { "wealth", "lock_stones" },

  barks = { { id = "b_orphans", text = "Spare a thought for the orphans of Stormwind! A thought, a copper, anything at all!" } },
  impression = {
    first = "He asks help for Stormwind's orphans before he asks your name.",
    third = "{name} met John Turner, who runs the Stormwind orphanage with his wife and gathers supplies for it in Ironforge.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are, my good friend! The orphans of Stormwind speak of you, you know, and I'm always glad to see a kind face." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. I'll ask you again about the orphans, as I ask everyone, though I expect I know your answer already." },
    { id = "g_orphans", text = "Friend! Have you a moment for the orphans of Stormwind?" },
    { id = "g_back", when = { metBefore = true }, text = "Back again! The orphans thank you for your attention, though they'd thank you more for linen." },
  },

  notice = {
    { id = "n_rich", cat = "wealth", when = { money = { min = 500000 } },
      text = "You've a heavy purse, if you don't mind my saying so. I mind saying it, but I say it anyway, because it's for the children." },
    { id = "n_lock_healthstone", cat = "lock_stones", when = { carrying = { 5512, 19004, 19005, 5511, 19006, 19007, 5509, 19008, 19009, 5510, 19010, 19011, 9421, 19012, 19013 } },
      text = "That's a healthstone, isn't it, that green one in your pack? One of the orphans saw a warlock's stone in Stormwind and asked me whose life was inside it, and I didn't have an answer, so please keep it out of sight." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Afraid? No, they'd ask you a hundred questions and want to see you call lightning. A few of the older ones lost parents to the orcs, though, and I'd want to tell them first that not every shaman ends up a warlock in a wolf pelt. The Church would want that said gently." } },
      choices = {
        { text = "Tell them gently. I'd gladly visit and answer kindly.", next = "BACK", reply = "Thank you, truly, because they'd remember a gentle answer from you far longer than any lesson I could give them about the war.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "They'll learn the difference themselves. I won't soften it.", next = "BACK", reply = "Perhaps they will, but some of them still wake shouting in the night, and I'd hoped you might be the one to show them that not every shaman is the same.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Not that I know of, for your people look after their own, and I admire them for it. The children I care for are mostly the war's leftovers, and some of them would love to meet someone who can turn into a cat." } },
      choices = {
        { text = "Then I'll visit them. Every child deserves a little wonder.", next = "BACK", reply = "They'd be over the moon, I promise you, and the little ones would ask whether you can turn into a bear before you've got your coat off.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "My people come first. Stormwind should tend its own.", next = "BACK", reply = "I understand, and your people do look after their own very well, but our children could use a little of that care, if you ever find you have some to spare.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Half of them, at least, and they practise with broom handles in the yard until Stephanie takes the brooms away. A good many of their fathers were soldiers who never came home, so I suppose it's natural, though it breaks my heart a little." } },
      choices = {
        { text = "Tell them a warrior's first duty is to protect.", next = "BACK", reply = "I tell them so, and they nod and then hit each other with broom handles anyway, but hearing it from a real warrior might help.", fx = { align = { light = 1 } } },
        { text = "Tell them a warrior fights to win, nothing more.", next = "BACK", reply = "That's a hard thing to teach a child who lost his father to a war somebody else won, so I think I'll keep that lesson for when they're older.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Oh, they'd love it, for most of them have never been outside the city walls, and a bear is as good as a dragon to them. If you're ever in Stormwind, come to the orphanage and tell them a story; Stephanie might even let you keep your boots on." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "More than anything, for most of them have never been outside the city walls, and a bear is as good as a dragon to them. If you bring your {pet} to the orphanage, they'll never forget it, though I'd keep it away from the little ones' sweets." },
      },
      choices = {
        { text = "I'll visit, and bring the gentlest story I have.", next = "BACK", reply = "Then I'll tell them you're coming, and they'll talk of nothing else for a week, so do come, and bring the bear story if you have one.", fx = { align = { light = 1 } } },
        { text = "I've no time for children, John. I'm sorry.", next = "BACK", reply = "I understand, adventuring keeps a person busy, but if you ever find a spare afternoon in Stormwind, the door's always open.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "It would, and I've seen it. The children lost so much in the wars that anything bright and harmless feels like a gift, and a mage who takes the time to show them is a better mage for it." } },
      choices = {
        { text = "I'll go and show them something bright and harmless.", next = "BACK", reply = "They'll love it, and they'll talk about it for months, so make it something with sparks and nothing that sets the curtains alight, please.", fx = { align = { honor = 1 } } },
        { text = "I've no time for children's games. Coin will have to do.", next = "BACK", reply = "Coin will help, I won't pretend otherwise, and I'm grateful for it, but a little light in their eyes is worth more than you'd think.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = { { id = "xlock_default", text = "Coin is coin, and the children need it badly. What worries me is the children, who've seen enough of shadows already, so give if you like, but give quietly." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I think coin is coin, and the children need it badly, though I'd rather your demon didn't watch me drop it in the box, if it's all the same to you. What worries me is the children, who've seen enough of shadows already, so give if you like, but don't ever bring that thing near the orphanage." },
      },
      choices = {
        { text = "I'll give quietly, John, and keep my shadows away.", next = "BACK", reply = "Thank you, and I'll see it goes to bread and blankets and nothing that frightens anybody, which is the best use I know for coin.", fx = { align = { light = 1 } } },
        { text = "Shadows will find them anyway. Better they learn to face them.", next = "BACK", reply = "Maybe they will, but not from me, and not while they're small enough to need a night's sleep without nightmares.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "You'd hardly believe how much, because most of them lost their fathers to the Second War or the plague, and a paladin is something to look up to. I can't promise they'll behave, but I can promise they'll remember you." } },
      choices = {
        { text = "Then I'll visit them in Stormwind. Every child deserves someone to look up to.", next = "BACK", reply = "You'd make their whole month, and some of them would follow you to the door and try to carry your hammer, so be ready for that.", fx = { align = { light = 1 } } },
        { text = "I'm no hero for children. They need parents, not paladins.", next = "BACK", reply = "They do need parents, and that's what breaks my heart, but until they have them, a kind face in armour isn't such a terrible thing.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else, John.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Goodness, a real paladin! The Church sends a few of your sort to the orphanage now and then, and the boys follow them about for weeks after, wanting to be just like them." },
        { id = "h_default", text = "John Turner, at your service. My wife Stephanie and I run the orphanage in Stormwind, and I come up to Ironforge every month to gather supplies. I'm usually here, mind; it's a long month." },
        { id = "h_stephanie", when = { heardLine = "stephanie.h_tome" },
          text = "You've met Stephanie! How is she, and is she tired? She's always tired, poor thing, so tell her I've nearly got the supplies together, as I always have." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "Your people are generous, once they've decided you're not a fool. It took them a year to decide about me, and I'm still not sure about some of them." },
        { id = "h_linen", tags = { "news" }, when = { questActive = TODO_QUEST("The Tome of Divinity"), race = "Dwarf" },
          text = "Is that linen you've brought? Bless you, friend; Stephanie can make ten shirts out of that, eleven if the boys stand still." },
        { id = "h_priest", when = { class = "PRIEST" },
          text = "You're a priest, aren't you? Would you say a word for the children the next time you're in the Cathedral? Children always notice who prays for them." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "Oh, a mage! The orphans back in Stormwind love a bit of magic, and if you ever pass that way, a small light show would mean more to them than coin." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "I won't ask what you carry with you, but I'll ask you to keep it away from the collection box, if you would." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "You're a fighter! The children at the orphanage would be thrilled to hear it, for half of them want to grow up to be one." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "You've a bow on your back, I see. The children would love to hear about the beasts you've seen, if you're ever passing through Stormwind." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid from Teldrassil! You've come a long way, and I hope you'll forgive me for asking whether you'd spare a thought for Stormwind's orphans." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A dwarf shaman! I'd heard there were some now. The children in Stormwind would never believe me, so I suppose I'll have to bring them one of you someday." },
      },
      again = {
        { id = "h_again", text = "Stay a while. I've time, plenty of it, and a cart that won't fill." },
        { id = "h_again2", text = "I'll be here, friend, as the whole of Ironforge will tell you, for another month at least." },
      },
      choices = {
        { text = "How are the children?", next = "children" },
        { text = "You always seem to be here.", next = "always" },
        { text = "Where do the children come from?", next = "where" },
        { text = "Ironforge seems an odd place to collect for orphans.", next = "why_if" },
        { text = "I came out of Lordaeron myself.", next = "refugee", when = { origin = "human_lordaeron_refugee" } },
        { text = "I could pray with them, back in Stormwind.", next = "pray", when = { class = "PRIEST" } },
        { text = "I grew up on the canal docks myself.", next = "canals", when = { race = "Human", class = "ROGUE" } },
        { text = "Would a little magic really cheer the orphans?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Would coin from someone like me taint the orphans, John?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "I'd wager the orphans all want to become warriors, John.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Would the orphans really want to hear hunting stories?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Would the orphans really want a paladin to visit them?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Are there kaldorei children among Stormwind's orphans?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Would the orphans in Stormwind be afraid of a shaman?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good luck, John.", next = "END" },
      },
    },
    children = {
      lines = { { id = "c_default", text = "They're growing out of everything we give them, which is good news, really. It's just expensive good news." } },
      choices = {
        { text = "What do they need most?", next = "need" },
        { text = "Ha. I'll keep them in mind.", next = "BACK", reply = "Thank you, and if you see Stephanie in Stormwind, tell her I'm still asking, so she doesn't think I've forgotten the boots.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Best not to take in more children than you can feed.", next = "BACK", reply = "And which of them would you send back, then, because I've looked at every face and I couldn't choose a single one.", fx = { align = { light = -1 } } },
      },
    },
    need = {
      lines = {
        { id = "nd_default", text = "Linen, always linen. Stephanie sews their shirts, and there are more tradesmen about than ever, buying up every bolt before I can get to it." },
      },
      choices = {
        { text = "I'll keep an eye out for linen.", next = "BACK", fx = { affinity = 2, trait = { generous = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    always = {
      lines = {
        { id = "al_default", text = "Every month! I do come up every month; it's only that the months have been very close together this year." },
      },
      choices = {
        { text = "Very close.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "You miss her, I think.", next = "miss" },
      },
    },
    miss = {
      lines = {
        { id = "mi_default", text = "Terribly. Stephanie writes that she's fine, and she always writes that, which is how I know to hurry home." },
      },
      choices = {
        { text = "Then hurry, John.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    where = {
      lines = {
        { id = "wh_default", text = "Most lost their parents to the Scourge, these last years; some to the war before that. They don't talk about it much, and we don't make them." },
      },
      choices = {
        { text = "That's a kindness.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    why_if = {
      lines = {
        { id = "wi_default", text = "Dwarves are generous once they've decided you're not a fool, and Ironforge has wool, linen and coin that nobody's asked for twice yet." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    refugee = {
      lines = {
        { id = "rf_default", text = "Then you know where most of mine come from. Lordaeron's children came south with nothing, and some of them still have nothing but us." },
      },
      choices = {
        { text = "Thank you for them.", next = "BACK", reply = "Thank you for saying it, and I'll tell them a traveller remembered them, because they don't hear that nearly often enough.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Ironforge has enough mouths to feed without Lordaeron's.", next = "BACK", reply = "Maybe it does, and I'm grateful to every dwarf who's given anyway, but the children didn't choose where they were born or where the plague came.", fx = { affinity = -1, align = { light = -1 } } },
      },
    },
    pray = {
      lines = {
        { id = "pr_default", text = "Would you? They'd like that very much. Bring something sweet with you, because prayers go down easier with something sweet." },
      },
      choices = {
        { text = "I will.", next = "BACK", reply = "Then I'll tell them to expect you, and I'll make sure they're washed, which is something of a miracle in itself.", fx = { affinity = 2, align = { light = 1 }, trait = { kind = 1 } } },
        { text = "I'll bring the sweets, but you can keep the prayers.", next = "BACK", reply = "Fair enough, the sweets are the part they'll remember anyway, and I'll say the prayers myself when you've gone.", fx = { align = { light = -1 } } },
      },
    },
    canals = {
      lines = {
        { id = "ca_default", text = "Did you, now? Then you know where half my children would be without Stephanie, and where some of them go when they run off anyway. I won't ask how you learned your trade, but I'll ask you to steer any little ones you meet toward our door." },
        { id = "ca_pick", when = { origin = "human_canal_pickpocket" },
          text = "You've the quick hands of a canal child; I've had a few of those through the orphanage, and each of them lifted my purse in the first week. Did anybody ever take you in?" },
      },
      choices = {
        { text = "I'll send them your way.", next = "BACK", reply = "Thank you, and if you see a ragged little one near the canals who looks hungry, a word about the orphanage might keep them out of worse company.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "Some of them are better off on the streets, John.", next = "BACK", reply = "Some of them think so, and they're wrong, and I've buried enough of them to know it, so please don't tell them that if you meet them.", fx = { align = { order = -1 }, affinity = -1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "John Turner, of the Stormwind orphanage: Stephanie's husband, collector of linen, and the most persistent man in Ironforge." } },
    advice = { { id = "tp_ad", text = "Ask twice. Most people say no the first time out of habit." } },
    tome_of_divinity = { { id = "tp_tome", text = "The young paladins bring Stephanie linen as part of their training, and it's the best thing the Church ever started." } },
    varian = { { id = "tp_varian", text = "The children ask after the King every week, as if I'd know more than the town criers. I tell them he'll come home, because they need to hear it, and I pray it isn't a lie." } },
    bolvar = { { id = "tp_bolvar", text = "Highlord Bolvar visited the orphanage once and let the boys hold his shield, which nearly flattened two of them. They've talked about nothing else for a month." } },
    scourge = { { id = "tp_scourge", text = "Some of our children came south from Lordaeron with nobody but strangers to carry them. They don't talk about the north, and I don't ask." } },
    holy_light = { { id = "tp_holy_light", text = "The Light is a warm meal and a dry bed for a child who had neither yesterday. If the sermons don't get to that, they're only noise." } },
    _none = { { id = "tp_none", text = "No idea! But the orphans of Stormwind could use your help." } },
  },
}

-- Jordan Stilwell: the Church's smith, outside the Gates of Ironforge.
P:NPC {
  key = "jordan", id = TODO_NPC("Jordan Stilwell"), name = "Jordan Stilwell",
  bible = "bibles/jordan.md", role = "blacksmith", tier = "quest",
  communities = { "ironforge" }, temper = { "steady" }, values = { "pious", "honest" },
  notices = { "paladin", "craft", "lock_armor" },

  impression = {
    first = "He speaks of his faith the way smiths speak of good iron.",
    third = "{name} met Jordan Stilwell, a smith who serves the Church of the Holy Light at his anvil outside Ironforge's gates.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's good to see you again, friend. Come in by the anvil and warm yourself, for the Light's work goes easier in good company." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. The anvil's warm enough for anyone, I suppose, but I've hammers on order and little time for talk today." },
    { id = "g_gate", text = "It's cold out here by the gates, but it's warmer by the anvil, so come closer." },
    { id = "g_fist", when = { questActive = TODO_QUEST("The Test of Righteousness") }, text = "You're here about the hammer? Good; bring me what I asked for and I'll do the rest." },
  },

  notice = {
    { id = "n_paladin", cat = "paladin", when = { class = "PALADIN" },
      text = "You carry a paladin's hammer. I trained for it once, before my father's forge called me home, and now I make the hammers instead of swinging them. It's a different sort of prayer." },
    { id = "n_smith", cat = "craft", when = { profession = "Blacksmithing" },
      text = "A smith! Show me your hands, then. Those are good burns, and honest ones." },
    { id = "n_lock_armor", cat = "lock_armor", when = { class = "WARLOCK", aura = { 687, 696, 706, 1086, 11733, 11734, 11735 } },
      text = "That's demon hide you've wrapped yourself in, and I can see it creep where the light touches it. I've a paladin's breastplate on this anvil, and I'll not have the two of them in the same light, so stand back while I finish." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I forge for anyone defending the Alliance, and the Church has never told me otherwise. Some of the brothers would want me to ask what powers your arm before I sharpen your axe. I've decided I don't need to know, so long as you swing it at the right things." } },
      choices = {
        { text = "Then I'll swing it for the Alliance, and the Light can judge.", next = "BACK", reply = "That's an answer I can forge for, and the brothers would accept it too, so hand it here, and I'll put a good edge on it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "My arm's my own. The Light needn't weigh in on it.", next = "BACK", reply = "Your arm's your own, I'll grant you, and I'll sharpen it all the same, but I'll say a quiet word over it whether you like it or not.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "It's the only kind I'm any good at, so I hope so. Every blade I make goes to someone defending something, and I like to think the Light sees the care in that." } },
      choices = {
        { text = "Honest work done well is worship enough.", next = "BACK", reply = "My father used to say the same, standing in this very cold, and I'm glad to hear it from someone outside the Church.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "A blade is still a blade, whatever prayer goes into it.", next = "BACK", reply = "I'd never pretend otherwise, but I'd rather the blade that defends somebody was made with care, and care is a kind of prayer.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "I forge for anyone who comes to the anvil, for the Light doesn't ask to see a tabard before it warms the iron. A hunter's arrowhead needs a fine edge and a true weight, and I've learned to make both out here in the cold." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "I forge for anyone who comes to the anvil, and a hunter's arrowhead needs a fine edge and a true weight, which I've learned to make out here. I'll make a ring for your {pet}'s collar, too, if you like." },
      },
      choices = {
        { text = "Blessed steel will serve me well, then.", next = "BACK", reply = "It will, and I'll put a little extra into your arrowheads, because the Light should be there when you're out in the cold alone.", fx = { align = { light = 1 } } },
        { text = "Just the steel, please. I'll skip the blessing.", next = "BACK", reply = "As you like, and I'll not be offended, though I'll admit the prayer's free and I say it anyway while the iron's hot.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Not often, for the Church tends to look at your sort sideways. Still, I've seen rogues fight the Scourge as bravely as any knight, and if you want an honest edge on your blades, I'll give you one." } },
      choices = {
        { text = "An honest edge for honest work. I'll use it well.", next = "BACK", reply = "It'll be the best edge I can give, and I'll pray it only ever finds the throats of the Scourge and their kind.", fx = { align = { honor = 1 } } },
        { text = "Your edge will open the right throats, whoever's they are.", next = "BACK", reply = "I'll ask you not to tell me whose, then, and take your blade elsewhere, because my prayers aren't going into that kind of work.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = { { id = "xlock_default", text = "I don't know, and that's why I'm asking you to step back. Every piece I forge for the paladins carries a prayer, and I'll not risk a prayer on a guess." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I don't know, and with your demon standing this close to the anvil I'd rather not learn today, so I'll ask you both to step back. Every piece I forge for the paladins carries a prayer, and I'll not risk a prayer on a guess, nor on the heat that's coming off that thing." },
      },
      choices = {
        { text = "I'll step back, Jordan. Your prayers deserve respect.", next = "BACK", reply = "Thank you, truly, because most of your sort wouldn't have cared, and I'll forge a little easier knowing you're mindful of it.", fx = { align = { light = 1 } } },
        { text = "If a prayer can't withstand me, it's a weak prayer.", next = "BACK", reply = "Perhaps, but I'm not willing to test it on a paladin's hammer, so step back from the anvil, please, before we fall out.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Every morning, before the fire's hot, for a hammer made without a prayer is just iron, and a paladin deserves better than iron. My friend Bosch Verigan used to laugh at me for it, and then he'd stand quiet while I finished, and I miss that more than I can say." } },
      choices = {
        { text = "A prayer at the anvil is a good habit. Keep it, Jordan.", next = "BACK", reply = "I will, and I'll tell Bosch's memory you said so, because he'd have pretended to grumble and secretly been pleased.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Good steel holds without prayer. The work speaks for itself.", next = "BACK", reply = "It holds without prayer, yes, I'll grant that, but it holds better with one, at least in my experience, and I'm not changing my habits now.", fx = { align = { light = -1 } } },
        { text = "Let me see your wares, Jordan.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "I don't know, and I won't find out on a hammer meant for the Church. Stormwind's mages and the Cathedral have always kept a polite distance, and I think there's wisdom in that, even if I couldn't tell you exactly why." },
      },
      choices = {
        { text = "Then I'll keep my distance from your anvil.", next = "BACK", reply = "I'm grateful, truly, and it's nothing personal, only that a blessed hammer is a fussy thing and I've never known how it takes to arcane hands.", fx = { align = { order = 1 } } },
        { text = "The Light and the arcane can share a room.", next = "BACK", reply = "Perhaps they can, and I've seen them do it in the Cathedral district, but I'd rather not experiment with steel meant for someone's life.", fx = { align = { order = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Jordan Stilwell. I serve the Church of the Holy Light the only way I know: at the anvil, while my wife Daphne keeps our farm in Westfall." },
        { id = "h_fist", tags = { "news" }, when = { questActive = TODO_QUEST("The Test of Righteousness") },
          text = "This hammer will carry the name of my friend Bosch Verigan, and it'll go to a paladin worthy of it, which I hope is you." },
        { id = "h_daphne", when = { questDone = TODO_QUEST("The Tome of Valor") },
          text = "You stood with Daphne at the farm? She wrote to me that you were brave and she was braver, and that sounds just like her." },
        { id = "h_priest", when = { class = "PRIEST" },
          text = "A priest of the Church, which has been good to Daphne and me. If you're ever on the Westfall coast, look in on her; she'll put you to work." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "The Church sends me paladins, and you're no paladin. What are you after, then, near my anvil?" },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "I'll ask you to keep your distance from the blessed metal, friend, for the anvil's gone cold since you walked up, and I'd not like to bless it again." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "You've a hunter's quiver. I'll forge you arrowheads if you need them, and bless the steel while I'm at it." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid. Nature's work and the Light's work aren't so far apart, I think, though you'll find my hammer louder than your groves." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "A mage. I work blessed steel here, so please don't cast near the anvil, because I've never known what the arcane does to a blessing." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "You carry a totem. I serve the Light at my anvil, and I'll admit I don't know what you serve, but your hands look like they've worked, so we may have more in common than the Church would think." },
      },
      again = {
        { id = "h_again", text = "The fire's in no hurry, and neither am I." },
        { id = "h_again2", text = "I can listen and hammer at once, so don't mind the noise." },
      },
      choices = {
        { text = "Who was Verigan?", next = "verigan", when = { any = { { questActive = TODO_QUEST("The Test of Righteousness") }, { questDone = TODO_QUEST("The Test of Righteousness") } } } },
        { text = "Most smiths would work inside the gates.", next = "outside" },
        { text = "Where did you learn your craft?", next = "learned" },
        { text = "Tell me about Daphne.", next = "daphne" },
        { text = "So you trained as a paladin once.", next = "paladin_path", when = { class = "PALADIN" } },
        { text = "Let me see your wares.", next = "BUSINESS" },
        { text = "Do you forge for warriors, or only the faithful?", next = "warrior", when = { class = "WARRIOR" } },
        { text = "Does the Church's smith not deal with rogues?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Could my presence harm blessed metal, Jordan?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Do you forge for hunters as well as the faithful?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "I'd guess you pray at your anvil, Jordan.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Can work at the anvil count as prayer?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Does the arcane spoil a blessing, Jordan?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Would the Light's smith forge for a shaman, Jordan?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Stay warm, Jordan.", next = "END" },
      },
    },
    verigan = {
      lines = { { id = "v_default", text = "He was an old friend and a good man, the kind you name things after so people keep asking who he was. That's the whole point of it." } },
      choices = {
        { text = "What kind of man was he?", next = "verigan_who" },
        { text = "Then I'll remember him.", next = "BACK", reply = "Then he'd be glad, and so am I, because a name remembered is the best memorial a good man could ask for.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Names fade, however many things you put them on.", next = "BACK", reply = "Eventually, but not while I'm alive to keep stamping his on my hammers, so I'll keep reminding people as long as I can.", fx = { align = { light = -1 } } },
      },
    },
    verigan_who = {
      lines = {
        { id = "vw_default", text = "He was a dwarf of the Silver Hand, and the best friend a human smith ever had in Ironforge. He'd have laughed at a hammer with his name on it." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    outside = {
      lines = {
        { id = "ou_default", text = "The cool mountain air, Duthorian tells people. The truth is I like to see the road, because people come up it needing things, and I like to meet them halfway." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    learned = {
      lines = {
        { id = "le_default", text = "From my father first, at a keep in Silverpine. Then from Bailor Stonehand in Thelsamar, who taught me what a dwarf's forge can do that a man's can't." },
      },
      choices = {
        { text = "Silverpine is a long way from Ironforge.", next = "keep" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    keep = {
      big = true,
      lines = {
        { id = "kp_default", text = "My father was smith to Baron Silverlaine's keep, back when we lived in Pyrewood. When the keep went foul, Daphne and I ran with nothing, and my father's hammer is still lying in the stables there." },
      },
      choices = {
        { text = "And your father?", next = "father" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    father = {
      lines = {
        { id = "fa_default", text = "The Scourge took him. He always said that hammer was enchanted and I laughed at him for it, and I'd give anything to laugh at him again." },
      },
      choices = {
        { text = "I'm sorry, Jordan.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Maybe someone will fetch it back.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
      },
    },
    daphne = {
      lines = {
        { id = "dp_default", text = "My wife. She keeps our farm on the Westfall coast while I'm up here, with the Defias prowling the Longshore. She writes that she's killed a few, and I believe her." },
      },
      choices = {
        { text = "You left her all on her own?", next = "daphne_why" },
        { text = "Let me ask you about something else.", next = "BACK", fx = { learn = { "defias", "westfall" } } },
      },
    },
    daphne_why = {
      lines = {
        { id = "dw_default", text = "I came north to work with the dwarves for a while, and she told me to go. You'd understand if you met her, because nobody wins an argument with Daphne." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    paladin_path = {
      lines = {
        { id = "pp_default", text = "I was going to be, until my father's forge needed me more than the Order did. Seeing what you do now, I'm a little envious, though only a little." },
      },
      choices = {
        { text = "The Order's loss.", next = "BACK", fx = { affinity = 2 } },
        { text = "You serve it anyway.", next = "BACK", reply = "In my way, I suppose, and it's kind of you to see it, though I still feel the cold more than any paladin ever should.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Your father's forge mattered more than any vow would have.", next = "BACK", reply = "Mother said so, and I believe her most days, though I still wonder now and then what the vow would have been like.", fx = { align = { order = -1 } } },
      },
    },
    warrior = {
      lines = {
        { id = "wa_default", text = "I forge for whoever stands between the Alliance and its enemies, and the Light doesn't ask me to check. A paladin's hammer gets my prayers along with the steel, but yours gets the same steel." },
      },
      choices = {
        { text = "Keep the prayers. The steel's what counts.", next = "BACK", reply = "Fair enough, the steel's the part that'll save you, but I'll say a word over it anyway, because I can't seem to help myself.", fx = { align = { light = -1 } } },
        { text = "I'll take the prayers too, if you're offering.", next = "BACK", reply = "Gladly, and I'll make sure the edge is as good as the prayer, because neither does much good without the other.", fx = { align = { light = 1 }, affinity = 2 } },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I'm a smith and the son of a smith, and a paladin who never was. I make the hammers for the ones who are.", next = "learned" } },
    advice = { { id = "tp_ad", text = "Look after your tools and they'll look after you. My father said that about hammers, then lent his best one to a cousin and never saw it again." } },
    tome_of_divinity = { { id = "tp_tome", text = "Faith first, then the hammer, and Rall's right about that. Being a smith, I'd put it the other way round, if he'd let me." } },
    westfall = { { id = "tp_westfall", text = "My Daphne keeps the farm there. She's a stubborn woman, and I married her for it." } },
    defias = { { id = "tp_defias", text = "Daphne fights them at our own door. Stormwind's advisors took a good deal longer to notice them than she did." } },
    holy_light = { { id = "tp_holy_light", text = "The Light is like good iron: honest, plain, and better for the hammering. I pray at the anvil, mostly, since it's where I do my best listening." } },
    bolvar = { { id = "tp_bolvar", text = "The Highlord is a fair man and a soldier first, and the Church trusts him. If he holds the throne until the King is found, Stormwind could do far worse." } },
    scourge = { { id = "tp_scourge", text = "I've seen smiths come down from the north who'd forged for Lordaeron's armies, and they don't speak of what they saw. The plague took their kingdom, and they're still forging as if they could win it back." } },
    _none = { { id = "tp_none", text = "I couldn't say, I'm afraid. I only know hammers and prayers." } },
  },
}
