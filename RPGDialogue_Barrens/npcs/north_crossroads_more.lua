-- North of and at the Crossroads: Kranal Fiss, the orc shaman who hands young shaman their first
-- taste of fire, and Sikwa, the Crossroads stable master. Voices: bibles/north_crossroads_more.md
local P = RPGDialogueAPI:Pack("rpgd.barrens")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Kranal Fiss: fire shaman north of the Crossroads.
---------------------------------------------------------------------------
P:NPC {
  key = "kranal", id = TODO_NPC("Kranal Fiss"), name = "Kranal Fiss",
  bible = "bibles/north_crossroads_more.md", role = "questgiver", tier = "quest",
  temper = { "fierce", "warm" }, values = { "ambitious", "loyal" },
  notices = { "class", "race" },
  impression = {
    first = "His eyes look as if something burns just behind them.",
    third = "{name} met Kranal Fiss, an orc shaman north of the Crossroads who teaches the ways of fire.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ha! The fire leaps when you come near, {class}, and so do I. Come and warm yourself; you've earned a seat by these flames." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've come back to my fire. It burns hotter around those I don't trust, so speak your piece and keep your hands where I can see them." },
    { id = "g_hi", text = "Come closer to the fire, {class}, unless you're afraid of it. Most people are, and they're right to be." },
    { id = "g_shaman", when = { class = "SHAMAN", questActive = TODO_QUEST("Call of Fire") }, text = "Your trainer sent you out to me, did he? Then you're ready for the next sapta, the sapta of fire, and I can see the wanting in your eyes already." },
  },

  notice = {
    { id = "n_lock", cat = "class", when = { class = "WARLOCK" },
      text = "Your fire is green at the edges, warlock. Keep it away from mine, because they don't get along." },
    { id = "n_troll", cat = "race", when = { race = "Troll", class = "SHAMAN" },
      text = "A Darkspear shaman. Your people kept the spirits close when mine forgot them, and I've never forgotten that we owe you for it." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Kranal Fiss, and I keep the fire for the young shaman of the Horde, the ones strong enough in the ways of earth to want more. You've tasted the earth's power already, and now you're hungry for more, and fire answers hunger better than any other element." },
        { id = "h_torch", when = { class = "SHAMAN", questActive = TODO_QUEST("Call of Fire"), minLevel = 13 },
          text = "Your spirit burns brighter than any torch I've ever seen, and you should be proud of it. Go on down this path, and the elements will be yours to command, and the Horde will look to you for guidance." },
      },
      again = {
        { id = "h_again", text = "The fire's warm, {class}, and I'm in no hurry." },
        { id = "h_again2", text = "Fire doesn't wait, but I can." },
      },
      choices = {
        { text = "What do you make of the Burning Blade?", next = "kf_blade" },
        { text = "What is fire to a shaman?", next = "fire" },
        { text = "Where do I go for the fire sapta?", next = "telf", when = { class = "SHAMAN" } },
        { text = "Doesn't it get lonely out here in the hills?", next = "hills" },
        { text = "What's to the north of here?", next = "north" },
        { text = "Brine says the Horde needs menders more than burners.", next = "brine" },
        { text = "What happens to the young ones who fail the fire?", next = "fail" },
        { text = "Your children run wild around the homestead.", next = "w5_kids" },
        { text = "I'll leave you to your fire.", next = "END" },
      },
    },
    kf_blade = {
      lines = {
        { id = "kf_blade_l1", narr = "The fire beside him flares, then sinks low.", text = "The Burning Blade play at fire, but what they hold isn't fire at all. It's the same green rot the warlocks fed us before we ever crossed the Dark Portal, wearing fire's colours like a stolen cloak. True fire burns and then gives back its warmth, and theirs only takes." },
      },
      choices = {
        { text = "How can you tell their fire from yours?", next = "kf_bl_tell" },
        { text = "Why do orcs still join them?", next = "kf_bl_join" },
        { text = "Some of them could still be brought back to the spirits.", next = "kf_bl_save", fx = { align = { light = 1 } } },
        { text = "No mercy. Burn every last one of them out.", next = "kf_bl_burn", fx = { align = { light = -1 } } },
        { text = "I'd like to speak of something else.", next = "BACK" },
      },
    },
    kf_bl_tell = {
      lines = { { id = "kf_bl_tell_l1", text = "Hold your hand near mine, and it warms you. Hold it near theirs, and it aches in the bones like the cold before a sickness. The spirits won't come anywhere near it, and neither should you." } },
      choices = {
        { text = "I'll trust the ache.", next = "BACK", reply = "Good. It's the wisest thing your body knows.", fx = { affinity = 1 } },
        { text = "Something else, Kranal.", next = "BACK" },
      },
    },
    kf_bl_join = {
      lines = { { id = "kf_bl_join_l1", text = "Believe me, {class}, I understand the hunger. Power is quick and the spirits are slow, and an orc in a hurry hears only the first voice that answers him. I only chose to wait for a better voice." } },
      choices = {
        { text = "I'm glad you waited.", next = "BACK", reply = "So is the fire.", fx = { affinity = 1 } },
        { text = "Let's move on.", next = "BACK" },
      },
    },
    kf_bl_save = {
      lines = { { id = "kf_bl_save_l1", text = "Thrall would say so, and I've seen it done once. A young one from Dustwind Cave came to my fire half-starved, with the green still in his eyes, and he sits with the earth shaman at the Crossroads now. Once in all these years, but once is not never." } },
      choices = {
        { text = "Once is worth the trying.", next = "BACK", reply = "It is. Keep one hand open, and keep the other on your weapon.", fx = { affinity = 1 } },
        { text = "Another question.", next = "BACK" },
      },
    },
    kf_bl_burn = {
      lines = { { id = "kf_bl_burn_l1", narr = "He nods slowly, and the flames rise with him.", text = "There's a part of me that agrees, and fire listens to that part a little too eagerly. Hunt them if you must, {class}, but don't let your fire learn to enjoy it, or you'll end where they began." } },
      choices = {
        { text = "I'll keep my fire clean.", next = "BACK", reply = "See that you do, because I'll know if you don't.", fx = { affinity = 1 } },
        { text = "I wanted to ask about something else.", next = "BACK" },
      },
    },
    w5_kids = {
      lines = { { id = "w5_kids_l", text = "They do. Karu cooks, Okla gathers stones, and Trok runs from bees, as he is doing now. Their mother went to the ancestors when Trok was small, and the spirits keep me on the hill more than a father should be away. They raise each other, mostly. They do it well." } },
      choices = {
        { text = "Will any of them follow the fire?", next = "w5_kids2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w5_kids2 = {
      lines = { { id = "w5_kids2_l", text = "Trok has the hunger for it. He is reckless, and fire loves the reckless. Karu has the patience for water, I think, and Okla listens to stones the way I once listened to flame. I could teach them all fire, as I was taught. I am not sure that I should." } },
      choices = {
        { text = "Let each child find their own element.", next = "BACK", reply = "Yes. The spirits choose. A father only makes the choosing harder if he pushes.", fx = { align = { order = -1 } } },
        { text = "Teach them fire. A father passes on what he knows.", next = "BACK", reply = "That is the old way, and it made me. But I look at Trok and I see what fire did to me first.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    fire = {
      lines = { { id = "fi_default", text = "Fire is more than chaos and destruction, though that's what the young ones come for. It's life and creation too, and the same flame that burns a village warms the hands of everyone in it." } },
      choices = {
        { text = "You said fire answers hunger.", next = "hunger" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hunger = {
      big = true,
      lines = { { id = "hu_default", text = "That's the danger in it. The orcs who called on fel fire wanted power and got it, and look what it cost us, so a shaman must want the flame and still know when to let it go." } },
      choices = {
        { text = "Wanting power isn't wrong. I'll want it.", next = "BACK", reply = "Then want it, but know that the Horde once wanted it too, and we nearly drowned in it. Your hunger will be tested, and I hope it serves you better than ours served us.", fx = { align = { light = -1 } } },
        { text = "I'll learn to let it go, before it takes me.", next = "BACK", reply = "Letting go is the harder lesson, and you've said it before the flame taught you why. Hold to it when the fire roars loudest, because that's when it will ask you for everything.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    telf = {
      lines = { { id = "te_default", text = "Along the Southfury River in Durotar there's a hidden trail up one of the highest peaks in that land. At the top is the Shrine of the Dormant Flame, and Telf Joolam watches over it, so take him the torch I give you." } },
      choices = {
        { text = "What will Telf ask of me?", next = "telf2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    telf2 = {
      lines = { { id = "t2_default", text = "He'll want fire tar from the Razormane spellcasters in the east of the Barrens, and a pouch of reagents, so he can make the sapta. Then you'll face the manifestation of fire on that mountaintop, and you'll strike quickly, because it only grows the longer you take." } },
      choices = { { text = "Let me ask you about something else, Kranal.", next = "BACK" } },
    },
    hills = {
      lines = { { id = "hl_default", text = "The Crossroads is loud, full of grunts and kodo and traders shouting their prices, and the fire won't speak to me over that racket. Out here I can hear it, and the young ones who really want to find me always do." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    north = {
      lines = { { id = "no_default", text = "The road runs north to the Mor'shan gate and on into Ashenvale, so don't wander too far, or you'll find yourself in the elves' lands. They don't take kindly to orcs, and they take even less kindly to orcs carrying fire." } },
      choices = { { text = "Can we turn to something else, Kranal?", next = "BACK", fx = { learn = { "warsong" } } } },
    },
    brine = {
      lines = { { id = "bn_default", text = "Does she now? Brine's a good shaman, and stubborn as a thunder lizard, and she's not wrong, exactly. But a Horde surrounded by centaur and quilboar and elves needs both, {class}, and someone has to teach the young ones how to burn without becoming what we were." } },
      choices = {
        { text = "Then fire and water aren't truly enemies.", next = "brine2" },
        { text = "You two must argue often.", next = "brine2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    brine2 = {
      lines = { { id = "bn2_default", text = "Whenever we meet, and we meet about once a year, at the Crossroads, over a fire she complains about. The elements argue too, and the shaman who learns to hear all four arguing at once is the one who'll lead the rest of us." } },
      choices = { { text = "All four at once. Something else.", next = "BACK" } },
    },
    fail = {
      lines = { { id = "fl_default", text = "Some come back from the mountaintop burned and angry, and I sit them by this fire until the anger goes. A few never climb at all, and that's no shame, because the earth will still answer them. The fire only wants those it can trust." } },
      choices = {
        { text = "And the ones who want it too much?", next = "fail2" },
        { text = "Fire trusting anyone sounds dangerous.", next = "BACK", reply = "Dangerous, yes, and that's why I choose my students carefully. Fire forgives nothing." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    fail2 = {
      lines = { { id = "fl2_default", text = "Those I send back to their trainers in Orgrimmar with a word, quietly. The warlocks of the old Horde wanted fire too much, and you can still see what they left behind in Durotar's scorched earth. I won't make another of them." } },
      choices = {
        { text = "I'm a warlock. Not every one of us is the old Horde.", next = "BACK", reply = "Perhaps not, and I'll judge you by your deeds, {class}. But I'll watch your deeds closely.", when = { class = "WARLOCK" } },
        { text = "I'd like to talk about something else, Kranal.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I learned the spirits again from Thrall's teachers, after the camps. My grandmother would have been ashamed it took so long." } },
    advice = { { id = "tp_ad", text = "Never stand downwind of your own fire, {class}. I learned that one with my eyebrows." } },
    _none = { { id = "tp_none", text = "The fire doesn't know, and neither do I." } },
  },
}

---------------------------------------------------------------------------
-- Sikwa: stable master at the Crossroads.
---------------------------------------------------------------------------
P:NPC {
  key = "sikwa", id = TODO_NPC("Sikwa"), name = "Sikwa", title = "Stable Master",
  bible = "bibles/north_crossroads_more.md", role = "stablemaster", tier = "service",
  communities = { "crossroads" }, temper = { "calm", "sharp" }, values = { "loyal", "practical" },
  notices = { "pet" },
  impression = {
    first = "She has no patience for owners who neglect their companions.",
    third = "{name} met Sikwa, the stable master at the Crossroads.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Welcome back, friend. Your companion's stall is ready." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Welcome to the stables. Mind where you step." },
    { id = "g_hi", text = "Welcome to the Crossroads stables. Water's in the trough, so mind where you step." },
    { id = "g_hunter", when = { class = "HUNTER" }, text = "A hunter with a companion at heel, good. Let me see how you've been treating your friend." },
  },
  notice = {
    { id = "n_pet", cat = "pet", when = { class = "HUNTER", pet = { type = "Beast" } },
      text = "{pet} is limping on a forepaw, and you haven't noticed. Look at it before you set out again." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Sikwa, and I keep the stables here, which means I keep the beasts that the hunters of the Barrens can't take with them. Each beast gets fed and watered and walked, and every owner gets told off if they've neglected it." },
      },
      again = { { id = "h_again", text = "The beasts need their evening walk soon, but I have a moment." } },
      choices = {
        { text = "Good stables keep the Crossroads strong.", next = "BACK", reply = "They do. A rider who walks home because his wolf went lame is no use to anyone.", fx = { align = { order = 1 } } },
        { text = "Stables are just barns.", next = "BACK", reply = "Then sleep in one.", fx = { align = { order = -1 } } },
        { text = "I'd like to stable my companion.", next = "BUSINESS", when = { class = "HUNTER" } },
        { text = "What beasts do the Barrens hunters tame?", next = "beasts" },
        { text = "Is the Crossroads safe for the animals?", next = "safe" },
        { text = "You hunted with a lion of your own once.", next = "lion" },
        { text = "What do you make of Reggifuz?", next = "reggifuz" },
        { text = "You watch the road more than the stalls.", next = "road" },
        { text = "How should I be caring for my companion?", next = "care", when = { class = "HUNTER" } },
        { text = "Farewell, Sikwa.", next = "END" },
      },
    },
    beasts = {
      lines = { { id = "be_default", text = "Lions, mostly, from the savannah, and the odd raptor from the Lushwater, which I'd rather they didn't bring here, since raptors eat the other guests. Once a young orc brought me a zhevra and swore it was tame, and it kicked a hole in my fence." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    safe = {
      lines = { { id = "sa_default", text = "Safer than out on the plains, with the Kolkar raiding and the Razormane prowling the hills. When the centaur come at the walls, I let the beasts loose behind the inn and they make their own trouble for anyone who gets past the gate." } },
      choices = {
        { text = "You'd let them fight?", next = "fight" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    fight = {
      big = true,
      lines = { { id = "fi_default", text = "A caged beast dies afraid, and a free one dies fighting, if it dies at all. Some owners would rather I kept their companions locked away and safe, but I'd rather give them a chance." } },
      choices = {
        { text = "Their owners trusted you to keep them safe.", next = "BACK", reply = "They trusted me to keep them alive, and a beast that can't run or bite won't stay alive long. You've a point, though, and I'll not take a risk with a pet that isn't mine to take.", fx = { align = { order = 1 } } },
        { text = "Better free and fighting than caged and afraid.", next = "BACK", reply = "You understand it as a hunter does, then. The Earth Mother made no creature for a cage, and I sleep better knowing they had their chance.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    lion = {
      lines = {
        { id = "li_default", text = "For twenty years, from the time she was a cub with oversized paws until she was grey around the muzzle and slept through most of the day. We hunted from Mulgore to the Stonetalon foothills, and she never once brought down more than we needed." },
        { id = "li_hunter", when = { class = "HUNTER" }, text = "For twenty years, {class}, which is a long time to share every meal and every bedroll with another heart. You'll understand it better than most, so I won't pretend it was simple." },
      },
      choices = {
        { text = "What happened to her?", next = "lion_end" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    lion_end = {
      lines = { { id = "le_default", text = "She grew old and lay down in the grass near the Gold Road one evening, and she did not get up, which is the best death the Earth Mother gives. I sat with her until An'she rose, and then I came here instead of taming another." } },
      choices = {
        { text = "Have you thought of taking another companion?", next = "old_lion" },
        { text = "I'm sorry, Sikwa.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    old_lion = {
      lines = { { id = "ol_default", text = "The old lioness in the corner belonged to a hunter who went into the Wailing Caverns and did not come out. A heart is not a stall, to be filled again the next morning. I keep her instead, and that is enough for me." } },
      choices = {
        { text = "Grief has its own pace. You're right to honor it.", next = "BACK", fx = { align = { light = 1 } } },
        { text = "The dead are gone. The living hunters need you.", next = "BACK", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    reggifuz = {
      lines = { { id = "re_default", text = "He keeps the stable in Ratchet, and when we meet on the road we argue over whether a beast is a friend or a feed bill. He is greedy, but he is not cruel, and he has never once let a beast go hungry to save a copper, which I did not expect of a goblin." } },
      choices = {
        { text = "He says your loose beasts would cost him three fences.", next = "reggifuz_fence" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    reggifuz_fence = {
      lines = { { id = "rf_default", text = "Four, if he counted honestly, and he never does. Let him keep his fences in Ratchet; the beasts I let loose have bitten more Kolkar than his ledger ever will." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    road = {
      lines = { { id = "ro_default", text = "The road is where the trouble comes from, and the beasts smell it before the guards see it. When the lions in the stalls go quiet and turn their heads west, I tell the gate, and the gate has learned to listen." } },
      choices = {
        { text = "What comes from the west?", next = "road_kolkar" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    road_kolkar = {
      lines = { { id = "rk_default", fx = { learn = { "centaur" } }, text = "The Kolkar, from their camps out past the Stonetalon road, and sometimes the Razormane from the hills to the south. The centaur ride beasts half-starved and whipped, and my lions can smell that too, which makes them angrier than any war drum." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    care = {
      lines = {
        { id = "ca_default", text = "Feed {pet} before you feed yourself, check the paws every evening, because the Barrens grass hides thorns, and never leave it to guard your camp alone while you sleep. A companion is not a tool, and it knows when you treat it like one." },
        { id = "ca_tauren", when = { race = "Tauren" }, text = "As your elders taught you, child of Mulgore, if they taught you well: feed {pet} first, check its paws at dusk, and thank it at the end of each hunt. I've seen too many young tauren forget the last part once they leave home." },
      },
      choices = {
        { text = "Which foods does it need out here?", next = "care_feed" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    care_feed = {
      lines = { { id = "cf_default", text = "Fresh meat for the cats and wolves, and the plainstrider meat is lean and good, though Zargh charges too much for it. Never feed a beast centaur rations, whatever the grunts say, because I've no idea what goes into them and neither do the centaur." } },
      choices = {
        { text = "I'll remember, Sikwa.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I hunted with a lion of my own for twenty years. When she died, I took this post instead of taming another." } },
    advice = { { id = "tp_ad", text = "Check your companion's paws every evening. The grass here hides more thorns than it shows." } },
    centaur = { { id = "tp_centaur", next = "road_kolkar", text = "The centaur whip their beasts until they hate the world, and then they ride them at our walls." }, { id = "tp_centaur2", text = "When the lions go quiet and look west, the Kolkar are coming. That's all I need to know of them." } },
    _none = { { id = "tp_none", text = "I don't know, but the old lion in the corner stall might. She's seen more of the Barrens than I have." } },
  },
}
