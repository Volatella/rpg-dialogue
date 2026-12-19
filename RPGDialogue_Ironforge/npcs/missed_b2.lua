-- Ironforge folk the first passes missed, part two: the mountaineer at South Gate Outpost, the keeper of the
-- Great Forge, a mage trainer and two hunter trainers, the Craghelm plate, the clothier's sellers, a bag
-- vendor, two odd fish from the Forlorn Cavern, the herbalist and an old apprentice smith.
-- Voices: bibles/missed_b.md
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Myolor Sunderfury: keeper of the Great Forge. Classic: points blacksmiths (200+) to Ironus Coldsteel or Grumnus Steelshaper.
P:NPC {
  key = "if_myolor", id = TODO_NPC("Myolor Sunderfury"), name = "Myolor Sunderfury", gender = "male",
  bible = "bibles/missed_b.md", role = "blacksmith", tier = "quest",
  communities = { "ironforge" }, temper = { "grave", "watchful" }, values = { "craft", "tradition" },
  notices = { "craft", "race" },
  impression = {
    first = "Myolor Sunderfury is the keeper of the Great Forge, and he stands at its rim with the firelight on his face as if he were listening to it. Nothing on the ring seems to happen without his noticing.",
    third = "{name} met Myolor Sunderfury, the keeper of the Great Forge of Ironforge.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye've come back tae the Forge, an' it seems glad o' ye, for it's burnin' bright. Come stand by the rim a while, friend." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye've come back. Mind the edge, an' mind yer manners, for the Forge takes no notice o' ye, an' neither will I." },
    { id = "g_default", text = "Not so close tae the edge, {class}. The Forge has burned since before there was a city round it, an' it's never yet given back anythin' that fell in." },
    { id = "g_smith", when = { profession = "Blacksmithing" }, text = "A smith, an' I can tell by the way ye look at the fire an' no' at me. Come closer, then, an' feel what real heat is." },
    { id = "g_back", when = { metBefore = true }, text = "Ye've come back tae the fire. Most do, sooner or later." },
  },
  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf", ["not"] = { profession = "Blacksmithing" } },
      text = "A dwarf wi' clean hands, standin' at the Great Forge. I'll no' judge ye for it, but yer ancestors might." },
    { id = "n_other", cat = "race", when = { race = { "Human", "NightElf", "Gnome" } },
      text = "Ye're a long way from yer own hearth. Look as long as ye like, for there's nae fire tae match this one in all the Alliance." },
  },
  start = "hello",
  nodes = {
    q4_channels = {
      lines = {
        { id = "q4_channels_l", text = "By night crews, wi' long iron rakes an' faces wrapped in wet cloth, for the slag gathers in the bends while the city sleeps. Ye'll never see them work, an' that's as it should be, for the ring belongs tae the smiths by day an' tae the rakers by night." },
      },
      choices = {
        { text = "That sounds like dangerous work.", next = "q4_channels2" },
        { text = "Who are the rakers?", next = "q4_channels2" },
      },
    },
    q4_channels2 = {
      lines = {
        { id = "q4_channels2_l", text = "Old miners, mostly, who know heat an' stone an' dinnae flinch at either. It's the hardest work under the mountain an' the least thanked, so I thank them myself, every mornin', by name, before the first hammer falls." },
      },
      choices = {
        { text = "That's a fine habit.", next = "BACK", reply = "It's the least the Forge owes them, an' the most I can give." },
        { text = "I'd never have thought of them.", next = "BACK", reply = "Few do. Now ye will, every time ye see the fire run clean." },
      },
    },
    q4_black = {
      lines = {
        { id = "q4_black_l", text = "They have, under Blackrock Mountain, an' I've heard it called the Black Anvil, fed by a fire that answers tae Ragnaros an' no' tae any dwarf. Our fire was found, an' theirs was summoned, an' that's the whole difference between Ironforge an' the Shadowforge in one breath." },
      },
      choices = {
        { text = "Does their steel compare?", next = "q4_black2" },
        { text = "A summoned fire can't be trusted.", next = "q4_black2" },
      },
    },
    q4_black2 = {
      lines = {
        { id = "q4_black2_l", text = "Their steel is good, I'll no' lie, an' some o' it's better than ours, for a fire wi' a will behind it burns hotter. But every blade they make costs them a wee bit more o' themselves, an' ours only costs us coal an' sweat, an' I know which I'd rather pay." },
        { id = "q4_black2_bs", when = { profession = "Blacksmithing" }, text = "Their steel is good, as ye'll know if ye've ever held a Dark Iron blade, an' some o' it's better than ours. But every piece costs them a wee bit more o' themselves, an' ours costs only coal an' sweat, an' I know which a smith should pay." },
      },
      choices = {
        { text = "Coal and sweat, then.", next = "BACK", reply = "Aye. Honest prices for honest work." },
        { text = "Hotter fire, better steel. Tempting.", next = "BACK", reply = "Aye, it tempted Thaurissan too. Look where it got him." },
      },
    },
    w2_out = {
      lines = {
        { id = "w2_out_l0", text = "Once, in my grandfather's time, when the mountain shook an' the deep channels cracked. The fire sank low for three days, an' the whole city held its breath. The smiths worked the channels wi' their bare hands till it rose again." },
      },
      choices = {
        { text = "What would happen if it did go out?", next = "w2_out_what" },
        { text = "The Forge outlasts every keeper.", next = "BACK" },
      },
    },
    w2_out_what = {
      lines = {
        { id = "w2_out_what_l0", text = "Some say the mountain would go cold, an' the city wi' it. Others say it's only a fire. I've stood at its rim sixty years, an' I'll tell ye plain: I dinnae want tae find out which is true." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Myolor Sunderfury, keeper o' the Great Forge. I see that the channels run clear an' the heat holds even, an' I see that those who work the ring are worthy o' it, which is the harder half o' the task." },
      },
      again = {
        { id = "h_again", text = "The fire's patient, an' so am I." },
        { id = "h_again2", text = "Dinnae lean over the rim while ye talk, mind." },
      },
      choices = {
        { text = "What does a keeper of the Forge do?", next = "keeper" },
        { text = "You must hear everything said on this ring.", next = "hear" },
        { text = "Where does the fire come from?", next = "fire" },
        { text = "I want to master my craft.", next = "master", when = { profession = "Blacksmithing" } },
        { text = "Has the Forge ever nearly gone out?", next = "w2_out" },
        { text = "How are the Forge's channels kept clear?", next = "q4_channels" },
        { text = "Do the Dark Irons have a forge to match this one?", next = "q4_black" },
        { text = "I'll leave you to the fire.", next = "END" },
      },
    },
    keeper = {
      lines = { { id = "k_default", text = "I read the fire, the way a brewer reads a mash. When the flow thickens I have the channels cleared, an' when a smith pours careless I have a word wi' him, an' in sixty years nae anvil on this ring has gone cold." } },
      choices = {
        { text = "And who decides who is worthy of the ring?", next = "keeper2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    keeper2 = {
      lines = { { id = "k2_default", text = "The work decides, an' I only say it aloud. Bengus Deepforge teaches any who'll lift a hammer, but a place at the Forge itself is earned wi' a piece ye'd no' be ashamed tae show yer grandfather." } },
      choices = {
        { text = "Has anyone lost their place?", next = "keeper3" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    keeper3 = {
      lines = { { id = "k3_default", text = "Twice in my time, an' both for sellin' flawed steel tae soldiers an' callin' it sound. A bad blade kills the dwarf who trusts it, so I'll forgive a smith almost anythin' but that." } },
      choices = { { text = "That seems just. Something else.", next = "BACK" } },
    },
    hear = {
      lines = { { id = "hr_default", text = "The Forge is the middle o' the mountain, an' every errand in Ironforge crosses it. I hear who's buyin' iron an' who's stopped, an' which senator's servant is carryin' messages tae whom, an' I keep most o' it behind my beard." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    fire = {
      lines = { { id = "f_default", text = "From the heart o' the mountain, where the stone runs like water. Our forefathers found it burnin' when they came down from the north, an' they built Ironforge round it the way ye'd build a house round a hearth." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    master = {
      lines = {
        { id = "m_default", text = "Then ye'll come tae a fork, as every smith does. One road is the armourer's an' the other is the weaponsmith's, an' ye cannae walk both, so think on which ye'd sooner be remembered for." },
      },
      choices = {
        { text = "Who teaches the weaponsmiths?", next = "weapon" },
        { text = "Who teaches the armorers?", next = "armor" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    weapon = {
      lines = { { id = "w_default", text = "Ironus Coldsteel, here on the ring, an' he's as hard as his name. He'll want proof o' yer skill before he says a word, so bring yer best work an' expect him tae find the flaw in it." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    armor = {
      lines = { { id = "a_default", text = "Grumnus Steelshaper, who's forged plate for the King's own guard. He'll set ye a task that seems simple an' isnae, an' if ye finish it he'll call ye an armourer, which from Grumnus is high praise." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "My father kept the Forge before me, an' his father before him. A Sunderfury has stood at this rim since the War of the Three Hammers." } },
    _none = { { id = "tp_none", text = "The fire hasnae told me that. Ask elsewhere, {class}." } },
  },
}

-- Olthran Craghelm: heavy armor merchant, Craghelm's Plate and Chain, Military Ward.
P:NPC {
  key = "if_olthran", id = TODO_NPC("Olthran Craghelm"), name = "Olthran Craghelm", title = "Heavy Armor Merchant", gender = "male",
  bible = "bibles/missed_b.md", role = "vendor", tier = "service",
  communities = { "ironforge" }, temper = { "bluff", "proud" }, values = { "craft", "family" },
  notices = { "class", "kit" },
  impression = {
    first = "Olthran Craghelm sells plate at Craghelm's Plate and Chain, and he wears a breastplate of his own stock behind the counter as a standing advertisement. He thumps it with a fist whenever he wants to make a point.",
    third = "{name} met Olthran Craghelm, who sells plate armor at Craghelm's Plate and Chain in Ironforge.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There ye are! I can see my plate's been stoppin' axes on ye, an' there's no better advertisement for Craghelm's." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll sell ye plate, for an orc's axe doesnae care whose chest it hits. I care a wee bit less than usual, mind." },
    { id = "g_default", text = "Welcome tae Craghelm's! If ye want somethin' between yerself an' an orc's axe, ye've come tae the right counter." },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Show me the dents, then, for I like tae see what my plate's been stoppin'." },
  },
  notice = {
    { id = "n_plate", cat = "kit", when = { class = { "WARRIOR", "PALADIN" } },
      text = "Now here's a proper customer. That's decent steel ye're in, but the gorget's thin, an' a thin gorget is a short career." },
    { id = "n_cloth", cat = "class", when = { class = { "MAGE", "PRIEST", "WARLOCK" } },
      text = "Ye're wearin' a bedsheet tae a war, friend. I cannae help ye, but I'll pray for ye." },
  },
  start = "hello",
  nodes = {
    q4_wire = {
      lines = {
        { id = "q4_wire_l", text = "Did he now! It was good wire, strong an' thick, an' if he wanted it thin as a hair, he should've said so instead o' lettin' me draw it. A plate smith doesnae do dainty, an' I'll no' apologise for it." },
      },
      choices = {
        { text = "So you two argue about everything?", next = "q4_wire2" },
        { text = "He sounded fond of you, really.", next = "BACK", reply = "Did he? Well, he'll no' say it tae my face, an' I'll no' say it tae his. Dolkin's the cleverer one an' I'm the louder, an' a shop needs both." },
      },
    },
    q4_wire2 = {
      lines = {
        { id = "q4_wire2_l", text = "Everythin' but the shop. On the shop we've never once disagreed, which is why our name's still over the door after all these years. Dolkin's the cleverer one, I'll grant ye, an' I'm the louder, an' a shop needs both." },
      },
      choices = {
        { text = "A shop needs both, aye.", next = "BACK", reply = "Both, an' a third, which is somebody tae buy the stock. That's ye, I hope." },
        { text = "I'll tell him you said he's cleverer.", next = "BACK", reply = "Dinnae! He'll never let me forget it." },
      },
    },
    q4_plate = {
      lines = {
        { id = "q4_plate_l", text = "When they're strong enough tae carry it an' wise enough tae know when tae stand still, which is later than they think. They come over from Dolkin's side o' the shop lookin' proud, an' they leave mine walkin' like a ram that's been shod for the first time." },
      },
      choices = {
        { text = "I'm ready for plate, I think.", next = "q4_plate2_g", when = { class = { "PALADIN", "WARRIOR" } } },
        { text = "Is plate really so hard to get used to?", next = "q4_plate2" },
      },
    },
    q4_plate2 = {
      lines = {
        { id = "q4_plate2_l", text = "A week o' sore shoulders, an' then ye forget it's there, an' then one day an axe comes down on ye an' ye remember why ye bought it. Walk the Commons in it for a day before ye fight in it, an' come back tae me if anythin' pinches." },
      },
      choices = {
        { text = "A week of sore shoulders. Fair.", next = "BACK", reply = "Fair, an' cheap, compared tae the alternative." },
        { text = "I'll walk it in first.", next = "BACK", reply = "Good. The recruits who don't are the ones who fall over in the Hall of Arms." },
      },
    },
    q4_plate2_g = {
      lines = {
        { id = "q4_plate2_pl", when = { class = { "PALADIN", "WARRIOR" } }, text = "Then knock on this breastplate an' listen, for that's what ye'll be wearin'. Walk the Commons in it a day before ye fight in it, expect sore shoulders for a week, an' come back tae me if anythin' pinches, {class}." },
      },
      choices = {
        { text = "A week of sore shoulders. Fair.", next = "BACK", reply = "Fair, an' cheap, compared tae the alternative." },
        { text = "I'll walk it in first.", next = "BACK", reply = "Good. The recruits who don't are the ones who fall over in the Hall of Arms." },
      },
    },
    w2_blow = {
      narr = "He thumps the plate on his chest, and there is a faint, straight scar across it.",
      lines = {
        { id = "w2_blow_l0", text = "That's from a drunk Mountaineer wi' an axe who said Craghelm plate was overpriced. He swung, it held, an' he bought two. I've kept the mark tae show doubters." },
      },
      choices = {
        { text = "Did you charge him full price?", next = "w2_blow_price" },
        { text = "Some advertisement.", next = "BACK" },
      },
    },
    w2_blow_price = {
      lines = {
        { id = "w2_blow_price_l0", text = "Double, for the trouble, an' he paid it gladly when he sobered. He's a sergeant now, an' every recruit in his company wears Craghelm. Best customer I ever had came out o' the worst afternoon." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Olthran Craghelm, an' the plate's mine, while Dolkin sees tae the chain. Our name's been over this door since the orcs first came through the Portal, an' there are dwarves alive today because o' what we sold their fathers." },
      },
      again = {
        { id = "h_again", text = "Knock on this breastplate if ye doubt me; it's Craghelm steel all the way through." },
        { id = "h_again2", text = "Aye, go on, an' if ye doubt my plate, I'll let ye try it." },
        { id = "h_again_x0", when = { class = { "WARRIOR", "PALADIN" } }, text = "Back again! Show me the dents, {class}, an' I'll tell ye what they mean." },
      },
      choices = {
        { text = "Plate should be proofed against a real axe before it's sold.", next = "BACK", reply = "Every piece in this shop's taken a swing from my own arm, an' that's how it'll stay.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Proofing is a waste of good steel. Just polish it.", next = "BACK", reply = "Polish never stopped an axe yet, an' I'll no' send a dwarf tae the Wetlands in a shiny coffin.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your plate.", next = "BUSINESS" },
        { text = "What's the test of good plate?", next = "test" },
        { text = "The gnome nearby says plate is for those who can't dodge.", next = "liss" },
        { text = "Your father still comes in?", next = "father" },
        { text = "Who's Dolkin?", next = "dolkin" },
        { text = "What gorget would you recommend?", next = "gorget", when = { class = { "WARRIOR", "PALADIN" } } },
        { text = "Do you make plate for gnomes?", next = "BACK", when = { race = "Gnome" }, reply = "I've made a few pieces, an' they were the hardest work I've ever done. Everything's half the size an' twice as fiddly." },
        { text = "Has your own breastplate ever stopped a blow?", next = "w2_blow" },
        { text = "Dolkin says your wire was only good for fencing.", next = "q4_wire" },
        { text = "When do paladins move from mail to your plate?", next = "q4_plate" },
        { text = "Good day, Olthran.", next = "END" },
      },
    },
    test = {
      lines = { { id = "t_default", text = "Ye hang it on a post an' ye hit it wi' a warhammer, an' if it's still a breastplate afterwards, ye sell it. Dolkin does the hittin', for he enjoys it, an' I do the sellin', for I've the better beard." } },
      choices = {
        { text = "And the ones that fail?", next = "test2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    test2 = {
      lines = { { id = "t2_default", text = "Back tae the smith who made it, wi' the dent facin' up so the whole ring can see. It's a hard thing tae do tae a craftsman, but I'd sooner shame a smith than bury a soldier." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    liss = {
      lines = { { id = "l_default", text = "Lissyphus said that, did she? She's a sharp wee thing an' she's welcome tae her opinion. I'll only say that I've never seen a leather jerkin stop a ballista bolt, an' I've never seen a dwarf dodge one either." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    father = {
      lines = { { id = "xfather_default", text = "Every week, an' he stands in the doorway like he still owns it, which he does, in his heart. He says we're too soft wi' the hammer an' too quick wi' the sale." } },
      choices = {
        { text = "Is he right?", next = "right" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    right = {
      lines = { { id = "xright_default", text = "About the hammer, maybe, for he tested every piece three times an' we test it twice. About the sale, no, for there's more customers now than in his day, an' they cannae all wait a fortnight." } },
      choices = {
        { text = "Should you keep his old methods?", next = "methods" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    methods = {
      narr = "He glances toward the back of the shop, where hammering has stopped.",
      lines = { { id = "xmethods_default", text = "Dolkin wants tae try a gnomish press for the rivets, an' my father would rather die than see it in his shop. I'm caught in between, as always. What would ye do?" } },
      choices = {
        { text = "Keep your father's ways. They've served for generations.", next = "BACK", reply = "Aye, they have, an' my father would shake yer hand. Dolkin would sulk clear through tae midwinter.", fx = { align = { order = 1 } } },
        { text = "Try the new press. Old ways can still improve.", next = "BACK", reply = "Dolkin would buy ye a drink for that. My father would have ye thrown out, mind.", fx = { align = { order = -1 }, affinity = 1 } },
      },
    },
    dolkin = {
      lines = { { id = "xdolkin_default", text = "My brother, an' he does the chain an' the hittin', for he's got the bigger arm. He's a good smith an' a better test, an' he's never once said a breastplate was sound when it wasnae." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    gorget = {
      lines = { { id = "xgorget_default", text = "A thick one, wi' a lip at the top, so a blade that slides off the breastplate doesnae find yer throat. Most folk skimp on the gorget, an' most folk die o' the thing they skimped on." } },
      choices = { { text = "I'll look for a thick one.", next = "BACK", reply = "Ye'll find one on my rack, {class}. An' if ye dinnae, Dolkin will make ye one." } },
    },
  },
  topics = {
    hall_of_arms = { { id = "tp_xhall_of_arms", text = "The trainers in the Hall of Arms send their recruits tae us. We send them back in plate." } },
    military_ward = { { id = "tp_xmilitary_ward", text = "The Military Ward is where the soldiers buy their kit. We've been here longer than most." } },
    background = { { id = "tp_bg", text = "Craghelm by name an' by trade. Dolkin an' I took the shop over from our father, an' he still comes in tae tell us we're doin' it wrong." } },
    _none = { { id = "tp_none", text = "That's beyond me, friend. Ask in the Hall of Arms, for the trainers know the ward's business." } },
  },
}

-- Prynne: gnome in Stoneblade's, Forlorn Cavern.
P:NPC {
  key = "if_prynne", id = TODO_NPC("Prynne"), name = "Prynne", gender = "female",
  bible = "bibles/missed_b.md", role = "citizen", tier = "service",
  communities = { "ironforge", "gnomeregan" }, temper = { "cool", "sly" }, values = { "skill", "privacy" },
  notices = { "class", "stealth" },
  impression = {
    first = "Prynne leans against the wall in Stoneblade's with a throwing knife turning over and over in her fingers. She watches the door with half-closed eyes and gives the impression of having already counted everyone's pockets.",
    third = "{name} met Prynne, a quiet gnome with a throwing knife who keeps to Stoneblade's in the Forlorn Cavern.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Third step again, and this time I'll admit I was hoping it was you. Come in, then; Hjoldir's in a mood, but I'm not." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I heard you on the first step, which tells me you weren't trying to be quiet, and I'm not sure that's a compliment." },
    { id = "g_default", text = "You're standing in my light, and there isn't much of it down here to begin with. Were you after the shopkeeper, or did you just want to look at a gnome?" },
    { id = "g_rogue", when = { class = "ROGUE" }, text = "I didn't hear you until the third step, which is better than most. Come in, then, and keep your hands where I can admire them." },
    { id = "g_back", when = { metBefore = true }, text = "Back already? I'd say I'm surprised, but I saw you coming down the tunnel." },
  },
  notice = {
    { id = "n_stealth", cat = "stealth", when = { class = "ROGUE", maxLevel = 15 },
      text = "Your left boot squeaks, did you know? It's a small thing, and it's exactly the sort of small thing that gets a person caught." },
  },
  start = "hello",
  nodes = {
    q4_step = {
      lines = {
        { id = "q4_step_l", text = "The third stair into the cavern is cracked on the left, and it ticks when anyone heavier than a cat stands on it. I sit where I can hear it, and I count, and by now I can tell a guard's boot from a dwarf's from a gnome's by the tick alone." },
      },
      choices = {
        { text = "And which was mine?", next = "q4_step2" },
        { text = "That's a useful habit.", next = "BACK", reply = "Useful indeed, and yours was careful, but you still put your heel down first. Step on the right side of the stair, toe first, and only I will hear you." },
      },
    },
    q4_step2 = {
      lines = {
        { id = "q4_step2_l", text = "Yours was careful, but you still put your heel down first, which most people do. Step on the right side of the stair, toe first, and nobody in this cavern will know you've arrived, except me, because I'll be watching the right side." },
        { id = "q4_step2_rg", when = { class = "ROGUE" }, text = "Yours was careful, as I'd expect from your trade, but you still put your heel down first. Toe first, right side of the stair, and nobody will know you've arrived except me, because I'll be watching the right side." },
      },
      choices = {
        { text = "Toe first, right side. Thanks.", next = "BACK", reply = "Don't thank me. Just don't tell the guards." },
        { text = "You give away your secrets easily.", next = "BACK", reply = "That one's only half a secret. I keep the other half." },
      },
    },
    q4_binny = {
      lines = {
        { id = "q4_binny_l", text = "She balances them, which is better than making them. Hjoldir forges the blades, and Binny files the tang and moves the weight a hair toward the tip, and the knife turns the same every throw, which is all I've ever wanted from anything." },
      },
      choices = {
        { text = "Do you two talk much?", next = "q4_binny2" },
        { text = "A hair toward the tip makes a difference?", next = "sa_tip" },
      },
    },
    sa_tip = {
      lines = {
        { id = "sa_tip_a", text = "All the difference there is. A knife that's heavy at the hilt wobbles in the air, and one that's heavy at the tip turns over too soon, and Binny can find the right spot with her eyes shut, which I can't." },
      },
      choices = { { text = "I'll take your word for it.", next = "BACK" } },
    },
    q4_binny2 = {
      lines = {
        { id = "q4_binny2_l", text = "She talks, and I listen, and that suits us both. She's never once asked me what I did in Gnomeregan, and I've never once told her that her spring-loaded hilt is a bad idea, so we're even, and we're friends, in our way." },
      },
      choices = {
        { text = "That's a good kind of friendship.", next = "BACK", reply = "It's the only kind I trust." },
        { text = "Is the spring-loaded hilt a bad idea?", next = "BACK", reply = "Only when it goes backwards. Which is one time in twelve." },
      },
    },
    w2_miss = {
      narr = "The knife stops turning for a moment.",
      lines = {
        { id = "w2_miss_l0", text = "Once, when it mattered. In Gnomeregan, on the day it fell, at a trogg that was dragging off someone I knew. I hit the wall beside its head. I've thrown ten thousand knives since, and I don't miss anymore." },
      },
      choices = {
        { text = "Did your friend get away?", next = "w2_miss_friend" },
        { text = "Everyone misses sometimes.", next = "BACK" },
      },
    },
    w2_miss_friend = {
      lines = {
        { id = "w2_miss_friend_l0", text = "No. I practise instead. I'd rather not talk about it further, if it's all the same, and I'll go back to counting spins." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I'm Prynne, and I don't sell anything, so you needn't look for a counter. I come here because the blades are good and nobody in the Forlorn Cavern asks what a gnome wants with so many of them." },
      },
      again = {
        { id = "h_again", text = "Something else? I'm in no hurry, as you can see." },
        { id = "h_again2", text = "I'm only counting the spins." },
        { id = "h_again_x0", when = { class = "ROGUE" }, text = "Ah, there you are. I heard you on the second step this time. You're getting better." },
      },
      choices = {
        { text = "You handle that knife well.", next = "knife" },
        { text = "What does a gnome want with so many blades?", next = "blades" },
        { text = "Could you teach me to throw like that?", next = "teach", when = { class = { "ROGUE", "WARRIOR", "HUNTER" } } },
        { text = "What did you do in Gnomeregan?", next = "past" },
        { text = "What's Stoneblade's like?", next = "shop" },
        { text = "Who runs the rogues in this city?", next = "rogues", when = { class = "ROGUE" } },
        { text = "Did we ever cross paths in Gnomeregan?", next = "BACK", when = { race = "Gnome" }, reply = "If we had, you'd remember, and I wouldn't. That's how I liked it then, and how I like it now." },
        { text = "Have you ever missed a throw?", next = "w2_miss" },
        { text = "How did you hear me on the step?", next = "q4_step" },
        { text = "Does Binny make your knives?", next = "q4_binny" },
        { text = "I'll get out of your light.", next = "END" },
      },
    },
    knife = {
      lines = { { id = "k_default", text = "It's all arithmetic, really, which is why gnomes are good at it. One and a half turns at ten paces, two and a half at fifteen, and you only have to keep your wrist out of the sum." } },
      choices = {
        { text = "And at twenty paces?", next = "knife2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    knife2 = {
      lines = { { id = "k2_default", text = "At twenty paces you ought to have got closer first. I can do it, three times in four, but I wouldn't stake anything I cared about on that fourth throw, and neither should you." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    blades = {
      lines = { { id = "b_default", text = "The same thing a tall person wants, only I need them lighter and I need more of them, since I can't count on getting one back. As for what I throw them at, that would be telling, and I notice you haven't told me anything yet." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK" } },
    },
    teach = {
      lines = { { id = "t_default", text = "I used to, but not any more. Bixi Wobblebonk up at Timberline Arms takes students for thrown weapons, and she has more patience than I have, which you'll want." } },
      choices = { { text = "I'll look for Bixi. Something else.", next = "BACK" } },
    },
    past = {
      lines = { { id = "xpast_default", text = "I've already told you that's nobody's business. But since you're still standing there, I'll say I was good with locks, and the people who paid me weren't always the ones who owned them." } },
      choices = {
        { text = "You won't say more?", next = "pressed" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    pressed = {
      narr = "The knife stops turning for a moment, then starts again.",
      lines = { { id = "xpressed_default", text = "I'll say I never took anything from someone who couldn't spare it, and I never took anything from a friend. That's more of a code than most people in this city keep." } },
      choices = {
        { text = "So you only robbed thieves?", next = "thieves" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    thieves = {
      lines = { { id = "xthieves_default", text = "Mostly. Merchants who cheated their workers, engineers who stole other people's designs. Some say robbing a crook is still robbing, and some say it's fair game. What do you say?" } },
      choices = {
        { text = "Stealing is stealing, whoever the mark.", next = "BACK", reply = "That's a very clean way to see the world. I hope it stays that clean for you.", fx = { align = { honor = 1 } } },
        { text = "A crook who's robbed got what he deserved.", next = "BACK", reply = "Now you're talking sense. Don't say it too loudly in Ironforge, though.", fx = { align = { honor = -1 }, affinity = 1 } },
      },
    },
    shop = {
      lines = { { id = "xshop_default", text = "Good blades, honest prices and a shopkeeper who doesn't ask questions. It's quiet, and the light's bad, which suits me better than the Commons does." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    rogues = {
      lines = { { id = "xrogues_default", text = "The trainers in the Forlorn Cavern, and you'll find them if you're meant to. Hulfdan and the others don't advertise, and neither should you." } },
      choices = { { text = "I'll look for them.", next = "BACK", reply = "Don't look too hard. They'll find you first." } },
    },
  },
  topics = {
    forlorn_cavern = { { id = "tp_xforlorn_cavern", text = "The Forlorn Cavern is where the quiet folk gather. Nobody asks your name, which is the point." } },
    gnomeregan = { { id = "tp_xgnomeregan", text = "I left Gnomeregan the same way everyone did, in a hurry. I didn't leave much behind." } },
    background = { { id = "tp_bg", text = "I'm from Gnomeregan, like everyone my height. What I did there is nobody's business in Ironforge." } },
    _none = { { id = "tp_none", text = "I wouldn't know, and if I did I'd want something for it." } },
  },
}

-- Ransin Donner: dwarf in the Forlorn Cavern who keeps a baby murloc, Murky, at his side.
P:NPC {
  key = "if_ransin", id = TODO_NPC("Ransin Donner"), name = "Ransin Donner", gender = "male",
  bible = "bibles/missed_b.md", role = "citizen", tier = "service",
  communities = { "ironforge" }, temper = { "cheerful", "eccentric" }, values = { "animals", "curiosity" },
  notices = { "class", "pet" },
  impression = {
    first = "Ransin Donner stands by the pool in the Forlorn Cavern with a small blue murloc hopping around his ankles. He seems entirely unbothered by the smell of fish, the gurgling, or the looks he gets from passing dwarves.",
    third = "{name} met Ransin Donner, a dwarf in the Forlorn Cavern who keeps a baby murloc for company.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Murky, look who it is! He's been gurglin' at the door all week, an' now I know who he was waitin' for." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Murky's happy tae see ye, for he's happy tae see anyone. I'm a wee bit more particular than he is." },
    { id = "g_default", text = "Hello there! Don't mind the wee fella, for he only gurgles like that when he's pleased tae see someone." },
    { id = "g_back", when = { metBefore = true }, text = "Look, Murky, it's our friend back again! He's been askin' after ye, in his way." },
  },
  notice = {
    { id = "n_hunter", cat = "pet", when = { class = "HUNTER" },
      text = "Ye've a hunter's eye on him! Before ye ask, no, ye cannae tame him, an' he'd be offended if ye tried." },
    { id = "n_human", cat = "class", when = { race = "Human" },
      text = "Ye're from the coast, are ye? Then ye'll have met his big cousins on some beach, an' I'll thank ye no' tae hold it against him." },
  },
  start = "hello",
  nodes = {
    q4_garel = {
      lines = {
        { id = "q4_garel_l", text = "He came down the stair the week after Murky hatched, havin' heard there was a dwarf wi' a murloc, an' he stood there starin' at us for an hour wi' his mouth open. Then he asked could he come back tomorrow, an' he's come back every day since." },
      },
      choices = {
        { text = "He loves murlocs even more than you, I think.", next = "q4_garel2" },
        { text = "So you're partners now.", next = "q4_garel2" },
      },
    },
    q4_garel2 = {
      lines = {
        { id = "q4_garel2_l", text = "He loves the idea o' them, an' I love this one, an' that's the difference between us. Garel's got a book o' every beast he's ever heard tell of, an' I've got Murky, an' between the two of us we've the oddest corner in Ironforge." },
      },
      choices = {
        { text = "It's a fine corner.", next = "BACK", reply = "Murky agrees. Listen, he's gurglin'." },
        { text = "And the smelliest.", next = "BACK", reply = "Aye, that too. Ye get used tae it, or ye leave." },
      },
    },
    q4_tricks = {
      lines = {
        { id = "q4_tricks_l", text = "Two, an' he chose them himself. He'll fetch a fish if ye throw it in the pool, an' then he'll eat it instead o' bringin' it back, which isnae fetchin' exactly, but he does it with such joy I count it." },
      },
      choices = {
        { text = "And the second trick?", next = "q4_tricks2" },
        { text = "That's not a trick, Ransin.", next = "BACK", reply = "A trick it is if ye count it wi' joy, an' I do. His other one's better, mind: he knows when Gremlock's comin' down the stair wi' sausages a full minute early." },
      },
    },
    q4_tricks2 = {
      lines = {
        { id = "q4_tricks2_l", text = "He knows when Gremlock's comin' down the stair wi' sausages, a full minute before anybody else, an' he starts dancin'. Gremlock pretends he's annoyed, but he's come down that stair more often since Murky learned it." },
      },
      choices = {
        { text = "So Murky's trained Gremlock.", next = "BACK", reply = "Aye, that's about the size of it. Clever wee thing." },
        { text = "He's spoiled, but happy.", next = "BACK", reply = "The best way tae be, for a murloc or a dwarf.", fx = { affinity = 1 } },
      },
    },
    w2_eat = {
      lines = {
        { id = "w2_eat_l0", text = "Fish, mostly, an' anythin' that wriggles. He's taken a likin' tae Gremlock's spiced sausage, which I'm sure isnae good for him. I give him one on his name day, an' he dances." },
      },
      choices = {
        { text = "Murlocs dance?", next = "w2_eat_dance" },
        { text = "You'll spoil him.", next = "BACK" },
      },
    },
    w2_eat_dance = {
      narr = "Murky gurgles hopefully at the word \"sausage\".",
      lines = {
        { id = "w2_eat_dance_l0", text = "This one does. Round an' round, flappin' his wee arms an' singin' that awful song. Garel says it's a war cry. I say it's joy, an' I've known Murky longer." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Ransin Donner, an' this is Murky. I keep small beasts, the odder the better, an' I'll tell ye there's nae odder nor better creature under this mountain than a baby murloc who's taken a likin' tae ye." },
      },
      again = {
        { id = "h_again", text = "Murky's listenin' too, mind, an' he gurgles at the questions he likes." },
        { id = "h_again2", text = "We've all day, him an' me." },
        { id = "h_again_x0", when = { class = "HUNTER" }, text = "Hullo, {class}! Has yer beast asked after Murky?" },
      },
      choices = {
        { text = "How does a dwarf come by a murloc?", next = "murky" },
        { text = "Does he have to live down here?", next = "cavern" },
        { text = "Murlocs have tried to kill me. Often.", next = "kill" },
        { text = "Where did Murky's egg come from?", next = "egg" },
        { text = "What other beasts do you keep?", next = "others" },
        { text = "My pet would like to meet Murky.", next = "pet", when = { class = "HUNTER" } },
        { text = "What does Murky eat?", next = "w2_eat" },
        { text = "How did you and Garel end up by the pool together?", next = "q4_garel" },
        { text = "Have you taught Murky any tricks?", next = "q4_tricks" },
        { text = "Goodbye, Ransin. Goodbye, Murky.", next = "END" },
      },
    },
    murky = {
      lines = { { id = "m_default", text = "He came tae me as an egg, blue as a winter sky, an' I kept it warm by the Forge for a month wi' nae idea what was in it. Then one mornin' there was a crack an' a gurgle, an' I've no' had a quiet breakfast since." } },
      choices = {
        { text = "What does he eat?", next = "murky2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    murky2 = {
      lines = { { id = "m2_default", text = "Fish, an' anythin' he thinks might be fish, which has included my bootlaces. The anglers at the pool here throw him their small ones, an' he does a wee dance for them, so everybody's content." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    cavern = {
      lines = { { id = "c_default", text = "It's the only water in Ironforge, an' he pines without it. That, an' the folk in the upper wards made faces, whereas down here a dwarf can keep a murloc an' still be the most respectable person in the cavern." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    kill = {
      lines = { { id = "k_default", text = "Aye, the grown ones are a menace, I'll no' deny it. But this one's never known a tide pool nor a spear, only a dwarf an' a warm hearth, an' I like tae think it matters how a creature's raised." } },
      choices = { { text = "Maybe it does. Something else.", next = "BACK" } },
    },
    egg = {
      lines = { { id = "xegg_default", text = "A traveller off the tram had it in a basket, an' he said he'd found it on a beach an' couldnae be bothered tae carry it further. I paid him a silver for it, which he thought was a great joke." } },
      choices = {
        { text = "Will Murky grow huge?", next = "grow" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    grow = {
      narr = "Murky gurgles at his feet, and he reaches down to pat its head.",
      lines = { { id = "xgrow_default", text = "I dinnae ken, an' neither does anyone else. He's grown a hand's width since I got him, an' if he keeps on, I'll need a bigger pool an' a stronger door." } },
      choices = {
        { text = "Should wild things be kept as pets at all?", next = "wild" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    wild = {
      lines = { { id = "xwild_default", text = "Some folk at the pool say I should let him go back tae the sea where he belongs, an' others say he's better off wi' me than wi' a spear in his gut. What do ye think?" } },
      choices = {
        { text = "A kind keeper is better than a cruel sea.", next = "BACK", reply = "Aye, that's my view, an' Murky agrees, I'm sure. He's never known anythin' else.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Wild things belong in the wild. Let him go.", next = "BACK", reply = "Maybe ye're right, but he'd no' last a day out there. He doesnae know what a shark is.", fx = { align = { light = -1 } } },
      },
    },
    others = {
      lines = { { id = "xothers_default", text = "A pair o' cave crickets, a lizard that sleeps by the Forge an' a snail I've named after a senator. None o' them are as clever as Murky, but they're all good company." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    pet = {
      lines = { { id = "xpet_default", text = "Oh, aye, bring it here! Murky likes a new friend, so long as it doesnae try tae eat him. He gets nervous round cats, I've noticed." } },
      choices = { { text = "I'll keep my pet calm.", next = "BACK", reply = "Good. They'll get on fine, I'm sure. Murky, say hello!" } },
    },
  },
  topics = {
    forlorn_cavern = { { id = "tp_xforlorn_cavern", text = "The Forlorn Cavern has the only water in the city. Murky likes it, an' the folk down here dinnae mind him." } },
    background = { { id = "tp_bg", text = "I've kept beasts since I was a lad wi' a pocket full o' cave crickets. Murky's the crown o' the collection." } },
    _none = { { id = "tp_none", text = "Couldnae tell ye, an' Murky's only got the one word, so he's nae help either." } },
  },
}

-- Rotgath Stonebeard: apprentice blacksmith at the Great Forge; father of Groum Stonebeard, an apprentice a few years ahead of him.
P:NPC {
  key = "if_rotgath", id = TODO_NPC("Rotgath Stonebeard"), name = "Rotgath Stonebeard", title = "Apprentice Blacksmith", gender = "male",
  bible = "bibles/missed_b.md", role = "blacksmith", tier = "service",
  communities = { "ironforge" }, temper = { "good-natured", "stubborn" }, values = { "family", "craft" },
  notices = { "craft" },
  impression = {
    first = "Rotgath Stonebeard is an apprentice blacksmith with a grey beard, working a small anvil at the Great Forge with enormous care. He is plainly the oldest apprentice on the ring, and just as plainly doesn't mind who knows it.",
    third = "{name} met Rotgath Stonebeard, a grey-bearded apprentice blacksmith at the Great Forge.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye're back! I've been savin' my straightest nail tae show ye, for ye're the only one who doesnae laugh at it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's yerself. Groum says I'm tae be polite, so I'll be polite, but I'll keep my hammer between us." },
    { id = "g_default", text = "Hello, friend! Mind the sparks, for I've no' quite got the knack o' sendin' them all the one way yet." },
    { id = "g_back", when = { metBefore = true }, text = "Ye're back! Come an' look, I've made a nail that's nearly straight." },
  },
  notice = {
    { id = "n_smith", cat = "craft", when = { profession = "Blacksmithing" },
      text = "A smith! Don't look too close at my work, {g:lad|lass}, or at least don't tell my son what ye see." },
  },
  start = "hello",
  nodes = {
    q4_ore = {
      lines = {
        { id = "q4_ore_l", text = "Most days, aye, by the colour o' the bar an' the way it takes the heat. Loch Modan iron's a wee bit redder, an' Dun Morogh's grey an' stubborn, an' now an' then a bar comes through that I'd swear came out o' a seam I worked myself." },
      },
      choices = {
        { text = "Does that feel strange?", next = "q4_ore2" },
        { text = "A miner's eye is useful at the anvil.", next = "BACK", reply = "Useful, an' a wee bit strange. I spent forty years diggin' the ore out an' never saw what it became, an' now I hold the end o' its story in my tongs." },
      },
    },
    q4_ore2 = {
      lines = {
        { id = "q4_ore2_l", text = "Strange an' fine, both. I spent forty years diggin' it out an' never once saw what it became, an' now I hold the end o' its story in my tongs. It makes me hit it a wee bit gentler, which Bengus says is the first good habit I've shown." },
      },
      choices = {
        { text = "That's a good way to see it.", next = "BACK", reply = "Aye. Old miners make sentimental smiths, it turns out." },
        { text = "Gentler might help those nails.", next = "BACK", reply = "Ha! That's what Bengus said, near enough word for word." },
      },
    },
    q4_young = {
      lines = {
        { id = "q4_young_l", text = "They call me Grandda, every one o' them, an' they ask me about the deep seams while we wait for the iron tae heat. I tell them about troggs an' cave-ins an' the tin vein that shone like silver, an' they forget tae laugh at my nails." },
      },
      choices = {
        { text = "So they learn from you too.", next = "BACK", reply = "I learn from them as well. A lad who knows where his iron came from swings his hammer different, so I reckon we trade lessons fairly." },
        { text = "Do you mind being called Grandda?", next = "q4_young2" },
      },
    },
    q4_young2 = {
      lines = {
        { id = "q4_young2_l", text = "I'd mind if they meant it badly, an' they dinnae. A forge needs somebody who's seen a thing or two, an' a lad who knows where his iron came from swings his hammer different, so I reckon we trade lessons fairly." },
      },
      choices = {
        { text = "A fair trade.", next = "BACK", reply = "The fairest on the ring, an' I didnae even have tae haggle." },
        { text = "Keep telling them the stories.", next = "BACK", reply = "Oh, I will. Some o' them are even true.", fx = { affinity = 1 } },
      },
    },
    w2_why = {
      lines = {
        { id = "w2_why_l0", text = "The troggs took my seam at Gol'Bolar, an' I was too old tae start fresh in another quarry. Groum said, \"Come an' work the bellows, Da,\" an' I did, an' one day I picked up his hammer while he wasnae lookin'." },
      },
      choices = {
        { text = "And he let you keep it?", next = "w2_why_keep" },
        { text = "A brave thing to start over so late.", next = "BACK" },
      },
    },
    w2_why_keep = {
      lines = {
        { id = "w2_why_keep_l0", text = "He made me a hammer of my own, the next week, sized for an old miner's grip. It's the first thing he ever made for me, an' I've no' put it down since. A son teachin' his father; it's backward, but it's good." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Rotgath Stonebeard, apprentice blacksmith, an' aye, ye heard me right. My son Groum's an apprentice on this very ring too, a few years ahead o' me, an' I'm learnin' the trade at three times his age, which he finds funnier than I do." },
      },
      again = {
        { id = "h_again", text = "The iron needs tae heat anyway, so ask." },
        { id = "h_again2", text = "I'm glad o' the rest." },
        { id = "h_again_x0", when = { profession = "Blacksmithing" }, text = "Back again? Come an' look at this nail, an' tell me honestly if it's straight." },
      },
      choices = {
        { text = "What made you take up the hammer so late?", next = "late" },
        { text = "What does Groum make of his father the apprentice?", next = "groum" },
        { text = "Tell me about the Gol'Bolar seams.", next = "seams" },
        { text = "What does Bengus Deepforge think of you?", next = "bengus" },
        { text = "Hold the tongs closer to the jaw.", next = "BACK", when = { profession = "Blacksmithing" }, reply = "Like this? Aye, that's better, the iron's no' slippin'. Thank ye, an' dinnae tell Groum ye had tae show me.", fx = { affinity = 1 } },
        { text = "What's the best seam you ever worked?", next = "best", when = { profession = "Mining" } },
        { text = "What made you put down the pick for the hammer?", next = "w2_why" },
        { text = "Can you tell where the ore you're working was dug?", next = "q4_ore" },
        { text = "How do the young apprentices treat you?", next = "q4_young" },
        { text = "Good luck with the nails.", next = "END" },
      },
    },
    late = {
      lines = { { id = "l_default", text = "Minin' was my whole life, an' I dug the ore that other dwarves made intae fine things. When my back said nae more tunnels, I thought I'd like tae see what happens tae the stuff after it leaves the cart." } },
      choices = {
        { text = "And how is it going?", next = "late2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    late2 = {
      lines = { { id = "l2_default", text = "Slowly, an' wi' a good many burnt fingers. Bengus Deepforge says I've a miner's arm, which means I hit everythin' as if it were a rock face, but he's no' sent me home yet, so I keep comin'." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    groum = {
      lines = { { id = "groum_default", text = "He's embarrassed an' proud by turns, the way I was when he was the one makin' crooked nails. He checks my work when he thinks I'm no' lookin', an' I let him, for a father can learn from his son if he's the sense tae keep quiet about it." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    seams = {
      lines = { { id = "xseams_default", text = "Copper an' tin, mostly, an' a bit o' silver if ye followed the right vein. I worked them for forty years, till my knees gave out an' the troggs came up." } },
      choices = {
        { text = "The troggs were there in your day?", next = "troggs" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    troggs = {
      narr = "He sets the hammer down and flexes his fingers.",
      lines = { { id = "xtroggs_default", text = "No' when I started, but they came at the end. We broke intae a cave one mornin' an' they came out o' it like water from a burst pipe. I've never run so fast in my life." } },
      choices = {
        { text = "Should Ironforge retake the quarry?", next = "retake" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    retake = {
      lines = { { id = "xretake_default", text = "The miners say aye, an' they want tae do it themselves wi' picks an' shovels. The Senate says wait for the soldiers, an' the soldiers say they're busy. What do ye say?" } },
      choices = {
        { text = "Wait for the soldiers. Miners shouldn't fight troggs.", next = "BACK", reply = "I've seen what troggs do tae miners. Wait, an' let them come wi' rifles.", fx = { align = { order = 1 } } },
        { text = "Let the miners take it back themselves.", next = "BACK", reply = "Ha! Ye'd have them at the quarry tomorrow, if they had their way. I'd go wi' them, if my knees let me.", fx = { align = { order = -1 }, affinity = 1 } },
      },
    },
    bengus = {
      lines = { { id = "xbengus_default", text = "He says I've a miner's arm, which means I hit everythin' as if it were rock. He's no' wrong, but he's patient wi' me, which is more than I deserve at my age." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    best = {
      lines = { { id = "xbest_default", text = "A vein o' tin so pure it shone like silver, out by the Gol'Bolar's eastern face. We worked it for a season an' it fed half the Great Forge, an' then the troggs came." } },
      choices = { { text = "A fine seam lost.", next = "BACK", reply = "Aye. Some day, maybe, a dwarf will work it again." } },
    },
  },
  topics = {
    troggs = { { id = "tp_xtroggs", text = "They came up through Gol'Bolar at the end o' my minin' days. I've no' forgiven them for it." } },
    great_forge = { { id = "tp_xgreat_forge", text = "I'm learnin' at the Great Forge now, an' it's harder than any mine I worked." } },
    background = { { id = "tp_bg", text = "Forty years in the Gol'Bolar seams an' elsewhere, an' one year at the anvil. I know which was easier on the knees." } },
    _none = { { id = "tp_none", text = "I dinnae ken, friend. Ask my son Groum; he's the clever one in the family." } },
  },
}
