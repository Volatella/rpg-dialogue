-- Orgrimmar folk the roster scan found unwritten, part three: the pond in the Valley of Honor
-- (Shankys, Tharl Stonebleeder, Zas'Tysh), Xan'tish and his snakes,
-- the scouts Stronghand and Tharr, and Warcaller Gorlach. Voice: bibles/missed_b.md
local P = RPGDialogueAPI:Pack("rpgd.orgrimmar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Shankys: fishing supplies at Lumak's Fishing, Valley of Honor.
P:NPC {
  key = "shankys", id = TODO_NPC("Shankys"), name = "Shankys", title = "Fishing Supplies", gender = "female",
  bible = "bibles/missed_b.md", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "dry", "easy" }, values = { "patient" },
  notices = { "profession" },
  impression = {
    first = "Shankys sells poles, line and bait at Lumak's Fishing, beside the only pond in Orgrimmar. She is unhurried for an orc, and she watches the water even while she counts out change.",
    third = "{name} met Shankys, who sells fishing supplies at Lumak's Fishing in the Valley of Honor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Poles, line and bait, friend. And a tip: the big ones bite at dusk." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Poles, line and bait. The pond is behind you. Go fish." },
    { id = "g_default", text = "Poles, line and bait, {class}. The pond is behind you, and what you pull out of it is your own affair." },
    { id = "g_back", when = { metBefore = true }, text = "Done fishing already? Then either they were biting or you lost another hook to the bottom." },
  },
  notice = {
    { id = "n_fish", cat = "profession", when = { profession = "Fishing" },
      text = "You have a fisher's patience in the way you stand. Most orcs who come in here are tapping a foot before I finish the greeting." },
  },
  start = "hello",
  nodes = {
    x4_catch = {
      lines = {
        { id = "x4_catch_1", text = "Most of it goes to the cook-fires, and the best of it goes to Bloodguard Rawtar in the Valley of Spirits, who feeds more grunts than anyone. She buys yellowtail and salmon by the basket now, because she says the army will need food that keeps once it marches south." },
      },
      choices = {
        { text = "What does she want it for?", next = "x4_catch2" },
        { text = "So your little shop feeds the war.", next = "x4_catch2" },
        { text = "I'll leave the cooking to the cooks. Something else.", next = "BACK" },
      },
    },
    x4_catch2 = {
      lines = {
        { id = "x4_catch2_1", text = "She smokes it and packs it in salt for the long road to Silithus, if the talk is true. I never thought a fishing pole would serve the Horde as well as an axe, but a hungry warrior does not fight long." },
      },
      choices = {
        { text = "I'm a cook. I'll bring her something worth smoking.", when = { profession = "Cooking" }, next = "BACK", reply = "Then catch it here and cook it there, and you will have done the Horde two good turns.", fx = { affinity = 1 } },
        { text = "A full belly wins more battles than glory.", next = "BACK", reply = "Tell that to Lumak, I do, every day, and he keeps agreeing with his mouth full." },
        { text = "I'd still rather carry the axe.", next = "BACK", reply = "Most do. Somebody still has to feed you." },
      },
    },
    x4_sea = {
      lines = {
        { id = "x4_sea_1", text = "When the Southfury will not give me anything, I walk down to the coast past Sen'jin Village. The Darkspear go out in little boats at dawn, and they catch more in a morning than I do in a week, so I mostly watch and learn." },
      },
      choices = {
        { text = "What do the trolls know that you don't?", next = "x4_sea2" },
        { text = "An orc learning from trolls. Good.", next = "x4_sea2" },
        { text = "I prefer the river myself. Let's talk of something else.", next = "BACK" },
      },
    },
    x4_sea2 = {
      lines = {
        { id = "x4_sea2_1", text = "They read the birds, if you can believe it. Where the gulls dive, the fish are close to the top, and the trolls row straight for them without a word. Have you ever fished the open sea yourself?" },
      },
      choices = {
        { text = "I have, and I lost the best one I ever hooked.", next = "BACK", reply = "Everyone has lost the best one. That is how you know you are a fisher.", fx = { trait = { witty = 1 } } },
        { text = "Never. I don't trust deep water.", next = "BACK", reply = "Neither do the trolls, and they live on it. That is why they come home.", fx = { trait = { cautious = 1 } } },
        { text = "Not yet, but I'd like to.", next = "BACK", reply = "Then watch the gulls. They know more than any of us." },
      },
    },
    w2river = {
      lines = {
        { id = "w2rv_fisher", when = { profession = "Fishing" }, text = "Every dawn before the shop opens, if you must know, and you'll understand why once you try it. The current runs muddy and fast below the city walls, and the fish that live in it fight like they have something to prove." },
        { id = "w2rv_default", text = "Every dawn before the shop opens. The Southfury runs muddy and fast below the walls, and the fish that live in it fight like they have something to prove, which this pond's fish never do." },
      },
      choices = {
        { text = "Isn't the river dangerous?", next = "w2river2" },
        { text = "I'd rather fish somewhere quiet, like this pond.", next = "BACK", reply = "Quiet is fine for minnows. The big ones live where the danger is." },
        { text = "I have another question for you, Shankys.", next = "BACK" },
      },
    },
    w2river2 = {
      lines = { { id = "w2rv2_default", text = "There are crocolisks in the reeds, and they think anything standing still on the bank is breakfast. I stand still anyway, with an axe across my knees, and so far it's the crocolisks who have learned something." } },
      choices = { { text = "That's one way to fish.", next = "BACK" }, { text = "I had something else on my mind.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Shankys. Lumak teaches the fishing and I sell what it takes, and between us we have put a pole in the hands of more grunts than you would believe." },
      },
      again = {
        { id = "h_again", text = "The fish will wait, {class}. They always do." },
        { id = "h_again2", text = "Nothing in this shop is in a hurry, least of all me." },
      },
      choices = {
        { text = "Do orcs really fish?", next = "orcs" },
        { text = "Is there anything worth catching in that pond?", next = "pond" },
        { text = "Fishing seems dull work for a warrior.", next = "dull" },
        { text = "I fish. What bait do you swear by?", next = "bait", when = { profession = "Fishing" } },
        { text = "There must be a reason you chose a quiet life.", next = "y_quiet" },
        { text = "Who is Lumak to you?", next = "y_lumak" },
        { text = "Do you ever fish the Southfury River?", next = "w2river" },
        { text = "What happens to all the fish caught in this city?", next = "x4_catch" },
        { text = "The sea's not far from here. Do you ever fish it?", next = "x4_sea" },
        { text = "Good catching, Shankys.", next = "END" },
      },
    },
    orcs = {
      lines = { { id = "or_default", text = "Most of them, though few will admit it. Durotar gives us boar, scorpid and more boar, and after a season of that even a proud warrior will sit quietly on a rock for a fish." } },
      choices = {
        { text = "Who are your best customers?", next = "customers" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    customers = {
      lines = { { id = "cu_default", text = "The trolls, who were fishing before they could walk, and after them the old soldiers who have learned to like the quiet. The young ones buy one pole, break it in a day, and come back pretending it was stolen." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    pond = {
      lines = { { id = "pd_default", text = "Small ones, mostly, and now and then something odd that nobody remembers putting in. The good water is down the Southfury or off the coast by Sen'jin, but the pond is where you learn not to snap your line." } },
      choices = {
        { text = "Something odd?", next = "odd" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    odd = {
      lines = { { id = "od_default", text = "Old boots, a grunt's helm, and once a whole shield that Lumak swears was not there the day before. The two with the little pets by the water get the blame for most of it, fairly or not." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    dull = {
      lines = { { id = "dl_default", text = "So is standing guard, and nobody calls that dishonorable. A warrior who can sit still for an hour and feed a war band at the end of it is worth two who can only shout." } },
      choices = {
        { text = "Well argued. I take it back.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd still rather hunt. Something else.", next = "BACK", reply = "Then hunt, and buy your fish from someone with more patience." },
      },
    },
    bait = {
      lines = { { id = "bt_default", text = "Shiny baubles for the shallows, and something that smells truly foul for anything deeper. Fish are like goblins, {class}, in that they will come to glitter or to a stink and to nothing in between." } },
      choices = { { text = "I'll take that to the river. Something else.", next = "BACK" } },
    },
    y_quiet = {
      lines = {
        { id = "y_quiet_d", text = "I carried an axe in the Second War and I carried it badly. I stood in the line at Blackrock and I saw what the demon blood made of us. When I was free, I wanted something that did not need blood." },
        { id = "y_quiet_orc", when = { race = "Orc" }, text = "You know the stories of the Second War. I lived them, and I saw what the demon blood made of us. When I was free, I wanted work that needed no blood, and a pole needs none." },
      },
      choices = {
        { text = "Do you think orcs can stay peaceful?", next = "y_peace" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_peace = {
      lines = { { id = "y_peace_d", text = "The Warchief thinks so. The Warsong in Ashenvale do not. I think it depends on whether the young ones learn to sit still. Do you think the Horde should keep fighting?" } },
      choices = {
        { text = "Peace, where we can find it.", next = "BACK", reply = "Then come fishing sometime. Peace starts there.", fx = { align = { light = 1 } } },
        { text = "We fight. The world won't let us rest.", next = "BACK", reply = "Perhaps. Then eat well first.", fx = { align = { light = -1 } } },
      },
    },
    y_lumak = {
      lines = { { id = "y_lumak_d", text = "My partner in the shop and nothing more, whatever the grunts say. He fishes better than he talks, and he talks better than most. We get on." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I sell fishing gear by the pond, and I fish the Southfury when Lumak can spare me. It is a quiet life, and I chose it." } },
    southfury = { { id = "y_tp_sf", text = "The Southfury runs fast and cold, and the fish there fight like grunts. That is where the real catching is." } },
    lumak = { { id = "y_tp_lumak", text = "Lumak teaches the fishing. If you want to learn, go to him. If you want a pole, come to me." } },
    _none = { { id = "tp_none", text = "I would not know, {class}. Ask me about hooks, or ask Lumak about everything else." } },
  },
}

-- Tharl Stonebleeder: keeper of small beasts by the pond, Valley of Honor.
P:NPC {
  key = "tharl", id = TODO_NPC("Tharl Stonebleeder"), name = "Tharl Stonebleeder", gender = "male",
  bible = "bibles/missed_b.md", role = "citizen", tier = "service",
  communities = { "orgrimmar" }, temper = { "gruff", "fond" }, values = { "protective" },
  notices = { "pet", "class" },
  impression = {
    first = "Tharl Stonebleeder stands by the pond in the Valley of Honor with small creatures about his boots, and for a scarred orc he steps very carefully among them. He bristles at once if anyone smiles at the sight.",
    third = "{name} met Tharl Stonebleeder, who keeps small beasts by the pond in the Valley of Honor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Watch your feet, friend, but you always do. Come, look at what's crawling today." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Watch your feet, {class}. Some of what lives here bites, and some of it I'd let bite you." },
    { id = "g_default", text = "Watch your feet, {class}. Some of what lives around this pond is small, and all of it is under my protection." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, the careful one. You trod on nothing last time, so you may come closer." },
  },
  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "{pet} is well fed and holds its head up. You treat your beast properly, and I think better of you for it." },
  },
  start = "hello",
  nodes = {
    x4_warr = {
      lines = {
        { id = "x4_warr_1", text = "They had them, once. A young grunt kicked one of the roaches into the pond to make his friends laugh, and I took him by the collar and held him over the water until he apologised to the roach." },
      },
      choices = {
        { text = "To the roach?", next = "x4_warr2" },
        { text = "That seems a fair lesson.", next = "BACK", reply = "I thought so. Some say I shamed him too much for a jest, but nobody kicks them now." },
        { text = "I'll keep my boots to myself. Something else.", next = "BACK" },
      },
    },
    x4_warr2 = {
      lines = {
        { id = "x4_warr2_1", text = "To the roach, aloud, with the whole valley watching. Nobody has kicked one since, and the grunt comes by now and then to see that it is still alive, which I did not expect. Some say I shamed him too much for a jest." },
      },
      choices = {
        { text = "Cruelty to the small deserves shame.", next = "BACK", reply = "I told his sergeant the same, and he did not disagree.", fx = { align = { light = 1 } } },
        { text = "You went too far over a roach.", next = "BACK", reply = "Perhaps. But the next one will think twice, and that is worth a grunt's pride.", fx = { align = { light = -1 } } },
        { text = "I'd have laughed, I think.", next = "BACK" },
      },
    },
    x4_die = {
      lines = {
        { id = "x4_die_1", text = "I bury them under the cliff wall beyond the pond, where the ground is soft. Zas'Tysh sings over the graves, badly, and I stand there with him because it would be rude to leave." },
      },
      choices = {
        { text = "You grieve for a roach?", next = "x4_die2" },
        { text = "That's a kindness few would show.", next = "x4_die2" },
        { text = "Let's speak of the living.", next = "BACK" },
      },
    },
    x4_die2 = {
      lines = {
        { id = "x4_die2_1", text = "I grieved for warriors in the Second War and had no time to bury them, and so now I bury roaches, and I do not think about it too closely. Do you bury the beasts that fall beside you, {class}?" },
      },
      choices = {
        { text = "I do. {pet} will have a grave when the time comes.", when = { class = "HUNTER" }, next = "BACK", reply = "Good. A beast that bled for you has earned the soil.", fx = { affinity = 1 } },
        { text = "I've never had the time.", next = "BACK", reply = "Nor had I, once. Make the time, when you can.", fx = { trait = { reserved = 1 } } },
        { text = "The dead don't care where they lie.", next = "BACK", reply = "Perhaps not. The living do, and I am one of them.", fx = { trait = { stern = 1 } } },
      },
    },
    w2feed = {
      lines = { { id = "w2fd_default", text = "The roaches eat whatever the cooks of the Drag throw out, and the snakes eat the roaches, and the prairie dogs eat my bread when I am not watching. It is a small war, and I am the only one in it who goes hungry." } },
      choices = {
        { text = "Does Zas'Tysh help with the feeding?", next = "w2feed2" },
        { text = "So the snakes eat your other charges?", next = "w2feed2" },
        { text = "Let me take this another way, Tharl.", next = "BACK" },
      },
    },
    w2feed2 = {
      lines = {
        { id = "w2fd2_hunter", when = { class = "HUNTER" }, text = "He helps by giving them all names, which makes it very hard to feed the roaches to the snakes. You keep a beast, hunter, so you know: once a thing has a name, it is family, and you cannot feed family to anyone." },
        { id = "w2fd2_default", text = "He helps by giving them all names, which makes it very hard to feed the roaches to the snakes. Once a thing has a name it is family, and an orc does not feed family to anyone." },
      },
      choices = { { text = "A hard problem for a warrior.", next = "BACK" }, { text = "I would rather hear about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Tharl Stonebleeder. Zas'Tysh and I keep the small beasts here, the ones too little for war and too stubborn to die, and if you laugh I will put you in the pond." },
      },
      again = {
        { id = "h_again", text = "Softly, {class}. Some of them are sleeping." },
        { id = "h_again2", text = "Mind where you stand, {class}, and tell me what you need." },
      },
      choices = {
        { text = "A warrior keeping small beasts? What draws you to them?", next = "why" },
        { text = "What sort of creatures are they?", next = "what" },
        { text = "Stonebleeder is a fearsome name for this work.", next = "name" },
        { text = "A hunter knows the worth of a companion.", next = "hunter", when = { class = "HUNTER" } },
        { text = "Which walls did you break?", next = "y_walls" },
        { text = "Do any of the beasts worry you?", next = "y_worry" },
        { text = "Tell me about Zas'Tysh.", next = "y_zastysh" },
        { text = "What do you feed all these creatures?", next = "w2feed" },
        { text = "The warriors of this valley must have opinions about all this.", next = "x4_warr" },
        { text = "What happens when one of your creatures dies?", next = "x4_die" },
        { text = "I'll step carefully. Farewell.", next = "END" },
      },
    },
    why = {
      lines = { { id = "wy_default", text = "Something living to come back to at the fire, that is what a warrior far from home wants, and a wolf is not always to be had. I have seen grunts who feared nothing weep over a lost lizard, and I do not mock them for it." } },
      choices = {
        { text = "Did you have one, on campaign?", next = "campaign" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    campaign = {
      lines = { { id = "cp_default", text = "A prairie dog out of the Barrens that rode in my pack through the whole march north. It bit me daily and stole my bread, and I have kept small beasts ever since." } },
      choices = { { text = "A loyal thief. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    what = {
      lines = { { id = "wt_default", text = "Snakes, roaches, prairie dogs and whatever else the peons carry in from Durotar in their helmets. Zas'Tysh has stranger ones than I do, and you should ask him about the little thing that follows him if you want a long answer." } },
      choices = { { text = "I may do that. Something else.", next = "BACK" } },
    },
    name = {
      lines = { { id = "nm_default", text = "I earned it breaking walls, and I am not ashamed of then or of now. An orc may crack stone in the morning and feed a lizard at dusk, and he is the same orc at both." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    hunter = {
      lines = { { id = "hn_default", text = "You understand better than most of this valley. Yours fights beside you and mine only eat and sleep, but the bond is the same thing in a smaller skin." } },
      choices = { { text = "It is. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    y_walls = {
      lines = {
        { id = "y_walls_d", text = "Human walls, in the Second War, with a ram and later with my own axe. I broke the gate at a keep in Hillsbrad, and I watched what the Horde did after. I have not broken anything since but bread." },
        { id = "y_walls_orc", when = { race = "Orc" }, text = "Human walls, {g:brother|sister}, in the Second War. I broke a gate in Hillsbrad and watched what came after. You know what the old Horde was. I break nothing now but bread." },
      },
      choices = {
        { text = "Do you regret what came after?", next = "y_regret" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_regret = {
      lines = { { id = "y_regret_d", text = "I regret the demon blood that drove us. I do not regret fighting the humans who chained us after. Some say an orc should regret both. What do you say?" } },
      choices = {
        { text = "Regret both. War spares no one.", next = "BACK", reply = "Perhaps. I feed the little ones to quiet that thought.", fx = { align = { light = 1 } } },
        { text = "Regret only the demons. Not the fight.", next = "BACK", reply = "Aye. That is where I stand.", fx = { align = { light = -1 } } },
      },
    },
    y_worry = {
      lines = { { id = "y_worry_d", text = "A tiny snake Zas'Tysh brought in that hisses at everyone but me. He says it chose me. I say it is waiting to bite. We will see which of us is right." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    y_zastysh = {
      lines = { { id = "y_zastysh_d", text = "Zas'Tysh is an orc who loves anything with too many legs. We argue over feeding times and agree on everything else. He is my friend, though I would not tell him." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I soldiered once, and now I keep small beasts. Say what you like about it, but say it from over there." } },
    zastysh = { { id = "y_tp_zas", text = "Zas'Tysh keeps the stranger beasts. Ask him about the roaches if you have an afternoon." } },
    hillsbrad = { { id = "y_tp_hb", text = "Hillsbrad has green fields and old ghosts. I left some of both there." } },
    _none = { { id = "tp_none", text = "I do not know. Ask Zas'Tysh, though he will likely tell you about his beasts instead." } },
  },
}

-- Zas'Tysh: keeper of small beasts by the pond, Valley of Honor.
P:NPC {
  key = "zastysh", id = TODO_NPC("Zas'Tysh"), name = "Zas'Tysh", gender = "male",
  bible = "bibles/missed_b.md", role = "citizen", tier = "service",
  communities = { "orgrimmar" }, temper = { "cheerful", "talkative" }, values = { "curious" },
  notices = { "pet", "wonder" },
  impression = {
    first = "Zas'Tysh keeps small creatures by the pond in the Valley of Honor, and he is as merry about it as his friend Tharl is gruff. He will talk about his animals to anyone who slows down near the water.",
    third = "{name} met Zas'Tysh, a cheerful keeper of small beasts by the pond in the Valley of Honor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ho, friend! Come look, come look! You're the best audience I've had all day!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Ho there. Come look, but slowly. And don't touch. Please, don't touch." },
    { id = "g_default", text = "Ho there, {class}! Come and look, but slowly, because the small ones startle and then I spend an hour finding them." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back, welcome back! They have grown since you saw them, or at least I tell myself they have." },
  },
  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Now that is a fine animal! What is its name? {pet}? A strong name, and it suits the beast." },
  },
  start = "hello",
  nodes = {
    x4_trouble = {
      lines = {
        { id = "x4_trouble_1", text = "A scorpid from the flats outside the gate, a little red one, that got out of its box and spent a whole night in the bank. The goblins would not open the vault until Tharl went in after it with a bucket." },
      },
      choices = {
        { text = "Did he catch it?", next = "x4_trouble2" },
        { text = "The bank must have loved that.", next = "BACK", reply = "The goblins at the bank still will not let me through the door." },
        { text = "I'll keep an eye out for scorpids. Something else.", next = "BACK" },
      },
    },
    x4_trouble2 = {
      lines = {
        { id = "x4_trouble2_1", text = "He caught it, and it stung him twice, and he carried it out without a word and put it back in the box very gently. Then he did not speak to me for three days, which was fair, I think." },
      },
      choices = {
        { text = "Tharl has more patience than he shows.", next = "BACK", reply = "He has more of everything than he shows. Do not tell him I said it." },
        { text = "You should have caught it yourself.", next = "BACK", reply = "I should have, and I said so to him, many times, for three days." },
      },
    },
    x4_dream = {
      lines = {
        { id = "x4_dream_1", text = "A wind serpent from the Barrens, a young one, so I could watch it learn to fly over the pond. I have seen them over the Stonetalon road, all feathers and lightning, and I have never seen anything so beautiful." },
      },
      choices = {
        { text = "Would Tharl ever allow it?", next = "x4_dream2" },
        { text = "A wind serpent would eat your roaches.", next = "BACK", reply = "Not if I trained it well, though Tharl does not believe that either." },
        { text = "A fine dream. Something else.", next = "BACK" },
      },
    },
    x4_dream2 = {
      lines = {
        { id = "x4_dream2_1", text = "Tharl says it would set fire to the Valley of Honor, and he is probably right, because they spit lightning when they are frightened. Still, a keeper must have something to hope for, or he only keeps." },
      },
      choices = {
        { text = "Hope is worth keeping too.", next = "BACK", reply = "Ha! I will tell Tharl you said that, and he will grumble at both of us.", fx = { affinity = 1 } },
        { text = "Some beasts belong in the wild.", next = "BACK", reply = "Most do. I only keep the ones who cannot go back." },
        { text = "I'm a hunter. A serpent makes a fine companion.", when = { class = "HUNTER" }, next = "BACK", reply = "Then one day bring yours by the pond, so I can see one up close without being struck." },
      },
    },
    w2names = {
      lines = { { id = "w2nm_default", text = "Every one of them, and grand ones! That roach is Doomhammer, the prairie dog is Cairne, and the little snake that only likes Tharl is called Thrall, because she broke out of her crate on the very first night." } },
      choices = {
        { text = "What does Tharl think of the names?", next = "w2names2" },
        { text = "Naming a roach after Doomhammer seems unwise.", next = "w2names2" },
        { text = "Can we turn to something else, Zas'Tysh?", next = "BACK" },
      },
    },
    w2names2 = {
      lines = {
        { id = "w2nm2_troll", when = { race = "Troll" }, text = "He grumbles, of course, but I hear him calling Doomhammer when he thinks I've gone home. You are Darkspear, so you know a name has power in it, and a roach with a great name walks a little taller." },
        { id = "w2nm2_default", text = "He grumbles that it shames the heroes, and then I hear him calling Doomhammer to supper when he thinks I've gone home. A great name makes even a roach walk a little taller, I say." },
      },
      choices = { { text = "I'll greet Doomhammer properly, then.", next = "BACK" }, { text = "I had something else on my mind.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Zas'Tysh, and these are my charges. Tharl and I look after the little beasts of Orgrimmar, and he pretends it is a solemn duty while I admit that I simply like them." },
      },
      again = {
        { id = "h_again", text = "More questions? Wonderful! Ask away, and if one of the little ones climbs your leg while you do, just stand still and smile." },
        { id = "h_again2", text = "There's more on your mind, {class}. Let's have it." },
      },
      choices = {
        { text = "What is the strangest creature you keep?", next = "strange" },
        { text = "Tharl threatened to put me in the pond.", next = "tharl" },
        { text = "Do the other orcs mock you for this?", next = "mock" },
        { text = "Where do the creatures come from?", next = "xfrom" },
        { text = "I'm a hunter. Could any of these become a companion?", when = { class = "HUNTER" }, next = "xhunter" },
        { text = "Some would say beasts belong in the wild.", next = "xwild" },
        { text = "Do your creatures have names?", next = "w2names" },
        { text = "Which of your beasts gave you the most trouble?", next = "x4_trouble" },
        { text = "If you could keep any creature at all, what would it be?", next = "x4_dream" },
        { text = "Take care of them, Zas'Tysh.", next = "END" },
      },
    },
    strange = {
      lines = { { id = "st_default", text = "A murloc, no taller than your knee, that a fisher brought up from the coast in a bucket. It should be a terror, but it only splashes in the pond and gurgles at passing grunts, and I have grown fond of it." } },
      choices = {
        { text = "A murloc, in Orgrimmar?", next = "murloc" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    murloc = {
      lines = { { id = "mu_default", text = "I asked the guards, and they said that anything that small was my trouble and not theirs. Shankys at the fishing shop says it steals her bait, and I cannot honestly say she is wrong." } },
      choices = {
        { text = "It will grow, you know.", next = "BACK", reply = "So Tharl keeps telling me. I will worry about that when it can see over the wall." },
        { text = "Every keeper has a favourite. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    tharl = {
      lines = { { id = "th_default", text = "Ha! He says that to everyone, and he has only done it twice. Do not let the scowl fool you, {class}, because I have caught him singing to a prairie dog when he thought the valley was asleep." } },
      choices = { { text = "I won't tell him you said so. Something else.", next = "BACK" } },
    },
    mock = {
      lines = { { id = "mk_default", text = "A few did, in the first year. Then their own children began coming here every evening to see the beasts, and it is hard for a warrior to mock the orc his daughter will not stop talking about." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    xfrom = {
      lines = {
        { id = "xfrom_default", text = "Some come from the Barrens on trader carts, some from Durotar's own scrub, and a few wash up from the coast in nets. Each one gets a meal and a corner, and some of them never leave." },
      },
      choices = {
        { text = "Who brings them in?", next = "xwho" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwho = {
      lines = {
        { id = "xwho_default", text = "Goblins, mostly, who find a creature in a crate and want it gone before it bites them. Tharl grumbles about it, but he paid a goblin for a hatchling only last week and thinks I did not see." },
      },
      choices = {
        { text = "Your secret is safe with me.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhunter = {
      lines = {
        { id = "xhunter_default", text = "Not these, hunter, they are too small and too spoiled now. Go to the trainers in the Valley of Honor, and find a beast that has fought for its own supper, because that kind will fight for yours." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xwild = {
      lines = {
        { id = "xwild_default", text = "Let them say it. Some of these could not live a day out there with a broken wing or a gnawed leg. What do you think, {class}?" },
      },
      choices = {
        { text = "The strong survive. Coddling them makes them weak.", next = "BACK", reply = "So says the old way, but the weak ones make Orgrimmar smile, and that is worth something.", fx = { align = { light = -1 } } },
        { text = "Caring for the weak is worthy work.", next = "BACK", reply = "Tell that to Tharl, and watch his face try not to agree.", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Small beasts are my charge, down by the pond with Tharl Stonebleeder. It is the best work I have had, and the quietest." } },
    advice = { { id = "tp_x_advice", text = "Move slowly near small creatures, {class}. Most fear is only surprise wearing teeth." } },
    _none = { { id = "tp_none", text = "I have no idea, friend. Unless it has scales, fur or too many legs, I am the wrong orc to ask." } },
  },
}

-- Xan'tish: snake vendor, wanders the Valley of Spirits.
P:NPC {
  key = "xantish", id = TODO_NPC("Xan'tish"), name = "Xan'tish", title = "Snake Vendor", gender = "male",
  bible = "bibles/missed_b.md", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "sly", "laughing" }, values = { "cunning", "patient" },
  notices = { "race", "class" },
  impression = {
    first = "Xan'tish walks the Valley of Spirits with snakes coiled about his arms and more of them following at his heels. He speaks to them as often as to his customers, and they seem the better listeners.",
    third = "{name} met Xan'tish, the Darkspear snake seller in the Valley of Spirits.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Don't step back, friend. Dey like you. They only bite the ones I don't like." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Don't step back so quick, mon. They only bite the ones I don't like, so you might want to." },
    { id = "g_default", text = "Don't step back so quick, {class}. They only bite the ones who be afraid, so stand easy and say hello." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, the brave one be back. The crimson one remembers ya, look how she lifts her head." },
    { id = "g_troll", when = { race = "Troll" }, text = "A Darkspear who doesn't flinch at my little ones. Dat's how I know you were raised right, cousin." },
  },
  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Careful with those hooves, big one. You wouldn't feel it, but my snakes surely would." },
  },
  start = "hello",
  nodes = {
    w2venom = {
      lines = {
        { id = "w2vn_lock", when = { class = "WARLOCK" }, text = "Your kind come askin', mon, but not for company. Dey want de venom milked out for dere rituals, an' Xan'tish tell dem every time dat his snakes be pets, not reagent jars." },
        { id = "w2vn_default", text = "Dey come askin', mon, but not for company. Dey want de venom milked out for dere rituals, an' Xan'tish tell dem every time dat his snakes be pets, not reagent jars." },
      },
      choices = {
        { text = "Do they take no for an answer?", next = "w2venom2" },
        { text = "Venom fetches a good price, though.", next = "BACK", reply = "Good price, sure, mon, but my snakes not for milkin' by strangers." },
        { text = "Let me take this another way, Xan'tish.", next = "BACK" },
      },
    },
    w2venom2 = {
      lines = { { id = "w2vn2_default", text = "Most do. One came back at night to take what I wouldn't sell, an' de crimson one was waitin' in de basket for him. He went to Tai'jin in Razor Hill with a hand like a melon, an' he never come back." } },
      choices = { { text = "She's a good guard, then.", next = "BACK" }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    xt_orcs = {
      lines = { { id = "xt_orcs_l", text = "Some do, mon, de old ones especially, who remember snakes in de human camps. Dey tell me de guards used to throw adders into de pens for fun, so I don't blame dem for jumpin'." } },
      choices = {
        { text = "Do you try to change their minds?", next = "xt_orcs2" },
        { text = "That's a grim memory to carry.", next = "BACK", reply = "It be grim, mon, but I carry it lighter now dan I used to." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xt_orcs2 = {
      lines = { { id = "xt_orcs2_l", text = "I let de brown one sleep on de bench outside Zayus's hut, and after a while dey forget to be afraid of her. One old grunt even feeds her now, mon, and he pretends he's only droppin' his supper by accident." } },
      choices = {
        { text = "That's a gentle way to teach.", next = "BACK" },
        { text = "Let me ask you about something else, Xan'tish.", next = "BACK" },
      },
    },
    xt_where = {
      lines = { { id = "xt_where_l", text = "De black ones hide under de rocks of Durotar, near de coast where it stays cooler. De crimson ones I got from much further south, in de Barrens near de oases, and dey bite harder dan dey look." } },
      choices = {
        { text = "Have you been bitten often?", next = "xt_where2" },
        { text = "The Barrens are a long way to go for a snake.", next = "BACK", reply = "Long way, mon, but de best snakes never live close to home." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xt_where2 = {
      lines = { { id = "xt_where2_l", text = "Seven times, and de crimson one did four of dem. Tai'jin in Razor Hill fixed me up de last time, and she told me to find a safer trade, and I told her a snake be safer dan most people." } },
      choices = {
        { text = "You might be right about that.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I be Xan'tish, and I sell snakes: the black, the brown and the crimson. I track them and catch them myself and I teach them manners, which is more than anyone ever did for me." },
      },
      again = {
        { id = "h_again", text = "Slow an' quiet, mon. De crimson one don't like a fast question." },
        { id = "h_again2", text = "De snakes don't mind waiting. Dey be good at it." },
      },
      choices = {
        { text = "Teaching even a snake manners is worthy work.", next = "BACK", reply = "Ha! You get it, mon. Discipline be good for snakes and for people.", fx = { align = { order = 1 } } },
        { text = "Snakes should be left wild, not trained to beg.", next = "BACK", reply = "Wild snakes bite customers, mon. Trained ones only bite thieves.", fx = { align = { order = -1 } } },
        { text = "Who would ever buy a snake?", next = "why" },
        { text = "How do you catch them?", next = "catch" },
        { text = "They follow you like hounds.", next = "follow" },
        { text = "Do the loa favour snakes?", next = "loa", when = { race = "Troll" } },
        { text = "The orcs in the valley still step around you.", next = "xt_orcs" },
        { text = "Where do the best snakes hide?", next = "xt_where" },
        { text = "Do the warlocks of the Cleft buy from you?", next = "w2venom" },
        { text = "Mind your fingers, Xan'tish.", next = "END" },
      },
    },
    why = {
      lines = { { id = "wy_default", text = "For company, mon. A snake eats little and never talks back, and she'll sit in your pack through a whole war and still be glad of your warm hand at the end of it." } },
      choices = {
        { text = "Which is the gentlest?", next = "gentle" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    gentle = {
      lines = { { id = "gn_default", text = "The brown one, every time. She be plain as dirt and twice as calm, and I seen her fall asleep on an orc child's shoulder in the middle of the market." } },
      choices = { { text = "And the crimson?", next = "crimson" }, { text = "Let me take this in another direction.", next = "BACK" } },
    },
    crimson = {
      lines = { { id = "cr_default", text = "She be proud, dat one, and she wants to be looked at. She won't hurt ya, but she'll sulk for a week if you put her in a dark bag, so don't buy her unless you mean to show her off." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    catch = {
      lines = { { id = "ca_default", text = "Slow, and at dawn, when the rock be still cold and they're too sleepy to argue. I play them a little on the flute first, and ya can laugh, but I got all ten fingers and most snake catchers don't." } },
      choices = {
        { text = "A flute? Truly?", next = "flute" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    flute = {
      lines = { { id = "fl_default", text = "Truly, mon. Dey can't hear the tune the way you do, but they feel it and they watch the swaying, and while they watch the flute they aren't watching my other hand." } },
      choices = { { text = "Clever. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    follow = {
      lines = { { id = "fo_default", text = "Dey know who feed them, same as hounds do. The orcs up this path used to jump on the benches when I walked by, and now the shamans only nod and lift their feet." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    loa = {
      lines = { { id = "lo_default", text = "The Gurubashi had a serpent god, long ago, and dat brought them nothing but blood, so I leave the big names alone. I keep to the small spirits, mon, the ones that fit in a basket, and they've been kind to me." } },
      choices = { { text = "A wise choice. Something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Darkspear, and a snake catcher since I was small. I walk the Valley of Spirits because the shamans don't scream." } },
    _none = { { id = "tp_none", text = "Can't help ya there, mon. Ask me about anything with scales and no legs." } },
  },
}

-- Scout Stronghand: patrols the streets of Orgrimmar.
P:NPC {
  key = "scout_stronghand", id = TODO_NPC("Scout Stronghand"), name = "Scout Stronghand", gender = "male",
  bible = "bibles/missed_b.md", role = "guard", tier = "service",
  communities = { "orgrimmar" }, temper = { "brisk" }, values = { "dutiful", "vigilant" },
  notices = { "stealth", "class" },
  impression = {
    first = "Scout Stronghand walks the streets of Orgrimmar at a pace that eats ground, and his eyes are never on the one he is speaking to for long. He answers questions without breaking stride if he can help it.",
    third = "{name} met Scout Stronghand, who patrols the streets of Orgrimmar.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Walk with me, friend. I'll tell you what I've seen, since you listen well." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Walk with me if you want to talk. I'll keep it short. I've got work to do." },
    { id = "g_default", text = "Walk with me if you want to talk, {class}. A scout who stands still is only a guard." },
    { id = "g_back", when = { metBefore = true }, text = "Back on my patrol, are you? Keep pace, then, and say what you came to say." },
  },
  notice = {
    { id = "n_rogue", cat = "stealth", when = { class = "ROGUE" },
      text = "You are light on your feet, and I marked you three streets back all the same. Remember that if you ever grow bold inside these walls." },
  },
  start = "hello",
  nodes = {
    x4_tharr = {
      lines = {
        { id = "x4_tharr_1", text = "He takes the Drag and the Cleft, because the merchants like him, and I take the valleys and the walls, because the walls do not need to like anyone. We meet at the gate at dusk and tell each other what we saw." },
      },
      choices = {
        { text = "Do you trust his reports?", next = "x4_tharr2" },
        { text = "He seems the friendlier of you.", next = "BACK", reply = "He is, and he is welcome to it. One of us must be suspicious." },
        { text = "I'll leave your rounds to you. Something else.", next = "BACK" },
      },
    },
    x4_tharr2 = {
      lines = {
        { id = "x4_tharr2_1", text = "I trust his eyes and I check his conclusions, and he does the same to me, and between us we miss very little. He thinks I see enemies in every shadow, and I think he sees friends in too many of them." },
      },
      choices = {
        { text = "Better to see enemies than miss them.", next = "BACK", reply = "Sharp eyes are my whole trade. You would make a scout." },
        { text = "Maybe he's right about the shadows.", next = "BACK", reply = "Maybe. Then I will have wasted a few nights, and nobody will have died." },
      },
    },
    x4_zep = {
      lines = {
        { id = "x4_zep_1", text = "Faces I have not seen before, coming off the ship from the Undercity or from Grom'gol in the jungle. Most are traders and soldiers, but a disguise is easiest to wear when you arrive tired and in a crowd." },
      },
      choices = {
        { text = "Have you caught anyone that way?", next = "x4_zep2" },
        { text = "The Forsaken must make that hard.", next = "x4_zep2" },
        { text = "I came that way myself. Something else.", next = "BACK" },
      },
    },
    x4_zep2 = {
      lines = {
        { id = "x4_zep2_1", text = "A human with his face painted grey, once, who thought the Forsaken would not look at him closely. They looked, and they knew him at once by the smell of warm blood, and they were less gentle than I would have been. Should a spy be given mercy, {class}?" },
      },
      choices = {
        { text = "Yes. Even a spy can be traded or turned.", next = "BACK", reply = "The officers said so, too late for that one.", fx = { align = { order = -1 } } },
        { text = "No. A spy in our city chose his end.", next = "BACK", reply = "The Forsaken would agree with you, and they would show you how.", fx = { align = { order = 1 } } },
        { text = "I'd want to hear his story first.", next = "BACK" },
      },
    },
    w2night = {
      lines = { { id = "w2nt_default", text = "Up on the walls above the Valley of Honor, where the torchlight ends and the cliffs begin. Anything that wants into this city quietly will come over the rock in the dark, not through the gate in daylight." } },
      choices = {
        { text = "Have you ever seen anything up there?", next = "w2night2" },
        { text = "Nothing could climb those cliffs.", next = "w2night2" },
        { text = "I have another question for you, scout.", next = "BACK" },
      },
    },
    w2night2 = {
      lines = {
        { id = "w2nt2_rogue", when = { class = { "ROGUE", "HUNTER" } }, text = "Once, a shape at the top of the cliff that stood still too long to be a bird. You know the trick of it yourself, I'd guess: be patient, and the stillness gives the watcher away. By the time the grunts came, it was gone." },
        { id = "w2nt2_default", text = "Once, a shape at the top of the cliff that stood still too long to be a bird. By the time the grunts came with torches it was gone, and I have walked that wall every night since." },
      },
      choices = { { text = "I'll keep my eyes on the cliffs.", next = "BACK" }, { text = "I had something else on my mind.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Scout Stronghand. The grunts hold the gates, and we scouts walk everything between them, because an enemy who gets past a gate will not stay near it." },
      },
      again = {
        { id = "h_again", text = "I have half the city still to walk, so ask as we go." },
        { id = "h_again2", text = "Quickly, {class}." },
      },
      choices = {
        { text = "What are you looking for?", next = "looking" },
        { text = "Has the Alliance ever got inside?", next = "inside" },
        { text = "The city seems peaceful enough.", next = "peace" },
        { text = "What enemies come for Orgrimmar?", next = "xenemies" },
        { text = "I move quietly too. Could I scout for the Horde?", when = { class = { "ROGUE", "HUNTER" } }, next = "xrogue" },
        { text = "Your feet must ache by nightfall.", next = "xfeet" },
        { text = "Where do you walk when night falls?", next = "w2night" },
        { text = "How do you and Scout Tharr divide the city?", next = "x4_tharr" },
        { text = "What do you watch for at the zeppelin tower?", next = "x4_zep" },
        { text = "I'll not slow you. Go well.", next = "END" },
      },
    },
    looking = {
      lines = { { id = "lk_default", text = "Faces that do not fit, and shadows where there is nothing to cast them. Night elves can walk unseen, and a human assassin will wear a hood and keep to the Cleft, so I look for whoever is trying hardest not to be looked at." } },
      choices = {
        { text = "And when you find one?", next = "find" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    find = {
      lines = { { id = "fd_default", text = "I shout, and every grunt in earshot comes running, and that is the whole of my part. I am no great fighter, {class}, but I have the loudest voice of any scout except Tharr, and he and I have argued about that." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    inside = {
      lines = { { id = "in_default", text = "Small bands, now and then, who come for glory and mostly find the wrong end of a spear in the Valley of Strength. They have never reached the Warchief, and while I am walking they will not." } },
      choices = { { text = "Good. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    peace = {
      lines = { { id = "pc_default", text = "It seems so because it is watched. The Burning Blade found its way into the Cleft under all our noses, and I have not trusted a quiet street since.", fx = { learn = { "burning_blade" } } } },
      choices = { { text = "A fair lesson. Something else.", next = "BACK" } },
    },
    xenemies = {
      lines = {
        { id = "xenemies_default", text = "The Burning Blade, mostly, cultists who hide in the Cleft and in Ragefire Chasm beneath the city. The Alliance sends spies too, but the cultists already live here, and that makes them worse." },
      },
      choices = {
        { text = "How do you tell a cultist from an honest orc?", next = "xtell" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xtell = {
      lines = {
        { id = "xtell_default", text = "You watch who goes down into the Cleft and who comes back changed. The demon blood called to us once, and some orcs still miss its voice, so I watch for the ones who look hungry." },
      },
      choices = {
        { text = "Root them out, every one, without mercy.", next = "BACK", reply = "That is a grunt's answer, and sometimes it is the right one, but a dead cultist tells no tales.", fx = { align = { light = -1 } } },
        { text = "Some may be turned back. They are still orcs.", next = "BACK", reply = "The Warchief believes that too, and I try to. Then I find another shrine.", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xrogue = {
      lines = {
        { id = "xrogue_default", text = "Perhaps, if you can keep pace and keep quiet in the same breath. Learn the city first, every alley and every roof, and when you can find me before I find you, come and ask again." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xfeet = {
      lines = {
        { id = "xfeet_default", text = "Like old boots, and I have walked every stone of this city a thousand times. Still, my feet complain less than my head does when I sit, because sitting lets me think about what I missed." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Orgrimmar sends me out to scout. I walk, I watch, and I shout when it is needed." } },
    burning_blade = { { id = "tp_bb", text = "Demon worshippers, hiding among our own. Ask in Grommash Hold if you want to hunt them." } },
    thrall = { { id = "tp_x_thrall", text = "The Warchief walks his own city at night sometimes, and I am the one who pretends not to see him." } },
    _none = { { id = "tp_none", text = "I cannot say, and I cannot stop to think on it. Ask a guard who is standing still." } },
  },
}

-- Scout Tharr: patrols the streets of Orgrimmar.
P:NPC {
  key = "scout_tharr", id = TODO_NPC("Scout Tharr"), name = "Scout Tharr", gender = "male",
  bible = "bibles/missed_b.md", role = "guard", tier = "service",
  communities = { "orgrimmar" }, temper = { "brisk", "wry" }, values = { "dutiful" },
  notices = { "class", "race" },
  impression = {
    first = "Scout Tharr makes his rounds through Orgrimmar with a walker's long stride and a dry word for every merchant he passes. He knows the city's back ways better than the peons who dug them.",
    third = "{name} met Scout Tharr, who patrols the streets of Orgrimmar.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Hail, friend. If you're lost, I'll point you right, and gladly." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hail, {class}. If you're lost, say so. I'll point you, and then I'll watch where you go." },
    { id = "g_default", text = "Hail, {class}. If you are lost, say so now, because I pass this spot only once an hour." },
    { id = "g_back", when = { metBefore = true }, text = "You are still in the city, I see. Has it swallowed you yet, or do you know your way?" },
  },
  notice = {
    { id = "n_scourge", cat = "race", when = { race = "Scourge" },
      text = "Forsaken. You are an ally and I will treat you as one, but walk in the light where the grunts can see you, for your own sake." },
  },
  start = "hello",
  nodes = {
    x4_back = {
      lines = {
        { id = "x4_back_1", text = "There is a tunnel from the Drag down into the Cleft that the peons cut for the water carts, and a path behind the Valley of Spirits that comes out above the zeppelin road. I will tell you both, because the cutpurses know them already." },
      },
      choices = {
        { text = "Who uses them besides cutpurses?", next = "x4_back2" },
        { text = "You'd make a good thief yourself, scout.", next = "BACK", reply = "A good scout and a good thief learn the same lessons. Only one of us sleeps well." },
        { text = "I'll stick to the main streets. Something else.", next = "BACK" },
      },
    },
    x4_back2 = {
      lines = {
        { id = "x4_back2_1", text = "Couriers in a hurry, young rogues from the Cleft practising, and once an old shaman who said the main road was too noisy for his thoughts. I walk them every night, and I find something different each time." },
      },
      choices = {
        { text = "A rogue should know every path in a city.", when = { class = "ROGUE" }, next = "BACK", reply = "So your trainers keep telling you, and so I keep finding your friends in the dark." },
        { text = "Something different, like what?", next = "BACK", reply = "A lost dagger, a sleeping peon, and once a goblin counting money he swore was not his." },
        { text = "I'll walk them with a torch.", next = "BACK", reply = "Then everyone will see you coming. Perhaps that is wise." },
      },
    },
    x4_troll = {
      lines = {
        { id = "x4_troll_1", text = "Better than the grunts expected and worse than the trolls admit. The Darkspear in the Valley of Spirits keep their huts and their drums and their voodoo, and some of the orcs walk the long way round to avoid them." },
      },
      choices = {
        { text = "Why do the orcs avoid them?", next = "x4_troll2" },
        { text = "The trolls bled for this city too.", next = "x4_troll2" },
        { text = "I'll pay them a visit. Something else.", next = "BACK" },
      },
    },
    x4_troll2 = {
      lines = {
        { id = "x4_troll2_1", text = "Have you seen the shrunken heads over their doors? The trolls burn things that smell of swamp, too, and an orc does not like what he does not understand. Some of the grunts say the voodoo should be kept out of the city altogether." },
      },
      choices = {
        { text = "The Darkspear are Horde. Their ways belong here.", next = "BACK", reply = "The Warchief would say the same, and he is the one who invited them.", fx = { align = { order = -1 } } },
        { text = "A city needs one law, not every people's customs.", next = "BACK", reply = "A quiet city and an angry ally, that would make. I do not envy whoever chooses.", fx = { align = { order = 1 } } },
        { text = "I'll keep out of it.", next = "BACK" },
      },
    },
    w2odd = {
      lines = { { id = "w2od_default", text = "A goblin in the Cleft selling maps of Ragefire Chasm to young warriors, at five silver each. I bought one myself to see, and it showed a door and a smiling face and the words 'treasure here', and nothing else." } },
      choices = {
        { text = "Did you arrest him?", next = "w2odd2" },
        { text = "Five silver for a smiling face is a fair joke.", next = "w2odd2" },
        { text = "I had something else on my mind, scout.", next = "BACK" },
      },
    },
    w2odd2 = {
      lines = { { id = "w2od2_default", text = "I cannot arrest a fool for selling to fools, more's the pity. I told him that if one young warrior died following his map, I would personally walk him into Ragefire with it, and he left the city that afternoon." } },
      choices = { { text = "A sensible warning.", next = "BACK" }, { text = "I would rather hear about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Scout Tharr. I walk from the front gate to the Valley of Wisdom and back again by a different road each time, so that nobody watching can learn my habits." },
      },
      again = {
        { id = "h_again", text = "Anything more? My round does not walk itself." },
        { id = "h_again2", text = "If there's more, keep it brief." },
      },
      choices = {
        { text = "I am lost. Where is everything?", next = "lost" },
        { text = "Which part of the city gives you most trouble?", next = "trouble" },
        { text = "Stronghand says he's the louder of you.", next = "loud" },
        { text = "Do merchants ever cheat in the Drag?", next = "xcheat" },
        { text = "You don't seem to trust the Forsaken.", next = "xforsaken" },
        { text = "Which way should a newcomer walk first?", when = { maxLevel = 15 }, next = "xnew" },
        { text = "What's the strangest thing you've seen on your round?", next = "w2odd" },
        { text = "Show me a back way through the city.", next = "x4_back" },
        { text = "How do the trolls take to life in this city?", next = "x4_troll" },
        { text = "Keep to your round, scout.", next = "END" },
      },
    },
    lost = {
      lines = { { id = "ls_default", text = "The Valley of Strength is inside the gate, with the bank and the inn. Go north for Wisdom and the Warchief, east through the Drag for Honor, and west for Spirits. The Cleft of Shadow is north of the gate, if you do not mind the dark." } },
      choices = {
        { text = "What's wrong with the Cleft?", next = "cleft" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    cleft = {
      lines = { { id = "cl_default", text = "It is where the warlocks and the knife-sellers keep shop, and where Ragefire's heat comes up through the floor. The Warchief permits it, so I walk it, but I walk it quickly and I count my fingers after." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    trouble = {
      lines = { { id = "tr_default", text = "The square inside the front gate, every day. Young warriors come in from Durotar full of pride and challenge each other to duels in front of the bank, and at least once a week one of them lands on a merchant's stall." } },
      choices = {
        { text = "Let them fight. It makes them strong.", next = "BACK", reply = "So I say too, and then the merchant finds me, and I am the one who hears about the stall." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    loud = {
      lines = { { id = "ld_default", text = "Stronghand is louder, and I let him believe that is the same as better. I can whistle so that it carries from the Drag to the gate, and a whistle does not tell the enemy which way the guard is coming from." } },
      choices = { { text = "A sly answer. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    xcheat = {
      lines = {
        { id = "xcheat_default", text = "Every day, and the goblins are the best at it, though they call it business. I cannot arrest a fellow for a bad price, but I can stand near his stall until his customers get nervous." },
      },
      choices = {
        { text = "Do you ever take a bribe to look away?", next = "xbribe" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xbribe = {
      lines = {
        { id = "xbribe_default", text = "I am offered one each week, usually in candy or bad wine, and I refuse it each week. A scout who can be bought is worse than none, because the city thinks it is watched when it is not." },
      },
      choices = {
        { text = "The law is the law. Your honesty does you credit.", next = "BACK", reply = "It does me no good with the goblins, but I sleep well.", fx = { align = { order = 1 } } },
        { text = "A little give makes a city run smoother.", next = "BACK", reply = "So the goblins say, and their stalls burn down more often than most.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xforsaken = {
      lines = {
        { id = "xforsaken_default", text = "I trust them as allies, since the Warchief does, and I watch them as I watch everyone. The grunts are less patient, and I would rather a Forsaken walk where I can stand between them." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xnew = {
      lines = {
        { id = "xnew_default", text = "The Valley of Strength first, for the bank and the inn, and then the Drag for supplies. Stay out of the Cleft of Shadow until somebody has a reason to send you there." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I scouted the Barrens before the city was built, and now I scout the city. The ground is flatter and the company is worse." } },
    advice = { { id = "tp_x_advice", text = "Know two ways out of any street you walk into, {class}. The city taught me that, and so did the war." } },
    _none = { { id = "tp_none", text = "My round doesn't go there, {class}. Ask at Grommash Hold." } },
  },
}

-- Warcaller Gorlach: wanders Orgrimmar calling the Horde to its fronts.
P:NPC {
  key = "gorlach", id = TODO_NPC("Warcaller Gorlach"), name = "Warcaller Gorlach", gender = "male",
  bible = "bibles/missed_b.md", role = "crier", tier = "quest",
  communities = { "orgrimmar" }, temper = { "loud", "fervent" }, values = { "loyal", "martial" },
  notices = { "class", "level" },
  impression = {
    first = "Warcaller Gorlach strides through Orgrimmar with a voice that carries over forge and market alike, calling the Horde's fighters to wherever they are needed. He fixes on any armed traveller as though the Warchief had sent them to him personally.",
    third = "{name} met Warcaller Gorlach, who walks Orgrimmar calling the Horde to its far fronts.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ha! {name}! You are back within the walls, and Orgrimmar is louder for it! The Horde's fronts have missed you, warrior." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "So, you show your face again. The Horde needs strong arms, {class}, and lately yours have been nowhere I could see them." },
    { id = "g_default", text = "You there, {class}! The Horde has need of strong arms, and I see two of them standing idle in front of me!" },
    { id = "g_back", when = { metBefore = true }, text = "Ha, {name}! You are back within the walls, so either the work is done or you have come for more of it!" },
    { id = "g_young", when = { maxLevel = 19 }, text = "Hail, young one! Grow strong in Durotar and the Barrens first, and then come and find me, because I will have a place to send you." },
  },
  notice = {
    { id = "n_vet", cat = "level", when = { minLevel = 50 },
      text = "I know a veteran when one walks past me. There is harder work than most can do, and I have been saving it for someone like you." },
  },
  start = "hello",
  nodes = {
    w2barrens = {
      lines = { { id = "w2br_default", text = "The Crossroads stands, and it will stand as long as there are grunts to hold it! The centaur raid the roads from the south, the quilboar of the Razorfen grow bolder every season, and the Venture Company tears at the hills as though they owned them." } },
      choices = {
        { text = "Which of those is the worst threat?", next = "w2barrens2" },
        { text = "That sounds like too many enemies for one plain.", next = "BACK", reply = "The Horde needs more warriors on it, and you look like one." },
        { text = "Let me take this another way, Warcaller.", next = "BACK" },
      },
    },
    w2barrens2 = {
      lines = {
        { id = "w2br2_warrior", when = { class = "WARRIOR" }, text = "Whichever one you meet first, warrior! The centaur are the fiercest and the quilboar the most numerous, but a warrior does not choose his enemies, he only chooses where to stand. Go to the Crossroads, and they will give you a place." },
        { id = "w2br2_default", text = "Whichever one you meet first! The centaur are the fiercest and the quilboar the most numerous, but Thork at the Crossroads will tell you where the Horde needs you, and he will not waste your time." },
      },
      choices = { { text = "Then I'll go to the Crossroads.", next = "BACK" }, { text = "Let me ask you about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Warcaller Gorlach, and I carry word from every front the Horde holds. The Warchief cannot send a rider to each of you, so he sends me to shout it in the streets until somebody listens." },
      },
      again = {
        { id = "h_again", text = "I have news from every wind, {class}. Which one would you hear?" },
        { id = "h_again2", text = "Louder, please! I have been shouting since dawn, and my ears ring." },
      },
      choices = {
        { text = "Where is the Horde hardest pressed?", next = "fronts" },
        { text = "What news from Ashenvale?", next = "ashenvale", when = { minLevel = 20 } },
        { text = "I'm ready for the worst of it.", next = "plague", when = { minLevel = 50 } },
        { text = "Does anybody actually listen to you?", next = "listen" },
        { text = "You must have a voice of iron.", next = "voice" },
        { text = "What news do you carry from the Barrens?", next = "w2barrens" },
        { text = "For the Horde, Warcaller.", next = "END" },
      },
    },
    fronts = {
      hub = true,
      lines = { { id = "fr_default", text = "On every side, and I do not say it to frighten you. The Warsong need hunters in Ashenvale, the tauren of Camp Mojache hold a lonely post in Feralas, and the Forsaken cry out for help against the Scourge in the Plaguelands." } },
      again = { { id = "fr_again", text = "Which front would you hear of, {class}?" } },
      choices = {
        { text = "Tell me of Ashenvale.", next = "ashenvale" },
        { text = "Tell me of Camp Mojache.", next = "mojache" },
        { text = "Tell me of the Plaguelands.", next = "plague" },
        { text = "And the druids? I've heard talk.", next = "druids", when = { minLevel = 50 } },
        { text = "Enough of war for now.", next = "hello" },
      },
    },
    ashenvale = {
      lines = {
        { id = "as_done", when = { questDone = TODO_QUEST("The Ashenvale Hunt") }, text = "That call is answered already, and Splintertree spoke well of you. The forest still has teeth, {class}, and the Warsong will always find work for a proven hunter." },
        { id = "as_default", text = "The Warsong clan holds the eastern forest for our lumber, and the night elves and the wild things contest every tree. Senani Thunderheart at Splintertree Post has named three great beasts of that wood, and she wants hunters with the heart to bring them down.", fx = { learn = { "warsong" } } },
      },
      choices = {
        { text = "What sort of beasts?", next = "beasts" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    beasts = {
      lines = { { id = "bs_default", text = "A great bear, a great cat and a hippogryph that the scouts speak of quietly, each one old and cunning and grown fat on careless grunts. Senani will tell you where they den, because my part is only to send you to her." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    mojache = {
      lines = { { id = "mj_default", text = "It is a tauren camp deep in the jungle of Feralas, far west of Thousand Needles, with ogres to the north and worse in the ruins beyond. The braves there are few and proud, and they will not ask for help, so I ask it for them." } },
      choices = {
        { text = "The tauren stood by us. I'll stand by them.", next = "BACK", reply = "Lok'tar! That is how the Horde speaks. Take the road through the Needles and look for the totems.", fx = { affinity = 1 } },
        { text = "It's a long way to go for a favour. Something else.", next = "BACK", reply = "A long way, yes, and they marched farther than that for us at Hyjal." },
      },
    },
    plague = {
      lines = {
        { id = "pl_young", when = { maxLevel = 49 }, text = "The dead of Lordaeron still walk, and the Forsaken hold the line against them at a place called the Bulwark. It is no place for you yet, {class}, and I will not send a warrior to a death that serves nobody." },
        { id = "pl_default", text = "The Scourge still holds Lordaeron's farmlands, and the Forsaken stand against it at the Bulwark, on the eastern edge of Tirisfal. High Executor Derrington commands there, and he has asked for the strongest that Orgrimmar can spare.", fx = { learn = { "scourge" } } },
      },
      choices = {
        { text = "Why should orcs die for the Forsaken?", next = "forsaken" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    forsaken = {
      lines = {
        { id = "fk_scourge", when = { race = "Scourge" }, text = "You hear that asked in this city, and I answer it the same way to your face as behind your back. The Lich King would make corpses of us all, and your people stand between him and us." },
        { id = "fk_default", text = "Better their soil than ours, {class}. The Lich King does not care whose corpse he raises, and every ghoul the Forsaken cut down at the Bulwark is one that will never cross the sea to Durotar." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    druids = {
      lines = { { id = "dr_default", text = "You have heard rightly. The druids of the Cenarion Circle are looking beyond their groves, and Arch Druid Hamuul Runetotem in Thunder Bluff seeks seasoned fighters to speak with. I do not know all of his purpose, and I will not guess at it in the street." } },
      choices = { { text = "Then I'll ask him myself. Something else.", next = "BACK" } },
    },
    listen = {
      lines = { { id = "li_default", text = "One in ten, and that one is worth the other nine. Most of them hurry past me to the auction house, and that is their right, but the ones who stop are the ones the songs will be about." } },
      choices = {
        { text = "Do you wish you could go yourself?", next = "self" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    self = {
      lines = { { id = "se_default", text = "Every day. But I took a spear through the leg in the Barrens, and I can walk these streets or I can march to war, and not both. So I send better legs than mine, and I remember the name of each one who goes." } },
      choices = { { text = "Then remember mine. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    voice = {
      lines = { { id = "vo_default", text = "My mother said I was born shouting and frightened the wolves. The Warchief's people heard me calling orders across a battlefield and decided it was a better weapon than my axe, and they may have been right." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "A spear ended my marching days. Now I am the Warchief's voice in these streets, and I am heard." } },
    warsong = { { id = "tp_ws", text = "Hellscream's clan, in Ashenvale. They fell the trees that built this city, and the elves hate them for it." } },
    scourge = { { id = "tp_sc", text = "The Lich King's dead walk in the north of the eastern lands. The Forsaken hold them at the Bulwark." } },
    _none = { { id = "tp_none", text = "I carry word of war, {class}, and nothing else. Ask in Grommash Hold if it is not a battle." } },
  },
}
