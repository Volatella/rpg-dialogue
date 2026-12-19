-- Jern Hornhelm: the Explorers' League's man in Thelsamar. Voice: bibles/hornhelm.md
local P = RPGDialogueAPI:Pack("rpgd.lochmodan")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "lm_jern", id = TODO_NPC("Jern Hornhelm"), name = "Jern Hornhelm",
  bible = "bibles/hornhelm.md", role = "questgiver", tier = "quest",
  communities = { "thelsamar" }, temper = { "steady", "sharp" }, values = { "dutiful", "practical", "loyal" },
  notices = { "kit", "race" },

  impression = {
    first = "He worries about Ironband like a column that won't add up.",
    third = "{name} met Jern Hornhelm, the Explorers' League's contact in Thelsamar, who sends reports north and powder south.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my friend! Come, tell me about the dig, an' I'll pour ye an ale while ye do." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Tell me about the dig, if ye must, an' then be on yer way." },
    { id = "g_default", text = "I'm Jern Hornhelm, o' the Explorers' League. If ye've come from the dig, I'll want tae hear about it before ye've sat down." },
    { id = "g_back", when = { metBefore = true }, text = "Come in, come in! Sit, an' mind the ledgers, for they're in an order only I understand." },
    { id = "g_away", when = { away = 14 }, text = "There ye are, after {away} away! The League's sent three letters since ye left, an' none o' them pleasant." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "Look at ye now! Ye've the look o' someone who could carry a barrel o' powder tae Ironband an' a trogg under the other arm." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Thelsamar's been sayin' kind things about ye, an' I've written some o' them down. Good deeds belong in a ledger as much as debts." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Somebody in town's sore at ye, I hear. Mend it if ye can, for this is a small place an' I've tae work in it." },
    { id = "g_report", when = { questActive = TODO_QUEST("Report to Ironforge") }, text = "Still here? The report goes tae Prospector Stormpike in Ironforge, an' remember tae duck when he reads it." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Ye look like the troggs at the dig had a go at ye, an' I'd put that in the report if I could. Get yer kit mended before ye go back out there." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf", origin = "dwarf_explorers_league" },
      text = "One o' the League's own, by the dust in yer {g:beard|braids}! Good, for I've work that wants someone who knows what a trowel's for." },
  },

  start = "hello",
  nodes = {
    w2_hope = {
      lines = {
        { id = "w2_hope_l0", text = "Proof, friend, written in stone. Stormpike's lot reckon these hills hold workings older than Ironforge itself, carvings no dwarf alive can read, an' every pick that hits one sends a letter my way." },
      },
      choices = {
        { text = "Older than Ironforge? Who made them?", next = "w2_hope_who" },
        { text = "Does any of it get sold off?", next = "w2_hope_rob" },
        { text = "It's grave-robbing with better manners.", next = "BACK", reply = "Now that's unkind, an' I'll write it down so I can be cross about it later. We dig for the knowin', no' for the gold.", fx = { align = { honor = -1 } } },
        { text = "Knowing where we came from is worth the digging.", next = "BACK", reply = "The League's whole creed, that. I'll tell Stormpike ye said it.", fx = { align = { honor = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_hope_who = {
      lines = {
        { id = "w2_hope_who_l0", text = "That's the question that keeps half the League up at night. There's a theory goin' round Ironforge that the first dwarves were cut from the stone by somethin' greater, an' I'll no' say I believe it, but I'll no' say I don't." },
      },
      choices = {
        { text = "Spoken like a dwarf who'd love to be proved right.", next = "BACK", when = { race = "Dwarf" } },
        { text = "A strange thing to believe.", next = "BACK" },
      },
    },
    w2_hope_rob = {
      lines = {
        { id = "w2_hope_rob_l0", text = "Ironband pays for every stone in coin an' copies every carving in ink, an' what's sold is sold tae museums, no' tae goblins. Mostly. I've a column for the exceptions, an' I dinnae like how long it's gettin'." },
      },
      choices = {
        { text = "Let's speak of something else, then.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Jern Hornhelm's the name, an' I'm the Explorers' League in Thelsamar, or the bit o' it that holds the pen. Prospector Ironband's diggin' east o' the loch, an' everythin' he needs or says comes through this table." },
        { id = "h_progress", tags = { "news" }, when = { questActive = TODO_QUEST("Excavation Progress Report") },
          text = "Is that Ironband's report under yer arm? Give it here, then, for I've been waitin' on it near a fortnight." },
        { id = "h_progress_done", when = { questRecent = { TODO_QUEST("Excavation Progress Report"), days = 3 } },
          text = "So it's troggs at the dig, an' Ironband wantin' more powder. What puzzles me is that I sent him plenty weeks ago, an' I'd like tae know where it went." },
        { id = "h_powder", tags = { "news" }, when = { questActive = TODO_QUEST("Powder to Ironband") },
          text = "Ye've brought the League's answer back from Ironforge, have ye? Stormpike's approved more powder, I take it, an' only shouted a little." },
        { id = "h_resupply", when = { questActive = TODO_QUEST("Resupplying the Excavation") },
          text = "Huldar, Miran an' Saean left south wi' the barrels, followin' the curve o' the loch. They cannae have gone far wi' that load, so catch them up, will ye?" },
        { id = "h_ambush", tags = { "news" }, when = { questDone = TODO_QUEST("Protecting the Shipment") },
          text = "I heard about Saean, an' I've not slept right since. Near a year he drew League wages from this very table, an' all that time he was sellin' us tae the Dark Irons." },
        { id = "h_fellhew", when = { questActive = TODO_QUEST("Ironband's Excavation") },
          text = "Go round the south tip o' the loch an' then east, an' ask for Magmar Fellhew. He minds the details at the dig, so he'll know why it's slowed." },
        { id = "h_fellhew_done", when = { questDone = TODO_QUEST("Ironband's Excavation") },
          text = "Troggs, Fellhew says, an' he said it wi' two exclamation marks in the letter. I believe him, though I'd rather it had been bad weather." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf, good! Ye'll understand why the League diggin' in this valley matters, even if the troggs don't." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "A gnome! The League could use a clever head at the dig, for Ironband's machines break about as often as his temper does." },
        { id = "h_mage", when = { class = "MAGE", faction = "Alliance" },
          text = "Mage, mind yerself. Don't touch the powder kegs, if ye please; I've had one apprentice too many who thought a wee spark would help." },
        { id = "h_rogue", when = { class = "ROGUE", faction = "Alliance" },
          text = "Quick fingers, eh? Then ye'll know how powder walks off a cart wi' nobody seein' it go, an' I'd like tae hear yer opinion." },
      },
      again = {
        { id = "h_again", text = "I've a letter tae Ironforge half written, but it'll keep. What's yer next question?" },
        { id = "h_again2", text = "Questions are cheaper than blastpowder, an' they dinnae go missin' off carts, so fire away." },
        { id = "h_again3", text = "Anythin' more, friend? Mind the inkpot, for I've knocked it over twice today an' half my map's gone blue." },
      },
      choices = {
        { text = "Tell me about Ironband's dig.", next = "dig" },
        { text = "Where has the blastpowder gone?", next = "powder", when = { ["not"] = { questDone = TODO_QUEST("Protecting the Shipment") } } },
        { text = "Who reads Ironband's reports in Ironforge?", next = "stormpike" },
        { text = "I've heard about Saean.", next = "saean", when = { questDone = TODO_QUEST("Protecting the Shipment") } },
        { text = "I dig for the League too, Jern.", next = "league_kin", when = { origin = "dwarf_explorers_league" } },
        { text = "Who'd steal powder from a cart?", next = "rogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "What does the League hope to find in this valley?", next = "w2_hope" },
        { text = "Good day, Jern.", next = "END" },
      },
    },

    dig = {
      lines = {
        { id = "dg_default", text = "He's diggin' ruins east o' the loch, older than Ironforge an' maybe older than that. Ironband's a stout, honest dwarf who values results, which is why it worries me that he's had so few o' late." },
      },
      choices = {
        { text = "What's he hoping to find?", next = "dig_find" },
        { text = "Results always come slowly on a dig, I'd imagine.", next = "dig_slow" },
        { text = "I'd like to talk about something else, Jern.", next = "BACK" },
      },
    },
    dig_find = {
      lines = {
        { id = "df_default", text = "Where we came from, if ye want the League's answer, an' a good deal o' carved stone if ye want mine. The old stories say the mountain made us, an' every ruin in Khaz Modan might say how." },
      },
      choices = {
        { text = "Some old things are better left buried.", next = "BACK", reply = "Ye sound like my mother, an' she was wiser than the whole League. Still, we've dug this far, an' I'd no' stop now if the King himself asked.", fx = { align = { order = -1 } } },
        { text = "A people should know where they came from.", next = "BACK", reply = "Och, ye've put the League's whole heart in one breath. I've spent forty years in the dirt for that, an' I'd spend forty more.", fx = { affinity = 1, align = { order = 1 }, learn = { "explorers_league" } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    dig_slow = {
      lines = {
        { id = "ds_default", text = "Troggs, mostly, crawlin' up out o' the trench as if the diggin' rang a dinner bell. Magmar Fellhew minds the details out there, so if ye want it straight, ask him." },
      },
      choices = {
        { text = "And the rest of it?", next = "powder" },
        { text = "I'll ask Fellhew.", next = "BACK", fx = { learn = { "troggs" } } },
      },
    },

    powder = {
      big = true,
      lines = {
        { id = "pw_default", text = "That's the question that keeps me up wi' the lamp lit. I send barrels south, Ironband writes back that he's short, an' somewhere between this table an' his trench the powder simply walks away." },
        { id = "pw_after", when = { questDone = TODO_QUEST("Protecting the Shipment") },
          text = "We know now, or we know enough. Saean was passin' it tae the Dark Irons, an' I'd wager some o' it's packed against a wall I'd rather no' think about." },
      },
      choices = {
        { text = "Someone on that road must be handling the barrels.", next = "powder_who" },
        { text = "Count the barrels at both ends from now on.", next = "BACK", reply = "Both ends, aye, an' the middle too if I can manage it. I'll have a ledger on every cart by the end o' the week.", fx = { align = { order = 1 }, trait = { cautious = 1 } } },
        { text = "Let the dig blow its own walls without powder.", next = "BACK", reply = "Ha! Tell that tae Ironband an' watch his face go purple. Without powder, the dig's just a lot o' dwarves wi' sore arms.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    powder_who = {
      lines = {
        { id = "pwh_default", text = "Huldar, Miran an' Saean, good haulers the three o' them, or so I'd have said a month ago. They take the south road round the loch, for it's flat an' the carts like it." },
        { id = "pwh_after", when = { questDone = TODO_QUEST("Protecting the Shipment") },
          text = "Huldar an' Miran still, bless them, an' they've no' missed a day since the ambush. Saean's name I've struck from the ledger, an' I pressed hard enough tae tear the page." },
      },
      choices = {
        { text = "Could someone outside the League be behind it?", next = "powder_spy" },
        { text = "Let me take this another way, Jern.", next = "BACK" },
      },
    },
    powder_spy = {
      lines = {
        { id = "psp_default", text = "Aye, the poster by my door says as much, an' Kadrell watches the road for him. If there's a Dark Iron about an' powder goin' missin', I'd be a poor clerk no' tae put the two in the same column." },
      },
      choices = {
        { text = "I'll keep my eyes open on the road.", next = "BACK", fx = { affinity = 1, learn = { "dark_iron" } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    stormpike = {
      lines = {
        { id = "sp_default", text = "Prospector Stormpike runs things from the Hall o' Explorers in Ironforge, an' he's a fine scholar wi' a temper like a forge bellows. Ironband's reports reach him slow, an' he reads every slow word as an insult." },
        { id = "sp_active", when = { questActive = TODO_QUEST("Report to Ironforge") },
          text = "He'll be wantin' that report, an' he'll no' like it. Hand it over, stand back, an' let him finish shoutin' before ye ask about the powder." },
      },
      choices = {
        { text = "I'd wager he shouts at you, too.", next = "stormpike_you" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    stormpike_you = {
      lines = {
        { id = "spy_default", text = "In ink, aye, an' ink shouts louder than ye'd think. I don't mind it, for he cares about the work, an' a dwarf who cares that much is worth a few hot letters." },
      },
      choices = {
        { text = "A hot letter is still poor leadership.", next = "BACK", reply = "Maybe it is, but I'd rather a leader who shouts than one who doesnae care. Ye've no' met Stormpike, or ye'd see what I mean.", fx = { align = { honor = -1 } } },
        { text = "Loyal of you, Jern. The League's lucky.", next = "BACK", reply = "Lucky, aye, or foolish, dependin' on who ye ask. I'll take it as kindness, an' thank ye for it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    saean = {
      big = true,
      lines = {
        { id = "sa_default", text = "I hired him, ye understand, an' I liked him. He laughed at my jokes an' carried more than his share, an' I'll be wonderin' a long while which o' those was the lie." },
        { id = "sa_warm", when = { disposition = { min = 65 } },
          text = "I'll tell ye what I've told nobody else: I wrote tae Ironforge offerin' tae step down over it. Stormpike wrote back one line, which was 'Don't be daft,' an' it's the kindest letter he's ever sent me." },
      },
      choices = {
        { text = "Anyone can be fooled by a friendly face.", next = "BACK", reply = "Aye, they can, an' I was. I'll no' let it make me hard, though, for most smiles in this town are honest ones.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "You should have watched him closer.", next = "BACK", reply = "I should have, an' I'll be tellin' myself that for years. Rub it in a wee bit more, if ye like.", fx = { align = { light = -1 } } },
        { text = "I have another question for you, Jern.", next = "BACK" },
      },
    },

    league_kin = {
      lines = {
        { id = "lk_default", text = "Do ye now? Then ye'll know the League runs on two things, stubbornness an' paper, an' I'm the paper. Ironband could use another pair o' hands that know a potsherd from a pebble." },
      },
      choices = {
        { text = "I'll lend Ironband a hand.", next = "BACK", fx = { affinity = 2, standing = { thelsamar = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    rogue = {
      lines = {
        { id = "ro_default", text = "I'm askin' you! Somebody who knows the barrels, the road an' the hour the carts leave, I'd say, an' that's a short list o' good dwarves." },
      },
      choices = {
        { text = "Then it's one of your own.", next = "powder_who" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "Ye've a good eye fer history, an' the League could use more like ye." },
    },
    grievance = {
      { id = "dp_gv", text = "Ye've been careless with the League's work, an' we don't forget careless." },
    },
    knows = { { id = "tp_knows", text = "Everythin' the League sends or receives in Loch Modan crosses this table, so I know a fair bit. Ask away." } },
    background = { { id = "tp_bg", text = "I clerk for the Explorers' League, an' proud o' it. Somebody has tae write it all down, or the diggin' never happened." } },
    advice = { { id = "tp_ad", text = "Count everythin' twice, friend, an' trust the count over the face." } },
    explorers_league = { { id = "tp_league", text = "The League's the finest body o' dwarves under the mountain, an' the worst at sendin' their paperwork on time." } },
    dark_iron = { { id = "tp_di", text = "The Dark Irons want our powder, an' I'd give a year's wages tae know what for.", next = "powder" } },
    troggs = { { id = "tp_troggs", text = "Ironband's got them in his trench an' Rugelfuss has them in the valley. They seem tae come up wherever a dwarf puts a shovel in." } },
    _none = { { id = "tp_none", text = "That's no' in any ledger o' mine, friend. Try the Stoutlager, for they keep a different sort o' book." } },
    uldaman = { { id = "tp_uldaman", text = "Uldaman's down in the Badlands, an' the League wants in very badly. Ironband says the troggs came up out o' the same kind o' digs, an' I've the reports tae prove it." } },
    magni = { { id = "tp_magni", text = "King Magni reads every report I send, or his clerks say he does. I write them neat just in case." } },
    grim_batol = { { id = "tp_grim_batol", text = "The League's filed Grim Batol under 'dangerous, best left'. It's the only entry in our books wi' no reports at all, an' I like it that way." } },
    gnomeregan = { { id = "tp_gnomeregan", text = "The gnomes lost Gnomeregan tae troggs an' worse, an' the troggs here came out o' our own digs. I file those two reports side by side an' lose sleep over it." } },
  },
}
