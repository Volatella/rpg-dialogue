-- Stormwind folk with no conversation yet: the battlemasters in the keep's War Room (Elfarran,
-- Lady Hoteshem, Thelman Slatefist) and Mithras Ironhill at the map, Master Sergeant Maclure of
-- the war effort, the holiday sellers in the Trade District (Guchie and Khole Jinglepocket for
-- Winter Veil, Lillian Singh for Midsummer, Emmithue Smails for Children's Week), Squire Rowe at
-- the gate, Marshal Reginald Windsor on the day of the Great Masquerade, Acolyte Porena and the imp
-- Zggi beneath the Slaughtered Lamb, and "Priestess Tyriona", the disguise Tyrion's spybot wears.
local P = RPGDialogueAPI:Pack("rpgd.stormwind")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Elfarran: night elf Sentinel, Warsong Gulch battlemaster in the War Room.
P:NPC {
  key = "sw_elfarran", id = TODO_NPC("Elfarran"), name = "Elfarran", title = "Warsong Gulch Battlemaster", gender = "female",
  role = "soldier", tier = "service",
  communities = { "stormwind" }, temper = { "cold", "watchful" }, values = { "dutiful", "brave" },
  notices = { "watch", "kit" },
  impression = {
    first = "She speaks of the Warsong orcs as a debt still unpaid.",
    third = "{name} met Elfarran of the Silverwing Sentinels, who sends volunteers to Warsong Gulch.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Still standing, I see. Come, stand with us a while." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. The Sentinels have need of fighters, though I would rather Ashenvale were defended by others than you." },
    { id = "g_default", text = "Ishnu-alah, {class}. If you have come to defend Ashenvale, the Silverwing Sentinels have need of you." },
    { id = "g_back", when = { metBefore = true }, text = "Back again? Good; the gulch has not grown any quieter since we last spoke." },
  },
  notice = {
    { id = "n_ne", cat = "watch", when = { race = "NightElf" },
      text = "A daughter or son of Teldrassil, so far from the forest. You know what the orcs are cutting, then, and why we fight." },
    { id = "n_low", cat = "kit", when = { maxLevel = 9 },
      text = "You are too young for the gulch yet, though I honour your will. Come back when you have seen more battles." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I am Elfarran of the Silverwing Sentinels, and I send fighters to Warsong Gulch. The Warsong orcs fell our trees for their war, and we mean to make them pay for every one.", fx = { learn = { "warsong", "sentinels" } } } },
      again = {
        { id = "h_again", text = "Be brief; the Sentinels do not wait." },
        { id = "h_again2", text = "Say it plainly; the Sentinels taught me to listen for what lies under words." },
      },
      choices = {
        { text = "Ashenvale should be defended with honour, face to face.", next = "BACK", reply = "As the Sentinels have always fought, and as Elune would have us fight.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Poison the Warsong's water and spare yourself the fight.", next = "BACK", reply = "The orcs' way, not ours, and it would poison our own forest besides.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What is the fight in Warsong Gulch?", next = "gulch" },
        { text = "Isn't Stormwind a long way from Ashenvale to recruit?", next = "far" },
        { text = "I wish to join the battle.", next = "BUSINESS" },
        { text = "What did the Warsong take from you?", next = "x_loss" },
        { text = "Ishnu-alah, sister. How fares Ashenvale?", next = "x_elf", when = { race = "NightElf" } },
        { text = "I'm a druid. The forest's wounds are mine too.", next = "x_druid", when = { class = "DRUID" } },
        { text = "What sort of fighters answer your call here?", next = "e3_recruits" },
        { text = "How do you find Stormwind, so far from the forest?", next = "q7_city" },
        { text = "You're weighing me, Sentinel.", next = "q7_ask" },
        { text = "Elune guide you.", next = "END" },
      },
    },
    gulch = {
      lines = { { id = "gulch_default", text = "The Warsong clan holds a lumber camp at the gulch, and they strip the forest bare to feed their war. We take their banner and carry it home, and they try to take ours, and every flag returned is a grove spared for another day." } },
      choices = {
        { text = "Why not simply drive them out?", next = "drive" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    drive = {
      lines = { { id = "d_default", text = "We have tried, and each time more of them come down from the Barrens. The kaldorei are few, and so we must fight cleverly rather than with numbers, which is why we welcome humans and dwarves to the line." } },
      choices = {
        { text = "The forest deserves defending with every blade.", next = "BACK", reply = "The forest remembers who stood for it. Ashenvale will remember you.", fx = { align = { order = -1 } } },
        { text = "Trees grow back. Soldiers don't.", next = "BACK", reply = "Yours will be a short life, then, if you think so. These trees saw the War of the Ancients, and they will not grow back in yours.", fx = { align = { order = 1 } } },
      },
    },
    far = {
      lines = { { id = "f_default", text = "The Sentinels cannot hold Ashenvale alone, and Stormwind is where the Alliance gathers its strength. Your king's city has many swords and few reasons to use them, so I give it one." } },
      choices = { { text = "A fair trade of swords. Something else.", next = "BACK" } },
    },
    x_loss = {
      lines = {
        { id = "x_loss_l0", text = "A grove my mother tended for six hundred years, felled in a single season and dragged to their camp for palisades. I was posted at Astranaar when the smoke rose, and I could do nothing but watch it." },
      },
      choices = {
        { text = "Did you know who led them?", next = "x_loss2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    x_loss2 = {
      lines = {
        { id = "x_loss2_l0", text = "The Warsong answer to Grom Hellscream's line, and their outriders in the gulch are fierce and well fed. They say Hellscream himself died slaying a demon lord, and I will not grieve that." },
      },
      choices = {
        { text = "Then why fight on?", next = "x_loss3" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    x_loss3 = {
      lines = {
        { id = "x_loss3_l0", text = "The axes did not die with him. Each tree in the gulch is a promise Elune made to my people, and the Sentinels mean to keep it." },
      },
      choices = {
        { text = "I'll help you keep it. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_elf = {
      lines = {
        { id = "x_elf_l0", text = "It bleeds at the edges and holds at the heart, as it always has. Tell the Sentinels at Silverwing Grove I sent you, and they will find a place for your bow." },
      },
      choices = {
        { text = "Elune-adore. Something else.", next = "BACK" },
      },
    },
    x_druid = {
      lines = {
        { id = "x_druid_l0", text = "You feel what I only see. The Cenarion Circle counsels patience, but patience is a long road when the axes are short." },
      },
      choices = {
        { text = "Balance will return. Something else.", next = "BACK" },
      },
    },
    e3_recruits = {
      lines = {
        { id = "e3_recruits_l0", text = "More humans than I expected, and more dwarves than I can easily explain, for they have no forest of their own to lose. They come for the honour, or the coin, or because a friend went, and Ashenvale does not ask why a blade was lifted on its behalf." },
        { id = "e3_recruits_l1", when = { race = "Dwarf" }, text = "Your people, more than I can easily explain, for you have no forest to lose and you speak of trees as so much timber. Yet you stand at the gulch beside us, and I have stopped asking why a dwarf would bleed for Ashenvale." },
      },
      choices = {
        { text = "Do they understand what they're fighting for?", next = "e3_recruits2" },
        { text = "A blade is a blade, whoever lifts it.", next = "BACK" },
      },
    },
    e3_recruits2 = {
      lines = {
        { id = "e3_recruits2_l0", text = "Not at first, and I do not expect it. I tell each of them to touch the bark of one living tree before the battle, so that they know it is more than a contest of flags, and most of them come back having done it." },
      },
      choices = {
        { text = "That's a fine custom. Something else.", next = "BACK" },
        { text = "I'll remember to touch the bark.", next = "BACK" },
      },
    },
    q7_city = {
      lines = {
        { id = "q7_city_l0", text = "Loud, and built of dead stone, though I will grant that your people build as if they mean to stay. At dusk I walk in the Park, where the druids have coaxed a few oaks to grow, and I count them, and there are fewer than I would like." },
      },
      choices = {
        { text = "Does anyone in the city understand your war?", next = "q7_city2" },
        { text = "A few oaks are better than none.", next = "BACK", reply = "So the druids tell me, and they are patient, which I am learning not to be." },
      },
    },
    q7_city2 = {
      lines = {
        { id = "q7_city2_l0", text = "A human child asked me in the Park whether all kaldorei are tall, and I told her we are tall enough to see over an orc. She laughed, and then she asked whether the orcs were coming here, and I found I could not answer her both kindly and honestly." },
      },
      choices = {
        { text = "Then answer her honestly.", next = "BACK" },
        { text = "Some questions are too heavy for a child. Let me ask another.", next = "BACK" },
      },
    },
    q7_ask = {
      lines = {
        { id = "q7_ask_l0", text = "I am. Tell me, outlander, when you lift a blade for Ashenvale, what will you be fighting for?" },
      },
      choices = {
        { text = "For the trees, and what they mean to your people.", next = "q7_ask2", fx = { trait = { kind = 1 } }, reply = "Spoken by one who has listened, and that is more than most outlanders do." },
        { text = "For the Alliance, and the oaths between us.", next = "q7_ask2", fx = { trait = { stern = 1 } }, reply = "An oath is a fine root to grow from, if it runs deep." },
        { text = "For the glory of the fight.", next = "q7_ask2", fx = { trait = { brave = 1 } }, reply = "Glory fades quicker than a felled trunk rots, but I will take your blade nonetheless." },
        { text = "For home, sister. Only that.", next = "q7_ask2", when = { race = "NightElf" }, reply = "Then we fight for the same thing, and Elune hears us both." },
      },
    },
    q7_ask2 = {
      lines = {
        { id = "q7_ask2_l0", text = "Whatever your reason, the forest will take it. Remember only that the Warsong do not fight for sport; they fight because their war is hungry for timber, and they will not stop until something stops them." },
      },
      choices = {
        { text = "Then something will stop them.", next = "BACK" },
        { text = "I'll remember that. Another question, Sentinel.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I have served the Sentinels longer than your kingdom has had a name. Now I serve them here, among stone." } },
    advice = { { id = "tp_advice_x", text = "Fight beside your companions in the gulch, not ahead of them. The Warsong hunt those who run alone." } },
    _none = { { id = "tp_none", text = "That is not my concern, and I will not pretend it is. Ask one of your own people." } },
  },
}

-- Lady Hoteshem: Stromgarde noblewoman, Arathi Basin battlemaster for the League of Arathor.
P:NPC {
  key = "sw_lady_hoteshem", id = TODO_NPC("Lady Hoteshem"), name = "Lady Hoteshem", title = "Arathi Basin Battlemaster", gender = "female",
  role = "soldier", tier = "service",
  communities = { "stormwind" }, temper = { "proud", "brisk" }, values = { "dutiful", "family" },
  notices = { "watch", "kit" },
  impression = {
    first = "She wants Arathi back, and asks every soldier to help take it.",
    third = "{name} met Lady Hoteshem of the League of Arathor, who sends fighters to Arathi Basin.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You're welcome at our fire any night you like." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Stromgarde salutes you, barely. The League needs every sword, but I'd sooner Stromgarde trusted someone else's." },
    { id = "g_default", text = "Well met, {class}. The League of Arathor needs fighters, and you have the look of one." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, my map's admirer. Have you come to sign on at last, or only to admire it?" },
  },
  notice = {
    { id = "n_warrior", cat = "kit", when = { class = { "WARRIOR", "PALADIN" } },
      text = "Good plate and a steady arm. The basin needs exactly that at its farms and stables." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I am Lady Hoteshem of the League of Arathor, and I gather fighters for Arathi Basin. The Forsaken's Defilers want the basin's farms and mines, and Stromgarde will not give up another field of its homeland.", fx = { learn = { "stromgarde" } } } },
      again = {
        { id = "h_again", text = "Our league is waiting, but I can spare another answer." },
        { id = "h_again2", text = "Hear what you need, and then decide. Arathor has waited long enough." },
      },
      choices = {
        { text = "Arathi Basin must be won fairly, as Stromgarde's honour demands.", next = "BACK", reply = "As my house has always fought, and as it always shall.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Burn the Defilers' farms at night; a raid is a raid.", next = "BACK", reply = "Those farms were ours before the Forsaken took them, and I'll not burn my own people's fields.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What is the League of Arathor?", next = "league" },
        { text = "What's in the basin worth fighting for?", next = "basin" },
        { text = "I'll fight for Arathor.", next = "BUSINESS" },
        { text = "You left Stromgarde behind?", next = "x_why" },
        { text = "I'm a paladin. Arathor's cause is just.", next = "x_pal", when = { class = "PALADIN" } },
        { text = "Humans built Arathor. I'd see it rise again.", next = "x_human", when = { race = "Human" } },
        { text = "Do many Arathi folk live in Stormwind now?", next = "e3_refugees" },
        { text = "How do fighters reach the Basin from here?", next = "q7_road" },
        { text = "Do Syndicate men ever try to join the League?", next = "q7_syn" },
        { text = "Good day, my lady.", next = "END" },
      },
    },
    league = {
      lines = { { id = "l_default", text = "We are what remains of Stromgarde's loyal sons and daughters, along with any Alliance blade willing to stand with us. Arathor was the first kingdom of men, and we mean to hold its land against the dead." } },
      choices = {
        { text = "Stromgarde stood alone when it left the Alliance.", next = "left" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    left = {
      lines = { { id = "le_default", text = "Lord Thoras made his choice, and many of us paid for it. I will not speak ill of my king's house to a stranger, but I will say that Stromgarde has learned what standing alone costs, and the league is our answer." } },
      choices = {
        { text = "A kingdom should keep its oaths, whatever the cost.", next = "BACK", reply = "It should, and the league keeps ours now. Let that be enough.", fx = { align = { honor = 1 } } },
        { text = "A king must look after his own first.", next = "BACK", reply = "So Thoras said. Look where it left his people.", fx = { align = { honor = -1 } } },
      },
    },
    basin = {
      lines = { { id = "b_default", text = "The farm, the stables, the mine, the lumber mill and the blacksmith, every one of them a living for Arathi families once. Whoever holds the most of them feeds an army, and I would rather it be ours." } },
      choices = { { text = "Then I'll help you hold them. Something else.", next = "BACK" } },
    },
    x_why = {
      lines = {
        { id = "x_why_l0", text = "Stromgarde left me first. The Syndicate and the ogres hold half the city, and a noble without a house is only another sword. Here I can raise many swords instead of being one." },
      },
      choices = {
        { text = "Who holds the Basin now?", next = "x_why2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    x_why2 = {
      lines = {
        { id = "x_why2_l0", text = "The Forsaken's Defilers, who poison the soil and work the mines with dead hands. The farm, the stables and the mill were Arathi land, and our people's bread grew there." },
      },
      choices = {
        { text = "And if we take it back?", next = "x_why3" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    x_why3 = {
      lines = {
        { id = "x_why3_l0", text = "Then the League's banner flies over the first stretch of free Arathi soil in years, and Stromgarde's people have somewhere to come home to. That is worth more than any medal Dirgehammer hands out." },
      },
      choices = {
        { text = "Then I'll fight for it. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_pal = {
      lines = {
        { id = "x_pal_l0", text = "The Silver Hand was founded in the shadow of Lordaeron, not so far from our hills. Fight with us, paladin, and the people will see the Light has not forgotten them." },
      },
      choices = {
        { text = "It hasn't. Something else.", next = "BACK" },
      },
    },
    x_human = {
      lines = {
        { id = "x_human_l0", text = "Arathor was the first kingdom of men, as you'll know, and Stromgarde its heir. Every human in this city owes those hills a debt, whether they remember it or not." },
      },
      choices = {
        { text = "I remember. Something else.", next = "BACK" },
      },
    },
    e3_refugees = {
      lines = {
        { id = "e3_refugees_l0", text = "Many more than the census admits, for half of them are too proud to give their names to a clerk. They work the docks and the stonecutting yards, and on a clear night a few of them gather by the harbor and sing the old Arathor songs." },
      },
      choices = {
        { text = "Would they return, if the Basin were won?", next = "e3_refugees2" },
        { text = "Pride and stonecutting go well together.", next = "BACK" },
      },
    },
    e3_refugees2 = {
      lines = {
        { id = "e3_refugees2_l0", text = "The old ones would walk there barefoot tomorrow, and the young ones have never seen the hills and think of them as a song. Win the Basin and you give the old a home and the young a reason to believe the songs were true." },
      },
      choices = {
        { text = "Then I'll fight for the songs. Something else.", next = "BACK" },
        { text = "Some homes can't be won back, my lady.", next = "BACK" },
      },
    },
    q7_road = {
      lines = {
        { id = "q7_road_l0", text = "By ship to Menethil Harbor, then north across the Thandol Span into the Highlands, and on to Refuge Pointe, a hill fort the Alliance holds by stubbornness more than by numbers. From there the Basin is a day's hard march." },
      },
      choices = {
        { text = "Is the Span safe to cross?", next = "q7_road2" },
        { text = "Refuge Pointe sounds a grim welcome.", next = "BACK", reply = "Grim enough, but it is Arathi ground under the mud, and that makes it home to some of us." },
      },
    },
    q7_road2 = {
      lines = {
        { id = "q7_road2_l0", text = "Safe enough by day, if you keep moving. The Dark Iron dwarves at Dun Modr watch it from the Wetlands side, and they have dropped stones on carts that slowed down to admire the view, so do not admire the view." },
      },
      choices = {
        { text = "Keep moving and don't look down. Understood.", next = "BACK" },
        { text = "Dark Irons this far north? I'll ask you something else.", next = "BACK" },
      },
    },
    q7_syn = {
      lines = {
        { id = "q7_syn_l0", text = "Now and then a Syndicate cutthroat comes to our camp swearing he was an honest Alterac farmer pressed into service. Some of them are telling the truth, I think, and I have no way of knowing which." },
      },
      choices = {
        { text = "Take them in. A man can turn from a bad road.", next = "BACK", fx = { align = { light = 1 } }, reply = "My own hope, though it has cost me a purse or two before now." },
        { text = "Turn them away. Alterac's traitors earned their exile.", next = "BACK", fx = { align = { light = -1 } }, reply = "Many in the League would agree, and I do not call them wrong." },
        { text = "How would you even test them?", next = "q7_syn2" },
      },
    },
    q7_syn2 = {
      lines = {
        { id = "q7_syn2_l0", text = "I set them to dig graves for the League's dead, a full week of it with no pay. The ones who came for an easy meal leave by the third day, and the ones who stay, I let carry a spear." },
      },
      choices = {
        { text = "A hard test, and a fair one.", next = "BACK" },
        { text = "Graves first, then spears. I'll remember that.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "My family held land in the Highlands for generations. The orcs took it, then the dead, and now I mean to take it back." } },
    advice = { { id = "tp_advice_x", text = "Hold the stables first. Horses win the Basin, and the Defilers know it." } },
    _none = { { id = "tp_none", text = "That is a matter for others. My mind is on Arathi, and it stays there." } },
  },
}

-- Thelman Slatefist: dwarf of the Stormpike Guard, Alterac Valley battlemaster.
P:NPC {
  key = "sw_thelman_slatefist", id = TODO_NPC("Thelman Slatefist"), name = "Thelman Slatefist", title = "Alterac Valley Battlemaster", gender = "male",
  role = "soldier", tier = "service",
  communities = { "stormwind" }, temper = { "gruff", "jovial" }, values = { "brave", "family" },
  notices = { "kit", "watch" },
  impression = {
    first = "He talks of Alterac's snow like a man who misses it.",
    third = "{name} met Thelman Slatefist of the Stormpike Guard, who sends fighters to Alterac Valley.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye've fought well in the snow, I hear! The Stormpike Guard's glad o' ye, an' this old dwarf more than most." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hah, back for more? The valley needs fighters, but I'd sooner it were someone else." },
    { id = "g_default", text = "Well met, {g:lad|lass}! Ye've the look o' someone who'd like a proper fight in proper snow." },
    { id = "g_back", when = { metBefore = true }, text = "The valley's still there, and so are the Frostwolves, more's the pity." },
  },
  notice = {
    { id = "n_dwarf", cat = "watch", when = { race = "Dwarf" },
      text = "A dwarf! Good. Ye'll not complain about the cold like these soft-handed humans do." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "Thelman Slatefist o' the Stormpike Guard. We dug intae Alterac Valley for what's under it, and the Frostwolf orcs say it's theirs, so I'm here gatherin' fighters tae settle the matter.", fx = { learn = { "alterac" } } } },
      again = {
        { id = "h_again", text = "Aye, what else? Speak up, the War Room echoes." },
        { id = "h_again2", text = "I've nothin' but time an' maps, so ask." },
      },
      choices = {
        { text = "The valley should be won by honest fightin' in the snow.", next = "BACK", reply = "Aye, toe tae toe wi' the Frostwolves, an' nae other way.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Bring the whole mountain down on the Frostwolves' heads.", next = "BACK", reply = "An' bury the mines we came for along wi' them? Nae, {g:lad|lass}, that's daft.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What do the Stormpike want with the valley?", next = "why" },
        { text = "Tell me about the Frostwolves.", next = "frostwolves" },
        { text = "Send me to Alterac.", next = "BUSINESS" },
        { text = "What's it like in Alterac's snow?", next = "x_snow" },
        { text = "Ironforge must be proud of the Stormpike.", next = "x_dwarf", when = { race = "Dwarf" } },
        { text = "Gnomes fight in the valley too, I hear.", next = "x_gnome", when = { race = "Gnome" } },
        { text = "How do the wounded get home from Alterac?", next = "e3_wounded" },
        { text = "How do you get on with the others in this room?", next = "q7_war" },
        { text = "Do the Stormpike fly gryphons in the valley?", next = "q7_wing" },
        { text = "Farewell, Thelman.", next = "END" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Ore and relics, deep in the hills, enough tae make the Stormpike clan rich for a hundred years. Vanndar Stormpike leads us there, and he says the orcs are squattin' on dwarven ground, and I'll not argue wi' him." } },
      choices = {
        { text = "So it's a fight over treasure.", next = "treasure" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    treasure = {
      lines = { { id = "t_default", text = "Treasure, aye, an' pride, an' the right tae dig where yer fathers dug. Call it greed if ye like, but there's dwarves dead in that snow, an' I'll not have them dead for nothin'." } },
      choices = {
        { text = "A clan has the right to dig its own hills.", next = "BACK", reply = "Aye, so it has! Ye'd make a fine Stormpike, so ye would.", fx = { align = { order = 1 } } },
        { text = "The orcs were there first. You're the invaders.", next = "BACK", reply = "Hmph. Say that in the valley an' see which side catches ye first.", fx = { align = { order = -1 } } },
      },
    },
    frostwolves = {
      lines = { { id = "f_default", text = "An orc clan that's lived in that valley since the old Horde threw them out, an' they ride great white wolves. They're tough as stone an' twice as stubborn, an' I respect them, though I'll not say so tae their faces." } },
      choices = { { text = "High praise, coming from a dwarf. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    x_snow = {
      lines = {
        { id = "x_snow_l0", text = "Cold enough tae freeze yer beard tae yer breastplate, an' the wind comes down the passes like a herd o' rams. Ye cannae stand still out there, or the valley takes ye." },
      },
      choices = {
        { text = "And Dun Baldar?", next = "x_snow2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    x_snow2 = {
      lines = {
        { id = "x_snow2_l0", text = "Our fortress at the north end, wi' Vanndar sittin' in it like a bear in a cave. The bridges are the key, an' whoever holds them holds the valley." },
      },
      choices = {
        { text = "And the Frostwolf hold the south?", next = "x_snow3" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_snow3 = {
      lines = {
        { id = "x_snow3_l0", text = "Aye, Frostwolf Keep, wi' Drek'Thar at their head, an old blind shaman who sees more than most wi' eyes. I'll no' pretend he's a fool, for he isnae." },
      },
      choices = {
        { text = "Know your enemy. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_dwarf = {
      lines = {
        { id = "x_dwarf_l0", text = "Proud an' a wee bit jealous, I'd say, for the Stormpike went their own road. Still, blood's blood, an' Ironforge sends ale an' powder." },
      },
      choices = {
        { text = "Good to hear. Something else.", next = "BACK" },
      },
    },
    x_gnome = {
      lines = {
        { id = "x_gnome_l0", text = "Och, they're braver than they look, buildin' contraptions in the snow. Mind ye don't stand too close tae one when it's switched on." },
      },
      choices = {
        { text = "I'll keep my distance. Something else.", next = "BACK" },
      },
    },
    e3_wounded = {
      lines = {
        { id = "e3_wounded_l0", text = "On the backs o' rams, mostly, down the passes tae the Hillsbrad foothills an' then by boat or cart tae Ironforge. It's a long, cold road, an' there's many a Stormpike lad who'd sooner stay an' fight wi' one arm than make it." },
      },
      choices = {
        { text = "Is there no healer at Dun Baldar?", next = "e3_wounded2" },
        { text = "Stubborn to the last, the Stormpike.", next = "BACK" },
      },
    },
    e3_wounded2 = {
      lines = {
        { id = "e3_wounded2_l0", text = "There are, an' good ones, though they cannae mend what the Frostwolf wolves chew. If ye've the Light in yer hands, or the bandages in yer pack, they'll thank ye more at Stonehearth than any captain ever will." },
        { id = "e3_wounded2_l1", when = { class = { "PRIEST", "PALADIN" } }, text = "There are, but never enough, an' ye'd be worth three o' them, carryin' the Light as ye do. Go tae Stonehearth Outpost first an' ask for the surgeon, for he'll put ye tae work before ye've set down yer pack." },
      },
      choices = {
        { text = "I'll go to Stonehearth. Something else.", next = "BACK" },
        { text = "I'll leave the healing to the healers.", next = "BACK" },
      },
    },
    q7_war = {
      lines = {
        { id = "q7_war_l0", text = "We share a fire an' a sort o' contest, tae see who sends the most fighters out each week. The elf wins in summer, the lady wins at harvest, an' I win in the deep o' winter, for nae sane body goes tae Alterac in summer if he can fight in a nice warm gulch." },
      },
      choices = {
        { text = "Who keeps the tally?", next = "q7_war2" },
        { text = "A friendly rivalry, then.", next = "BACK" },
      },
    },
    q7_war2 = {
      lines = {
        { id = "q7_war2_l0", text = "Mithras at his map keeps it, an' he moves a wee flag for each o' us. He's been accused o' favourin' me, bein' a dwarf, so he nudges my flag back a hair every so often tae prove he doesnae, an' I've learned tae count my own." },
      },
      choices = {
        { text = "Count your own. Wise.", next = "BACK" },
        { text = "Mithras sounds scrupulously fair. Something else.", next = "BACK" },
      },
    },
    q7_wing = {
      lines = {
        { id = "q7_wing_l0", text = "Aye, the Wing Commanders, Ichman an' Slidore an' Vipore, an' they're the finest flyers ye'll ever see. The trouble is the orcs keep catchin' them, for a rider who's been shot down lands wherever the wind drops him, an' that's often in a Frostwolf camp." },
      },
      choices = {
        { text = "So they need rescuing?", next = "q7_wing2" },
        { text = "Riders who fall into orc camps sound unlucky.", next = "BACK", reply = "Unlucky, aye, an' stubborn, for not one o' them has ever talked." },
      },
    },
    q7_wing2 = {
      lines = {
        { id = "q7_wing2_l0", text = "Find one held in a Frostwolf camp an' cut him loose, an' he'll fly cover for our lads for the rest o' the fight. The Stormpike remember who brought their riders home, an' so do the gryphons, which is worth more." },
      },
      choices = {
        { text = "I'll cut them loose if I find them.", next = "BACK" },
        { text = "Gryphons with long memories. Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Born in the hills wi' a pick in my hand, an' I'll die wi' one too, if the Frostwolves let me." } },
    _none = { { id = "tp_none", text = "Never heard o' it, an' I'm too old tae start now. Ask somebody wi' fewer maps." } },
  },
}

-- Mithras Ironhill: dwarf studying the great map in the keep's map room beside the battlemasters.
P:NPC {
  key = "sw_mithras_ironhill", id = TODO_NPC("Mithras Ironhill"), name = "Mithras Ironhill", gender = "male",
  role = "soldier", tier = "service",
  communities = { "stormwind" }, temper = { "wry", "patient" }, values = { "practical", "clever" },
  notices = { "travel", "watch" },
  impression = {
    first = "He knows every road on the map and trusts none of them.",
    third = "{name} met Mithras Ironhill, who pores over the great map in Stormwind Keep.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hail, friend. You've fought well, and the company remembers it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Mind yer step, eh? Mind where ye stand, an' dinnae touch the flags." },
    { id = "g_default", text = "Mind the map, {g:lad|lass}, ye're standin' on the Redridge Mountains. Step back an' look at it properly." },
    { id = "g_back", when = { metBefore = true }, text = "Back tae see the map again? It's changed since ye left, it always does." },
  },
  notice = {
    { id = "n_hunter", cat = "travel", when = { class = "HUNTER" },
      text = "A hunter knows land better than any cartographer. Come tell me if I've got the Wetlands wrong again." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "Mithras Ironhill. I keep this map honest for the generals, which means I move the little flags about every time a runner comes in wi' bad news." } },
      again = {
        { id = "h_again", text = "Quick, now; I've a flag tae move in Duskwood." },
        { id = "h_again2", text = "Mind yer elbow, for that's Westfall under it an' I've only just sorted the flags." },
      },
      choices = {
        { text = "A good map shows the truth, even when the news is bad.", next = "BACK", reply = "Aye. I move the flags honestly, even when it pains me.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Move the flags a wee bit to cheer the generals.", next = "BACK", reply = "An' send good soldiers tae die where the map lied? Nae, {g:lad|lass}, never.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What does the map show today?", next = "today" },
        { text = "A dwarf keeping a human kingdom's maps?", next = "dwarf" },
        { text = "What's the worst corner of the map?", next = "x_worst" },
        { text = "I can tell you what I've seen on the roads.", next = "x_report", when = { minLevel = 20 } },
        { text = "A fellow dwarf in the War Room! How came ye here?", next = "x_dw", when = { race = "Dwarf" } },
        { text = "Who gives you the news to move the flags?", next = "e3_flags" },
        { text = "Who drew the map itself?", next = "q7_map" },
        { text = "I could point to where I've been.", next = "q7_pt" },
        { text = "Good day, Mithras.", next = "END" },
      },
    },
    today = {
      lines = { { id = "t_default", text = "Defias red all over Westfall, gnolls in Redridge, the dead in Duskwood an' the Blackrock orcs crawlin' out o' the Burning Steppes. The north's fine, if ye don't count the Plaguelands, an' I've stopped countin' them.", fx = { learn = { "defias", "blackrock" } } } },
      choices = {
        { text = "That's a grim map.", next = "grim" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    grim = {
      lines = { { id = "grim_default", text = "Grimmer every week, an' the generals stare at it for hours an' move the soldiers about like the flags. I tell them what's on it, an' they decide what tae do about it, an' that's the part I'm glad isn't mine." } },
      choices = {
        { text = "Stormwind should send the army to clear it all.", next = "BACK", reply = "With what army? Half of it's still on Lordaeron's bones. Still, I like yer nerve.", fx = { align = { order = 1 } } },
        { text = "The people will have to save themselves.", next = "BACK", reply = "Westfall said as much, an' look how that's gone. Mind, they're not wrong.", fx = { align = { order = -1 } } },
      },
    },
    dwarf = {
      lines = { { id = "d_default", text = "Who better? We've been mappin' tunnels for longer than men have been drawin' roads, an' a road's only a tunnel wi' the roof off. King Magni lent me tae the Alliance years back, an' nobody's asked for me home." } },
      choices = { { text = "Their loss, Stormwind's gain. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    x_worst = {
      lines = {
        { id = "x_worst_l0", text = "Duskwood, I'd say, for the dead walk there an' the generals have no flag for that. I've used a wee skull I carved myself, an' they look at it an' look away." },
      },
      choices = {
        { text = "Who holds Darkshire?", next = "x_worst2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    x_worst2 = {
      lines = {
        { id = "x_worst2_l0", text = "The Night Watch, under Commander Althea Ebonlocke, an' a handful o' farmers wi' torches. Brave folk, but brave doesnae hold a line against the risen." },
      },
      choices = {
        { text = "What do they need most?", next = "x_worst3" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    x_worst3 = {
      lines = {
        { id = "x_worst3_l0", text = "Swords that don't flinch an' priests that don't run. If ye're headed there, take both if ye can, an' mind the Raven Hill road." },
      },
      choices = {
        { text = "I'll mind it. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_report = {
      lines = {
        { id = "x_report_l0", text = "Tell me true, for I've had enough rumour pinned on this map tae choke a mule. A good report saves a flag goin' in the wrong place." },
      },
      choices = {
        { text = "Gnolls are bolder in Redridge, and Defias camps sit along Westfall's coast.", next = "BACK", reply = "Aye, that matches the last courier, an' he was half dead when he said it. I'll move the Redridge flags east an' put two more along the coast. Thank ye, that's a proper report." },
        { text = "Duskwood's road is worse after dark than your map admits.", next = "BACK", reply = "The map cannae show what comes out at night, more's the pity. I'll mark it in red, an' Darkshire can thank ye for it." },
        { text = "The roads are worse than your flags show. Something else.", next = "BACK" },
      },
    },
    x_dw = {
      lines = {
        { id = "x_dw_l0", text = "Same as most, {g:lad|lass}, I came south wi' the army an' stayed for the pay an' the work. The humans cannae read a mountain, but I can, an' they know it." },
      },
      choices = {
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    e3_flags = {
      lines = {
        { id = "e3_flags_l0", text = "Riders frae every front, an' Field Marshal Stonebridge's dispatches frae the north, an' the odd adventurer who stands where ye're standin' an' talks. I trust the riders, I check the dispatches, an' I believe the adventurers about half the time." },
      },
      choices = {
        { text = "Why only half the time?", next = "e3_flags2" },
        { text = "I'd trust the adventurers more.", next = "BACK" },
      },
    },
    e3_flags2 = {
      lines = {
        { id = "e3_flags2_l0", text = "Ha! A body who's just killed a gnoll chieftain tends tae remember him bigger, an' the gnolls tae be more numerous. I had one swear tae me there were three thousand Blackrock in the Redridge hills, an' if that were true, Lakeshire would be a crater." },
      },
      choices = {
        { text = "Fair enough. Something else, Mithras.", next = "BACK" },
        { text = "Fear makes armies of small bands.", next = "BACK" },
      },
    },
    q7_map = {
      lines = {
        { id = "q7_map_l0", text = "Most o' it's my own hand, on calfskin, from surveys I walked meself when I was younger an' lighter. The parts I never walked come frae the Explorers' League in Ironforge, an' I've learned tae check their mountains, for they always draw them a wee bit taller than they are." },
      },
      choices = {
        { text = "Is there any corner you've left blank?", next = "q7_map2" },
        { text = "Dwarves drawing their mountains tall. Fancy that.", next = "BACK" },
      },
    },
    q7_map2 = {
      lines = {
        { id = "q7_map2_l0", text = "Aye, a stretch south o' Stranglethorn that every report contradicts. Booty Bay sends one version, the Explorers send another, an' a goblin once offered tae sell me the true one for fifty gold, which is how I knew it was false." },
      },
      choices = {
        { text = "Leave it blank until someone honest walks it.", next = "BACK" },
        { text = "Fifty gold for a lie. Fair goblin price. Something else.", next = "BACK" },
      },
    },
    q7_pt = {
      lines = {
        { id = "q7_pt_l0", text = "Put yer finger on it, then, an' mind ye don't knock the flags over." },
      },
      choices = {
        { text = "Here, Westfall, by Sentinel Hill.", next = "q7_pt2", fx = { learn = { "people_militia" } }, reply = "Sentinel Hill! Stoutmantle's still holdin', then, an' that's a flag I'm glad tae leave standin'." },
        { text = "Redridge, on the Lakeshire bridge.", next = "q7_pt2", when = { minLevel = 15 }, reply = "Lakeshire, aye, an' I'll wager the orcs were watchin' ye cross." },
        { text = "Duskwood, along the Raven Hill road.", next = "q7_pt2", when = { minLevel = 20 }, reply = "Raven Hill, an' ye came back. That's more than my wee skull can say for most." },
        { text = "Only Elwynn, so far.", next = "q7_pt2", when = { maxLevel = 12 }, reply = "Everybody starts wi' Elwynn, an' it's a good square o' map tae start on." },
      },
    },
    q7_pt2 = {
      lines = {
        { id = "q7_pt2_l0", text = "Every finger tells me somethin' the riders don't, for a rider sees the road an' an adventurer sees what's off it. I'll put a wee pin where ye've stood, an' if the pin's still there next season, I'll know ye were tellin' the truth." },
      },
      choices = {
        { text = "Leave the pin in, Mithras.", next = "BACK" },
        { text = "A pin for every road. One more question.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Ironforge-born, Stormwind-kept. I've drawn more of this kingdom than most of its lords have seen." } },
    _none = { { id = "tp_none", text = "It's no' on my map, so I can't tell ye. Go an' look, then come back an' tell me." } },
  },
}

-- Master Sergeant Maclure: recruiter for the Alliance war effort in the Trade District.
P:NPC {
  key = "sw_master_sergeant_maclure", id = TODO_NPC("Master Sergeant Maclure"), name = "Master Sergeant Maclure", title = "War Effort Recruiter", gender = "female",
  role = "questgiver", tier = "quest",
  communities = { "stormwind" }, temper = { "brisk", "stern" }, values = { "dutiful", "practical" },
  notices = { "kit", "craft" },
  impression = {
    first = "She recruits with a ledger as much as a sword.",
    third = "{name} met Master Sergeant Maclure, who recruits for the Alliance war effort in Stormwind.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's one I'm glad to see! You've answered the call more than once, {class}, and the war effort's stronger for it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Passing through again? The Alliance needs help, but it needs help that sticks, so either stop and listen properly or keep walking." },
    { id = "g_default", text = "You there, {class}! The Alliance needs your help, and I mean that, so stop and listen a moment." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Good, the war effort can use every pair of hands that comes back twice." },
    { id = "g_done", when = { questDone = TODO_QUEST("The Alliance Needs Your Help!") }, text = "There's one who answered the call. Keep it up; the quotas don't fill themselves." },
  },
  notice = {
    { id = "n_craft", cat = "craft", when = { profession = { "Tailoring", "Leatherworking", "Herbalism", "Mining" } },
      text = "You've a trade, I can see that from your hands. Good, because the war effort needs bandages, leather and ore far more than speeches." },
  },
  start = "hello",
  nodes = {
    mc_defias = {
      lines = {
        { id = "mct_default", narr = "Her jaw tightens, and she flips the ledger to a page full of crossed-out lines.", text = "Three times this season, twice on the Westfall road and once at the bridge out of Elwynn. Three wagons of linen and copper gone, and the drivers left tied to a fence post with red bandanas stuffed in their mouths. The Brotherhood knows exactly what the war effort carries, which tells me somebody in this city is talking." },
      },
      choices = {
        { text = "Who do you think is talking?", next = "mc_de_leak" },
        { text = "The Defias steal linen? Whatever for?", next = "mc_de_linen" },
        { text = "Hang the thieves. A war effort can't tolerate looters.", next = "mc_de_hang", fx = { align = { order = 1 } } },
        { text = "Pay the stonemasons what they're owed, and the thefts stop.", next = "mc_de_masons", fx = { align = { order = -1 } } },
        { text = "Let's talk about something else, Sergeant.", next = "BACK" },
      },
    },
    mc_de_leak = {
      lines = { { id = "mcdeleak_default", text = "Someone with access to the manifests, which is a short list of clerks and a long list of people who drink with them. I've started writing the wagon routes in a cipher my old drill sergeant taught me, and so far nobody's cracked it but me." } },
      choices = {
        { text = "Clever. Your drill sergeant taught you well.", next = "BACK", reply = "She taught me to trust nobody with a quill. It's served me better than my sword.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    mc_de_linen = {
      lines = { { id = "mcdelinen_default", text = "For the same reason everyone wants it: bandages. The Defias up in the Westfall hills bleed like anyone else, and they've no medics but the ones they kidnap. I'd almost feel sorry for them, if it weren't my linen." } },
      choices = {
        { text = "So you almost feel sorry for them?", next = "BACK", reply = "Almost, soldier. Then I remember the quota, and the feeling passes." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    mc_de_hang = {
      lines = { { id = "mcdehang_default", text = "The Westfall magistrates would agree with you, if there were any left who weren't too frightened to sit. I'd settle for catching them first, because a hanged thief doesn't give me back my linen." } },
      choices = {
        { text = "Catch them first, then hang them.", next = "BACK", reply = "In that order, aye. You'd make a decent provost, soldier." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mc_de_masons = {
      lines = { { id = "mcdemasons_default", text = "Careful, soldier, that's a dangerous thing to say in the Trade District. But I'll not pretend you're wrong. The House of Nobles cheated those men after they rebuilt this city, and now we're all paying the bill, one wagon at a time." } },
      choices = {
        { text = "Someone should say it louder.", next = "BACK", reply = "Someone did. His name was VanCleef, and look where that got us all.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d6_push = {
      lines = { { id = "d6_push_a", text = "South, soldier, past Tanaris and into Silithus, where the Cenarion Circle says something is stirring under the sand. I'm not told more than that, and I don't need to be, because an army that's fed and armed can march anywhere it's sent." } },
      choices = {
        { text = "What's stirring in Silithus?", next = "d6_push2" },
        { text = "Marching blind into a desert is bad soldiering.", next = "BACK", reply = "I'm a quartermaster, not a general. I feed them and arm them, and the generals do the worrying." },
        { text = "Back to the matter at hand.", next = "BACK" },
      },
    },
    d6_push2 = {
      lines = { { id = "d6_push2_a", text = "Insects the size of horses, the reports say, and a great wall the night elves sealed long ago that isn't as sealed as it was. The high command calls it a threat to all of Kalimdor, and when Ironforge and Stormwind agree on a threat, I take it seriously." } },
      choices = {
        { text = "Then I'd better start hauling crates.", next = "BACK", fx = { learn = { "cenarion_circle" } } },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    d6_tally = {
      lines = { { id = "d6_tally_a", text = "The dwarves are ahead on metal, as you'd expect, and we're ahead on linen, and nobody's ahead on enough. The Horde's collecting in Orgrimmar too, I'm told, and I'll not have it said that orcs fed their army better than Stormwind did." } },
      choices = {
        { text = "I mine. How much ore do you need?", next = "d6_tally2_g", when = { profession = "Mining" } },
        { text = "A race against the Horde, then.", next = "d6_tally2" },
        { text = "Let me take this another way, Sergeant.", next = "BACK" },
      },
    },
    d6_tally2 = {
      lines = {
        { id = "d6_tally2_a", text = "A race we'll win, if every adventurer who passes this gate brings me one stack of something useful. Count it in crates and not in glory, soldier, because nobody remembers the glory of a man who starved on the march." },
      },
      choices = {
        { text = "You'll have my stack, Sergeant.", next = "BACK", fx = { affinity = 1 } },
        { text = "Understood. Anything else?", next = "BACK" },
      },
    },
    d6_tally2_g = {
      lines = {
        { id = "d6_tally2_mine", when = { profession = "Mining" }, text = "More than you've got, and that's not a complaint. Copper and iron are what the collectors want most, bar after bar, so take what you dig to Ironforge and tell them Maclure sent you." },
      },
      choices = {
        { text = "You'll have my stack, Sergeant.", next = "BACK", fx = { affinity = 1 } },
        { text = "Understood. Anything else?", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "Master Sergeant Maclure, war effort recruitment. The Alliance is gathering supplies for a great push, and every citizen who can carry a crate is asked to help." } },
      again = {
        { id = "h_again", text = "I've a line forming behind you, soldier." },
        { id = "h_again2", text = "Get your answers, then get to work." },
      },
      choices = {
        { text = "Do the Defias trouble the war effort's wagons?", next = "mc_defias" },
        { text = "What does the war effort need?", next = "need" },
        { text = "Maclure? Any kin to the Elwynn Maclures?", next = "kin" },
        { text = "Why should I give up my goods?", next = "why" },
        { text = "I'd rather fight than haul crates, Sergeant.", next = "fight", when = { class = { "WARRIOR", "PALADIN" } } },
        { text = "Ironforge collects and Stormwind recruits? Odd arrangement.", next = "ironforge", when = { race = "Dwarf" } },
        { text = "Where is this great push headed?", next = "d6_push" },
        { text = "How is the collecting going?", next = "d6_tally" },
        { text = "What happens if the quotas aren't met?", next = "e3_quota" },
        { text = "I'll think about it.", next = "END" },
      },
    },
    need = {
      lines = { { id = "n_default", text = "Copper and iron, linen and silk, leather, herbs and food, by the wagonload. The collectors in Ironforge keep the tallies, and you'll see the piles grow as each kingdom does its share." } },
      choices = {
        { text = "Where do I bring it?", next = "where" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    where = {
      lines = { { id = "w_default", text = "Ironforge, to the collectors by the military ward, and they'll count every bar and bolt. Tell them Maclure sent you, so I get the credit in my report." } },
      choices = {
        { text = "Then I'll go. The Alliance comes first.", next = "BACK", reply = "Good {class}. You'd have made a fine sergeant.", fx = { align = { order = 1 } } },
        { text = "I'll give what I can spare, no more.", next = "BACK", reply = "Spare, then, but spare generously. Wars run on what people can spare.", fx = { align = { order = -1 } } },
      },
    },
    kin = {
      lines = { { id = "k_default", text = "Distant, and I'll thank you not to bring up the Stonefields, because I've heard that feud argued at every wedding since I was four. I left the farm for the army, and it was the quietest choice I ever made." } },
      choices = {
        { text = "What started the feud with the Stonefields?", next = "feud" },
        { text = "Quieter than a Maclure supper? Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    why = {
      lines = { { id = "y_default", text = "Soldiers who go hungry don't come home, and the ones who do come home will remember who fed them. That's the whole of my sermon, and I don't preach it twice." } },
      choices = { { text = "A short sermon, and a fair one. Something else.", next = "BACK" } },
    },
    feud = {
      lines = { { id = "fe_default", text = "Depends which side you ask, and both sides will talk your ear off. Ma Stonefield says it was a stolen pig, my uncle says it was a broken promise, and I say it was two families with too much time between harvests." } },
      choices = {
        { text = "Someone ought to make them shake hands.", next = "BACK", reply = "Someone's tried, and they ended up with pie on their tunic. Good luck to you.", fx = { align = { order = 1 } } },
        { text = "Let them squabble. It's their business.", next = "BACK", reply = "I tell myself that every Harvest Festival, and it nearly works.", fx = { align = { order = -1 } } },
      },
    },
    fight = {
      narr = "She looks you up and down the way she'd count a wagonload.",
      lines = { { id = "fi_default", text = "So would every recruit who walks through that gate, and every one of them learns that a sword without supper behind it is just a heavy stick. Haul the crates now, and you'll have your fight when the push comes, I promise you that much." } },
      choices = { { text = "Crates first, then. Something else.", next = "BACK" } },
    },
    ironforge = {
      lines = { { id = "ir_default", text = "Odd, maybe, but your king has the vaults and the forges, and we have the people with empty hands. Magni counts the bars and I count the volunteers, and between us we'll fill the wagons." } },
      choices = { { text = "Fair division of labour. Something else.", next = "BACK" } },
    },
    e3_quota = {
      lines = {
        { id = "e3_quota_l0", text = "Then the push waits, and every week it waits, the thing we're pushing against grows a little stronger. I've a letter from the collectors in Ironforge every fortnight telling me which pile is short, and right now it's linen, and it's always linen." },
      },
      choices = {
        { text = "Is it always linen you're short of?", next = "e3_quota2" },
        { text = "Then I'd better bring linen.", next = "BACK" },
      },
    },
    e3_quota2 = {
      lines = {
        { id = "e3_quota2_l0", text = "Bandages, that's where it all goes! Every adventurer in the Alliance cuts it up before it reaches me, and I can hardly fault them for it. If the tailors' guild sent me their offcuts I'd make my quota in a month, but they'd want paying." },
        { id = "e3_quota2_l1", when = { profession = "Tailoring" }, text = "Every bolt goes to bandages, and you'll know better than me how quick a stack vanishes on the road. If you've offcuts left at the end of a day's sewing, soldier, the collectors would take them gladly." },
      },
      choices = {
        { text = "Bandages are the war effort too. Something else.", next = "BACK" },
        { text = "The tailors should give freely in wartime.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Elwynn farm girl turned Stormwind soldier. I've filled more quotas than I've fought battles, and I'm proud of both." } },
    _none = { { id = "tp_none", text = "Not my department. Ask a clerk, there's plenty of them." } },
  },
}

-- Guchie Jinglepocket: Smokywood Pastures goblin, the dear end of the Winter Veil stall.
P:NPC {
  key = "sw_guchie_jinglepocket", id = TODO_NPC("Guchie Jinglepocket"), name = "Guchie Jinglepocket", title = "Smokywood Pastures", gender = "female",
  role = "vendor", tier = "service",
  communities = { "stormwind" }, temper = { "jovial", "sly" }, values = { "practical" },
  notices = { "kit" },
  impression = {
    first = "She sells holiday cheer at the top of the price list.",
    third = "{name} met Guchie Jinglepocket, who sells Smokywood Pastures' finer Winter Veil goods.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "My favourite customer, back again! Top three now, sweetheart, and climbing, so let's see what's caught your eye." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, you. Look all ya like, pal, but the gift-wrapping's extra for some people, and you're some people." },
    { id = "g_default", text = "Happy Winter Veil, sweetheart! Smokywood Pastures' finest goods, gift-wrapped and very reasonably priced, if your idea of reasonable has a sense of humour." },
    { id = "g_back", when = { metBefore = true }, text = "My favourite customer's back! Well, top five, but the season's young." },
  },
  start = "hello",
  nodes = {
    ybest = {
      lines = {
        { id = "ybswguchiejinglepocket1", text = "Winter Veil hats, sweetheart, the red ones with the white trim. Everybody wants one, and they fall apart by spring, so everybody wants another next year. That's what I call a sustainable product." },
        { id = "ybswguchiejinglepocket2", when = { race = "Gnome" }, text = "Gnomes love the hats, they come down to the ears. I give the gnomes a discount, 'cause they always come back." },
      },
      choices = {
        { text = "A Winter Veil gift should be worth the price paid for it.", next = "BACK", reply = "Sure, sure, and my stuff's worth every copper, which is why it costs so many of 'em.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Wrap a cheap gift in fancy paper and charge double.", next = "BACK", reply = "Ha! Kid, that's the whole Smokywood business plan, just keep that away from my cousin's ears.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yhome = {
      lines = {
        { id = "yswguchiejinglepocket1", text = "Once every few seasons, if the company pays for the zeppelin. My mother runs a pawnshop on the docks there, and she still asks when I'm gonna get a real job. I tell her this is a real job, and she laughs." },
        { id = "yswguchiejinglepocket2", when = { faction = "Horde" }, text = "Long way from Orgrimmar, ain'tcha, pal? Don't worry, we sell to everyone, so long as the coin's good." },
      },
      choices = {
        { text = "Does she approve of Khole?", next = "ykhole" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ykhole = {
      lines = {
        { id = "yswguchiejinglepocket3", text = "Khole's her favourite, the little rat. He sends her half his pay every season. I send her a nice card. She says I should share my margin, and I say margin's for reinvesting. What would you say?" },
      },
      choices = {
        { text = "Send her the coin. Family comes first.", next = "BACK", reply = "Ugh, you sound like Khole. Fine, maybe I'll send a bit extra this year.", fx = { align = { honor = 1 } } },
        { text = "Reinvest. A smart business builds a better future.", next = "BACK", reply = "Now that's goblin thinking! My mother would hate you, sweetheart.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Guchie Jinglepocket, and I sell the good stuff, while my cousin Khole over there sells the cheap stuff. You can tell the difference by the price, and the price is the point." } },
      again = {
        { id = "h_again", text = "Every minute you think is a minute you're not buyin', pal." },
        { id = "h_again2", text = "I'm all ears and both hands out, pal. Talk." },
      },
      choices = {
        { text = "What is Smokywood Pastures?", next = "smokywood" },
        { text = "Goblins selling Winter Veil cheer?", next = "cheer" },
        { text = "Show me the good stuff.", next = "BUSINESS" },
        { text = "How's business compared to last Winter Veil?", next = "x_biz" },
        { text = "Gnomes love gadgets. Got any holiday toys?", next = "x_gnome", when = { race = "Gnome" } },
        { text = "Do you ever go home to Undermine?", next = "yhome" },
        { text = "You're far from Undermine, cousin.", next = "BACK", when = { race = "Goblin" }, reply = "Far from Undermine, close to customers, sweetheart. That's the goblin way, and you know it." },
        { text = "What's your best seller?", next = "ybest" },
        { text = "What does gift-wrapping cost, exactly?", next = "e3_wrap" },
        { text = "What do you sell when Winter Veil's over?", next = "q7_off" },
        { text = "I'm only looking, Guchie.", next = "q7_want" },
        { text = "Merry Winter Veil, Guchie.", next = "END" },
      },
    },
    smokywood = {
      lines = { { id = "s_default", text = "Only the finest seasonal goods outfit from here to Undermine, friend, with stalls in every capital that'll have us and some that won't. We sell to the Horde too, but don't tell your king, because he'll want a discount." } },
      choices = { { text = "Your secret's safe. Something else.", next = "BACK" } },
    },
    cheer = {
      lines = { { id = "c_default", text = "Cheer's a product like anythin' else, sweetheart, and this time of year everybody's buyin'. Greatfather Winter brings the presents, and somebody's gotta supply the old fella at wholesale." } },
      choices = {
        { text = "Holidays shouldn't be about money.", next = "BACK", reply = "Aw, that's sweet. Wrong, but sweet, and you can buy that sentiment on a card at the end of the counter.", fx = { align = { honor = 1 } } },
        { text = "Fair enough. Everyone's got to earn.", next = "BACK", reply = "Now you're talkin' my language! You'd do great in the Cartel, kid.", fx = { align = { honor = -1 } } },
      },
    },
    x_biz = {
      lines = {
        { id = "x_biz_l0", text = "Up, pal, up, though my overhead's up more, what with the snow shipped in from Dun Morogh by the cart. Snow, I'm payin' for snow, can you believe that?" },
      },
      choices = {
        { text = "Couldn't you just use Stormwind's own snow?", next = "x_biz2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    x_biz2 = {
      lines = {
        { id = "x_biz2_l0", text = "Stormwind doesn't get enough, sweetheart, and what it gets turns to slush by noon. So we import, and we pass the cost along, and that's what I call the cheer surcharge." },
      },
      choices = {
        { text = "And people pay it?", next = "x_biz3" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    x_biz3 = {
      lines = {
        { id = "x_biz3_l0", text = "Every last one of 'em, because Greatfather Winter's watchin', or so I tell the kids. On my mother's ledger, it's the best investment I ever made." },
      },
      choices = {
        { text = "Shameless. Something else.", next = "BACK" },
      },
    },
    x_gnome = {
      lines = {
        { id = "x_gnome_l0", text = "Have I got toys? Clockwork reindeer, wind-up snowmen, and a little rocket that only sometimes catches fire. You'll appreciate the engineering, so I'll charge you the appreciation price." },
      },
      choices = {
        { text = "Which is higher, I suspect. Something else.", next = "BACK" },
      },
    },
    e3_wrap = {
      lines = {
        { id = "e3_wrap_l0", text = "Depends on the customer, sweetheart, and that's the honest truth, because a noble's paying for the ribbon and a kid's paying for the smile. Paper's cheap, ribbon's dear, and the little bow on top is where I make my whole season." },
      },
      choices = {
        { text = "You charge the nobles more for the same ribbon?", next = "e3_wrap2" },
        { text = "The bow is worth it, I'm sure.", next = "BACK" },
      },
    },
    e3_wrap2 = {
      lines = {
        { id = "e3_wrap2_l0", text = "Sure I do, pal, they expect it, and if I charged 'em what I charge the kids, they'd think it was cheap and walk off to Khole. Pricing's a kindness, you see, and every noble in this city sleeps better knowing he overpaid." },
      },
      choices = {
        { text = "That's a goblin kindness. Something else.", next = "BACK" },
        { text = "That's swindling, plain and simple.", next = "BACK" },
      },
    },
    q7_off = {
      lines = {
        { id = "q7_off_l0", text = "Off-season, sweetheart? There's no such thing, only seasons I haven't sold yet. Come the warm months I'm down in Booty Bay pushin' sunshades and cold drinks to sailors, and the margin's thinner, but nobody haggles in that heat." },
      },
      choices = {
        { text = "Doesn't that get tiring?", next = "q7_off2" },
        { text = "Sunshades to sailors. Shameless again.", next = "BACK", reply = "Shameless is a word for folks who aren't makin' a profit, pal." },
      },
    },
    q7_off2 = {
      lines = {
        { id = "q7_off2_l0", text = "Tiring? Pal, it's the same product every season, a reason to spend, and you just change the hat it's wearin'. The Veil's my favourite, though, 'cause it's the only time of year folks feel guilty for not spendin'." },
      },
      choices = {
        { text = "That's a grim way to see a holiday.", next = "BACK" },
        { text = "Change the hat, keep the product. Clever.", next = "BACK" },
      },
    },
    q7_want = {
      lines = {
        { id = "q7_want_l0", text = "Only lookin', the saddest words in commerce! Tell me what you're hopin' Greatfather Winter brings ya, and I'll tell you which shelf it's on." },
      },
      choices = {
        { text = "A warm coat and dry boots.", next = "q7_want2", fx = { trait = { practical = 1 } }, reply = "Practical! I don't stock it, but I respect it, and Khole's got socks." },
        { text = "Peace, honestly.", next = "q7_want2", fx = { trait = { kind = 1 } }, reply = "Peace I don't stock, sweetheart, but I've a candle shaped like a dove at a very peaceful price." },
        { text = "Gold, and plenty of it.", next = "q7_want2", fx = { trait = { greedy = 1 } }, reply = "Now you're speakin' my language, and the answer's the same as mine: sell somethin'." },
      },
    },
    q7_want2 = {
      lines = {
        { id = "q7_want2_l0", text = "See, that's the beauty of it, pal: whatever you want, there's somethin' on this stall that'll remind you of it, and remindin' is half of buyin'. You go have a think, and I'll be right here, smilin'." },
      },
      choices = {
        { text = "I'll think about it.", next = "BACK" },
        { text = "I'll keep my purse closed a while longer. What else?", next = "BACK" },
      },
    },
  },
  topics = {
    hats = { { id = "ybswguchiejinglepocket3", text = "Red ones with white trim. Fall apart by spring. Best product I've ever had." } },
    khole = { { id = "yswguchiejinglepocket4", text = "My cousin. He sells cheap and he sends Mum half his pay. The little rat." } },
    undermine = { { id = "yswguchiejinglepocket5", text = "Home. My mother runs a pawnshop there and thinks I need a real job." } },
    background = { { id = "tp_bg", text = "Smokywood Pastures, senior saleswoman, three seasons runnin'. The Jinglepockets have been in holidays for generations." } },
    _none = { { id = "tp_none", text = "Don't know, don't care, unless it's for sale. Is it for sale?" } },
  },
}

-- Khole Jinglepocket: Smokywood Pastures goblin, the cheap end of the Winter Veil stall.
P:NPC {
  key = "sw_khole_jinglepocket", id = TODO_NPC("Khole Jinglepocket"), name = "Khole Jinglepocket", title = "Smokywood Pastures", gender = "male",
  role = "vendor", tier = "service",
  communities = { "stormwind" }, temper = { "jovial", "harried" }, values = { "practical" },
  notices = { "kit" },
  impression = {
    first = "He sells the cheap Winter Veil goods and resents it cheerfully.",
    third = "{name} met Khole Jinglepocket, who sells Smokywood Pastures' cheaper Winter Veil goods.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back on my side of the stall again! Guchie owes me another silver, and you're my lucky charm, pal." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's the tightwad. Bargains are still bargains, but don't expect me to throw in the bow for free." },
    { id = "g_default", text = "Hey, hey, Winter Veil bargains right here, pal! Guchie's got the fancy stuff, but I've got the stuff people actually buy." },
    { id = "g_back", when = { metBefore = true }, text = "Look who's on my side of the stall! Guchie owes me a silver, she said you wouldn't." },
  },
  start = "hello",
  nodes = {
    ybest = {
      lines = {
        { id = "ybswkholejinglepocket1", text = "Snowballs, chum, by the bag. Kids buy 'em to throw at each other, guards buy 'em to throw at the kids, an' nobles buy 'em to throw at each other when they think nobody's watchin'. I've seen a duke take one in the ear." },
        { id = "ybswkholejinglepocket2", when = { class = "MAGE" }, text = "Don't you go makin' your own, pal. Frostbolt snowballs are bad for business." },
      },
      choices = {
        { text = "A cheap gift sold honest is better than a dear one sold crooked.", next = "BACK", reply = "Ha! A philosophy I can sell, pal, and on a very tight margin too.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Slip a broken toy into the pile; kids never complain.", next = "BACK", reply = "Kids always complain, buddy, and their mothers complain louder, and that's bad for business.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ymother = {
      lines = {
        { id = "yswkholejinglepocket1", text = "Half me pay, every season, an' don't tell Guchie I told you, 'cause she'll make it sound like I'm showing off. Mum raised the both of us after the zeppelin crash, an' she never complained once." },
        { id = "yswkholejinglepocket2", when = { faction = "Horde" }, text = "Orcs understand family, pal. I've seen grunts send their pay home too. We're not so different, us an' you." },
      },
      choices = {
        { text = "What zeppelin crash?", next = "ycrash" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ycrash = {
      lines = {
        { id = "yswkholejinglepocket3", text = "Our dads ran a cargo line between Ratchet an' Booty Bay. One storm, one bad rivet, an' gone. Guchie says it was the company's fault, an' she should sue. I say leave it, 'cause the company gives us work." },
      },
      choices = {
        { text = "Leave it. The company feeds your family now.", next = "BACK", reply = "Right ya are! Guchie calls me soft, but I'm practical.", fx = { align = { order = 1 } } },
        { text = "Sue them. They owe your family.", next = "BACK", reply = "Huh. Maybe Guchie's right. Don't tell her I said that, either.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Khole Jinglepocket, at your service and on a very tight margin. Snowballs, candy, cookie dough, the works, and all cheap enough that you'll buy two and feel clever about it." } },
      again = {
        { id = "h_again", text = "Anythin' else, friend? The line's growin'." },
        { id = "h_again2", text = "Make it quick, chum, time's money and so's snow." },
      },
      choices = {
        { text = "Have you seen Greatfather Winter?", next = "greatfather" },
        { text = "You and Guchie don't get along?", next = "guchie" },
        { text = "Let me see the bargains.", next = "BUSINESS" },
        { text = "How do you keep your prices so low?", next = "x_low" },
        { text = "A goblin who sells cheap? Suspicious.", next = "x_rogue", when = { class = "ROGUE" } },
        { text = "You send your mother money?", next = "ymother" },
        { text = "Any work for a goblin in your line?", next = "BACK", when = { race = "Goblin" }, reply = "Sure, chum, if you can sell snow to an Ironforge dwarf. I'll put in a word with the boss, for a cut." },
        { text = "What's your best seller?", next = "ybest" },
        { text = "Where does all that snow come from?", next = "e3_snow" },
        { text = "Who buys from you the most?", next = "q7_kids" },
        { text = "Your cousin looks like she needs a snowball.", next = "q7_throw" },
        { text = "Merry Winter Veil.", next = "END" },
      },
    },
    greatfather = {
      lines = { { id = "greatfather_default", text = "He's in Ironforge, sittin' by the big tree, handin' out presents and smilin' at everybody, and he's on our books for the season. Head on over and say hello, it's practically a tradition, which is great for business." } },
      choices = { { text = "I'll pay him a visit. Something else.", next = "BACK" } },
    },
    guchie = {
      lines = { { id = "gu_default", text = "We get along great, as long as she stays on her side of the stall and I stay on mine. She says I cheapen the brand, and I say I'm the only one sellin' it, so we're square." } },
      choices = {
        { text = "Sounds like she's right, honestly.", next = "BACK", reply = "Hey, whose side are you on? Never mind, don't answer, you'll hurt sales.", fx = { align = { honor = 1 } } },
        { text = "Volume beats margin, every time.", next = "BACK", reply = "Been tellin' her for years! You're a sharp one, pal.", fx = { align = { honor = -1 } } },
      },
    },
    x_low = {
      lines = {
        { id = "x_low_l0", text = "Volume, chum, volume, and a supplier in Booty Bay who doesn't ask where the sugar came from. I don't ask either, so we get along great." },
      },
      choices = {
        { text = "Where does the sugar come from?", next = "x_low2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    x_low2 = {
      lines = {
        { id = "x_low2_l0", text = "Somewhere south and hot, off a ship that came in late at night, and that's all a fella on a tight margin needs to know. Guchie says it's a liability, I say it's a discount." },
      },
      choices = {
        { text = "Who's right?", next = "x_low3" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    x_low3 = {
      lines = {
        { id = "x_low3_l0", text = "Whoever sells more by the end of the season, pal, and that's always me. She's got the margin, I've got the line out the door." },
      },
      choices = {
        { text = "Good luck to you both. Something else.", next = "BACK" },
      },
    },
    x_rogue = {
      lines = {
        { id = "x_rogue_l0", text = "Suspicious is a strong word, friend, I prefer efficient. Anybody askin' too many questions gets a free candy cane and a very warm goodbye." },
      },
      choices = {
        { text = "I'll take the candy cane. Something else.", next = "BACK" },
      },
    },
    e3_snow = {
      lines = {
        { id = "e3_snow_l0", text = "Dun Morogh, by the cart, packed in sawdust and shipped through the tram, and the dwarves charge me for it like it's mithril. I lose a fifth of it to melt before it gets here, chum, which is the kind of loss that keeps a fella up at night." },
      },
      choices = {
        { text = "Why not sell the melted water too?", next = "e3_snow2" },
        { text = "Selling snow in winter is quite a trick.", next = "BACK" },
      },
    },
    e3_snow2 = {
      lines = {
        { id = "e3_snow2_l0", text = "That's my valued customer, thinkin' like a goblin! Guchie says nobody buys water, but I've a bucket marked \"Genuine Dun Morogh Meltwater\" goin' at a copper a cup, and the gnomes love it." },
      },
      choices = {
        { text = "You'll be a trade prince yet. Something else.", next = "BACK" },
        { text = "That's just water, Khole.", next = "BACK" },
      },
    },
    q7_kids = {
      lines = {
        { id = "q7_kids_l0", text = "Kids, chum, every kid in Stormwind with a copper, and I'm their favourite goblin, which isn't a hard contest. There's a little lad from the canals who comes by every day for one candy cane and pays in buttons, and I take 'em." },
      },
      choices = {
        { text = "Buttons? What use are buttons to you?", next = "q7_kids2" },
        { text = "That's a soft heart for a goblin.", next = "BACK", reply = "Soft heart nothin', pal, he's gonna be a customer for fifty years." },
      },
    },
    q7_kids2 = {
      lines = {
        { id = "q7_kids2_l0", text = "None yet, but I've a whole jar of 'em now, and one day I'm gonna sell the jar to a tailor at a markup. Guchie says I'm runnin' a charity, and I say I'm buildin' loyalty, and we'll see whose ledger looks better in twenty years." },
      },
      choices = {
        { text = "My copper's on yours, Khole.", next = "BACK" },
        { text = "A jar of buttons is still a jar of buttons. Something else.", next = "BACK" },
      },
    },
    q7_throw = {
      lines = {
        { id = "q7_throw_l0", text = "Ha! Now there's a customer with vision. One copper for the snowball, and the look on her face is all yours, but you didn't hear that from me, so are you gonna do it or what?" },
      },
      choices = {
        { text = "Here's my copper. Hand it over.", next = "q7_throw2", fx = { trait = { witty = 1 } }, reply = "Atta pal! Aim for the hat, it's insured." },
        { text = "I'd sooner not start a goblin war.", next = "q7_throw2", fx = { trait = { cautious = 1 } }, reply = "Smart, smart, they're very expensive wars." },
      },
    },
    q7_throw2 = {
      lines = {
        { id = "q7_throw2_l0", text = "The last fella who tried it got a cheer surcharge on everything Guchie sold him for the rest of the season, and he paid it, too, 'cause he said it was worth it. That's the thing about family business, chum: everybody's keepin' accounts." },
      },
      choices = {
        { text = "I'll keep my snowballs to myself, then.", next = "BACK" },
        { text = "Everybody's keeping accounts. Noted.", next = "BACK" },
      },
    },
  },
  topics = {
    snowballs = { { id = "ybswkholejinglepocket3", text = "Best seller. Everybody throws 'em, even dukes." } },
    guchie = { { id = "yswkholejinglepocket4", text = "My cousin. She's got the fancy stuff. I've got the customers." } },
    mum = { { id = "yswkholejinglepocket5", text = "Raised us both. I send her half my pay, an' I'd send more if I could." } },
    background = { { id = "tp_bg", text = "Jinglepocket, born and bred, which means I was sellin' tinsel before I could walk." } },
    _none = { { id = "tp_none", text = "Never heard of it, pal. Ask Guchie, she thinks she knows everythin'." } },
  },
}

-- Lillian Singh: holiday fireworks seller in the Trade District at Midsummer; likely kin to Darian Singh.
P:NPC {
  key = "sw_lillian_singh", id = TODO_NPC("Lillian Singh"), name = "Lillian Singh", title = "Holiday Fireworks Vendor", gender = "female",
  role = "vendor", tier = "service",
  communities = { "stormwind" }, temper = { "bright", "brisk" }, values = { "practical", "family" },
  notices = { "craft", "wonder" },
  impression = {
    first = "She sells fireworks and warns every buyer twice.",
    third = "{name} met Lillian Singh, who sells holiday fireworks in Stormwind's Trade District.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back for more fireworks, and nothing burned down last time! You're my sort of customer." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Fireworks are on the table, but don't set them off near my stall." },
    { id = "g_default", text = "Fireworks for the festival! Light them outside, away from thatch, and away from the guards if you value your purse." },
    { id = "g_back", when = { metBefore = true }, text = "Back for more? I hope you didn't set anything alight last time, or at least nothing that belonged to anyone." },
  },
  notice = {
    { id = "n_mage", cat = "wonder", when = { class = "MAGE" },
      text = "A mage, buying fireworks? I'd have thought you'd make your own, though I'm glad of the custom." },
  },
  start = "hello",
  nodes = {
    ydarian = {
      lines = {
        { id = "yswlilliansingh1", text = "Not anymore. He burned his hand badly two years ago, testing a new rocket, and he's never been the same with a fuse. So I do the festivals, and he does the books, and neither of us mentions it." },
        { id = "yswlilliansingh2", when = { class = { "PRIEST", "PALADIN" } }, text = "If you could look at his hand, I'd be grateful. The scars still ache in the cold." },
      },
      choices = {
        { text = "Fireworks should be sold with a proper warning to every buyer.", next = "BACK", reply = "Always! I've the burn on my thumb to prove why it matters.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell the duds cheap and let the children find out.", next = "BACK", reply = "The children would find out with their fingers, and I'd never forgive myself.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Should he try again?", next = "yagain" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yagain = {
      lines = {
        { id = "yswlilliansingh3", text = "He wants to, and I don't want him to. A firework's only beautiful from far away. Some say a craftsman should face his fear, and some say a burned hand is a sign to stop." },
      },
      choices = {
        { text = "Let him try again. Courage heals more than salves.", next = "BACK", reply = "Maybe you're right. I'll stand three paces back, mind.", fx = { align = { light = 1 } } },
        { text = "Keep him safe. Some risks aren't worth taking.", next = "BACK", reply = "I'll tell him a stranger agreed with me, which he'll hate.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Lillian Singh. My cousin Darian sells fireworks all year in the Mage Quarter, and I take the stall out to the Trade District when the festivals bring the crowds." } },
      again = {
        { id = "h_again", text = "Mind your sleeve near the fuses while you think of it." },
        { id = "h_again2", text = "I can sell and talk at once, so ask." },
      },
      choices = {
        { text = "How did your family get into fireworks?", next = "family" },
        { text = "Are they dangerous?", next = "dangerous" },
        { text = "Let me see your stock.", next = "BUSINESS" },
        { text = "What's the best firework you've ever seen?", next = "x_best" },
        { text = "A mage could light those fuses from a distance.", next = "x_mage", when = { class = "MAGE" } },
        { text = "Gnomes made the first fireworks, didn't they?", next = "x_gnome", when = { race = "Gnome" } },
        { text = "Does Darian ever take the stall out?", next = "ydarian" },
        { text = "Which festival sells the most fireworks?", next = "e3_festival" },
        { text = "Where does your powder come from?", next = "q7_powder" },
        { text = "I'd love to see one of Darian's red clusters.", next = "q7_col" },
        { text = "Have a bright festival.", next = "END" },
      },
    },
    family = {
      lines = { { id = "f_default", text = "My grandfather bought powder from a gnome peddler and burned off his eyebrows in the first week. He loved it so much he never stopped, and somehow every Singh since has caught the bug from him." } },
      choices = { { text = "Did his eyebrows grow back? Something else.", next = "BACK" } },
    },
    dangerous = {
      lines = { { id = "d_default", text = "Only if you're foolish, and I've met a lot of foolish customers. Light the fuse, step back three paces and don't look into the tube, and you'll keep your face the way it is." } },
      choices = {
        { text = "The guards should ban them in the city.", next = "BACK", reply = "Bite your tongue! They tried, once, and the festival was so dull the council changed its mind by the next summer.", fx = { align = { order = 1 } } },
        { text = "A little danger keeps a festival lively.", next = "BACK", reply = "Agreed, though say it quieter near the guards.", fx = { align = { order = -1 } } },
      },
    },
    x_best = {
      lines = {
        { id = "x_best_l0", text = "Darian's red rocket cluster, the year the last of the city walls went up. It lit the whole canal red and gold, and half the Mage Quarter thought it was under attack." },
      },
      choices = {
        { text = "What happened then?", next = "x_best2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    x_best2 = {
      lines = {
        { id = "x_best2_l0", text = "The guard came running, and then the mages came running, and then everyone stopped and watched because it was beautiful. Darian was fined, and he paid it smiling." },
      },
      choices = {
        { text = "Worth every copper?", next = "x_best3" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    x_best3 = {
      lines = {
        { id = "x_best3_l0", text = "He's right, though I'll not tell the guard that. Fireworks are for days when a city needs reminding to look up." },
      },
      choices = {
        { text = "Well said. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_mage = {
      lines = {
        { id = "x_mage_l0", text = "They do, and then they blow off their own hats from showing off. Stand back three paces like everyone else, please." },
      },
      choices = {
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    x_gnome = {
      lines = {
        { id = "x_gnome_l0", text = "My grandfather would tell you so, and so would the gnome who sold him the powder. I've never found the truth of it, and I'm not sure anyone has." },
      },
      choices = {
        { text = "A gnome would claim it. Something else.", next = "BACK" },
      },
    },
    e3_festival = {
      lines = {
        { id = "e3_festival_l0", text = "The Lunar Festival, without question, because every family wants to send a rocket up for their elders and nobody wants to be the house without one. Midsummer's close behind, though by then half my customers are already singed from the bonfires." },
      },
      choices = {
        { text = "Do you ever get to watch them yourself?", next = "e3_festival2" },
        { text = "Singed customers still pay, I suppose.", next = "BACK" },
      },
    },
    e3_festival2 = {
      lines = {
        { id = "e3_festival2_l0", text = "Once a year, on the last night of the Lunar Festival, when I close the stall and climb onto the canal bridge with Darian. He holds his bad hand in his coat and names every rocket by its powder, and for an hour he sounds like himself again." },
      },
      choices = {
        { text = "That's a good night, then. Something else.", next = "BACK" },
        { text = "He'll pick up a fuse again one day.", next = "BACK" },
      },
    },
    q7_powder = {
      lines = {
        { id = "q7_powder_l0", text = "From a gnome in the Dwarven District who mixes it to Darian's own recipes, and who charges us in silver and in arguments. He insists the green should be brighter and Darian insists it should be softer, and I carry notes between them like a herald between two kings." },
      },
      choices = {
        { text = "Where do you keep it all?", next = "q7_powder2" },
        { text = "A herald between kings. That sounds exhausting.", next = "BACK", reply = "Exhausting, and neither king has ever once thanked the herald." },
      },
    },
    q7_powder2 = {
      lines = {
        { id = "q7_powder2_l0", text = "In clay jars sealed with wax, down in the cellar under a wet blanket. The gnome says that's unscientific, and Darian says it's the only reason the house is still standing, and I've decided they're both right." },
      },
      choices = {
        { text = "A wet blanket beats a scorched house.", next = "BACK" },
        { text = "I'll stand well back from your cellar. What else?", next = "BACK" },
      },
    },
    q7_col = {
      lines = {
        { id = "q7_col_l0", text = "So would everyone, and he won't make them any more. But tell me, if you could light the sky over the canals in a single colour, which would it be?" },
      },
      choices = {
        { text = "Gold, like the banners of Stormwind.", next = "q7_col2", reply = "Gold! The guards would like that, and so would the Keep." },
        { text = "Silver-blue, like Elune's moonlight.", next = "q7_col2", when = { race = "NightElf" }, reply = "The hardest colour in the trade, and the loveliest when it works." },
        { text = "Green, and as bright as it'll go.", next = "q7_col2", when = { race = "Gnome" }, reply = "You sound exactly like our powder-maker, and I'll tell him he has an ally." },
        { text = "Plain white, like a clear star.", next = "q7_col2", fx = { trait = { reserved = 1 } }, reply = "White's an old-fashioned choice, and Darian always says the old ones are best." },
      },
    },
    q7_col2 = {
      lines = {
        { id = "q7_col2_l0", text = "I'll tell Darian. He asks every customer for their colour and writes it in the back of the ledger, and he says one day he'll make a rocket for each of them, which I think is his way of saying he isn't finished yet." },
      },
      choices = {
        { text = "I hope he makes them all.", next = "BACK" },
        { text = "Then he'll pick up a fuse again. Ask you something else?", next = "BACK" },
      },
    },
  },
  topics = {
    darian = { { id = "yswlilliansingh4", text = "My cousin. He sells fireworks in the Mage Quarter, and he burned his hand two years ago." } },
    festival = { { id = "yswlilliansingh5", text = "The festival's the best time for fireworks. The sky goes red and gold." } },
    background = { { id = "tp_bg", text = "Born in Stormwind, and I've smelled of powder since I was six. The Singhs make the sky bright when the city needs it." } },
    _none = { { id = "tp_none", text = "I couldn't say. Ask Darian, he reads more than I do." } },
  },
}

-- Emmithue Smails: gnome sweet-seller in the Trade District during Children's Week.
P:NPC {
  key = "sw_emmithue_smails", id = TODO_NPC("Emmithue Smails"), name = "Emmithue Smails", title = "Sweet Treats", gender = "male",
  role = "vendor", tier = "service",
  communities = { "stormwind" }, temper = { "bright", "earnest" }, values = { "kind", "clever" },
  notices = { "wonder", "kit" },
  impression = {
    first = "He sells sweets to orphans and does the sums too kindly.",
    third = "{name} met Emmithue Smails, a gnome who sells sweets during Children's Week.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hello again! I've refilled all twelve jars and saved the lemon drops you liked, by the precise weight of a full ounce." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. You. The sweets are by the ounce and the scale is calibrated, so no need for chatting." },
    { id = "g_default", text = "Sweets, treats and sugared delights, at a precise and very fair price per ounce! Are you shopping for yourself, or for one of the little ones?" },
    { id = "g_back", when = { metBefore = true }, text = "Hello again! I've refilled the candy jars, all twelve of them, and recalibrated the scale." },
  },
  notice = {
    { id = "n_gnome", cat = "wonder", when = { race = "Gnome" },
      text = "A fellow gnome! Do you remember the sugar works in Gnomeregan? I still dream about the caramel pipes." },
  },
  start = "hello",
  nodes = {
    ymiss = {
      lines = {
        { id = "yswemmithuesmails1", text = "The caramel pipes, of course, and the sound of the sugar presses. But most of all, my apprentice Fizzlecog, who stayed behind to save the recipes when the radiation came. I've not heard from him since." },
        { id = "yswemmithuesmails2", when = { race = "Gnome" }, text = "You'll understand, then. Every one of us left someone behind. I keep a list, and I check it each time a new refugee comes up the tram." },
      },
      choices = {
        { text = "A sweet-seller should give every child a fair ounce.", next = "BACK", reply = "Exactly so, measured to the grain, because the orphans deserve every bit of it.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Short the ounce a little; children can't read a scale.", next = "BACK", reply = "Some of them can, actually, and they'd tell everyone in the orphanage by teatime.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Is there hope he lived?", next = "yhope" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yhope = {
      lines = {
        { id = "yswemmithuesmails3", text = "The tinkers say some gnomes are still below, turned strange by the radiation. I've half a mind to go back and look, but it would mean leaving the orphans without their sweets." },
      },
      choices = {
        { text = "Go and look. You owe him that.", next = "BACK", reply = "Maybe I do, at that. I'll ask the tinkers if there's a way to go safely.", fx = { align = { light = 1 } } },
        { text = "Stay. The orphans need you here.", next = "BACK", reply = "I tell myself the same. Thank you for saying it aloud.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Emmithue Smails, confectioner, and formerly of Gnomeregan's own Sugar Works, back when Gnomeregan had sugar and works. Now I sell sweets to the orphans of Stormwind during Children's Week, and it is the best job in the world." } },
      again = {
        { id = "h_again", text = "Sweets are a science, and I've calculated the perfect one for everyone, so tell me more." },
        { id = "h_again2", text = "I've a lull between orphans. Ask." },
      },
      choices = {
        { text = "Tell me about the orphans you sell to.", next = "orphans" },
        { text = "What happened to the Sugar Works?", next = "sugar" },
        { text = "Let me see the sweets.", next = "BUSINESS" },
        { text = "What's your perfect-sweet formula?", next = "x_formula" },
        { text = "Did you escape Gnomeregan with the others?", next = "x_gnome", when = { race = "Gnome" } },
        { text = "What do you miss most from Gnomeregan?", next = "ymiss" },
        { text = "You mentioned recalibrating your scale.", next = "e3_scale" },
        { text = "Where do you make the sweets now?", next = "q7_oven" },
        { text = "I haven't had a sweet since I was small.", next = "q7_fav" },
        { text = "Good day, Emmithue.", next = "END" },
      },
    },
    orphans = {
      lines = { { id = "o_default", text = "The war left a great many children without parents, and the orphanage does its best on very little. During Children's Week, folk take an orphan out to see the city, and a sweet makes the day sweeter, which is entirely the point." } },
      choices = {
        { text = "Every child deserves a little kindness.", next = "BACK", reply = "Exactly, and with a two percent sugar margin, every child can afford some.", fx = { align = { light = 1 } } },
        { text = "They'd be better off with bread than candy.", next = "BACK", reply = "Bread for the body, candy for the heart, I always say. Though you're not wrong.", fx = { align = { light = -1 } } },
      },
    },
    sugar = {
      lines = { { id = "s_default", text = "The same thing that happened to the rest of Gnomeregan, I'm afraid, when the troggs came up and the radiation came down. I carried out my best recipe book and one spoon, and the spoon was a mistake.", fx = { learn = { "gnomeregan" } } } },
      choices = { { text = "At least you saved the recipes. Something else.", next = "BACK" } },
    },
    x_formula = {
      lines = {
        { id = "x_formula_l0", text = "Sugar times smile, divided by the price, plus a constant for whether they've eaten that day. If they haven't, I adjust the constant, and the price, and nobody needs to know." },
      },
      choices = {
        { text = "You give them away, then?", next = "x_formula2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    x_formula2 = {
      lines = {
        { id = "x_formula2_l0", text = "I'd call it a rounding error, and rounding errors are perfectly respectable. The matron at the orphanage knows, and she pretends not to, and we're both very happy." },
      },
      choices = {
        { text = "Who runs the orphanage?", next = "x_formula3" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    x_formula3 = {
      lines = {
        { id = "x_formula3_l0", text = "Matron Nightingale, a stern woman with a soft heart, and she counts every copper twice. She's the only customer whose sums I can't beat." },
      },
      choices = {
        { text = "A worthy rival. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_gnome = {
      lines = {
        { id = "x_gnome_l0", text = "I did, with a satchel of recipes and one boot, and I've never found the other. If you see a left boot with a sugar stain in Tinker Town, it's mine, and I'd like it back." },
      },
      choices = {
        { text = "I'll keep an eye out. Something else.", next = "BACK" },
      },
    },
    e3_scale = {
      lines = {
        { id = "e3_scale_l0", text = "Every morning, against a brass weight I carried out of the Sugar Works in my one surviving boot, and it's never been more than a grain out. A confectioner who cheats on the ounce is no better than a trogg, and I've met troggs, so I don't say it lightly." },
      },
      choices = {
        { text = "You carried a brass weight out of Gnomeregan?", next = "e3_scale2" },
        { text = "A grain out is near enough for sweets.", next = "BACK" },
      },
    },
    e3_scale2 = {
      lines = {
        { id = "e3_scale2_l0", text = "Naturally, it was the reference standard for the whole confectionery level, and I wasn't going to let the troggs have it. The recipes were in my satchel and the standard was in my boot, which is why I walked out lopsided and why I lost the other boot." },
      },
      choices = {
        { text = "Priorities are priorities. Something else.", next = "BACK" },
        { text = "That explains the boot.", next = "BACK" },
      },
    },
    q7_oven = {
      lines = {
        { id = "q7_oven_l0", text = "In a borrowed oven at the back of a bakery in the Trade District, which burns wood and had no temperature gauge whatsoever until I installed one. The baker was very cross about the holes in his oven door until he tasted the first batch." },
      },
      choices = {
        { text = "What's the hardest part, cooking here?", next = "q7_oven2" },
        { text = "A gnome improving a baker's oven. He's lucky.", next = "BACK", reply = "Told him so myself, and he's started to agree, mostly when the bread comes out even." },
      },
    },
    q7_oven2 = {
      lines = {
        { id = "q7_oven2_l0", text = "The sugar, dear friend. It comes up from the south by ship and it's coarse as gravel, so I sieve every batch three times, and even then the toffee only reaches ninety-one percent of Gnomeregan standard, which I tell nobody but you." },
      },
      choices = {
        { text = "Ninety-one percent is still very good.", next = "BACK" },
        { text = "Your secret's safe. I'll ask about something else.", next = "BACK" },
      },
    },
    q7_fav = {
      lines = {
        { id = "q7_fav_l0", text = "Then that's a calamity I can calculate my way out of! What was your favourite, back then?" },
      },
      choices = {
        { text = "Honey cakes from the village fair.", next = "q7_fav2", reply = "Honey cakes! A classic, with a very forgiving recipe, and I approve." },
        { text = "Whatever I could steal off the stalls.", next = "q7_fav2", when = { class = "ROGUE" }, fx = { trait = { witty = 1 } }, reply = "Oh dear, oh dear, I'll put that down as a sampling error and say no more." },
        { text = "Toffee from the Sugar Works itself.", next = "q7_fav2", when = { race = "Gnome" }, reply = "You remember the Works! Then you'll know why I sieve the sugar three times." },
        { text = "I don't remember, honestly.", next = "q7_fav2", reply = "Saddest data I've had all week." },
      },
    },
    q7_fav2 = {
      lines = {
        { id = "q7_fav2_l0", text = "Then my professional prescription is one piece of toffee on the day you finish whatever brave thing you're doing next. Sweets taste better when they're owed; I've measured it, and the effect is quite significant." },
      },
      choices = {
        { text = "I'll hold you to the prescription.", next = "BACK" },
        { text = "Doctor's orders, then. One more question.", next = "BACK" },
      },
    },
  },
  topics = {
    gnomeregan = { { id = "yswemmithuesmails4", text = "My home once. Now it glows, and not in the nice way." } },
    fizzlecog = { { id = "yswemmithuesmails5", text = "My apprentice. He stayed behind to save the recipes." } },
    background = { { id = "tp_bg", text = "Gnomeregan confectioner, Stormwind refugee, Children's Week sweet-seller. Not in that order of happiness." } },
    rumors = { { id = "tp_rumors_x", text = "The orphans say there's a shadowy man on the canals who gives them coppers to carry messages. I've told the matron, and she's told the guard." } },
    _none = { { id = "tp_none", text = "I haven't the faintest idea, but I'd guess it involves sugar somehow." } },
  },
}

-- Squire Rowe: Reginald Windsor's squire, waiting by the wall in the Valley of Heroes.
P:NPC {
  key = "sw_squire_rowe", id = TODO_NPC("Squire Rowe"), name = "Squire Rowe", gender = "male",
  role = "soldier", tier = "quest",
  communities = { "stormwind" }, temper = { "earnest", "watchful" }, values = { "dutiful", "brave" },
  notices = { "watch", "kit" },
  impression = {
    first = "He still waits by the gate for a knight long missing.",
    third = "{name} met Squire Rowe, Marshal Windsor's squire, at the gate of Stormwind.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you, and I'm glad of it! You always bring a little hope with you, and I could do with some about the marshal." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hello again. Any word of the marshal? No? Then I'll ask you to step aside, for I'm watching the road." },
    { id = "g_default", text = "Good day, {class}. If you have word of Marshal Windsor, I beg you to tell me." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, hello. Any news? I ask everyone, so don't take it to heart." },
    { id = "g_rendezvous", when = { questActive = TODO_QUEST("Stormwind Rendezvous") }, text = "You've come from the marshal? Then he's alive, and he's coming, and I'll have Mercutio saddled before he reaches the bridge." },
  },
  notice = {
    { id = "n_paladin", cat = "watch", when = { class = "PALADIN" },
      text = "The marshal used to say the Light rode with the best knights. I hope it rides with you." },
  },
  start = "hello",
  nodes = {
    yserve = {
      lines = {
        { id = "yswsquirerowe1", text = "My father was his groom, and he died of a fever when I was ten. The marshal took me in, taught me letters and swordwork, and never once let me feel like a charity case. I owe him everything I am." },
        { id = "yswsquirerowe2", when = { race = "Human" }, text = "You'll know how it is in Stormwind, for an orphan. The marshal gave me a home when nobody else would." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ynever = {
      lines = {
        { id = "yswsquirerowe3", text = "I'll keep waiting, I suppose. Or I'll ride to Blackrock myself. The guards say a squire has no business going alone, and they're probably right. But someone should go." },
      },
      choices = {
        { text = "Go. Loyalty means not waiting forever.", next = "BACK", reply = "You understand. I'll ask the guard captain for leave tomorrow.", fx = { align = { honor = 1 } } },
        { text = "Wait. Your oath is to stand where he left you.", next = "BACK", reply = "Yes. He left me here, and here I'll stay. Thank you.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yprestor = {
      lines = {
        { id = "yswsquirerowe4", text = "Beautiful, clever, and everyone in the court does what she says. The marshal didn't trust her, but he never said why. I'd ask you to watch her, if you go to the keep, and tell me if she does anything strange." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I'm Squire Rowe, sworn to Marshal Reginald Windsor. He rode for Blackrock Mountain and never came home, but I keep his horse fed and his post watched, because a squire doesn't stop serving.", fx = { learn = { "windsor" } } } },
      again = {
        { id = "h_again", text = "Gladly. I'll keep one eye on the road while you ask." },
        { id = "h_again2", text = "Please, keep talking. It passes the time." },
      },
      choices = {
        { text = "Tell me about Marshal Windsor.", next = "windsor" },
        { text = "You've been at this gate all day.", next = "gate" },
        { text = "He's been gone a long time, Rowe.", next = "gone" },
        { text = "The marshal lives. He's coming home.", next = "home", when = { questActive = TODO_QUEST("Stormwind Rendezvous") } },
        { text = "How did you come to serve the marshal?", next = "yserve" },
        { text = "What will you do if he never returns?", next = "ynever" },
        { text = "I'd squire for a knight like that.", next = "BACK", when = { class = { "PALADIN", "WARRIOR" } }, reply = "You know what it means, then. If he comes back, I'll introduce you. He likes a straight back." },
        { text = "What do you think of Lady Prestor?", next = "yprestor" },
        { text = "Who is Mercutio?", next = "e3_mercutio" },
        { text = "What did the marshal tell you before he rode out?", next = "q7_left" },
        { text = "You'll make a fine knight one day, Rowe.", next = "q7_knight" },
        { text = "Keep the faith, squire.", next = "END" },
      },
    },
    windsor = {
      lines = { { id = "w_default", text = "He's the finest knight in Stormwind, though the court doesn't love him for it. He says what he thinks to lords and ladies alike, and he never trusted the new advisors at the keep." } },
      choices = {
        { text = "Which advisors?", next = "advisors" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    advisors = {
      lines = { { id = "a_default", text = "Lady Prestor, mostly, though he never said why out loud. He'd go quiet whenever her name came up, and once he said that some smiles have too many teeth in them, which I didn't understand.", fx = { learn = { "prestor" } } } },
      choices = {
        { text = "A knight should say plainly what he suspects.", next = "BACK", reply = "He would have, I think, if he'd had proof. That's why he rode for the mountain.", fx = { align = { honor = 1 } } },
        { text = "Wise of him to keep quiet in that court.", next = "BACK", reply = "Maybe so. Quiet men live longer in the keep, he used to say.", fx = { align = { honor = -1 } } },
      },
    },
    gate = {
      lines = { { id = "gate_default", text = "This is where he'll come in, if he comes in, and I want to be the first face he sees. The guards laugh at me, but they let me stand here, and that's enough." } },
      choices = { { text = "That's loyalty. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    gone = {
      lines = { { id = "go_default", text = "I know, and I know what everyone says behind their hands. But the marshal escaped the orcs once, in the Second War, and if anyone could walk out of Blackrock Mountain alive, it's him." } },
      choices = { { text = "Then I hope he does. Something else.", next = "BACK" } },
    },
    home = {
      lines = { { id = "ho_default", text = "Light be praised! I knew it, I knew he'd come back, and I'll be standing right here when he does. Thank you, {class}, from the bottom of my heart." } },
      choices = { { text = "Be ready, Rowe. Something else.", next = "BACK" } },
    },
    e3_mercutio = {
      lines = {
        { id = "e3_mercutio_l0", text = "The marshal's horse, a big grey who still won't let anyone else ride him, so I lead him out every morning to the Valley of Heroes and walk him round the statues. The stablemaster says the old horse is pining, and I tell him so am I, so we suit each other." },
      },
      choices = {
        { text = "Does the horse know the marshal's coming back?", next = "e3_mercutio2" },
        { text = "A horse that loyal is rare.", next = "BACK" },
      },
    },
    e3_mercutio2 = {
      lines = {
        { id = "e3_mercutio2_l0", text = "He does, I'm sure of it. Some mornings he stops at the gate and won't move, and stares up the road as if he heard something. The guards laugh at that too, but they've stopped laughing quite so loud." },
      },
      choices = {
        { text = "Keep walking him, Rowe. Something else.", next = "BACK" },
        { text = "Horses can sense things we can't.", next = "BACK" },
      },
    },
    q7_left = {
      lines = {
        { id = "q7_left_l0", text = "To keep his armour oiled and his horse walked, and to stay out of the Keep's business while he was gone. Then he said that if any man asked where he'd gone, I was to say Redridge, and I've said Redridge ever since, though I knew it was the mountain." },
      },
      choices = {
        { text = "He hid where he was going? From whom?", next = "q7_left2" },
        { text = "You've kept his secret well.", next = "BACK" },
      },
    },
    q7_left2 = {
      lines = {
        { id = "q7_left2_l0", text = "I think he didn't want the court to know. Somebody in that court must have known all the same, because the Dark Irons were waiting for him, or so I've always believed, and I've never said it aloud until now." },
      },
      choices = {
        { text = "Then keep saying Redridge, for now.", next = "BACK" },
        { text = "Your secret's safe with me. Something else, Rowe.", next = "BACK" },
      },
    },
    q7_knight = {
      lines = {
        { id = "q7_knight_l0", text = "Do you think so? Tell me honestly, then, because I ask everyone who stops: what makes a good knight?" },
      },
      choices = {
        { text = "Keeping your word, whatever it costs you.", next = "q7_knight2", fx = { align = { honor = 1 } }, reply = "The marshal says that, nearly word for word." },
        { text = "Winning. Nobody remembers the knight who lost honourably.", next = "q7_knight2", fx = { align = { honor = -1 } }, reply = "Maybe, but I'd rather be remembered for the right thing than for nothing at all." },
        { text = "Faith in the Light, first and last.", next = "q7_knight2", when = { class = "PALADIN" }, reply = "The marshal's no paladin, but he'd say you were right." },
      },
    },
    q7_knight2 = {
      lines = {
        { id = "q7_knight2_l0", text = "The marshal used to say a knight is only a man who has decided in advance what he will not do. I'm still writing my list, and leaving this gate before he comes home is the first thing on it." },
      },
      choices = {
        { text = "That's a good first line, Rowe.", next = "BACK" },
        { text = "Keep writing it. I've another question.", next = "BACK" },
      },
    },
  },
  topics = {
    windsor = { { id = "yswsquirerowe5", text = "The finest knight in Stormwind. He'll come home." } },
    blackrock = { { id = "yswsquirerowe6", text = "Where the marshal rode and never came back. A place of fire and dark iron." } },
    background = { { id = "tp_bg", text = "I've served the marshal since I was twelve. He taught me to ride, to fight and to keep my mouth shut in the keep." } },
    _none = { { id = "tp_none", text = "I couldn't say, I'm sorry. The marshal would have known." } },
  },
}

-- Reginald Windsor: Marshal of Stormwind, escaped from Blackrock Depths, at the gates on the day of the Great Masquerade.
P:NPC {
  key = "sw_reginald_windsor", id = TODO_NPC("Reginald Windsor"), name = "Reginald Windsor", title = "Marshal of Stormwind", gender = "male",
  role = "questgiver", tier = "quest",
  communities = { "stormwind", "second_war" }, temper = { "stern", "proud" }, values = { "brave", "honest" },
  notices = { "watch", "kit" },
  impression = {
    first = "He came home from Blackrock to tell the truth, whatever it cost.",
    third = "{name} stood with Marshal Reginald Windsor at the gates of Stormwind on the day of the Great Masquerade.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are, friend. I'm proud to stand beside you, and I'd want no one else at my side when we go to the keep." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've come. I need every sword I can get, so I'll take yours, but I'll be watching how you carry it today." },
    { id = "g_default", text = "You! You're the one who freed me from that pit, and you've come to see it through. Good, because today Stormwind learns what has been whispering in its king's ear." },
    { id = "g_back", when = { metBefore = true }, text = "Stand ready, friend. We go to the keep together, and we don't turn back." },
  },
  notice = {
    { id = "n_paladin", cat = "watch", when = { class = "PALADIN" },
      text = "The Light is with you, paladin, and we'll need it today, because the thing we face hides in plain sight." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "Marshal Reginald Windsor, and I've been a prisoner of the Dark Irons longer than I care to remember. I found proof in that mountain that Lady Katrana Prestor is no lady at all, and I mean to lay it before Highlord Bolvar myself.", fx = { learn = { "prestor", "windsor" } } } },
      again = {
        { id = "h_again", text = "Be quick about it, we've a city to cross." },
        { id = "h_again2", text = "Keep your hand near your blade while we talk; this city's halls have ears I don't trust." },
      },
      choices = {
        { text = "What did you find in Blackrock?", next = "proof" },
        { text = "What is Lady Prestor, then?", next = "prestor" },
        { text = "How did you come to be captured?", next = "captured" },
        { text = "The Light will reveal her for what she is.", next = "light", when = { class = { "PALADIN", "PRIEST" } } },
        { text = "The Dark Irons held you? That's my people's shame too.", next = "darkiron", when = { race = "Dwarf" } },
        { text = "Your squire waited for you every day at the gate.", next = "e3_rowe" },
        { text = "How did you get out of Blackrock?", next = "q7_out" },
        { text = "What of the boy king, Anduin?", next = "q7_boy" },
        { text = "Lead on, Marshal.", next = "END" },
      },
    },
    proof = {
      lines = { { id = "p_default", text = "Letters and orders, written in a hand I'd seen on royal decrees, sent to the Blackrock orcs. The one who wrote them sits beside the throne and calls herself the king's advisor, and she's been bleeding this kingdom for years.", fx = { learn = { "blackrock_depths" } } } },
      choices = {
        { text = "Will Bolvar believe you?", next = "bolvar" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    bolvar = {
      lines = { { id = "b_default", text = "Bolvar is a good man, and good men are the easiest to deceive. He'll believe the proof, I think, once he sees it, but she'll fight before she lets him read it, and that's why I wanted you beside me." } },
      choices = {
        { text = "Then we face her openly, before the whole court.", next = "BACK", reply = "Aye, in the light of day, where everyone can see what she is. That's the only way.", fx = { align = { honor = 1 } } },
        { text = "Better to strike her quietly, before she can act.", next = "BACK", reply = "And be hanged for murdering the king's advisor? No, friend, she must be unmasked, not ambushed.", fx = { align = { honor = -1 } } },
      },
    },
    prestor = {
      lines = { { id = "pr_default", text = "A dragon, of Deathwing's own black brood, wearing a woman's face like a mask at a ball. I know how it sounds, and I'd have laughed at it myself a year ago, before I saw the letters.", fx = { learn = { "onyxia" } } } },
      choices = {
        { text = "How do you unmask a dragon in a throne room?", next = "unmask" },
        { text = "Then the court is full of fools. Something else.", next = "BACK" },
      },
    },
    captured = {
      lines = { { id = "c_default", text = "I rode for Blackrock to learn who was arming the orcs, and the Dark Irons took my men and me in a single night. They kept me alive because they thought I'd be useful, and they were right, though not the way they wanted." } },
      choices = {
        { text = "What became of your men?", next = "men" },
        { text = "Your squire never stopped waiting. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    unmask = {
      lines = { { id = "un_default", text = "With the truth, read aloud where she can't twist it, and with steel ready for when she stops pretending. Dragons are proud, and pride makes them careless when they're cornered." } },
      choices = { { text = "Then I'll keep my steel ready. Something else.", next = "BACK" } },
    },
    men = {
      narr = "His jaw tightens, and for a moment he says nothing at all.",
      lines = { { id = "me_default", text = "Worked to death in the forges under the mountain, most of them, while I listened through the walls. I said their names every night so I wouldn't forget them, and I'll say them again to the king when this is done." } },
      choices = { { text = "They'll be remembered. Something else.", next = "BACK" } },
    },
    light = {
      lines = { { id = "li_default", text = "I pray it will, though the Light has stood beside that throne for years and she's never once flinched. We may need to give it a little help, and I'd be glad of yours." } },
      choices = { { text = "You'll have it. Something else.", next = "BACK" } },
    },
    darkiron = {
      lines = { { id = "da_default", text = "No, friend, the shame is Thaurissan's and his line's, and I'll hear no dwarf of Ironforge say otherwise. Your people have bled against Blackrock as long as mine, and today you'll help me finish what they started." } },
      choices = { { text = "Then let's finish it. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    e3_rowe = {
      lines = {
        { id = "e3_rowe_l0", text = "Did he? Light, I told the boy to go home if I didn't come back by midsummer, and I should have known he'd do no such thing. When this is over I'll find him a knight's spurs, because a lad that stubborn deserves a better master than one who gets himself caught." },
      },
      choices = {
        { text = "He kept Mercutio walked, too.", next = "e3_rowe2" },
        { text = "He's been a credit to you, Marshal.", next = "BACK" },
      },
    },
    e3_rowe2 = {
      lines = {
        { id = "e3_rowe2_l0", text = "The old grey still lives? Then I've two friends left in this city, and that's two more than Lady Prestor has, for all her courtiers. Let's be about it, friend, so I can go and thank them both." },
      },
      choices = {
        { text = "Let's finish this first. Something else.", next = "BACK" },
        { text = "They'll be glad to see you.", next = "BACK" },
      },
    },
    q7_out = {
      lines = {
        { id = "q7_out_l0", text = "Adventurers sent by Marshal Maxwell at Morgan's Vigil fought their way into the detention block beneath the mountain and broke the locks. I walked out on legs that had forgotten how, with half the Depths at our heels." },
      },
      choices = {
        { text = "And the proof came out with you?", next = "q7_out2" },
        { text = "Maxwell's people did fine work.", next = "BACK", reply = "They did, and I've a debt to every one of them that I mean to pay in the King's own hall." },
      },
    },
    q7_out2 = {
      lines = {
        { id = "q7_out2_l0", text = "Not at first, because the Dark Irons had taken my notes and handed them to their generals, Angerforge and Argelmach. It took braver souls than me to go back down for them, and I'll not easily forgive myself for that." },
      },
      choices = {
        { text = "They chose to go. That's no fault of yours.", next = "BACK" },
        { text = "Then let's make it count. Something else, Marshal.", next = "BACK" },
      },
    },
    q7_boy = {
      lines = {
        { id = "q7_boy_l0", text = "A boy of ten, with his father's eyes, raised beside that creature's chair while Bolvar does his honest best. Every day he spends listening to her is a day she spends deciding what sort of king he'll be." },
      },
      choices = {
        { text = "What would you have done for him?", next = "q7_boy2" },
        { text = "Bolvar won't let her harm the boy.", next = "BACK", reply = "Not with a knife, no, but there are slower ways to harm a king." },
      },
    },
    q7_boy2 = {
      lines = {
        { id = "q7_boy2_l0", text = "When this is done, I'll ask Bolvar to let me teach him to ride, out past the gate and away from the court. A king who knows only reports is a king who can be steered, and Varian's son deserves better than steering." },
      },
      choices = {
        { text = "He'd be lucky to have you, Marshal.", next = "BACK" },
        { text = "One fight at a time. What else?", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I fought in the Second War and served this kingdom ever since. I've never bent the knee to a liar, and I won't start today." } },
    _none = { { id = "tp_none", text = "Not now, friend. We have one task today, and it's in the keep." } },
  },
}

-- Acolyte Porena: an acolyte of the coven beneath the Slaughtered Lamb.
P:NPC {
  key = "sw_acolyte_porena", id = TODO_NPC("Acolyte Porena"), name = "Acolyte Porena", title = "Acolyte", gender = "female",
  role = "citizen", tier = "service",
  communities = { "stormwind" }, temper = { "cold", "wry" }, values = { "clever" },
  notices = { "wonder", "watch" },
  impression = {
    first = "She studies shadow beneath the tavern and likes it there.",
    third = "{name} met Acolyte Porena among the warlocks beneath the Slaughtered Lamb.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "The shadows still like you, it seems. Come and sit by the circles, if you like." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Quietly, please. Mind the circles, keep to the wall, and don't disturb our studies." },
    { id = "g_default", text = "You've found the cellar, then. Mind the circles on the floor; they're older than you think." },
    { id = "g_back", when = { metBefore = true }, text = "Still in one piece. The shadows must like you." },
  },
  notice = {
    { id = "n_lock", cat = "wonder", when = { class = "WARLOCK" },
      text = "Another student of the art. Gakin and Zardeth have been waiting for you, I think, though they'd never admit it." },
    { id = "n_priest", cat = "watch", when = { class = { "PRIEST", "PALADIN" } },
      text = "The Light, down here? You're braver than most of your kind, or more foolish." },
  },
  start = "hello",
  nodes = {
    pn_family = {
      lines = {
        { id = "pnf_default", narr = "Her mouth twitches, not quite into a smile.", text = "My mother believes I still copy ledgers for a magistrate in the Mage Quarter, and I let her believe it. She sews altar cloths for the Cathedral, and she'd take her needle to my eyes before she'd see me in this cellar. Once a week I eat her mutton and tell her the ledgers are very dull." },
      },
      choices = {
        { text = "What would she do if she found out?", next = "pn_fa_found" },
        { text = "Does she never ask about your work?", next = "pn_fa_ask" },
        { text = "You owe her the truth, whatever it costs.", next = "pn_fa_truth", fx = { align = { honor = 1 } } },
        { text = "Some lies are kinder than the truth.", next = "pn_fa_lie", fx = { align = { honor = -1 } } },
        { text = "Let's leave your mother out of it.", next = "BACK" },
      },
    },
    pn_fa_found = {
      lines = { { id = "pnff_default", text = "Pray for me, I expect, loudly and in public, with half the Cathedral to help her. Then she'd go to Bishop Farthing and beg him to drive the shadow out of me, and he'd have to explain why the guards upstairs look the other way." } },
      choices = {
        { text = "That would be an awkward conversation.", next = "BACK", reply = "For everyone but me. I'd be locked in a vestry at the time." },
        { text = "Something else, then.", next = "BACK" },
      },
    },
    pn_fa_ask = {
      lines = { { id = "pnfa_default", text = "She asks whether I'm eating, and whether the magistrate has found me a husband yet. I tell her he hasn't, which is the one true thing I say to her all week." } },
      choices = {
        { text = "There's a dry wit in you, Porena.", next = "BACK", reply = "The cellar keeps it dry. Damp ruins a sense of humour.", fx = { affinity = 1 } },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    pn_fa_truth = {
      lines = { { id = "pnft_default", text = "Easy to say when you've never had to choose between a mother and a calling. Perhaps you're right, and one day I'll tell her, when I've done something with this power that she can't call wicked. I'm still waiting for that day." } },
      choices = {
        { text = "I hope it comes for you.", next = "BACK" },
        { text = "Let me ask you about another matter.", next = "BACK" },
      },
    },
    pn_fa_lie = {
      lines = { { id = "pnfl_default", text = "Kinder for her, and easier for me, which I'll admit is half the reason. She has her Light and her altar cloths, and I have my circles, and neither of us needs to hold the other's in her hands." } },
      choices = {
        { text = "A sensible arrangement.", next = "BACK", reply = "Sensible is what we do best down here. Mostly.", fx = { affinity = 1 } },
        { text = "I have another question.", next = "BACK" },
      },
    },
    d6_lamb = {
      lines = { { id = "d6_lamb_a", text = "They make nothing of us, which is the point of drinking at the Slaughtered Lamb. The barkeep pours and looks at the wall, and the patrons have their own reasons for not wanting to be seen, so nobody asks why the cellar door is warm." } },
      choices = {
        { text = "A tavern of people who don't ask questions.", next = "BACK", reply = "Exactly that, friend, and the ale's terrible, which keeps the honest drinkers out." },
        { text = "Does anyone ever wander down by mistake?", next = "d6_lamb2" },
        { text = "Let's speak of other things.", next = "BACK" },
      },
    },
    d6_lamb2 = {
      lines = { { id = "d6_lamb2_a", text = "A drunk, now and then, looking for the privy, and he meets Zggi on the stairs and decides he's had enough to drink for one lifetime. It's the most effective temperance sermon in Stormwind, and the Church gets none of the credit." } },
      choices = {
        { text = "That's almost a public service.", next = "BACK" },
        { text = "Ask me what you will. Anything else?", next = "BACK" },
      },
    },
    d6_guards = {
      lines = { { id = "d6_guards_a", text = "They know, and they look the other way, because someone above them told them to. The city learned in two wars what fel can do, and there are men in the Keep who'd rather have it studied under a tavern than learned from orcs on a battlefield." } },
      choices = {
        { text = "The Sanctum would call this reckless.", next = "d6_guards2_g", when = { class = "MAGE" } },
        { text = "So the crown tolerates you.", next = "d6_guards2" },
        { text = "That's enough on the guards.", next = "BACK" },
      },
    },
    d6_guards2 = {
      lines = {
        { id = "d6_guards2_a", text = "Tolerates, yes, the way a man tolerates a dog he isn't sure of, with one hand near a stick. I don't mind, because a crown that watches us is a crown that knows we're useful, and usefulness is the only protection anyone down here has." },
      },
      choices = {
        { text = "Fair point, and a cold one.", next = "BACK", fx = { learn = { "dalaran" } } },
        { text = "I had something else on my mind, Porena.", next = "BACK" },
      },
    },
    d6_guards2_g = {
      lines = {
        { id = "d6_guards2_mage", when = { class = "MAGE" }, text = "The Sanctum calls everything reckless that it didn't think of first. Your Kirin Tor once let a man named Kel'Thuzad study necromancy in their own towers, so forgive me if I don't take my lectures on caution from mages." },
      },
      choices = {
        { text = "Fair point, and a cold one.", next = "BACK", fx = { learn = { "dalaran" } } },
        { text = "I had something else on my mind, Porena.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "I'm Porena, an acolyte of the circle that meets beneath the Slaughtered Lamb. We study what the Church would rather we didn't, and the guards above are kind enough to look the other way." } },
      again = {
        { id = "h_again", text = "Lower your voice; the circles carry sound in ways the Sanctum never taught you." },
        { id = "h_again2", text = "Those walls don't listen, but Zardeth might." },
      },
      choices = {
        { text = "What does the circle study?", next = "study" },
        { text = "Does your family know what you study down here?", next = "pn_family" },
        { text = "Isn't this dangerous?", next = "danger" },
        { text = "How did you join the circle?", next = "x_join" },
        { text = "I'm a warlock. I know the doors downstairs.", next = "x_lock", when = { class = "WARLOCK" } },
        { text = "The Light would see you burn for this.", next = "x_priest", when = { class = "PRIEST" } },
        { text = "What do the drinkers upstairs make of you?", next = "d6_lamb" },
        { text = "Do the city guards know you're down here?", next = "d6_guards" },
        { text = "What are the circles on the floor for?", next = "e3_circles" },
        { text = "I'll leave you to your studies.", next = "END" },
      },
    },
    study = {
      lines = { { id = "s_default", text = "Fel, shadow and the binding of things that dwell beyond the world, the same powers the orcs used to burn this city. We mean to master them for Stormwind's sake, and someone must, or we'll fall to them again." } },
      choices = {
        { text = "Power is a tool. Better ours than theirs.", next = "BACK", reply = "Exactly so. You'd fit in well down here, I think.", fx = { align = { light = -1 } } },
        { text = "That power ruined the orcs. It'll ruin you.", next = "BACK", reply = "The orcs never studied it, they only drank it. We're more careful.", fx = { align = { light = 1 } } },
      },
    },
    danger = {
      lines = { { id = "d_default", text = "Very, which is why we keep the doors locked and the imps fed. Zardeth's imp Zggi bit me twice in my first week, and I learned more from that than from any book." } },
      choices = { { text = "A harsh teacher. Something else.", next = "BACK" } },
    },
    x_join = {
      lines = {
        { id = "x_join_l0", text = "A man in the Mage Quarter lent me a book I shouldn't have read, and when I finished it, he asked if I wanted another. That was Gakin, and the next book came with a key." },
      },
      choices = {
        { text = "What did you learn first?", next = "x_join2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    x_join2 = {
      lines = {
        { id = "x_join2_l0", text = "How to listen, before anything else, because what's on the other side speaks and you must hear only what you mean to. Most of us learned that lesson by hearing too much." },
      },
      choices = {
        { text = "Do you regret it?", next = "x_join3" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    x_join3 = {
      lines = {
        { id = "x_join3_l0", text = "Some nights, yes, when the imps are restless and Zardeth is in a mood. But I'm no clerk now, and I'll never be one again." },
      },
      choices = {
        { text = "Be careful. Something else.", next = "BACK" },
      },
    },
    x_lock = {
      lines = {
        { id = "x_lock_l0", text = "Then you know Gakin by sight, and to bring your own candles. Zggi eats ours." },
      },
      choices = {
        { text = "Noted. Something else.", next = "BACK" },
      },
    },
    x_priest = {
      lines = {
        { id = "x_priest_l0", text = "It might, priest, though the Light hasn't come down these stairs yet to say so. Speak softly, or the others will hear you, and they're less polite than I am." },
      },
      choices = {
        { text = "Watch yourself. Something else.", next = "BACK" },
      },
    },
    e3_circles = {
      lines = {
        { id = "e3_circles_l0", text = "Holding, mostly, and each one was cut by a different hand over the years, so they're older than the tavern above us. The innermost is for imps and such, the middle for anything that answers when you call it by its proper name, and the outer one we don't use." },
        { id = "e3_circles_l1", when = { class = "WARLOCK" }, text = "You'll have stood in circles like them, so you'll see the outer ring's chipped at the north mark. We don't use it, and Gakin won't say why, which tells you more than any answer would." },
      },
      choices = {
        { text = "Why don't you use the outer circle?", next = "e3_circles2" },
        { text = "I'll keep well clear of all three.", next = "BACK" },
      },
    },
    e3_circles2 = {
      lines = {
        { id = "e3_circles2_l0", text = "The last acolyte who did is the reason Gakin keeps the trapdoor bolted and won't speak his name. The chip at the north mark is where whatever he called stepped out, and the stain beside it never quite scrubs away." },
      },
      choices = {
        { text = "Then let it lie. Something else.", next = "BACK" },
        { text = "Your circle should be shut down.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I clerked in the Mage Quarter once. The circle offered more interesting work." } },
    _none = { { id = "tp_none", text = "That isn't something we study down here. Try the library upstairs, in the Mage Quarter." } },
  },
}

-- Zggi: Zardeth's imp beneath the Slaughtered Lamb.
P:NPC {
  key = "sw_zggi", id = TODO_NPC("Zggi"), name = "Zggi", title = "Zardeth's Minion",
  role = "demon", tier = "service",
  communities = { "stormwind" }, temper = { "sly", "gruff" }, values = {},
  notices = { "wonder" },
  impression = {
    first = "It sneers at everyone, and bites the ones it likes.",
    third = "{name} met Zggi, Zardeth's imp, beneath the Slaughtered Lamb.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hah! Zggi remembers you, and Zggi does not hate you as much as the others, which is high praise from Zggi." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You! Zggi remembers you, and Zggi would bite your ankle if Zardeth allowed it." },
    { id = "g_default", text = "What do you want, mortal? Zggi is busy, very busy, doing nothing at all for Zardeth." },
    { id = "g_back", when = { metBefore = true }, text = "You again? Zggi remembers you, and Zggi is not impressed." },
  },
  start = "hello",
  nodes = {
    yfree = {
      lines = {
        { id = "ybswzggi1", text = "Burn everything! No, wait. First Zggi would find a warm place, and then sit, and then burn a few things, only small ones. Then Zggi would go home and tell everyone about the stupid humans and their candles." },
        { id = "ybswzggi2", when = { class = "WARLOCK" }, text = "Do not get ideas, warlock. Zggi knows that look, and Zggi does not like it." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yzardeth = {
      lines = {
        { id = "yswzggi1", text = "Reads, and mutters, and makes Zggi fetch things. Also he sells to the warlocks who come down the stairs, but he says they are all fools, and then he takes their coin. Zggi likes that part." },
        { id = "yswzggi2", when = { class = "WARLOCK" }, text = "Zardeth says you are a fool too. Zggi does not disagree, but Zggi is being polite because you are listening." },
      },
      choices = {
        { text = "Do you like Zardeth?", next = "ylike" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ylike = {
      lines = {
        { id = "yswzggi3", text = "Like? Zggi is bound to him. Zggi does not like or not like. But he once gave Zggi a whole candle for being good, and Zggi kept it under the floor for a month. It was a very nice candle." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Zggi, servant of the great Zardeth, and keeper of his candles, his scrolls and his very bad temper. Speak, and make it worth my while." } },
      again = { { id = "h_again", text = "More questions? Zggi is getting bored, and bored imps set fires." } },
      choices = {
        { text = "What's it like serving Zardeth?", next = "serve" },
        { text = "Where do you come from?", next = "home" },
        { text = "Zardeth never lets you light fires?", next = "x_fire" },
        { text = "Being a servant isn't so bad.", next = "x_stance" },
        { text = "I'm a warlock. Mind your tongue, imp.", next = "x_lock", when = { class = "WARLOCK" } },
        { text = "What does Zardeth do all day?", next = "yzardeth" },
        { text = "What would you do if you were free?", next = "yfree" },
        { text = "Are you eating the acolytes' candles?", next = "e3_candles" },
        { text = "Never mind, imp.", next = "END" },
      },
    },
    serve = {
      lines = { { id = "s_default", text = "Dreadful, wonderful, and very hot, because he never lets me light the fires I want to light. One day he'll slip, and then Zggi will laugh, but for now Zggi fetches candles." } },
      choices = { { text = "I'll warn him you said that. Something else.", next = "BACK" } },
    },
    home = {
      lines = { { id = "h2_default", text = "From somewhere warmer than this damp hole, with fewer humans and more screaming. You wouldn't like it, mortal, but it would like you very much." } },
      choices = { { text = "I'll take your word for it. Something else.", next = "BACK" } },
    },
    x_fire = {
      lines = {
        { id = "x_fire_l0", text = "Never! Only candles, tiny little candles, as if Zggi were a common apprentice. Once Zggi lit the curtains, and Zardeth made Zggi hold a candle for a week." },
      },
      choices = {
        { text = "A whole week?", next = "x_fire2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    x_fire2 = {
      lines = {
        { id = "x_fire2_l0", text = "A whole week, standing, while the acolytes laughed. Zggi remembers each of them, by name and by smell." },
      },
      choices = {
        { text = "What will you do to them?", next = "x_fire3" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    x_fire3 = {
      lines = {
        { id = "x_fire3_l0", text = "Nothing, yet. Zggi is patient, when Zggi has to be, and acolytes always forget to bring their own candles." },
      },
      choices = {
        { text = "I'll warn them. Something else.", next = "BACK" },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "Not so bad? You try it, mortal, with a master who tuts at every little blaze. Zggi would like to see you do better." },
      },
      choices = {
        { text = "A bound servant should obey. That's the bargain.", next = "BACK", reply = "Master talk. Zggi hates you a little now.", fx = { align = { order = 1 } } },
        { text = "Nobody should be bound to serve. You deserve freedom.", next = "BACK", reply = "Freedom! Yes! Zggi would burn the tavern first thing.", fx = { align = { order = -1 } } },
      },
    },
    x_lock = {
      lines = {
        { id = "x_lock_l0", text = "Hmph. Another master type. Zggi will be civil, warlock, but only because Zardeth is listening." },
      },
      choices = {
        { text = "Wise imp. Something else.", next = "BACK" },
      },
    },
    e3_candles = {
      lines = {
        { id = "e3_candles_l0", text = "They are the only fire Zggi is allowed! A candle eaten is a candle burning in Zggi's belly, warm and sweet. The tallow ones taste of pig and the beeswax ones of flowers, and Zggi likes the beeswax best, so Zggi steals those first." },
      },
      choices = {
        { text = "Where do the beeswax ones come from?", next = "e3_candles2" },
        { text = "That's disgusting, imp.", next = "BACK" },
      },
    },
    e3_candles2 = {
      lines = {
        { id = "e3_candles2_l0", text = "A shop in the Trade District, where a little boy sweeps up the drips, Zggi has heard. One night Zggi will go and see, and the boy will have a very interesting story to tell his friends." },
      },
      choices = {
        { text = "Stay out of the Trade District, Zggi. Something else.", next = "BACK" },
        { text = "You'd never get past the guards.", next = "BACK" },
      },
    },
  },
  topics = {
    home = { { id = "ybswzggi3", text = "Somewhere warmer, with more screaming. You would not like it." } },
    zardeth = { { id = "yswzggi4", text = "The great Zardeth. He reads, and mutters, and makes Zggi fetch things." } },
    candle = { { id = "yswzggi5", text = "Zggi once got a whole candle for being good. It was very nice." } },
    background = { { id = "tp_bg", text = "Zggi serves Zardeth. Zggi did not choose to." } },
    _none = { { id = "tp_none", text = "Zggi doesn't know and doesn't care. Go away." } },
  },
}

-- Priestess Tyriona: the disguise Tyrion's spybot wears to carry a message to Lescovar.
P:NPC {
  key = "sw_priestess_tyriona", id = TODO_NPC("Priestess Tyriona"), name = "Priestess Tyriona", gender = "female",
  role = "citizen", tier = "service",
  communities = { "stormwind" }, temper = { "earnest", "brisk" }, values = { "dutiful" },
  notices = { "watch" },
  impression = {
    first = "Her robes fit perfectly, and her blessings sound rehearsed.",
    third = "{name} walked beside \"Priestess Tyriona\", the disguise worn by Tyrion's spybot.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Blessings of the Light upon you again, friend. I find I am quite fond of your company, which a priestess would say." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Blessings of the Light upon you, citizen, though I would rather you walked a little further away from me." },
    { id = "g_default", text = "Blessings of the Light upon you, citizen. I am a priestess, and I am walking to the garden, as priestesses do." },
    { id = "g_quest", when = { questActive = TODO_QUEST("The Attack!") }, text = "Keep close, and say nothing to the guards. A priestess with a bodyguard is perfectly ordinary, I'm told." },
  },
  start = "hello",
  nodes = {
    yscared = {
      lines = {
        { id = "ybswpriestesstyriona1", text = "Terribly. My hands shake in this robe, and I keep forgetting the words. But Tyrion says someone has to act or nobody will, and the Defias will keep their friends in high places for good." },
        { id = "ybswpriestesstyriona2", when = { class = "PRIEST" }, text = "You'll know the words, then. Could you teach me a proper blessing before we reach the garden?" },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yname = {
      lines = {
        { id = "yswpriestesstyriona1", text = "I'd rather not say, not here. Tyrion calls me his priestess, and that's enough for now. I'm a maid in Lord Lescovar's house, if you must know, and I see things a maid shouldn't." },
        { id = "yswpriestesstyriona2", when = { class = "ROGUE" }, text = "You'll understand. A maid can go anywhere and no one looks twice. It's almost like being invisible." },
      },
      choices = {
        { text = "What have you seen?", next = "yseen" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yseen = {
      lines = {
        { id = "yswpriestesstyriona3", text = "Letters with no seals, and men with grey cloaks coming at night. If I go to the guard, they might not believe me, and Lord Lescovar would know who told. Tyrion says we should catch him in the act first." },
      },
      choices = {
        { text = "Go to the guard. Let the law handle it.", next = "BACK", reply = "The right thing, I know. But the guard laughs at maids.", fx = { align = { order = 1 } } },
        { text = "Catch him yourselves. The law won't help you.", next = "BACK", reply = "That's Tyrion's plan. I just hope it works.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Priestess Tyriona, of the Cathedral of Light, and I carry a message for Lord Lescovar. It is a very holy message, and I am not at all made of gears." } },
      again = { { id = "h_again", text = "Is there more? We must walk on, quietly and piously." } },
      choices = {
        { text = "Your disguise is very convincing.", next = "disguise" },
        { text = "What message are you carrying?", next = "message" },
        { text = "Who is Tyrion, really?", next = "x_tyrion" },
        { text = "A real priest would know your blessing is wrong.", next = "x_priest", when = { class = "PRIEST" } },
        { text = "I could help you watch the garden.", next = "x_rogue", when = { class = "ROGUE" } },
        { text = "What's your real name?", next = "yname" },
        { text = "Are you frightened?", next = "yscared" },
        { text = "Where did you get the robe?", next = "e3_robe" },
        { text = "Walk on, then.", next = "END" },
      },
    },
    disguise = {
      lines = { { id = "d_default", text = "Thank you. Tyrion says the guards look at the robe and never at the face, and so far he is right. Please do not mention the ticking." } },
      choices = { { text = "I hear nothing. Something else.", next = "BACK" } },
    },
    message = {
      lines = { { id = "m_default", text = "That Marzon the Silent Blade wishes to meet Lord Lescovar in the garden tonight. Tyrion wants to see who arrives, and so do the people he works for, I'm sure." } },
      choices = {
        { text = "Treachery should be exposed, however it's done.", next = "BACK", reply = "Tyrion says the same, and I am inclined to agree with him, being built by him.", fx = { align = { order = 1 } } },
        { text = "Spying on a noble seems risky business.", next = "BACK", reply = "Risky enough that Tyrion sent me instead of going himself.", fx = { align = { order = -1 } } },
      },
    },
    x_tyrion = {
      lines = {
        { id = "x_tyrion_l0", text = "Tyrion is a squire at the keep, and he has a very good eye for what nobles do when they think nobody's looking. He found these robes in a wash-house, and I'm not to say which one." },
      },
      choices = {
        { text = "How did you get mixed up in helping him?", next = "x_tyrion2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    x_tyrion2 = {
      lines = {
        { id = "x_tyrion2_l0", text = "Honestly? Something is rotten in the House of Nobles, and my friend thinks so too. He asked, and I said yes. The robe is only borrowed, and I'll give it back clean." },
      },
      choices = {
        { text = "What does he suspect?", next = "x_tyrion3" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    x_tyrion3 = {
      lines = {
        { id = "x_tyrion3_l0", text = "That Lord Lescovar meets men he shouldn't, and that the Defias have friends higher than the Stockade. He won't say more, and I don't ask." },
      },
      choices = {
        { text = "Be careful, both of you. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_priest = {
      lines = {
        { id = "x_priest_l0", text = "Oh. Oh dear. Is it the part about the Light and the something? Please, say nothing to the guards, and I'll practice it tonight." },
      },
      choices = {
        { text = "I'll stay quiet. Something else.", next = "BACK" },
      },
    },
    x_rogue = {
      lines = {
        { id = "x_rogue_l0", text = "Would you? Tyrion would be glad, though he'll pretend he had it all in hand. Speak to him at the keep, and tell him the priestess sent you." },
      },
      choices = {
        { text = "I'll find him. Something else.", next = "BACK" },
      },
    },
    e3_robe = {
      lines = {
        { id = "e3_robe_l0", text = "From the Cathedral's laundry, if you must know, where my sister works the mangle. She says it belonged to a priestess who went north with the Argent Dawn, and that I'm to bring it back without a single tear in it." },
      },
      choices = {
        { text = "Does your sister know what it's for?", next = "e3_robe2" },
        { text = "You'd best not tear it, then.", next = "BACK" },
      },
    },
    e3_robe2 = {
      lines = {
        { id = "e3_robe2_l0", text = "She thinks I'm courting a guard and want to look respectable, and I haven't corrected her. If this works and Lescovar is caught, I'll tell her everything, and she'll be furious and proud in about equal measure." },
      },
      choices = {
        { text = "That sounds like a good sister. Something else.", next = "BACK" },
        { text = "Lying to family is a poor habit.", next = "BACK" },
      },
    },
  },
  topics = {
    tyrion = { { id = "yswpriestesstyriona4", text = "A squire at the keep, and my friend. He has a good eye." } },
    lescovar = { { id = "yswpriestesstyriona5", text = "Lord Lescovar. I serve in his house. That's all I'll say." } },
    background = { { id = "tp_bg", text = "I am a priestess. That is all there is to me, really." } },
    _none = { { id = "tp_none", text = "The Light has not revealed that to me, citizen." } },
  },
}

-- Grand Admiral Jes-Tereth: commander of Stormwind's fleet, who keeps her counsel in the keep.
P:NPC {
  key = "sw_grand_admiral_jes_tereth", id = 1750, name = "Grand Admiral Jes-Tereth", gender = "female",
  role = "officer", tier = "quest",
  communities = { "stormwind" }, temper = { "crisp", "proud" }, values = { "duty", "order" },
  notices = { "class", "race" },
  impression = {
    first = "A sharp-eyed admiral in naval blue, who looks at you as if you were a ship that needed refitting.",
    third = "{name} met Grand Admiral Jes-Tereth, who commands Stormwind's fleet, in Stormwind Keep.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, {class}, you have the admiral's attention, and gladly this time. You've proven yourself a sound vessel, and I've few enough of those." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back so soon? Be brief, for I've a fleet to command and little patience for those who waste the admiral's time." },
    { id = "g_default", text = "You have the admiral's attention, {class}, which is not a thing I hand out lightly. Be brief." },
    { id = "g_back", when = { metBefore = true }, text = "Another visit? Have you any reports, or are you merely sightseeing in the keep?" },
  },
  notice = {
    { id = "n_human", cat = "race", when = { race = "Human" }, text = "A Stormwind face. Good; the fleet always needs citizens who know which end of a ship floats." },
  },
  start = "hello",
  nodes = {
    ymiss = {
      lines = {
        { id = "ybswgrandadmiraljestereth1", text = "Every hour I spend in this keep. The smell of tar, the noise of gulls, the feel of a deck in a storm. Here I have paper and nobles, and neither of them can be trimmed to the wind." },
        { id = "ybswgrandadmiraljestereth2", when = { class = { "WARRIOR", "HUNTER" } }, text = "I see someone who would rather be out there too. Do not let them chain you to a desk." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ysea = {
      lines = {
        { id = "yswgrandadmiraljestereth1", text = "In the harbours of Stormwind, before the First War, on a fishing boat out of the old port. When the orcs burned the city I took the last boat out to Lordaeron with refugees. That was my first command." },
        { id = "yswgrandadmiraljestereth2", when = { race = "Human" }, text = "You may have had family on those boats. Many did. I remember every face." },
      },
      choices = {
        { text = "What do you remember of it?", next = "yremember" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    yremember = {
      lines = {
        { id = "yswgrandadmiraljestereth3", text = "A child who would not stop crying, and a mother who would not stop singing to her. We made landfall at Southshore after nine days, and every soul aboard was alive. It is the only thing I'm proud of." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yneed = {
      lines = {
        { id = "yswgrandadmiraljestereth4", text = "Ships, timber and sailors who will not desert to the Bloodsails for better pay. The nobles want the fleet to protect their trade, and the commons want it to protect their coasts. I cannot do both." },
      },
      choices = {
        { text = "Protect the coasts. The people come first.", next = "BACK", reply = "I agree, but the nobles control the purse. We shall see.", fx = { align = { order = 1 } } },
        { text = "Protect the trade. Gold builds the fleet.", next = "BACK", reply = "A practical answer, and one the House of Nobles would approve. Not one I like.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Grand Admiral Jes-Tereth, and I command Stormwind's fleet. Since Lordaeron fell and Kul Tiras withdrew, the Alliance's seas are largely ours to guard." } },
      again = { { id = "h_again", text = "Anything further? The harbour reports are waiting." }, { id = "h_again2", text = "Proceed. My time is the fleet's, so make it count." } },
      choices = {
        { text = "What threatens the seas?", next = "threats" },
        { text = "What happened to Kul Tiras?", next = "kultiras" },
        { text = "I'd like to serve in the fleet.", next = "serve", when = { class = "WARRIOR" } },
        { text = "Commanding from a keep seems odd.", next = "keep" },
        { text = "Where did you first go to sea?", next = "ysea" },
        { text = "What does the fleet need most?", next = "yneed" },
        { text = "I'd serve the fleet if called.", next = "BACK", when = { race = "Human" }, reply = "In time, the call will come. Stormwind's coast is longer than it was, and its sailors fewer." },
        { text = "Do you ever miss the sea?", next = "ymiss" },
        { text = "How do you fight the Bloodsails with so few ships?", next = "e3_bloodsail" },
        { text = "Who builds your ships, with Kul Tiras gone?", next = "q7_ships" },
        { text = "You look at me as if I needed refitting.", next = "q7_aboard" },
        { text = "I'll take my leave, admiral.", next = "END" },
      },
    },
    threats = {
      lines = { { id = "t_default", text = "The Bloodsail Buccaneers prey on every merchant from here to Booty Bay, and the Defias have friends in the docks. The Horde has ships of its own now, too, which is new and unwelcome." } },
      choices = {
        { text = "Pirates should hang, every one.", next = "BACK", reply = "The admiralty agrees, and we hang them when we can catch them.", fx = { align = { order = 1 } } },
        { text = "Some pirates are just hungry sailors.", next = "BACK", reply = "Hungry sailors do not sink merchantmen for sport. Do not romanticise them.", fx = { align = { order = -1 } } },
      },
    },
    kultiras = {
      lines = { { id = "k_default", text = "Admiral Proudmoore sailed to Kalimdor to destroy the Horde and died at Theramore, at his own daughter's doing, some say. Kul Tiras has drawn into itself since, mourning, and left the rest of us to guard the seas." } },
      choices = {
        { text = "Did Jaina betray her father?", next = "jaina" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    jaina = {
      lines = { { id = "j_default", text = "That is a question I will not answer in the king's keep. She chose peace with the orcs, and her father chose war, and only one of them is still alive." } },
      choices = { { text = "Understood. Something else.", next = "BACK" } },
    },
    serve = {
      lines = { { id = "s_default", text = "The fleet always needs strong arms, but it needs sailors more than warriors. Speak to the harbour masters, learn to tie a knot, and come back when you can tell port from starboard." } },
      choices = { { text = "I'll learn. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    keep = {
      lines = { { id = "kp_default", text = "The fleet is commanded from where the decisions are made, and decisions are made here. I would rather be on a deck, believe me, but the regent's council does not convene at sea." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK" } },
    },
    e3_bloodsail = {
      lines = {
        { id = "e3_bloodsail_l0", text = "With convoys, patience and informers in Booty Bay, who are cheaper than warships and only somewhat less reliable. A merchant who sails alone south of Westfall these days is either very brave or very foolish, and the sea does not much care which." },
      },
      choices = {
        { text = "Informers in Booty Bay? The goblins sell to everyone.", next = "e3_bloodsail2" },
        { text = "Convoys are slow, though.", next = "BACK" },
      },
    },
    e3_bloodsail2 = {
      lines = {
        { id = "e3_bloodsail2_l0", text = "Precisely why I pay them, and why I assume the Bloodsails pay them too. One learns to read the information for what it leaves out, which is a skill I acquired on deck and have found invaluable in this keep." },
      },
      choices = {
        { text = "The court and the sea are much alike. Something else.", next = "BACK" },
        { text = "Paying pirates' friends seems dishonourable.", next = "BACK" },
      },
    },
    q7_ships = {
      lines = {
        { id = "q7_ships_l0", text = "Our own yards, slowly, with Elwynn oak and shipwrights who learned their trade under Kul Tiran masters before the withdrawal. A frigate takes two years to build, and the House of Nobles debates each one for three." },
      },
      choices = {
        { text = "Is Elwynn oak good enough?", next = "q7_ships2" },
        { text = "Nobles debating ships they'll never sail. Typical.", next = "BACK", reply = "Your words, not mine, though I shall not correct them." },
      },
    },
    q7_ships2 = {
      lines = {
        { id = "q7_ships2_l0", text = "Good, but young. The finest timber in the kingdom grows in Duskwood, where nobody will cut it now, and my request to fell it under armed guard has been under consideration for eleven months." },
      },
      choices = {
        { text = "Duskwood's woods are dangerous for any crew.", next = "BACK" },
        { text = "Eleven months. I'll not ask how long the next takes.", next = "BACK" },
      },
    },
    q7_aboard = {
      lines = {
        { id = "q7_aboard_l0", text = "Perhaps you do. Tell me, have you ever been aboard a ship in open water?" },
      },
      choices = {
        { text = "Yes, the crossing from Menethil to Auberdine.", next = "q7_aboard2", reply = "A gentle run in summer and a cruel one in winter, as you may have learned." },
        { text = "Only to come here from Auberdine.", next = "q7_aboard2", when = { race = "NightElf" }, reply = "Even so, you've crossed more sea than most of this court ever will." },
        { text = "The goblin boats, Booty Bay to Ratchet.", next = "q7_aboard2", when = { minLevel = 30 }, reply = "On goblin decks? Then you are braver than you look, and you look fairly brave." },
        { text = "Never, and I'd rather keep it that way.", next = "q7_aboard2", fx = { trait = { cautious = 1 } }, reply = "An honest answer, and the sea would respect it." },
      },
    },
    q7_aboard2 = {
      lines = {
        { id = "q7_aboard2_l0", text = "A sailor learns first that the sea doesn't care for rank, and I would give a great deal to take the whole regent's council past the breakwater in a squall for one afternoon. They would vote very differently on the fleet afterwards, I assure you." },
      },
      choices = {
        { text = "I'd pay to watch that voyage.", next = "BACK" },
        { text = "The sea teaches what councils can't. Something else.", next = "BACK" },
      },
    },
  },
  topics = {
    bloodsail = { { id = "yswgrandadmiraljestereth5", text = "The Bloodsail Buccaneers. Pirates who prey on our merchants. We hang them when we catch them." } },
    southshore = { { id = "yswgrandadmiraljestereth6", text = "Where I first made landfall with refugees. I remember every face." } },
    background = { { id = "tp_bg", text = "A sailor since childhood, an admiral by merit, and a reluctant courtier by necessity." } },
    _none = { { id = "tp_none", text = "That is outside my jurisdiction. Ask the harbour master." } },
  },
}

-- Captain Dirgehammer: the dwarven officer in the Champions' Hall who outfits the Alliance's ranked soldiers.
P:NPC {
  key = "sw_captain_dirgehammer", id = 12777, name = "Captain Dirgehammer", gender = "male",
  role = "quartermaster", tier = "service",
  temper = { "gruff", "proud" }, values = { "honor", "alliance" },
  notices = { "class" },
  impression = {
    first = "A grizzled dwarven captain who judges a soldier by the dents in their armour.",
    third = "{name} spoke with Captain Dirgehammer in Stormwind's Champions' Hall.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye've earned a few more ranks, I see! Come in; I've a fine set o' plate that suits ye." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Rank's rank, an' I'll outfit ye, but I'll nae be pleased about it." },
    { id = "g_default", text = "Welcome to the Champions' Hall, {class}. Only those who've earned rank against the Horde trade with me." },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Earned a few more ranks, have ye?" },
  },
  start = "hello",
  nodes = {
    yoff = {
      lines = {
        { id = "ybswcaptaindirgehammer1", text = "Drink at the Pig an' Whistle an' argue wi' the human veterans about who won the Second War. They say Lothar, I say Ironforge's rifles, an' we both buy rounds till nobody remembers the question." },
        { id = "ybswcaptaindirgehammer2", when = { race = "Dwarf" }, text = "Same as any dwarf, {g:lad|lass}. Ale an' argument. Ye'll join me one night, an' bring yer own tankard." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yfriend = {
      lines = {
        { id = "yswcaptaindirgehammer1", text = "Brannoc Stoneheart, a rifleman from Dun Morogh, who could shoot the wings off a fly at a hundred paces. A Frostwolf axe found him in the snow while he was reloadin', and I carried him back to Dun Baldar on me own back." },
      },
      choices = {
        { text = "Do you hate the Frostwolves for it?", next = "yhate" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yhate = {
      lines = {
        { id = "yswcaptaindirgehammer2", text = "Aye, some days. Other days I think they're defendin' their home, same as we'd defend ours. Brannoc would've said the same, curse him. What would ye say?" },
      },
      choices = {
        { text = "They're defending their home. Honour that, even in battle.", next = "BACK", reply = "Aye, that's Brannoc talkin' through ye. I'll drink to him tonight.", fx = { align = { honor = 1 } } },
        { text = "The Horde is the enemy. Show them no mercy.", next = "BACK", reply = "That's the soldier's creed, right enough. Brannoc'd have laughed at ye, but he'd have agreed.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Captain Dirgehammer, quartermaster o' the Alliance's best armour. I hand it out to those who've proven themselves in the battlegrounds, an' nobody else." } },
      again = { { id = "h_again", text = "Anythin' else? I've armour to polish." } },
      choices = {
        { text = "How do I earn your armour?", next = "earn" },
        { text = "What's a dwarf doing in Stormwind's hall?", next = "dwarf" },
        { text = "How long did you fight in Alterac?", next = "x_av" },
        { text = "A dwarf runs the Alliance armoury? Proper.", next = "x_dw", when = { race = "Dwarf" } },
        { text = "I'm a paladin. Will your armour bear the Light?", next = "x_pal", when = { class = "PALADIN" } },
        { text = "Who was the friend you lost?", next = "yfriend" },
        { text = "What do you do when you're off duty?", next = "yoff" },
        { text = "How do you fit armour to so many different soldiers?", next = "e3_fitting" },
        { text = "Farewell, captain.", next = "END" },
      },
    },
    earn = {
      lines = { { id = "e_default", text = "Fight the Horde in Warsong Gulch, Arathi Basin an' Alterac Valley, an' climb the ranks. The higher ye climb, the finer the gear I'll let ye wear." } },
      choices = {
        { text = "The Horde must be fought at every turn.", next = "BACK", reply = "Aye, that's the spirit! The battlegrounds are waitin'.", fx = { align = { order = 1 } } },
        { text = "I'd rather we had peace with them.", next = "BACK", reply = "Peace, is it? Tell that to the Horde when they're at yer throat.", fx = { align = { order = -1 } } },
      },
    },
    dwarf = {
      lines = { { id = "d_default", text = "Look around ye! Dwarves make the best armour, an' the best soldiers, an' the humans know it. Besides, somebody has tae keep this hall in order." } },
      choices = {
        { text = "The humans might disagree.", next = "humans" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    humans = {
      lines = { { id = "hu_default", text = "Let 'em! They can argue with me after they've stood in Alterac's snow as long as I have." } },
      choices = { { text = "Fair point. Something else.", next = "BACK" } },
    },
    x_av = {
      lines = {
        { id = "x_av_l0", text = "Long enough tae lose two toes tae frost an' a good friend tae a Frostwolf axe. I came back wi' a limp an' a lot o' opinions on armour that fits in the cold." },
      },
      choices = {
        { text = "What makes armour fit for cold?", next = "x_av2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_av2 = {
      lines = {
        { id = "x_av2_l0", text = "Padding, an' no' too much iron touchin' skin. Plate gets cold enough in Alterac tae take yer flesh off when ye unbuckle, an' I've seen it." },
      },
      choices = {
        { text = "And that's why you check the rank?", next = "x_av3" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    x_av3 = {
      lines = {
        { id = "x_av3_l0", text = "Aye, because a soldier who's earned it has been out there an' knows how tae wear it. Give the best gear tae a fresh recruit, an' he'll die in it lookin' grand." },
      },
      choices = {
        { text = "Fair reasoning. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_dw = {
      lines = {
        { id = "x_dw_l0", text = "Proper is right! The humans are good folk, but ask one tae rivet a pauldron an' ye'll see why I'm here. Earn yer rank, {g:lad|lass}, an' I'll fit ye like a king." },
      },
      choices = {
        { text = "I'll earn it. Something else.", next = "BACK" },
      },
    },
    x_pal = {
      lines = {
        { id = "x_pal_l0", text = "It'll bear whatever ye put in it, paladin, Light or ale. I've fitted half the Silver Hand in my day, an' none came back complainin'." },
      },
      choices = {
        { text = "Good to hear. Something else.", next = "BACK" },
      },
    },
    e3_fitting = {
      lines = {
        { id = "e3_fitting_l0", text = "By measurin' every one o' them twice an' trustin' none o' their answers, for every soldier lies about the size o' their chest. A gnome came in last month wantin' plate for her shoulders an' her shoulders were the size o' my fist." },
      },
      choices = {
        { text = "What did you make her?", next = "e3_fitting2" },
        { text = "Soldiers do exaggerate.", next = "BACK" },
      },
    },
    e3_fitting2 = {
      lines = {
        { id = "e3_fitting2_l0", text = "A wee set o' pauldrons wi' her guild's mark on them, an' she cried when she saw them, an' I'll deny it if ye tell anyone I nearly did too. Rank's rank, whatever size it comes in." },
        { id = "e3_fitting2_l1", when = { race = "Gnome" }, text = "A wee set o' pauldrons wi' her guild's mark on them, an' she cried when she saw them. Ye'll get the same care, {g:lad|lass}, rank's rank, whatever size it comes in." },
      },
      choices = {
        { text = "That's good work, Captain. Something else.", next = "BACK" },
        { text = "I won't tell a soul.", next = "BACK" },
      },
    },
  },
  topics = {
    pig_and_whistle = { { id = "ybswcaptaindirgehammer3", text = "Best ale in the city, which isnae sayin' much. Still, it's where the veterans drink." } },
    alterac = { { id = "yswcaptaindirgehammer3", text = "Snow an' blood an' Frostwolves. I left two toes and a friend there." } },
    brannoc = { { id = "yswcaptaindirgehammer4", text = "Brannoc Stoneheart. The finest shot in Dun Morogh. I miss him." } },
    background = { { id = "tp_bg", text = "A soldier o' Ironforge an' quartermaster o' the Alliance. Simple as that." } },
    _none = { { id = "tp_none", text = "Not my business, {g:lad|lass}. Mine's armour." } },
  },
}

-- Stormwind City Guard: the soldiers who patrol the city's districts and give directions.
P:NPC {
  key = "sw_stormwind_city_guard", id = 68, name = "Stormwind City Guard", gender = "male",
  role = "guard", tier = "service",
  communities = { "stormwind" }, temper = { "steady", "proud" }, values = { "duty", "order" },
  notices = { "race", "class" },
  impression = {
    first = "A city guard in polished plate and a blue tabard stands his post, eyes on the crowd.",
    third = "{name} spoke with one of the Stormwind City Guard.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hail, friend. You've done right by this place, and the watch knows it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Keep the peace and keep moving, citizen, because I'll be watching." },
    { id = "g_default", text = "Welcome to Stormwind, citizen. Mind the canals, keep the peace, and ask if you've lost your way." },
  },
  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" }, text = "It's a fine thing to see a {g:son|daughter} of Ironforge in the city. The tram to your folk runs from the Dwarven District, if you're homesick." },
    { id = "n_pal", cat = "class", when = { class = "PALADIN" }, text = "Light be with you, {class}. The Cathedral of Light is in the square to the north, but I expect you know that better than I do." },
  },
  start = "hello",
  nodes = {
    yvarian = {
      lines = {
        { id = "ybswstormwindcityguard1", text = "None that reaches a guard's ears. He went to a peace summit and never arrived, and the court says he'll return any day. They've been saying it for a long while now, and the boy king looks smaller every time I see him." },
        { id = "ybswstormwindcityguard2", when = { race = "Human" }, text = "You'll have heard the same rumours I have, I expect. I don't believe half of them, and the other half I'd rather not." },
      },
      choices = {
        { text = "The guard's job is to keep the peace, whatever it takes.", next = "BACK", reply = "It's what the tabard's for, citizen, and we wear it proudly.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "Stormwind would manage fine without the guard poking its nose in.", next = "BACK", reply = "Tell that to the Defias, citizen, because they'd thank you for it.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yserved = {
      lines = {
        { id = "yswstormwindcityguard1", text = "Six years, since the walls were finished and the new guard was formed. I was a stonemason's apprentice before that, and I worked on these very walls. I've a few friends who went Defias after they weren't paid." },
        { id = "yswstormwindcityguard2", when = { race = "Dwarf" }, text = "The dwarves helped build these walls too. Some of them didn't get paid either, and some went home angry." },
      },
      choices = {
        { text = "Do you understand them?", next = "yunderstand" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    yunderstand = {
      lines = {
        { id = "yswstormwindcityguard3", text = "Some days. They built the city and got nothing, and they had every right to be angry. But they kill farmers in Westfall now, and that's not right either." },
      },
      choices = {
        { text = "They're outlaws now. The law must stop them.", next = "BACK", reply = "I tell myself the same every morning when I put on this tabard.", fx = { align = { order = 1 } } },
        { text = "They were wronged first. The nobles share the blame.", next = "BACK", reply = "Keep your voice down, but aye, I think so too.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yworst = {
      lines = {
        { id = "yswstormwindcityguard4", text = "Telling people no. No, you can't go in the keep. No, the king isn't seeing petitioners. No, we don't know when the regent will hear your case. You'd be surprised how many people hate a guard for saying no." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I'm with the Stormwind City Guard, and we keep order from the Trade District to the keep. Need directions to a trainer, the bank or the auction house, or is there something else on your mind?" } },
      again = { { id = "h_again", text = "Make it quick; the square doesn't watch itself." } },
      choices = {
        { text = "I need directions.", next = "BUSINESS" },
        { text = "How is the city holding up?", next = "city" },
        { text = "Who rules Stormwind now?", next = "rule" },
        { text = "Seen any trouble today?", next = "x_trouble" },
        { text = "I'm a dwarf. How do the guards treat my kin?", next = "x_dw", when = { race = "Dwarf" } },
        { text = "How long have you served?", next = "yserved" },
        { text = "What's the worst part of the job?", next = "yworst" },
        { text = "Do you have family in the city?", next = "BACK", when = { race = "Human" }, reply = "A wife in Old Town and two boys who want to be guards. I tell them to be bakers. They don't listen." },
        { text = "Is there any word of King Varian?", next = "yvarian" },
        { text = "Do many people ask you the way?", next = "e3_lost" },
        { text = "Thank you, guard.", next = "END" },
      },
    },
    city = {
      lines = { { id = "c_default", text = "The walls are new and the streets are clean, but the Defias have hands in the city too, and the Stonemasons haven't forgotten they were never paid for rebuilding it. We keep the peace, but we hear the grumbling every day." } },
      choices = {
        { text = "The stonemasons were wronged.", next = "BACK", reply = "Maybe so, but murder on the roads doesn't put it right.", fx = { align = { order = -1 } } },
        { text = "Outlaws are outlaws, whatever their grievance.", next = "BACK", reply = "That's how the law sees it, and I'm with the law.", fx = { align = { order = 1 } } },
      },
    },
    rule = {
      lines = { { id = "r_default", text = "Young King Anduin sits the throne while his father is missing, with Highlord Bolvar Fordragon as regent and Lady Katrana Prestor at his side. Bolvar's a good man, and I'd follow him anywhere, though I hear things about the court that make me glad I'm on the street." } },
      choices = {
        { text = "What sort of things?", next = "court" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    court = {
      lines = { { id = "co_default", text = "Nothing a guard should repeat, and nothing I could prove besides. Just that a good deal of what Lady Prestor wants, the House of Nobles seems to want too." } },
      choices = { { text = "I'll keep my ears open. Something else.", next = "BACK" } },
    },
    x_trouble = {
      lines = {
        { id = "x_trouble_l0", text = "A pickpocket in the Trade District this morning, and a brawl at the Pig and Whistle last night. Quiet, for Stormwind." },
      },
      choices = {
        { text = "Who was the pickpocket?", next = "x_trouble2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    x_trouble2 = {
      lines = {
        { id = "x_trouble2_l0", text = "A boy from the canals, no older than twelve, who'd been paid to do it by a man in a grey cloak. We let the boy go and went looking for the cloak, but he's gone." },
      },
      choices = {
        { text = "Keep looking. Something else.", next = "BACK" },
      },
    },
    x_dw = {
      lines = {
        { id = "x_dw_l0", text = "Fair enough, mostly, though a few of the lads grumble about dwarves drinking the taverns dry. If anyone gives you trouble, ask for the sergeant." },
      },
      choices = {
        { text = "I will. Something else.", next = "BACK" },
      },
    },
    e3_lost = {
      lines = {
        { id = "e3_lost_l0", text = "Every hour, citizen, and mostly it's the same three places: the bank, the Deeprun Tram, and wherever their friend said to meet them. The dwarves want the Dwarven District, the night elves want the Park, and the farmers from Westfall want to know where they can sleep." },
      },
      choices = {
        { text = "Where do you send the Westfall farmers?", next = "e3_lost2" },
        { text = "I'd want the bank first, too.", next = "BACK" },
      },
    },
    e3_lost2 = {
      lines = {
        { id = "e3_lost2_l0", text = "To the Cathedral, where the priests run a soup kitchen and keep a few cots, and to the Pig and Whistle after, where Reese Langston sometimes knows of a room. It's not much, but it's better than the canal steps." },
      },
      choices = {
        { text = "That's kind of you. Something else.", next = "BACK" },
        { text = "The crown should do more for them.", next = "BACK" },
      },
    },
  },
  topics = {
    varian = { { id = "ybswstormwindcityguard3", text = "The king. Missing. The court says he'll be back. I hope they're right." } },
    defias = { { id = "yswstormwindcityguard5", text = "The Defias Brotherhood. They were stonemasons once, some of them my friends." } },
    walls = { { id = "yswstormwindcityguard6", text = "I helped build them. Six years ago, as an apprentice." } }, _none = { { id = "tp_none", text = "Couldn't say, citizen. Try the Pig and Whistle, they gossip about everything there." } } },
}

-- Jesper — Hallow's End Treats for Jesper!
P:NPC {
  key = "event_jesper", id = TODO_NPC("Jesper"), name = "Jesper",
  role = "child", tier = "quest",
  impression = {
    first = "His pillow hides a paper bag folded very flat.",
    third = "{name} spoke with Jesper.",
  },
  greetings = {
    { id = "g_first", text = "The others are out tricking the innkeepers and I'm stuck here." },
    { id = "g_back", when = { metBefore = true }, text = "You came back! Did you see anything good on the way?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "The others are out tricking the innkeepers and I'm stuck here. If you went in my place you could tell me what they made you do." },
        { id = "h_return", when = { metBefore = true }, text = "Tell me what everybody's wearing outside. I can only see the tops of their hats from here." },
      },
      again = { { id = "h_again", text = "I can keep talking if you can." }, { id = "h_more", text = "What else do you want to know?" } },
      choices = {
        { text = "Where do I start?", next = "detail" },
        { text = "Are you feeling poorly?", next = "place" },
        { text = "What's the bag for?", next = "story" },
        { text = "How will you divide up the nougat?", next = "closer", when = { questActive = TODO_QUEST("Hallow's End Treats for Jesper!") } },
        { text = "I'll see you later.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Right here in Stormwind, at the inn. Then there's Ironforge and Darnassus, and you have to see Talvash del Kissel too." } },
      choices = {
        { text = "Does Talvash keep an inn?", next = "more" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Only when I get up. When I lie still and think about sweets I feel heaps better." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "I'm saving half for the little ones. I drew a line down the middle so I won't forget." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "He's a gnome in Ironforge. Someone said he gives out gumdrops and I thought you'd want to know." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll see you later.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "You pull on one end and I pull on the other. I'll let you choose first if it breaks crooked." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I'll see you later.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've never heard of that. Is it far from here?" } } },
}

-- Lieutenant Jocryn Heldric — Dearest Colara,
P:NPC {
  key = "event_lieutenant_jocryn_heldric", id = TODO_NPC("Lieutenant Jocryn Heldric"), name = "Lieutenant Jocryn Heldric",
  role = "questgiver", tier = "quest",
  impression = {
    first = "The pen sits awkwardly in a swordsman's grip.",
    third = "{name} spoke with Lieutenant Jocryn Heldric.",
  },
  greetings = {
    { id = "g_first", text = "I've written to Colara Dean." },
    { id = "g_back", when = { metBefore = true }, text = "Have you been to the bank since we spoke?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I've written to Colara Dean. Could you deliver it before I think of another improvement?" },
        { id = "h_return", when = { metBefore = true }, text = "You needn't salute. I'd rather hear what happened at the bank." },
      },
      again = { { id = "h_again", text = "We can speak freely here." }, { id = "h_more", text = "Did I forget something?" } },
      choices = {
        { text = "What needs improving?", next = "detail" },
        { text = "Where's Colara?", next = "place" },
        { text = "Do you always write so neatly?", next = "story" },
        { text = "Anything to add in person?", next = "closer", when = { questActive = TODO_QUEST("Dearest Colara,") } },
        { text = "I'll leave you to it.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I signed it with my rank. Now it reads like an order to appear before the watch." } },
      choices = {
        { text = "How did you address her?", next = "more" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "She'll be outside the Stormwind bank. You could walk there in less time than I've spent on the first line." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "A blurred name on a duty roster can cost a man his night off. I learned that lesson early." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "I began with Dearest Colara. I hope that makes up for the lieutenant at the bottom." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll leave you to it.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "If she laughs at the signature, tell her she's free to call me Jocryn." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I'll leave you to it.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I haven't given it a moment's thought today." } } },
}

-- Colara Dean — Dearest Colara,
P:NPC {
  key = "event_colara_dean", id = TODO_NPC("Colara Dean"), name = "Colara Dean",
  role = "questgiver", tier = "quest",
  impression = {
    first = "She reads each signature before unfolding the letter.",
    third = "{name} spoke with Colara Dean.",
  },
  greetings = {
    { id = "g_first", text = "If you've brought another letter, give me a moment to finish this one." },
    { id = "g_back", when = { metBefore = true }, text = "There you are. Has there been any word?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "If you've brought another letter, give me a moment to finish this one. I like to hear the writer's voice in my head." },
        { id = "h_return", when = { metBefore = true }, text = "I was wondering when that familiar step would reach the bank again." },
      },
      again = { { id = "h_again", text = "Go on, I'm listening." }, { id = "h_more", text = "You can ask me, if you like." } },
      choices = {
        { text = "Can you tell who wrote it?", next = "detail" },
        { text = "Why wait by the bank?", next = "place" },
        { text = "Will you answer them all?", next = "story" },
        { text = "Would you like some privacy?", next = "closer", when = { questActive = TODO_QUEST("Dearest Colara,") } },
        { text = "I wish you luck.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Sometimes before I open it. One arrived so neatly folded I felt quite wicked breaking the seal." } },
      choices = {
        { text = "And the creased ones?", next = "more" },
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Every second person in Stormwind passes this way sooner or later. It saves the messengers a long search." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Of course. Imagine gathering the courage to write and hearing nothing back." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "Those have usually been carried next to somebody's heart. I like them just as much." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I wish you luck.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Just long enough to read the first line twice. That's usually the one they worked hardest on." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I wish you luck.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I wouldn't trust the gossip going round today." } } },
}

-- Aristan Mottar — Dangerous Love
P:NPC {
  key = "event_aristan_mottar", id = TODO_NPC("Aristan Mottar"), name = "Aristan Mottar",
  role = "questgiver", tier = "quest",
  impression = {
    first = "He's comparing two cards against the light.",
    third = "{name} spoke with Aristan Mottar.",
  },
  greetings = {
    { id = "g_first", text = "Have you noticed how the guards are behaving?" },
    { id = "g_back", when = { metBefore = true }, text = "There you are. Has there been any word?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Have you noticed how the guards are behaving? Half the watch seems to have fallen in love on the same morning." },
        { id = "h_return", when = { metBefore = true }, text = "I've been watching the guard since we spoke. One of them just gave his lunch to a pigeon." },
      },
      again = { { id = "h_again", text = "Go on, I'm listening." }, { id = "h_more", text = "You can ask me, if you like." } },
      choices = {
        { text = "What would convince you?", next = "detail" },
        { text = "Who could examine it?", next = "place" },
        { text = "Where are the bottles coming from?", next = "story" },
        { text = "Do you need the guard's name?", next = "closer", when = { questActive = TODO_QUEST("Dangerous Love") } },
        { text = "I wish you luck.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "A card from a Stormwind guard. I want to see whether there's something on the paper." } },
      choices = {
        { text = "What am I looking for?", next = "more" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Morgan Pestle understands scents and mixtures. He'll want to compare the perfume with the cologne." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Start at the Gilded Rose. Innkeeper Allison knows who delivers her stock." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "Hold it by a corner. If you can smell it at arm's length, that's the sort I mean." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I wish you luck.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Keep that to yourself. Whoever wrote it deserves a little dignity." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I wish you luck.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I wouldn't trust the gossip going round today." } } },
}

-- Evert Sorisam — The Source Revealed
P:NPC {
  key = "event_evert_sorisam", id = TODO_NPC("Evert Sorisam"), name = "Evert Sorisam",
  role = "questgiver", tier = "quest",
  impression = {
    first = "His sleeves smell faintly of expensive cologne.",
    third = "{name} spoke with Evert Sorisam.",
  },
  greetings = {
    { id = "g_first", text = "If Allison sent you about the scent, do mind where you put that bottle." },
    { id = "g_back", when = { metBefore = true }, text = "There you are. Has there been any word?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "If Allison sent you about the scent, do mind where you put that bottle. A drop on silk lasts forever." },
        { id = "h_return", when = { metBefore = true }, text = "The smell is still in the silk, if you can believe it. I've aired it twice." },
      },
      again = { { id = "h_again", text = "Go on, I'm listening." }, { id = "h_more", text = "You can ask me, if you like." } },
      choices = {
        { text = "Where did it come from?", next = "detail" },
        { text = "Where is he now?", next = "place" },
        { text = "Have you worn any?", next = "story" },
        { text = "How will I recognise him?", next = "closer", when = { questActive = TODO_QUEST("The Source Revealed") } },
        { text = "I wish you luck.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "An apothecary named Staffron Lerent supplied it. I took him at his word about the strength." } },
      choices = {
        { text = "What exactly did he promise?", next = "more" },
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Look beyond Ravenholdt Manor, up in the hills. He favours a little distance from his customers." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "I spilled some on a cuff. Three people followed me home and one of them asked for the cuff." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "He said my customers would come back for more. He was quite right about that." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I wish you luck.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Ask for Lerent by name. I doubt you'll find two apothecaries hiding behind the same manor." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I wish you luck.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I wouldn't trust the gossip going round today." } } },
}

-- Elder Hammershout — Hammershout the Elder
P:NPC {
  key = "road_elder_hammershout", id = TODO_NPC("Elder Hammershout"), name = "Elder Hammershout",
  role = "elder", tier = "quest",
  impression = {
    first = "Each syllable rings like a hammer blow.",
    third = "{name} paid respects to Elder Hammershout.",
  },
  greetings = {
    { id = "g_first", text = "I'd meant to speak softly for once, but the masons of Stormwind left me such fine walls for an echo." },
    { id = "g_back", when = { metBefore = true }, text = "Aye, I know that step. Come closer to the light." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I'd meant to speak softly for once, but the masons of Stormwind left me such fine walls for an echo." },
        { id = "h_return", when = { metBefore = true }, text = "I had best keep my voice down this time. I think I woke a child on the other side of the wall." },
      },
      again = { { id = "h_again", text = "An old stone has a tale or two left in it." }, { id = "h_more", text = "Ask away while the lanterns burn." } },
      choices = {
        { text = "What did you shout in life?", next = "detail" },
        { text = "What is a Coin of Ancestry worth?", next = "place" },
        { text = "What if I knew none of my ancestors?", next = "story" },
        { text = "May I kneel here a moment?", next = "closer", when = { class = "PALADIN" } },
        { text = "I'll remember you, Elder.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The count for the hammermen. Get six arms moving together and a block as big as a house will split clean." } },
      choices = {
        { text = "Did anyone ever miss a beat?", next = "more" },
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "In Moonglade, the Starsongs will show you the festival goods they keep for those who have honoured the elders." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Someone carried you when you were small. Start there, and leave a little room beside the fire for the names you never learned." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "The youngest would rush ahead, so I taught them to sing the count. Nobody wants to spoil a good chorus." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll remember you, Elder.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Rest your shield against the earth as well. Your arm deserves a moment of peace." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll remember you, Elder.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Even a long life leaves a few mysteries." } } },
}

-- Officer Maloof — One Commendation Signet
P:NPC {
  key = "event_officer_maloof", id = TODO_NPC("Officer Maloof"), name = "Officer Maloof",
  title = "Stormwind Commendations", role = "questgiver", tier = "quest",
  impression = {
    first = "He mouths the letters as he writes.",
    third = "{name} spoke with Officer Maloof.",
  },
  greetings = {
    { id = "g_first", text = "Come to have your service to Stormwind recorded?" },
    { id = "g_back", when = { metBefore = true }, text = "Back from the supply lines already?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Come to have your service to Stormwind recorded? I'll make room on this page beside the last company out." },
        { id = "h_return", when = { metBefore = true }, text = "Back to find your name in the book? I can turn straight to it." },
      },
      again = { { id = "h_again", text = "Go on, I can count and listen." }, { id = "h_more", text = "Mind the stacks behind you." } },
      choices = {
        { text = "Are they all soldiers?", next = "detail" },
        { text = "How many can I turn in?", next = "place" },
        { text = "How do I earn a commendation?", next = "story" },
        { text = "Do you remember me?", next = "closer", when = { metBefore = true } },
        { text = "I'll let you get back to the count.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Half the names belong to tradesfolk. The cobbler alone kept a dozen men on their feet." } },
      choices = {
        { text = "Is his name there too?", next = "more" },
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "We take them singly or ten together. Keep your loose ones apart from the full stacks." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Ask which materials are still needed in Ironforge. Supplying the army is service enough." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "Right at the top, under a little drawing of a boot. He can't read his letters." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I'll let you get back to the count.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "I remember the face. Spell the name again so I can check my writing." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll let you get back to the count.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That hasn't come up on any of my lists." } } },
}

-- Lieutenant Orrin — Investigate the Scourge of Stormwind
P:NPC {
  key = "event_lieutenant_orrin", id = TODO_NPC("Lieutenant Orrin"), name = "Lieutenant Orrin",
  title = "The Argent Dawn", role = "soldier", tier = "quest",
  impression = {
    first = "A gauntlet pins a street map to the wall.",
    third = "{name} spoke with Lieutenant Orrin.",
  },
  greetings = {
    { id = "g_first", text = "Stand clear of the road into Stormwind." },
    { id = "g_back", when = { metBefore = true }, text = "Good to see you made it back in one piece." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Stand clear of the road into Stormwind. The watch needs a clean run from the gate to the Scourge camp." },
        { id = "h_return", when = { metBefore = true }, text = "The road's still open. Did you see anything moving near the camp?" },
      },
      again = { { id = "h_again", text = "What else do you need to know?" }, { id = "h_more", text = "Speak up while I have a moment." } },
      choices = {
        { text = "Have they reached the bridge?", next = "detail" },
        { text = "What proof do you need?", next = "place" },
        { text = "What am I looking for at the camp?", next = "story" },
        { text = "Must I clear the whole camp?", next = "closer", when = { questActive = TODO_QUEST("Investigate the Scourge of Stormwind") } },
        { text = "Light keep you.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I can still see folk coming in from Elwynn. I want to keep it that way." } },
      choices = {
        { text = "What about the carts?", next = "more" },
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Three Dim Necrotic Stones from the Scourge outside the city. Bring them back with your account of the camp." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "A circle of glowing runes near the encampment. Get close enough to see the pattern, then report back." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "We're bringing the drivers in first. Stone can wait and people can't." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "Light keep you.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Leave the fighting to the patrol once you've seen the circle and gathered the stones. I need you back alive." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "Light keep you.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "The Dawn has no report on that." } } },
}

-- Stormwind City Patroller
P:NPC {
  key = "road_stormwind_city_patroller", id = TODO_NPC("Stormwind City Patroller"), name = "Stormwind City Patroller",
  role = "guard", tier = "service",
  impression = {
    first = "A whistle swings from a blue cord.",
    third = "{name} spoke with Stormwind City Patroller.",
  },
  greetings = {
    { id = "g_first", text = "Keep moving on the bridges, please." },
    { id = "g_back", when = { metBefore = true }, text = "Back this way again? Keep your eyes open." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Keep moving on the bridges, please. One stopped cart can hold up half the Trade District." },
        { id = "h_return", when = { metBefore = true }, narr = "A whistle swings from a blue cord.", text = "Back this way again? Keep your eyes open." },
      },
      again = { { id = "h_again", text = "I can spare a moment." }, { id = "h_more", text = "Keep to this side where I can see you." } },
      choices = {
        { text = "Do you walk the whole city?", next = "detail" },
        { text = "Which bridge gives you trouble?", next = "place" },
        { text = "Could you give me directions?", next = "BUSINESS" },
        { text = "I'll be on my way.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "By the end of a watch I've crossed every canal twice and usually fished somebody out of one." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Whichever one the cheese cart stops on. Even the horses want a look." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll be on my way.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "You'll have to ask somebody off duty." } } },
}

-- Marshal Reginald Windsor
P:NPC {
  key = "road_marshal_reginald_windsor", id = TODO_NPC("Marshal Reginald Windsor"), name = "Marshal Reginald Windsor",
  role = "soldier", tier = "service",
  impression = {
    first = "He studies the city gates in silence.",
    third = "{name} spoke with Marshal Reginald Windsor.",
  },
  greetings = {
    { id = "g_first", text = "These streets have seen me come home from war before." },
    { id = "g_back", when = { metBefore = true }, text = "Back this way again? Keep your eyes open." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "These streets have seen me come home from war before. Today I would have every guard remember who gave him his oath." },
        { id = "h_return", when = { metBefore = true }, narr = "He studies the city gates in silence.", text = "Back this way again? Keep your eyes open." },
      },
      again = { { id = "h_again", text = "I can spare a moment." }, { id = "h_more", text = "Keep to this side where I can see you." } },
      choices = {
        { text = "Will the guard stand aside?", next = "detail" },
        { text = "What do you need from me?", next = "place" },
        { text = "I'll be on my way.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Some of those men trained beside me. I trust them to know the difference between loyalty to Stormwind and obedience to a lie." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Stay close and watch the faces as we pass. I want a witness when I speak before the court." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll be on my way.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "You'll have to ask somebody off duty." } } },
}
