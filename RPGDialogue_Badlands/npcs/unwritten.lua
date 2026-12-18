-- Badlands: folk a roster scan found with no conversation yet. Voice: bibles/badlands_wanderers.md
local P = RPGDialogueAPI:Pack("rpgd.badlands")
local TODO_NPC = P.TODO_NPC

-- Thorkaf Dragoneye: the orc dragonscale leatherworker of Dustwind Gulch.
P:NPC {
  key = "bad_thorkaf_dragoneye", id = TODO_NPC("Thorkaf Dragoneye"), name = "Thorkaf Dragoneye", title = "Dragonscale Leatherworking Trainer", gender = "male",
  bible = "bibles/badlands_wanderers.md", role = "trainer", tier = "service",
  communities = { "badlands" }, temper = { "gruff", "proud" }, values = { "craft", "strength" },
  notices = { "craft", "race" },
  impression = {
    first = "Thorkaf Dragoneye keeps a lonely camp in Dustwind Gulch, scraping whelp hides beside a fire. He looked at my armor before he looked at my face.",
    third = "{name} met Thorkaf Dragoneye, the orc who teaches dragonscale leatherworking in the Badlands.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return to Dustwind Gulch, and you've learned the whelps' ways, I see. Sit by my fire, friend, and I'll show you a hide worth seeing." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back for more hides? I'll teach you, because the craft is older than my dislike, but I've no warmth to spare for you." },
    { id = "g_default", text = "You walked a long way into dragon country, stranger, so either you are lost or you want to learn something worth the walk." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, and with all your limbs. The whelps must be getting slow, or you are getting quick." },
  },
  notice = {
    { id = "n_lw", cat = "craft", when = { profession = "Leatherworking" },
      text = "Your hands smell of tanning salt, so you already know the craft. Good, because I do not teach beginners how to hold a knife." },
    { id = "n_ally", cat = "race", when = { faction = "Alliance" },
      text = "I teach the Horde, and you are not the Horde, so do not waste my fire. Talk if you must, but keep your hands where I can see them." },
  },
  start = "hello",
  nodes = {
    q4_path = {
      lines = {
        { id = "q4_path_l", text = "Proof first, and talk after. Bring me armour of tough scorpid, a breastplate and a pair of gloves made with your own hands, and I will see whether those hands are steady enough for a dragon's hide." },
        { id = "q4_path_lw", when = { profession = "Leatherworking" }, text = "You already have the salt in your hands, so you know what I will ask. Tough scorpid armour, a breastplate and gloves of your own making, and then we will see whether a dragon's hide will forgive your knife." },
      },
      choices = {
        { text = "Is scorpid really good practice for dragon hide?", next = "q4_path2" },
        { text = "There are other schools of leather, surely.", next = "BACK", reply = "There are, elemental and tribal, but you walk one of them to the end or none at all." },
        { text = "Scorpids, then. Let me ask something else.", next = "BACK" },
      },
    },
    q4_path2 = {
      lines = {
        { id = "q4_path2_l", text = "Scorpid plate is the hardest hide a beginner can cut, and a crafter who ruins it will ruin a whelp's scale twice as fast. There are other paths, yes, elemental and tribal, but you walk one of them to the end or none at all, because a tanner with three masters serves none of them well." },
      },
      choices = {
        { text = "One path, walked to the end, is the only way to master anything.", next = "BACK", reply = "Stubborn, too. Good. Stubborn hands make good armour.", fx = { align = { order = 1 } } },
        { text = "I'd rather know a little of everything.", next = "BACK", reply = "A little of everything, and armour that fits a little. That is your choice, not mine.", fx = { align = { order = -1 } } },
        { text = "I'll think on it while we talk.", next = "BACK" },
      },
    },
    q4_racks = {
      lines = {
        { id = "q4_racks_l", text = "Coyotes, mostly, and once a Dustbelcher ogre who wandered down from the hills and tried to eat a hide still stiff with salt. He spat it out and broke my best rack doing it, and I sent him back up the gulch with my knife in his shoulder." },
      },
      choices = {
        { text = "How do you keep them away now?", next = "q4_racks2" },
        { text = "An ogre eating raw hide. That I'd pay to see.", next = "BACK", reply = "You would pay in hides, as I did. The ogres eat what they steal." },
        { text = "I'll leave you to your racks. Another question.", next = "BACK" },
      },
    },
    q4_racks2 = {
      lines = {
        { id = "q4_racks2_l", text = "I hang a black whelp's skull on a pole at the mouth of the gulch. The ogres fear dragons more than they fear orcs, which is foolish of them, but I will take any fear that keeps my hides whole." },
      },
      choices = {
        { text = "I could thin out the coyotes for you.", next = "BACK", when = { class = "HUNTER" }, reply = "A hunter's offer. Bring me their pelts as well, then, and the gulch will be quieter for both of us.", fx = { affinity = 1 } },
        { text = "A skull on a pole. Simple, and it works.", next = "BACK", reply = "Most good things are simple. The hard part is killing the whelp first." },
        { text = "Clever. What else can I ask?", next = "BACK" },
      },
    },
    ycamps = {
      lines = { { id = "ycamps_x", text = "Grey. Everything was grey, the walls, the food, our skin. The humans gave us knives only to tan the hides of cattle we were not allowed to eat. I learned the work there. I hated every hide. Now I love it. Strange." } },
      choices = {
        { text = "A dragonscale should be earned by the hunter who wears it.", next = "BACK", reply = "So it should. A hide bought from a trader never fits right, and every leatherworker knows it.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Buy the scales cheap from others and don't risk the whelps yourself.", next = "BACK", reply = "No. Whoever wears armour bought cheap dies in it, and I'll not have my craft blamed.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you hate the humans still?", next = "yhate" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yhate = {
      lines = { { id = "yhate_x", text = "Thrall says we must not hate, and Thrall was a slave longer than I. But some nights, by the fire, I remember the guard who broke my brother's arm. Should I forgive, as Thrall says, or remember, as my blood says?" } },
      choices = {
        { text = "Forgive. Hatred is another camp.", next = "BACK", reply = "Hm. Another camp. I will remember those words.", fx = { align = { light = 1 } } },
        { text = "Remember. Your brother deserves it.", next = "BACK", reply = "Aye. My brother's arm never healed straight. I will remember.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ygrown = {
      lines = { { id = "ygrown_x", text = "Once, at a distance, flying over Lethlor Ravine. Its shadow covered my whole camp. I lay in the dust until it passed. I am brave, stranger, not stupid." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    yfamily = {
      lines = { { id = "yfamily_x", text = "A brother, Garthok, who works the forges in Orgrimmar. He sends me a letter every winter and complains about the heat. I send him a whelp scale and complain about the dust. That is our way." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Thorkaf Dragoneye, and I work the hides of dragons, which is the hardest leather in the world to cut and the best in the world to wear. The black flight's whelps nest all over these canyons, so I am never short of material." },
        { id = "yh_tauren", when = { race = "Tauren" }, text = "A tauren, in dragon country. Your people know hides. Sit, and see what a black whelp's scale does under the knife." },
      },
      again = {
        { id = "h_again", text = "The fire will not wait forever, so say it." },
        { id = "h_again2", text = "Keep it short; whelp hide stiffens if it sits too long." },
      },
      choices = {
        { text = "How did you earn the name Dragoneye?", next = "name" },
        { text = "Hunting whelps for leather sounds dangerous work.", next = "whelps" },
        { text = "You'd rather camp out here than in Kargath?", next = "camp" },
        { text = "What were the internment camps like?", next = "ycamps" },
        { text = "Have you ever met a grown dragon?", next = "ygrown" },
        { text = "Do you have any family?", next = "yfamily" },
        { text = "What do you do with the whelp bones?", next = "w9_bones" },
        { text = "What does it take to learn dragonscale from you?", next = "q4_path" },
        { text = "Something's been clawing at your drying racks.", next = "q4_racks" },
        { text = "Teach me what you know.", next = "END" },
      },
    },

    w9_bones = {
      lines = { { id = "w9_bones_d", text = "The witch doctors buy the skulls, the shamans want the teeth for their charms, and the rest I grind into the fire to keep it hot. Nothing of a dragon goes to waste in my camp, because the dragon would not have wasted me." } },
      choices = {
        { text = "What do the shamans use the teeth for?", next = "w9_bones2" },
        { text = "That seems disrespectful.", next = "w9_bones2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    w9_bones2 = {
      lines = { { id = "w9_bones2_d", text = "Fire charms, against the black flight's own breath, for a dragon's tooth remembers the heat it was made in. Some call it disrespect, but I think it is the only honour a black whelp will ever get, to be useful to those it was bred to burn." } },
      choices = {
        { text = "There's justice in that.", next = "BACK", reply = "There is. The dragons taught us that lesson themselves." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    name = {
      lines = { { id = "nm_default", text = "I learned to read the scales the way a shaman reads the wind, and I can tell you which flight a hide came from by the light that falls through it. The grunts said I must have a dragon's eye, and the name stuck to me like tar." } },
      choices = {
        { text = "So you can read any dragon's scales?", next = "flights" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    flights = {
      lines = { { id = "fl_default", text = "Black scale drinks the heat and gives it back slowly, and that is what you want against fire. Blue and green are rarer out here, and I trade for them when a caravan is foolish enough to come this far." } },
      choices = { { text = "Let's speak of something else, Thorkaf.", next = "BACK" } },
    },
    whelps = {
      lines = { { id = "w_default", text = "Dangerous, yes, and that is why the armor is worth wearing. A whelp is small, but its mother is not, and the black dragons do not forgive a hunter who gets careless near Lethlor Ravine." } },
      choices = {
        { text = "Killing young dragons is a hard thing to justify.", next = "BACK", reply = "Hard? These are the brood of Deathwing, and they would burn Kargath to ash given the chance. I will not weep for them.", fx = { align = { light = 1 } } },
        { text = "Deathwing's brood deserves no mercy. Skin them all.", next = "BACK", reply = "Now you speak like an orc. Bring me hides and I will show you what they are good for.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    camp = {
      lines = { { id = "c_default", text = "Kargath is full of shouting and smoke, and a tanner needs quiet and clean water, which is rare enough in the Badlands. Out here the gulch keeps the wind off my racks, and nobody steals my hides but the vultures." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },
  topics = {
    lethlor_ravine = { { id = "ytp_lr", text = "The ravine is where the black dragons nest. Go carefully, or not at all." } },
    internment_camps = { { id = "ytp_ic", text = "The camps taught me leather and patience. I keep the leather." } },
    background = { { id = "tp_bg", text = "I am an orc of the Horde, and I have worked hides since the internment camps, where it was the only work they let us do with knives." } },
    _none = { { id = "tp_none", text = "I know leather and dragons, stranger. Ask someone in Kargath about the rest." } },
  },
}

---------------------------------------------------------------------------
-- High Executioner Nuzrak: Kargath's headsman, who keeps the Horde's grudge against the Dark Irons.
---------------------------------------------------------------------------
P:NPC {
  key = "bad_nuzrak", id = 9538, name = "High Executioner Nuzrak", role = "guard", tier = "service",
  temper = { "grim", "stern" }, values = { "honor", "duty" },
  notices = { "faction" },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back, and Kargath remembers your deeds. Stand easy, {class}; my axe has no business with you today." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. My axe remembers faces, and yours is one I would not mind seeing on the block." },
    { id = "g_default", text = "You stand before the executioner of Kargath. Speak plainly, for I have little patience for wasted words." },
    { id = "g_alliance", when = { faction = "Alliance" }, text = "An Alliance face, this close to my axe. Speak your business and pray it is a good one." },
  },
  start = "hello",
  nodes = {
    q4_vivian = {
      lines = {
        { id = "q4_vivian_l", text = "The Forsaken woman serves the Warchief, and so I serve beside her, but I do not have to like the smell of her magic. She studies the Spire as I study a prisoner, coldly and for a long time, and I think she enjoys it more than I do." },
      },
      choices = {
        { text = "Does Goretooth trust her?", next = "q4_vivian2" },
        { text = "You don't trust the Forsaken.", next = "q4_vivian2" },
        { text = "Fair enough. Let me ask about something else.", next = "BACK" },
      },
    },
    q4_vivian2 = {
      lines = {
        { id = "q4_vivian2_l", text = "Goretooth trusts what she learns, which is not the same thing as trusting her. The Dark Lady keeps her own counsel, {class}, and if her shadowmage ever plots against the Horde, she will meet my block like any orc would." },
        { id = "q4_vivian2_ud", when = { race = "Scourge" }, text = "Goretooth trusts what she learns, which is not the same as trusting her, and you will understand that better than most of your kind. If she ever plots against the Horde, she will meet my block like any orc would, and so would you." },
      },
      choices = {
        { text = "That's fair. The law should fall on everyone alike.", next = "BACK", reply = "Equal law is the only kind worth keeping." },
        { text = "I'll keep that in mind.", next = "BACK" },
      },
    },
    q4_angor = {
      lines = {
        { id = "q4_angor_l", text = "A thorn in our side, that fortress. They send patrols from it to scout Kargath's walls. When our grunts catch one alive, he comes to me before he comes to the block, because a Dark Iron who talks is worth more than one who bleeds." },
      },
      choices = {
        { text = "Do they ever talk?", next = "q4_angor2" },
        { text = "I'd have thought you'd prefer them bleeding.", next = "BACK", reply = "Bleeding men talk too fast and lie too much. A quiet cell gets the truth." },
        { text = "Dwarves can wait. Something else, Nuzrak.", next = "BACK" },
      },
    },
    q4_angor2 = {
      lines = {
        { id = "q4_angor2_l", text = "Some do, about the fortress cellars and the old bindings their smiths keep down there, and then they ask for mercy. The warlord leaves the choice with me, {class}, so tell me what you would do with a dwarf who has told you everything he knows." },
      },
      choices = {
        { text = "Keep your bargain and let him go. Your word matters.", next = "BACK", reply = "My word. Yes, it does, even given to a Dark Iron. That is a hard thing to hear from a stranger.", fx = { align = { honor = 1 } } },
        { text = "He's an enemy. Take his head anyway.", next = "BACK", reply = "Most grunts would say so, and most grunts never have to look the dwarf in the eye.", fx = { align = { honor = -1 } } },
        { text = "I'd ask him a few more questions first.", next = "BACK", reply = "So would I. They always remember one more thing when the axe is close." },
      },
    },
    yold = {
      lines = { { id = "yold_x", text = "I was a grunt under Kargath Bladefist himself, in the days of the Second War. He wore a blade where his hand had been. We named this place for him. Some say he went back through the Dark Portal before it closed, and no word has come since. His name on our gate reminds us who we were." } },
      choices = {
        { text = "The Warlord's justice is harsh, but Kargath needs it.", next = "BACK", reply = "Kargath needs it. Without the axe, this outpost would be overrun by its own grunts within a season.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "A true orc settles his quarrels himself, not by your block.", next = "BACK", reply = "So did the old Horde, and we buried half of it. Bring your quarrels to me.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "Did any of his warriors stay behind?", next = "ybladefist" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ybladefist = {
      lines = { { id = "ybladefist_x", text = "Some. A few of them went into the mountain with Rend and wear Blackrock colours now. One was my shield-brother. If he walked through our gate tomorrow, should I take his head, or hear him first?" } },
      choices = {
        { text = "Take his head. A traitor is a traitor.", next = "BACK", reply = "Aye. That is the law of Kargath, and I am its hand.", fx = { align = { order = 1 } } },
        { text = "Hear him first. He was your shield-brother once.", next = "BACK", reply = "Hm. Perhaps. Then I would take his head anyway, but I would listen first.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yweigh = {
      lines = { { id = "yweigh_x", text = "Each head is a name. I keep them all. When I sleep, I count them, as a shaman counts the stars. It does not weigh, but it does not go away, and that is the same thing in the end." } },
      choices = {
        { text = "How do you tell a spy from a deserter?", next = "ywatch" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ywatch = {
      lines = { { id = "ywatch_x", text = "The Dark Irons send spies dressed as traders, and the Blackrock send orcs who claim to have deserted. I look at their eyes. A true deserter is ashamed. A spy is only careful." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Nuzrak, and when the Horde judges a traitor in the Badlands, it is my axe that carries out the sentence. Kargath watches the Blackrock and the Dark Irons both, and my work is never finished." },
        { id = "yh_orc", when = { race = "Orc" }, text = "I am Nuzrak, executioner of Kargath. An orc, good. You know the weight of blood, then. Speak plainly, {g:brother|sister}, and I will answer the same." },
        { id = "yh_tauren", when = { race = "Tauren" }, text = "I am Nuzrak, executioner of Kargath. A tauren, far from the plains. The Badlands will not be kind to your hooves, but my axe will not trouble you unless you give it cause." },
      },
      again = { { id = "h_again", text = "Choose your words, {class}, as carefully as I choose my strokes." } },
      choices = {
        { text = "Whom have you executed?", next = "traitors" },
        { text = "What do you know of the Dark Irons below?", next = "darkiron" },
        { text = "How did you become executioner?", next = "xbecome" },
        { text = "Have you ever spared a traitor?", next = "xspare" },
        { text = "What is Kargath to you?", next = "xkargath" },
        { text = "I'm a warrior. Is your axe ever heavy?", next = "BACK", when = { class = "WARRIOR" }, reply = "Always heavy. A warrior who forgets the weight of his axe is no warrior. Remember that, when you swing yours." },
        { text = "Do you remember the old Horde?", next = "yold" },
        { text = "Does the work weigh on you?", next = "yweigh" },
        { text = "Lok'tar.", next = "END", when = { faction = "Horde" } },
        { text = "How do you remember all the names?", next = "w9_names" },
        { text = "What do you make of Shadowmage Vivian Lagrave?", next = "q4_vivian" },
        { text = "The Dark Irons hold Angor Fortress out in these wastes.", next = "q4_angor" },
        { text = "I'll be going.", next = "END" },
      },
    },

    w9_names = {
      lines = { { id = "w9_names_d", text = "I cut a mark into the axe's haft for each one, and I say the name aloud as I cut it. The haft has been replaced twice, and I kept the old ones, wrapped in hide, under my bed." } },
      choices = {
        { text = "Why keep them?", next = "w9_names2" },
        { text = "That's a heavy burden.", next = "BACK", reply = "It is the executioner's burden, {class}, and I carry it gladly. Their names deserve to be spoken aloud, and mine is the voice that still remembers them all." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    w9_names2 = {
      lines = { { id = "w9_names2_d", text = "A traitor is still an orc, and an orc's name should be spoken by someone, even if only by the one who ended him. When I die, another will burn the hafts, and the names will go up with the smoke. That is the old way." } },
      choices = {
        { text = "That is honourable.", next = "BACK", reply = "It's all the honour my work allows. I keep it close." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    traitors = {
      lines = { { id = "t_default", text = "Orcs who forgot their blood and sold themselves to the Blackrock clan, mostly. Grark Lorkrub was one. He sold our plans to the Blackrock, and when he was dragged to the Searing Gorge in chains, my axe was waiting." } },
      choices = {
        { text = "Traitors deserve the axe.", next = "BACK", reply = "They do. A Horde that forgives betrayal will not be a Horde for long.", fx = { align = { order = 1 } } },
        { text = "Perhaps they had their reasons.", next = "BACK", reply = "Every traitor has reasons. That is why we do not listen to them.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    darkiron = {
      lines = { { id = "d_default", text = "They build their city beneath the mountain and bow to a fire lord, and the Blackrock orcs above them bow to a dragon. If there is a nest of serpents in all of Azeroth, it is that peak." } },
      choices = {
        { text = "Then it should be cleansed.", next = "BACK", reply = "Yes. Go down there, and come back with the proof, and I will remember your name." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xbecome = {
      lines = {
        { id = "xxbecome_0", text = "The warlord asked who among us could swing true and never miss. I said nothing, and the others pointed at me. I have not missed since." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xspare = {
      lines = {
        { id = "xxspare_0", text = "Once. A young grunt, caught carrying a Blackrock message he could not read. Some said I should have killed him anyway. What would you have done?" },
      },
      choices = {
        { text = "Spare him. He didn't know the message.", next = "BACK", reply = "That is what I decided. He serves well now.", fx = { align = { order = -1 } } },
        { text = "Kill him. Ignorance excuses nothing.", next = "BACK", reply = "Hard words. I have heard them before, from the warlord.", fx = { align = { order = 1 } } },
      },
    },
    xkargath = {
      lines = {
        { id = "xxkargath_0", text = "A stronghold in a wasteland, named for a chieftain of the old Horde. We hold it against the Dark Irons and the Blackrock both, and we remember who betrayed us." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    kargath_bladefist = { { id = "ytp_kb", text = "Kargath Bladefist led the Shattered Hand. He went back through the Portal, and his name stays on our gate." } },
    badlands = { { id = "ytp_bl", text = "The Badlands are dry and cruel, like the Blackrock. We hold them anyway." } },
    dark_irons = { { id = "tp_xdark_irons", text = "They live below the mountain and serve a fire lord. They will answer for it." } },
    blackrock = { { id = "tp_xblackrock", text = "Orcs who chose the dragon over the Horde." } },
    _none = { { id = "tp_none", text = "I am an executioner, not a scholar. Ask someone with softer hands." } },
  },
}
