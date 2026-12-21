-- The Crossroads. Voice: bibles/crossroads.md
-- Thork holds the walls, Sergra holds the road, Mankrik holds a grudge.
local P = RPGDialogueAPI:Pack("rpgd.barrens")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "thork", id = TODO_NPC("Thork"), name = "Thork",
  bible = "bibles/crossroads.md", role = "soldier", tier = "quest",
  communities = { "crossroads" }, temper = { "firm" }, values = { "loyal", "dutiful" },
  notices = { "race", "kit", "origin", "lock_shards" },
  impression = {
    first = "He will not spend soldiers on a grieving man's vengeance.",
    third = "{name} met Thork, the steadfast orc who holds the Crossroads for the Warchief against every threat in the Barrens.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back to the Crossroads, {class}. The walls hold a little easier when people like you are walking the roads around them." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back at the Crossroads, then. Mind the rules of my town while you're here; I'll be watching to see that you do." },
    { id = "g_home", text = "Make yourself at home at the Crossroads, {class}, and mind your own business while you do. The Horde shares its fire, not its secrets." },
    { id = "g_back", when = { metBefore = true }, text = "Back on the road, I see. The Crossroads is glad of you, so don't let it go to your head." },
    { id = "g_away", when = { away = 14 }, text = "You've been off the roads for {away}, and the Crossroads held without you, as it always does. Still, it's good to see you back." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown since you first came through this gate, and the Barrens has noticed even if you haven't. Go and put it to use." },
    { id = "g_word_helped", when = { word = "helped" }, text = "My people tell me you've done honest work for the Crossroads. I don't hand out thanks lightly, so take this as one." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "I'm told one of your lies was caught out in this town. I hold these roads by trust as much as by steel, so don't make a habit of it here." },
    { id = "g_kw_resolved", when = { thread = { id = "kolkar_war", state = "resolved" } }, text = "Regthar let Krom'zar's stragglers run home, I hear, and the caravans have come through untouched ever since. I'd have ridden them down myself, but I can't argue with a quiet road." },
  },

  notice = {
    { id = "n_alliance", cat = "race", when = { faction = "Alliance" },
      text = "An Alliance face at the Crossroads? That's bold. You'll get the same welcome as anyone else, once, so don't make me regret it." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "You've been out among the centaur, by the look of it. Get yourself patched up; the Horde needs you standing." },
    { id = "n_walk", cat = "origin", when = { origin = "tauren_long_migration" },
      text = "You came through here on the long walk to Mulgore, I'd wager, small enough to ride on a kodo. Some of my older grunts fought the Kolkar off your people's flanks on that march, and they still talk about how quiet the calves were." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 10 } },
      text = "That bag of yours clinks like a slaver's purse, and I can feel the cold off those shards from here. Every one of them was a life, warlock, so make sure the next ones are quilboar and not caravan drivers." },
  },

  start = "hello",
  nodes = {
    dd_counterattack = {
      lines = {
        { id = "dd_ca_default", text = "So I hear, and I'll drink to it tonight. But a beaten enemy is an angry enemy, and the Kolkar will look for something softer to hit, and the caravans on the south road are soft. Do I pull riders from my walls to guard them, or keep the Crossroads tight?" },
      },
      choices = {
        { text = "Keep the walls tight. The Crossroads matters most.", next = "BACK", reply = "My gut agrees, and now so do you. The caravans will have to travel in bigger groups.", fx = { align = { order = 1 } } },
        { text = "Send riders. Strike the Kolkar before they regroup.", next = "BACK", reply = "Bold, and maybe right. I'll think on it, though I don't like leaving my gate thin with the Razormane still watching.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, Thork.", next = "BACK" },
      },
    },
    xalt_thork = {
      lines = {
        { id = "xalt_thork_default", text = "Plenty report to me, and I'd forget most of them by sundown if I could. The one you mean held the wall during a centaur raid and never asked for thanks, so they stayed in my head." },
        { id = "xalt_thork_kin", when = { alt = { kin = true } }, text = "{alt} took a Kolkar arrow in the shoulder at the north gate and pulled it out before anyone could help. If you're family, I hope you got the same hard hide." },
      },
      choices = {
        { text = "The Crossroads needs people who hold the wall, no questions.", next = "BACK", reply = "Harder to find than you'd think, too. Your friend knew that, and so do you, it seems, so you're welcome on my wall.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Better to ride out and hunt them than wait at the wall.", next = "BACK", reply = "Ride out and you leave a gap behind you, and the Kolkar always find the gap. Hunt them if you like, but I'll be the one holding the wall while you're gone, and I'll not thank you for it.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else, Thork.", next = "BACK" },
      },
    },
    xpt_thork = {
      big = true,
      lines = { { id = "xpt_thork_default", text = "South toward the Stagnant Oasis, where the centaur and the raptors both hunt the caravan road, and west where the Kolkar have grown bold. A company your size could keep the road open for a week, and a week is all I need to get the grain through." } },
      choices = {
        { text = "We'll go where we're needed. The Crossroads comes first.", next = "BACK", reply = "The Crossroads first. That's the kind of company I can use. Take the southern road first, and I'll have the caravans moving by the week's end.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "We'll go wherever the pay is best, Thork.", next = "BACK", reply = "The pay is a bowl of stew and my thanks, and both are better than nothing. If you want gold, go to Ratchet, but the road still needs clearing.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else, Thork.", next = "BACK" },
      },
    },
    xcl_wc = {
      big = true,
      lines = { { id = "xcl_wc_default", text = "Wailing Caverns, eh? You've seen what's been crawling out of those hills, then, from twisted raptors and serpents the size of a kodo to the druids in snakeskin robes who were meant to heal the place. Every caravan I lose on the northern road I lose to something from those caves, so whatever you did down there, the road will feel it." } },
      choices = {
        { text = "The Horde should guard those caves until the land heals.", next = "BACK", reply = "Aye, and I'd put a garrison on them if I had the grunts to spare. Until then, every beast you put down at the mouth of those caves is one less at my gate.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "That's tauren business, Thork. I've done my part.", next = "BACK", reply = "You've done more than most, I'll grant you. But what crawls out of those caves doesn't stop at tauren land, so don't be surprised if it follows you home.", fx = { align = { honor = -1 } } },
        { text = "Those druids down there all wore snakeskin, every last one.", next = "xcl_wc2" },
      },
    },
    xcl_wc2 = {
      lines = { { id = "xcl_wc2_default", text = "The tauren say they were disciples of a night elf named Naralex, who went down to heal the Barrens and fell asleep in his own dream. His followers went after him and came back wrong, and now call themselves the Druids of the Fang. I don't pretend to understand druids, but I know a deserter when I see one." } },
      choices = { { text = "Then I hope the dreamer stays awake, Thork.", next = "BACK" } },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "The kind I haven't seen before. Every orc my age remembers the Silver Hand riding past the camp fences with that glow, and now it walks into my fort wearing Horde colours. If you hold these roads with me, I'll call you an ally and mean it." } },
      choices = {
        { text = "I'll hold the roads with you, Thork.", next = "BACK", reply = "Ally, then, and I'll say so to any grunt who mutters. Hold it well, and nobody here will ask about the glow.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I hold to the Light, Thork, not to your roads.", next = "BACK", reply = "The Light can do as it likes, but the roads are where the Kolkar are. Hold to whatever you want, so long as you're standing with us when they come.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Hands for the wounded and a steady voice for the dying, because the Razormane don't leave many clean cuts. I care little whether your prayers go to the loa or to the shadow, so long as my grunts get back on the wall." } },
      choices = {
        { text = "Then I'll tend your wounded before my own business.", next = "BACK", reply = "Good, because my grunts can't wait on your business. Do that, and they'll learn your name, and the Crossroads remembers who stitched it together.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Your grunts chose the wall. Their wounds are their own affair.", next = "BACK", reply = "They chose the wall, and the wall chose them back, which makes them mine to care for. If you won't tend them, at least stay out of the way of someone who will.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind, Thork.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Along the southern road at dusk, and around the Stagnant Oasis by night, where the water draws them in. Track them back to their camps and I can send grunts to hit them before they hit us, which is how I like to fight." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Along the southern road at dusk, and your {pet} has the nose for it. Put it to work on that road, and it'll find centaur sign before you do." },
      },
      choices = {
        { text = "I'll scout for the wall, Thork, and report back.", next = "BACK", reply = "Scout for the wall, then, and I'll take that gladly. Bring me the camps, and I'll bring them grunts before dawn.", fx = { align = { order = 1 } } },
        { text = "Scouting's too slow. I'll hunt the centaur myself.", next = "BACK", reply = "One hunter alone against a whole camp is a corpse waiting for a buzzard. Do it if you must, but leave me a trail to find your body.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "I need everything I can get. The Kolkar have their stormseers and the quilboar have geomancers who make the thorns move, so if the enemy brings spirits to the fight, I'd be a fool not to bring my own." } },
      choices = {
        { text = "Then I'll answer your call, Thork, like the rest of the garrison.", next = "BACK", reply = "Welcome among them. They'll be glad of you when the stormers come. Report to the wall before dusk, and bring your totems.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll fight beside you, but the spirits aren't the Horde's to command.", next = "BACK", reply = "Maybe they aren't, and I'll leave that to you and the spirits. As long as they're on the field with us, I'll not ask who's holding whose hand.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "There is, though I won't say it too loudly on the wall where the grunts can hear. The Kolkar and the Razormane both scout this road at night, and a blade that watches their scouts without being seen is worth ten that charge them." },
        { id = "xrogue_scourge", when = { race = "Scourge" }, text = "There is, and I've learned to look past what the Forsaken are when they make themselves useful. The Kolkar and the Razormane both scout this road at night, and a blade that watches their scouts without being seen is worth ten that charge them." },
      },
      choices = {
        { text = "A scout who never sees me never reports back.", next = "BACK", reply = "Exactly what I wanted to hear, and keep it quieter than that on the wall. The last scout I had who liked being seen came home across a kodo's saddle.", fx = { align = { honor = -1 } } },
        { text = "I'd rather meet them in the open, under your banner.", next = "BACK", reply = "An honest answer, and the banner will be glad of you. Still, if you ever change your mind, I've got scouts who need finding.", fx = { align = { honor = 1 } } },
        { text = "What else threatens the Crossroads?", next = "threats" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "Only if that thing at your heel forgets whose road this is. The Warchief allows your kind under watch, and I'll keep that watch myself, so keep it leashed and away from the tauren caravans, who've heard enough about the Burning Blade to reach for their spears." },
        { id = "xwarlock_orc", when = { race = "Orc" }, text = "An orc knows what that power cost our people the first time. The Warchief allows it under watch, and I'll be the watch here, so keep whatever you've bound leashed and away from the tauren caravans." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "Only if your demon forgets whose road this is, and it's already eyeing the tauren caravans like it's counting them. The Warchief allows your kind under watch, so call it back to your heel, because I'm watching it and so are the spears behind me." },
      },
      choices = {
        { text = "What I bind answers to me, and I answer to the Warchief.", next = "BACK", reply = "Then we'll get along, as long as the Warchief keeps answering for you. Keep the thing on a short leash near the caravans.", fx = { align = { order = 1 } } },
        { text = "What I carry is my own business, Thork.", next = "BACK", reply = "It's my business too, on my road, with my grunts watching. Keep it quiet and keep it leashed, and we won't need to discuss it again.", fx = { align = { order = -1 } } },
        { text = "Holding the Crossroads must be hard work.", next = "hardest" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "The tauren blame the druids who went down into the Wailing Caverns, and they say their magic has twisted the water underground. I don't know druid business, but I know the oases are shrinking and the Kolkar fight harder over each one, so whatever's wrong, I need it fixed." } },
      choices = {
        { text = "Hold the oases first. We can mend the land once they're ours.", next = "BACK", reply = "Oases first is soldier's thinking, and it's mine too, though the tauren will grumble. Hold the oases, and leave the healing to those who know how.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Fix the caverns first, or there'll be no water left to hold.", next = "BACK", reply = "The tauren would agree with you, and maybe they're right, but I can't send grunts into a cave. If you can mend it, go and mend it, and I'll hold the water until you do.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "On the wall at dusk, when the Razormane come up the road in a pack and my grunts can't reach them before they scatter. Your fire breaks a charge before it starts, but keep it off the grass, because a burning plain doesn't care whose side it's on." },
      },
      choices = {
        { text = "I'll stand the wall at dusk and answer to your sergeant.", next = "BACK", reply = "Good, because my sergeant has been yelling himself hoarse for a mage. Keep your fire off the grass and the grunts will cheer you.", fx = { align = { order = 1 } } },
        { text = "I'll go where my spells are needed, not where I'm posted.", next = "BACK", reply = "Then go, but don't expect the wall to wait for you. If you find where you're needed is somewhere else, at least tell me before the Razormane do.", fx = { align = { order = -1 } } },
        { text = "Let me take this another way, Thork.", next = "BACK" },
      },
    },
    hu_view = {
      lines = {
        { id = "hum_v_default", text = "I make them the reason my walls are as tall as they are. Theramore built Northwatch Hold on the coast south of here, and its soldiers ride out to raid our caravans whenever they think the Warchief isn't looking." },
        { id = "hum_v_undead", when = { race = "Scourge" },
          text = "You'd know their habits better than I would, having been one. Northwatch Hold sits on the coast south of here, and its soldiers ride out after our caravans whenever they think the Warchief isn't looking." },
      },
      choices = {
        { text = "Isn't there a truce with Theramore?", next = "hu_stance" },
        { text = "Northwatch looks like Durnholde's little brother.", next = "BACK", reply = "Ha! I've thought it a hundred times, and I never saw Durnholde from the outside. A human fort is a human fort, {class}, all walls and arrogance.", fx = { opinion = { humans = "distrust" } } },
        { text = "I had something else on my mind, Thork.", next = "BACK" },
      },
    },
    hu_stance = {
      lines = {
        { id = "hum_s_default", text = "There's a truce on paper, and the Lady of Theramore signed it. But Northwatch's captains don't seem to have read it, so I post grunts on the southern road and say nothing about it to Orgrimmar unless I have bodies to count." },
      },
      choices = {
        { text = "Then answer them in kind. Burn Northwatch to the ground.", next = "BACK", reply = "If the Warchief ever gives that order, I'll carry the torch myself. Until then, the Crossroads holds, and holding is harder than burning.", fx = { align = { order = -1 }, opinion = { humans = "hate" } } },
        { text = "Hold the road and report it. The Warchief decides.", next = "BACK", reply = "I do exactly that, and it's why the Crossroads still stands. Spoken like someone who'd keep a post, {class}.", fx = { align = { order = 1 }, opinion = { humans = "distrust" }, affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "visit_first", key = true, priority = 34, when = { metBefore = false,
          ["not"] = { any = { { questActive = TODO_QUEST("Disrupt the Attacks") }, { questDone = TODO_QUEST("Disrupt the Attacks") } } } },
          text = "If you're looking for a place on the wall, I've got enough guards. I need someone willing to go after the Razormane before they reach it." },
        { id = "visit_stern", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Disrupt the Attacks"), npcFlagBefore = "thork_intro_stern", ["not"] = { npcFlag = "thork_report" } },
          text = "Give me your count, starting with the water seekers. I want to know how hard we hit the Razormane." },
        { id = "visit_cautious", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Disrupt the Attacks"), npcFlagBefore = "thork_intro_cautious", ["not"] = { npcFlag = "thork_report" } },
          text = "I watched for you from the gate. How much trouble did the Razormane give you?" },
        { id = "visit_ready", priority = 25, when = { questReady = TODO_QUEST("Disrupt the Attacks"), ["not"] = { npcFlag = "thork_report" } },
          text = "The watch saw fighting out by the Razormane camps. How did it go?" },
        { id = "h_dd_counterattack", tags = { "news" }, when = { questDone = TODO_QUEST("Counterattack!") },
          text = "Regthar Deathgate's runner came through this morning, and he says the Kolkar threw everything they had at his stockade and broke on it, with your help. If the centaur are bleeding in the south, they'll think twice about my walls." },
        { id = "h_alt_kin", tags = { "news" }, when = { alt = { kin = true } },
          text = "Another {altrace} with your look reported to me, a {altclass} named {alt}, and went out after the Kolkar the same day. If you're blood of theirs, I'll put you to the same work." },
        { id = "h_alt_far", tags = { "news" }, when = { alt = { notKin = true } },
          text = "{alt} came through the gates a while back, a {altrace} who asked more questions about the Crossroads than any spy I've ever caught. I decided they weren't a spy, since spies don't ask that many." },
        { id = "h_alt_higher", tags = { "news" }, when = { alt = { higher = true } },
          text = "I hear {alt} has gone south past Camp Taurajo and kept going, which is further than most who leave by this gate. Remember the Crossroads when you're that far out, because it remembers you." },
        { id = "h_pt_band", tags = { "news" }, when = { party = { size = 4 } },
          text = "That's a proper war band you've brought to my crossroads. The centaur raid in fours and fives, so they'll think twice before they come at you, and most of the travellers I send down that road get no such respect." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin at the Crossroads. Every kind of trouble meets here, and I'm not yet sure which kind you are." },
        { id = "h_default", key = true,
          text = "I'm Thork, and I keep the Crossroads for the Warchief. Every road in the Barrens meets here, and so does every kind of trouble, and an orc doesn't give ground to either." },
        { id = "h_cl_wc", tags = { "news" }, when = { cleared = "Wailing Caverns", faction = "Horde" }, text = "My scouts say someone went deep into the Wailing Caverns, and the howling from the hills has changed its tune since. If that was you, I'd like to hear about it." },
        { id = "h_journey", key = true, tags = { "news" }, when = { questActive = TODO_QUEST("Journey to the Crossroads") },
          text = "Welcome to the Crossroads. I'm Thork, and I've more work than warriors. Can you help me stop the Razormane raids?" },
        { id = "h_disrupt", when = { questActive = TODO_QUEST("Disrupt the Attacks"), ["not"] = { questReady = TODO_QUEST("Disrupt the Attacks") } },
          text = "The Razormane are gathering for another attack. Go after their water seekers, thornweavers and hunters before they reach the Crossroads." },
        { id = "h_supplies", when = { questActive = TODO_QUEST("Supplies for the Crossroads") },
          text = "The raiders took our supplies. Bring back whatever you can find, because every crate is another week we hold." },
        { id = "h_mankrik", key = true, when = { any = { { heardLine = "mankrik.h_default" }, { heardLine = "mankrik.visit_first" } } },
          text = "Mankrik asked me for soldiers to go after the quilboar. With the Razormane gathering outside our walls, I can't spare a single guard. Could you take the fight to them?" },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman at the Crossroads. Good, because the Barrens are dry as bone, and if you can find water where my scouts can't, you're worth three grunts on my wall." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "A druid at the Crossroads. The Barrens are drying out faster every season, and if your kind can tell me why, you'll do more good than a dozen grunts on my wall." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "Sharp eyes, I hope, hunter, because the Barrens is all open ground, and I need someone who can see the Kolkar coming before they reach my wall." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde. The Crossroads sends more wounded back through that gate than I have beds for, so you'll find work here if you want it." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "A mage at the Crossroads. I don't understand your spells, but I understand a fireball landing among the Kolkar, and my wall could use a few." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Kolkar", min = 30 } }, text = "The caravans have been getting through, and my scouts say the Kolkar have pulled back from the road. I hear your name in that, so keep it up, and the Crossroads will owe you." },
      },
      choices = {
        { text = "Which of the Razormane are we after?", next = "BACK", paged = true,
          when = { metBefore = false, any = { { heardLine = "thork.visit_first" }, { heardLine = "thork.h_journey" }, { heardLine = "thork.h_mankrik" } },
            ["not"] = { any = { { npcFlag = "thork_intro" }, { questActive = TODO_QUEST("Disrupt the Attacks") }, { questDone = TODO_QUEST("Disrupt the Attacks") } } } },
          reply = "Take out their water seekers, thornweavers and hunters. Without those three, they'll have trouble feeding a raiding party.",
          fx = { trait = { stern = 1 }, npcFlag = { set = { "thork_intro", "thork_intro_stern" } } } },
        { text = "Who'll be watching my back once I'm out there?", next = "BACK", paged = true,
          when = { metBefore = false, any = { { heardLine = "thork.visit_first" }, { heardLine = "thork.h_journey" }, { heardLine = "thork.h_mankrik" } },
            ["not"] = { any = { { npcFlag = "thork_intro" }, { questActive = TODO_QUEST("Disrupt the Attacks") }, { questDone = TODO_QUEST("Disrupt the Attacks") } } } },
          reply = "Past the gate you're on your own. Take someone you trust, and decide where to meet if you get separated.",
          fx = { trait = { cautious = 1 }, npcFlag = { set = { "thork_intro", "thork_intro_cautious" } } } },
        { text = "Eight water seekers, eight thornweavers and three hunters are dead.", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Disrupt the Attacks"), ["not"] = { npcFlag = "thork_report" } },
          reply = "That'll slow them down. I'll put a fresh watch on the road while they're counting their losses.",
          fx = { trait = { stern = 1 }, npcFlag = "thork_report" } },
        { text = "Their raiders are down. I say we press the attack.", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Disrupt the Attacks"), ["not"] = { npcFlag = "thork_report" } },
          reply = "I like your nerve. Give my scouts time to find out who's left before you go charging back in.",
          fx = { trait = { brave = 1 }, npcFlag = "thork_report" } },
        { text = "What do you make of humans, Thork?", next = "hu_view" },
        { text = "The Kolkar broke at Regthar's stockade, Thork.", next = "dd_counterattack", when = { questDone = TODO_QUEST("Counterattack!") } },
        { text = "Someone close to me reported to you, Thork.", next = "xalt_thork", when = { alt = true } },
        { text = "The spirits could help you hold the Crossroads, Thork.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Why are the Barrens drying out, Thork?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "What's the hardest part of holding the Crossroads?", next = "hardest" },
        { text = "The Crossroads seems to have enemies on every side.", next = "threats" },
        { text = "I work from the shadows, Thork. Is there a use for that here?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Where do the Kolkar scouts move, Thork?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Some call what I do the old sickness, Thork. Will that be trouble here?", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "I went to the bottom of the Wailing Caverns, Thork.", next = "xcl_wc", when = { cleared = "Wailing Caverns", faction = "Horde" } },
        { text = "We're a company now. Where are we needed most, Thork?", next = "xpt_thork", when = { party = { size = { min = 2 } } } },
        { text = "I'm loyal to the Horde.", next = "END", reply = "I'll hold you to it every time you pass through my gate. Keep your blade sharp and your oath sharper, paladin.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "I look out for myself first, and the Horde second.", next = "END", reply = "Honest, at least, and I'll not forget it. Watch yourself on my roads, because the Crossroads looks after those who look after it.", fx = { align = { honor = -1 } } },
        { text = "Give me a post on the wall, Thork.", next = "warrior", when = { class = "WARRIOR" } },
        { text = "Do you trust the Forsaken at your crossroads?", next = "forsaken", when = { race = "Scourge" } },
        { text = "What does the Crossroads need from a priest, Thork?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Where would a mage do the most good, Thork?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "What kind of trouble am I, Thork?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Farewell, Thork.", next = "END" },
      },
      again = {
        { id = "h_again", text = "The road doesn't stop for talk, so neither do I, for long. Ask." },
      },
    },
    warrior = {
      lines = {
        { id = "wa_default", text = "The wall's the easy part, because it doesn't move. What I need are warriors who'll ride out with the caravans, since the Kolkar never attack a wall; they attack the wagons strung out on the road." },
        { id = "wa_tauren", when = { race = "Tauren" },
          text = "A tauren warrior on my wall would scare most raiders off before they got close, but you're more use out with the kodo caravans, where the Kolkar actually strike." },
      },
      choices = {
        { text = "Then I'll ride with the caravans.", next = "BACK", fx = { affinity = 2, standing = { crossroads = 1 } } },
        { text = "Wouldn't it be better to strike the Kolkar camps first?", next = "warrior_camps" },
      },
    },
    warrior_camps = {
      lines = { { id = "wc_default", text = "Sixty soldiers, that's what I've got, and they've got the whole Barrens to run in. Hit them hard enough when they come and they go find an easier target. That's all holding a road is." } },
      choices = { { text = "Understood.", next = "BACK" } },
    },
    forsaken = {
      lines = { { id = "fk_default", text = "I trust Apothecary Helbrim to brew what he's paid to brew, and to keep his bottles away from my well. The Warchief says your people are Horde, so you're Horde at my crossroads, but I count the bottles." } },
      choices = {
        { text = "Count them, then. We've earned some suspicion.", next = "BACK", reply = "We'll get along, then, because that's more honesty than most of your kind give me. I'll count, and you keep earning, and maybe one day I'll stop.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "Your suspicion is an insult to the Dark Lady.", next = "BACK", reply = "Then she can write to Orgrimmar and complain, and the Warchief can tell me to stop. Until he does, I'll count every bottle.", fx = { affinity = -2, align = { order = -1 } } },
      },
    },
    threats = {
      big = true,
      lines = {
        { id = "t_default", text = "Centaur, quilboar, harpies and the Alliance, in no particular order, and they all want the same thing: the road. The Horde needs that road, so we hold it." },
      },
      choices = {
        { text = "Then I'll help hold it.", next = "BACK", fx = { affinity = 2, standing = { crossroads = 1 } } },
        { text = "That's a lot of enemies.", next = "lot" },
      },
    },
    lot = {
      lines = { { id = "l_default", text = "A lot, though they hate each other too, and most days that's what keeps us alive." } },
      choices = {
        { text = "Which of them worries you most?", next = "northwatch_op" },
        { text = "...", next = "END" },
      },
    },
    northwatch_op = {
      lines = { { id = "nw_default", text = "The humans at Northwatch Hold, building a fort on our side of the water and pointing its guns at our road. The Warchief calls it peace, and he's the Warchief, but you've walked that road, so what do you call it?" } },
      choices = {
        { text = "A broken promise. Theramore is getting ready for war.", next = "nw_war", fx = { affinity = 1, align = { order = -1 }, opinion = { theramore = "distrust", peace = "against" } } },
        { text = "They watch us, we watch them. That's what peace looks like.", next = "nw_peace", fx = { align = { order = 1 }, opinion = { peace = "for" } } },
        { text = "Lady Proudmoore keeps her word. Northwatch is only caution.", next = "nw_jaina", fx = { opinion = { jaina = "trust" } } },
        { text = "My people want quiet. Leave Northwatch be, if they leave us be.", next = "nw_tauren", when = { race = "Tauren" }, fx = { affinity = 1, opinion = { peace = "for" } } },
        { text = "I'll leave that to you, Thork.", next = "BACK" },
      },
    },
    nw_war = {
      lines = { { id = "nww_default", text = "It's in every report I send, and Orgrimmar tells me to hold the road and wait. So I hold the road, and I wait, and I keep my grunts' axes sharp." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    nw_peace = {
      lines = { { id = "nwp_default", text = "Maybe. It's a nervous sort of peace, though, and nervous men with cannons make mistakes, so keep your head down when you pass their walls." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    nw_jaina = {
      lines = { { id = "nwj_default", text = "Her word, maybe, but her soldiers are another matter. Plenty of the marines in that fort sailed with her father, and they don't take orders kindly from his daughter." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    nw_tauren = {
      lines = { { id = "nwt_default", text = "Your people have more patience than mine, and I envy it some days. If Northwatch keeps its guns pointed at the sea, I'll keep my axe on my back." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    hardest = {
      lines = {
        { id = "h_sieve", text = "Every caravan wants an escort, every scout wants a rest, and the centaur raid on the one night I've got neither. The Warchief asked me to hold a crossroads, and some days it feels like holding a sieve." },
      },
      choices = { { text = "You're holding it well.", next = "END", fx = { affinity = 2, standing = { crossroads = 1 } } } },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "I hear every report that reaches these walls, and these are the ones I'll speak to." },
    },
    wailing_caverns = { { id = "tp_caverns", text = "That's the druids' business, and Tonga Runetotem worries about it enough for all of us." } },
    thrall = { { id = "tp_thrall", text = "The Warchief built the Crossroads the same year he built Orgrimmar, because he knew the Barrens would be lost without a fist in the middle of them. I hold it for him, and I'll hold it until he tells me otherwise." } },
    centaur = { { id = "tp_centaur", fx = { learn = { "razorfen" } }, text = "The Kolkar raid the roads from their camps out west and south, and they'd raid my gates too if they thought they'd live through it. Regthar Deathgate deals with them for the Horde, and he deals with them hard." } },
    quilboar = { { id = "tp_quilboar", fx = { learn = { "razorfen" } }, text = "The Razormane are thick around the Crossroads, and every season they get bolder. Their warrens lie south at Razorfen, and if half of what the scouts say is true, something worse than a quilboar is giving the orders down there." } },
    theramore = { { id = "tp_theramore", text = "Jaina Proudmoore keeps her peace with the Warchief, and I respect the Warchief's word. But Theramore's soldiers built Northwatch Hold on our southern coast, and a fort full of human guns is not what I'd call peace." } },
    second_war = { { id = "tp_second_war", text = "In the Second War I was a grunt, and I spent the years after it in a camp with the rest of the lost. I don't talk about either much, and the Crossroads is the first thing I've built that I'm proud of." } },
    forsaken = {
      { id = "tp_forsaken", text = "The Warchief made a pact with the dead of Lordaeron, and I'll keep it. Their apothecaries work out of my town now, and I watch them the way I'd watch any guest who brings their own poisons." },
      { id = "tp_forsaken2", when = { race = "Scourge" }, text = "You serve the Dark Lady, so I'll say it to your face. The Warchief's word protects you here, and as long as you keep it, so will mine." },
    },
    ratchet = { { id = "tp_ratchet", text = "Ratchet is the goblins' port on the coast to the east, and it's Gazlowe's town. Everything that comes into the Barrens by sea comes through Ratchet, and Gazlowe makes sure he's paid for it." } },
    _none = { { id = "tp_none", text = "That's not my concern. My concern is the walls, and keeping them standing for the Horde." } },
  },
}

P:NPC {
  key = "sergra", id = TODO_NPC("Sergra Darkthorn"), name = "Sergra Darkthorn",
  bible = "bibles/crossroads.md", role = "questgiver", tier = "quest",
  communities = { "crossroads" }, temper = { "fierce" }, values = { "proud", "fair" },
  prejudice = { class = "WARLOCK", amount = 10, why = "Lost kin to the lethargy in the camps and has watched the Burning Blade recruit on the Barrens." },
  notices = { "gender", "kit", "lock_armor" },
  impression = {
    first = "She sends people past the walls with a grin.",
    third = "{name} met Sergra Darkthorn, the fierce orc who runs the Crossroads and sends new blood out to prove itself on the Barrens.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Still standing, and not a scratch I can see! I knew you were made of tougher stuff than most; the Barrens hasn't bested you yet." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back again, are you? I'd hoped the Barrens might teach you some manners, but I see it's been too busy to bother." },
    { id = "g_road", text = "You're new here. Good; the Barrens eats the timid, and you don't look timid to me. Now prove it." },
    { id = "g_back", when = { metBefore = true }, text = "You made it back. Most do, the first few times, and then the Barrens gets serious." },
    { id = "g_away", when = { away = 14 }, text = "Well, look who's back after {away}! I had a bet going on whether the Barrens would keep you, and I've just lost it." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "When I first sent you out you were as green as spring grass, and now look at you. The Barrens didn't eat you, so it must have taught you something." },
    { id = "g_word_intimidated", when = { word = "intimidated" }, text = "Somebody tells me you stared down one of our own and they blinked first. I like that, just don't make a habit of it inside the walls." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "I said I'd judge you by what you bring back from the Barrens, and I will. But I'll be watching what comes back with you." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "The Burning Blade's been stirring out on the Barrens, and every one of them started with a little imp. Prove to me you're not the next." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You've brought back more from the Barrens than most, and never anything with horns. I'll call that a start." },
  },

  notice = {
    { id = "n_woman", cat = "gender", when = { gender = "female" },
      text = "A woman out on the Barrens, making her own name. Good! The Horde has more of us than the old clans ever liked to admit, so go and show them." },
    { id = "n_man", cat = "gender", when = { gender = "male" },
      text = "Before you say it: yes, I lead here. If that bothers you, the road out is that way. If it doesn't, we'll get along fine." },
    { id = "n_lock_armor", cat = "lock_armor", when = { class = "WARLOCK", aura = { 687, 696, 706, 1086, 11733, 11734, 11735 } },
      text = "That's demon hide you've wrapped yourself in, isn't it, and it crawls when you move. I've seen the same on the cultists up at Dreadmist Peak, so stand where my scouts can see your face." },
  },

  start = "hello",
  nodes = {
    xpt_sergra = {
      big = true,
      lines = { { id = "xpt_sergra_default", text = "Keep to people you trust, and let their skin be whatever it is. The Horde was nearly destroyed once by orcs who trusted only orcs, and Thrall built it again by doing the opposite, so I'd rather follow his example." } },
      choices = {
        { text = "The Horde is strongest when its peoples fight side by side.", next = "BACK", reply = "Thrall believes it, and I've built this post on it. Go out with whoever will stand beside you, and come back together.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Trust is earned by blood. Kin come first, always.", next = "BACK", reply = "Kin first, and kin last, and that's how the old Horde thought before it nearly died. I'll not stop you, but don't expect me to follow.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Sergra?", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Gladly. The Silver Hand used to decide where orcs could walk, and now I decide where a paladin walks. I'd call that justice, if I cared for the word. Go and tame some of the Barrens, and come back and tell me about it." } },
      choices = {
        { text = "Then send me. I'll gladly earn my place.", next = "BACK", reply = "Earn it, then, and come back to tell me about it. You'll find the Barrens doesn't care what you were, only what you are when the raptors come.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll go where I please, not where I'm sent.", next = "BACK", reply = "Go where you please, then, and you'll find the Barrens goes where it pleases too. I'll be here when you come back, if you come back.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "I send anyone who'll go, and a priest who can keep a grunt breathing until the kodo cart reaches the gate is worth three axes out there. The Razormane have their own geomancers, so if you meet one, show it what real power looks like." } },
      choices = {
        { text = "I'll keep your people breathing, whatever's out there.", next = "BACK", reply = "Good, priest, I hoped you'd say so. Keep them breathing, and I'll keep them fed.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I go out to test myself, not to nurse grunts.", next = "BACK", reply = "Then test yourself, but don't leave a grunt to die while you do it. The Barrens tests everyone, and some of them don't get a second try.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else, Sergra.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Everywhere south of the Gold Road, and everywhere north of it too if you're careless. The Razormane raid from their kraals, the Kolkar from the oases and the Witchwing harpies from the cliffs to the west, so pick one and break it, and then come back to me for the next." } },
      choices = {
        { text = "I'll break them one by one, for the Crossroads.", next = "BACK", reply = "Now you're talking, warrior, and the Crossroads will be grateful. Break them all, one at a time, and come tell me about each.", fx = { align = { honor = 1 } } },
        { text = "I'll break whoever carries the best bounty first.", next = "BACK", reply = "The Kolkar first, because I've put a fat price on them. Bounty or honor, I don't care which, so long as they break.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Everything out here tests us, and complaining never got a grunt through a single one of those tests. The tauren say the Earth Mother made the Barrens hard so that only the strong would stay, and I've never heard a better reason to stay." } },
      choices = {
        { text = "Then I'll meet the test head on.", next = "BACK", reply = "Good, because the test doesn't wait for you to be ready. Pass it, shaman, and the Barrens will be yours to walk.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Out here the clever survive as often as the strong.", next = "BACK", reply = "That's true, and the tauren would say so too. Be clever, then, and strong when you must, and you'll outlast most of my grunts.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Quiet feet will see more of it than most, because the Barrens hides plenty from anyone who stomps. Go and watch the Kolkar camps by the Stagnant Oasis and count the fires they light at night, and you'll have earned your keep before anyone else is awake." },
      },
      choices = {
        { text = "Unseen work is still work, and it wins fights.", next = "BACK", reply = "I've lost more fights to bad scouting than to bad steel. Count those fires, and bring me the number.", fx = { align = { honor = -1 } } },
        { text = "I'll scout, but when it comes to it, I'll fight openly.", next = "BACK", reply = "Fight however you like when the time comes, rogue, but scout first. The ones who skip that part don't come back to argue.", fx = { align = { honor = 1 } } },
        { text = "What else does the Barrens need?", next = "need" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Fire works too well out here, {class}, because the grass has been dry since spring and one careless spell sets a whole plain burning. Use your frost on the raptors and keep your fire for the centaur, and nobody at the Crossroads will have to put out your mistakes." },
        { id = "xmage_troll", when = { race = "Troll" }, text = "A Darkspear who reads books, now that's something new for the Barrens. Fire works too well out here, though, because the grass is dry, so keep your frost for the raptors and your fire for the centaur." },
      },
      choices = {
        { text = "I'll mind the grass. A burnt plain helps nobody.", next = "BACK", reply = "Good, because I've seen the plain burn, and nobody wins. Use the frost, and keep the fire for when it counts.", fx = { align = { order = 1 } } },
        { text = "If the plain burns with the Kolkar on it, so be it.", next = "BACK", reply = "So be it, until the wind turns and it's the Crossroads burning instead. Mind the grass, {class}, or answer to me.", fx = { align = { order = -1 } } },
        { text = "Some of the orcs here seem to resent you.", next = "resent" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Tamed, no, and I'd be sorry to see it, because a land that bites back keeps the Horde sharp. But it can be lived in, if you learn where the water is and who else is drinking from it, and that's what I send people out to learn." } },
      choices = {
        { text = "The Horde should bring order to these plains, wall by wall.", next = "BACK", reply = "Order, perhaps, but wall by wall is slow work. Clear the Kolkar from the oases first, and the walls will follow.", fx = { align = { order = 1 } } },
        { text = "Leave the Barrens wild. That's what makes it worth living in.", next = "BACK", reply = "We agree more than you think. I'd keep it wild if I could, as long as it doesn't bite my caravans too often.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "You'll find plenty, though the tauren caravans will keep their distance and I won't blame them. The Burning Blade have a nest up on Dreadmist Peak to the north, so go and show those cultists what your sort looks like when it serves the Horde, and keep that thing on a short chain while you do it." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "You'll find plenty, though the tauren caravans have already shifted their kodos away from that thing at your heel. The Burning Blade nest up on Dreadmist Peak to the north, so take your {pet} there and let the cultists see what a demon looks like when it serves the Horde." },
      },
      choices = {
        { text = "I'll keep it leashed. The Crossroads has troubles enough.", next = "BACK", reply = "Good, because they do. Keep it leashed, and show the cultists on Dreadmist who you really serve.", fx = { align = { order = 1 } } },
        { text = "What serves me goes where I send it, and nobody else decides.", next = "BACK", reply = "Then send it to Dreadmist and let it eat Burning Blade instead of my patience. The caravans won't forgive a loose one twice.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xorig_beast = {
      lines = { { id = "xbm_default", text = "I remember the hunters from those first seasons, before the palisade was finished, when we slept with our beasts for walls. You've kept to the old way since, so tell me, is the Barrens still teaching you, or have you started teaching it?" } },
      choices = {
        { text = "It's still teaching me, and it's a harsh teacher.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "Lately, the Barrens learns from me.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
      },
    },
    hello = {
      lines = {
        { id = "visit_first", key = true, priority = 34, when = { metBefore = false,
          ["not"] = { any = { { questActive = TODO_QUEST("Plainstrider Menace") }, { questDone = TODO_QUEST("Plainstrider Menace") } } } },
          text = "See that plainstrider out there with its head down? It can see you. Most young hunters learn that halfway through a long chase." },
        { id = "visit_curious", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Plainstrider Menace"), npcFlagBefore = "sergra_intro_curious", ["not"] = { npcFlag = "sergra_report" } },
          text = "Seven beaks, and you've still got breath to spare. I'd like a closer look at those." },
        { id = "visit_brave", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Plainstrider Menace"), npcFlagBefore = "sergra_intro_brave", ["not"] = { npcFlag = "sergra_report" } },
          text = "Seven beaks! If you've enough breath left after all that running, tell me about your hunt." },
        { id = "visit_ready", priority = 25, when = { questReady = TODO_QUEST("Plainstrider Menace"), ["not"] = { npcFlag = "sergra_report" } },
          text = "Let me see the beaks from your hunt. I can tell a good deal from a plainstrider's beak." },
        { id = "h_alt_kin", tags = { "news" }, when = { alt = { kin = true } },
          text = "You put me in mind of {alt}, who I sent out after the plainstriders and who came back with more meat than I'd asked for. Whatever blood you share, I could use that kind of work again." },
        { id = "h_alt_higher", tags = { "news" }, when = { alt = { higher = true } },
          text = "{alt} has made quite a name past the Barrens since I first sent that {altclass} after the zhevra. I take a little of the credit, so don't make me give it back by dying out there." },
        { id = "h_pt_kin", tags = { "news" }, when = { party = { kin = true } },
          text = "You travel with your own kind, I see, which I understand, but don't stay that way too long. I've learned more about fighting from tauren and trolls these past seasons than I learned in all my years among orcs." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead paladin! Now that's a sight for the Barrens. I'll bet you've never been sent past these walls by an orc before." },
        { id = "h_default", key = true,
          text = "I'm Sergra Darkthorn, and I run the Crossroads. Thork holds the walls and I send people out past them, since the Barrens doesn't tame itself." },
        { id = "h_plainstrider", tags = { "news" }, when = { questActive = TODO_QUEST("Plainstrider Menace"), ["not"] = { questReady = TODO_QUEST("Plainstrider Menace") } },
          text = "The plainstriders are out of hand, and they breed faster than we hunt them. Thin the flock and bring me proof." },
        { id = "h_zhevra", when = { questActive = TODO_QUEST("The Zhevra") },
          text = "Zhevra are fast and mean, and they kick like a falling rock. Bring me their hooves and you'll have earned a meal." },
        { id = "h_prowlers", when = { questActive = TODO_QUEST("Prowlers of the Barrens") },
          text = "Prowlers have been stalking the roads. Hunt them down, and show them who the predator is out here." },
        { id = "h_echeyakee", tags = { "news" }, when = { questActive = TODO_QUEST("Echeyakee") },
          text = "Out on the plains is a white savannah cat the hunters call Echeyakee, old and clever and hungry. Call it out with the horn I gave you, and good hunting." },
        { id = "h_jorn", when = { questActive = TODO_QUEST("Jorn Skyseer") },
          text = "Go and see Jorn Skyseer at Camp Taurajo. He'll teach you things about the Barrens that I never could. Tauren listen to the land better than orcs." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "You've brought the spirits out here where the land's still wild, shaman! You'll feel what I feel, that the Barrens are a test and the spirits are watching to see who passes." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "You've the smell of the wild on you, druid! You'll know this land better than any orc, so tell me whether it's really dying or only testing us." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "Thork will want you on the wall, but I'll want you past it, out where the Barrens bites back." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Good, you carry the Light, priest, because the scouts I send past the walls come back with Kolkar arrows in them, when they come back at all." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "The Crossroads has seen your kind before; I can smell the brimstone from here. I'll judge you the way I judge anyone, by what you bring back from the Barrens." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "Brimstone, and plenty of it. I lost kin to the lethargy in the camps, and I know whose craft put it there, so you'll forgive me for being short." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You've earned your place at the Crossroads, I'll admit. Speak, and I'll listen properly." },
      },
      choices = {
        { text = "How close should I get before I strike?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "sergra.visit_first", ["not"] = { npcFlag = "sergra_intro" } },
          reply = "Close enough to see its eye. Come in from the side and let the tall grass hide your feet.",
          fx = { trait = { curious = 1 }, npcFlag = { set = { "sergra_intro", "sergra_intro_curious" } } } },
        { text = "I'd like to see how fast one can run.", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "sergra.visit_first", ["not"] = { npcFlag = "sergra_intro" } },
          reply = "Pick a bird well away from the herd, then. One race should be enough for you.",
          fx = { trait = { brave = 1 }, npcFlag = { set = { "sergra_intro", "sergra_intro_brave" } } } },
        { text = "I've brought seven beaks. What do you look for?", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Plainstrider Menace"), ["not"] = { npcFlag = "sergra_report" } },
          reply = "See the hard ridge on this one? It cracks seeds that would break your teeth. That's a well-fed bird.",
          fx = { trait = { curious = 1 }, npcFlag = "sergra_report" } },
        { text = "Here are all seven. I take back everything I've ever said about chickens.", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Plainstrider Menace"), ["not"] = { npcFlag = "sergra_report" } },
          reply = "Wait till you see what hunts them. A raptor can run one down before it gets its head up.",
          fx = { trait = { witty = 1 }, npcFlag = "sergra_report" } },
        { text = "Do you really think the spirits test us, Sergra?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Do you think the Barrens can be tamed, Sergra?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Some of the orcs here seem to resent you.", next = "resent" },
        { text = "The Barrens seems to need more than soldiers can give.", next = "need" },
        { text = "My beast and I are ready to hunt.", next = "hunter", when = { class = "HUNTER" } },
        { text = "The trolls here seem to answer to you as well.", next = "troll", when = { race = "Troll" } },
        { text = "I'd rather scout the Barrens unseen than hunt it loudly.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Fire and frost work out here as well as any spear.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Where does the Barrens bite hardest, Sergra?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Do you ever send priests past the walls, Sergra?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Is there work at the Crossroads for someone the caravans avoid, Sergra?", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Will you send a paladin out past the walls, Sergra?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Should a company keep to its own people, Sergra?", next = "xpt_sergra", when = { party = { kin = true } } },
        { text = "I came out here when these walls first went up, Sergra.", next = "xorig_beast", when = { origin = "orc_barrens_beastmaster" } },
        { text = "I'll get to it.", next = "END", fx = { affinity = 1 } },
      },
      again = {
        { id = "h_again", text = "Talk fast, the plainstriders don't wait." },
      },
    },
    hunter = {
      hub = true,
      lines = {
        { id = "hu_default", text = "Good, because half my hunting work is for people like you anyway. A hunter who can't bring down a zhevra has no business calling out Echeyakee, so start small, earn the big cat, and ask me what you need to know on the way." },
        { id = "hu_runner", when = { origin = "tauren_plains_runner" },
          text = "A plains runner, out of Taurajo's grass. Then you know the Barrens better than I do, and you'll find Echeyakee before he finds you, so ask me only what the grass hasn't told you." },
        { id = "hu_pet", when = { pet = { type = "Beast" } },
          text = "{pet} looks hungry, good. Out here a hunter's beast eats what it kills, so let it do some of my work for me, and ask what you like while it sniffs around." },
        { id = "hu_done", when = { questDone = TODO_QUEST("Echeyakee") },
          text = "You blew the horn and you brought me the white hide, so you're past needing my small hunts. Ask what you like, though; I've bigger ones." },
      },
      again = {
        { id = "hu_again", text = "More about the hunt? Be quick, the plainstriders are breeding while we talk." },
        { id = "hu_again2", text = "I'd rather you asked me than learned it from a zhevra's hoof." },
      },
      choices = {
        { text = "Why thin the plainstriders? They're harmless enough.", next = "hu_strider" },
        { text = "Is Echeyakee really so important?", next = "hunter_cat" },
        { text = "What happens when I blow the horn?", next = "hu_horn", when = { questActive = TODO_QUEST("Echeyakee") } },
        { text = "The raptors to the south are getting bolder.", next = "hu_raptor", when = { minLevel = 15 } },
        { text = "Any other great cats out here worth the chase?", next = "hu_humar", when = { minLevel = 16 } },
        { text = "I'll take the zhevra first, and then the cat.", next = "BACK", fx = { affinity = 2, trait = { cautious = 1 } } },
      },
    },
    hu_strider = {
      lines = { { id = "hus_default", text = "Harmless until there are three hundred of them stripping the grass the kodo need and kicking over the caravans' water. The Barrens feeds everything on it or nothing, so I keep the count down, and plainstrider is good eating besides." } },
      choices = {
        { text = "Keeping the balance is a hunter's duty.", next = "hunter", reply = "The tauren say it prettier than I do. Bring me the beaks.", fx = { align = { order = 1 } } },
        { text = "I hunt for meat and coin, not balance.", next = "hunter", reply = "Meat and coin will do. The balance gets kept anyway, and I'm not fussy about reasons.", fx = { align = { order = -1 } } },
        { text = "Back to the hunting.", next = "hunter" },
      },
    },
    hunter_cat = {
      lines = {
        { id = "hc_default", text = "Every cat out there learned to stalk a caravan from that one; he's old enough. Kill him and the rest get clumsy, and the Crossroads breathes easier for a season." },
        { id = "hc_tauren", when = { race = "Tauren" }, text = "Your people call him whitemist, and they say he's mercy and death both, and I've heard tauren hunters argue he should be left alone. I say he's old enough to have taught every cat out there to stalk a caravan, and the Crossroads breathes easier when he's gone." },
      },
      choices = {
        { text = "Then he dies.", next = "hunter", fx = { affinity = 1 } },
        { text = "Some would call him a spirit of the plains.", next = "hu_spirit" },
      },
    },
    hu_spirit = {
      big = true,
      lines = { { id = "hsp_default", text = "I'm a shaman, so I don't laugh at it. But spirits don't drag caravan drivers into the grass, and if he is one, he can take it up with the elements after I've had his hide nailed to my wall." } },
      choices = {
        { text = "Then I'll hunt him, and thank him when he falls.", next = "hunter", reply = "Thank him all you like, so long as he falls. The tauren will like you for it, and so will I.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Spirit or beast, he dies the same.", next = "hunter", reply = "That's an orc's answer, and it's mine too, on most days. Go and get him.", fx = { align = { light = -1 } } },
        { text = "Back to the hunting.", next = "hunter" },
      },
    },
    hu_horn = {
      lines = { { id = "hho_default", text = "Take it out to his lair in the long grass north of here, and blow it hard. He'll come, because he can't stand another beast calling on his ground, and he'll come quietly, so watch the grass and not the horizon, or you'll be the one dragged off." } },
      choices = { { text = "I'll watch the grass. Back to the hunting.", next = "hunter" } },
    },
    hu_raptor = {
      lines = {
        { id = "hra_default", text = "Worse than ever, the Sunscale and the scytheclaws both, and they've started raiding the camps for eggs and goods. I'll send you after them when you're ready, but don't go into their dens alone, because a raptor pack fights like a war band and thinks faster than most of my grunts." },
        { id = "hra_troll", when = { race = "Troll" }, text = "Bolder by the week. You'll know raptors better than any orc here, since your people raised them on the islands. Tell me plainly, can the scytheclaws be tamed, or have I got to kill every one of them?" },
      },
      choices = {
        { text = "Tame the young ones, and kill the leaders.", next = "hunter", reply = "The Darkspear handle them that way, I hear. I'll leave the taming to you.", fx = { affinity = 1, trait = { practical = 1 } } },
        { text = "Back to the hunting.", next = "hunter" },
      },
    },
    hu_humar = {
      lines = { { id = "hhu_default", text = "Humar the Pridelord, a black lion who lies under a lone tree in the hills west of Ratchet, with his pride all round him. Hunters camp out there for days to tame him, and the ones who try to kill him find out he roars for the whole pride when he's hurt, so pull him away from the others first." } },
      choices = {
        { text = "I mean to tame him myself.", next = "hunter", reply = "Then take food and a lot of patience, because you'll be waiting behind three other hunters. Good luck to you.", fx = { trait = { brave = 1 } } },
        { text = "Back to the hunting.", next = "hunter" },
      },
    },
    troll = {
      lines = { { id = "tr_default", text = "They answer to me when I give the orders, and they give me less trouble about it than the orcs do. The Darkspear have had women leading hunts for longer than the Horde has had a name, I'm told." } },
      choices = { { text = "We have. The orcs could learn from it.", next = "BACK", fx = { affinity = 2 } } },
    },
    resent = {
      big = true,
      lines = {
        { id = "r_default", text = "Some, because I'm a woman who gives orders, and some of the old warriors still think the Horde is a boys' war-band. They'll learn, or they'll stay grunts, and either one suits me." },
      },
      choices = {
        { text = "They'll learn.", next = "BACK", reply = "They will, or I'll put them on night watch until they do. That usually teaches them quicker than any argument.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "Then don't wait for them to learn. Go around them.", next = "BACK", reply = "I've done both, and some of them are still standing where I walked around them. You've got a commander's instinct, I'll give you that.", fx = { align = { honor = -1 } } },
        { text = "Who resents you?", next = "who" },
      },
    },
    who = {
      lines = { { id = "w_default", text = "Kargal Battlescar, for one, who sulks out at Far Watch Post. He's welcome to resent me from wherever I send him." } },
      choices = { { text = "Ha.", next = "END", fx = { affinity = 1 } } },
    },
    need = {
      lines = { { id = "n_default", text = "It does. When one part of the Barrens sickens the rest follow it down, and lately the sickness is in the water, so talk to Tonga Runetotem about the oases." } },
      choices = { { text = "...", next = "END", fx = { learn = { "wailing_caverns" } } } },
    },
  },

  topics = {
    wailing_caverns = { { id = "tp_caverns", text = "Something's wrong in the deep places, and it's seeping into the oases. Tonga Runetotem knows more than I do, so listen to him." } },
    centaur = { { id = "tp_centaur", text = "The Kolkar think the Barrens are theirs because they've been riding over them longer. I think they're wrong, and I send people out every day to argue the point with an axe." } },
    quilboar = { { id = "tp_quilboar", text = "It's the Razormane, and more of them every week, because they breed faster than we can thin them. If you've got a strong arm and a short temper, there's a fence of their tusks I'd like to see built." } },
    thrall = { { id = "tp_thrall", text = "The Warchief freed us from the camps, so I'll follow him into the sea if he says so. But I'll grumble about it, because I'm an orc and not a statue." } },
    onyxia = { { id = "tp_onyxia", text = "She's a black dragon down in Dustwallow Marsh, and the grunts at Brackenwall say she has a lair in the hills there. I'd like a look at her, and the grunts say that's why I'm not allowed down there." } },
    ratchet = { { id = "tp_ratchet", text = "It's goblins, salt air, and prices that make me want to hit somebody. Go if you need a boat, but count your coins before you leave and again after." } },
    _none = { { id = "tp_none", text = "Ask Thork, or better yet, go out there and find out for yourself. One night on the plains will teach you more than a week at this gate." } },
  },
}

P:NPC {
  key = "mankrik", id = TODO_NPC("Mankrik"), name = "Mankrik",
  bible = "bibles/crossroads.md", role = "soldier", tier = "quest",
  communities = { "crossroads" }, temper = { "grieving" }, values = { "loyal", "vengeful" },
  notices = { "kit", "kin", "lock_shadow" },
  impression = {
    first = "His grief for Olgra has gone hard and angry.",
    third = "{name} met Mankrik, a grieving orc who stands watch at the Crossroads waiting for word of his wife Olgra.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again. Few of them return once they learn what I'm asking. Sit, if you want, and watch the horizon with me a while." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. If you've no word of Olgra or the pigs who took her, then move aside; I'm watching the road and you're in my way." },
    { id = "g_horizon", text = "Hm? Who are you? Stand aside, I'm watching the horizon, and if they come I want to see them first." },
    { id = "g_back", when = { ["not"] = { any = { { questReady = TODO_QUEST("Lost in Battle") }, { questDone = TODO_QUEST("Lost in Battle") } } }, metBefore = true }, text = "Did you see any sign of my wife out there?" },
    { id = "g_after", when = { questDone = TODO_QUEST("Lost in Battle") }, text = "She's found, and I know where she lies now. It isn't enough, but it's something." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, and I've stood on this wall every hour of it, because what else is there for me to do?" },
    { id = "g_word_intimidated", when = { word = "intimidated" }, text = "Word is you made someone down there back off without lifting a weapon. I used to be able to do that, before I stopped caring who backed down." },
  },

  notice = {
    { id = "n_orc", cat = "kin", when = { race = "Orc" },
      text = "There's fire in you, orc. Good! Point it at the quilboar; they've earned every bit of it." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Did the quilboar get to you too? Then you understand, and you're angry, and that's good. Stay angry." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "Olgra always said she could smell a warlock by the sulphur on them, and she was right, because I can smell it on you now. She'd have spat at your feet, but she isn't here to do it, and I've lost the heart for it." },
  },

  start = "hello",
  nodes = {
    xpt_mankrik = {
      big = true,
      lines = { { id = "xpt_mankrik_default", text = "You don't let them out of your sight, and you don't let pride tell you the road is safe because it was safe yesterday. Olgra and I were fighting side by side when the quilboar drove us apart." } },
      choices = {
        { text = "We'll watch each other's backs. Nobody rides alone.", next = "BACK", reply = "Olgra and I used to say those very words. Decide where to meet if you lose sight of each other. We never did.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Every fighter should be able to stand alone.", next = "BACK", reply = "Olgra could, better than anyone. Even she couldn't be everywhere at once.", fx = { align = { order = -1 } } },
        { text = "I'm sorry, Mankrik.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Sorry doesn't find her. I've no use for prayers, {g:dead man|dead woman}, and less for the Light. If you want to do something holy, go out into the grass and find out what the quilboar did with her. That's the only miracle I'm waiting for." } },
      choices = {
        { text = "Then I'll search for her, and pray as I go.", next = "BACK", reply = "Pray as you like, as long as you're searching. If the Light can find her where I couldn't, I'll take back what I said.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "No miracles. Just a sword and a search.", next = "BACK", reply = "Good, that's what I wanted to hear. Bring me back some word of her, {g:dead man|dead woman}, whatever it is.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "If you find her, say what you like over her, and say it loud enough for the quilboar to hear. She'd have laughed at a priest fussing over her, but I wouldn't laugh, and I'd owe you for it." } },
      choices = {
        { text = "When she's found, she'll have her rites. You have my word.", next = "BACK", reply = "My thanks, then, and I don't give that often. Speak loud over her, so the quilboar know who she was.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I can fight the quilboar as well as pray.", next = "BACK", reply = "Find her first, priest. Vengeance can wait a little longer than she can.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, Mankrik.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "The trail's cold now, but you could try, and that's more than most have offered. The quilboar who swarmed us dragged everything they took off to the south, so look for heavy tracks heading toward the southern kraals, and look closely." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "The trail's cold, but your {pet} has a fine nose. Follow the heavy tracks toward the southern kraals, and a beast like that might find her where my eyes never could." },
      },
      choices = {
        { text = "I'll search for her, Mankrik, whatever I find.", next = "BACK", reply = "Whatever you find, hunter, you'll have more than my thanks for it. Follow those heavy tracks south, and don't let anything stop you.", fx = { align = { honor = 1 } } },
        { text = "Your grief is your own, Mankrik. I hunt for myself.", next = "BACK", reply = "Then hunt for yourself, and if you happen to find her, I'll owe you anyway. I'd rather have a hunter who doesn't care than none at all.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "I don't know what I want, shaman, except to stop standing on this wall. If she's dead her spirit will be angry, and an angry spirit stays near the quilboar who killed her, so listen there, and don't come back and tell me she was afraid." } },
      choices = {
        { text = "You sound as though you're already grieving for her.", next = "BACK", reply = "Grieve her? I'll grieve when I've got something to bury. Until then, all I have is the axe.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Then the quilboar will pay for every day you've waited.", next = "BACK", reply = "They will, every one, and I'll be the one to see it. Point me to them, shaman, if your spirits know the way.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Olgra never did anything quietly in her life, but quiet might be what finds her. The quilboar camps to the south took prisoners after that fight, so look there, and if you find her, don't let them see you leave." },
      },
      choices = {
        { text = "If I find who did it, they'll never see me coming.", next = "BACK", reply = "Good, and leave one alive long enough to tell me where she is. After that, do what you like with them.", fx = { align = { honor = -1 } } },
        { text = "I'll find her, and I'll face the quilboar openly.", next = "BACK", reply = "She'd have liked you for that, because she always did it to their faces too. Find her, and let them see you coming.", fx = { align = { honor = 1 } } },
        { text = "What was Olgra like?", next = "olgra" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "I hate the stink of the things you keep, and I hate that the Horde still has to look at them. But if yours puts its claws in the quilboar who swarmed us, I won't spit when it walks past me, and that's the most you'll get from me." },
        { id = "xwarlock_orc", when = { race = "Orc" }, text = "Our people sold themselves to those things once, and look what it bought us. But if yours tears into the quilboar who swarmed us, I'll keep my mouth shut about it, and that's more than I'd give most warlocks." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "I hate the stink of the things, and yours is standing close enough that I can taste the sulphur. But if it puts its claws in the quilboar who swarmed us, I won't spit when it walks past me, so get it out of my sight and go do that." },
      },
      choices = {
        { text = "Claws are claws, whoever owns them, and revenge is revenge.", next = "BACK", reply = "Then let it do the work, and I'll look away when it's done. Just make sure the quilboar know why they're dying.", fx = { align = { light = -1 } } },
        { text = "I'll do it with my own hands. Nothing else touches them.", next = "BACK", reply = "Good, that's the right way, and I'd have thought less of you otherwise. Leave the thing in its cage and use your own hands.", fx = { align = { light = 1 } } },
        { text = "Who brought you back from the fight?", next = "tauren" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "I asked, and they told me the land would give her back to me in its own time. I don't want the land's time, I want my wife, and if I have to kill every quilboar between here and Thousand Needles to find her, I will." } },
      choices = {
        { text = "Let's find her before we talk about vengeance.", next = "BACK", reply = "Honour her I will, if she can be found. Vengeance can come after, and it will come.", fx = { align = { honor = 1 } } },
        { text = "The quilboar earned your vengeance. Take every bit of it.", next = "BACK", reply = "I'll take it, every last bit of it, and I'll still have some left over. Olgra deserves no less.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "No spell finds what the quilboar took, or I'd have begged one off every mage who passed through this gate. Burn their camps to the south if you like, and if you find her, bring me something of hers, because that's all I'll ever ask of anyone." },
      },
      choices = {
        { text = "I'd rather search for Olgra than burn their camps.", next = "BACK", reply = "You're right. Every hour you spend fighting them is an hour you could spend looking for her.", fx = { align = { light = 1 } } },
        { text = "Then I'll make the quilboar pay for her, camp by camp.", next = "BACK", reply = "Then burn them all, camp by camp, and leave the smoke as a message. Olgra would have liked that.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hu_view = {
      lines = {
        { id = "hum_v_default", text = "I used to, every day of my life, and Olgra used to tell me to stop wasting my anger on people who weren't in the room. Now the quilboar have taken her, and I have no anger left over for anyone else." },
        { id = "hum_v_undead", when = { race = "Scourge" },
          text = "You were one of them, weren't you? I used to hate them every day, until Olgra told me to stop wasting my anger, and now the quilboar have taken her and I have none left over for you or them." },
      },
      choices = {
        { text = "What did Olgra think of them?", next = "hu_stance" },
        { text = "I'll keep looking for her on the roads.", when = { ["not"] = { any = { { questReady = TODO_QUEST("Lost in Battle") }, { questDone = TODO_QUEST("Lost in Battle") } } } }, next = "BACK", reply = "Look south, where the pigs camp. Come and tell me what you find, even if it's the worst thing.", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hu_stance = {
      lines = {
        { id = "hum_s_default", text = "She said a human guard gave her a blanket once, in the camp, and the next day the same guard beat an old orc half to death. She said that was humans all over, and that you had to judge them one at a time or go mad trying." },
      },
      choices = {
        { text = "She was wise. One at a time is fair.", next = "BACK", reply = "She was wiser than me, and she knew it, and she never let me forget it. I'd give anything to hear her say so again.", fx = { align = { light = 1 }, opinion = { humans = "mixed" } } },
        { text = "One blanket doesn't pay for the beatings. Judge them all.", next = "BACK", reply = "I used to tell her so, and she'd just laugh at me. I never did win that argument.", fx = { align = { light = -1 }, opinion = { humans = "hate" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "visit_first", key = true, priority = 34, when = { metBefore = false,
          ["not"] = { any = { { questActive = TODO_QUEST("Lost in Battle") }, { questDone = TODO_QUEST("Lost in Battle") } } } },
          text = "My wife Olgra and I were fighting quilboar when they drove us apart. Have you seen an orc woman carrying two axes on the road south?" },
        { id = "visit_curious", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Lost in Battle"), npcFlagBefore = "mankrik_intro_curious", ["not"] = { npcFlag = "mankrik_report" } },
          text = "Did you find Olgra out by the road? I've been trying to remember which way she turned." },
        { id = "visit_kind", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Lost in Battle"), npcFlagBefore = "mankrik_intro_kind", ["not"] = { npcFlag = "mankrik_report" } },
          text = "You were going to tell Olgra I was safe. Did you get the chance?" },
        { id = "visit_ready", priority = 25, when = { questReady = TODO_QUEST("Lost in Battle"), ["not"] = { npcFlag = "mankrik_report" } },
          text = "Have you any word of my wife? Please tell me what you found." },
        { id = "h_pt_any", tags = { "news" }, when = { party = true },
          text = "Stay close to your companions on the road. The quilboar drove a wedge between my wife and me, and I lost sight of her in the dust." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "You carry the Light, I see. I could have used a little of that light when the quilboar cut me off from my wife." },
        { id = "h_found", priority = 22, when = { any = { { npcFlag = "mankrik_report" }, { questDone = TODO_QUEST("Lost in Battle") } } },
          text = "I know where Olgra fell now. When I can face that road again, I'll take both her axes home." },
        { id = "h_default", key = true, when = { ["not"] = { any = { { npcFlag = "mankrik_report" }, { questDone = TODO_QUEST("Lost in Battle") } } } },
          text = "I'm Mankrik. My wife Olgra and I fought the quilboar side by side until they split us up and swarmed us. A tauren found me half-dead on the road, but nobody ever found her." },
        { id = "h_hatred", tags = { "news" }, when = { questActive = TODO_QUEST("Consumed by Hatred") },
          text = "Kill them, as many as you can, and bring me proof. Thork won't send anyone, so I'm sending you, and for every one you kill I'll sleep a little." },
        { id = "h_lost", tags = { "news" }, when = { questActive = TODO_QUEST("Lost in Battle"), ["not"] = { questReady = TODO_QUEST("Lost in Battle") } },
          text = "She's out there somewhere, so find her for me, alive or not. I need to know, because I can't stand on this wall not knowing much longer." },
        { id = "h_warm", when = { any = { { npcFlag = "mankrik_report" }, { questDone = TODO_QUEST("Lost in Battle") } }, disposition = { min = 70 } },
          text = "You came back, and you didn't have to. Olgra would have liked you, I think, and she didn't like many people." },
        { id = "h_shamancl", when = { ["not"] = { any = { { questReady = TODO_QUEST("Lost in Battle") }, { questDone = TODO_QUEST("Lost in Battle") } } }, class = "SHAMAN" }, text = "You talk to the dead, they say, so if Olgra's spirit has crossed your path out in the grass, I need to hear it, whatever she said." },
        { id = "h_druidcl", when = { ["not"] = { any = { { questReady = TODO_QUEST("Lost in Battle") }, { questDone = TODO_QUEST("Lost in Battle") } } }, class = "DRUID", faction = "Horde" }, text = "You've the eyes of someone who knows the grass, so if you've seen tracks out there that might be Olgra's, I need to hear it." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "You hunt, so you'd know Olgra could track a quilboar across bare rock, and she taught me a little of it before... well, before." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "If you've come, priest, to tell me Olgra's spirit is at peace, save your breath, because I'll believe that when I've seen what the quilboar did to her." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "Your spells can't bring back the dead, so don't offer, and don't look at me like that." },
        { id = "h_kills", tags = { "news" }, when = { any = { { npcFlag = "mankrik_report" }, { questDone = TODO_QUEST("Lost in Battle") } }, killed = { name = "Razormane", min = 40 } }, text = "The Razormane are fewer than they were, and I know whose work that is. It doesn't bring her back, but I sleep a little better knowing they bleed too." },
      },
      choices = {
        { text = "Where were you when you last saw her?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "mankrik.visit_first", ["not"] = { npcFlag = "mankrik_intro" } },
          reply = "We were near the road north of Camp Taurajo. I remember looking up from the dust and seeing her still on her feet.",
          fx = { trait = { curious = 1 }, npcFlag = { set = { "mankrik_intro", "mankrik_intro_curious" } } } },
        { text = "If I find her, what would you like me to tell her?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "mankrik.visit_first", ["not"] = { npcFlag = "mankrik_intro" } },
          reply = "Tell her Mankrik made it to the Crossroads. She'll worry about me, even with a whole tribe of quilboar after her.",
          fx = { trait = { kind = 1 }, npcFlag = { set = { "mankrik_intro", "mankrik_intro_kind" } } } },
        { text = "I found Olgra. She died south of here, near the road.", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Lost in Battle"), ["not"] = { npcFlag = "mankrik_report" } },
          reply = "I need to know the place. Will you show me on the map so I can go to her?",
          fx = { trait = { reserved = 1 }, npcFlag = "mankrik_report" } },
        { text = "Olgra is dead. I'm sorry, Mankrik. I can stay a while.", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Lost in Battle"), ["not"] = { npcFlag = "mankrik_report" } },
          reply = "Stay, then. Every time someone comes up that road I look for her, and I'm still doing it.",
          fx = { trait = { kind = 1 }, npcFlag = "mankrik_report" } },
        { text = "Do you hate the humans too, Mankrik?", next = "hu_view" },
        { text = "Do you want me to listen for Olgra's spirit?", next = "xhsham", when = { ["not"] = { any = { { questReady = TODO_QUEST("Lost in Battle") }, { questDone = TODO_QUEST("Lost in Battle") } } }, class = "SHAMAN" } },
        { text = "The tauren druids might help you search, Mankrik.", next = "xdruid", when = { ["not"] = { any = { { questReady = TODO_QUEST("Lost in Battle") }, { questDone = TODO_QUEST("Lost in Battle") } } }, class = "DRUID", faction = "Horde" } },
        { text = "Tell me about Olgra.", next = "olgra" },
        { text = "Are you sure you want revenge more than answers?", when = { ["not"] = { any = { { questReady = TODO_QUEST("Lost in Battle") }, { questDone = TODO_QUEST("Lost in Battle") } } } }, next = "revenge" },
        { text = "How did Olgra fight?", next = "warrior", when = { class = "WARRIOR" } },
        { text = "How did you get back to the Crossroads?", next = "tauren", when = { race = "Tauren" } },
        { text = "I can slip into the quilboar camps and look for her quietly.", next = "xrogue", when = { ["not"] = { any = { { questReady = TODO_QUEST("Lost in Battle") }, { questDone = TODO_QUEST("Lost in Battle") } } }, class = "ROGUE", faction = "Horde" } },
        { text = "Could I pick up Olgra's trail, Mankrik?", next = "xhuntcl", when = { ["not"] = { any = { { questReady = TODO_QUEST("Lost in Battle") }, { questDone = TODO_QUEST("Lost in Battle") } } }, class = "HUNTER", faction = "Horde" } },
        { text = "What serves me could hunt the ones who took her, Mankrik.", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Would you want a prayer said over Olgra, Mankrik?", next = "xhpriest", when = { ["not"] = { any = { { questReady = TODO_QUEST("Lost in Battle") }, { questDone = TODO_QUEST("Lost in Battle") } } }, class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "My spells might help you find Olgra, Mankrik.", next = "xmage", when = { ["not"] = { any = { { questReady = TODO_QUEST("Lost in Battle") }, { questDone = TODO_QUEST("Lost in Battle") } } }, class = "MAGE", faction = "Horde" } },
        { text = "I'm sorry about Olgra, Mankrik.", next = "xfpala", when = { ["not"] = { any = { { questReady = TODO_QUEST("Lost in Battle") }, { questDone = TODO_QUEST("Lost in Battle") } } }, class = "PALADIN", faction = "Horde" } },
        { text = "How do I keep my companions safe out there, Mankrik?", next = "xpt_mankrik", when = { party = true } },
        { text = "I'll leave you in peace.", next = "END", fx = { affinity = 1 } },
      },
      again = {
        { id = "h_again", text = "Say it, and then let me get back to the horizon." },
      },
    },
    warrior = {
      lines = { { id = "wr_default", text = "She fought with two axes and no shield, always charging the biggest one first, and she never once let me take the front. That's how they split us: she charged, and I went after her, and there were more of them behind than either of us saw." } },
      choices = {
        { text = "I'd have charged right beside her.", next = "BACK", reply = "So would I, if I could have kept up. She was always a step ahead of me.", fx = { align = { honor = 1 } } },
        { text = "She should have held back, Mankrik.", next = "BACK", reply = "Watch your tongue about her, stranger. She never held back once in her life, and that's why I married her.", fx = { affinity = -1, align = { honor = -1 } } },
      },
    },
    tauren = {
      lines = {
        { id = "ta_default", text = "A tauren kodo herder heading for Taurajo, and he carried me to the Crossroads on his own back. I never got his name, and I owe him a debt I can't pay to a stranger." },
        { id = "ta_tauren", when = { race = "Tauren" }, text = "One of your people, a kodo herder heading for Taurajo, and he carried me to the Crossroads on his own back. I never got his name, and I owe him a debt I can't pay to a stranger." },
      },
      choices = { { text = "I'll ask after him at Taurajo.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } } },
    },
    olgra = {
      big = true,
      lines = {
        { id = "o_default", text = "She fought better than me and laughed louder. When she beat me in a bout I'd lie there in the dust a little longer, just to hear her laugh." },
      },
      choices = {
        { text = "I'll find her.", when = { ["not"] = { any = { { questReady = TODO_QUEST("Lost in Battle") }, { questDone = TODO_QUEST("Lost in Battle") } } } }, next = "END", fx = { affinity = 3, trait = { kind = 1 } } },
        { text = "I'm sorry.", next = "END", fx = { affinity = 2 } },
      },
    },
    revenge = {
      lines = { { id = "r_default", text = "I want to know where my wife is. Until someone can tell me that, I can still put an axe through a quilboar." } },
      choices = {
        { text = "Wouldn't you rather search for her yourself?", tag = "Persuade", next = "wall_truth",
          check = { pass = { any = { { disposition = { min = 65 } }, { trait = "kind" }, { questActive = TODO_QUEST("Lost in Battle") } } } },
          fail = { next = "wall_away", fx = { affinity = -1 } } },
        { text = "...", next = "END", fx = { affinity = -1 } },
      },
    },
    wall_truth = {
      big = true,
      lines = {
        { id = "wt_default", text = "Call it the one cowardice in me, the only thing Olgra ever saw me run from. As long as I stand here, she might still be out there alive. If I go looking and I find her, then she isn't." },
      },
      choices = {
        { text = "Then let me look for you.", next = "END", fx = { affinity = 3, trait = { kind = 1 } } },
        { text = "That isn't cowardice, Mankrik, that's love.", next = "END", fx = { affinity = 2 } },
      },
    },
    wall_away = {
      lines = {
        { id = "wa_default", text = "Leave me to it, if you're done. I watch for the pigs now, and I have my own reasons for watching closely." },
      },
      choices = { { text = "...", next = "END" } },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "Little beyond the quilboar and this wall is mine to tell. Ask about these, if you must." },
    },
    centaur = { { id = "tp_centaur", text = "It was the quilboar who came between Olgra and me, not the Kolkar. I've killed enough of both to stop caring which is which." } },
    quilboar = { { id = "tp_quilboar", text = "The Razormane run their raiders down the roads at dusk, and that's when the caravans burn. If you see their banners, kill the one carrying it first." } },
    thrall = { { id = "tp_thrall", text = "The Warchief is a good chieftain and a better orc than me. He'd tell me to let Olgra go, and I'd tell him no, and neither of us would be wrong." } },
    second_war = { { id = "tp_second_war", text = "I fought for the old Horde, and I was proud of it then. I came home to Olgra after the camps, and she was the only good thing that came out of all those years." } },
    _none = { { id = "tp_none", text = "That's not my concern, grunt. Ask me about quilboar." } },
  },
}

P:NPC {
  key = "tonga", id = TODO_NPC("Tonga Runetotem"), name = "Tonga Runetotem",
  bible = "bibles/crossroads.md", role = "questgiver", tier = "quest",
  communities = { "crossroads" }, temper = { "measured" }, values = { "balanced", "patient" },
  notices = { "form", "class", "lock_taint" },
  impression = {
    first = "He found what Thunder Bluff sent him for and wishes he hadn't.",
    third = "{name} met Tonga Runetotem, a tauren druid at the Crossroads tracing the sickness that poisons the oases of the Barrens.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, friend, and the land seems a little quieter for it. Sit with me; there's always more to learn about the sickness in the oases." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've come back. Speak plainly, and then let me get back to my work; the Barrens has troubles enough without more of them at my fire." },
    { id = "g_calm", text = "Peace, friend. The land is restless lately, like a herd before a storm, and all the more reason for us not to be." },
    { id = "g_druid", when = { class = "DRUID" }, text = "Druid-kin, good. I need eyes that see the land the way the Earth Mother does, so sit, and I'll tell you what's wrong with it." },
    { id = "g_away", when = { away = 14 }, text = "Welcome, child. In {away} the land has not healed, I'm sorry to say. Grass is slow to forgive. Sit, and I'll tell you what has changed." },
    { id = "g_word_angered", when = { word = "angered" }, text = "I heard you left someone here angry not long ago. The land is troubled enough, friend, so I'd ask you not to add to it." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "Someone at the Crossroads spoke warmly of you, and warm words are rare enough out here. The Earth Mother notices kindness, and I am not far behind her." },
  },

  notice = {
    { id = "n_travel", cat = "form", when = { form = "travel" },
      text = "You came in on four legs, and fast. That's good, because the Barrens is big, and the faster we move, the more we can save." },
    { id = "n_lock_taint", cat = "lock_taint", when = { taint = { min = 30 } },
      text = "There's a sickness on you, the same one that's creeping into the oases, and the grass leans away from where you stand. I came out here to find what was poisoning the Barrens, and I'd hate to find another source walking up the road." },
  },

  start = "hello",
  nodes = {
    dd_deviate = {
      lines = {
        { id = "dd_dv_default", text = "Fewer, yes, but killing the beasts is like pulling weeds while the root is still in the ground. The sickness comes from the caverns, from whatever Naralex dreamed when he lay down in them, and it will keep making new beasts until he wakes. Still, the herds near the oases drink easier for what you did." },
      },
      choices = {
        { text = "Then someone has to go down and wake him.", next = "BACK", reply = "Someone does, and his disciples wait at the cavern mouth for brave ones. Speak to them, if your heart is ready for it.", fx = { align = { order = -1 } } },
        { text = "I'll keep thinning them until the druids find a cure.", next = "BACK", reply = "Patient work, and good work. The Earth Mother sees what is done for her, even the small things.", fx = { align = { order = 1 } } },
        { text = "Can we turn to something else, Tonga?", next = "BACK" },
      },
    },
    xpt_tonga = {
      big = true,
      lines = { { id = "xpt_tonga_default", text = "The Druids of the Fang went into the Wailing Caverns to heal the land and came out wrong, and the water rose with them, poisoned with their dreams. A druid in your company should feel it near the Lushwater and the Stagnant Oasis, and should be careful not to sleep there." } },
      choices = {
        { text = "They were healers once, and they deserve a chance to be saved.", next = "BACK", reply = "Some part of them may still be. If you find one who wakes from it, bring him to me, and I will try.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Stop them before they poison any more of the land.", next = "BACK", reply = "Then stop them, though it grieves me to say it. The land must come first, even before those who once tended it.", fx = { align = { order = 1 } } },
        { text = "I have another question for you, Tonga.", next = "BACK" },
      },
    },
    xcl_wc = {
      big = true,
      lines = { { id = "xcl_wc_default", text = "Then the nightmare under the Barrens may finally be loosening its grip. Naralex went down to make this land green again, but his dream turned sour and poisoned the oases from below, and that was the power Thunder Bluff sent me to find. I'll write to Hamuul tonight; a stranger's hand did what the Circle's could not." } },
      choices = {
        { text = "Naralex meant well. He deserves to be saved, not blamed.", next = "BACK", reply = "I believe he can still be saved. Go into the caverns, and bring his dream back to the waking world.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "His good intentions poisoned the Barrens. He should answer for it.", next = "BACK", reply = "He may yet answer for it, but not to us. Save him first, and let the Earth Mother judge him after.", fx = { align = { light = -1 } } },
        { text = "The oases should begin to heal now, I'd think.", next = "xcl_wc2" },
      },
    },
    xcl_wc2 = {
      lines = { { id = "xcl_wc2_default", text = "Slowly, if they heal at all. The deviate creatures will breed for years yet, and water remembers poison longer than earth does, but a wound that stops being torn open can start to close. I'll be watching the Lushwater and the Stagnant Oasis to see which way they go." } },
      choices = { { text = "Then I'll look in on them when I pass, Tonga.", next = "BACK" } },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "To a tauren, yes. The Earth Mother gives life, and the Light is a stranger to us, and you are a stranger still: death that carries the Light. Yet you do not feel like the poison in the oases, and I am curious what you are instead." } },
      choices = {
        { text = "Something that heals, I hope. Watch and judge.", next = "BACK", reply = "Very well, I'll watch, and I'll hope to be surprised. The Earth Mother has made stranger things than you.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'm a weapon, Tonga. Point me at the poison.", next = "BACK", reply = "A weapon is useful, but it does not heal. Still, I'll point you, and perhaps the poison will teach you the difference.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Perhaps the creatures that drink from them, because what sickens the oases comes from under the earth and does not answer to prayers. The druids who went down into the Wailing Caverns meant to heal the land, and something answered them that should not have. Mend what you can on the surface, and leave the deep places to us." } },
      choices = {
        { text = "Then I'll mend whatever crawls out of those waters sick.", next = "BACK", reply = "Bless you, then, because the beasts suffer as much as we do. The Earth Mother will see your kindness.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "If the land is poisoned, let it burn clean instead.", next = "BACK", reply = "Fire leaves ash, and ash grows nothing for a long while. I'd rather heal what I can, and burn only what I must.", fx = { align = { light = -1 } } },
        { text = "Let me take this another way, Tonga.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Twisted beasts, and druids who have forgotten what they once swore to protect. The Druids of the Fang dream wrong and the creatures of the oases grow wrong around them, so if you must fight there, fight the corruption and spare whatever can still be healed." } },
      choices = {
        { text = "I'll fight the corruption and spare what can be healed.", next = "BACK", reply = "Then the Earth Mother will walk with you into the dark. Spare what you can, and grieve what you can't.", fx = { align = { light = 1 } } },
        { text = "Twisted or not, a threat is a threat. I'll cut it down.", next = "BACK", reply = "Cut it down if you must, but remember that some of what you cut was once a druid. The land will remember it too.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "They're larger, angrier and stranger, and some of them have scales where no scales should grow. Something in the Wailing Caverns is seeping into the water and the beasts that drink it, so watch what you hunt near the Forgotten Pools, and tell me what you see." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "They're larger and angrier, and some grow scales where none should be, because something in the water is changing them. Keep your {pet} from drinking at the oases until we know what's in it." },
      },
      choices = {
        { text = "I'll watch and report, Tonga. The land must heal.", next = "BACK", reply = "The land thanks you, hunter, because I cannot be at every oasis. Bring me what you see, and we'll learn the shape of this together.", fx = { align = { light = 1 } } },
        { text = "Twisted beasts make good trophies. I'll hunt them anyway.", next = "BACK", reply = "Then mark them well and bring me word, at least. A trophy that tells me where the sickness spreads is worth more than one that only hangs on a wall.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Perhaps it could, though I confess the arcane makes me uneasy, because it is a power taken rather than one given. The trouble in the Wailing Caverns began with a druid who reached too far for something he wanted, so whatever you see down there, look carefully and do not reach." },
        { id = "xmage_scourge", when = { race = "Scourge" }, text = "Perhaps, though a dead mage studying a dying oasis is a strange sight, even for me. The trouble in the Wailing Caverns began with a druid who reached too far for something he wanted, so look carefully down there and do not reach." },
      },
      choices = {
        { text = "I'll study it to mend it, not to take it.", next = "BACK", reply = "Study beside me, then, and welcome. Mend it, and the land will forgive the arcane its strangeness.", fx = { align = { light = 1 } } },
        { text = "Power is power, and I'll take what I can learn.", next = "BACK", reply = "Naralex said much the same before he went down into the caverns. Take care that you don't learn too much, too fast.", fx = { align = { light = -1 } } },
        { text = "What exactly did you find out there?", next = "found" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "Leashed is a word I've heard before, usually just before something got loose. The tauren know what the Burning Blade's fire does to living things, and your company does not sit easily with me, but if you know corruption, perhaps you'll know it when you smell it at the oases." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "Leashed is a word I've heard before, and your servant is watching me as though it heard it too. The tauren know what the Burning Blade's fire does to living things, and I can feel the heat of that one from here, but if you know corruption, perhaps you'll know it when you smell it at the oases." },
      },
      choices = {
        { text = "Then I'll use what I know to help cleanse them.", next = "BACK", reply = "That would be a strange and welcome kindness. Use it carefully, and I'll learn to sit easier near you.", fx = { align = { light = 1 } } },
        { text = "Corruption is only a tool, and I'll use it as I like.", next = "BACK", reply = "The Burning Blade said the same, and look what came of them. Keep your tools away from the water.", fx = { align = { light = -1 } } },
        { text = "What did you find at the oases?", next = "found" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Perhaps better than a druid could, because the Druids of the Fang would know me at a glance and they would not know you. Slip past them at the mouth of the caverns and listen to what they say to each other, then come back and tell me whether any of them still remember who they were." },
      },
      choices = {
        { text = "I'll watch them first and judge them after.", next = "BACK", reply = "That's wise, and it's more than many would offer. Watch, listen, and tell me what they still remember.", fx = { align = { light = 1 } } },
        { text = "If they've fallen, I'll put them down quietly.", next = "BACK", reply = "If they've fallen past saving, quietly is the kindest way. But be sure before you strike, because I would hate to lose one who might have come back.", fx = { align = { light = -1 } } },
        { text = "I have another question for you, Tonga.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_deviate", when = { killed = { name = "Deviate", min = 20 } },
          text = "You have walked among the deviate beasts near the caverns, and you carry their smell with you, like rot on a summer wind. I'm grateful, because every one of them that falls is one less sign of the Nightmare spreading into the grass." },
        { id = "h_pt_druid", tags = { "news" }, when = { party = { class = "DRUID" } },
          text = "Your friend {companion} walks like a druid, careful where the grass is thin. The Barrens are hard on everything that grows, so tell them to keep an eye on the oases, because something has gone wrong in the water." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken who carries the Light. Thunder Bluff sent me to find a strange power in the Barrens, and I did not expect to meet another one at the Crossroads." },
        { id = "h_default", key = true,
          text = "My name is Tonga Runetotem. Thunder Bluff sent me to find where a strange power in the Barrens was coming from, and I found it, though I wish the wind had carried me somewhere else." },
        { id = "h_cl_wc", tags = { "news" }, when = { cleared = "Wailing Caverns", faction = "Horde" }, text = "The oases have run a little clearer this week, and the wrongness I felt in the green has faded. I've heard you went down into the caverns, and I'd very much like to know what you found." },
        { id = "h_oases", tags = { "news" }, when = { questActive = TODO_QUEST("The Barrens Oases") },
          text = "The oases are the heart of the Barrens, and something is poisoning them. Bring me samples from the water, and we'll see how deep the sickness goes." },
        { id = "h_stagnant", when = { questActive = TODO_QUEST("The Stagnant Oasis") },
          text = "The Stagnant Oasis is the worst of all, so go carefully. The things that drink from it aren't themselves anymore." },
        { id = "h_hamuul", when = { questActive = TODO_QUEST("Hamuul Runetotem") },
          text = "Take what we've found to the Arch Druid. He'll want to see it with his own eyes, as I would in his place." },
        { id = "h_dr_peak", when = { questActive = TODO_QUEST("The Principal Source") },
          text = "Dendrite sent you with a sampler, then. Climb Dreadmist Peak to the pool at the very top, and mind the Burning Blade on the way, because I'm nearly sure it's their filth running down the slopes into the water." },
        { id = "h_dr_sick", when = { questActive = TODO_QUEST("Curing the Sick") },
          text = "Ten doses of salve, and every one of them precious, so find the sickly gazelles north of the road and be gentle with them. They're frightened, and a frightened gazelle kicks like a kodo." },
        { id = "h_dr_young", when = { class = "DRUID", minLevel = 14, maxLevel = 18 },
          text = "A young druid, at about the season when Moonglade starts sending them to me. If Dendrite Starblaze has a lesson in mind for you, it's very likely got gazelles in it." },
        { id = "h_cure", when = { questActive = TODO_QUEST("Gathering the Cure") },
          text = "The gazelles near Dreadmist Peak are sick. Moonglade's lore and the Barrens' own water together might make them well, if you bring me what's needed." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "A warrior. The land doesn't need more blood spilled on it, but it may need someone to stand between it and whatever is spreading from the Wailing Caverns." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "Any hunter will have seen it already: the beasts near the oases aren't what they were." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde in the Barrens. The Earth Mother speaks to my people in her own way, and I have wondered what your gods tell you when you listen as hard as I do." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "You walk quietly, I notice. Good, because the Wailing Caverns do not forgive heavy feet." },
      },
      choices = {
        { text = "The deviate beasts near the caverns are fewer now.", next = "dd_deviate", when = { killed = { name = "Deviate", min = 20 } } },
        { text = "What did you find?", next = "found" },
        { text = "I'm a druid too, Tonga. Can I help heal the oases?", next = "druid", when = { class = "DRUID" } },
        { text = "Moonglade sent me about the sick gazelles, Tonga.", next = "d_gazelle", when = { class = "DRUID", minLevel = 14, maxLevel = 24 } },
        { text = "Have you seen the Moonkin Stone, west of Taurajo?", next = "d_stone", when = { class = "DRUID", minLevel = 10, maxLevel = 16 } },
        { text = "The water spirits here are crying out.", next = "shaman", when = { class = "SHAMAN" } },
        { text = "Could an arcane eye help you trace the power in the caverns?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Something is spreading out of the Wailing Caverns, Tonga.", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "What's wrong with the beasts near the oases, Tonga?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "I know the feel of corruption. Mine is leashed, at least.", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Can a priest help heal the poisoned oases, Tonga?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "A rogue could learn what's happening in those caverns.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Am I a strange power, Tonga?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I reached Naralex in the Wailing Caverns, Tonga.", next = "xcl_wc", when = { cleared = "Wailing Caverns", faction = "Horde" } },
        { text = "My companion is a druid. What's wrong with the oases?", next = "xpt_tonga", when = { party = { class = "DRUID" } } },
        { text = "Farewell, Tonga.", next = "END" },
      },
      again = {
        { id = "h_again", text = "Something more, friend? The land isn't in a hurry, even if we must be, so ask what you like." },
      },
    },
    druid = {
      lines = {
        { id = "dr_default", text = "Gladly, but carefully. The druids in those caverns were trying to heal the land too, and they walked into the Dream and didn't come out themselves. Heal from the waking world first." },
        { id = "dr_pupil", when = { origin = "tauren_hamuul_pupil" },
          text = "You studied under Hamuul as I did, so you've heard his warning about the Dream already. Those druids under the Barrens heard it too, and went anyway." },
      },
      choices = {
        { text = "The Dream is dangerous. I'll stay in the waking world.", next = "BACK", reply = "That's wise, and Naralex would have done well to think the same. Heal what you can in the waking world, and leave the Dream to the strongest.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "If the sickness is in the Dream, that's where I'll fight it.", next = "BACK", reply = "Go carefully, druid, and come back. The Dream has swallowed braver hearts than yours, and it does not always give them back.", fx = { align = { order = -1 }, trait = { brave = 1 } } },
      },
    },
    d_gazelle = {
      big = true,
      lines = {
        { id = "dr_tg_default", text = "Good, because I asked the Circle for help and I'd half given up hearing back. The gazelles north of the road are sickening from bad water, and I think it starts at the pools on Dreadmist Peak, where the Burning Blade have made their camp; the rain carries whatever they pour there down into the grass." },
        { id = "dr_tg_done", when = { questDone = TODO_QUEST("Curing the Sick") }, text = "You've already done more than your share, druid, and the herds north of the road are grazing easier for it. The peak still worries me, though, because the Burning Blade haven't gone anywhere, and neither has their filth." },
      },
      choices = {
        { text = "Then the cultists on the peak must be driven off.", next = "BACK",
          reply = "I'd like nothing better, and when you're stronger, the Crossroads will surely have work for you on that peak. For now, the gazelles can't wait for the war.",
          fx = { align = { order = -1 }, opinion = { druids = "guard" } } },
        { text = "The gazelles first. The cult can wait for the warriors.", next = "BACK",
          reply = "Patient work, druid, and I'm grateful for it. It saves more lives than any charge up a mountain.",
          fx = { affinity = 1, align = { order = 1 }, opinion = { druids = "balance" } } },
        { text = "Why a salve, when druids can purge poison with a word?", next = "d_gazelle2" },
      },
    },
    d_gazelle2 = {
      lines = { { id = "dr_tg2_default", text = "Earthroot, kodo horn and boiled water: that is how slow and dirty the work is, for every poison wants its own antidote. Moonglade wants you to know that before you ever purge with a word, so you never take the word for granted. I think of it each time I grind a horn." } },
      choices = { { text = "Can we turn to something else, Tonga?", next = "BACK", fx = { trait = { kind = 1 } } } },
    },
    d_stone = {
      lines = { { id = "dr_ts_default", text = "I passed it on my way out from Mulgore, a carved stone just south of the road where the Barrens turn to grassland, and the moonkin that guards it watched me the whole way by. Turak sends his young ones there to earn the bear, so if that's your road, root it early and don't let it reach you." } },
      choices = { { text = "I had something else on my mind, Tonga.", next = "BACK" } },
    },
    shaman = {
      lines = { { id = "sh_default", text = "I can only feel it as a wrongness in the green, while you hear it in words. Tell me what they say, friend, and I'll write it down for Hamuul; he'll want the spirits' account beside mine." } },
      choices = { { text = "They say the water is dreaming badly.", next = "BACK", fx = { affinity = 2, learn = { "wailing_caverns" } } } },
    },
    found = {
      big = true,
      lines = {
        { id = "f_default", key = true,
          text = "It comes from the Wailing Caverns. Druids went into them to heal the land, and something in the dark turned their dream bad. Now the sickness comes up with the water." },
      },
      choices = {
        { text = "Can it be stopped?", next = "stop", fx = { learn = { "wailing_caverns" } } },
        { text = "So it was druids who did this.", next = "druids", fx = { learn = { "wailing_caverns" } } },
      },
    },
    stop = {
      lines = { { id = "s_default", text = "Only by someone braver than me. Go into the caverns when you're strong and find where the sickness begins, and follow the water, because the water always leads to it." } },
      choices = {
        { text = "I will.", next = "END", reply = "The Earth Mother walks with you. Start with the water, and the rest will follow.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "I'll go when there's coin in it, and not before.", next = "END", reply = "Go when you're ready, and the caverns will still be waiting. The land's patience is long, but it is not endless.", fx = { align = { light = -1 } } },
      },
    },
    circle_op = {
      lines = { { id = "cc_default", text = "The Circle taught Hamuul, and Hamuul taught us, so I owe it my training. But its night elves are the same people the Warsong fight in Ashenvale, and folk at the Crossroads ask me whose side a druid is on. What do you think, friend?" } },
      choices = {
        { text = "The Circle stands above Horde and Alliance. That's its worth.", next = "cc_trust", fx = { affinity = 2, align = { order = 1 }, opinion = { cenarion_circle = "trust" } } },
        { text = "A night elf is a night elf. The Circle serves Darnassus.", next = "cc_distrust", fx = { affinity = -1, align = { order = -1 }, opinion = { cenarion_circle = "distrust", night_elves = "distrust" } } },
        { text = "The Warsong are wrong to cut Ashenvale.", next = "cc_ashen", fx = { affinity = 1, opinion = { ashenvale = "wrong" } } },
        { text = "The Circle gave us back the old ways. I honor it.", next = "cc_druid", when = { class = "DRUID" }, fx = { affinity = 2, opinion = { cenarion_circle = "admire", druidism = "respect" } } },
        { text = "I don't know enough to say.", next = "BACK" },
      },
    },
    cc_trust = {
      lines = { { id = "cct_default", text = "I hope so, and in Moonglade it's true. Out here, with the Outriders and the Sentinels killing each other a day's ride north, it's harder to believe, but I keep trying." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    cc_distrust = {
      lines = { { id = "ccd_default", text = "Some of the elves would say the same about us, that a tauren druid is only a Horde spy in antlers. I'd rather prove both of you wrong." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    cc_ashen = {
      lines = { { id = "cca_default", text = "Say that gently near Kadrak's Warsong runners, because they bury friends in that forest. I think you're right, but being right won't build Orgrimmar's walls." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    cc_druid = {
      lines = { { id = "ccr_default", text = "We walk the same path, you and I, between two peoples who don't trust either of us. Mind the Dream, friend, and mind the forest's anger too." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    druids = {
      lines = { { id = "d_default", text = "Druids, yes, and they meant well. That's the most frightening part, friend, because anyone can mean well and still go wrong in the dark, where An'she's light doesn't reach." } },
      choices = {
        { text = "Do you trust the Cenarion Circle?", next = "circle_op" },
        { text = "...", next = "END" },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "I've listened to the Barrens a long while, and it tells me more than people do. Ask me about any of these, friend." },
    },
    wailing_caverns = { { id = "tp_caverns", text = "It's a cave with a poisoned dream at the bottom of it. That's the plain version, and the plain version is bad enough." } },
    cenarion_circle = { { id = "tp_circle", text = "Arch Druid Hamuul Runetotem brought us tauren into the Cenarion Circle. The Barrens needs every druid it can get, and the Circle needs to hear about this place." } },
    centaur = { { id = "tp_centaur", text = "The centaur are sons of Cenarius, so the old stories say, though they have little of his patience in them. The Kolkar war on everyone and on each other, and it is a sad thing to watch a whole people so angry." } },
    quilboar = { { id = "tp_quilboar", fx = { learn = { "razorfen" } }, text = "The quilboar are children of Agamaggan, the great boar who bled to save the forest, and they still carry that wound in their temper. Their warrens at Razorfen grow thornier every year, and something dark has taken root among them." } },
    emerald_dream = {
      { id = "tp_emerald_dream", text = "The Dream is the world as it might have been, untouched, and the druids walk it in their sleep. Naralex went into the Wailing Caverns to dream the Barrens green again, and I fear he went too deep." },
      { id = "tp_emerald_dream2", when = { class = "DRUID" }, text = "So you've felt it too, when you sleep and the world is greener than it should be. Be careful near Naralex's dream, because something in it has turned sour." },
    },
    earth_mother = { { id = "tp_earth_mother", text = "The Earth Mother made us, and she is in every root and stone of the Barrens. When the oases sicken, I feel it the way you might feel a fever in a friend." } },
    green_dragons = { { id = "tp_green_dragons", text = "Ysera's flight guards the Dream and the great trees where its doors open. They are not cruel, but they are old, and they do not always remember that small things like us can be hurt." } },
    cairne = { { id = "tp_cairne", text = "High Chieftain Cairne sent me here to learn what is poisoning the land, and I will not go home until I can tell him. He is the wisest of us and the most patient, and patience like his should not be spent on me." } },
    _none = { { id = "tp_none", text = "That is beyond my knowing, friend, but the land might know. Listen to it a while, and walk with the Earth Mother." } },
  },
}

P:NPC {
  key = "helbrim", id = TODO_NPC("Apothecary Helbrim"), name = "Apothecary Helbrim",
  prejudice = { race = "Tauren", class = "DRUID", amount = 10, why = "Tauren druids sniff at his samples and report him to Thunder Bluff; he thinks them sanctimonious about the Society's work." },
  bible = "bibles/crossroads.md", role = "scholar", tier = "quest",
  communities = { "crossroads" }, temper = { "clinical" }, values = { "curious", "practical" },
  notices = { "craft", "race", "lock_shards" },
  impression = {
    first = "He swears the Society won't harm the Barrens, mostly.",
    third = "{name} met Apothecary Helbrim of the Royal Apothecary Society, who studies what grows, festers and stings in the Barrens.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my one reasonable visitor! Come and look at these spores, {class}, they're doing the most fascinating things to each other under glass." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Another visit. If you've come to sniff my jars and threaten me with Thunder Bluff, the line forms behind the eleven druids before you." },
    { id = "g_prej", when = { prejudiced = true }, text = "A tauren druid, at my stall again. Go on, then, smell the jars and frown and send another letter to the Arch Druid about what the wicked apothecary is doing to the grass." },
    { id = "g_prej_over", when = { prejudiced = "overcome" }, text = "You know, you're the only druid in the Barrens who's ever asked what I'm actually doing before telling me it's wrong. I find it unsettling, in a pleasant sort of way." },
    { id = "g_samples", text = "Ah, a pair of living hands, which is excellent, because mine shake a little these days and I need samples gathered." },
    { id = "g_back", when = { metBefore = true }, text = "Back with something for me? The Barrens is full of things worth bottling, most of them still alive, which I find so wasteful." },
    { id = "g_away", when = { away = 14 }, text = "Back after {away}, and still breathing, which is more than my samples can say. Do you have anything for me?" },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown considerably since I sent you out for those first samples. Stronger hands mean bigger jars, so I'm delighted." },
    { id = "g_word_deceived", when = { word = "deceived" }, text = "Someone here believed a tale you spun them, I'm told. How delightful; the living are so trusting, and I do enjoy watching them learn." },
  },

  notice = {
    { id = "n_alch", cat = "craft", when = { profession = { "Alchemy", "Herbalism" } },
      text = "You work with reagents? Good, then we'll talk shop, you and I. The others here only ask what's in my bottles so they can avoid it." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Don't look at me like that; we're on the same side. The Society only wants to study the Barrens, not harm it. Mostly." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 10 } },
      text = "I can hear them humming from here, you know, the shards in your bag. The Royal Apothecary Society would give a great deal to study one under glass, though I suspect the soul inside would rather we didn't." },
  },

  start = "hello",
  nodes = {
    prej_helbrim = {
      big = true,
      lines = { { id = "prej_helbrim_default", text = "Trouble? Your kind have written to Thunder Bluff about me eleven times this season. I collect spores, I take notes, I mind my own business, and every druid who walks past my table looks at me as if I'd poisoned the Earth Mother herself." } },
      choices = {
        { text = "Your Society brews plagues. Somebody should be watching you.", next = "BACK", reply = "Watching? Eleven letters a season suggests somebody already is. Watch away, and you'll find me terribly dull.", fx = { align = { light = 1 }, affinity = -1 } },
        { text = "The Barrens are big. Your samples won't hurt the Earth Mother.", next = "BACK", reply = "Thank you, at last a voice of reason among the living. The Earth Mother has survived worse than one apothecary and a jar of spores.", fx = { align = { light = -1 }, affinity = 1 } },
        { text = "I'd rather ask than guess. Show me your work.", next = "prej_helbrim_calm", fx = { affinity = 1 } },
        { text = "What are the spores really for?", next = "prej_helbrim_why" },
      },
    },
    prej_helbrim_why = {
      lines = { { id = "prej_helbrim_why_default", text = "I don't know, and that is the truth; I send them to the Undercity and the Society tells me nothing. The not knowing keeps me up at night, if the dead can be said to sleep, and perhaps that's why the druids bother me so much." } },
      choices = { { text = "I see. Let me answer you, then.", next = "prej_helbrim" }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    prej_helbrim_calm = {
      lines = { { id = "prej_helbrim_calm_default", text = "Oh. Well, nobody's asked that before, so the notes are a mess. Here, these are the spores from the oasis, and these are the ones that made a lizard sneeze for a week." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    xpt_helbrim = {
      big = true,
      lines = { { id = "xpt_helbrim_default", text = "Politely, which is worse than rudely, because politeness means they're waiting for me to do something they can hang me for. Still, Thork sends me his wounded, and a grunt who's been stitched up by dead hands tends to look at me differently afterwards." } },
      choices = {
        { text = "Trust is earned slowly, and you're earning it.", next = "BACK", reply = "Slowly, yes, one stitched grunt at a time. It's the only experiment I've ever been in no hurry to finish.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Can you blame them? The dead are hard to trust.", next = "BACK", reply = "No, I can't, and I wouldn't trust a grunt who trusted me too quickly. Suspicion keeps both of us honest, after a fashion.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else, Apothecary.", next = "BACK" },
      },
    },
    xcl_rfd = {
      big = true,
      lines = { { id = "xcl_rfd_default", text = "Destroyed, yes, since he was already dead, though I'll allow the distinction is academic. The Scourge sent him to make the quilboar into servants, and he very nearly managed it, so you may judge for yourself what the Lich King thinks Kalimdor is for. The Forsaken know what it is to be his tools, and we enjoy breaking them." } },
      choices = {
        { text = "His power could have been studied first, apothecary.", next = "BACK", reply = "Studied, yes, if he'd held still long enough. Unfortunately, he was rather insistent on raising an army in the meantime.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Every servant of the Lich King deserves to be destroyed.", next = "BACK", reply = "Quite so, and I'd include him among the first. The Lich King took our lives, and I'd like to return the favour one servant at a time.", fx = { align = { light = 1 } } },
        { text = "What does the Society want from the Downs?", next = "xcl_rfd2" },
      },
    },
    xcl_rfd2 = {
      lines = { { id = "xcl_rfd2_default", text = "Samples, naturally, and notes on how the plague behaves in quilboar, since it clearly behaves differently than it does in humans. A cure needs a disease to study, and the Downs were a very generous source while they lasted, though I'm sure the tauren would rather not hear the details." } },
      choices = { { text = "Then I'll leave the details with you, apothecary.", next = "BACK" } },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Doubt is a scientific virtue. The Silver Hand served Terenas and the living, and many of its knights still hunt us in Lordaeron. You carry their Light, and I'm merely curious whether you carry their loyalties too. The Society would love to know." } },
      choices = {
        { text = "My loyalty is to the Dark Lady and the Horde.", next = "BACK", reply = "The Society will be relieved, and so am I, a little. The Silver Hand's loyalties would not survive long in Undercity.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "My loyalty is to the Light, not any Lady.", next = "BACK", reply = "An interesting answer, and I'll note it carefully. The Dark Lady is not known for sharing loyalties with anyone, Light included.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Use? Certainly, though perhaps not the one you'd hope, because a priest who can keep a test subject alive a little longer is very useful to our work. Master Faranell would say the same, and he'd mean it more than I do." } },
      choices = {
        { text = "I'd keep anyone alive for the Society, whatever the reason.", next = "BACK", reply = "How refreshingly unsentimental. Master Faranell will want to hear about you, I suspect.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Healing isn't a tool for your experiments, Apothecary.", next = "BACK", reply = "Isn't it? Every tool is a tool, priest, but I'll respect your principles, since I have so few of my own left.", fx = { align = { light = 1 } } },
        { text = "I'd like to talk about something else, Apothecary.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Venom glands from the spiders and serpents, mostly, and whatever grows in the Forgotten Pools that the tauren won't let me pick. I'd go myself, but the last time I tried, a raptor took my satchel and very nearly my arm, and I can't spare either." } },
      choices = {
        { text = "I'll gather your samples, for the Horde's sake.", next = "BACK", reply = "For the Horde, then, and for the Society, which is part of it, whatever the tauren say. Mind the raptors, and keep your satchel close.", fx = { align = { light = 1 } } },
        { text = "I'll gather them for coin, apothecary, and ask nothing.", next = "BACK", reply = "Excellent, the best kind of assistant, and the quietest. I'll pay fairly, and ask nothing in return either.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "For their venom, of course, which cures as often as it kills, depending on who holds the vial. The tauren call it medicine and I nod politely, and somewhere in Brill a colleague of mine is grateful for every gland I send home." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "For their venom, which cures as often as it kills. And do keep your {pet} away from my crates, because some of what's inside would interest it far too much, and none of it would do it any good." },
      },
      choices = {
        { text = "Medicine, then. I'll only gather for healing.", next = "BACK", reply = "Healing, then, and I'll label the vials accordingly. Whether they stay healing in Brill is not my department.", fx = { align = { light = 1 } } },
        { text = "Venom is venom. What you do with it is your affair.", next = "BACK", reply = "A refreshingly practical view, and one the Society shares entirely. Bring me the glands, and I'll handle the ethics.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Asking is all I have left, I'm afraid. The elements make poor research partners and shamans make worse ones. The tauren look at us as though the ground itself objects to our walking on it, and I would very much like to know whether it does. For my notes." } },
      choices = {
        { text = "Undeath breaks the natural order, and the earth feels it.", next = "BACK", reply = "Perhaps it does, though it has yet to complain to me directly. I'll take your word for it, since the earth won't speak to me.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The elements don't care what walks on them, Helbrim.", next = "BACK", reply = "Then perhaps it's only the tauren who mind, which is a relief. The elements, at least, make no such distinctions.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Naturally, and the Society has never pretended otherwise, whatever it tells the tauren. The spiders and serpents of the Barrens carry venoms that would interest anyone with a blade, though I'd rather not write it all down where our hooved friends might read it." },
        { id = "xrogue_scourge", when = { race = "Scourge" }, text = "You'll know as well as I do that the Dark Lady values both. The spiders and serpents of the Barrens carry venoms that would interest anyone with a blade, though I'd rather not write it all down where our hooved friends might read it." },
      },
      choices = {
        { text = "Better the tauren don't know everything. Secrets keep us strong.", next = "BACK", reply = "Strong and quiet, yes, the Society's two favourite qualities. I'll trust you to stay both.", fx = { align = { order = -1 } } },
        { text = "The Horde should know what its allies are brewing.", next = "BACK", reply = "They do know, mostly, in the reports. Whether they read past the first page is another question entirely.", fx = { align = { order = 1 } } },
        { text = "You seem to be studying everything that grows out here.", next = "study" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "The Forsaken trust nobody, which makes us admirably fair about it. The Dark Lady keeps a dreadlord of her own on a short chain in Undercity, so your sort of scholar is welcome among us for exactly as long as you remember who is holding the chain." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "The Forsaken trust nobody, and I've just watched your demon sniff at my reagents, so I trust it rather less than nobody. The Dark Lady keeps a dreadlord of her own on a short chain, and you're welcome here for as long as you keep this one on yours." },
      },
      choices = {
        { text = "Every power needs a master, and I hold my chain tightly.", next = "BACK", reply = "Good, then you'll get on admirably with the Society. Remember who holds the chain, and who holds yours.", fx = { align = { order = 1 } } },
        { text = "Chains are for the weak. What I keep needs none.", next = "BACK", reply = "Oh, I'll be watching with considerable interest to see who's holding whom. Do let me know how it ends, if you're able.", fx = { align = { order = -1 } } },
        { text = "Does the Society send you word from Undercity?", next = "forsaken" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Remedies, mostly, and a better understanding of what grows in dry country, which the Society finds very useful. Not every tincture I brew is meant to heal, admittedly, but the Warchief has seen our reports, and he hasn't complained." } },
      choices = {
        { text = "Plants taken for healing are well taken. Poisons are not.", next = "BACK", reply = "A tidy distinction, and a very druidic one. I'll keep my poisons in a separate satchel, then, if it makes you feel better.", fx = { align = { honor = 1 } } },
        { text = "Remedy or poison, knowledge is knowledge. I'd study it too.", next = "BACK", reply = "Now that is a druid I could work with, and there aren't many. If you ever tire of the Earth Mother, the Society has a place.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "We trust results, and a good many of our finest minds were magi in Lordaeron before the plague, which rather proves the point. Keep your fire well away from my samples, though, because there is nothing quite as educational as a scorched specimen, and nothing quite as useless." },
      },
      choices = {
        { text = "Study the Barrens all you like, but don't poison them.", next = "BACK", reply = "Poison them? My dear, I'm far too thorough to poison anything by accident. Everything I brew is entirely on purpose.", fx = { align = { light = 1 } } },
        { text = "Whatever the Society brews, the Horde's enemies deserve it.", next = "BACK", reply = "You'd be surprised how many enemies the Horde has. The Society is very grateful for your support.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "visit_first", key = true, priority = 34, when = { metBefore = false,
          ["not"] = { any = { { questActive = TODO_QUEST("Fungal Spores") }, { questDone = TODO_QUEST("Fungal Spores") } } } },
          text = "Do you know the large mushrooms that grow by the oases? I'd like their spores, preferably in a bottle you can close." },
        { id = "visit_cautious", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Fungal Spores"), npcFlagBefore = "helbrim_intro_cautious", ["not"] = { npcFlag = "helbrim_report" } },
          text = "Have you brought my spores? Before you answer, turn your head away from the bottles." },
        { id = "visit_skeptical", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Fungal Spores"), npcFlagBefore = "helbrim_intro_skeptical", ["not"] = { npcFlag = "helbrim_report" } },
          text = "There you are, with the spores and, unless I'm mistaken, the same number of teeth." },
        { id = "visit_ready", priority = 25, when = { questReady = TODO_QUEST("Fungal Spores"), ["not"] = { npcFlag = "helbrim_report" } },
          text = "Keep those spores out of the breeze. I want to measure the dose myself." },
        { id = "h_dd_hides", when = { questDone = TODO_QUEST("Deviate Hides") },
          text = "Nalpak tells me you brought him a stack of deviate hides from the caverns, and I confess I'm jealous. I'd have paid handsomely for a single strip of that skin, purely in the name of research, of course." },
        { id = "h_pt_forsaken", tags = { "news" }, when = { party = { race = "Scourge" } },
          text = "Another of my own, travelling with you. {companion} must have the patience of a saint or the stubbornness of the dead, because the orcs out here still won't share a campfire with me." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin, how quaint. Some of us remember the Silver Hand from before the plague, and we wonder which side of that memory you stand on." },
        { id = "h_default", key = true, text = "The name is Helbrim, of the Royal Apothecary Society. The Dark Lady sent me to see what grows out here that might be useful, and a surprising amount does, though most of it is better dead." },
        { id = "h_cl_rfd", tags = { "news" }, when = { cleared = "Razorfen Downs", faction = "Horde" }, text = "Word reached me that the lich in Razorfen Downs has been dealt with. The Society will be pleased, and I confess so am I, because the Scourge are an embarrassment to all of us who left them behind." },
        { id = "h_spores", tags = { "news" }, when = { questActive = TODO_QUEST("Fungal Spores"), ["not"] = { questReady = TODO_QUEST("Fungal Spores") } },
          text = "Spores from the fungus out by the water are what I need, and don't breathe near them. Well, you do still breathe, I suppose, so I'll simply advise against it." },
        { id = "h_zamah", when = { questActive = TODO_QUEST("Apothecary Zamah") },
          text = "Apothecary Zamah needs this, up in Thunder Bluff by the Pools of Vision. The tauren don't entirely trust the Society, but they trust Zamah." },
        { id = "h_dizzywig", when = { questActive = TODO_QUEST("Wharfmaster Dizzywig") },
          text = "Wharfmaster Dizzywig in Ratchet is to have this delivery. The goblins will move anything for the right price, and some of my shipments need moving very discreetly." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Spirits, is it, shaman? I doubt I have a spirit left worth speaking to, so don't trouble yourself, though I confess I'm curious what the elements make of a man like me." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "You'll disapprove of my work, I imagine, since I take the Barrens' plants apart to see what's inside, and your kind prefer them whole." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "Ah, someone who can take a blow. How useful; the Society's samples have a habit of biting back, and I've only these thin old arms to defend them." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "As a hunter, you'll know where the serpents and spiders of the Barrens nest, then, which is more than I do." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Ah, a priest. If you're one of the Forgotten Shadow, we're practically colleagues, but if you still pray to the Light, I'd rather not hear about it while I'm working." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "Ah, an arcanist! The Society respects the arcane, in its place, and its place is usually a laboratory." },
      },
      choices = {
        { text = "What happens if I breathe some in?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "helbrim.visit_first", ["not"] = { npcFlag = "helbrim_intro" } },
          reply = "The last collector sneezed hard enough to dislodge a tooth. Admittedly, it was loose to begin with.",
          fx = { trait = { cautious = 1 }, npcFlag = { set = { "helbrim_intro", "helbrim_intro_cautious" } } } },
        { text = "How much of the last collector did you get back?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "helbrim.visit_first", ["not"] = { npcFlag = "helbrim_intro" } },
          reply = "All of him, save a tooth. He still works for me, though he insists on gathering herbs upwind.",
          fx = { trait = { skeptical = 1 }, npcFlag = { set = { "helbrim_intro", "helbrim_intro_skeptical" } } } },
        { text = "All four samples are here. Where can I put them down?", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Fungal Spores"), ["not"] = { npcFlag = "helbrim_report" } },
          reply = "Right here beside the scales. Let them settle a moment before we disturb them again.",
          fx = { trait = { cautious = 1 }, npcFlag = "helbrim_report" } },
        { text = "I'll let you have the honor of opening these.", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Fungal Spores"), ["not"] = { npcFlag = "helbrim_report" } },
          reply = "How very gracious. Would you be so good as to stand between me and the wind?",
          fx = { trait = { witty = 1 }, npcFlag = "helbrim_report" } },
        { text = "Have you had trouble with druids before, Helbrim?", next = "prej_helbrim", when = { prejudiced = true } },
        { text = "Why would an apothecary care what the elements think?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "The Society must want something from the Barrens' plants.", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "What are you studying?", next = "study" },
        { text = "Does the Society send you word from Undercity?", next = "forsaken", when = { race = "Scourge" } },
        { text = "My people make medicine from these plants too.", next = "troll", when = { race = "Troll" } },
        { text = "An apothecary's venoms and a rogue's blades go well together.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "What samples does the Society want, Helbrim?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Does the Society care about serpents now, Helbrim?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Your people seem easier around my studies than the orcs are, Helbrim.", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Does the Society have any use for priests, Helbrim?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Does the Society trust mages, Helbrim?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Do you doubt my loyalty to the Dark Lady, Helbrim?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Amnennar the Coldbringer is destroyed, apothecary.", next = "xcl_rfd", when = { cleared = "Razorfen Downs", faction = "Horde" } },
        { text = "How do the orcs here treat you, Apothecary?", next = "xpt_helbrim", when = { party = { race = "Scourge" } } },
        { text = "Good luck with your work.", next = "END" },
      },
      again = {
        { id = "h_again", text = "I've a sample warming, and unlike you, it won't keep forever. Be brief." },
      },
    },
    forsaken = {
      lines = { { id = "fk_default", text = "Every fortnight, by bat, and always the same thing: more samples, faster, and fewer questions from the tauren. Master Faranell is not a patient correspondent, though I'm told patience is a living virtue anyway." } },
      choices = {
        { text = "The Society's work comes first.", next = "BACK", reply = "Master Faranell would approve. I'll get those samples to Brill by the next bat.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The tauren deserve answers, Helbrim.", next = "BACK", reply = "They deserve something, certainly, and I'll give them what I can. Answers are expensive, though, and the Society keeps a tight purse.", fx = { align = { order = -1 } } },
      },
    },
    troll = {
      lines = { { id = "tr_default", text = "Do they? Witch doctors' remedies, I suppose, which some of my colleagues sneer at. I don't, because half of what the Society knows about poisons began as someone's grandmother's cure, so do tell me which of these your people boil." } },
      choices = { { text = "Peacebloom for fever, then, and never the fungus.", next = "BACK", fx = { affinity = 2 } } },
    },
    study = {
      big = true,
      lines = {
        { id = "s_default", text = "Everything that grows, festers or stings out here, and what I'm after is remedies, mostly. Some of us still remember being sick, and we'd like no one else to be." },
      },
      choices = {
        { text = "That's kind of you.", next = "BACK", fx = { affinity = 2 } },
        { text = "Mostly remedies?", next = "mostly" },
      },
    },
    plague_op = {
      lines = {
        { id = "pl_default", text = "Hypothetically, then. Suppose the Society were brewing a plague of its own, something to rot the Scourge the way the Scourge rotted us. Would you call that a weapon, or a crime?" },
        { id = "pl_undead", when = { race = "Scourge" }, text = "You know what the Society does, or you've heard the whispers in the Undercity. Suppose we were brewing a plague of our own, for the Scourge alone. Weapon, or crime?" },
      },
      choices = {
        { text = "A weapon against the Scourge is a weapon worth having.", next = "pl_weapon", fx = { affinity = 2, align = { light = -1 }, opinion = { new_plague = "necessary" } } },
        { text = "Plague is plague. That road ends with all of us dead.", next = "pl_crime", fx = { affinity = -1, align = { light = 1 }, opinion = { new_plague = "wrong" } } },
        { text = "The tauren would never forgive it. Nor would Thrall.", next = "pl_danger", fx = { trait = { cautious = 1 }, opinion = { new_plague = "dangerous" } } },
        { text = "Whatever the Dark Lady wills, I support.", next = "pl_loyal", when = { race = "Scourge" }, fx = { affinity = 1, opinion = { sylvanas = "loyal", new_plague = "necessary" } } },
        { text = "I'd rather not know, Helbrim.", next = "BACK" },
      },
    },
    pl_weapon = {
      lines = { { id = "plw_default", text = "A practical answer, and I hear so few of those out here. I'll mention it in my next letter to Master Faranell, without your name, of course." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    pl_crime = {
      lines = { { id = "plc_default", text = "How very warm-blooded of you. It's only a hypothesis, my friend, and I'd thank you not to repeat it to the tauren." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    pl_danger = {
      lines = { { id = "pld_default", text = "Forgiveness is a living sort of concern, but you're right that it matters out here. That is precisely why I said hypothetically." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    pl_loyal = {
      lines = { { id = "pll_default", text = "As do I, and as does every bottle in this tent. Still, keep your voice down, because Thork counts the bottles and he is not a fool." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    mostly = {
      lines = { { id = "m_default", text = "You listen closely. Mostly remedies, yes, but science is science, and what people do with it is their own affair." } },
      choices = {
        { text = "And what does the Society do with it?", next = "plague_op" },
        { text = "...", next = "END" },
      },
    },
  },

  topics = {
    wailing_caverns = { { id = "tp_caverns", text = "A poisoned dream leaking into the water? Terrible, of course, but quite fascinating." } },
    forsaken = {
      { id = "tp_forsaken", text = "We are the Forsaken, and we are free of the Lich King's voice, whatever the living whisper. The Dark Lady gave us back our minds, and the Society means to give us back our place in Lordaeron." },
      { id = "tp_forsaken2", when = { race = "Scourge" }, text = "Ah, a fellow citizen of the Undercity. Do mind the Crossroads folk, who still flinch, and do mind my samples, which are not for drinking." },
    },
    sylvanas = { { id = "tp_sylvanas", text = "The Dark Lady is our queen, the Banshee Queen who walked out of the Scourge and took us with her. I serve her through the Society, and I find that I do not mind serving at all." } },
    scourge = { { id = "tp_scourge", text = "The Scourge took my body and my name, and the Society is finding out how it did so. Study is a kind of revenge, if you are patient enough." } },
    thrall = { { id = "tp_thrall", text = "The Warchief offered us a place in his Horde when no living people would. He is generous, and I am grateful, and gratitude is a rare thing among the dead." } },
    razorfen = { { id = "tp_razorfen", text = "There is a lich in Razorfen Downs, I am told, Amnennar the Coldbringer, who has made friends of the quilboar there. I would very much like a sample of whatever he is using." } },
    lordaeron = { { id = "tp_lordaeron", text = "Lordaeron is a dead kingdom with dead people in it, and we are what is left. Undercity sits beneath the old capital, and we are rebuilding it in our own way." } },
    _none = { { id = "tp_none", text = "Not my field. Bring me a sample, preferably no longer twitching, and I'll make it my field." } },
  },
}

P:NPC {
  key = "darsok", id = TODO_NPC("Darsok Swiftdagger"), name = "Darsok Swiftdagger",
  gender = "male",
  bible = "bibles/crossroads.md", role = "questgiver", tier = "quest",
  communities = { "crossroads" }, temper = { "boastful" }, values = { "proud" },
  notices = { "class", "stealth", "lock_eyes" },
  impression = {
    first = "So pleased with himself it's almost charming, but I watch my purse.",
    third = "{name} met Darsok Swiftdagger, a boastful blade at the Crossroads who wages his own war on the harpies of the hills.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ha! My favourite errand-runner returns, and looking almost as dangerous as me. Almost, mind you, so don't let it go to your head." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again? Unless you've feathers for me, move along; I've a reputation to keep, and standing near you isn't helping it." },
    { id = "g_blade", text = "Need someone dead? I'm the best there is. Need someone dead quietly? That's still me, and I'm cheaper, too." },
    { id = "g_back", when = { metBefore = true }, text = "Ha, my favourite errand-runner. How many feathers today?" },
    { id = "g_fl", when = { flirt = true, chance = 0.4, ["not"] = { npcFlagBefore = "dar_fl_no" } }, text = "Well, well, the Crossroads just got a good deal prettier, and I'd know, because I've watched every road into it for years. Need someone dead, or just someone dashing?" },
    { id = "g_fl_yes", when = { flirt = true, chance = 0.5, npcFlagBefore = "dar_fl_yes" }, text = "There's my favourite! I told the grunts on the tower you'd be back, and I told them why, and they didn't believe a word of it." },
    { id = "g_fl_no", when = { flirt = true, chance = 0.3, npcFlagBefore = "dar_fl_no" }, text = "Business only, I know. Darsok can take a hint, though he's better at taking heads." },
  },

  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "A fellow blade, eh? Don't get any ideas; I saw you coming from the gate, and nobody sneaks up on Darsok." },
    { id = "n_lock_eyes", cat = "lock_eyes", when = { class = "WARLOCK", aura = { 132, 2970, 11743 } },
      text = "Your eyes have that green glint, friend, the kind that finds a rogue in the shadows when he'd rather not be found. Keep looking at me like that and I'll start to feel undressed." },
  },

  react = {
    { id = "r_stealth", on = "stealth", text = "Ha! Nice try, but I can smell a shadow from twenty paces. Come out, before I come in." },
  },

  start = "hello",
  nodes = {
    fl = {
      lines = { { id = "fl_default", text = "Only the ones worth looking at, and I've looked at a great many errand-runners, so take it as the compliment it is. I'm the best blade in the Barrens and the best-looking one besides, and I think we'd make a fine pair up at the harpy roosts." } },
      choices = {
        { text = "The best-looking? I'll be the judge of that.", next = "fl_yes", fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "dar_fl_yes" }, clear = { "dar_fl_no" } } } },
        { text = "Takes one blade to know another, Darsok.", next = "fl_yes", when = { class = "ROGUE" }, fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "dar_fl_yes" }, clear = { "dar_fl_no" } } }, reply = "Ha! A blade with a mouth on it, even better." },
        { text = "Is there anything you're not the best at?", next = "fl_best" },
        { text = "I'll stick to harpy talons, Darsok.", next = "BACK", fx = { trait = { reserved = 1 }, npcFlag = { set = { "dar_fl_no" }, clear = { "dar_fl_yes" } } }, reply = "Talons it is. Darsok can wait, and he's the best at that too." },
        { text = "You're not half as charming as you think.", next = "BACK", fx = { trait = { stern = 1 }, npcFlag = { set = { "dar_fl_no", "dar_fl_rebuff" }, clear = { "dar_fl_yes" } } }, reply = "Half is still more than anyone else at the Crossroads has, but I take your point. Now back to work." },
      },
    },
    fl_best = {
      lines = { { id = "flb_default", text = "Modesty, and I've never once missed it. Ask anyone at the Crossroads and they'll tell you Darsok has the fastest knife, the quietest step and the warmest smile on the whole road from Ratchet to the Mor'shan Rampart." } },
      choices = {
        { text = "I'll grant you the smile, at least.", next = "fl_yes", fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "dar_fl_yes" }, clear = { "dar_fl_no" } } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    fl_yes = {
      lines = { { id = "fly_default", text = "Ha! A challenge, and I never turn one down. Bring me Serena Bloodfeather's head someday, and then you can tell me to my face which of us is better-looking, over a mug of something at Boorand's." } },
      choices = {
        { text = "I'll hold you to that, Darsok.", next = "BACK", reply = "Hold me to anything you like. I'm the best at being held to things." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Only when it's pointed at me. Paladins don't usually approve of my line of work, and I don't usually approve of glowing at people in the dark. But you're Horde, so we'll call it professional courtesy and leave it there." } },
      choices = {
        { text = "Professional courtesy, then. Neither of us lectures.", next = "BACK", reply = "Then we're agreed, and that's the best arrangement anyone in this line of work can hope for. Mind your glow on the ridge, though.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I don't approve of backstabbing, Darsok.", next = "BACK", reply = "You don't have to approve, paladin, you just have to stay out of my way. I'll stay out of yours, and we'll both get the harpies.", fx = { align = { honor = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Only the clumsy ones, and I don't keep the clumsy ones long. Still, a troll priest pulled me back from a Kolkar spear once, and I've been politer to your sort ever since." } },
      choices = {
        { text = "A priest heals anyone who needs it, paying or not.", next = "BACK", reply = "Kinder than me, priest, and I'll remember it next time I'm bleeding. The troll would have liked you.", fx = { align = { light = 1 } } },
        { text = "I'll heal who I like, and let the rest bleed.", next = "BACK", reply = "Fair enough, as long as I'm on the right list. Remind me to stay in your good graces, priest.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Can we turn to something else, Darsok?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "When I must, and I'll admit they're handy, because the harpies always go for the biggest target first. You hold Serena Bloodfeather's harpies off with that shield, and I'll be behind them before they've finished screeching, and we'll argue later about who got the most kills." } },
      choices = {
        { text = "I'll hold the line, and you can keep the kills.", next = "BACK", reply = "A warrior who doesn't care about the score, that's a rarity. I'll take the kills, and you'll get the glory, which is the bigger prize anyway.", fx = { align = { honor = 1 } } },
        { text = "I'll count my kills too, Darsok, and I'll beat yours.", next = "BACK", reply = "Ha! You'll try, and I'll enjoy watching. Losers buy the first round at Boorand's.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Worth it? The Witchwing harpies come down out of the hills to raid caravans, and every one you bring down is one less screeching at our traders. Serena Bloodfeather leads them, and I've a mind to send her feathers to Thork for his helmet." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "They're worth it, and your {pet} looks keen, since it eyed me like dinner the moment you walked up. Every Witchwing harpy it brings down is one less screeching at our traders." },
      },
      choices = {
        { text = "I hunt harpies to keep the roads safe.", next = "BACK", reply = "Good, because the traders need it. I'll do the rest for Thork's bounty, so we both go home happy.", fx = { align = { honor = 1 } } },
        { text = "I hunt harpies for the bounty, and that's all.", next = "BACK", reply = "Honest answer, and the one I'd give too. Serena's feathers are worth a fat purse, so don't let me beat you to them.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Once, against Serena Bloodfeather's harpies in the hills, and he called up a wind that knocked the harpies out of the sky like rocks. I'll admit it was a good trick, but I still got more kills, and I've the ears in a sack to prove it." } },
      choices = {
        { text = "The kills matter less than winning together.", next = "BACK", reply = "I'll admit you're right, mostly. Still, I've got more ears in my sack than he does.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Counting kills keeps everyone sharp, so I'll count mine.", next = "BACK", reply = "Now that's the spirit, and I'll keep my own count. May the best ears win.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Use, sure, if you can stand at the back and set their feathers alight while I go to work up close. The Witchwing harpies nest in the hills west of here, and they come at you screaming in threes, so keep your spells fast and your back to a rock." },
        { id = "xmage_troll", when = { race = "Troll" }, text = "Use, sure, and a Darkspear mage is a fine thing to see, so long as you stand behind me. The Witchwing harpies nest in the hills west of here and come at you screaming in threes, so keep your spells fast and your back to a rock." },
      },
      choices = {
        { text = "I'll burn them from cover while they're busy with you.", next = "BACK", reply = "Perfect, that's exactly how I like it. Burn their feathers and I'll be the one they're not watching.", fx = { align = { honor = -1 } } },
        { text = "I'll stand in front with you, not behind.", next = "BACK", reply = "Brave, but foolish, and I'd rather you didn't die next to me. Stand where you like, mage, but don't get between me and the harpies.", fx = { align = { honor = 1 } } },
        { text = "You talk like the best hunter in the Barrens, Darsok.", next = "best" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "Jealous of a little thing that would set my cloak on fire whenever it gets bored? Not really, friend, because a good blade never asks to be fed and never talks back, and I'll take that over whatever you've got on your shoulder any day." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "Jealous of that? It's been glaring at my cloak since you walked up, friend, and I've a feeling it's deciding whether to set it alight. A good blade never asks to be fed and never looks at me like that, so no, I'll keep my dagger and you can keep your demon." },
      },
      choices = {
        { text = "It's just a sharper knife, Darsok.", next = "BACK", reply = "Sharper, maybe, but it cuts both ways, and I'd rather mine stayed sheathed when I sleep. Good luck with it.", fx = { align = { light = -1 } } },
        { text = "You're right. I'd rather trust my own steel.", next = "BACK", reply = "Good, a reasonable one, which is rarer than a quiet harpy. Your steel won't set your cloak on fire, either.", fx = { align = { light = 1 } } },
        { text = "Are you really the best around?", next = "best" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Not a chance, though I'll admit I've lost a harpy or two to a lion that got there first. The difference is that the lion eats what it kills and I get paid for it, which is the more civilised arrangement, if you ask me." } },
      choices = {
        { text = "I'd rather face my prey than knife it from the grass.", next = "BACK", reply = "Then do it your way, druid, and I'll do it mine. The harpies won't care which of us gets them first.", fx = { align = { honor = 1 } } },
        { text = "Strike unseen and get paid for it. That's sensible work.", next = "BACK", reply = "Exactly right, and you'd make a good rogue if you ever got tired of the leaves. The lion understands business, after all.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "visit_first", key = true, priority = 34, when = { metBefore = false,
          ["not"] = { any = { { questActive = TODO_QUEST("Harpy Raiders") }, { questDone = TODO_QUEST("Harpy Raiders") } } } },
          text = "You can tell a Witchwing raid from a long way off. The harpies start squabbling over the spoils before they've even made the kill." },
        { id = "visit_cautious", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Harpy Raiders"), npcFlagBefore = "darsok_intro_cautious", ["not"] = { npcFlag = "darsok_report" } },
          text = "Are those Witchwing talons? Looks like you managed to get close enough." },
        { id = "visit_brave", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Harpy Raiders"), npcFlagBefore = "darsok_intro_brave", ["not"] = { npcFlag = "darsok_report" } },
          text = "I see you've still got your gear. What did you take off the Witchwings in return?" },
        { id = "visit_ready", priority = 25, when = { questReady = TODO_QUEST("Harpy Raiders"), ["not"] = { npcFlag = "darsok_report" } },
          text = "You've got feathers on your shoulder. How many talons did you get off the Witchwings?" },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead paladin. Now there's a customer I've never had. Do you need a throat cut, or are you here to tell me off for cutting them?" },
        { id = "h_default", key = true,
          text = "The name's Darsok Swiftdagger. Throats, backs and the soft bits between armour plates are my trade, and I'm good at it." },
        { id = "h_harpy", tags = { "news" }, when = { questActive = TODO_QUEST("Harpy Raiders"), ["not"] = { questReady = TODO_QUEST("Harpy Raiders") } },
          text = "Up in the hills you'll find harpies, filthy screeching things. Bring me their talons; I'd go myself, but I'd enjoy it too much." },
        { id = "h_lieutenants", when = { questActive = TODO_QUEST("Harpy Lieutenants") },
          text = "Now for the ones who give the orders: their lieutenants. Cut the head off a flock and the rest fly in circles." },
        { id = "h_serena", tags = { "news" }, when = { questActive = TODO_QUEST("Serena Bloodfeather") },
          text = "Serena Bloodfeather is their matriarch. Bring me her head, and then they'll know the Crossroads bites back." },
        { id = "h_jinzil", key = true, when = { questActive = TODO_QUEST("Letter to Jin'Zil") },
          text = "This letter goes to my old friend Jin'Zil, a witch doctor out in Stonetalon, and he'll have a use for you. Don't read it; he'll know." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Spirit-talker, eh? Nice trick with the lightning, but I've killed more harpies with one knife than most shamans have with a whole storm." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "Druid, eh? They tell me you can turn into a cat and creep up on people, which is cute, but I was doing it before you'd grown your first claw." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "Warriors are loud, slow and very good at getting hit, which is exactly what I need standing in front of me." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "Bring your beast if you like, hunter. Nobody sneaks up on Darsok, and that includes your beast, so don't let it try." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Healer, eh? Patch up my clients' victims and I'll be out of business, so do us both a favour and only heal the people who pay me." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Witchwing", min = 30 } }, text = "The Witchwing harpies have stopped circling over the road, and my scouts say their nests are thinning out. That's your work, I think, and the Crossroads is grateful." },
      },
      choices = {
        { text = "How do I get close without the whole flock spotting me?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "darsok.visit_first", ["not"] = { npcFlag = "darsok_intro" } },
          reply = "Watch the ones on the ground. When they bend to pick at something, move in fast and keep an eye on the sky.",
          fx = { trait = { cautious = 1 }, npcFlag = { set = { "darsok_intro", "darsok_intro_cautious" } } } },
        { text = "Let them come down and try to take my gear.", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "darsok.visit_first", ["not"] = { npcFlag = "darsok_intro" } },
          reply = "Wear something shiny and you might get your wish. Bring me eight of their talons if you live through it.",
          fx = { trait = { brave = 1 }, npcFlag = { set = { "darsok_intro", "darsok_intro_brave" } } } },
        { text = "I took eight talons from the raiders.", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Harpy Raiders"), ["not"] = { npcFlag = "darsok_report" } },
          reply = "That ought to thin the flock over the road. A caravan's due through and I'd like to see it arrive in one piece.",
          fx = { trait = { reserved = 1 }, npcFlag = "darsok_report" } },
        { text = "Eight talons. Do they ever stop screaming?", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Harpy Raiders"), ["not"] = { npcFlag = "darsok_report" } },
          reply = "Once, I heard one go quiet long enough to sneak up on me. I'd sooner hear them scream.",
          fx = { trait = { witty = 1 }, npcFlag = "darsok_report" } },
        { text = "I'd guess you've fought beside a shaman before, Darsok.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Could a cat outstalk you in the grass, Darsok?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Are you really the best?", next = "best" },
        { text = "I'm a blade too. Teach me something.", next = "rogue", when = { class = "ROGUE" } },
        { text = "You know Jin'Zil? He's Darkspear, like me.", next = "troll", when = { race = "Troll", heardLine = "darsok.h_jinzil" } },
        { text = "Would a mage be any use to you against the harpies?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Do you ever fight beside warriors, Darsok?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "The harpies must be worth the hunting, Darsok.", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Something of mine does the dirty work for me. Jealous, Darsok?", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Do your partners ever need a priest, Darsok?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Does the Light bother you, Darsok?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Do you flirt with every errand-runner who passes, Darsok?", next = "fl", when = { flirt = true, ["not"] = { npcFlagBefore = "dar_fl_rebuff" } } },
        { text = "I'll handle the harpies.", next = "END", fx = { affinity = 1 } },
      },
      again = {
        { id = "h_again", text = "Make it quick, the harpies won't kill themselves, more's the pity." },
      },
    },
    rogue = {
      lines = {
        { id = "ro_default", text = "Something for free from Darsok, eh? Fine, here is one lesson: harpies look up and never down, so come at them from below the ridge and they'll never see the knife. That one's worth gold in Ratchet." },
        { id = "ro_deathstalker", when = { origin = "forsaken_deathstalker_recruit" },
          text = "A deathstalker, eh? The Dark Lady trains you lot to kill quiet and report back, and I only do the first part. Tell your masters Darsok sends his regards." },
      },
      choices = {
        { text = "A clean kill from hiding. That's the job.", next = "BACK", reply = "Ha! You'll go far in this trade, friend. Clean, quick and quiet, and nobody ever sees the bill.", fx = { affinity = 2, align = { honor = -1 } } },
        { text = "I'd rather they saw me coming.", next = "BACK", reply = "A warrior in rogue's clothing, eh? That's a hard way to make a living. Still, the harpies will see you coming, and maybe that's what you want.", fx = { affinity = -1, align = { honor = 1 } } },
      },
    },
    troll = {
      lines = { { id = "tr_default", text = "Know him? He pulled a harpy talon out of my shoulder once and charged me for the voodoo. You trolls drive a hard bargain, and I respect that more than I'd tell the Warchief." } },
      choices = { { text = "Ha. I'll carry your letter, then.", next = "BACK", fx = { affinity = 2 } } },
    },
    best = {
      lines = { { id = "b_default", text = "Ask the harpies. Oh, wait, you can't, and that's how good I am." } },
      choices = { { text = "Ha.", next = "BACK", fx = { affinity = 1 } }, { text = "Charming.", next = "END" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "If it doesn't bleed, I'm not interested, and in the Barrens nearly everything bleeds." } },
    thrall = { { id = "tp_thrall", text = "The Warchief's a good orc with a strong arm, and I'm told he's never once tried to make me cheaper. That's leadership." } },
    voljin = { { id = "tp_voljin", text = "Vol'jin's a clever troll, and he knows talent when he sees it, which is why he trusts the Darkspear with the hard work. Don't tell him I said he was clever." } },
    ratchet = { { id = "tp_ratchet", text = "Ratchet's full of goblins who think they're the only ones who know how to make coin. They're wrong, and I'm the proof." } },
    centaur = { { id = "tp_centaur", text = "The Kolkar camp out west, and they hire nobody and trust nobody, which is no way to run a business. I've avenged more than a few grunts who met a Kolkar spear, and I charged their friends fair." } },
  },
}

P:NPC {
  key = "zargh", id = TODO_NPC("Zargh"), name = "Zargh",
  bible = "bibles/crossroads.md", role = "vendor", tier = "quest",
  communities = { "crossroads" }, temper = { "jolly" }, values = { "generous" },
  notices = { "hunger", "craft", "lock_stones" },
  impression = {
    first = "Mention Gryshka in Orgrimmar and he goes bashful.",
    third = "{name} met Zargh, the jolly butcher of the Crossroads, who has his heart set on a certain innkeeper in Orgrimmar.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hey, there's my best customer! The meat's fresh today, friend, or fresher than usual, and I'm glad it's you buying it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hungry again, friend? The meat's on the hook and the price is the price, so pick what you want and don't haggle." },
    { id = "g_meat", text = "Fresh meat! Well, recent meat. Stock up before you head out; the Barrens won't feed you kindly." },
    { id = "g_back", when = { metBefore = true }, text = "Hungry again? Course you are; everyone's hungry out here." },
  },

  notice = {
    { id = "n_cook", cat = "craft", when = { profession = "Cooking" },
      text = "A cook! Take a look at these cuts of prime zhevra. Well, zhevra, anyway; prime is a strong word for anything in the Barrens." },
    { id = "n_lock_stones", cat = "lock_stones", when = { carrying = { 5512, 19004, 19005, 5511, 19006, 19007, 5509, 19008, 19009, 5510, 19010, 19011, 9421, 19012, 19013 } },
      text = "Is that a warlock's healthstone in your pack? It smells like meat that's been hanging a week and somehow it's still warm, and I'm a butcher, so I know what I'm smelling." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Gryshka told me once that the old grunts go quiet when that light shows, because they saw it on the guards at the camps, and I was one of those grunts. But you never guarded anyone, and meat's meat, so buy something and we're square." } },
      choices = {
        { text = "Then I'll buy, and keep the light out of it.", next = "BACK", reply = "Fair, and that's all I ask of anyone. Buy the meat, and we'll forget the glow.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll not hide the Light to sell meat.", next = "BACK", reply = "Then buy it with the Light on, and I'll sell it to you just the same. The old grunts can look away if they need to.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Most of them, and they look at me sideways when I don't, so lately I mutter a word over every kodo before the cleaver comes down. I don't know who's listening, but the meat tastes no worse for it." } },
      choices = {
        { text = "Thanking the beast is a good habit. Keep it.", next = "BACK", reply = "I will, though I'll never say it out loud to the tauren. The kodo don't seem to mind it either.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Meat is meat. Prayers won't make it any tenderer.", next = "BACK", reply = "True enough. They don't make it tougher, either, and the tauren like it. I'll keep muttering, and you keep eating.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind, Zargh.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Kodo, if you can find one that's died honestly, and zhevra, and plainstrider when nothing else is going. The grunts come in from the oases starving and eat anything I put in front of them, so I always keep a pot on for the ones who've earned it." } },
      choices = {
        { text = "Feed the grunts first, Zargh. They've earned it.", next = "BACK", reply = "They always do, and I'll keep the pot on for them. You're welcome to a bowl, as long as you're not first.", fx = { align = { honor = 1 } } },
        { text = "I'll take the best cut, and the grunts can wait.", next = "BACK", reply = "The best cut goes to whoever pays, and the grunts never have enough coin. Pay up, then, and let them eat what's left.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "I didn't say that, and I'll thank you not to say it so loudly. Though if the spirits did happen to say whether Gryshka sending back clean bones means yes, I wouldn't stop you telling me." } },
      choices = {
        { text = "Speak to her yourself, Zargh. That's what any spirit would say.", next = "BACK", reply = "The spirits would say that? They're wiser than me, then, and I'll think about it, I swear.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Let her wonder a while longer. It works better.", next = "BACK", reply = "Wonder? She's been wondering for three seasons, I think, and I'm starting to wonder too. Maybe you've got the right of it.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Quietly, you say? Well, I wouldn't say no, though if she finds out somebody's been asking she'll know it was me, and then I'll never show my face in the Broken Tusk again, so tell her the meat's still good out here and leave the rest alone." },
      },
      choices = {
        { text = "A little sneaking never hurt a romance.", next = "BACK", reply = "I've been hoping so, though I'd rather not have to sneak at all. Tell her the meat's good, and leave the rest to me.", fx = { align = { order = -1 } } },
        { text = "Then ask her yourself, Zargh, and wash your hands first.", next = "BACK", reply = "Ask her myself? I'd rather face the Kolkar, but maybe you're right. And I'll wash, I promise.", fx = { align = { order = 1 } } },
        { text = "What happened to your finger, Zargh?", next = "finger" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "Once, to a fellow who smelled like you, and the thing he kept ate the whole haunch in a breath and looked at me like I was next on the hook. I don't want to know what those things eat, so I'll sell you meat for your own belly and that's where it stays." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "Once, and the thing ate the whole haunch in a breath and looked at me like I was next on the hook. Yours is giving me that same look right now over the cookfire, so I'll sell you meat for your own belly, and you'll keep that thing back from my spit." },
      },
      choices = {
        { text = "Fair. Mine goes hungry, and I keep it lean.", next = "BACK", reply = "Lean and quiet, that's how I like those things, if I have to like one at all. Thanks for keeping it out of my stall.", fx = { align = { light = 1 } } },
        { text = "It eats what I let it eat, and it's always hungry.", next = "BACK", reply = "Then keep it far from my stall, because I don't want to be what it's hungry for next. Buy your own meat and leave its supper to you.", fx = { align = { light = -1 } } },
        { text = "You're missing a finger, Zargh.", next = "finger" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Plainstrider mostly, kodo when the herders sell me an old one, and zhevra when the hunters bring it in. Nobody goes hungry at the Crossroads while I've a cleaver, and I've never taken more than the herds could spare." } },
      choices = {
        { text = "Taking only what's needed honours the herds. Keep doing that.", next = "BACK", reply = "I will, and the tauren will keep buying from me for it. The herds give, and we give back.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "The plains are full of game. Take all you can sell.", next = "BACK", reply = "There's plenty now, but I've seen lean years. I'll take what I need and leave the rest for the next season.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "It does. I'd sell meat to a kodo if it had coin. Bring me plainstrider meat or a few raptor flanks for the stew, and if you could warm my cooking stone without setting the stall alight, I'd say you were worth knowing." },
      },
      choices = {
        { text = "I'll hunt it myself and bring it to you fresh.", next = "BACK", reply = "Fresh is how I like it, and I'll pay fair for it. Bring it in and I'll put it in the stew tonight.", fx = { align = { honor = 1 } } },
        { text = "I'll buy it cheap off the hunters and sell it to you dear.", next = "BACK", reply = "Dear, is it? Then you can sell it to someone else, because I know the hunters' prices. Bring it fresh, and we'll talk.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_zhevra", when = { questDone = TODO_QUEST("The Zhevra") },
          text = "Sergra's been bragging about the zhevra you brought down for her, and she's sending the leftover meat my way, so I'm not complaining either. Zhevra's tough, but it stews well with enough salt." },
        { id = "h_dd_plainstriders", when = { killed = { name = "Plainstrider", min = 30 } },
          text = "You've killed half the plainstriders between here and Far Watch, by the feathers on your boots. Bring me the drumsticks next time instead of leaving them for the hyenas, will you?" },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead paladin. I sell meat to everyone who passes the Crossroads, and that's everyone, even you, I suppose." },
        { id = "h_default", key = true, text = "Name's Zargh, and I'm the butcher. I sell meat to everyone who passes through the Crossroads, which is everyone, so business is good, whatever else the Barrens throws at us." },
        { id = "h_meats", key = true, tags = { "news" }, when = { questActive = TODO_QUEST("Meats to Orgrimmar") },
          text = "Take these choice cuts to Gryshka at the inn in Orgrimmar, and get them there fresh. And tell her, well, tell her they're from me; she'll know what that means." },
        { id = "h_return", when = { questDone = TODO_QUEST("Return to the Crossroads") },
          text = "She liked them, she actually said that? Good, good! If there's a wedding you're invited, but I'm only saying if, mind; I'm not saying there's a wedding." },
        { id = "h_bones", when = { metBefore = true }, text = "Gryshka sent back the bones, picked clean. I don't know what that means, but I've decided it's a good sign." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Shaman, do the spirits know anything about, well, matters of the heart? Never mind, forget I asked, and buy some meat." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "Oh, a druid. I'll not ask how you feel about the meat, because the last druid who came by gave me a very long look, and I've been selling less plainstrider since." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "Back from the fighting? You'll be wanting meat, and plenty of it, because nobody eats like a grunt back from the Kolkar camps." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Tell me, priest, do your lot eat meat like the rest of us, or is it all prayers and broth where you come from?" },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "Can you cook with that fire, or does it only burn things to cinders?" },
      },
      choices = {
        { text = "Do you want the spirits' advice on your heart, Zargh?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Where does the Crossroads' meat come from, Zargh?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "What happened to your finger?", next = "finger" },
        { text = "Show me your wares.", next = "BUSINESS" },
        { text = "I hunt the plains. Want what I bring back?", next = "hunter", when = { class = "HUNTER" } },
        { text = "I could find out how Gryshka feels about you, quietly.", next = "xrogue", when = { class = "ROGUE", faction = "Horde", heardLine = "zargh.h_meats" } },
        { text = "What's good to eat in the Barrens, Zargh?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Do you sell meat for things that aren't quite animals, Zargh?", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "The tauren pray over every beast they butcher, Zargh.", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "I'd guess a mage's coin spends as well as anyone's here.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Do you mind serving a paladin, Zargh?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "What's the hardest meat to sell at the Crossroads?", next = "w5_meat" },
        { text = "Not hungry.", next = "END" },
      },
      again = {
        { id = "h_again", text = "I've a zhevra on the block that won't cut itself, and the flies are getting there first." },
      },
    },
    w5_meat = {
      lines = { { id = "w5_meat_l", text = "Zhevra. Lean, stringy, and every grunt in the place has eaten nothing else on patrol, so they won't touch it in town. What they all want is plainstrider, and the plainstrider all moved south when the Kolkar started burning the grass." } },
      choices = {
        { text = "So what do you do with the zhevra?", next = "w5_meat2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w5_meat2 = {
      lines = { { id = "w5_meat2_l", text = "Grind it, spice it, stuff it in a skin and call it sausage. Sells twice as fast. Nobody asks what's in a sausage at the Crossroads, and if they do, I tell 'em it's an old Orgrimmar recipe, which is true if you count me as old Orgrimmar." } },
      choices = {
        { text = "Sausage it is. Nobody needs to know.", next = "BACK", reply = "Now you're thinkin' like a butcher. Here, try one. Don't ask." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hunter = {
      lines = {
        { id = "hu_default", text = "A hunter who brings it in already dressed? You're my favourite kind of customer, the kind who's also my supplier. Bring me zhevra flank and I'll cut the best of it for Gryshka's next delivery." },
        { id = "hu_pet", when = { pet = { type = "Beast" } },
          text = "I'll take anything you bring in dressed, and that beast of yours has been staring at my block since you walked up. Here, {pet}, a scrap, and that's all; I've got a reputation for stinginess to keep up." },
      },
      choices = { { text = "Only the best cuts go to Gryshka.", next = "BACK", fx = { affinity = 2 } } },
    },
    finger = {
      big = true,
      lines = {
        { id = "f_default", text = "An accident with the cleaver, a long time ago. Don't look at the sausages like that; I looked for it, I promise. Mostly." },
      },
      choices = { { text = "...I'll pass on the sausages.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Don't know, friend. I know meat, so ask me about meat, grunt." } },
    ratchet = { { id = "tp_ratchet", text = "The goblins buy my meat to ship to Booty Bay, or so they tell me, and I sell it to them because their coin spends the same. I don't ask what they charge for it after." } },
    quilboar = { { id = "tp_quilboar", text = "Quilboar meat is tough and smells worse than it tastes, but it's cheap, because the Razormane bring themselves right to our walls. You'd be surprised how many grunts come back for seconds." } },
    thrall = { { id = "tp_thrall", text = "The Warchief came through the Crossroads once and ate my ribs, and he said they were good. I've not stopped telling people since." } },
    centaur = { { id = "tp_centaur", text = "The Kolkar hunt the same zhevra I do, and we don't share. Bring me a centaur's catch and I'll at least cook it properly." } },
  },
}

P:NPC {
  key = "boorand", id = TODO_NPC("Innkeeper Boorand Plainswind"), name = "Innkeeper Boorand Plainswind",
  bible = "bibles/crossroads.md", role = "innkeeper", tier = "service",
  communities = { "crossroads" }, temper = { "warm" }, values = { "generous" },
  notices = { "weary", "drink", "lock_soulstone" },
  impression = {
    first = "He likes his leaky roof because it lets the stars in.",
    third = "{name} rested at Innkeeper Boorand Plainswind's inn at the Crossroads, where every traveller of the Barrens sleeps sooner or later.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Rest yourself, friend. Your bed is ready, and I saved you a hot bowl." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Everyone's welcome. Pay first, though." },
    { id = "g_inn", text = "Rest your hooves, or your feet, or whatever you've got. Everyone's welcome under this roof, as the Earth Mother welcomes every calf to the grass." },
    { id = "g_home", when = { homeInn = { "The Crossroads" } }, text = "Back to the Crossroads! Your bedroll's where you left it. I swept the dust off twice." },
    { id = "g_away", when = { away = 14 }, text = "Back to the Crossroads after {away}! I swept your corner a few times while you were out, and the stars kept coming in through the roof." },
    { id = "g_away_long", when = { away = 60 }, text = "There you are, friend! After {away} I was starting to worry the road had swallowed you whole. Sit down and let me find you something hot." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The whole common room's been talking about the help you've given this town. Supper's on me tonight, and don't argue." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Someone came in here with a sour face, grumbling about you. I won't ask what happened, but under my roof everyone gets along." },
  },

  notice = {
    { id = "n_weary", cat = "weary", when = { durability = { max = 0.25 } },
      text = "The Barrens beat you up, little one. Sit down and eat; the Barrens will still be out there in the morning, sadly." },
    { id = "n_drunk", cat = "drink", when = { drunk = { min = 2 } },
      text = "Easy. The floor's flat in here, but it won't feel like it. Sit down before it proves me wrong." },
    { id = "n_lock_soulstone", cat = "lock_soulstone", when = { aura = { 20707, 20762, 20763, 20764, 20765 } },
      text = "You've got your soul bound up in a stone somewhere, haven't you, because it hangs off you like a tether. The elders say a spirit should walk to the Earth Mother when it's done, and I'd not want mine kept waiting in a rock, but you'll still get a bed." },
  },

  start = "hello",
  nodes = {
    dd_olgra = {
      lines = {
        { id = "dd_ol_default", text = "Quieter than I've ever known him, and that's saying something, because grief made him loud before. He knows where she lies now, and that's a stone lifted off him, though another one sits in its place. My people say the spirits can't rest until someone who loves them knows where they fell, so perhaps Olgra rests now." },
      },
      choices = {
        { text = "He should take his revenge on the Kolkar now.", next = "BACK", reply = "He will, I expect, and nobody here will stop him. But revenge is a long road, and I've seen it lead orcs further from home than they meant to go.", fx = { align = { light = -1 } } },
        { text = "I hope he can grieve her properly now, and heal.", next = "BACK", reply = "So do I, and I've told him my door is open whenever he needs it. You have a gentle heart, and the Barrens can use more of those.", fx = { align = { light = 1 } } },
        { text = "Can we turn to something else, Boorand?", next = "BACK" },
      },
    },
    xpt_boorand = {
      big = true,
      lines = { { id = "xpt_boorand_default", text = "Every day, and I can tell which ones will last by how they order their supper. The ones who share a pot come back in a month, and the ones where each grunt eats alone with his back to the others usually don't come back at all." } },
      choices = {
        { text = "A company that shares a pot shares the danger too.", next = "BACK", reply = "Together is how they come home. Eat together tonight, and I'll keep the pot hot for you.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A grunt who can't eat alone won't last out here.", next = "BACK", reply = "Could be. The grunts who eat alone usually die alone too. I'll set you a bowl anyway, just in case.", fx = { align = { honor = -1 } } },
        { text = "Thanks, Boorand.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Fear it? No. We simply never needed it; the Earth Mother gives what we need. I'm curious, though, because the orcs go quiet when your kind come in, and the trolls watch your hands. I'd like to know what the Light feels like, if you'll tell me over stew." } },
      choices = {
        { text = "It burns, but it's right. I'll tell you over stew.", next = "BACK", reply = "Good, I'll hold you to that, and I'll keep the stew warm while you think of the words. The orcs can listen if they like.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "It's power, Boorand, and nothing more than that.", next = "BACK", reply = "Power with a light in it, then, which is a strange thing to carry. Come by the fire some night and tell me if you change your mind.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "More often than for a second bowl, because the Barrens takes from everyone. Mankrik won't let anyone near him, though, so if you've a gentle way with the grieving, he's up on the wall, and I've run out of stew to bring him." } },
      choices = {
        { text = "I'll speak to Mankrik. Grief shouldn't sit alone.", next = "BACK", reply = "Bless you, friend, because he won't take bread from me any more. Be gentle, and don't expect him to be.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A man who wants to grieve alone has earned that.", next = "BACK", reply = "Maybe he has, and I won't push. But a man who grieves alone too long forgets how to come back.", fx = { align = { light = -1 } } },
        { text = "Let me take this another way, Boorand.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Not as well as they should, because the Kolkar raid at night and Thork rings the bell whether you're asleep or not. Still, a warrior who sleeps with his boots on wakes up faster, and the ones who learn that tend to live to pay me again." } },
      choices = {
        { text = "I'll sleep in my boots and answer the bell.", next = "BACK", reply = "Good, then you'll be one of the ones who pays me back. The bell doesn't ring for fun, I promise you.", fx = { align = { order = 1 } } },
        { text = "Let the wall guard answer the bell. I need sleep.", next = "BACK", reply = "You need sleep, and the Kolkar need you asleep, so mind which of you gets what they want. I'll ring the bell anyway.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "I'm glad of it, because the supply kodos are slow and the travellers are hungry. Zhevra makes a fine stew and plainstrider makes a poor one, but I'll cook either if a hunter brings it in clean." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Every week, and your {pet} can sleep by the fire tonight while I cook whatever you bring in. The tauren snore loud enough to scare off anything else that might come in." },
      },
      choices = {
        { text = "I'll share my game with the inn, Boorand.", next = "BACK", reply = "Bless you, then, and the travellers will eat well tonight. Bring it in clean, and I'll give it pride of place in the pot.", fx = { align = { honor = 1 } } },
        { text = "My game goes to the trader who pays most.", next = "BACK", reply = "That's your right, though the stew will be thinner for it. Come back when you've a mind to share, and I'll still feed you.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Not the way they speak to you, but I hear them in the wind riders' grumbling and in the dust before the rains. My grandmother said the oases ran sweeter when she was young, and lately the water tastes wrong, so the spirits must feel it worse than we do." } },
      choices = {
        { text = "Then the oases must be healed, and the spirits with them.", next = "BACK", reply = "You speak as my grandmother did, and I'll pour you a drink to it. May the Earth Mother guide your hands to that healing.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The Barrens have always been harsh. Let them be.", next = "BACK", reply = "Never like this, I think. Still, I'll keep the stew hot, and we'll see who's right when the rains come.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "You and every trader who's crossed the Barrens with a full purse, friend. Nobody steals under my roof, because the walls are thin and the tauren snore loud enough to wake the dead, so take your boots off and let the stars come in through the holes." },
        { id = "xrogue_scourge", when = { race = "Scourge" }, text = "You don't sleep at all, I've heard, so I don't know why you'd keep your boots on. Nobody steals under my roof, because the walls are thin and the tauren snore loud enough to wake the dead, which I'm told you won't take personally." },
      },
      choices = {
        { text = "If you say so, I'll trust your roof tonight.", next = "BACK", reply = "Good, then sleep well and let the snoring keep watch. Nobody's woken to an empty purse here yet.", fx = { align = { order = 1 } } },
        { text = "I trust nobody's roof. The boots stay on.", next = "BACK", reply = "Then sleep with your boots on, and I'll not take offence. The stars come in either way.", fx = { align = { order = -1 } } },
        { text = "You must hear all the road's news at this inn.", next = "news" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "You could, I suppose, but then I'd lose the stars, and they're the best thing about this inn. My mother said the sky over the Barrens was the Earth Mother's blanket, and a blanket with a few holes in it suits me better than one of your spells." },
      },
      choices = {
        { text = "Then I'll leave the stars where they are.", next = "BACK", reply = "Good, because they're the best thing I have to offer. Sleep well under the Earth Mother's blanket.", fx = { align = { order = 1 } } },
        { text = "A good spell beats a leaky roof, Boorand.", next = "BACK", reply = "Maybe it does, but I'd miss the stars. Leave my roof to the rain and the Earth Mother, and I'll leave your spells to you.", fx = { align = { order = -1 } } },
        { text = "Any news from the road, Boorand?", next = "news" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "It worries everyone, though most try not to say so over supper. The herders talk about the druids lost in the Wailing Caverns and the grunts talk about the Kolkar at the oases, and I keep the stew hot because I can't do anything about either." } },
      choices = {
        { text = "The Horde should guard every oasis until the rains return.", next = "BACK", reply = "Thork wants it too, and I can't say he's wrong. Just let them drink when the grunts aren't looking, if you can.", fx = { align = { order = 1 } } },
        { text = "No one should own the water. Let everyone drink freely.", next = "BACK", reply = "You speak like my grandmother, and she'd have liked you. The water belongs to the Earth Mother, and she shares it with everyone.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "Everyone's welcome who pays and keeps the peace, and the stars come in through my roof whether you're a shaman or something darker. Some of my tauren guests have seen the Burning Blade's work up on Dreadmist Peak, though, so give them a wide berth and they'll give you one." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "Everyone's welcome who pays and keeps the peace, though my tauren guests have all put their bowls down to watch the creature in my doorway. Some of them have seen the Burning Blade's work up on Dreadmist Peak, so keep your {pet} by the wall, and they'll give you a wide berth in return." },
      },
      choices = {
        { text = "I'll keep my distance and my companion quiet.", next = "BACK", reply = "That's more than I'd hoped, friend. The tauren will sleep better, and so will I.", fx = { align = { order = 1 } } },
        { text = "If they fear me, that's their trouble, not mine.", next = "BACK", reply = "Their trouble is my trouble, under my roof. Keep that thing outside, or find another inn.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_olgra", tags = { "news" }, when = { questDone = TODO_QUEST("Lost in Battle") },
          text = "Mankrik came in last night and sat by the fire without a word, and then he paid for everyone's supper. The whole inn knows you found what was left of Olgra out on the southern road, and the whole inn is grateful you did." },
        { id = "h_dd_razormane", when = { questDone = TODO_QUEST("Disrupt the Attacks") },
          text = "The Razormane haven't come near the Crossroads since you went out after them for Thork, and my guests sleep through the night again. A quiet night is the best thing an innkeeper can sell, and you've given me a good many." },
        { id = "h_alt_kin", tags = { "news" }, when = { alt = { kin = true } },
          text = "You've the same face as {alt}, who slept here two nights and snored straight through a Kolkar raid. If it runs in the family, you'll want the room furthest from the gate." },
        { id = "h_alt_far", tags = { "news" }, when = { alt = { notKin = true } },
          text = "A {altrace} called {alt} drank here not long ago and told a story about a raptor that got bigger every time. I don't suppose you've heard it, though you've the look of someone who has." },
        { id = "h_pt_band", tags = { "news" }, when = { party = { size = { min = 3 } } },
          text = "That's a lot of dusty boots on my floor, but the Crossroads has seen worse. Find a corner for all of you, and if one of you snores, I'd ask you to put them nearest the wind rider roost." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken carrying the Light! The odd Forsaken sleeps here often enough, but never one who glows. Come in, the roof leaks, but the stars are fine." },
        { id = "h_default", text = "Boorand Plainswind is my name, and I keep the inn at the Crossroads. Orcs, trolls, tauren, the odd Forsaken: they all sleep the same once they're tired enough, like a herd in the long grass." },
        { id = "h_op_northwatch", tags = { "news" }, when = { gossip = { topic = "theramore", stance = "distrust" } },
          text = "Thork says you see war coming from Northwatch. Rest while you can, then, because if you're right, none of us will sleep much later." },
        { id = "h_op_plague", tags = { "news" }, when = { gossip = { topic = "new_plague", stance = "wrong" } },
          text = "Helbrim's been sour all week, and the grunts say it's because you told him something he didn't care to hear. Whatever it was, the Earth Mother thanks you, and so do I." },
        { id = "h_op_circle", tags = { "news" }, when = { gossip = { topic = "cenarion_circle", stance = "trust" } },
          text = "Tonga's been smiling since your talk about the Circle. He doesn't smile often, so I thought you should know." },
        { id = "h_op_forsaken", tags = { "news" }, when = { gossip = { topic = "forsaken", stance = "distrust" } },
          text = "Word at the Crossroads is you don't trust the Forsaken. Keep it to yourself in my inn, because Helbrim sleeps under this roof too, when he sleeps at all." },
        { id = "h_mankrik", when = { any = { { heardLine = "mankrik.h_default" }, { heardLine = "mankrik.visit_first" } } },
          text = "Mankrik's been on that wall since before I got here. He eats when someone puts food in his hands, so I put food in his hands." },
        { id = "h_roof", when = { metBefore = true }, text = "A goblin from Ratchet stayed three nights and tried to sell me a better roof. This roof is fine; it has holes, and that's how the stars get in." },
        { id = "h_night", when = { timeOfDay = "night" }, text = "Night at the Crossroads is never quiet, with riders coming in and wind riders grumbling on the tower, and I'd miss it if it stopped." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman under my roof, and under the holes in it. The Earth Mother sends rain through them now and then, but she sends the stars through more often, so I've never patched a single one." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "A druid under my roof! The stars come in through the holes, and the rain too when the Earth Mother remembers us, so you'll feel right at home." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "You've got the walk of somebody who's spent all day fighting centaur. Sit, friend, before your legs decide it for you." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "Mind your beast on the stairs, because the last one knocked over a tauren and he wasn't happy about it." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest under my leaky roof! Sit by the fire, and if any of the grunts by the door start groaning in their sleep, you'll know what to do better than I would." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "Under my leaky roof, are you? Keep whatever follows you away from the other guests, friend, and it can sleep by the door like anyone's dog." },
      },
      choices = {
        { text = "An inn welcomes every traveler.", next = "BACK", reply = "Every one of them. That's what the Crossroads is for.", fx = { align = { light = 1 } } },
        { text = "An inn should be for the Horde only.", next = "BACK", reply = "Everyone's welcome under this roof. Pay first.", fx = { align = { light = -1 } } },
        { text = "How is Mankrik, Boorand?", next = "dd_olgra", when = { questDone = TODO_QUEST("Lost in Battle") } },
        { text = "Do the spirits of the Barrens speak to you, Boorand?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "The drought must worry the folk who stay here, Boorand.", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Make this my home.", next = "BUSINESS" },
        { text = "Any news?", next = "news" },
        { text = "I don't really sleep anymore, Boorand.", next = "forsaken", when = { race = "Scourge" } },
        { text = "I sleep light, Boorand, and with my boots on.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Could a mage patch your leaky roof with a spell?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "I'd guess warriors rarely rest well at the Crossroads.", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Do hunters bring you game, Boorand?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Do travellers ever ask you for a priest, Boorand?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Someone like me might not be welcome at every inn, Boorand.", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Do the tauren fear the Light, Boorand?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "You must see a great many companies pass through here.", next = "xpt_boorand", when = { party = { size = { min = 2 } } } },
        { text = "Just resting.", next = "END" },
      },
      again = {
        { id = "h_again", text = "Anything else, little one? Ask it by the fire, where the Barrens wind can't reach us." },
      },
    },
    forsaken = {
      lines = { { id = "fk_default", text = "No, I suppose you don't, and I'm sorry for it. Sit by the fire anyway, because I've seen your people warm their hands like everyone else, and I don't think it's only habit." } },
      choices = { { text = "Maybe it isn't. Thank you for saying so.", next = "BACK", fx = { affinity = 2 } } },
    },
    news = {
      lines = { { id = "n_default", text = "Everyone coming through asks the same question: where's Mankrik's wife? If you find out, tell him first and then tell me, because I'm tired of not knowing either." } },
      choices = { { text = "...", next = "END" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Ask Tonga Runetotem, by the inn. He knows the Barrens better than anyone, and he listens to the grass as I never learned to." } },
    thrall = { { id = "tp_thrall", text = "The Warchief gave the tauren friendship when we needed it most, and so I give his people my best beds. That seems a fair trade to me." } },
    cairne = { { id = "tp_cairne", text = "Cairne is the greatest of us, and I mean that kindly, not in fear. He led us out of the wandering and onto the high mesas, and I would have walked further if he'd asked." } },
    earth_mother = { { id = "tp_earth_mother", text = "She is the sky and the earth, and she sees every guest who passes through this inn. I like to think she approves of the stew." } },
    centaur = { { id = "tp_centaur", text = "The centaur raided us when we wandered, and they raid us still, though less often since the Horde came. Travellers come in with their stories, and I keep a bowl ready for anyone who runs into the Kolkar." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Faire comes to Mulgore sometimes, with its lights and strange folk, and every guest that season talks about it until I could tell the stories myself. I have never been, but I keep meaning to." } },
  },
}
