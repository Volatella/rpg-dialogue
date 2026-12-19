-- Dun Morogh folk the first passes missed, part 2: Steelgrill's Depot (Bronk Guzzlegear, Loslor Rudge, Yarr Hammerstone)
-- and Brewnall Village with Iceflow Lake (Burdrak Harglhelm, Keeg Gibn, Tristane Shadowstone, Gretta and Paxton Ganter).
-- Voice: bibles/missed_dunmorogh.md
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Bronk Guzzlegear: engineering trainer, Steelgrill's Depot.
P:NPC {
  key = "bronk_guzzlegear", id = TODO_NPC("Bronk Guzzlegear"), name = "Bronk Guzzlegear", gender = "male",
  title = "Engineering Trainer",
  bible = "bibles/missed_dunmorogh.md", role = "trainer", tier = "service",
  communities = { "dunmorogh" }, temper = { "loud", "tinkering" }, values = { "craft", "invention" },
  notices = { "craft", "race" },
  impression = {
    first = "Bronk Guzzlegear teaches engineering at Steelgrill's Depot with a wrench in one fist and a tankard in the other. He shouts over engines that aren't running, out of long habit.",
    third = "{name} met Bronk Guzzlegear, who teaches engineering at Steelgrill's Depot.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "A fellow tinkerer, back again! Ye've still got all ten fingers, {g:lad|lass}, an' I'm startin' tae think ye're careful after all." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll teach ye how things go bang, {class}, for it's my trade. Just stand on the far side o' the bench while I do it." },
    { id = "g_default", text = "Mind the oil, {class}! If ye've come tae learn how things go bang on purpose, ye've found the right dwarf." },
    { id = "g_eng", when = { profession = "Engineering" }, text = "A fellow tinkerer! Show me yer hands, {g:lad|lass}. Aye, ten fingers still, so ye're either careful or new." },
    { id = "g_back", when = { metBefore = true }, text = "Back at the Depot, are ye? Good, hold this spanner a moment while we talk." },
  },
  notice = {
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome at my bench! I'll say this fer yer folk, ye build cleverer than we do, though I've yet tae see a gnomish device that'd survive bein' dropped." },
  },
  start = "hello",
  nodes = {
    q4_first = {
      lines = {
        { id = "q4_first_l", text = "Rough blastin' powder an' a handful o' copper bolts, same as I did, an' same as every engineer in Khaz Modan. Then an arclight spanner, for ye'll want a proper tool before ye try anythin' wi' a fuse, an' after that ye can make yer first wee stick o' dynamite an' run." },
      },
      choices = {
        { text = "A spanner before I'm allowed dynamite?", next = "q4_first2" },
        { text = "I've made all that already, Bronk.", next = "q4_first2_g", when = { profession = "Engineering" } },
        { text = "Powder, bolts, spanner. Got it. Something else.", next = "BACK" },
      },
    },
    q4_first2 = {
      lines = {
        { id = "q4_first2_l", text = "The ones who skip straight tae the dynamite are the ones Steelgrill sends me the repair bill for. A dwarf who's made his own tool respects his work, an' a dwarf who respects his work doesnae light fuses for fun. Well, no' often." },
      },
      choices = {
        { text = "Respect first, explosions later.", next = "BACK", reply = "That's the proper order. Write it on yer bench." },
        { text = "I'm in it for the explosions, honestly.", next = "BACK", reply = "Ha! So was I. Just dinnae tell Beldin." },
      },
    },
    q4_first2_g = {
      lines = {
        { id = "q4_first2_en", when = { profession = "Engineering" }, text = "Have ye now? Then ye'll know a dwarf who's made his own spanner respects his work, an' doesnae light fuses for fun, mostly. Come back when ye're ready for somethin' wi' a bit more bang, an' we'll see what ye've learned." },
      },
      choices = {
        { text = "Respect first, explosions later.", next = "BACK", reply = "Aye, that's the order. Write it on yer bench." },
        { text = "I'm in it for the explosions, honestly.", next = "BACK", reply = "Ha! So was I. Just dinnae tell Beldin." },
      },
    },
    q4_tankard = {
      lines = {
        { id = "q4_tankard_l", text = "Steadies the hand! A wee sip before the delicate work an' the shakes go right out o' my fingers, an' ye can laugh, but I've never once crossed a wire wi' a tankard nearby. The gnomes think it's a joke, an' the gnomes have more scorch marks than me." },
      },
      choices = {
        { text = "That can't be safe.", next = "q4_tankard2" },
        { text = "I think I'd shake more, not less.", next = "q4_tankard2" },
      },
    },
    q4_tankard2 = {
      lines = {
        { id = "q4_tankard2_l", text = "One sip, mind, no' the tankard, for the tankard's for after. I learned that the hard way in the war, when a lad on my crew emptied his before mendin' a boiler, an' we all learned the difference between steady an' sozzled in the one bang." },
      },
      choices = {
        { text = "One sip. I'll remember that.", next = "BACK", reply = "Good, an' if ye forget, ye'll remember the bang instead." },
        { text = "Was the lad all right?", next = "BACK", reply = "Bald, but all right. His hair grew back. His pride never did." },
      },
    },
    w2_student = {
      lines = {
        { id = "w2_student_l0", text = "A self-loadin' rifle that loaded itself, aimed itself an' fired itself, all in the one motion, at me. It got the tankard right out o' my hand. I passed him for the aimin' an' failed him for the rest." },
      },
      choices = {
        { text = "Where is he now?", next = "w2_student_now" },
        { text = "At least it worked.", next = "BACK" },
      },
    },
    w2_student_now = {
      lines = {
        { id = "w2_student_now_l0", text = "Tinker Town, makin' toys for gnome bairns, an' doin' very well at it. His wind-up rams are the best-sellin' thing in the Commons at Winter Veil, an' none o' them has shot anybody yet." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Bronk Guzzlegear, engineer. I teach the craft here at the Depot, where the siege engines come tae be mended an' there's always scrap fer a student tae ruin." },
      },
      again = {
        { id = "h_again", text = "Shout it, {class}! The boiler's deafened me." },
        { id = "h_again2", text = "Aye, I'm listenin', keep talkin' while I tighten this, an' if it hisses, duck." },
        { id = "h_again_x0", when = { race = "Gnome" }, text = "Back at my bench, wee one? Dinnae touch anythin' till I've hidden the good tools." },
      },
      choices = {
        { text = "A schematic should be credited to the one who drew it.", next = "BACK", reply = "Aye, an' I sign mine in grease, so nobody in Steelgrill's Depot can say otherwise.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Copy a gnome's blueprint and put your own name on it.", next = "BACK", reply = "That's how half the feuds in this Depot started, {class}, an' I'll no' be addin' another.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Dwarven engineering or gnomish?", next = "rival" },
        { text = "What comes through the Depot?", next = "depot" },
        { text = "Can engineering help me make camp?", next = "camp", when = { profession = "Engineering" } },
        { text = "You mended steam tanks in the war?", next = "tanks" },
        { text = "What does Beldin Steelgrill make of you?", next = "beldin" },
        { text = "Does an engineer need a miner?", next = "ore", when = { profession = "Mining" } },
        { text = "What's the worst thing a student's ever built here?", next = "w2_student" },
        { text = "What should a beginner build first?", next = "q4_first" },
        { text = "Is that a tankard on your workbench?", next = "q4_tankard" },
        { text = "I'll let you get back to it.", next = "END" },
      },
    },
    rival = {
      lines = { { id = "r_default", text = "Dwarven, an' I'll tell ye the difference. A gnome builds a thing tae see if it can be built, an' a dwarf builds it so his grandson can still use it, an' only one o' those is safe tae stand beside." } },
      choices = {
        { text = "The gnomes built Gnomeregan.", next = "gnomes" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    gnomes = {
      lines = { { id = "g_gn", text = "Aye, they did, an' it was a marvel, an' I'll no' make sport o' what happened tae it. Half the pilots at this Depot are refugees from the place, an' they work harder than any three dwarves I know.", fx = { learn = { "gnomeregan" } } } },
      choices = { { text = "That's fairly said. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    depot = {
      lines = { { id = "d_default", text = "Steam tanks, mostly, back from patrol wi' trogg dents in the plating, an' Pilot Stonegear's Trollplow, which he'll no' let anybody else touch. Loslor sells the parts an' Yarr finds the ore, so between us the Depot wants fer little." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    camp = {
      lines = { { id = "c_default", text = "It can, an' more than ye'd think! Once ye've a bit o' skill I can show ye a wee contraption fer the campsite, for nae engineer should sit by a fire wi' nothin' tae tinker at.", fx = { learn = { "camping" } } } },
      choices = { { text = "I'll come back when I've the skill.", next = "BACK" } },
    },
    tanks = {
      lines = { { id = "xtanks_default", text = "Mended them, an' cursed them, an' once or twice slept under one fer the warmth. Ye learn more about an engine wi' a Horde catapult landin' beside ye than ye ever will at a bench." } },
      choices = {
        { text = "Do you miss those days?", next = "miss" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    miss = {
      narr = "He turns the wrench over in his hands and stops tightening anything.",
      lines = { { id = "xmiss_default", text = "I miss the lads, no' the war. Half o' what I mended was built tae kill orcs, an' some nights I think on what else we might have made wi' all that iron an' all that cleverness." } },
      choices = {
        { text = "What should engineers build, then?", next = "build" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    build = {
      lines = { { id = "xbuild_default", text = "That's the argument at every engineers' table from here tae Tinker Town. Some say we build fer war, since the Horde's still out there an' the Dark Irons are closer, an' some say we build tae make folk's lives easier. Where do ye stand?" } },
      choices = {
        { text = "Build to help folk live. War has enough engineers.", next = "BACK", reply = "Aye, that's my own thinkin', most days. A good pump has saved more dwarves than any cannon.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Build for war. Our enemies aren't resting.", next = "BACK", reply = "I cannae argue wi' it, fer I've seen what comes over the hills when we're no' ready. Still, I'll teach ye tae build a toaster first.", fx = { align = { light = -1 } } },
      },
    },
    beldin = {
      lines = { { id = "xbeldin_default", text = "Beldin says I'm the loudest dwarf on his payroll an' the only one worth the noise. It's his depot, an' he runs it tight, but he lets me keep a cask under the bench, an' that's the mark o' a fair employer." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    ore = {
      lines = { { id = "xore_default", text = "Every engineer needs a miner, an' every miner thinks he's the more important o' the pair. Copper an' tin fer the bronze, an' a bit o' stone fer the blastin' powder, an' ye'll keep us both in business." } },
      choices = { { text = "Then we're partners.", next = "BACK", reply = "Ha! Aye, until the first thing blows up, an' then it's yer ore that was bad.", fx = { affinity = 1 } } },
    },
  },
  topics = {
    second_war = { { id = "tp_xsecond_war", text = "I mended siege engines in the field while the Horde pressed on Khaz Modan. I'd no' do it again, but I'd no' undo it either." } },
    great_forge = { { id = "tp_xgreat_forge", text = "The Great Forge makes the parts an' I put them together wrong until I put them together right." } },
    background = { { id = "tp_bg", text = "I learned on the steam tanks in the Second War, an' I've been takin' things apart ever since tae see why they stopped." } },
    gnomeregan = { { id = "tp_gn", text = "A marvel, an' now a tomb full o' poison. The gnomes here dinnae like tae talk o' it, so I dinnae ask." } },
    camping = { { id = "tp_ca", text = "A proper camp wants a proper gadget in it. Come tae me when ye've some engineerin' behind ye." } },
    _none = { { id = "tp_none", text = "If it hasnae got gears in it, I'm nae use tae ye. Ask Beldin Steelgrill, it's his depot." } },
  },
}

-- Yarr Hammerstone: mining trainer, Steelgrill's Depot.
P:NPC {
  key = "yarr_hammerstone", id = TODO_NPC("Yarr Hammerstone"), name = "Yarr Hammerstone", gender = "male",
  title = "Mining Trainer",
  bible = "bibles/missed_dunmorogh.md", role = "trainer", tier = "service",
  communities = { "dunmorogh" }, temper = { "patient", "earthy" }, values = { "stone", "craft" },
  notices = { "craft", "race" },
  impression = {
    first = "Yarr Hammerstone teaches mining at Steelgrill's Depot, and he has the stooped shoulders and the slow, sure hands of a dwarf who has spent his life underground. He taps the wall beside him while he talks, listening to it.",
    third = "{name} met Yarr Hammerstone, who teaches mining at Steelgrill's Depot.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back wi' that miner's squint, I see! Sit down, {g:lad|lass}, for I've been wantin' tae hear what the hills gave ye." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll teach ye the pick, {class}, for the copper doesnae care who digs it. I care a wee bit more than the copper does." },
    { id = "g_default", text = "Well met, {class}. There's copper in every hill o' Dun Morogh, if ye've the pick an' the patience fer it." },
    { id = "g_miner", when = { profession = "Mining" }, text = "That's a miner's squint ye have, from lookin' at rock in bad light. Sit down, {g:lad|lass}, an' tell me what ye've been diggin'." },
    { id = "g_back", when = { metBefore = true }, text = "Ye're back, an' wi' rock dust on yer boots, I hope." },
  },
  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf who doesnae mine is like a fish that doesnae swim, {g:lad|lass}. I'll no' lecture ye, but I'll think it loudly." },
  },
  start = "hello",
  nodes = {
    q4_smelt = {
      lines = {
        { id = "q4_smelt_l", text = "Aye, for ore's nae use tae anyone till it's been through the fire. Copper on its own, then copper an' tin together for bronze, an' ye'll need a forge tae do it, which is why I keep sendin' folk back tae the Depot an' Kharanos wi' their bags full." },
      },
      choices = {
        { text = "Couldn't I just sell the raw ore?", next = "q4_smelt2" },
        { text = "I already smelt my own copper.", next = "BACK", reply = "Good, then ye'll ken the fire shows ye every flaw the rock was hidin'. Keep at it, for the smiths pay better for bars than for rocks.", when = { profession = "Mining" } },
        { text = "Fire and ore, then. Another question, Yarr.", next = "BACK" },
      },
    },
    q4_smelt2 = {
      lines = {
        { id = "q4_smelt2_l", text = "Ye can, an' plenty do, but a miner who smelts knows his ore better, for the fire shows ye every flaw the rock was hidin'. A bad bar teaches ye more about where ye dug than a good one, an' the smiths pay better for bars than for rocks." },
      },
      choices = {
        { text = "The fire tells the truth, then.", next = "BACK", reply = "Aye, the fire an' the stone. The only two things that never lie tae a miner." },
        { text = "I'll take the better price.", next = "BACK", reply = "Sensible. The fire's for learnin', but the coin's for eatin'." },
      },
    },
    q4_odd = {
      lines = {
        { id = "q4_odd_l", text = "A pick, {g:lad|lass}, an old one, buried in a copper seam near here, wi' a head shaped in a way nae smith has made in a thousand years. Somebody dug that seam long before Ironforge was a city, an' then they stopped, an' I've often wondered why." },
      },
      choices = {
        { text = "What did you do with it?", next = "q4_odd2" },
        { text = "Maybe the stone told them to stop.", next = "BACK", reply = "That's what I like tae think, that he heard the stone sigh an' stopped in time. I'd rather believe he lived than that the roof caught him." },
      },
    },
    q4_odd2 = {
      lines = {
        { id = "q4_odd2_l", text = "Gave it tae the Explorers' League, who were very excited an' wrote me a letter wi' long words in it. I like tae think the old miner heard the stone sigh an' stopped in time, for I'd rather believe he lived than that the roof caught him." },
      },
      choices = {
        { text = "I'd like to believe that too.", next = "BACK", reply = "Then we'll believe it together, an' the stone can keep its own counsel." },
        { text = "Or he simply ran out of copper.", next = "BACK", reply = "Aye, maybe, an' that's a happier ending still, in its way." },
      },
    },
    w2_fall = {
      lines = {
        { id = "w2_fall_l0", text = "The stone tells ye, if ye've the ears. It creaks first, a long, low sound like a door no one's opened in years, an' then little bits o' grit start fallin' on yer helmet like rain. When ye hear the creak, ye run." },
      },
      choices = {
        { text = "And if you don't hear it?", next = "w2_fall_miss" },
        { text = "Some miners swear by canaries.", next = "BACK" },
      },
    },
    w2_fall_miss = {
      lines = {
        { id = "w2_fall_miss_l0", text = "Then ye're one o' the friends I've buried. I teach every student tae stop swingin' once an hour an' listen for a full minute. Most think it's an old dwarf's fancy, till the first time it saves them." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Yarr Hammerstone. I teach folk tae find ore an' tae get it out wi'out bringin' the roof down, which are two different skills an' I've buried friends who only had the first." },
      },
      again = {
        { id = "h_again", text = "Slow, now, {class}, an' I'll answer slow, the way stone likes it." },
        { id = "h_again2", text = "Take yer time. Stone's never in a hurry, an' neither am I." },
        { id = "h_again_x0", when = { profession = "Mining" }, text = "Back wi' more questions? Good, a miner who stops askin' is a miner who stops breathin'." },
      },
      choices = {
        { text = "Fill in your test holes, so the next miner doesn't break a leg.", next = "BACK", reply = "Aye, every one, for the hills o' Dun Morogh have swallowed enough good dwarves already.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Leave the holes. The next miner should watch their own feet.", next = "BACK", reply = "That's how my cousin broke his ankle by Gol'Bolar, an' he's no' forgiven the dwarf who said it.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Where should a new miner dig?", next = "where" },
        { text = "You were listening to the wall just now.", next = "listen" },
        { text = "Is a miner any use around a campfire?", next = "camp", when = { profession = "Mining" } },
        { text = "You said you've buried friends.", next = "buried" },
        { text = "Is there anything richer than copper here?", next = "rich" },
        { text = "My family were never miners.", next = "BACK", when = { race = "Dwarf" }, reply = "Then ye've a whole mountain o' catchin' up tae do, {g:lad|lass}. Pick up a pick, an' the stone will forgive yer kin." },
        { text = "What ore should a smith look for?", next = "smithore", when = { profession = "Blacksmithing" } },
        { text = "How can you tell when a tunnel's about to fall?", next = "w2_fall" },
        { text = "Do you teach smelting as well as mining?", next = "q4_smelt" },
        { text = "What's the oddest thing you've ever struck with a pick?", next = "q4_odd" },
        { text = "Stone keep you, Yarr.", next = "END" },
      },
    },
    where = {
      lines = { { id = "w_default", text = "Follow the hillsides around Kharanos an' the Depot, an' look fer the green stain where copper's weathered. Stay clear o' Gol'Bolar Quarry tae the east fer now, though, for the troggs have come up through the diggin's there.", fx = { learn = { "troggs" } } } },
      choices = {
        { text = "Is it true troggs come up wherever dwarves dig?", next = "troggs" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    troggs = {
      lines = { { id = "t_default", text = "Nobody likes tae say it, {g:lad|lass}, but every trogg in Khaz Modan came out o' a hole some dwarf was proud o'. We keep diggin' down intae wherever it is they live, an' the Explorers' League has been arguin' about what that means ever since." } },
      choices = { { text = "That's an uncomfortable thought. Something else.", next = "BACK" } },
    },
    listen = {
      lines = { { id = "l_default", text = "Aye, I was. Sound rock rings when ye knock it an' rotten rock thuds, an' after enough years a miner cannae stand beside a wall wi'out askin' it how it's keepin'." } },
      choices = {
        { text = "And how is this one keeping?", next = "BACK", reply = "It's sound as the day it was cut, I'm pleased tae say. Steelgrill built his depot well." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    camp = {
      lines = { { id = "c_default", text = "They need me more than ye'd guess, for who else knows how tae lay stones so a fire draws properly? When ye've some skill wi' the pick, come back an' I'll show ye a thing a miner can build fer the camp.", fx = { learn = { "camping" } } } },
      choices = { { text = "I'll hold you to that lesson.", next = "BACK" } },
    },
    buried = {
      narr = "His hand goes still against the wall.",
      lines = { { id = "xburied_default", text = "Aye, two, in the one shaft, an' it's forty years ago an' I still hear it. We were followin' a vein o' tin deeper than we'd any right tae go, an' the roof gave a wee sigh before it came down." } },
      choices = {
        { text = "What did you learn from it?", next = "lesson" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    lesson = {
      lines = { { id = "xlesson_default", text = "That the rock always tells ye first, if ye're listenin', an' that greed's louder than the rock. We heard the sigh an' we wanted one more cart, an' that was all it took." } },
      choices = {
        { text = "Some miners still dig deeper for richer ore.", next = "deeper" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    deeper = {
      lines = { { id = "xdeeper_default", text = "The young ones especially, fer the deep seams pay an' the shallow ones dinnae. I teach them tae stop where the stone says stop, but there's a few who say the mountain only gives tae the bold. What would ye teach?" } },
      choices = {
        { text = "Stop where the stone tells you. No ore's worth a life.", next = "BACK", reply = "There's the lesson, an' I'd have ye carry it tae every miner ye meet. Thank ye fer hearin' it.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Dig deep. The bold find the best seams.", next = "BACK", reply = "Some o' them find a cave-in instead. I'll pray ye're one o' the lucky ones, fer I've buried enough.", fx = { align = { order = -1 } } },
      },
    },
    rich = {
      lines = { { id = "xrich_default", text = "Tin, now an' again, though Loch Modan's better fer it, an' a thread o' silver if ye're very lucky an' very patient. Dun Morogh's a copper country, an' that's where every miner learns." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    smithore = {
      lines = { { id = "xsmithore_default", text = "Copper an' tin both, fer bronze is what a young smith learns on, an' a smith who knows the ore makes better metal. Come an' ask me afore ye buy from a stranger, fer I can tell ye what's good by the colour." } },
      choices = { { text = "I'll bring you a sample.", next = "BACK", reply = "Do. I've never turned down a look at a good bit o' rock." } },
    },
  },
  topics = {
    great_forge = { { id = "tp_xgreat_forge", text = "Every bar that feeds the Great Forge came out o' somebody's shaft. I like tae remind the smiths o' that." } },
    explorers_league = { { id = "tp_xexplorers_league", text = "The League digs fer history, an' I dig fer ore. We both find troggs, it seems." } },
    background = { { id = "tp_bg", text = "I went down my first shaft before my beard came in, an' I've spent more o' my life under stone than under sky." } },
    troggs = { { id = "tp_tr", text = "They come up where we dig deep. Gol'Bolar Quarry's the latest, an' it'll no' be the last." } },
    camping = { { id = "tp_ca", text = "There's a thing a miner can build fer a camp, an' I'll teach it when ye've the skill." } },
    _none = { { id = "tp_none", text = "That's above ground, an' I've never paid much mind tae what's above ground. Ask Bronk." } },
  },
}

-- Burdrak Harglhelm: leather armor merchant, Brewnall Village.
P:NPC {
  key = "burdrak_harglhelm", id = TODO_NPC("Burdrak Harglhelm"), name = "Burdrak Harglhelm", gender = "male",
  title = "Leather Armor Merchant",
  bible = "bibles/missed_dunmorogh.md", role = "vendor", tier = "service",
  communities = { "dunmorogh" }, temper = { "plainspoken" }, values = { "craft", "thrifty" },
  notices = { "class", "pet" },
  impression = {
    first = "Burdrak Harglhelm sells leather armor in Brewnall Village, and the whole stall smells of tannin and woodsmoke. He rubs a hide between finger and thumb before he'll say a word about it.",
    third = "{name} met Burdrak Harglhelm, the leather armor merchant of Brewnall Village.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye're back, {class}! Ye've a proper eye fer leather, an' it does my heart good tae sell tae someone who notices the stitchin'." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye'll get yer leather, {class}, for the wind off Iceflow Lake bites everybody. But ye'll get it wi'out the pleasantries." },
    { id = "g_default", text = "Well met, {class}. If the wind off Iceflow Lake has found the holes in yer coat, I can help ye there." },
    { id = "g_leather", when = { class = { "HUNTER", "ROGUE" } }, text = "Now here's a customer who knows the worth o' good leather. Come an' feel the weight o' this, {class}, an' tell me it isnae fine." },
    { id = "g_back", when = { metBefore = true }, text = "Back in Brewnall? The coat's held up, then, or ye'd have come back angrier." },
  },
  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "That's a handsome beast ye have, an' I mean that as a tanner, though I see by yer face I'd best no' say more." },
  },
  start = "hello",
  nodes = {
    w2_finest = {
      lines = {
        { id = "w2_finest_l0", text = "A snow leopard's, brought down from the high peaks by a trapper who'd tracked it a fortnight. I made a cloak o' it for a thane's daughter in Ironforge, an' I've no' had a hide like it since." },
      },
      choices = {
        { text = "Would you work another, if I brought one?", next = "w2_finest_bring" },
        { text = "A leopard that fine should have been left alive.", next = "BACK" },
      },
    },
    w2_finest_bring = {
      lines = {
        { id = "w2_finest_bring_l0", text = "Bring me one clean, wi' nae holes but the one that killed it, an' I'll pay ye a fair price an' make somethin' ye'll be proud tae have carried. But the high peaks are no' kind, an' the leopards up there are fewer every year." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Burdrak Harglhelm, leather goods. Brewnall's a brewin' village an' naebody comes here fer armor, so I sell tae the hunters an' trappers who come fer the ale an' leave wi' a jerkin." },
      },
      again = {
        { id = "h_again", text = "Anythin' else I can tell ye?" },
        { id = "h_again2", text = "Aye, {class}, what is it? Speak up over the wind; it whistles through the hides." },
        { id = "h_again_x0", when = { class = "HUNTER" }, text = "Back from the hills, {class}? Show me what ye brought down." },
      },
      choices = {
        { text = "Good leather should be priced by the work, not the weather.", next = "BACK", reply = "Aye, an' I've kept the same prices in a blizzard as in high summer.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "When the cold snaps, double your prices. Folk will pay.", next = "BACK", reply = "They'd pay, aye, an' then they'd never come back, so I'll keep my prices where they are.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Where do your hides come from?", next = "hides" },
        { text = "Is Brewnall a safe place to keep shop?", next = "safe" },
        { text = "How do you tan hides in this cold?", next = "tan" },
        { text = "What draws the trappers here for ale?", next = "trappers" },
        { text = "What armor suits someone who works quietly?", next = "quiet", when = { class = { "ROGUE", "HUNTER" } } },
        { text = "I skin hides myself. Would you buy them?", next = "skin", when = { profession = "Skinning" } },
        { text = "What's the finest hide you've ever worked?", next = "w2_finest" },
        { text = "Let me see your stock.", next = "END" },
      },
    },
    hides = {
      lines = { { id = "hi_default", text = "Bear an' boar from the hills, an' wolf when the trappers bring it. Wendigo would make the warmest coat in Khaz Modan, but naebody's ever brought me a whole one, an' I've stopped askin'." } },
      choices = {
        { text = "What about snow leopard?", next = "leopard" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    leopard = {
      lines = { { id = "le_default", text = "Most are bonny tae look at an' too thin tae be worth the stitchin', bar the rare one off the high peaks. A leopard pelt's fer a rich dwarf's floor, an' I sell coats fer folk who've work tae do in the cold." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    safe = {
      lines = { { id = "s_default", text = "Safe enough by day. There's a Frostmane hold in the hills beyond the lake, though, an' when the ice is thick the trolls can walk straight across it, so we keep the doors barred after dark.", fx = { learn = { "frostmane" } } } },
      choices = {
        { text = "Have they ever come across?", next = "across" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    across = {
      lines = { { id = "a_default", text = "They've come as far as the shore an' stood lookin' at us, which I liked even less than a raid. The Ganters fish out on that ice every day regardless, an' I'm no' sure whether that's courage or habit." } },
      choices = { { text = "With dwarves it's often both. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    tan = {
      lines = { { id = "xtan_default", text = "Slowly, an' wi' a great deal o' swearin'. The cold stops the hide rottin', which is a blessin', but it stops the tannin workin' as well, so it all takes twice as long as it would down in Loch Modan." } },
      choices = {
        { text = "Does the cold help at all?", next = "cold" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    cold = {
      narr = "He rubs a strip of hide between thumb and finger as he talks.",
      lines = { { id = "xcold_default", text = "It gives a tougher hide, an' that's why Dun Morogh leather's prized from here tae Stormwind. A bear that's lived through a winter up here has skin like boot leather afore I've touched it." } },
      choices = {
        { text = "Do the trappers ever take too much?", next = "overhunt" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    overhunt = {
      lines = { { id = "xoverhunt_default", text = "Some seasons, aye, an' it's a quarrel among the trappers who come through here. Some say ye take only what the hills can spare, an' some say the hills are big an' the beasts are many. What's yer view?" } },
      choices = {
        { text = "Only take what the hills can spare.", next = "BACK", reply = "That's an old dwarf's thinkin', an' I'm glad tae hear it. There'll be bears next winter if we're careful wi' this one's.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Take what you can. Hunger doesn't wait for next year.", next = "BACK", reply = "Aye, I've heard that from a few trappers, an' some o' them are right hungry. But a hill that's empty feeds naebody.", fx = { align = { honor = -1 } } },
      },
    },
    trappers = {
      lines = { { id = "xtrappers_default", text = "Ever had a Barleybrew ale after a week in the snow? There's nae ale like it, an' Brewnall's on the road down from the hills. The trappers drink first an' sell their furs after, which is better fer me than fer them." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    quiet = {
      lines = { { id = "xquiet_default", text = "Soft leather, oiled well an' laced tight, so naethin' creaks when ye move. I've a jerkin made from a leopard's belly that'll let ye walk across a tavern floor like a cat." } },
      choices = { { text = "That sounds like what I need.", next = "BACK", reply = "Have a look at the rack, then. I'll no' ask what ye need it fer." } },
    },
    skin = {
      lines = { { id = "xskin_default", text = "I buy from the trappers I know, mostly, but a clean hide's a clean hide. Take what ye skin tae any merchant fer the coin, an' if ye've somethin' fine, bring it here an' let me tell ye what it's worth." } },
      choices = { { text = "I'll show you my best.", next = "BACK", reply = "Do. I like tae see good work, even if I cannae always buy it." } },
    },
  },
  topics = {
    kharanos = { { id = "tp_xkharanos", text = "Kharanos has the bigger market, but Brewnall has the trappers. I'll stay where the hides come in." } },
    background = { { id = "tp_bg", text = "Tannin' hides is my trade, an' I set up in Brewnall because the trappers all pass through it fer the ale." } },
    frostmane = { { id = "tp_fm", text = "Their hold's beyond the lake. We watch the ice in winter, an' in Dun Morogh it's always winter." } },
    _none = { { id = "tp_none", text = "I dinnae know, friend. Ask Keeg, he hears every tale that's told over a mug." } },
  },
}

-- Keeg Gibn: ale and wine, Brewnall Village.
P:NPC {
  key = "keeg_gibn", id = TODO_NPC("Keeg Gibn"), name = "Keeg Gibn", gender = "male",
  title = "Ale & Wine",
  bible = "bibles/missed_dunmorogh.md", role = "vendor", tier = "service",
  communities = { "dunmorogh" }, temper = { "jolly", "gossipy" }, values = { "ale", "neighbours" },
  notices = { "drink", "race" },
  impression = {
    first = "Keeg Gibn sells ale and wine in Brewnall Village, and samples enough of both to be sure of the quality. He leans on a cask as if it were an old friend's shoulder.",
    third = "{name} met Keeg Gibn, who sells ale and wine in Brewnall Village.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ha! Back again, an' this time ye've waited fer me! Pull up a cask, {class}, for Brewnall's the brighter fer seein' ye." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll pour ye a cup, {class}, for nobody leaves Brewnall dry. But ye'll drink it standin', an' ye'll drink it quick." },
    { id = "g_default", text = "Come in, come in, {class}! Ye've a thirsty look, an' there's nae better village in Khaz Modan tae have one in." },
    { id = "g_drunk", when = { drunk = true }, text = "Ha! Ye started wi'out me, I see. Well, pull up a cask an' mind ye dinnae fall off it." },
    { id = "g_back", when = { metBefore = true }, text = "I knew ye'd be back. Naebody comes tae Brewnall only the once." },
  },
  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf o' taste, I can tell. So settle it fer me, {g:lad|lass}: Thunderbrew or Barleybrew? Mind how ye answer, the Barleybrews are stood right over there." },
    { id = "n_elf", cat = "race", when = { race = "NightElf" },
      text = "A night elf, in Brewnall! I'm told yer folk drink moonlight an' dew, so I'll be very interested tae see what ye make o' a dwarven stout." },
  },
  start = "hello",
  nodes = {
    q4_cask = {
      lines = {
        { id = "q4_cask_l", text = "Near as I've got! Elwynn oak, that, brought up the long road from the human lands, for there's nae tree in Dun Morogh straight enough tae stave a barrel. I've had her twenty years, an' she's held every brew the Barleybrews ever made an' never leaked a drop." },
      },
      choices = {
        { text = "Wouldn't iron barrels last longer?", next = "q4_cask2" },
        { text = "Twenty years with one cask is loyalty.", next = "BACK", reply = "Loyalty it is, an' she's earned it. Every cask gives a bit o' itself tae what's inside, so an old cask makes better ale, the way an old friend makes a better evenin'." },
        { text = "I'll let you two be. Something else, Keeg.", next = "BACK" },
      },
    },
    q4_cask2 = {
      lines = {
        { id = "q4_cask2_l", text = "Iron! The ale would taste like a sword. Wood breathes, an' the brew breathes wi' it, an' every cask gives a bit o' itself tae what's inside, so an old cask makes better ale than a new one, the way an old friend makes a better evenin'." },
      },
      choices = {
        { text = "That's very nearly poetry, Keeg.", next = "BACK", reply = "It's the ale talkin'. It always gets poetic about this time o' day." },
        { text = "I'll take ale from the old cask, then.", next = "BACK", reply = "Good choice, an' the right one. She'll treat ye well." },
      },
    },
    q4_tristane = {
      lines = {
        { id = "q4_tristane_l", text = "That she's the only one in Brewnall wi' her eyes on the hills instead o' the vats, an' we're lucky tae have her. She came down hard on me two winters back for leavin' my goats out in a storm, an' the wolves proved her right before mornin'." },
      },
      choices = {
        { text = "Did you lose many?", next = "q4_tristane2" },
        { text = "She seems a hard one to thank.", next = "BACK", reply = "She is. I send her a cup o' the warm stuff every evenin', an' she pretends it's from the Barleybrews, an' that suits us both." },
      },
    },
    q4_tristane2 = {
      lines = {
        { id = "q4_tristane2_l", text = "Two goats, an' she lost her dog the same night, which I've never forgotten. I send her a cup o' the warm stuff every evenin' now an' she pretends it's from the Barleybrews, an' that suits us both." },
      },
      choices = {
        { text = "That's a kind thing to do.", next = "BACK", reply = "It's nae kindness, it's insurance. A lookout wi' cold hands misses things." },
        { text = "Keep sending it.", next = "BACK", reply = "Aye, every night, as long as she's walkin' that road." },
      },
    },
    w2_strong = {
      lines = {
        { id = "w2_strong_l0", text = "Rejold's Old Cask, which he brews once every four years an' swears is made wi' nothin' but barley an' honey. I've watched grown Mountaineers sit down after one cup an' no' stand up till mornin'." },
      },
      choices = {
        { text = "I'll try it.", next = "w2_strong_try", when = { race = "Dwarf" } },
        { text = "Keep it well away from me.", next = "BACK" },
      },
    },
    w2_strong_try = {
      lines = {
        { id = "w2_strong_try_l0", text = "Ha! A dwarf after my own heart. But I'll pour ye half a cup, an' ye'll thank me for it in the mornin', for even yer grandfather couldnae have finished a whole one wi' his dignity on." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Keeg Gibn, purveyor o' ale an' wine. The Barleybrews make it an' I sell it, an' we both think we've the better half o' the bargain." },
      },
      again = {
        { id = "h_again", text = "I've all day an' a full cask, friend, so pull up a seat." },
        { id = "h_again2", text = "Aye, go on, I like a customer who talks, an' I like one who drinks even better." },
        { id = "h_again_x0", when = { race = "Dwarf" }, text = "Back fer another, {g:lad|lass}? Have ye settled the Barleybrew question yet?" },
      },
      choices = {
        { text = "An honest cask should be filled to the brim, not watered down.", next = "BACK", reply = "Aye, every barrel o' mine's as full as the day it was tapped.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Water the ale a little. Nobody can tell after the third cup.", next = "BACK", reply = "I can tell after the tenth, {class}, an' so can every dwarf in Brewnall.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What's the quarrel with the Thunderbrews?", next = "feud" },
        { text = "A dwarf who sells wine?", next = "wine" },
        { text = "What's the talk of the village?", next = "talk" },
        { text = "What's Rejold Barleybrew after this time?", next = "rejold" },
        { text = "Who drinks here most?", next = "patrons" },
        { text = "Pour me another, Keeg!", next = "drunk", when = { drunk = true } },
        { text = "Night elves don't drink moonlight, you know.", next = "BACK", when = { race = "NightElf" }, reply = "No? Well, then I've been misinformed, an' I'll be glad tae see what ye do drink. Try the stout, an' sip it." },
        { text = "What's the strongest drink you've got?", next = "w2_strong" },
        { text = "You lean on that cask like it's an old friend.", next = "q4_cask" },
        { text = "What do you make of Tristane, always on the road?", next = "q4_tristane" },
        { text = "I'll take a look at your casks.", next = "END" },
      },
    },
    feud = {
      lines = { { id = "f_default", text = "Och, it's older than I am. The Thunderbrews have the big distillery at Kharanos an' their name on every cask in Ironforge, an' the Barleybrews have the better recipe an' nae room tae brew enough o' it, or so Marleth will tell ye at length." } },
      choices = {
        { text = "And what do you think?", next = "think" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    think = {
      lines = { { id = "t_default", text = "A wise ale merchant drinks both an' praises whichever brewer's in the room. Between ourselves, though, I'd walk through a blizzard fer a Barleybrew stout, an' I'd only walk through light snow fer a Thunderbrew." } },
      choices = { { text = "A careful answer. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    wine = {
      lines = { { id = "w_default", text = "Aye, I ken, I ken. It comes up from the human lands fer the travellers who ask fer it, an' I sell it wi' a straight face, though I've never worked out what a body's meant tae do wi' a drink that has nae head on it." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    talk = {
      lines = { { id = "ta_default", text = "That Rejold Barleybrew's off after some perfect stout again, an' that somethin' big has been at the fish Gretta Ganter leaves out on the ice. Tristane Shadowstone keeps walkin' out along the road as well, an' she'll no' tell anyone what she's lookin' fer." } },
      choices = { { text = "A quiet village, then. Something else.", next = "BACK" } },
    },
    rejold = {
      lines = { { id = "xrejold_default", text = "The perfect stout, the same as always. He's sure there's a recipe somewhere that'll make the Thunderbrews weep intae their vats, an' he's been lookin' fer it fer as long as I've known him." } },
      choices = {
        { text = "Will he find it?", next = "find" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    find = {
      lines = { { id = "xfind_default", text = "If anyone will, it's Rejold, fer he's stubborn as a ram an' twice as hard-headed. Mind, he says the Thunderbrews would steal it the moment he did, an' he's no' wrong about that." } },
      choices = {
        { text = "Who should win, the old name or the better recipe?", next = "winner" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    winner = {
      lines = { { id = "xwinner_default", text = "Now that's the question every dwarf in Dun Morogh has an answer tae, an' none o' them agree. The Thunderbrews have the name an' the history, an' the Barleybrews have the better ale. Ye tell me." } },
      choices = {
        { text = "The Thunderbrew name has earned its place.", next = "BACK", reply = "Aye, it has, an' I'll no' argue wi' a thousand years o' ale. Just dinnae say it too loud in Brewnall.", fx = { align = { order = 1 } } },
        { text = "The better ale should win, whatever the name.", next = "BACK", reply = "Ha! Ye're after my own heart, whoever ye are. Have a Barleybrew, an' tell Rejold I sent ye.", fx = { align = { order = -1 }, affinity = 1 } },
      },
    },
    patrons = {
      lines = { { id = "xpatrons_default", text = "Trappers, mostly, an' mountaineers on their days off, an' the odd adventurer who came fer one mug an' stayed fer three. The Barleybrews themselves dinnae drink much, fer they say they taste enough at work." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    drunk = {
      lines = { { id = "xdrunk_default", text = "Another? Ye've had a fair few already, by the look o' ye, an' I'd no' be a friend if I didnae tell ye tae sit down first. Water, then ale, an' then we'll see." } },
      choices = { { text = "Water it is.", next = "BACK", reply = "Good. Ye'll thank me in the mornin', or at least ye'll no' curse me." } },
    },
  },
  topics = {
    kharanos = { { id = "tp_xkharanos", text = "The Thunderbrews have the big distillery up in Kharanos. I'll no' say a word against it while their cousin's in the room." } },
    belm = { { id = "tp_xbelm", text = "Innkeeper Belm keeps a fine house in Kharanos. He pours Thunderbrew, which I forgive him fer." } },
    background = { { id = "tp_bg", text = "I came tae Brewnall fer one drink, a good many years back, an' I've no' quite finished it." } },
    frostmane = { { id = "tp_fm", text = "The trolls have a hold past the lake. They've never asked tae buy ale, which I take as proof they're savages." } },
    _none = { { id = "tp_none", text = "I've no' heard that one, an' I hear most things. Have a drink an' ask me again, it sometimes helps." } },
  },
}

-- Tristane Shadowstone: Brewnall Village; walks a little way down the road and comes back.
P:NPC {
  key = "tristane_shadowstone", id = TODO_NPC("Tristane Shadowstone"), name = "Tristane Shadowstone", gender = "female",
  bible = "bibles/missed_dunmorogh.md", role = "citizen", tier = "service",
  communities = { "dunmorogh" }, temper = { "watchful", "restless" }, values = { "neighbours", "caution" },
  notices = { "class", "weary" },
  impression = {
    first = "Tristane Shadowstone walks a little way down the road out of Brewnall Village, stops, looks at the hills, and walks back again. She has the air of a dwarf counting something she'd rather not lose track of.",
    third = "{name} met Tristane Shadowstone, who keeps an eye on the road out of Brewnall Village.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye again, an' right welcome! The road's been kinder since ye started walkin' it, an' I've told the village as much." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye again. I'll walk the road a wee bit further today, I think, for I'd as soon no' stand here talkin'." },
    { id = "g_default", text = "Good day tae ye, {class}. Ye came in by the road, did ye? Then tell me, did ye see anythin' on it that shouldnae be there?" },
    { id = "g_back", when = { metBefore = true }, text = "Ye again, an' welcome. The road's been quiet since ye left, an' I've walked it enough times tae be sure." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "Ye're out late, {class}. I dinnae walk the road after dark myself, an' I'd think twice about it if I were ye." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Ye've a tracker's way o' lookin' at the ground. Good, for I'd value yer opinion on some prints I found by the bend." },
  },
  start = "hello",
  nodes = {
    q4_frostmane = {
      lines = {
        { id = "q4_frostmane_l", text = "Once, too close, at the bend in a snowstorm. A hunter o' theirs wi' blue skin an' tusks, crouched over a ram he'd brought down, an' he looked straight at me an' went back tae his kill as if I wasnae worth the trouble." },
      },
      choices = {
        { text = "Why do you think he let you go?", next = "q4_frostmane2" },
        { text = "You were lucky, Tristane.", next = "q4_frostmane2" },
      },
    },
    q4_frostmane2 = {
      lines = {
        { id = "q4_frostmane2_l", text = "It's that which frightens me, if ye want the truth. He'd food in his hands already, an' a troll wi' a full belly is a patient troll. They're no' mad beasts, they're hunters, an' they choose when tae come for us." },
        { id = "q4_frostmane2_tr", when = { race = "Troll" }, text = "He'd food in his hands already, an' ye'll ken better than I do that a hunter wi' a full belly can wait. That's what frightens me about the Frostmane: they're no' mad beasts, they choose when tae come." },
      },
      choices = {
        { text = "Then the village is right to keep watch.", next = "BACK", reply = "Aye, an' Keeg's tavern will have tae manage wi'out me till it's done." },
        { text = "Maybe they'd rather leave you alone.", next = "BACK", reply = "Maybe. I'll no' bet the village on it." },
      },
    },
    q4_tally = {
      lines = {
        { id = "q4_tally_l", text = "In a wee book, aye, by the window: carts, mountaineers, traders, an' strangers, an' which way they were goin' an' when. My father taught me that a road ye've counted is a road that cannae surprise ye, though it's surprised me plenty." },
      },
      choices = {
        { text = "Am I in the book?", next = "q4_tally2" },
        { text = "That's a lot of counting for one village.", next = "BACK", reply = "Aye, a lot, an' ye're in it, {class}, as a stranger from the Kharanos road who stopped tae talk, which is more than most do." },
      },
    },
    q4_tally2 = {
      lines = {
        { id = "q4_tally2_l", text = "Ye are, as a stranger, {class}, comin' from the Kharanos road an' stoppin' tae talk, which is more than most do. Would ye rather I wrote ye down as a friend, or will ye keep bein' a stranger a while?" },
      },
      choices = {
        { text = "Write me down as a friend.", next = "BACK", reply = "Done, then, an' in ink. Friends get counted twice when they come back.", fx = { affinity = 2 } },
        { text = "A stranger suits me fine.", next = "BACK", reply = "Stranger it is, then. Strangers are easier tae count anyway." },
      },
    },
    w2_trouble = {
      lines = {
        { id = "w2_trouble_l0", text = "Once, two winters back. A pack o' wolves came down off the hills in a storm, so hungry they ignored the fires, an' took two o' Keeg's goats an' a dog before the village woke. Naebody saw them comin'." },
      },
      choices = {
        { text = "And now you watch so it won't happen again.", next = "w2_trouble_watch" },
        { text = "Wolves are part of life in these hills.", next = "BACK" },
      },
    },
    w2_trouble_watch = {
      lines = {
        { id = "w2_trouble_watch_l0", text = "Aye, for it was my dog, an' I'd heard him growlin' at the road all evenin' an' told him tae hush. I'll no' tell anythin' tae hush again. If somethin's comin', I want tae know first." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Tristane Shadowstone. I've nae shop an' nae post, but somebody in this village ought tae know what's comin' up the road before it arrives, an' the brewers never look up from their vats." },
      },
      again = {
        { id = "h_again", text = "Aye? Be quick, I'm due another look at the road." },
        { id = "h_again2", text = "Talk while I walk; I cannae stand still for long these days." },
        { id = "h_again_x0", when = { class = "HUNTER" }, text = "Ye're back, {class}. Any more prints on the road, or only mine?" },
      },
      choices = {
        { text = "What are you watching for?", next = "watch" },
        { text = "You never go far before you turn back.", next = "far" },
        { text = "What prints did you find?", next = "prints", when = { class = "HUNTER" } },
        { text = "How did the road come to be yours to watch?", next = "why" },
        { text = "What do you do once it's dark?", next = "night" },
        { text = "I could walk the road with you a while.", next = "walk", when = { class = { "WARRIOR", "PALADIN", "HUNTER" } } },
        { text = "Has the road ever brought trouble to Brewnall?", next = "w2_trouble" },
        { text = "Have you ever seen the Frostmane up close?", next = "q4_frostmane" },
        { text = "Do you keep a record of what passes on the road?", next = "q4_tally" },
        { text = "Keep a good watch.", next = "END" },
      },
    },
    watch = {
      lines = { { id = "w_default", text = "Frostmane, first, for their hold's nae distance from here. After them it's wolves an' leopards in a hungry season, an' wendigo, which are meant tae keep tae their den but dinnae always.", fx = { learn = { "frostmane" } } } },
      choices = {
        { text = "Has the village no mountaineers?", next = "guards" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    guards = {
      lines = { { id = "g_gu", text = "They come by on patrol, an' they're good lads, but they've all o' Dun Morogh tae cover an' the troggs keep them busy tae the east. So it's me an' my two eyes in between times." } },
      choices = { { text = "The village is lucky to have them.", next = "BACK", fx = { affinity = 1 } } },
    },
    far = {
      lines = { { id = "f_default", text = "Ye noticed that, did ye? I go as far as the bend, where I can see the whole slope, an' nae further, because a lookout who gets herself eaten is nae use tae anyone." } },
      choices = { { text = "That's good sense. Something else.", next = "BACK" } },
    },
    prints = {
      lines = { { id = "p_default", text = "Big ones, wi' claws, comin' down from the high ground toward the lake an' goin' back again. They're too broad fer a bear, tae my eye, an' the Ganters say somethin's been stealin' their catch off the ice." } },
      choices = { { text = "That sounds like a wendigo. Something else.", next = "BACK", reply = "It's what I feared, an' I'm glad tae hear someone else say it. I'll tell Gretta tae keep her fish indoors." } },
    },
    why = {
      lines = { { id = "xwhy_default", text = "My father was a mountaineer, an' he taught me tae watch a road the way other bairns are taught their letters. When his knees gave out, he moved down tae Kharanos, an' I stayed here wi' his habits." } },
      choices = {
        { text = "Is he well?", next = "father" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    father = {
      narr = "She smiles for the first time, then glances back down the road.",
      lines = { { id = "xfather_default", text = "Well enough, an' grumblin' about the ale in Kharanos as if Brewnall had spoiled him. He sends me letters askin' what I've seen, an' I write back an' tell him, an' he writes back tellin' me what I missed." } },
      choices = {
        { text = "Should Brewnall raise its own guard?", next = "militia" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    militia = {
      lines = { { id = "xmilitia_default", text = "My father says aye, every letter, that a village should arm its own an' no' wait on the King's mountaineers. The Barleybrews say the King's men are enough, an' they'd rather brew than drill. What do ye say?" } },
      choices = {
        { text = "Arm the village. You can't wait on help.", next = "BACK", reply = "That's my father's thinkin', an' mine, if I'm honest. I'll show the Barleybrews yer answer, though they'll only offer ye a drink.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Leave it to the mountaineers. That's their duty.", next = "BACK", reply = "Aye, an' they do it well, most days. I'll keep watchin' in between, as I always have.", fx = { align = { order = 1 } } },
      },
    },
    night = {
      lines = { { id = "xnight_default", text = "I bar my door an' sit by the window wi' a lamp, an' I listen. Ye can hear a wolf on the snow if ye're quiet, an' a troll if ye're very quiet, an' I've had years o' practice." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    walk = {
      lines = { { id = "xwalk_default", text = "That's kindly offered, an' I'll take it as far as the bend. Ye watch the left side an' I'll watch the right, an' if we see anythin', we come straight back an' tell the brewers." } },
      choices = { { text = "Lead the way.", next = "BACK", reply = "Ye're a good sort, {class}. The road feels shorter wi' company.", fx = { affinity = 1 } } },
    },
  },
  topics = {
    kharanos = { { id = "tp_xkharanos", text = "My father lives in Kharanos now. He writes tae ask about the road, an' I write tae tell him." } },
    background = { { id = "tp_bg", text = "I've lived in Brewnall long enough tae know every stone on that road, an' I'd know if one had moved." } },
    frostmane = { { id = "tp_fm", text = "Their hold's too close fer my likin'. I watch the hills fer their fires every evenin'." } },
    _none = { { id = "tp_none", text = "I couldnae say, I only know the road an' what walks on it. Ask Keeg Gibn, he collects gossip like casks." } },
  },
}

-- Gretta Ganter: fishing supplies, on the ice of Iceflow Lake. Wife of Paxton. Forever quest: Frosthowl.
P:NPC {
  key = "gretta_ganter", id = TODO_NPC("Gretta Ganter"), name = "Gretta Ganter", gender = "female",
  title = "Fishing Supplies",
  bible = "bibles/missed_dunmorogh.md", role = "vendor", tier = "quest",
  communities = { "dunmorogh" }, temper = { "brisk", "practical" }, values = { "kin", "thrifty" },
  notices = { "craft", "weary" },
  impression = {
    first = "Gretta Ganter sells hooks, line and bait from a camp on the ice of Iceflow Lake, wrapped in so many furs that only her nose and her opinions stick out. She runs the business while her husband Paxton watches his float.",
    third = "{name} met Gretta Ganter, who sells fishing supplies on the ice of Iceflow Lake.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, here's my favourite {class} back on the ice! Come an' sit, for Paxton's still tellin' yer tale tae every fish that'll listen." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you again. Mind the hole, an' dinnae stand on my lines, for ye've got the look o' someone who'll tangle them." },
    { id = "g_default", text = "Mind the hole, {class}, it's deeper than it looks! Now, are ye here tae fish or only tae stand on our lake?" },
    { id = "g_active", when = { questActive = TODO_QUEST("Frosthowl") }, text = "Have ye been up tae the Grizzled Den yet? That beast still has my sack o' fish, an' I want it back before it's eaten the lot." },
    { id = "g_done", when = { questDone = TODO_QUEST("Frosthowl") }, text = "Here's the {class} who took my fish back from a wendigo! Paxton's still tellin' the tale tae every trout in the lake." },
    { id = "g_back", when = { metBefore = true }, text = "Back on the ice, are ye? Ye've better balance than most who try it twice." },
  },
  notice = {
    { id = "n_fish", cat = "craft", when = { profession = "Fishing" },
      text = "Ye've line-cuts on yer fingers, so ye're one of us. Paxton will want tae talk yer ear off, an' I'll want tae sell ye a better hook." },
  },
  start = "hello",
  nodes = {
    w2_through = {
      lines = {
        { id = "w2_through_l0", text = "Paxton, twice, an' both times he came up holdin' his rod an' complainin' that he'd lost the fish. I pulled him out by the beard the second time, an' he's no' let me forget how much it stung." },
      },
      choices = {
        { text = "And you still let him sit out there?", next = "w2_through_let" },
        { text = "Iceflow Lake isn't safe for anyone.", next = "BACK" },
      },
    },
    w2_through_let = {
      lines = {
        { id = "w2_through_let_l0", text = "Let him? Ye couldnae stop that man fishin' wi' a team o' rams. I just make sure his hole's cut where the ice is thickest, an' I keep a rope handy, an' I dinnae tell him about the rope." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_done", when = { questDone = TODO_QUEST("Frosthowl") }, text = "Gretta Ganter, an' business is good now that naethin' large an' white is helpin' itself tae my catch. I've started sleepin' through the night again." },
        { id = "h_default", text = "Gretta Ganter. I sell the tackle an' my husband Paxton teaches the fishin', an' between us we've fed half o' Brewnall through more winters than I'll admit tae." },
      },
      again = {
        { id = "h_again", text = "My feet are cold, {class}, so be quick about it." },
        { id = "h_again2", text = "Aye, go on, the fish can wait, an' so can Paxton." },
      },
      choices = {
        { text = "What's the draw of fishing on the ice?", next = "ice" },
        { text = "Something's troubling you.", next = "thief", when = { ["not"] = { questDone = TODO_QUEST("Frosthowl") } } },
        { text = "Tell me about your husband.", next = "paxton" },
        { text = "What bait do the fish take here?", next = "bait", when = { profession = "Fishing" } },
        { text = "Who else lives out here by the lake?", next = "d0_neighbours" },
        { text = "Your hands must be frozen raw.", next = "d0_hands" },
        { text = "Has anyone ever gone through the ice?", next = "w2_through" },
        { text = "Show me your tackle.", next = "END" },
      },
    },
    d0_neighbours = {
      lines = { { id = "d0ne_default", text = "The Brewnall folk up the shore, who brew wi' lake water an' swear it's the secret, an' the Frostmane across the ice, who we try no' tae think about. Kharanos is a good walk south, an' that's where the fish go once they're salted." } },
      choices = {
        { text = "Who buys your salted fish?", next = "d0_neighbours_fish" },
        { text = "A lonely spot, between brewers and trolls.", next = "BACK" },
      },
    },
    d0_neighbours_fish = {
      lines = { { id = "d0nf_default", text = "Gremlock Pilsnor at the Thunderbrew takes a barrel a week, an' Kazan Mogosh used tae take two for the quarry crews till the troggs came. Now Kazan takes one on his slate, an' I let him, for the crews have tae eat." } },
      choices = {
        { text = "That's generous of you.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else, Gretta.", next = "BACK" },
      },
    },
    d0_hands = {
      lines = { { id = "d0hn_default", text = "Raw as a peeled onion, aye, an' they've been that way since the day I married. Paxton feels nae cold at all, I swear, for he'll sit on the ice in his shirt an' wonder why I'm stampin' my feet." } },
      choices = {
        { text = "How do you keep warm out here?", next = "d0_hands_warm" },
        { text = "A true dwarf never admits to the cold.", next = "BACK", when = { race = "Dwarf" }, reply = "Then I'm a false one, an' proud of it. Admit the cold an' ye keep yer toes, {g:lad|lass}." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    d0_hands_warm = {
      lines = { { id = "d0hw_default", text = "A brazier by the stall, three pairs o' Gamili Frosthide's mittens, an' a flask that Paxton thinks is tea. Every angler on this lake carries a flask, an' none o' them are full o' tea." } },
      choices = {
        { text = "I won't ask what's in yours.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ice = {
      lines = { { id = "i_default", text = "Fat an' slow, that's how the fish lie under the ice, {g:lad|lass}, for the water's still an' cold down there. So ye cut a hole, drop a line an' wait." } },
      choices = {
        { text = "Does the ice ever give way?", next = "giveway" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    giveway = {
      lines = { { id = "gw_default", text = "No' on its own, for Dun Morogh never thaws, an' only Paxton's ever found a soft spot. It's what walks across the ice that worries me, for the Frostmane have a hold beyond the far shore an' the lake's nae barrier tae them.", fx = { learn = { "frostmane" } } } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    thief = {
      lines = {
        { id = "t_done", when = { questDone = TODO_QUEST("Frosthowl") }, text = "It was, an' ye settled it. The beast that took my fish will take nae more, an' I'll no' forget who saw tae that." },
        { id = "t_default", text = "Ye've sharp eyes. Somethin' came down off the hills in the night an' carried away a whole sack o' my fish, an' it left prints in the snow the size o' a shield." },
      },
      choices = {
        { text = "What leaves prints like that?", next = "wendigo", when = { ["not"] = { questDone = TODO_QUEST("Frosthowl") } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    wendigo = {
      lines = { { id = "we_default", text = "A wendigo, an' I'd wager it's the big one the trappers call Frosthowl, out o' the Grizzled Den. They mostly keep tae their cave, but that one's learned there's an easy supper on our lake." } },
      choices = {
        { text = "It'll come back for more.", next = "more" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "m_default", text = "Aye, that's my fear exactly. A sack o' fish is a week's work, but next time it might find Paxton asleep at his line, an' he'd no' wake fer a wendigo any quicker than he wakes fer me." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    paxton = {
      lines = { { id = "p_default", text = "He's the finest fisherman in Dun Morogh an' the worst shopkeeper, which is why I've the stall an' he's the pole. He'd give the hooks away fer a good story, bless him." } },
      choices = { { text = "You make a good pair. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    bait = {
      lines = { { id = "b_default", text = "Somethin' bright, for it's dim under the ice an' the fish are half asleep. Paxton swears by a wee bit o' red cloth on the hook, an' I've given up arguin' because it works." } },
      choices = { { text = "I'll try the red cloth. Something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I married a fisherman, so I learned tae sell fish. Somebody in the family had tae mind the coin." } },
    frostmane = { { id = "tp_fm", text = "They're across the lake. We see their fires some nights, an' we pack up early when we do." } },
    camping = { { id = "tp_ca", text = "Paxton's the one tae ask about fishin' an' campin'. He's a notion about fish bowls, of all things." } },
    _none = { { id = "tp_none", text = "If it doesnae swim, I've nae opinion on it. Ask in the village." } },
  },
}

-- Paxton Ganter: fishing trainer, Iceflow Lake. Husband of Gretta.
P:NPC {
  key = "paxton_ganter", id = TODO_NPC("Paxton Ganter"), name = "Paxton Ganter", gender = "male",
  title = "Fishing Trainer",
  bible = "bibles/missed_dunmorogh.md", role = "trainer", tier = "service",
  communities = { "dunmorogh" }, temper = { "placid", "dreamy" }, values = { "patience", "kin" },
  notices = { "craft" },
  impression = {
    first = "Paxton Ganter sits over a hole in the ice of Iceflow Lake with a line in his hand and no sign of ever wanting to be elsewhere. He speaks softly, so as not to trouble the fish.",
    third = "{name} met Paxton Ganter, who teaches fishing on the ice of Iceflow Lake.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's yerself again! Sit down by the hole, {g:lad|lass}, for the fish bite better when ye're about, an' that's no' a jest." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Walk soft, {class}, an' fish where ye like. Just pick a hole a good way along from mine." },
    { id = "g_default", text = "Hush now, an' walk soft, {class}. They can hear a heavy boot through the ice, an' I've one nibblin'." },
    { id = "g_fish", when = { profession = "Fishing" }, text = "Ah, a fisher! Sit down by the hole, {g:lad|lass}, there's room fer two lines an' the fish willnae mind the company." },
    { id = "g_back", when = { metBefore = true }, text = "Ye're back. I've caught four since ye left, an' lost one that I'll be thinkin' about all winter." },
  },
  notice = {
    { id = "n_impatient", cat = "craft", when = { class = { "WARRIOR", "ROGUE" } },
      text = "Ye've the look o' somebody who cannae sit still fer the length o' a pint. Fishin' would do ye a world o' good, {class}." },
  },
  start = "hello",
  nodes = {
    q4_ice = {
      lines = {
        { id = "q4_ice_l", text = "In spring, aye, when the sun's on it an' it starts tae sing. Ye'll hear it, a high wee groan under yer boots, an' that's the lake tellin' ye tae walk back the way ye came, slowly an' without arguin'." },
      },
      choices = {
        { text = "Has anyone gone through?", next = "q4_ice2" },
        { text = "Ice that sings. I'd run.", next = "BACK", reply = "Walk, don't run, for runnin' is how a young mountaineer went through three springs back. Gretta an' I had him out wi' a rope an' a ladder." },
      },
    },
    q4_ice2 = {
      lines = {
        { id = "q4_ice2_l", text = "A young mountaineer, three springs back, who thought he'd race a friend across. Gretta an' I had him out wi' a rope an' a ladder before he'd finished screamin', an' now he walks round the edge like a cat round a puddle, which is the right way." },
      },
      choices = {
        { text = "Good thing you were there.", next = "BACK", reply = "We're always here. That's rather the point o' the Ganters." },
        { text = "The lake taught him well.", next = "BACK", reply = "It teaches everyone, sooner or later. Better wi' a rope handy." },
      },
    },
    q4_fish = {
      lines = {
        { id = "q4_fish_l", text = "Wee bright smallfish, mostly, that a beginner can catch wi' a bent nail, an' mud snappers down deep for them wi' more patience. An' the big one under the east shelf, o' course, but she's no' for catchin', whatever Gretta says." },
      },
      choices = {
        { text = "What do the smallfish taste like?", next = "q4_fish2" },
        { text = "I fish myself. Any advice for here?", next = "q4_fish2_g", when = { profession = "Fishing" } },
      },
    },
    q4_fish2 = {
      lines = {
        { id = "q4_fish2_l", text = "Like snow an' butter, if ye cook them right off the hook. They're the fish every Dun Morogh bairn learns on, an' I've taught more young dwarves tae land one than I've had hot dinners, which Gretta says is why I'm so thin." },
      },
      choices = {
        { text = "I'll try it at dusk.", next = "BACK", reply = "Softly, mind, an' dinnae stamp yer feet. They hear ye." },
        { text = "Snow and butter. I'm hungry now.", next = "BACK", reply = "Then sit, an' wait. The lake feeds them that wait." },
      },
    },
    q4_fish2_g = {
      lines = {
        { id = "q4_fish2_fi", when = { profession = "Fishing" }, text = "Fish the deep holes near the shelf at dusk, when the snappers come up, an' keep yer line short, for the cold makes it stiff. The smallfish ye can catch anywhere, but a fisher who's learned on Iceflow can fish any water in the world." },
      },
      choices = {
        { text = "I'll try it at dusk.", next = "BACK", reply = "Softly, mind, an' dinnae stamp yer feet. They hear ye." },
        { text = "Snow and butter. I'm hungry now.", next = "BACK", reply = "Then sit, an' wait. The lake feeds them that wait." },
      },
    },
    w2_think = {
      lines = {
        { id = "w2_think_l0", text = "Nothin' at all, an' that's the joy o' it. Ye watch the line, ye listen tae the ice settle, an' after a while ye forget there's troggs an' trolls an' wars. Then Gretta shouts that supper's ready, an' ye remember." },
      },
      choices = {
        { text = "That sounds peaceful.", next = "w2_think_peace" },
        { text = "A dwarf should think about the wars.", next = "BACK" },
      },
    },
    w2_think_peace = {
      lines = {
        { id = "w2_think_peace_l0", text = "It is. I've a nephew at the front, an' sometimes I think o' him while I fish, an' hope he's somewhere quiet. Then a fish bites, an' I'm glad o' the distraction." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Paxton Ganter. I teach the fishin', an' my Gretta sells the tackle, an' she'll tell ye I'm the idle half o' the arrangement, which is true an' I'm content wi' it." },
      },
      again = {
        { id = "h_again", text = "Aye? Softly, mind, there's one circlin', an' I'll no' lose this one." },
        { id = "h_again2", text = "Naewhere tae be, friend. Keep yer voice soft, mind, for the fish." },
        { id = "h_again_x0", when = { profession = "Fishing" }, text = "Back on the ice, {g:lad|lass}? Sit an' fish, an' we'll talk between bites." },
      },
      choices = {
        { text = "A fisher shouldn't brag about fish they never caught.", next = "BACK", reply = "Aye, an' Gretta would clout me if I did, so I keep my stories honest.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Every fish story needs a few extra inches.", next = "BACK", reply = "A few inches, maybe, but no' a whole extra fish, {class}, for that's where I draw the line.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What's the secret to ice fishing?", next = "secret" },
        { text = "Gretta says a beast stole her catch.", next = "beast" },
        { text = "Is a fisherman any use at a camp?", next = "camp", when = { profession = "Fishing" } },
        { text = "Tell me about the big one under the east shelf.", next = "bigone" },
        { text = "How did you meet Gretta?", next = "gretta" },
        { text = "How do you cook an Iceflow trout?", next = "cook", when = { profession = "Cooking" } },
        { text = "What do you think about, out here all day?", next = "w2_think" },
        { text = "Is the ice ever unsafe out here?", next = "q4_ice" },
        { text = "What else lives in Iceflow Lake?", next = "q4_fish" },
        { text = "I'll leave you to your line.", next = "END" },
      },
    },
    secret = {
      lines = { { id = "s_default", text = "There's nae secret, only waitin'. Ye cut yer hole, ye drop yer line tae just above the weed, an' then ye think about naethin' at all until the float dips." } },
      choices = {
        { text = "Thinking about nothing sounds hard.", next = "nothing" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    nothing = {
      lines = { { id = "n_default", text = "It's the hardest part, an' it's the part I teach. Any dwarf can bait a hook, but it takes years tae sit by a hole in the ice an' no' wish ye were somewhere warmer." } },
      choices = { { text = "I'll practise. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    beast = {
      lines = {
        { id = "b_done", when = { questDone = TODO_QUEST("Frosthowl") }, text = "It did, an' I hear ye dealt wi' it. I slept through the theft an' I'd have slept through the rescue, so I'm obliged tae ye twice over." },
        { id = "b_default", text = "So she tells me, an' the prints were there in the mornin', right enough. I was asleep ten paces off an' never stirred, which Gretta has mentioned once or twice since." },
      },
      choices = { { text = "A sound sleeper, then. Something else.", next = "BACK" } },
    },
    camp = {
      lines = { { id = "c_default", text = "Oh, aye. Once ye've a bit o' skill I can show ye how tae keep a fish bowl at yer camp, an' ye'd be surprised how much it cheers tired folk tae watch a wee fish go round.", fx = { learn = { "camping" } } } },
      choices = { { text = "A fish bowl. I'll come back for that.", next = "BACK" } },
    },
    bigone = {
      lines = { { id = "xbigone_default", text = "She's longer than my arm an' greener than a Dun Morogh dawn, an' I've seen her twice in thirty years. Once in my youth, an' once last spring, when she came up an' looked at my float like it insulted her." } },
      choices = {
        { text = "Have you ever hooked her?", next = "hooked" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hooked = {
      narr = "He gazes at the hole in the ice as if it might answer.",
      lines = { { id = "xhooked_default", text = "Once, an' she took my line, my float an' very nearly me. Gretta found me lyin' on the ice laughin' like a fool, an' she's never let me forget it." } },
      choices = {
        { text = "What will you do if you catch her?", next = "catch" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    catch = {
      lines = { { id = "xcatch_default", text = "That's the question I've been askin' myself fer thirty years. Gretta says mount her on the wall at the inn, an' I say she's earned her lake. What would ye do?" } },
      choices = {
        { text = "Let her go. Some things should stay wild.", next = "BACK", reply = "Aye, that's my thinkin', an' I'm glad tae hear it. Gretta will call us both soft, mind.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Mount her on the wall. Thirty years deserves a trophy.", next = "BACK", reply = "Ye sound like Gretta, an' she's usually right. Still, I'd miss the lookin' fer her.", fx = { align = { light = -1 } } },
      },
    },
    gretta = {
      lines = { { id = "xgretta_default", text = "She came out on the ice tae buy a fish from my father, an' she told him he'd overcharged her. He had, an' I married her within the year, fer I knew I'd need somebody who could count." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    cook = {
      lines = { { id = "xcook_default", text = "Gut her, salt her, an' put her on a hot stone by the fire till the skin crackles. Naethin' fancy, fer a fish that fresh doesnae need it, an' a dwarf who drowns a trout in sauce should be ashamed." } },
      choices = { { text = "Simple is best.", next = "BACK", reply = "Aye, simple an' fresh. Ye'll make a fine fisher yet.", fx = { affinity = 1 } } },
    },
  },
  topics = {
    kharanos = { { id = "tp_xkharanos", text = "Gretta takes the catch up tae Kharanos fer the inn. I stay here, fer the fish dinnae come tae Kharanos." } },
    background = { { id = "tp_bg", text = "I've fished Iceflow Lake since I was a lad, an' I've still no' caught the big one that lives under the east shelf." } },
    frostmane = { { id = "tp_fm", text = "The trolls fish the far side an' we fish this one. It's the only peace we've ever kept wi' them, an' naebody signed it." } },
    camping = { { id = "tp_ca", text = "A fish bowl by the fire does a camp good. I'll teach ye when ye've caught a few." } },
    _none = { { id = "tp_none", text = "I couldnae tell ye, I've been lookin' at this hole all day. Gretta will know, she knows everythin'." } },
  },
}
