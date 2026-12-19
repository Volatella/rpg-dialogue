-- Darnassus, the folk we had missed: Darnath Bladesinger (warrior trainer, Warrior's Terrace), Silvaria
-- (pet trainer) and Alassin (stable master) in the Cenarion Enclave, Elissa Dumas (the human portal
-- trainer in the Temple of the Moon), Lairn (banker) and Landria (bows and arrows, Tradesmen's Terrace).
-- Classic only. Voice: bibles/darnassus_folk.md
local P = RPGDialogueAPI:Pack("rpgd.darnassus")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Darnath Bladesinger (warrior trainer)
---------------------------------------------------------------------------
P:NPC {
  key = "darnath", id = TODO_NPC("Darnath Bladesinger"), name = "Darnath Bladesinger", title = "Warrior Trainer",
  bible = "bibles/darnassus_folk.md", role = "trainer", tier = "quest",
  communities = { "darnassus" }, temper = { "proud", "steady" }, values = { "honorable", "brave" },
  notices = { "class", "race", "kit" },

  impression = {
    first = "He sends his best students beyond Teldrassil to be tested by strangers.",
    third = "{name} met Darnath Bladesinger, a warrior trainer on Darnassus's Warrior's Terrace.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back on the Terrace, and your stance is better than ever. Good; I'll not have to start with the back foot this time." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've returned, and your guard is still lazy on the left. Stand where I can see you and show me you've practised." },
    { id = "g_hello", text = "Stand where I can see your stance, {class}. Ah, yes, I see the work it needs, and we'll begin with the back foot." },
    { id = "g_back", when = { metBefore = true }, text = "You've returned to the Terrace, and your stance is better, though your guard is still lazy on the left." },
    { id = "g_yorus", when = { questDone = TODO_QUEST("Yorus Barleybrew") },
      text = "You went to Redridge and passed the dwarf's trial, I'm told. Good; a warrior should be tested by strangers as well as by friends." },
    { id = "g_spirit", when = { questDone = TODO_QUEST("A Troubled Spirit") },
      text = "You spoke with the fallen hero in the Blasted Lands. Then you know what I meant when I said honor outlives the body." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Your armour has done its duty and then some, so let it rest at Mathiel's anvil before you ask any more of it." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf on the Terrace! Your people fight as if the ground owed them a debt, and I mean that as praise." },
  },

  start = "hello",
  nodes = {
    x5_terrace = {
      lines = {
        { id = "x5_terrace_default", text = "It is a ring of old wood above the lake where Sentinels and warriors train from moonrise until they drop, and Fyrenna feeds them so they don't. Sildanair trains the Sentinels on one side and I train the rest on the other, and we pretend we aren't watching each other's students." },
      },
      choices = {
        { text = "Are you?", next = "x5_terrace2" },
      },
    },
    x5_terrace2 = {
      lines = {
        { id = "x5_terrace2_default", text = "Constantly. Her archers have the best eyes in Kalimdor and mine have the best feet, and every so often we swap one each for a month so they learn what the other side knows." },
      },
      choices = {
        { text = "A warrior should learn the bow as well.", next = "BACK", reply = "So I tell them, and they groan, and they learn it anyway." },
        { text = "Let me ask you about something else, Bladesinger.", next = "BACK" },
      },
    },
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Then raise your blade and show me, here, where the floor is even. Your feet first, and then your shoulders, and say what you think you are guarding against." },
      },
      choices = {
        { text = "An orc's axe, coming down hard.", next = "x5_ask2" },
        { text = "A shield wall, then a counter. As I was taught.", next = "x5_ask2", when = {class = "WARRIOR"} },
        { text = "Whatever comes. I don't plan ahead.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "You've told me more by how you stand than by what you said. Your weight is too far forward, and a Warsong axe would take you off your feet before you felt it, so plant the back heel and let them come." },
      },
      choices = {
        { text = "I'll fix my footing, then.", next = "BACK" },
        { text = "My stance has served me well enough.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Darnath Bladesinger, and I train warriors on this terrace, kaldorei and allies alike. Arias'ta will tell you about our history; I'd rather show you where your feet go." },
        { id = "h_war", when = { class = "WARRIOR" },
          text = "A warrior of the Alliance. Good; I've lessons for you, and when you've outgrown them, I've trials for you in lands far from here." },
        { id = "h_yorus", tags = { "news" }, when = { questActive = TODO_QUEST("Yorus Barleybrew") },
          text = "Yorus Barleybrew waits at the Lakeshire inn in Redridge, and he's challenged every able warrior of the Alliance. Go and see what his trial is, and don't drink anything he hands you without asking first." },
        { id = "h_spirit", tags = { "news" }, when = { questActive = TODO_QUEST("A Troubled Spirit") },
          text = "There's a spirit at the entrance to the Blasted Lands, once a great hero of the Horde. A warrior's honor doesn't die with the body, and I think it would serve you well to speak with him." },
      },
      again = {
        { id = "h_again", text = "One more, then, and afterward raise your guard again." },
        { id = "h_again2", text = "The Terrace isn't going anywhere, and neither am I." },
      },
      choices = {
        { text = "Don't most kaldorei men become druids instead of warriors?", next = "da_druid" },
        { text = "Train me.", next = "BUSINESS", when = { class = "WARRIOR" } },
        { text = "What is a warrior's honor?", next = "honor" },
        { text = "You'd send students to a Horde ghost?", next = "ghost" },
        { text = "Do you train many men here?", next = "men" },
        { text = "Why send a kaldorei warrior to a drunk dwarf in Redridge?", next = "yorus", when = { class = "WARRIOR", minLevel = 18, maxLevel = 39 } },
        { text = "The bow is our people's weapon. Why choose the blade?", next = "blade", when = { class = "WARRIOR", race = "NightElf" } },
        { text = "I'm ready for one of your far trials.", next = "trials", when = { class = "WARRIOR", minLevel = 30 } },
        { text = "What do you think of human warriors?", next = "humans", when = { race = "Human" } },
        { text = "What do your students bring back from the trials?", next = "w_back" },
        { text = "Tell me of the Warrior's Terrace.", next = "x5_terrace" },
        { text = "Ask me what my guard looks like.", next = "x5_ask" },
        { text = "Farewell.", next = "END" },
      },
    },

    da_druid = {
      lines = {
        { id = "dad_default", narr = "He sheathes his blade with a quiet snap and gives you a wry look.", text = "Most, yes. For ten thousand years our men slept in the Dream while our women held the forests with glaive and bow. When the druids woke, many of us found we had no taste for sleeping, and some of us found we liked the weight of a sword better than a claw." },
      },
      choices = {
        { text = "Did the druids object?", next = "da_dr_object" },
        { text = "What do the Sentinels think of you?", next = "da_dr_sentinels" },
        { text = "The old ways kept your people safe. Honor them.", next = "da_dr_old", fx = { align = { order = 1 } } },
        { text = "Good. Everyone should choose their own path.", next = "da_dr_choose", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    da_dr_object = {
      lines = {
        { id = "dado_default", text = "The Archdruid sighs whenever I pass him on the stair, which I have decided to take as approval. My father was a druid, and he has still not entirely forgiven me. But he came to watch me spar, once, and he did not leave early." },
      },
      choices = {
        { text = "That's something.", next = "BACK", reply = "For a kaldorei father, it's practically a parade.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    da_dr_sentinels = {
      lines = {
        { id = "dads_default", text = "They tolerate us, and tease us, and steal our best students for the bow. Fyrenna says my footwork is the only thing about me worth keeping. From a Sentinel, that is high praise." },
      },
      choices = {
        { text = "Sounds like a good rivalry.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    da_dr_old = {
      lines = {
        { id = "dadol_default", text = "They did, for a long time. But the old ways also let the Horde walk into Ashenvale while our men were asleep. I honor them. I simply think a people needs more than one way to fight." },
      },
      choices = {
        { text = "That's fair.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    da_dr_choose = {
      lines = {
        { id = "dadc_default", narr = "He grins and offers you a practice blade, hilt first.", text = "Then choose this, for an hour. Let me show you what the back foot is for. If you hate it, you can go and sleep in a grove with my father." },
      },
      choices = {
        { text = "I'll give it an hour.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    honor = {
      lines = { { id = "ho_default", text = "It's what you do when the fight's already lost and nobody's watching. Anyone can be brave in front of an army; a warrior is the one who's brave alone, and keeps faith with the dead." } },
      choices = {
        { text = "Honor is everything. I'll fight by it.", next = "BACK", reply = "Then fight by it when no one is looking, and I will believe you. Every recruit says it in the training yard, and very few say it at the end.", fx = { align = { honor = 1 } } },
        { text = "Honor's fine, but winning is better.", next = "BACK", reply = "Winning is fine, until you see what some will do to win. I have fought the ones who stopped caring about honour, and they did not stop anywhere.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    ghost = {
      lines = { { id = "gh_default", text = "A true enemy teaches more than a false friend ever will. His honor was real, whatever banner he fought under, and warriors on both sides understand each other better than our leaders would like." } },
      choices = {
        { text = "An orc is still an orc.", next = "ghost_orc" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ghost_orc = {
      lines = { { id = "go_default", text = "So he is, and he still died well, and so may you, one day. Go and hear him, then tell me whether you still think it's that simple." } },
      choices = {
        { text = "Respect for a worthy foe costs nothing. I'll go.", next = "BACK", reply = "Go, then, and listen more than you speak while you are there. An enemy who died well has things to teach that no trainer can.", fx = { align = { light = 1 } } },
        { text = "I'll go, but I'll keep my blade ready.", next = "BACK", reply = "Keep it ready, then, and keep your ears open as well. A ghost cannot hurt you, but what he says just might.", fx = { align = { light = -1 } } },
      },
    },

    yorus = {
      big = true,
      lines = {
        { id = "yo_default", text = "He's no ordinary drunk; he's a warrior of the Barleybrews. His Rethban Gauntlet sends you through gnoll country with his scalder in your belly and the clock against you, and it teaches you to fight when your own body is against you. Our people rarely learn that on Teldrassil." },
        { id = "yo_done", when = { questDone = TODO_QUEST("The Rethban Gauntlet") }, text = "And you ran it, I hear, and came back to the inn on time and still standing, though Yorus says you were singing. Tell me, was it worth it?" },
      },
      choices = {
        { text = "A strange test, but a fair one.", next = "BACK", reply = "Strange and fair are the two best words for any dwarf. I'll tell Yorus.", fx = { align = { order = 1 } } },
        { text = "Fighting drunk is no test of a warrior.", next = "BACK", reply = "Fighting through what you cannot control is. Call it what you like.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    blade = {
      lines = { { id = "bl_default", text = "Picture a doorway with satyrs pouring through it, and tell me where your bow is then. The Sentinels honour the bow, and they are right to, but every Sentinel I've known has been grateful for a blade in front of her when the satyrs closed in." } },
      choices = {
        { text = "Then I'll be the blade in front of the bows.", next = "BACK", reply = "Then stand well, and the Sentinels will learn your name for it.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "I chose the blade because I like it closer.", next = "BACK", reply = "An honest answer, and not a rare one on this Terrace. Keep it close, then.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    trials = {
      lines = {
        { id = "tr_default", text = "There's the Islander on Fray Island off the Barrens, who will test you in his ring and teach you the berserker's way, though Wu Shen of Stormwind or Kelv of Ironforge will send you there more readily than I. And later, when you're seasoned, there's a restless spirit at the edge of the Blasted Lands." },
        { id = "tr_old", when = { minLevel = 50 }, text = "There is one, and it is the one I care most about: a fallen hero of the Horde, a restless spirit at the edge of the Blasted Lands. Go and hear him, because a warrior should learn honour from the enemy as well as the friend." },
      },
      choices = {
        { text = "This ghost seems to matter a great deal to you.", next = "ghost" },
        { text = "I'll seek them out. Something else.", next = "BACK" },
      },
    },
    men = {
      lines = { { id = "me_default", text = "Plenty. The Sentinels are the Sisterhood's and they're mostly women, but the terrace is anyone's who'll pick up a blade, and the men of Darnassus have found a place here." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    humans = {
      lines = { { id = "hu_default", text = "Quick to learn and quick to forget, and braver than they've any right to be with such short lives. The ones who came to Hyjal fought beside us when they could have fled, and I haven't forgotten it." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    w_back = {
      lines = {
        { id = "w_back_default", text = "Scars, mostly, and stories they tell badly, and now and then something better. A young warrior came back from Fray Island last spring and could not stop talking about how the Islander had laughed at her for an hour and then bowed to her." },
      },
      choices = {
        { text = "What would make him bow to her?", next = "w_back2" },
        { text = "Laughter's a strange kind of test.", next = "BACK", reply = "The Islander laughs at everyone who comes to him. It is the ones who keep rising while he laughs that he bows to." },
      },
    },
    w_back2 = {
      lines = {
        { id = "w_back2_default", text = "Rising, that is all. She was knocked down and she kept getting up, and that is the whole lesson: the world beyond this tree is full of people who can knock you down, and the only thing worth carrying home is the habit of rising." },
        { id = "w_back2_w1", when = { class = "WARRIOR" }, text = "Warriors learn that habit early, so you know it already. Tell me, who was the first to knock you down, and did you thank them?" },
      },
      choices = {
        { text = "Getting up is the real lesson.", next = "BACK", fx = { align = { honor = 1 } }, reply = "Any warrior who forgets it is only a fighter." },
        { text = "Better not to fall at all.", next = "BACK", fx = { align = { honor = -1 } }, reply = "Everyone falls. You have not met anyone worth fighting yet. You will." },
        { text = "Can we turn to something else, Darnath?", next = "BACK" },
      },
    },
  },
}

---------------------------------------------------------------------------
-- Silvaria (pet trainer)
---------------------------------------------------------------------------
P:NPC {
  key = "silvaria", id = TODO_NPC("Silvaria"), name = "Silvaria", title = "Pet Trainer",
  bible = "bibles/darnassus_folk.md", role = "trainer", tier = "service",
  communities = { "darnassus" }, temper = { "gentle", "calm" }, values = { "nature", "patient" },
  notices = { "pet", "class" },

  impression = {
    first = "She speaks to the beasts first and their hunters second.",
    third = "{name} met Silvaria, the pet trainer in the Cenarion Enclave.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Bring your companion closer, friend. It remembers me, and I remember you both fondly." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Bring your companion, if you have one. I will see to it." },
    { id = "g_hello", text = "Bring your companion closer, please. I'd like to meet it properly." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back. Your companion looks prouder than last time." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { named = true } },
      text = "{pet} has learned much from you, I can see it. Some of it is even good." },
  },

  start = "hello",
  nodes = {
    sv_cub = {
      lines = {
        { id = "sv_cub_d", narr = "She smiles, and her fingers drift to a pale scar along her wrist.", text = "Once, a nightsaber cub the huntresses found alone in the Oracle Glade. I raised her on goat's milk and patience, and she gave me this scar for my trouble when she was half grown. When she was grown entirely, I had to decide whether she belonged to me or to the forest." },
      },
      choices = {
        { text = "How did she come to give you that scar?", next = "sv_scar" },
        { text = "What did you name her?", next = "sv_name" },
        { text = "You raised her. She belonged at your side.", next = "sv_keep", fx = { align = { order = 1 } } },
        { text = "She belonged to the forest. You had to let her go.", next = "sv_free", fx = { align = { order = -1 } } },
        { text = "Let me ask you something else, Silvaria.", next = "BACK" },
      },
    },
    sv_scar = {
      lines = { { id = "sv_scar_d", text = "I reached for her supper before she had finished it, which was rude of me, and I knew it. She meant no harm, only to tell me plainly, and I have never since taken a meal from any beast without asking first. It is the best lesson I was ever given, and the cheapest." } },
      choices = {
        { text = "A scar seems a high price for cheap.", next = "BACK", reply = "Not at all. It healed in a week, and the lesson has lasted far longer.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    sv_name = {
      lines = { { id = "sv_name_d", text = "Ashwhisker, for the grey on her muzzle, which she had even as a cub. I did not name her for anything grand, because a name is a thing you call across a glade at dusk, and it ought to be easy to say when you're worried." } },
      choices = {
        { text = "Ashwhisker. That's a good name to call.", next = "BACK", reply = "It was. It still is, now and then." },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    sv_keep = {
      lines = { { id = "sv_keep_d", text = "So I thought, for a whole season, and I kept her close and taught her all I could. She was content, I think, but at night she would sit at the edge of the Enclave and look toward the trees for hours. I kept her until I could no longer pretend I did not see it." } },
      choices = {
        { text = "Then you did right by her in the end.", next = "BACK", reply = "I hope so. I still wonder, some evenings." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    sv_free = {
      lines = { { id = "sv_free_d", text = "That is what I decided, though it took me a season too long. I walked her to the edge of the Oracle Glade one spring and sat down, and she went into the trees and did not look back. Sometimes on my walks a pale cat watches me from the branches, and I like to think it is her." } },
      choices = {
        { text = "I'm sure it is her.", next = "BACK", reply = "So am I, on the good days.", fx = { affinity = 1 } },
        { text = "I'd like to talk of something else.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "I am Silvaria, and I teach your companions what they're ready to learn. A beast can learn as much as a student, if you're patient, and much more if you're kind." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "You've brought your companion with you, hunter. Let's see what it's ready for, and what you're ready to let it do." },
      },
      again = {
        { id = "h_again", text = "Your companion is listening too, you know. Ask." },
        { id = "h_again2", text = "Your companion is listening too, so don't be shy." },
        { id = "h_again3", text = "I'll keep scratching behind this one's ears while you think." },
      },
      choices = {
        { text = "Train my companion.", next = "BUSINESS", when = { class = "HUNTER" } },
        { text = "Have you ever raised a beast of your own?", next = "sv_cub" },
        { text = "How do you know what a beast needs?", next = "know" },
        { text = "Is a pet a weapon or a friend?", next = "friend" },
        { text = "What can a beast learn, really?", next = "tricks" },
        { text = "You greeted my companion before me.", next = "first" },
        { text = "My companion never listens to me.", next = "stubborn", when = { class = "HUNTER", pet = true } },
        { text = "Do druids learn from beasts as you do?", next = "druid", when = { class = "DRUID" } },
        { text = "My companion seems unhappy lately.", next = "hr_unhappy", when = { class = "HUNTER", pet = true } },
        { text = "Night elf hunters seem closer to their beasts than others.", next = "ne_close", when = { race = "NightElf", class = "HUNTER" } },
        { text = "Thank you.", next = "END" },
      },
    },
    know = {
      lines = { { id = "kn_default", text = "You watch it, for a long time, without wanting anything from it. Most hunters watch their pets only when they need them, and the beasts know that very well." } },
      choices = {
        { text = "Patience is how a companion's trust is won.", next = "BACK", reply = "It is. You watch and wait, and it comes.", fx = { align = { light = 1 } } },
        { text = "A companion should simply be commanded.", next = "BACK", reply = "It will obey, and never trust you.", fx = { align = { light = -1 } } },
        { text = "What should I be watching for?", next = "know_watch" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    know_watch = {
      lines = { { id = "kw_default", text = "The ears first, then the tail, then where it chooses to lie down when you make camp. A beast that lies with its back to you trusts you, and one that lies facing you is still deciding." } },
      choices = {
        { text = "And if it lies far away?", next = "know_far" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    know_far = {
      lines = { { id = "kf_default", text = "Then it's unhappy, and you'll have done something to make it so, most likely by forgetting to feed it or by asking too much of it in a fight. Feed it something it loves and sit nearby without speaking, and it will come back to you." } },
      choices = {
        { text = "A beast must learn to obey, happy or not.", next = "BACK", fx = { align = { order = 1 } } },
        { text = "Then I'll earn it back, not order it back.", next = "BACK", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    friend = {
      lines = { { id = "fr_default", text = "Whichever you make of it, and it will make the same of you. I've seen hunters lose a companion and grieve like a sister, and I've seen others buy a new one the same afternoon." } },
      choices = {
        { text = "A friend, and I'd grieve mine.", next = "BACK", reply = "Already you have chosen well, and your companion will know it before you do. I once saw a cat drag her wounded hunter half a league, because he had sat up all night with her when she was a cub.", fx = { align = { light = 1 } } },
        { text = "A tool, and a good one. Tools can be replaced.", next = "BACK", reply = "Many hunters think so, until the day they cannot replace one. I hope you never learn it the way they did.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    tricks = {
      lines = { { id = "tr_default", text = "A harder bite, a thicker hide, a growl that draws the enemy's eye away from you, and more besides as it grows. But it can only learn as much as it trusts you, so a loyal beast learns more than a clever one." } },
      choices = {
        { text = "How do I earn that loyalty?", next = "tricks_loyal" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    tricks_loyal = {
      lines = { { id = "tl_default", text = "Time and food and fights you both survive, and nothing else will do it. Dorion's wolf Shadow has been at his side longer than the tree has stood, and she'd walk into fire if he asked, though he never would." } },
      choices = { { text = "I'll be patient with it. Something else.", next = "BACK", fx = { trait = { kind = 1 } } } },
    },
    first = {
      lines = { { id = "fi_default", text = "I certainly did; it was the one who'd walked further to get here. You came because you chose to, and it came because it trusts you, and I think that deserves a hello first." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    stubborn = {
      lines = { { id = "st_default", text = "{pet} listens very well, I think, only not to the words you're saying. Watch what you do just before it disobeys you, and I expect you'll find you've been telling it two things at once." } },
      choices = { { text = "I'll watch myself, then. Something else.", next = "BACK" } },
    },
    druid = {
      lines = { { id = "dr_default", text = "You learn to be them, and I learn to be beside them, which is a different lesson and not a lesser one. Come and sit with the hunters' beasts sometime; you may find they talk to you more freely than to me." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    hr_unhappy = {
      lines = {
        { id = "hru_default", text = "Then it is hungry, or bored, or it has been dying for you too often without being thanked for it. A companion that is fed what it likes and taken into fights it can win grows content, and a content beast learns faster and trusts you sooner." },
        { id = "hru_pet", when = { pet = { named = true } }, text = "Let me look at {pet}. Hungry, I think, or tired of being sent in first without thanks. Feed it what it likes, and take it into fights it can win for a while, and it will forgive you more quickly than most people would." },
      },
      choices = {
        { text = "I'll feed it better, starting tonight.", next = "BACK", reply = "Good. It will notice before you do.", fx = { trait = { kind = 1 }, affinity = 1 } },
        { text = "What if it runs off?", next = "hr_unhappy2" },
      },
    },
    hr_unhappy2 = {
      lines = {
        { id = "hru2_default", text = "Then it has decided you were not worth the trouble, and it will not come back, and no trainer in Darnassus can call it home for you. It happens to the careless, and it happens to the busy, which is worse, because the busy always think they loved their beasts." },
      },
      choices = { { text = "I won't be careless.", next = "BACK" } },
    },
    ne_close = {
      big = true,
      lines = {
        { id = "ncl_default", text = "We had ten thousand years of practice, and the forest's demigods to teach us, and beasts that remembered Cenarius walking among them. Your companion feels that in you, even if you never knew him, because it is in the way you stand and the way you wait." },
      },
      choices = {
        { text = "Then I'll honour that bond in all I do.", next = "BACK", reply = "Your companion will be the luckiest beast in Darnassus, and I will tell it so.", fx = { align = { honor = 1 } } },
        { text = "Practice is practice. Any hunter could match us.", next = "BACK", reply = "Elune knows I have met a dwarf or two who came close. Close, mind.", fx = { align = { honor = -1 }, trait = { witty = 1 } } },
      },
    },
  },

  topics = {
    advice = { { id = "tp_ad", text = "Feed your companion before you eat, and it will fight for you before it runs." } },
    background = { { id = "tp_bg", text = "I teach beasts in the Enclave. I've always found them easier company than most people, and kinder." } },
    _none = { { id = "tp_none", text = "That is beyond me. Ask me about a beast, and I'll do better." } },
  },
}

---------------------------------------------------------------------------
-- Alassin (stable master)
---------------------------------------------------------------------------
P:NPC {
  key = "alassin", id = TODO_NPC("Alassin"), name = "Alassin", title = "Stable Master",
  bible = "bibles/darnassus_folk.md", role = "stablemaster", tier = "service",
  communities = { "darnassus" }, temper = { "dry", "steady" }, values = { "practical", "patient" },
  notices = { "pet" },

  impression = {
    first = "He has never lost an animal and is quietly proud of it.",
    third = "{name} met Alassin, the stable master in the Cenarion Enclave.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Leaving one, or taking one? For you, I'll manage both at once." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Leaving one, or taking one? One at a time." },
    { id = "g_hello", text = "Leaving one, or taking one? I can do either, but not both at once." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, you. Your beasts are well, and they'd like you to visit more often." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = true },
      text = "That one's been eating well. Too well, perhaps, but I'll not tell it so." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "I am Alassin, and I keep the stables of the Enclave. Every beast in my care is fed, brushed and spoken to every day, which is more than some of their hunters can say for themselves." },
        { id = "h_hunter", when = { class = "HUNTER", pet = true },
          text = "I am Alassin, keeper of the Enclave's stables, and that one at your heel looks as though it's been sleeping on rocks. If you leave it with me, it'll have straw for a change." },
      },
      again = {
        { id = "h_again", text = "Something else? I've a saber waiting on her brushing." },
        { id = "h_again2", text = "Can I do something more for you, or for your mount?" },
        { id = "h_again3", text = "The sabers aren't due their supper for an hour yet, so ask." },
      },
      choices = {
        { text = "I'd like to use the stables.", next = "BUSINESS" },
        { text = "What's the strangest beast you've kept?", next = "strange" },
        { text = "Do the druids help with the animals?", next = "druids" },
        { text = "Have you really never lost an animal?", next = "lost" },
        { text = "Your stables are spotless.", next = "spotless" },
        { text = "How long do hunters leave their beasts?", next = "long", when = { class = "HUNTER" } },
        { text = "Would you stable a ram?", next = "ram", when = { race = "Dwarf" } },
        { text = "What do you feed a nightsaber?", next = "w_feed" },
        { text = "Thank you.", next = "END" },
      },
    },
    strange = {
      lines = { { id = "st_default", text = "A crab from the coast of Darkshore, if you can believe it, that a dwarf hunter swore was the bravest companion he'd ever had. It pinched me every morning for a month, and I grew rather fond of it." } },
      choices = {
        { text = "Every beast deserves a good stable.", next = "BACK", reply = "Even the crabs. Especially the crabs.", fx = { align = { light = 1 } } },
        { text = "Strange beasts don't belong in Darnassus.", next = "BACK", reply = "The crab disagrees. Leaving one, or taking one?", fx = { align = { light = -1 } } },
        { text = "What became of it?", next = "strange_crab" },
        { text = "Let me take this in another direction.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    strange_crab = {
      lines = { { id = "sc_default", text = "The dwarf came back for it, sunburnt and very apologetic, and the crab pinched him too, which pleased me more than it should have. I hear they're in the Barrens now, frightening centaur." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    druids = {
      lines = { { id = "dr_default", text = "When they're not arguing about something in the Arch Druid's tree, yes. A druid in cat's shape can calm a nervous saber faster than I can, and I'm not too proud to ask." } },
      choices = {
        { text = "The druids' wisdom keeps this city whole.", next = "BACK", reply = "They would be the first to remind you of it. Even so, the city stands on their patience as much as on its roots.", fx = { align = { order = 1 } } },
        { text = "A good stable master needs no druid's help.", next = "BACK", reply = "Pride is a poor saddle, friend, and I have been thrown from it before. I will take help from anyone who can calm a frightened cat.", fx = { align = { order = -1 } } },
        { text = "What do they argue about?", next = "druids_argue" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    druids_argue = {
      lines = { { id = "da_default", text = "Whether Teldrassil is growing as it should, mostly, and whether to say so out loud. I keep beasts, not opinions, but I'll tell you that the sabers sleep badly on the nights the Circle argues longest." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "teldrassil" } } } },
    },
    lost = {
      lines = { { id = "lo_default", text = "Never, though I came close once, and I still think about it. A young bear slipped her collar in the night and I found her at dawn halfway up the Temple steps, eating the priestesses' moonberries." } },
      choices = {
        { text = "What did the priestesses say?", next = "lost_priest" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    lost_priest = {
      lines = { { id = "lp_default", text = "Nothing at all, which was far worse than shouting. The next morning there was a basket of moonberries on my stable door with a very short note, and I've double-buckled every collar since." } },
      choices = {
        { text = "What did the note say?", next = "lost_note" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    lost_note = {
      lines = { { id = "ln_default", text = "\"For the bear, so she needn't climb.\" I've never been so thoroughly scolded in my life, and Elune's priestesses did it in seven words." } },
      choices = {
        { text = "A gentle rebuke is still a rebuke. Fair enough.", next = "BACK", fx = { align = { order = 1 } } },
        { text = "The bear earned those berries. Let her climb.", next = "BACK", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    spotless = {
      lines = { { id = "sp_default", text = "They'd better be, with the Cenarion Circle walking past every hour. The druids notice a dirty stall the way a smith notices a bent nail, and they say nothing just as loudly." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    long = {
      lines = { { id = "lg_default", text = "A night, a season, sometimes years. Hunters go to Ashenvale or Feralas and forget there's a wolf in Darnassus who still listens for their step every evening." } },
      choices = {
        { text = "Do the beasts forget them in turn?", next = "long_forget" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    long_forget = {
      lines = { { id = "lf_default", text = "Never. That's the part that troubles me, and why I talk to every one of them every day, so that at least somebody does." } },
      choices = { { text = "I won't leave mine too long. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    ram = {
      lines = { { id = "ra_default", text = "I'd stable a ram if a hunter tamed one, though I'd want a wall of good stone for it, and Darnassus hasn't much stone. Your riding rams go to the stables in Ironforge, I'm afraid; mine are for hunters' companions." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    w_feed = {
      lines = {
        { id = "w_feed_default", text = "Fresh meat from Jaeana's hook, at dusk, never at dawn, and a great deal of it. A saber who eats in the morning sleeps all day and prowls all night, and the Enclave druids complain of the yowling." },
      },
      choices = {
        { text = "Do the druids' cats eat here too?", next = "w_feed2" },
        { text = "Jaeana must love your custom.", next = "BACK", reply = "She does, and she charges me accordingly. A saber's appetite is a fisherman's fortune." },
      },
    },
    w_feed2 = {
      lines = {
        { id = "w_feed2_default", text = "The druids in cat form? They would never admit it, but I have seen a sleek black one sitting very politely outside the meat store on a cold night, and I have never once turned her away. Neither of us mentions it the next morning." },
        { id = "w_feed2_w1", when = { class = "DRUID" }, text = "You are of the claw yourself, I think. If you are ever hungry in that shape, the store door is on the left, and I keep the good cuts at the back." },
      },
      choices = {
        { text = "A stable master's discretion.", next = "BACK", fx = { trait = { discreet = 1 } } },
        { text = "I'd like to talk about something else, Alassin.", next = "BACK" },
      },
    },
  },

  topics = {
    advice = { { id = "tp_ad", text = "Visit your beasts. They don't count the days, but they feel every one." } },
    teldrassil = { { id = "tp_teldrassil", text = "The tree we live on, and the druids' constant worry. My sabers don't care, so long as it keeps the rain off." } },
    _none = { { id = "tp_none", text = "I keep beasts, not gossip. Ask someone with fewer stalls to muck." } },
  },
}

---------------------------------------------------------------------------
-- Elissa Dumas (portal trainer)
---------------------------------------------------------------------------
P:NPC {
  key = "elissa_dumas", id = TODO_NPC("Elissa Dumas"), name = "Elissa Dumas", title = "Portal Trainer",
  bible = "bibles/darnassus_folk.md", role = "trainer", tier = "service",
  communities = { "darnassus" }, temper = { "brisk", "wry" }, values = { "learned", "practical" },
  notices = { "class", "race" },

  impression = {
    first = "She guards her tongue only while the priestesses are in earshot.",
    third = "{name} met Elissa Dumas, the human mage who teaches Portal: Darnassus in the Temple of the Moon.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Oh, it's you! Speak as loud as you like; I'll tell the priestesses you're with me." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Speak quietly. The priestesses frown, and I frown with them." },
    { id = "g_hello", text = "Oh, hello, and do speak quietly, because the priestesses frown at anything louder than a prayer." },
    { id = "g_back", when = { metBefore = true }, text = "Still in one piece, I see, which is a good start for anyone studying portals." },
  },

  notice = {
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "You've no idea how nice it is to see a fellow student of the arcane in a city that thinks we're one step from a satyr." },
    { id = "n_human", cat = "race", when = { race = "Human" },
      text = "Another human! Where are you from? I'm Stormwind born, though I've been here long enough that I've started to sleep through the day." },
  },

  start = "hello",
  nodes = {
    ed_anchor = {
      big = true,
      lines = { { id = "eda_default", text = "Under the tree, near the Temple, in a circle the priestesses agreed to only after I promised it would never be used during prayer, which in this city is most of the time. I'd ask you to keep that promise too, because it was very hard to win and would be very easy to lose." } },
      choices = {
        { text = "I'll keep it, Elissa. Their trust matters.", next = "BACK", reply = "My thanks, then. I'll tell the sisters a mage gave me {g:his|her} word, and they'll pretend not to be pleased.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Their rules seem foolish for a doorway.", next = "BACK", reply = "Foolish, until you remember that a doorway is how the Legion came in last time.", fx = { align = { honor = -1 } } },
        { text = "How did you win their agreement?", next = "ed_anchor2" },
      },
    },
    ed_anchor2 = {
      lines = { { id = "eda2_default", text = "Three winters of tea with the priestesses, and one very long evening explaining that a portal folds this world onto itself and calls nothing in from outside it. I think it was the tea that did it in the end." } },
      choices = { { text = "Let's speak of something else, Elissa.", next = "BACK" } },
    },
    ed_nelf = {
      big = true,
      lines = { { id = "edn_default", text = "They watch you more, I'm afraid, because a human mage is a guest who doesn't know any better, and a kaldorei mage is a child of the city who should. I've seen how the sisters look at the few of you who come to me, and I'd ask you to be braver than I've ever had to be." } },
      choices = {
        { text = "Portal magic needs careful study.", next = "BACK", reply = "Careful and slow. Three winters to learn one anchor.", fx = { align = { order = 1 } } },
        { text = "Portals are just a mage's shortcut.", next = "BACK", reply = "Then walk to Stormwind.", fx = { align = { order = -1 } } },
        { text = "I'll show them the arcane can be kept gently.", next = "BACK", reply = "Manage that and you'll have done more for mages in this city than I have in all my years here.", fx = { align = { order = 1 } } },
        { text = "Let them watch. I won't hide what I am.", next = "BACK", reply = "Good, though hide it a little during prayers, for my sake if not for theirs.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else, Elissa.", next = "BACK" },
      },
    },
    ed_gnome = {
      lines = { { id = "edg_default", text = "Mind them? They're fascinated, in a frightened sort of way, because a gnome mage looks to them like a child holding a lit lamp in a hayloft. Keep your sleeves tidy and your voice low, and you'll find them kinder than they look." } },
      choices = { { text = "Let me ask you about something else, Elissa.", next = "BACK" } },
    },
    ed_dumas = {
      lines = { { id = "edd_default", text = "Everyone asks, and the honest answer is that Dumas is a common enough name in Stormwind. He did once write to me, though, to say I should be wary of magic, which I've decided to take as family feeling." } },
      choices = { { text = "Let me take this another way, Elissa.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    ed_nonmage = {
      lines = { { id = "ednm_default", text = "Oh, I could, but I'm afraid I'm not allowed to. You see, every portal I open here is counted by the Temple. If you've silver for the fare, though, the boat from Auberdine sails to Menethil, and the sea air is very good for you, or so everyone tells me who's never been seasick." } },
      choices = { { text = "I have another question for you, Elissa.", next = "BACK" } },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "Elissa Dumas. I teach mages to open a portal to Darnassus, which is a useful thing to know and a difficult thing to learn. If you're not a mage, I'm afraid I can't do much for you except talk." },
        { id = "h_mage_low", when = { class = "MAGE", maxLevel = 39 },
          text = "You're a mage, but a young one. Come back when you've more power in your hands, and I'll teach you to fold the world between here and wherever you're standing." },
        { id = "h_mage", when = { class = "MAGE", minLevel = 40 },
          text = "You're seasoned enough now, mage. Portals are a matter of precision, so if your mind wanders while you cast, you'll end up somewhere you'd rather not." },
      },
      again = {
        { id = "h_again", text = "Is there anything else? Ask it quietly, if you would." },
        { id = "h_again2", text = "Softly, though, because the sisters have very good ears." },
        { id = "h_again3", text = "I don't get many visitors who want to talk about anything but the moon, so please, stay." },
      },
      choices = {
        { text = "Teach me the portal.", next = "BUSINESS", when = { class = "MAGE" } },
        { text = "How does a human mage end up living here?", next = "why" },
        { text = "How do the elves treat a mage?", next = "elves" },
        { text = "How does a portal actually work?", next = "portal" },
        { text = "The priestesses keep a close eye on you.", next = "watched" },
        { text = "Where does a mage train in this city?", next = "train", when = { class = "MAGE" } },
        { text = "I'm Stormwind born as well.", next = "stormwind", when = { race = "Human" } },
        { text = "Where does the Darnassus anchor lie, Elissa?", next = "ed_anchor", when = { class = "MAGE", minLevel = 30 } },
        { text = "I'm kaldorei and a mage. Do they watch me too?", next = "ed_nelf", when = { race = "NightElf", class = "MAGE" } },
        { text = "Do the elves mind gnome mages as well?", next = "ed_gnome", when = { race = "Gnome", class = "MAGE" } },
        { text = "Are you any relation to Maginor Dumas?", next = "ed_dumas" },
        { text = "Could you send me home through a portal?", next = "ed_nonmage", when = { ["not"] = { class = "MAGE" } } },
        { text = "Thank you.", next = "END" },
      },
    },
    why = {
      lines = { { id = "wh_default", text = "The Alliance needs its mages able to reach every capital, and the kaldorei won't teach the arcane, so someone had to come. I volunteered before I understood how quiet it would be." } },
      choices = {
        { text = "Do you regret it?", next = "why_regret" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    why_regret = {
      lines = { { id = "wr_default", text = "On the long nights, a little, when there's no one to argue theory with but the owls. But the city is beautiful in a way Stormwind never tried to be, and I've learned more about patience here than in ten years of study." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    elves = {
      lines = { { id = "el_default", text = "Politely, and with great care, the way you'd treat a guest who's brought a lit torch to a library. After what their own mages did to them long ago, I can't really blame them." } },
      choices = {
        { text = "They're right to be wary of the arcane.", next = "BACK", reply = "Finally, someone understands. I came here to learn the gateways, not to repeat my forebears' arrogance, and they remember far better than I do.", fx = { align = { order = 1 } } },
        { text = "The arcane is a tool. Their fear is old superstition.", next = "BACK", reply = "Careful saying that too loudly in this city. Their fear has ten thousand years behind it and a whole sunken continent to show for it.", fx = { align = { order = -1 } } },
        { text = "What did their mages do?", next = "elves_highborne" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    elves_highborne = {
      lines = { { id = "eh_default", text = "Their Highborne drew on the Well of Eternity until they called the Burning Legion into the world, and when the Well was destroyed it tore their continent apart. So when I light a candle with a cantrip, you'll understand why the room goes quiet." } },
      choices = {
        { text = "And yet you still practise it here.", next = "elves_still" },
        { text = "I have another question for you.", next = "BACK", fx = { learn = { "highborne" } } },
      },
    },
    elves_still = {
      lines = { { id = "es_default", text = "Carefully, and only what I'm here to teach, and never after dark when the priestesses are at prayer. Dalaran would call that timid; I call it being a good guest in a house that's already burned down once." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "dalaran" } } } },
    },
    portal = {
      lines = { { id = "po_default", text = "You hold two places in your mind at once, very precisely, and persuade the world that the distance between them is a mistake. The world is stubborn about distance, which is why it takes so long to learn." } },
      choices = {
        { text = "What happens if you get it wrong?", next = "portal_wrong" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    portal_wrong = {
      lines = { { id = "pw_default", text = "Usually nothing, and you're left standing in a circle of sparks feeling foolish. Occasionally you arrive somewhere close to where you meant, like the bottom of the moonwell, and the priestesses never quite forget it." } },
      choices = {
        { text = "That sounds like experience talking.", next = "portal_well" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    portal_well = {
      lines = { { id = "pwe_default", text = "I'm not going to answer that, and I'd thank you not to ask anyone else either. The water was very cold, and very holy, and I was very sorry." } },
      choices = { { text = "Your secret's safe with me. Something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    watched = {
      lines = { { id = "wa_default", text = "Close as a hawk, and I don't hold it against them; I'd watch me too. One of the older sisters prays every time I pass her, and I've decided to take it as a blessing." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    train = {
      lines = { { id = "tr_default", text = "Nowhere, except with me, and I only teach the one spell. For everything else you'll want Stormwind's Mage Quarter or the gnomes in Ironforge, and the boat from Auberdine will carry you to Menethil if you don't mind the long way round." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    stormwind = {
      lines = { { id = "sw_default", text = "Are you! Then tell me the canals still smell the same and the Mage Quarter's still arguing with the Cathedral, and don't tell me anything sad. I've heard there's still no word of the king, and that's enough sadness for one letter home." } },
      choices = {
        { text = "Stormwind's strong. Bolvar holds it well.", next = "BACK", fx = { align = { honor = 1 } } },
        { text = "It's rotting from within, if you ask me.", next = "BACK", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK", fx = { affinity = 1, learn = { "bolvar" } } },
      },
    },
  },

  topics = {
    highborne = { { id = "tp_highborne", text = "The kaldorei mages who brought the Legion down on the world. Every elf in this city remembers it when they look at me." } },
    dalaran = { { id = "tp_dalaran", text = "Where the real mages train, or trained, before the north went bad. I'd give a great deal to see its libraries again." } },
    advice = { { id = "tp_ad", text = "Know exactly where you mean to arrive before you leave. It's good advice for portals and for most other things." } },
    _none = { { id = "tp_none", text = "I'm afraid I don't know. I've been in this temple so long I've lost track of the world outside it." } },
  },
}

---------------------------------------------------------------------------
-- Lairn (banker)
---------------------------------------------------------------------------
P:NPC {
  key = "lairn", id = TODO_NPC("Lairn"), name = "Lairn", title = "Banker",
  bible = "bibles/darnassus_folk.md", role = "banker", tier = "service",
  communities = { "darnassus" }, temper = { "precise", "calm" }, values = { "careful", "honest" },
  notices = { "purse" },

  impression = {
    first = "A shield with an orc's axe in it still unsettles him.",
    third = "{name} met Lairn, a banker of Darnassus.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Welcome back, friend. Your belongings are exactly as you left them." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Welcome to the vaults. Your belongings are safe. That is all." },
    { id = "g_hello", text = "Welcome to the vaults. Your belongings will be safe here for as long as you like." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back. Your vault is exactly as you left it." },
  },

  notice = {
    { id = "n_rich", cat = "purse", when = { money = { min = 1000000 } },
      text = "Your purse hangs heavy, friend, and Darnassus has thieves of its own. I'd suggest leaving some of it in our vault." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "I am Lairn, a keeper of the vaults. What you leave in the vaults of the Temple Gardens stays exactly where you put it, and no one but you will ever lay a hand on it." },
        { id = "h_rogue", when = { class = "ROGUE" },
          text = "I am Lairn, a keeper of the vaults, and I notice you looked at the locks before you looked at me. They're very good locks, and I'd rather you didn't test them." },
      },
      again = {
        { id = "h_again", text = "I can count and listen at the same pace." },
        { id = "h_again2", text = "Is there some other matter of your account, or shall I close the ledger for now?" },
        { id = "h_again3", text = "Take your time. I'll finish this column while you think." },
      },
      choices = {
        { text = "Have you ever made a mistake in your ledger?", next = "ln_err" },
        { text = "I'd like to see my vault.", next = "BUSINESS" },
        { text = "What do the kaldorei keep in vaults?", next = "keep" },
        { text = "Is anything in the vaults ever trouble?", next = "name" },
        { text = "You count very slowly.", next = "slow" },
        { text = "What use is gold to the kaldorei?", next = "gold" },
        { text = "Has anyone ever tried to rob you?", next = "robbed", when = { class = "ROGUE" } },
        { text = "Do you deal with the banks of Ironforge?", next = "ironforge", when = { race = { "Dwarf", "Gnome" } } },
        { text = "What is the oldest thing in the vaults?", next = "w_oldest" },
        { text = "Thank you.", next = "END" },
      },
    },
    ln_err = {
      lines = {
        { id = "ln_err_l1", narr = "He sets his quill down very carefully.", text = "Once, in my first season in these vaults. The column was off by a single copper, and I sat with it for three nights before I found the cause: a druid had paid me with an acorn he had painted brown. I keep the acorn still." },
      },
      choices = {
        { text = "What do you keep the acorn for?", next = "ln_er_acorn" },
        { text = "Did the druid ever pay the copper?", next = "ln_er_paid" },
        { text = "Three nights well spent. A ledger must be exact.", next = "ln_er_exact", fx = { align = { order = 1 } } },
        { text = "One copper isn't worth three nights' sleep.", next = "ln_er_sleep", fx = { align = { order = -1 } } },
        { text = "There's another matter I'd ask about.", next = "BACK" },
      },
    },
    ln_er_acorn = {
      lines = { { id = "ln_er_acorn_l1", text = "To remind me that the error is never where you are looking, and that it is usually painted to look like something else. It sits in my drawer beside the inkwell, and I look at it every morning before I open the ledger." } },
      choices = {
        { text = "A wise reminder.", next = "BACK", reply = "A humbling one, which is better.", fx = { affinity = 1 } },
        { text = "Let's speak of other things.", next = "BACK" },
      },
    },
    ln_er_paid = {
      lines = { { id = "ln_er_paid_l1", text = "He did, a year later, with a real copper and a very sincere apology. He had spent most of that year in bear form and had quite forgotten. I wrote that in the ledger as well, under remarks." } },
      choices = {
        { text = "Your ledgers must make good reading.", next = "BACK", reply = "They are not meant to, but some pages do.", fx = { affinity = 1 } },
        { text = "Something else, Lairn.", next = "BACK" },
      },
    },
    ln_er_exact = {
      lines = { { id = "ln_er_exact_l1", text = "Thank you. People think a copper is nothing, but a vault is trusted only because nothing in it is ever wrong. If I let one copper go, I have told every depositor that their gold is only nearly safe." } },
      choices = {
        { text = "Nearly safe isn't safe at all.", next = "BACK", reply = "Exactly so. You would make a decent banker.", fx = { affinity = 1 } },
        { text = "I have another question.", next = "BACK" },
      },
    },
    ln_er_sleep = {
      lines = { { id = "ln_er_sleep_l1", narr = "He considers this with every sign of patience.", text = "That is kindly meant, and perhaps you are right that I value sleep less than I should. But I slept very well on the fourth night, and I would not trade that night for the other three." } },
      choices = {
        { text = "Then it was worth it, for you.", next = "BACK", reply = "For me, yes. I would not ask it of you.", fx = { affinity = 1 } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    keep = {
      lines = { { id = "ke_default", text = "Less gold than the humans do, and more memories: a letter from someone lost at Hyjal, a glaive from the War of the Ancients, seeds from a tree that no longer grows. Those are the things I'm most careful with." } },
      choices = {
        { text = "Memories are worth more than gold.", next = "BACK", reply = "You understand my trade better than most who come to my counter. I will keep yours as carefully as my own.", fx = { align = { light = 1 } } },
        { text = "Gold buys new memories. I'll keep the coin.", next = "BACK", reply = "As you wish, and your coin will be safe with me. Only do not be surprised one day when you find you wish you had kept something else.", fx = { align = { light = -1 } } },
        { text = "Do the owners ever come back for them?", next = "keep_return" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    keep_return = {
      lines = { { id = "kr_default", text = "Some come every year on the same night, open the box, look, and close it again without taking anything. Others haven't come in centuries, and I keep their boxes dusted regardless." } },
      choices = {
        { text = "A vault is a promise kept.", next = "BACK", reply = "It is. I keep every one.", fx = { align = { honor = 1 } } },
        { text = "A vault just hides things from thieves.", next = "BACK", reply = "And from you, if you speak like one.", fx = { align = { honor = -1 } } },
        { text = "And the seeds? Couldn't the druids plant them?", next = "keep_seeds" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    keep_seeds = {
      lines = { { id = "ks_default", text = "The druids have asked, very politely, more than once. The owner says they're to be planted when there's somewhere fit to plant them, and she hasn't decided that Teldrassil is that place yet." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "teldrassil" } } } },
    },
    name = {
      lines = { { id = "na_default", text = "Magical things, mostly, deposited unwrapped by people in a hurry. I once sat up all night watching a wand hum in its box, and Garryeth, who keeps the vaults with me, still tells the story at every opportunity." } },
      choices = {
        { text = "What else does Garryeth say about you?", next = "name_garryeth" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    name_garryeth = {
      lines = { { id = "ng_default", text = "That I'm unsettled by a shield with an orc's axe still stuck in it, which is true, and that I talk to it, which is a lie. I only told it to stay where it was, once, very quietly." } },
      choices = {
        { text = "What is it about that shield that troubles you?", next = "name_shield" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    name_shield = {
      lines = { { id = "ns_default", text = "Look at the bite in the rim. Someone held that shield while the axe went into it, and I don't know if they lived. The owner wants it kept exactly as it was, and I understand that, but I'd rather the vault held gold." } },
      choices = {
        { text = "It should be kept. Let it remind us of the war.", next = "BACK", fx = { align = { honor = 1 } } },
        { text = "Pull the axe out and let it be forgotten.", next = "BACK", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK", fx = { learn = { "warsong" } } },
      },
    },
    slow = {
      lines = { { id = "sl_default", text = "Slowly, and never once wrong, which Idriana cannot say however quickly she counts. A banker who is quick is only a banker who will be counting again tomorrow." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    gold = {
      lines = { { id = "go_default", text = "More each year, since the Alliance came and the dwarves and humans brought their markets with them. We traded in favours and service for a very long time, and some of the older kaldorei still find coin a little vulgar." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    robbed = {
      lines = { { id = "ro_default", text = "Once, a long time ago, and the Sentinels found him before he'd reached the bridge. The vaults are guarded by more than locks, and I'll leave you to wonder what the rest is." } },
      choices = { { text = "I wasn't asking for a reason. Something else.", next = "BACK" } },
    },
    ironforge = {
      lines = { { id = "if_default", text = "By letter, and very carefully, for their bankers count even more slowly than I do, which I had not thought possible. What you leave in Ironforge's vaults you can reach from mine, so long as you're patient." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    w_oldest = {
      lines = {
        { id = "w_oldest_default", text = "A small box of carved bone, deposited the night the city opened its doors, by a priestess who has never come back to it. I do not know what is inside, and every year on the same night I check that the seal is unbroken." },
      },
      choices = {
        { text = "Do you know who she was?", next = "w_oldest2" },
        { text = "Is the priestess still alive?", next = "w_oldest2" },
      },
    },
    w_oldest2 = {
      lines = {
        { id = "w_oldest2_default", text = "Her name is in the ledger, and I will not say it, because a banker who speaks of what is in his care is no banker at all. I will only say that the Temple tells me she still lives, in Ashenvale, and that pleases me more than I can explain." },
      },
      choices = {
        { text = "A vault should keep its secrets.", next = "BACK", fx = { align = { order = 1 } }, reply = "It should, and mine shall, for as long as I keep the keys." },
        { text = "Someone should tell her it's waiting.", next = "BACK", fx = { align = { order = -1 } }, reply = "Perhaps someone will. It will not be me, though I should be glad of it." },
        { text = "Can we turn to something else, Lairn?", next = "BACK" },
      },
    },
  },

  topics = {
    advice = { { id = "tp_ad", text = "Leave what you can't afford to lose with us before you go to Ashenvale. The orcs don't return what they take." } },
    background = { { id = "tp_bg", text = "The vaults are mine to keep, with Garryeth and Idriana. I count slowly and I'm never wrong, and that's all a banker should be." } },
    _none = { { id = "tp_none", text = "That isn't in any ledger of mine, I'm afraid." } },
  },
}

---------------------------------------------------------------------------
-- Landria (bow merchant)
---------------------------------------------------------------------------
P:NPC {
  key = "landria", id = TODO_NPC("Landria"), name = "Landria", title = "Bow Merchant",
  bible = "bibles/darnassus_folk.md", role = "vendor", tier = "service",
  communities = { "darnassus" }, temper = { "cheerful", "proud" }, values = { "craft", "practical" },
  notices = { "class" },

  impression = {
    first = "She judges customers by how they hold a bowstring.",
    third = "{name} met Landria, who sells bows and arrows in Darnassus.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Come, friend! Try this one; I made it thinking of your arm." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Try the draw, if you like. Then pay." },
    { id = "g_hello", text = "Come, come, try the draw on any of them. You'll know the right one when it fights back a little." },
    { id = "g_back", when = { metBefore = true }, text = "Ishnu-alah! Did the last bow treat you well?" },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = { "HUNTER", "WARRIOR", "ROGUE" } },
      text = "You've calluses where an archer has them. Good; then I can show you the better stock." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "Landria, and these are the finest bows in Darnassus, though Jeena in Dolanaar would argue that. Every one is cut from wood the forest gave up freely, and every one shoots true." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "A hunter! Then you'll want to try the long yew at the end of the rack, and then you'll want to tell me why it's wrong for you, and then we'll find the right one." },
      },
      again = {
        { id = "h_again", text = "Try another bow while you think." },
        { id = "h_again2", text = "Watch the strings on that rack as you lean." },
        { id = "h_again3", text = "String that one properly while you ask, if you would." },
      },
      choices = {
        { text = "Where do you get the feathers for your arrows?", next = "ld_feather" },
        { text = "Show me your bows.", next = "BUSINESS" },
        { text = "Wood the forest gave up freely?", next = "wood" },
        { text = "Bow or gun, which is better?", next = "guns" },
        { text = "Who's this Jeena?", next = "jeena" },
        { text = "You're watching how I hold the bow.", next = "judge" },
        { text = "What arrows for a long hunt?", next = "arrows", when = { class = "HUNTER" } },
        { text = "I'll keep my gun, thanks.", next = "dwarf", when = { race = { "Dwarf", "Gnome" } } },
        { text = "What's the best bow you ever made?", next = "w_best" },
        { text = "Thank you.", next = "END" },
      },
    },
    ld_feather = {
      lines = {
        { id = "ld_feather_l1", narr = "She fans out a handful of grey and white feathers.", text = "Owl feathers, from the great owls that nest in the high boughs of Teldrassil. I only take the ones the birds let fall, and I climb for them myself every morning, which is why my knees feel older than the rest of me." },
      },
      choices = {
        { text = "Owl feathers, not hawk? Is there a difference?", next = "ld_fe_owl" },
        { text = "Don't the owls mind you climbing about?", next = "ld_fe_mind" },
        { text = "Only the fallen ones. That's the right way to do it.", next = "ld_fe_fallen", fx = { align = { light = 1 } } },
        { text = "It'd be quicker to shoot a few owls and pluck them.", next = "ld_fe_shoot", fx = { align = { light = -1 } } },
        { text = "I'd like to ask about something different.", next = "BACK" },
      },
    },
    ld_fe_owl = {
      lines = { { id = "ld_fe_owl_l1", text = "An owl's feather is made to be silent, so an arrow fletched with it barely whispers on the way to its mark. A hawk feather sings, and a nightsaber hears it singing long before it arrives." } },
      choices = {
        { text = "A silent arrow. I like that.", next = "BACK", reply = "So does every hunter in Darnassus, which is why I'm never short of customers.", fx = { affinity = 1 } },
        { text = "Something else, Landria.", next = "BACK" },
      },
    },
    ld_fe_mind = {
      lines = { { id = "ld_fe_mind_l1", text = "One of them does, a great grey matron in the bough above the Cenarion Enclave. She has knocked me off my branch twice with a wing, and I've decided we have an understanding: I stay away from her nest, and she lets me live." } },
      choices = {
        { text = "That sounds like a fair bargain.", next = "BACK", reply = "Fair, though she drives a harder one than any merchant.", fx = { affinity = 1 } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    ld_fe_fallen = {
      lines = { { id = "ld_fe_fallen_l1", text = "Then we understand each other. The forest gave us everything we have here, and I'd like to think a bow fletched with stolen feathers would shoot crooked out of pure shame. Perhaps it wouldn't, but I'd know, and I'd never sell it." } },
      choices = {
        { text = "Your bows shoot true for a reason.", next = "BACK", reply = "Several reasons, but that one's my favourite.", fx = { affinity = 1 } },
        { text = "Another question, then.", next = "BACK" },
      },
    },
    ld_fe_shoot = {
      lines = { { id = "ld_fe_shoot_l1", narr = "Her cheerful face goes very still.", text = "Say that a little louder and a Sentinel will gladly show you how it feels to be fletched. The owls watch over Teldrassil as we do, and anyone who shoots one for its feathers will never buy a bow in this city again." } },
      choices = {
        { text = "It was only a thought. Forget it.", next = "BACK", reply = "I'll try. The owls may not.", fx = { affinity = 1 } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    wood = {
      lines = { { id = "wo_default", text = "Fallen limbs, and branches the druids say the trees can spare, and never a living trunk. It makes for fewer bows than I'd like, but I sleep well, and so do the trees." } },
      choices = {
        { text = "A bow from fallen wood honors the tree.", next = "BACK", reply = "It does. We never cut a living branch.", fx = { align = { light = 1 } } },
        { text = "Any wood will make a bow.", next = "BACK", reply = "Not in Teldrassil it won't.", fx = { align = { light = -1 } } },
        { text = "How do the druids decide?", next = "wood_druids" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    wood_druids = {
      lines = { { id = "wd_default", text = "They walk the groves after a storm and listen, and then they tie a ribbon round the branches I may take. Sometimes I wait a whole season for a single ribbon, and sometimes a gale gives me a year's wood in a night." } },
      choices = {
        { text = "Couldn't you simply cut what you need?", next = "wood_cut" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    wood_cut = {
      lines = { { id = "wc_default", text = "Easily, and I'd have twice the stock and half the customers, because every kaldorei who bought from me would know. That's how the orcs in Ashenvale get their wood, and look what it's made of them." } },
      choices = {
        { text = "Then wait for the ribbons. It's the right way.", next = "BACK", fx = { align = { light = 1 } } },
        { text = "A bow in hand defends the forest. Cut what you need.", next = "BACK", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK", fx = { learn = { "warsong" } } },
      },
    },
    guns = {
      lines = { { id = "gu_default", text = "Ask a dwarf and you'll hear one answer, ask me and you'll hear another. A gun is loud and a bow is quiet, and in a forest at war, quiet keeps you alive." } },
      choices = {
        { text = "A bow, then. Silence is a weapon.", next = "BACK", reply = "A Sentinel's sense. I will see you fitted with a bow worth trusting. Let the enemy wonder where the arrows come from.", fx = { align = { order = 1 } } },
        { text = "Give me the gun. Let them hear me coming.", next = "BACK", reply = "Loud, fine, but be quick as well, friend. In Ashenvale, whatever hears you coming usually gets there first.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    jeena = {
      lines = { { id = "je_default", text = "Jeena Featherbow sells bows in Dolanaar to the young ones fresh out of Shadowglen, and she's very good, for a village bowyer. She'd say I'm very good for a city one, so we're even." } },
      choices = {
        { text = "So which of you is better?", next = "jeena_better" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    jeena_better = {
      lines = { { id = "jb_default", text = "I am, obviously, and she'd say the same of herself with exactly as much conviction. We send each other one bow every year to criticise, and I spend most of the spring writing my letter." } },
      choices = { { text = "That's a friendly rivalry. Something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    judge = {
      lines = { { id = "ju_default", text = "Of course I am! The way someone holds a bowstring tells me more than anything they could say, whether they're patient, whether they flinch, and whether they've been taught by somebody who didn't know what they were doing." } },
      choices = {
        { text = "And what does mine tell you?", next = "judge_mine" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    judge_mine = {
      lines = {
        { id = "jm_default", text = "That you pull with your shoulder, not your back, and you'll feel it by evening. Draw from here, between the blades, and let the string go as if you'd forgotten you were holding it." },
        { id = "jm_hunter", when = { class = "HUNTER" }, text = "That you've shot a good deal and been corrected very little. You've a fine eye and a lazy elbow, and the elbow's the easier one to fix." },
      },
      choices = { { text = "I'll practise, I promise. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    arrows = {
      lines = { { id = "ar_default", text = "Sharp ones, and a great many of them, since you'll lose half to the brush and break a quarter on bone. Carry twice what you think you'll need and you'll come home with a few to spare." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    dwarf = {
      lines = { { id = "dw_default", text = "Very well, I'll sell you the shot for it and say nothing about the noise, which costs me a great deal. If you ever want to try a bow, the short ash on the left is forgiving, even to a rifleman." } },
      choices = { { text = "Maybe one day, Landria. Something else.", next = "BACK" } },
    },
    w_best = {
      lines = {
        { id = "w_best_default", text = "A short bow of old ash, for a Sentinel captain at Astranaar, and I took a whole season over the curve. She sent it back a year later with a single crack along the grip and a note saying it had saved her life eleven times and could I please mend it." },
      },
      choices = {
        { text = "Could you?", next = "w_best2" },
        { text = "Eleven times is a good record.", next = "BACK", reply = "No bowyer could hope for better praise, and I have never had any. I still read that note more often than I should." },
      },
    },
    w_best2 = {
      lines = {
        { id = "w_best2_default", text = "No. A cracked bow is finished, however much you love it, and I wrote back to say so and made her a new one. She keeps the old one over her bed, I hear, and I am not ashamed to say that pleased me more than any sale." },
        { id = "w_best2_w1", when = { class = "HUNTER" }, text = "You will know that feeling, hunter: a bow you trust is a friend, and you mourn it when it breaks." },
      },
      choices = {
        { text = "Some tools deserve to be remembered.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I'd like to talk about something else, Landria.", next = "BACK" },
      },
    },
  },

  topics = {
    advice = { { id = "tp_ad", text = "Draw from your back, not your arm, and carry more arrows than you think. Everything else is practice." } },
    background = { { id = "tp_bg", text = "I make and sell bows on the Tradesmen's Terrace, from wood the forest can spare. Jeena in Dolanaar thinks hers are better, and she's wrong." } },
    _none = { { id = "tp_none", text = "If it doesn't have a string, I'm the wrong one to ask." } },
  },
}
