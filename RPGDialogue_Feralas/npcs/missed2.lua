-- Feralas, the missed folk (Horde side and neutral): Camp Mojache's quieter hands (Bronk, Cawind Trueaim,
-- Hahrana Ironhide, Worb Strongstitch, Sage Palerunner, Orik'ando, Blaise Montgomery) and Griniblix the
-- Spectator in the Dire Maul arena. Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.feralas")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Worb Strongstitch: light armor merchant.
P:NPC {
  key = "worb_strongstitch", id = TODO_NPC("Worb Strongstitch"), name = "Worb Strongstitch", gender = "male",
  bible = "bibles/missed.md", role = "vendor", tier = "service",
  communities = { "mojache" }, temper = { "easy" }, values = { "plain_dealing" },
  notices = { "class", "kit" },
  impression = {
    first = "Worb Strongstitch sells leather and cloth armor at Camp Mojache, and he tugged at every seam on his rack to show me it would hold. He speaks slowly and sells slowly, and I trusted him the more for it.",
    third = "{name} met Worb Strongstitch, the light armor merchant of Camp Mojache.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Greetings, friend! Let's see what the thorns have done this time. I'll mend it for you, free." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Greetings. Let's see what you're wearing. Not much worth saving, I think." },
    { id = "g_default", text = "Greetings, {class}. The forest has thorns as long as my finger, so let us see whether what you wear will stop one." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, you are back, and the thorns have been at you. Come and look at the rack." },
  },
  notice = {
    { id = "n_light", cat = "class", when = { class = { "ROGUE", "DRUID", "HUNTER", "SHAMAN" } },
      text = "You move like one who would rather not be heard, and leather is the armor for that. I have a few pieces that will not creak when you crouch." },
    { id = "n_worn", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Your armor is hanging by its last threads, friend. I sell new, but I would not send you back into the wilds in that." },
  },
  start = "hello",
  nodes = {
    x8_hide = {
      lines = {
        { id = "x8_hide_1", text = "The great cats, for suppleness, and the yeti from the highlands, for warmth, though yeti hide is very hard to clean and smells for a season. The ape hides are tough but coarse, and I use them only for straps and boots." },
        { id = "x8_hide_2", when = { profession = { "Leatherworking", "Skinning" } }, text = "The great cats for suppleness and yeti for warmth, as you will know if you have tried to scrape a yeti hide. It smells for a season. Ape hide is tough but coarse, good only for straps and boots." },
      },
      choices = {
        { text = "Which do the braves prefer?", next = "x8_hide2" },
        { text = "A tauren tanner who knows his hides. Good.", next = "BACK", reply = "A tanner who doesn't is only a tauren with a knife." },
        { text = "I'll leave the hides to you. Something else, Worb.", next = "BACK" },
      },
    },
    x8_hide2 = {
      lines = {
        { id = "x8_hide2_1", text = "The young braves want the cat, because it looks fine, and the old braves want the yeti, because they have been cold. I sell the young ones the cat and give them a yeti undercoat for the winter, and they thank me when the snow comes." },
      },
      choices = {
        { text = "Wise of you to look ahead for them.", next = "BACK" },
      },
    },
    x8_orik = {
      lines = {
        { id = "x8_orik_1", text = "He is a good neighbour, and a strange one, and he watches everything I sell as if he were learning a trade. He brings me fish from the river and tells me stories of the islands in exchange for my mending his sandals, which he wears through very quickly." },
      },
      choices = {
        { text = "How does he wear through his sandals so fast?", next = "x8_orik2" },
        { text = "A troll and a tauren trading stories. That's a fine camp.", next = "BACK", reply = "Fine enough, though his stories last longer than his sandals do." },
      },
    },
    x8_orik2 = {
      lines = {
        { id = "x8_orik2_1", text = "He told me once that a troll who stops walking starts thinking, and thinking is bad for his sleep. So he walks everywhere, every day, around the camp and down to the river and back, watching." },
      },
      choices = {
        { text = "I suspect he thinks a great deal anyway.", next = "BACK", reply = "So do I. He only hides it better than most." },
      },
    },

    hello = {
      lines = {
        { id = "h_default", text = "I am Worb Strongstitch, and the name was my mother's before it was mine. I sell armor for those who must move quickly, and I pull every seam myself before it goes on the rack." },
      },
      again = {
        { id = "h_again", text = "Is there more? Ask while I pull this seam; my mother said a stitch tested in company is a stitch tested twice." },
        { id = "h_again2", text = "Take your time. I always do." },
      },
      choices = {
        { text = "Good armor should let you move freely.", next = "BACK", reply = "Yes! That is what I make. Glad you see it.", fx = { align = { order = 1 } } },
        { text = "Heavy armor is always better than light.", next = "BACK", reply = "Go and clank about somewhere else, then.", fx = { align = { order = -1 } } },
        { text = "Tell me about your mother.", next = "ywor_mother" },
        { text = "Can you teach me about leatherwork?", next = "ywor_leather", when = { profession = "Leatherworking" } },
        { text = "Do you make all of this yourself?", next = "make" },
        { text = "What wears armor out fastest here?", next = "wear" },
        { text = "Light armor seems a risk against ogres.", next = "ogres" },
        { text = "What's the hardest repair you've ever done?", next = "w7_repair" },
        { text = "Which hides make the best leather in Feralas?", next = "x8_hide" },
        { text = "What do you make of Orik'ando?", next = "x8_orik" },
        { text = "Winds be at your back, Worb.", next = "END" },
      },
    },
    w7_repair = {
      lines = {
        { id = "w7_repair_l1", text = "A brave's jerkin that a Gordunni had torn clean down the back, with the brave still in it. He came back to camp bleeding and wouldn't let the healers touch him until I promised to mend it, because his mate had made it for him." },
      },
      choices = {
        { text = "Did you mend it?", next = "w7_repair2" },
        { text = "He should have seen the healers first.", next = "w7_repair3" },
        { text = "Let me ask you about something else, Worb.", next = "BACK" },
      },
    },
    w7_repair2 = {
      lines = {
        { id = "w7_repair2_l1", text = "Every stitch, by firelight, with my mother's needle. He wears it still, and you cannot see the seam unless you know where to look, and when he catches me looking, he nods and goes on." },
        { id = "w7_repair2_l2", when = { profession = { "Leatherworking", "Tailoring" } }, text = "Every stitch. You'll know the trick: work from the inside out, so the scar is hidden in the lining, and match the stitch length to the maker's own. His mate never knew it had been torn." },
      },
      choices = {
        { text = "That's fine work.", next = "BACK", reply = "It was my mother's work, through my hands." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w7_repair3 = {
      lines = {
        { id = "w7_repair3_l1", text = "He should have, and he did, once I had the needle in my hand. Some wounds heal faster when the heart is not worrying." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    make = {
      lines = { { id = "m_default", text = "Some of it, and the rest comes from Hahrana Ironhide's students once she has passed their work. If she has let a piece leave her fire, it is sound, and I only pull the seams out of habit." } },
      choices = {
        { text = "She's a hard teacher?", next = "hahrana" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hahrana = {
      lines = { { id = "h2_default", text = "She is a fair one, which the young sometimes mistake for hard. I have seen her unpick a whole jerkin in front of the one who made it, and I have seen that same one thank her a year later." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    wear = {
      lines = { { id = "w_default", text = "The damp, before any claw or blade. Leather that is not dried by a fire each night goes green by the week's end, and then it tears like wet bark." } },
      choices = { { text = "I'll dry mine tonight. Something else.", next = "BACK" } },
    },
    ogres = {
      lines = { { id = "o_default", text = "Nothing I sell will stop a Gordunni club, and nothing the smiths sell will stop it either. Against an ogre the best armor is not being where the club lands, and for that you want to be light on your hooves." } },
      choices = { { text = "Well reasoned. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    ywor_mother = {
      lines = {
        { id = "yywor_mother_d", text = "She stitched tents for the Bloodhoof when they wandered the plains, and she could sew a seam in the dark by feel. When the centaur raided our camps she would sew through the night, for the tribe needed shelter more than sleep." },
      },
      choices = {
        { text = "What happened to her?", next = "ywor_happened" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ywor_happened = {
      narr = "Worb's broad fingers move along a seam on the nearest jerkin, as if checking that it holds.",
      lines = {
        { id = "yywor_happened_d", text = "She went to the Earth Mother in Mulgore, after Cairne brought the tribes together and the wandering ended. She lived to see a home with walls, and she told me the night before she died that she had never sewn a tent she was sorry to see taken down." },
      },
      choices = {
        { text = "Do you still sew tents?", next = "ywor_tents" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ywor_tents = {
      lines = {
        { id = "yywor_tents_d", text = "No, only armour, for the braves who go into the forest. Some of them want heavier pieces, more like the orcs wear, and Hahrana says we should give them what they ask. But a tauren is not an orc, and light armour moves with the forest." },
      },
      choices = {
        { text = "Give them what they ask. They know their needs.", next = "BACK", reply = "Perhaps they do. I will make a heavier piece, and see.", fx = { align = { order = 1 } } },
        { text = "Keep the old way. Light armour suits tauren.", next = "BACK", reply = "Yes. The old way has kept tauren quick on their hooves for a hundred generations.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ywor_leather = {
      lines = {
        { id = "yywor_leather_d", text = "Dry it by the fire every night, oil it once a week, and never cut against the grain of the hide. And always remember that the beast gave its life for this, so honour it with good work. Hahrana will teach you the rest, if you are patient." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    camp_mojache = { { id = "tp_ycamp_mojache", text = "Our camp in the forest. The damp is bad for leather, but the people are good." } },
    hahrana_ironhide = { { id = "tp_yhahrana_ironhide", text = "A fair teacher, and a hard one. She passes only the best work." } },
    background = { { id = "tp_bg", text = "My mother stitched tents for the Bloodhoof when they wandered, and I stitch what the tribes wear now that they do not." } },
    _none = { { id = "tp_none", text = "I cannot say, friend. I know seams, and that one is past the edge of my cloth." } },
  },
}

-- Sage Palerunner: an old sage of the camp.
P:NPC {
  key = "sage_palerunner", id = TODO_NPC("Sage Palerunner"), name = "Sage Palerunner", gender = "male",
  bible = "bibles/missed.md", role = "scholar", tier = "service",
  communities = { "mojache" }, temper = { "grave", "kindly" }, values = { "ancestors", "memory" },
  notices = { "class", "race" },
  impression = {
    first = "Sage Palerunner is very old, even for a tauren elder, and he sits where the sun reaches him in Camp Mojache. He spoke of the elven ruins in the forest as a herdsman speaks of a sinkhole, something to be known about and walked around.",
    third = "{name} met Sage Palerunner, an old tauren sage at Camp Mojache.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Come into the light, friend. My eyes know you now. Sit; I have stories for you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Come into the light, so I can see you. Then say what you need, and go." },
    { id = "g_default", text = "Come into the light where my eyes can find you, {class}. They are not what they were, though they have seen a great deal." },
    { id = "g_back", when = { metBefore = true }, text = "I know that step. Sit by an old bull again, and tell me what the forest has shown you." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "Mu'sha is high, and the old do not sleep much. Sit, if you have questions that will not wait for An'she." },
  },
  notice = {
    { id = "n_shaman", cat = "class", when = { class = { "SHAMAN", "DRUID" } },
      text = "The spirits lean toward you when you walk; I am old, but I still feel that. Then you will understand why this forest makes me uneasy." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Young one, you carry yourself as our people did on the plains. It warms me to see it so far from Mulgore." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I am called Sage Palerunner, and I have been old for longer than most here have been alive. The braves hunt and the chiefs decide, and I remember, which is the only work left to me and perhaps the most needed." },
      },
      again = {
        { id = "h_again", text = "Remembering is slow, young one, but it comes. Try me again." },
        { id = "h_again2", text = "Pull gently on an old bull; some memories come up with their roots still on." },
      },
      choices = {
        { text = "The old ways must be remembered.", next = "BACK", reply = "Yes. The young forget, and an old sage has little to do but remember.", fx = { align = { order = 1 } } },
        { text = "Old stories don't help anyone today.", next = "BACK", reply = "They help more than you think. But you will not listen.", fx = { align = { order = -1 } } },
        { text = "What was it like on the open plains?", next = "ysag_plains" },
        { text = "My people came from the plains too, elder.", next = "ysag_tauren", when = { race = "Tauren" } },
        { text = "What do you remember that Mojache needs?", next = "remember" },
        { text = "This forest makes you uneasy.", next = "forest" },
        { text = "Tell me about the other sage, Korolusk.", next = "korolusk" },
        { text = "What is the oldest thing you remember?", next = "w7_oldest" },
        { text = "Rest well, elder.", next = "END" },
      },
    },
    w7_oldest = {
      lines = {
        { id = "w7_oldest_l1", text = "The sound of my grandmother's drum, young one, beating the herd forward through a dust storm on the plains. I was too small to see anything, and so I held her tail and walked into the dark, and the drum was the only thing in the world." },
      },
      choices = {
        { text = "Where were you going?", next = "w7_oldest2" },
        { text = "You remember a drum, not a face?", next = "w7_oldest3" },
        { text = "Let me ask you about something else, Sage.", next = "BACK" },
      },
    },
    w7_oldest2 = {
      lines = {
        { id = "w7_oldest2_l1", text = "Away from the centaur, as always in those years. We walked three days in the storm, and when it cleared we were at the edge of Mulgore, and my grandmother said this would be our home. She was right, though she did not live to see it." },
        { id = "w7_oldest2_l2", when = { race = "Tauren" }, text = "Away from the centaur, toward Mulgore, though none of us knew it then. You have walked there, I think; when you next stand on the high grass, remember a small calf holding a tail in the dark, and know the land was dearly bought." },
      },
      choices = {
        { text = "I'll remember.", next = "BACK", reply = "So the drum still beats a little, in you." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w7_oldest3 = {
      lines = {
        { id = "w7_oldest3_l1", text = "The face is gone, but the drum remains. Memory keeps what the heart held tightest, and I held that sound." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    remember = {
      lines = { { id = "r_default", text = "I remember the years when the centaur drove us from one grazing to the next, and no tauren owned the ground under his hooves. The young ones think the camps have always stood, and I tell them what it cost whether they wish to hear it or not." } },
      choices = { { text = "They should hear it. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    forest = {
      lines = { { id = "f_default", text = "It is rich land, and I thank the Earth Mother for it. But there are elven stones under these trees that were raised by proud hands for dark purposes, and such stones do not forget what was done among them." } },
      choices = {
        { text = "Which ruins do you mean?", next = "ruins" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ruins = {
      lines = { { id = "ru_default", text = "The great city in the north that the ogres call Dire Maul, and the broken temples of Isildien to the south. My dreams walk there some nights against my wishes, and I wake glad that my legs can no longer carry me so far." } },
      choices = {
        { text = "What do the dreams show you?", next = "dreams" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    dreams = {
      lines = { { id = "d_default", text = "Nothing so clear that I would send a brave after it. An old bull's dreams may be the spirits speaking or only his supper, and I have not yet learned to tell which." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    korolusk = {
      lines = { { id = "k_default", text = "Korolusk reads what the elves wrote, where I only remember what our own people said. He is the younger and the sharper of us, and I let him believe that I have not noticed." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    ysag_plains = {
      lines = {
        { id = "yysag_plains_d", text = "Hard, young one, harder than the braves know. We followed the kodo from grazing to grazing, and the centaur followed us, and many nights I slept with my spear in my hand. But the sky was wide, and the Earth Mother was close, and I miss it more than I can say." },
      },
      choices = {
        { text = "Do you regret coming to Feralas?", next = "ysag_regret" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ysag_regret = {
      narr = "Sage Palerunner lifts his face toward the canopy, where only a few thin threads of sunlight come through.",
      lines = {
        { id = "yysag_regret_d", text = "I do not regret it, but I grieve it, which is a different thing. Cairne sent us here to watch the elves and the ogres, and to find a home in the green, and we have done so. But under these trees I cannot see An'she rise, and I wonder if the Earth Mother can see me." },
      },
      choices = {
        { text = "Should the tauren leave Feralas, then?", next = "ysag_leave" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ysag_leave = {
      lines = {
        { id = "yysag_leave_d", text = "The young say no, for Camp Mojache is strong and the forest feeds us well. The old say yes, for we are a people of the plains and the trees press on us. I am old, but I am not sure the old are right." },
      },
      choices = {
        { text = "Stay. Cairne sent you here for a reason.", next = "BACK", reply = "Yes, the chieftain sees further than I do. I will trust his eyes.", fx = { align = { order = 1 } } },
        { text = "Go home. Your people belong on the plains.", next = "BACK", reply = "You speak as my heart speaks. But a heart is not a chieftain.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ysag_tauren = {
      lines = {
        { id = "yysag_tauren_d", text = "You will understand the weight of the sky, young one, and how strange it is to live without it. Walk with the Earth Mother, and when you go home to Mulgore, stand in the open grass for an old bull who cannot." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    mulgore = { { id = "tp_ymulgore", text = "Our home on the plains. I will not see it again, I think." } },
    dire_maul = { { id = "tp_ydire_maul", text = "The ogres hold it now. My dreams say there is more beneath it." } },
    background = { { id = "tp_bg", text = "I was born on the open plains, in the wandering years. I did not expect to end my days under trees, but the Earth Mother chooses the path." } },
    _none = { { id = "tp_none", text = "If I ever knew that, it has wandered off with my youth. Ask Korolusk, whose memory is still in its prime." } },
  },
}

-- Orik'ando: a Darkspear troll resting in the camp.
P:NPC {
  key = "orikando", id = TODO_NPC("Orik'ando"), name = "Orik'ando", gender = "male",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "mojache" }, temper = { "easy", "sly" }, values = { "the_hunt", "the_spirits" },
  notices = { "race", "class" },
  impression = {
    first = "Orik'ando is a Darkspear troll who has made himself comfortable among the tauren of Camp Mojache. He laughs easily and watches closely, and he asked more about me than he told about himself.",
    third = "{name} met Orik'ando, a Darkspear troll staying at Camp Mojache.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Hey, my friend! Sit, sit. De tauren be slow, but you be good company." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hey, mon. Sit if you want. Don't expect much talk from me today." },
    { id = "g_default", text = "Hey, {class}, come sit a while. De tauren be fine company, but dey take all day to finish one story." },
    { id = "g_back", when = { metBefore = true }, text = "Ha, you still be breathin'! Dis forest don't always give people back, mon." },
  },
  notice = {
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear, all de way out here! Sit down, sit down, and tell me if de fishing off Sen'jin be as good as I remember." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "You walk like a hunter, quiet on de heel. Dat's good, because everything in Feralas be listenin' for you." },
  },
  start = "hello",
  nodes = {
    x8_fear = {
      lines = {
        { id = "x8_fear_1", text = "De gnolls of de Woodpaw, first, 'cause dey come in packs and dey never stop yappin', and de big Groddoc apes in de hills, 'cause dey throw things. And de ogres, mon, always de ogres, Gordunni in de highlands with dem big clubs." },
        { id = "x8_fear_2", when = { class = "HUNTER" }, text = "De Woodpaw gnolls, mon, in packs, and de apes who throw things, and de Gordunni ogres in de highlands. A hunter like you will want to watch de gnolls most, 'cause dey go for de beast first." },
      },
      choices = {
        { text = "Which is the worst?", next = "x8_fear2" },
        { text = "Throwing apes. Feralas has a sense of humour.", next = "BACK", reply = "Feralas laughs, mon, but it laughs with its teeth." },
        { text = "I'll watch the jungle. Something else, Orik'ando.", next = "BACK" },
      },
    },
    x8_fear2 = {
      lines = {
        { id = "x8_fear2_1", text = "De ogres, mon, every time. A gnoll be quick and an ape be loud, but an ogre be patient, and a patient thing in de jungle be de worst thing you can meet. I seen one wait a whole day by de river for a brave who never came." },
      },
      choices = {
        { text = "Then I'll stay away from the river.", next = "BACK" },
      },
    },
    x8_why = {
      lines = {
        { id = "x8_why_1", text = "'Cause a troll learns more from listenin' dan talkin', mon, and 'cause you be interestin'. So tell me, since you caught me at it: why you come all de way to Feralas?" },
        { id = "x8_why_2", when = { race = "Troll" }, text = "'Cause a Darkspear learns more from listenin', cousin, and you know dat as well as me. So tell me, since you caught me at it: why you come all de way to Feralas?" },
      },
      choices = {
        { text = "To fight the ogres and the Grimtotem.", next = "BACK", reply = "Den you be a busy one, and I wish you luck, mon.", fx = { trait = { brave = 1 } } },
        { text = "To see the jungle, like you did.", next = "BACK", reply = "Ha! Den we be the same kind of troll, even if you not be a troll.", fx = { affinity = 1 } },
        { text = "Why does it matter to you?", next = "x8_why2" },
      },
    },
    x8_why2 = {
      lines = {
        { id = "x8_why2_1", text = "'Cause everybody come here for somethin', mon, and if I know what you want, I know what you gonna do. Dat be how a troll stays alive in a strange camp: know everybody's reasons before dey know yours." },
      },
      choices = {
        { text = "And what are your reasons?", next = "BACK", reply = "Ha! Dat be de trick, mon. You don't get to know mine." },
      },
    },

    hello = {
      lines = {
        { id = "h_default", text = "I be Orik'ando, of de Darkspear. I came down from Durotar to see dis jungle everyone talks about, and I been here longer dan I planned, because it reminds me of a home we don't have no more." },
      },
      again = {
        { id = "h_again", text = "Quick, mon, before de rain starts again and I go back under my leaf." },
        { id = "h_again2", text = "Talk on, mon, I got nowhere to be." },
      },
      choices = {
        { text = "The jungle is worth seeing.", next = "BACK", reply = "It be! Dat's why I stay so long.", fx = { align = { light = 1 } } },
        { text = "This jungle is nothing but bugs and rain.", next = "BACK", reply = "Den go back to Durotar, mon. More dust for you.", fx = { align = { light = -1 } } },
        { text = "What did you do on the Echo Isles?", next = "yori_isles" },
        { text = "Darkspear to Darkspear, mon, why stay here?", next = "yori_troll", when = { race = "Troll" } },
        { text = "The forest reminds you of home?", next = "home" },
        { text = "How do you find living among tauren?", next = "tauren" },
        { text = "You watch people closely.", next = "watch" },
        { text = "What do you do all day in Mojache?", next = "w7_day" },
        { text = "What's out in the jungle that I should fear?", next = "x8_fear" },
        { text = "You ask a lot about me, mon. Why?", next = "x8_why" },
        { text = "Stay sharp, Orik'ando.", next = "END" },
      },
    },
    w7_day = {
      lines = {
        { id = "w7_day_l1", text = "I fish de river in the mornin', mon, and I nap in the afternoon when it rains, and in the evenin' I tell the tauren calves stories about the Echo Isles until they fall asleep. Dey never fall asleep, though, they just ask for more." },
      },
      choices = {
        { text = "What stories do you tell?", next = "w7_day2" },
        { text = "That's a lazy life.", next = "w7_day3" },
        { text = "Let's speak of something else, Orik'ando.", next = "BACK" },
      },
    },
    w7_day2 = {
      lines = {
        { id = "w7_day2_l1", text = "Raptor hunts, mostly, and de time my uncle wrestled a crocolisk in de shallows and lost his loincloth. De calves love dat one, and de elders pretend not to listen, but I see dem smilin'." },
        { id = "w7_day2_l2", when = { race = "Troll" }, text = "De old ones, mon, de raptor hunts and de crocolisk wrestle. You know dem too, I bet. Come tell one tonight; de calves be tired of my voice, and a new Darkspear be a big event here." },
      },
      choices = {
        { text = "I'd like to hear one.", next = "BACK", reply = "Den sit by de fire tonight, mon, and bring an appetite for lies." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w7_day3 = {
      lines = {
        { id = "w7_day3_l1", text = "Lazy? Mon, dis be de best work I ever had. Nobody be tryin' to kill me, and de calves be payin' me in berries." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    home = {
      lines = { { id = "ho_default", text = "Wet and green and loud at night, like de islands we left behind before Thrall brought us over de sea. Durotar be good to de Darkspear, but it be red rock and dust, and a jungle troll misses de rain." } },
      choices = {
        { text = "Will you stay here, then?", next = "stay" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    stay = {
      lines = { { id = "s_default", text = "A while longer, maybe. Vol'jin be needin' every spear near Sen'jin Village, I know dat, but de spirits don't seem in a hurry to send me back." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    tauren = {
      lines = { { id = "t_default", text = "Dey be kind, and dey share de fire, and dey never once laughed at how little I eat next to dem. Witch Doctor Uzer'i been here longer dan me, and he says de same, when he says anything at all." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    watch = {
      lines = { { id = "w_default", text = "Ha! You got good eyes yourself, to catch me at it. A troll who don't watch be a troll who gets eaten, and in dis forest I count ogres, gnolls and elves all wantin' a bite." } },
      choices = { { text = "Then we'll both keep watching. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    yori_isles = {
      lines = {
        { id = "yyori_isles_d", text = "I hunted de raptors and fished de reef with my uncle, before de sea witch came and de murlocs drove us out. Den we went to de Broken Isles, and den Thrall found us, and we been in Durotar since, most of us anyway." },
      },
      choices = {
        { text = "What happened to your uncle?", next = "yori_uncle" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    yori_uncle = {
      narr = "Orik'ando turns a carved bone charm over in his long fingers.",
      lines = {
        { id = "yyori_uncle_d", text = "He stayed on de Echo Isles when Zalazane turned, mon, and Zalazane took him for one of his mindless ones. I don't know if he still be walkin' over there or if de loa took him home. Dat be part of why I came so far away." },
      },
      choices = {
        { text = "Will you go back to help Vol'jin?", next = "yori_voljin" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yori_voljin = {
      lines = {
        { id = "yyori_voljin_d", text = "Vol'jin be wantin' to take de isles back from Zalazane, and he need every spear. But I be afraid I'll see my uncle on de beach with dem empty eyes, and I don't know if I could put a spear in him. So I stay here, and I watch." },
      },
      choices = {
        { text = "Go back. Your uncle deserves to be freed.", next = "BACK", reply = "Ya, you be right, mon. The spirits sayin' the same, and I'll go soon.", fx = { align = { honor = 1 } } },
        { text = "Stay. Nobody should have to face that.", next = "BACK", reply = "Dat be kind of you. I think de spirits will forgive me a while longer.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yori_troll = {
      lines = {
        { id = "yyori_troll_d", text = "De jungle, mon, and de quiet. Sen'jin be loud with de fighting talk, and de Echo Isles be full of Zalazane's madness, and here I can just hunt and sit with de tauren. But you know, I think de spirits be callin' me home soon." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    echo_isles = { { id = "tp_yecho_isles", text = "Home, before Zalazane. I don't go dere no more." } },
    voljin = { { id = "tp_yvoljin", text = "De leader of de Darkspear. He need every spear, and I be hidin' in de jungle." } },
    background = { { id = "tp_bg", text = "Darkspear born, on de islands, before de sea witch and de long boat ride. I been a hunter since I could lift a spear." } },
    _none = { { id = "tp_none", text = "Dat I don't know, mon. Ask de tauren, but bring a blanket, 'cause de answer be long." } },
  },
}

-- Blaise Montgomery: a Forsaken visitor at the camp.
P:NPC {
  key = "blaise_montgomery", id = TODO_NPC("Blaise Montgomery"), name = "Blaise Montgomery", gender = "male",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "mojache" }, temper = { "dry", "cold" }, values = { "the_dark_lady" },
  notices = { "race", "craft" },
  impression = {
    first = "Blaise Montgomery is a Forsaken who stands a little apart at Camp Mojache, where the tauren give him room and he seems to prefer it. He regards the whole green forest as a personal insult.",
    third = "{name} met Blaise Montgomery, a Forsaken staying at Camp Mojache.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, you. A tolerable face among the cattle. What is it you need?" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Yes? If you've come to talk about the forest, don't." },
    { id = "g_default", text = "Yes, {class}? If you have come to tell me how lovely the forest is, a dozen tauren have beaten you to it." },
    { id = "g_back", when = { metBefore = true }, text = "You again. Nothing has died here since we last spoke, apart from my patience." },
  },
  notice = {
    { id = "n_forsaken", cat = "race", when = { race = "Scourge" },
      text = "Another of the Dark Lady's own, in this dripping wilderness. Stand where I can see you; it is restful to look at someone who is not blooming." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Before you ask, I am well, I have eaten, and no, I do not wish to be blessed. Your people are relentlessly kind, and I am learning to endure it." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Blaise Montgomery, late of Lordaeron and later still of the Undercity. I have been sent to the far end of the world to stand among cattle and ferns, and I am told it is important." },
      },
      again = {
        { id = "h_again", text = "Was there more? There usually is." },
        { id = "h_again2", text = "Do go on. Time is the one thing the Dark Lady gave me in abundance, and I am spending it on ferns." },
      },
      choices = {
        { text = "The Dark Lady's orders must be followed.", next = "BACK", reply = "They must. Even to the far end of the world.", fx = { align = { order = 1 } } },
        { text = "The Undercity has no business out here.", next = "BACK", reply = "Perhaps not. But here I am. Go away.", fx = { align = { order = -1 } } },
        { text = "What were you before you died?", next = "ybla_before" },
        { text = "The Dark Lady sends her regards.", next = "ybla_forsaken", when = { race = "Scourge" } },
        { text = "You seem lonely, Blaise.", next = "ybla_tauren" },
        { text = "What brings the Forsaken to Feralas?", next = "why" },
        { text = "The tauren seem to treat you well.", next = "tauren" },
        { text = "You don't care for the forest.", next = "forest" },
        { text = "What do you do to pass the time out here?", next = "w7_pass" },
        { text = "I'll leave you to your ferns.", next = "END" },
      },
    },
    w7_pass = {
      lines = {
        { id = "w7_pass_l1", text = "I keep a ledger of every plant that has tried to grow on me, with dates and species. So far I have seventeen entries, and the tauren find this extremely funny, which is why I no longer show it to them." },
      },
      choices = {
        { text = "Seventeen? Really?", next = "w7_pass2" },
        { text = "That's a strange hobby.", next = "w7_pass3" },
        { text = "Can we turn to something else, Blaise?", next = "BACK" },
      },
    },
    w7_pass2 = {
      lines = {
        { id = "w7_pass2_l1", text = "Seventeen, including one mushroom that sprouted on my shoulder overnight. I scraped it off, of course, but I kept a sketch. One must have records, or one is merely suffering without documentation." },
        { id = "w7_pass2_l2", when = { race = "Scourge" }, text = "Seventeen, and you will understand the indignity better than any living soul here. Our flesh is a garden to this place; keep moving, friend, and scrape often. I recommend a stiff brush." },
      },
      choices = {
        { text = "Documentation is important.", next = "BACK", reply = "At last, someone who understands bureaucracy." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w7_pass3 = {
      lines = {
        { id = "w7_pass3_l1", text = "Strange? I was a notary, remember. Keeping careful records of my own misery is the closest thing I have to joy." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "The Dark Lady likes to know what her allies are doing at the edges of the map, and letters require a clerk. I was chosen, I suspect, because nobody in the Undercity would notice I had gone." } },
      choices = {
        { text = "And what do you write?", next = "letters" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    letters = {
      lines = { { id = "l_default", text = "I write that the ogres are numerous, the elves are entrenched on their island, and the tauren remain determined to feed me. I leave out the weather, because nobody at home would believe so much rain." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    tauren = {
      lines = { { id = "t_default", text = "Better than I deserve, which I find difficult to forgive. I was a living man once and I recall being far less gracious to strangers than they are to a walking corpse, so perhaps the lesson is meant for me." } },
      choices = { { text = "Perhaps it is. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    forest = {
      lines = { { id = "f_default", text = "Everything here grows, without pause and without shame, and it grows on anything that stands still. I have picked moss off my own sleeve twice this week, and I assure you the forest was not invited." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    ybla_before = {
      lines = {
        { id = "yybla_before_d", text = "A notary in Andorhal, if you can believe it, drafting contracts for grain merchants and wills for the dying. When the plague came through the granaries I drafted my own, and then I died before I could sign it, which was characteristically inefficient of me." },
      },
      choices = {
        { text = "Do you miss that life?", next = "ybla_miss" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ybla_miss = {
      narr = "Blaise turns his hat brim in thin grey fingers, studying it rather than you.",
      lines = {
        { id = "yybla_miss_d", text = "I miss the predictability of it. A man knew what he would eat, whom he would marry, and where he would be buried, and now I know none of those things, least of all the last. I had a wife, though I prefer not to discuss her." },
      },
      choices = {
        { text = "What happened to your wife?", next = "ybla_wife" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ybla_wife = {
      lines = {
        { id = "yybla_wife_d", text = "She lived, as it happens, and fled south to Stormwind with the refugees. I have a letter from her that a Horde courier found on a dead Alliance soldier, addressed to the man I was. I have not opened it, and I do not think I shall." },
      },
      choices = {
        { text = "Open it. You deserve to know what she said.", next = "BACK", reply = "Do I? Perhaps. I shall consider it, when I am feeling morbid.", fx = { align = { light = 1 } } },
        { text = "Burn it. That man is gone.", next = "BACK", reply = "A Forsaken answer, and the sensible one. I shall think about it.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ybla_forsaken = {
      lines = {
        { id = "yybla_forsaken_d", text = "How gracious of her to remember a clerk in the jungle. Tell her the ogres are many, the tauren are kind, and I am rotting at the usual rate. She will know what to do with that." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ybla_tauren = {
      lines = {
        { id = "yybla_tauren_v0", when = { race = "Tauren" }, text = "Your people are unbearably kind, as I've said. Your chieftain here insists I join him for meals, though I eat nothing, and I sit there out of politeness while the whole camp looks at me with sympathy." },
        { id = "yybla_tauren_d", text = "The tauren insist on blessing me, feeding me and asking after my health, and I have run out of ways to decline. I suspect they think I am lonely, and I am beginning to suspect they are right." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    andorhal = { { id = "tp_yandorhal", text = "I drew up contracts there, once. Now it is a ruin full of skeletons, which suits it." } },
    camp_mojache = { { id = "tp_ycamp_mojache", text = "A tauren camp of great kindness and greater dampness. I am the only dry thing in it." } },
    background = { { id = "tp_bg", text = "I had a life in Lordaeron, and then I had a grave, and now I have a posting. None of the three was my idea." } },
    _none = { { id = "tp_none", text = "I have not the faintest notion. Ask someone with a pulse and an interest." } },
  },
}

-- Griniblix the Spectator: watching the arena at the Maul, Dire Maul.
P:NPC {
  key = "griniblix", id = TODO_NPC("Griniblix the Spectator"), name = "Griniblix the Spectator", gender = "male",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = {}, temper = { "loud", "eager" }, values = { "profit", "spectacle" },
  notices = { "class", "level" },
  impression = {
    first = "Griniblix the Spectator is a goblin in a black tunic who has found himself a seat above the fighting pit in Dire Maul and has no plans to give it up. He sized me up like a bookmaker, and I think he was working out my odds.",
    third = "{name} met Griniblix the Spectator, a goblin who watches the fights in the Dire Maul arena.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Hey, my favourite! Best seat in the Maul's yours, pal, free of charge. Don't tell nobody." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hey, it's you. Seat's taken. All of 'em. Try standin'." },
    { id = "g_default", text = "Hey, hey, fresh blood! You here to fight or to watch, pal, because one of those I can make money on." },
    { id = "g_back", when = { metBefore = true }, text = "Look who walked back in on their own two legs! That's better than even odds in this pit, friend." },
  },
  notice = {
    { id = "n_fighter", cat = "class", when = { class = { "WARRIOR", "ROGUE" } },
      text = "Now you, you've got a pit fighter's shoulders, and I say that as a professional. Stand in the sand a minute and let the crowd get a look at you, by which I mean me." },
    { id = "n_green", cat = "level", when = { maxLevel = 44 },
      text = "Whoa, whoa, kid, no offense, but the things in that pit would use you for a toothpick. Stay up here by me, where the liability's lower." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Griniblix, pal, and they call me the Spectator because watchin' is the only job here with no overhead. Best seat in the Maul, free blood sport every day, and the ogres never think to charge admission." },
      },
      again = {
        { id = "h_again", text = "Talk fast, I don't want to miss a bout." },
        { id = "h_again2", text = "Yeah, yeah, I'm listening with one ear." },
      },
      choices = {
        { text = "A fair fight's the best show in the world.", next = "BACK", reply = "Ha! Pal, you get it. Fair fights draw the biggest crowds.", fx = { align = { honor = 1 } } },
        { text = "Fair fights are boring. I want to see blood.", next = "BACK", reply = "Hey, so do the ogres. Watch yourself.", fx = { align = { honor = -1 } } },
        { text = "What's the most money you've lost here?", next = "ygri_lost" },
        { text = "You're a goblin too. Steamwheedle or Venture?", next = "ygri_goblin", when = { race = "Goblin" } },
        { text = "Who fights in this pit?", next = "fighters" },
        { text = "How does a goblin end up in Dire Maul?", next = "how" },
        { text = "You're taking bets, aren't you.", next = "bets" },
        { text = "What do you eat down here?", next = "w7_eat" },
        { text = "Enjoy the show.", next = "END" },
      },
    },
    w7_eat = {
      lines = {
        { id = "w7_eat_l1", text = "Whatever the ogres drop, pal, and they drop a lot. Ogres eat like they fight, messy and with a lot of yellin', and a small fella with a sack can live like a trade prince off the scraps under the stands." },
      },
      choices = {
        { text = "That's disgusting.", next = "w7_eat2" },
        { text = "Smart business.", next = "w7_eat3" },
        { text = "I have another question for you, Griniblix.", next = "BACK" },
      },
    },
    w7_eat2 = {
      lines = {
        { id = "w7_eat2_l1", text = "Disgusting? Friend, I've eaten in Booty Bay. This is fine dining by comparison, and nobody here tries to charge me for it. You gotta look at the margins." },
        { id = "w7_eat2_l2", when = { race = "Dwarf" }, text = "Disgusting? Pal, you people eat cave mushrooms and stout for breakfast, don't lecture me. A roast leg of somethin' dropped from an ogre's plate is cleaner than half the taverns in Ironforge, and I'd know." },
      },
      choices = {
        { text = "If you say so.", next = "BACK", reply = "I do say so. Want a bite? First one's free." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w7_eat3 = {
      lines = {
        { id = "w7_eat3_l1", text = "Now you're thinkin' like a goblin, pal! Overhead is nothing, revenue is fun, and the show comes with lunch." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    fighters = {
      lines = { { id = "f_default", text = "Three big names, and you never know which one's gonna stomp out. There's Mushgog, who's half swamp, and The Razza, who's all teeth, and Skarr the Unbreakable, who's exactly what it says on the bill." } },
      choices = {
        { text = "Which one would you back?", next = "back" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    back = {
      lines = { { id = "b_default", text = "Skarr, every time, because a name like \"the Unbreakable\" don't stick to a fella who breaks. Now if somebody like you walked in and broke him, well, that'd be a show worth the trip, and I'd tell everybody I saw it first." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    how = {
      lines = { { id = "h2_default", text = "Followed the noise, friend, same as any businessman. I heard there was an ogre city with a fighting pit and no promoter, and I figured a gap in the market that size don't stay open long." } },
      choices = {
        { text = "And the ogres let you stay?", next = "ogres" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ogres = {
      lines = { { id = "o_default", text = "Ogres love a guy who cheers, pal, it's the simplest contract I ever worked under. I yell loud, I yell for whoever's winnin', and nobody's stepped on me yet, which I count as a profit." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    bets = {
      lines = { { id = "be_default", text = "Me? With who, the bats? I'd love to, sweetheart, but there's nobody down here with a purse and a pulse both, so for now I'm just keepin' the book in my head for the day the crowds show up." } },
      choices = { { text = "I'll believe that when I see it. Something else.", next = "BACK" } },
    },
    ygri_lost = {
      lines = {
        { id = "yygri_lost_d", text = "Lost? Pal, I don't lose, I invest in learning experiences. But fine, fine, there was this one bout, a gnoll the size of a wheelbarrow against Mushgog, and I had my whole stake on the gnoll because he had this look in his eye, you know the look." },
      },
      choices = {
        { text = "What happened to the gnoll?", next = "ygri_gnoll" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ygri_gnoll = {
      narr = "Griniblix pulls a much-folded betting slip out of his tunic and smooths it out on his knee, very gently.",
      lines = {
        { id = "yygri_gnoll_d", text = "Mushgog sat on him, friend, just sat on him, and that was the end of the gnoll and the end of my stake. I kept the slip to remind me that a look in the eye ain't collateral, and it cost me forty gold to learn it." },
      },
      choices = {
        { text = "Do you ever feel bad for the fighters?", next = "ygri_bad" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ygri_bad = {
      lines = {
        { id = "yygri_bad_d", text = "Feel bad? Listen, listen, I'm in the entertainment business, not the charity business. But I'll tell ya, between you and me, some of those brutes down there didn't ask to be there, and the ogres don't exactly hand out contracts. It keeps me up some nights, it does." },
      },
      choices = {
        { text = "Then stop cheering. Don't profit from slaves.", next = "BACK", reply = "Whoa, slaves is a strong word, pal. But yeah, okay, you got a point. I'll think about it.", fx = { align = { light = 1 } } },
        { text = "It's a fight pit. That's how it works.", next = "BACK", reply = "Every night I tell myself that, friend, right before I don't sleep.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ygri_goblin = {
      lines = {
        { id = "yygri_goblin_d", text = "Steamwheedle, pal, born and bred, same as my mother and her mother. Venture types are all scowls and lumber contracts, and they'd never sit in an ogre pit for the love of the show. I'm a man of culture, friend." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    dire_maul = { { id = "tp_ydire_maul", text = "Big ogre city, big fighting pit, big opportunities for a guy with a seat." } },
    steamwheedle_cartel = { { id = "tp_ysteamwheedle_cartel", text = "Best trading company in the world, pal, and I'd say so even if they weren't payin' me." } },
    background = { { id = "tp_bg", text = "I've watched fights in Booty Bay and Gadgetzan, pal, and neither one's got a pit like this. No ropes, no rules and no refunds." } },
    _none = { { id = "tp_none", text = "No idea, friend, and it ain't on today's card. Ask me about the fights." } },
  },
}
