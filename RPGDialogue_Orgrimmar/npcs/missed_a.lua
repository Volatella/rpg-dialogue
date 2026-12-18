-- Missed Orgrimmar folk, part one: the Hall of Legends (Advisor Willington, First Sergeant Hola'mahi,
-- Grunt Korf, Grunt Bek'rah), the Valley of Strength's callers (Grinkle, Furmund), and the Cenarion emissary
-- in the Valley of Wisdom. Voices: bibles/missed_a.md
local P = RPGDialogueAPI:Pack("rpgd.orgrimmar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Advisor Willington: the Undercity's man in the Hall of Legends.
P:NPC {
  key = "advisor_willington", id = TODO_NPC("Advisor Willington"), name = "Advisor Willington", gender = "male",
  bible = "bibles/missed_a.md", role = "advisor", tier = "service",
  communities = { "orgrimmar" }, temper = { "dry", "cold" }, values = { "shrewd", "loyal" },
  notices = { "race", "pvp" },
  impression = {
    first = "Advisor Willington stands in the Hall of Legends among orcs twice his width, a Forsaken with a clerk's posture and a general's opinions. He speaks for the Undercity here, and he seems to find the heat of Durotar a personal insult.",
    third = "{name} met Advisor Willington, the Forsaken who advises the officers in the Hall of Legends.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "You may approach, {class}. The Lady has been told good things of you, and so have I." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You may approach, {class}, though I would ask you to keep a respectful distance." },
    { id = "g_default", text = "You may approach, {class}, though I would ask you not to shout. The orcs do quite enough of that for one hall." },
    { id = "g_back", when = { metBefore = true }, text = "You have returned, and in one piece, which is more than I can say for most of the reports that cross my hands." },
  },
  notice = {
    { id = "n_forsaken", cat = "race", when = { race = "Scourge" },
      text = "Another of the Dark Lady's own, this far from Tirisfal. Do try to keep out of the sun, because this climate does our kind no favours at all." },
    { id = "n_rank", cat = "pvp", when = { pvpRank = 6 },
      text = "I see you have earned your place in this hall, which makes you a rarer visitor than you might suppose." },
  },
  start = "hello",
  nodes = {
    x4_rep = {
      lines = {
        { id = "x4_rep_1", text = "That they are loud, brave, wasteful and loyal, in roughly that order. I try to be fair, since the Dark Lady reads them herself, and she has little patience for flattery or for spite." },
      },
      choices = {
        { text = "Do you ever soften what you write?", next = "x4_rep2" },
        { text = "Wasteful seems unkind.", next = "x4_rep2" },
        { text = "I'll let you keep your secrets. Another matter.", next = "BACK" },
      },
    },
    x4_rep2 = {
      lines = {
        { id = "x4_rep2_1", text = "Never the numbers, only the adjectives. When a warlord throws away fifty grunts on a charge, I report the fifty and call the charge spirited. Should I call it what it was, do you think?" },
      },
      choices = {
        { text = "Write the truth. Our allies deserve it plainly.", next = "BACK", reply = "That is the Forsaken view, certainly. It is also how one makes enemies in a hall full of warlords.", fx = { align = { order = -1 } } },
        { text = "Keep the peace. Soft words hold alliances together.", next = "BACK", reply = "How very diplomatic of you. I shall continue to call slaughter spirited, then.", fx = { align = { order = 1 } } },
        { text = "I'd rather not write it at all.", next = "BACK" },
      },
    },
    x4_hills = {
      lines = {
        { id = "x4_hills_1", text = "Badly and constantly, which is how all fighting in Hillsbrad goes. The Deathguard hold Tarren Mill, the Alliance hold Southshore, and the farmers between them have mostly stopped being farmers and started being casualties." },
      },
      choices = {
        { text = "What does the Horde gain there?", next = "x4_hills2" },
        { text = "Southshore has always been a stubborn town.", next = "BACK", reply = "Stubborn, yes. Stubborn towns make for long reports and short tempers." },
        { text = "Let's hope it ends soon. Something else.", next = "BACK" },
      },
    },
    x4_hills2 = {
      lines = {
        { id = "x4_hills2_1", text = "A road north to Alterac and a road south to the Arathi Highlands, and the satisfaction of keeping the living out of what was once our kingdom. You know that country, I take it, having walked out of its graves yourself?" },
      },
      choices = {
        { text = "I do. I remember Hillsbrad before the plague.", when = { race = "Undead" }, next = "BACK", reply = "So do I, and I try not to. The apples were very good there, once.", fx = { affinity = 1 } },
        { text = "I've only heard of it.", next = "BACK", reply = "Ah, you have heard the better version. Go and see it, if you must, but go armed." },
        { text = "It sounds like a waste of lives.", next = "BACK", reply = "It is. That is the sentence I would write, if anyone let me." },
      },
    },
    w2post = {
      lines = {
        { id = "w2p_scourge", when = { race = "Scourge" }, text = "By zeppelin from the tower outside Brill, as you will know if you came that way yourself. The goblin crews treat a Forsaken mailbag much as they treat a Forsaken passenger, with a great deal of suspicion and a strong urge to stand upwind." },
        { id = "w2p_default", text = "By zeppelin, from the tower outside Brill to the one outside this city's gate. The goblin crews handle the mailbags as though the plague might leap out of them, and on two occasions they have simply thrown one overboard to be safe." },
      },
      choices = {
        { text = "What was in the bags they lost?", next = "w2post2" },
        { text = "I'd have done the same in their place.", next = "BACK", reply = "Then I shall take care never to hand you my post bags." },
        { text = "I'd like to talk about something else, Advisor.", next = "BACK" },
      },
    },
    w2post2 = {
      lines = { { id = "w2p2_default", text = "Casualty rolls from the Bulwark, both times, which I have since had to copy out again from memory. The goblins were fined, and I have the satisfaction of knowing that the fine was larger than the cost of being careful." } },
      choices = { { text = "A small justice, then.", next = "BACK" }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Advisor Willington, and I sit in this hall on behalf of the Undercity. The orcs supply the courage, of which they have a great deal, and I supply the arithmetic, of which they have rather less." },
      },
      again = {
        { id = "h_again", text = "Was there something further? I have despatches from Lordaeron that will not read themselves." },
        { id = "h_again2", text = "Very well, there is more. I shall try to be patient." },
      },
      choices = {
        { text = "What does an advisor do here?", next = "advise" },
        { text = "You don't look comfortable in Orgrimmar.", next = "heat" },
        { text = "What do the Forsaken want from this hall?", next = "want" },
        { text = "What news from Lordaeron?", next = "xnews" },
        { text = "You were a clerk once, I'd guess.", next = "xclerk" },
        { text = "Do the orcs truly trust the Forsaken?", next = "xtrust" },
        { text = "We of the Dark Lady endure, Advisor.", when = { race = "Scourge" }, next = "xkin" },
        { text = "How do your despatches reach you from Lordaeron?", next = "w2post" },
        { text = "What do your reports to the Undercity say about the orcs?", next = "x4_rep" },
        { text = "How goes the fighting in Hillsbrad?", next = "x4_hills" },
        { text = "I'll leave you to your despatches.", next = "END" },
      },
    },
    advise = {
      lines = { { id = "a_default", text = "I read what comes back from the fronts, and I tell the officers what it will cost them before they spend it. A warlord sees a hill worth taking, and I see how many graves it will need, which is a subject my people know thoroughly." } },
      choices = {
        { text = "Do they listen to you?", next = "listen" },
        { text = "Can we turn to something else, Advisor?", next = "BACK" },
      },
    },
    listen = {
      lines = { { id = "l_default", text = "More often than they admit, and never in front of one another. The First Sergeant listens best, because she is the one who must fit armor to whoever comes back, and she can count as well as I can." } },
      choices = { { text = "Let me turn to another matter.", next = "BACK" } },
    },
    heat = {
      lines = {
        { id = "ht_forsaken", when = { race = "Scourge" }, text = "You feel it too, I am sure. The dust gets into everything, and the dry air does nothing for what remains of one's complexion, though I am told the cellars under Lordaeron were worse in their own damp way." },
        { id = "ht_default", text = "I was a man of Lordaeron once, with rain and stone and decent shade, and now I serve in a red canyon full of drums. I do not complain of it, since the dead cannot afford to be particular about their allies." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    want = {
      lines = { { id = "w_default", text = "We want what any small nation wants from a large friend, which is to be remembered when the fighting is planned. The Scourge lies to our east and the Scarlet Crusade prays for our burning, and neither will wait politely while the Horde looks elsewhere.", fx = { learn = { "scourge" } } } },
      choices = {
        { text = "The Horde won't forget Lordaeron.", next = "BACK", reply = "I shall hold you to that, {class}, since I hold everyone to everything. It is the principal pleasure left to me." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xnews = {
      lines = {
        { id = "xnews_default", text = "The Scourge still hold the Plaguelands to the east, and the Scarlet Crusade burns anything that moves in the west. The Dark Lady holds the middle, as ever, with a great many fewer soldiers than she would like." },
      },
      choices = {
        { text = "Why doesn't the Horde send more help?", next = "xhelp" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhelp = {
      lines = {
        { id = "xhelp_default", text = "Count them with me: centaur, quilboar, the Alliance, and our own cultists, all on this side of the sea. I have written that sentence in eleven despatches, and the reply is always the same." },
      },
      choices = {
        { text = "Then the Horde must keep its word, whatever it costs.", next = "BACK", reply = "A fine sentiment, {class}, and I shall quote you in my twelfth despatch.", fx = { align = { honor = 1 } } },
        { text = "Every ally fends for itself first. That is sense.", next = "BACK", reply = "Perfectly sensible, and it is also why I write despatches instead of thanking anybody.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xclerk = {
      lines = {
        { id = "xclerk_default", text = "A clerk of the Lordaeron treasury, if you must know, counting the king's grain while the plague counted the king's subjects. My columns came out correct to the copper, and the kingdom did not." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xtrust = {
      lines = {
        { id = "xtrust_default", text = "The Warchief trusts the Dark Lady, which is not quite the same thing as the orcs trusting me. They are polite, mostly, and they count their fingers after shaking my hand, which I find rather sensible." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xkin = {
      lines = {
        { id = "xkin_default", text = "We do, and we do it with considerably less complaint than the living, which I note in my reports whenever I can. Keep your wits, and keep to the shade." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I kept accounts for a living when I had a living, and I keep them still. Only the columns have changed, from grain to soldiers." } },
    scourge = { { id = "tp_sc", text = "The Lich King made us and lost us, and he would dearly like us back. That is all the strategy one needs to understand about Lordaeron." } },
    forsaken = { { id = "tp_x_forsaken", text = "We are the Dark Lady's people and our own masters, and I should like the Horde to remember the second part as well as the first." } },
    thrall = { { id = "tp_x_thrall", text = "A remarkable orc and a patient one. He reads my despatches, which puts him ahead of most living kings I knew." } },
    _none = { { id = "tp_none", text = "That is not a matter on which I have been asked to advise, and I do not offer opinions for nothing." } },
  },
}

-- First Sergeant Hola'mahi: Darkspear quartermaster of the Hall's armor.
P:NPC {
  key = "holamahi", id = TODO_NPC("First Sergeant Hola'mahi"), name = "First Sergeant Hola'mahi", gender = "female",
  bible = "bibles/missed_a.md", role = "quartermaster", tier = "service",
  communities = { "orgrimmar" }, temper = { "sly", "brisk" }, values = { "proud", "practical" },
  notices = { "pvp", "race" },
  impression = {
    first = "First Sergeant Hola'mahi keeps the armor of the Hall of Legends, and she looks a visitor over the way a tailor would, from the shoulders down. She is Darkspear, quick to laugh, and not at all quick to hand anything over.",
    third = "{name} met First Sergeant Hola'mahi, the troll who keeps the champions' armor in the Hall of Legends.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, you, mon! Stand easy. I can tell a good fighter by now, and you be one." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Stand up straight and let me look at you, mon. I can tell trouble, and you smell of it." },
    { id = "g_default", text = "Stand up straight and let me look at you, mon. I can tell what a soldier has earned before they open their mouth." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, eh? Let's see if you grew into anything on my racks since the last time." },
  },
  notice = {
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear in the Hall, and about time. Dese orcs think they invented war, mon, so walk tall in here for the tribe." },
    { id = "n_rank", cat = "pvp", when = { pvpRank = 6 },
      text = "You carry rank, and you carry it easy. Good, because the armor I keep hangs badly on anybody who be nervous in it." },
  },
  start = "hello",
  nodes = {
    x4_head = {
      lines = {
        { id = "x4_head_1", text = "I was, mon, on the Echo Isles before Zalazane went mad, and I was good at it. A headhunter learns where a body is soft, which is why I know where armor fails better than any smith in this city." },
      },
      choices = {
        { text = "Do the Darkspear still hunt heads?", next = "x4_head2" },
        { text = "That's a grim way to learn tailoring.", next = "BACK", reply = "Grim, maybe, but de stitches hold, mon. Dat be what matters to a tailor." },
        { text = "I'll keep my head, thanks. Something else.", next = "BACK" },
      },
    },
    x4_head2 = {
      lines = {
        { id = "x4_head2_1", text = "Some do, out in the Barrens and the jungles, and the orcs pretend not to notice. The Warchief asked us to keep it to our enemies and away from his city, and we keep that promise because he kept his to us." },
      },
      choices = {
        { text = "Old ways deserve respect, even grim ones.", next = "BACK", reply = "Ha! You talk like my grandmother, mon. She'd have liked you.", fx = { align = { light = -1 } } },
        { text = "Better those customs stay in the past.", next = "BACK", reply = "Maybe, cousin, but de past be a long way back, and some trolls be walkin' slow.", fx = { align = { light = 1 } } },
        { text = "I'm Darkspear too. We keep that promise.", when = { race = "Troll" }, next = "BACK", reply = "We do, cousin. The loa watch dat promise more closely dan the Warchief does.", fx = { affinity = 1 } },
      },
    },
    x4_names = {
      lines = {
        { id = "x4_names_1", text = "The soldiers who wore them first, mon, and most of them be dead now. When a set comes back to me, I stitch the name of the one who died in it under the collar, so the next one knows whose luck he be carryin'." },
      },
      choices = {
        { text = "Doesn't that frighten the new wearer?", next = "x4_names2" },
        { text = "That's a fine way to honour them.", next = "BACK", reply = "Dat be de idea, mon. A name sewn in a collar don't get forgotten." },
        { text = "I'll not ask whose luck I wear. Something else.", next = "BACK" },
      },
    },
    x4_names2 = {
      lines = {
        { id = "x4_names2_1", text = "Some, de young ones, until they read the names and find a hero they heard of in a song. Then they want dat set and no other, and they fight harder in it, so I call it good tailoring." },
      },
      choices = {
        { text = "I'd want to know who wore mine.", next = "BACK", reply = "Earn the rank, mon, and I'll tell you before I hand it over." },
        { text = "Superstition, but a useful one.", next = "BACK", reply = "Everything useful be a little superstition, cousin. Ask any shaman." },
      },
    },
    w2bribe = {
      lines = {
        { id = "w2b_troll", when = { race = "Troll" }, text = "You gonna laugh, cousin, but it was a voodoo doll of me, carved by some young Darkspear who thought I'd be scared of it. I kept the doll, an' I sent him back to Warsong Gulch with nothin' but his old shirt." },
        { id = "w2b_default", text = "A goblin once offered me a share in a gold mine, mon, with a map and everything. I looked at the map an' it was Gold Coast Quarry in Elwynn Forest, right in the middle of the humans' backyard." },
      },
      choices = {
        { text = "Did anyone ever succeed in bribing you?", next = "w2bribe2" },
        { text = "A bold try, at least.", next = "w2bribe2" },
        { text = "Let's speak of something else, Sergeant.", next = "BACK" },
      },
    },
    w2bribe2 = {
      lines = { { id = "w2b2_default", text = "Never, mon, and they all keep tryin'. The armor on these racks got names stitched inside it, the names of soldiers who bled for it before, an' I don't sell a dead warrior's name for anybody's gold." } },
      choices = { { text = "Then I'll earn it properly.", next = "BACK", fx = { affinity = 1 } }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I be First Sergeant Hola'mahi, and every piece of armor in this hall passes through my hands first. The Horde gives it to those who earned it on the field, and no amount of gold or sweet talk changes dat." },
      },
      again = {
        { id = "h_again", text = "Keep your hands off my racks while you think of it, mon." },
        { id = "h_again2", text = "Quick, mon, I got straps to oil." },
      },
      choices = {
        { text = "Show me what I've earned.", next = "BUSINESS" },
        { text = "How does a soldier earn this armor?", next = "earn" },
        { text = "A troll sergeant among all these orcs.", next = "troll" },
        { text = "Have you seen the fields of war yourself?", next = "xfield" },
        { text = "Can gold not buy armor here?", next = "xgold" },
        { text = "Your armor wouldn't fit a tauren, would it?", when = { race = "Tauren" }, next = "xtauren" },
        { text = "What's the strangest thing anyone's offered you for armor?", next = "w2bribe" },
        { text = "You said you were a headhunter once.", next = "x4_head" },
        { text = "Whose names are stitched inside the armor?", next = "x4_names" },
        { text = "Farewell, Sergeant.", next = "END" },
      },
    },
    earn = {
      lines = { { id = "e_default", text = "You fight the Alliance where the Horde be fighting them, and you keep doing it until the officers know your name. Rank come slow and it go fast, mon, so the ones who wear my armor be the ones who never stop." } },
      choices = {
        { text = "Where is the fighting hardest?", next = "fronts" },
        { text = "Let me take this another way, Sergeant.", next = "BACK" },
      },
    },
    fronts = {
      lines = { { id = "f_default", text = "In the Alterac snow with the Frostwolves, mon, and in the trees of Ashenvale where the Warsong cut their lumber. Advisor Willington reads me the numbers from both every morning, and he never once made them sound cheerful.", fx = { learn = { "alterac" } } } },
      choices = { { text = "There's another matter I'd like to raise.", next = "BACK" } },
    },
    troll = {
      lines = {
        { id = "t_troll", when = { race = "Troll" }, text = "You know how it is, mon. We came across the sea with nothing but spears and Thrall's word, and now one of us measures orc warlords for their shoulder plates." },
        { id = "t_default", text = "The Darkspear owe Thrall a debt from the islands, and we pay it the way we know best. I was a headhunter before I was a sergeant, so I know where armor fails, and dat be half of fitting it." },
      },
      choices = {
        { text = "Where does armor fail?", next = "fail" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    fail = {
      lines = { { id = "fl_default", text = "Under the arm and at the throat, every time, because a soldier wants to move and to breathe. I not telling you more than dat, mon, in case you ever stand on the wrong side of me." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK" } },
    },
    xfield = {
      lines = {
        { id = "xfield_default", text = "Warsong Gulch, mon, a time or two, before the Warchief made me keep the armor instead of wearing it. Out there the elves hide in the trees, and they shoot better than they fight." },
      },
      choices = {
        { text = "What do you think of the elves?", next = "xelves" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xelves = {
      lines = {
        { id = "xelves_default", text = "The Sentinels be tough, and they got good reason to hate us after the Warsong took their trees. Some say we owe them nothing, and some say we owe them a little, at least." },
      },
      choices = {
        { text = "Grom took what the Horde needed. No apology.", next = "BACK", reply = "Dat be the orc talking, mon. The Sentinels say the same about us, with arrows.", fx = { align = { light = -1 } } },
        { text = "We should take only what we need from Ashenvale.", next = "BACK", reply = "Wise, mon. The forest got long memory, and so do de loa.", fx = { align = { light = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xgold = {
      lines = {
        { id = "xgold_default", text = "Gold buys a shirt, mon. In this hall, armor be paid for in blood and nights without sleep, and the rank on your shoulder tells me how much you paid." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xtauren = {
      lines = {
        { id = "xtauren_default", text = "Ha! The shoulders, no, I got to send for extra leather when the tauren come in. But I fit Sergeant Thunderhorn once, and he still talk to me, so I must have done well enough." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Darkspear born, headhunter raised, and a sergeant of the Horde now. The loa got a strange sense of humor, mon." } },
    alterac = { { id = "tp_alt", text = "Cold enough to crack a tusk, dey tell me, and the dwarves there fight like they own the mountain." } },
    darkspear = { { id = "tp_x_darkspear", text = "Small tribe, sharp spears. We came to Kalimdor owing Thrall, and we pay what we owe, mon." } },
    warsong = { { id = "tp_x_warsong", text = "The Warsong took Ashenvale's trees, and the elves still be angry about it. They fight good in the gulch." } },
    _none = { { id = "tp_none", text = "I keep armor, mon, not answers. Ask the advisor, because he got an opinion on everything." } },
  },
}

-- Grunt Korf: on guard in the Hall of Legends.
P:NPC {
  key = "grunt_korf", id = TODO_NPC("Grunt Korf"), name = "Grunt Korf", gender = "male",
  bible = "bibles/missed_a.md", role = "guard", tier = "service",
  communities = { "orgrimmar" }, temper = { "gruff" }, values = { "dutiful", "proud" },
  notices = { "pvp", "class" },
  impression = {
    first = "Grunt Korf guards the Hall of Legends with his axe grounded and his jaw set, as if the banners themselves had been left in his care. He has little to say and says it plainly.",
    third = "{name} met Grunt Korf, one of the guards of the Hall of Legends.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "You stand in the Hall of Legends, friend, and you belong here. Walk with pride." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You stand in the Hall of Legends, {class}. Keep your weapon sheathed and your mouth shut." },
    { id = "g_default", text = "You stand in the Hall of Legends, {class}. Keep your weapons sheathed and your voice down." },
    { id = "g_back", when = { metBefore = true }, text = "You again. You know the rules of this hall, so I will not repeat them." },
  },
  notice = {
    { id = "n_rank", cat = "pvp", when = { pvpRank = 6 },
      text = "Throm-ka, officer. The hall is yours to walk, and I will keep the door behind you." },
  },
  start = "hello",
  nodes = {
    w2banner = {
      lines = { { id = "w2bn_default", text = "Each one is a clan that marched under the Warchief, or a battle the Horde won in his name. The Warsong hang nearest the door because Hellscream would accept no other place, and the Frostwolf banner hangs highest because Thrall is of their blood." } },
      choices = {
        { text = "Is your own clan's banner among them?", next = "w2banner2" },
        { text = "A lot of cloth for so few words.", next = "BACK", reply = "Every banner here is a word, if you know how to read it." },
        { text = "I'd like to talk about something else, grunt.", next = "BACK" },
      },
    },
    w2banner2 = {
      lines = {
        { id = "w2bn2_orc", when = { race = "Orc" }, text = "Not yet, and you know as well as I do why. Half our clans lost their banners in the camps, and the rest are still sewing them back together from memory, so that's work for orcs like you and me." },
        { id = "w2bn2_default", text = "Not yet. My clan lost its banner in the internment camps, and there is a bare hook beside the door that I look at every watch. One day I mean to hang something on it." },
      },
      choices = { { text = "I hope you fill that hook, Korf.", next = "BACK" }, { text = "I would rather hear about something else.", next = "BACK" } },
    },
    gk_zarg = {
      lines = { { id = "gk_zarg_l", text = "He says what needs saying, and that is less than most think. Zarg has stood in this hall since it was built, and he knows every champion's name and every champion's weapon." } },
      choices = {
        { text = "Do you hope to stand where he stands?", next = "gk_zarg2" },
        { text = "He seems a hard orc to impress.", next = "BACK", reply = "Hard to impress and harder to please. I have stopped trying and started standing straighter." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    gk_zarg2 = {
      lines = { { id = "gk_zarg2_l", text = "I hope to walk through the door on my own merit, not to guard it forever. Zarg told me once that the best guards are the ones who don't want the post, and I have been trying to decide since if that was praise." } },
      choices = {
        { text = "It sounds like praise to me.", next = "BACK" },
        { text = "I have another question for you, grunt.", next = "BACK" },
      },
    },
    gk_sleep = {
      lines = { { id = "gk_sleep_l", text = "It has never happened, and it will not happen while I wear this armor. In the old Horde a sleeping guard lost his tusks, and in Thrall's Horde he loses his post, and I am not sure which is worse." } },
      choices = {
        { text = "Losing the post, for an orc like you.", next = "gk_sleep2" },
        { text = "Thrall's way is more merciful.", next = "gk_sleep2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    gk_sleep2 = {
      lines = { { id = "gk_sleep2_l", text = "Merciful, aye, and harder to bear, because an orc without tusks can still fight, and an orc without a post has to look for a new reason to stand up in the morning. I would rather keep my tusks and my post both." } },
      choices = {
        { text = "Then stay awake, Korf.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_warrior", when = { class = "WARRIOR" }, text = "Grunt Korf. You carry your weapon like you have used it, warrior, and that is the only greeting this hall respects." },
        { id = "h_default", text = "I am Grunt Korf, and I guard this hall and the officers in it. State your business, because I do not stand here to make conversation." },
      },
      again = {
        { id = "h_again", text = "Is there more? Be quick about it." },
        { id = "h_again2", text = "Speak, then." },
      },
      choices = {
        { text = "What is this place?", next = "hall" },
        { text = "Guarding a hall must be dull work.", next = "dull" },
        { text = "Who did you fight under?", next = "xwho" },
        { text = "What earns an orc a place in this hall?", next = "xplace" },
        { text = "I carry rank, grunt. Tell me of this hall.", when = { pvpRank = 6 }, next = "xofficer" },
        { text = "Stone Guard Zarg says very little.", next = "gk_zarg" },
        { text = "What happens to a grunt who falls asleep at this post?", next = "gk_sleep" },
        { text = "What do the banners in this hall stand for?", next = "w2banner" },
        { text = "Carry on, grunt.", next = "END" },
      },
    },
    hall = {
      lines = { { id = "ha_default", text = "The Horde's officers gather here, and the arms and armor of its champions are kept here. Only those who have won rank against the Alliance are meant to walk past me, and the rest come to look and to want." } },
      choices = {
        { text = "Who should I speak to inside?", next = "inside" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    inside = {
      lines = { { id = "in_default", text = "Stone Guard Zarg keeps the weapons, and the troll sergeant keeps the armor. The dead one by the table gives advice, and Bek'rah on the other post will tell you the same as I have, only louder." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    dull = {
      lines = { { id = "d_default", text = "It is an honor, and I asked for it. Every orc I admire has walked through that door, and one day I mean to walk through it as something more than its guard." } },
      choices = { { text = "Lok'tar, Korf. You'll earn it.", next = "BACK", reply = "Lok'tar, {class}. I will remember that you said so.", fx = { affinity = 1 } } },
    },
    xwho = {
      lines = {
        { id = "xwho_default", text = "Under Overlord Runthak, for a short while, at the walls of Orgrimmar when the city was young. Then I was given this door, and I have not asked to leave it." },
      },
      choices = {
        { text = "You don't miss the field?", next = "xmiss" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmiss = {
      lines = {
        { id = "xmiss_default", text = "I miss it every morning. But somebody must stand here so the officers inside can plan, and I would rather it be an orc who knows what plans cost." },
      },
      choices = {
        { text = "Duty to the post comes before glory.", next = "BACK", reply = "Lok'tar. You understand it better than most who walk past me.", fx = { align = { order = 1 } } },
        { text = "An orc should seek his own glory.", next = "BACK", reply = "Then go and seek it, and come back with your name worth carving.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xplace = {
      lines = {
        { id = "xplace_default", text = "Blood spilled for the Horde in the fields of war, and rank won by deeds. Talk earns nothing here, and the officers can smell an orc who bought his story in a tavern." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xofficer = {
      lines = {
        { id = "xofficer_default", text = "It holds the Horde's champions and the gear they earned. You have walked further than most who pass this door, officer, and I am honoured to guard it for you." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I was born in the camps and I learned the axe in Durotar. That is all there is to tell." } },
    thrall = { { id = "tp_x_thrall", text = "The Warchief built this city and this hall. I guard what he built, and that is enough honour for any grunt." } },
    _none = { { id = "tp_none", text = "That is not my post and not my concern. Ask someone who is paid to talk." } },
  },
}

-- Grunt Bek'rah: the other guard in the Hall of Legends.
P:NPC {
  key = "grunt_bekrah", id = TODO_NPC("Grunt Bek'rah"), name = "Grunt Bek'rah", gender = "female",
  bible = "bibles/missed_a.md", role = "guard", tier = "service",
  communities = { "orgrimmar" }, temper = { "loud", "brisk" }, values = { "dutiful", "bold" },
  notices = { "pvp", "race" },
  impression = {
    first = "Grunt Bek'rah guards the Hall of Legends and greets everyone who enters at the same volume, which is considerable. She watches the officers come and go with open envy and no shame about it.",
    third = "{name} met Grunt Bek'rah, the loud guard of the Hall of Legends.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ho, friend! Walk where you like. The Hall is glad of you, and so am I." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hold there, {class}! Walk where you like, but touch nothing. I'll be watching." },
    { id = "g_default", text = "Hold there, {class}! Walk where you like, but touch nothing on the racks unless you have the rank for it." },
    { id = "g_back", when = { metBefore = true }, text = "Ha, you are back! Have you killed anything worth telling me about since last time?" },
  },
  notice = {
    { id = "n_rank", cat = "pvp", when = { pvpRank = 6 },
      text = "An officer! Tell me where you fought, because I hear every story in this hall second-hand and I am tired of it." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Mind the banners with those horns, tauren. Brave Stonehide has learned to duck, and so can you." },
  },
  start = "hello",
  nodes = {
    w2voice = {
      lines = {
        { id = "w2v_orc", when = { race = "Orc" }, text = "The same way you did, if you grew up behind a fence! In the camps you shouted across the yards to know who was still alive, and I never learned to stop. My mother said I could be heard from Durnholde to the sea." },
        { id = "w2v_default", text = "In the internment camps, {class}! You shouted across the yards to learn who was still alive, and I never learned to stop. My mother said I could be heard from Durnholde to the sea." },
      },
      choices = {
        { text = "Do the officers complain about it?", next = "w2voice2" },
        { text = "It must be a useful gift in battle.", next = "BACK", reply = "I hope so! Until then, it is very useful for calling the hall to supper." },
        { text = "I had something else on my mind, Bek'rah.", next = "BACK" },
      },
    },
    w2voice2 = {
      lines = { { id = "w2v2_default", text = "Every single day! But when a runner comes in with bad news from Ashenvale, it's me they ask to call it down the hall, because nobody can pretend they did not hear Bek'rah. One day I will shout an order across a battlefield instead." } },
      choices = { { text = "I believe you will.", next = "BACK" }, { text = "I have another question for you.", next = "BACK" } },
    },
    bk_korf = {
      lines = { { id = "bk_korf_l", text = "Korf barely speaks to anyone, {class}, and I've stopped taking it personally! He thinks a guard should be a statue, and I think a guard should be awake, and talking keeps me awake." } },
      choices = {
        { text = "Does he ever smile?", next = "bk_korf2" },
        { text = "He might have a point about statues.", next = "BACK", reply = "Maybe, but a statue doesn't scowl at you for slouching. Korf does." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    bk_korf2 = {
      lines = { { id = "bk_korf2_l", text = "Once, when a champion came in wearing armor from Alterac and nodded to him by name. I thought his face would crack, and he went right back to frowning afterward, but I saw it." } },
      choices = {
        { text = "So he hopes to be noticed too.", next = "BACK", fx = { learn = { "alterac" } } },
        { text = "Let's speak of something else, Bek'rah.", next = "BACK" },
      },
    },
    bk_off = {
      lines = { { id = "bk_off_l", text = "I go down to the Valley of Honor and fight anyone who'll have me in the training ring! Then I eat at Borstan's pit in the Drag, and then I sleep like a stone until the horn." } },
      choices = {
        { text = "Do you win in the ring?", next = "bk_off2" },
        { text = "That's a full day.", next = "BACK", reply = "It is, and I sleep like a felled tree at the end of it." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    bk_off2 = {
      lines = { { id = "bk_off2_l", text = "More often than I lose, and I lose to the right orcs, which is how you learn. Last week a tauren knocked me flat with a totem and then helped me up, and I've decided I like tauren." } },
      choices = {
        { text = "Tauren are good to fight beside.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Grunt Bek'rah, guard of this hall! I keep the peace in here, which is easy, because nobody is fool enough to start a fight in a room full of warlords." },
      },
      again = {
        { id = "h_again", text = "My post is here and my day is long, {class}, so talk." },
        { id = "h_again2", text = "I can hear you over the whole hall, {class}, so you may as well be loud." },
      },
      choices = {
        { text = "You'd rather be at the front.", next = "front" },
        { text = "Has anyone ever caused trouble here?", next = "trouble" },
        { text = "Tell me about yourself, Bek'rah.", next = "xself" },
        { text = "Do you envy the officers?", next = "xenvy" },
        { text = "I'm a warrior. Spar with me some time.", when = { class = "WARRIOR" }, next = "xspar" },
        { text = "Korf barely speaks to you.", next = "bk_korf" },
        { text = "What do you do when your watch ends?", next = "bk_off" },
        { text = "How did you get a voice that loud?", next = "w2voice" },
        { text = "Stand your post, grunt.", next = "END" },
      },
    },
    front = {
      lines = { { id = "f_default", text = "Of course I would, and so would any orc with blood in her! But the Warchief's officers need a door kept, and I was told to keep it, so I keep it and I listen to how the wars are going." } },
      choices = {
        { text = "And how are they going?", next = "wars" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    wars = {
      lines = { { id = "w_default", text = "The Warsong hold their camps in Ashenvale and the elves hate them for every tree, and that is all I am allowed to say. Korf says I talk too much already, and Korf says about four words a day.", fx = { learn = { "warsong" } } } },
      choices = { { text = "Let me turn to another matter.", next = "BACK" } },
    },
    trouble = {
      lines = { { id = "t_default", text = "A goblin once tried to sell the Stone Guard a better axe than the ones he keeps. Zarg only looked at him, and the goblin remembered somewhere else he had to be." } },
      choices = { { text = "A wise goblin. Something else.", next = "BACK" } },
    },
    xself = {
      lines = {
        { id = "xself_default", text = "I was born in the camps, so I have never seen the old clan lands, only fences and then freedom. Thrall gave me an axe and a city, and I mean to give him something back with them." },
      },
      choices = {
        { text = "What do you mean to give him?", next = "xgive" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xgive = {
      lines = {
        { id = "xgive_default", text = "A name on this hall's walls, of course. Every officer who walks past me was once a grunt at some door, and I keep telling myself that while I stand here." },
      },
      choices = {
        { text = "Patience. Your time will come at the post.", next = "BACK", reply = "Patience! You sound like my captain, and he says it every day.", fx = { align = { order = 1 } } },
        { text = "Ask to go to the front. Don't wait.", next = "BACK", reply = "I have asked, three times. Perhaps the fourth time I will ask louder.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xenvy = {
      lines = {
        { id = "xenvy_default", text = "Every day, and I am not ashamed of it! Envy is only hunger with a target, and a hungry orc fights harder than a full one." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xspar = {
      lines = {
        { id = "xspar_default", text = "Ha! When I am off my post, warrior, and not a moment before, or my captain will have my tusks. Find me in the Valley of Honor at dusk." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I came to Orgrimmar when the walls were still going up, and I carried stone before I carried an axe." } },
    warsong = { { id = "tp_ws", text = "Grom's clan, still cutting wood in the north. They do not ask leave of anyone, and I like them for it." } },
    internment = { { id = "tp_x_internment", text = "I was born behind the fences. I do not remember much, only grey days and orcs who would not look up." } },
    _none = { { id = "tp_none", text = "I do not know, and I am not allowed to leave this door to find out!" } },
  },
}

-- Grinkle: goblin fishing promoter in the Valley of Strength.
P:NPC {
  key = "grinkle", id = TODO_NPC("Grinkle"), name = "Grinkle", title = "Fishing Promoter", gender = "male",
  bible = "bibles/missed_a.md", role = "herald", tier = "quest",
  communities = { "orgrimmar" }, temper = { "pushy", "cheerful" }, values = { "greedy", "shameless" },
  notices = { "profession", "race" },
  impression = {
    first = "Grinkle stands in the Valley of Strength with a fistful of fliers, shouting about fish at orcs who came to buy axes. He is a goblin with a contest to sell, and he has not yet met a passer-by he considered a lost cause.",
    third = "{name} met Grinkle, the goblin drumming up anglers for the Stranglethorn Fishing Extravaganza.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "My favourite prospect, back again! Listen, pal, I told the whole Valley you'd win the Extravaganza someday, so you'd better not make a liar of me." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, you. Look, pal, I got fliers to hand out and real anglers to talk to, so either take one or step aside." },
    { id = "g_default", text = "Hey, hey, you there, {class}! You look like somebody with a strong casting arm and a free day, and have I got a proposition for you." },
    { id = "g_back", when = { metBefore = true }, text = "My favourite prospect is back! Listen, pal, the fish aren't getting any smaller, so tell me you've been practising." },
  },
  notice = {
    { id = "n_fisher", cat = "profession", when = { profession = "Fishing" },
      text = "Whoa, whoa, is that a fishing pole I smell on you? Friend, you and me need to talk, because you're exactly the customer this contest was built for." },
  },
  start = "hello",
  nodes = {
    w2fish = {
      lines = { { id = "w2f_default", text = "Me? Pal, I'm a promoter, not a fisherman, and there's a big difference in the profit margins. I tried it once off the docks in Booty Bay and caught a boot, and then the boot's owner, who was still wearing it, and he was not a happy pirate." } },
      choices = {
        { text = "So you sell what you can't do?", next = "w2fish2" },
        { text = "A boot's still a catch, technically.", next = "BACK", reply = "Ha! That's the spirit, pal. I'll put it on the prize board." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w2fish2 = {
      lines = {
        { id = "w2f2_fisher", when = { profession = "Fishing" }, text = "Exactly, and that's why I need anglers like you, pal. You catch the fish, I catch the crowd, and the Cartel catches the coin from both of us, which is how the whole sea works if you think about it." },
        { id = "w2f2_default", text = "Sure I do, and so does every merchant on the Drag. A smith doesn't wear every sword he sells, and Grinkle doesn't have to like wet feet to sell the best contest on the coast." },
      },
      choices = { { text = "That's honest, for a goblin.", next = "BACK" }, { text = "Let me ask you about something else, Grinkle.", next = "BACK" } },
    },
    gr_bay = {
      lines = { { id = "gr_bay_l", text = "Long way? Pal, it's a zeppelin to Grom'gol and a nice jungle stroll south, and the stroll only eats one in ten travellers, which are great odds by Stranglethorn standards. I've done it twelve times, and I've still got all my fingers, mostly." } },
      choices = {
        { text = "Mostly?", next = "gr_bay2" },
        { text = "One in ten seems high to me.", next = "BACK", reply = "High? Pal, by Stranglethorn standards that's practically a guarantee of safe passage." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    gr_bay2 = {
      lines = { { id = "gr_bay2_l", text = "A raptor took the tip of one, but I invoiced the Cartel for it as a business expense, so it all worked out. Booty Bay's worth it, friend, because nowhere else in the world will a goblin, an orc and a human drink at the same bar and nobody gets stabbed, much." } },
      choices = {
        { text = "That does sound worth the trip.", next = "BACK", fx = { learn = { "booty_bay" } } },
        { text = "I had something else on my mind, Grinkle.", next = "BACK" },
      },
    },
    gr_fliers = {
      lines = { { id = "gr_fliers_l", text = "Fourteen, and three of those were to the same troll, who I think is using them for kindling. The orcs keep asking if there's a prize for the biggest fish they can kill with an axe, and I keep saying no." } },
      choices = {
        { text = "Perhaps there should be.", next = "gr_fliers2" },
        { text = "Orgrimmar's a hard market for you.", next = "gr_fliers2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    gr_fliers2 = {
      lines = { { id = "gr_fliers2_l", text = "Hard market, but a big one, and every orc who shows up at the docks drinks twice as much as a human, which is good for the Bay's taverns. Besides, my commission's per flier, so the troll with the kindling counts the same as a champion angler." } },
      choices = {
        { text = "Then I'll take one, for the commission.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_fisher", when = { profession = "Fishing" }, text = "Grinkle's the name, and promoting the Stranglethorn Fishing Extravaganza's the game. An angler like you could walk off that dock in Booty Bay a legend, pal, and all it costs ya is a boat ride and a little bait." },
        { id = "h_default", text = "Grinkle, fishing promoter, at your service. The Stranglethorn Fishing Extravaganza is the biggest angling contest on either side of the sea, and I'm here to make sure Orgrimmar's got somebody in it worth betting on." },
      },
      again = {
        { id = "h_again", text = "Make it snappy, pal, I've got fliers to move." },
        { id = "h_again2", text = "Still here, still selling, pal. What d'you need?" },
      },
      choices = {
        { text = "Could I get a fishing flier?", next = "BUSINESS" },
        { text = "How does the contest work?", next = "contest" },
        { text = "Orcs don't seem keen on fish.", next = "orcs" },
        { text = "Who pays you to stand here?", next = "pays" },
        { text = "I already fish. What does the winner actually take home?", next = "prize", when = { profession = "Fishing" } },
        { text = "Booty Bay must be a long way from here.", next = "gr_bay" },
        { text = "How many fliers have you handed out today?", next = "gr_fliers" },
        { text = "Do you ever actually fish yourself?", next = "w2fish" },
        { text = "Not today, goblin.", next = "END" },
      },
    },
    contest = {
      lines = { { id = "c_default", text = "It's simple, friend. The tastyfish school up along the Stranglethorn coast, everybody with a pole goes after them, and the first angler to haul a full catch back to the fishmaster in Booty Bay wins the whole pot." } },
      choices = {
        { text = "Who is the fishmaster?", next = "riggle" },
        { text = "And the ones who don't win?", next = "losers" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    riggle = {
      lines = { { id = "r_default", text = "Riggle Bassbait, the finest judge of a fish in the Steamwheedle Cartel, and a goblin after my own heart. He stands on the Booty Bay docks and shouts the start, and after that it's every angler for themselves.", fx = { learn = { "steamwheedle" } } } },
      choices = { { text = "Let me ask you another question.", next = "BACK" } },
    },
    losers = {
      lines = { { id = "l_default", text = "They go home with a bag of fish and a story, which is still better than most days, right? And the odd rare catch is worth bringing in even after the big prize is gone, so nobody's time is a total write-off." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    orcs = {
      lines = {
        { id = "o_troll", when = { race = "Troll" }, text = "Tell me about it, pal, but you trolls are a different market entirely. Your people were pulling dinner out of the sea before this city had walls, so I'm counting on a Darkspear to show these orcs how it's done." },
        { id = "o_default", text = "You're telling me! I've been here since sunup and the best I got was an orc asking if he could use an axe. But a hard market's still a market, and the trolls down the valley listen better." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    pays = {
      lines = { { id = "p_default", text = "The Cartel does, and gladly, because a contest fills every inn bed and bar stool in Booty Bay. Every angler I send south is a customer for somebody, and I get my cut off the top, so everybody's happy." } },
      choices = {
        { text = "So the fish are just bait for the anglers.", next = "bait" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    prize = {
      lines = { { id = "pz_default", text = "Now that's a pro's question! The winner walks off with a fine pole and a purse of gold, and the honour of having every angler in Booty Bay buy them a drink. Between you and me, pal, the drinks are worth more than the purse." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    bait = {
      lines = { { id = "b_default", text = "Ha! Now you're thinking like a goblin, and I mean that as the highest praise I've got. The fish are real and the prize is real, friend, and so's the bar tab, and that's what I call an honest deal." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I've sold rockets, tonics and one bridge, pal, and fish are the easiest pitch of the lot. Nobody ever got their eyebrows blown off by a fish." } },
    steamwheedle = { { id = "tp_sw", text = "The Cartel runs Booty Bay, Ratchet and Gadgetzan, and it'll sell to anybody with coin. That's not politics, friend, that's good business." } },
    _none = { { id = "tp_none", text = "Is there a fish in it? No? Then I can't help ya, pal, I'm strictly an angling man this week." } },
  },
}

-- Furmund: tauren in the Valley of Strength during the Feast of Winter Veil.
P:NPC {
  key = "furmund", id = TODO_NPC("Furmund"), name = "Furmund", gender = "male",
  bible = "bibles/missed_a.md", role = "elder", tier = "quest",
  communities = { "orgrimmar" }, temper = { "calm", "disapproving" }, values = { "traditional", "gentle" },
  notices = { "race", "class" },
  impression = {
    first = "Furmund stands apart from the Winter Veil stalls in the Valley of Strength, a tauren watching the goblins sell sweets with the patience of someone watching rain ruin a hide. He is not angry, only sorry, and he would like someone to ask him why.",
    third = "{name} met Furmund, a tauren troubled by what the goblins have made of Winter Veil.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You have come back to the quiet side of the valley, friend. I hoped you would; the old story is better shared than kept." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. I am not one for noise or chatter this Winter Veil, {class}, so speak if you must, but softly." },
    { id = "g_default", text = "Greetings to you this Winter Veil, {class}. Stand with me a moment, away from the noise of the stalls." },
    { id = "g_back", when = { metBefore = true }, text = "You have come back to the quiet side of the valley. I am glad of it, friend." },
    { id = "g_done", when = { questDone = TODO_QUEST("The Reason for the Season") }, text = "You carry the old story with you now, and I can see it sits well. May it warm you longer than any goblin's cider." },
  },
  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A child of the plains, here among the stalls. You remember how the season was kept in Mulgore, I hope, before it came with a price on it." },
  },
  start = "hello",
  nodes = {
    w2gift = {
      lines = {
        { id = "w2g_tauren", when = { race = "Tauren" }, text = "You know the answer as well as I, for our grandmothers gave it to us. A telling by the fire, of a hard winter that the herd came through together, given to someone who has not heard it before." },
        { id = "w2g_default", text = "A telling, given by the fire to someone who has not heard it before. Among my people, the best gift of the long nights is a story of a hard winter that the herd came through together." },
      },
      choices = {
        { text = "Would you give me such a telling?", next = "w2gift2" },
        { text = "A story won't fill a hungry belly, Furmund.", next = "BACK", reply = "No, but it reminds the full ones to share, friend, and that is nearly as good." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2gift2 = {
      lines = { { id = "w2g2_default", text = "A short one, then. In the winter my grandfather was born, the snow lay on Mulgore so deep the kodo could not graze, and every family on the mesa gave a little of its grain to the herd, until the grass returned to all of them at once. That is the season, friend, and it costs nothing at all." } },
      choices = { { text = "Thank you, Furmund. I will remember it.", next = "BACK", fx = { affinity = 1 } }, { text = "I have another question for you.", next = "BACK" } },
    },
    fm_orcs = {
      lines = { { id = "fm_orcs_l", text = "With feasting and shouting, as they keep everything. But I have seen old orcs stand quietly at the edge of the square when the bells ring, and I think the season reminds them of winters in Alterac with the Frostwolves." } },
      choices = {
        { text = "The Frostwolves keep the old ways still.", next = "fm_orcs2" },
        { text = "So the orcs remember more than they show.", next = "fm_orcs2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    fm_orcs2 = {
      lines = { { id = "fm_orcs2_l", text = "Still, and Thrall learned from them, which is why the season means something here even under the goblins' paper. A people who have known hard winters know what it is to be grateful for a warm fire." } },
      choices = {
        { text = "Then the season belongs to them too.", next = "BACK", fx = { learn = { "alterac" } } },
        { text = "I had something else on my mind, Furmund.", next = "BACK" },
      },
    },
    fm_snow = {
      lines = { { id = "fm_snow_l", text = "It is not, though the goblins will tell you it fell from the sky over Winterspring. I believe it is ground salt and white flour, and I have seen a grunt try to eat it." } },
      choices = {
        { text = "Did he like it?", next = "fm_snow2" },
        { text = "A little false snow. Did he like it?", next = "fm_snow2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    fm_snow2 = {
      lines = { { id = "fm_snow2_l", text = "He did not, and he complained to the goblin, and the goblin sold him a cup of something hot to wash it down. I will grant them this, friend, they never miss a chance to be useful at a price." } },
      choices = {
        { text = "That's the goblin way.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_active", when = { questActive = TODO_QUEST("The Reason for the Season") }, text = "Have you been to Sagorne Creststrider yet? He keeps to Grommash Hold, and he tells the story of the season better than I ever could." },
        { id = "h_default", text = "I am Furmund, of Thunder Bluff. I came to share the Feast of Winter Veil with our orc brothers, and I find the goblins of Smokywood Pastures have arrived before me and put the whole season up for sale." },
      },
      again = {
        { id = "h_again", text = "The quiet here is the only gift in this valley that no goblin has thought to put a price on. Share it with me." },
        { id = "h_again2", text = "Take your time, friend. The stalls will still be shouting when we finish." },
      },
      choices = {
        { text = "Do orcs truly keep a festival the goblins sell?", next = "fu_goblin" },
        { text = "What troubles you about the stalls?", next = "stalls" },
        { text = "What is the season truly about?", next = "season" },
        { text = "Tell me what you'd have me do.", next = "BUSINESS" },
        { text = "The goblins are only feeding people.", next = "feeding" },
        { text = "I am of Mulgore too. How did our elders keep the season?", next = "mulgore", when = { race = "Tauren" } },
        { text = "How do the orcs keep the season?", next = "fm_orcs" },
        { text = "The snow on the stalls isn't real, is it?", next = "fm_snow" },
        { text = "What gift would you give, if not a goblin's?", next = "w2gift" },
        { text = "Good Winter Veil, Furmund.", next = "END" },
      },
    },
    fu_goblin = {
      lines = {
        { id = "fug_default", narr = "He glances at the bright stalls of Smokywood Pastures across the valley and sighs.", text = "The goblins sell it, yes, with ribbons and sweets and a fat man in a red coat. But under the ribbons is something older. A long night, a fire kept burning, and a promise that the cold ends. Every people has that story. The goblins only found a way to put a price on it." },
      },
      choices = {
        { text = "What did the orcs call it, before?", next = "fu_go_before" },
        { text = "Does the price spoil it?", next = "fu_go_price" },
        { text = "Keep the old meaning. Ignore the ribbons.", next = "fu_go_old", fx = { align = { order = 1 } } },
        { text = "Let it change. A festival is what people make of it.", next = "fu_go_change", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    fu_go_before = {
      lines = {
        { id = "fugb_default", text = "In the Frostwolf valleys, they lit a great fire on the longest night and told the names of everyone who had died that year. Then they ate until they could not move, because the living should be fed. I like that better than the red coat." },
      },
      choices = {
        { text = "That's a fine tradition.", next = "BACK", reply = "It is. Light a fire tonight, friend, and say one name.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    fu_go_price = {
      lines = {
        { id = "fugp_default", text = "Only if you let it. A child in the Drag with a goblin sweet in his hand is happy, and happiness is never cheap, whatever the coin. I only wish they'd stop selling the fruitcake." },
      },
      choices = {
        { text = "The fruitcake is indefensible.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    fu_go_old = {
      lines = {
        { id = "fugo_default", narr = "He nods, pleased.", text = "Good. Wear the ribbons if you like, but remember the fire beneath them. That is the reason for the season, as the goblins say, though I doubt they know what it means." },
      },
      choices = {
        { text = "I'll remember.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    fu_go_change = {
      lines = {
        { id = "fugc_default", text = "Perhaps you're right. My grandfather would have hated the red coat. My grandchildren love it. Every festival is a river, I suppose. The water changes. The river stays." },
      },
      choices = {
        { text = "Well said.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    stalls = {
      lines = { { id = "s_default", text = "They have taken a time of rest and remembering and hung bright paper on it, so that it may be sold by the crate. A young orc today could believe Winter Veil was invented by a merchant, and that grieves me." } },
      choices = {
        { text = "Who are Smokywood Pastures?", next = "smokywood" },
        { text = "I have another question for you, Furmund.", next = "BACK" },
      },
    },
    smokywood = {
      lines = { { id = "sm_default", text = "They are goblin traders who deal in holiday food and drink, and they are very good at it. I do not say their cider is poor, friend, only that a full belly is the smallest gift the winter has to give." } },
      choices = {
        { text = "Have you told them so?", next = "told" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    told = {
      lines = { { id = "t_default", text = "I have, and the goblin thanked me kindly and asked whether I would like my complaint wrapped. There is no quarrelling with such people, so I speak instead to those who pass, one at a time, as the grass grows." } },
      choices = { { text = "I have another matter to ask about.", next = "BACK" } },
    },
    season = {
      lines = {
        { id = "se_shaman", when = { class = "SHAMAN" }, text = "You speak with the elements, so you have felt the land go quiet under the snow. The season honors that quiet, and Sagorne Creststrider in Grommash Hold knows the whole of the telling, as one shaman to another." },
        { id = "se_default", text = "It is older than any stall, and it belongs to the turning of the land, when the winter lays its veil down and the earth rests beneath it. I know the heart of the story, but Sagorne Creststrider in Grommash Hold knows the words." },
      },
      choices = {
        { text = "Why not tell it yourself?", next = "yourself" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yourself = {
      lines = { { id = "y_default", text = "Water is best taken from the spring, and a story from the one who keeps it. Sagorne is a shaman and a patient teacher, and the walk to the Hold will carry you clear of the noise besides." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    mulgore = {
      lines = { { id = "mu_default", text = "We kept it with fires on the high mesas and long tellings through the dark, and every hunter brought back a share for those who could not hunt. Nobody sold anything, little one, because nobody owned the winter." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    feeding = {
      lines = { { id = "f_default", text = "True enough, and I would not take one sweet from a child's hand. I ask only that the feast have a reason behind it, for a herd that forgets why it gathers will one day forget to gather at all." } },
      choices = { { text = "That's fairly said. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I am of Thunder Bluff, and I walk to Orgrimmar each winter to keep the feast with the orcs. It is a long road, and a good one." } },
    _none = { { id = "tp_none", text = "I cannot say, friend. I am only a visitor here, and I know the plains better than these canyons." } },
  },
}

-- Cenarion Emissary Blackhoof: the Cenarion Circle's voice in the Valley of Wisdom.
P:NPC {
  key = "emissary_blackhoof", id = TODO_NPC("Cenarion Emissary Blackhoof"), name = "Cenarion Emissary Blackhoof", gender = "male",
  bible = "bibles/missed_a.md", role = "emissary", tier = "quest",
  communities = { "orgrimmar" }, temper = { "calm", "grave" }, values = { "balance", "patient" },
  notices = { "class", "race" },
  impression = {
    first = "Cenarion Emissary Blackhoof stands in the Valley of Wisdom in the plain leathers of the Circle, a tauren who speaks for druids of two peoples and belongs wholly to neither camp. He has come to ask Orgrimmar for help, and he asks without hurry.",
    third = "{name} met Cenarion Emissary Blackhoof, who speaks for the Cenarion Circle in Orgrimmar.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "The winds have brought you back to me, friend. The Circle has noticed your work, and so have I, and I am glad of it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "We meet again. I will hear you, {class}, though the Circle has asked me to be careful whom I trust, and I am being careful." },
    { id = "g_default", text = "The winds have brought you to me, {class}, and I am glad of it. The Cenarion Circle has need of willing hands." },
    { id = "g_back", when = { metBefore = true }, text = "We meet again, friend. The sands have not grown quieter since we last spoke." },
  },
  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "A druid, and one who has walked in Moonglade, I think. Then you know already that the Circle asks nothing lightly." },
  },
  start = "hello",
  nodes = {
    w2dream = {
      lines = {
        { id = "w2d_druid", when = { class = "DRUID" }, text = "No more than you have, young one, and perhaps less. Only the arch druids walk the Dream in truth, and those I know have come back quieter than they went, as though something there has begun to trouble them." },
        { id = "w2d_default", text = "No, and few in the Circle have. Only the arch druids walk the Dream in truth, and those I know have come back quieter than they went, as though something there has begun to trouble them." },
      },
      choices = {
        { text = "What troubles them?", next = "w2dream2" },
        { text = "Dreams seem a poor place to fight a war.", next = "BACK", reply = "The druids would not agree, but I confess I am happier with sand under my hooves." },
        { text = "I'd like to talk about something else, Emissary.", next = "BACK" },
      },
    },
    w2dream2 = {
      lines = { { id = "w2d2_default", text = "They will not say, and a wise emissary does not press an arch druid. I tend the hurts I can see, in the sands and the hills, and leave the Dream to those whose spirits are strong enough to bear it." } },
      choices = { { text = "Then the sands are enough work for us.", next = "BACK" }, { text = "I had something else on my mind.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_druid", when = { class = "DRUID" }, text = "I am Blackhoof, emissary of the Cenarion Circle. You and I answer to the same teachers, young one, so I will speak plainly: the Circle is stretched thin in Silithus, and it has sent me to ask the Horde for aid." },
        { id = "h_default", text = "I am Blackhoof, and I speak in Orgrimmar for the Cenarion Circle. We are druids, tauren and night elf together, and we tend the land's hurts wherever they open, which of late means the desert of Silithus." },
        { id = "h_dr_young", when = { class = "DRUID", maxLevel = 20 },
          text = "A young druid, so far from Elder Rise! The Circle will ask more of you than you can give for many seasons yet, so go home to Turak, and grow, and come back to me when the desert won't eat you whole." },
        { id = "h_dr_sixty", when = { class = "DRUID", minLevel = 55 },
          text = "You carry the whole of the path now, the bear and the cat and the moon, and I can feel it from here. The Circle at Cenarion Hold could use a druid like you more than it can say, and I'll say it for them." },
      },
      again = {
        { id = "h_again", text = "There is more on your mind, I think. Speak it, and I will answer as the Circle would." },
        { id = "h_again2", text = "A question costs the land nothing, friend." },
      },
      choices = {
        { text = "Why does the Circle work with the Alliance too?", next = "bh_both" },
        { text = "What is happening in Silithus?", next = "silithus" },
        { text = "Tauren and night elves, working together?", next = "together" },
        { text = "How can I help the Circle?", next = "BUSINESS" },
        { text = "You'd ask the orcs for help?", next = "orcs" },
        { text = "What would the Circle ask of a druid like me?", next = "d_hold", when = { class = "DRUID", minLevel = 50 } },
        { text = "Does Malfurion know what stirs in Silithus?", next = "d_stormrage", when = { class = "DRUID", minLevel = 50 } },
        { text = "Would the Circle ever take an orc or troll as a druid?", next = "d_horde", when = { race = { "Orc", "Troll" } } },
        { text = "Have you ever walked the Emerald Dream?", next = "w2dream" },
        { text = "Walk with the Earth Mother.", next = "END" },
      },
    },
    bh_both = {
      lines = {
        { id = "bhb_default", narr = "He leans on his staff, and the feathers in his mane stir in a wind you cannot feel.", text = "Does a fire ask which banner you fly before it burns your forest? Tauren and night elves have both walked the Dream since before the Horde had a name. In Moonglade, we leave our banners at the gate, or we leave Moonglade." },
      },
      choices = {
        { text = "Do the orcs here trust you for it?", next = "bh_bo_trust" },
        { text = "Do you have night elf friends?", next = "bh_bo_friends" },
        { text = "Nature is above the wars of mortals. The Circle is right.", next = "bh_bo_above", fx = { align = { order = -1 } } },
        { text = "A tauren's first loyalty should be to the Horde.", next = "bh_bo_horde", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    bh_bo_trust = {
      lines = {
        { id = "bhbt_default", text = "Some do. Some spit when I pass. The Warchief trusts me, and that is enough to keep the spit off my hooves. I do not ask the others to understand. Only to let me work." },
      },
      choices = {
        { text = "That takes patience.", next = "BACK", reply = "Patience is the first thing the Circle teaches, and the last thing it masters.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    bh_bo_friends = {
      lines = {
        { id = "bhbf_default", text = "One. A kaldorei druid I trained beside in Moonglade, long before Orgrimmar stood. We have not spoken since the Warsong went into Ashenvale. I hope he is well. I would not know how to ask." },
      },
      choices = {
        { text = "Maybe one day you can.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    bh_bo_above = {
      lines = {
        { id = "bhba_default", narr = "He inclines his great head.", text = "You would make a fine druid, I think. The wars of the young races come and go. The Earth Mother remains, and so must those who guard her." },
      },
      choices = {
        { text = "Thank you, Emissary.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    bh_bo_horde = {
      lines = {
        { id = "bhbh_default", text = "Cairne would say the same, and I honor him. But Cairne also sends his druids to Moonglade, and he knows what they do there. Loyalty to the Horde and loyalty to the land are not always the same road." },
      },
      choices = {
        { text = "Fair point.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    d_hold = {
      big = true,
      lines = { { id = "dr_bh_default", text = "Everything, I'm afraid, and gently. The druids at Cenarion Hold are stretched across a desert that wants them dead, and they need bears to stand before the hives and healers to keep the bears standing. They'll also ask you to set down the Horde's quarrels at the gate, which for some is the hardest part." } },
      choices = {
        { text = "Then I'll set them down. The land comes first.", next = "BACK",
          reply = "The Circle would welcome you, and I'll write to the Hold that you're coming. Bring water; the desert takes it from you faster than you'd think.",
          fx = { affinity = 1, align = { honor = 1 }, opinion = { druids = "balance" } } },
        { text = "I'll serve the Circle, but I won't forget the Horde.", next = "BACK",
          reply = "Nor should you, and I haven't either, whatever the elves think. Only keep your quarrels outside the Hold's walls, and we'll get along well enough.",
          fx = { align = { honor = -1 }, opinion = { druids = "balance" } } },
        { text = "Who leads the Circle in the desert?", next = "d_hold2" },
      },
    },
    d_hold2 = {
      lines = { { id = "dr_bh2_default", text = "Keepers and arch druids who answer to Moonglade, and Moonglade answers to Keeper Remulos while Malfurion sleeps. I won't pretend every one of them is glad to see a tauren in their councils, but they've all learned that a tauren bear holds a line as well as any elf." } },
      choices = { { text = "I had something else on my mind, Emissary.", next = "BACK", fx = { learn = { "cenarion_circle" } } } },
    },
    d_stormrage = {
      lines = { { id = "dr_bs_default", text = "If he does, he hasn't said so; he sleeps in the Dream, and the Dream is troubled enough on its own account. The elders of the Circle say the night elves sealed something behind that great wall long ago, and I think if Malfurion were awake, he'd be standing in the desert beside us." } },
      choices = {
        { text = "Then we'll have to stand there in his place.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "Let's speak of something else, Emissary.", next = "BACK" },
      },
    },
    d_horde = {
      big = true,
      lines = {
        { id = "dr_bo_default", text = "No orc has ever asked, which surprised me, because your shamans listen to the land as closely as any druid. The Circle is slow to open a door, friend, and it took Malfurion's own word to open one for my people, but I'd carry the request to Moonglade myself if an orc ever brought it to me." },
        { id = "dr_bo_troll", when = { race = "Troll" }, text = "None has asked, and I'll be honest, the kaldorei of the Circle remember the old troll empires as the hand that burned their first forests. I'd carry the request to Moonglade if a Darkspear brought it to me, but I'd not promise you a kind answer." },
      },
      choices = {
        { text = "Then the Circle isn't as neutral as it claims.", next = "BACK",
          reply = "It isn't, and I've said as much in Moonglade, and been glared at for it. Neutral is a thing we try to be, friend, not a thing we are.",
          fx = { align = { order = -1 }, opinion = { druids = "wary" } } },
        { text = "My people have the spirits. We don't need the Circle.", next = "BACK",
          reply = "Perhaps not, and your shamans have done well by the land without us. The Circle would still be glad of your help in Silithus, if not of your vows.",
          fx = { align = { order = 1 }, opinion = { druids = "balance" } } },
        { text = "Let me ask you about something else, Emissary.", next = "BACK" },
      },
    },
    silithus = {
      lines = { { id = "s_default", text = "The silithid are stirring there, great insects that tunnel and build and strip the land bare around their hives. The Circle keeps a hold in the desert to watch them, and those who watch are too few for what they see.", fx = { learn = { "silithid" } } } },
      choices = {
        { text = "Where do the silithid come from?", next = "from" },
        { text = "I've seen their hives elsewhere.", next = "elsewhere" },
        { text = "Can we turn to something else, Emissary?", next = "BACK" },
      },
    },
    from = {
      lines = { { id = "f_default", text = "From the far south of the desert, behind a great wall the night elves raised long ago and do not like to speak of. I have asked my elder brothers of the Circle what sleeps behind it, and they answer me with silence." } },
      choices = { { text = "Let me ask you another question.", next = "BACK" } },
    },
    elsewhere = {
      lines = { { id = "e_default", text = "You have seen more than most, for they have dug into Tanaris, Feralas and the Thousand Needles as well. One hive is a wound, friend, and many hives so far apart are a sickness, which is why the Circle no longer waits." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    together = {
      lines = {
        { id = "t_tauren", when = { race = "Tauren" }, text = "You know the tale as I do, that it was the night elves who woke the druid's gift in our people again. A herd does not forget who led it to water, whatever banners fly now." },
        { id = "t_default", text = "In Moonglade and in the Circle's camps, yes, though seldom anywhere else. The land does not ask which banner a healer was born under, and so we have agreed not to ask it of each other." },
      },
      choices = {
        { text = "That peace can't be easy to keep.", next = "peace" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    peace = {
      lines = { { id = "p_default", text = "It is not, and I will not pretend otherwise in a city whose kin cut timber in Ashenvale. There are elves in the Circle who will not share a fire with me, and still we stand the same watch." } },
      choices = { { text = "I have another matter to ask about.", next = "BACK" } },
    },
    orcs = {
      lines = { { id = "o_default", text = "Early help is cheaper than late begging. The silithid will not stop at the desert's edge, and the orcs have strength to spare and a warchief who listens to shaman." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I was a hunter on the plains of Mulgore before I was a druid, and a druid before I was an emissary. Each seemed a long walk at the time." } },
    silithid = { { id = "tp_sil", text = "They are many, and they are patient, and they do not tire. The Circle watches them from its hold in Silithus." } },
    _none = { { id = "tp_none", text = "That lies outside what the Circle sent me to speak of, friend. Ask among the orcs, whose city this is." } },
  },
}
