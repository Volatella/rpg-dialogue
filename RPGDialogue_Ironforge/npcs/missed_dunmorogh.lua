-- Dun Morogh folk the first passes missed, part 1: Anvilmar and Coldridge Valley (Adlin Pridedrift, Alamar Grimm,
-- Branstock Khalder, Grundel Harkin, Rybrad Coldbank) and the mountaineers' camp and shooting range east of the
-- Coldridge Pass (Angus, Shorty, Spotter Klemmy, Riflemen Middlecamp and Wheeler). Voice: bibles/missed_dunmorogh.md
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Adlin Pridedrift: general supplies, Anvilmar. Kin to Nori Pridedrift.
P:NPC {
  key = "adlin_pridedrift", id = TODO_NPC("Adlin Pridedrift"), name = "Adlin Pridedrift", gender = "male",
  title = "General Supplies",
  bible = "bibles/missed_dunmorogh.md", role = "vendor", tier = "service",
  communities = { "coldridge" }, temper = { "cheerful" }, values = { "thrifty", "kin" },
  notices = { "greenness", "race" },
  impression = {
    first = "Adlin Pridedrift keeps the general store in Anvilmar, with rope, torches and waterskins stacked to the rafters. He sizes up every recruit by what they forgot to pack.",
    third = "{name} met Adlin Pridedrift, who sells general supplies in Anvilmar.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again, {class}! I've been tellin' Nori ye're the best-stocked traveller ever tae walk out o' Anvilmar." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll sell ye what ye need for the valley, {class}, for I'd no' see anyone freeze. But I'll no' pretend I'm glad tae see ye." },
    { id = "g_default", text = "Welcome tae Anvilmar, {class}! If ye're headed out intae the valley, ye'll want more than ye're carryin', an' I happen tae sell it." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, an' still in one piece, I see. The valley's been kind tae ye, or ye've been quick." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "Come in out o' the dark, {g:lad|lass}. The wolves sing loudest at this hour, an' I'd no' be out in it wi'out a torch." },
  },
  notice = {
    { id = "n_green", cat = "greenness", when = { maxLevel = 5 },
      text = "Ye've the look o' somebody who's just climbed off the cart, so here's the first lesson fer nothin': the cold up here is hungrier than the wolves." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "Another o' the wee folk from Gnomeregan! I've had tae put a step by the counter since yer people came, an' I dinnae mind a bit." },
  },
  start = "hello",
  nodes = {
    w2_useless = {
      lines = {
        { id = "w2_useless_l0", text = "A ten-foot pole, by a gnome who'd read that a proper adventurer always carries one. He couldnae get it out the door, an' I had tae saw it in half for him, an' then he bought a second one tae make it whole again." },
      },
      choices = {
        { text = "Did he ever use it?", next = "w2_useless_use" },
        { text = "I'd have bought one too.", next = "BACK" },
      },
    },
    w2_useless_use = {
      lines = {
        { id = "w2_useless_use_l0", text = "He came back three weeks later an' said it saved his life in a troll cave, pokin' a trap he'd never have seen otherwise. I've stocked ten-foot poles ever since, an' I've sold four." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Adlin Pridedrift, an' this is the only general store between here an' Kharanos. Every recruit in Coldridge comes through my door sooner or later, mostly after they've found out what they forgot." },
      },
      again = {
        { id = "h_again", text = "Forget anythin', {class}? Rope, torches, a question?" },
        { id = "h_again2", text = "Aye, go on, I'm no' busy till the next cart comes in, an' Nori's mule is always late." },
        { id = "h_again_x0", when = { race = "Gnome" }, text = "Need somethin' off the high shelf, friend? Say the word an' I'll fetch the ladder." },
      },
      choices = {
        { text = "A fair price for honest supplies keeps a valley alive.", next = "BACK", reply = "Every recruit who walks out o' here well fed is a recruit who walks back.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Charge the recruits double. They're too green to know better.", next = "BACK", reply = "They're green, aye, but I'm no' a trogg, so I'll keep my prices as they are.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What do recruits forget most?", next = "forget" },
        { text = "Pridedrift? I know that name.", next = "kin" },
        { text = "The valley looks quiet enough to me.", next = "quiet" },
        { text = "Do the gnome refugees shop here?", next = "refugees" },
        { text = "Who keeps a store this far up supplied?", next = "carts" },
        { text = "Do you sell arrows or shot?", next = "ammo", when = { class = "HUNTER" } },
        { text = "What's the most useless thing a recruit's bought here?", next = "w2_useless" },
        { text = "I'll look over your shelves.", next = "END" },
      },
    },
    forget = {
      lines = { { id = "f_default", text = "Water, if ye can believe it, in a valley full o' snow. They think they'll eat the snow, an' then they learn it chills ye from the inside an' leaves ye thirstier than before." } },
      choices = {
        { text = "What else should I carry?", next = "carry" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    carry = {
      lines = { { id = "c_default", text = "Bread that keeps, a flint, an' a bag wi' room in it, because Sten Stoutarm will have ye haulin' wolf meat an' Grelin Whitebeard will have ye haulin' worse. A full pack out an' a full pack home, that's the trade." } },
      choices = { { text = "Sound advice. Something else.", next = "BACK" } },
    },
    kin = {
      lines = { { id = "k_default", text = "Then ye'll have met Nori, like as not, for there's Pridedrifts wherever there's a road an' a wagon on it. We're a family o' haulers an' shopkeepers, an' I'm the one who drew the cold end." } },
      choices = { { text = "A cold end, but a busy one. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    quiet = {
      lines = { { id = "q_default", text = "It looks quiet from the doorstep, aye. Walk south an' ye'll find troggs diggin' up out o' the ground, an' walk west an' ye'll find Frostmane trolls who'd like the valley back.", fx = { learn = { "troggs", "frostmane" } } } },
      choices = {
        { text = "Which worries you more?", next = "worry" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    worry = {
      lines = { { id = "w_default", text = "The troggs, an' I'll tell ye why. A troll wants yer land, which a dwarf can understand, but a trogg just wants tae break whatever's in front o' it." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    refugees = {
      lines = { { id = "xrefugees_default", text = "More every season since Gnomeregan fell. They come up the valley road wi' soot on their faces an' a satchel o' cogs, an' they need everythin' a dwarf recruit needs, only smaller." } },
      choices = {
        { text = "How do they pay?", next = "pay" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    pay = {
      lines = { { id = "xpay_default", text = "Wi' what they've got, which is mostly bits o' clockwork an' promises. I took a gnome's wee brass compass in trade last month, an' it points north most days, which is better than some dwarves I know." } },
      choices = {
        { text = "Should you give them credit, then?", next = "credit" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    credit = {
      narr = "He taps a small brass compass sitting beside the till.",
      lines = { { id = "xcredit_default", text = "That's the question my cousin Nori an' I argue over by letter. He says a shop that gives credit is a shop that's closin', an' I say a gnome who's lost his whole city is good fer a loaf till spring. What would ye do?" } },
      choices = {
        { text = "Give them credit. They've lost enough already.", next = "BACK", reply = "Aye, that's my thinkin', an' I'll show Nori yer answer next time he writes. A loaf on the slate costs me less than a hungry neighbour.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Coin first. A shop can't run on pity.", next = "BACK", reply = "Ye sound like Nori, an' I'll grant ye he's never gone hungry. Still, I'd sooner be poor in Anvilmar than rich an' cold-hearted.", fx = { align = { light = -1 } } },
      },
    },
    carts = {
      lines = { { id = "xcarts_default", text = "Pridedrift wagons, up from Kharanos through the tunnel every few days when the snow allows. When it doesnae allow, we ration the torches an' I learn which recruits truly need rope an' which only want it." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    ammo = {
      lines = { { id = "xammo_default", text = "A few quivers an' a crate o' shot fer the recruits who brought a bow or a gun, aye. Fer anythin' finer ye'll want the gunsmiths in Ironforge, an' tell them Adlin sent ye, fer all the good it'll do." } },
      choices = { { text = "I'll manage with what you have.", next = "BACK", reply = "That's the hunter's way. Make every shot count, fer the next crate's a week off." } },
    },
  },
  topics = {
    gnomeregan = { { id = "tp_xgnomeregan", text = "The wee folk come up the valley road wi' nothin' but cogs in their pockets. I sell them bread an' try no' tae ask." } },
    background = { { id = "tp_bg", text = "I'm a Pridedrift, so I was always goin' tae end up behind a counter or a wagon. Anvilmar's where I landed." } },
    troggs = { { id = "tp_tr", text = "They came up out o' the ground south o' here, an' the mountaineers have been buyin' my torches by the crate ever since." } },
    frostmane = { { id = "tp_fm", text = "The Frostmane hold the caves at the west end o' the valley. They were here before us, an' they've no' forgotten it." } },
    _none = { { id = "tp_none", text = "That's no' on my shelves, friend. Ask Balir Frosthammer outside; he hears what the mountaineers hear." } },
  },
}

-- Alamar Grimm: gnome warlock trainer, in the back of Anvilmar (his Classic post).
P:NPC {
  key = "alamar_grimm", id = TODO_NPC("Alamar Grimm"), name = "Alamar Grimm", gender = "male",
  title = "Warlock Trainer",
  bible = "bibles/missed_dunmorogh.md", role = "trainer", tier = "quest",
  communities = { "coldridge", "gnomeregan" }, temper = { "bitter", "sharp" }, values = { "gnomeregan", "knowledge" },
  notices = { "class", "race" },
  impression = {
    first = "Alamar Grimm stands in the shadows at the back of Anvilmar, a gnome with a scowl too large for him. He looks at every adventurer who passes as though they owed him a city.",
    third = "{name} met Alamar Grimm, the gnome warlock who teaches in the back of Anvilmar.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you came back. Good. Come closer, for you're the only one in this hall who doesn't look at my studies like a dwarf at a draught of water." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you again. Say what you want quickly, for I've lost a city and I've no patience left to spend on you." },
    { id = "g_default", text = "Another adventurer, off to chase wolves while Gnomeregan sits poisoned a day's walk north. Well, say what you came to say." },
    { id = "g_lock", when = { class = "WARLOCK" }, text = "Ah, one of mine. Come closer and keep your voice down, because the dwarves tolerate our studies about as well as they tolerate water in their ale." },
    { id = "g_memo", when = { questActive = TODO_QUEST("Tainted Memorandum") }, text = "Sten handed you my memorandum, I see, which means somebody in this hall still delivers what he's given. Come here and let me look at you." },
    { id = "g_back", when = { metBefore = true }, text = "You're back, and Gnomeregan is every bit as lost as it was when you left. I did check." },
  },
  notice = {
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome, at least. You understand, then, what it is to be a guest in somebody else's mountain and be told to be grateful for it." },
    { id = "n_holy", cat = "class", when = { class = { "PALADIN", "PRIEST" } },
      text = "I can feel the Light coming off you like heat off a boiler. Stand a little further away, if you please, because it upsets the imp." },
    { id = "n_human", cat = "race", when = { class = "WARLOCK", race = "Human" },
      text = "A human warlock in Coldridge Valley is a long way from the Slaughtered Lamb. I won't ask who sent you north, but I will expect you to keep up." },
  },
  start = "hello",
  nodes = {
    hello = {
      narr = "He doesn't look up at first; he's scraping old chalk out of a circle on the flagstones with a bent screwdriver.",
      lines = {
        { id = "h_lock", when = { class = "WARLOCK" }, text = "I am Alamar Grimm, and I teach the summoning arts to those few with the nerve for them. We are not liked here, so we shall have to be useful instead, which is a far more reliable arrangement." },
        { id = "h_default", text = "Alamar Grimm. I teach warlocks, which you are not, so I can offer you only my opinions, and I have those in considerable quantity." },
      },
      again = {
        { id = "h_again", text = "Was there more? I have calculations waiting, and they're better company than most." },
        { id = "h_again2", text = "I've nowhere to be, which is rather the problem, so you may as well talk." },
        { id = "h_again3", when = { class = "WARLOCK" }, text = "Ask what you need to ask, apprentice, because I'd rather answer it now than read about it in a casualty list." },
      },
      choices = {
        { text = "Train me.", next = "BUSINESS", when = { class = "WARLOCK" } },
        { text = "Teach me what I need to know first.", next = "lessons", when = { class = "WARLOCK" } },
        { text = "Most of the warlocks I meet are gnomes.", next = "gnomes", when = { class = "WARLOCK" } },
        { text = "Where do I go once I've outgrown Coldridge?", next = "onward", when = { class = "WARLOCK", minLevel = 8 } },
        { text = "You keep demons in a hall full of recruits.", next = "holy", when = { class = { "PALADIN", "PRIEST" } } },
        { text = "Marryk calls warlocks mages who cheated.", next = "marryk", when = { class = "MAGE" } },
        { text = "What have you got against adventurers?", next = "blame" },
        { text = "The dwarves took your people in.", next = "dwarves" },
        { text = "A warlock teaching out here in Coldridge?", next = "post" },
        { text = "I'll leave you to your opinions.", next = "END" },
      },
    },
    blame = {
      lines = { { id = "b_default", text = "Where were they when the troggs came up through our lower levels? They were hunting boars for pocket money, and by the time anyone looked up, Thermaplugg had flooded the city with radiation and four gnomes in five were dead.", fx = { learn = { "gnomeregan" } } } },
      choices = {
        { text = "Nobody outside knew until it was over.", next = "knew" },
        { text = "I'm here now. That counts for something.", next = "now" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    knew = {
      lines = { { id = "k_default", text = "That is true, and it is the part I cannot forgive us for. We were too proud to ask for help while the Alliance was busy elsewhere, and pride turned out to be a poor filter against poison gas." } },
      choices = {
        { text = "Is that what brought you to the dark arts?", next = "knew2" },
        { text = "That's a hard thing to admit.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    knew2 = {
      lines = { { id = "k2_default", text = "It brought a good many of us to it. When every engine you trusted has failed you, a power that needs no boiler and no supply line starts to look very reasonable, and I'll thank you not to tell me how it looks from the outside." } },
      choices = {
        { text = "I wasn't going to judge.", next = "BACK", fx = { affinity = 1 } },
        { text = "Back to the matter at hand, then.", next = "BACK" },
      },
    },
    now = {
      big = true,
      lines = { { id = "n_default", text = "It counts for one adventurer, which is a measurable improvement on none. So let me ask you plainly: if nothing else would take Gnomeregan back, would you take it back with demons?" } },
      choices = {
        { text = "Whatever it takes. The city comes first.", next = "BACK", reply = "Then we understand each other, and you should never repeat that sentence in front of a paladin.", fx = { align = { light = -1 } } },
        { text = "No. We'd lose more than a city that way.", next = "BACK", reply = "Hm. Wren says the same thing, and she's usually right, which I find very tiresome.", fx = { align = { light = 1 } } },
        { text = "I'll go and look at the gates first.", next = "BACK", reply = "Do. Look at the lepers who used to be my neighbours, and then come and tell me how much one adventurer counts." },
      },
    },
    dwarves = {
      lines = { { id = "d_default", text = "They did, and they gave us a corner of Ironforge and a great deal of sympathy. What they have not given us is an army, because their king would sooner send his soldiers to help the humans than march them a few miles to our door." } },
      choices = {
        { text = "Magni has troggs and Dark Irons of his own.", next = "magni" },
        { text = "How do they take to a gnome warlock?", next = "dwarves2" },
        { text = "Let's leave the dwarves be.", next = "BACK" },
      },
    },
    magni = {
      lines = { { id = "m_default", text = "So everyone tells me, and they're probably right, which does not make it any easier to hear. High Tinker Mekkatorque is patient about it, and I've decided that one of us being patient is sufficient." } },
      choices = { { text = "Somebody has to be patient, I suppose.", next = "BACK" } },
    },
    dwarves2 = {
      lines = { { id = "d2_default", text = "Badly, though politely, because a dwarf can be rude and polite in the same breath. They think a warlock is something you'd find under a Dark Iron forge, and the rare dwarf who takes it up keeps it from his own clan, which tells you everything." } },
      choices = { { text = "Then you're braver than they are.", next = "BACK", reply = "I'm more desperate than they are, which looks the same from a distance.", fx = { trait = { kind = 1 } } }, { text = "Let me take this another way, then.", next = "BACK" } },
    },
    post = {
      lines = { { id = "p_default", text = "Have you ever seen an untaught warlock's first summoning? Everyone within thirty yards has. This is where the young ones start, and I'd rather be in a proper laboratory, but I'd rather still that nobody's apprentice gets eaten." } },
      choices = { { text = "That's almost kind of you.", next = "BACK", reply = "Don't spread it about, because I've a reputation to keep." } },
    },
    lessons = {
      lines = {
        { id = "l_imp", when = { pet = { family = "Imp" } }, text = "Your imp is listening to every word, so I'll say it plainly for both of you: you command the demon, and never the reverse. Everything else I teach is a longer way of saying that." },
        { id = "l_gnome", when = { race = "Gnome" }, text = "Then start with the first rule: you command the demon, and never the reverse. I'll want proof you can take what you need from the Frostmane before I trust you with more, so listen carefully when I set you a task.", fx = { learn = { "frostmane" } } },
        { id = "l_default", text = "Then start with the first rule: you command the demon, and never the reverse. Everything else I teach you is merely a longer way of saying it." },
      },
      choices = {
        { text = "What happens to those who forget it?", next = "forget" },
        { text = "My imp already talks back.", next = "imp" },
        { text = "What are soul shards actually for?", next = "shards", when = { minLevel = 6 } },
        { text = "Back to the other questions.", next = "BACK" },
      },
    },
    forget = {
      lines = { { id = "f_default", text = "They become a cautionary tale, usually a short one. I keep a list of them, and I'd be obliged if you stayed off it." } },
      choices = {
        { text = "Who's on the list?", next = "forget2" },
        { text = "I'll do my best to stay off it.", next = "BACK" },
      },
    },
    forget2 = {
      narr = "His hand goes to his breast pocket, where a folded paper sits, and stops there.",
      lines = { { id = "f2_default", text = "Three names, and the first is a lad from the residential levels who opened a circle in a flooded corridor during the evacuation, hoping something would come and carry the wounded out. Something came, and it did not carry anybody, and I was the one who had taught him the circle." } },
      choices = {
        { text = "He was desperate. You can't carry that alone.", next = "BACK", reply = "I can, and I do, and it keeps me careful, so let me keep it.", fx = { trait = { kind = 1 } } },
        { text = "Then I'll learn the rule properly.", next = "BACK", fx = { affinity = 1, trait = { cautious = 1 } } },
      },
    },
    imp = {
      lines = { { id = "i_default", text = "Of course it does, because talking back is the only weapon it's allowed. Take it to Wren Darkspring at the next bench and let her bore it into manners, and in the meantime, never once answer it in anger." } },
      choices = { { text = "Wren first, then. Back to the lessons.", next = "lessons" } },
    },
    shards = {
      lines = { { id = "s_default", text = "A soul shard is what's left in your keeping when you drain the life out of something as it dies, and the bigger demons want one before they'll answer. Your voidwalker will cost you a shard every time you call it, so don't waste them on rabbits, and don't carry so many that your bags start to whisper." } },
      choices = { { text = "Bags that whisper. I'll keep it in mind.", next = "lessons" } },
    },
    gnomes = {
      lines = { { id = "gn_default", text = "Of course they are, because after the fall we needed a power that didn't depend on a working boiler, and some of us found one. Humans have their cellar under the Slaughtered Lamb, but in Ironforge nearly every warlock you'll meet stands about three feet tall." } },
      choices = {
        { text = "And the dwarves never took it up?", next = "dwarves2" },
        { text = "Does Mekkatorque know?", next = "gnomes2" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    gnomes2 = {
      lines = { { id = "g2_default", text = "The High Tinker knows exactly how many of us there are, because he counts everything, and he's decided that a gnome with an imp is still a gnome. That's more than some of our own council would say, so I don't complain about him, which you'll notice is rare." } },
      choices = { { text = "I did notice.", next = "BACK", reply = "Good, you're observant, which is the second rule." } },
    },
    onward = {
      lines = { { id = "o_default", text = "To Kharanos first, where Gimrizz Shadowcog teaches behind the Thunderbrew casks and will tell you I'm bitter. When you're ready to bind a voidwalker, go down to the Forlorn Cavern in Ironforge and find Lago Blackwrench, who sends our people on to Stormwind." } },
      choices = {
        { text = "Gimrizz says you're bitter? Is he right?", next = "onward2" },
        { text = "Kharanos, then the Forlorn Cavern. Something else.", next = "BACK" },
      },
    },
    onward2 = {
      lines = { { id = "o2_default", text = "He's careful to the point of tedium and right more often than I'd like, and yes, he's right about that too. Bitterness keeps me awake at night, and a warlock who's awake at night is a warlock who notices when the circle hums." } },
      choices = { { text = "That's one way to make use of it.", next = "BACK" } },
    },
    holy = {
      lines = { { id = "hy_default", text = "I keep an imp the size of a cat in a corner of a hall that the troggs would overrun in a week without us. You may tell me it's a stain on Anvilmar, and I'll tell you how many recruits it's kept alive, and we'll both go to bed believing ourselves." } },
      choices = {
        { text = "It's a stain all the same. The Light would find another way.", next = "BACK", reply = "The Light had a long while to find one in Gnomeregan, and it was busy.", fx = { align = { light = 1 } } },
        { text = "If it keeps recruits alive, I won't judge you.", next = "BACK", reply = "A rarer sort of priest than Branstock, then, and he's the rarest I know.", fx = { align = { light = -1 } } },
        { text = "Let's leave that for now.", next = "BACK" },
      },
    },
    marryk = {
      lines = { { id = "mk_default", text = "Marryk Nurribit says a great many things after his third tankard. A mage borrows from the arcane and pays in headaches, while I borrow from something that wants paying in a different coin, and I keep my accounts rather better than he keeps his bar tab." } },
      choices = { { text = "I'll tell him you said so.", next = "BACK", reply = "Please do, and watch his face, because it's the only entertainment this valley offers.", fx = { trait = { witty = 1 } } } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I had a workshop in Gnomeregan with excellent ventilation. Now I have a corner of a dwarven hall and a great many grievances." } },
    gnomeregan = { { id = "tp_gn", text = "It's a day's walk north of here, and it might as well be on the moon. Nobody is coming to take it back for us." } },
    frostmane = { { id = "tp_fm", text = "The trolls in the western caves carry little feathered charms. They're crude things, though there's real power worked into them." } },
    wren = { { id = "tp_wren", text = "Wren Darkspring teaches the imps their manners and me mine, though she's had less luck with me." } },
    _none = { { id = "tp_none", text = "I haven't the faintest idea, and I'm not inclined to speculate without data. Ask a dwarf; they're never short of an answer." } },
  },
}

-- Grundel Harkin: armorer, Anvilmar.
P:NPC {
  key = "grundel_harkin", id = TODO_NPC("Grundel Harkin"), name = "Grundel Harkin", gender = "male",
  title = "Armorer",
  bible = "bibles/missed_dunmorogh.md", role = "vendor", tier = "service",
  communities = { "coldridge" }, temper = { "gruff" }, values = { "craft", "dutiful" },
  notices = { "kit", "class" },
  impression = {
    first = "Grundel Harkin sells armor in Anvilmar from behind a rack of mail he polishes whether it needs it or not. He judges a recruit by their buckles before he looks at their face.",
    third = "{name} met Grundel Harkin, the armorer of Anvilmar.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye're back an' wearin' my mail still, {class}! That's the best word an armorer can hear, an' ye've said it twice now." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll fit ye out, {class}, for a trogg's club hits everybody the same. But I'll no' stand about chattin' while I do it." },
    { id = "g_default", text = "Hold still an' let me look at ye, {class}. Aye, that's what I thought, ye're wearin' less than a trogg's club deserves." },
    { id = "g_back", when = { metBefore = true }, text = "Ye're back, so somethin' I sold ye must have held. That's the best advertisement an armorer gets." },
  },
  notice = {
    { id = "n_broken", cat = "kit", when = { durability = { max = 0.25 } },
      text = "By my beard, look at the state o' that gear! It's hangin' off ye in pieces, an' I'll no' have it said ye walked past my shop like that." },
    { id = "n_plate", cat = "class", when = { class = { "WARRIOR", "PALADIN" } },
      text = "Ye're one who stands in front, by the look o' ye, so ye'll want mail on yer chest an' a shield on yer arm. I can see tae both." },
  },
  start = "hello",
  nodes = {
    q4_polish = {
      lines = {
        { id = "q4_polish_l", text = "Ram's grease from the Amberstills, rubbed intae every ring until it shines! Clean today is rust tomorrow in Anvilmar. The caves breathe damp all winter, an' a rivet that's wet for a week is a rivet that snaps when a trogg leans on it." },
      },
      choices = {
        { text = "Ram's grease? Does it smell?", next = "q4_polish2" },
        { text = "So that's why recruits smell of sheep.", next = "q4_polish2" },
      },
    },
    q4_polish2 = {
      lines = {
        { id = "q4_polish2_l", text = "Like a wet ram on a warm day, an' the recruits complain for a week until they stop noticin'. Then they come back from their first season wi' sound rivets an' nae rust, an' they thank me, though never for the smell." },
      },
      choices = {
        { text = "Sound rivets are worth a smell.", next = "BACK", reply = "Aye, an' I'll put that on a sign by the door." },
        { text = "I'll grease mine, then.", next = "BACK", reply = "Every week, mind, no' every month. The valley's patient, an' so's the rust.", fx = { affinity = 1 } },
      },
    },
    q4_buckles = {
      lines = {
        { id = "q4_buckles_l", text = "Let me see, then. Hm. Ye buckle tight at the shoulder an' loose at the belt, which tells me ye've been fightin' on yer feet an' runnin' after, or runnin' first an' fightin' after." },
        { id = "q4_buckles_w", when = { class = { "WARRIOR", "PALADIN" } }, text = "Let me see, then. Hm. Shield arm buckled tighter than the other, worn on the inside, which means ye take the hits instead o' dodgin' them, the way a proper front-liner should." },
      },
      choices = {
        { text = "Fair guess. I do a fair bit of running.", next = "q4_buckles2" },
        { text = "And what should I change?", next = "q4_buckles2" },
      },
    },
    q4_buckles2 = {
      lines = {
        { id = "q4_buckles2_l", text = "Loosen the shoulder a notch, so ye can lift yer arm without the mail pullin', an' tighten the belt, so it doesnae slip when ye run. Dinnae thank me, just dinnae come back wi' a broken strap an' blame my leather." },
      },
      choices = {
        { text = "A notch here, a notch there. Done.", next = "BACK", reply = "Good. Now ye look like somebody who'll come back." },
        { text = "I like it the way it is.", next = "BACK", reply = "Then I'll see ye again soon, wi' a broken strap." },
      },
    },
    w2_broken = {
      lines = {
        { id = "w2_broken_l0", text = "Mend it if I can, melt it if I cannae, an' keep the worst of it on that hook by the door. Every recruit who comes in sees it, an' every one asks, an' I tell them who was wearin' it." },
      },
      choices = {
        { text = "Who was wearing that one?", next = "w2_broken_who" },
        { text = "A grim lesson, but a fair one.", next = "BACK" },
      },
    },
    w2_broken_who = {
      lines = {
        { id = "w2_broken_who_l0", text = "A lad who said he didnae need a helm, for he'd a hard head. The troll's club disagreed. He lived, mind, an' he's a Mountaineer now, an' he's never once taken his helm off on duty since." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Grundel Harkin, armorer. I fit the recruits o' Coldridge wi' their first proper mail, an' I've the pleasure o' seein' what the valley does tae it afterward." },
      },
      again = {
        { id = "h_again", text = "Anythin' more? The mail willnae polish itself." },
        { id = "h_again2", text = "Out wi' it, {class}, an' straighten that buckle while ye're at it." },
        { id = "h_again_x0", when = { class = { "WARRIOR", "PALADIN" } }, text = "Back fer a new buckle, are ye? Let me see the dents first, {class}." },
      },
      choices = {
        { text = "An armorer should fit a recruit properly, even for a few coppers.", next = "BACK", reply = "Aye, for a poorly fitted shirt's as good as none when the troggs come down.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell the greenhorns whatever's left over. They'll never know.", next = "BACK", reply = "They'll know when the troggs find the gap, {class}, an' so will their mothers.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What does the valley do to armor?", next = "valley" },
        { text = "What should a recruit buy first?", next = "first" },
        { text = "I manage well enough in cloth.", next = "cloth", when = { class = { "MAGE", "PRIEST", "WARLOCK" } } },
        { text = "Who taught you to make armor?", next = "taught" },
        { text = "What do you make of the Frostmane?", next = "frost" },
        { text = "Do you have anything in my size?", next = "small", when = { race = "Gnome" } },
        { text = "What do you do with armour that comes back broken?", next = "w2_broken" },
        { text = "That mail's already clean. Polishing it again?", next = "q4_polish" },
        { text = "Go on, then. What do my buckles tell you?", next = "q4_buckles" },
        { text = "Let me see what you have.", next = "END" },
      },
    },
    valley = {
      lines = { { id = "v_default", text = "The wolves tear the straps, the troggs dent the plates, an' the Frostmane put wee axes through whatever's left. Then the cold gets intae the rivets, an' that's the one that finishes it.", fx = { learn = { "troggs" } } } },
      choices = {
        { text = "Which is hardest on the wearer?", next = "hardest" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hardest = {
      lines = { { id = "hd_default", text = "The troggs, for they dinnae fight clever, they just keep hittin'. I've had helms come back flat on one side, an' the lad inside none the worse for it, which is the proudest I ever get." } },
      choices = { { text = "A flat helm beats a flat head. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    first = {
      lines = { { id = "f_default", text = "Boots, an' then a shield if ye can carry one. Folk always want the chestpiece first because it looks grand, but ye'll walk every mile o' this valley an' ye'll feel each one in yer feet." } },
      choices = { { text = "Boots it is. Something else.", next = "BACK" } },
    },
    cloth = {
      lines = { { id = "c_default", text = "Aye, an' I'll no' argue wi' a spellcaster, for I've seen what ye do tae folk who argue. Still, a robe stops a club about as well as a kind word does, so stand behind somebody in mail." } },
      choices = { { text = "That's the plan. Something else.", next = "BACK" } },
    },
    taught = {
      lines = { { id = "xtaught_default", text = "Old Durgan Hardplate at the Great Forge, who never once said a kind word about a rivet o' mine. I hated him fer ten years an' I've thanked him every winter since." } },
      choices = {
        { text = "You left the Great Forge for this?", next = "left" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    left = {
      lines = { { id = "xleft_default", text = "A smith at the Great Forge makes armor fer heroes, an' I make it fer the lads who'll become them. The recruits come here first, before they've ever seen the city, an' somebody has tae fit them before the valley does." } },
      choices = {
        { text = "Some recruits want to rush off to the city.", next = "rush" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    rush = {
      narr = "He sets down the polishing rag and folds his arms over his apron.",
      lines = { { id = "xrush_default", text = "Aye, every season, an' half o' them leave before Sten Stoutarm's done wi' them. They think the city's where the glory is, an' they forget a dwarf has tae live long enough tae reach it. What say ye?" } },
      choices = {
        { text = "They should finish their training first. Discipline keeps them alive.", next = "BACK", reply = "I tell them so, an' it's nice tae hear it from somebody who isnae me. Mail on the body an' sense in the head, in that order.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Let them go when they feel ready. Nobody learns caged.", next = "BACK", reply = "Hmph. Ye'd have been one o' the ones climbin' out the window, I'd wager. Well, I'll fit ye anyway, an' hope the valley's gentle wi' ye.", fx = { align = { order = -1 } } },
      },
    },
    frost = {
      lines = { { id = "xfrost_default", text = "They wear next tae nothin' an' they swing axes made o' whatever they've scavenged, so they're a terror tae fight an' a misery tae arm against. A troll's blow comes from places a dwarf never thinks tae guard." } },
      choices = {
        { text = "Where should I guard, then?", next = "BACK", reply = "Yer arms an' the backs o' yer knees, fer they're tall an' they swing low. Buy bracers, an' bend yer legs." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    small = {
      lines = { { id = "xsmall_default", text = "I've a few pieces I cut down fer the gnome recruits, an' they're no' bonny, but they're sound. Mind ye, I'm told a gnome's bigger trouble is the buckles, an' I've had tae move every one o' them." } },
      choices = { { text = "That's thoughtful of you.", next = "BACK", reply = "It's nae thought at all, it's business. Still, it's good tae see the wee folk in mail.", fx = { affinity = 1 } } },
    },
  },
  topics = {
    frostmane = { { id = "tp_xfrostmane", text = "Light axes, long arms an' nae armor tae speak o'. Guard yer knees an' ye'll come home." } },
    great_forge = { { id = "tp_xgreat_forge", text = "I learned my trade at the Great Forge, an' I'll go back tae it when my hands are too old fer Anvilmar's cold." } },
    background = { { id = "tp_bg", text = "I've fitted mail in Anvilmar since the place was built, an' I've yet tae meet the recruit who bought enough o' it." } },
    troggs = { { id = "tp_tr", text = "They hit hard an' stupid. Good mail an' a thick helm, that's all the advice I have about troggs." } },
    _none = { { id = "tp_none", text = "If ye cannae wear it, I dinnae know it. Try Adlin Pridedrift, he talks tae everybody." } },
  },
}

-- Rybrad Coldbank: weaponsmith, Anvilmar.
P:NPC {
  key = "rybrad_coldbank", id = TODO_NPC("Rybrad Coldbank"), name = "Rybrad Coldbank", gender = "male",
  title = "Weaponsmith",
  bible = "bibles/missed_dunmorogh.md", role = "vendor", tier = "service",
  communities = { "coldridge" }, temper = { "hearty" }, values = { "craft", "strength" },
  notices = { "class", "kit" },
  impression = {
    first = "Rybrad Coldbank sells axes, hammers and blades in Anvilmar, and he hands each one over as if he were lending out a child. He talks loudly, laughs louder, and tests every edge on his own thumbnail.",
    third = "{name} met Rybrad Coldbank, the weaponsmith of Anvilmar.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ho there, {class}, back again! Ye swing my steel better than anyone else in Coldridge, an' I tell the recruits so." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye'll get a blade, {class}, for nobody goes out intae Coldridge empty-handed. Just dinnae come back askin' fer a chat." },
    { id = "g_default", text = "Ho there, {class}! Ye'll no' get far in Coldridge wi' empty hands, so come an' fill them." },
    { id = "g_war", when = { class = "WARRIOR" }, text = "Now there's a pair o' shoulders made fer swingin' somethin' heavy! Come an' heft a few, {g:lad|lass}, an' we'll find the one that fits." },
    { id = "g_back", when = { metBefore = true }, text = "Still got all yer fingers? Then ye've been holdin' it by the right end, an' I'm proud o' ye." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Ye've a hunter's look, is it? I've nae guns on this rack, mind, but ye'll want an axe fer when the beast gets closer than the bullet." },
  },
  start = "hello",
  nodes = {
    q4_grundel = {
      lines = {
        { id = "q4_grundel_l", text = "Like hammer an' anvil, which is tae say noisily an' all day! He says a recruit needs armour first, for the troggs hit before ye can, an' I say a recruit needs a weapon first, for a dwarf in fine mail wi' nae axe is only a very shiny target." },
      },
      choices = {
        { text = "So who's right?", next = "q4_grundel2" },
        { text = "You both sound right to me.", next = "q4_grundel2" },
      },
    },
    q4_grundel2 = {
      lines = {
        { id = "q4_grundel2_l", text = "We send the recruits tae each other, that's who's right. I tell them tae buy boots from Grundel, an' he tells them tae buy an axe from me, an' we both pretend tae grumble about it at supper." },
      },
      choices = {
        { text = "That's a fine arrangement.", next = "BACK", reply = "Finer than he knows, an' if ye tell him I said so, I'll deny it loudly." },
        { text = "Boots first, then. He's very firm on boots.", next = "BACK", reply = "He's firm on everythin'. That's why his armour's good." },
      },
    },
    q4_edge = {
      lines = {
        { id = "q4_edge_l", text = "A whetstone in yer pack an' five minutes at every fire, never longer. Folk sit an' grind for an hour like they're angry at it, an' they take off more steel than the troggs ever did, so short strokes, light hand, an' check it on yer thumb." },
      },
      choices = {
        { text = "Where do I get a good whetstone?", next = "q4_edge2" },
        { text = "I make my own sharpening stones.", next = "q4_edge2_g", when = { profession = "Blacksmithing" } },
      },
    },
    q4_edge2 = {
      lines = {
        { id = "q4_edge2_l", text = "Any smith worth his apron can make ye a rough stone from a bit o' river rock, an' it'll do for the valley. Later ye'll want finer, but by then ye'll know what yer blade likes, an' a blade does have likes, whatever the gnomes say." },
      },
      choices = {
        { text = "Short strokes, light hand. Got it.", next = "BACK", reply = "Good, an' never on a wet stone in the cold. It'll crack, an' so will yer temper." },
        { text = "My blade likes troggs, mostly.", next = "BACK", reply = "Ha! Then it's a good dwarven blade, an' it's in good hands." },
      },
    },
    q4_edge2_g = {
      lines = {
        { id = "q4_edge2_bs", when = { profession = "Blacksmithing" }, text = "Do ye now? Then ye'll ken a rough stone does for the valley, an' a finer one later, an' ye'll ken a blade has its likes, whatever the gnomes say. Bring me one o' yours sometime, an' I'll try it on my own thumb." },
      },
      choices = {
        { text = "Short strokes, light hand. Got it.", next = "BACK", reply = "Good, an' never on a wet stone in the cold. It'll crack, an' so will yer temper." },
        { text = "My blade likes troggs, mostly.", next = "BACK", reply = "Ha! Then it's a good dwarven blade, an' it's in good hands." },
      },
    },
    w2_back = {
      lines = {
        { id = "w2_back_l0", text = "All the time! A captain o' the Guard came in last month wi' the first axe I ever sold him, still sharp, an' asked me tae look at it. I nearly wept, an' then I charged him for the honin', for business is business." },
      },
      choices = {
        { text = "That must have been a proud moment.", next = "w2_back_proud" },
        { text = "You should have done it for free.", next = "BACK" },
      },
    },
    w2_back_proud = {
      lines = {
        { id = "w2_back_proud_l0", text = "Proudest o' my life. He said that axe had seen him through two battles an' a bad marriage. I've hung his thanks on the wall, an' if ye squint, ye can see my tears on the parchment." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Rybrad Coldbank, an' these are the first weapons most o' Ironforge's soldiers ever paid fer. They're plain, an' they're honest, an' they'll outlast yer first three mistakes." },
      },
      again = {
        { id = "h_again", text = "I could talk steel till the thaw, {class}!" },
        { id = "h_again2", text = "I'm listenin', an' I'll hand ye an axe tae hold while ye talk." },
        { id = "h_again_x0", when = { class = "WARRIOR" }, text = "Back tae heft somethin' heavier, are ye? Good, I've a new hammer that wants a strong arm." },
      },
      choices = {
        { text = "A weapon should be sold with an honest word about its balance.", next = "BACK", reply = "Honest words an' honest steel, {g:lad|lass}, an' I've never needed anythin' else.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Talk up every blade. The buyer will learn the truth soon enough.", next = "BACK", reply = "Aye, out in the valley wi' a trogg on top o' them, an' I'll no' have that on my anvil.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Axe or hammer, for a beginner?", next = "choice" },
        { text = "Plain weapons, you say?", next = "plain" },
        { text = "I prefer a staff and a spell.", next = "staff", when = { class = { "MAGE", "PRIEST", "WARLOCK" } } },
        { text = "You test every edge on your thumb?", next = "thumb" },
        { text = "Do the Frostmane carry good steel?", next = "steel" },
        { text = "Where would a hunter buy a gun around here?", next = "gun", when = { class = "HUNTER" } },
        { text = "Do your old customers ever come back to see you?", next = "w2_back" },
        { text = "How do you and Grundel get along, side by side?", next = "q4_grundel" },
        { text = "How should I keep my edge sharp in the field?", next = "q4_edge" },
        { text = "Show me the rack.", next = "END" },
      },
    },
    choice = {
      lines = { { id = "c_default", text = "It depends what ye're hittin'. An axe is fer wolves an' trolls an' anythin' that bleeds, an' a hammer is fer troggs, because there's nae point cuttin' somethin' wi' a skull like a boulder." } },
      choices = {
        { text = "And a sword?", next = "sword" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    sword = {
      lines = { { id = "s_default", text = "A sword's a fine thing, an' the humans swear by them, so I keep a few fer the ones who've been tae Stormwind an' come back wi' notions. I'll sell ye one gladly, but I'll no' pretend it's a dwarf's weapon." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK" } },
    },
    plain = {
      lines = { { id = "p_default", text = "Plain on purpose, aye. A recruit wi' a fancy blade spends the fight worryin' about the blade, an' the masterwork can wait fer the Great Forge an' a heavier purse." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    staff = {
      lines = { { id = "st_default", text = "Then buy a dagger anyway, {g:lad|lass}, an' keep it in yer boot. Sooner or later somethin' gets close enough that there's nae time fer wavin' yer hands about." } },
      choices = { { text = "A dagger in the boot. Something else.", next = "BACK" } },
    },
    thumb = {
      narr = "He holds up a thumb criss-crossed with old pale nicks.",
      lines = { { id = "xthumb_default", text = "Every one, an' my thumb's sharper fer it than most knives. If the edge catches the nail, it'll catch a wolf, an' if it slides off, it goes back on the wheel an' I curse myself fer lazy." } },
      choices = {
        { text = "Which weapon are you proudest of?", next = "proud" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    proud = {
      lines = { { id = "xproud_default", text = "A wee hand axe I sold a recruit called Brannoc, years back, an' he came back last spring tae show me the notches. He'd carried it through Loch Modan an' the Wetlands, an' it had outlived two shields." } },
      choices = {
        { text = "Would you sell to anyone who has the coin?", next = "anyone" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    anyone = {
      lines = { { id = "xanyone_default", text = "That's a question every smith asks himself sooner or later. A blade's a blade, an' coin's coin, but I've turned away a dwarf or two whose eyes I didnae like. What do ye think?" } },
      choices = {
        { text = "Turn away the ones you don't trust. A smith answers for his steel.", next = "BACK", reply = "Aye, I've always felt so, an' it's lost me a few silver, but I sleep sound. A weapon goes somewhere, after all.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Coin's coin. What they do with it isn't your business.", next = "BACK", reply = "There's plenty o' smiths in Ironforge who'd shake yer hand fer sayin' that. I'm no' one o' them, but I'll no' pretend ye're wrong about the trade.", fx = { align = { honor = -1 } } },
      },
    },
    steel = {
      lines = { { id = "xsteel_default", text = "Nae steel at all, mostly, only stone an' bone an' whatever they've taken off a dead mountaineer. I had an axe brought back tae me once that I'd forged myself, wi' a troll's leather wrapped round the haft." } },
      choices = {
        { text = "That must have been hard to see.", next = "BACK", reply = "It was. I cleaned it, an' I sold it tae the lad's brother, an' I didnae charge him." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    gun = {
      lines = { { id = "xgun_default", text = "No' here, I'm sorry tae say, fer guns are a gunsmith's trade an' I've nae patience fer the fiddly bits. Ye'll find them up in Ironforge, where the gunsmiths stand about the Military Ward arguin' over bore sizes." } },
      choices = { { text = "I'll look there, then.", next = "BACK", reply = "Do. An' buy an axe from me anyway, fer when the beast's too close tae shoot." } },
    },
  },
  topics = {
    frostmane = { { id = "tp_xfrostmane", text = "They fight wi' stone an' stolen steel. I've had my own axes come back tae me off dead trolls." } },
    military_ward = { { id = "tp_xmilitary_ward", text = "The gunsmiths an' the trainers are up in the Military Ward. I'll go once a year an' come home wi' a headache." } },
    background = { { id = "tp_bg", text = "I sell a recruit their first axe, an' wi' luck they come back in a year tae tell me what it killed." } },
    troggs = { { id = "tp_tr", text = "Use a hammer on a trogg. Ye'll only blunt a good edge on that skull." } },
    _none = { { id = "tp_none", text = "Ye've wandered off the edge o' what I know, friend, which is weapons. Ask Grundel if it's armor, an' Adlin if it's anythin' else." } },
  },
}

-- The mortar team and riflemen at the mountaineers' camp east of the Coldridge Pass, with its shooting range.
-- Angus: mortar team, with Shorty.
P:NPC {
  key = "mortar_angus", id = TODO_NPC("Angus"), name = "Angus", gender = "male",
  title = "Dwarven Mortar Team",
  bible = "bibles/missed_dunmorogh.md", role = "soldier", tier = "service",
  communities = { "dunmorogh" }, temper = { "boisterous" }, values = { "comrades", "gunpowder" },
  notices = { "craft" },
  impression = {
    first = "Angus is the half of the mortar team who does the aiming, and he does it by squinting, licking a finger and hoping. He's cheerfully deaf in one ear and talks as if everyone else were too.",
    third = "{name} met Angus of the dwarven mortar team camped east of the Coldridge Pass.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye're back an' no' a scorch on ye again! Ye've a sense for where the shells fall, {class}, an' I like that in a visitor." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Mind where ye stand, {class}, an' dinnae expect me tae shout a warnin' quite as loud as I would for the others." },
    { id = "g_default", text = "Mind where ye stand, {class}! Anythin' past yon dummies is the range, an' the shells cannae tell a friend from a target." },
    { id = "g_back", when = { metBefore = true }, text = "Ye're back, an' no' a scorch on ye. Shorty owes me a pint, then." },
  },
  notice = {
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "Ye've powder under yer fingernails, same as me. An engineer, are ye? Then ye'll appreciate a good loud bang when ye hear one." },
  },
  start = "hello",
  nodes = {
    q4_name = {
      lines = {
        { id = "q4_name_l", text = "Eh? His name? Ye know, I've called him Shorty so long I cannae rightly remember, an' I was at his naming! It's somethin' long an' grand, wi' a 'Thane' in it somewhere, which is why I gave him the short one in the first place." },
      },
      choices = {
        { text = "You really don't remember?", next = "q4_name2" },
        { text = "That's a terrible thing to forget, Angus.", next = "q4_name2" },
      },
    },
    q4_name2 = {
      lines = {
        { id = "q4_name2_l", text = "Oh, I remember fine, I just like watchin' him wait for me tae say it. He'll tell ye it's my revenge for a pie he burned twenty years ago, an' he'd be right, for it was a very good pie before he got at it." },
      },
      choices = {
        { text = "Twenty years over a pie?", next = "BACK", reply = "Eh? Aye, a pie. Ye'd understand if ye'd smelled it." },
        { text = "You two deserve each other.", next = "BACK", reply = "Ye're no' the first tae say it, an' ye're no' the first tae mean it unkindly." },
      },
    },
    q4_rifles = {
      lines = {
        { id = "q4_rifles_l", text = "Middlecamp says a mortar's a hammer for folk who cannae aim, an' Wheeler says it's a rifle for folk who cannae count, an' they're both wrong. Eh? No, I said they're both WRONG, for a rifle hits one trogg an' my mortar hits the six standin' beside him." },
      },
      choices = {
        { text = "Do you ever compete with them?", next = "q4_rifles2" },
        { text = "Six at once is hard to argue with.", next = "BACK", reply = "That's what I keep tellin' the riflemen. We raced once, mortar against rifle, an' the captain made us stop before we ran out o' dummies." },
      },
    },
    q4_rifles2 = {
      lines = {
        { id = "q4_rifles2_l", text = "Once, an' the captain made us stop, for there's nae fair way tae race a mortar against a rifle without somebody losin' a dummy an' a spotter. Klemmy still talks about it, though he only remembers the bit before the bang." },
      },
      choices = {
        { text = "Poor Klemmy.", next = "BACK", reply = "Eh? Poor Klemmy? He's fine! He's always fine. Mostly." },
        { text = "Who won?", next = "BACK", reply = "The mortar, obviously. Ask anyone but the riflemen." },
      },
    },
    w2_ear = {
      lines = {
        { id = "w2_ear_l0", text = "A wager wi' Shorty, that I could stand closer tae the mortar than him when she went off. I won by a full yard, an' I've been sayin' \"eh?\" ever since. Shorty paid up, mind, a whole barrel." },
      },
      choices = {
        { text = "Was it worth it?", next = "w2_ear_worth" },
        { text = "That's the daftest wager I've ever heard.", next = "BACK" },
      },
    },
    w2_ear_worth = {
      lines = {
        { id = "w2_ear_worth_l0", text = "Eh? Oh, aye, worth it. I cannae hear Shorty's complainin' when he's on my left side, an' that's a blessin' that keeps on givin'. I make sure he always loads from that side now." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Angus, o' the mortar team. Shorty loads her an' I lay her on the target, an' between the pair of us we can put a shell on a trogg's hat from the far side o' a hill." },
      },
      again = {
        { id = "h_again", text = "Eh? Say it again, an' louder this time." },
        { id = "h_again2", text = "We're due another volley soon, {class}, so be quick." },
        { id = "h_again_x0", when = { race = "Dwarf" }, text = "Eh? Speak intae the right ear, {g:lad|lass}, the left's been useless since that wager." },
      },
      choices = {
        { text = "A mortar crew should own up when a shell lands wide.", next = "BACK", reply = "Aye, an' I write every one down, even the one that took the roof off the outhouse.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Blame the wind. Nobody can prove where a shell was aimed.", next = "BACK", reply = "Shorty tried that once, an' the captain had the both of us cleanin' shells fer a week.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What are you shooting at out here?", next = "range" },
        { text = "How do you aim that thing?", next = "aim" },
        { text = "Have you ever fired that mortar in a real fight?", next = "fight" },
        { text = "What's the loudest shot you ever fired?", next = "loud" },
        { text = "Couldn't a scope help your aim?", next = "scope", when = { profession = "Engineering" } },
        { text = "How did you lose the hearing in your left ear?", next = "w2_ear" },
        { text = "What's Shorty's real name, then?", next = "q4_name" },
        { text = "What do the riflemen think of your mortar?", next = "q4_rifles" },
        { text = "Keep your powder dry.", next = "END" },
      },
    },
    range = {
      lines = { { id = "r_default", text = "Dummies, fer now, till the troggs or the Frostmane give us somethin' livelier. A mortar crew that doesnae practise is only two dwarves standin' next tae a pipe." } },
      choices = {
        { text = "Your spotter looks a little singed.", next = "klemmy" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    klemmy = {
      lines = { { id = "k_default", text = "Klemmy? Aye, well, he will stand near the dummies, an' a shell lands where it lands. It's only the practice charge, so it knocks him down an' he gets up swearin', which is how we know he's fine." } },
      choices = { { text = "You're aiming at him, aren't you?", next = "BACK", reply = "I would never. Shorty might, but I only aim where Shorty tells me the wind is." } },
    },
    aim = {
      lines = { { id = "a_default", text = "Ye count the paces, ye judge the wind off the snow, an' ye set the tube by the notches Shorty filed in her. After that it's mostly a matter o' faith." } },
      choices = { { text = "Faith and gunpowder. Something else.", next = "BACK" } },
    },
    fight = {
      lines = { { id = "xfight_default", text = "Aye, in the Second War, when the Horde came up through Khaz Modan an' every crew that could lift a tube was sent tae the passes. Shorty an' I were young an' daft, an' we were glad o' it." } },
      choices = {
        { text = "What was it like?", next = "war" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    war = {
      narr = "For once he isn't grinning; he looks off toward the pass.",
      lines = { { id = "xwar_default", text = "Loud, an' cold, an' terrible, an' I'd no' change a day o' it. We shelled orcs off the slopes fer a week while the gates held, an' the Horde never got intae the mountain, an' that's the tale." } },
      choices = {
        { text = "And if the troggs came through the pass now?", next = "now" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    now = {
      lines = { { id = "xnow_default", text = "Then I'd want tae lay a shell on them the moment they showed their ugly heads. The captain says we wait fer his word, mind, an' I've waited fer captains before. What would ye do?" } },
      choices = {
        { text = "Wait for the order. A crew that fires on its own is trouble.", next = "BACK", reply = "Aye, aye, ye sound like the captain himself. He's right, I suppose, though I'll be countin' paces while I wait.", fx = { align = { order = 1 } } },
        { text = "Fire first. The captain can scold you afterward.", next = "BACK", reply = "Ha! Now that's how a mortar crew thinks! I'll no' tell the captain ye said it, an' ye'll no' tell him I agreed.", fx = { align = { order = -1 }, affinity = 1 } },
      },
    },
    loud = {
      lines = { { id = "xloud_default", text = "There was a shell Shorty packed fer a wager at the Harvest Festival in Kharanos one year, an' I'll swear it was twice the powder he admitted tae. It rang the Thunderbrews' vats like bells, an' that's when I lost the hearin' in my left ear." } },
      choices = {
        { text = "Was it worth an ear?", next = "BACK", reply = "Eh? Oh, aye, every bit. We won the wager an' drank on it fer a week." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    scope = {
      lines = { { id = "xscope_default", text = "A scope? Like the gnomes put on their rifles? Nae, a mortar shell goes up an' comes down, an' nae glass ever made can tell ye where the wind is halfway tae the clouds. A wet finger does that." } },
      choices = { { text = "A finger has no calibration.", next = "BACK", reply = "My finger's been calibrated fer forty years, I'll have ye know. Shorty filed the notches tae match it." } },
    },
  },
  topics = {
    second_war = { { id = "tp_xsecond_war", text = "We held the passes when the Horde came intae Khaz Modan. The mountain never fell, an' I'm proud o' my part in it." } },
    frostmane = { { id = "tp_xfrostmane", text = "Trolls scatter quicker than troggs. A mortar's fer things that stand still an' bunch up." } },
    background = { { id = "tp_bg", text = "Shorty an' I have crewed the same mortar fer years. He's the better loader, an' I'm the better lookin'." } },
    troggs = { { id = "tp_tr", text = "They bunch up, troggs do, an' there's nothin' a mortar crew likes better than a target that bunches up." } },
    _none = { { id = "tp_none", text = "Eh? I didnae catch that, an' I doubt I'd know it if I had. Ask one o' the riflemen, their ears still work." } },
  },
}

-- Shorty: mortar team, with Angus.
P:NPC {
  key = "mortar_shorty", id = TODO_NPC("Shorty"), name = "Shorty", gender = "male",
  title = "Dwarven Mortar Team",
  bible = "bibles/missed_dunmorogh.md", role = "soldier", tier = "service",
  communities = { "dunmorogh" }, temper = { "dry", "sly" }, values = { "comrades", "gunpowder" },
  notices = { "race" },
  impression = {
    first = "Shorty is not noticeably shorter than any other dwarf, and he'll tell you the name is Angus's idea of wit. He loads the mortar with the care of a baker and the grin of somebody planning something.",
    third = "{name} met Shorty of the dwarven mortar team camped east of the Coldridge Pass.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye again, an' standin' upwind this time! Ye learn quick, {class}, an' that's a rare thing round this range." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye again. Stand where ye like this time, an' if the smoke finds ye, well, I'll no' lose sleep over it." },
    { id = "g_default", text = "Afternoon, {class}. Dinnae touch the shells, dinnae smoke near the powder, an' we'll get along grand." },
    { id = "g_back", when = { metBefore = true }, text = "Ye again. Stand upwind this time, the smoke got ye proper on yer last visit." },
  },
  notice = {
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "Before ye ask, no, ye cannae improve her. The last gnome who improved a mortar o' mine sent a shell tae Loch Modan." },
  },
  start = "hello",
  nodes = {
    q4_powder = {
      lines = {
        { id = "q4_powder_l", text = "Steelgrill's Depot, by the cartload, an' Loslor Rudge signs for every keg, for he's that careful he'd count the grains if ye let him. I measure every charge again myself, mind, for Loslor's careful an' I'm the one standin' next tae the tube." },
      },
      choices = {
        { text = "Do you trust Loslor's powder?", next = "q4_powder2" },
        { text = "Measuring twice sounds wise, with Angus aiming.", next = "BACK", reply = "Wise an' necessary. I'd trust Loslor's powder wi' my life, an' I do every time I load her; it's Angus I measure twice for." },
      },
    },
    q4_powder2 = {
      lines = {
        { id = "q4_powder2_l", text = "Wi' my life, which is exactly what I'm doin' every time I load her. Loslor's powder is dry, fine an' honest, an' the only time it's ever misbehaved is when somebody put a wee bit extra in for a wager, an' we'll no' say who." },
      },
      choices = {
        { text = "It was you, wasn't it?", next = "BACK", reply = "I'll neither confirm nor deny, but Angus has been sayin' 'eh' ever since." },
        { text = "Dry powder and an honest supplier. Good.", next = "BACK", reply = "The two best friends a gunner has, an' Angus is the third, on a good day." },
      },
    },
    q4_load = {
      lines = {
        { id = "q4_load_l", text = "Ye want tae load her? Ha! Well, ye've a braver heart than most. Tell me first: have ye ever handled black powder, or are ye the sort who lights a fuse an' then looks for the instructions?" },
      },
      choices = {
        { text = "I'm an engineer. I've handled plenty of powder.", next = "q4_load2_g", when = { profession = "Engineering" }, fx = { affinity = 1 } },
        { text = "Never, but I'm willing to learn.", next = "q4_load2" },
        { text = "I'm more the fuse-first sort, honestly.", next = "q4_load2", fx = { affinity = -1 } },
      },
    },
    q4_load2 = {
      lines = {
        { id = "q4_load2_l", text = "Then here's how it goes: powder in, wad on top, shell after, gentle as ye'd lay a babe in a cradle, an' never stand in front o' the tube once the fuse is cut. That's the whole lesson, an' it's taken me thirty years tae learn the last part properly." },
      },
      choices = {
        { text = "I'll leave it to you, I think.", next = "BACK", reply = "Wise. Ye'd be surprised how many folk change their minds after the lesson." },
        { text = "Never stand in front. Understood.", next = "BACK", reply = "Good. That's more than Angus ever learned." },
      },
    },
    q4_load2_g = {
      lines = {
        { id = "q4_load2_en", when = { profession = "Engineering" }, text = "An engineer, grand! Then ye'll know the order: powder, wad, shell, gentle as a babe in a cradle, an' never in front o' the tube once the fuse is cut. Ye'd be surprised how many engineers forget that last part, for they're too busy lookin' at the shell." },
      },
      choices = {
        { text = "I'll leave it to you, I think.", next = "BACK", reply = "Wise. Ye'd be surprised how many folk change their minds after the lesson." },
        { text = "Never stand in front. Understood.", next = "BACK", reply = "Good. That's more than Angus ever learned." },
      },
    },
    w2_else = {
      lines = {
        { id = "w2_else_l0", text = "Bake, I suppose, like my mother. Loadin' a shell's no' so different from fillin' a pie: ye measure careful, ye pack it firm, an' if ye get it wrong, somebody's havin' a bad afternoon." },
      },
      choices = {
        { text = "Do you bake now and then?", next = "w2_else_bake" },
        { text = "A gunner and a baker both.", next = "BACK" },
      },
    },
    w2_else_bake = {
      lines = {
        { id = "w2_else_bake_l0", text = "On my days off, for the camp. Angus eats more than anybody an' complains the crust's too hard, an' then eats another. I put a wee bit o' powder in his once, as a joke. Only a wee bit." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "They call me Shorty, an' that's Angus's doin', for I've a full inch on him. I load the mortar an' he aims her, which means when we miss it's his fault." },
      },
      again = {
        { id = "h_again", text = "Aye? Quick, now, before Angus gets bored an' fires wi'out me." },
        { id = "h_again2", text = "Mind the mortar, it's loaded, an' I'd sooner it went off at troggs than at you." },
        { id = "h_again_x0", when = { race = "Gnome" }, text = "Still no improvements, mind. What else, wee one?" },
      },
      choices = {
        { text = "A fair contest needs the same powder in every charge.", next = "BACK", reply = "Which is why I measure every scoop myself, so Angus cannae say otherwise.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Slip a little extra powder in your own charge. That's how you win.", next = "BACK", reply = "Aye, an' that's how ye lose an arm, which is why I measure every scoop.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What goes into a mortar shell?", next = "shell" },
        { text = "You keep glancing at the spotter.", next = "klemmy" },
        { text = "How have you put up with Angus all these years?", next = "angus" },
        { text = "Has the camp seen trouble from the pass?", next = "pass" },
        { text = "Which clan are you from, Shorty?", next = "clan", when = { race = "Dwarf" } },
        { text = "What would you do if you weren't on the mortar?", next = "w2_else" },
        { text = "Where does your powder come from?", next = "q4_powder" },
        { text = "Could I try loading the mortar?", next = "q4_load" },
        { text = "Carry on, Shorty.", next = "END" },
      },
    },
    shell = {
      lines = { { id = "s_default", text = "Black powder, a fuse cut tae the right length, an' an iron case tae hold the argument together. Cut the fuse short an' it bursts in the air, an' cut it long an' the troggs have time tae throw it back." } },
      choices = {
        { text = "Has a trogg ever thrown one back?", next = "back" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    back = {
      lines = { { id = "b_default", text = "Once, an' I'll give the brute credit, it had a good arm. Angus has been tellin' the tale ever since as though he caught it in his teeth." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    klemmy = {
      lines = { { id = "k_default", text = "Do I? Well, Klemmy's the spotter, an' it's his job tae tell us where the shell landed. I find he reports it much more exactly when it lands near him." } },
      choices = { { text = "That's a hard way to treat a friend.", next = "BACK", reply = "He put snow in my boots last winter, so I'd say we're about even. It's a wee practice charge, an' he bounces." } },
    },
    angus = {
      lines = { { id = "xangus_default", text = "Och, I've a soft heart under all this soot, an' naebody else would have him. He's deaf, he's daft an' he cannae count, but he's never once left me standin' alone in a fight." } },
      choices = {
        { text = "What would you do without the mortar?", next = "without" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    without = {
      lines = { { id = "xwithout_default", text = "Open a powder shop in Kharanos, maybe, an' sell fireworks tae the Thunderbrews fer the festivals. Mind, I'd have tae train some young one tae take my place on the tube first, an' that's the hard part." } },
      choices = {
        { text = "How would you train them?", next = "train" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    train = {
      lines = { { id = "xtrain_default", text = "That's where Angus an' I differ. He says ye give a youngster live shells from the first day, so they learn the fear proper, an' I say ye give them blanks till their hands stop shakin'. What's yer view?" } },
      choices = {
        { text = "Blanks first. Nobody learns anything with their fingers blown off.", next = "BACK", reply = "Thank ye! I'll tell Angus a stranger agreed wi' me, an' he'll pretend he didnae hear.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Live shells. The fear is the lesson.", next = "BACK", reply = "Och, ye've been talkin' tae Angus. It's no' the worst idea, I'll admit, but it's hard on the eyebrows.", fx = { align = { order = -1 } } },
      },
    },
    pass = {
      lines = { { id = "xpass_default", text = "No' yet, an' I'd like tae keep it that way. Klemmy saw a few troggs nosin' about the tunnel mouth last week, but they went back down when they smelled the powder." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    clan = {
      lines = { { id = "xclan_default", text = "Ironforge born, an' my father's folk were miners out o' Gol'Bolar till the troggs came up. They took my name an' turned it tae Shorty, an' I've stopped mindin', mostly." } },
      choices = { { text = "What's your real name, then?", next = "BACK", reply = "If I told ye that, ye'd use it, an' then Angus would hear it. Shorty will do." } },
    },
  },
  topics = {
    gnomeregan = { { id = "tp_xgnomeregan", text = "The gnomes make clever powder, I'll give them that, but they put it in clever places, an' look what came o' that." } },
    second_war = { { id = "tp_xsecond_war", text = "Angus an' I crewed through the Second War. I loaded an' he aimed, same as now." } },
    background = { { id = "tp_bg", text = "I've loaded fer Angus longer than I care tae count, an' I've still got both eyebrows, which says somethin' fer my method." } },
    troggs = { { id = "tp_tr", text = "Troggs are what the mortar was made fer. They're thick-skulled, slow tae scatter, an' there's always more." } },
    _none = { { id = "tp_none", text = "I only know powder an' fuses, friend. Ask Middlecamp, he reads when he thinks naebody's lookin'." } },
  },
}

-- Spotter Klemmy: spots for the mortar team and sometimes catches a practice shell.
P:NPC {
  key = "spotter_klemmy", id = TODO_NPC("Spotter Klemmy"), name = "Spotter Klemmy", gender = "male",
  bible = "bibles/missed_dunmorogh.md", role = "soldier", tier = "service",
  communities = { "dunmorogh" }, temper = { "long-suffering" }, values = { "dutiful", "comrades" },
  notices = { "class" },
  impression = {
    first = "Spotter Klemmy has a spyglass in his hand, soot on his beard and the patient look of a dwarf who knows exactly what his friends think is funny. He flinches a little whenever the mortar coughs.",
    third = "{name} met Spotter Klemmy, who calls the shots for the mortar team east of the Coldridge Pass.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye've come back tae the range again? Ye're my sort o' company, {class}, for ye've never once looked up when I shouted." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye're back. If ye hear the whistle gettin' louder, run, an' maybe run a wee bit further than ye'd like." },
    { id = "g_default", text = "Well met, {class}. If ye hear a whistle gettin' louder, dinnae look up, just run." },
    { id = "g_back", when = { metBefore = true }, text = "Ye've come back tae the range? Ye're braver than ye look, or ye've no' been here durin' a volley." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Ye've a marksman's eyes, {class}. I dinnae suppose ye'd like a job spottin' fer a mortar team? Nae, I thought not." },
  },
  start = "hello",
  nodes = {
    q4_pasture = {
      lines = {
        { id = "q4_pasture_l", text = "Some mornings, aye, when the camp's loud an' the mortar's coughin'. Rams are quiet company, an' they never once aimed a shell at me, though one did try tae eat my hat, which I took as affection." },
      },
      choices = {
        { text = "Why did you leave?", next = "q4_pasture2" },
        { text = "Rams sound like better friends than gunners.", next = "BACK", reply = "Quieter, anyway, an' they've never aimed a shell at me. When I go on leave I go an' sit wi' them, an' it's the best sleep I get all year." },
      },
    },
    q4_pasture2 = {
      lines = {
        { id = "q4_pasture2_l", text = "The mountaineers came recruitin' an' said they needed eyes more than arms, an' I've got eyes. The rams are still up there wi' my cousin, an' when I go on leave, I go an' sit wi' them, an' it's the best sleep I get all year." },
      },
      choices = {
        { text = "That sounds like a good leave.", next = "BACK", reply = "It is. Nae bangs, nae soot, an' nae Angus." },
        { text = "The camp's lucky to have your eyes.", next = "BACK", reply = "Tell Angus that, an' maybe he'll aim a wee bit further from them.", fx = { affinity = 1 } },
      },
    },
    q4_glass = {
      lines = {
        { id = "q4_glass_l", text = "Aye, go on, but mind the lens, for it's gnomish an' I'll never get another. Point it at the ridge there, past the tunnel mouth. What d'ye see?" },
      },
      choices = {
        { text = "Snow. A lot of snow.", next = "q4_glass2" },
        { text = "Something moved by those rocks.", next = "q4_glass2" },
        { text = "A pair of troggs, digging near the tunnel.", next = "q4_glass2", when = { class = "HUNTER" } },
      },
    },
    q4_glass2 = {
      lines = {
        { id = "q4_glass2_l", text = "That's the first lesson, then: snow's never just snow. Watch how it lies, an' a patch that's too smooth is somethin' that's been sittin' still, an' a patch that's been kicked about is somethin' that's moved on. I spotted three troggs that way last week before they knew I was lookin'." },
      },
      choices = {
        { text = "I'll never look at snow the same way.", next = "BACK", reply = "Good. Out here, that's the difference between seein' an' bein' seen." },
        { text = "Here, have your glass back.", next = "BACK", reply = "Thank ye. Careful, careful, that's the lot." },
      },
    },
    w2_post = {
      lines = {
        { id = "w2_post_l0", text = "Every time a shell lands too close, aye. But the truth is, I'm the only one who can see far enough tae spot for them, an' if I left, they'd be firin' blind. They'd hit the camp in a week." },
      },
      choices = {
        { text = "So you stay to keep them safe.", next = "w2_post_stay" },
        { text = "Let them fire blind. They earned it.", next = "BACK" },
      },
    },
    w2_post_stay = {
      narr = "He lowers the glass and scratches at the soot in his beard.",
      lines = {
        { id = "w2_post_stay_l0", text = "I stay because they're my friends, daft as they are. Dinnae tell them I said so, for they'd never stop aimin' at me after." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Spotter Klemmy. I stand where I can see the target an' tell Angus an' Shorty how far off they were, an' some days they're off by exactly the distance tae where I'm standin'." },
      },
      again = {
        { id = "h_again", text = "Aye, what else? Keep an ear out while we talk." },
        { id = "h_again2", text = "One eye on the glass an' one ear on you, an' that's the best I can do." },
        { id = "h_again_x0", when = { class = "HUNTER" }, text = "Ye're back, {class}. Ye've changed yer mind about spottin'? Nae, I thought not." },
      },
      choices = {
        { text = "A spotter should call the shells true, even when the crew missed.", next = "BACK", reply = "Aye, for a spotter who lies is how the crew ends up shellin' their own tents.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Tell the crew they hit. Happy gunners shoot better anyway.", next = "BACK", reply = "Happy gunners shoot better, aye, right up until they shell the captain's tent.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "They hit you on purpose, you know.", next = "purpose" },
        { text = "What does a spotter watch for?", next = "watch" },
        { text = "How did you come by such sharp eyes?", next = "eyes" },
        { text = "What have you seen in the pass lately?", next = "lately" },
        { text = "Is that a gnomish spyglass?", next = "glass", when = { race = "Gnome" } },
        { text = "Have you ever thought of asking for another post?", next = "w2_post" },
        { text = "Do you miss the high pastures and the rams?", next = "q4_pasture" },
        { text = "May I have a look through your glass?", next = "q4_glass" },
        { text = "Keep your head down, Klemmy.", next = "END" },
      },
    },
    purpose = {
      lines = { { id = "p_default", text = "Oh, I know it fine. It's a practice charge, all smoke an' nae iron, an' it does nothin' worse than sit me down in the snow, but I've had tae give up on keepin' my beard clean." } },
      choices = {
        { text = "Doesn't their joking ever wear on you?", next = "why" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "I've stood closer tae the enemy than this wi' those two firin' over my head, an' they've never once dropped a shell short when it mattered. A crew that jokes wi' ye is a crew that'll no' leave ye." } },
      choices = { { text = "That's worth a sooty beard. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    watch = {
      lines = { { id = "wa_default", text = "Where the shell lands, an' which way the smoke leans after, for that tells ye the wind better than any flag. Out here I watch the pass as well, in case the troggs in Coldridge take a notion tae come through it.", fx = { learn = { "troggs" } } } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    eyes = {
      lines = { { id = "xeyes_default", text = "Herdin' rams fer a cousin o' the Amberstills when I was a lad, up in the high pastures where a yeti looks like a snowdrift till it moves. Ye learn tae see the snowdrift that's breathin'." } },
      choices = {
        { text = "What's the farthest you've ever spotted?", next = "farthest" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    farthest = {
      narr = "He wipes soot from the lens of his spyglass with his thumb.",
      lines = { { id = "xfarthest_default", text = "On a clear mornin' from the ridge I've seen the smoke off Gol'Bolar, an' once I watched a pair o' Angus an' Shorty's practice shells land in the wrong county. I reported both." } },
      choices = {
        { text = "Have you ever reported them to the captain?", next = "report" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    report = {
      lines = { { id = "xreport_default", text = "I've thought on it, every time I pick myself up out o' the snow. The rules say a crew doesnae fire near its own spotter, practice charge or no, but I'm no' sure the rules ken those two like I do. What would ye do?" } },
      choices = {
        { text = "Report them. Rules are there for a reason.", next = "BACK", reply = "Aye, ye're likely right, an' some day a practice charge will be a real one by mistake. I'll think on it, though I'll be unpopular.", fx = { align = { order = 1 } } },
        { text = "Keep it among the crew. A good crew settles its own.", next = "BACK", reply = "Now that's sense. An' I've a bucket o' snow waitin' fer Shorty's boots, so we'll settle it the old way.", fx = { align = { order = -1 }, affinity = 1 } },
      },
    },
    lately = {
      lines = { { id = "xlately_default", text = "A handful o' troggs at the tunnel mouth, nosin' about like they'd lost somethin', an' a pair o' Frostmane on the ridge last Tuesday, watchin' us watchin' them. Nobody's crossed yet." } },
      choices = {
        { text = "Do you think they will?", next = "BACK", reply = "Sooner or later somethin' always does. That's why I'm stood here an' no' in Kharanos wi' a pint." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    glass = {
      lines = { { id = "xglass_default", text = "Finest thing I own. A gnome engineer at Kharanos gave it tae me fer carryin' his gear up from the tunnel, an' it sees twice as far as the dwarven one." } },
      choices = { { text = "Don't let Shorty know.", next = "BACK", reply = "Shorty knows, an' he says it's only good because a dwarf's lookin' through it. Typical.", fx = { affinity = 1 } } },
    },
  },
  topics = {
    frostmane = { { id = "tp_xfrostmane", text = "They watch us from the ridge, an' we watch them back. So far it's only been watchin'." } },
    kharanos = { { id = "tp_xkharanos", text = "Kharanos is just up the road. If anythin' comes through the pass, that's where I run tae warn." } },
    background = { { id = "tp_bg", text = "I've the best eyes in the company, so they made me spotter. It was meant as a reward, I'm told." } },
    troggs = { { id = "tp_tr", text = "They're thick in Coldridge, past the tunnel. If they come through, I'll be the first tae see it." } },
    _none = { { id = "tp_none", text = "I couldnae say, I only know what I can see through the glass. Try the lads in Kharanos up the road." } },
  },
}

-- Rifleman Middlecamp: the careful shot; contest with Wheeler at the range.
P:NPC {
  key = "rifleman_middlecamp", id = TODO_NPC("Rifleman Middlecamp"), name = "Rifleman Middlecamp", gender = "male",
  bible = "bibles/missed_dunmorogh.md", role = "soldier", tier = "service",
  communities = { "dunmorogh" }, temper = { "serious", "prickly" }, values = { "skill", "dutiful" },
  notices = { "class" },
  impression = {
    first = "Rifleman Middlecamp cleans his rifle the way other dwarves say their prayers. He takes his shooting seriously, and he takes Rifleman Wheeler's laughing about it more seriously still.",
    third = "{name} met Rifleman Middlecamp at the mountaineers' shooting range east of the Coldridge Pass.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye're back. Ye kept quiet behind the line last time, {class}, an' I've no' forgotten it, for it's the highest praise I give." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye can stand behind the line if ye must, {class}. Keep yer mouth shut, an' keep well clear o' my rifle." },
    { id = "g_default", text = "Keep behind the firin' line, {class}, an' keep yer voice down while a dwarf is takin' aim." },
    { id = "g_back", when = { metBefore = true }, text = "Ye're back. If Wheeler's told ye he won yesterday's shoot, he's a liar wi' a loud laugh." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "That's a shooter's stance ye have. Tell me honest, {class}, do ye squeeze the trigger or pull it? Wheeler pulls, an' it's a disgrace." },
  },
  start = "hello",
  nodes = {
    q4_clean = {
      lines = {
        { id = "q4_clean_l", text = "Maybe I am, in a way. The cold gets intae the lock an' the damp gets intae the barrel, an' a rifle that's been neglected for one night will misfire on the one mornin' it matters, so every evenin' I take her apart an' put her back together, slow." },
      },
      choices = {
        { text = "Every evening? Even when you haven't fired?", next = "q4_clean2" },
        { text = "Wheeler doesn't seem so careful.", next = "BACK", reply = "He isnae. He cleans his once a week an' laughs at me, an' his has misfired twice this winter, which I've mentioned tae him only nine or ten times." },
      },
    },
    q4_clean2 = {
      lines = {
        { id = "q4_clean2_l", text = "Especially then, for a rifle ye havenae fired is one ye've stopped watchin'. Wheeler cleans his once a week an' laughs at me, an' his has misfired twice this winter, which I've mentioned tae him only nine or ten times." },
      },
      choices = {
        { text = "Only nine or ten?", next = "BACK", reply = "Eleven, if ye count the time I wrote it on his helm." },
        { text = "Care is never wasted on a weapon.", next = "BACK", reply = "Aye, that's what my grandmother said, an' she's never misfired in her life." },
      },
    },
    q4_hunt = {
      lines = {
        { id = "q4_hunt_l", text = "Shimmer Ridge for the rams an' the leopards, if ye've a steady hand, an' the slopes round Iceflow Lake for boar. Stay clear o' the Frostmane camps on the ridge, for the trolls hunt the same game an' they dinnae like sharin'." },
      },
      choices = {
        { text = "I'm a hunter. What would you take with you?", next = "q4_hunt2_g", when = { class = "HUNTER" } },
        { text = "Is the leopard worth the risk?", next = "q4_hunt2" },
      },
    },
    q4_hunt2 = {
      lines = {
        { id = "q4_hunt2_l", text = "A snow leopard's hide is worth more than a month's pay, an' it'll take yer arm off for the trouble. Go up early, wi' the sun behind ye, an' take the shot before she knows ye're there, for a leopard ye've only wounded is a leopard that'll find ye." },
      },
      choices = {
        { text = "Clean or not at all. I'll remember.", next = "BACK", reply = "Good. Grandmother would approve." },
        { text = "I'll stick to boar, I think.", next = "BACK", reply = "No shame in that. Boar ribs taste better anyway." },
      },
    },
    q4_hunt2_g = {
      lines = {
        { id = "q4_hunt2_hu", when = { class = "HUNTER" }, text = "Then ye'll know already: go up early wi' the sun behind ye, an' let yer beast keep the trolls' wolves busy while ye take the shot. A snow leopard ye've only wounded is one that'll find ye, so take her clean or no' at all." },
      },
      choices = {
        { text = "Clean or not at all. I'll remember.", next = "BACK", reply = "Good. Grandmother would approve." },
        { text = "I'll stick to boar, I think.", next = "BACK", reply = "No shame in that. Boar ribs taste better anyway." },
      },
    },
    w2_taught = {
      lines = {
        { id = "w2_taught_l0", text = "My grandmother, wi' a rifle older than she was, on the slopes above Kharanos. She'd make me wait a whole minute between breaths before she'd let me squeeze. She said a hurried shot was a wasted ball." },
      },
      choices = {
        { text = "Is she still shooting?", next = "w2_taught_still" },
        { text = "Wheeler would say a slow shot is a missed one.", next = "BACK" },
      },
    },
    w2_taught_still = {
      lines = {
        { id = "w2_taught_still_l0", text = "She's ninety-one an' still takes a hare every week from her doorstep. Wheeler once challenged her tae a shoot, an' she beat him wi' her eyes half shut. He's never spoken of it since." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Rifleman Middlecamp, Ironforge mountaineers. We hold this camp tae watch the Coldridge Pass, an' when the pass is quiet we shoot, because a rifleman who's out o' practice is only a dwarf wi' a heavy stick." },
      },
      again = {
        { id = "h_again", text = "Aye? Be brief, I'm next on the line." },
        { id = "h_again2", text = "Quietly, {class}; Wheeler's on the line." },
        { id = "h_again_x0", when = { class = "HUNTER" }, text = "Back again, shooter? Mind yer breath while ye talk, it's good practice." },
      },
      choices = {
        { text = "A shooting contest should be won with a steady hand, nothing else.", next = "BACK", reply = "That's the only way I've ever won one, an' it's why Wheeler cannae stand losin' tae me.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Jostle the other shooter's elbow. A win is a win.", next = "BACK", reply = "That's how Wheeler wins, an' it's why I keep a guard on my elbow durin' the shoot.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What's this contest with Wheeler?", next = "contest" },
        { text = "What makes a good shot?", next = "shot" },
        { text = "Shorty says you read when nobody's looking.", next = "reading" },
        { text = "What happens if the pass is attacked?", next = "plan" },
        { text = "I squeeze, never pull.", next = "BACK", when = { class = "HUNTER" }, reply = "Then ye're a proper shot, an' I'd stand ye a pint if Wheeler werenae watchin'. Keep it that way.", fx = { affinity = 1 } },
        { text = "Do you build your own rifle?", next = "rifle", when = { profession = "Engineering" } },
        { text = "Who taught you to shoot so carefully?", next = "w2_taught" },
        { text = "You clean that rifle as if you were praying.", next = "q4_clean" },
        { text = "Where's the best hunting near this camp?", next = "q4_hunt" },
        { text = "Good shooting, rifleman.", next = "END" },
      },
    },
    contest = {
      lines = { { id = "c_default", text = "Ten rounds each at the dummies, an' the loser cleans both rifles. He shoots fast an' I shoot true, an' somehow the daft badger hits as often as I do, which I cannae account fer." } },
      choices = {
        { text = "Perhaps he's simply good.", next = "good" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    good = {
      lines = { { id = "good_default", text = "Dinnae say that where he can hear ye, his head barely fits his helm as it is. Aye, he's good, an' I'd want nae other rifle beside mine in a fight, but I'll shave my beard before I tell him so." } },
      choices = { { text = "Your secret's safe. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    shot = {
      lines = { { id = "s_default", text = "Breathin', mostly. Ye let half the breath out, ye hold the rest, an' ye squeeze as though the trigger were made o' eggshell, an' the cold will still take yer shot low if ye forget tae allow fer it." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    reading = {
      lines = { { id = "xreading_default", text = "Shorty has a big mouth fer a dwarf wi' so little in his head. Aye, I read, mostly the Explorers' League journals they print in Ironforge, an' I'll thank ye no' tae tell Wheeler." } },
      choices = {
        { text = "What do the journals say?", next = "league" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    league = {
      lines = { { id = "xleague_default", text = "Accounts o' digs in Uldaman an' the Badlands, o' titan carvings an' old vaults, an' o' what the Brann Bronzebeards o' the world find when they go where nae dwarf's been. I read them by lamplight between watches." } },
      choices = {
        { text = "You'd like to join them.", next = "wish" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    wish = {
      narr = "He looks at his rifle for a long moment before he answers.",
      lines = { { id = "xwish_default", text = "Aye, an' I've never said that out loud before. But I swore my oath tae the mountaineers, an' a dwarf who leaves his post fer a dream isnae worth the beard on his face. Or is he?" } },
      choices = {
        { text = "Your post comes first. The League will still be there.", next = "BACK", reply = "Right enough, though the League keeps callin'. Perhaps when my years are up.", fx = { align = { order = 1 } } },
        { text = "Life's short. Go and dig, if that's your heart.", next = "BACK", reply = "Ye'll have me packin' my bags, ye will. I'll think on it, I promise, but no' till the pass is quiet.", fx = { align = { order = -1 }, affinity = 1 } },
      },
    },
    plan = {
      lines = { { id = "xplan_default", text = "I take the far ones an' Wheeler takes the close ones, the mortar shells the middle, an' Klemmy runs tae Kharanos fer the rest o' the company. It's a simple plan, which is why it'll work." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    rifle = {
      lines = { { id = "xrifle_default", text = "I've rebuilt the lock an' the sights on this one, aye, but the barrel's Ironforge work an' I'd no' touch it. A good barrel's like a good friend, ye dinnae go fiddlin' wi' its insides." } },
      choices = { { text = "Wheeler's rifle looks newer.", next = "BACK", reply = "Newer an' louder, like the dwarf that carries it. Mine's older an' straighter." } },
    },
  },
  topics = {
    explorers_league = { { id = "tp_xexplorers_league", text = "I read their journals between watches. They go where I'd like tae, an' I stay where I'm needed." } },
    uldaman = { { id = "tp_xuldaman", text = "The League's diggin' in the Badlands, at a place called Uldaman. I've read every report they've printed on it." } },
    background = { { id = "tp_bg", text = "I've carried a rifle fer Ironforge since I was old enough tae lift one, an' I've cleaned it every night since." } },
    troggs = { { id = "tp_tr", text = "Aim fer the body on a trogg. The skull's so thick I've seen a ball skip off it." } },
    _none = { { id = "tp_none", text = "That's nae business o' a rifleman's. Ask in Kharanos." } },
  },
}

-- Rifleman Wheeler: the quick, laughing shot.
P:NPC {
  key = "rifleman_wheeler", id = TODO_NPC("Rifleman Wheeler"), name = "Rifleman Wheeler", gender = "male",
  bible = "bibles/missed_dunmorogh.md", role = "soldier", tier = "service",
  communities = { "dunmorogh" }, temper = { "cocky", "merry" }, values = { "skill", "comrades" },
  notices = { "class", "drink" },
  impression = {
    first = "Rifleman Wheeler fires quickly, laughs loudly and flexes after a good shot as if the whole of Dun Morogh were watching. Nothing pleases him more than the look on Middlecamp's face.",
    third = "{name} met Rifleman Wheeler at the mountaineers' shooting range east of the Coldridge Pass.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There ye are again, {class}! Ye always cheer when I hit, an' ye'd no' believe how much that annoys Middlecamp." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ha! Ye're back, are ye? Stand well off, {class}, for I'm no' in the mood tae laugh wi' ye today." },
    { id = "g_default", text = "Ha! Come tae watch the finest shot in Dun Morogh, have ye? Stand there, {class}, ye'll get a grand view o' Middlecamp losin'." },
    { id = "g_back", when = { metBefore = true }, text = "There ye are! I've won twice since ye left, an' Middlecamp's sulkin' behind yon tent." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter! Then ye know there's nae feelin' like a clean hit at a hundred paces. Dinnae tell me yer best shot, I'd only have tae beat it." },
    { id = "n_drunk", cat = "drink", when = { drunk = true },
      text = "Ye've been at the Thunderbrew, {g:lad|lass}, I can smell it from here. Stay off the range, for the dummies have suffered enough." },
  },
  start = "hello",
  nodes = {
    q4_show = {
      lines = {
        { id = "q4_show_l", text = "Showin' off? Me? Ha! Well, aye, for Middlecamp, mostly, for there's nae finer sight in Dun Morogh than his face when I hit the dummy before he's finished breathin' out. An' the ravens, they watch, an' I like tae think they're impressed." },
      },
      choices = {
        { text = "The ravens look unimpressed to me.", next = "BACK", reply = "Ravens are hard tae impress, same as Middlecamp. He just nods when he hits, like it's expected, an' I'd give a month's pay tae see him cheer once." },
        { text = "Does Middlecamp ever show off back?", next = "q4_show2" },
      },
    },
    q4_show2 = {
      lines = {
        { id = "q4_show2_l", text = "Never, an' that's what drives me daft. He just nods when he hits, like it's expected, an' goes back tae cleanin' that rifle like it's his granny. I'd give a month's pay tae see him cheer just once." },
      },
      choices = {
        { text = "Maybe he cheers on the inside.", next = "BACK", reply = "Ha! Maybe. Somewhere very deep, under all that oil." },
        { text = "Beat him by ten and he might.", next = "BACK", reply = "Ten! Now there's a goal. I'll tell him ye said so." },
      },
    },
    q4_recruits = {
      lines = {
        { id = "q4_recruits_l", text = "Every one, blinkin' at the light an' clutchin' whatever Sten Stoutarm gave them, an' I make a wager wi' myself on which ones come back through as Mountaineers. I'm right more often than I'm wrong. Did ye come out o' Coldridge yerself?" },
      },
      choices = {
        { text = "I did, not so long ago.", next = "q4_recruits2", when = { maxLevel = 15 } },
        { text = "Years ago, Wheeler.", next = "q4_recruits2", when = { minLevel = 16 } },
        { text = "No, I came by another road.", next = "q4_recruits2" },
      },
    },
    q4_recruits2 = {
      lines = {
        { id = "q4_recruits2_l", text = "Then I'd have wagered on ye, an' I'd have won, for ye've the look o' somebody who keeps walkin'. The ones who stop at the tunnel mouth an' turn round are the ones I lose my coppers on, an' there's fewer o' them than ye'd think." },
      },
      choices = {
        { text = "Glad I didn't cost you coppers.", next = "BACK", reply = "Ye've earned me a few, if anythin'." },
        { text = "Don't bet on me yet.", next = "BACK", reply = "Too late, friend. I already have." },
      },
    },
    w2_worst = {
      lines = {
        { id = "w2_worst_l0", text = "Ha! Ye'll no' hear that from me. All right, then, one: I shot the hat clean off a visitin' thane in Kharanos, at a parade, aimin' for a pigeon. He kept the hat an' sent me the bill." },
      },
      choices = {
        { text = "Did you hit the pigeon?", next = "w2_worst_pigeon" },
        { text = "A fine story to tell at the inn.", next = "BACK" },
      },
    },
    w2_worst_pigeon = {
      lines = {
        { id = "w2_worst_pigeon_l0", text = "I did, actually, wi' the same ball, which is why I wasnae flogged. The thane said any dwarf who could take a hat an' a pigeon in one shot was wasted on parades, an' sent me up here. So the worst shot o' my life was the best one." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Rifleman Wheeler, an' if ye need somethin' shot, I'm the dwarf fer it. We mind the Coldridge Pass from this camp, an' between watches I take Middlecamp's pride off him ten rounds at a time." },
      },
      again = {
        { id = "h_again", text = "Got a minute before my turn, friend, so let's hear it." },
        { id = "h_again2", text = "Aye, go on! Talk quick, I'm up after Middlecamp an' I mean tae beat him." },
        { id = "h_again_x0", when = { class = "HUNTER" }, text = "Back already? Shot anythin' grand yet, {class}? I'll still have done better." },
      },
      choices = {
        { text = "Win the shoot fair, or the win means nothing.", next = "BACK", reply = "Ha! Spoken like Middlecamp, an' he's no' won a fair one off me yet.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Distract him mid-aim. A clever shot uses every edge.", next = "BACK", reply = "Ha! I'd never do such a thing, {class}, though I'll admit I whistle a fair bit when he's aimin'.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Middlecamp says you pull your shots.", next = "pull" },
        { text = "Is the pass really worth a camp?", next = "pass" },
        { text = "What made you join the mountaineers?", next = "join" },
        { text = "What's the best shot you've ever made?", next = "best" },
        { text = "Care to settle who's the better shot?", next = "challenge", when = { class = "HUNTER" } },
        { text = "Gnomes make better rifles than dwarves.", next = "BACK", when = { race = "Gnome" }, reply = "Better? Lighter, an' louder, an' more likely tae go off in yer hands, aye. I'll take Ironforge steel, thank ye." },
        { text = "What's the worst shot you've ever made?", next = "w2_worst" },
        { text = "Who are you showing off for, out here?", next = "q4_show" },
        { text = "You must see every recruit come out of that tunnel.", next = "q4_recruits" },
        { text = "Shoot straight, Wheeler.", next = "END" },
      },
    },
    pull = {
      lines = { { id = "p_default", text = "He would say that! He takes so long over every shot that the dummy's grown a beard by the time he fires. I see it, I shoot it, an' it falls over, an' I dinnae see what else there is tae the business." } },
      choices = {
        { text = "He's the better shot on a slow target.", next = "slow" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    slow = {
      lines = { { id = "s_default", text = "Aye, he is, an' that's why the captain pairs us. He takes the one that's far off an' standin' still, an' I take the three that are close an' runnin', an' naethin' has got past the pair of us yet." } },
      choices = { { text = "So you do respect him. Something else.", next = "BACK", reply = "Wheesht! Say it quieter, or I'll never hear the end o' it." } },
    },
    pass = {
      lines = { { id = "pa_default", text = "It's the only road out o' Coldridge, an' Coldridge is crawlin' wi' troggs an' Frostmane. If either lot came through that tunnel, the next thing they'd reach is Kharanos, so here we sit.", fx = { learn = { "troggs", "frostmane" } } } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    join = {
      lines = { { id = "xjoin_default", text = "Fer the rifle, like I said, an' fer the chance tae get out o' Kharanos. My father brews fer the Thunderbrews, an' he wanted me in the vats, but I couldnae stand the smell o' mash at dawn." } },
      choices = {
        { text = "Does your father mind?", next = "father" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    father = {
      lines = { { id = "xfather_default", text = "He minded fer a year, an' then I shot the wolf that was takin' his hogs, from the far side o' the yard, an' he's told the tale at every feast since. He still sends me a cask, mind, tae remind me what I'm missin'." } },
      choices = {
        { text = "What would you do about the Frostmane, then?", next = "trolls" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    trolls = {
      lines = { { id = "xtrolls_default", text = "There's lads in the company who'd march intae Coldridge an' clear the trolls out o' every cave tae the last one. There's others who say they were here first an' we should leave them be unless they come at us. Where do ye stand?" } },
      choices = {
        { text = "Leave them be unless they strike first.", next = "BACK", reply = "Aye, maybe. It's no' the answer I'd expect from a fighter, but there's somethin' tae be said fer it.", fx = { align = { light = 1 } } },
        { text = "Clear them out. The valley's safer without them.", next = "BACK", reply = "Ha! I like ye! Give me a rifle an' a hill an' I'll do my share o' clearin'.", fx = { align = { light = -1 }, affinity = 1 } },
      },
    },
    best = {
      lines = { { id = "xbest_default", text = "A leopard on a ledge, three hundred paces, in a crosswind that would've blown Middlecamp's hat off. One shot, an' she came down like a sack o' grain. He wasnae there tae see it, which he says proves it never happened." } },
      choices = {
        { text = "Did it happen?", next = "BACK", reply = "Every word, an' Klemmy saw it. Ask him, he'll tell ye, though he'll sigh first." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    challenge = {
      lines = { { id = "xchallenge_default", text = "Ha! Ye're on, {class}, if only the captain allowed wagers on the range, which he doesnae, since the last time. Tell ye what, ye go an' shoot somethin' grand an' come back an' tell me, an' I'll tell ye I've done better." } },
      choices = { { text = "Deal.", next = "BACK", reply = "That's the spirit! I'll keep a tale ready fer ye.", fx = { affinity = 1 } } },
    },
  },
  topics = {
    kharanos = { { id = "tp_xkharanos", text = "I grew up in Kharanos, smellin' the Thunderbrew mash. I like it better now I only visit." } },
    background = { { id = "tp_bg", text = "I joined the mountaineers fer the rifle, an' I stayed fer the look on Middlecamp's face." } },
    troggs = { { id = "tp_tr", text = "Slow, ugly an' wide. I could hit a trogg wi' my eyes shut, an' I've a mind tae try." } },
    frostmane = { { id = "tp_fm", text = "Trolls are quicker than troggs an' they throw things. I like them better as targets, if I'm honest." } },
    _none = { { id = "tp_none", text = "Ye've got me there, friend. If I cannae shoot it, I've likely no' thought about it." } },
  },
}
