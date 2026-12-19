-- Nighthaven folk an earlier pass missed: Celes Earthborne, Dargon at the inn, and the two Riverbends, Moren
-- and Mylentha, tauren of the Cenarion Circle in the south of the village. Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.moonglade")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Celes Earthborne: night elf, Nighthaven.
P:NPC {
  key = "celes_earthborne", id = TODO_NPC("Celes Earthborne"), name = "Celes Earthborne", gender = "female",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "nighthaven" }, temper = { "calm", "gentle" }, values = { "nature", "patient" },
  notices = { "class" },
  impression = {
    first = "Celes Earthborne is a night elf of the Cenarion Circle in Nighthaven who speaks as though every sentence had been turned over twice before she let it out. She seems to spend her days listening to the ground.",
    third = "{name} met Celes Earthborne, a quiet druid of the Cenarion Circle in Nighthaven.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ishnu-alah, friend. The glade is glad of you, and so am I. Sit a while if your road allows it." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You may walk here, as any guest of the Circle may. I only ask that you walk more gently than you have before." },
    { id = "g_default", text = "Ishnu-alah, {class}. Walk softly in Nighthaven, for you are a guest of the Circle here, whoever you may be elsewhere." },
    { id = "g_back", when = { metBefore = true }, text = "The glade has drawn you back. It does that, to those who have need of quiet." },
  },
  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID", race = "Tauren" },
      text = "A druid of the Bluff. Your people came late to the Dream and have taken to it with a whole heart, and there are elders of mine who might learn from that." },
    { id = "n_druid2", cat = "class", when = { class = "DRUID", race = "NightElf" },
      text = "Welcome, {g:brother|sister}. You will have come for your trials or for peace, and Moonglade is generous with both." },
  },
  start = "hello",
  nodes = {
    d_soil = {
      big = true,
      lines = {
        { id = "dr_ce_default", text = "Slowness, {class}, which no trainer can teach because no student will sit still for it. A trainer gives you the bear and the cat and the swift shape, and the soil asks what you mean to do with all that speed, and waits a hundred years for the answer." },
        { id = "dr_ce_tauren", when = { race = "Tauren" }, text = "Slowness, which your people knew before mine troubled to teach you anything. You walked the plains a thousand generations, child of the Bluff, and I suspect the soil has less to teach you than it has to teach my own impatient young." },
      },
      choices = {
        { text = "Then I'll learn to wait, as the seeds do.", next = "BACK", reply = "It will be the hardest shape you ever learn, and the one nobody will praise you for. I think you will wear it well.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The world can't wait a hundred years for anything.", next = "BACK", reply = "No, and that is the world's sorrow, not the soil's. Go quickly, then, but come back and sit with me when you are tired of it.", fx = { align = { order = -1 } } },
        { text = "Let us speak of something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Celes Earthborne, of the Cenarion Circle. My study is the soil of this glade and what sleeps in it, which is slow work, and I am told I have grown slow in the doing of it." } },
      again = {
        { id = "h_again", text = "The earth and its keepers have more to tell, if you would hear it." },
        { id = "h_again2", text = "I will listen as I listen to the ground." },
      },
      choices = {
        { text = "What sleeps in the soil?", next = "soil" },
        { text = "The glade feels very peaceful. How is it kept so?", next = "peace" },
        { text = "Horde and Alliance both walk here.", next = "both" },
        { text = "What can the soil teach a druid that a trainer can't?", next = "d_soil", when = { class = "DRUID" } },
        { text = "How long have you served the Circle?", next = "ylong" },
        { text = "Does anything trouble the glade?", next = "ytrouble" },
        { text = "Tell me of Keeper Remulos.", next = "remulos" },
        { text = "What do you plant here, in Nighthaven?", next = "plant" },
        { text = "What is the oldest seed you have found?", next = "w_seed" },
        { text = "Elune be with you.", next = "END" },
      },
    },
    soil = {
      lines = { { id = "s_default", text = "Seeds that fell before I was born, and I am older than any kingdom of men. Some wait a thousand years for the right rain, and I have learned from them that waiting is not the same as doing nothing." } },
      choices = {
        { text = "Do you hear the land beyond the glade?", next = "beyond" },
        { text = "Let us speak of something else.", next = "BACK" },
      },
    },
    beyond = {
      lines = { { id = "b_default", text = "Faintly, as one hears a neighbour through a wall. Felwood to the south cries out without ceasing, and it is the reason the Keeper lets none of us forget that this peace is lent to us and not owned." } },
      choices = { { text = "Let us speak of something else.", next = "BACK" } },
    },
    peace = {
      lines = { { id = "p_default", text = "Keeper Remulos wills it so, and the wardens enforce his will without exception. The glade was a sanctuary of the druids long before your wars, and it will be one after them." } },
      choices = { { text = "Let us speak of something else.", next = "BACK" } },
    },
    both = {
      lines = { { id = "bo_default", text = "Both, and they glare at one another across the lake and then go quietly about their business. I have come to think the Riverbends, who live among us, do more for peace by baking bread for an elf than all the envoys in Darnassus." } },
      choices = { { text = "Let us speak of something else.", next = "BACK" } },
    },
    ylong = {
      narr = "She presses her palm flat to the earth beside her, as though asking it.",
      lines = {
        { id = "ylo_default", text = "Since the druids woke from the long sleep after the War of the Satyr, and the Keeper set some of us to tend the glade while the others walked the Dream. I chose the soil because it does not dream back. That was a young elf's reasoning, and I have kept to it." },
        { id = "ylo_nelf", when = { race = "NightElf" }, text = "Since after the War of the Satyr, {g:brother|sister}, when Malfurion set some of us to tend the waking world. You will know the tales from your own elders. I chose the soil, because it does not dream back." },
      },
      choices = { { text = "A long watch. Something else.", next = "BACK" } },
    },
    ytrouble = {
      lines = { { id = "ytr_default", text = "Felwood's corruption seeps north along the old roots, a finger's breadth each year. Some of the Circle would burn a firebreak through the southern woods. Others say we must heal what is sick, however long it takes. What would you choose?" } },
      choices = {
        { text = "Burn the break. Protect what still lives.", next = "BACK", reply = "Swift and sure. It may come to that, I fear.", fx = { align = { light = -1 } } },
        { text = "Heal it, however long it takes.", next = "BACK", reply = "Then we are of a mind, and the soil will thank you.", fx = { align = { light = 1 } } },
      },
    },
    remulos = {
      lines = { { id = "rm_default", text = "He is the son of Cenarius, {class}, and the guardian of this glade, and he has been both for longer than most of the Circle can remember. He seldom raises his voice. When he does, the whole glade goes still, and I have heard it only twice." } },
      choices = {
        { text = "What made him raise it?", next = "remulos2" },
        { text = "A son of Cenarius. That's no small thing to stand beside.", next = "BACK", reply = "No small thing, and he bears it lightly most days. Some days I see the weight of it." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    remulos2 = {
      lines = { { id = "rm2_default", text = "Once for a druid who wished to bring a weapon into the glade, and once for news from the Dream that he would not share with us. He bore the second alone, and still does, I think. Rabine Saturna may know more, but he will not say either." } },
      choices = { { text = "Then I won't press. Something else.", next = "BACK" } },
    },
    plant = {
      lines = { { id = "pl_default", text = "Only what the glade wishes to grow, which is mostly moss and silence. I tend the barrow dens' slopes, so that the roots hold the soil above the druids who sleep there, and I plant a little moonbloom by the lake each spring, because the Riverbends asked me to." } },
      choices = {
        { text = "Druids sleep in the barrows?", next = "plant2" },
        { text = "Tauren asked a kaldorei for flowers?", next = "plant2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    plant2 = {
      lines = { { id = "pl2_default", text = "Druids sleep in the Stormrage Barrow Dens, walking the Dream while their bodies rest, and the soil must be kept sound above them. As for the Riverbends, Moren says the flowers remind him of Mulgore in spring. I am glad to grow them, though I have never seen Mulgore." } },
      choices = {
        { text = "I'm a druid. I'll tread softly over the barrows.", next = "BACK", reply = "You understand already what most visitors never do. Elune keep you.", when = { class = "DRUID" } },
        { text = "I'd like to talk about something else, Celes.", next = "BACK" },
      },
    },
    w_seed = {
      lines = {
        { id = "w_seed_default", text = "A seed of the old forest, {class}, from before the Well broke, lying a span below the moss at the edge of the lake. It is still alive. I can feel it, faintly, the way one feels a sleeper breathe in the next room. I have not dared to wake it." },
      },
      choices = {
        { text = "Why not wake it?", next = "w_seed2" },
        { text = "Alive after ten thousand years?", next = "w_seed2" },
      },
    },
    w_seed2 = {
      lines = {
        { id = "w_seed2_default", text = "Four hundred years I have been patient with it, and I can be patient a while longer. It remembers a world that is gone, and I do not know what it would grow into here. The Keeper says it will wake when it is ready, and not before." },
        { id = "w_seed2_w1", when = { class = "DRUID" }, text = "You may feel it yourself, if you sit by the lake at dawn and do not try. Most young druids try too hard, and the seed goes quiet when they do." },
      },
      choices = {
        { text = "Let it wake in its own time.", next = "BACK", fx = { align = { order = 1 } }, reply = "So I tell myself each morning, and each morning I believe it a little more." },
        { text = "Some things should be woken.", next = "BACK", fx = { align = { order = -1 } }, reply = "Perhaps. You are young, and the young are allowed that opinion." },
        { text = "I have another question for you, Celes.", next = "BACK" },
      },
    },
  },
  topics = {
    felwood = { { id = "yt_felwood", text = "Felwood cries without ceasing, to the south. I hear it through the roots on still nights." } },
    remulos = { { id = "yt_remulos", text = "Keeper Remulos is the son of Cenarius. He speaks to the glade as I speak to the soil, and it listens better." } },
    background = { { id = "tp_bg", text = "I have served the Circle in this glade for many turnings of the seasons. I do not count them any longer." } },
    _none = { { id = "tp_none", text = "The earth has not spoken to me of that. Perhaps Rabine Saturna can help you." } },
  },
}

-- Moren Riverbend: tauren, southern Nighthaven.
P:NPC {
  key = "moren_riverbend", id = TODO_NPC("Moren Riverbend"), name = "Moren Riverbend", gender = "male",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "nighthaven" }, temper = { "calm", "warm" }, values = { "nature", "wise" },
  notices = { "race" },
  impression = {
    first = "Moren Riverbend is a tauren of the Cenarion Circle who lives at the southern end of Nighthaven with his kinswoman Mylentha. He speaks slowly and looks at the lake a great deal, and nothing about either seems idle.",
    third = "{name} met Moren Riverbend, a tauren druid of the Cenarion Circle living in Nighthaven.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, it warms me to see you. Come, the fire is high tonight, and there's room beside it for a friend." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "The fire is open to all who come in peace, {class}. I hope that is how you come today." },
    { id = "g_default", text = "The Earth Mother's peace upon you, {class}. You are welcome at the Riverbend fire, as all are who come to Moonglade in good faith." },
    { id = "g_back", when = { metBefore = true }, text = "The winds have carried you back to us. Sit, and tell me where they took you." },
  },
  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "It gladdens me to see one of our people in the glade. Tell me whether Hamuul Runetotem is well, for he set my feet on this path, and I have not seen the Bluff in many seasons." },
    { id = "n_nelf", cat = "race", when = { race = "NightElf" },
      text = "Your people opened this glade to mine when they might have kept it closed. I do not forget it, whatever passes between our kind in Ashenvale." },
  },
  start = "hello",
  nodes = {
    mv_bear = {
      lines = {
        { id = "mvb_default", narr = "He laughs, a low rumble, and rubs the base of one horn.", text = "Frightening, and very loud, for I roared before I meant to and woke half of Nighthaven. A tauren is already large, you understand, and as a bear I was larger still, and I knocked Mylentha's cook-pot into the lake. The elves were very kind about it, which somehow made it worse." },
      },
      choices = {
        { text = "Did you get the cook-pot back?", next = "mv_be_pot" },
        { text = "What does the bear feel like, inside?", next = "mv_be_inside" },
        { text = "A druid must keep the beast on a tight rein.", next = "mv_be_rein", fx = { align = { order = 1 } } },
        { text = "Sometimes the beast should be let to run free.", next = "mv_be_free", fx = { align = { order = -1 } } },
        { text = "Let us speak of other things, Moren.", next = "BACK" },
      },
    },
    mv_be_pot = {
      lines = { { id = "mvbp_default", text = "I did, in the end, though I had to swim for it, and a bear swims better than a tauren but not by very much. Mylentha has never let me forget it, and she still cooks in that same pot so that I remember it every evening." } },
      choices = {
        { text = "She sounds like a wise kinswoman.", next = "BACK", reply = "She is wise, and she knows it, which is the difficult part.", fx = { affinity = 1 } },
        { text = "Tell me something else.", next = "BACK" },
      },
    },
    mv_be_inside = {
      lines = { { id = "mvbi_default", text = "Like a great hunger, with a great calm underneath it. The bear does not worry about tomorrow, or about what the elders think of his paws on their moss. I come back from it rested, as though I had slept a whole winter in an hour." } },
      choices = {
        { text = "That sounds like a kind of peace.", next = "BACK", reply = "It is. The Earth Mother gives her gifts in strange shapes.", fx = { affinity = 1 } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    mv_be_rein = {
      lines = { { id = "mvbr_default", text = "The elders say so, and they are right that the bear does not know when to stop. Hamuul taught me the same at Thunder Bluff, in a gentler voice. I hold the rein, but I try not to pull it so tight that the bear forgets it is me." } },
      choices = {
        { text = "A careful balance.", next = "BACK", reply = "All of druidry is a balance, and I am still learning to stand on it." },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    mv_be_free = {
      lines = { { id = "mvbf_default", text = "Ha! The plains are in you! I let him run sometimes, on the far side of the lake where no one is watching. But I always come home before moonset, because a bear who forgets his way home is only a bear." } },
      choices = {
        { text = "Then I hope he always finds it.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let us talk of something else.", next = "BACK" },
      },
    },
    d_kin = {
      big = true,
      lines = {
        { id = "dr_mr_default", text = "You know the glade a little, and you will know it better each time you come home. I came north to learn from those who kept the old ways longest, and I have found that they learn from us as well, though some of them would rather not say so aloud." },
        { id = "dr_mr_tauren", when = { race = "Tauren" }, text = "Then we are kin twice over, by the Bluff and by the Circle. Hamuul sends his students up the long road knowing some of the elves will look at them sideways, and he sends them anyway, because the Earth Mother's children must learn to share the grass." },
        { id = "dr_mr_elf", when = { race = "NightElf" }, text = "Then you are one of those who kept the old ways, and I am one of those who came late to them. Some of your elders still look at my people sideways on the benches, and I have never once held it against them, for ten thousand years is a long time to be alone." },
      },
      choices = {
        { text = "The Circle is stronger with tauren in it. I'm sure of it.", next = "BACK", reply = "Earth Mother willing, it is, and I try each day to make it true. The Keeper believed it first, and I would not like to prove him wrong.", fx = { affinity = 1, align = { order = -1 }, opinion = { druids = "balance" } } },
        { text = "Each people learns best among its own kind.", next = "BACK", reply = "Perhaps, as calves learn best from their own herd. But a herd that never meets another forgets there is more than one way to cross a river.", fx = { align = { order = 1 }, opinion = { druids = "wary" } } },
        { text = "Let us speak of something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Moren Riverbend. I came north from Mulgore to learn the old ways of the druids from those who have kept them longest, and I have stayed because there is more to learn here than one life will hold." } },
      again = {
        { id = "h_again", text = "More of the river and the glade?" },
        { id = "h_again2", text = "There is no hurry beside this lake." },
      },
      choices = {
        { text = "What have the night elves taught you?", next = "taught" },
        { text = "What was it like, the first time you took bear form?", next = "mv_bear" },
        { text = "Do you miss Mulgore?", next = "mulgore" },
        { text = "Mylentha is your kin?", next = "mylentha" },
        { text = "I walk the druid's path too, Moren.", next = "d_kin", when = { class = "DRUID" } },
        { text = "How do the night elves treat a tauren in Nighthaven?", next = "kaldorei" },
        { text = "You talk to the lake, Mylentha says.", next = "lake" },
        { text = "What did you do in Mulgore, before the Circle?", next = "w_before" },
        { text = "Walk with the Earth Mother.", next = "END" },
      },
    },
    taught = {
      lines = { { id = "t_default", text = "Patience, first, and after that how little I knew. They have walked the Emerald Dream for ten thousand years, and my people are as calves beside them, though I think a calf sometimes sees what the old bull has stopped looking at." } },
      choices = {
        { text = "What does the calf see?", next = "calf" },
        { text = "Tell me something else.", next = "BACK" },
      },
    },
    calf = {
      lines = { { id = "c_default", text = "The calf sees that the land is to be lived upon as well as guarded. The elves tend the wild as one tends a shrine, whereas a tauren hunts in it, gives thanks, and buries his dead in it, and I believe the Earth Mother is honoured by both." } },
      choices = { { text = "Tell me something else.", next = "BACK" } },
    },
    mulgore = {
      lines = { { id = "m_default", text = "Every dawn, when An'she rises and there is no golden grass for the light to fall on. But the same sun and the same moon watch over both places, and I take comfort in that when the snow lies on the hills around us." } },
      choices = { { text = "Tell me something else.", next = "BACK" } },
    },
    mylentha = {
      lines = { { id = "my_default", text = "She is of my family and came north with me, and she is the reason our lodge is ever in order. She will tell you that I talk to the lake when I should be gathering firewood, and she is right." } },
      choices = { { text = "Tell me something else.", next = "BACK" } },
    },
    kaldorei = {
      lines = { { id = "kl_default", text = "With courtesy, which is not the same as warmth, though in some it has become warmth with time. The elders of the Circle remember when no tauren had walked this glade at all, and they watch my hooves on their moss very carefully." } },
      choices = {
        { text = "Does that trouble you?", next = "kaldorei2" },
        { text = "Courtesy is a beginning.", next = "BACK", reply = "A beginning, and it grew into friendship. Celes came to our fire one evening with moonbloom seeds." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    kaldorei2 = {
      lines = { { id = "kl2_default", text = "It did, the first winter. Then Celes Earthborne came to our fire one evening with a basket of moonbloom seeds and asked whether tauren had flowers like them in Mulgore. We sat until the moon set. Since then, the moss has not seemed to mind my hooves." } },
      choices = { { text = "That's a good beginning. Something else.", next = "BACK" } },
    },
    lake = {
      lines = { { id = "lk_default", text = "She does say that, and it is true. Lake Elune'ara is the stillest water I have ever known, and when I speak to it, my own voice comes back softer. At home I would speak to the wind on the plains, but here there is no wind, only the lake and the moon in it." } },
      choices = {
        { text = "What do you tell it?", next = "lake2" },
        { text = "A lake that listens. I'd like that.", next = "BACK", reply = "Then come to the shore at dusk and tell it something. It keeps every word." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    lake2 = {
      lines = { { id = "lk2_default", text = "The names of those I left in Mulgore, so that I do not forget them, and the news of the glade, so that the lake knows a tauren cares for it too. Some of the kaldorei think it foolish. Keeper Remulos stood behind me once while I did it, and said nothing, and then he smiled." } },
      choices = {
        { text = "I'm tauren too. I'll say my own names to the lake.", next = "lake3", when = { race = "Tauren" } },
        { text = "Let me take this another way, Moren.", next = "BACK" },
      },
    },
    lake3 = {
      lines = { { id = "lk3_default", text = "Then go gently down to the shore at moonrise, and say them slowly, as you would to an elder. The lake will keep them for you while you walk, and you will find that you carry less. May An'she and Mu'sha both watch over you." } },
      choices = { { text = "Thank you, Moren. Something else.", next = "BACK" } },
    },
    w_before = {
      lines = {
        { id = "w_before_default", text = "I herded kodo for the Bloodhoof, young one, on the plains below the bluff. A kodo teaches slowness better than any elf, and I thought I was patient until I came here and met a night elf who had been watching the same tree for a century." },
      },
      choices = {
        { text = "What was that tree?", next = "w_before2" },
        { text = "A kodo herder among druids.", next = "BACK", reply = "A kodo herder among druids, and still learning. The trees here are slower than any kodo." },
      },
    },
    w_before2 = {
      lines = {
        { id = "w_before2_default", text = "A small oak by the lake, which had not grown a single leaf in that time. Celes said it was thinking. I laughed, and she looked at me so gently that I stopped laughing. The next spring, it put out one leaf, and Celes and I sat beside it all day." },
        { id = "w_before2_w1", when = { race = "Tauren" }, text = "You will have herded or hunted the plains yourself, maybe. Then you will understand why that one leaf felt like a whole season of rain." },
      },
      choices = {
        { text = "One leaf, after a century.", next = "BACK", fx = { trait = { patient = 1 } } },
        { text = "I'd like to talk about something else, Moren.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "A druid of Mulgore who came to learn from the Circle's elders. I am still learning." } },
    _none = { { id = "tp_none", text = "The winds have not spoken of it to me. Ask among the elders of the Circle." } },
  },
}

-- Mylentha Riverbend: tauren, Nighthaven.
P:NPC {
  key = "mylentha_riverbend", id = TODO_NPC("Mylentha Riverbend"), name = "Mylentha Riverbend", gender = "female",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "nighthaven" }, temper = { "warm", "steady" }, values = { "kind", "practical" },
  notices = { "weary" },
  impression = {
    first = "Mylentha Riverbend keeps the Riverbend lodge in Nighthaven and sees that her kinsman Moren remembers to eat. She has a tauren's calm and a housekeeper's eye, and she had noticed the state of my boots before I had said a word.",
    third = "{name} met Mylentha Riverbend, a tauren of the Cenarion Circle who keeps a lodge in Nighthaven.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Welcome back, friend. I hoped the wind would bring you this way again. Sit, and rest your feet." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You may rest here, as anyone may. I'll not pretend I've forgotten how you carried yourself last time." },
    { id = "g_default", text = "Come and rest, {class}. You have the dust of a long road on you, and Moonglade is a good place to shake it off." },
    { id = "g_back", when = { metBefore = true }, text = "The road has brought you again, and your boots are no better. Sit, and let your feet remember what stillness is." },
  },
  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "One of our own! You must take a little of our flatbread before you go, for you will not have tasted the like since the Bluff." },
    { id = "n_weary", cat = "weary", when = { durability = { max = 0.3 } },
      text = "Your gear is worn nearly through, and I would guess that you are too. The inn is quiet here, and nothing in this glade will wake you before the sun does." },
  },
  start = "hello",
  nodes = {
    x8_sup = {
      lines = {
        { id = "x8_sup_1", text = "With great difficulty and a good deal of asking. The kaldorei share the fruit of the glade, the furbolgs trade a little through the tunnels, and Bessany carries a sack of cornmeal on her saddle from Thunder Bluff every so often, though she grumbles about the weight." },
      },
      choices = {
        { text = "What is the hardest thing to come by?", next = "x8_sup2" },
        { text = "Bessany sounds like a good friend to the lodge.", next = "BACK", reply = "She is. Without her we would have no salt at all, and very little honey." },
        { text = "I'll leave you to your stores. Something else.", next = "BACK" },
      },
    },
    x8_sup2 = {
      lines = {
        { id = "x8_sup2_1", text = "Salt, of all things, and good honey, because the kaldorei do not keep bees the way my mother did. In the worst winters I have made bread with ash and patience instead of salt, and Moren ate it without noticing, which tells you everything about Moren." },
      },
      choices = {
        { text = "Moren would eat the table if you seasoned it.", next = "BACK", reply = "He very nearly has. Thank you for understanding my troubles, traveller." },
      },
    },
    x8_feed = {
      lines = {
        { id = "x8_feed_1", text = "I would, and I will not pretend otherwise, because nobody comes through Nighthaven looking rested. Tell me truly, traveller, when did you last eat a meal that someone made for you?" },
        { id = "x8_feed_2", when = { race = "Tauren" }, text = "I would, and you of all people should let me, for a tauren far from the plains always forgets to eat properly. Tell me truly, when did you last eat a meal that someone made for you?" },
      },
      choices = {
        { text = "Too long ago. I'll gladly take a bowl.", next = "BACK", reply = "Then sit, and let it warm you. A guest who accepts a meal honours the house.", fx = { affinity = 1 } },
        { text = "I live on trail rations and I'm fine.", next = "x8_feed2" },
      },
    },
    x8_feed2 = {
      lines = {
        { id = "x8_feed2_1", text = "Trail rations are what a body eats to stay alive, not what it eats to remember it is a body. You need not stay long, but take this flatbread for the road at least, and think of the plains when you eat it." },
      },
      choices = {
        { text = "Thank you, Mylentha. I'll think of them.", next = "BACK", reply = "Good. Now, was there anything else before you go hungry again?", fx = { trait = { kind = 1 } } },
        { text = "You're very persistent.", next = "BACK", reply = "My mother was worse. Ask Moren someday about the winter she fed him nine times in a day." },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "I am Mylentha Riverbend. My kinsman Moren came to study with the Circle, and I came to see that he did not starve while he did it, and somewhere along the way the glade became my home as well." } },
      again = {
        { id = "h_again", text = "Have you more to ask a druid's daughter?" },
        { id = "h_again2", text = "Nighthaven is quiet, and I have time to listen." },
      },
      choices = {
        { text = "How do the night elves treat you?", next = "elves" },
        { text = "What is it like to live in Nighthaven?", next = "live" },
        { text = "Moren says you keep him in order.", next = "moren" },
        { text = "Do you miss Mulgore?", next = "ymiss" },
        { text = "Do Horde and Alliance ever quarrel here?", next = "yquarrel" },
        { text = "I'm of the Earth Mother's children too.", next = "ycousin", when = { race = "Tauren" } },
        { text = "What do you cook for the lodge?", next = "w_cook" },
        { text = "How do you keep a lodge supplied this far north?", next = "x8_sup" },
        { text = "You keep looking at me as though you'd like to feed me.", next = "x8_feed" },
        { text = "May the eternal sun shine on you.", next = "END" },
      },
    },
    elves = {
      lines = { { id = "e_default", text = "With great courtesy and a little distance, as they treat one another. It took three winters before a neighbour asked me into her house, and now she will not let me leave it without a basket of something." } },
      choices = {
        { text = "What won her over?", next = "won" },
        { text = "Tell me something else.", next = "BACK" },
      },
    },
    won = {
      lines = { { id = "w_default", text = "Bread, I think, and time. I left a loaf on her step each new moon and said nothing of it, for the kaldorei do not care to be hurried into friendship, and a tauren knows how to wait." } },
      choices = { { text = "Tell me something else.", next = "BACK" } },
    },
    live = {
      lines = { { id = "l_default", text = "Quiet, and green even in the cold months, though there is no wide sky as there is in Mulgore. I have planted plains herbs behind the lodge, and the druids were good enough to pretend they did not notice." } },
      choices = { { text = "Tell me something else.", next = "BACK" } },
    },
    moren = {
      lines = { { id = "m_default", text = "Somebody must. He has a good heart and a deep mind, and he would sit by that lake until the moss grew over him if I did not call him in for supper." } },
      choices = { { text = "Tell me something else.", next = "BACK" } },
    },
    ymiss = {
      narr = "She brushes flour from her hands and gazes at the treetops as if looking for a horizon.",
      lines = { { id = "ymi_default", text = "Every morning, when I look up and see branches instead of sky. I miss the wind across the grass and the sound of kodo calling at dusk. But my mother always said a tauren's home is wherever she has bread rising, and my bread rises here." } },
      choices = {
        { text = "Will you ever go back?", next = "yback" },
        { text = "Tell me something else.", next = "BACK" },
      },
    },
    yback = {
      lines = { { id = "yba_default", text = "When Moren finishes his study, perhaps, though he says that will be another hundred years. A druid's patience is a cook's despair. I will wait, I think, and visit the Bluff when the Lunar Festival opens the roads." } },
      choices = { { text = "Your patience does you credit. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    yquarrel = {
      lines = { { id = "yqu_default", text = "A human paladin and an orc warrior nearly came to blows at the inn last spring, over a war neither had fought. The wardens would have thrown them both out. I gave them bread instead, and made them share. Was that wise, or should the wardens have done it their way?" } },
      choices = {
        { text = "The wardens' law keeps the peace. Enforce it.", next = "BACK", reply = "Perhaps. Law is a good fence, but bread is a better gate.", fx = { align = { order = 1 } } },
        { text = "Your bread did more than any law could.", next = "BACK", reply = "My mother would be proud to hear you say it.", fx = { align = { order = -1 } } },
      },
    },
    ycousin = {
      lines = {
        { id = "yc_default", text = "Then sit, and let me feed you properly. Tell me which tribe you are from, and whether the grass still grows tall south of Bloodhoof Village. I have not seen it in eleven seasons, and I long for news of it." },
        { id = "yc_druid", when = { class = "DRUID" }, text = "And a druid besides, like Moren. Sit, and let me feed you, then tell me whether Hamuul still keeps the Elder Rise, and whether the grass grows tall south of Bloodhoof Village." },
      },
      choices = { { text = "The grass grows tall. Something else.", next = "BACK", reply = "Good. Then the Earth Mother is well, and so am I." } },
    },
    w_cook = {
      lines = {
        { id = "w_cook_default", text = "Plainstrider stew when I can get the meat, which is rarely here, and corn bread from the meal I carry up from Mulgore. The night elves taste it very politely and then ask for more, and Moren eats it standing at the window, looking at the lake." },
      },
      choices = {
        { text = "Do the elves cook for you?", next = "w_cook2" },
        { text = "Corn bread in Moonglade.", next = "BACK", reply = "Corn bread in Moonglade, and the kaldorei eat it politely. Dargon even asked for the recipe." },
      },
    },
    w_cook2 = {
      lines = {
        { id = "w_cook2_default", text = "Dargon at the inn does, and he makes a moonberry soup that I have tried to copy six times. Each time he tastes mine and says it is very good, and each time he adds one thing and it is better. I have never seen what he adds. I am beginning to suspect it is patience." },
      },
      choices = {
        { text = "Patience as a spice.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I'd like to talk about something else, Mylentha.", next = "BACK" },
      },
    },
  },
  topics = {
    moren = { { id = "yt_moren", text = "Moren is my kinsman. He studies the lake and forgets to eat, so I bring him bread." } },
    mulgore = { { id = "yt_mul", text = "Mulgore's grass is gold at sunset, and the kodo call across it at dusk. I hear them still, in dreams." } },
    bread = { { id = "yt_bread", text = "Plains flatbread, with a little wild honey. The kaldorei pretend not to like it, then ask for more." } },
    background = { { id = "tp_bg", text = "I am of the Riverbend family, from Mulgore. I came north for kin, and stayed for the peace." } },
    _none = { { id = "tp_none", text = "I do not know that. Moren might, if you can draw him away from the water." } },
  },
}
