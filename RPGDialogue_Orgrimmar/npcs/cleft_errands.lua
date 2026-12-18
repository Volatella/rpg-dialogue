-- Quiet errands in the Cleft of Shadow and the Drag: Craven Drok and Keldran (Alliance Relations),
-- and two of the Shattered Hand, Therzok the recruiter and Jes'rimon the fence. Voices: bibles/cleft_errands.md
local P = RPGDialogueAPI:Pack("rpgd.orgrimmar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Craven Drok: wanders the Cleft and sends the right people to Keldran.
---------------------------------------------------------------------------
P:NPC {
  key = "craven_drok", id = TODO_NPC("Craven Drok"), name = "Craven Drok",
  bible = "bibles/cleft_errands.md", role = "questgiver", tier = "quest",
  communities = { "orgrimmar" }, temper = { "anxious", "smooth" }, values = { "loyal", "cunning" },
  notices = { "class", "soldier" },
  impression = {
    first = "He talks low and close, as if sharing a secret.",
    third = "{name} met Craven Drok, a restless orc in the Cleft of Shadow who carries messages for Keldran.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are! Walk with me, friend; the Cleft is quieter with you beside me, and I've a few things I've been saving to say." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ah, you again. Walk with me if you must, though I find I've little to share with you these days." },
    { id = "g_hi", text = "Walk with me a moment, would you? I think better on my feet, and this ramp is the only stretch of the Cleft nobody sells anything on." },
    { id = "g_back", when = { metBefore = true }, text = "Our paths cross again, and on the same circle I walk. People will think we're plotting something." },
    { id = "g_done", when = { questDone = TODO_QUEST("Alliance Relations") }, text = "Keldran speaks well of you, and he barely speaks at all, so I'd listen when he does." },
  },

  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "You stand like a grunt on the wall, all shoulders and no patience. What I have to tell you needs a bit of the second." },
    { id = "n_soldier", cat = "soldier", when = { minLevel = 30 },
      text = "You've seen real fighting now, I can tell from the scars. Good, because the people who need your help have seen plenty of it too." },
  },

  start = "hello",
  nodes = {
    x4_shen = {
      lines = {
        { id = "x4_shen_1", text = "He trains the rogues here in the Cleft, and he's the one I pass my names to. Shenthul doesn't ask how I know what I know, and I don't ask what he does with it, which suits two careful orcs very well." },
      },
      choices = {
        { text = "What does he do with the names?", next = "x4_shen2" },
        { text = "That's a dangerous arrangement.", next = "BACK", reply = "Dangerous for the names, friend, not for us. Shenthul and I both sleep well enough." },
        { text = "I'll stay out of his ledger. Something else.", next = "BACK" },
      },
    },
    x4_shen2 = {
      lines = {
        { id = "x4_shen2_1", text = "Watches them, mostly, and sends his students to follow them when they go down into Ragefire. Twice he's found something, and twice the city never heard about it. I think that's how the Warchief prefers it." },
      },
      choices = {
        { text = "A quiet war is still a war.", next = "BACK", reply = "The kind I can stomach. Nobody gets a song, but nobody gets a grave either." },
        { text = "The city should know what's below it.", next = "BACK", reply = "Maybe, but the city would panic, and panic is the Burning Blade's best friend." },
      },
    },
    x4_lock = {
      lines = {
        { id = "x4_lock_1", text = "Frighten me? No. They worry me, which is different. Zevrost and his kind say they've tamed what the old Horde served, and maybe they have, but I remember what the old Horde said about itself too." },
      },
      choices = {
        { text = "Do you think they should be driven out?", next = "x4_lock2" },
        { text = "They serve the Horde now.", next = "x4_lock2" },
        { text = "I'll keep my distance from them. Something else.", next = "BACK" },
      },
    },
    x4_lock2 = {
      lines = {
        { id = "x4_lock2_1", text = "The Warchief lets them stay because he'd rather have them where he can see them. Some grunts say every warlock in the Cleft should be cast out with the Burning Blade, and some say they're the only ones who know how to fight what's coming." },
      },
      choices = {
        { text = "Cast them out. The demons cost us everything.", next = "BACK", reply = "I'd not argue, though I'd not say it to Zevrost's face either.", fx = { align = { light = 1 } } },
        { text = "Keep them close. Their knowledge is a weapon.", next = "BACK", reply = "That's the Warchief's thinking, near enough. I hope you're both right.", fx = { align = { light = -1 } } },
        { text = "I trust the Warchief's judgment.", next = "BACK" },
      },
    },
    w2watch = {
      lines = {
        { id = "w2w_lock", when = { class = "WARLOCK" }, text = "Your sort, if I'm honest, though not you in particular. Every warlock in the Cleft walks past me sooner or later, and I keep note of the ones who go down toward Ragefire with nothing in their hands and come back up with ash on their boots." },
        { id = "w2w_default", text = "Faces, mostly. Everyone who goes down toward Ragefire passes this way, and I keep note of the ones who go with nothing in their hands and come back with ash on their boots and a new friend from the Burning Blade." },
      },
      choices = {
        { text = "Have you caught anyone yet?", next = "w2watch2" },
        { text = "That sounds like guard work, not yours.", next = "BACK", reply = "Guards wear armor, and armor gets noticed. Nobody looks twice at an orc who paces." },
        { text = "Let's speak of something else, Drok.", next = "BACK" },
      },
    },
    w2watch2 = {
      lines = { { id = "w2w2_default", text = "Two, this season, and neither of them knows it yet. I pass their names to Shenthul and keep walking, because an orc who's seen pacing every day is an orc nobody bothers to wonder about." } },
      choices = { { text = "Your grandfather would be proud.", next = "BACK", fx = { affinity = 1 } }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Craven Drok, and before you ask, the name is the clan's old joke about my grandfather, and I've stopped arguing with it. Our Warchief is a wiser orc than most of his grunts give him credit for, and there are people in this city working quietly to prove it." },
        { id = "h_before", when = { minLevel = 28, questBefore = TODO_QUEST("Alliance Relations") },
          text = "Be still a moment and hear me, because this matters to our people, though it won't look like it at first. The Warchief means to make peace one day, and Keldran, near the Valley of Spirits, needs someone like you to help make it possible." },
        { id = "h_active", when = { questActive = TODO_QUEST("Alliance Relations") },
          text = "Keldran is north of the Valley of Spirits, near the water, and he'll be expecting you. Go on, and don't shout his business about on the way." },
      },
      again = {
        { id = "h_again", text = "Keep walking with me, then. What else did you want?" },
        { id = "h_again2", text = "I'm listening, though I'll keep pacing if it's all the same to you." },
      },
      choices = {
        { text = "Why do you pace like that?", next = "pacing" },
        { text = "Who is Keldran, and what does he want?", next = "keldran" },
        { text = "How did you come by the name Craven?", next = "name" },
        { text = "What goes on down here in the Cleft?", next = "cleft" },
        { text = "Do you miss the old Horde, Drok?", next = "oldhorde", when = { race = "Orc" } },
        { text = "Who are you watching for on this ramp?", next = "w2watch" },
        { text = "Who is Shenthul to you?", next = "x4_shen" },
        { text = "Do the warlocks of the Cleft frighten you?", next = "x4_lock" },
        { text = "I'll leave you to your walking.", next = "END" },
      },
    },
    pacing = {
      lines = { { id = "pa_default", text = "Eleven years in the internment camps, friend, in a pen you could cross in twenty steps. When Thrall broke us out, I promised myself I'd never stand still again unless someone made me, and nobody's tried yet." } },
      choices = {
        { text = "Which camp were you in?", next = "camp" },
        { text = "Let's speak of something else, Drok.", next = "BACK" },
      },
    },
    camp = {
      lines = { { id = "cp_default", text = "One in the hills south of Durnholde, where the guards were bored rather than cruel, which was its own kind of misery. The lethargy took most of us, and I watched good warriors sit in the mud for years and forget what they were." } },
      choices = { { text = "I'm glad you got out.", next = "BACK", fx = { affinity = 1 } }, { text = "I had something else on my mind.", next = "BACK" } },
    },
    keldran = {
      lines = {
        { id = "ke_default", text = "Keldran studies magic, and other things he doesn't care to name, and he worries about how the Horde looks from the far side of the sea. The Alliance is pushing into Kalimdor, and every warlock fire they find, they lay at our door." },
        { id = "ke_done", when = { questDone = TODO_QUEST("Alliance Relations") }, text = "You've met him, so you know he's not one for idle talk. He has people in Desolace now, hunting the Burning Blade, and I'd guess he sent you there too." },
      },
      choices = {
        { text = "Does the Alliance's opinion really matter to us?", next = "peace" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    peace = {
      big = true,
      lines = { { id = "pe_default", text = "Keep your voice down and I'll tell you. Thrall has had his fill of fighting, I think, and one day the war will end, or it won't. The difference may be whether some human lord believes we still bargain with demons. Keldran means to make peace a little easier to reach when the time comes." },
      },
      choices = {
        { text = "Then I'll help. Peace is worth the quiet work.", next = "BACK", reply = "Keldran will be glad of the help. He's been carrying letters to the coast alone for longer than he'd admit.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The humans caged us. Let them believe what they like.", next = "BACK", reply = "They may, and they will, until the day we need them to believe otherwise. I'd rather plant the seed now.", fx = { align = { light = -1 } } },
        { text = "Let me take this another way, Drok.", next = "BACK", fx = { learn = { "burning_blade" } } },
      },
    },
    name = {
      lines = { { id = "na_default", text = "My grandfather ran from a battle against the draenei once, and the clan never let him forget it, so they named his grandson to remind everyone. I've stopped minding, mostly, because a name that makes people underestimate you is worth keeping." },
      },
      choices = {
        { text = "Did he really run?", next = "name2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    name2 = {
      lines = { { id = "n2_default", text = "He ran to warn a village that the warband was coming, which is a different thing from running away, though nobody wanted to hear it at the time. I suppose that's why I carry messages now, since it runs in the family." } },
      choices = { { text = "That's a better story than the name.", next = "BACK" }, { text = "Can we turn to something else?", next = "BACK" } },
    },
    cleft = {
      lines = { { id = "cl_default", text = "Warlocks on one side, rogues on the other, and poison and reagents sold in between, while everyone pretends not to be listening. I walk the ramp because a man who's always moving is a man nobody bothers to watch." },
      },
      choices = { { text = "Can we turn to something else, Drok?", next = "BACK" } },
    },
    oldhorde = {
      big = true,
      lines = { { id = "oh_default", text = "I miss the feeling of it, the drums and ten thousand voices, and I'd be lying if I said otherwise. I don't miss what fed it, though, because I remember the green in our blood and what we did with it." } },
      choices = {
        { text = "We were strong then. We should be strong again.", next = "BACK", reply = "We were strong, and we were slaves to it. Strength again, aye, but not that way.", fx = { align = { order = -1 } } },
        { text = "Thrall's Horde is better, even if it's quieter.", next = "BACK", reply = "I'm glad to hear it from a young one. Quieter, aye, but it's ours, and no demon holds the leash.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Born in Draenor, raised in a camp, freed by Thrall, and walking ever since. It isn't much of a story, but it keeps me moving." } },
    advice = { { id = "tp_ad", text = "Keep your voice down in the Cleft, and keep your feet moving. Nobody stabs a man who isn't where they expected him to be." } },
    _none = { { id = "tp_none", text = "I don't know that one, friend, and I've walked past nearly every conversation in this city." } },
  },
}

---------------------------------------------------------------------------
-- Keldran: proving to the Alliance that the Horde has no truck with demons.
---------------------------------------------------------------------------
P:NPC {
  key = "keldran", id = TODO_NPC("Keldran"), name = "Keldran",
  bible = "bibles/cleft_errands.md", role = "questgiver", tier = "quest",
  communities = { "orgrimmar" }, temper = { "calm", "sharp" }, values = { "practical", "loyal" },
  notices = { "fel", "class" },
  impression = {
    first = "He wants the Alliance to stop believing the Horde deals with demons.",
    third = "{name} met Keldran, an orc in Orgrimmar who sends agents to Desolace to root out the Burning Blade.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Putanni, friend, and welcome back. You have done good work for the Hand, and I am pleased to see you whole and well." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Putanni. You are back, and I will hear you, but I will choose my words with care around you, as you have taught me to." },
    { id = "g_hi", text = "Putanni, {class}. Sit, if you like, since this business takes a little longer to explain than a sword stroke." },
    { id = "g_takata", when = { questDone = TODO_QUEST("Alliance Relations") }, text = "Takata's reports are good, and the Blade is bleeding in Desolace. You had a hand in that, so you're welcome here." },
  },

  notice = {
    { id = "n_lock", cat = "fel", when = { class = "WARLOCK" },
      text = "You carry the smell of the Twisting Nether on you, and that's the very thing the humans fear about us. I don't hold it against you, but I'd ask you to be careful who sees your demons in Desolace." },
  },

  start = "hello",
  nodes = {
    x4_deso = {
      lines = {
        { id = "x4_deso_1", text = "Thunder Axe Fortress, in the north of that dead country, where the Burning Blade have made themselves a home among the ruins. The satyrs come and go there freely, and the centaur clans fight each other close enough to hear the screams." },
      },
      choices = {
        { text = "Is it true the Blade gathers in Desolace?", next = "x4_deso2" },
        { text = "Takata will need more than one warrior.", next = "BACK", reply = "He will, and Desolace swallows warriors faster than the Horde can send them." },
        { text = "I'll leave Desolace to Takata.", next = "BACK" },
      },
    },
    x4_deso2 = {
      lines = {
        { id = "x4_deso2_1", text = "Broken land bends easily, and demons know it. Nobody goes to Desolace who has a choice. If you go, take Maurin's advice over mine. He knows how they think." },
      },
      choices = {
        { text = "I'll go when I'm ready.", next = "BACK", reply = "Good. Go quietly, and come back with names, not trophies.", fx = { trait = { brave = 1 } } },
        { text = "That sounds like a death trap.", next = "BACK", reply = "It is. That's why I send the careful ones, and only when they're ready.", fx = { trait = { cautious = 1 } } },
      },
    },
    x4_ward = {
      lines = {
        { id = "x4_ward_1", text = "As much as anything can be, though I'd not trust my life to it. I set seals at the mouth of Ragefire Chasm myself, and every month I find one of them scratched or burned, which tells me someone below is testing it." },
      },
      choices = {
        { text = "Who's testing them?", next = "x4_ward2" },
        { text = "A ward that's tested is a ward that works.", next = "BACK", reply = "Until the day it isn't, and I would rather not learn which day that is." },
        { text = "I'll not go near the seals. Something else.", next = "BACK" },
      },
    },
    x4_ward2 = {
      lines = {
        { id = "x4_ward2_1", text = "Cultists, most likely, and perhaps something older that they've woken. I can renew the seals, but I can't stop what's behind them from wanting out. A mage or warlock could tell you more than I can." },
      },
      choices = {
        { text = "I'm a warlock. I've felt what stirs down there.", when = { class = "WARLOCK" }, next = "BACK", reply = "You know why I set them, then. Tell me if it ever feels stronger." },
        { text = "I'll watch the seals when I pass.", next = "BACK", reply = "Do. Two pairs of eyes catch what one misses." },
        { text = "Then the seals are only a delay.", next = "BACK", reply = "Everything is a delay, in this work. The trick is to make it a long one." },
      },
    },
    w2locks = {
      lines = {
        { id = "w2l_lock", when = { class = "WARLOCK" }, text = "You would know better than I what they say about me over their braziers. Zevrost thinks I'm a fool who studies the locks on a door he's already walked through, and I suspect he's half right." },
        { id = "w2l_default", text = "Not in the least, and I return the favour. Zevrost and his kind think I'm a fool who studies the locks on a door they've already walked through, and I think they've forgotten that some doors were locked for good reasons." },
      },
      choices = {
        { text = "Then why work so close to them?", next = "w2locks2" },
        { text = "Some doors should stay shut.", next = "BACK", reply = "And someone has to stand beside them to keep them that way. That someone is me." },
        { text = "I have another question for you, Keldran.", next = "BACK" },
      },
    },
    w2locks2 = {
      lines = { { id = "w2l2_default", text = "Where else should a ward-maker live but beside the fire he means to contain? If a warlock of the Cleft ever reaches further than the Warchief allows, I would like to be the first to notice, and the last to be surprised by it." } },
      choices = { { text = "A sensible place to stand, then.", next = "BACK" }, { text = "I had something else on my mind.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Keldran, a student of magic and of other mystical arts that have nothing to do with demons, whatever the rumours say. My work is quieter than most, and it serves the Warchief in ways he may not need to hear about." },
        { id = "h_active", when = { questActive = TODO_QUEST("Alliance Relations") },
          text = "Craven sent you, so you're someone who can keep a confidence. The business I have needs more subtlety than you're used to, but it's no less important for that." },
        { id = "h_desolace", when = { questActive = TODO_QUEST("Alliance Relations (2)") },
          text = "Desolace is south of the Charred Vale, past Stonetalon, and Takata Steelblade waits at Ghost Walker Post above the Kodo Graveyard. Don't linger among the bones, because the dead there are restless." },
      },
      again = {
        { id = "h_again", text = "I would rather you understood the work than simply did it, {class}." },
        { id = "h_again2", text = "There's more, I can see it in your face. Go on." },
      },
      choices = {
        { text = "What work do you have in Desolace?", next = "plan" },
        { text = "What does it matter what the Alliance believes?", next = "why" },
        { text = "Does the Warchief know about this?", next = "thrall" },
        { text = "What sort of magic do you study?", next = "magic" },
        { text = "I hear a Forsaken warlock works for you. Who is Maurin?", next = "maurin", when = { race = "Scourge" } },
        { text = "Do the warlocks of the Cleft trust you?", next = "w2locks" },
        { text = "What waits for Takata in Desolace?", next = "x4_deso" },
        { text = "Is the Cleft itself warded?", next = "x4_ward" },
        { text = "I'll take my leave, Keldran.", next = "END" },
      },
    },
    plan = {
      lines = { { id = "pl_default", text = "The Burning Blade has a foothold in Desolace, among the satyrs and the centaur, and every Alliance scout who passes sees orc warlocks dancing with demons. I have sent Takata Steelblade to cut the demons down and Maurin Bonesplitter to deal with the Blade's warlocks." } },
      choices = {
        { text = "Who is Takata Steelblade?", next = "takata" },
        { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "burning_blade" } } },
      },
    },
    takata = {
      lines = { { id = "tk_default", text = "A warrior who doesn't care for warlocks and won't pretend to, which makes for honest company beside Maurin. Takata hunts anything demonic in that valley, and hates the smell of centaur dung nearly as much as the Blade." } },
      choices = { { text = "Can we turn to something else, Keldran?", next = "BACK" } },
    },
    why = {
      lines = { { id = "wh_default", text = "The Alliance pushes deeper into Kalimdor every season, and they draw conclusions from what they find. Let them decide the Horde has bargained with the Burning Legion again, and no ambassador in Theramore will ever take our word for anything." } },
      choices = {
        { text = "So you're doing this for peace with them.", next = "peace" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    peace = {
      big = true,
      lines = { { id = "pe_default", text = "I'm doing it so peace is possible, which isn't the same thing as wanting it tomorrow. The Warchief is growing weary of the war, I think, and when he reaches for a truce I want the humans to have no excuse to slap his hand away." } },
      choices = {
        { text = "A truce would save more lives than any battle.", next = "BACK", reply = "It would. Help me, and we'll save more lives than any warband ever took.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The humans don't deserve our courtesy, Keldran.", next = "BACK", reply = "They don't, and maybe never will, but the Warchief deserves the chance. I'll be courteous for his sake.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    thrall = {
      lines = { { id = "th_default", text = "He knows the Blade must be driven out, and he's said as much in his own hall. Whether he knows exactly whom I've sent, and why, is something I haven't troubled him with yet." } },
      choices = {
        { text = "You're acting without his orders.", next = "orders" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    orders = {
      big = true,
      lines = { { id = "or_default", text = "I'm acting in the spirit of them, which is what a good servant does when his master has a hundred other fires to put out. If I'm wrong, I'll answer for it, and the Warchief will be no worse off for my mistake." } },
      choices = {
        { text = "That's not your choice to make. Tell him.", next = "BACK", reply = "Maybe you're right, and maybe I should. But he has a hundred fires, and I'd rather not light another.", fx = { align = { order = 1 } } },
        { text = "Sometimes the work gets done faster without asking.", next = "BACK", reply = "Exactly, and that's how I've always worked. If I'm wrong, the mistake is mine alone.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I had something else on my mind, Keldran.", next = "BACK" },
      },
    },
    magic = {
      lines = { { id = "mg_default", text = "Wards, mostly, and the reading of old seals, and the spirits our shaman speak with, though I haven't their gift for it. A man who studies how demons are bound learns quickly how to tell an honest circle from a dishonest one." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    maurin = {
      lines = { { id = "ma_default", text = "Maurin knows how the Blade's warlocks think, because he once studied what they study, and he's of your people, so he doesn't frighten easily. A sword cuts down the demon, but it takes a warlock to know where the next one will be called." } },
      choices = { { text = "Let me take this another way, Keldran.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I was a scribe for a shaman in the camps, which taught me to read human letters. I've found it more useful than any spell." } },
    advice = { { id = "tp_ad", text = "Learn what your enemy fears about you, {class}, and then make sure there's nothing behind it." } },
    _none = { { id = "tp_none", text = "That's outside what I study. Ask a shaman, or a scout, or someone with more patience for rumour than I have." } },
  },
}

---------------------------------------------------------------------------
-- Therzok: recruits for the Shattered Hand, and thinks the Warchief too timid.
---------------------------------------------------------------------------
P:NPC {
  key = "therzok", id = TODO_NPC("Therzok"), name = "Therzok",
  bible = "bibles/cleft_errands.md", role = "questgiver", tier = "quest",
  communities = { "orgrimmar" }, temper = { "sharp", "proud" }, values = { "ambitious", "cunning" },
  notices = { "stealth", "class" },
  impression = {
    first = "He measures everyone as a weapon, and tells them so.",
    third = "{name} met Therzok, a Shattered Hand recruiter in Orgrimmar's Cleft of Shadow.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Kaplak's quiet one returns. Good. You've the makings of a fine blade, and I am glad to see you still keep your edge." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back in the Cleft? Keep your voice down and your business short, because the Hand has little use for those who disappoint it." },
    { id = "g_hi", text = "Keep walking, unless you've business with the Hand. If you do, keep your voice down while you tell me." },
    { id = "g_rogue", when = { class = "ROGUE" }, text = "Kaplak said you'd come, and here you are, quieter than most. Good, because that's the first lesson and you've already learned it." },
  },

  notice = {
    { id = "n_stealth", cat = "stealth", when = { stealthed = true },
      text = "Come out of the shadow, you're standing in my light. The Hand notices its own, and we notice everyone else first." },
  },

  start = "hello",
  nodes = {
    w2finger = {
      lines = {
        { id = "w2f_orc", when = { race = "Orc" }, text = "Look, then, since you're orc enough to ask. Two fingers on the left, gone at the knuckle before I was grown, and I'd cut a third tomorrow if it meant the clan stood as it did before the camps." },
        { id = "w2f_default", text = "Look for yourself. Two fingers on the left, gone at the knuckle before I was full grown, the way every Shattered Hand warrior gave them, and I've never once missed them on a blade." },
      },
      choices = {
        { text = "Would the Hand ask that of me?", next = "w2finger2" },
        { text = "That seems a high price for a name.", next = "BACK", reply = "High, aye, and that was the point. An oath you don't bleed for is an oath you forget." },
        { text = "I'd like to talk about something else, Therzok.", next = "BACK" },
      },
    },
    w2finger2 = {
      lines = { { id = "w2f2_default", text = "Not anymore, more's the pity. Shenthul says a rogue needs every finger for the locks and the poisons, and he's right, but an oath you don't bleed for is an oath you'll forget the first time it gets inconvenient." } },
      choices = { { text = "I'll keep my oaths without the knife.", next = "BACK" }, { text = "Let me take this in another direction.", next = "BACK" } },
    },
    tz_shenthul = {
      lines = { { id = "tz_shenthul_l", text = "Shenthul leads, and I follow, as the Hand always has. But Shenthul answers to the Warchief, and I answer to the Hand, and on most days those are the same thing." } },
      choices = {
        { text = "And on the other days?", next = "tz_shenthul2" },
        { text = "That's a careful answer.", next = "BACK", reply = "Careful answers keep a recruiter's fingers where they belong, recruit." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    tz_shenthul2 = {
      lines = { { id = "tz_shenthul2_l", text = "On the other days I do what Shenthul tells me and keep my opinions for the training floor. A clan that cut off its own fingers for its oaths doesn't break them over a difference of temper, recruit." } },
      choices = {
        { text = "Good. The Hand should obey its leader.", next = "BACK" },
        { text = "I have another question for you, Therzok.", next = "BACK" },
      },
    },
    tz_pirates = {
      lines = { { id = "tz_pirates_l", text = "They don't worry me, they disgust me. The Southsea Freebooters sell whatever they steal to whoever pays, and they've bought more Horde secrets from traitors like Tazan than I care to count." } },
      choices = {
        { text = "Who's stopping the Horde from clearing the coast?", next = "tz_pirates2" },
        { text = "Pirates are only another kind of merchant.", next = "BACK", reply = "That's what the goblins of Ratchet say, and they've grown fat saying it. The Hand remembers who was robbed." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    tz_pirates2 = {
      lines = { { id = "tz_pirates2_l", text = "Ratchet. The goblins there trade with them, and the Warchief wants the goblins happy, so the Horde looks the other way. The Hand doesn't look away. It only waits until no one is watching." } },
      choices = {
        { text = "The Horde should root out every traitor, whatever it costs.", next = "BACK", reply = "Now you sound like one of us. Keep that fire, and the Hand will find a use for it.", fx = { align = { order = -1 } } },
        { text = "The Warchief's peace with Ratchet matters more.", next = "BACK", reply = "The Warchief would approve. I'll pretend I didn't hear it.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "ratchet" } } },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Therzok of the Shattered Hand. We work from the shadows of Orgrimmar so the Horde can remember what it was, before the Warchief taught it to be careful." },
        { id = "h_kaplak", when = { questActive = TODO_QUEST("Therzok") },
          text = "Good, Kaplak was able to reach you. We have things to speak of, not least your future with the Hand, if you have the stomach for one." },
        { id = "h_tazan", when = { questActive = TODO_QUEST("The Shattered Hand") },
          text = "Tazan still breathes, then. He trades with the pirates on the coast south of Ratchet, and he knows things about the Hand that he has no business knowing." },
        { id = "h_satchel", when = { questDone = TODO_QUEST("The Shattered Hand") },
          text = "Tazan is gone, which pleases me, but a locked satchel tells me nothing. You did the easy part, and the harder test is still in front of you." },
      },
      again = {
        { id = "h_again", text = "Well? You're still here, so ask." },
        { id = "h_again2", text = "The Hand doesn't reward hesitation, recruit. Say it plainly." },
      },
      choices = {
        { text = "What is the Shattered Hand?", next = "hand" },
        { text = "Who is Tazan, and why must he die?", next = "tazan" },
        { text = "Does the Shattered Hand stand against the Warchief, Therzok?", next = "thrall" },
        { text = "Kaplak sent me. What does the Hand want of me?", next = "kaplak", when = { class = "ROGUE" } },
        { text = "The Hand keeps its own counsel even from Shenthul?", next = "tz_shenthul" },
        { text = "Ratchet's pirates seem to worry you.", next = "tz_pirates" },
        { text = "Did you cut your own finger for the Hand?", next = "w2finger" },
        { text = "Leave the shadows to you, then.", next = "END" },
      },
    },
    hand = {
      lines = { { id = "ha_default", text = "Our clan was the fist of the old Horde, the ones who cut off their own fingers to swear their oaths and fought on with blades bound to the stump. We build strength in the dark now and strike at whoever leaves themselves exposed." } },
      choices = {
        { text = "The old Horde nearly destroyed us.", next = "pride" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    pride = {
      big = true,
      lines = { { id = "pr_default", text = "The old Horde conquered a world, recruit, and it was the demon blood that ruined us, not the strength. Take the demons away and keep the strength, and you have something the humans would never dare to cage again." } },
      choices = {
        { text = "Then let the Horde be conquerors again.", next = "BACK", reply = "Now that's a recruit after my own heart. The Shattered Hand will remember you.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Thrall's caution kept us alive. I'll keep it.", next = "BACK", reply = "Kept us alive, aye, and kept us small. Keep it if you like, recruit, but don't come crying when the humans return.", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    tazan = {
      lines = { { id = "tz_default", text = "Tazan is a troll who sells what he hears to the Southsea pirates near Ratchet, and lately he's been hearing about us. He carries a satchel with everything he's learned, and I want it in my hand before it's in a pirate's." } },
      choices = {
        { text = "What happens if the satchel's locked?", next = "satchel" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    satchel = {
      lines = { { id = "sa_default", text = "Finding out how to open it is the second test, and the one that matters. Anyone can kill a fat troll on a beach, but the Hand wants people who can get into what's been shut." } },
      choices = { { text = "Can we turn to something else, Therzok?", next = "BACK" } },
    },
    thrall = {
      big = true,
      lines = { { id = "th_default", text = "I serve the Horde, and the Warchief leads it, so I do as I'm told. But he is too subtle, too slow to unleash what we are, and somebody has to keep the old edge sharp for the day he needs it." } },
      choices = {
        { text = "The Warchief's word is law. Remember that.", next = "BACK", reply = "I obey it. But a sharp edge is still a sharp edge, and I'll keep mine ready.", fx = { align = { order = 1 } } },
        { text = "Someone should keep the edge sharp. You're right.", next = "BACK", reply = "I knew you had it in you, recruit. We'll keep it sharp together, and the Warchief can thank us later.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    kaplak = {
      lines = { { id = "kp_default", text = "Kaplak tells me you can handle yourself and aren't shy of a little sneakery. The Hand wants eyes in Ratchet, on the coast and in the Barrens, and a blade that stays sheathed until I say otherwise." } },
      choices = {
        { text = "And what do I get from it?", next = "kaplak2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    kaplak2 = {
      lines = { { id = "k2_default", text = "Coin, when the work pays, and the Hand at your back when it doesn't. There are rogues in this city who walk alone, and you'll notice they don't walk for very long." } },
      choices = { { text = "Let me take this another way, Therzok.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I carried a blade for the Hand at the Dark Portal, and I've been carrying it since. Some of us never put it down." } },
    advice = { { id = "tp_ad", text = "Never let anyone see the knife until it's in them, and never tell anyone who gave you the order." } },
    _none = { { id = "tp_none", text = "The Hand knows plenty, recruit, but it doesn't share for free, and it doesn't share that." } },
  },
}

---------------------------------------------------------------------------
-- Jes'rimon: the Hand's fence on the top floor above Yelmak's shop.
---------------------------------------------------------------------------
P:NPC {
  key = "jesrimon", id = TODO_NPC("Jes'rimon"), name = "Jes'rimon",
  gender = "male",
  bible = "bibles/cleft_errands.md", role = "questgiver", tier = "quest",
  communities = { "orgrimmar" }, temper = { "smooth", "cheerful" }, values = { "cunning", "greedy" },
  notices = { "class", "purse" },
  impression = {
    first = "He greets everyone as if he had been expecting them.",
    third = "{name} met Jes'rimon, a troll fence for the Shattered Hand above Yelmak's shop in the Drag.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, here you be, climbin' my stairs again! Jes'rimon been waitin' for somebody worth de view, mon, and here you be at last." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You found de stairs again, mon. Jes'rimon still be sittin' here, but he not be expectin' much from you, and dat be your doin'." },
    { id = "g_hi", text = "Ah, you find the stairs, mon, and most folk never even look up. That be the first good sign." },
    { id = "g_tablet", when = { questActive = TODO_QUEST("Delivery to Jes'rimon") }, text = "That be Jediga's package you carryin', me can smell the Azshara salt on it from here. Come, come, set it down gentle." },
    { id = "g_fl", when = { flirt = true, chance = 0.4, ["not"] = { npcFlagBefore = "jr_fl_no" } }, text = "Jes'rimon been sittin' up here all day waitin' for somethin' worth the view, and here you be, climbin' the stairs like the loa heard me. Come in, come in, and mind the low beam." },
    { id = "g_fl_yes", when = { flirt = true, chance = 0.5, npcFlagBefore = "jr_fl_yes" }, text = "There be the one who give Jes'rimon a smile worth more than anything on these shelves. Me been keepin' the good stool by the window for you, mon." },
    { id = "g_fl_no", when = { flirt = true, chance = 0.3, npcFlagBefore = "jr_fl_no" }, text = "Business only, me remember, and Jes'rimon keep his word to a friend. Still, nobody can stop a troll from noticin' when the view improve." },
  },

  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You walk like the Hand teach you, or like you teach yourself, and either way me like it. Keep that up, mon." },
    { id = "n_purse", cat = "purse", when = { class = "WARRIOR" },
      text = "Your purse be hangin' loose on the outside of your belt, warrior, and every cutpurse from here to the bank already see it. Me not sayin' anything, me just sayin'." },
  },

  start = "hello",
  nodes = {
    w2perch = {
      lines = { { id = "w2p_default", text = "Everything worth seein', mon. Me can watch the Drag fill up of a mornin', count who go into the Cleft and how long they stay, and when the wind be right, me can hear the zeppelin masters cursin' each other from the towers outside the gate." } },
      choices = {
        { text = "And who's been worth watching lately?", next = "w2perch2" },
        { text = "I'd go mad sitting still that long.", next = "BACK", reply = "Dat be why you not a watcher, mon. Jes'rimon been sittin' still since before you could walk." },
        { text = "Let me ask you about something else, Jes'rimon.", next = "BACK" },
      },
    },
    w2perch2 = {
      lines = {
        { id = "w2p2_rogue", when = { class = "ROGUE" }, text = "You, mon, ever since you start climbin' my stairs, and you climb them better than most. Beyond that, a goblin from the Drag been payin' visits to the Cleft at strange hours, and the Hand be curious who he sell to." },
        { id = "w2p2_default", text = "A goblin from the Drag been payin' visits to the Cleft at very strange hours, mon. Jes'rimon don't know yet who he be sellin' to, but by the next new moon, Jes'rimon will." },
      },
      choices = { { text = "I'll keep an eye out for him.", next = "BACK" }, { text = "Let me ask you about something else.", next = "BACK" } },
    },
    fl = {
      lines = { { id = "fl_default", text = "Everyone get a welcome, mon, but not everyone get the good one, and you be gettin' the good one. A fence learn to know a rare piece the moment it come up the stairs, and me not seen one this fine since Jediga send that tablet." } },
      choices = {
        { text = "Flatter me some more and I might believe you.", next = "fl_yes", fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "jr_fl_yes" }, clear = { "jr_fl_no" } } } },
        { text = "Me grandmother warned me about smooth trolls like you.", next = "fl_yes", when = { race = "Troll" }, fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "jr_fl_yes" }, clear = { "jr_fl_no" } } }, reply = "Your grandmother be a wise woman, mon, and she probably say the same thing about your grandfather." },
        { text = "I thought Jediga had your heart, Jes'rimon.", next = "fl_jediga" },
        { text = "I'm flattered, but I'm only here on business.", next = "BACK", fx = { trait = { reserved = 1 }, npcFlag = { set = { "jr_fl_no" }, clear = { "jr_fl_yes" } } }, reply = "Business it be, then, and Jes'rimon be a professional, mostly. The good stool by the window stay open all the same, mon." },
        { text = "Save the honey for your buyers, troll.", next = "BACK", fx = { trait = { stern = 1 }, npcFlag = { set = { "jr_fl_no", "jr_fl_rebuff" }, clear = { "jr_fl_yes" } } }, reply = "Ha! Fair enough, mon, me hear you. Jes'rimon put the honey back on the shelf where it belong." },
      },
    },
    fl_jediga = {
      lines = { { id = "flj_default", text = "Jediga have Jes'rimon's admiration, mon, and his respect, and a very sharp knife waitin' if he ever forget either one. But she be all the way off in Azshara with the night elf ruins, and a man can still enjoy the scenery close to home." } },
      choices = {
        { text = "Then enjoy it while I'm standing here.", next = "fl_yes", fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "jr_fl_yes" }, clear = { "jr_fl_no" } } } },
        { text = "I'd rather not come between a troll and his knife-woman.", next = "BACK", fx = { trait = { reserved = 1 }, npcFlag = { set = { "jr_fl_no" }, clear = { "jr_fl_yes" } } }, reply = "Smart, mon, very smart. Jediga throw straighter than anybody in the Hand." },
        { text = "I have another question for you, Jes'rimon.", next = "BACK" },
      },
    },
    fl_yes = {
      lines = { { id = "fly_default", text = "Flattery be the only thing Jes'rimon give away for nothin', mon, so take all you like. Come up these stairs some night when you not got a package under your arm, and me show you the Drag from the window, when the lanterns be lit and nobody look up." } },
      choices = {
        { text = "I might just do that, Jes'rimon.", next = "BACK", reply = "Jes'rimon be right here, mon, by the window, where he always be." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Jes'rimon and the Shattered Hand both bid you welcome, {class}. Don't look so surprised, mon, because even the highest roofs in Orgrimmar throw a shadow, and somebody got to live in it." },
        { id = "h_claws", when = { questActive = TODO_QUEST("Bone-Bladed Weapons") },
          text = "You still be huntin' them white claws, mon? Un'Goro be far, me know, but the Hand's clients be patient only so long." },
        { id = "h_clawsdone", when = { questDone = TODO_QUEST("Bone-Bladed Weapons") },
          text = "Them white claws you bring make the finest blades me sell this year, and the buyers be very happy. You make Jes'rimon look good, and he not forget it." },
      },
      again = {
        { id = "h_again", text = "Jes'rimon got time for a friend of de Hand, mon." },
        { id = "h_again2", text = "De worst me can say is no, and me rarely say it to good customers." },
      },
      choices = {
        { text = "You admit you work for the Shattered Hand?", next = "hand" },
        { text = "Where is Un'Goro Crater?", next = "ungoro" },
        { text = "Who buys weapons made of raptor claw?", next = "claws" },
        { text = "Tell me about Jediga.", next = "jediga" },
        { text = "Do you greet everyone this sweetly, Jes'rimon?", next = "fl", when = { flirt = true, ["not"] = { npcFlagBefore = "jr_fl_rebuff" } } },
        { text = "What can you see from up on this perch?", next = "w2perch" },
        { text = "I'll leave you to your perch.", next = "END" },
      },
    },
    hand = {
      lines = { { id = "ha_default", text = "Thrall, even with his good heart, know the Hand be necessary to keep orc and troll safe. We watch what the guards cannot see, and in return nobody climb these stairs to ask Jes'rimon where his goods come from." } },
      choices = {
        { text = "That sounds like a fence's excuse.", next = "fence" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    fence = {
      big = true,
      lines = { { id = "fe_default", text = "It be a fence's excuse and a true thing both, mon, and those be the best kind. A city need somewhere for the quiet goods to go, or they go to the pirates instead, and then where be the Horde?" } },
      choices = {
        { text = "Better the Hand than the pirates. I see that.", next = "BACK", reply = "Ya, mon, you understand the city better than most. The pirates sell to anybody, and the Hand sell only to us.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Stolen goods are stolen goods, whoever buys them.", next = "BACK", reply = "They be, mon, and I won't argue. But the Horde still need somewhere to put them.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ungoro = {
      lines = { { id = "un_default", text = "Un'Goro Crater be far to the south of Kalimdor, past the Thousand Needles and down through Tanaris. Look for the big stones floatin' over the road, because they mark the way in, and keep your eyes open after, since the raptors not wait far from the entrance." } },
      choices = {
        { text = "Floating stones?", next = "ungoro2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ungoro2 = {
      lines = { { id = "u2_default", text = "Just hangin' in the air like they forget to fall, mon, and the goblins in Gadgetzan swear somethin' old be buried down in that crater. Me not care what it be, me only care what the raptors carry." } },
      choices = { { text = "Let's speak of something else, Jes'rimon.", next = "BACK" } },
    },
    claws = {
      lines = { { id = "cl_default", text = "Some of them Un'Goro raptors grow claws white as bone instead of black, and a blade carved from one hold an edge like nothin' you ever see. The Hand have clients who like such things, and they pay good coin, especially when it come quick." } },
      choices = {
        { text = "Who are these clients?", next = "clients" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    clients = {
      lines = { { id = "ci_default", text = "Rich ones, mon, and that be all you need to know about them. Me will tell you this much, though, since you ask nice: not one of them ever hunt a raptor themselves." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    jediga = {
      lines = { { id = "je_default", text = "Jediga be a fine woman, and deadly too, and what could be better than that? She work out of Valormok in Azshara now, and she send Jes'rimon the old things the night elves leave lyin' in their ruins." } },
      choices = {
        { text = "Like the Tablet of Jin'yael?", next = "tablet", when = { questDone = TODO_QUEST("Delivery to Jes'rimon") } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    tablet = {
      lines = { { id = "ta_default", text = "Perfect condition, that tablet, not one chip, and you carry it all that way without droppin' it in the sea. Me already know the buyer, and Jediga get her payment, so everybody be happy." } },
      choices = { { text = "I'd like to talk about something else, Jes'rimon.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Me come from the Echo Isles with Vol'jin's people, and me find Orgrimmar have more buyers than any island ever do." } },
    advice = { { id = "tp_ad", text = "Never sell the same thing twice in one city, mon. Somebody always remember." } },
    _none = { { id = "tp_none", text = "Jes'rimon not know that one, and he know a lot of things. Maybe nobody know it." } },
  },
}
