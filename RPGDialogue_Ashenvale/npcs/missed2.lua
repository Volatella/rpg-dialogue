-- Ashenvale's missed folk, Horde side: Andruk, Kil'Hiwana and Wik'Tar at Zoram'gar Outpost; Ertog Ragetusk,
-- Fahrak, Framnali, Har'alen, Pixel and Vera Nightshade at Splintertree Post; Feran Strongwind at the camp
-- southwest of it; and two Forsaken in the wilds, Apothecary Falthis at Bathran's Haunt and Darkslayer
-- Mordenthal at the Forsaken camp. Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.ashenvale")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Fahrak: an orc of Splintertree Post.
P:NPC {
  key = "fahrak", id = TODO_NPC("Fahrak"), name = "Fahrak", gender = "male",
  bible = "bibles/missed.md", role = "soldier", tier = "service",
  communities = { "splintertree" }, temper = { "blunt", "restless" }, values = { "strength", "loyal" },
  notices = { "class", "race" },
  impression = {
    first = "Fahrak is an orc of Splintertree Post who sharpens his axe whenever he has nothing to hit with it. He is blunt, restless and tired of waiting behind a palisade for the elves to come to him.",
    third = "{name} met Fahrak, a restless orc warrior at Splintertree Post.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "You. Good. Tell me of a fight, or sit and let me tell you of mine." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "What? Unless you bring word of a fight, go away." },
    { id = "g_default", text = "What do you want, {class}? Unless you bring word of a fight, make it short." },
    { id = "g_back", when = { metBefore = true }, text = "Lok'tar, it's you. Tell me you have seen battle since we spoke, because I have not." },
  },
  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "That edge has seen use, warrior. Good, for there are too many at this post who carry axes like walking sticks." },
  },
  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Ha! Very well. Tell me the hardest fight you've had, and whether you won it." },
      },
      choices = {
        { text = "A pack of wolves. I barely won.", next = "x5_ask2" },
        { text = "A bandit lord. I won easily.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Your stories outnumber mine, and I am jealous of every one. Someday I will have a story like that, and I'll tell it to every young grunt who'll listen." },
      },
      choices = {
        { text = "You will, Fahrak.", next = "BACK" },
        { text = "Save the rest for the fire. Another question.", next = "BACK" },
      },
    },
    x5_father = {
      lines = {
        { id = "x5_father_default", text = "In the human camps, before Thrall freed us, of the sickness and the weariness. He never held an axe after he was taken, and he never knew the Horde was free again." },
      },
      choices = {
        { text = "Is that why you want battle so much?", next = "x5_father2" },
      },
    },
    x5_father2 = {
      lines = {
        { id = "x5_father2_default", text = "Yes. I want to fight for both of us, so that his name means something beyond the camps. A free orc should not die guarding wagons." },
      },
      choices = {
        { text = "Guarding wagons honors him too.", next = "BACK", reply = "Maybe. But it doesn't feel like it.", fx = { align = { order = 1 } } },
        { text = "Then go and find your battle.", next = "BACK", reply = "I will, when Ertog lets me.", fx = { align = { order = -1 } } },
        { text = "I hear you. Let me ask something different.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Fahrak. I came to Ashenvale to fight elves, and instead I guard wagons and count logs, so forgive me if I am poor company." },
      },
      again = {
        { id = "h_again", text = "Better talk than another hour counting logs." },
        { id = "h_again2", text = "The axe is sharp enough for now, so I can talk." },
      },
      choices = {
        { text = "Guarding the wagons keeps Splintertree alive.", next = "BACK", reply = "Hm. Maybe it does. Still, I'd rather fight.", fx = { align = { order = 1 } } },
        { text = "A warrior belongs in battle, not on wagon duty.", next = "BACK", reply = "At last, someone who understands! Not that it changes anything.", fx = { align = { order = -1 } } },
        { text = "Who is Ertog?", next = "yfah_ertog" },
        { text = "I'm a warrior. Spar with me, Fahrak.", next = "yfah_spar", when = { class = "WARRIOR" } },
        { text = "You sound eager for a battle.", next = "eager" },
        { text = "What is there to fight around here?", next = "fight" },
        { text = "Guarding wagons is honest duty.", next = "duty" },
        { text = "What would you do with a real battle?", next = "w_battle" },
        { text = "Ask me about my battles, Fahrak.", next = "x5_ask" },
        { text = "Your father died in the camps?", next = "x5_father" },
        { text = "Lok'tar, Fahrak.", next = "END" },
      },
    },
    eager = {
      lines = { { id = "e_default", text = "I was too young for Hyjal, and I heard the tale of it from warriors with scars I had not earned. Every orc at this post has a story, and I have a whetstone." } },
      choices = {
        { text = "Stories come to those who wait.", next = "wait" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    wait = {
      lines = { { id = "w_default", text = "So the old ones say, and then they go back to their fire. Ertog tells me a raider who cannot wait is a dead raider, and I am trying to believe him before an arrow teaches me." } },
      choices = { { text = "Believe him. Something else.", next = "BACK" } },
    },
    fight = {
      lines = { { id = "f_default", text = "Elves in the trees, who shoot and vanish. Satyrs to the north, at Satyrnaar, who at least stand still, and demons at Felfire Hill beyond them, if you want an enemy nobody will weep for.", fx = { learn = { "satyrs" } } } },
      choices = { { text = "I may visit the satyrs. Something else.", next = "BACK" } },
    },
    duty = {
      lines = { { id = "d_default", text = "Honest, and I do it, and I do not have to like it. Mastok counts every wagon that comes through the gate, and the day one goes missing on my watch I will wish I had been bored." } },
      choices = { { text = "Then stay bored a while. Something else.", next = "BACK" } },
    },
    yfah_ertog = {
      lines = {
        { id = "yyfah_ertog_d", text = "Ertog Ragetusk, who leads the raiders at this post, and who has more scars than I have years. He tells me to wait and to listen and to learn the forest, and I tell him I did not come here to learn trees." },
      },
      choices = {
        { text = "What scars does he have?", next = "yfah_scars" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yfah_scars = {
      narr = "Fahrak runs his whetstone along the axe-edge once more, slowly.",
      lines = {
        { id = "yyfah_scars_d", text = "He fought at Hyjal, when the Legion came, and he carries a burn across his back from a demon's fire. He does not speak of it, but the older grunts say he carried three wounded warriors out of the burning trees that night, one after another." },
      },
      choices = {
        { text = "Do you want scars like that?", next = "yfah_want" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yfah_want = {
      lines = {
        { id = "yyfah_want_d", text = "I want to earn something like that, yes. My father died in the camps, never knowing freedom, and I owe him a deed worth telling. But Ertog says a deed is not earned by seeking it, and I do not understand what he means." },
      },
      choices = {
        { text = "Ertog is right. Duty comes first, glory later.", next = "BACK", reply = "Hmph. You sound like him. Perhaps I will listen, this once.", fx = { align = { honor = 1 } } },
        { text = "Seek the fight. Your father deserves a deed.", next = "BACK", reply = "Yes! That is what I say. Ertog will not like it, but he will see.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yfah_spar = {
      lines = {
        { id = "yyfah_spar_d", text = "Ha! You want to spar with me? Good, for nobody at this post will, and my axe grows dull on logs. But not here, in front of Mastok, for he counts the wagons and would count our bruises too. Find me at the edge of camp." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w_battle = {
      lines = {
        { id = "w_battle_default", text = "Charge the Silverwing Outpost at the head of the line, with my axe high and my father's name on my lips, and let the elves see an orc who is not afraid of their trees. Then come back with a scar Ertog would envy." },
      },
      choices = {
        { text = "And if you don't come back?", next = "w_battle2" },
        { text = "Your father would be proud.", next = "BACK", reply = "I hope so. I mean to give him reason when the horns sound." },
      },
    },
    w_battle2 = {
      lines = {
        { id = "w_battle2_default", text = "Then my name goes on the runner's list, and some young grunt hears it and wants to be me. That is not the worst way to be remembered. But I would rather come back. I have not yet eaten Kaylisk's good stew, the one she makes for victories." },
        { id = "w_battle2_w1", when = { class = "WARRIOR" }, text = "Warrior, yes? Have you ever charged a line? Tell me what it feels like, the moment before. Nobody here will." },
      },
      choices = {
        { text = "Glory is earned, not sought.", next = "BACK", fx = { align = { honor = 1 } }, reply = "Hm. I will earn it, and stop seeking. Ertog would say the same." },
        { text = "Live first. Glory later.", next = "BACK", fx = { align = { honor = -1 } }, reply = "Ha! Spoken like someone who has had their fill of it." },
        { text = "Let's speak of something else, Fahrak.", next = "BACK" },
      },
    },
  },
  topics = {
    splintertree_post = { { id = "tp_ysplintertree_post", text = "The Horde's post in Ashenvale. I guard wagons here, and wait." } },
    hyjal = { { id = "tp_yhyjal", text = "Where the old warriors fought. I was too young, and I will never forget it." } },
    background = { { id = "tp_bg", text = "Born in the camps and freed as a whelp. I have been trying to earn it ever since." } },
    warsong = { { id = "tp_war", text = "The clan that holds this forest. I would be prouder of it with an elf's glaive on my wall." } },
    _none = { { id = "tp_none", text = "I do not know and I do not care. Ask Ertog, who cares about everything." } },
  },
}

-- Framnali: a Darkspear troll at Splintertree Post.
P:NPC {
  key = "framnali", id = TODO_NPC("Framnali"), name = "Framnali", gender = "female",
  bible = "bibles/missed.md", role = "villager", tier = "service",
  communities = { "splintertree" }, temper = { "wry", "watchful" }, values = { "spirits", "clever" },
  notices = { "class", "race" },
  impression = {
    first = "Framnali is a Darkspear troll at Splintertree Post who leans in the shade and misses nothing. She says the forest has more spirits in it than the orcs have axes, and she does not think the orcs have noticed.",
    third = "{name} met Framnali, a watchful Darkspear troll at Splintertree Post.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Hey, friend! Come stand in de shade with me. Dese orcs talk too much, but you be different." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hey. De shade be full today. Find your own." },
    { id = "g_default", text = "Hey, mon. Come stand in de shade a while, because nobody thinks straight in the sun." },
    { id = "g_back", when = { metBefore = true }, text = "There you be again. The trees been whispering about you, and it was not all bad." },
  },
  notice = {
    { id = "n_shaman", cat = "class", when = { class = { "SHAMAN", "PRIEST" }, faction = "Horde" },
      text = "You hear dem too, don't you? This forest be thick with spirits, and they are not happy with what the saws be doing." },
  },
  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Den tell me, mon, you believe de spirits be real, or you t'ink dey be stories for children?" },
      },
      choices = {
        { text = "They're real. I've seen them.", next = "x5_ask2" },
        { text = "They're stories. Nothing more.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Dat be a good answer, whatever it be, because you said it straight. De spirits don't care what you believe, but dey do care if you be honest about it." },
      },
      choices = {
        { text = "Then I'll be honest.", next = "BACK" },
        { text = "Strange dreams. I've another question.", next = "BACK" },
      },
    },
    x5_owl = {
      lines = {
        { id = "x5_owl_default", text = "Big as a wind rider, white as bone, and it sat on a stump and looked at me like it knew my name. I woke up cold, and when I went to de north gate, my offering be gone." },
      },
      choices = {
        { text = "What do you think it was?", next = "x5_owl2" },
      },
    },
    x5_owl2 = {
      lines = {
        { id = "x5_owl2_default", text = "De elves have a goddess of de moon, and dey say her owls watch de forest. Maybe it be one of hers, come to see who be cuttin' her trees." },
      },
      choices = {
        { text = "Then we should leave the forest.", next = "BACK", reply = "Maybe, mon, but de orcs won't listen.", fx = { align = { light = 1 } } },
        { text = "Owls don't stop axes.", next = "BACK", reply = "No, but dey remember who swung dem.", fx = { align = { light = -1 } } },
        { text = "Let's leave the owl be for now.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_troll", when = { race = "Troll" }, text = "A Darkspear face among all these orcs, and about time. I be Framnali, and I been keeping an eye on this place for the tribe, since Vol'jin likes to know what the orcs be sayin' when no troll be in the room." },
        { id = "h_default", text = "I be Framnali of the Darkspear. The orcs came here for the wood, and I came because where the orcs go, somebody ought to be listening for what they stir up." },
      },
      again = {
        { id = "h_again", text = "You want somethin' more, mon?" },
        { id = "h_again2", text = "I got de whole day and a good patch of shade, ya." },
      },
      choices = {
        { text = "The Darkspear belong in the Horde, same as the orcs.", next = "BACK", reply = "Dat be right. Thrall said so himself.", fx = { align = { order = 1 } } },
        { text = "The trolls should look after themselves, not the orcs.", next = "BACK", reply = "Maybe. But we be here, mon. Go on now.", fx = { align = { order = -1 } } },
        { text = "What do you leave at the north gate?", next = "yfra_offering" },
        { text = "I'm Darkspear too. Talk to me.", next = "yfra_troll", when = { race = "Troll" } },
        { text = "What have the orcs stirred up?", next = "stirred" },
        { text = "How do the Darkspear find Ashenvale?", next = "ashenvale" },
        { text = "You do not seem busy.", next = "busy" },
        { text = "Can the spirits here be calmed?", next = "spirits", when = { class = { "SHAMAN", "PRIEST" } } },
        { text = "What do you dream of, here?", next = "w_dream" },
        { text = "Ask me what I believe, Framnali.", next = "x5_ask" },
        { text = "Tell me about the white owl in your dream.", next = "x5_owl" },
        { text = "Stay out of the sun, Framnali.", next = "END" },
      },
    },
    stirred = {
      lines = { { id = "s_default", text = "Old things, mon. Every tree they drop had something living in it besides the birds, and those somethings got nowhere to go now but round and round the stumps at night." } },
      choices = {
        { text = "Have you told the overseers?", next = "told" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    told = {
      lines = { { id = "t_default", text = "I told dem, and they laughed, and then one saw crew would not go back to the east camp after dark. Now they do not laugh so loud, but the Horde still needs its lumber, so the saws keep going." } },
      choices = { { text = "A hard bargain. Something else.", next = "BACK" } },
    },
    ashenvale = {
      lines = { { id = "a_default", text = "It be a jungle with no heat in it, and that feels wrong in the bones. Still, we be a people who lost our islands, and Thrall gave us a place, so when the Horde needs trolls in a cold forest, here we be.", fx = { learn = { "darkspear" } } } },
      choices = { { text = "The Horde is lucky in its trolls. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    busy = {
      lines = { { id = "b_default", text = "That be what watching looks like, mon. An orc works with his arms where all can see, and a troll works with her eyes, and at the end of de day I know more about this post than Ertog does." } },
      choices = { { text = "I believe it. Something else.", next = "BACK" } },
    },
    spirits = {
      lines = { { id = "sp_default", text = "Maybe, by somebody who asks nice and brings dem something. I leave a little offering by the north gate every night, and the ones near the post be quieter for it, but I am one troll with one bowl." } },
      choices = { { text = "I will leave one too. Something else.", next = "BACK" } },
    },
    yfra_offering = {
      lines = {
        { id = "yyfra_offering_d", text = "A bit of bread, a bead or two, and a little rum when I can get it. De spirits don't need much, mon, only to know somebody be thinking about dem. Kuray'bin says I be wasting good rum, and he be right, but de saw crews sleep better." },
      },
      choices = {
        { text = "Do the spirits answer you?", next = "yfra_answer" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yfra_answer = {
      narr = "Framnali taps the side of her head with one long finger and grins.",
      lines = {
        { id = "yyfra_answer_d", text = "Not in words, mon, but in dreams, sometimes. I dreamed last week of a great owl, white as bone, sitting on de stump of a tree near de east camp. It looked at me like it was waiting, and I woke up cold." },
      },
      choices = {
        { text = "What do you think it means?", next = "yfra_means" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    yfra_means = {
      lines = {
        { id = "yyfra_means_d", text = "Dat de forest be angry, and dat it be watching. I could tell de overseers, and dey would laugh, or I could go out to de stump myself and leave something bigger. De loa don't like a troll who does nothing." },
      },
      choices = {
        { text = "Tell the overseers. They need to know.", next = "BACK", reply = "Ya, they need to. They won't listen, but I'll tell dem anyway.", fx = { align = { light = 1 } } },
        { text = "Go to the stump. Deal with it yourself.", next = "BACK", reply = "Ha! Dat be de troll way, mon. I'll go tonight, quiet-like.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yfra_troll = {
      lines = {
        { id = "yyfra_troll_d", text = "Ah, mon, it be good to talk to somebody who don't need everything explained. Dis forest be full of spirits, angry ones, and de orcs don't hear dem. We gotta keep our eyes open, you and me, for all of us." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w_dream = {
      lines = {
        { id = "w_dream_default", text = "Sometimes de Echo Isles, warm sand and de sound of drums. Sometimes a great green tree, older dan anyt'ing, wit' eyes in de bark, lookin' at me like I be a question it can't answer. Dat one come more often now, mon." },
      },
      choices = {
        { text = "Do you know what it means?", next = "w_dream2" },
        { text = "A tree with eyes?", next = "w_dream2" },
      },
    },
    w_dream2 = {
      lines = {
        { id = "w_dream2_default", text = "De elves call dem ancients, I t'ink. I t'ink one of dem be awake near here and wonderin' about us. I tell de saw crews to leave de biggest trees alone, and dey laugh, and den one of dem quietly move his saw." },
        { id = "w_dream2_w1", when = { race = "Troll" }, text = "You be Darkspear; you know de loa talk in dreams. Maybe you dream of dis tree too, if you sleep here long enough. Tell me if you do." },
      },
      choices = {
        { text = "The forest is watching.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "Can we turn to something else, Framnali?", next = "BACK" },
      },
    },
  },
  topics = {
    sen_jin_village = { { id = "tp_ysen_jin_village", text = "Home, mon. De sea and de sun and Vol'jin's voice." } },
    ashenvale_spirits = { { id = "tp_yashenvale_spirits", text = "Dey be angry, and dey be watching. I leave dem offerings." } },
    background = { { id = "tp_bg", text = "I be Darkspear, from Sen'jin Village. I go where the tribe wants eyes." } },
    darkspear = { { id = "tp_dark", text = "My tribe, mon. Vol'jin leads us, and we stand with Thrall because he stood with us." } },
    _none = { { id = "tp_none", text = "I been watching, and I did not see dat. Ask Kuray'bin, he watches the other half." } },
  },
}

-- Har'alen: a tauren at Splintertree Post.
P:NPC {
  key = "haralen", id = TODO_NPC("Har'alen"), name = "Har'alen", gender = "female",
  bible = "bibles/missed.md", role = "villager", tier = "service",
  communities = { "splintertree" }, temper = { "gentle", "troubled" }, values = { "nature", "balance" },
  notices = { "class", "race" },
  impression = {
    first = "Har'alen is a tauren at Splintertree Post who looks at the forest the way the others look at the lumber. She is loyal to the Horde and troubled by the saws, and she manages both with a great deal of quiet.",
    third = "{name} met Har'alen, a thoughtful tauren at Splintertree Post.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "The winds bring you back, friend. Sit, rest a while; I have missed Mulgore less with you here." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "The winds bring you here. Rest, if you must, but do not trouble me." },
    { id = "g_default", text = "The winds bring you to Splintertree, {class}. Rest a while, for there is good shade here, and there will be less of it each year." },
    { id = "g_back", when = { metBefore = true }, text = "You walk back into the post with the forest's dust on you. I hope it was kind to you." },
  },
  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID", faction = "Horde" },
      text = "A {g:brother|sister} of the Cenarion Circle. Then you feel it as I do, each time a great trunk falls, like a drum that has stopped." },
  },
  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Very well, young one. If you could plant one thing in this forest, what would it be, and where would you put it?" },
      },
      choices = {
        { text = "An oak, by the Splintertree gate.", next = "x5_ask2" },
        { text = "Nothing. The forest doesn't need us.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Either answer has wisdom in it. An oak by the gate would remind every grunt of what we take, and leaving the forest alone would let it heal. I have done both, in my way." },
      },
      choices = {
        { text = "Then let's both plant something.", next = "BACK" },
        { text = "I'll think on that. May I ask more?", next = "BACK" },
      },
    },
    x5_senani = {
      lines = {
        { id = "x5_senani_default", text = "She does. She hunts the old bear and the old cat, as the tauren have always done, and she thanks them both. She says the forest is grieving, and I believe her." },
      },
      choices = {
        { text = "How can you stay, if it grieves you?", next = "x5_senani2" },
      },
    },
    x5_senani2 = {
      lines = {
        { id = "x5_senani2_default", text = "Cairne's word holds us here. And who would plant behind the saws, if we left? The Earth Mother does not ask us to run from sorrow, only to tend it." },
      },
      choices = {
        { text = "Then you're doing good work.", next = "BACK" },
        { text = "Thank you. I have another question.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_tauren", when = { race = "Tauren" }, text = "It is good to see one of the Shu'halo so far from Mulgore. I am Har'alen, and I confess that I have missed the sound of our own speech among all this shouting." },
        { id = "h_default", text = "I am Har'alen. I came north with the Horde because Cairne gave his word to Thrall, and a tauren's word binds the whole herd, though this forest has given me a great deal to think about since." },
      },
      again = {
        { id = "h_again", text = "Is there more on your mind, friend?" },
        { id = "h_again2", text = "Take your time; I am in no hurry." },
      },
      choices = {
        { text = "The Earth Mother watches over even this forest.", next = "BACK", reply = "She does. I take comfort in that.", fx = { align = { light = 1 } } },
        { text = "This forest belongs to the elves. We should not be here.", next = "BACK", reply = "Perhaps. But the Horde needs us here. Go in peace.", fx = { align = { light = -1 } } },
        { text = "Have you seen the druids of the Circle here?", next = "yhra_circle" },
        { text = "I'm of the Shu'halo. Why stay among the stumps?", next = "yhra_tauren", when = { race = "Tauren" } },
        { text = "What troubles you about the forest?", next = "troubles" },
        { text = "You miss Mulgore.", next = "mulgore" },
        { text = "The Horde needs this lumber.", next = "lumber" },
        { text = "How does a druid serve here?", next = "druid", when = { class = "DRUID" } },
        { text = "What would you plant, if you could?", next = "w_plant" },
        { text = "Ask me what I'd plant, Har'alen.", next = "x5_ask" },
        { text = "Senani Thunderheart feels as you do?", next = "x5_senani" },
        { text = "Walk with the Earth Mother, Har'alen.", next = "END" },
      },
    },
    troubles = {
      lines = { { id = "t_default", text = "A hunter takes one kodo from the herd and the herd goes on. Here we take the whole herd, valley by valley, and I do not know what prayer one says to the Earth Mother for that." } },
      choices = {
        { text = "Have you spoken of it to the orcs?", next = "spoken" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    spoken = {
      lines = { { id = "s_default", text = "To Senani Thunderheart, who feels as I do, and to Kuray'bin, who listens. The Warsong hear only that I am soft, so with them I speak of where to cut and where to leave a grove standing, and sometimes they heed me." } },
      choices = { { text = "Then you do some good. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    mulgore = {
      lines = { { id = "m_default", text = "I miss the open sky, where you can see the weather a day before it arrives. Under these trees it is always evening, and though it is beautiful, a plains-born heart never quite settles.", fx = { learn = { "cairne" } } } },
      choices = { { text = "May you see that sky soon. Something else.", next = "BACK" } },
    },
    lumber = {
      lines = { { id = "l_default", text = "I do not say otherwise. Orgrimmar's walls shelter my people as well as the orcs, and so I carry the trouble and the gratitude together, as one carries two full waterskins." } },
      choices = { { text = "That is a heavy load. Something else.", next = "BACK" } },
    },
    druid = {
      lines = { { id = "d_default", text = "By walking behind the saw crews and coaxing the seedlings up where they have passed. It is slow, and the Warsong think it foolish, but Yama Snowhoof's brother came here to do the same, and I pray he is found." } },
      choices = { { text = "I will plant where I can. Something else.", next = "BACK" } },
    },
    yhra_circle = {
      lines = {
        { id = "yyhra_circle_d", text = "Once, near the Raynewood, a druid of the kaldorei who was tending a fallen tree as I was. We looked at each other for a long time, and then she nodded and went on with her work, and so did I." },
      },
      choices = {
        { text = "Did you speak?", next = "yhra_speak" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yhra_speak = {
      narr = "Har'alen's ears twitch, and he smiles faintly at some private memory.",
      lines = {
        { id = "yyhra_speak_d", text = "No, for we had no common tongue, and our peoples are at war. But I think we understood each other well enough. I have wondered since if there might be a way for the tauren and the kaldorei to tend this forest together." },
      },
      choices = {
        { text = "Would the Horde allow that?", next = "yhra_allow" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yhra_allow = {
      lines = {
        { id = "yyhra_allow_d", text = "The Warsong would not, for they see every elf as an enemy. Cairne might, for he is wise, and Thrall might, for he has always looked beyond the axe. But I am only a tauren with a seed pouch, and I am not sure I should even try." },
      },
      choices = {
        { text = "Wait for Cairne. It's his choice to make.", next = "BACK", reply = "Yes. A herd follows its chieftain, and I will wait for his word.", fx = { align = { order = 1 } } },
        { text = "Try it yourself. Someone has to begin.", next = "BACK", reply = "You speak boldly. Perhaps I will leave a seedling where she will find it.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yhra_tauren = {
      lines = {
        { id = "yyhra_tauren_d", text = "The Earth Mother does not regrow a forest in a season. Cairne gave his word, and I am of the Bloodhoof, but the seedlings come up for my hands behind the saws, and they come up for no orc. Were I gone, there would be only stumps, and no hope at all." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w_plant = {
      lines = {
        { id = "w_plant_default", text = "An oak for every stump between here and the Barrens, young one, and grass between them, so that the land would remember being a meadow while the trees grow. I have a pouch of acorns from the Raynewood, and I plant three every evening." },
      },
      choices = {
        { text = "Do the saw crews mind?", next = "w_plant2" },
        { text = "Three a night is a slow forest.", next = "BACK", reply = "Slow, yes, but a forest is always slow. Three a night is more than none." },
      },
    },
    w_plant2 = {
      lines = {
        { id = "w_plant2_default", text = "They do not notice, mostly, and those who do pretend not to. A young grunt asked me once why I bothered, and I told him that his grandchildren would need wood too. He thought about it for a long while and then helped me dig." },
        { id = "w_plant2_w1", when = { race = "Tauren" }, text = "You are Shu'halo; come and plant with me some evening. The Earth Mother does not mind which hands are in the soil, only that they are gentle." },
      },
      choices = {
        { text = "Every seed is a promise.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let's speak of something else, Har'alen.", next = "BACK" },
      },
    },
  },
  topics = {
    cenarion_circle = { { id = "tp_ycenarion_circle", text = "The druids of the Circle. I have seen one of their kaldorei here, tending the trees." } },
    splintertree_post = { { id = "tp_ysplintertree_post", text = "The Horde's post. I coax the seedlings up behind its saws." } },
    background = { { id = "tp_bg", text = "I am of the Bloodhoof, born beneath Thunder Bluff. I came because the herd was asked." } },
    cairne = { { id = "tp_cairne", text = "Our high chieftain, wise and strong. He bound us to the Horde, and I trust his reasons." } },
    _none = { { id = "tp_none", text = "The winds have not carried that to me. Ask Senani Thunderheart, who walks further than I." } },
  },
}

-- Vera Nightshade: a Forsaken at the inn of Splintertree Post.
P:NPC {
  key = "vera_nightshade", id = TODO_NPC("Vera Nightshade"), name = "Vera Nightshade", gender = "female",
  bible = "bibles/missed.md", role = "villager", tier = "service",
  communities = { "splintertree" }, temper = { "dry", "cold" }, values = { "forsaken", "curiosity" },
  notices = { "race", "class" },
  impression = {
    first = "Vera Nightshade is a Forsaken who keeps to the inn at Splintertree Post, where the orcs give her a wide berth and she seems to prefer it. She studies the living around her with a dry, patient interest.",
    third = "{name} met Vera Nightshade, a Forsaken who keeps to the inn at Splintertree Post.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, you. Sit. You are almost tolerable company, which is rare in this camp." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Yes? You may sit, if you must. I do not recommend it." },
    { id = "g_default", text = "Yes? You may sit, if you must, though I warn you the orcs think this corner is unlucky." },
    { id = "g_scourge", when = { race = "Scourge" }, text = "Dark Lady watch over you. How pleasant to see a face here that does not flinch at mine." },
    { id = "g_back", when = { metBefore = true }, text = "Still breathing, I notice, and at my table again. Do sit down." },
  },
  notice = {
    { id = "n_living", cat = "race", when = { race = { "Orc", "Troll", "Tauren" } },
      text = "You are standing rather far away, friend. I assure you that death is not catching, or not from me, at any rate." },
  },
  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Bored? Oh, terribly. Very well, then. When you die, and you will, would you rather rise as one of us, or stay quietly in the ground?" },
      },
      choices = {
        { text = "I'd rise, if it meant I could fight on.", next = "x5_ask2" },
        { text = "I'd stay in the ground, thank you.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "How refreshingly decided. Most of the living squirm when I ask, as if I were offering. I'm not, of course; the Dark Lady chooses, not I." },
      },
      choices = {
        { text = "Unlife is still a kind of life.", next = "BACK", reply = "Try it before you praise it.", fx = { align = { light = -1 } } },
        { text = "The dead should rest.", next = "BACK", reply = "Some of us would agree, if we could.", fx = { align = { light = 1 } } },
        { text = "Charming. Something else, then.", next = "BACK" },
      },
    },
    x5_kaylisk = {
      lines = {
        { id = "x5_kaylisk_default", text = "She brings me a bowl of soup every evening and sets it in front of me, and I sit with it until it goes cold. She says it's good manners, and I suppose it is." },
      },
      choices = {
        { text = "Why do you let her?", next = "x5_kaylisk2" },
      },
    },
    x5_kaylisk2 = {
      lines = {
        { id = "x5_kaylisk2_default", text = "A daughter who would never finish her soup, a long time ago, in a kitchen I used to sit in: that's what she reminds me of. I don't feel it. I only remember that I would have." },
      },
      choices = {
        { text = "That's kind of Kaylisk.", next = "BACK" },
        { text = "Let's leave the past alone. Another question.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_scourge", when = { race = "Scourge" }, text = "I am Vera Nightshade, and you find me among allies who would rather I waited outside. We are useful to them, and they are useful to the Dark Lady, and I suppose that is as much friendship as our kind may expect." },
        { id = "h_default", text = "I am Vera Nightshade, of the Forsaken. Innkeeper Kaylisk feeds everyone who walks in under the Horde's colours, and since I do not eat, she is not certain what to do with me, so I sit and I observe." },
      },
      again = {
        { id = "h_again", text = "Was there something more you wanted from the dead?" },
        { id = "h_again2", text = "Do go on. I have nothing but time, as you may imagine, and very little else." },
      },
      choices = {
        { text = "The Forsaken serve the Horde well enough.", next = "BACK", reply = "We do. The orcs would not admit it, of course.", fx = { align = { order = 1 } } },
        { text = "The Forsaken are only here for their own ends.", next = "BACK", reply = "How perceptive. Go away.", fx = { align = { order = -1 } } },
        { text = "What did you lose in Lordaeron?", next = "yver_lost" },
        { text = "You're among the Dark Lady's own here, sister.", next = "yver_forsaken", when = { race = "Scourge" } },
        { text = "What brings a Forsaken to Ashenvale?", next = "brings" },
        { text = "The orcs do not seem to trust you.", next = "trust" },
        { text = "What do you observe?", next = "observe" },
        { text = "Does the Undercity miss you?", next = "undercity", when = { race = "Scourge" } },
        { text = "What do the living do that amuses you most?", next = "w_amuse" },
        { text = "Ask me something, Vera. You must be bored.", next = "x5_ask" },
        { text = "Innkeeper Kaylisk feeds you, even though you don't eat?", next = "x5_kaylisk" },
        { text = "I will leave you to your corner.", next = "END" },
      },
    },
    brings = {
      lines = { { id = "b_default", text = "The Royal Apothecary Society has an interest in this forest, as it has in most living things. There are plants here found nowhere in Lordaeron, and some of my colleagues are already in the field, collecting." } },
      choices = {
        { text = "Collecting for what purpose?", next = "purpose" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    purpose = {
      lines = { { id = "p_default", text = "For the Dark Lady's purposes, which are not discussed in inns. You may take it that the Scourge will like the results even less than you would, and let that comfort you." } },
      choices = { { text = "It is cold comfort. Something else.", next = "BACK" } },
    },
    trust = {
      lines = { { id = "t_default", text = "They are not fools, then. An orc trusts what bleeds, and I gave that up some time ago, along with my house in Lordaeron and everyone who lived in it." } },
      choices = {
        { text = "I am sorry for what you lost.", next = "BACK", reply = "How novel. Keep your sorrow, for you will find better uses for it than I can." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    observe = {
      lines = { { id = "o_default", text = "I observe that the living are extraordinarily loud, and that they fight over trees. I was alive once and cannot recall caring so much about timber, though perhaps I did, and it rotted away with the rest." } },
      choices = { { text = "A grim way to see it. Something else.", next = "BACK" } },
    },
    undercity = {
      lines = { { id = "u_default", text = "Nothing in the Undercity misses anyone, which is among its comforts. I shall return when the Society recalls me, and until then I have this charming corner and the smell of boar stew." } },
      choices = { { text = "Endure it well, sister.", next = "BACK", fx = { affinity = 1 } } },
    },
    yver_lost = {
      lines = {
        { id = "yyver_lost_d", text = "A house on the river near Lordamere Lake, a husband who painted, and a daughter who played the harp very badly. The plague took them all, and then it took me, and I rose in a field of grain with no memory of how I came there." },
      },
      choices = {
        { text = "Do you remember them clearly?", next = "yver_remember" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    yver_remember = {
      narr = "Vera turns her cup slowly on the table, though there is nothing in it.",
      lines = {
        { id = "yyver_remember_d", text = "Clearly enough to know I loved them, and not clearly enough to feel it. That is the cruelest part of unlife, I think, more than the rot. I remember my daughter's harp, but not her face, and I have stopped trying." },
      },
      choices = {
        { text = "Should you keep trying?", next = "yver_try" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yver_try = {
      lines = {
        { id = "yyver_try_d", text = "The Society says memories are a weakness, and that a Forsaken who clings to the past will never serve the Dark Lady well. Some of my colleagues have cut theirs away entirely, with alchemy, and they say they are happier." },
      },
      choices = {
        { text = "Keep your memories. They are part of you.", next = "BACK", reply = "Perhaps. They are all I have left of them, after all.", fx = { align = { light = 1 } } },
        { text = "Let them go. The past cannot help you now.", next = "BACK", reply = "The Society would say the same, and it is sensible. I am not sure I can.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yver_forsaken = {
      lines = {
        { id = "yyver_forsaken_d", text = "How refreshing to hear. The orcs mean well, I suppose, but they stare at me as though I might fall apart over supper. You and I know better. We fall apart slowly, and with a great deal more dignity." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w_amuse = {
      lines = {
        { id = "w_amuse_default", text = "They sleep, every night, for hours, as if the world will politely wait for them. The orcs here snore in a chorus that would wake the dead, and I say that with some authority. I sit by the fire and listen, and it is the nearest thing I have to music." },
      },
      choices = {
        { text = "Do you envy them?", next = "w_amuse2" },
        { text = "That's oddly fond.", next = "BACK", reply = "Fond is a strong word for something I no longer feel strongly. Curious, perhaps." },
      },
    },
    w_amuse2 = {
      lines = {
        { id = "w_amuse2_default", text = "Envy is a strong word for something I no longer feel strongly. I remember that sleep was pleasant, that waking beside someone was pleasant. Now I sit up and count snores. It passes the night, and nights are long when one has no need to end them." },
        { id = "w_amuse2_w1", when = { race = "Scourge" }, text = "You will know the long nights yourself. What do you do with yours? I collect the answers, out of a curiosity that has outlived most other things." },
      },
      choices = {
        { text = "The nights must be very long.", next = "BACK" },
        { text = "Can we turn to something else, Vera?", next = "BACK" },
      },
    },
  },
  topics = {
    royal_apothecary_society = { { id = "tp_yroyal_apothecary_society", text = "I collect for them. What they do with it is their own affair." } },
    lordamere_lake = { { id = "tp_ylordamere_lake", text = "My house was there, once, on the river. I do not go back." } },
    background = { { id = "tp_bg", text = "I had a life in Lordaeron once, and then the Plague. What I am now serves the Dark Lady, and that suffices." } },
    _none = { { id = "tp_none", text = "I have not observed that, and I do not speculate. Ask one of the living, who are so fond of talking." } },
  },
}

-- Feran Strongwind: a tauren at the small camp southwest of Splintertree Post, with Gurda Ragescar.
P:NPC {
  key = "feran_strongwind", id = TODO_NPC("Feran Strongwind"), name = "Feran Strongwind", gender = "male",
  bible = "bibles/missed.md", role = "soldier", tier = "service",
  communities = { "splintertree" }, temper = { "calm", "dry" }, values = { "patience", "duty" },
  notices = { "class", "race" },
  impression = {
    first = "Feran Strongwind is a tauren who keeps the small camp southwest of Splintertree, where Gurda Ragescar frets over her shredder. He is as calm as she is anxious, and he watches the trees while she watches the machine.",
    third = "{name} met Feran Strongwind, a calm tauren at the camp southwest of Splintertree Post.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Well met, friend. Come to the fire; the ancestors are glad of your company." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Come quietly, then, and leave quickly. The forest listens." },
    { id = "g_default", text = "Well met, {class}. Come to the fire, but come quietly, for the forest listens here." },
    { id = "g_back", when = { metBefore = true }, text = "You find our little camp again. Sit, and I will tell you nothing has changed, which is good news." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER", faction = "Horde" },
      text = "You carry yourself as one who reads sign. Then look at the moss on the north side of those trunks, and tell me who else has passed this way." },
  },
  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Very well, friend. When you walk the forest here, what do you listen for, the birds or the wind?" },
      },
      choices = {
        { text = "The birds. They tell me when something's near.", next = "x5_ask2" },
        { text = "The wind. It carries every sound.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Both are wise, and both have saved my life. The birds go silent when an elf scout is near, and the wind carries the smell of a saber long before you see it." },
      },
      choices = {
        { text = "Then I'll listen to both.", next = "BACK" },
        { text = "Good advice. I've another question.", next = "BACK" },
      },
    },
    x5_grove = {
      lines = {
        { id = "x5_grove_default", text = "They do. The trees there are old and straight, and the overseers want them for beams. I have asked them to leave it, for Garn's sake, and they have said they'll think about it, which means no." },
      },
      choices = {
        { text = "What will you do if they cut it?", next = "x5_grove2" },
      },
    },
    x5_grove2 = {
      lines = {
        { id = "x5_grove2_default", text = "I will stand in front of the saws, and they will have to move me. I have not decided if that would be wise or foolish, but I know it would be right." },
      },
      choices = {
        { text = "Then I'll stand with you.", next = "BACK", reply = "The Earth Mother sees it, friend, and the ancestors will remember.", fx = { align = { honor = 1 } } },
        { text = "The Horde needs the wood, Feran.", next = "BACK", reply = "Wood, yes, but not that wood.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of lighter things.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_tauren", when = { race = "Tauren" }, text = "Ancestors watch over you, {g:brother|sister}. I am Feran Strongwind, and I keep this camp for the Warsong, though I think of it as keeping an orc from wandering off after her own machine." },
        { id = "h_default", text = "I am Feran Strongwind. Splintertree lies up the road, and this camp is its eyes on the southern trees, so I sit, and I watch, and I keep Gurda Ragescar from taking her shredder apart with a rock." },
      },
      again = {
        { id = "h_again", text = "The wind is good for talking today, stranger." },
        { id = "h_again2", text = "This fire has a while to burn yet, friend." },
      },
      choices = {
        { text = "Honoring the ancestors keeps us strong.", next = "BACK", reply = "They watch over us still, and they notice who remembers them.", fx = { align = { honor = 1 } } },
        { text = "The ancestors are dead. The living matter more.", next = "BACK", reply = "Then their voices have never reached you, or you would not say so. Go quietly.", fx = { align = { honor = -1 } } },
        { text = "How did you come north with the Horde?", next = "yfer_north" },
        { text = "I'm a hunter. What do the birds tell you?", next = "yfer_hunter", when = { class = "HUNTER" } },
        { text = "What do you watch for out here?", next = "watch" },
        { text = "Gurda seems worried about her machine.", next = "gurda" },
        { text = "A tauren beside a shredder is a strange sight.", next = "strange" },
        { text = "What was Garn like?", next = "w_garn" },
        { text = "Ask me what I watch for, Feran.", next = "x5_ask" },
        { text = "Garn's grove. The Warsong want to cut it?", next = "x5_grove" },
        { text = "May the winds favor you, Feran.", next = "END" },
      },
    },
    watch = {
      lines = { { id = "w_default", text = "Elf scouts, who move through the canopy and count our wagons. They are very good, but the birds go silent where they pass, and I have had a long life of listening to birds." } },
      choices = {
        { text = "What do you do when the birds go silent?", next = "silent" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    silent = {
      lines = { { id = "s_default", text = "I stand up, so that they can see that I have seen them, and most often they withdraw. A fight that is not fought costs no one a son, and the Earth Mother does not count it against a warrior." } },
      choices = { { text = "There is wisdom in that. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    gurda = {
      lines = { { id = "g_gurda", text = "She lost the pages that tell her how it works, and she fears her overseer more than she fears the elves. I cannot read goblin diagrams any better than she can, so I make tea and tell her the wind will bring the pages back." } },
      choices = { { text = "Perhaps I can help her. Something else.", next = "BACK" } },
    },
    strange = {
      lines = { { id = "st_default", text = "Strange, and I have not made my peace with the thing. It eats a tree in the time it takes me to greet one, and I have asked to be posted where I can at least see which groves it is pointed at." } },
      choices = { { text = "Someone should watch it. Something else.", next = "BACK" } },
    },
    yfer_north = {
      lines = {
        { id = "yyfer_north_d", text = "With my brother, Garn, who wanted to see the forests of the north and fight beside the orcs. He was a warrior and I was a hunter, and we came up through the Barrens together with a Warsong caravan, four winters ago." },
      },
      choices = {
        { text = "Where is your brother now?", next = "yfer_garn" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yfer_garn = {
      narr = "Feran looks into the fire for a long time before answering, and the smoke drifts between you.",
      lines = {
        { id = "yyfer_garn_d", text = "He fell at Warsong Gulch two springs past, to a Sentinel arrow. I buried him under a great oak at the edge of the camp, because the orcs burn their dead and I could not bear to see him burned. They did not understand, but they let me." },
      },
      choices = {
        { text = "Do you stay here because of him?", next = "yfer_stay" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yfer_stay = {
      lines = {
        { id = "yyfer_stay_d", text = "Partly, for I would not leave his tree to the saws. But the Warsong want to cut that grove next spring, and I have asked them to spare it. They say a single oak is nothing, and I say a single oak is everything to me." },
      },
      choices = {
        { text = "Defend his tree. Your brother's rest matters.", next = "BACK", reply = "Yes. I will stand by it, if I must stand against the saws.", fx = { align = { honor = 1 } } },
        { text = "Let it go. The Horde needs the wood.", next = "BACK", reply = "Perhaps. But I do not think I could watch it fall.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yfer_hunter = {
      lines = {
        { id = "yyfer_hunter_d", text = "When they sing, the forest is empty of strangers. When they go silent, something is watching. When they scatter all at once, it is an elf, and she is close. Learn to listen, and the birds will be your best scouts." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w_garn = {
      lines = {
        { id = "w_garn_default", text = "Loud, for a tauren, and quick to laugh, and quicker to fight. He wanted to see everything, the forests, the sea, the cities of the elves. He used to say that the Earth Mother made the world wide so that her children would wander it." },
      },
      choices = {
        { text = "Did he see the sea?", next = "w_garn2" },
        { text = "He sounds like good company.", next = "BACK", reply = "He was. He laughed like a calf at everything, even here." },
      },
    },
    w_garn2 = {
      lines = {
        { id = "w_garn2_default", text = "Once, at Zoram'gar, a month before he fell. He stood in the surf to his knees and laughed like a calf. I carved that day into the bark of his tree, so that whoever finds it knows he was happy at least once in this forest." },
        { id = "w_garn2_w1", when = { race = "Tauren" }, text = "You are Shu'halo, so you will understand: when I go back to Mulgore, I will take a handful of the earth from his tree. He should rest in two places." },
      },
      choices = {
        { text = "He'll rest in two places.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let me take this another way, Feran.", next = "BACK" },
      },
    },
  },
  topics = {
    warsong_gulch = { { id = "tp_ywarsong_gulch", text = "Where my brother fell. I buried him under an oak there." } },
    mulgore = { { id = "tp_ymulgore", text = "My home, where the birds sing differently. I miss it." } },
    background = { { id = "tp_bg", text = "I hunted the plains of Mulgore before I came north with the Horde. Watching is the half of hunting I was always best at." } },
    warsong = { { id = "tp_war", text = "A fierce clan, and loyal. I wish they loved the forest half as much as they love the fight." } },
    _none = { { id = "tp_none", text = "The birds have not told me. Ask at Splintertree, where there are more mouths than at this fire." } },
  },
}

-- Apothecary Falthis: a Forsaken apothecary at Bathran's Haunt. (Forever: Apothecary's Concoction.)
P:NPC {
  key = "apothecary_falthis", id = TODO_NPC("Apothecary Falthis"), name = "Apothecary Falthis", gender = "male",
  bible = "bibles/missed.md", role = "questgiver", tier = "quest",
  communities = { "ashenvale_road" }, temper = { "clinical", "impatient" }, values = { "science", "forsaken" },
  notices = { "profession", "race" },
  impression = {
    first = "Apothecary Falthis works among the ruins of Bathran's Haunt, cutting specimens from plants the elves hold sacred. He regards the forest as a cabinet of ingredients and me as a possible pair of hands.",
    third = "{name} met Apothecary Falthis, a Forsaken apothecary gathering specimens at Bathran's Haunt in Ashenvale.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you have returned, and promptly. I find your competence refreshing, which is a thing I rarely say to anyone." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ah, the errand-runner returns. Do not step on the samples, and state your purpose briefly; I have little patience for the incompetent." },
    { id = "g_default", text = "Do not step on the samples. If the Horde has sent you, state your purpose, and if not, kindly stand somewhere less in my light." },
    { id = "g_concoction", when = { questActive = TODO_QUEST("Apothecary's Concoction") }, text = "My ingredients, I trust, are in your pack? The mixture will not wait, and neither, I assure you, shall I." },
    { id = "g_done", when = { questDone = TODO_QUEST("Apothecary's Concoction") }, text = "Ah, my assistant. The concoction is maturing nicely, and it has only killed two of the test rats so far." },
    { id = "g_scourge", when = { race = "Scourge" }, text = "The Dark Lady's blessing. At last, someone who will not ask me whether the work is 'right'." },
    { id = "g_back", when = { metBefore = true }, text = "Back in my workshop? Good, for I have need of hands that are not my own." },
  },
  notice = {
    { id = "n_herb", cat = "profession", when = { profession = { "Herbalism", "Alchemy" } },
      text = "You know plants, or think you do. Then you will appreciate that nothing in Tirisfal has grown properly in years, and this forest has not yet learned to die." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_concoction", when = { questActive = TODO_QUEST("Apothecary's Concoction") }, text = "The concoction requires what I listed and nothing else, so resist the urge to improvise. Bring every item to me here, and take care that none of it is crushed." },
        { id = "h_default", text = "I am Apothecary Falthis, of the Royal Apothecary Society. The night elves buried something old in this place, and the plants that grow over it have properties I have seen nowhere else, so I am here to take them apart and learn why." },
      },
      again = {
        { id = "h_again", text = "Yes, what else? My reagents are oxidising." },
        { id = "h_again2", text = "I have reagents curing, so keep it concise." },
      },
      choices = {
        { text = "What did the night elves bury here?", next = "fa_buried" },
        { text = "What is special about the plants here?", next = "plants" },
        { text = "What does the Society want with them?", next = "society" },
        { text = "The elves will not thank you for this.", next = "elves" },
        { text = "What became of whoever was buried here?", next = "bathran" },
        { text = "Apothecary to apothecary, what have you found?", next = "alch", when = { profession = "Alchemy" } },
        { text = "This new plague. Should anyone be making such a thing?", next = "plague" },
        { text = "How did you come to be an apothecary?", next = "trade" },
        { text = "Do you ever enjoy this work?", next = "w_enjoy" },
        { text = "I will leave you to your samples.", next = "END" },
      },
    },
    fa_buried = {
      lines = {
        { id = "fab_default", narr = "He lifts a vial of cloudy green fluid to the light and squints at it.", text = "I do not know its name, and the kaldorei will not tell me, naturally. Something from the old war, I suspect, when their mages played with powers that should have stayed in the Well. Whatever it is, it seeps. The roots drink it, and the roots grow strange." },
      },
      choices = {
        { text = "Strange how?", next = "fa_bu_strange" },
        { text = "What does the Society want with it?", next = "fa_bu_want" },
        { text = "Study it. Whatever is buried should be understood.", next = "fa_bu_study", fx = { align = { light = -1 } } },
        { text = "Some things are buried for good reason. Leave it.", next = "fa_bu_leave", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    fa_bu_strange = {
      lines = {
        { id = "fabs_default", text = "Leaves that turn toward you when you speak. Bark warm to the touch at midnight. A mushroom that, I swear upon the Dark Lady, hummed. My assistant fainted. I took notes." },
      },
      choices = {
        { text = "Of course you did.", next = "BACK", reply = "Somebody had to. The assistant certainly wasn't going to.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    fa_bu_want = {
      lines = {
        { id = "fabw_default", text = "Understanding, officially. A tincture that could make the dead stronger, or the living weaker, unofficially. The Society does not tell a field apothecary everything, and I do not ask. Asking is how apothecaries go missing." },
      },
      choices = {
        { text = "That's ominous.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    fa_bu_study = {
      lines = {
        { id = "fabst_default", narr = "His jaw creaks into something like a smile.", text = "Finally, a mind that does not flinch. Bring me roots from the deep hollow, and we shall see what the night elves were so very afraid of." },
      },
      choices = {
        { text = "I'll see what I can find.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    fa_bu_leave = {
      lines = {
        { id = "fabl_default", text = "How very alive of you. You think fear is wisdom. Sometimes it is, I grant you. But the Scourge did not leave Lordaeron alone because we were afraid of it, and neither will whatever sleeps here." },
      },
      choices = {
        { text = "Fair point.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    plants = {
      lines = { { id = "p_default", text = "They are saturated with something, a residue of whatever magic the elves laid down here long ago. A cutting from this soil stays green in a sealed jar for weeks, and I should very much like to know what it would do in a body." } },
      choices = {
        { text = "In whose body?", next = "body" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    body = {
      lines = { { id = "b_default", text = "The Scourge's, ideally, since that is the Dark Lady's stated enemy. I begin with rats, proceed to whatever the forest supplies, and do not trouble the Society with details it has not requested." } },
      choices = { { text = "That is a chilling answer. Something else.", next = "BACK" } },
    },
    society = {
      lines = { { id = "s_default", text = "A new plague, naturally, one that will unmake Arthas's servants as his unmade us. Every apothecary in the field is looking for the ingredient that tips the formula, and I intend that it shall be found in my jars." } },
      choices = {
        { text = "And the others like you in Ashenvale?", next = "others" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    others = {
      lines = { { id = "o_default", text = "There is a camp of ours to the south and east, where the brewing is done under Darkslayer Mordenthal's guard. He is a tiresome soldier who breaks glassware, and I am happier here among the ruins." } },
      choices = { { text = "I may pay him a visit. Something else.", next = "BACK" } },
    },
    elves = {
      lines = { { id = "e_default", text = "They have already sent archers to say so, and I have sent the archers back in a condition suitable for study. If they valued this place they ought to have guarded it before I arrived." } },
      choices = { { text = "You make enemies easily. Something else.", next = "BACK" } },
    },
    bathran = {
      lines = { { id = "ba_default", text = "Some druid of theirs named Bathran, as far as I can tell from the stones, though the inscriptions are too worn to say what he did. Whatever he was, he has made excellent compost." } },
      choices = { { text = "You have no reverence at all. Something else.", next = "BACK" } },
    },
    alch = {
      lines = { { id = "a_default", text = "I have found that the residue survives distillation, which nothing living should. Reduce the root over a cold flame and you obtain a grey salt that will not dissolve, and I have a theory about it that I shall not be sharing with a competitor." } },
      choices = { { text = "A cold flame. I will remember that.", next = "BACK" } },
    },
    plague = {
      big = true,
      lines = { { id = "pl_default", text = "Someone already did, and we are the result. The only question worth asking is who holds the next one, and I would prefer it were the Dark Lady rather than the Lich King. If the living find that uncomfortable, they are welcome to be uncomfortable at a distance." } },
      choices = {
        { text = "A plague is a horror, whoever brews it.", next = "BACK", reply = "Never been on the wrong end of one, I take it. I shall note your squeamishness.", fx = { align = { light = 1 } } },
        { text = "Arthas earned a plague of his own.", next = "BACK", reply = "Quite. At last, a visitor with a sense of proportion.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    trade = {
      lines = { { id = "tr_default", text = "I was a physician's assistant in Lordaeron, I believe, though the details have rotted. The Society found me useful within a week of my waking, because I could still measure a dose by eye. Master Apothecary Faranell tested me personally, and I passed, and the other candidates did not." } },
      choices = {
        { text = "What happened to the other candidates?", next = "trade2" },
        { text = "You don't sound sorry about them.", next = "trade2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    trade2 = {
      lines = { { id = "tr2_default", text = "They became data, which is what the Society calls a failure it can learn from. I am not sorry, no. Sorrow is a waste of a mind that can no longer sleep, and I have a great deal of work to fill the nights instead." } },
      choices = {
        { text = "I'm Forsaken too. I know the long nights.", next = "BACK", reply = "Then use them, as I do. The Dark Lady has no use for idle dead.", when = { race = "Scourge" } },
        { text = "I'd like to talk about something else, Falthis.", next = "BACK" },
      },
    },
    w_enjoy = {
      lines = {
        { id = "w_enjoy_default", text = "Enjoy is a word for the living. I find it satisfying, which is better, because satisfaction does not depend on the weather. A residue that behaves as predicted is as close to a pleasant afternoon as I am likely to come." },
      },
      choices = {
        { text = "And when it doesn't behave?", next = "w_enjoy2" },
        { text = "That sounds bleak.", next = "BACK", reply = "Bleak is a word for the living. I find it tidy, and tidiness is the only comfort I need." },
      },
    },
    w_enjoy2 = {
      lines = {
        { id = "w_enjoy2_default", text = "Then I have learned something, which is more valuable still, and the elves' sacred weeds are somewhat less sacred. The Society does not reward failure, but it reads it carefully. So do I. It is the only honest part of the work." },
        { id = "w_enjoy2_w1", when = { profession = "Alchemy" }, text = "Ah, a fellow alchemist. Tell me: have you ever made something that should not have worked, and did? Write it down. I would like to read it." },
      },
      choices = {
        { text = "Knowledge has a price.", next = "BACK", fx = { align = { order = 1 } }, reply = "Everything has a price. I simply keep better records than most." },
        { text = "Some things should stay unknown.", next = "BACK", fx = { align = { order = -1 } }, reply = "Your pulse is talking. It will pass." },
        { text = "I have another question for you, Apothecary.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Before the Plague, I assisted a physician in Lordaeron. Death has improved my focus considerably." } },
    cenarion_circle = { { id = "tp_cc", text = "Druids, who believe plants have feelings. I have dissected a great many plants and found none." } },
    _none = { { id = "tp_none", text = "That is not my field, and I do not guess outside it. Ask at Splintertree." } },
  },
}

-- Darkslayer Mordenthal: a Forsaken soldier guarding the Forsaken camp in southeastern Ashenvale.
P:NPC {
  key = "darkslayer_mordenthal", id = TODO_NPC("Darkslayer Mordenthal"), name = "Darkslayer Mordenthal", gender = "male",
  bible = "bibles/missed.md", role = "soldier", tier = "service",
  communities = { "ashenvale_road" }, temper = { "grim", "curt" }, values = { "forsaken", "vengeance" },
  notices = { "race", "class" },
  impression = {
    first = "Darkslayer Mordenthal guards the Forsaken camp in the south of Ashenvale, where the apothecaries brew behind him. He is a grim soldier with a rusted blade and a short answer for everything.",
    third = "{name} met Darkslayer Mordenthal, the Forsaken soldier who guards the apothecaries' camp in Ashenvale.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "You. You may pass. The Dark Lady's work continues, and you have not hindered it." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Halt. Touch nothing. Leave, if you are wise." },
    { id = "g_default", text = "Halt. This camp belongs to the Dark Lady, and you will touch nothing in it." },
    { id = "g_scourge", when = { race = "Scourge" }, text = "Dark Lady watch over you. You, at least, I need not explain the smell to." },
    { id = "g_back", when = { metBefore = true }, text = "Still standing, I see. Keep to the path between the tents, as before." },
  },
  notice = {
    { id = "n_healer", cat = "class", when = { class = { "PRIEST", "SHAMAN" }, faction = "Horde" },
      text = "A healer. Do not waste your arts on me, for there is nothing here that wants mending." },
  },
  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Very well. What do you fear most in this forest, the elves, the furbolgs, or the things that come out of the barrow at night?" },
      },
      choices = {
        { text = "The elves. They're everywhere.", next = "x5_ask2" },
        { text = "The barrow things. They're unnatural.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Wiser than most of the living who walk past here. Fear keeps you alert, and alert keeps you alive, which is more than I can say for myself." },
      },
      choices = {
        { text = "Fear is useful, then.", next = "BACK" },
        { text = "Noted. I have another question.", next = "BACK" },
      },
    },
    x5_dordanil = {
      lines = {
        { id = "x5_dordanil_default", text = "They send a runner every few days to ask whether we need anything, and the runner never comes closer than the edge of the clearing. Orcs are honest about their disgust, which I prefer to the courtesy of the living who smile and hold their breath." },
      },
      choices = {
        { text = "Does it trouble you, being shunned by your own allies?", next = "x5_dordanil2" },
      },
    },
    x5_dordanil2 = {
      lines = {
        { id = "x5_dordanil2_default", text = "Nothing troubles me, which is the whole of my condition. The Horde needs the Dark Lady's apothecaries, and the Dark Lady needs the Horde's axes, and neither side has to like the smell of the other for the bargain to hold." },
      },
      choices = {
        { text = "The Horde is stronger with the Forsaken in it.", next = "BACK", reply = "So the Warchief judged. I hope the Warchief is right.", fx = { align = { order = 1 } } },
        { text = "A bargain like that won't last.", next = "BACK", reply = "Few bargains do. This one need only outlast the Scourge.", fx = { align = { order = -1 } } },
        { text = "Enough of the barrow. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Darkslayer Mordenthal. The apothecaries work, and I see that nothing living interrupts them, which in this forest means elves by day and worse things by night." },
      },
      again = {
        { id = "h_again", text = "Be brief. The dead do not wait, and I have less patience than they." },
        { id = "h_again2", text = "Speak, then, and be brief about it." },
      },
      choices = {
        { text = "The apothecaries' work serves the Dark Lady.", next = "BACK", reply = "The Dark Lady is well served. Their work will change the world.", fx = { align = { order = 1 } } },
        { text = "The apothecaries are breeding something terrible.", next = "BACK", reply = "Your opinion is noted. Leave.", fx = { align = { order = -1 } } },
        { text = "What did you do in Lordaeron?", next = "ymrd_life" },
        { text = "A fellow Forsaken asks: do you remember your name?", next = "ymrd_forsaken", when = { race = "Scourge" } },
        { text = "What are the apothecaries brewing?", next = "brewing" },
        { text = "What worse things come by night?", next = "night" },
        { text = "Darkslayer is a heavy title.", next = "title" },
        { text = "What do you think of this forest?", next = "w_forest" },
        { text = "Ask me what I fear, Darkslayer.", next = "x5_ask" },
        { text = "How do the orcs of Splintertree treat your camp?", next = "x5_dordanil" },
        { text = "Guard it well, Darkslayer.", next = "END" },
      },
    },
    brewing = {
      lines = { { id = "b_default", text = "A disease, and a strong one. I am told it is meant for the Scourge, and I do not ask what else it might be meant for, because a soldier who asks the Society questions is soon assisting with the answers." } },
      choices = {
        { text = "Do the elves know of it?", next = "know" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    know = {
      lines = { { id = "k_default", text = "They suspect, and their watchers at Forest Song send thieves to steal a sample. I have buried four of them beside the lake, which is more courtesy than they would show to me." } },
      choices = { { text = "Then your watch is no idle one. Something else.", next = "BACK" } },
    },
    night = {
      lines = { { id = "n_default", text = "There is a barrow den to the east, Dor'Danil, where the elves' druids once slept. They did not all wake in their right minds, and the ones that walk now do not care whose camp they wander into.", fx = { learn = { "emerald_dream" } } } },
      choices = { { text = "Mad druids. I will go carefully. Something else.", next = "BACK" } },
    },
    title = {
      lines = { { id = "t_default", text = "Lordaeron made me a soldier, and the Scourge made me kill for it until the Dark Lady broke its hold. I have been repaying the Lich King ever since, one of his creatures at a time, and the title keeps the count." } },
      choices = {
        { text = "May the count grow long.", next = "BACK", reply = "It will. I have nothing else to do with eternity." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ymrd_life = {
      lines = {
        { id = "yymrd_life_d", text = "I was a sergeant of the Lordaeron guard, posted at the gates of Andorhal, and I had a wife and a son. When the plague came through the granaries, I was ordered to hold the gates closed, and I held them while the town died inside." },
      },
      choices = {
        { text = "Did your family survive?", next = "ymrd_family" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ymrd_family = {
      narr = "Mordenthal's hand tightens on the hilt of his blade, the bones of his knuckles showing through the grey skin.",
      lines = {
        { id = "yymrd_family_d", text = "No. They were inside, and when they rose, I was one of the guards sent to put them down again. I did it, because the Scourge made me, and I remember every moment of it. That is why I am called Darkslayer." },
      },
      choices = {
        { text = "Do you want revenge on the Scourge?", next = "ymrd_revenge" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ymrd_revenge = {
      lines = {
        { id = "yymrd_revenge_d", text = "I want more than revenge. I want the plague the apothecaries are brewing to burn through every walking corpse in Lordaeron. If it burns through other things as well, I do not think I would grieve." },
      },
      choices = {
        { text = "Then let it burn. The Scourge must end.", next = "BACK", reply = "Yes. You understand. Few of the living do.", fx = { align = { light = -1 } } },
        { text = "Not at any cost. The innocent must be spared.", next = "BACK", reply = "Innocent. A word for the living. I have forgotten what it means.", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ymrd_forsaken = {
      lines = {
        { id = "yymrd_forsaken_d", text = "I remember it, though I do not use it. Darkslayer is what I am now, and that is a name I earned. Keep your own, if it gives you comfort, but do not let it make you weak." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w_forest = {
      lines = {
        { id = "w_forest_default", text = "It is too green and too loud and too full of things that want to kill the apothecaries. Lordaeron had forests too, once, before the plague, and I walked them as a guard. I do not miss them. I simply remember them, which is worse." },
      },
      choices = {
        { text = "How can remembering be worse?", next = "w_forest2" },
        { text = "This forest isn't Lordaeron.", next = "BACK", reply = "No, it is lovelier, and I cannot feel that it is. That is the theft the Scourge made from me." },
      },
    },
    w_forest2 = {
      lines = {
        { id = "w_forest2_default", text = "I remember without feeling. That is a theft the Scourge made from me. I see a tree and know it is beautiful, the way I know a sum is correct. The apothecaries tell me this is clarity. I am not sure clarity is a gift." },
        { id = "w_forest2_w1", when = { race = "Scourge" }, text = "You will understand me, I think. Tell me, when you see something lovely now, what do you feel? I ask out of curiosity, not hope." },
      },
      choices = {
        { text = "Clarity is a kind of freedom.", next = "BACK" },
        { text = "Let me ask you about something else, Darkslayer.", next = "BACK" },
      },
    },
  },
  topics = {
    andorhal = { { id = "tp_yandorhal", text = "I held its gates. I watched it die." } },
    royal_apothecary_society = { { id = "tp_yroyal_apothecary_society", text = "They brew, and I guard. I do not ask questions." } },
    background = { { id = "tp_bg", text = "A soldier of Lordaeron once. Now a soldier of the Forsaken, and better at it." } },
    _none = { { id = "tp_none", text = "I guard a camp, and that is not part of it. Ask the apothecaries, if you can bear them." } },
  },
}
