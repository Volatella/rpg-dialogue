-- The Great Forge's crafts: the Great Anvil, Deepmountain Mining, the Bronze Kettle, the Physician and the Arcanery.
-- Voices: bibles/great_forge_crafts.md
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC = P.TODO_NPC

-- Bengus Deepforge: blacksmithing trainer at the center of the Great Forge.
P:NPC {
  key = "if_bengus", id = TODO_NPC("Bengus Deepforge"), name = "Bengus Deepforge",
  prejudice = { race = "Human", amount = 5, why = "Lent Stormwind's quartermasters a cartload of blades after the Second War and was never paid for half of them." },
  bible = "bibles/great_forge_crafts.md", role = "trainer", tier = "service",
  communities = { "ironforge" }, temper = { "gruff" }, values = { "proud", "practical" },
  notices = { "craft", "lock_taint" },

  impression = {
    first = "He judges people by their hands, and says most are soft.",
    third = "{name} met Bengus Deepforge, the master blacksmith who trains smiths at the Great Forge.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's yerself! Ye've the best hammer arm I've seen this season, so come an' let's put it tae work." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye'll get yer lesson, for the forge teaches anyone. Dinnae expect me tae stand close while ye swing." },
    { id = "g_hu_prej", when = { race = "Human" }, priority = 5,
      text = "A human at the Great Forge, is it? If ye've come tae borrow a hammer, I'll want it back before ye leave the hall, an' I'll want it back sharp." },
    { id = "g_hu_soft", when = { race = "Human", npcFlagBefore = "bengus_human_soft" }, priority = 10,
      text = "There's the human who asked tae learn instead o' borrow! Come in, an' bring yer hands; I've been tellin' the lads ye're the exception that keeps me honest." },
    { id = "g_default", text = "If ye've only come in tae warm yer hands, stand back from the anvil while ye do it." },
    { id = "g_back", when = { metBefore = true }, text = "Back at the forge, are ye? Show me yer hands, then; let's see if they've hardened." },
    { id = "g_nelf", when = { race = "NightElf" }, priority = 5,
      text = "A kaldorei at the Great Forge. Come tae tell me it's too hot, or too loud, or too young, have ye?" },
    { id = "g_soft", when = { npcFlagBefore = "bengus_soft" }, priority = 10,
      text = "There's my tree-folk apprentice! Show me yer hands, then; I've been tellin' the lads ye hold the tongs better than half o' them." },
  },

  notice = {
    { id = "n_smith", cat = "craft", when = { profession = { "Blacksmithing" } },
      text = "Ye've a smith's burns on yer forearms, I see. Good, for a smith who's never been burned has never stood close enough tae the work." },
    { id = "n_lock_taint", cat = "lock_taint", when = { class = "WARLOCK", taint = { min = 30 } },
      text = "The forge has gone green at the edges since ye walked in, an' it did the very same thing for the last warlock I had at this anvil. There's somethin' in yer blood that fire knows, so stand back while I'm workin' an' let it settle." },
  },

  start = "hello",
  nodes = {
    -- Humans (human patch): bitter view of humans; Persuade softener sets bengus_human_soft.
    hu_view = {
      lines = {
        { id = "huv_default", key = true,
          text = "Lend a human a hammer an' ye'll never see it again, that's what my father said, an' he lent Stormwind's quartermasters a good many after the Second War. Brave folk, mind, an' quick tae learn, but they live so short a while they think every debt dies wi' the man who signed for it." },
        { id = "huv_human", when = { race = "Human" },
          text = "Ye'll no' like the answer, but ye asked. My father lent Stormwind's quartermasters a cartload o' blades after the Second War, an' the crown's still thinkin' about payin' for half o' them." },
      },
      choices = {
        { text = "A smith should sign only work he forged with his own hands.", next = "BACK", reply = "Aye, an' one who doesnae is no smith at all, just a seller o' other folks' sweat.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Buy a fine blade cheap, stamp your mark on it, and sell it.", next = "BACK", reply = "Get away from my anvil wi' talk like that, for it's the sort o' thing a Dark Iron would do.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Did Stormwind ever pay what it owed?", next = "hu_view2" },
        { text = "You sound like a dwarf who's been stiffed.", next = "hu_view2" },
        { text = "I have another question for you, Bengus.", next = "BACK" },
      },
    },
    hu_view2 = {
      big = true,
      lines = {
        { id = "huv2_default",
          text = "Some of it came back, in coin an' in apologies, an' the rest went the way o' the House o' Nobles' promises. They couldnae even pay their own masons for raisin' the city, so I'll no' pretend I was surprised, but I'll no' pretend I've forgotten either." },
      },
      choices = {
        { text = "A debt's a debt. Stormwind should honour it.", next = "BACK",
          reply = "Aye, an' if ye ever meet a lord in Stormwind who agrees wi' ye, send him down tae my anvil wi' his purse.",
          fx = { align = { honor = 1 }, opinion = { humans = "distrust" } } },
        { text = "They paid in blood at Grim Batol. Call it settled.", next = "BACK",
          reply = "Hmph. They did bleed, I'll grant ye, an' there's dwarves alive because o' it. But blood doesnae buy iron, {g:lad|lass}.",
          fx = { align = { honor = -1 }, opinion = { humans = "respect" } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hu_x = {
      lines = {
        { id = "hux_default", key = true,
          text = "Aye, I am, an' I'll no' apologise for it. Yer folk walked off wi' half the Great Forge's work after the Second War, an' never once came back tae settle the bill, so ye'll forgive a smith for countin' his tongs." },
      },
      choices = {
        { text = "Then teach me to make my own, and I'll never need yours.", tag = "Persuade", next = "hu_x_soft",
          check = { pass = { any = { { disposition = { min = 55 } }, { profession = "Blacksmithing" }, { class = { "WARRIOR", "PALADIN" } } } } },
          fail = { next = "hu_x_fail", fx = { affinity = -1 } } },
        { text = "Keep your tongs, then. I've no use for dwarven grudges.", next = "BACK",
          reply = "Good, for I've no use for human promises, so we're well matched.", fx = { affinity = -1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hu_x_soft = {
      lines = {
        { id = "huxs_default", key = true, fx = { npcFlag = { set = { "bengus_human_soft" } } },
          text = "Make yer own? Well, by my beard, that's the first sensible thing a human's said at this anvil in twenty years. Pick up the hammer, then, an' if ye can hold a rhythm I'll stop countin' my tongs while ye're here." },
      },
      choices = {
        { text = "I'll hold it. You'll see.", next = "BACK", fx = { affinity = 2 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hu_x_fail = {
      lines = {
        { id = "huxf_default", text = "So ye can carry it back tae Stormwind an' forget where ye learned it? No, I've taught enough humans who went home an' never wrote." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
        { text = "Farewell, Bengus.", next = "END" },
      },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "It's the oldest workin' fire in the world, an' I've never once called it alive. But I've worked it since I was a lad, an' there's days it draws hot an' eager an' days it sulks, an' I'll no' pretend that's only the bellows. If ye tell me there's somethin' in there listenin', I might just believe ye." } },
      choices = {
        { text = "It's the Titans' gift. Tend it the way they meant.", next = "BACK", reply = "That's the way my old master put it, an' I've kept tae it, so I'll take that as a sign ye've more sense than most who stand at this anvil.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "It's alive, Bengus. Treat it as a partner, not a tool.", next = "BACK", reply = "Partner, is it? Well, I'll no' say it out loud in front o' the apprentices, but some mornin's I do bid it good day before I start.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "The mountain's held this fire since before my grandfather's grandfather, an' it hasnae complained once. Stone an' flame are old friends, an' the forge is only the place where they meet." } },
      choices = {
        { text = "Then the forge honors the mountain. I can respect that.", next = "BACK", reply = "It does! Most druids look at the Great Forge like it's a wound in the rock.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Mountains don't complain. That doesn't mean they don't suffer.", next = "BACK", reply = "Maybe they don't, an' I'll think on it, but if the mountain's sufferin', it's been sufferin' quietly for a very long time.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Every warrior should know enough tae mend a buckle an' straighten a notch, for the battlefield's a long way from the Great Forge. Ye'll no' be a smith in a week, but ye'll stop bringin' me shields wi' holes in them that a wee bit o' rivetin' would've saved." } },
      choices = {
        { text = "I'll learn to mend my own gear, then.", next = "BACK", reply = "Come back when ye've bent yer first buckle straight. I'll want tae see if ye did it right or just did it.", fx = { align = { order = 1 } } },
        { text = "I'll fight, and leave the mending to smiths.", next = "BACK", reply = "Fair enough, but the smiths will be a long way off when yer strap breaks in the middle o' a fight, so think on it.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Now an' then, though the gunsmiths do the fine work; I make the steel an' they make it sing. A dwarf hunter wi' a Great Forge barrel can hit a ram's horn at three hundred paces, an' I've seen it done." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Now an' then, though the gunsmiths do the fine work; I make the steel an' they make it sing. An' a collar for yer {pet}, if ye'd like one, for a good collar's just a ring o' steel that's learned some manners." },
      },
      choices = {
        { text = "I'll trust Great Forge steel over any other.", next = "BACK", reply = "That's the right answer, an' ye'll be hittin' horns at three hundred paces in no time, if yer eye's as good as yer sense.", fx = { align = { order = 1 } } },
        { text = "Any barrel will do if the hand is steady.", next = "BACK", reply = "Steady hand, aye, that's half o' it, but a poor barrel will waste the other half, so dinnae skimp where it counts.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "A young gnome tried tae make it hotter, an' it spat a blob o' molten iron at him that I'm still scrapin' off the floor. Arcane fire an' forge fire dinnae mix, an' that's a lesson I'd rather ye learned from me." } },
      choices = {
        { text = "I'll leave the Great Forge to the smiths, Bengus.", next = "BACK", reply = "Thank ye, for I've only just finished scrapin' the last gnome's mistake off the floor, an' my knees cannae take another.", fx = { align = { order = 1 } } },
        { text = "A hotter forge would make better steel. It's worth trying.", next = "BACK", reply = "Hotter, aye, an' then it spits iron at ye, so if ye want tae try it, ye'll be scrapin' the floor yerself afterwards.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I'll no' find out, an' that's the point. Somebody came by in the winter an' tried tae temper a blade in green flame, an' the steel came out black an' brittle, an' nobody would touch it after." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I'll no' find out, an' that's the point, so keep yer demon back from the anvil, for it's starin' at my coals like it's thinkin' o' improvin' them. A warlock came by in the winter an' tried tae temper a blade in green flame, an' the steel came out black an' brittle, an' nobody would touch it after." },
      },
      choices = {
        { text = "Then I'll keep that fire far from honest metal.", next = "BACK", reply = "Thank ye. Honest metal has enough enemies wi'out that sort o' fire addin' itself tae the list.", fx = { align = { light = 1 } } },
        { text = "Black steel has uses, Bengus. You just didn't find them.", next = "BACK", reply = "Uses, aye, maybe, but none I'd want in my forge or on my back, so take yer black steel somewhere else.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Some o' the old dwarves say the titans lit it, an' some say it's just a very good fire, an' I say it's never gone out, which is holy enough for me. The priests from the Mystic Ward come down tae bless the anvils now an' again, an' I'll no' tell them tae stop." } },
      choices = {
        { text = "Then the fire and the faith both deserve respect, Bengus.", next = "BACK", reply = "They do. The priests an' I have an understandin': they say their prayers, an' I keep the fire hot.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A fire is a fire. The smiths deserve the credit, not the titans.", next = "BACK", reply = "Ha, ye'll get no argument from me, though I'd no' say it too loud near the old dwarves, or ye'll be hearin' about titans till supper.", fx = { align = { light = -1 } } },
        { text = "Teach me something about smithing instead.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Patience, which is the first thing the Great Forge teaches an' the last thing most folk learn. A blade that's rushed snaps when ye need it most, an' I'd think a rogue o' all people would want a blade that doesnae fail in the dark." },
      },
      choices = {
        { text = "I'll learn patience at the forge.", next = "BACK", reply = "Patience at the forge is patience in a fight. Ye'll be a fine rogue for it, an' maybe even a fair smith.", fx = { align = { order = 1 } } },
        { text = "I'll buy my blades, not make them.", next = "BACK", reply = "Fair enough, but ye'll be buyin' from me, so ye'll be buyin' patience anyway, only ye'll be payin' for it.", fx = { align = { order = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_hu_prej", when = { race = "Human", ["not"] = { npcFlagBefore = "bengus_human_soft" } },
          text = "Bengus Deepforge, an' this is the Great Forge. Yer folk come down here for blades on credit, an' I've a ledger o' Stormwind names as long as my beard tae prove it." },
        { id = "h_hu_soft", when = { race = "Human", npcFlagBefore = "bengus_human_soft" },
          text = "Back at my anvil, are ye? Good, for I've told the whole hall there's one human who pays what {g:he|she} owes, an' I'd hate tae be made a liar." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest at the Great Forge! Ye'll want tae stand back from the heat, for I've seen yer robes catch before, an' I'd rather no' see it again." },
        { id = "h_default", key = true,
          text = "Bengus Deepforge, an' this is the Great Forge, the fire at the heart o' Ironforge, which has never once gone out. If ye want tae learn tae work metal, there's no better place on this world tae learn it." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage at the Great Forge! Mind ye don't try tae light it, for it's never gone out an' it doesnae need yer help." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "I'll warn ye once: the Great Forge doesnae take kindly tae green fire, an' neither do I, an' ye've the smell o' it on ye." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "So ye make yer livin' wi' a blade! Show me yer hands, then, for I can tell what a warrior's made of by the calluses." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Ye shoot, eh? I make a good arrowhead an' a better gun barrel, but I'll leave the shootin' tae ye." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid at the Great Forge. Let me see yer hands; soft, as I thought, though I'll grant ye a bear's paws were never made for tongs." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "A rogue. Soft hands, I'd wager, but quick ones, an' I've seen a lockpick made by a rogue that was finer work than half my apprentices manage." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman at the Great Forge! Ye'll feel it, I expect, the fire at the heart o' the mountain. Tell me true, does it know us?" },
        { id = "h_nelf", when = { race = "NightElf", ["not"] = { npcFlagBefore = "bengus_soft" } },
          text = "Bengus Deepforge, an' this is the Great Forge, which has burned since before yer goddess had a temple in it. Yer folk usually stand at the edge an' look at it like it's a house on fire, so ye'll forgive me if I dinnae stop hammerin'." },
      },
      again = {
        { id = "h_again", text = "Louder, an' keep yer soft hands off my anvil while ye do it." },
        { id = "h_again2", text = "Mind the sparks off the Great Anvil, for they'll singe a beard. Now, what is it?" },
      },
      choices = {
        { text = "Teach me the craft.", next = "BUSINESS" },
        { text = "They say the Great Forge has never gone out.", next = "forge" },
        { text = "What makes a good smith?", next = "good" },
        { text = "Where should a new smith find ore?", next = "ore" },
        { text = "A paladin's hammer is only as good as its maker.", next = "k_pally", when = { class = "PALADIN" } },
        { text = "Has a mage ever tried to light the Great Forge?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Does green fire really harm the Great Forge, Bengus?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Should a warrior learn to work metal, Bengus?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Do you forge gun barrels for hunters, Bengus?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Is there anything holy about the Great Forge, Bengus?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Does the forge ever trouble the mountain, Bengus?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Could a rogue learn anything at your forge, Bengus?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "What do you think the Great Forge's fire is, Bengus?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "What do you make of the night elves, Bengus?", next = "ne_elves", when = { ["not"] = { race = "NightElf" } } },
        { text = "Your forge eats the mountain's heart, Bengus.", next = "ne_x", when = { race = "NightElf", ["not"] = { npcFlagBefore = "bengus_soft" } } },
        { text = "What do you make of humans, Bengus?", next = "hu_view" },
        { text = "You keep watching my hands, Bengus. Afraid I'll walk off with something?", next = "hu_x", when = { race = "Human", ["not"] = { npcFlagBefore = "bengus_human_soft" } } },
        { text = "I'll leave you to it.", next = "END" },
      },
    },

    forge = {
      lines = {
        { id = "fo_default", text = "Never, no' since the mountain was first hollowed out, for the heat comes up from the deep rock itself. When the gnomes first saw it, they asked how we'd built it, an' the truth is we didnae; we only found it an' put an anvil next to it." },
      },
      choices = {
        { text = "That's a humble thing for a dwarf to admit.", next = "forge_humble" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    forge_humble = {
      lines = {
        { id = "fh_default", text = "I'm humble about the fire, {g:lad|lass}, no' about what I make wi' it. Any dwarf can stand beside the Great Forge, but it takes a smith tae turn its heat intae a blade that'll hold an edge in Blackrock." },
      },
      choices = {
        { text = "Craft beats any gift of nature, given a hot forge.", next = "BACK", reply = "That's the way! I'll make a smith o' ye yet, if ye can stand the heat an' my temper both.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Without the fire, your craft is nothing.", next = "BACK", reply = "Without the fire, aye, but without the smith, the fire's just a very warm room, so we'll call it an honest partnership.", fx = { align = { order = -1 } } },
      },
    },

    good = {
      lines = {
        { id = "go_default", text = "Patience first, then strength, an' then a stubbornness that won't let ye hand over a blade ye know is flawed. I've sent apprentices back tae the anvil four times in a mornin', an' the good ones thanked me for it later." },
      },
      choices = {
        { text = "I'd guess a few of them quit.", next = "good_quit" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    good_quit = {
      lines = {
        { id = "gq_default", text = "Plenty, an' they went tae sell their wares in the Commons, where folk don't know any better. I don't blame them for it, but I'd no' trust their work on my back in a fight." },
      },
      choices = {
        { text = "Not everyone can be a master. They still earn a living.", next = "BACK", reply = "I'll no' grudge them it, but I'd still like them tae put a wee sign on their stalls sayin' who taught them.", fx = { align = { honor = -1 } } },
        { text = "Selling bad work as good is lying, plain and simple.", next = "BACK", reply = "I've told them so, but the Commons is full o' folk who'd sooner buy cheap than ask, an' that's no' my fault.", fx = { align = { honor = 1 }, affinity = 1 } },
      },
    },

    ore = {
      lines = {
        { id = "or_default", text = "Copper in Dun Morogh, if ye can get past the troggs that have come up out o' Gnomeregan, an' tin out in Loch Modan. Geofram Bouldertoe teaches minin' just along the way, an' he'll tell ye more than ye ever wanted tae know." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "troggs" } } } },
    },

    k_pally = {
      lines = {
        { id = "kp_default", text = "Aye, an' many a paladin's walked away from this forge wi' a hammer they'll carry till they die. Bring me yours some day an' I'll tell ye straight whether it's worthy o' the Light ye put through it." },
        { id = "kp_dwarf", when = { race = "Dwarf" },
          text = "Spoken like a {g:son|daughter} o' Ironforge. There's been a paladin's hammer on the Great Anvil every week since Uther's day, an' I've made a few that've seen more battles than their owners." },
      },
      choices = {
        { text = "The Light matters more than the hammer.", next = "BACK", reply = "Maybe it does. Bring me the hammer anyway, for the Light likes a good edge as much as anybody.", fx = { align = { light = 1 } } },
        { text = "A good hammer wins more fights than prayer.", next = "BACK", reply = "Ha, ye'll no' hear me argue, but dinnae tell Brandur I said so, for he'll be in here wi' a sermon before supper.", fx = { align = { light = -1 }, affinity = 1 } },
      },
    },

    -- Night elves (0.94.0 work): Bronzebeard pride against ten thousand years of looking down.
    ne_elves = {
      lines = {
        { id = "nee_default", text = "One o' their envoys came down tae the Great Forge last spring, stood just there, an' told me very kindly that the kaldorei had no need o' fires like this. Then she went back up the hall wi' a Great Forge buckle on her belt an' a dwarven blade on her Sentinel's hip, an' never once thought it funny." },
        { id = "nee_dwarf", when = { race = "Dwarf" },
          text = "Ye know the sort, {g:lad|lass}: tall, quiet, an' lookin' at the Great Forge like it's a wound in the rock. One o' their envoys told me last spring they had no need o' fires like this, an' she said it wearin' a buckle I forged maself." },
      },
      choices = {
        { text = "They have their own smiths, Bengus.", next = "ne_smiths" },
        { text = "They've seen forests burned. Forgive them a little fear of fire.", next = "BACK",
          reply = "Hmph. Aye, the orcs an' the demons put a torch tae their woods, an' I'll grant them that. But my fire's never burned anythin' it wasnae asked tae.",
          fx = { align = { light = 1 }, opinion = { night_elves = "respect" } } },
        { text = "Ten thousand years, and they still look down on everyone.", next = "BACK",
          reply = "That's it exactly, an' they dinnae even have the decency tae be rude about it. A dwarf'll tell ye what he thinks o' yer work an' then buy ye an ale.",
          fx = { align = { light = -1 }, opinion = { night_elves = "arrogant" } } },
        { text = "I have another question for you, Bengus.", next = "BACK" },
      },
    },
    ne_smiths = {
      lines = {
        { id = "nes_default", text = "Aye, aye, there's one called Mathiel up on their terraces, an' I've had one o' his blades across this anvil. It was good work, curse it, light an' true, an' he sent it wi' a letter askin' about our quench, which is more than any other elf has ever asked me." },
      },
      choices = {
        { text = "So not every elf is an envoy.", next = "BACK", reply = "No, I suppose no'. Though I'll still wager he forged it in a wee polite fire an' apologised tae the coals after." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    ne_x = {
      narr = "He sets the hammer down on the anvil, slowly, so that you hear it ring.",
      lines = {
        { id = "nex_default", text = "Eats it, does it? This fire was burnin' when yer folk were still sleepin' in the Dream, an' it'll be burnin' long after yer tree's dropped its leaves. Every axe that held the line at Hyjal came out o' a fire like this one, so mind how ye talk about it in its own house." },
      },
      choices = {
        { text = "Fire took our forests at Hyjal. You'll forgive us our wariness.", next = "BACK",
          reply = "Aye, well, maybe I will, for I've seen what a bad fire does, an' I'll no' pretend it's pretty. But dinnae blame the forge for what the arsonist did.",
          fx = { align = { light = 1 } } },
        { text = "Then keep your fire in your mountain, and out of our woods.", next = "BACK",
          reply = "Gladly, an' ye can keep yer lectures in yer tree. We'll get along fine, so long as we each stay home.",
          fx = { affinity = -1, align = { light = -1 }, opinion = { dwarves = "greedy" } } },
        { text = "Show me, then. Teach a kaldorei what the fire makes.", tag = "Persuade", next = "ne_x_soft",
          check = { pass = { any = { { disposition = { min = 60 } }, { profession = "Blacksmithing" }, { class = { "WARRIOR", "PALADIN" } } } } },
          fail = { next = "ne_x_fail", fx = { affinity = -1 } } },
      },
    },
    ne_x_soft = {
      lines = {
        { id = "nexs_default", key = true, fx = { npcFlag = { set = { "bengus_soft" } } },
          text = "Teach ye? Well, by my beard, that's the first time one o' yer folk has asked. Pick up those tongs, then, an' hold them like ye mean it, an' if ye can stand the heat for a full minute, I'll admit ye're no' made o' paper after all." },
      },
      choices = {
        { text = "A full minute. Watch me.", next = "BACK", fx = { affinity = 2 } },
        { text = "And if I stand two?", next = "BACK", reply = "Then I'll tell every smith in this hall, loudly, an' I'll enjoy their faces." },
      },
    },
    ne_x_fail = {
      lines = {
        { id = "nexf_default", text = "So ye can go home an' tell the Sentinels the dwarves are as crude as ye thought? No, I've had one envoy smile at my forge this year, an' that's plenty." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
        { text = "Good day, Bengus.", next = "END" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "The Deepforges have worked metal beside the Great Forge since before there was a king in this mountain, an' I'm the latest an' the loudest of them." } },
    advice = { { id = "tp_ad", text = "Quench slowly, an' never in front o' the customer." } },
    second_war = { { id = "tp_second_war", text = "I forged blades fer the Second War, day an' night fer months, an' every one o' them saw a Horde shield. Soft hands didnae win that war, I'll tell ye." } },
    blackrock_depths = { { id = "tp_blackrock_depths", text = "The Dark Irons have the best forges in the world under that mountain, an' it pains me tae say it. They've fire from the Firelord himself, an' they use it fer weapons that'd make ye weep." } },
    thaurissan = { { id = "tp_thaurissan", text = "A smith-king who sold his people tae a fire lord fer better forges, an' what's left o' them is still payin'. Never trust a dwarf who wants the fire hotter than the work needs." } },
    _none = { { id = "tp_none", text = "I hammer metal, {g:lad|lass}, no' rumors. Ask someone who's got the time." } },
  },
}

-- Geofram Bouldertoe: mining trainer at Deepmountain Mining on the north side of the Great Forge.
P:NPC {
  key = "if_geofram", id = TODO_NPC("Geofram Bouldertoe"), name = "Geofram Bouldertoe",
  bible = "bibles/great_forge_crafts.md", role = "trainer", tier = "service",
  communities = { "ironforge" }, temper = { "steady" }, values = { "practical", "patient" },
  notices = { "craft", "lock_shards" },

  impression = {
    first = "He has deep respect for tunnels and none at all for troggs.",
    third = "{name} met Geofram Bouldertoe, who teaches mining in the Great Forge.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back from the deeps wi' all yer fingers again! Come in, for I've a few tricks left that I only teach tae the patient ones." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll teach ye, since anyone who cannae mine is a danger tae every tunnel they walk in. Just dinnae ask me tae like it." },
    { id = "g_default", text = "Lookin' tae learn the pick? I can teach ye, if ye've the shoulders for it." },
    { id = "g_back", when = { metBefore = true }, text = "Back from the tunnels? Ye've still all yer fingers, which is a fine start." },
  },

  notice = {
    { id = "n_miner", cat = "craft", when = { origin = "dwarf_ironforge_miner" },
      text = "I'd know a miner's walk anywhere, the way ye keep yer head low under a doorway that's plenty high. Which tunnels did ye work, before ye took up adventurin'?" },
    { id = "n_lock_infernal", cat = "lock_shards", when = { class = "WARLOCK", carrying = 5565 },
      text = "That's no' a stone from any vein I know, the one wi' the fire sleepin' in it, an' every miner in this hall can feel it. They say yer kind use such stones tae call burnin' things down out o' the sky, an' I'd ask ye never tae do it under a mountain." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "The old hands say so, an' the old hands are the ones still alive, so I listen. Deepmountain Minin' has taught for generations that a creakin' tunnel's only settlin', but I've lost good diggers who believed it. If the stone talks tae ye, I'd sooner ye taught my students tae hear it than I taught them tae ignore it." } },
      choices = {
        { text = "A miner should never jump another's claim, however rich the vein.", next = "BACK", reply = "That's the first rule o' Deepmountain, an' the one I'd carve over the door if carvin' did any good.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Whoever swings first owns the vein. That's how tunnels work.", next = "BACK", reply = "That's how tunnel fights start, an' I've buried dwarves over less.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Keep Deepmountain's methods, and add the listening on top.", next = "BACK", reply = "I'd do the same, an' it's what I've told the lads, for the old teachin' kept them alive an' the listenin' might keep them alive longer.", fx = { align = { order = 1 } } },
        { text = "Throw out the old teaching. Listen to the stone first.", next = "BACK", reply = "Bold, an' maybe right, but Deepmountain's way has kept generations o' miners alive, so I'll no' throw it out tomorrow.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Aye, when the rock tells me it'll come down on my head, which is the mountain's way o' sayin' no. The rest o' the time the ore's there tae be taken, an' I'll no' apologise for takin' it." } },
      choices = {
        { text = "Take what you need, and listen when the rock speaks.", next = "BACK", reply = "That's the way o' it. I'll no' apologise for the takin', but I'm always listenin' for the rock's complaint.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "The earth isn't yours to empty, however rich the seam.", next = "BACK", reply = "Maybe no', but Ironforge needs iron tae live, an' I'd rather take it carefully than let the troggs take it carelessly.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "In the Gol'Bolar Quarry, aye, for the troggs have been diggin' up from below, an' they treat a miner's tunnel as an invitation. Nobody's worked it in peace since they came, an' I'd like tae see the day we do." } },
      choices = {
        { text = "I'll guard your miners and see them home.", next = "BACK", reply = "Bless ye. A warrior at the shaft mouth makes every miner swing a wee bit braver.", fx = { align = { honor = 1 } } },
        { text = "I'll clear the quarry, if I get a share of the seam.", next = "BACK", reply = "A share, eh? Well, I'll no' promise it, but I'll put in a word, for a clear quarry is worth a great deal tae Ironforge.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Troggs, if ye've the stomach, an' the spiders that nest in the old shafts, which I'd shoot on sight. Mind ye don't take a beast down a narrow tunnel, though, for there's no room tae turn round an' they panic." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Troggs, if ye've the stomach, an' the spiders that nest in the old shafts, which I'd shoot on sight. Yer {pet} would fill a tunnel wall tae wall, though, so keep it tae the wide shafts or it'll panic." },
      },
      choices = {
        { text = "I'll keep to the wide shafts and go carefully.", next = "BACK", reply = "Then ye'll come back wi' yer beast in one piece, which is more than the last hunter managed in the narrow ones.", fx = { align = { order = 1 } } },
        { text = "Narrow or wide, I'll go where the quarry goes.", next = "BACK", reply = "Then ye'll find out what a narrow shaft does tae a big beast, an' I'll no' be the one diggin' it out.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Plenty. A good miner knows every crack an' passage, every sound the stone makes, an' few thieves ever learn that much. Just don't use what I teach ye tae rob my own diggings." } },
      choices = {
        { text = "I'll use it against the Dark Irons, not your diggings.", next = "BACK", reply = "Good. The Dark Irons have been tunnellin' where they shouldnae, an' I'd sleep better wi' someone listenin' at their walls.", fx = { align = { honor = 1 } } },
        { text = "Your diggings are safe until they're worth robbing.", next = "BACK", reply = "Then I'll make sure they're never worth robbin', or at least that it never looks like they are.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Too many, an' every one makes them twitch. The troggs came up from the deep places, an' nobody knows what they found down there, so a miner seein' somethin' wi' horns in the dark is apt tae swing a pick first an' ask after." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Too many, an' every one makes them twitch, an' ye can see two o' my lads reachin' for their picks this very minute. The troggs came up from the deep places, an' nobody knows what they found down there, so a miner seein' yer demon in the dark is apt tae swing first an' ask after." },
      },
      choices = {
        { text = "I'll keep the creature close and out of their way.", next = "BACK", reply = "Thank ye. My lads are twitchy enough these days wi'out somethin' unholy wanderin' about in the dark.", fx = { align = { light = 1 } } },
        { text = "If they swing at what's mine, they'll regret it.", next = "BACK", reply = "Then ye'll find a pick in the face is the least o' yer worries, for my lads swing hard when they're frightened.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Aye, an' worse than hurt, for the troggs came up through the deep seams near Gnomeregan an' took two o' my best before we could seal the shaft. The lads still work, but they work wi' one eye on the dark, an' I'd give a lot for them tae sleep easy again." } },
      choices = {
        { text = "Then I'll pray for them, and the two you lost.", next = "BACK", reply = "Bless ye. I'll tell the lads; they'll be glad someone remembered the two we couldnae bring home.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Prayers won't seal a shaft. Send more guards down there.", next = "BACK", reply = "Aye, I've asked, an' the guards are stretched thin, but I'll ask again, an' I'll tell them ye said so too.", fx = { align = { light = -1 } } },
        { text = "Tell me about mining instead.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Some o' the lads say so, an' I'll no' send any dwarf where he doesnae want tae go. But that ore is Ironforge's, an' if we give it up tae the troggs, they'll only come up through the next seam, an' the one after." } },
      choices = {
        { text = "Hold the seams. Ironforge doesn't give ground to troggs.", next = "BACK", reply = "That's my thinkin', an' I'll tell the Senate ye said it, for a paladin's word carries a bit more weight than a miner's.", fx = { align = { order = 1 } } },
        { text = "No ore is worth a miner's life. Let them leave it.", next = "BACK", reply = "Maybe no', an' I'll no' force any dwarf down there, but if we leave it, the troggs will have it, an' then they'll want more.", fx = { align = { order = -1 } } },
        { text = "Good digging, Geofram.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "There's somethin' in it, though I'd no' call it magic, for the old seams under Ironforge hum when ye strike them right, an' every miner here knows the sound. The titans shaped these mountains, so I suppose it's no surprise the stone remembers a thing or two." },
      },
      choices = {
        { text = "The stone should be respected, then.", next = "BACK", reply = "It should. The titans left their mark in this stone, an' it deserves more than a careless pick.", fx = { align = { order = 1 } } },
        { text = "A seam's a seam. Dig it out.", next = "BACK", reply = "Aye, it is, an' I'll dig it, but I'll listen while I do, for the hum's the only warnin' ye get before the ceiling comes down.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else, then.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Ye've come tae Deepmountain Minin' in priest's robes? Ye'll want tae say a prayer for my lads in the tunnels, then, for the troggs are back an' the miners are scared." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Now there's a holy hammer! Ye'd be a welcome sight in the tunnels, for troggs fear a hammer more than a pick, an' my miners fear the troggs more than anythin'." },
        { id = "h_default", key = true,
          text = "Geofram Bouldertoe, o' Deepmountain Minin'. I teach folk how tae find a seam, how tae follow it, an' how tae come back out o' the tunnel afterwards, which is the part most forget." },
        { id = "h_miner", when = { profession = { "Mining" } },
          text = "Geofram Bouldertoe, o' Deepmountain Minin', an' I see ye're one o' us already, by the dust on ye. Come tae learn the next vein, have ye?" },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "Light on yer feet, aye? Ye'll want tae learn the deep tunnels, I reckon, for there's plenty o' places a body could hide down there." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "Ye'll want tae keep yer creature out o' my tunnels, for the miners down there are jumpy enough wi' the troggs about." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Ye carry an axe like ye mean it! Good; a miner wi' a warrior at his back goes deeper an' comes back sooner, an' that's the best kind o' minin'." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter, eh? There's no' much tae hunt underground, though the troggs might disagree wi' me." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "Ye'll be one o' the forest folk. Yer kind dislike holes in the ground, I'm told, which makes this an awkward meetin', for I teach folk how tae dig them." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "Ye've the soft hands o' a mage. Ye'll no' be swingin' a pick, I expect, but ye might like tae know that many o' the gems the enchanters fuss over came up out o' my tunnels." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Ye hear the earth, do ye! I've had miners swear the seams sing before a cave-in, an' I'd give a month's ore tae know if they were right." },
      },
      again = {
        { id = "h_again", text = "Anythin' else? I've a seam map tae finish." },
        { id = "h_again2", text = "Anything ye like, so long as it's no' about troggs. I've had my fill o' troggs." },
      },
      choices = {
        { text = "Teach me what you can.", next = "BUSINESS" },
        { text = "How do I find a seam?", next = "seam" },
        { text = "What happened to the mines near Gnomeregan?", next = "troggs" },
        { text = "Someone around here must sell picks.", next = "golnir" },
        { text = "Could a rogue learn something useful from a miner?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Have your miners seen many troggs lately?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Do miners need warriors with them these days, Geofram?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Is there anything worth hunting in the mines?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Your miners seem to be getting hurt in the tunnels, Geofram.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Should the miners abandon the deep seams near Gnomeregan?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do you ever leave a seam unmined for the mountain's sake?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Is there magic in the deep stone, Geofram?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Do the seams really warn miners before a collapse, Geofram?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good digging, Geofram.", next = "END" },
      },
    },

    seam = {
      lines = {
        { id = "se_default", text = "Look at the rock where it changes color, for ore likes tae sit where two kinds o' stone meet. Copper shows green at the edges, tin's darker, an' when ye see silver ye'll know it, for it'll make yer heart jump." },
      },
      choices = {
        { text = "And the deeper metals?", next = "seam_deep" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    seam_deep = {
      lines = {
        { id = "sd_default", text = "Iron an' mithril an' the like come later, in harder country further from home. Ye'll need more skill than ye've got, an' a better pick, an' friends who'll stand guard while ye swing it." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    troggs = {
      lines = {
        { id = "tr_default", text = "Troggs came up out o' the deep places when Gnomeregan fell, an' they took the best tunnels in Dun Morogh. Ironband's lot out in Loch Modan are fightin' them for every cart o' ore now, an' it's no' gettin' easier." },
      },
      choices = {
        { text = "Then we should drive them back to the deeps.", next = "BACK", reply = "Aye, we should, an' we will, if the Senate can find the soldiers, but the troggs have dug deep, an' they're no' leavin' easily.", fx = { align = { honor = 1 }, trait = { brave = 1 }, learn = { "troggs" } } },
        { text = "Then dig somewhere they aren't.", next = "BACK", reply = "We tried, an' they followed us there too, for a trogg finds a miner's tunnel the way a wolf finds a lamb.", fx = { align = { honor = -1 }, trait = { cautious = 1 }, learn = { "troggs" } } },
      },
    },

    golnir = {
      lines = {
        { id = "go_default", text = "Golnir, at the next counter, sells picks an' flux an' the like, an' he'll tell ye my teachin's out o' date while he does it. Pay him no mind; he means it as a compliment." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I dug for forty years before my knees told me tae teach instead, an' I listened tae them for once." } },
    advice = { { id = "tp_ad", text = "If the tunnel goes quiet, stop swingin' an' listen. Stone talks before it falls." } },
    troggs = { { id = "tp_troggs", text = "Troggs dinnae mine, they dig, an' there's a world o' difference. They wreck a good seam an' leave nothin' but rubble an' stink." } },
    blackrock_depths = { { id = "tp_blackrock_depths", text = "The Dark Irons mine deeper than anybody, down where the stone's hot tae the touch. I'd give my pick tae see one o' their seams, though I'd want it back after." } },
    uldaman = { { id = "tp_uldaman", text = "The League found titan stone in Uldaman, harder than any ore I know, an' I'd love tae put a pick tae it. They say it hums when ye strike it, an' I believe them." } },
    _none = { { id = "tp_none", text = "If it isnae in the rock, I couldnae tell ye about it." } },
  },
}

-- Daryl Riknussun: cooking trainer at the Bronze Kettle; brother of Emrul.
P:NPC {
  key = "if_daryl", id = TODO_NPC("Daryl Riknussun"), name = "Daryl Riknussun",
  bible = "bibles/great_forge_crafts.md", role = "trainer", tier = "service",
  communities = { "ironforge" }, temper = { "jovial" }, values = { "generous", "proud" },
  notices = { "hunger", "lock_stones" },

  impression = {
    first = "He takes his brother Emrul's spice prices as a personal insult.",
    third = "{name} met Daryl Riknussun, who teaches cooking at the Bronze Kettle in Ironforge.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's my best student! Come in, come in; I've been dyin' tae hear what ye've been cookin' out in the wilds." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll teach ye the recipe, for good food's for everyone. But ye'll wash yer hands twice before ye touch my pots." },
    { id = "g_default", text = "Ye look hungry, friend, an' I can fix that or teach ye tae fix it yerself." },
    { id = "g_back", when = { metBefore = true }, text = "Back at the Kettle! What've ye been cookin' since I saw ye last?" },
  },

  notice = {
    { id = "n_cook", cat = "hunger", when = { profession = { "Cooking" } },
      text = "Ye smell o' woodsmoke an' boar fat, which means ye've been cookin' over a campfire. Good, for that's how every great cook starts." },
    { id = "n_lock_healthstone", cat = "lock_stones", when = { carrying = { 5512, 19004, 19005, 5511, 19006, 19007, 5509, 19008, 19009, 5510, 19010, 19011, 9421, 19012, 19013 } },
      text = "A healthstone, is it? I've seen soldiers chew on those after a fight, but a stone's a poor meal, an' it's no' yer own life ye're eatin'. Let me teach ye a proper stew instead, for a stew never asked anybody for their soul." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I've wondered! The Wildhammers I've fed cook over open flame an' say a word tae it first, an' I always thought it was manners. A recruit asked me once if the fire would sulk if he burned the meat, an' I told him the fire wouldnae, but I would." } },
      choices = {
        { text = "A cook should never pass off spoiled meat, however good the sauce.", next = "BACK", reply = "Never, an' I'll swear it on my ladle, for a cook's word is what keeps the Kettle full.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Enough pepper hides anything. Nobody needs to know what's underneath.", next = "BACK", reply = "Out o' my kitchen wi' that talk, though I'll admit my brother's said the same after a pint.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Saying a word to the fire is only good manners.", next = "BACK", reply = "I thought so too, an' I've started doin' it myself, an' my bread's never burned since, though that might be the new oven.", fx = { align = { honor = 1 } } },
        { text = "The fire doesn't care. Just don't burn the meat.", next = "BACK", reply = "Fair enough, an' I'll keep the meat safe, but I'll still mutter at the fire now an' then, just tae keep it in good humour.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "I could, though my brother Emrul would charge me double for the mushrooms, the old thief. Night elves aren't all fussy about meat, mind, but a good cook asks before he serves, an' that's the first thing I teach." } },
      choices = {
        { text = "Always ask your guest first. That's simple courtesy.", next = "BACK", reply = "I've always said so, an' I'll have a mushroom stew ready for ye next time, if Emrul ever gives me a fair price.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Serve what you have. Travellers can't afford to be choosy.", next = "BACK", reply = "Sometimes they cannae. But a guest who's asked is a guest who comes back, an' that's good for business.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "A good stew, for ye can make it from anythin' ye've killed an' it'll keep ye warm on a night watch. Boar, wolf, bear; it all goes in the pot, an' a warrior wi' a hot meal fights twice as hard as one wi' a cold biscuit." } },
      choices = {
        { text = "I'll learn the stew and share it on watch.", next = "BACK", reply = "Ye'll be the most popular warrior on the watch. Nothin' wins friends like a hot pot on a cold night.", fx = { align = { honor = 1 } } },
        { text = "Teach me the stew. I'll not be sharing it.", next = "BACK", reply = "Ha, ye'll find it hard tae keep a stew tae yerself, for the smell carries, an' ye'll have a queue by the time it's ready.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Boar from Dun Morogh, for it's lean an' sweet, an' bear when ye can get it, for it's rich enough tae feed a family. Bring me crag boar ribs an' I'll teach ye somethin' Ragnar Thunderbrew would pay tae know." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Boar from Dun Morogh, for it's lean an' sweet, an' bear when ye can get it, for it's rich enough tae feed a family. Yer {pet} would eat well too, if ye'd learn a bit o' cookin', for a beast likes a warm meal as much as any dwarf." },
      },
      choices = {
        { text = "I'll take only what the pot needs.", next = "BACK", reply = "That's the way, an' ye'll be welcome at my kettle any day, for a hunter who respects the pot respects the cook.", fx = { align = { honor = 1 } } },
        { text = "I'll take all I can, and sell what's left over.", next = "BACK", reply = "Fair enough, an' I'll buy what ye bring, but I'd hate tae see Dun Morogh run out o' boar before the next winter.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "My own brother Emrul, every week, though he'll deny it. Ye might think a recipe's a small thing, but a good cook's livelihood rests on knowin' what nobody else knows, much like yer trade." } },
      choices = {
        { text = "A recipe's a cook's secret. I'll respect yours.", next = "BACK", reply = "Thank ye kindly, an' I'll give ye a taste o' somethin' Emrul's never managed tae steal, which is very rare indeed.", fx = { align = { honor = 1 } } },
        { text = "Secrets are meant to be pried loose. That's the fun.", next = "BACK", reply = "Aye, an' that's what Emrul says every week, an' that's why I keep my best recipes in my head an' no' on paper.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Conjured food? Tastes like nothin' an' cooks like nothin', an' I've tried it. Real cookin' starts wi' real meat an' honest fire, an' I'll make a cook o' ye yet if ye let me." } },
      choices = {
        { text = "Real food from real fire. You've convinced me, Daryl.", next = "BACK", reply = "Ha, that's what I like tae hear, an' I'll make a cook o' ye yet, for there's nothin' like a real meal after a long day.", fx = { align = { order = 1 } } },
        { text = "Conjured food fills the belly. Taste is a luxury.", next = "BACK", reply = "Fills it, aye, but it doesnae warm yer heart, an' I'd hate tae see ye go through life without a decent stew.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Every week, for Nissa Firestone, who teaches first aid, sends down orders for broth, an' I make it the way my mother did, wi' bones an' barley an' nothin' fancy. Nissa says it does as much as her bandages, but she'll never say it in front o' her students." } },
      choices = {
        { text = "Feeding the sick is holy work, Daryl. Keep doing it.", next = "BACK", reply = "I will. Nissa says it does as much good as her bandages, an' I never argue wi' Nissa about anythin'.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Broth is broth. Healing is the priests' work, not the cook's.", next = "BACK", reply = "Maybe so, but broth's the first healin' my mother ever gave me, an' I'll go on makin' it whether the priests approve or no'.", fx = { align = { light = -1 } } },
        { text = "Teach me a recipe instead.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Somethin' that sticks tae yer ribs, like boar an' barley stew, an' plenty o' it, for a paladin on an empty stomach is just a very heavy dwarf. I'll teach ye how tae make it, an' ye'll thank me in the Wetlands." } },
      choices = {
        { text = "I'd share it with the soldiers marching beside me.", next = "BACK", reply = "That's the right answer, an' I'll teach ye tae make enough for the whole column, for a paladin who feeds their soldiers leads them well.", fx = { align = { honor = 1 } } },
        { text = "A paladin's strength comes first. I'll eat my fill before sharing.", next = "BACK", reply = "Fair enough, for an empty paladin's no use tae anyone, but mind ye leave a bowl for the lads at the back.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Daryl?", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "It's helped everyone else who's sat at this kettle, so I dinnae see why ye'd be any different. Just keep that wee horned thing off the spice rack, for my brother Emrul charges me a fortune for every pinch, an' I'll no' pay twice." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "It's helped everyone else who's sat at this kettle, an' I'll gladly ladle ye some, though yer demon's been leanin' over the steam an' I dinnae think it's admirin' the broth. Just keep it off the spice rack, for my brother Emrul charges me a fortune for every pinch, an' I'll no' pay twice." },
      },
      choices = {
        { text = "Thank you, Daryl. I'll gladly eat.", next = "BACK", reply = "Ye're welcome, an' eat as much as ye like, for my kettle doesnae care what ye carry, only whether ye're hungry.", fx = { align = { light = 1 } } },
        { text = "Save your food. I don't need comforting.", next = "BACK", reply = "Suit yerself, but the offer stands, for nobody leaves my kettle without bein' asked at least twice, an' that was once.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Robes, is it! Ye'll eat before ye pray, I hope, for I've seen too many o' yer lot faint over a bowl o' soup they forgot tae finish." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Ye've the Light's own armour on! Ye'll be wantin' somethin' heavy, I'd wager, for that plate burns more than a forge does, an' I've a stew that'll carry ye through a day's march." },
        { id = "h_default", key = true,
          text = "Daryl Riknussun, cook, an' welcome tae the Bronze Kettle. I teach anyone who wants tae learn, from a fresh recruit wi' a boar haunch tae a grizzled mountaineer who's lived on hard biscuits too long." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "A rogue in my kitchen? Ye'll find nothin' worth stealin' but my recipes, an' those I keep in my head." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage at the Bronze Kettle! I'll teach ye tae cook, but I'll no' have ye conjurin' the ingredients." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Ye've a soldier's look, so sit ye down! Ye'll have been livin' on hard biscuits, I'd wager, an' I can fix that in an afternoon." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter! Now there's a cook's best friend, for ye bring me the meat an' I'll show ye what tae do wi' it." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "Ye smell o' green things, druid! Ye'll know yer herbs, then, an' a cook who knows his herbs is halfway tae a good stew." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "Sit down an' have a sausage, for there's no trouble in the world a good meal cannae shrink, an' ye look like ye've a few, an' some ye'd rather no' name." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman at the Bronze Kettle! Ye'll know a good fire, then, so tell me true if mine's any good." },
      },
      again = {
        { id = "h_again", text = "The pot's on, so we've a minute. What would ye like tae know?" },
        { id = "h_again2", text = "Another question? Ye'll make a cook yet." },
      },
      choices = {
        { text = "Teach me to cook.", next = "BUSINESS" },
        { text = "What should a beginner cook first?", next = "first" },
        { text = "What's the finest dish in Ironforge?", next = "finest" },
        { text = "The dwarf selling spices out front looks like kin of yours.", next = "emrul" },
        { text = "Do dwarves eat anything that isn't meat?", next = "k_elf", when = { race = "NightElf" } },
        { text = "Has anyone tried to steal your recipes, Daryl?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Couldn't a mage conjure what you need?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "What should a warrior know how to cook, Daryl?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "What meat do you most want hunters to bring you?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "I'd guess you cook for the sick now and then, Daryl.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "What should a paladin eat before a long march, Daryl?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Could you cook something without meat for a druid?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Can a good meal really help someone carrying what I carry, Daryl?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Does a shaman cook any differently, Daryl?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "I'll come back hungry.", next = "END" },
      },
    },

    first = {
      lines = {
        { id = "fi_default", text = "Boar, an' plenty of it, for Dun Morogh's full o' the beasts an' they're no' hard tae cook. Roast a few haunches over a fire, an' when ye can do that wi'out burnin' it, come back an' I'll teach ye somethin' wi' spice in it." },
      },
      choices = {
        { text = "Does good food really matter on the road?", next = "first_why" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    first_why = {
      lines = {
        { id = "fw_default", text = "I've seen hearty stew do more for a tired company than any speech from a captain. Ye'll heal faster wi' a full belly, an' ye'll fight better wi' a good one." },
      },
      choices = {
        { text = "A good meal is worth sharing with the whole company.", next = "BACK", reply = "Now ye're talkin' like a cook! A shared meal is a full company, an' a full company comes home more often than an empty one.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "I'll keep the best food for myself.", next = "BACK", reply = "Fair enough, but ye'll find a company that eats together fights together, an' ye might want them on yer side someday.", fx = { align = { honor = -1 } } },
      },
    },

    finest = {
      lines = {
        { id = "fn_default", text = "Ask ten dwarves an' ye'll get ten answers, but mine's a proper roast wi' Thunderbrew ale in the gravy. The folk in Thelsamar will tell ye it's their blood sausages, an' they're wrong, but I'll no' say it tae their faces." },
      },
      choices = {
        { text = "I've had those sausages. They're very good.", next = "finest_sausage" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    finest_sausage = {
      lines = {
        { id = "fs_default", text = "Fine, fine, they're very good, but they're a breakfast, no' a feast. Don't tell anyone in Loch Modan I admitted that much." },
      },
      choices = { { text = "Your secret's safe with me.", next = "BACK", fx = { affinity = 1 } } },
    },

    emrul = {
      lines = {
        { id = "em_default", key = true, text = "That's my brother Emrul, an' he sells the spices an' recipes I teach wi', at prices I'd call criminal if he werenae family. We've shared this shop for years an' argued in it every day." },
      },
      choices = {
        { text = "You two must argue all day long.", next = "emrul_argue" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    emrul_argue = {
      lines = {
        { id = "ea_default", text = "Salt, mostly, an' whose turn it is tae scrub the kettle, an' whether our mother's stew had carrots in it. It did, an' he knows it did, but he'll never say so." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    k_elf = {
      lines = {
        { id = "ke_default", text = "We eat bread, an' cheese, an' mushrooms from the deep caves, though I'll grant ye there's meat in most of it. Bring me somethin' from yer forests an' I'll find a way tae cook it that'd make a Darnassian smile." },
      },
      choices = {
        { text = "I'd like to see you try.", next = "BACK", fx = { affinity = 1 } },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Our father ran a kitchen in the Military Ward, an' Emrul an' me grew up peelin' potatoes for a whole regiment." } },
    advice = { { id = "tp_ad", text = "Taste as ye go. A cook who doesn't taste is only guessin'." } },
    booty_bay = { { id = "tp_booty_bay", text = "The pirates in Booty Bay eat better than kings, so I've heard, all fish an' spice an' rum. I'd like tae cook fer them one night, though I'd want my wages paid in advance." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "Food on a stick, every bit o' it, an' half o' it fried in oil older than me. Still, I've never had a better roast from a cart in my life." } },
    everlook = { { id = "tp_everlook", text = "Everlook's goblins import their spice from Booty Bay an' sell it fer triple. My brother Emrul thinks that's a fine business model, an' it's why I'm worried about him." } },
    _none = { { id = "tp_none", text = "Couldnae tell ye, friend. If it's no' edible, it's no' my business." } },
  },
}

-- Emrul Riknussun: cooking supplies at the Bronze Kettle; Daryl's brother.
P:NPC {
  key = "if_emrul", id = TODO_NPC("Emrul Riknussun"), name = "Emrul Riknussun",
  bible = "bibles/great_forge_crafts.md", role = "vendor", tier = "service",
  communities = { "ironforge" }, temper = { "sharp" }, values = { "practical", "proud" },
  notices = { "hunger", "lock_shadow" },

  impression = {
    first = "He hides his fondness for his brother Daryl under endless complaining.",
    third = "{name} met Emrul Riknussun, Daryl's brother, who sells spices and recipes beside the Bronze Kettle.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again! I knew ye had the taste for it, an' I've been tellin' Daryl so all week." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Spices are spices, an' I'll sell ye yer salt. But I'll weigh it in front o' ye, so neither of us has cause tae complain." },
    { id = "g_default", text = "Spices, salt an' recipes, all at honest prices, whatever my brother's told ye." },
    { id = "g_back", when = { metBefore = true }, text = "Back for more spice? I knew ye'd get the taste for it." },
  },

  notice = {
    { id = "n_hungry", cat = "hunger", when = { profession = { "Cooking" } },
      text = "Ah, a cook. Let me guess: Daryl taught ye somethin' an' sent ye tae me for the spices, as he always does." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The spices have gone flat since ye walked up, an' the saffron smells o' nothin' at all, which it never does. I'll take yer coin, for it spends the same, but I'll air the stall out after ye go." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Better pepper, I'd hope! It came in damp through the Wetlands, an' I swear the whole crate's been sulkin' since. Daryl says I'm daft tae think spices have moods, but Daryl also says he's the better-lookin' brother, so ye can see where his judgment lies." } },
      choices = {
        { text = "Damp pepper should be sold as damp pepper, and cheaper.", next = "BACK", reply = "Aye, an' it is, wi' a sign tae say so, though my brother calls that bad business.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Dry the crate out and sell it as fresh. Nobody would ever know.", next = "BACK", reply = "The Kettle would know, an' my brother's tongue would know, so I'll thank ye for nothin'.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "I'll not pretend, Emrul. Spices have no spirits.", next = "BACK", reply = "Ha, fair enough, an' Daryl would agree wi' ye, but I'll still be talkin' tae my pepper when nobody's watchin'.", fx = { align = { honor = 1 } } },
        { text = "For a fair price, I'll whisper sweet things to your pepper.", next = "BACK", reply = "Now there's a business proposal I can respect, an' I'll pay ye in pepper, if it ever stops sulkin' long enough tae be sold.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Stormwind ships, mostly, an' a few from Darnassus that yer people sell dear. Some I couldnae tell ye the source of, but they smell right an' they cook right, an' I've no' poisoned a customer yet." } },
      choices = {
        { text = "A merchant should know where his goods come from.", next = "BACK", reply = "Mostly. Some caravans dinnae like questions, though, an' the spices are too good tae turn away.", fx = { align = { honor = 1 } } },
        { text = "If they cook right, the source hardly matters.", next = "BACK", reply = "That's my thinkin' too, an' I'll no' apologise for it, for a good spice is a good spice, wherever it grew up.", fx = { align = { honor = -1 }, affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Daryl will tell ye otherwise, but Daryl puts nutmeg in everythin'. A warrior on the march eats the same boar every night, an' a pinch o' the right spice turns it from a chore intae a reason tae come home." } },
      choices = {
        { text = "Salt's enough for me. I'll not waste coin on spice.", next = "BACK", reply = "Fair enough, an' salt's honest, but ye'll be eatin' the same boar every night, an' ye'll come back for a pinch o' somethin' eventually.", fx = { align = { order = 1 } } },
        { text = "Give me the spice. A soldier deserves a little joy.", next = "BACK", reply = "Ha, that's the spirit, an' I'll find ye a wee pouch that'll make every supper on the march a celebration.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Mild spices an' a pinch o' salt, an' no' a grain more, for boar's got its own flavour if ye let it. Daryl would drown it in nutmeg, but he's my brother, so I'll say only that he's wrong." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Mild spices an' a pinch o' salt, an' no' a grain more, for boar's got its own flavour if ye let it. Yer {pet} would like a bit o' seasonin' too, I'd wager, though most beasts are happy wi' what ye kill raw." },
      },
      choices = {
        { text = "Keep it simple. Let the meat speak for itself.", next = "BACK", reply = "That's the way. Ye'll taste the boar as it ought tae be, which is more than Daryl's students ever do.", fx = { align = { order = 1 } } },
        { text = "Drown it in spice. The more the better.", next = "BACK", reply = "Ha, ye'd get on wi' my brother, then, an' I'll sell ye the nutmeg, but I'll no' be eatin' at yer fire.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "No' often, but the last one took my saffron an' sold it back tae me at the auction. I'd admire it if it hadnae been my saffron, an' I've no' forgiven him yet." } },
      choices = {
        { text = "Stealing from a shopkeeper is low. I won't do it.", next = "BACK", reply = "Thank ye, for that's more than the last rogue said, an' I'll trust ye a wee bit more for it, though I'll still count the saffron.", fx = { align = { honor = 1 } } },
        { text = "Selling it back to you was rather clever, Emrul.", next = "BACK", reply = "Clever, aye, an' I'll no' deny it, but I'll be waitin' for him at the auction next time, an' then we'll see who's clever.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Some do, for they say gold like yours comes from places it shouldnae. I'll take it, mind, for it spends the same, but I'll no' pretend there's nobody in the Commons who'll look at ye sideways." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Some do, for they say a warlock's gold comes from places it shouldnae, an' havin' yer demon stand by while ye count it out doesnae help. I'll take yours, mind, for it spends the same, but the cook at the next stall has moved his whole pot tae the far side since ye arrived." },
      },
      choices = {
        { text = "My coin's honestly earned, Emrul. You've nothing to fear.", next = "BACK", reply = "I'll take ye at yer word. I've no' the time tae ask where every copper's been anyway.", fx = { align = { light = 1 } } },
        { text = "Where my gold came from is none of your business.", next = "BACK", reply = "Fair enough, an' I'll no' ask, but I'll count it twice before I take it, for coin from strange places sometimes comes back for itself.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Now an' again, when nobody's lookin', for if Daryl hears o' it he'll say I've gone soft. A pinch o' salt makes a poor man's supper bearable, an' I'll no' turn a hungry dwarf away, whatever my brother says about my prices." } },
      choices = {
        { text = "Feeding folk does more good than most prayers, Emrul.", next = "BACK", reply = "Thank ye, an' dinnae tell Daryl, for he'll never let me forget it, an' I've a reputation for bein' sharp tae keep up.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "You should charge them fairly. Charity makes beggars.", next = "BACK", reply = "Aye, maybe, an' I'll no' make a habit o' it, but a hungry dwarf's no' a beggar, an' I'll no' send one away empty.", fx = { align = { light = -1 } } },
        { text = "Show me your supplies, Emrul.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Fair as the Great Forge is hot, an' Daryl only says otherwise because he wants a discount for bein' my brother. The spices come from Stormwind an' further, an' the caravans cost what they cost, so ye can take it up wi' the road." } },
      choices = {
        { text = "I believe you. An honest trader deserves to be trusted.", next = "BACK", reply = "Thank ye kindly, an' I'll remember it, for it's rarer than ye'd think tae find a customer who believes a trader.", fx = { align = { honor = 1 } } },
        { text = "Every trader says that. I'll take your brother's word.", next = "BACK", reply = "Ha, then ye'll pay my prices anyway, for my brother's word has never once put pepper on anybody's plate.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Emrul?", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Not a bit, an' I'll stand by that, for real spice comes all the way from Booty Bay an' Theramore, an' ye can taste every league o' the journey. Daryl says my prices are robbery, but he's never once complained about the flavour." },
      },
      choices = {
        { text = "Real spice is worth the price, then.", next = "BACK", reply = "It is. Ye'll taste the difference the first time, an' then ye'll never go back tae conjured salt.", fx = { align = { order = 1 } } },
        { text = "Conjured is cheaper. Flavour's overrated.", next = "BACK", reply = "Overrated, {g:he|she} says, in my shop, an' I'll forgive ye this once, but only because ye've clearly never tasted proper saffron.", fx = { align = { order = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest wantin' spices! Ye'll be cookin' for the poor, I suppose, an' I'll no' charge ye extra for the salt, though I'll no' charge ye less either." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Ach, look at the plate on ye! Ye'll be needin' salt, for a soldier's supper wi'out salt is a sad thing, an' I'd hate tae see a paladin sad." },
        { id = "h_default", key = true,
          text = "Emrul Riknussun, cookin' supplies, an' the better-lookin' Riknussun, no matter what ye've heard. If Daryl's taught ye a recipe, I've the spices for it, an' a few recipes he hasnae thought o' yet." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "Ye've the quick eyes o' a rogue! I'll be watchin' my spice jars, mind, for some o' them cost more than a sword." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "Spices, is it? I'll be checkin' yer coin for brimstone before I take it, by the smell o' ye." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Ye've a soldier's appetite, I'd wager! Ye'll want salt, then, for there's nothin' sadder than a soldier's supper wi'out it." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Ye keep a beast, eh? Ye'll be the one bringin' Daryl his meat, then, an' I'll be the one makin' it taste o' somethin'." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "There's moss on yer boots, druid! Ye'll be wantin' herbs, then, an' I've a few that Daryl doesnae even know the names of." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "I see robes an' a staff. Dinnae even think about conjurin' cinnamon, for I've heard o' mages tryin', an' it tastes o' nothin' but disappointment." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "The spirits walk wi' ye, do they! Daryl's goin' tae want ye for his fire, but come tae me first, for I'll pay ye more for a kind word tae my spice chest." },
      },
      again = {
        { id = "h_again", text = "There's a customer behind ye, I think, but carry on." },
        { id = "h_again2", text = "Get on with it, then; I've Daryl's prices tae grumble at." },
      },
      choices = {
        { text = "Show me your supplies.", next = "BUSINESS" },
        { text = "Daryl says your prices are criminal.", next = "prices", when = { heardLine = "if_daryl.em_default" } },
        { text = "Where do your spices come from?", next = "spices" },
        { text = "Which recipe would you recommend?", next = "recipe" },
        { text = "Do rogues steal spices from you often?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Do people really worry where my coin comes from?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Why should a warrior care about spices, Emrul?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "What spice would you put on wild boar, Emrul?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Do you ever give spices to the poor, Emrul?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Are your spice prices fair, Emrul? Your brother says otherwise.", next = "xapala", when = { class = "PALADIN", heardLine = "if_daryl.em_default" } },
        { text = "Where do your spices come from, Emrul?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Can't conjured spices match yours, Emrul?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "What would a kind word to your spice chest get you?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Goodbye, Emrul.", next = "END" },
      },
    },

    prices = {
      lines = {
        { id = "pr_default", text = "Of course he does, for he's never bought a thing in his life; he just sends his students tae me. Spice comes a long way tae reach a mountain, an' somebody has tae pay the gryphon." },
      },
      choices = {
        { text = "Fair prices are a duty to your customers.", next = "BACK", reply = "They are. But fair includes the caravan's wages, an' caravans dinnae come cheap through the Wetlands.", fx = { align = { honor = 1 } } },
        { text = "Charge what they'll pay. That's business.", next = "BACK", reply = "That's the trade, aye, an' I'll no' pretend otherwise, but dinnae tell Daryl ye agreed wi' me, or he'll stop speakin' tae ye.", fx = { align = { honor = -1 }, affinity = 1 } },
      },
    },

    spices = {
      lines = {
        { id = "sp_default", text = "Mild spices come up from Stormwind on the tram, an' the hot ones come by ship tae Menethil an' then over the mountains. Every time the Dragonmaw block the Wetlands road, my prices go up, an' Daryl calls me a thief." },
      },
      choices = {
        { text = "So the tram brings spices too.", next = "spices_tram" },
        { text = "Let me take this in another direction.", next = "BACK", fx = { learn = { "dragonmaw" } } },
      },
    },
    spices_tram = {
      lines = {
        { id = "st_default", text = "It brings everythin', now that the gnomes have it runnin' under the sea tae Stormwind. I don't like ridin' it myself, for there's a whole sea o' water above ye, but the spice doesnae mind." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    recipe = {
      lines = {
        { id = "re_default", text = "Start wi' somethin' hearty that ye can make from what ye kill on the road, like boar or crocolisk. Fancy dishes are for folk who sit at home, an' ye don't look like one o' them." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Daryl got the cookin' an' I got the head for figures, an' between us we make one decent dwarf." } },
    advice = { { id = "tp_ad", text = "Keep yer salt dry. Ye'd be amazed how many adventurers don't." } },
    booty_bay = { { id = "tp_booty_bay", text = "The finest spices in the world come through Booty Bay, an' I pay through the beard fer them. My brother complains about my prices, but I'd like tae see him haggle wi' a goblin." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan sells spices from the desert that'd blister yer tongue, an' I keep a pinch on the shelf fer the brave. Daryl says it's a menace, an' he's right." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Faire buys my cheapest spices an' sells them back tae the crowds as Darkmoon magic. I'm no' complainin', mind, fer they pay on time." } },
    _none = { { id = "tp_none", text = "Never heard of it, an' I've heard of most things that come through the Great Forge." } },
  },
}

-- Nissa Firestone: first aid trainer at the Ironforge Physician; sends experts to Theramore.
P:NPC {
  key = "if_nissa", id = TODO_NPC("Nissa Firestone"), name = "Nissa Firestone",
  bible = "bibles/great_forge_crafts.md", role = "trainer", tier = "service",
  communities = { "ironforge" }, temper = { "brisk" }, values = { "practical", "compassionate" },
  notices = { "weary", "lock_soulstone" },

  impression = {
    first = "She is gentle with wounds and brisk with everything else.",
    third = "{name} met Nissa Firestone, who teaches first aid at the Ironforge Physician.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, ye're back, an' wi' clean bandages this time, I'd wager. Sit down; it's always a pleasure teachin' ye." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll teach ye tae bind a wound, for I'd let nobody bleed for want o' learnin'. That's as far as my kindness goes today." },
    { id = "g_default", text = "Sit down if ye're bleedin', an' stand if ye're no'. Which is it?" },
    { id = "g_back", when = { metBefore = true }, text = "Back again, an' still in one piece, I see. Good, keep it that way." },
  },

  notice = {
    { id = "n_hurt", cat = "weary", when = { durability = { max = 0.25 } },
      text = "Yer armor's in tatters, so I'd guess what's under it's no' much better. Let me see, an' don't argue." },
    { id = "n_lock_soulstone", cat = "lock_soulstone", when = { aura = { 20707, 20762, 20763, 20764, 20765 } },
      text = "Ye've a soul tied up in a stone, I can see the shiver o' it on ye, an' that tells me ye expect tae die. I'd rather ye didnae, for I can bandage a wound but I cannae bandage that, so mind yerself out there." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Aye, an' gladly, though I'm a physician first an' a believer second. A bandage I understand: clean it, bind it, keep it dry. What the priests do I've stopped askin' about, an' what ye do I havenae even begun tae ask, but a soldier doesnae care where the healin' comes from, so long as it comes." } },
      choices = {
        { text = "A healer should treat friend and foe alike, without asking questions.", next = "BACK", reply = "That's the oath I took, an' I've stitched up dwarves I'd no' share a table wi'.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Bandages are dear. Save them for those who can repay you.", next = "BACK", reply = "Then ye'll never make a physician, for the ones who cannae pay bleed just the same.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Healing is healing. I'll stand beside your bandages gladly.", next = "BACK", reply = "I'll be glad o' ye. A shaman an' a roll o' linen together have saved more dwarves than either alone.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Bandages are for those without a better gift.", next = "BACK", reply = "Maybe so, but a gift runs out, an' linen doesnae, an' I've seen gifted healers bleed out for want o' a simple bandage.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "It's quicker, but quick isnae always good, for I've seen spells close a wound wi' dirt still in it. Clean it first, an' then do what ye like wi' yer leaves an' yer moonlight." } },
      choices = {
        { text = "Sound practice first and magic second. You're right.", next = "BACK", reply = "That's it exactly. I'll be glad o' ye in the infirmary, so long as ye wash yer hands first.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Nature mends better than linen and needles ever will.", next = "BACK", reply = "Maybe it does, eventually, but a wound doesnae wait for eventually, so learn the linen, an' then ye can argue with me.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Every warrior should, for ye're the one standin' in front when the trogg's club comes down, an' the priest's usually standin' behind ye. A good bandage won't make ye whole, but it'll keep ye on yer feet long enough tae get somewhere that can." } },
      choices = {
        { text = "I'll learn it, and bandage others before myself.", next = "BACK", reply = "The ones ye bandage will watch yer back for the rest o' their lives. That's worth more than any medal.", fx = { align = { honor = 1 } } },
        { text = "I'll learn it to keep myself standing first.", next = "BACK", reply = "Fair enough, for a warrior who falls is no use tae anyone, but dinnae forget the others once ye're standin'.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Hunters get bitten more than most, an' bites fester, which is worse than any cut. A bear's claw's dirty an' a wolf's tooth's dirtier, an' I've had tae clean both out o' more hunters than I care tae count." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Hunters get bitten more than most, an' bites fester, which is worse than any cut. An' I'll no' bandage yer {pet}, before ye ask; I'm a physician, no' an animal doctor, though I've been asked." },
      },
      choices = {
        { text = "I'll keep my wounds clean and come to you.", next = "BACK", reply = "Good. The hunters who come early are the ones who keep their hands, an' their beasts.", fx = { align = { order = 1 } } },
        { text = "Bites heal on their own, mostly. I'll manage.", next = "BACK", reply = "Mostly, aye, until they dinnae, an' then ye'll be in here wi' a hand like a melon, so come before it gets that far.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Trolls can throw spears too, ye know, an' mages at the back throwin' fire always seem tae forget it. Learn tae wrap a wound, an' ye'll live long enough tae get good at the rest." } },
      choices = {
        { text = "Then I'll learn properly and help the others too.", next = "BACK", reply = "The others will thank ye. Ye'll find they stand a wee bit closer when they know ye can patch them up.", fx = { align = { honor = 1 } } },
        { text = "I'll learn it for myself. Others can look after themselves.", next = "BACK", reply = "Then ye'll be patched up an' alone, an' I've seen that end badly, so learn it for them too, if only for yer own sake.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Some o' yer sort do, an' I've patched up a few dwarves who came out o' a fight paler than they went in. A bandage costs ye nothin' but a strip o' cloth, an' it costs nobody else a thing." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Some o' ye do, an' I've patched up a few dwarves who came out o' a fight paler than they went in, so ye'll understand why I've put my cot between yer demon an' my patients. A bandage costs ye nothin' but a strip o' cloth, an' it costs nobody else a thing, which is more than I can say for that one." },
      },
      choices = {
        { text = "A bandage it is, Nissa. I'll leave your patients be.", next = "BACK", reply = "Thank ye, for my patients have enough troubles wi'out somebody drawin' on them while they're lyin' still.", fx = { align = { light = 1 } } },
        { text = "Their life serves me better than it serves them.", next = "BACK", reply = "Then ye'll no' be welcome in my infirmary, an' I'll be tellin' the guards tae keep ye well away from my patients.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Resent ye? No, but I've seen too many soldiers die waitin' for a priest who was busy healin' somebody else. The Light, or Elune, or whatever ye pray tae, is a fine thing, but a bandage is always there, an' it doesnae get tired." } },
      choices = {
        { text = "Then we're both healers, Nissa. I'll learn the bandages too.", next = "BACK", reply = "We are. A priest who knows the linen never leaves a soldier waitin'.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Prayer heals what bandages can't. My way is better.", next = "BACK", reply = "Maybe it does. But I've watched soldiers die waitin' for prayers, an' none waitin' for linen.", fx = { align = { light = -1 } } },
        { text = "Teach me first aid, then.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Protect them, every time, for I'd rather never see a wound than mend a hundred. But ye'll no' stop every blade, paladin, so learn the bandages, an' when ye can't protect them, at least ye can keep them breathin'." } },
      choices = {
        { text = "Protect the weak first. That's what a paladin is for.", next = "BACK", reply = "That's it. Do it well, paladin, an' I'll see fewer wounds in my infirmary.", fx = { align = { honor = 1 } } },
        { text = "Healing wins wars. A shield only buys time.", next = "BACK", reply = "Healin' wins wars, aye, but only if there's somebody left tae heal, so keep yer shield up while ye're at it.", fx = { align = { honor = -1 } } },
        { text = "Teach me first aid, Nissa.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Who's comin' tae patch ye up when a job goes wrong in some dark corner? Nobody, that's who. Learn tae wrap a wound tight an' quick, an' ye'll walk out o' places other folk get carried out of." },
      },
      choices = {
        { text = "Teach me, then. I'll learn it properly.", next = "BACK", reply = "I'll teach ye tight an' quick. A rogue who can bandage a wound in the dark is a rogue who comes home.", fx = { align = { order = 1 } } },
        { text = "I don't get hit, Nissa.", next = "BACK", reply = "Everyone gets hit eventually, an' the ones who say they dinnae are the ones I see on my table, so learn it anyway.", fx = { align = { order = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Ye wear the Light like a badge! Ye'll have the Light in yer hands, I suppose, but I'll still teach ye bandagin', for ye'll no' always have the strength tae use it." },
        { id = "h_default", key = true,
          text = "Nissa Firestone, physician. I teach bandagin' tae anyone wi' sense enough tae learn it, for ye'll no' always have a priest nearby when the trouble starts." },
        { id = "h_priest", when = { class = "PRIEST" },
          text = "Nissa Firestone, physician, an' I see ye're one o' the Light's lot. Don't scoff at bandages, priest, for there'll come a day when ye've no prayer left an' a friend still bleedin'." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage wantin' tae learn bandagin'? Good, for ye'll be the first tae fall when the trolls charge." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "I'll teach ye, but I've seen that grey look on fighters before, an' I'll no' have ye drainin' my patients' life tae heal yerself." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior. Ye'll be bleedin' on my floor sooner or later, so ye might as well learn tae stop it yerself." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Ye keep a beast at yer side, eh? Ye'll want tae learn bandagin' for yer own sake, for yer beast mends quicker than ye do." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "Ye smell o' leaves. Yer kind heal wi' the green, I hear, an' I'll no' say no tae the help, so long as ye don't bleed on my floor." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "Ye move quiet. Ye'll bleed quiet, I expect, but ye'll still bleed, an' I'll thank ye tae do it somewhere other than my floor." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Ye talk tae the elements, do ye! I've heard ye can close a wound wi' water an' a word. If that's true, I'll want tae watch ye do it, an' then I'll want tae know why." },
      },
      again = {
        { id = "h_again", text = "Anythin' else? I've a patient upstairs." },
        { id = "h_again2", text = "Quickly, then; I've wounds waiting." },
      },
      choices = {
        { text = "Teach me first aid.", next = "BUSINESS" },
        { text = "Surely a priest can do what bandages do?", next = "why" },
        { text = "Who can teach me beyond what you know?", next = "beyond" },
        { text = "You must see a great many forge burns.", next = "wounds" },
        { text = "Does a mage at the back really need bandages, Nissa?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Is it true some folk steal life to mend themselves, Nissa?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Should a warrior learn bandaging, Nissa?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Do hunters get hurt often, Nissa?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Do you resent priests, Nissa, for doing your work with prayers?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Is it better to heal the wounded or to protect them, Nissa?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Is a druid's healing as good as a bandage, Nissa?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "What use is first aid to a rogue, Nissa?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Would you want a shaman's healing beside your bandages, Nissa?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Thank you, Nissa.", next = "END" },
      },
    },

    why = {
      lines = {
        { id = "wh_default", text = "A roll o' linen in yer pack never runs out o' mana. Priests get tired, an' priests get killed, an' some days there isnae one for a day's walk." },
      },
      choices = {
        { text = "The Light provides, but it's wise to be ready.", next = "BACK", reply = "That's it exactly. Trust the Light all ye like, so long as ye carry the linen as well.", fx = { align = { light = 1 } } },
        { text = "I'd trust linen over prayers any day.", next = "BACK", reply = "Ha, ye'll find no argument here, but dinnae tell the priests upstairs I agreed wi' ye, for I've tae work wi' them.", fx = { align = { light = -1 }, affinity = 1 } },
      },
    },

    beyond = {
      lines = {
        { id = "be_default", text = "Once ye're past what I teach, ye'll want a book called Expert First Aid, sold by Deneb Walker at Stromgarde in the Arathi Highlands. After that, it's Doctor Gustaf VanHowzen in Theramore, who treats the wounded at the barracks there." },
      },
      choices = {
        { text = "Theramore is a long road. Is there no one nearer?", next = "beyond_theramore" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    beyond_theramore = {
      lines = {
        { id = "bt_default", text = "Theramore's holdin' the line in Dustwallow Marsh, an' VanHowzen sees more wounded there in a week than I see in a season. He'll test ye on real soldiers, no' practice dummies, an' if ye pass, there's no better healer wi' a bandage in the Alliance." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    wounds = {
      lines = {
        { id = "wo_default", text = "Burns from the Great Forge, mostly, an' broken toes from dropped ingots. Then the mountaineers come in from Loch Modan wi' trogg bites, an' those are worse, for troggs don't wash." },
      },
      choices = {
        { text = "Do you ever treat anyone you shouldn't?", next = "wounds_who" },
        { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "troggs" } } },
      },
    },
    wounds_who = {
      lines = {
        { id = "ww_default", text = "I treat whoever's bleedin', an' I ask their business afterwards. A guard once brought me a Dark Iron prisoner wi' a broken arm, an' I set it as well as I'd set the King's." },
      },
      choices = {
        { text = "That's right. A healer shouldn't take sides.", next = "BACK", reply = "That's how I see it, an' I'm glad ye agree, for a healer who picks sides soon finds they've no side left tae pick.", fx = { align = { order = -1 }, affinity = 1, learn = { "dark_iron" } } },
        { text = "I'd have left him for the guards.", next = "BACK", reply = "Then he'd have died, an' the guards would have lost their prisoner, an' that's no' a trade I'd make in my infirmary.", fx = { align = { order = 1 }, learn = { "dark_iron" } } },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I patched up soldiers in the Second War, an' I've been patchin' up adventurers ever since. Adventurers are worse patients." } },
    advice = { { id = "tp_ad", text = "Bandage first, ask questions after. The wound won't wait for yer curiosity." } },
    scourge = { { id = "tp_scourge", text = "The plague wounds dinnae close right, an' they smell wrong, an' I've seen a few come through here from the north. Burn the bandages an' wash yer hands twice." } },
    holy_light = { { id = "tp_holy_light", text = "The priests mend with prayer an' I mend wi' linen, an' between us we lose fewer than we would alone. Dinnae tell High Priest Rohan I said that, for he'd be insufferable." } },
    second_war = { { id = "tp_second_war", text = "I learned my trade in the Second War, stitchin' soldiers who came back from the front wi' axe cuts I couldnae believe they'd survived. Most o' them did, an' I'm proud o' that." } },
    _none = { { id = "tp_none", text = "That's no' a wound, so it's no' my concern." } },
  },
}

-- Gimble Thistlefuzz: enchanting trainer in Thistlefuzz Arcanery; jumpy and suspicious; kin to Tilli.
P:NPC {
  key = "if_gimble", id = TODO_NPC("Gimble Thistlefuzz"), name = "Gimble Thistlefuzz",
  bible = "bibles/great_forge_crafts.md", role = "trainer", tier = "service",
  communities = { "ironforge" }, temper = { "anxious" }, values = { "curious", "careful" },
  notices = { "arcane" },

  impression = {
    first = "He jumps at every footstep, sure someone wants his formulas.",
    third = "{name} met Gimble Thistlefuzz, a nervous gnome who teaches enchanting in Ironforge.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you, which is a relief, because the door ward chimed in the friendly key, and it's only ever done that for three people." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh! Oh, it's you. Stand on the mat where I can see you, please, and don't touch the rods, because I've counted them." },
    { id = "g_default", text = "Who's there? Oh, a customer, and you set off my door ward, which I calibrated myself to catch exactly that. You might have knocked, you know." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, it's you again. I suppose you can come in, since nothing went missing after your last visit; I counted, down to the last pinch of dust." },
  },

  notice = {
    { id = "n_mage", cat = "arcane", when = { class = { "MAGE", "WARLOCK" } },
      text = "You're humming with magic, aren't you? Please don't touch the rods on the shelf, for they're very sensitive and so am I." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Not in the least, which is what makes it fascinating! I bind energy in by rule and rune, and you ask the elements nicely and they agree, apparently. If I could work out why they agree, I could probably sell it, but I suspect you'd object." } },
      choices = {
        { text = "An enchanter should tell buyers exactly what a rune can do.", next = "BACK", reply = "Precisely, and I write it on a little card for every customer, in triplicate, because that's what honesty looks like.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Let them think the enchantment's stronger. Confidence is half the magic.", next = "BACK", reply = "That's how somebody ends up with a sword that fizzles mid-swing, and then they come back to my shop, shouting.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "I'd object. The elements aren't for sale, Gimble.", next = "BACK", reply = "Oh, I wouldn't dream of selling them, honestly, I'd only want to understand them, which is a different thing, I think, mostly.", fx = { align = { honor = 1 } } },
        { text = "Work it out, and we'll split the profits.", next = "BACK", reply = "Profits? Oh dear, you're tempting me, and I'm a very easily tempted gnome, but let's start with a notebook and see where it goes.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Everything borrows from something, and enchanting borrows the magic already soaked into whatever you break down. I've never heard a tree complain about it, but then I've never asked one." } },
      choices = {
        { text = "Borrowed power should be used with care and gratitude.", next = "BACK", reply = "That's lovely, and I'll try to remember it, though I'm not sure how to thank a broken staff for its magic.", fx = { align = { honor = 1 } } },
        { text = "Magic is a tool. Gratitude doesn't come into it.", next = "BACK", reply = "That's how I've always seen it, though now you've said it, I feel a little guilty about the last staff I broke down.", fx = { align = { honor = -1 }, affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Stronger, sharper, steadier, and on a good day it'll make the troggs think twice before they swing at you. I can't tell you how, of course, but I can tell you a well-enchanted axe is worth three plain ones in the Gol'Bolar Quarry." } },
      choices = {
        { text = "I trust my own arm more than any enchantment.", next = "BACK", reply = "That's very sensible, and your arm's a fine one, I'm sure, but an enchantment doesn't get tired in the third hour of a fight.", fx = { align = { honor = 1 } } },
        { text = "Enchant it, then. I'll take any edge I can get.", next = "BACK", reply = "Splendid, and I'll make it a good one, though I'd ask you not to tell anyone how I did it, because I'm not quite sure myself.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Oh yes, a good enchantment on your gloves or your bow will steady your aim better than a deep breath ever could. I'd tell you more, but I've already said too much, and you're looking at my notes." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Oh yes, a good enchantment on your gloves or your bow will steady your aim better than a deep breath ever could. But your {pet} mustn't touch the enchanted rods, please, because the last beast that did glowed for a week." },
      },
      choices = {
        { text = "I'll keep my eyes off your notes, Gimble.", next = "BACK", reply = "Thank you, that's very reassuring, and I'll stop hugging my notebook to my chest quite so tightly now.", fx = { align = { honor = 1 } } },
        { text = "Too late. I've already memorised half of them.", next = "BACK", reply = "Oh no, you haven't, have you, because I'll have to rewrite the whole thing in cipher now, and the last cipher took a month.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "To steal the formulas, of course, and I keep them in a book with three locks, two of which are traps. I'll teach you fairly if you ask fairly, but I'd thank you to keep your hands out of my book." } },
      choices = {
        { text = "I'll ask honestly, Gimble. Your formulas are safe from me.", next = "BACK", reply = "Thank you, that's very kind, and I'll teach you everything I can, so long as you never ask where the third lock is.", fx = { align = { honor = 1 } } },
        { text = "Three locks and two traps? That sounds like a challenge.", next = "BACK", reply = "Oh dear, please don't, because the traps were very expensive and I'd hate to find out they don't work on you.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Oh, I've wondered that myself, because enchanting is just binding power into things, and isn't that what a blessing does? I've tried enchanting a holy symbol once, and it worked very well, though the priest who owned it was very cross with me." } },
      choices = {
        { text = "Faith isn't a formula, Gimble. It can't be bound into things.", next = "BACK", reply = "Perhaps it isn't, and I'll admit the holy symbol didn't care for my runes, but I'd still love to know why.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "If a blessing can be bound into steel, that's worth learning.", next = "BACK", reply = "That's exactly what I think, and if you'd like to help, I've a spare holy symbol and a very large fire bucket.", fx = { align = { light = -1 } } },
        { text = "Tell me about enchanting instead.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Stronger, yes, and sharper and brighter, if you like that sort of thing, which most paladins do. But a hammer is only as good as the arm that swings it, and I can't enchant your arm, though I've thought about it." } },
      choices = {
        { text = "A paladin's strength is in the oath. Enchantments are just extras.", next = "BACK", reply = "That's very noble, and I'll respect it, though an extra sparkle on the hammer never hurt anyone's oath.", fx = { align = { honor = 1 } } },
        { text = "Every advantage is worth having. Enchant my hammer, then.", next = "BACK", reply = "Splendid, a practical paladin, and I'll make it shine so brightly that the troggs will need to squint at you.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Gimble?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "You're wearing robes! Oh, good, you're not here to steal my formulas, are you? No, priests never steal formulas; they only bless them." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A holy knight, is it! Oh, you'll want your hammer enchanted, I suppose, and I can do that, as long as you promise not to tell anyone how I did it." },
        { id = "h_default", key = true,
          text = "Gimble Thistlefuzz, enchanter, and you've found the Arcanery, which most people don't, by design. I can teach you to bind magic into cloth and steel with proper runic precision, if you promise not to tell anyone how I do it." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "You're not here to learn enchanting, are you? Nobody sneaks into the Arcanery to learn enchanting, and I've a ward on the stairs that's never been wrong yet, well, hardly ever." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Gosh, you're large! Oh, you're not here to steal my formulas, are you? No, you'd be much quieter about it, I suppose." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "You've a hunter's eyes! You must have very good eyes, so please don't use them on my notes." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "You've leaves in your hair! You're not here to steal my formulas, are you? No, of course not, your people are much too dignified for that." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman! Oh, splendid. Enchanting binds magic into things, and you seem to persuade things to do magic on their own. I'd love to compare notes." },
      },
      again = {
        { id = "h_again", text = "Quickly, before someone else comes up the stairs and trips the ward again; the recalibration takes me an hour." },
        { id = "h_again2", text = "By all means, but close the door first, if you please, and all the way, because a door left a hair open bleeds arcane residue like a cracked steam pipe." },
      },
      choices = {
        { text = "Teach me enchanting.", next = "BUSINESS" },
        { text = "You seem awfully nervous.", next = "nervous" },
        { text = "How does enchanting actually work?", next = "how" },
        { text = "Who's the gnome downstairs?", next = "tilli" },
        { text = "Who would sneak into the Arcanery?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Can enchanting make a warrior's blade stronger, Gimble?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Can enchanting help a hunter's aim, Gimble?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Can enchanting and faith work together, Gimble?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Would an enchanted hammer make a paladin stronger, Gimble?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Does enchanting ever borrow its power from nature?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Is a shaman's craft anything like enchanting, Gimble?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "I'll leave you in peace.", next = "END" },
      },
    },

    nervous = {
      lines = {
        { id = "ne_default", text = "I'm not nervous, I'm careful, which is different, and you'd be careful too if you'd lost everything once already. When Gnomeregan fell I left behind ten years of notes, four thousand pages in my own cipher, and I've no intention of losing the next ten." },
      },
      choices = {
        { text = "I'm sorry you lost so much.", next = "nervous_lost" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    nervous_lost = {
      lines = {
        { id = "nl_default", text = "Kind of you, I suppose, though it doesn't bring the notes back. I keep copies of everything now, three copies, in three places, and I'm not telling you where any of them are." },
      },
      choices = {
        { text = "Knowledge should be shared, not hidden.", next = "BACK", reply = "Shared? Oh dear, I shared them once, and they went missing, so I'm afraid I'll be keeping these ones very close indeed.", fx = { align = { order = -1 } } },
        { text = "Guarding your work is only sensible.", next = "BACK", reply = "Thank you, at last someone understands, and I'll sleep much better knowing I'm not being paranoid, only sensible.", fx = { align = { order = 1 }, affinity = 1 } },
      },
    },

    how = {
      lines = {
        { id = "hw_default", text = "You take something that already holds magic, a wand or a ring or even a cloak, and you break it down into dust and essence; think of it as dismantling an engine for parts. Then you use a rod to put that magic back into something else, in a shape you choose, and that's the trick of it." },
      },
      choices = {
        { text = "So you destroy one thing to improve another.", next = "how_destroy" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    how_destroy = {
      lines = {
        { id = "hd_default", text = "Exactly, and it's a shame sometimes, when a lovely old ring goes to dust. But the magic doesn't vanish, it only moves, and better it moves into a sword that's useful than sat in a ring nobody wears." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },

    tilli = {
      lines = {
        { id = "ti_default", text = "That's Tilli, and she sells the rods and reagents, and she's family, so you can trust her, more or less. She knows more about my business than I'd like, which is the trouble with family." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I enchanted in Gnomeregan before the fall, three levels down from the Clean Room, and I enchant here now, upstairs, where I can hear people coming." } },
    advice = { { id = "tp_ad", text = "Never disenchant anything you might want back later. I turned my grandmother's brooch into dust once, and she still writes to remind me." } },
    dalaran = { { id = "tp_dalaran", text = "I studied in Dalaran once, for a season, and they nearly caught me reading a formula I wasn't supposed to have. Oh, you didn't hear that, and if anyone asks, I was in the library the whole time." } },
    kirin_tor = { { id = "tp_kirin_tor", text = "The Kirin Tor guard their secrets like dragons guard gold, and they think a gnome can't be trusted with any of them. They're right, of course, but it's rude of them to say so." } },
    scourge = { { id = "tp_scourge", text = "Necromancy is enchanting gone wrong, just wrong in every possible direction, and I won't have it near my shop. Kel'Thuzad was a Dalaran mage once, you know, and it makes my skin crawl.", fx = { learn = { "kelthuzad" } } } },
    _none = { { id = "tp_none", text = "I don't know anything about that, and I prefer it that way, because every new fact is one more thing somebody can steal." } },
  },
}
