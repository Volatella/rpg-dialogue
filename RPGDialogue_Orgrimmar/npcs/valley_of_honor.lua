-- The Valley of Honor: the battlemaster, the riding instructor, the weapon masters,
-- a warrior trainer, the pet trainer and the merchants of bows and guns.
-- Voices: bibles/<key>.md for each.
local P = RPGDialogueAPI:Pack("rpgd.orgrimmar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Brakgul Deathbringer: sends the Horde to Warsong Gulch.
---------------------------------------------------------------------------
P:NPC {
  key = "brakgul", id = TODO_NPC("Brakgul Deathbringer"), name = "Brakgul Deathbringer", title = "Battlemaster",
  bible = "bibles/brakgul.md", role = "soldier", tier = "quest",
  communities = { "orgrimmar" }, temper = { "gruff", "proud" }, values = { "brave", "loyal" },
  notices = { "pvp", "class" },
  impression = {
    first = "He judges everyone by whether they will go to Warsong Gulch.",
    third = "{name} met Brakgul Deathbringer, the battlemaster in Orgrimmar who sends the Horde to fight in Warsong Gulch.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back from the gulch with honor, and I respect that. The night elves know your face now, {class}, and they fear it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Either go to the gulch and earn something, or stop wasting my time with talk." },
    { id = "g_hi", text = "The gulch is always open, and the night elves are always waiting in it. Will you go and earn your honor, or aren't you going?" },
    { id = "g_back", when = { metBefore = true }, text = "Back from the fighting? Either you liked the gulch or you've come to complain about it, and I only listen to one of those." },
    { id = "g_ranked", when = { pvpRank = 6 }, text = "I know that rank, {rank}. You've earned it the hard way, and the Sentinels know your face by now." },
    { id = "g_away", when = { away = 21 }, text = "Gone {away}, and the Outriders lost a stand of timber while you were away. Next time, tell me before you take a holiday." },
  },

  notice = {
    { id = "n_flagged", cat = "pvp", when = { pvpFlagged = true },
      text = "You've already got the scent of a fight on you, I see. Good, because the gulch rewards those who come in hot." },
    { id = "n_druid", cat = "class", when = { race = "Tauren", class = "DRUID" },
      text = "A shapeshifter, and a tauren one, I'd wager. The night elves will hate you twice over, because they think your kind of magic belongs to them." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Brakgul Deathbringer, battlemaster of Orgrimmar. The Warsong Outriders are cutting timber in Ashenvale, the Silverwing Sentinels are trying to stop them, and Warsong Gulch is where the two meet and bleed." },
        { id = "h_low", when = { maxLevel = 9 }, text = "I'm Brakgul Deathbringer, the battlemaster, and you're too green for the gulch yet, {class}. Come back when you've seen a few more fights, and I'll have a place for you." },
        { id = "h_vet", when = { honorKills = { min = 100 } }, text = "Brakgul Deathbringer, and I know your work, because the scouts bring me the names of those who come home bloody. The gulch has room for you again whenever you want it." },
      },
      again = {
        { id = "h_again", text = "The Sentinels aren't going to wait for us, so if there's more, out with it." },
        { id = "h_again2", text = "Quickly, then. Deeds are won in the gulch, not in this valley." },
      },
      choices = {
        { text = "What happens in Warsong Gulch?", next = "gulch" },
        { text = "Who are the Silverwing Sentinels?", next = "sentinels" },
        { text = "Is the war in Ashenvale really about timber?", next = "trees" },
        { text = "My people honor the forest. Why should I fight there?", next = "tauren", when = { race = "Tauren" } },
        { text = "I've bled in that gulch more than once.", next = "veteran", when = { honorKills = { min = 50 } } },
        { text = "Send me to the gulch.", next = "BUSINESS" },
        { text = "Not today, Brakgul.", next = "END" },
      },
    },
    gulch = {
      lines = { { id = "gu_default", text = "Two camps at either end of a narrow valley, and a banner in each one. You steal theirs, you carry it home, and you keep yours from being stolen while you do it, which sounds simple until a night elf comes out of the shadows behind you." } },
      choices = {
        { text = "Who carries the banner?", next = "gulch_carrier" },
        { text = "I'd like to talk about something else, Brakgul.", next = "BACK" },
      },
    },
    gulch_carrier = {
      lines = { { id = "gc_default", text = "Whoever can take the most punishment and still run, so usually a warrior or a druid in bear's hide. The rest of you keep the carrier alive, and if you don't, you'll be running back to fetch the banner yourselves." } },
      choices = {
        { text = "Someone must decide who carries it.", next = "gulch_glory" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    gulch_glory = {
      big = true,
      lines = { { id = "gg_default", text = "Nobody decides, and that's the trouble. Every young grunt wants to carry it home and have his name shouted in the Valley of Strength, and too many die chasing it while the rest sit in camp guarding nothing." } },
      choices = {
        { text = "Glory belongs to the band, not the one holding the banner.", next = "BACK", reply = "Now that's the answer I give them, and they never listen. Bring it home together, and shout together.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Whoever brings it home has earned the shouting.", next = "BACK", reply = "I've buried a lot of young grunts who said that. Earn it, then, but don't die chasing it alone.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    sentinels = {
      lines = { { id = "se_default", text = "Night elves with glaives and owls, most of them women, and they're as hard as any grunt I've trained beside. They think every tree in Ashenvale is a cousin, so when the Outriders cut one, the Sentinels come for the woodcutters." } },
      choices = {
        { text = "Do they spare the woodcutters?", next = "sentinels_mercy" },
        { text = "You sound like you respect them.", next = "elves_op" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    sentinels_mercy = {
      big = true,
      lines = { { id = "sm_default", text = "Some of them do, and some of them leave the peons pinned to a stump for the next crew to find. I'll say this much: they fight for their home, and that makes them worth fighting properly." } },
      choices = {
        { text = "An enemy fighting for home deserves a clean death.", next = "BACK", reply = "Aye, a clean one, and quick. They've earned that, even if they don't give the same.", fx = { align = { light = 1 } } },
        { text = "Pinned peons? Then they get no mercy from me.", next = "BACK", reply = "I can't blame you, and I've felt the same. But fight them properly anyway, because they'll remember it.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    elves_op = {
      lines = { { id = "eo_default", text = "I respect anything that fights that well, but I've trained grunts who think they're demons with pointed ears and grunts who'd rather trade with them than fight. You've met them in the gulch or you will, so where do you stand on the night elves?" } },
      choices = {
        { text = "They're proud, but they fight for home. I respect that.", next = "eo_respect", fx = { affinity = 1, align = { honor = 1 }, opinion = { night_elves = "respect" } } },
        { text = "They murder woodcutters. They deserve what they get.", next = "eo_hate", fx = { align = { honor = -1 }, opinion = { night_elves = "hate" } } },
        { text = "The forest is theirs. We shouldn't be in Ashenvale.", next = "eo_wrong", fx = { affinity = -1, opinion = { ashenvale = "wrong" } } },
        { text = "My people called them friends once. I mourn that.", next = "eo_tauren", when = { race = "Tauren" }, fx = { opinion = { night_elves = "mixed" } } },
        { text = "Can we turn to something else, Brakgul?", next = "BACK" },
      },
    },
    eo_respect = {
      lines = { { id = "eor_default", text = "Good, because a grunt who respects his enemy watches her hands, and the ones who don't come home pinned to stumps." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    eo_hate = {
      lines = { { id = "eoh_default", text = "Then come to the gulch and spend it there. Hate's a fine fuel for a short fight and a poor one for a long war, so don't let it burn out on you." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    eo_wrong = {
      lines = { { id = "eow_default", text = "Tell that to the carpenters building this city. The Warchief tried to trade, and the elves answered with arrows, so the Outriders cut where they must." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    eo_tauren = {
      lines = { { id = "eot_default", text = "Your elders say the same. Perhaps one day the forest will remember it, but today the Sentinels have their glaives out, and they don't ask which tribe you're from." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    trees = {
      big = true,
      lines = { { id = "tr_default", text = "Orgrimmar is built of timber as much as stone, and Durotar doesn't grow any worth cutting. The Warchief would rather trade for it than take it, but the night elves don't trade with orcs. So the Outriders take it, and the gulch decides who keeps it." } },
      choices = {
        { text = "The city needs wood. That's reason enough.", next = "BACK", reply = "For me, and for the Warchief too, though he'd rather trade. Ashenvale has timber to spare.", fx = { align = { order = 1 }, opinion = { ashenvale = "necessary" } } },
        { text = "We should find another way than more war.", next = "BACK", reply = "Find it, then, and I'll be the first to cheer. Until then, the Outriders cut, and we guard them.", fx = { align = { order = -1 }, opinion = { ashenvale = "wrong" } } },
        { text = "Who are the Warsong Outriders?", next = "outriders" },
      },
    },
    outriders = {
      lines = { { id = "ou_default", text = "Wolf riders and woodcutters from the old Warsong clan, the ones who stayed loyal to Grom Hellscream's memory. They work the logging camps in Ashenvale and they fight like their chieftain did, which is to say without stopping." } },
      choices = { { text = "Let's speak of something else, Brakgul.", next = "BACK", fx = { learn = { "warsong" } } } },
    },
    tauren = {
      big = true,
      lines = { { id = "ta_default", text = "I know your people walked with the night elves once, long ago, and I know some of your elders don't like what the Outriders do in that forest. But the Sentinels kill tauren in the gulch the same as orcs, so it seems the forest hasn't chosen you either." } },
      choices = {
        { text = "Then I'll fight, but I'll take only what we need.", next = "BACK", reply = "That's fair, and more than the Outriders ask of themselves. Fight beside us, and take only what we need.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "If they kill tauren, they've chosen their side.", next = "BACK", reply = "They have, and your elders will have to see it someday. Welcome to the gulch, tauren.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    veteran = {
      lines = { { id = "ve_default", text = "That you have; I've seen your name on the lists more times than most. Tell me, then, what's the gulch like now from the inside, and are we winning?" } },
      choices = {
        { text = "We're winning, as long as the carriers keep running.", next = "BACK", fx = { affinity = 2 } },
        { text = "We're losing. Too many glory-hunters, not enough defenders.", next = "BACK", fx = { affinity = 1, trait = { blunt = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I fought my share before the camps and more after them, and now I send the young ones out with what I learned. The name came later, and I didn't choose it." } },
    advice = { { id = "tp_ad", text = "In the gulch, look up. The night elves love their rooftops and their high ground, and the grunt who never looks up gets an arrow in the neck." } },
    _none = { { id = "tp_none", text = "If it isn't in Warsong Gulch, it isn't my business. Ask Runthak; he likes talking more than an orc should." } },
  },
}

---------------------------------------------------------------------------
-- Kildar: the wolf riding instructor.
---------------------------------------------------------------------------
P:NPC {
  key = "kildar", id = TODO_NPC("Kildar"), name = "Kildar", title = "Wolf Riding Instructor",
  bible = "bibles/kildar.md", role = "trainer", tier = "quest",
  communities = { "orgrimmar" }, temper = { "gruff" }, values = { "patient", "proud" },
  notices = { "mount", "race" },
  impression = {
    first = "He has no patience for riders who treat a mount as a tool.",
    third = "{name} met Kildar, who teaches wolf riding in Orgrimmar's Valley of Honor.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "The wolves know your scent now, and they're glad of it, and so am I. Come into the yard, {class}, and give them a scratch." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Near my wolves again? Keep your hands to yourself and away from them; they remember who treats them poorly, and so does their keeper." },
    { id = "g_hi", text = "Easy around the wolves, {class}. They know you're new, and they like to see if you'll flinch, the way any orc would." },
    { id = "g_back", when = { metBefore = true }, text = "The wolves remember you. That's either a good thing or a bad one, depending on how you smelled last time." },
    { id = "g_mounted", when = { mounted = true }, text = "Off the beast before you come into my yard, if you please. The wolves don't like strangers riding in on their own territory." },
  },

  notice = {
    { id = "n_mount", cat = "mount", when = { mounted = true },
      text = "Your seat's too far back, and your mount knows it, even if you don't. Lean in when you ride and you'll both be happier." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren in a riding yard! I've never found a wolf that'll carry one of you, and believe me, I've asked them." },
  },

  start = "hello",
  nodes = {
    w2mywolf = {
      lines = { { id = "w2mw_default", text = "An old grey bitch called Ash, who carried me across the Barrens when the Horde first marched and is too stiff now to carry anyone. She lies by the gate of the yard and bites any young wolf that forgets its manners." } },
      choices = {
        { text = "Do you still ride her?", next = "w2mywolf2" },
        { text = "So she teaches as well as you do.", next = "BACK", reply = "Better, some days. The pups listen to her far more than to me." },
        { text = "Let me ask you about something else, Kildar.", next = "BACK" },
      },
    },
    w2mywolf2 = {
      lines = {
        { id = "w2mw2_orc", when = { race = "Orc" }, text = "Once a year, a slow walk to the Southfury and back, and she sulks for days if I miss it. You've wolf-riders in your blood, so you'll know you don't put down a wolf like that; you let her decide when she's done." },
        { id = "w2mw2_default", text = "Once a year, a slow walk to the Southfury and back, and she sulks for days if I miss it. A wolf like that decides for herself when she's done, and I'll not take that from her." },
      },
      choices = { { text = "She's earned that.", next = "BACK" }, { text = "Let me take this in another direction.", next = "BACK" } },
    },
    kd_ogunaro = {
      lines = { { id = "kd_ogunaro_l", text = "Bigger by half, because Ogunaro breeds them from the best of the wolves that came over with the Frostwolves. A wild Durotar wolf is lean and mean, and one of Ogunaro's is lean and mean and twice the size." } },
      choices = {
        { text = "How does he choose which to breed?", next = "kd_ogunaro2" },
        { text = "I'd hate to meet one in the dark.", next = "BACK", reply = "So would I, and I raised half of them." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    kd_ogunaro2 = {
      lines = { { id = "kd_ogunaro2_l", text = "By temper first and size second, because a big wolf that won't listen is just a big problem. He sends me the pups when they're ready, and I find out which ones will carry a rider and which ones will carry a grudge." } },
      choices = {
        { text = "And the ones with a grudge?", next = "BACK", reply = "They go to the hunters, who don't mind a wolf with opinions. Everyone gets the wolf they deserve, in the end.", fx = { affinity = 1 } },
        { text = "Let's speak of something else, Kildar.", next = "BACK" },
      },
    },
    kd_hard = {
      lines = { { id = "kd_hard_l", text = "Learning that the wolf decides where the ground is safe. A rider who pulls against his wolf on a rocky slope ends up on the rocks, because the wolf can feel the footing and he can't." } },
      choices = {
        { text = "So you have to trust the beast.", next = "kd_hard2" },
        { text = "A rider should always be in control.", next = "kd_hard2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    kd_hard2 = {
      lines = { { id = "kd_hard2_l", text = "You lead, and he chooses the footing, and the two of you argue about everything else. That's how the Frostwolves rode, and it's how Thrall rides, and I've never seen him fall off yet." } },
      choices = {
        { text = "Then I'll learn to listen to the wolf.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Kildar, and I teach riding. A wolf will carry you through the Barrens at a run and fight beside you when you get there, but only if you learn to sit on him properly first." },
        { id = "h_young", when = { maxLevel = 39 }, text = "I'm Kildar, and I teach riding, but you're not ready for a wolf yet, {class}, because you'd fall off at the first gallop, so come back when you've got some seasons behind you." },
        { id = "h_orc", when = { race = "Orc" }, text = "Kildar, and you've got the look of an orc whose grandfather rode to war. The wolves can smell it, I swear, so let's see whether you've got his seat as well." },
      },
      again = {
        { id = "h_again", text = "Those wolves are getting restless, so let's not keep them long." },
        { id = "h_again2", text = "Don't mind the growling; it's the black one in the end pen, and he growls at me too." },
      },
      choices = {
        { text = "What happens to a wolf too old to ride?", next = "ki_old" },
        { text = "How did orcs come to ride wolves?", next = "wolves" },
        { text = "What does it take to learn riding?", next = "learn" },
        { text = "I'd like a wolf of my own someday.", next = "buy" },
        { text = "Would you teach a Forsaken to ride, Kildar?", next = "forsaken", when = { race = "Scourge" } },
        { text = "I'm ready to learn.", next = "BUSINESS", when = { minLevel = 40 } },
        { text = "Ogunaro's wolves seem bigger than the ones in Durotar.", next = "kd_ogunaro" },
        { text = "What's the hardest part of riding a wolf?", next = "kd_hard" },
        { text = "Do you have a wolf of your own?", next = "w2mywolf" },
        { text = "Farewell, Kildar.", next = "END" },
      },
    },
    ki_old = {
      lines = {
        { id = "ki_old_l1", narr = "He glances toward a grey-muzzled wolf asleep in the sun.", text = "That's Ashka, and she carried riders from this yard to the Crossroads for eleven years. Her hips have stiffened and her runs are over, but she still eats her share and sleeps in the best spot in the yard, and nobody argues with her about it." },
      },
      choices = {
        { text = "Does she miss running?", next = "ki_ol_miss" },
        { text = "Who pays for her keep now?", next = "ki_ol_keep" },
        { text = "She earned her rest. You owe her that much.", next = "ki_ol_rest", fx = { align = { honor = 1 } } },
        { text = "A wolf that can't run is meat the yard can't spare.", next = "ki_ol_cull", fx = { align = { honor = -1 } } },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    ki_ol_miss = {
      lines = { { id = "ki_ol_miss_l1", text = "Every time the young ones go out the gate, she lifts her head and watches until the dust settles. Then she lies down again and sighs like an old grunt hearing about a war he missed." } },
      choices = {
        { text = "Take her out for a slow walk.", next = "BACK", reply = "Every evening, and she pretends she's leading.", fx = { affinity = 1 } },
        { text = "Something else, Kildar.", next = "BACK" },
      },
    },
    ki_ol_keep = {
      lines = { { id = "ki_ol_keep_l1", text = "Out of my own purse, and the warlords pretend not to know. A few of the riders she carried bring her bones when they pass through, which tells you more about them than their medals ever could." } },
      choices = {
        { text = "That's good of them.", next = "BACK", reply = "It's what a rider owes. Remember it when you have a wolf of your own.", fx = { affinity = 1 } },
        { text = "Let's talk of other things.", next = "BACK" },
      },
    },
    ki_ol_rest = {
      lines = { { id = "ki_ol_rest_l1", text = "That's the first thing you've said that tells me you'd make a rider. A wolf gives you its legs and its loyalty, and when it has nothing left to give, you give back." } },
      choices = {
        { text = "I'll remember that.", next = "BACK", reply = "Do. The wolves will know if you don't.", fx = { affinity = 1 } },
        { text = "Another question.", next = "BACK" },
      },
    },
    ki_ol_cull = {
      lines = { { id = "ki_ol_cull_l1", narr = "His hand drops to the old wolf's ruff, and his voice goes very quiet.", text = "Say that in my yard again and you'll be learning to ride from someone else. I know there are orcs who think like you, and I know the wolves they ride never quite trust them, so mind that if you ever want one to carry you." } },
      choices = {
        { text = "Fair enough. I spoke too quickly.", next = "BACK", reply = "Most do, the first time.", fx = { affinity = 1 } },
        { text = "I'd like to ask something else.", next = "BACK" },
      },
    },
    wolves = {
      lines = { { id = "wo_default", text = "The Frostwolves raised them from pups back on Draenor, and we always have. A wolf isn't a horse. He chooses you as much as you choose him, and he'll bite whoever comes for you without being told." } },
      choices = {
        { text = "What happened to the wolves after the war?", next = "wolves_camps" },
        { text = "Let me take this another way, Kildar.", next = "BACK" },
      },
    },
    wolves_camps = {
      lines = { { id = "wc_default", text = "The humans killed most of them when they put us in the camps, because they knew what a wolf meant to an orc. The Frostwolves kept a few alive up in Alterac, and nearly every wolf in this yard comes from those few." } },
      choices = {
        { text = "Then every wolf here is a debt to the Frostwolves.", next = "wolves_debt" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    wolves_debt = {
      big = true,
      lines = { { id = "wd_default", text = "A debt we can't repay, and the Warchief knows it better than anyone, since the Frostwolves took him in when he had nothing. I tell every orc I teach that he's riding on someone else's kindness, and the good ones remember it." } },
      choices = {
        { text = "A debt like that should be repaid with loyalty.", next = "BACK", reply = "The good ones repay it every time they ride. The wolves remember who's grateful.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll pay for my wolf in gold. That settles it.", next = "BACK", reply = "Gold buys the wolf, aye, but not his loyalty. Remember that, or he'll throw you in the first river.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    learn = {
      lines = { { id = "le_default", text = "Seasons on the road first, so that your legs are strong and your nerve is steady, and a heavy purse, because the training doesn't come cheap. Most grunts save for years, so don't be ashamed if you have to do the same." } },
      choices = {
        { text = "That's a steep price. What makes a wolf so costly?", next = "learn_cost" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    learn_cost = {
      big = true,
      lines = { { id = "lc_default", text = "Eats like three grunts, lives as long as one. Every pup that dies in training is gold gone, and I'd rather turn away ten riders than give a wolf to one fool who'll ride him into the ground." } },
      choices = {
        { text = "Good, the wolves deserve careful riders.", next = "BACK", reply = "They do. Ride him gently, and he'll carry you from here to the Thousand Needles without a whimper.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A wolf is a mount, so sell it to whoever can pay.", next = "BACK", reply = "Go buy one from a goblin, and see how long it lasts. My wolves go to riders, not purses.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    buy = {
      lines = {
        { id = "bu_default", text = "Ogunaro sells them over at the kennels, but only to orcs, and to anyone else the city counts as a true friend. A troll or a tauren will have to earn Orgrimmar's trust first, and that's not a thing gold can buy." },
        { id = "bu_exalted", when = { reputation = { faction = "Orgrimmar", min = "exalted" } }, text = "Ogunaro will sell you one, since the whole city knows your name by now. Not many who aren't orcs get that far, so be proud of it." },
      },
      choices = { { text = "Can we turn to something else, Kildar?", next = "BACK" } },
    },
    forsaken = {
      big = true,
      lines = { { id = "fo_default", text = "I'd teach you, but the wolves won't have you, because you smell like a grave to them and they want to dig you up. Your people ride their own beasts from Undercity, and between us, I think those horses are welcome to you." } },
      choices = {
        { text = "The wolves are honest. I don't hold it against them.", next = "BACK", reply = "Then we'll part friends. Your horses will be glad of you, and my wolves will stop growling eventually.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A whip would teach them to carry me.", next = "BACK", reply = "Lay a whip on one of my wolves and you'll be wearing your arm for a hat. Go and ride your horses.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "My father rode with the Horde before the camps, and I learned to ride before I learned to walk properly. That's all the story I need." } },
    _none = { { id = "tp_none", text = "Ask me about wolves and riding, and I'll talk until you beg me to stop. Ask me about anything else, and you'll get a blank stare and a grunt." } },
  },
}

---------------------------------------------------------------------------
-- Sorek: a warrior trainer who works the yard beside Grezz.
---------------------------------------------------------------------------
P:NPC {
  key = "sorek", id = TODO_NPC("Sorek"), name = "Sorek", title = "Warrior Trainer",
  bible = "bibles/sorek.md", role = "trainer", tier = "service",
  communities = { "orgrimmar" }, temper = { "calm" }, values = { "disciplined", "patient" },
  notices = { "class" },
  impression = {
    first = "He watches more than he shouts, and likes it that way.",
    third = "{name} met Sorek, one of the warrior trainers in Orgrimmar's Valley of Honor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Find a space in the yard, friend. Today, you go first." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Find a space in the yard and wait your turn. Wait a long time." },
    { id = "g_hi", text = "Find a space in the yard and wait your turn, grunt. Grezz shouts enough for both of us." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You're standing better than last time I saw you. Someone's been teaching you the hard way, I see." },
  },
  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "Your grip's tight on that weapon, and that's a habit that will cost you, because a tense arm tires twice as fast as a loose one." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Sorek, and I train warriors here. Grezz teaches you to hit hard, and I teach you to keep standing after you've hit, which is the part most grunts forget and the part that brings them home to the Horde." },
        { id = "h_warrior", when = { class = "WARRIOR" }, text = "Sorek, and you've come for training, I hope, {class}. Show me your stance first, because I can tell more about a warrior from his feet than from his arms." },
        { id = "h_orcwar", when = { race = "Orc", class = "WARRIOR" }, text = "Another young orc who wants to hit everything at once. I was the same out of the camps, so sit down, breathe, and then we'll talk about hitting things." },
        { id = "h_trollwar", when = { race = "Troll", class = "WARRIOR" }, text = "A Darkspear warrior, all loose shoulders and quick feet. Your people fight well, and they'd fight better if they ever stood still long enough to brace." },
        { id = "h_taurwar", when = { race = "Tauren", class = "WARRIOR" }, text = "Welcome, tauren. You already know how to wait, which is the lesson I spend most of my breath on, so we'll get along." },
        { id = "h_deadwar", when = { race = "Scourge", class = "WARRIOR" }, text = "A Forsaken warrior. You don't tire and you don't flinch, which is useful, but you don't feel the warning in a bruise either, so I'll teach you to watch for it instead." },
        { id = "h_uzzek", tags = { "news" }, when = { class = "WARRIOR", faction = "Horde", minLevel = 10, questBefore = TODO_QUEST("Path of Defense") }, text = "You're ready for more than I teach in this yard. Veteran Uzzek waits on a hill near Far Watch in the Barrens, and he'll show you how to stand behind a shield until it's part of your arm." },
        { id = "h_ruga", tags = { "news" }, when = { class = "WARRIOR", faction = "Horde", minLevel = 20, questBefore = TODO_QUEST("Trial at the Field of Giants") }, text = "Ruga Ragetotem at Camp Taurajo has a trial for warriors of your strength. Go and see him, and if he's pleased, old Thun'grim will put you in armor worth wearing." },
        { id = "h_islander", tags = { "news" }, when = { class = "WARRIOR", faction = "Horde", minLevel = 30, questBefore = TODO_QUEST("The Affray") }, text = "Thirty, and steady on your feet at last. There's a human called Klannoc Macleod on Fray Island, south of Ratchet, and you're ready for his test, though I warn you it's rage he'll teach you, not patience." },
        { id = "h_islander_done", when = { class = "WARRIOR", questDone = TODO_QUEST("The Affray") }, text = "You've learned the berserker's stance from Klannoc, I see, and you still breathe before you swing. Good, because rage that waits is worth twice the rage that doesn't." },
      },
      again = {
        { id = "h_again", text = "There are recruits waiting, so ask your next question quickly." },
        { id = "h_again2", text = "Grezz can shout at the recruits a while longer. What is it?" },
        { id = "h_again3", text = "Take a breath first. Questions come out better that way." },
      },
      choices = {
        { text = "How do you and Grezz split the work?", next = "grezz" },
        { text = "What's the hardest thing to teach?", next = "hardest" },
        { text = "Which stance should I favor, Sorek?", next = "stance", when = { class = "WARRIOR" } },
        { text = "Where will you send me next, Sorek?", next = "w_send", when = { class = "WARRIOR", minLevel = 10 } },
        { text = "I struck someone in anger today. I'm not proud of it.", next = "w_anger", when = { class = "WARRIOR" } },
        { text = "Train me.", next = "BUSINESS", when = { class = "WARRIOR" } },
        { text = "Tell me about the Frostwolf who taught you.", next = "frostwolf" },
        { text = "What do you look for when you watch the recruits?", next = "watch" },
        { text = "What makes a warrior of the Horde?", next = "cause" },
        { text = "Tauren fight differently from orcs, I think.", next = "tauren", when = { race = "Tauren" } },
        { text = "Farewell, Sorek.", next = "END" },
      },
    },
    grezz = {
      lines = { { id = "gr_default", text = "He takes the loud ones and I take the quiet ones, though somehow they all end up loud by the end. He thinks I'm too gentle, and I think he's going to lose his voice one of these days." } },
      choices = {
        { text = "Have the two of you ever sparred?", next = "grezz_spar" },
        { text = "Let's speak of something else, Sorek.", next = "BACK" },
      },
    },
    grezz_spar = {
      lines = { { id = "gs_default", text = "Once a season, in front of the recruits, so they can see both ways of fighting side by side. He knocks me down early, and I keep getting up, and by sundown he's too tired to lift his axe, which is the whole lesson if they're watching." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    hardest = {
      lines = { { id = "ha_default", text = "Patience, every time. A young orc wants to charge everything he sees, and it takes a dozen bruises before he understands that waiting for the right moment wins more fights than rushing." } },
      choices = {
        { text = "It must have been hard for you to learn.", next = "hardest_self" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hardest_self = {
      big = true,
      lines = { { id = "hs_default", text = "Harder than most, because I came out of the camps angry at everything. An old Frostwolf warrior made me stand still in the rain until I stopped shaking, and I didn't understand the lesson until years later." } },
      choices = {
        { text = "Stillness is strength. Rage only wastes it.", next = "BACK", reply = "I learned that far later than I should have. Stand still in the rain sometime, and you'll see.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Anger is a weapon. I'd keep mine sharp.", next = "BACK", reply = "Keep it, then, but keep it sheathed until you need it. Rage unchecked is how the camps took us.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    stance = {
      lines = {
        { id = "st_default", text = "Whichever one keeps you alive in the fight you're actually in, rather than the one you'd like to be in. Defend when you're guarding someone, strike when the enemy's open, and don't be too proud to change your mind halfway through." },
        { id = "st_low", when = { maxLevel = 9 }, text = "You only have the battle stance yet, so favor it and learn it well. At ten I'll send you to someone who'll teach you a second, and then the choosing starts." },
        { id = "st_high", when = { minLevel = 30, questDone = TODO_QUEST("The Affray") }, text = "You have all three now, battle, defensive and berserker, so the question is when to change, not which to keep. The best warriors I know change stance three times in a fight and never think about it." },
      },
      choices = {
        { text = "What does the defensive stance cost me?", next = "stance_def", when = { minLevel = 10 } },
        { text = "And the berserker's stance?", next = "stance_ber", when = { minLevel = 30 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    stance_def = {
      lines = { { id = "sd_default", text = "Some of your bite, because you hit softer behind a shield, and the young ones hate that. In exchange, you're still standing when the fight ends, and so is whoever you were guarding." } },
      choices = {
        { text = "Softer blows are a fair price for living brothers.", next = "BACK", reply = "Grukar would have liked you. He lived by that, and his brothers lived because of it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'd rather hit hard and trust my armor.", next = "BACK", reply = "Then trust it, until it fails you, and come back to me when it has.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    stance_ber = {
      lines = { { id = "sb_default", text = "It costs you your guard, because you'll take more from every blow while you deal more with every swing. I've never cared for it, and I make sure every warrior I send to Fray Island knows how to step back out of it." } },
      choices = {
        { text = "Then I'll step out of it before the rage owns me.", next = "BACK", reply = "Do it early, because it never feels like the right time.", fx = { align = { order = 1 } } },
        { text = "If the rage owns me, so much the worse for them.", next = "BACK", reply = "The Legion loved to hear orcs talk like that. Think on why.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w_send = {
      lines = {
        { id = "ws_default", text = "To Uzzek near Far Watch for the shield, then to Ruga at Camp Taurajo when you're twenty, and at thirty to Klannoc on Fray Island. Each of them teaches one thing well, and none of them teaches it gently." },
        { id = "ws_forsaken", when = { race = "Scourge" }, text = "The same places I send the orcs, though the road from the Undercity is longer, so take the zeppelin and don't complain to me about it. Uzzek near Far Watch first, then Ruga at Camp Taurajo, then Klannoc on Fray Island at thirty." },
      },
      choices = {
        { text = "Ruga? I thought the tauren kept to Mulgore.", next = "w_ruga", when = { minLevel = 18 } },
        { text = "Let me ask you about something else, Sorek.", next = "BACK" },
      },
    },
    w_ruga = {
      lines = { { id = "wru_default", text = "The Ragetotems are a warrior family, and Ruga watches the southern Barrens from Camp Taurajo. He'll test whether you can stand against something strange, and then Thun'grim Firegaze will see you armored, if the old smith's eyes are kind that day." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    w_anger = {
      big = true,
      lines = {
        { id = "wan_default", text = "I knew that feeling when Grukar stood me in the rain. Tell me plainly, though, because it matters: did you strike because you chose to, or because the anger chose for you?" },
        { id = "wan_orc", when = { race = "Orc" }, text = "Then you've felt the thing every orc of my generation feels, the old heat that the demon blood left behind. Tell me plainly: did you choose to strike, or did it choose for you?" },
      },
      choices = {
        { text = "It chose for me. I'll learn to hold it.", next = "BACK", reply = "Then stand in the rain tonight, and come back tomorrow. That's how it starts.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I chose, and they deserved it.", next = "BACK", reply = "Maybe they did, but say that sentence often enough and one day it won't be true. Be careful of it.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    frostwolf = {
      lines = { { id = "fw_default", text = "His name was Grukar, and he'd never seen the inside of a camp, because the Frostwolves were exiled to the mountains of Alterac long before the war ended. He came south with the Warchief, and he looked at us camp orcs the way you'd look at wolves raised in a cage." } },
      choices = {
        { text = "Why did he make you stand in the rain?", next = "frostwolf_rain" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    frostwolf_rain = {
      lines = { { id = "fr_default", text = "A recruit laughed at me, and I struck him. He said a warrior who can't stand still can't stand at all. I stood there until dark with the water running down my face, and somewhere in the middle of it, the anger ran out with the rain." } },
      choices = {
        { text = "Is Grukar still alive?", next = "frostwolf_home" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    frostwolf_home = {
      lines = { { id = "fh_default", fx = { learn = { "alterac" } }, text = "He went back to Alterac, to Drek'Thar and the clan, because he said the mountains needed him more than a city of stone. I hear the Frostwolves are fighting dwarves for their valley now, and I'd wager he's standing very still in the snow, waiting for his moment." } },
      choices = { { text = "Let's speak of something else, Sorek.", next = "BACK" } },
    },
    watch = {
      lines = {
        { id = "wa_default", text = "Their feet, first, because a warrior who stands badly falls badly, and then their eyes, because the ones who watch the whole yard live longer than the ones who only watch their opponent. The arms come last, since anyone can learn to swing." },
        { id = "wa_warrior", when = { class = "WARRIOR" }, text = "Feet, then eyes, then arms, and yours are in that order of quality too, {class}. Your stance is good, your eyes wander, and your arms do too much of the work." },
      },
      choices = {
        { text = "And what do you see in me?", next = "watch_me" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    watch_me = {
      lines = {
        { id = "wm_default", text = "Someone who's been in more fights than they'd like, and fewer than they'll have. You'll do well, if you learn to breathe before you strike." },
        { id = "wm_high", when = { minLevel = 30 }, text = "Someone who's survived a great many fights and stopped counting them, which is either wisdom or a bad habit. Take a day's rest now and then, because the Horde needs you whole, not brave." },
      },
      choices = {
        { text = "Thank you, Sorek. I'll remember that.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    cause = {
      big = true,
      lines = { { id = "ca_default", text = "Every recruit asks me that in the end, and they all want me to say strength. I tell them a warrior of the Horde fights so that the orcs behind the walls never see another camp, and the ones who fight for songs and glory don't usually last. What do you fight for?" } },
      choices = {
        { text = "For the Horde. My people come first.", next = "BACK", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "For myself. Glory and gold are reason enough.", next = "BACK", fx = { align = { honor = -1 } } },
        { text = "I'm still working that out.", next = "BACK", fx = { trait = { curious = 1 } } },
      },
    },
    tauren = {
      lines = { { id = "ta_default", text = "A tauren in a fight is a good thing to watch, because a tauren warrior doesn't hurry and doesn't stop, like a herd on the move. I've learned more about patience from the tauren who come through this yard than they've ever learned about fighting from me." } },
      choices = {
        { text = "The Earth Mother teaches patience to all of us.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    _none = { { id = "tp_none", text = "That's not mine to know. I teach fighting, and I'm still learning how to do that well." } },
    background = { { id = "tp_bg", text = "I came out of the camps angry, and an old Frostwolf taught me to stand still. I've been teaching that lesson ever since." } },
    advice = { { id = "tp_ad", text = "Loosen your grip and breathe before you strike. The axe knows what to do if your arm stops arguing with it." } },
    alterac = { { id = "tp_alterac", next = "frostwolf_home", text = "The Frostwolves' mountains, cold enough to freeze rage solid, which is why their warriors fight so well." } },
  },
}

---------------------------------------------------------------------------
-- Sayoc and Hanashi: the weapon masters.
---------------------------------------------------------------------------
P:NPC {
  key = "sayoc", id = TODO_NPC("Sayoc"), name = "Sayoc", title = "Weapon Master",
  bible = "bibles/sayoc.md", role = "trainer", tier = "service",
  communities = { "orgrimmar" }, temper = { "dry" }, values = { "practical", "diligent" },
  notices = { "gear" },
  impression = {
    first = "Every visit comes with a lecture, asked for or not.",
    third = "{name} met Sayoc, a weapon master in Orgrimmar's Valley of Honor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Let me see what you're carrying, friend. You've always kept it well." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Let me see what you're carrying, warrior. And then let me see if you can use it." },
    { id = "g_hi", text = "Let me see what you're carrying, warrior, and then let me guess what you should be carrying instead." },
    { id = "g_back", when = { metBefore = true }, text = "Back for another weapon? Good, because there's always another weapon." },
    { id = "g_grip", text = "Hold that up for me. No, the other way, the way you'd hold it if somebody were actually trying to kill you." },
    { id = "g_warrior", when = { class = "WARRIOR" }, text = "I can see from here you've been leaning on that weapon like a walking stick. We'll fix that, if you'll listen." },
  },
  notice = {
    { id = "n_gear", cat = "gear", when = { durability = { max = 0.25 } },
      text = "Look at the edge on that, it's been chipped to ribbons. Take it to a smith before you try to swing it again." },
  },
  start = "hello",
  nodes = {
    sy_shield = {
      lines = {
        { id = "sy_shield_l", narr = "He knocks his knuckles on a battered round shield hanging by the rack.", text = "When I was young, most grunts thought a shield was for humans and cowards, and the Alliance footmen taught us otherwise one battle at a time. A line of footmen with good shields stopped more orc charges than any wall of stone. Now I make every warrior who comes here carry one for a week, and they all hate me for it." },
      },
      choices = {
        { text = "A whole week of carrying it? What does that teach them?", next = "sy_sh_week" },
        { text = "What makes a good shield, then?", next = "sy_sh_good" },
        { text = "A shield guards the warrior beside you. Hold the line.", next = "sy_sh_line", fx = { align = { order = 1 } } },
        { text = "A shield slows you down. Strike first and strike hard.", next = "sy_sh_first", fx = { align = { order = -1 } } },
        { text = "Put the shield down. Something else, Sayoc.", next = "BACK" },
      },
    },
    sy_sh_week = {
      lines = { { id = "sy_sh_week_l", text = "Watch them on the seventh day: they reach for it without looking. By the third they stop thinking about it. That's the only way to learn anything properly, and it's how I learned every weapon on that rack." } },
      choices = {
        { text = "And do they keep it after the week?", next = "BACK", reply = "Half of them do, and the other half come back with a dent somewhere they'd rather not show me.", fx = { affinity = 1 } },
        { text = "There's something else I wanted to ask.", next = "BACK" },
      },
    },
    sy_sh_good = {
      lines = { { id = "sy_sh_good_l", text = "One you can lift all day, with straps that won't snap and a rim of iron, because the wood always splits first at the edge. The pretty ones with wolves painted on them are for parades, and Orgrimmar doesn't hold many parades." } },
      choices = {
        { text = "Plain and heavy, like the rest of your advice.", next = "BACK", reply = "Plain and heavy keeps you alive. Pretty puts you on Arnok's chalk wall.", fx = { affinity = 1 } },
        { text = "Can we talk about something else?", next = "BACK" },
      },
    },
    sy_sh_line = {
      lines = { { id = "sy_sh_line_l", text = "That's the lesson the footmen taught us, and it cost us dearly to learn it. A Horde that holds together can take a beating and still be standing at sundown." } },
      choices = {
        { text = "Then I'll carry one for my week.", next = "BACK", reply = "Two weeks, then, since you volunteered. Off you go." },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    sy_sh_first = {
      lines = { { id = "sy_sh_first_l", text = "That's how we fought in the First War, and it worked until it didn't. Strike first by all means, but carry something to hide behind when the other fool strikes back." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Sayoc, the weapon master, and I teach anyone how to use a weapon they don't know yet, for a fee. In the camps we fought with whatever the guards dropped, and if you've only ever swung one kind of blade, you've been fighting with one hand tied." },
        { id = "h_rogue", when = { class = "ROGUE" }, text = "I'm Sayoc, the weapon master, and you'll want daggers, I suppose, because your kind always does. Have you ever thought about a good mace, though?" },
        { id = "h_hunter", when = { class = "HUNTER" }, text = "I'm Sayoc, and you're a hunter, so you've spent every hour on the bow and none on the axe at your hip. The day something gets close, you'll wish you'd come to me sooner." },
        { id = "h_young", when = { maxLevel = 15 }, text = "I'm Sayoc, and you're young enough that nobody's broken your weapon for you yet. Learn a second one now, while you've still got time to be bad at it." },
      },
      again = {
        { id = "h_again", text = "I'll be here, with blades to oil." },
        { id = "h_again2", text = "And loosen that grip, you're strangling the poor thing. Now, what is it?" },
      },
      choices = {
        { text = "What do you think of shields?", next = "sy_shield" },
        { text = "Why learn more than one weapon?", next = "why" },
        { text = "What's the best weapon?", next = "best" },
        { text = "What's the worst weapon you've ever seen?", next = "show" },
        { text = "What do you make of Hanashi?", next = "hanashi" },
        { text = "Judge my weapon, then.", next = "judge" },
        { text = "I've mastered the axe. Why learn anything else?", next = "axe_only", when = { class = "WARRIOR" } },
        { text = "A mace, for a rogue? I'd have thought daggers.", next = "rogue_mace", when = { class = "ROGUE" } },
        { text = "I want to learn a new weapon.", next = "BUSINESS" },
        { text = "Farewell, Sayoc.", next = "END" },
      },
    },
    why = {
      lines = { { id = "wy_default", text = "Axes break, even the best one in the world. When it does, you pick up whatever's lying on the ground. Know how to use it, and you live. Don't, and you become a lesson for the next recruit." } },
      choices = {
        { text = "You sound like that's happened to you.", next = "why_self" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    why_self = {
      big = true,
      lines = { { id = "ws_default", text = "Once, at Durnholde, when my axe broke on a guard's shield and I finished him with his own sword. I hadn't held a human sword before, and it felt like waving a stick, but it worked." } },
      choices = {
        { text = "Any weapon will do when your life's at stake.", next = "BACK", reply = "It will. My axe broke on a footman's shield once, and I finished that fight with his own sword.", fx = { align = { honor = -1 } } },
        { text = "An orc should master his own weapon first.", next = "BACK", reply = "Master it, aye, but learn to use the enemy's too. You never know when your axe will break.", fx = { align = { honor = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    best = {
      lines = { { id = "be_default", text = "The one you know best, and the fools who pick the one that looks best die holding it. Hanashi will tell you it's the staff, and I'll tell you it's the axe, and we're both a little bit wrong." } },
      choices = { { text = "I had something else on my mind, Sayoc.", next = "BACK" } },
    },
    show = {
      lines = { { id = "sh_default", text = "A sword a merchant tried to sell me, with three rubies in the hilt and an edge you couldn't cut bread with. I'd sooner face a centaur with a fence post than with a weapon somebody made to be looked at." } },
      choices = {
        { text = "What did you do with it?", next = "show_after" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    show_after = {
      lines = { { id = "sa_default", text = "I bought it for the price of the rubies, pried them out and sold them on, and now the sword holds my door open. It's the only honest work it's ever done." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    hanashi = {
      lines = { { id = "ha_default", text = "Hanashi talks to spears, and I'd laugh about it, except that Hanashi's students never drop theirs. We argue about axes and staves every evening by the practice dummies, and Hanashi wins more often than I'd like." } },
      choices = {
        { text = "Do you talk to your weapons, too?", next = "hanashi_secret" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hanashi_secret = {
      lines = { { id = "hs_default", text = "Certainly not, and if anyone tells you otherwise, it's a lie. I oil my axe every night and tell it what it did wrong that day, which is a different thing entirely." } },
      choices = { { text = "Of course it is. Something else.", next = "BACK" } },
    },
    judge = {
      big = true,
      lines = { { id = "ju_default", text = "Before I judge it, tell me why you carry it. Most people never think about the reason, and it shows in the way they swing." } },
      choices = {
        { text = "It's the kind of weapon my father carried.", next = "ju_father", fx = { align = { order = 1 } } },
        { text = "Whatever kills fastest. I don't care for tradition.", next = "ju_fast", fx = { affinity = 1, align = { order = -1 } } },
        { text = "It looks fierce, mostly.", next = "ju_looks", fx = { affinity = -1, trait = { witty = 1 } } },
      },
    },
    ju_father = {
      lines = { { id = "jf_default", text = "Then carry it well, and learn something else beside it. Your father would rather you came home than came home holding the same kind of axe he did." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    ju_fast = {
      lines = { { id = "jk_default", text = "That's the first sensible answer I've had all week. Fast and ugly wins more fights than slow and proper, whatever the grunts tell each other round the fire." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    ju_looks = {
      lines = { { id = "jl_default", text = "You picked it because it looks fierce? Come back when it's saved your life, and then tell me how it looks." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    axe_only = {
      lines = { { id = "ao_default", text = "Mastered it, have you? One day that axe will stick fast in a shield, and you'll hear my voice saying I told you so. A warrior who knows one weapon is half a warrior, however good the half is." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    rogue_mace = {
      lines = { { id = "rm_default", text = "Rogues and their knives! A dagger needs an opening, and a mace makes one. Any rogue in the Cleft could knock a man senseless with a good mace, if they'd stop admiring their knives long enough to learn." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },
  topics = {
    _none = { { id = "tp_none", text = "If it doesn't have an edge or a weight to it, I don't know about it, and I don't much trust it either. Ask some grunt who does." } },
  },
}

P:NPC {
  key = "hanashi", id = TODO_NPC("Hanashi"), name = "Hanashi", title = "Weapon Master",
  bible = "bibles/hanashi.md", role = "trainer", tier = "service",
  communities = { "orgrimmar" }, temper = { "calm" }, values = { "patient", "wise" },
  notices = { "race" },
  impression = {
    first = "Hanashi treats every weapon as if it had its own temper.",
    third = "{name} met Hanashi, a Darkspear weapon master in Orgrimmar's Valley of Honor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Every weapon got a spirit, friend, and yours be happy. Come, let's train." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Every weapon got a spirit, mon. Yours be grumpy, like you." },
    { id = "g_hi", text = "Every weapon got a spirit in it, mon, and some of them be sulking. Come and see." },
    { id = "g_troll", when = { race = "Troll" }, text = "A Darkspear! Good, you already know a spear be better than an axe, whatever the orcs say." },
    { id = "g_back", when = { metBefore = true }, text = "You come back, and you brought that weapon with you again. It look a little happier dis time." },
    { id = "g_orc", when = { race = "Orc" }, text = "An orc come to ask the troll about weapons, eh? Don't worry, I won't tell Sayoc." },
  },
  notice = {
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "You hold your weapon like a Darkspear, low and loose. Somebody on the islands taught you right." },
  },
  start = "hello",
  nodes = {
    hn_forsaken = {
      lines = {
        { id = "hn_forsaken_l", narr = "Hanashi runs a thumb slowly along the shaft of a spear.", text = "Some, mon, and they bring the swords they carried when they were alive in Lordaeron. Those blades be the saddest spirits I ever met, because they remember a different hand holding them. So I teach the Forsaken the staff first, and let them learn something new with a weapon that never knew them before." },
      },
      choices = {
        { text = "How can an old sword be sad?", next = "hn_fo_sad" },
        { text = "Do the Forsaken learn quickly?", next = "hn_fo_learn" },
        { text = "Keep the old blades. A soldier should carry the past.", next = "hn_fo_keep", fx = { align = { order = 1 } } },
        { text = "Melt them down. A new life deserves a new blade.", next = "hn_fo_melt", fx = { align = { order = -1 } } },
        { text = "Let's speak of other weapons, Hanashi.", next = "BACK" },
      },
    },
    hn_fo_sad = {
      lines = { { id = "hn_fo_sad_l", text = "One Forsaken girl carried her father's blade, mon, and it wept rust every morning until she gave it a new name. De sword knew de hand when it be warm, and now de hand be cold and it don't understand why." } },
      choices = {
        { text = "What name did she give it?", next = "BACK", reply = "She never told me, mon, and that be how I knew she got it right.", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hn_fo_learn = {
      lines = { { id = "hn_fo_learn_l", text = "Faster than the orcs, slower than my Darkspear, and they never complain when they get hit, which be very strange to teach. I have to remind them to step back from a blow, because they forget it be supposed to hurt." } },
      choices = {
        { text = "That sounds useful in a real fight.", next = "BACK", reply = "Useful, mon, until one loses an arm and don't notice till supper. I teach them to look down now and then.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hn_fo_keep = {
      lines = { { id = "hn_fo_keep_l", text = "That be what I tell them, mon, if the blade be willing. A weapon that remembers the old life can teach the new one a great deal, once it stop grieving." } },
      choices = {
        { text = "Then I hope the blades stop grieving soon.", next = "BACK", reply = "Dey will, mon, slowly, the way the Forsaken do." },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    hn_fo_melt = {
      lines = { { id = "hn_fo_melt_l", text = "Some of them do, mon, and I help them light the forge. A spirit set free from old iron can go into a new blade, and sometimes it be happier there." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I be Hanashi, weapon master, and I teach the weapons the orcs forget about. A staff or a thrown blade saved more Darkspear on the islands than any axe ever did." },
        { id = "h_tauren", when = { race = "Tauren" }, text = "Hanashi, and you be a tauren, so you'll want to learn the staff or the mace, I think. Your people swing slow but hard, and that be no bad thing." },
        { id = "h_shaman", when = { class = "SHAMAN" }, text = "Hanashi, and you be a shaman, so you already hear the spirits in the stone and the wind. The spirit in your mace be quieter than those, but it be there if you listen." },
      },
      again = {
        { id = "h_again", text = "De spirits be waiting, mon, but dey can wait a little more." },
        { id = "h_again2", text = "I got time. A staff teach you patience, if it teach you nothing else." },
      },
      choices = {
        { text = "Do the Forsaken ever come to learn from you?", next = "hn_forsaken" },
        { text = "I've never heard of a weapon with a spirit.", next = "spirits" },
        { text = "What was it like on the islands?", next = "islands" },
        { text = "Do you name your weapons?", next = "names" },
        { text = "What does Sayoc really think of you?", next = "sayoc" },
        { text = "What's so good about thrown weapons?", next = "thrown" },
        { text = "Orcs don't talk to their axes.", next = "orc_axe", when = { race = "Orc" } },
        { text = "The spirits I know live in earth and storm, not iron.", next = "shaman", when = { class = "SHAMAN" } },
        { text = "I miss the Echo Isles too.", next = "troll_isles", when = { race = "Troll" } },
        { text = "I want to learn a new weapon.", next = "BUSINESS" },
        { text = "Farewell, Hanashi.", next = "END" },
      },
    },
    spirits = {
      big = true,
      lines = { { id = "sp_default", text = "Everything do, if you listen long enough, though the orcs laugh at me for it. A spear made from a tree that died in a storm will always be restless, so you give it something to do and it stays happy." } },
      choices = {
        { text = "I'll treat my weapons with respect, then.", next = "BACK", reply = "Your weapon be happy with you, mon, and a happy weapon fights better. Dat be no joke.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A blade is iron. It feels nothing.", next = "BACK", reply = "Iron feels, mon, it just don't complain much. Listen closer, and you'll hear it.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    islands = {
      lines = { { id = "is_default", text = "Hard, mon, and then very hard, because the murlocs come and the sea witch come after dem. We learned to fight with anything we could hold, and the ones who couldn't learn didn't come to Durotar with us." } },
      choices = {
        { text = "You must miss the Echo Isles.", next = "islands_miss" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    islands_miss = {
      lines = { { id = "im_default", text = "Every day, mon, but the islands aren't ours right now, so I teach here and wait. Vol'jin says we'll go back one day, and I believe him, because he's never told us anything he couldn't keep." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "echo_isles" } } } },
    },
    names = {
      lines = { { id = "na_default", text = "All of dem, mon, and dey answer better for it. This staff be called Old Patience, and that spear be Little Thunder, because it never stop complaining. What do you call yours?" } },
      choices = {
        { text = "It has a name, but I keep it to myself.", next = "na_secret", fx = { affinity = 1, trait = { discreet = 1 } } },
        { text = "I'd name it now, if you'd help me.", next = "na_help", fx = { affinity = 1, trait = { curious = 1 } } },
        { text = "I'd never name a lump of iron.", next = "na_never", fx = { trait = { skeptical = 1 } } },
      },
    },
    na_secret = {
      lines = { { id = "ns_default", text = "Good, that be the old way. A name you tell everybody be just a word, but a name you keep be a promise between you and the weapon." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    na_help = {
      lines = { { id = "nh_default", text = "No, no, the weapon tell you its name, not me. Carry it a while, fight with it, and one day you'll call it something without thinking, and that be the name." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    na_never = {
      lines = { { id = "nn_default", text = "That be what Sayoc says too, and then he goes and talks to his axe when he thinks nobody be watching. Give it time, mon." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    sayoc = {
      lines = { { id = "sa_default", text = "Sayoc tink I be a soft old troll who talk to sticks, and he tell me so every evening by the practice dummies. But I seen him whisper to that axe of his when he oils it, so I know better." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    thrown = {
      lines = { { id = "th_default", text = "A thrown blade be an honest weapon, because once it leave your hand, it go where you sent it and not where you wished. The orcs think a weapon you let go of be a weapon you lose, and that be why so few of them learn to throw." } },
      choices = {
        { text = "How do you learn to throw well?", next = "thrown_more" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    thrown_more = {
      lines = { { id = "tm_default", text = "Throw a thousand times at the same knot in the same post, and say a word to the blade before every one. The orcs understand the first part, and the second part be why I hit the knot and they hit the post." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    orc_axe = {
      big = true,
      lines = { { id = "oa_default", text = "No, they shout at them, which be much the same thing, only louder. Your axe don't mind the shouting, but it would like a kind word now and then." } },
      choices = {
        { text = "Maybe I'll try a kind word, then.", next = "BACK", reply = "Try it, mon, and you'll see the difference. See dat? Your axe be happier already.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "My axe gets blood, not words.", next = "BACK", reply = "Blood keeps it sharp, mon, but a kind word keeps it loyal. Try both.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    shaman = {
      lines = { { id = "sh_default", text = "Iron come out of the earth, mon, so you know that spirit better than you think. Ask your earth totem, and it'll tell you the mace be its cousin." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    troll_isles = {
      lines = { { id = "ti_default", text = "You remember the smell of the sea in the morning, before the sea witch came. We carry it with us, and Sen'jin Village sits close enough to the water that the old spirits still find us." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },
  topics = {
    _none = { { id = "tp_none", text = "Dat be outside my ken, mon, and my spears don't neither. Ask me about spears and staves." } },
  },
}

---------------------------------------------------------------------------
-- Xao'tsu: the pet trainer.
---------------------------------------------------------------------------
P:NPC {
  key = "xaotsu", id = TODO_NPC("Xao'tsu"), name = "Xao'tsu", title = "Pet Trainer",
  bible = "bibles/xaotsu.md", role = "trainer", tier = "service",
  communities = { "orgrimmar" }, temper = { "calm" }, values = { "kind", "patient" },
  notices = { "pet" },
  impression = {
    first = "Xao'tsu talks to the animals more than to their owners.",
    third = "{name} met Xao'tsu, the pet trainer in Orgrimmar's Valley of Honor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Bring your beast here, friend. Oh, it look happy, mon. You treat it well." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Bring your beast here. Let me see it, an' let me see you too, because I wonder." },
    { id = "g_hi", text = "Bring your beast here, let me see it. Oh, an' you as well, I suppose." },
    { id = "g_pet", when = { pet = { type = "Beast" } }, text = "Ah, {pet}! You be looking well, and you've been fed properly, I see." },
    { id = "g_back", when = { metBefore = true }, text = "You made it home, and so did your beast, which be the more important part. Let me have a look." },
    { id = "g_croc", when = { pet = { family = "Crocolisk" } }, text = "A crocolisk, and it already be looking at my ankles. Keep it fed, mon, because I still got the marks from the last one." },
    { id = "g_nopet", when = { class = "HUNTER", ["not"] = { pet = { type = "Beast" } } }, text = "A hunter with no beast at your heel? Either you left it with the stable master or you lost it, and I hope for your sake it be the first." },
  },
  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Your {pet} be favoring a back leg. Let it rest a day before you take it fighting again, mon." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Xao'tsu, and I train beasts, not hunters, mon. The loa put a spirit in every animal, and I teach your pet new tricks and better ways to fight, so the hunters who listen to me lose fewer beasts." },
        { id = "h_hunter", when = { class = "HUNTER" }, text = "Xao'tsu, pet trainer, and you be a hunter, so you'll want your beast to learn something new. Show me what it knows already, and we'll see." },
        { id = "h_tauren", when = { race = "Tauren" }, text = "Xao'tsu, and you be a tauren, so your people already know a beast be a person with four legs. Most orcs need a few seasons in this valley to learn that." },
      },
      again = {
        { id = "h_again", text = "Make it quick, mon. The beasts be getting hungry." },
        { id = "h_again2", text = "Something else? Your beast be bored, I can tell, so be quick about it." },
      },
      choices = {
        { text = "How do you train a beast?", next = "train" },
        { text = "What's the worst beast you've trained?", next = "worst" },
        { text = "How do you know when a beast is unhappy?", next = "happy" },
        { text = "What do you think of Kaja's guns?", next = "kaja" },
        { text = "Why do you prefer beasts to people?", next = "prefer" },
        { text = "Is this crocolisk anything like yours was?", next = "croc", when = { pet = { family = "Crocolisk" } } },
        { text = "My boar charges at everything. Is that normal?", next = "boar", when = { pet = { family = "Boar" } } },
        { text = "Teach my beast something new.", next = "BUSINESS", when = { class = "HUNTER" } },
        { text = "Tell me how my beast learns, Xao'tsu.", next = "z_beast", when = { class = "HUNTER" } },
        { text = "Farewell, Xao'tsu.", next = "END" },
      },
    },
    train = {
      big = true,
      lines = { { id = "tr_default", text = "With patience and meat, mostly in that order, mon. A beast that be beaten learns fear, and a beast that be fed learns to trust, and a frightened beast will turn on you in the end." } },
      choices = {
        { text = "Trust is stronger than fear. I treat my beast well.", next = "BACK", reply = "That be the way, mon, and your beast stand by you forever for it. Patience and meat, dat be all the secret there is.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A beast should fear its master a little.", next = "BACK", reply = "A little fear, maybe, but fear turns, mon. Feed it more, and fear it less.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    z_beast = {
      hub = true,
      narr = "He kneels so that he is level with your beast's eyes, and talks to it before he talks to you.",
      lines = {
        { id = "zb_default", text = "Your beast learns two ways, mon: from me, and from every other beast you bind for a day. Ask what you want about its learning, and I'll answer for it, since it can't answer for itself." },
        { id = "zb_pet", when = { pet = { type = "Beast" } }, text = "{pet} has more to learn, and it be keen, I can see it in the ears. Ask what you want about its learning, and I'll answer for it, since it can't answer for itself." },
      },
      again = {
        { id = "zb_again", text = "Your beast be listening too, you know. What more about it?" },
        { id = "zb_again2", text = "De beasts be patient, mon, so I be patient too. Ask." },
      },
      choices = {
        { text = "Is there a way to teach my beast everything at once?", next = "z_points" },
        { text = "What can you teach that the wild can't?", next = "z_growl" },
        { text = "Which beasts learn the strangest tricks?", next = "z_families", when = { minLevel = 20 } },
        { text = "My beast is far behind me in strength.", next = "z_level", when = { minLevel = 12, pet = { type = "Beast" } } },
        { text = "I'm thinking of setting my beast free.", next = "z_free", when = { minLevel = 12, pet = { type = "Beast" } } },
        { text = "Enough about the beast, Xao'tsu.", next = "BACK" },
      },
    },
    z_points = {
      lines = { { id = "zp_default", text = "Trust, mon. A new beast has room for a bite and a growl, no more. A beast dat would die for you has room for much more, so feed it and fight beside it, and its mind grows with its loyalty." } },
      choices = {
        { text = "So loyalty is strength, for a beast.", next = "z_beast", reply = "For a beast, mon, and for a hunter too, though hunters argue about it more.", fx = { affinity = 1 } },
        { text = "Back to the beast.", next = "z_beast" },
      },
    },
    z_growl = {
      lines = { { id = "zg_default", text = "Growl, first and always, so it pulls the enemy's eyes off you. A thicker hide, and the will to shrug off fire, frost and shadow, which the wild never taught it. But listen: when you go into the deep places with other fighters, tell your beast to keep its growl in its throat, or the warrior will curse you both." } },
      choices = {
        { text = "My beast protects me first, whatever the warrior says.", next = "z_growl2" },
        { text = "Back to the beast.", next = "z_beast" },
      },
    },
    z_growl2 = {
      big = true,
      lines = { { id = "zg2_default", text = "Your beast protects whoever you tell it to, mon, and that be the hard part of being a hunter in a group. A beast that steals the fight from the warrior gets the whole pack on it, and then you be feeding a dead beast and apologizing to a live warrior." } },
      choices = {
        { text = "Then I'll hold its growl and let the warrior lead.", next = "z_beast", reply = "Good, mon, and your beast live longer for it, and the warrior buys you a drink. Everyone wins.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "My beast answers to me, not to a warrior's pride.", next = "z_beast", reply = "Den go into the deep places with only your beast, and see how far the two of you get. I'll keep a spot warm.", fx = { align = { order = -1 } } },
        { text = "Back to the beast.", next = "z_beast" },
      },
    },
    z_families = {
      lines = { { id = "zf_default", text = "The wind serpents of the Needles breathe lightning, the owls screech to frighten, and the bats dive like arrows. The great apes of the south stomp the ground, the boars charge like orcs, and every cat knows how to creep up on you. Tame one of each, if you can, and your own beast will watch and learn." } },
      choices = {
        { text = "Which would you keep, Xao'tsu?", next = "z_mine" },
        { text = "Back to the beast.", next = "z_beast" },
      },
    },
    z_mine = {
      lines = { { id = "zm_default", text = "A raptor, mon, because I be a Darkspear and I can't help it. They be clever and they be loyal once they decide you be family, and they bite harder than anything else in Durotar, which be useful when you train crocolisks for a living." } },
      choices = { { text = "A fine choice. Back to the beast.", next = "z_beast", fx = { affinity = 1 } } },
    },
    z_level = {
      lines = { { id = "zl_default", text = "Then it be young, or you tamed it below your strength, and either way it catches up by fighting beside you. Don't send it into fights it can't win, and let it learn from the ones it can, and in a few seasons it'll be close behind you again." } },
      choices = { { text = "I'll be patient with it. Back to the beast.", next = "z_beast" } },
    },
    z_free = {
      lines = { { id = "zfr_default", text = "Then do it in the wild, mon, where it can hunt, and not in the middle of Orgrimmar where it'll be eating somebody's goats by sundown. And think hard first, because a beast set free doesn't come back when you change your mind." } },
      choices = {
        { text = "A beast that doesn't suit me should go free.", next = "z_beast", reply = "That be your choice to make. I only ask you to do it kindly, and somewhere with food.", fx = { align = { light = -1 } } },
        { text = "You're right. It stays with me.", next = "z_beast", reply = "Good. It won't ever know how close it came, and that be best.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Back to the beast.", next = "z_beast" },
      },
    },
    worst = {
      lines = { { id = "wo_default", text = "A crocolisk a young hunter brought up from the Barrens, and it bit everything in the valley, including me twice, mon. The hunter thought it was very brave, and I thought it was very hungry." } },
      choices = {
        { text = "What happened to it?", next = "worst_after" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    worst_after = {
      lines = { { id = "wa_default", text = "Once it learn it get fed every day, it calmed down and became the sweetest beast in the valley. The hunter was very disappointed, but the beast was much happier." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    happy = {
      lines = { { id = "ha_default", text = "It tell you, if you watch. A happy beast fights close and comes when it's called, and a hungry one that's ignored long enough will walk off into the Barrens one night and never come back." } },
      choices = {
        { text = "Does that happen often?", next = "happy_more" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    happy_more = {
      lines = { { id = "hm_default", text = "More often than hunters will admit, mon. They come to me wanting a new beast trained, and I ask what happened to the last one, and they look down at their boots." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    kaja = {
      lines = { { id = "ka_default", text = "Every time Kaja tests a new gun down in the Valley of Strength, every beast in the valley jump out of its fur, and Kildar's wolves howl for an hour after. Jin'sora the bowyer complains about the noise for the sake of the bows, but I complain for the beasts, and mine be the better reason." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    prefer = {
      lines = { { id = "pr_default", text = "Hungry is hungry, mon, and a beast never lies to me about it. But you asked me one, so I'll ask you one: what do you feed your beast?" } },
      choices = {
        { text = "Whatever it likes best, even if it costs me.", next = "fd_best", fx = { affinity = 1, trait = { generous = 1 } } },
        { text = "Whatever's cheapest. It eats or it goes hungry.", next = "fd_cheap", fx = { affinity = -1, trait = { greedy = 1 } } },
        { text = "I don't have a beast yet. I'd like one.", next = "fd_none", fx = { trait = { curious = 1 } } },
      },
    },
    fd_best = {
      lines = { { id = "fb_default", text = "Good, that be the right answer, and your beast knows it even if your purse don't." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    fd_cheap = {
      lines = { { id = "fc_default", text = "Den don't be surprised when it looks at you the way you look at it. A beast keeps accounts too, it just keeps them quietly." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    fd_none = {
      lines = { { id = "fn_default", text = "Den go out to the Barrens and look for one that looks back at you. The right beast always does, and the wrong one only looks at your lunch." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    croc = {
      lines = { { id = "cr_default", text = "Very like, and look, it already be eyeing my ankle the same way. Feed it before you bring it down to the valley, and we'll both keep our toes." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    boar = {
      lines = { { id = "bo_default", text = "For a boar, that be good manners. Teach it when to stop, not when to start, because no boar ever needed help starting." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
  },
  topics = {
    _none = { { id = "tp_none", text = "Ask your beast, mon. It probably knows more than I do about that, and it won't be lyin' to you." } },
  },
}

---------------------------------------------------------------------------
-- Kaja and Jin'sora: guns and bows.
---------------------------------------------------------------------------
P:NPC {
  key = "kaja", id = TODO_NPC("Kaja"), name = "Kaja", title = "Guns and Ammo Merchant",
  bible = "bibles/kaja.md", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "smooth" }, values = { "ambitious", "practical" },
  notices = { "purse", "class" },
  impression = {
    first = "The prices change depending on how interested you look.",
    third = "{name} met Kaja, the tauren who sells guns and ammunition at Boomstick Imports in Orgrimmar's Valley of Strength.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Welcome to Boomstick Imports, friend! For you, the best boomsticks!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Welcome to Boomstick Imports. Everything's for sale. Full price." },
    { id = "g_hi", text = "Welcome to Boomstick Imports, friend, where everything goes bang and almost nothing goes bang in the wrong direction." },
    { id = "g_back", when = { metBefore = true }, text = "The Earth Mother smiles on your return. I have new stock in from the coast, and some of it is barely singed." },
  },
  notice = {
    { id = "n_rich", cat = "purse", when = { money = { min = 500000 } },
      text = "That purse rings like a full one, friend. Come, let me show you the good shelf." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Hey, ammo buyer! You are my favorite kind of customer, because you buy ammo by the crate and you never stop shooting." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Kaja, keeper of Boomstick Imports. Most of my people trust a spear or a bow, but I learned the thunder-stick from the goblins of Ratchet, and now I sell guns for every purse and shot by the bag." },
        { id = "h_hunter", when = { class = "HUNTER" }, text = "Kaja, at your service, and you are a hunter, so you need shot, and lots of it, because a hunter without shot is only a pet owner with a stick. Let us talk numbers." },
      },
      again = { { id = "h_again", text = "The plains are wide, friend, but my afternoon is not." } },
      choices = {
        { text = "Where do your guns come from?", next = "where" },
        { text = "Orcs don't seem to like guns much.", next = "orcs" },
        { text = "I'd bet you sell guns to dwarves too.", next = "dwarves" },
        { text = "Show me the guns.", next = "BUSINESS" },
        { text = "Does a gun shame the hunt?", next = "xhunt" },
        { text = "What do the elders in Thunder Bluff say of your guns?", when = { race = "Tauren" }, next = "xelders" },
        { text = "Could a warrior make use of a gun?", when = { class = "WARRIOR" }, next = "xwarrior" },
        { text = "Not today, Kaja.", next = "END" },
      },
    },
    where = {
      lines = { { id = "wh_default", text = "Ratchet, Booty Bay, and goblin workshops I will not name, because the goblins who run them would raise my prices. The good guns come by boat, and the cheap ones come from a tinker in Ratchet who is missing two fingers but still swears by his designs." } },
      choices = {
        { text = "Two fingers lost to the guns, then.", next = "where_cousin" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    where_cousin = {
      lines = { { id = "wc_default", text = "From the testing, which is different, because he tests them so you don't have to, and that's a service worth paying for. Anyway, that model's discontinued now, and the replacement's a much better product." } },
      choices = { { text = "Can we turn to something else, Kaja?", next = "BACK", fx = { learn = { "steamwheedle" } } } },
    },
    orcs = {
      lines = { { id = "or_default", text = "They like axes, and they like hitting things up close, which is very honorable and very bad for my business. But the trolls love a good rifle, the Forsaken love anything that kills from far away, and the hunters buy everything I've got." } },
      choices = {
        { text = "Do you like it here, among the Horde?", next = "goblins_op" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    goblins_op = {
      lines = { { id = "go_default", text = "Well enough, friend, though the grunts mutter that a tauren should not traffic with goblins. My suppliers are all goblins, so tell me honestly: what do you think of them?" } },
      choices = {
        { text = "They make the best machines in Kalimdor. I respect that.", next = "go_respect", fx = { affinity = 2, opinion = { goblins = "respect" } } },
        { text = "They'd sell the Horde's guns to the Alliance tomorrow.", next = "go_distrust", fx = { affinity = -1, opinion = { goblins = "distrust" } } },
        { text = "Useful, as long as the coin flows our way.", next = "go_useful", fx = { opinion = { goblins = "useful" } } },
        { text = "You keep my quiver full, Kaja. I like goblins fine.", next = "go_fond", when = { class = "HUNTER" }, fx = { affinity = 2, opinion = { goblins = "fond" } } },
        { text = "Just browsing, Kaja.", next = "BACK" },
      },
    },
    go_respect = {
      lines = { { id = "gor_default", text = "A kind word for my suppliers! I will tell the next goblin who brings a crate, and he will charge me more for it." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    go_distrust = {
      lines = { { id = "god_default", text = "Tomorrow? No, the Alliance pays slowly and haggles hard, so a goblin would wait until next week at the earliest. That is why I count every crate they bring me." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    go_useful = {
      lines = { { id = "gou_default", text = "Useful is the word I would choose too, friend, and it flows both ways, because your gold is very useful to them as well." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    go_fond = {
      lines = { { id = "gof_default", text = "You hear that, everybody? A loyal customer! The next crate of shot has your name on it, friend, at full price, because I have principles." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    dwarves = {
      big = true,
      lines = { { id = "dw_default", text = "Mulgore raised me, and I sell to the Horde, friend. But a gun does not care who holds it, and the Steamwheedle goblins who sell to me sell to the dwarves as well, so the same rifle may end up on both sides of a fight." } },
      choices = {
        { text = "Selling to both sides is smart business.", next = "BACK", reply = "The goblins would agree with you, friend, but I will not. My guns stay in Horde hands.", fx = { align = { honor = -1 } } },
        { text = "A guest of the Horde should choose a side.", next = "BACK", reply = "I did choose, friend, when I followed Cairne to this land. My guns stay with the Horde.", fx = { align = { honor = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhunt = {
      lines = {
        { id = "xhunt_default", text = "The old hunters say so, friend, and they say it loudly at every fire. They say a hunter should be close enough to hear the beast breathe, but a gun reaches the wolf that is already running at your kodo." },
      },
      choices = {
        { text = "A hunt is honoured by the hunter's skill, not the weapon.", next = "BACK", reply = "So I tell them, friend, and they grumble, and then they buy powder anyway.", fx = { align = { order = -1 } } },
        { text = "The old ways should be kept. A bow is enough.", next = "BACK", reply = "Then keep your bow, and walk with the Earth Mother. I will not quarrel with you.", fx = { align = { order = 1 } } },
        { text = "Who are these old hunters?", next = "xhunt_who" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhunt_who = {
      lines = {
        { id = "xhunt_who_default", text = "Hunters of the Bloodhoof, mostly, who rode with Cairne across the Barrens when the centaur chased us. They remember every arrow they ever loosed, and they say a gun forgets for you." },
      },
      choices = {
        { text = "They sound like hard folk to sell to.", next = "xhunt_sell" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhunt_sell = {
      lines = {
        { id = "xhunt_sell_default", text = "Hard, yes, but fair. One of them borrowed a rifle last spring to drive the Venture Company's men off his grazing land, and he brought it back clean and never said a word about it." },
      },
      choices = {
        { text = "That says enough without words.", next = "BACK", fx = { learn = { "venture_company" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xelders = {
      lines = {
        { id = "xelders_default", text = "The elders say little, because Cairne says little, and Cairne has fought beside the orcs long enough to know what a goblin rifle does to a centaur. The young braves buy from me, and the old ones look the other way." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xwarrior = {
      lines = {
        { id = "xwarrior_default", text = "Many warriors carry one for the first shot, before the axe comes out. A rifle wakes the enemy up and draws him to you, and then you do the rest, which I am told is the warrior's favourite part." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    trade = { { id = "tp_trade", text = "Buy low, sell high, and never sell a gun to a customer who looks angry at you. That's my whole philosophy, and it's free." } },
    ratchet = { { id = "tp_x_ratchet", text = "Ratchet is where I learned the thunder-stick, from goblins who blew up two workshops teaching me. They charge for lessons, and they charge more for the bandages." } },
    _none = { { id = "tp_none", text = "I do not know, friend, and if I did, the goblins would have taught me to charge for it. Buy some shot and ask me again." } },
  },
}

P:NPC {
  key = "jinsora", id = TODO_NPC("Jin'sora"), name = "Jin'sora", title = "Bowyer",
  bible = "bibles/jinsora.md", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "dry" }, values = { "proud", "practical" },
  notices = { "class" },
  impression = {
    first = "Jin'sora thinks little of Kaja and her noisy guns.",
    third = "{name} met Jin'sora, the Darkspear bowyer of Orgrimmar's Valley of Honor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "A good bow be quiet, friend, like you. Come, let me show you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "A good bow be quiet, mon. Not like you." },
    { id = "g_hi", text = "A good bow be quiet, mon. Not like Kaja's noisy sticks down in the Valley of Strength." },
    { id = "g_back", when = { metBefore = true }, text = "Back for a better bow, I hope, and not for Kaja's thunder." },
    { id = "g_flinch", text = "Did you hear that bang just now? That be the third one this morning, and every bird in the valley flown off to the Barrens because of it." },
    { id = "g_troll", when = { race = "Troll" }, text = "A Darkspear, good! You'll know a proper bow when you hold one, not like these orcs who think louder be better." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "You draw with your elbow too high, hunter. Drop it a finger's width and your arrows will stop wandering to the left." },
  },
  start = "hello",
  nodes = {
    js_hunt = {
      lines = {
        { id = "js_hunt_l", narr = "She plucks a string and listens to it hum before she answers.", text = "Every month, mon, out in the Barrens where the thunder lizards come down to drink. A bowyer who doesn't hunt be like a cook who doesn't eat, so I test every new bow on something that might bite back. Last season a lizard knocked me flat into the riverbed, and I made a very good bow from it afterward." },
      },
      choices = {
        { text = "What did you make from the lizard?", next = "js_hu_lizard" },
        { text = "What's the hardest beast to bring down?", next = "js_hu_hard" },
        { text = "Take only what you need, and thank the beast after.", next = "js_hu_need", fx = { align = { light = 1 } } },
        { text = "Trophies prove skill. I'll hunt whatever I please.", next = "js_hu_trophy", fx = { align = { light = -1 } } },
        { text = "Enough about hunting. Something else.", next = "BACK" },
      },
    },
    js_hu_lizard = {
      lines = { { id = "js_hu_lizard_l", text = "A bow with a lizard-sinew string, mon, that sings a little lower than the rest. I sold it to a tauren hunter who said it sounded like thunder far away, and Kaja be jealous of it to this day." } },
      choices = {
        { text = "Kaja, jealous of a bow? Truly?", next = "BACK", reply = "She never say so, mon, but she asked the price twice, and that be enough for me.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    js_hu_hard = {
      lines = { { id = "js_hu_hard_l", text = "A kodo, mon, because it be too big to fall where you shoot it and too stubborn to know it should. Put three arrows in a kodo and it just walks away from you, offended, and you follow it for a whole day." } },
      choices = {
        { text = "Did you ever manage to bring one down?", next = "BACK", reply = "Once, with tauren helping, and they made me apologize to it after. I didn't mind, mon.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    js_hu_need = {
      lines = { { id = "js_hu_need_l", text = "Dat be the jungle way, mon, and the tauren way too. A hunter who takes too much soon finds the hills empty and his bow gathering dust." } },
      choices = {
        { text = "I'll hunt that way, then.", next = "BACK", reply = "Good, mon, and come buy your arrows from me when you do." },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    js_hu_trophy = {
      lines = { { id = "js_hu_trophy_l", text = "Proof of skill, mon, or proof you got more arrows than sense. I sell to trophy hunters, because gold be gold, but I don't hunt with dem." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Jin'sora, and I sell bows and arrows, the best you'll find in the Valley of Honor. Kaja will tell you a gun be better, but a gun scares off everything in the forest for a mile, and a bow lets you take two shots before anyone knows you're there." },
        { id = "h_engineer", when = { profession = "Engineering" }, text = "Jin'sora, and I can smell the black powder on you from here, so you be one of the gun-makers. I'll sell to you anyway, because I be a patient troll, but don't touch the strings with those hands." },
      },
      again = {
        { id = "h_again", text = "I got strings to wax, mon, but I can talk while I do it." },
        { id = "h_again2", text = "Quick, mon, before Kaja fire off another one and I forget what I was sayin'." },
      },
      choices = {
        { text = "Do you still hunt with your own bows?", next = "js_hunt" },
        { text = "Most hunters I've met seem to favor guns.", next = "guns" },
        { text = "Where does your wood come from?", next = "wood" },
        { text = "What makes a good bowstring?", next = "strings" },
        { text = "Do you and Kaja really hate each other?", next = "kaja" },
        { text = "Have you ever fired a gun yourself?", next = "fired" },
        { text = "I'm a hunter. What bow would you recommend?", next = "hunter", when = { class = "HUNTER" } },
        { text = "I make guns, you know. They're not so bad.", next = "engineer", when = { profession = "Engineering" } },
        { text = "I'm a warrior. Why would I want a bow?", next = "warrior", when = { class = "WARRIOR" } },
        { text = "Show me your bows.", next = "BUSINESS" },
        { text = "Farewell, Jin'sora.", next = "END" },
      },
    },
    guns = {
      big = true,
      lines = { { id = "gu_default", text = "A bow be quiet, a bow don't blow up in your face, and a bow you can fix yourself in the middle of the jungle. A gun breaks, and you need a goblin to fix it, and then you owe that goblin money forever." } },
      choices = {
        { text = "Quiet and simple. A bow is the hunter's way.", next = "BACK", reply = "That be the hunter's way, mon, and the jungle's way too. A bow never blow up in your face.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A gun hits harder. I'll take the noise.", next = "BACK", reply = "A goblin gonna own you forever, mon. Enjoy the noise.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    wood = {
      lines = { { id = "wo_default", text = "Ashenvale, mostly, from what the Warsong bring back. The night elves would kill me for sayin' so, but their trees make the best bows on Kalimdor." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    strings = {
      lines = { { id = "st_default", text = "Sinew, twisted tight and waxed every morning before the sun touches it, and no shortcuts, mon. A dry string sings flat and a wet one stretches, and either way your arrow lands somewhere you didn't ask it to." } },
      choices = {
        { text = "Every single morning?", next = "strings_more" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    strings_more = {
      lines = { { id = "sm_default", text = "Every single morning, mon, since I was small on the islands, and I've never once missed. The one day I miss will be the day a centaur comes over the hill, so I don't plan to find out." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    kaja = {
      lines = { { id = "ka_default", text = "Hate be a strong word, mon. We trade insults whenever she comes up the valley, Kaja about my sticks and me about her thunder, and the grunts stop to listen like it be a show." } },
      choices = {
        { text = "So you'd miss Kaja if the stall closed?", next = "kaja_miss" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    kaja_miss = {
      lines = { { id = "km_default", text = "I never say dat out loud, and you won't either, if you want to buy from me again. Who else would I argue with all day long?" } },
      choices = { { text = "Your secret's safe. Something else.", next = "BACK" } },
    },
    fired = {
      lines = { { id = "fi_default", text = "Once, to see what all the noise was about, and I couldn't hear out of my left ear for two days. Now you tell me true, mon: have you ever fired one of those things?" } },
      choices = {
        { text = "I have, and I liked it.", next = "fi_liked", fx = { affinity = -1, trait = { honest = 1 } } },
        { text = "Never. I trust a bowstring over powder.", next = "fi_never", fx = { affinity = 1, trait = { cautious = 1 } } },
        { text = "Once, and I nearly lost my eyebrows.", next = "fi_brows", fx = { affinity = 1, trait = { witty = 1 } } },
      },
    },
    fi_liked = {
      lines = { { id = "fl_default", text = "Well, at least you be honest about it, mon, not like dem hunters who buy from Kaja in the morning and sneak to me at night." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    fi_never = {
      lines = { { id = "fn_default", text = "Good, and keep it that way. Your ears will thank you when you be old and can still hear a raptor in the grass." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    fi_brows = {
      lines = { { id = "fb_default", text = "Ha! Den you learn the lesson cheaper dan most. Kaja's goblin suppliers lose their eyebrows every season, and Kaja calls it the cost of doing business." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    hunter = {
      lines = { { id = "hu_default", text = "The strongest one you can pull without shaking, mon, and not the prettiest. A pretty bow you can't draw be just a decoration for your back." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    engineer = {
      big = true,
      lines = { { id = "en_default", text = "Not so bad, says the one who builds them, while the rest of the valley picks the soot out of its ears. Tell me, gun-maker, what you tink a weapon should be?" } },
      choices = {
        { text = "Loud and frightening. Fear wins half the fight.", next = "BACK", reply = "Fear wins half, mon, but a misfire loses the other half. I'll keep my bow, thank you.", fx = { align = { order = -1 } } },
        { text = "Quiet and reliable. You've a point there.", next = "BACK", reply = "Ha! You hear that, valley? The gun-maker agree with Jin'sora. Quiet and reliable, mon.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    warrior = {
      lines = { { id = "wa_default", text = "Ever shout at somethin' across a river, mon? It don't work. Shoot it once and it come running to you, which a warrior like anyway." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  },
  topics = {
    _none = { { id = "tp_none", text = "No idea, mon, and I can't hear myself think over Kaja's banging. Ask me about bows instead." } },
  },
}

-- Kartra Bloodsnarl
P:NPC {
  key = "og_kartra", id = TODO_NPC("Kartra Bloodsnarl"), name = "Kartra Bloodsnarl", title = "Alterac Valley Battlemaster",
  race = "Orc", gender = "female", bible = "bibles/townsfolk.md", role = "soldier", tier = "service",
  communities = { "orgrimmar" }, temper = { "stern", "practical" }, values = { "duty", "loyalty" },
  notices = { "race", "class" },
  impression = {
    first = "She makes every eager volunteer name a relief.",
    third = "{name} spoke to Kartra Bloodsnarl about the Frostwolf watch in Alterac Valley.",
  },
  greetings = {
    { id = "g_default", text = "If you're here for Alterac, tell me how long you can stand in snow." },
    { id = "g_back", when = { metBefore = true }, text = "Have you found someone you trust to take the next watch?" },
  },
  notice = {
    { id = "n_race", cat = "race", when = { race = "Orc" }, text = "Some orcs born under a red sun think snow is soft. Wait until the wind packs it against a tower door." },
    { id = "n_class", cat = "class", when = { class = "SHAMAN" }, text = "Ask the wind which way the snow is driving, shaman. Every archer on our walls will want to know." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "hello_default", text = "I can find a hundred axes to take a tower for the Frostwolves. Give me four warriors who will stay there when the rest run north, and we can hold it." } },
      again = {
        { id = "h_again1", text = "There's time before I call the next name." },
        { id = "h_again2", text = "You still have my ear, {class}." },
      },
      choices = {
        { text = "What do the four do?", next = "tower" },
        { text = "What keeps the Frostwolves in that valley?", next = "home" },
        { text = "I'd like to join the battle for Alterac Valley.", next = "BUSINESS" },
        { text = "May your watch be short.", next = "END" },
      },
    },
    tower = {
      lines = { { id = "tower_default", text = "Two watch the road. One watches the slope everyone swears is too steep to climb. The fourth gets warm enough to take over from any of them." } },
      choices = {
        { text = "Have you seen someone come up that slope?", next = "slope" },
        { text = "I'd take a turn on the slope.", next = "BACK" },
      },
    },
    slope = {
      lines = { { id = "slope_default", text = "A dwarf with an axe in each hand, using them like picks. I was angry for a week that none of us had thought of it." } },
      choices = {
        { text = "I'll give the slope a second look.", next = "BACK" },
      },
    },
    home = {
      lines = { { id = "home_default", text = "Our dead lie there. Our young learn to hunt there. Ask a Stormpike how much ore he'd take to let us dig under his hearth." } },
      choices = {
        { text = "That answers my question.", next = "BACK" },
      },
    },
  },
  topics = {
    frostwolf = { { id = "tp_frostwolf", text = "Drek'Thar knows the sound of those mountains in every season. Listen when he tells you trouble is coming." } },
    _none = { { id = "tp__none", text = "If it won't help us hold the valley, it can wait for someone with warmer feet." } },
  },
}

-- Deze Snowbane
P:NPC {
  key = "og_deze", id = TODO_NPC("Deze Snowbane"), name = "Deze Snowbane", title = "Arathi Basin Battlemaster",
  race = "Scourge", gender = "female", bible = "bibles/townsfolk.md", role = "soldier", tier = "service",
  communities = { "orgrimmar" }, temper = { "wry", "calculating" }, values = { "order", "cunning" },
  notices = { "class", "magic" },
  impression = {
    first = "She wants a warning while there's still time to help.",
    third = "{name} heard Deze Snowbane's advice on defending Arathi Basin.",
  },
  greetings = {
    { id = "g_default", text = "How quickly can you count to five while someone's trying to kill you?" },
    { id = "g_back", when = { metBefore = true }, text = "I trust you've been practising your arithmetic." },
  },
  notice = {
    { id = "n_class", cat = "class", when = { class = "ROGUE" }, text = "A rogue should know that an empty flag can have excellent company." },
    { id = "n_magic", cat = "magic", when = { class = "MAGE" }, text = "When you turn someone into a sheep, do include it in the count. In my experience they turn back." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "hello_default", text = "The Defilers get the most moving accounts of brave last stands at the farm. I'd trade the lot for one warning about the five riders on their way there." } },
      again = {
        { id = "h_again1", text = "I can spare a few more seconds." },
        { id = "h_again2", text = "There's still time to improve the report." },
      },
      choices = {
        { text = "What should I call out?", next = "warning" },
        { text = "Can you really see the whole battle from the mill?", next = "mill" },
        { text = "I'd like to fight in Arathi Basin.", next = "BUSINESS" },
        { text = "I'll leave you to your recruits.", next = "END" },
      },
    },
    warning = {
      lines = { { id = "warning_default", text = "Give us the place and the number coming. If you're feeling especially industrious, mention the road they're on." } },
      choices = {
        { text = "What if I only see one?", next = "alone" },
        { text = "I'll keep it short.", next = "BACK" },
      },
    },
    alone = {
      lines = { { id = "alone_default", text = "Call out one. If a second appears out of thin air and puts a knife in your back, amend your report at the earliest opportunity." } },
      choices = {
        { text = "I'll try to be prompt.", next = "BACK" },
      },
    },
    mill = {
      lines = { { id = "mill_default", text = "You can see the roads beautifully. It's the six feet immediately behind you that give most people trouble up there." } },
      choices = {
        { text = "I'll keep my back away from the cliff.", next = "BACK" },
      },
    },
  },
  topics = {
    arathi_basin = { { id = "tp_arathi_basin", text = "The farm is close enough to look safe. It is a remarkable illusion." } },
    _none = { { id = "tp__none", text = "I could invent a remarkably precise figure for you, but it would do neither of us any good." } },
  },
}
