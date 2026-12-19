-- Dustwallow, the missed folk (2 of 3): the Theramore Guard. Brother Karman and the Combat Masters by the
-- dummies, Captain Andrews' Red Team (Jarad, Lana, Tark) and Captain Thomas' Blue Team (Edward, Kahil,
-- Narrisha) in the sparring yard, Guard Lasiter at the butts, Guard Byron in the town, Pained in the Lady's
-- tower and Captain Wymor at Sentry Point. Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.dustwallow")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Combat Master Criton: drills recruits at the training dummies.
P:NPC {
  key = "combat_master_criton", id = TODO_NPC("Combat Master Criton"), name = "Combat Master Criton", gender = "male",
  bible = "bibles/missed.md", role = "soldier", tier = "service",
  communities = { "theramore" }, temper = { "loud", "exacting" }, values = { "discipline" },
  notices = { "soldier", "kit" },
  impression = {
    first = "Combat Master Criton drills the Theramore recruits at the training dummies, and his voice carries clear across the yard to the harbour. He corrected my stance before he'd asked my name.",
    third = "{name} met Combat Master Criton, who drills recruits for the Theramore Guard.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "There you are! Feet apart, yes, perfect. You've been practicing. Come, show me." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Feet apart! No, wrong. Wrong again. What do you want?" },
    { id = "g_default", text = "Feet apart, {class}, you're standing like a man waiting for a carriage! There, that's better, now what do you want?" },
    { id = "g_back", when = { metBefore = true }, text = "Back in my yard, and still leaning on your back foot. We'll mend that yet." },
  },
  notice = {
    { id = "n_warrior", cat = "soldier", when = { class = "WARRIOR" },
      text = "Now there's a grip that's held a sword in earnest. Stand by that dummy a moment, so these recruits can see what a wrist is supposed to do." },
    { id = "n_dull", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Your kit's a disgrace, and you'd be scrubbing the yard for it if you were one of mine. See the smith before you see the marsh again." },
  },
  start = "hello",
  nodes = {
    yworst = {
      lines = {
        { id = "ybcombatmastercriton1", text = "A fisherman's son who dropped his sword eleven times on his first morning. He's a sergeant on the north wall now, and the best I ever trained, so don't you tell me who can't learn." },
        { id = "ybcombatmastercriton2", when = { class = "WARRIOR" }, text = "Worse than you, if you can believe it. He's a sergeant now. Don't tell him I said that about either of you." },
      },
      choices = {
        { text = "Good footwork wins more fights than strength.", next = "BACK", reply = "Yes! Finally, someone who listens.", fx = { align = { order = 1 } } },
        { text = "Strength beats footwork every time.", next = "BACK", reply = "Every time, until you fall on your face. Feet apart!", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ylordaeron = {
      lines = {
        { id = "ycombatmastercriton1", text = "Hard and honest, till the end. We drilled for orcs and got the dead instead, and every lesson I'd taught was half wrong. I rebuilt the whole drill on the ship coming over, and I've been fixing it since." },
      },
      choices = {
        { text = "What did you change?", next = "ychange" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ychange = {
      lines = {
        { id = "ycombatmastercriton2", text = "I teach them to stand when their friend falls, and not to look. That's the hardest lesson there is, because a dead friend may be standing again a minute later, and you've got to be ready." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yszigeti = {
      lines = {
        { id = "ycombatmastercriton3", text = "On swords, never. On soldiers, always. He wants them to think for themselves when the line breaks, and I want the line never to break. We argue about it over supper twice a week." },
      },
      choices = {
        { text = "Who's right?", next = "yright" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    yright = {
      lines = {
        { id = "ycombatmastercriton4", text = "Tell me, then, since you're standing there with an opinion on your face." },
      },
      choices = {
        { text = "The line is everything. Hold it and live.", next = "BACK", reply = "Ha! I'll tell him a stranger agrees with me, and he'll smile that quiet smile and say nothing.", fx = { align = { order = 1 } } },
        { text = "A soldier who thinks for himself survives the breaking.", next = "BACK", reply = "Szigeti would buy you a drink for that. Mind he doesn't make a duellist of you.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Combat Master Criton. They send me farm boys and sailors, and in a season I send the captains back something that can hold a line. The dummies don't complain, which is more than I can say for the recruits." },
      },
      again = {
        { id = "h_again", text = "Be quick; they slack off when I turn my back." },
        { id = "h_again2", text = "Raise your voice over the hammering, and stand where I can see both you and those slackers by the dummies." },
      },
      choices = {
        { text = "What do you teach them first?", next = "first" },
        { text = "How are this year's recruits?", next = "recruits" },
        { text = "Who takes them after you?", next = "after" },
        { text = "What was it like soldiering in Lordaeron?", next = "ylordaeron" },
        { text = "Do you and Szigeti agree on much?", next = "yszigeti" },
        { text = "Run me through your drill.", next = "BACK", when = { class = "WARRIOR" }, reply = "Shield up, feet wide, and take my count. Not bad. Not good, but not bad, and better than this lot by a mile." },
        { text = "What's the worst recruit you ever had?", next = "yworst" },
        { text = "What makes a recruit worth keeping?", next = "w7_keep" },
        { text = "Carry on, Combat Master.", next = "END" },
      },
    },
    w7_keep = {
      lines = {
        { id = "w7_keep_l1", text = "Getting up. I don't care if they fall, I don't care if they cry, I care whether they get up again before I've finished shouting. The ones who stay down I send to Thomas for desk work, and the ones who get up I keep." },
      },
      choices = {
        { text = "Have you ever been wrong about one?", next = "w7_keep2" },
        { text = "That's harsh.", next = "w7_keep3" },
        { text = "Let me ask you about something else, Combat Master.", next = "BACK" },
      },
    },
    w7_keep2 = {
      lines = {
        { id = "w7_keep2_l1", text = "Once. A girl from the fishing boats who stayed down three times her first morning, and I sent her off. Narrisha, her name was. Thomas took her, and now she's the best of his Blues and won't let me forget it." },
        { id = "w7_keep2_l2", when = { class = "WARRIOR" }, text = "Once, and it still stings. Narrisha stayed down three times and I sent her away; Thomas made her a Blue, and she's the cleverest fighter in the yard. You'll know the lesson: getting up isn't the only kind of courage." },
      },
      choices = {
        { text = "Even you learn something.", next = "BACK", reply = "Don't tell the recruits. They'll want to teach me more." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w7_keep3 = {
      lines = {
        { id = "w7_keep3_l1", text = "The marsh is harsher, and the dragons harsher still. I'd rather they cry in my yard than die out there." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    first = {
      lines = { { id = "f_default", text = "How to stand, and then how to stand when they're tired, and then how to stand when the man next to them has gone down. Swordwork is easy next to that, and it's the standing that keeps a wall." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    recruits = {
      lines = { { id = "r_default", text = "Keen, and green as marsh water, the lot of them. They grew up on this island hearing about the war, and every one thinks he'd have won it faster, so my first job is to scare them properly." } },
      choices = {
        { text = "And how do you scare them?", next = "scare" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    scare = {
      lines = { { id = "s_default", text = "I let Szigeti spar with them for a morning, and they come back to me quiet and attentive. He's never raised his voice in his life, and he's put more recruits on their backs than the fever has." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    after = {
      lines = { { id = "a_default", text = "Andrews gets half and Thomas gets half, Red Team and Blue, and they knock the last of the softness out against each other. The two of them would wager their pensions on a sparring bout, and I've seen them come near it." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
  },
  topics = {
    szigeti = { { id = "ycombatmastercriton5", text = "The quietest man on the island, and the most dangerous with a blade." } },
    recruits = { { id = "ycombatmastercriton6", text = "Farm boys and fishermen's sons. I'll make soldiers of them yet." } },
    background = { { id = "tp_bg", text = "Sergeant of foot in Lordaeron's army, and then the Lady's. I've trained three kinds of soldier for three kinds of war." } },
    _none = { { id = "tp_none", text = "Not my yard, not my worry. Ask the officers inside." } },
  },
}

-- Combat Master Szigeti: the quiet one who spars with recruits.
P:NPC {
  key = "combat_master_szigeti", id = TODO_NPC("Combat Master Szigeti"), name = "Combat Master Szigeti", gender = "male",
  bible = "bibles/missed.md", role = "soldier", tier = "service",
  communities = { "theramore" }, temper = { "quiet", "exact" }, values = { "skill" },
  notices = { "soldier", "class" },
  impression = {
    first = "Combat Master Szigeti teaches the Theramore Guard to fight, and he does it almost without speaking. Where Criton shouts, Szigeti simply shows a recruit the ground, and then helps him up.",
    third = "{name} met Combat Master Szigeti, who teaches swordwork to the Theramore Guard.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Good day, friend. You may stand closer today; I trust you to keep clear." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You may watch. Stand clear, and stay clear." },
    { id = "g_default", text = "Good day, {class}. You may watch, if you stand clear of the swing." },
    { id = "g_back", when = { metBefore = true }, text = "You've come back. You watched closely last time, and I noticed that." },
  },
  notice = {
    { id = "n_blade", cat = "soldier", when = { class = { "WARRIOR", "ROGUE", "PALADIN" } },
      text = "You shifted your weight when that recruit lunged, without thinking of it. Someone taught you well, or something tried hard to kill you, and either will do." },
  },
  start = "hello",
  nodes = {
    ychoose = {
      lines = {
        { id = "ybcombatmasterszigeti1", text = "My father was a fencing master in Lordaeron's capital, and he taught nobles to duel for honour. I learned it as a game. The war taught me it was not, and I have taught it differently since." },
        { id = "ybcombatmasterszigeti2", when = { class = "ROGUE" }, text = "You would understand. A blade is a conversation. The sooner one stops talking, the better." },
      },
      choices = {
        { text = "Precision is the heart of swordsmanship.", next = "BACK", reply = "It is. My father taught me that.", fx = { align = { order = 1 } } },
        { text = "A sword is for hacking, not dancing.", next = "BACK", reply = "Hack somewhere else, then.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yfamily = {
      lines = {
        { id = "ycombatmasterszigeti1", text = "A wife and a daughter, in Andorhal. I was on the walls of the capital when the plague came there. I have not learned what happened to them, and I have stopped asking anyone who might know." },
      },
      choices = {
        { text = "I'm sorry.", next = "ysorry" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ysorry = {
      lines = {
        { id = "ycombatmasterszigeti2", text = "Thank you. The recruits do not know this, and I would prefer they did not. They should think their teacher has nothing but the sword, so they do not wonder what they themselves might lose." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yteams = {
      lines = {
        { id = "ycombatmasterszigeti3", text = "Both are good, and both are too fond of the game. Andrews and Thomas wager on bouts, and the guards fight to win the wager instead of to stay alive. I have said so, and they have laughed." },
      },
      choices = {
        { text = "Should the wagers stop?", next = "ywagers" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ywagers = {
      lines = {
        { id = "ycombatmasterszigeti4", text = "I have been asked to decide whether to report it to Captain Vimes. It would end the game, and the game keeps them keen." },
      },
      choices = {
        { text = "Report it. Training is not a game.", next = "BACK", reply = "Then I will, gently. Andrews will sulk for a week, and Thomas will make a list of reasons I was wrong.", fx = { align = { order = 1 } } },
        { text = "Let it be. Keen soldiers train harder.", next = "BACK", reply = "Perhaps. I will watch, and if anyone is hurt for a cask of rum, I will not wait to ask you.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Szigeti. Criton teaches them to stand in a line, and I teach them what to do when the line has broken and it's one man against another. I hope they never need my half, though they usually do." },
      },
      again = {
        { id = "h_again", text = "I'll answer between bouts." },
        { id = "h_again2", text = "Yes, what else would you ask? Quietly, please; I listen better than I shout, which surprises Criton daily." },
      },
      choices = {
        { text = "You don't shout the way Criton does.", next = "quiet" },
        { text = "What mistake do recruits make most?", next = "mistake" },
        { text = "Would you show me that last counter?", next = "counter", when = { class = { "WARRIOR", "ROGUE", "PALADIN" } } },
        { text = "Did you have a family in Lordaeron?", next = "yfamily" },
        { text = "What do you think of the Red and Blue teams?", next = "yteams" },
        { text = "My people fought the undead too.", next = "BACK", when = { race = "NightElf" }, reply = "I know your Sentinels at Hyjal only from the stories the Lady's guards told. If half of it is true, I'd learn a great deal from watching one of you." },
        { text = "Who taught you the sword?", next = "ychoose" },
        { text = "What do you do after the recruits leave the yard?", next = "w7_after" },
        { text = "I'll stand clear. Good day.", next = "END" },
      },
    },
    w7_after = {
      lines = {
        { id = "w7_after_l1", text = "I practise alone, by lamplight, the forms my father taught me. Most of them are useless against an ogre or a dragon, but they keep my hands honest, and they remind me of who I was before the plague." },
      },
      choices = {
        { text = "Teach me one of them.", next = "w7_after2" },
        { text = "Forms won't save you in a real fight.", next = "w7_after3" },
        { text = "I'd like to talk about something else, Szigeti.", next = "BACK" },
      },
    },
    w7_after2 = {
      lines = {
        { id = "w7_after2_l1", text = "There is one called the Courtier's Bow, where you bend as if in greeting and come up inside your opponent's guard. My father thought it very elegant. I think it very rude, and therefore very useful." },
        { id = "w7_after2_l2", when = { class = { "ROGUE", "WARRIOR" } }, text = "The Courtier's Bow. You have quick hands, so watch: bend as in greeting, come up inside the guard, and the blade is already where it needs to be. My father used it at court. I used it on the walls." },
      },
      choices = {
        { text = "A rude bow. I like it.", next = "BACK", reply = "Practise it on Criton. He'll never see it coming." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w7_after3 = {
      lines = {
        { id = "w7_after3_l1", text = "No, but they will save me from forgetting. Some nights that is the harder fight." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    quiet = {
      lines = { { id = "q_default", text = "A man who's shouted at learns to listen for shouting, and there'll be none of that when it matters. I'd rather they learned to watch a blade, since a blade never warns you first." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    mistake = {
      lines = { { id = "m_default", text = "They look at the sword, when they ought to look at the shoulder that moves it. The shoulder tells you the truth a half second before the steel does, and a half second is a long life in a fight." } },
      choices = {
        { text = "Where did you learn that?", next = "learn" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    learn = {
      lines = { { id = "l_default", text = "Against the undead, in the last days of Lordaeron, where it didn't work at all. The dead have no tells, and so I learned everything else twice as well, to make up the difference." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    counter = {
      lines = { { id = "c_default", text = "Step inside the cut, not away from it, and let his own arm carry him past you. It feels like walking into the blow, and that's the reason nobody expects it." } },
      choices = { { text = "Inside the cut. My thanks.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    lordaeron = { { id = "ybcombatmasterszigeti3", text = "My father taught fencing there. The city is gone now, and so is he." } },
    andorhal = { { id = "ycombatmasterszigeti5", text = "I would rather not speak of Andorhal." } },
    criton = { { id = "ycombatmasterszigeti6", text = "He shouts, and I don't. We want the same thing for them, though we argue about how." } },
    background = { { id = "tp_bg", text = "I was a swordsman in Lordaeron, and I'm one here. I've found it's the only trade that's always wanted." } },
    _none = { { id = "tp_none", text = "Couldn't say. I'd not guess at it." } },
  },
}

-- Captain Andrews: Red Team Captain.
P:NPC {
  key = "captain_andrews", id = TODO_NPC("Captain Andrews"), name = "Captain Andrews", gender = "male",
  bible = "bibles/missed.md", role = "soldier", tier = "service",
  communities = { "theramore" }, temper = { "bluff", "competitive" }, values = { "his_team" },
  notices = { "soldier" },
  impression = {
    first = "Captain Andrews leads the Red Team in Theramore's sparring yard, and he shouts his guards on like a man with coin riding on every bout. He swears the Reds have never lost fairly to Captain Thomas' Blues.",
    third = "{name} met Captain Andrews, who leads the Red Team of the Theramore Guard in training.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, you! Watch, Tark's about to land one! Now, what can I do for you, friend?" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hold on, Tark's about to land one. What do you want?" },
    { id = "g_default", text = "Hold a moment, {class}, Tark's about to land one! There, did you see that? Now, what can I do for you?" },
    { id = "g_back", when = { metBefore = true }, text = "Back to watch the Reds win? You've good taste, I'll say that." },
  },
  notice = {
    { id = "n_soldier", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "Now you look like you could give my lot a proper bout. Don't let Thomas talk to you first, for he poaches every good sword he sees." },
  },
  start = "hello",
  nodes = {
    ycame = {
      lines = {
        { id = "ybcaptainandrews1", text = "On the third ship of the fleet, with forty soldiers and no orders but the Lady's. Thomas was on the same deck, seasick the whole way, and I've reminded him of it at every wager since." },
        { id = "ybcaptainandrews2", when = { race = "Human" }, text = "You'd know the old kingdoms, then. We left Lordaeron with nothing but our swords, and we built this town with them, one plank at a time." },
      },
      choices = {
        { text = "A bit of competition keeps the soldiers sharp.", next = "BACK", reply = "Sharp as tacks! The Reds are ahead, too.", fx = { align = { order = 1 } } },
        { text = "Training games are a waste of time.", next = "BACK", reply = "You've never seen a real fight, then.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ywager = {
      lines = {
        { id = "ycaptainandrews1", text = "A cask of Kul Tiras rum and the right to choose the patrol rota for a month. Thomas has the rum locked in his quarters already, which is very confident of him, and I mean to drink it in front of him." },
      },
      choices = {
        { text = "What if you lose?", next = "ylose" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ylose = {
      lines = {
        { id = "ycaptainandrews2", text = "Then I walk the dawn patrol through the bog for a month, and Thomas makes sure I know he's sleeping late. It's happened twice, and I'll not let it happen a third time." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ysleep = {
      lines = {
        { id = "ycaptainandrews3", text = "I do. My Reds are young, and most of them have never seen a real enemy closer than a murloc. I trained men like them in Lordaeron, and I watched half of them go down at the first charge of the dead." },
      },
      choices = {
        { text = "How do you prepare them for that?", next = "yprepare" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yprepare = {
      lines = {
        { id = "ycaptainandrews4", text = "Some say make the yard as hard as the battlefield, and break them now so the enemy can't. Others say teach them to trust each other first, and the steel will follow. I go back and forth on it." },
      },
      choices = {
        { text = "Drill them hard. Discipline keeps soldiers alive.", next = "BACK", reply = "Aye, Criton would kiss you for that. I'll lean on them a little harder this week.", fx = { align = { order = 1 } } },
        { text = "Trust first. Men fight for the man beside them.", next = "BACK", reply = "I learned it the same way. Thomas will say I'm soft, and Thomas can say what he likes.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Captain Andrews, Red Team. Jarad, Lana and Tark are mine, and we train against Thomas and his Blues until both sides can fight in their sleep. A guard who's only ever hit straw is no use to the Lady." },
      },
      again = {
        { id = "h_again", text = "Keep an eye on the bout while you ask." },
        { id = "h_again2", text = "Quickly now, before Thomas chalks another point while I'm not looking." },
      },
      choices = {
        { text = "Who's winning, Red or Blue?", next = "winning" },
        { text = "Tell me about your three.", next = "three" },
        { text = "Is all this sparring for a real threat?", next = "threat" },
        { text = "What's the wager this season?", next = "ywager" },
        { text = "Do you ever lose sleep over the real fight?", next = "ysleep" },
        { text = "I'd spar with your Reds.", next = "BACK", when = { class = "WARRIOR" }, reply = "Would you? Then come by at dawn and take Jarad, and don't go easy, for he'll learn more from losing to you than winning against Edward." },
        { text = "How did you come to Theramore?", next = "ycame" },
        { text = "What do you tell your Reds before a bout?", next = "w7_speech" },
        { text = "Good luck to the Reds, Captain.", next = "END" },
      },
    },
    w7_speech = {
      lines = {
        { id = "w7_speech_l1", text = "I tell them the Blues are clever, and cleverness is a fine thing until someone hits it very hard. Then I tell Jarad not to hit anyone very hard, and Tark not to think too much, and Lana to keep them both honest." },
      },
      choices = {
        { text = "Does it work?", next = "w7_speech2" },
        { text = "That's not much of a speech.", next = "w7_speech3" },
        { text = "Let's speak of something else, Captain.", next = "BACK" },
      },
    },
    w7_speech2 = {
      lines = {
        { id = "w7_speech2_l1", text = "About as often as it doesn't. But they go in laughing, and a soldier who's laughing isn't frightened, and a soldier who isn't frightened fights better than any drill can teach." },
        { id = "w7_speech2_l2", when = { class = { "WARRIOR", "PALADIN" } }, text = "About half the time. You've stood in a line; you'll know that a laughing soldier is a brave one. Thomas thinks I'm not serious, but I'm serious about keeping them unafraid." },
      },
      choices = {
        { text = "Good approach.", next = "BACK", reply = "Tell Thomas you said so. He'll put it on his slate." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w7_speech3 = {
      lines = {
        { id = "w7_speech3_l1", text = "It's not meant to be. Speeches are for the real fight. In the yard, I'd rather they laughed." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    winning = {
      lines = { { id = "w_default", text = "Red, and you may tell Thomas I said so. He'll show you a tally that says otherwise, but he counts that business last month when Lana slipped in the mud, and no honest man would." } },
      choices = {
        { text = "What's between you and Thomas?", next = "thomas" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    thomas = {
      lines = { { id = "t_default", text = "Nothing but twenty years and a great many wagers. We came up through the ranks together, and I'd trust him with my life, which is exactly why I can't let him win at this." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    three = {
      lines = { { id = "th_default", text = "Jarad's strong and thinks that's enough, Tark's clever and thinks that's enough, and Lana's the only one who knows it takes both. Give me another year and I'll have three like her." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    threat = {
      lines = { { id = "tr_default", text = "It's for whichever one comes first. We've an inn burned on our own road, deserters loose in the marsh and a Horde camp to the north, and I'll not have my guards meet any of them for the first time with live steel." } },
      choices = { { text = "That's sound thinking. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    lordaeron = { { id = "ybcaptainandrews3", text = "I soldiered there before the fall. I don't like to talk about the end of it." } },
    thomas = { { id = "ycaptainandrews5", text = "Captain Thomas keeps a slate and a grudge, and I've never seen him lose either." } },
    red_team = { { id = "ycaptainandrews6", text = "Jarad, Lana and Tark, my three, and the best team in the yard whatever the slate says." } },
    background = { { id = "tp_bg", text = "I've been soldiering since before the Lady was grown. Lordaeron first, and Theramore for as long as she'll have me." } },
    _none = { { id = "tp_none", text = "Couldn't tell you. Ask Thomas, and then believe the opposite." } },
  },
}

-- Captain Thomas: Blue Team Captain.
P:NPC {
  key = "captain_thomas", id = TODO_NPC("Captain Thomas"), name = "Captain Thomas", gender = "male",
  bible = "bibles/missed.md", role = "soldier", tier = "service",
  communities = { "theramore" }, temper = { "dry", "methodical" }, values = { "his_team", "order" },
  notices = { "soldier" },
  impression = {
    first = "Captain Thomas leads the Blue Team in Theramore's sparring yard, and he keeps a running tally of every bout on a slate at his belt. He is quieter than Captain Andrews and at least as determined to beat him.",
    third = "{name} met Captain Thomas, who leads the Blue Team of the Theramore Guard in training.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Good day, friend. The figures show the Blues are ahead, and I'll gladly show you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Good day. If Andrews told you the Reds are ahead, he's wrong." },
    { id = "g_default", text = "Good day, {class}. If Andrews has told you the Reds are ahead, I have the figures here that say otherwise." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back. The tally has moved two bouts in our favour since you were last here." },
  },
  notice = {
    { id = "n_soldier", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You carry your shield arm properly, which I can't say of everyone in this yard. The Blue Team could use someone to show them how it's done." },
  },
  start = "hello",
  nodes = {
    ycame = {
      lines = {
        { id = "ybcaptainthomas1", text = "On the same ship as Andrews, and if he tells you I was seasick, he's exaggerating. I was mildly indisposed for eleven days, and I kept the ship's roster the entire time." },
        { id = "ybcaptainthomas2", when = { race = "Human" }, text = "You'd know how it was, then. Lordaeron gone and the east in chaos. We came west because the Lady asked, and we stayed because she was right." },
      },
      choices = {
        { text = "A methodical approach wins in the end.", next = "BACK", reply = "It does. Andrews would disagree, of course.", fx = { align = { order = 1 } } },
        { text = "Luck wins more fights than method.", next = "BACK", reply = "Luck runs out. Method does not.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ytally = {
      lines = {
        { id = "ycaptainthomas1", text = "Every bout, every point, every touch, written in chalk and copied into a ledger each evening. Andrews says I'm a clerk with a sword, and I say his memory improves remarkably when he's losing." },
      },
      choices = {
        { text = "Do you keep other ledgers?", next = "yledger" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yledger = {
      lines = {
        { id = "ycaptainthomas2", text = "One more, and it's not for wagers. I write down every guard who's left the island, by ship or by the marsh, and why, if I know it. The list's grown longer this year than I care to admit." },
      },
      choices = {
        { text = "What's the list for?", next = "ylist" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ylist = {
      lines = {
        { id = "ycaptainthomas3", text = "Memory is a soldier's duty too, deserters included. Some of the lads say a deserter's name should be struck from every record. I'm not sure I agree." },
      },
      choices = {
        { text = "Strike them. A traitor's name shames the Guard.", next = "BACK", reply = "By the regulation, aye, and you'll find Vimes agrees. I'll keep my list private, then.", fx = { align = { order = 1 } } },
        { text = "Keep them. Every name was a soldier once.", next = "BACK", reply = "Some of those names trained in this yard, and I'll not pretend they didn't.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yfar = {
      lines = {
        { id = "ycaptainthomas4", text = "Then I stop it, and the guard who pressed too hard runs the wall twice. We've had broken fingers and one broken nose, Jarad's, and Andrews claims that last one improved his looks." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Captain Thomas, Blue Team. Edward, Kahil and Narrisha train under me, and we meet Andrews' Reds in the yard most days. He believes in spirit and I believe in drill, and the slate will show you which wins more often." },
      },
      again = {
        { id = "h_again", text = "Precisely, please; I'll need to note the time of any question that interrupts the tally." },
        { id = "h_again2", text = "Counting and listening I can do at once." },
      },
      choices = {
        { text = "What does the slate say?", next = "slate" },
        { text = "Tell me about your three.", next = "three" },
        { text = "They say you saluted a little girl.", next = "sara" },
        { text = "How do you keep the tally so precisely?", next = "ytally" },
        { text = "What happens if a bout goes too far?", next = "yfar" },
        { text = "Your Blues could use some Light-forged discipline.", next = "BACK", when = { class = "PALADIN" }, reply = "They could use any discipline at all on a hot afternoon. Come and show them how a paladin holds a line, and I'll put it on the slate." },
        { text = "How did you come to Theramore?", next = "ycame" },
        { text = "What did Sara Pierce say to you?", next = "w7_sara" },
        { text = "Good luck to the Blues, Captain.", next = "END" },
      },
    },
    w7_sara = {
      lines = {
        { id = "w7_sara_l1", text = "She informed me she'd be joining the Blues in eight years, and asked whether there'd be a place for her brother as flag-bearer. I told her I'd need it in writing, and the next morning there was a note under my door, spelled very creatively." },
      },
      choices = {
        { text = "Did you keep the note?", next = "w7_sara2" },
        { text = "She'll make a fine guard.", next = "w7_sara3" },
        { text = "Can we turn to something else, Captain?", next = "BACK" },
      },
    },
    w7_sara2 = {
      lines = {
        { id = "w7_sara2_l1", text = "It's in my ledger, between the bout tallies for the spring and summer. Andrews says it's the only interesting page I've ever written. He may be right, though I'd never say so in his hearing." },
        { id = "w7_sara2_l2", when = { race = "Human" }, text = "In my ledger, on its own page. You'll remember being that age, perhaps, and being sure of what you'd become. I mean to hold her to it, if she still wants it when she's old enough." },
      },
      choices = {
        { text = "I hope she joins.", next = "BACK", reply = "So do I. The Blues could use her nerve." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w7_sara3 = {
      lines = {
        { id = "w7_sara3_l1", text = "She will, if she keeps half that nerve. I'll see she gets her chance." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    slate = {
      lines = { { id = "s_default", text = "It says the Blues lead by four bouts this season, or by five if you count the day Guard Lana went down in the mud. Andrews says the mud doesn't count, and I say the marsh won't ask whether the ground was fair." } },
      choices = {
        { text = "You and Andrews go back a long way.", next = "andrews" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    andrews = {
      lines = { { id = "a_default", text = "Twenty years, across two continents. He's the best captain in the Guard after Vimes, and if you repeat that to him I shall deny it and double his next wager." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    three = {
      lines = { { id = "t_default", text = "Edward is steady, Kahil is quick, and Narrisha thinks two moves ahead of both of them. None of the three is the strongest in the yard, and together they beat the strongest more often than not." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    sara = {
      lines = { { id = "sa_default", text = "The Pierce girl, yes. She marched up to me and announced she was joining the Guard, and a recruit that certain deserves a salute. I've pencilled her in for the Blue Team in about eight years." } },
      choices = { { text = "She'll hold you to it. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    vimes = { { id = "ybcaptainthomas3", text = "Captain Vimes commands the Guard. A sound man, and a tired one." } },
    andrews = { { id = "ycaptainthomas5", text = "Andrews is the best captain in the Guard after Vimes. I'll deny saying so." } },
    blue_team = { { id = "ycaptainthomas6", text = "Edward, Kahil and Narrisha. Steady, quick and clever, and that's a team." } },
    background = { { id = "tp_bg", text = "I've served since I was a boy, in Lordaeron and here. I've found that most problems give way to a list and some patience." } },
    _none = { { id = "tp_none", text = "I've no figures on that. Ask at the citadel." } },
  },
}

-- Guard Jarad: Red Team.
P:NPC {
  key = "guard_jarad", id = TODO_NPC("Guard Jarad"), name = "Guard Jarad", gender = "male",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "theramore" }, temper = { "cocky" }, values = { "strength" },
  notices = { "soldier" },
  impression = {
    first = "Guard Jarad fights for the Red Team in Theramore's sparring yard, and he hits like a falling mast. He is very sure that hitting hard is all there is to it.",
    third = "{name} met Guard Jarad of the Theramore Guard's Red Team.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Hey, you! Watch me land this one. Red Team's got the strongest arm in the yard!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Make it quick. I'm up in a moment." },
    { id = "g_default", text = "Make it quick, {class}, I'm up again in a moment. Red Team doesn't keep the Blues waiting, we just knock them down." },
    { id = "g_back", when = { metBefore = true }, text = "Back for another look? Stay and watch this time, I'm in good form today." },
  },
  notice = {
    { id = "n_warrior", cat = "soldier", when = { class = "WARRIOR" },
      text = "Those are a fighter's arms. I'd like to see which of us hits harder some day, though I think I know already." },
  },
  start = "hello",
  nodes = {
    x7_prize = {
      lines = { { id = "x7_prize_l", text = "Nothing, except the losers scrub the whole yard and oil everyone's mail before supper. That's worth more than gold, {class}, when you've had a week of mud and the Blues are on their knees with the brushes." } },
      choices = {
        { text = "And when the Reds lose?", next = "x7_prize2" },
        { text = "Let me ask something else, Jarad.", next = "BACK" },
      },
    },
    x7_prize2 = {
      lines = { { id = "x7_prize2_l", text = "Then I scrub faster than any of them, so nobody can say Red Team lost twice in a day. Lana says I'm the best scrubber on the island, and I've decided to take it as a compliment." } },
      choices = {
        { text = "Take it as one. It is.", next = "BACK", reply = "Ha! Then you're the first to agree with me about anything." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    x7_patrol = {
      lines = { { id = "x7_patrol_l", text = "Once, out to North Point Tower with a supply cart, and a pack of Bloodfen raptors came out of the reeds at us. I broke a spear on the first one and finished it with my fists, and the sergeant still tells it at supper." } },
      choices = {
        { text = "With your fists? Truly?", next = "x7_patrol2" },
        { text = "That sounds like luck more than strength.", next = "BACK", reply = "Luck, and Lana. The second raptor would have had my leg if she hadn't put her blade in its neck, and that's the part the sergeant leaves out." },
        { text = "I have another question for you, Jarad.", next = "BACK" },
      },
    },
    x7_patrol2 = {
      lines = {
        { id = "x7_patrol2_l", text = "Truly, though I'll admit the second raptor would have had my leg if Lana hadn't put her blade in its neck. That's the part the sergeant leaves out, and the part I think about." },
        { id = "x7_patrol2_w", when = { class = "WARRIOR" }, text = "Truly, and you'll know how that goes: the first one you remember, the second one you never saw coming. Lana put her blade in its neck before it took my leg, and that's the part I think about." },
      },
      choices = {
        { text = "Strength is fine, but trust your comrades more.", next = "BACK", reply = "I'm learning. Slowly. Don't tell Lana she was right.", fx = { align = { order = 1 } } },
        { text = "A strong arm settles most things. You did fine.", next = "BACK", reply = "Finally, someone with sense! Nobody in this yard listens.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, then.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Guard Jarad, Red Team, under Captain Andrews. I'm the strongest arm in this yard, and when I land a blow the other fellow knows the bout's over." },
      },
      again = {
        { id = "h_again", text = "I've a Blue to flatten, so make it quick." },
        { id = "h_again2", text = "Be quick about it; my arms are warmed up, and they'll cool if you make me stand here thinking." },
      },
      choices = {
        { text = "Strength is what wins fights.", next = "BACK", reply = "Ha! I keep telling everyone that!", fx = { align = { honor = 1 } } },
        { text = "Strength is nothing without patience.", next = "BACK", reply = "Patience is for the Blues. Watch this.", fx = { align = { honor = -1 } } },
        { text = "Who gives you the hardest bout?", next = "hardest" },
        { text = "Has anyone told you strength isn't everything?", next = "strength" },
        { text = "Who's the strongest on the Blue Team?", next = "xblue" },
        { text = "Have you ever lost a bout?", next = "xlost" },
        { text = "Strength isn't everything in a fight.", next = "xnot" },
        { text = "I'm a warrior too. Show me your stance.", next = "xwarrior", when = { class = "WARRIOR" } },
        { text = "What do you lift to stay so strong?", next = "w7_lift" },
        { text = "What does the winning team get after the bouts?", next = "x7_prize" },
        { text = "Have you fought anything outside this yard?", next = "x7_patrol" },
        { text = "Go flatten your Blue.", next = "END" },
      },
    },
    w7_lift = {
      lines = {
        { id = "w7_lift_l1", text = "Barrels at the docks, mostly, for the dock master, who pays me in fish. I carry two at a time from the ship to the warehouse every morning before drill, and Kahil says I'm the only guard who trains by doing chores." },
      },
      choices = {
        { text = "Does the dock master mind?", next = "w7_lift2" },
        { text = "Strength alone won't beat Kahil.", next = "w7_lift3" },
        { text = "Let me take this another way, Jarad.", next = "BACK" },
      },
    },
    w7_lift2 = {
      lines = {
        { id = "w7_lift2_l1", text = "He loves it. I'm cheaper than a mule and I don't bite, and he's started saving the heaviest casks for when I come by. Last week I carried one that turned out to be full of iron nails, and I didn't notice until I put it down." },
        { id = "w7_lift2_l2", when = { class = "WARRIOR" }, text = "He's delighted. You'd like it too, I bet; nothing builds the arms like a full cask of Kul Tiran rum. Come down one morning and we'll race to the warehouse." },
      },
      choices = {
        { text = "Sounds like good training.", next = "BACK", reply = "The best! And you get fish at the end." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w7_lift3 = {
      lines = {
        { id = "w7_lift3_l1", text = "So everyone tells me. But I'll beat him one day, and I'll do it by lifting something heavier than he can run from." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hardest = {
      lines = { { id = "h2_default", text = "Kahil, on the Blues, and it's maddening, because he hardly hits at all. He just isn't there when I swing, and by the third miss my arms feel like anchors." } },
      choices = {
        { text = "So how do you beat him?", next = "beat" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    beat = {
      lines = { { id = "b_default", text = "Lana says I should wait and let him come to me, and I hate to admit it works. I tried it once and had him on his back in a moment, and then I forgot and went back to swinging." } },
      choices = { { text = "Listen to Lana. Something else.", next = "BACK" } },
    },
    strength = {
      lines = { { id = "s_default", text = "The Captain says so too, and Szigeti, and Lana twice a day. I'll allow there might be something in it, but I notice none of them wants to stand in front of my swing." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    xblue = {
      lines = { { id = "xxblue_d", text = "Edward, if you ask the Blues, but he's just stubborn, not strong. He stands there like a wall and lets you hit him until your arms give out, which isn't the same as winning." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xlost = {
      narr = "He scowls at the far end of the yard, where Kahil is bouncing on his toes.",
      lines = { { id = "xxlost_d", text = "Once, to Kahil, and only because he ran circles around me until I fell over my own feet. The Captain made me run laps for a week, and Lana still hasn't stopped laughing." } },
      choices = {
        { text = "Did you learn anything from it?", next = "xlearn" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xlearn = {
      lines = { { id = "xxlearn_d", text = "I learned to keep my feet under me, and that Kahil gets tired if you make him wait. Tark says that's strategy, and I say it's common sense." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xnot = {
      lines = { { id = "xxnot_d", text = "Tark would agree with you, and Lana, and the Captain, and every Blue I've ever knocked down. Go on, what wins a fight, then?" } },
      choices = {
        { text = "Discipline. Strength without discipline breaks in a long fight.", next = "BACK", reply = "Hmph. You sound like Captain Andrews. Maybe I'll listen this time.", fx = { align = { order = 1 } } },
        { text = "Hit first and hit hardest. That's all there is.", next = "BACK", reply = "Ha! There, finally someone who talks sense in this yard.", fx = { align = { order = -1 } } },
      },
    },
    xwarrior = {
      lines = { { id = "xxwarrior_d", text = "Feet wide, weight low and swing from the hips, not the shoulders. Most of the young ones swing with their arms and wonder why they're tired in a minute, but you look like you know that already." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    blue_team = { { id = "tp_xblue_team", text = "Captain Thomas' lot. They're quick, but quick only gets you so far." } },
    red_team = { { id = "tp_xred_team", text = "Red Team's the strong one. Ask anyone, except the Blues." } },
   
    background = { { id = "tp_bg", text = "I hauled nets on the docks here before I enlisted. That's where the arms come from." } },
    _none = { { id = "tp_none", text = "No idea. Ask the Captain." } },
  },
}

-- Guard Lana: Red Team.
P:NPC {
  key = "guard_lana", id = TODO_NPC("Guard Lana"), name = "Guard Lana", gender = "female",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "theramore" }, temper = { "level" }, values = { "discipline" },
  notices = { "soldier" },
  impression = {
    first = "Guard Lana fights for the Red Team in Theramore, and she is the one the other Reds look to when a bout goes badly. She has heard quite enough about the day she slipped in the mud.",
    third = "{name} met Guard Lana of the Theramore Guard's Red Team.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Guard Lana. Good to see you, friend. Ask what you like." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Guard Lana. If it's about the mud, keep walking." },
    { id = "g_default", text = "Guard Lana, Red Team. If you've come to ask about the mud, {class}, you can keep walking." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again. You didn't mention the mud last time, and I appreciated it." },
  },
  notice = {
    { id = "n_soldier", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You've stood in a real line, haven't you? It shows in how you watch the whole yard and not just the nearest sword." },
  },
  start = "hello",
  nodes = {
    x7_lady = {
      lines = { { id = "x7_lady_l", text = "Once that I know of, from the tower window, the morning Jarad threw Kahil clean over the rail. Captain Andrews looked up, saw her there, and went the colour of a boiled crab." } },
      choices = {
        { text = "What did she say about it?", next = "x7_lady2" },
        { text = "I'd have liked to see that.", next = "x7_lady2" },
        { text = "Let me ask something else, Lana.", next = "BACK" },
      },
    },
    x7_lady2 = {
      lines = { { id = "x7_lady2_l", text = "She sent down a note asking whether Kahil was all right, and another asking that the rail be mended. The captain kept the first one, and I think he sleeps with it under his pillow." } },
      choices = {
        { text = "She cares for her guards, then.", next = "BACK", reply = "She knows every one of our names, which is more than some captains manage." },
        { text = "Can we turn to something else, then?", next = "BACK" },
      },
    },
    x7_team = {
      lines = { { id = "x7_team_l", text = "That depends on you. Tell me, when the line's about to break, do you push forward, think it through, or hold where you stand?" } },
      choices = {
        { text = "Push forward. Break them first.", next = "x7_team2", fx = { trait = { brave = 1 } } },
        { text = "Think it through. There's always an opening.", next = "x7_team2", fx = { trait = { curious = 1 } } },
        { text = "Hold. Someone has to.", next = "x7_team3", fx = { trait = { stern = 1 } } },
      },
    },
    x7_team2 = {
      lines = { { id = "x7_team2_l", text = "Push forward? You're Red, and you'd be either Jarad or Tark, and Light help me if I had to keep three of them in line. Captain Andrews would take you tomorrow, mind." } },
      choices = {
        { text = "Red it is, then.", next = "BACK", reply = "Good. I'll warn the Blues.", fx = { affinity = 1 } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_team3 = {
      lines = { { id = "x7_team3_l", text = "Hold where you stand? A Blue, I'm sorry to say, and you'd stand beside Edward and never move an inch. Narrisha would like you, which is how I know I'd never beat you." } },
      choices = {
        { text = "I'd go easy on you, Lana.", next = "BACK", reply = "Don't you dare. I'd never forgive it." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I fight for Captain Andrews, alongside Jarad and Tark. One of them thinks with his arms and the other thinks too much, and my work is mostly keeping the pair of them pointed at the Blues." },
      },
      again = {
        { id = "h_again", text = "Quick, I'm next up." },
        { id = "h_again2", text = "Quickly; I'm next in the ring, and if Jarad does something foolish while I'm talking, I'll want to have seen it." },
      },
      choices = {
        { text = "A level head is worth more than a strong arm.", next = "BACK", reply = "It is. Jarad doesn't think so.", fx = { align = { order = 1 } } },
        { text = "A strong arm beats a level head.", next = "BACK", reply = "Talk to Jarad, then.", fx = { align = { order = -1 } } },
        { text = "What did happen with the mud?", next = "mud" },
        { text = "Does the sparring make better guards?", next = "better" },
        { text = "How do you keep Jarad and Tark in line?", next = "xline" },
        { text = "Has Red Team been winning lately?", next = "xmud2" },
        { text = "You seem to watch the whole yard.", next = "xwatch" },
        { text = "I'm a paladin. Do you fight with faith?", next = "xpaladin", when = { class = "PALADIN" } },
        { text = "Who would you be if you weren't a guard?", next = "w7_else" },
        { text = "Does the Lady ever watch the bouts?", next = "x7_lady" },
        { text = "If I joined the Guard, which team would I suit?", next = "x7_team" },
        { text = "Good fortune in the next bout.", next = "END" },
      },
    },
    w7_else = {
      lines = {
        { id = "w7_else_l1", text = "A sailmaker, probably, like my mother, sitting on the docks with a needle and a mouthful of complaints. I'd have been good at it, too, but I'd have spent every day watching the guards drill and wishing." },
      },
      choices = {
        { text = "Do you ever regret it?", next = "w7_else2" },
        { text = "Sailmaking sounds safer.", next = "w7_else3" },
        { text = "I have another question for you, Lana.", next = "BACK" },
      },
    },
    w7_else2 = {
      lines = {
        { id = "w7_else2_l1", text = "Only on the wet mornings, when the yard is mud and Jarad is in a mood. My mother still makes my tabard every year, and she sews a little anchor into the hem, so I don't forget where I came from." },
        { id = "w7_else2_l2", when = { class = "PALADIN" }, text = "Only on the wet mornings. My mother sews an anchor into my tabard hem every year, and I wear it like you'd wear a holy symbol, I suppose. It reminds me who I'm guarding." },
      },
      choices = {
        { text = "That's a fine custom.", next = "BACK", reply = "It is. Don't tell Narrisha; she'd want one too." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w7_else3 = {
      lines = {
        { id = "w7_else3_l1", text = "Safer, aye. But my brother's a sailmaker, and I'd rather stand between him and the marsh myself." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mud = {
      lines = { { id = "m_default", text = "It rained, the yard turned to soup, and my heel went out from under me with Narrisha's sword already coming. She had the grace to help me up, and Captain Thomas had the gall to mark it on his slate." } },
      choices = {
        { text = "Narrisha sounds like a fair opponent.", next = "narrisha" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    narrisha = {
      lines = { { id = "n_default", text = "She's the best of the Blues, and we share a bunk room, so I hear about every bout twice. If it ever comes to real fighting, hers is the shield I'd want on my left." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    better = {
      lines = { { id = "b_default", text = "Straw doesn't feint and a comrade does. I'd rather take a bruise from Edward today than learn the same lesson from a raptor on the north road." } },
      choices = { { text = "Well put. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    xline = {
      lines = { { id = "xxline_d", text = "I tell Jarad to swing and Tark to stop thinking, and then I fight whoever's left standing on the Blue side. It's not complicated, but it took me a year to learn." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmud2 = {
      narr = "She nods toward a chalk-scrawled board nailed to the fence.",
      lines = { { id = "xxmud2_d", text = "Seven bouts to five this month, and two of the Blues' wins were Kahil running Jarad in circles. The Captains keep a tally on a board by the barracks, and Captain Thomas rubs it out when he thinks nobody's looking." } },
      choices = {
        { text = "Does Captain Andrews know?", next = "xfall" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xfall = {
      lines = { { id = "xxfall_d", text = "He knows, and he chalks it back in every morning before drill. It's the closest thing to a war this yard has seen, and I think both of them enjoy it more than they'd admit." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwatch = {
      lines = { { id = "xxwatch_d", text = "Somebody has to. The best fighter in a line isn't the one with the biggest swing, it's the one who notices the gap before it opens. Do you think a soldier's first duty is to her team or to herself?" } },
      choices = {
        { text = "To her team. A line holds or it breaks together.", next = "BACK", reply = "Exactly. You'd fit on Red Team, if Captain Andrews would have you.", fx = { align = { order = 1 } } },
        { text = "To herself. A dead soldier helps no one.", next = "BACK", reply = "There's sense in that, and I've seen it save lives. But it's not how a line works.", fx = { align = { order = -1 } } },
      },
    },
    xpaladin = {
      lines = { { id = "xxpaladin_d", text = "With faith and a shield, and I'd rather have both. My mother prayed to the Light every morning in Lordaeron, and I still do, though it's quieter here." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    red_team = { { id = "tp_xred_team", text = "Jarad hits, Tark thinks, and I keep them alive. It works." } },
    mud = { { id = "tp_xmud", text = "Don't mention the mud." } },
   
    background = { { id = "tp_bg", text = "My mother was a marine of Kul Tiras, and I was carried off the ship here as a child. The Guard was always where I was going." } },
    _none = { { id = "tp_none", text = "Ask Captain Andrews. That's above my post." } },
  },
}

-- Guard Tark: Red Team.
P:NPC {
  key = "guard_tark", id = TODO_NPC("Guard Tark"), name = "Guard Tark", gender = "male",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "theramore" }, temper = { "wry", "thoughtful" }, values = { "cleverness" },
  notices = { "class" },
  impression = {
    first = "Guard Tark fights for the Red Team in Theramore, and he studies every opponent like a puzzle before he lifts his sword. Now and then he studies a little too long and gets hit for it.",
    third = "{name} met Guard Tark of the Theramore Guard's Red Team.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Guard Tark. Ah, you. Stand with me a moment; I've worked out what Edward does wrong." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Guard Tark. Give me a moment. Actually, give me a few." },
    { id = "g_default", text = "Guard Tark. Give me a moment, {class}, I'm working out why Edward drops his shoulder before he cuts left." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, it's you. I've solved Edward since we spoke, and now it's Narrisha I can't read." },
  },
  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You're watching the same things I am, the feet and the eyes. I'd wager you've won a few fights before the other side knew one had started." },
  },
  start = "hello",
  nodes = {
    x7_book = {
      lines = { { id = "x7_book_l", text = "In a little book I keep in my boot, a page for every guard on the island and what they do when they're tired. Captain Thomas has offered me a month's pay for it twice, and I've said no twice." } },
      choices = {
        { text = "Why not sell it?", next = "x7_book2" },
        { text = "Is there a page for me?", next = "x7_book2" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    x7_book2 = {
      lines = {
        { id = "x7_book2_l", text = "Sell it to the Blues? Never. The day they get their hands on it is the day Red Team stops winning, and I like winning. There's a page started for you, as it happens, though so far it only says that you ask a lot of questions." },
        { id = "x7_book2_r", when = { class = "ROGUE" }, text = "The day the Blues get their hands on it is the day Red Team stops winning. There's a page started for you, as it happens, and so far it only says that you keep looking at my boot, which I'll take as a warning." },
      },
      choices = {
        { text = "Add that I'm hard to read.", next = "BACK", reply = "I'll add that you said so, which is not the same thing." },
        { text = "Let me ask you about something else, Tark.", next = "BACK" },
      },
    },
    x7_ships = {
      lines = { { id = "x7_ships_l", text = "That most of them are fishing boats I helped build, and they're sound, and the two warships left from the Admiral's days are not. Their keels are going soft and nobody has the timber to mend them properly." } },
      choices = {
        { text = "Doesn't Kul Tiras send timber any more?", next = "x7_ships2" },
        { text = "Does Theramore need warships now?", next = "x7_ships2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_ships2 = {
      lines = { { id = "x7_ships2_l", text = "Kul Tiras doesn't send timber here any more, and the Lady doesn't seem in a hurry to ask. I think she'd sooner have fishing boats than warships, and as a shipwright I can't say she's wrong; a fishing boat has never started a war." } },
      choices = {
        { text = "A town should still be able to defend itself.", next = "BACK", reply = "The mages in the tower are our real fleet, I suppose." },
        { text = "Let me ask you about something else, then.", next = "BACK" },
      },
    },
    ychange = {
      lines = {
        { id = "ybguardtark1", text = "I'd teach Jarad to wait, and Lana to take more risks. Neither of them would listen to me, mind, but they'd listen to the captain if I could make him think it was his idea." },
        { id = "ybguardtark2", when = { class = "ROGUE" }, text = "You'd know about planting ideas. Any advice for making a captain think he thought of it first?" },
      },
      choices = {
        { text = "Studying your opponent wins the fight.", next = "BACK", reply = "It does. Most just swing harder.", fx = { align = { order = 1 } } },
        { text = "Thinking too much slows you down.", next = "BACK", reply = "Maybe. But I'm still winning.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yandrews = {
      lines = {
        { id = "ybguardtark3", text = "Loud, cheerful, stubborn, and the bravest man in the yard. He'd charge a dragon with a practice sword if the wager was right. That's what makes him a fine captain, and what keeps me awake at night." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yshipwright = {
      lines = {
        { id = "yguardtark1", text = "Apprenticed in the yards by the docks, building the fishing boats. I can tell you where a hull will fail by tapping it, and I can tell you where a guard will fail by watching him walk." },
      },
      choices = {
        { text = "What took you from the yards to the Guard?", next = "yleave" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    yleave = {
      lines = {
        { id = "yguardtark2", text = "My mother wanted it. She marched with the Admiral, and she said a son of hers would carry a sword, not a mallet. I've wondered since whether I chose the Guard or she chose it for me." },
      },
      choices = {
        { text = "You serve your family's wishes. That's honor.", next = "BACK", reply = "Maybe. She was proud the day I took the oath, and that counts for something.", fx = { align = { honor = 1 } } },
        { text = "Choose for yourself. Your life is yours.", next = "BACK", reply = "Maybe it is. Perhaps I'll go back to the yards one day.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I'm with Captain Andrews' Red Team. Jarad wins by hitting things and Lana wins by being sensible, and I try to win by knowing what the other fellow will do before he does." },
      },
      again = {
        { id = "h_again", text = "I can think and talk, so ask." },
        { id = "h_again2", text = "Go on, though I'm already guessing what you'll ask next, so don't take offence if I answer early." },
      },
      choices = {
        { text = "Does it work?", next = "work" },
        { text = "What have you worked out about the Blues?", next = "blues" },
        { text = "Do you resent Lady Proudmoore, as some Kul Tirans do?", next = "kt_jaina" },
        { text = "You were a shipwright?", next = "yshipwright" },
        { text = "You'd make a fine engineer.", next = "BACK", when = { profession = "Engineering" }, reply = "I've thought about it. Gears are only bouts that hold still. Maybe when I'm too old to spar." },
        { text = "What would you change about the Reds?", next = "ychange" },
        { text = "What do you think of Captain Andrews?", next = "yandrews" },
        { text = "How do you predict what an opponent will do?", next = "w7_predict" },
        { text = "Do you write down what you learn about the others?", next = "x7_book" },
        { text = "What does a shipwright make of the ships in harbour?", next = "x7_ships" },
        { text = "I'll let you think.", next = "END" },
      },
    },
    w7_predict = {
      lines = {
        { id = "w7_predict_l1", text = "Same way you'd guess how a hull will flex in a heavy sea: watch the joints. Where a fighter puts his weight, where his eyes go before his feet, which shoulder he drops when he's tired. People are boats, more or less, and they all lean before they turn." },
      },
      choices = {
        { text = "Does it work on everyone?", next = "w7_predict2" },
        { text = "That's a cold way to see people.", next = "w7_predict3" },
        { text = "I have another question for you, Tark.", next = "BACK" },
      },
    },
    w7_predict2 = {
      lines = {
        { id = "w7_predict2_l1", text = "Everyone except Narrisha. She leans one way and goes the other, every single time, and I still can't tell when she's going to stop doing it. I've filled half a notebook on her and it's all question marks." },
        { id = "w7_predict2_l2", when = { class = "ROGUE" }, text = "Everyone except Narrisha, and probably you. You've the look of someone who leans on purpose. I'd fill a notebook on you, if you'd stand in the ring a while." },
      },
      choices = {
        { text = "Maybe someday.", next = "BACK", reply = "I'll hold you to that. I've a fresh page waiting." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w7_predict3 = {
      lines = {
        { id = "w7_predict3_l1", text = "Cold, maybe, but useful. And I still like people. I just like knowing which way they'll fall." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    work = {
      lines = { { id = "w_default", text = "About two bouts in three, which is better than it sounds. The third is when I'm still admiring my own plan and somebody's sword arrives in the middle of it." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    blues = {
      lines = { { id = "b_default", text = "Edward is as steady as a post and just as easy to walk around, and Kahil's quick but he always breaks to his right. Narrisha changes what she does every single day, and I've stopped trying to be clever with her." } },
      choices = {
        { text = "And what do you do against her?", next = "narrisha" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    narrisha = {
      lines = { { id = "n_default", text = "I let Lana fight her, and I take Kahil. Knowing which bouts to leave to someone else is a kind of cleverness too, or so I tell the Captain." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    kt_jaina = {
      big = true,
      lines = { { id = "ktj_default", text = "Not me. I've had that argument with my mother more times than I can count. She marched with the Admiral, but I grew up behind these walls in a peace the Lady paid for with her grief. When her father came to burn it down, she stood in his way, and that took more courage than anything he did." } },
      choices = {
        { text = "Your mother's right. Daelin died for his people.", next = "BACK", reply = "He died for his hatred, and he took good marines with him. I'll not change my mind, friend.", fx = { align = { light = -1 }, opinion = { jaina = "traitor" } } },
        { text = "She chose her people over her father. I respect that.", next = "BACK", reply = "So do I, and so would my mother if she'd ever say it aloud. Thank you for that.", fx = { align = { light = 1 }, opinion = { jaina = "admire" } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    andrews = { { id = "ybguardtark4", text = "The captain. He'd charge a dragon if the wager was right." } },
    edward = { { id = "yguardtark3", text = "He drops his shoulder before he cuts left. Don't tell him I told you." } },
    narrisha = { { id = "yguardtark4", text = "The only one I can't read. It's maddening." } },
    jaina = { { id = "tp_ktjaina", text = "I'd follow the Lady into the sea if she asked. My mother would follow her too, though she'd grumble the whole way." } },
    background = { { id = "tp_bg", text = "I was apprenticed to a shipwright before I enlisted. You learn to look twice at how a thing is put together." } },
    _none = { { id = "tp_none", text = "I haven't worked that one out. Try the citadel." } },
  },
}

-- Guard Edward: Blue Team.
P:NPC {
  key = "guard_edward", id = TODO_NPC("Guard Edward"), name = "Guard Edward", gender = "male",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "theramore" }, temper = { "steady", "earnest" }, values = { "duty" },
  notices = { "soldier" },
  impression = {
    first = "Guard Edward fights for the Blue Team in Theramore, and he takes a blow on his shield the way a breakwater takes a wave. He isn't quick or showy, and nobody has yet moved him an inch he didn't mean to give.",
    third = "{name} met Guard Edward of the Theramore Guard's Blue Team.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Guard Edward, Blue Team. Good to see you, friend. Stand where you like today." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Guard Edward. Mind the chalk line, and mind yourself." },
    { id = "g_default", text = "Guard Edward, Blue Team. Good day to you, {class}, and mind you stand outside the chalk line." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again. I'm still standing, as you can see." },
  },
  notice = {
    { id = "n_shield", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You carry a shield as if you trust it. So do I, and it's kept my teeth where they belong so far." },
  },
  start = "hello",
  nodes = {
    x7_shield = {
      lines = { { id = "x7_shield_l", text = "Forty-one of them are Jarad's, and I know each one. The big one at the top is from the morning he got angry, and the little ones down the rim are from Kahil, who taps it to annoy me." } },
      choices = {
        { text = "That shield's seen better days. Ever thought of a new one?", next = "x7_shield2" },
        { text = "You count the dents?", next = "x7_shield2" },
        { text = "Let me ask something else, Edward.", next = "BACK" },
      },
    },
    x7_shield2 = {
      lines = { { id = "x7_shield2_l", text = "A new shield doesn't remember anything. This one tells me how hard Jarad hits on a wet day and how often Kahil gets bored, and that's worth more than a clean face on it." } },
      choices = {
        { text = "A shield that remembers. I like that.", next = "BACK", reply = "My father would have liked it too, I think." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    x7_fear = {
      lines = { { id = "x7_fear_l", text = "Fever, mostly, the kind that took my father. A raptor I can stand against, but you can't hold a line against something you breathe in. What about you, {class}, what do you fear?" } },
      choices = {
        { text = "Being too late to help someone.", next = "x7_fear2", fx = { trait = { kind = 1 } } },
        { text = "Nothing that walks.", next = "x7_fear2", fx = { trait = { brave = 1 } } },
        { text = "Being forgotten.", next = "x7_fear2", fx = { trait = { cautious = 1 } } },
      },
    },
    x7_fear2 = {
      lines = { { id = "x7_fear2_l", text = "That's honest, and I'll not laugh at it. The trick, my father said, is to stand where you'd stand if you weren't afraid, and let the fear stand beside you; it's tiring, but it's better than running." } },
      choices = {
        { text = "Good advice. I'll try it.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    yoffduty = {
      lines = {
        { id = "ybguardedward1", text = "Kahil plays dice and loses, Narrisha reads, and I sleep. A rested fighter wins the next bout, and the others are much too clever to ever work that out." },
        { id = "ybguardedward2", when = { race = "Dwarf" }, text = "Kahil would love a dwarf at the dice table. He'd lose all his pay, and maybe learn something." },
      },
      choices = {
        { text = "A steady stance holds the line.", next = "BACK", reply = "It does. That's my job on the Blues.", fx = { align = { order = 1 } } },
        { text = "Holding the line is boring. Attack instead.", next = "BACK", reply = "Then join the Reds. I'll hold.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ythomas = {
      lines = {
        { id = "ybguardedward3", text = "The best captain on the isle, and he'd say so too, with figures to back it up. He makes us run drills I hate, and I've never once lost a bout because of something he didn't prepare me for." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yfather = {
      lines = {
        { id = "yguardedward1", text = "He was a quiet man who whistled on watch, and he died of a fever the first wet season, when we were still building the walls. They buried him under the north tower, and I take my watch there when I can." },
      },
      choices = {
        { text = "Does it comfort you?", next = "ycomfort" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ycomfort = {
      lines = {
        { id = "yguardedward2", text = "Most nights. Some nights I wonder if he'd have wanted me to go home to Kul Tiras instead, where he came from. My aunt writes that there's a place for me on her boat." },
      },
      choices = {
        { text = "Stay. Your father gave his life to this place.", next = "BACK", reply = "I've been telling myself the same. It's good to hear someone else say it.", fx = { align = { honor = 1 } } },
        { text = "Go. Your father's people are your people too.", next = "BACK", reply = "Maybe one day. Not while Captain Thomas still needs a middle.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I serve under Captain Thomas, with Kahil and Narrisha. They do the clever part, and my part is to hold the middle and not fall down, which I'm told I'm good at." },
      },
      again = {
        { id = "h_again", text = "Was there something else? Take your time; I'm not going anywhere, and standing still is what I'm best at." },
        { id = "h_again2", text = "I've a moment before the next bout." },
      },
      choices = {
        { text = "What's it like facing Jarad?", next = "jarad" },
        { text = "Why did you join the Guard?", next = "why" },
        { text = "Do the Kul Tiras marines still follow Lady Proudmoore?", next = "kt_jaina" },
        { text = "What do you remember of your father?", next = "yfather" },
        { text = "Shield to shield, then?", next = "BACK", when = { class = { "WARRIOR", "PALADIN" } }, reply = "Any time, if you can stand still long enough. Most people who spar with me get bored and walk around." },
        { text = "What does the Blue Team do off duty?", next = "yoffduty" },
        { text = "What do you think of Captain Thomas?", next = "ythomas" },
        { text = "How do you hold the middle when Jarad hits?", next = "w7_hold" },
        { text = "That shield's seen a lot of dents.", next = "x7_shield" },
        { text = "Does anything frighten a man who never moves?", next = "x7_fear" },
        { text = "Hold the middle, Edward.", next = "END" },
      },
    },
    w7_hold = {
      lines = {
        { id = "w7_hold_l1", text = "I bend my knees and think of my father. He used to say a guard's only job is to still be there when the fighting stops, and the easiest way to still be there is not to fall over." },
      },
      choices = {
        { text = "That's simple advice.", next = "w7_hold2" },
        { text = "You should hit back harder.", next = "w7_hold3" },
        { text = "I'd like to talk about something else, Edward.", next = "BACK" },
      },
    },
    w7_hold2 = {
      lines = {
        { id = "w7_hold2_l1", text = "Simple's why I can remember it when Jarad's coming at me like a falling wall. The clever advice goes out of my head in a fight, but 'don't fall over' stays put." },
        { id = "w7_hold2_l2", when = { class = { "WARRIOR", "PALADIN" } }, text = "It is, and you'll know why it works. When the shield takes the blow, your knees take it after; bend them, and you stay. Kahil laughs at me, but Kahil's been knocked flat more often than I have." },
      },
      choices = {
        { text = "Good advice.", next = "BACK", reply = "It was my father's. I just keep it." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w7_hold3 = {
      lines = {
        { id = "w7_hold3_l1", text = "I'm working on it. But my job is to stand, and Kahil's is to win, and that's how we beat the Reds." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    jarad = {
      lines = { { id = "j_default", text = "Like standing under a dropped crate, every time. But he only has the one swing, so I take it on the shield and count to three, and by then he's left himself wide open." } },
      choices = {
        { text = "Does he know you count?", next = "count" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    count = {
      lines = { { id = "c_default", text = "I told him so myself, because it didn't seem fair otherwise. He laughed and said it wouldn't help me, and so far he's been wrong four times." } },
      choices = { { text = "That's honestly done. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    why = {
      lines = { { id = "w_default", text = "My father was a guard, and he's buried on this island. It seemed to me that somebody ought to go on standing where he stood." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    kt_jaina = {
      big = true,
      lines = { { id = "ktj_default", text = "Most of us do, though I won't pretend it's easy. I came over as one of the Admiral's marines, and I stood on the walls when his ships came to burn us out, and I've never decided whether I'm guarding the Lady or guarding against her father's ghost." } },
      choices = {
        { text = "Your oath was to the Admiral first.", next = "BACK", reply = "First, and he's dead, and I've had to make my peace with that. Don't make it harder, friend.", fx = { align = { light = -1 }, opinion = { jaina = "traitor" } } },
        { text = "Your oath is to Theramore now. Hold it.", next = "BACK", reply = "I hold it every watch. Some nights I just hold it a little tighter than others.", fx = { align = { light = 1 }, opinion = { jaina = "admire" } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    thomas = { { id = "ybguardedward4", text = "Thomas keeps a slate of every bout. I'm on it more than I'd like." } },
    father = { { id = "yguardedward3", text = "He's buried under the north tower. I take my watch there when I can." } },
    jarad = { { id = "yguardedward4", text = "Strong, loud and honest. He only has the one swing, but it's a big one." } },
    jaina = { { id = "tp_ktjaina", text = "I came as one of the Admiral's marines, and I stayed as one of hers. I'm still not sure what that makes me." } },
    background = { { id = "tp_bg", text = "Theramore's the only home I remember. I mean to keep it as it is." } },
    _none = { { id = "tp_none", text = "Couldn't tell you. Captain Thomas would." } },
  },
}

-- Guard Kahil: Blue Team.
P:NPC {
  key = "guard_kahil", id = TODO_NPC("Guard Kahil"), name = "Guard Kahil", gender = "male",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "theramore" }, temper = { "quick", "cheerful" }, values = { "speed" },
  notices = { "class" },
  impression = {
    first = "Guard Kahil fights for the Blue Team in Theramore, and he never stands still for as long as it takes to say so. He grins through every bout, which the Reds find very hard to bear.",
    third = "{name} met Guard Kahil of the Theramore Guard's Blue Team.",
  },
  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Guard Kahil! Friend, you're back! Talk while I stretch, I'm happy to see you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Guard Kahil. Talk while I stretch, or go." },
    { id = "g_default", text = "Guard Kahil, Blue Team! You'll have to talk while I stretch, {class}, or I'll stiffen up before the next bout." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again! Did you see the last one? Jarad swung so hard he turned himself round." },
  },
  notice = {
    { id = "n_rogue", cat = "class", when = { class = { "ROGUE", "HUNTER" } },
      text = "You're light on your feet, I can tell from here. We ought to race the length of the pier some time, if the Captain isn't looking." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I'm one of Captain Thomas' Blues. Edward stands, Narrisha plans, and I run rings around whoever's in front of me until they're too tired to lift a sword." },
      },
      again = {
        { id = "h_again", text = "Keep it lively, or I'll start bouncing again, and Captain Thomas says I wear out the boards." },
        { id = "h_again2", text = "I'm listening; I'm only bouncing." },
      },
      choices = {
        { text = "Quick feet win more than heavy arms.", next = "BACK", reply = "They do! That's why I'm on the Blues.", fx = { align = { order = 1 } } },
        { text = "Speed is no match for strength.", next = "BACK", reply = "Tell that to Jarad, when I beat him.", fx = { align = { order = -1 } } },
        { text = "Doesn't all that dodging wear you out?", next = "tired" },
        { text = "Tark says you always break right.", next = "right" },
        { text = "What's your secret for winning?", next = "xsecret" },
        { text = "Where did you learn to fight?", next = "xwhere" },
        { text = "You never seem to stand still.", next = "xstill" },
        { text = "I'm a rogue. Speed is my trade too.", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Do you still visit the alleys in Stormwind?", next = "w7_alleys" },
        { text = "Keep moving, Kahil.", next = "END" },
      },
    },
    w7_alleys = {
      lines = {
        { id = "w7_alleys_l1", text = "Not since I joined. I write to a friend from the old days, a lad who runs messages in the Old Town, and he writes back about who's been nicked by the watch and who's gone straight. More of them have gone straight than you'd think." },
      },
      choices = {
        { text = "Do you miss that life?", next = "w7_alleys2" },
        { text = "Once a thief, always a thief.", next = "w7_alleys3" },
        { text = "I'd like to talk about something else, Kahil.", next = "BACK" },
      },
    },
    w7_alleys2 = {
      lines = {
        { id = "w7_alleys2_l1", text = "The freedom, sometimes. Not the hunger, never. The Guard feeds me three times a day and nobody chases me, and if I miss running, I can always run rings around Jarad." },
        { id = "w7_alleys2_l2", when = { race = "Human" }, text = "The freedom, a little. You'll know the Old Town, I'd guess; if you're ever there, tell a boy named Pip that Kahil said to keep his head down and his boots clean. He'll know." },
      },
      choices = {
        { text = "I'll find him.", next = "BACK", reply = "Thanks. He's a good lad, under the grime." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w7_alleys3 = {
      lines = {
        { id = "w7_alleys3_l1", text = "Maybe so. These days I steal points off the Reds instead of apples off carts, and the Captain counts it as service." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    tired = {
      lines = { { id = "t_default", text = "Less than swinging a sword does, and far less than being hit by Jarad. I ran messages across this island as a boy, and after the causeway at a sprint a sparring yard is a rest." } },
      choices = {
        { text = "Would it work outside the yard?", next = "outside" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    outside = {
      lines = { { id = "o_default", text = "Captain Thomas asks me that every week, and it's a fair question. A raptor won't get tired before I do, so he's got me drilling with Edward's shield, and I'm terrible at it." } },
      choices = { { text = "Keep at the shield. Something else.", next = "BACK" } },
    },
    right = {
      lines = { { id = "r_default", text = "Does he, now? Well, don't tell him he's correct, because I've been breaking right on purpose for a month so that I can go left when it counts." } },
      choices = { { text = "I never heard a thing. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    xsecret = {
      lines = { { id = "xxsecret_d", text = "Never be where they swing. Jarad's got arms like tree trunks, but if I'm not in front of him, they're only waving at the air." } },
      choices = {
        { text = "What if they corner you?", next = "xcorner" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xcorner = {
      lines = { { id = "xxcorner_d", text = "Then I've made a mistake and I deserve the bruise. Narrisha says I'm reckless, and Edward says I'm lucky, and I say both of them are jealous." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwhere = {
      narr = "He grins and does a quick hop backward, as if dodging the memory.",
      lines = { { id = "xxwhere_d", text = "In Stormwind's alleys, ducking the city watch, if I'm honest. The Captain caught me stealing apples once and said I'd be better off running for the Guard than from it." } },
      choices = {
        { text = "Do you miss those days?", next = "xmiss" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmiss = {
      lines = { { id = "xxmiss_d", text = "A little, but I eat better now and nobody chases me. Was the Captain right to take a thief in, or should he have handed me to the watch?" } },
      choices = {
        { text = "He was right. Everyone deserves a second chance.", next = "BACK", reply = "Every morning I tell myself that! Glad you agree.", fx = { align = { light = 1 } } },
        { text = "A thief's a thief. You got lucky.", next = "BACK", reply = "Lucky, maybe, but lucky's still winning, isn't it?", fx = { align = { light = -1 } } },
      },
    },
    xstill = {
      lines = { { id = "xxstill_d", text = "Can't afford to. If I stop I'll stiffen, and if I stiffen Jarad will catch me, and if Jarad catches me I'll be eating soup through a straw till the rains come." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      lines = { { id = "xxrogue_d", text = "You know, then! Footwork wins every fight that matters. If you're ever around for a bout, I'd like to see how you move." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    red_team = { { id = "tp_xred_team", text = "Strong, slow and very proud of it. I like them anyway." } },
    captain_thomas = { { id = "tp_xcaptain_thomas", text = "Captain Thomas took me off the street. I owe him more than bruises." } },
   
    background = { { id = "tp_bg", text = "Before I was old enough to enlist, I ran messages for the citadel. I've never been any good at keeping still." } },
    _none = { { id = "tp_none", text = "Not a clue! Ask the Captain, he's got a slate for everything." } },
  },
}

-- Guard Narrisha: Blue Team.
P:NPC {
  key = "guard_narrisha", id = TODO_NPC("Guard Narrisha"), name = "Guard Narrisha", gender = "female",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "theramore" }, temper = { "cool", "sharp" }, values = { "foresight" },
  notices = { "class" },
  impression = {
    first = "Guard Narrisha fights for the Blue Team in Theramore, and she seems to have finished each bout in her head before it begins. She speaks sparingly and misses nothing in the yard.",
    third = "{name} met Guard Narrisha of the Theramore Guard's Blue Team.",
  },
  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Guard Narrisha. Ah, you again. Ask your question, friend; I'll answer gladly." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Guard Narrisha. You've been watching. Ask, and then go." },
    { id = "g_default", text = "Guard Narrisha. You've been watching from the rail a while, {class}, so you may as well ask what you came to ask." },
    { id = "g_back", when = { metBefore = true }, text = "Again? Stand on the other side this time; the light's better for watching." },
  },
  notice = {
    { id = "n_mage", cat = "class", when = { class = { "MAGE", "PRIEST", "WARLOCK" } },
      text = "A spellcaster. I'd like to know how you'd fight any of us, for one day we may face something that doesn't use a sword." },
  },
  start = "hello",
  nodes = {
    x7_read = {
      lines = { { id = "x7_read_l", text = "Old accounts of the Second War, borrowed from the tower's library with a mage's note to say I may. Lordaeron's generals wrote down everything they did wrong, at great length, and it's cheaper to learn from their mistakes than from my own." } },
      choices = {
        { text = "What's the best lesson you've found?", next = "x7_read2" },
        { text = "Wars aren't won in books.", next = "BACK", reply = "No, but they're lost in them often enough. Lordaeron's generals wrote down every mistake, and most of them came from the Alliance failing to agree on anything." },
        { text = "Let's speak of something else, Narrisha.", next = "BACK" },
      },
    },
    x7_read2 = {
      lines = { { id = "x7_read2_l", text = "The best is that the Horde won more battles than it should have because the Alliance couldn't agree on anything. I keep thinking about that whenever the old Kul Tirans in the barracks argue with the Lady's people about the peace." } },
      choices = {
        { text = "An army divided is half beaten.", next = "BACK", reply = "Exactly. I'd sooner have one plan I dislike than three I love." },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_kahil = {
      lines = { { id = "x7_kahil_l", text = "Exhausting, and wonderful. He never stands still, never wins a bout by hitting anyone, and somehow the other team is always out of breath before he is." } },
      choices = {
        { text = "Is that a real way to fight?", next = "x7_kahil2" },
        { text = "He sounds like a trickster.", next = "x7_kahil2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_kahil2 = {
      lines = { { id = "x7_kahil2_l", text = "In a long fight in the marsh, it might be the only way that works. An ogre swings until it's tired, and Kahil would still be dancing; I just wish he didn't lose every copper at the dice table afterwards." } },
      choices = {
        { text = "Every fighter has a weakness.", next = "BACK", reply = "His is a pair of bone dice. Mine, Tark tells me, is Lana." },
        { text = "Let's speak of something else, then.", next = "BACK" },
      },
    },
    yleave = {
      lines = {
        { id = "ybguardnarrisha1", text = "Sometimes, when the fog sits on the walls for a week. Then I think of my brother, and how he died for an argument about orcs, and I decide the best thing I can do is keep this place standing." },
        { id = "ybguardnarrisha2", when = { race = "Human" }, text = "From the east, I'd guess, by the look of you. Do the old kingdoms still talk about us, or have they forgotten?" },
      },
      choices = {
        { text = "A sharp plan wins before the fight starts.", next = "BACK", reply = "It does. I plan for the Blues.", fx = { align = { order = 1 } } },
        { text = "Plans fall apart once the fighting starts.", next = "BACK", reply = "Mine don't. Ask, and go.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ydecide = {
      lines = {
        { id = "yguardnarrisha1", text = "I watch how they walk to the chalk line. A guard who swaggers will overreach, and one who looks at the floor will hold back. It's the same in the marsh, I imagine, and in a citadel full of politics." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ylana = {
      lines = {
        { id = "yguardnarrisha2", text = "We grew up three houses apart and have competed in everything since we could walk. She enlisted the day after me to prove she could, and I've never let her forget I was first." },
      },
      choices = {
        { text = "Do you get along?", next = "yalong" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yalong = {
      lines = {
        { id = "yguardnarrisha3", text = "She's my closest friend, and I'd die for her, and I'd still beat her in the yard if I could. That's the trouble: Andrews wants me to transfer to the Reds so we're on the same side." },
      },
      choices = {
        { text = "Stay with the Blues. Loyalty to your team matters.", next = "BACK", reply = "Thomas would clap you on the back for that. I think he's right, and Lana will understand, eventually.", fx = { align = { honor = 1 } } },
        { text = "Go to Lana. Friendship comes before any team.", next = "BACK", reply = "I'd like to. I just wish it didn't feel like leaving Edward and Kahil behind.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I serve on Captain Thomas' Blue Team with Edward and Kahil. I'm neither the strongest nor the fastest here, so I've made a habit of deciding how a bout will end before I step in." },
      },
      again = {
        { id = "h_again", text = "Was there something more you wanted?" },
        { id = "h_again2", text = "I'm listening, and I'm already deciding how this conversation will end." },
      },
      choices = {
        { text = "Tark says he can't read you.", next = "tark" },
        { text = "What are you really training for?", next = "training" },
        { text = "What do you think of Lady Proudmoore?", next = "kt_jaina" },
        { text = "How do you decide a bout before it starts?", next = "ydecide" },
        { text = "What's between you and Lana?", next = "ylana" },
        { text = "How would I fight you, then?", next = "BACK", when = { class = { "MAGE", "PRIEST", "WARLOCK" } }, reply = "Quickly, and from far away, I expect. I'd close the distance before your first spell, and if I failed, I'd lose. Shall we try it one day?" },
        { text = "Do you ever think of leaving Theramore?", next = "yleave" },
        { text = "Criton sent you away once, didn't he?", next = "w7_criton" },
        { text = "Edward says you read off duty. What?", next = "x7_read" },
        { text = "What's Kahil like to fight beside?", next = "x7_kahil" },
        { text = "I'll watch from the other side.", next = "END" },
      },
    },
    w7_criton = {
      lines = {
        { id = "w7_criton_l1", text = "He did, on my first morning, after I stayed down three times. I lay in the mud and worked out how each of the three had knocked me over, and by the time I got up I knew how to beat all of them. Criton didn't wait to find that out." },
      },
      choices = {
        { text = "Do you resent him?", next = "w7_criton2" },
        { text = "He was right to test you.", next = "w7_criton3" },
        { text = "I'd like to talk about something else, Narrisha.", next = "BACK" },
      },
    },
    w7_criton2 = {
      lines = {
        { id = "w7_criton2_l1", text = "Not any more. He apologised, in his way, which was to shout at me less than at the others for a whole season. And Captain Thomas took me, and Thomas thinks the way I do, so it was the best thing that could have happened." },
        { id = "w7_criton2_l2", when = { class = { "MAGE", "PRIEST", "WARLOCK" } }, text = "Not any more. You'll understand, I think, since your kind fight with the mind as much as the hands. Criton measures by the arm; Thomas measures by the head. I'm glad I ended up being measured properly." },
      },
      choices = {
        { text = "It worked out well.", next = "BACK", reply = "It did. Though I still beat Criton's recruits whenever I can." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w7_criton3 = {
      lines = {
        { id = "w7_criton3_l1", text = "He was, and he tested the wrong thing. That's not resentment, it's an observation." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    tark = {
      lines = { { id = "t_default", text = "He can't, because I watch him working me out and then do something else. He's the cleverest of the Reds, and it would be a pity if he ever learned to stop showing it on his face." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    training = {
      lines = { { id = "tr_default", text = "For the day it isn't a game. Somebody burned the Shady Rest, and good guards have walked off into the marsh, and I don't think either trouble is finished with us." } },
      choices = {
        { text = "You knew some of the deserters?", next = "deserters" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    deserters = {
      lines = { { id = "d_default", text = "I trained beside two of them in this yard. They were good soldiers who were loyal to an admiral that's dead, and I've wondered since what I would have said to stop them." } },
      choices = {
        { text = "It wasn't yours to stop.", next = "BACK", reply = "Perhaps not. I'd still rather have tried and failed than not have noticed.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    kt_jaina = {
      big = true,
      lines = { { id = "ktj_default", text = "My brother sailed with the Admiral's fleet when it came for Durotar, and he didn't come back. The Lady could have stopped her father, they tell me, and instead she stood beside the orcs while he fell. I serve her because I swore to, and I'll keep that oath, but don't ask me to like it." } },
      choices = {
        { text = "She chose orcs over her own blood.", next = "BACK", reply = "My brother's in the sea for it. I'm glad someone outside the Guard sees it.", fx = { align = { light = -1 }, opinion = { jaina = "traitor" } } },
        { text = "Your brother followed a man who wouldn't hear reason.", next = "BACK", reply = "Maybe he did. That doesn't bring him home, and it doesn't make me love her for it.", fx = { align = { light = 1 }, opinion = { jaina = "admire" } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    lana = { { id = "yguardnarrisha4", text = "My oldest friend and my favourite rival. Don't tell her the first part." } },
    thomas = { { id = "yguardnarrisha5", text = "Captain Thomas thinks in lists. I think in bouts, and we get along." } },
    jaina = { { id = "tp_ktjaina", text = "My oath is to the Lady, but my brother sailed with the Admiral and never came home." } },
    background = { { id = "tp_bg", text = "I came across as a girl with the fleet. I enlisted the day I was old enough, and Lana enlisted the day after to spite me." } },
    _none = { { id = "tp_none", text = "I don't know, and I don't guess. Ask at the citadel." } },
  },
}

-- Guard Lasiter: the archer, always at practice.
P:NPC {
  key = "guard_lasiter", id = TODO_NPC("Guard Lasiter"), name = "Guard Lasiter", gender = "male",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "theramore" }, temper = { "intent", "modest" }, values = { "practice" },
  notices = { "class" },
  impression = {
    first = "Guard Lasiter is the Theramore Guard's archer, and I have never seen him anywhere but at the targets with a bow in his hand. He spoke to me between arrows and never once took his eye off the straw.",
    third = "{name} met Guard Lasiter, the archer of the Theramore Guard who never stops practising.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "One moment, friend. There. Dead centre, thanks to your luck. How can I help?" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "One moment. A thumb low again. What do you want?" },
    { id = "g_default", text = "One moment, {class}, let me loose this one. There, a thumb's width low again. Now, how can I help you?" },
    { id = "g_back", when = { metBefore = true }, text = "Hello again. I've put four hundred arrows in that target since you left, and I'm still not satisfied." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "You've an archer's shoulders, and a real one's, earned on things that move. I'd be grateful if you watched my release and told me what you see." },
  },
  start = "hello",
  nodes = {
    x7_teach = {
      lines = { { id = "x7_teach_l", text = "The captain keeps asking me to, and I keep finding reasons to be on the wall. I can put an arrow anywhere I like, but I can't for the life of me explain how, and the recruits look at me as if I'm keeping a secret." } },
      choices = {
        { text = "Show them, then. Don't explain.", next = "x7_teach2" },
        { text = "Farran could teach it better.", next = "x7_teach2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_teach2 = {
      lines = { { id = "x7_teach2_l", text = "That's Farran's method: just shoot beside them and let them copy. I tried it once, and the lad next to me hit the barracks roof, so I've been waiting for my nerve to come back." } },
      choices = {
        { text = "One roof isn't a reason to stop.", next = "BACK", reply = "That's fair. I'll try again on a dry day, with the roof well out of range." },
        { text = "Let me take this another way, Lasiter.", next = "BACK" },
      },
    },
    x7_face = {
      lines = { { id = "x7_face_l", text = "That's an ogre, or it's meant to be. Jarad painted it for me after the Reds lost a bout, and he made it look like Captain Thomas, so I had to add the tusks to keep out of trouble." } },
      choices = {
        { text = "Does it help your aim?", next = "x7_face2" },
        { text = "Captain Thomas hasn't noticed?", next = "x7_face2" },
        { text = "Never mind the target.", next = "BACK" },
      },
    },
    x7_face2 = {
      lines = {
        { id = "x7_face2_l", text = "Captain Thomas has noticed, and he walks past it every morning and says the tusks are coming along nicely. It helps a little, honestly; a face makes you aim, where straw only makes you shoot." },
        { id = "x7_face2_h", when = { class = "HUNTER" }, text = "You'll know the difference already: a face makes you aim, where straw only makes you shoot. Captain Thomas walks past it every morning and says the tusks are coming along nicely, which I've decided is approval." },
      },
      choices = {
        { text = "Aim for the tusks, then.", next = "BACK", reply = "I always do. They're the only part that isn't the captain." },
        { text = "I had something else on my mind, then.", next = "BACK" },
      },
    },
    ybow = {
      lines = {
        { id = "ybguardlasiter1", text = "A longbow Farran made me, yew from Elwynn and string waxed every morning. It's a little heavy for me still, and I mean to grow into it before the day comes when I need it." },
        { id = "ybguardlasiter2", when = { class = "HUNTER" }, text = "Look at the draw on that. You'll know the weight's more than I can manage. I'll grow into it, I suppose." },
      },
      choices = {
        { text = "A good archer practices every morning.", next = "BACK", reply = "I do. Every morning, rain or fog.", fx = { align = { order = 1 } } },
        { text = "Archery's luck more than skill.", next = "BACK", reply = "Then why do I keep missing? Go away.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ynight = {
      lines = {
        { id = "yguardlasiter1", text = "Lights on the marsh, sometimes, and the murlocs coming up the rocks. Once, a great shadow over the water that blotted out the stars. I told the sergeant it was a cloud, and I didn't believe it." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ystay = {
      lines = {
        { id = "yguardlasiter2", text = "The Lady's mages have offered me a place in the tower guard, which is safer and pays better. But the tower guard never looks over the wall, and that's where the danger comes from." },
      },
      choices = {
        { text = "What will you choose?", next = "ychoose" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ychoose = {
      lines = {
        { id = "yguardlasiter3", text = "I'd ask your advice, if you've a mind to give it. I've asked Farran and he only says to do what I'd regret least." },
      },
      choices = {
        { text = "Take the tower post. The Lady needs her best shots close.", next = "BACK", reply = "Sensible answer. I'll think on it, though the wall will miss me.", fx = { align = { order = 1 } } },
        { text = "Stay on the wall. You belong where you're needed.", next = "BACK", reply = "My gut agrees with you. I'll tell the mages no, politely.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Guard Lasiter. The others spar and I shoot, from first light until Farran runs out of arrows to sell me. If something ever comes over that wall, I want it to have an arrow in it before it lands." },
      },
      again = {
        { id = "h_again", text = "Talking between shots is no trouble." },
        { id = "h_again2", text = "I'm only nocking. Talk at a steady pace, please; it helps me find my rhythm between shots." },
      },
      choices = {
        { text = "Don't you ever rest?", next = "rest" },
        { text = "Jensen Farran says you're the best shot here.", next = "best" },
        { text = "Your elbow drops as you loose.", next = "elbow", when = { class = "HUNTER" } },
        { text = "What do you see from the wall at night?", next = "ynight" },
        { text = "Do you mean to stay a guard?", next = "ystay" },
        { text = "My people are fine archers. Any advice?", next = "BACK", when = { race = "NightElf" }, reply = "I've only heard of your sentinels, never seen them. If you'll loose a few at my straw, I'll learn more from watching you than a year of practice." },
        { text = "What bow do you use?", next = "ybow" },
        { text = "What's the longest shot you've made?", next = "w7_long" },
        { text = "Do you teach the recruits to shoot?", next = "x7_teach" },
        { text = "Whose face is that painted on your target?", next = "x7_face" },
        { text = "I'll leave you to the target.", next = "END" },
      },
    },
    w7_long = {
      lines = {
        { id = "w7_long_l1", text = "From the north wall to a murloc on the far rocks, past the breakers, maybe three hundred paces in a crosswind. I didn't see it land, but the murloc stopped shouting, and the sentry next to me swore and bought me a drink." },
      },
      choices = {
        { text = "That's impressive.", next = "w7_long2" },
        { text = "Murlocs are easy targets.", next = "w7_long3" },
        { text = "Can we turn to something else, Lasiter?", next = "BACK" },
      },
    },
    w7_long2 = {
      lines = {
        { id = "w7_long2_l1", text = "Lucky, I think, though I'll never say so in the barracks. Farran says there's no such thing as luck past two hundred paces, only practice and wind. I'd like to believe him." },
        { id = "w7_long2_l2", when = { class = "HUNTER" }, text = "Lucky, honestly. You'd know better than anyone: past two hundred paces, the wind decides as much as your hand. I'd like to see you try it from the wall someday; I'll buy the drink if you make it." },
      },
      choices = {
        { text = "You've got a deal.", next = "BACK", reply = "Bring your best arrows. The wind's never kind on that wall." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w7_long3 = {
      lines = {
        { id = "w7_long3_l1", text = "Not at three hundred paces in a crosswind, they're not. Try it sometime." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    rest = {
      lines = { { id = "r_default", text = "When it's too dark to see the straw, and I don't care for it much. A sword arm stays strong on its own, but an eye goes soft in a week if you let it." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    best = {
      lines = { { id = "b_default", text = "He's kind to say it, but straw stands still and doesn't shoot back. I'll believe I'm good on the day it matters, and until then I'd sooner be better tomorrow than pleased today." } },
      choices = {
        { text = "Have you shot at anything living?", next = "living" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    living = {
      lines = { { id = "l_default", text = "Murlocs, off the sea wall, when they come up the rocks at night. I didn't miss, and I was sick afterwards all the same, and I've never told the Captain that part." } },
      choices = { { text = "It stays with me. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    elbow = {
      lines = { { id = "e_default", text = "Does it? Then that's my thumb's width low, and I've been blaming the bow for a month. Thank you; nobody here shoots well enough to have seen it." } },
      choices = { { text = "Glad to help. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    elwynn = { { id = "ybguardlasiter3", text = "The best yew comes from Elwynn, Farran says. I've never been there." } },
    farran = { { id = "yguardlasiter4", text = "Jensen Farran makes the best arrows on the island and tells me so every morning." } },
    murlocs = { { id = "yguardlasiter5", text = "They come up the sea wall at night, and I've shot a few. I don't like to talk about it." } },
    background = { { id = "tp_bg", text = "I hunted duck on the marsh edge as a boy, for the family pot. The Guard gave me a better bow and a bigger reason." } },
    _none = { { id = "tp_none", text = "I couldn't say. I don't hear much out here but bowstrings." } },
  },
}

-- Pained: night elf at Lady Proudmoore's side in the tower.
P:NPC {
  key = "pained", id = TODO_NPC("Pained"), name = "Pained", gender = "female",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "theramore" }, temper = { "terse", "watchful" }, values = { "her_charge" },
  notices = { "race", "stealth" },
  impression = {
    first = "Pained is a night elf warrior who stands near Lady Proudmoore in the tower at Theramore and watches everyone who climbs the stair. She measured the distance between me and the Lady, and did not trouble to hide that she was doing it.",
    third = "{name} met Pained, the night elf who stands watch beside Lady Jaina Proudmoore in Theramore.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "You may approach freely. The Lady trusts you, and her trust is enough for me." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You may approach. Keep your hands in sight." },
    { id = "g_default", text = "You may approach, {class}. Keep your hands in sight, and speak to the Lady with courtesy." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. You gave me no cause for concern before, so do not begin now." },
  },
  notice = {
    { id = "n_nelf", cat = "race", when = { race = "NightElf" },
      text = "Ishnu-alah. You are wondering what one of our people does in a human tower, and I have heard the question in every tone there is." },
    { id = "n_rogue", cat = "stealth", when = { class = "ROGUE" },
      text = "I heard you on the fourth stair, where the board is loose. You are skilled, but you should know that I was listening." },
  },
  start = "hello",
  nodes = {
    x7_tervosh = {
      lines = { { id = "x7_tervosh_l", text = "He is careful, which I respect, and he is a mage, which I do not entirely trust. My people learned at great cost what happens when magic is studied too eagerly, and Tervosh, at least, seems to know it." } },
      choices = {
        { text = "You mean the Highborne?", next = "x7_tervosh2" },
        { text = "Humans aren't the Highborne.", next = "x7_tervosh2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_tervosh2 = {
      lines = {
        { id = "x7_tervosh2_l", text = "I mean the Highborne, and the Well, and the sundering of the world, and I will say no more of it in a human tower. The Lady and her archmage are not the Highborne; I watch them so that they never become so." },
        { id = "x7_tervosh2_ne", when = { race = "NightElf" }, text = "You know what I mean, then, and why I watch. The Lady and her archmage are not the Highborne, and I stand on this stair so that they never become so." },
      },
      choices = {
        { text = "Magic must be watched. You're right.", next = "BACK", reply = "It must. Elune gave us the night so that someone would be awake to do it.", fx = { align = { light = 1 } } },
        { text = "Their magic keeps Theramore safe. Trust it.", next = "BACK", reply = "I trust the Lady. Magic I have never trusted, and I am too old to start.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else, then.", next = "BACK" },
      },
    },
    x7_stair = {
      lines = { { id = "x7_stair_l", text = "I see everyone who climbs it, day or night. Some are couriers with wet boots from the north road, and some are envoys who would rather the barracks did not know they had come; I let all of them pass, and I remember all of them." } },
      choices = {
        { text = "Envoys from the Horde?", next = "x7_stair2" },
        { text = "And you've never stopped anyone?", next = "x7_stair2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_stair2 = {
      lines = { { id = "x7_stair2_l", text = "That is the Lady's business and not yours, {class}. I will say that I stopped one man, once, a courier whose boots were dry on a wet night, and the Lady thanked me for it later and did not tell me why." } },
      choices = {
        { text = "Dry boots on a wet night. Clever.", next = "BACK", reply = "Not cleverness, only attention. Most people lack it." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yrest = {
      lines = {
        { id = "ybpained1", text = "When the Lady sleeps, I sit by her door and watch the stairs. It is rest enough. My people do not need as much sleep as yours, and the night is when I hear best." },
        { id = "ybpained2", when = { race = "NightElf" }, text = "You know how it is, {g:brother|sister}. The night is ours, and Elune watches with me." },
      },
      choices = {
        { text = "Guarding the Lady is an honor.", next = "BACK", reply = "It is. I would give my life for her.", fx = { align = { order = 1 } } },
        { text = "The Lady can protect herself.", next = "BACK", reply = "She can. That is not the point. Keep your hands in sight.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ylong = {
      lines = {
        { id = "ypained1", text = "Since the Battle of Mount Hyjal, when the young races came west and fought beside us. She was very young, and very tired, and she did not once ask for thanks. I came to Theramore some time after." },
      },
      choices = {
        { text = "Why did you leave your people?", next = "yleave" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yleave = {
      lines = {
        { id = "ypained2", text = "That is my own affair, as I have said. I will say only that a debt to the Lady weighed more than a place among the sentinels, and that some of my sisters did not agree." },
      },
      choices = {
        { text = "A debt must be paid. You were right to come.", next = "BACK", reply = "I believe so, though I have walked many nights wondering.", fx = { align = { honor = 1 } } },
        { text = "Your people needed you more.", next = "BACK", reply = "Perhaps. Do not think I have not heard that voice before.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yguards = {
      lines = {
        { id = "ypained3", text = "Brave, and loud, and too fond of wagering on their sparring. Some of them watch me with suspicion, because I am not human. I do not hold it against them. Suspicion keeps a guard alive." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am called Pained. I stand where the Lady stands, and I see that those who come before her leave as peacefully as they arrived. That is all you need to know of my duties." },
      },
      again = {
        { id = "h_again", text = "Ask, if you must. Briefly; the Lady's stair has many steps, and I like to hear every one of them." },
        { id = "h_again2", text = "You have my ear, and my eye." },
      },
      choices = {
        { text = "That's an unusual name.", next = "name" },
        { text = "A night elf guarding a human mage? How did that come about?", next = "why" },
        { text = "Is the Lady in danger?", next = "danger" },
        { text = "Have you known the Lady long?", next = "ylong" },
        { text = "What do you make of Theramore's guards?", next = "yguards" },
        { text = "Do you miss Ashenvale, sister?", next = "BACK", when = { race = "NightElf" }, reply = "Every day, and I do not speak of it. Elune watches here as well, though she shows herself less among the stone walls." },
        { text = "Do you ever rest?", next = "yrest" },
        { text = "What do you think of Theramore's tower?", next = "w7_tower" },
        { text = "What do you make of Archmage Tervosh?", next = "x7_tervosh" },
        { text = "You must see who climbs the Lady's stair at night.", next = "x7_stair" },
        { text = "I'll give you no trouble.", next = "END" },
      },
    },
    w7_tower = {
      lines = {
        { id = "w7_tower_l1", text = "It is stone on stone, built quickly by a people in a hurry, and it smells of ink and arcane dust. The Lady loves it. I stand in its corridors and think of the boughs of Ashenvale, and I do not tell her." },
      },
      choices = {
        { text = "Do you miss Ashenvale?", next = "w7_tower2" },
        { text = "You could ask for leave to go home.", next = "w7_tower3" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w7_tower2 = {
      lines = {
        { id = "w7_tower2_l1", text = "Every day, as one misses breath. But I made a choice at Hyjal, and a Sentinel does not unmake her choices because the stone is cold." },
        { id = "w7_tower2_l2", when = { race = "NightElf" }, text = "Every day, as you must too, so far from the trees. You understand, I think, without my saying it. Elune's light reaches even a stone tower, if the window faces east, and mine does." },
      },
      choices = {
        { text = "Elune keep you.", next = "BACK", reply = "And you. Go quietly on the stair." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w7_tower3 = {
      lines = {
        { id = "w7_tower3_l1", text = "I could. I will not. That is all I will say." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    name = {
      lines = { { id = "n_default", text = "It is the one I answer to, and I have not been asked to explain it by anyone I was obliged to answer. You are not the first to remark upon it, and you will learn as much as the others did." } },
      choices = { { text = "Understood. Something else.", next = "BACK" } },
    },
    why = {
      lines = { { id = "w_default", text = "At Hyjal, when it would have been easier to sail away, she stood with my people. Few of the young races have earned a debt from the kaldorei. She has, and I am how a part of it is paid." } },
      choices = {
        { text = "Do you find humans strange to live among?", next = "humans" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    humans = {
      lines = { { id = "hu_default", text = "They are loud, they hurry, and they build in stone where a tree would serve. But this one listens before she acts, which is rarer than you would think in any race, including my own." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    danger = {
      lines = { { id = "d_default", text = "One who wishes for peace between the Alliance and the Horde has enemies in both. I assume there is danger every hour of the day, and so far the assumption has cost me nothing but sleep." } },
      choices = { { text = "Then she is well guarded.", next = "BACK", reply = "She is. See that you remember it.", fx = { affinity = 1 } } },
    },
  },
  topics = {
    hyjal = { { id = "ypained4", text = "Where the Lady stood with my people against the Burning Legion. I do not forget it." } },
    jaina = { { id = "ypained5", text = "The Lady. I guard her, and that is all you need know." } },
    background = { { id = "tp_bg", text = "For a very long time I was a warrior of my people before I came here. The rest is my own affair." } },
    _none = { { id = "tp_none", text = "That is not mine to discuss. Ask the Lady, if she has time for you." } },
  },
}

-- Captain Wymor: commands Sentry Point on the road north of Theramore.
P:NPC {
  key = "captain_wymor", id = TODO_NPC("Captain Wymor"), name = "Captain Wymor", gender = "male",
  bible = "bibles/missed.md", role = "soldier", tier = "service",
  communities = { "theramore" }, temper = { "weathered", "wary" }, values = { "vigilance", "loyal" },
  notices = { "soldier", "race" },
  impression = {
    first = "Captain Wymor commands the watch at Sentry Point, the tower on the road where Theramore's causeway meets the marsh. He has the patience of a man who has stared at the same fog for years and knows it hides something different every week.",
    third = "{name} met Captain Wymor, who commands the Theramore Guard's watch at Sentry Point.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, you. Good, you're no deserter. Come in, friend, and sit." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hold there. Let me look at you. Hmm. Say your piece quickly." },
    { id = "g_default", text = "Hold there, {class}, and let me have a look at you. Good, you're no deserter and no murloc, so you may pass or you may talk." },
    { id = "g_back", when = { metBefore = true }, text = "Back through my post again. The marsh let you go, I see, which it doesn't do for everyone." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "You're on the road late. Stay by the torches while we talk, for the things out there know to keep clear of them." },
  },
  notice = {
    { id = "n_soldier", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You've the look of someone who's stood a watch. Then you know the hard part isn't the fighting, it's the staring at nothing." },
    { id = "n_horde", cat = "race", when = { faction = "Horde" },
      text = "That's near enough. The road north is yours to use and the causeway south is not, and I'd take it kindly if we both kept to that." },
  },
  start = "hello",
  nodes = {
    x7_tide = {
      lines = { { id = "x7_tide_l", text = "You don't, unless you want a mouthful of the sea. The tide covers the low stones twice a day, and we keep a slate at the tower door with the hours chalked on it, because more than one courier has been swept off trying to beat it." } },
      choices = {
        { text = "Does the tide keep enemies off too?", next = "x7_tide2" },
        { text = "I'll check your slate next time.", next = "BACK", reply = "Do, for more than one courier has been swept off the causeway. The sea guards it twice a day while I guard the road." },
        { text = "Let me ask something else, Captain.", next = "BACK" },
      },
    },
    x7_tide2 = {
      lines = { { id = "x7_tide2_l", text = "It keeps the ogres off, and the raptors, and it would keep an army off too, for half a day. That's the point of Sentry Point, if you like: the sea guards the causeway while I guard the road, and between us Theramore gets its warning." } },
      choices = {
        { text = "The sea makes a good sentry.", next = "BACK", reply = "Better than some of mine. It never sleeps and it never complains." },
        { text = "Can we turn to something else, Captain?", next = "BACK" },
      },
    },
    x7_vimes = {
      lines = {
        { id = "x7_vimes_l", text = "Garran Vimes is a fair commander and a tired one, and the Shady Rest business has made him more tired still. He sends me orders I'd have written myself, which is the best thing a man at a lonely post can say about his superior." },
        { id = "x7_vimes_w", when = { class = "WARRIOR" }, text = "You'll know the type, I'd wager: a soldier who'd rather be in the line than behind a desk. Garran Vimes is fair, and tired, and the Shady Rest business has made him more tired still, but he sends me orders I'd have written myself." },
      },
      choices = {
        { text = "What weighs on him most?", next = "x7_vimes2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_vimes2 = {
      lines = { { id = "x7_vimes2_l", text = "That some of the men who've gone over to the deserters were men he trained himself. He won't say it, but I've seen him read the rolls from Lost Point, and he reads every name twice." } },
      choices = {
        { text = "A commander who cares for his men is rare.", next = "BACK", reply = "It is. It's also how a commander ends up tired." },
        { text = "I'd like to talk about something else, then.", next = "BACK" },
      },
    },
    yhorde = {
      lines = {
        { id = "ycaptainwymor1", text = "Grunts from Brackenwall, now and then, and a tauren trader once who bowed to the tower before he passed. The Lady's peace holds on this road because both sides want it to, and I'll do my part to see it holds." },
      },
      choices = {
        { text = "Keeping deserters out keeps Theramore strong.", next = "BACK", reply = "It does. One bad soldier spoils a hundred.", fx = { align = { order = 1 } } },
        { text = "Some deserters had good reasons.", next = "BACK", reply = "Perhaps. But that's not for me to judge.", fx = { align = { order = -1 } } },
        { text = "Do your guards share that view?", next = "yguards" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yguards = {
      lines = {
        { id = "ycaptainwymor2", text = "Not all of them. A few lost brothers in the Admiral's fleet and they'd sooner shoot first. I've a choice to make about one of them, a good sentry with a bad temper." },
      },
      choices = {
        { text = "What will you do?", next = "ychoose" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ychoose = {
      lines = {
        { id = "ycaptainwymor3", text = "He's never broken an order, but he talks of breaking it, and talk spreads. I could send him back to the citadel, or keep him where I can watch him." },
      },
      choices = {
        { text = "Send him back. An angry sentry breaks a peace.", next = "BACK", reply = "That's my sense of it too. He'll hate me, but he'll be alive and so will the peace.", fx = { align = { order = 1 } } },
        { text = "Keep him. He's earned the chance to cool off.", next = "BACK", reply = "You're kinder than I am. I'll give him the month, and I'll stand his watches with him.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ysouth = {
      lines = {
        { id = "ycaptainwymor4", text = "The Wyrmbog, and the black dragons, and things that serve them. I don't send patrols past the bend in the causeway, and I'd advise you not to go alone. A few who went came back changed." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Captain Wymor, Sentry Point. Everything that comes to Theramore by land comes past this tower, and my orders are to know about it before the town does. Most days that's traders and raptors, and I can tell them apart at a mile." },
      },
      again = {
        { id = "h_again", text = "Quietly, please; it carries over the water." },
        { id = "h_again2", text = "I've one eye on the road and one on you, and the road's more likely to surprise me." },
      },
      choices = {
        { text = "What's the road north like?", next = "road" },
        { text = "What do you watch for most?", next = "watch" },
        { text = "It must be a thankless post.", next = "post" },
        { text = "Do you ever see the Horde on this road?", next = "yhorde" },
        { text = "What's south down the causeway?", next = "ysouth" },
        { text = "I'm Horde. Am I welcome past your tower?", next = "BACK", when = { faction = "Horde" }, reply = "You're welcome to walk the road north, under the Lady's peace, and I'll keep to it as long as you do. Don't take it further than that." },
        { text = "How many men hold this tower?", next = "w7_men" },
        { text = "How do you cross the causeway when the tide's in?", next = "x7_tide" },
        { text = "What do you make of Captain Vimes?", next = "x7_vimes" },
        { text = "Keep a sharp watch, Captain.", next = "END" },
      },
    },
    w7_men = {
      lines = {
        { id = "w7_men_l1", text = "Eight, when they're all well, and five, on a fever week. It's enough to watch, not enough to fight, and every man here knows that if something big comes up the causeway, our job is to light the beacon and run." },
      },
      choices = {
        { text = "Has the beacon ever been lit?", next = "w7_men2" },
        { text = "That's not much of a garrison.", next = "w7_men3" },
        { text = "I have another question for you, Captain.", next = "BACK" },
      },
    },
    w7_men2 = {
      lines = {
        { id = "w7_men2_l1", text = "Once, by accident, when a recruit knocked a lantern into the kindling. Half of Theramore turned out on the walls, and the Lady herself came down to the gate, and I spent the next week writing apologies." },
        { id = "w7_men2_l2", when = { race = "Human" }, text = "Once, by mistake. You'll know what a beacon means to Lordaeron folk; we all remember the ones that went up the night the plague came. The whole town went white. I made sure it never happened again." },
      },
      choices = {
        { text = "That's an honest mistake.", next = "BACK", reply = "Honest, and loud. The recruit's still on latrine duty." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w7_men3 = {
      lines = {
        { id = "w7_men3_l1", text = "It isn't. It's a tripwire with eight men attached, and I'm the one who has to pull it." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    road = {
      lines = { { id = "r_default", text = "Wet, narrow, and watched by everything with teeth from here to the Barrens. Keep to the planks where there are planks, and when you pass the burned inn don't stop to stare, because others stop there too." } },
      choices = {
        { text = "Who else stops at the inn?", next = "inn" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    inn = {
      lines = { { id = "i_default", text = "Scavengers, and folk from Brackenwall poking through the ash, and Captain Vimes' people doing the same from our side. I've told my guards to count heads and leave it to Vimes, since a fight in those ruins would bury whatever truth is left in them." } },
      choices = { { text = "A cool head. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    watch = {
      lines = { { id = "w_default", text = "Our own deserters, if I'm honest, more than the Horde. An ogre comes at you from the front, but a man who knows our passwords and patrol hours is another matter, and there's a nest of them up at Lost Point." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    post = {
      lines = { { id = "p_default", text = "It's damp and it's dull, and I asked for it. If I do this work well then nothing ever reaches the town, and nobody there will know there was anything to thank me for, which is the way I'd have it." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
  },
  topics = {
    sentry_point = { { id = "ycaptainwymor5", text = "My tower, my road. Nothing comes to Theramore by land without passing me first." } },
    deserters = { { id = "ycaptainwymor6", text = "Men who know our passwords and our patrols. They worry me more than any ogre." } },
    background = { { id = "tp_bg", text = "I've served the Lady since the crossing. She asked for someone she could trust on the road, and I've been on it ever since." } },
    _none = { { id = "tp_none", text = "That hasn't come down my road. Ask in Theramore." } },
  },
}
