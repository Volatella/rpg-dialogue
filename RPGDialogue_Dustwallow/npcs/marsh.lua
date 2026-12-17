-- Dustwallow between the towns: Tabetha's hut, Swamp Eye Jarl's farm, Sentry Point, Ogron in the marsh, and the leaders of Brackenwall Village.
local P = RPGDialogueAPI:Pack("rpgd.dustwallow")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "tabetha", id = TODO_NPC("Tabetha"), name = "Tabetha",
  bible = "bibles/dustwallow.md", role = "questgiver", tier = "quest",
  impression = {
    first = "She chose the swamp over Theramore's towers and doesn't regret it.",
    third = "{name} met Tabetha, a reclusive mage living in the southern marshes of Dustwallow.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Come in, come in, you've found your way back! Wipe your boots and sit, and I'll put the kettle back on for you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Wipe your boots and mind the kettle, and please don't touch anything that's bubbling." },
    { id = "g_journey", when = { questActive = TODO_QUEST("Journey to the Marsh") }, text = "Hush, please, I'm halfway through something delicate, so stand on the mat and don't breathe on the kettle for a moment." },
    { id = "g_main", text = "Come in, come in, and wipe your boots, though in this marsh I suppose there's little point, and mind the frog in the kettle, he's a guest." },
    { id = "g_back", when = { metBefore = true }, text = "You found your way back through the mire! Most people don't bother twice, so you'd better come in and have some tea." },
  },
  notices = { "class", "lock_taint" },
  notice = {
    { id = "n_imp", cat = "class", when = { class = "WARLOCK", pet = { family = "Imp" } },
      text = "Your imp has been eyeing my frog since you walked in, and I'll thank you to tell it that the frog is a guest and not a snack." },
    { id = "n_mage", cat = "class", when = { class = "MAGE", minLevel = 26 },
      text = "You've the look of someone who's come all this way for a wand, dear, all hope and wet boots, so sit down before you drip on the rug." },
    { id = "n_lock_taint", cat = "lock_taint", when = { class = "WARLOCK", taint = { min = 30 } },
      text = "There's a green tinge under your skin that I don't think you've noticed yet, and the pools out here will notice before you do. I'd ask you to keep away from my springs until it fades, if it ever does." },
  },

  start = "hello",
  nodes = {
    tb_wand = {
      big = true,
      lines = { { id = "tbw_default", text = "I want you to have touched every piece, that's why. A wand is a little vessel that holds a mage's spare breath, and it learns the hand that gathered it. Jade holds the charge, a lightning-struck bramble gives it a spark, and an old book tells me how to bind the two without blowing my roof off." } },
      choices = {
        { text = "Gathering it myself is the honest way.", next = "BACK", reply = "It is, dear, and you'll be able to say so in every tavern in the Alliance, which is half the pleasure of it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A wand's a tool. I'd sooner buy one and save the bother.", next = "BACK", reply = "Then Ardwyn Cailen in Stormwind will sell you a very polite one, and you'll never know what you missed.", fx = { align = { honor = -1 } } },
        { text = "Which old book?", next = "tb_book" },
      },
    },
    tb_book = {
      lines = { { id = "tbb_default", text = "Rituals of Power, by Magus Tirth, and there isn't a copy in any great library in the world, because Tirth was too proud to let one be made. If you want your wand, you'll have to ask him for it yourself, and he spends his days at the racing flats in Thousand Needles now, poor dear." } },
      choices = { { text = "I have another question for you, Tabetha.", next = "BACK" } },
    },
    tb_tirth = {
      big = true,
      lines = { { id = "tbt_default", text = "Tirth was the finest scholar of ritual magic in his generation, and he could make a circle hold for a week on nothing but stubbornness. Then he discovered gnomes racing goblins across the Shimmering Flats, and now I hear he sold his last copy of his own book to pay a debt, which is almost too sad to be funny." } },
      choices = {
        { text = "Poor man. Somebody ought to help him.", next = "BACK", reply = "Somebody should, and I write to him every winter, and every winter he bets the stamp.", fx = { align = { light = 1 } } },
        { text = "A scholar who gambles away his life's work deserves it.", next = "BACK", reply = "Perhaps he does, though I'd not say it to his face, because he still knows a hex or two.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind, Tabetha.", next = "BACK" },
      },
    },
    tb_scarlet = {
      lines = { { id = "tbs_default", text = "Of all the libraries in the world, he sold it to a Scarlet cleric, and now it sits in their monastery in Tirisfal behind a great many zealots with swords. They'll be burning it for heresy by midsummer if you don't hurry, so take friends, go quickly, and don't let them preach at you on the way in." } },
      choices = {
        { text = "I'll fetch it, zealots or not.", next = "BACK", fx = { trait = { brave = 1 } } },
        { text = "Let me ask you about something else, Tabetha.", next = "BACK" },
      },
    },
    tb_done = {
      lines = { { id = "tbd_default", text = "A little of everything I could spare, dear, and a little of you, because the bramble remembers whose hand planted it. It'll serve you best when you're empty and cross, which is the mood I made it in, so you'll get along famously." } },
      choices = {
        { text = "I'll use it well. Thank you, Tabetha.", next = "BACK", fx = { affinity = 2 } },
        { text = "Let me ask you about something else, Tabetha.", next = "BACK" },
      },
    },
    tb_tiara = {
      big = true,
      lines = { { id = "tbti_default", text = "Velratha, a hydromancer of the sand trolls, has a tiara of mine down in Zul'Farrak, the Tiara of the Deep, which I made for working the sea, and she came by it through a bad bargain I'd rather not discuss. I'd sooner it sat on my shelf than on a troll's head, for everyone's sake." } },
      choices = {
        { text = "I'll bring it back to you, Tabetha.", next = "BACK", reply = "Bless you, dear, and bring a priest along too, because Velratha fights dirty and so do her friends.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "First I'll want to know what it's worth to you.", next = "BACK", reply = "A good deal, dear, and you'll be paid in what I have, which is mostly shoulder pads and gratitude.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else, Tabetha.", next = "BACK" },
      },
    },
    tb_gnome = {
      lines = { { id = "tbg_default", text = "Oh, I'm sure it could, and I'm sure it would hum and tick and do something unexpected on a Tuesday. A gnome wand is welcome in my hut so long as it doesn't frighten the frog, but the bramble and the jade go in first, gears or no gears." } },
      choices = {
        { text = "Gears second, then.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else, Tabetha.", next = "BACK" },
      },
    },
    tb_nelf = {
      big = true,
      lines = { { id = "tbn_default", text = "A little, I imagine, though I've only the stories to go on, and you've the memory of your whole people behind you. The difference is that I take a cupful and the Highborne took the whole well, and I'd ask you to remember that the next time you're very thirsty." } },
      choices = {
        { text = "A cupful at a time. I'll remember.", next = "BACK", reply = "Good, and come back for tea whenever the thirst gets bad. I've kept a good few mages honest that way.", fx = { align = { order = 1 } } },
        { text = "My people drank once. I won't fear the water forever.", next = "BACK", reply = "No, and you shouldn't, dear, but fear and respect are different things, and the marsh only asks for the second.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, Tabetha.", next = "BACK" },
      },
    },
    tb_dal = {
      lines = { { id = "tbd2_default", text = "Not yet, dear, because they've no room for anyone who wasn't there before, and they've shut the gates while they put the towers back together. Go and learn from the world instead, which is what I did, and the Kirin Tor will come and find you when they're ready, if you're any good." } },
      choices = {
        { text = "I'll learn from the world, then.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else, Tabetha.", next = "BACK" },
      },
    },
    tb_nonmage = {
      lines = { { id = "tbnm_default", text = "Not a proper one, dear, because the wand needs a mage's breath to fill it, and without one it's only a very expensive twig. I'd make you a cup of tea instead, which has its own magic, and between you and me it's more reliable." } },
      choices = {
        { text = "Do mages think less of the rest of us?", next = "tb_nonmage2" },
        { text = "Tea suits me fine, Tabetha.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    tb_nonmage2 = {
      lines = { { id = "tbnm2_default", text = "Some do, the ones who never leave their towers, and I think they're fools, because the raptors don't care who's read what. I've been rescued by a fisherman with an oar more often than by any archmage, and it's the fisherman's name I remember." } },
      choices = { { text = "Let's speak of something else, Tabetha.", next = "BACK" } },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Plenty, as it happens, because the raptors from the fens don't wait for me to finish an incantation. My students run their errands with a fighter beside them when they've any sense, and the ones who don't come back singed." } },
      choices = {
        { text = "I'll guard any caster gladly. That's what a sword is for.", next = "BACK", reply = "My students will love you for that, and I'll send the next one out with you. Mind the raptors, they go for the robes first.", fx = { align = { honor = 1 } } },
        { text = "Mages ought to fight their own battles, Tabetha.", next = "BACK", reply = "Some of us do, and some of us come back singed. I'd rather my students came back whole, if it's all the same to you.", fx = { align = { honor = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "The crocolisks in the shallows first, since they lie still as logs until you're standing on them, and then the black whelps from the Wyrmbog. The whelps are worse, being clever and fiery, and they've started roosting closer to my hut than I'd like." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "The crocolisks in the shallows first, since they lie still as logs until you're standing on them, and then the black whelps from the Wyrmbog. The whelps are worse, being clever and fiery, and they've started roosting closer to my hut than I'd like. And keep {pet} out of my herb beds, because I've fought this mud for every leaf." },
      },
      choices = {
        { text = "I'll drive those whelps back toward the Wyrmbog for you.", next = "BACK", reply = "Would you? That would be a kindness, and a brave one, because they burn hotter than they look. Come back and tell me how many you turned.", fx = { align = { honor = 1 } } },
        { text = "Your hut's your problem, Tabetha. I hunt what pays.", next = "BACK", reply = "Fair enough, and the whelps don't pay, I'm afraid. I'll keep my wards up and hope they get bored of me.", fx = { align = { honor = -1 } } },
        { text = "Back to other matters, then.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = {
        { id = "xhcast_default", text = "It sharpens you, if you're careful, and it eats you alive if you're not. I've lived here long enough to learn where the mana pools and where it festers, and the black dragons in the south don't help matters one bit." },
      },
      choices = {
        { text = "Power without care is a poison. I'll be careful.", next = "BACK", reply = "Good, then you'll last out here, which most don't. I found the last careless one face-down in the pool behind my hut.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Then I'll drink deep. Power is for using.", next = "BACK", reply = "Then drink, and I'll be here to bury what's left. The pools out here aren't kind to the greedy.", fx = { align = { order = -1 } } },
        { text = "Let's leave that there.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "I think the spirits were here long before the mana pooled, and they put up with it the way neighbors put up with a noisy house. The ogres and the dragons disturb them far more than I ever could." } },
      choices = {
        { text = "Then be a quiet neighbor, Tabetha. The spirits deserve that.", next = "BACK", reply = "I try, and I like to think they've noticed. It's the ogres they ought to be complaining about.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "The spirits can adapt. Your research matters more.", next = "BACK", reply = "Spoken like a Kirin Tor apprentice, and I'll take it as a compliment. Still, I'll keep my voice down, just in case.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Tabetha?", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "The ley energy pools here whether I touch it or not, and I only ever take a cupful. Still, I know your Circle frowns on my sort tapping wild places, and I've never quite decided whether they're wrong." } },
      choices = {
        { text = "Take only what you need, and the marsh will forgive you.", next = "BACK", reply = "That's my rule too, and I'm glad to hear it from a druid. A cupful, and no more, and the marsh and I get along.", fx = { align = { light = 1 } } },
        { text = "Mana is there to be used. Take all you like.", next = "BACK", reply = "That's how the pools fester, as I said. I'll keep my cupful and leave the rest for wiser heads.", fx = { align = { light = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Little ones, mostly, the sort that tickle the back of my neck when something bigger than a frog comes near the door. They've warned me about raptors, ogres and one very lost Theramore patrol, and today about you." } },
      choices = {
        { text = "Good wards. A woman alone out here should have them.", next = "BACK", reply = "They're the best company I've got out here, and they never tell tales. Thank you for noticing.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Next time I'll find a way past them, just to prove it.", next = "BACK", reply = "You're welcome to try, and they're welcome to tell me about it. I'll have the kettle on when you fail.", fx = { align = { light = -1 } } },
        { text = "I'll leave your wards be. Something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "It sours it, the way salt sours a well, and the pools out here take years to clear. I've no quarrel with you personally, but the marsh is my home, and I'll be choosy about who casts what on my doorstep." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "It sours it, the way salt sours a well, and you can see the water going cloudy where your demon is standing. I've no quarrel with you personally, but the marsh is my home, so I'd be grateful if it stood on the dry ground, and I'll be choosy about who casts what on my doorstep." },
      },
      choices = {
        { text = "Your home, your rules. I'll do my work elsewhere.", next = "BACK", reply = "Thank you, that's more courtesy than I expected. Come for tea, if you like, and leave the little one behind.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Mana is mana. It'll forgive a little fel.", next = "BACK", reply = "It won't, and I've seen the pools to prove it. Cast elsewhere, warlock, and we'll stay friends.", fx = { align = { order = -1 } } },
        { text = "Menara Voidrender in Ratchet says you're the better theorist.", next = "tmenara" },
        { text = "Fel and arcane aren't so far apart, surely.", next = "xlock2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    xlock2 = {
      lines = { { id = "xlock2_default", text = "Further than you'd think, and closer than I'd like. The arcane is a river you draw from, and the fel is a river someone else has poisoned upstream, and the trouble is that both taste of power when you're thirsty." } },
      choices = {
        { text = "Someone has to drink from the poisoned one.", next = "xlock3" },
        { text = "Back to other matters, then.", next = "BACK" },
      },
    },
    xlock3 = {
      big = true,
      lines = { { id = "xlock3_default", text = "Menara used to say so, dear, and so did Dalaran's warlocks before the Kirin Tor threw them out, and so did the dreadful old orcs at the Dark Portal. I don't doubt someone has to, I only wonder why it's always the cleverest ones who volunteer." } },
      choices = {
        { text = "Then let it be someone who knows what's at stake.", next = "BACK", reply = "Perhaps, and perhaps they only like being the one who knows. I'll grant you the benefit of the doubt, since you've been polite about my frog.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "You're right. It's a road I should walk carefully.", next = "BACK", reply = "Carefully, and with someone who'll tell you when you've gone too far. Every warlock I ever liked had one of those, and the rest didn't last.", fx = { align = { light = 1 } } },
        { text = "Let's not argue over tea.", next = "BACK" },
      },
    },
    tmenara = {
      lines = { { id = "tmenara_default", text = "Does she now? She's never once said it to my face, the wretch. We studied together long ago, she and I, until she went down into the shadow and I went off in a huff, and we've been writing each other very polite letters ever since." } },
      choices = {
        { text = "You sound fond of her, still.", next = "tmenara2" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    tmenara2 = {
      narr = "She sets the teapot down a little too hard, and the frog in the kettle blinks.",
      lines = { { id = "tmenara2_default", text = "I'm fond of her and I'm frightened for her, which in my experience is what friendship with a warlock comes to in the end. Tell her I'm well, and tell her the gold thread on those robes of hers is still vulgar." } },
      choices = { { text = "I'll pass both messages along.", next = "BACK", fx = { affinity = 1 } } },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Not as much as living in Theramore did, with everyone wanting a spell for this and a ward for that. The marsh is lonely, true, but the loneliness is quiet, and out here I can finally hear myself think." } },
      choices = {
        { text = "Theramore needs mages like you, Tabetha, not hermits.", next = "BACK", reply = "Maybe it does, and the Lady would agree with you. But I serve it better from here, I think.", fx = { align = { order = 1 } } },
        { text = "Good for you. The wild suits a free mind.", next = "BACK", reply = "It does, and I'm glad someone understands. Come back if you ever need a quiet place to think.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I have another question for you, Tabetha.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Ask anyone in Theramore and they'll tell you that a mage who won't live behind the walls must be either mad or dangerous. Lady Jaina trusts me well enough to send her students out here, which ought to settle it, though it never quite does." } },
      choices = {
        { text = "Jaina's trust is good enough for me.", next = "BACK", reply = "I'm glad to hear it, and so would she be. It's nice to be trusted by someone, for a change.", fx = { align = { order = 1 } } },
        { text = "A mage alone with this much power should be watched.", next = "BACK", reply = "Watch me, then, and you'll see a great deal of tea and very little power. I'm not the danger in this marsh.", fx = { align = { order = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_tb_journey", tags = { "news" }, when = { questActive = TODO_QUEST("Journey to the Marsh") },
          text = "So one of the trainers has sent you to me for a wand, have they? Sit down, catch your breath and pick the leeches off, and then we'll talk about what you'll be fetching for me." },
        { id = "h_tb_items", tags = { "news" }, when = { questActive = TODO_QUEST("Items of Power") },
          text = "Have you the jade and the bramble yet? Follow my list to the letter, dear, because a wand made from the wrong bramble goes off in your hand the first time you sneeze." },
        { id = "h_tb_tirth", tags = { "news" }, when = { any = { { questActive = TODO_QUEST("Hidden Secrets") }, { questActive = TODO_QUEST("Rituals of Power") }, { questDone = TODO_QUEST("Hidden Secrets") } } },
          text = "Have you found Tirth yet, or has he lost my book at the races again? He was the finest scholar of ritual I ever knew, and now he bets on gnomish racing machines, which I suppose is a ritual of sorts." },
        { id = "h_tb_wand", when = { questDone = TODO_QUEST("Mage's Wand") },
          text = "How's the wand behaving? Don't tell me it's behaving perfectly, because mine never do, and I'd worry about yours if it did." },
        { id = "h_tb_task", tags = { "news" }, when = { any = { { questActive = TODO_QUEST("Tabetha's Task") }, { questActive = TODO_QUEST("Tiara of the Deep") } } },
          text = "Velratha still has my tiara down in Zul'Farrak, I take it? Bring friends, dear, a great many friends, because sand trolls don't share, and that one least of all." },
        { id = "h_tb_young", when = { class = "MAGE", maxLevel = 25 },
          text = "You're a little early for one of my wands, dear, but you're welcome to tea, and you may tell your trainer I said you'd do, eventually." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "A warrior, out here? You'll want to keep that sword away from my wards, because they take a dim view of anything that clanks." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "A hunter! The marsh is full of things worth tracking, and most of them would like to track you back, so I'm glad to see you've come prepared." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest, all the way out here? I'll warn you now that I'm not in want of saving, but if you're after a cup of tea and an honest opinion about the marsh, you've come to the right hut." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman. You'll feel the mana in this marsh as a hum in the ground, I suspect, and I'd love to know whether it hums the same for you as it does for me." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest! I don't get many visitors who pray, so I'm terribly curious about who's answering, and whether they mind all the mana sloshing about out here." },
        { id = "h_default", key = true, text = "I'm Tabetha, and yes, I live out here by choice. The marsh is full of mana and short on meddlers, which is exactly how a mage likes her neighborhood." },
        { id = "h_c0", when = { class = "MAGE" }, text = "Another student of the arcane! Then you'll feel it too, the way the ley energy pools in this swamp like rainwater." },
        { id = "h_druidcl", when = { class = "DRUID" },
          text = "A druid! Before you say it, dear: yes, I draw on the swamp's mana, and no, I don't believe it minds." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "You crept up on my hut very nicely, I'll give you that, but my wards noticed you three bushes back, so you may as well come and sit down." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "There's a chill on you the ley pool won't like. Please don't spill anything fel near my house, because I've only just finished cleaning it." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin! You'll be wanting to know whether a woman living alone in the swamp with all this mana is up to anything wicked, and the answer, dear, is no." },
      },
      again = { { id = "h_again", text = "Visitors are so rare out here that I'm glad of every question, dear." }, { id = "h_again2", text = "I've all the time in the world, dear, and nobody to spend it on." } },
      choices = {
        { text = "Does all your magic out here disturb the marsh's spirits?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "What does all the mana in this swamp do to a spellcaster?", next = "xhcast", when = { class = "PRIEST", race = { "Orc", "Troll", "Scourge" } } },
        { text = "Does the marsh really not mind a mage drawing on it?", next = "druid_q", when = { class = "DRUID" } },
        { text = "Most mages would rather live inside Theramore's walls.", next = "b1_1" },
        { text = "Do you know Lady Jaina?", next = "b2_1" },
        { text = "This swamp looks dangerous for a traveller.", next = "b3_1" },
        { text = "Could you teach me something about the ley lines?", next = "x_1", when = { class = "MAGE" } },
        { text = "Shouldn't you be helping Theramore?", next = "s_1" },
        { text = "What wards do you keep around your hut, Tabetha?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "I'd guess my sort of magic would spoil the mana here, Tabetha.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Doesn't living alone in this swamp weigh on you, Tabetha?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "A mage in this swamp hardly needs a warrior, I'd think.", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "What should a hunter watch for in the southern marsh?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Why do people think you're up to something, Tabetha?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Why must I gather a wand's makings myself?", next = "tb_wand", when = { class = "MAGE", minLevel = 26 } },
        { text = "Who is Magus Tirth, and how did he lose your book?", next = "tb_tirth", when = { any = { { questActive = TODO_QUEST("Hidden Secrets") }, { questActive = TODO_QUEST("Rituals of Power") }, { questDone = TODO_QUEST("Hidden Secrets") } } } },
        { text = "The Scarlet Crusade has the book in their library.", next = "tb_scarlet", when = { questActive = TODO_QUEST("Rituals of Power") } },
        { text = "What did you put into my wand, Tabetha?", next = "tb_done", when = { questDone = TODO_QUEST("Mage's Wand") } },
        { text = "What's your quarrel with that troll in Zul'Farrak?", next = "tb_tiara", when = { class = "MAGE", minLevel = 40 } },
        { text = "Could a gnome build a wand with gears in it?", next = "tb_gnome", when = { race = "Gnome", class = "MAGE" } },
        { text = "Does this marsh's mana feel like the old Well, Tabetha?", next = "tb_nelf", when = { race = "NightElf", class = "MAGE" } },
        { text = "You studied in Dalaran. Should I go there?", next = "tb_dal", when = { race = "Human", class = "MAGE" } },
        { text = "Could you make a wand for someone who isn't a mage?", next = "tb_nonmage", when = { ["not"] = { class = "MAGE" } } },
        { text = "Farewell.", next = "END" },
      },
    },
    b1_1 = {
      lines = { { id = "b1_1_l", text = "Theramore is a fine city, but it's full of people with opinions about how a mage should work. Out here I have quiet, the mana pools and the occasional crocolisk at the door." } },
      choices = { { text = "What dangers do you ward against?", next = "b1_2" }, { text = "Let's talk about something else.", next = "BACK" } },
    },
    b1_2 = {
      lines = { { id = "b1_2_l", text = "The marsh has its dangers, of course, from the black dragonflight's whelps to the Grimtotem in the south. I've learned which ones to ward against and which ones to simply avoid." } },
      choices = { { text = "Do you help the travellers who come by?", next = "b1_3" }, { text = "Back to other matters, then.", next = "BACK" } },
    },
    b1_3 = {
      lines = { { id = "b1_3_l", text = "When someone like you comes by needing help with a spell, I'm glad to give it, because a hermit isn't the same thing as a hater of company." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    b2_1 = {
      lines = { { id = "b2_1_l", text = "Everyone in Dustwallow knows of Lady Proudmoore, and I respect her greatly. Still, I'm happier admiring her from a distance than sitting in her councils." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    b3_1 = {
      lines = { { id = "b3_1_l", text = "The dragonkin to the south are no joke, and Onyxia's lair lies that way, so keep your head down near the Wyrmbog. The swamp itself is patient, too, and it'll swallow the careless." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    x_1 = {
      lines = { { id = "x_1_l", text = "Only the basics, I'm afraid, since the rest takes years of patience. Feel for the current under your feet, and never draw from it faster than it flows." } },
      choices = { { text = "Never faster than it flows. What else?", next = "BACK" } },
    },
    s_1 = {
      lines = { { id = "s_1_l", text = "Some say a mage should serve the city that shelters her, but I've found I serve better from out here, where no one tells me how." } },
      choices = { { text = "Every hand matters. Theramore needs its mages.", next = "BACK", reply = "It does, and I'll answer when she calls, I promise. I just answer from a little further off than most.", fx = { affinity = 1, align = { order = 1 } } }, { text = "You owe nobody your solitude. Stay out here.", next = "BACK", fx = { affinity = -1, align = { order = -1 } } }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },
  topics = {
    dalaran = { { id = "tp_dalaran", text = "I studied in Dalaran when it had towers instead of rubble, and a great many arguments, and some of them were mine. They're rebuilding now, I hear, though they keep the gates shut, which is very like them." } },
    kirin_tor = { { id = "tp_kirin_tor", text = "The Kirin Tor are clever people who believe a good committee can solve anything, and I have never seen a committee kill a raptor. I prefer my hut, my frogs and my own counsel." } },
    theramore = { { id = "tp_theramore", text = "Theramore is a fine city with fine towers and somebody knocking at the door of each one. I visit for tea and come home for quiet." } },
    onyxia = { { id = "tp_onyxia", text = "The black dragon's whelps fly over the southern marsh, and I've learned to keep my lantern low at night. She sleeps in a cave down in Wyrmbog, and I pray she keeps sleeping." } },
    jaina = { { id = "tp_jaina", text = "Jaina was a bright girl in Dalaran, terribly earnest, always the last one out of the library. She's carrying more than any of us expected, and she carries it rather well." } },
    scourge = {
      { id = "tp_scourge", when = { race = "Scourge" }, text = "I knew a few people who went north with the plague and came back like you, dear, and I'd rather not talk about it, if it's all the same. Have some tea instead." },
      { id = "tp_scourge2", text = "The plague came out of Lordaeron and swallowed half the people I studied with. That's most of the reason I live in a swamp, where the worst thing that wanders in is a raptor." },
    },
    _none = { { id = "tp_none", text = "I can't say I know, dear, and I've read a great many books." } },
  },
}

P:NPC {
  key = "jarl", id = TODO_NPC("\"Swamp Eye\" Jarl"), name = "\"Swamp Eye\" Jarl",
  bible = "bibles/dustwallow.md", role = "questgiver", tier = "quest",
  impression = {
    first = "He has a lot to say about who sneaks through the marsh.",
    third = "{name} met \"Swamp Eye\" Jarl at his house in the Dustwallow marsh.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you again, and I'm glad of it! Come in, come in, and I'll tell you who's been sneakin' through my swamp lately." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. I've got my eye on you, same as I've got it on everybody who comes pokin' round my swamp." },
    { id = "g_main", text = "Hold there! Who're you and what d'you want in my swamp?" },
    { id = "g_back", when = { metBefore = true }, text = "Oh, it's you. Fine, come on in, I suppose." },
  },
  notice = {
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "Hold it, hold it, your shadow just moved before you did. I've watched folk sneak through this swamp for years and I know every trick, but I've never seen that one, and I don't care for it." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "They might, or they might just stare long enough for you to leave. Nobody in Theramore listens to old Jarl, and nobody there would listen to you either, so we've got that in common, you and me." } },
      choices = {
        { text = "I'll keep the peace and stay clear of Theramore.", next = "BACK", reply = "That's the sensible thing, and I'll not tell anyone you were here. Nobody listens to old Jarl anyway.", fx = { align = { order = 1 } } },
        { text = "Let them try. I'll answer any blade.", next = "BACK", reply = "You'll be answering a great many of them, I'd wager. Sit on my porch a while, and let them forget you.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "In the marsh, the one who's heard first gets eaten first, and you clank like a tinker's cart. Theramore's soldiers come out here in full plate and wonder why the raptors find them, and I just sit on my porch and watch." } },
      choices = {
        { text = "Theramore's soldiers keep this road safe. Show them some respect.", next = "BACK", reply = "Respect them, aye, and I do, when they're not clanking past my door at midnight. Still, they keep the road, I'll grant you.", fx = { align = { order = 1 } } },
        { text = "Then I'll leave the plate behind and fight the marsh's way.", next = "BACK", reply = "Now you're thinking like a marsh man. Leave the plate, and the raptors'll leave you, mostly.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "I've tracked more than I let on, and a fair bit of it walks on two legs and keeps well off the road, which is never a good sign. The raptors I can live with, because at least they don't lie about being hungry." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "I've tracked more than I let on, and a fair bit of it walks on two legs and keeps well off the road, which is never a good sign. The raptors I can live with, because at least they don't lie about being hungry. That {pet} of yours has a good nose, I'll grant it." },
      },
      choices = {
        { text = "Whatever lurks out here, Theramore should hear about it.", next = "BACK", reply = "It should, but they'll not listen to old Jarl. Tell them yourself, and maybe they'll hear it.", fx = { align = { order = 1 } } },
        { text = "What a man does off the road is his own business.", next = "BACK", reply = "It is, until he's carrying something he shouldn't. Mind your own business, then, but keep your eyes open.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Ghost lights, I reckon, or something wearing them, out past the burned inn on the road where nobody goes anymore. The Theramore lot say it's swamp gas, but swamp gas doesn't hum, and that's what I heard." } },
      choices = {
        { text = "I believe you, Jarl. I'll go and look.", next = "BACK", reply = "Finally, someone who listens. Go careful, and take a torch, because whatever it is doesn't like light.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Probably swamp gas. You've been out here too long.", next = "BACK", reply = "Maybe so, and maybe they're right. But swamp gas doesn't hum, and I know what I heard.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "There are lights over the water at night and voices where nobody's standing, and the Theramore lot call me mad for mentioning it. I've lived here longer than they have, so I'll trust my own eyes over their sneers any day." } },
      choices = {
        { text = "Trust your eyes, Jarl. The marsh shows you true.", next = "BACK", reply = "It does, if you watch it long enough. Thank you for not laughing at me.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Lights and voices? The marsh water's gone to your head.", next = "BACK", reply = "The Theramore lot say the same, and they've been here half as long. Suit yourself, but watch the water at night.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "Things that shouldn't, that's what. The crocolisks have gone quiet as if they're hiding from something bigger, and there's soldiers on the road at night who don't carry torches." } },
      choices = {
        { text = "Tell Theramore's guard what you've seen.", next = "BACK", reply = "I've tried, and they laughed at me. Maybe they'll listen to you, if you tell them.", fx = { align = { order = 1 } } },
        { text = "Keep your own counsel. Theramore hasn't earned it.", next = "BACK", reply = "That's my thinking exactly, and I've kept it for years. Sit a while, and I'll tell you what I've seen.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "A young one out of Theramore, chasing something across the bog that he swore was a will-o'-the-wisp. It was a lantern on a pole I'd put out myself, and he roasted half my patch before he noticed, so now I don't trust any of you near my garden." } },
      choices = {
        { text = "That's a fool's mistake. I'd make it right with you.", next = "BACK", reply = "That's decent of you, and I'll not forget it. Just keep your fire away from my turnips.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A few turnips is the price of living near Theramore.", next = "BACK", reply = "Then the price is too high, and I'm the one paying it. Mind your spells around my garden, please.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you, Jarl.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Now and then, heading for the deep swamp with books under their arms and no sense in their heads. The black dragons over by Onyxia's lair don't care much for company, and I've seen more than one go in that never came back out." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Now and then, heading for the deep swamp with books under their arms and no sense in their heads, and most of them had a creature like yours trotting behind. The black dragons don't care much for company, demon or otherwise, and I've seen more than one go in that never came back out." },
      },
      choices = {
        { text = "Then they went looking for power they couldn't handle. Fools.", next = "BACK", reply = "They did, and the dragons don't forgive greed. I've stopped warning them.", fx = { align = { order = 1 } } },
        { text = "They knew the risk. Power is worth the risk.", next = "BACK", reply = "It is, and they paid for it. I just wish they'd not walk past my porch on the way.", fx = { align = { order = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Deserters from Theramore, mostly, slinking off along the road with their heads down and their tabards stuffed in a sack. Now and then I see a light out in the reeds that I can't explain, and I've learned not to go looking for it." } },
      choices = {
        { text = "Deserters should be reported to Theramore. That's the law.", next = "BACK", reply = "Maybe so, but I'm not the one who'll do it. Report them yourself, if you must.", fx = { align = { order = 1 } } },
        { text = "Leave them be. A man has the right to walk away.", next = "BACK", reply = "That's my thinking, and I've never once reported one. The marsh will judge them, if anyone does.", fx = { align = { order = -1 } } },
        { text = "Let me take this another way, Jarl.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Ha! Those paladins are too busy guarding the Lady's walls, and nobody guards old Jarl. Swamp Eye sees what comes up from the south at night, and if they ever cared to ask him, he'd tell them, but they never do." } },
      choices = {
        { text = "Then I'll ask, and I'll pass it on to Theramore.", next = "BACK", reply = "Would you? Swamp Eye would be glad of it, and so would I. Come sit, and I'll tell you what we've seen.", fx = { align = { order = 1 } } },
        { text = "You're right to keep it to yourself. Theramore ignores you.", next = "BACK", reply = "I'm glad someone understands. Swamp Eye and I will keep our own counsel, then.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Not much, no, thanks to patience, a good window and not sleeping much. Swamp Eye watches the reeds move, and he knows a crocolisk from a soldier from a sneak like you, because each one moves the reeds a different way." } },
      choices = {
        { text = "I'll leave your house alone, Jarl. You've earned that.", next = "BACK", reply = "Thank you, that's kind of you. Swamp Eye will be glad to hear it, too.", fx = { align = { order = 1 } } },
        { text = "Then I'll just have to move the reeds more cleverly.", next = "BACK", reply = "Then Swamp Eye will see you coming, as he always does. Good luck to you, sneak.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "You've a big sword and heavy boots, and Swamp Eye heard you coming a mile off, along with every crocolisk between here and the road." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "A hunter! Now you're someone who knows what it is to watch, so we'll get along fine, provided you don't watch my house." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest of the Light, out in my bit of swamp! I've watched folk come and go past my house for years, and I'll tell you true, not many of 'em were headed anywhere holy." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman. You see the marsh with different eyes, I suppose, but mine see plenty, and I don't need spirits to tell me who's sneaking about." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest, eh? Then maybe you'll believe me about the lights over the water, because the Theramore lot certainly don't, and they ought to." },
        { id = "h_default", key = true, text = "Name's Jarl, and they call me Swamp Eye because I see everything that moves out here. Nobody sneaks past my house without me knowing it, no matter what that Theramore lot thinks." },
        { id = "h_c0", when = { class = "ROGUE" }, text = "You're the sneaky sort, aren't you? Well, Swamp Eye sees you all the same, so don't get any ideas about my larder." },
        { id = "h_druidcl", when = { class = "DRUID" },
          text = "A druid, creeping about in animal skins! Don't think Swamp Eye can't tell a real crocolisk from a pretend one, because he can." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "A mage, eh? Don't go waving your hands about near my house, because the last one who did lit my turnips on fire and never paid for them." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "Out here in my marsh, with brimstone on your boots? Swamp Eye doesn't miss things, and he certainly won't miss that little imp skulking about behind you." },
        { id = "h_apaladin", when = { class = "PALADIN", faction = "Alliance" }, text = "A paladin, clanking up to my door! Swamp Eye's seen your sort in Theramore, all polished and proper, and he's yet to see one come out here and sit in the mud." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A paladin, clanking up to my door, and a dead one at that! Swamp Eye's seen paladins in Theramore, and they'd run you through before they asked your name." },
      },
      again = { { id = "h_again", text = "I'm watching the reeds, so talk while I do." }, { id = "h_again2", text = "Anything more? Make it quick." } },
      choices = {
        { text = "Do the spirits of this marsh ever trouble you, Jarl?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "I've seen strange lights over the water out here.", next = "xhcast", when = { class = "PRIEST", race = { "Orc", "Troll", "Scourge" } } },
        { text = "What moves out in the swamp lately, Jarl?", next = "druid_q", when = { class = "DRUID" } },
        { text = "What have you seen in the swamp?", next = "b1_1" },
        { text = "Why live out here?", next = "b2_1" },
        { text = "Do you trust Theramore?", next = "b3_1" },
        { text = "Theramore's people aren't all bad.", next = "x_1", when = { race = "Human" } },
        { text = "Why not move into Theramore?", next = "s_1" },
        { text = "Somebody's been setting fire to your turnips, Jarl.", next = "xmage", when = { class = "MAGE" } },
        { text = "Have you seen others like me pass through the marsh, Jarl?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "What have you seen pass by your house, Jarl?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Heavy boots seem no great problem in the marsh, Jarl.", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "What have you tracked out in the marsh, Jarl?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Why don't Theramore's paladins come out to the marsh, Jarl?", next = "xapala", when = { class = "PALADIN", faction = "Alliance" } },
        { text = "Not much gets past you out here, Jarl.", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Would Theramore's paladins really strike me down, Jarl?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Farewell.", next = "END" },
      },
    },
    b1_1 = {
      lines = { { id = "b1_1_l", text = "Strangers, mostly, and too many of them lately. Deserters, smugglers and folk wearing black shields who think nobody's looking." } },
      choices = { { text = "Black shields?", next = "b1_2" }, { text = "Let me ask you about something else.", next = "BACK" } },
    },
    b1_2 = {
      lines = { { id = "b1_2_l", text = "Theramore asked me about the Shady Rest Inn, as if I'd have anything to do with that place. I keep to myself and I tell the truth, and the folk who ran that inn did neither." } },
      choices = { { text = "Who should I trust?", next = "b1_3" }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    b1_3 = {
      lines = { { id = "b1_3_l", text = "If you want to know what's really going on out here, follow the tracks and don't trust any travelers you meet on the road." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    b2_1 = {
      lines = { { id = "b2_1_l", text = "Quiet, that's why. Nobody bothered me out here, used to be. Now I get soldiers, adventurers and every curious soul in Kalimdor knocking on my door." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    b3_1 = {
      lines = { { id = "b3_1_l", text = "Trust's a big word, friend. Lady Proudmoore's fair enough, but some of her soldiers would rather blame a swamp hermit than look at their own ranks." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    x_1 = {
      lines = { { id = "x_1_l", text = "Didn't say they were, friend. I said some of them are too quick to point fingers at an old man in a swamp." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    s_1 = {
      lines = { { id = "s_1_l", text = "I've been asked to move into town more than once, and every time I say no. A man's home is his home, even if it's in a bog." } },
      choices = { { text = "Your home, your choice. Stay put.", next = "BACK", reply = "That I will, and I'll die here, too, I expect. Thank you for not trying to talk me out of it.", fx = { affinity = 1, align = { order = 1 } } }, { text = "You'd be safer in the city. Swallow your pride.", next = "BACK", fx = { affinity = -1, align = { order = -1 } } }, { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },
  topics = {
    theramore = { { id = "tp_theramore", text = "Theramore's full of soldiers who think a swamp is a lawn that needs mowing. They don't come out this far, and I like it that way." } },
    onyxia = { { id = "tp_onyxia", text = "There's a dragon down south, a big black one, and folk who go looking for her come back as charcoal, if they come back. I mind my own business and she minds hers." } },
    jaina = { { id = "tp_jaina", text = "The Lady Proudmoore's a fine lady, I'm told, and I'm told it by people who want me off my land. I've never met her, and I don't expect to." } },
    booty_bay = { { id = "tp_booty_bay", text = "I sailed into Booty Bay once as a young man and sailed out a good deal lighter in the purse. Pirates and goblins, and I couldn't tell you which robbed me first." } },
    _none = { { id = "tp_none", text = "Never seen it, never heard of it, and I see everything." } },
  },
}

P:NPC {
  key = "ogron", id = TODO_NPC("Ogron"), name = "Ogron",
  bible = "bibles/dustwallow.md", role = "questgiver", tier = "quest",
  impression = {
    first = "He has left his clan's ways behind and offers Theramore his help.",
    third = "{name} met Ogron, a peaceful ogre in the Dustwallow marsh.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back! Ogron so happy, so very happy, and Ogron not even scared you will hit him." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. You come back. Ogron not sure you like Ogron, so Ogron will stand over here, and you talk." },
    { id = "g_main", text = "Ogron say hello, and you not run away, so that good, very good!" },
    { id = "g_back", when = { metBefore = true }, text = "You come back, and that make Ogron happy, very happy!" },
  },
  notice = {
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 5 } },
      text = "Ogron hears little humming in your bag, cold and sad, like the stories Grandfather told about Gul'dan's stones. Ogron hopes you let them go one day, because the stories said they cry a long time." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Ogron not troubled. Rocks never talk to Ogron, so Ogron happy if rocks talk to somebody. You ask rocks where Reethe hide, maybe." } },
      choices = {
        { text = "We'll find Reethe properly, Ogron, and bring him to Theramore.", next = "BACK", reply = "Ogron like that, because Theramore people will see Ogron help. Ogron go with you, and Ogron carry heavy things.", fx = { align = { order = 1 } } },
        { text = "Forget Theramore's rules. We'll deal with Reethe our own way.", next = "BACK", reply = "Ogron not want that, because then Theramore people say ogre smash again. Please, we do it the Theramore way.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Ogron little scared, but Ogron know what it like when people scared of you. Everybody look at Ogron and see ogre who smash, and maybe everybody look at you and see dead who bite, so Ogron try not to look that way." } },
      choices = {
        { text = "Thank you, Ogron. We're both more than we look.", next = "BACK", reply = "Yes, yes, that is it exactly! Ogron glad you understand, friend.", fx = { align = { light = 1 } } },
        { text = "Let them be scared. Fear is useful.", next = "BACK", reply = "Maybe for you, but Ogron tired of scared. Ogron would rather people smile at Ogron.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Ogres fight like hungry, mostly, and then they fight like tired, and then they run away. Ogron watch human soldiers in Theramore with their shields all in a line, and Ogron think that very clever, because nobody in a line has to fight alone." } },
      choices = {
        { text = "The line is everything. Nobody fights alone in it.", next = "BACK", reply = "That is it, yes! Ogron want to stand in line someday, if they let Ogron.", fx = { align = { order = 1 } } },
        { text = "A line is slow. Strike hard and strike first.", next = "BACK", reply = "Ogres say that too, and ogres always end up tired and running. Ogron like the line better.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Ogron hunt turtle, because turtle slow and Ogron also slow, and Ogron leave raptors and dragons for clever hunters like you. Ogron hope you hunt Reethe with Ogron, because Ogron not lie about what Ogron saw." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Ogron hunt turtle, because turtle slow and Ogron also slow, and Ogron leave raptors and dragons for clever hunters like you. Ogron hope you hunt Reethe with Ogron, because Ogron not lie about what Ogron saw. Ogron like {pet}!" },
      },
      choices = {
        { text = "You've earned my trust, Ogron. Fish and all.", next = "BACK", reply = "Ogron happy to hear it! Ogron share turtle with you, if you hungry.", fx = { align = { honor = 1 } } },
        { text = "I'll trust you when Reethe's caught, and not before.", next = "BACK", reply = "That is fair, and Ogron understand. Ogron will help catch Reethe, and then you trust Ogron.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Ogre magi very clever, and they whisper in the big ogre's ear until the big ogre does what they want. Ogron not like that, because Ogron think if you want something, you ask for it with your own mouth." } },
      choices = {
        { text = "Magic should help people, Ogron, not rule them.", next = "BACK", reply = "Ogron think so too. Magic should help, like a good friend.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Someone has to guide the strong ones. Better a clever guide.", next = "BACK", reply = "Ogron not like that, because clever guide always end up boss. Ogron rather ask with own mouth.", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else, Ogron.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Long ago, an orc named Gul'dan gave ogres the fel magic and made them clever and cruel. Ogron's grandfather tell stories of it, and they are bad stories, so Ogron hope your stories end better." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Long ago, an orc named Gul'dan gave ogres the fel magic and made them clever and cruel. Ogron's grandfather tell bad stories of it, and Ogron think your demon is in some of them, because it look at Ogron like it remember, so Ogron hope your stories end better." },
      },
      choices = {
        { text = "My magic serves the Alliance. It won't hurt you, Ogron.", next = "BACK", reply = "Ogron glad, and Ogron believe you. Ogron hope your story is a good one.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Power is power, Ogron. Gul'dan just used it well.", next = "BACK", reply = "Gul'dan use it, yes, and look what happen to ogres. Ogron not think that is well.", fx = { align = { light = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Clan only smash and eat, and Ogron get tired of smash and eat. Ogron want to be more, maybe even help people, so Ogron leave, and now Theramore people look at Ogron funny, but some of them say thank you." } },
      choices = {
        { text = "Choosing kindness takes courage. The Light honors that, Ogron.", next = "BACK", reply = "Ogron not know the Light, but Ogron glad it honors Ogron. Thank you, friend.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Ogres don't change. I'll believe it when I see it.", next = "BACK", reply = "You watch, and Ogron show you. Ogron patient, like turtle.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Some do, some not, because they remember ogres who smash farms and eat sheep. Ogron not blame them, but Ogron hope maybe if Ogron help find who burn the inn, they see Ogron different." } },
      choices = {
        { text = "You've kept your word. I'll speak for you to the guard.", next = "BACK", reply = "Ogron very grateful, friend. Maybe guard smile at Ogron now.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Tell them what they want to hear, and they'll leave you be.", next = "BACK", reply = "Ogron not want to lie, because lying is what clan did. Ogron tell truth, and hope they listen.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Ogron miss some things, like big fire and loud songs. But other ogres smash for nothing, and Ogron think smash should be for something, so Ogron stay here and help." } },
      choices = {
        { text = "You chose well, Ogron. Smashing needs a reason.", next = "BACK", reply = "Ogron think so too. Smash for something, and smash only when need to.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Ogres are ogres. You'll go back eventually.", next = "BACK", reply = "No, Ogron not go back, not ever. Ogron stay here and help, even if Ogron lonely.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Ogron hide in the reeds and watch, because nobody look for an ogre in the reeds, they think Ogron too big. Ogron see the men with Reethe, and Ogron see they not all wear Theramore colors, so Ogron think somebody lie." } },
      choices = {
        { text = "Then we'll find the liars, and bring them to Theramore.", next = "BACK", reply = "Yes, and Theramore see Ogron help. Ogron go with you, friend.", fx = { align = { order = 1 } } },
        { text = "We'll find them, and deal with them ourselves.", next = "BACK", reply = "Ogron not want that, because then Ogron is smashing ogre again. Bring them to Theramore, please.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" },
          text = "You strong one, Ogron see. Good, because Reethe have friends, and Ogron not want to fight them all by himself." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" },
          text = "You hunter! Ogron like hunters, because hunters watch quiet and not ask Ogron why ogre want to help." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "You priest of the little-people Light! Ogron not pray to it, but Ogron see it make hurt people better, so Ogron think it good magic, and Ogron glad you here." },
        { id = "h_apaladin", when = { class = "PALADIN", faction = "Alliance" }, text = "You shiny one! Ogron see shiny ones in Theramore with big hammers, and they look at Ogron like Ogron is next to get hammered, so you please not do that." },
        { id = "h_default", key = true, text = "Ogron is ogre, but Ogron not want to smash Alliance. Ogron want to help find who burn the inn, because Ogron see things too, and nobody ask Ogron." },
        { id = "h_c0", when = { questActive = TODO_QUEST("Questioning Reethe") }, text = "Ogron go with you to find Reethe, and you ask the questions, because Ogron not good with words. But Ogron good at keeping you safe." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "You make magic like Draz'Zilb, the ogre mage in Brackenwall! But Ogron think your magic is kinder, because you not use it to tell people what to do." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "Ogron know that smell, because it is the same as the old ogre magi. Ogron not afraid, but Ogron stand a little farther away, if that is all right with you." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "You druid! Ogron see you turn into bear, once, by the water, and Ogron think that very good trick." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "You quiet one! Ogron not hear you come, and Ogron have very big ears, so you must be very good at sneaking." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "You shiny one, but you dead one too! Ogron see dead ones and shiny ones, but never one who is both, so Ogron not know if he should be scared." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "You dwarf, but you talk to rocks like orc shaman. Ogron not know dwarves do that." },
      },
      again = { { id = "h_again", text = "You want ask Ogron more?" }, { id = "h_again2", text = "Ogron listening, friend." } },
      choices = {
        { text = "Do you miss living with the other ogres, Ogron?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "An ogre helping the Alliance is a rare sight.", next = "b1_1" },
        { text = "What did you see?", next = "b2_1" },
        { text = "You seem a long way from your clan.", next = "b3_1" },
        { text = "Ogres attacked my people for years.", next = "x_1", when = { race = { "Human", "Dwarf" } } },
        { text = "Can an ogre really change?", next = "s_1" },
        { text = "Do ogres use magic to rule each other, Ogron?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Why does my magic smell like the ogre magi, Ogron?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Why did you leave your clan's ways behind, Ogron?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Do the soldiers of Theramore treat you fairly, Ogron?", next = "xapala", when = { class = "PALADIN", faction = "Alliance" } },
        { text = "I'd guess ogres fight like warriors, Ogron.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "What do you hunt in the marsh, Ogron?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "How did you learn what happened at the inn, Ogron?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "You look a little scared of me, Ogron.", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Does it trouble you, Ogron, that a dwarf talks to rocks?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Farewell.", next = "END" },
      },
    },
    b1_1 = {
      lines = { { id = "b1_1_l", text = "Ogron's clan always fight, always smash, and Ogron tired of it. Ogron want to be friend instead, and humans give Ogron chance when nobody else would." } },
      choices = { { text = "Do the soldiers trust you?", next = "b1_2" }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    b1_2 = {
      lines = { { id = "b1_2_l", text = "Some soldiers still scared of Ogron, and they look at Ogron like Ogron going to eat them. Ogron not eat people, Ogron eat fish." } },
      choices = { { text = "I'm glad you're here.", next = "b1_3" }, { text = "Let me ask you about something else.", next = "BACK" } },
    },
    b1_3 = {
      lines = { { id = "b1_3_l", text = "So Ogron help, and maybe one day they not be scared anymore." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    b2_1 = {
      lines = { { id = "b2_1_l", text = "Ogron see men in black shields walking around the swamp, and Ogron see Reethe running away. Ogron think Reethe know something, but Ogron not sure what." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    b3_1 = {
      lines = { { id = "b3_1_l", text = "Far away, and Ogron not go back. They call Ogron weak, but Ogron think smashing all the time is the weak way." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    x_1 = {
      lines = { { id = "x_1_l", text = "Ogron know, and Ogron sorry. Ogron not do it, but Ogron sorry anyway, because somebody should be." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    s_1 = {
      lines = { { id = "s_1_l", text = "Many people say Ogron can never be anything but ogre. Ogron says they wrong, but Ogron still have to prove it." } },
      choices = { { text = "Anyone can change. I believe you.", next = "BACK", reply = "Thank you, friend. Ogron keep trying, and maybe someday everyone believe.", fx = { affinity = 1, align = { light = 1 } } }, { text = "An ogre is an ogre. Prove it first.", next = "BACK", fx = { affinity = -1, align = { light = -1 } } }, { text = "I had something else on my mind.", next = "BACK" } },
    },
  },
  topics = {
    onyxia = { { id = "tp_onyxia", text = "The big black dragon live in the south and eat ogres, and Ogron not want to be eaten, so Ogron stay north. That smart, Ogron think!" } },
    theramore = { { id = "tp_theramore", text = "The humans in the stone town not like ogres, but some of them let Ogron help, and that make Ogron happy. Ogron want to be good friend to humans." } },
    thrall = { { id = "tp_thrall", text = "Ogron hear the orc chief good chief, and he let Ogron's cousins live in Brackenwall. But Ogron not like Brackenwall, too much shouting." } },
    _none = { { id = "tp_none", text = "Ogron not know that, but Ogron know fish!" } },
  },
}

P:NPC {
  key = "hendel", id = TODO_NPC("Private Hendel"), name = "Private Hendel",
  bible = "bibles/dustwallow.md", role = "questgiver", tier = "quest",
  impression = {
    first = "His is a lonely watch at the edge of the marsh.",
    third = "{name} met Private Hendel at Sentry Point in Dustwallow Marsh.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back, friend. It's a lonely watch out here, and a friendly face makes it a good deal shorter." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Pass on through if you must, but I'll be watching you all the way down the road." },
    { id = "g_main", text = "Halt, traveler. State your business at Sentry Point." },
    { id = "g_back", when = { metBefore = true }, text = "You again. Fine, pass on through, but keep your nose clean." },
  },
  notice = {
    { id = "n_lock_steed", cat = "lock_steed", when = { class = "WARLOCK", aura = { 5784, 23161 } },
      text = "I watched a horse with burning hooves come down the north road, and I nearly sounded the alarm before I saw a rider on it. It's a lonely watch out here, but that's a thing I'll be writing in the report." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "The marsh can say what it likes. I've kept this post for the Lady a long time, and I don't need spirits looking over my shoulder." } },
      choices = {
        { text = "I'll take your word, Private, for now.", next = "BACK", reply = "That's all I ask, and more than most give me lately. I've served the Lady well, whatever the spirits say.", fx = { align = { honor = 1 } } },
        { text = "I'll watch you, Hendel, and wait for you to slip.", next = "BACK", reply = "Watch all you like, and you'll see a soldier doing his duty. I've nothing to hide from you or the marsh.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Every week the tracks come a little nearer, and last night something big went round the base of the tower twice and didn't leave. The lads say it's only the fog playing tricks, but fog doesn't leave claw marks on the door." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Every week the tracks come a little nearer, and last night something big went round the base of the tower twice and didn't leave. The lads say it's only the fog playing tricks, but fog doesn't leave claw marks on the door. Could {pet} have a sniff round the tower before you go?" },
      },
      choices = {
        { text = "Report it to Theramore. They need to know.", next = "BACK", reply = "I have, and they've told me to keep watching. I'll send another, for what good it does.", fx = { align = { order = 1 } } },
        { text = "Forget the reports. I'll hunt the thing down tonight.", next = "BACK", reply = "Then go careful, and bring a torch. I'd not want your death on my report either.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "Mostly it hides the road, and whoever's on it, which is the trouble. Since the inn burned, every shape in the fog looks like a Horde raider to my lads, and I'm the one who tells them it's only a heron." } },
      choices = {
        { text = "Shooting at shapes in fog is how wars start.", next = "BACK", reply = "It is, and I tell my lads that every night. A heron's no Horde raider, however big it looks in the fog.", fx = { align = { honor = 1 } } },
        { text = "Better a dead heron than a dead guard.", next = "BACK", reply = "Can't fault you, and my lads would cheer you for it. Still, a dead heron is a waste of an arrow.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Harder than it looks in daylight and easier than I'd like at night, because the fog off the marsh rolls right over the road. Whoever took the missing Stormwind diplomat on this road knew that too, and they knew it better than any traveler should." } },
      choices = {
        { text = "Then I'll report the gaps to Theramore, properly.", next = "BACK", reply = "Good. Address it to Captain Vimes, and he might even read it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A tower that can be slipped past is no tower. Fix it yourself.", next = "BACK", reply = "With three men and one brazier? I'd fix it if I could, believe me, but the Lady sends what she sends.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else, Private.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Have you seen the fog roll in at dusk? One tower, three men and miles of marsh, and things come out of that fog faster than we can light the brazier. A ward would warn us at least, though I'd settle for the Archmage remembering we exist." } },
      choices = {
        { text = "I'll remind Tervosh myself. You deserve better than this post.", next = "BACK", reply = "Would you? I'd be grateful, truly, and so would the lads. A ward would let us sleep.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A soldier who needs a ward isn't watching hard enough.", next = "BACK", reply = "Easy to say from the road, and harder from the tower at night. Stand a watch with us sometime, and see.", fx = { align = { light = -1 } } },
        { text = "I'll ask something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Raptors out of the fens, and deserters creeping north toward the Barrens, and Horde riders we're ordered to wave past. The lads up here haven't had a proper rest in weeks, and I'd be lying if I said all of them still believe Theramore remembers we're out here." } },
      choices = {
        { text = "Theramore remembers. I'll say a prayer for every soldier here.", next = "BACK", reply = "Thank you, that means more than you'd think. The lads need someone to remember them.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Faith won't hold this tower. Sharpen your swords, Private.", next = "BACK", reply = "We do, every night, and they're sharp enough. It's the men holding them who are tired.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "It's the Lady's peace, and I'll hold it because she asked, though every time an orc rides past Sentry Point my hand goes to my sword without asking me. Some days I think the peace is the hardest duty in Theramore." } },
      choices = {
        { text = "Orders are orders. Hold the peace, even when it chafes.", next = "BACK", reply = "They are, and I'll hold it, chafing or not. The Lady asked, and I'm a soldier.", fx = { align = { order = 1 } } },
        { text = "The peace is only paper. Trust your sword hand.", next = "BACK", reply = "Maybe it is, but it's the Lady's paper, and I'll hold it. My sword hand will just have to wait.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Raptors, mostly, and Horde scouts who say they're only passing through, and a deal fewer travellers than ought to come down this road. I keep my orders and I watch the north, and I don't ask what happens in Theramore after I've sent a report." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Raptors, mostly, and Horde scouts, and fewer travellers than ought to come down this road, and you've brought something I'll have to put in my report. I keep my orders and I watch the north, and I'll write down that demon of yours like everything else, though I'll leave out how it looked at me." },
      },
      choices = {
        { text = "Good. Orders are what keep a post like this alive.", next = "BACK", reply = "They do, and I'll keep to them as long as I'm here. Somebody's got to watch the north.", fx = { align = { order = 1 } } },
        { text = "Maybe you should ask. Orders aren't everything.", next = "BACK", reply = "Maybe I should, and maybe I'd not like the answers. I'll keep my head down and my eyes on the road.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" },
          text = "A hunter, good. If you came up the north road you'll have seen the raptor tracks, and you can tell me whether they're getting closer to the tower, because I swear they are." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest out at Sentry Point! Most of what comes up this road wants to kill us, so it's a rare thing to see someone who might patch us up instead." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin! Lady Proudmoore keeps the peace with the Horde and I keep my orders, but it steadies me, I'll admit, to see one of the Silver Hand on this road." },
        { id = "h_default", key = true, text = "Private Hendel, Theramore Guard, posted at Sentry Point. We watch the northern road so Theramore knows what's coming before it arrives, and lately what's coming is trouble." },
        { id = "h_c0", when = { questActive = TODO_QUEST("The Missing Diplomat") }, text = "You're asking after the diplomat? Plenty of people have, and I've told them all I saw nothing out of the ordinary." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID" },
          text = "A night elf druid out at Sentry Point? Don't go changing into anything large near the tower, because the lads on watch shoot first in this fog." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "You came up the road without the watchtower spotting you, which is either impressive or a sign I need to have words with the lad on the ladder." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "A mage on the north road? Good, because Archmage Tervosh is always on about sending us a ward for the tower, and you're the closest thing I've seen to one." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "Keep that thing at your heel on a short leash, stranger. The lads on the tower have seen what comes out of the fog, and they don't need to see what comes out of you." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Bloodfen", min = 30 } }, text = "The lads on the tower say the raptor calls have gone quiet along the road, and I think we have you to thank. It's the first quiet night we've had in a month." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A dwarf shaman. You'll be asking the stones what I saw, then, and I'll tell you what I told everyone else: nothing out of the ordinary." },
      },
      again = { { id = "h_again", text = "Anything else, citizen? State it plainly; I've a patrol log to keep and the deserters don't log themselves." }, { id = "h_again2", text = "Make it quick; I'm on watch." } },
      choices = {
        { text = "What does the fog hide out here, Private?", next = "druid_q", when = { class = "DRUID" } },
        { text = "What happened at the Shady Rest?", next = "b1_1" },
        { text = "This looks a lonely post, Private.", next = "b2_1" },
        { text = "Do you see much Horde traffic?", next = "b3_1" },
        { text = "Lonely posts make soft soldiers.", next = "x_1", when = { class = "WARRIOR" } },
        { text = "Should Theramore make peace with the Horde?", next = "s_1" },
        { text = "How hard is it to slip past Sentry Point, Hendel?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Why does Sentry Point need a ward, Hendel?", next = "xmage", when = { class = "MAGE" } },
        { text = "What's coming up the northern road lately, Private?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Does keeping the peace with the Horde sit well with you?", next = "xapala", when = { class = "PALADIN" } },
        { text = "The raptors seem to be closing in on Sentry Point.", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "What comes out of the fog, Private?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "The marsh saw what happened here, Hendel. Did you?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Farewell.", next = "END" },
      },
    },
    b1_1 = {
      lines = { { id = "b1_1_l", text = "The inn burned, and Theramore says it was a Horde attack. Some of the locals say otherwise, though I wouldn't put much stock in swamp gossip." } },
      choices = { { text = "Do you believe the locals?", next = "b1_2" }, { text = "I would rather hear about something else.", next = "BACK" } },
    },
    b1_2 = {
      lines = { { id = "b1_2_l", text = "Whatever happened, it's put everyone on edge. The marsh was quiet before, or as quiet as a marsh ever gets." } },
      choices = { { text = "I'll keep that in mind.", next = "b1_3" }, { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    b1_3 = {
      lines = { { id = "b1_3_l", text = "If you're investigating, talk to Captain Vimes in Theramore, and leave the rumors where you found them." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    b2_1 = {
      lines = { { id = "b2_1_l", text = "Damp, quiet and lonely, and I've had worse posts. At least the crocolisks don't talk back." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    b3_1 = {
      lines = { { id = "b3_1_l", text = "Some, from Brackenwall and further out. Lady Proudmoore wants peace with them, and I follow orders, so I keep my hands off my sword until I'm told otherwise." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    x_1 = {
      lines = { { id = "x_1_l", text = "Is that what you think? Come back when you've stood a month in the marsh and tell me again." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    s_1 = {
      lines = { { id = "s_1_l", text = "Lady Proudmoore believes peace is worth the risk. Plenty of us in the ranks think it's madness, though few will say so aloud." } },
      choices = { { text = "Peace is worth the risk. Lady Jaina is right.", next = "BACK", reply = "The Lady always is, they say. I'll keep my post either way, and hope she's right.", fx = { affinity = 1, align = { order = 1 } } }, { text = "The Horde can't be trusted. The ranks are right.", next = "BACK", fx = { affinity = -1, align = { order = -1 } } }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },
  topics = {
    theramore = { { id = "tp_theramore", text = "Theramore's my home, and Sentry Point is where I keep it safe, out at the edge where the marsh meets the road. Every bit of trouble that heads for the city comes past me first." } },
    jaina = { { id = "tp_jaina", text = "Lady Proudmoore is the reason there's anything here worth guarding. I'd stand this post another twenty years for her and not ask why." } },
    onyxia = { { id = "tp_onyxia", text = "Folk say there's a black dragon nesting in the south of the marsh, and I've seen the whelps myself. Orders are to watch the road, so that's what I watch." } },
    thrall = {
      { id = "tp_thrall", text = "The Lady says we keep the peace with the orcs and their warchief, so we keep it. I don't have to like it, citizen, I only have to follow orders." },
      { id = "tp_thrall2", when = { faction = "Horde" }, text = "Your warchief signed a peace with the Lady, so you'll get no trouble from me. See that I get none from you." },
    },
    _none = { { id = "tp_none", text = "Not something I know about. Move along, citizen." } },
  },
}

P:NPC {
  key = "mokmorokk", id = TODO_NPC("Overlord Mok'Morokk"), name = "Overlord Mok'Morokk",
  bible = "bibles/dustwallow.md", role = "questgiver", tier = "quest",
  prejudice = { race = "Orc", amount = 10, why = "orc bosses call ogres stupid behind their hands; he tolerates them because the Stonemaul need Brackenwall" },
  impression = {
    first = "He rules with a heavy hand and a heavier appetite.",
    third = "{name} met Overlord Mok'Morokk, the ogre leader of Brackenwall Village in Dustwallow Marsh.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back to Mok'Morokk! Good, good, you are a good small boss, and Mok'Morokk tells everybody so." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Mok'Morokk is very busy being overlord, so you talk quick and you don't point." },
    { id = "g_pj_orc", when = { prejudiced = true }, text = "Another orc come to tell Mok'Morokk what to do. Orcs always little bosses, always pointing, and they think ogres not see them laugh behind their hands, but Mok'Morokk see everything." },
    { id = "g_pj_over", when = { prejudiced = "overcome" }, text = "You! You the orc who never laugh at Mok'Morokk. Mok'Morokk tell the Stonemaul you a good small boss, and they say Mok'Morokk must be sick, but Mok'Morokk say it anyway." },
    { id = "o_drag_fear", when = { opinion = { black_dragonflight = "fear" } }, text = "Tharg say you think the dragons too strong to fight. Mok'Morokk agree! See, you smart, not like that old ogre." },
    { id = "o_drag_hate", when = { opinion = { black_dragonflight = "hate" } }, text = "Old Tharg say you want to kill the black dragons. You go first, little one. Mok'Morokk will watch from a long way off." },
    { id = "g_main", text = "You stand before Mok'Morokk, so bow, little one! Maybe Mok'Morokk not squash you today." },
    { id = "g_back", when = { metBefore = true }, text = "You come back? Mok'Morokk has more work for strong ones." },
  },
  notice = {
    { id = "n_lock_stones", cat = "lock_stones", when = { carrying = { 5512, 19004, 19005, 5511, 19006, 19007, 5509, 19008, 19009, 5510, 19010, 19011, 9421, 19012, 19013 } },
      text = "Green rock in your bag smell like food and look like rock! Mok'Morokk want to know if it taste good, because Stonemaul eat everything else in the marsh already." },
  },

  start = "hello",
  nodes = {
    pj_mok = {
      lines = { { id = "pj_mok_default", text = "Orcs bring ogres to fight in their big war, and orcs say ogres strong, ogres brave, ogres stupid. Mok'Morokk hear the stupid part even when orcs say it quiet, and now Stonemaul live in orc swamp and carry orc things, and orcs still say it." } },
      choices = {
        { text = "Who calls you stupid, Overlord?", next = "pj_mok2" },
        { text = "The Horde keeps your people fed. Serve it and be glad.", next = "BACK", reply = "Glad? Mok'Morokk not glad. But Mok'Morokk eat, so Mok'Morokk not smash orc boss today.", fx = { align = { order = 1 } } },
        { text = "The Stonemaul should answer to no orc boss.", next = "BACK", reply = "Ha! You think like Mok'Morokk. But orcs bring food, so Mok'Morokk think about it longer.", fx = { align = { order = -1 } } },
        { text = "I'll never call you stupid, Overlord.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    pj_mok2 = {
      lines = { { id = "pj_mok2_default", text = "Nazeer say it to the grunts when he think Mok'Morokk busy eating, and Mok'Morokk always eating, so Nazeer say it a lot. Someday Mok'Morokk stop eating and listen, and then Nazeer be very sorry." } },
      choices = {
        { text = "Maybe Nazeer should be more careful, then.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xpt_mokmorokk = {
      big = true,
      lines = { { id = "xpt_mokmorokk_default", text = "Ha! Then you know being boss is hard work, because every gang has one who wants to be boss next. Mok'Morokk keeps his gang loyal by keeping the food coming and hitting the clever ones first." } },
      choices = {
        { text = "A good leader earns loyalty. Fear only breeds traitors.", next = "BACK", reply = "Ha! Clever words, but Mok'Morokk still hit clever ones first. Is safer.", fx = { align = { honor = 1 } } },
        { text = "You're right, Overlord. Fear keeps a gang in line.", next = "BACK", reply = "Yes! Small one understand boss work. Mok'Morokk like you.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Mok'Morokk not scared! Mok'Morokk boss! But dead things should stay dead, and shiny things should stay shiny, and you is both, so Mok'Morokk keep one eye on you." } },
      choices = {
        { text = "Keep your eye on me, Overlord. I'll serve Brackenwall well.", next = "BACK", reply = "Good, small shiny dead one. Mok'Morokk keep both eyes on you, then, for being so nice.", fx = { align = { order = 1 } } },
        { text = "I don't answer to an ogre, shiny or not.", next = "BACK", reply = "No answer, no food! Mok'Morokk not feed you. Fair trade!", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Mok'Morokk hunt black dragon, one day, and wear its head for hat! Today Mok'Morokk eat tortoise, because black dragon very big and Mok'Morokk very busy being overlord." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Mok'Morokk hunt black dragon, one day, and wear its head for hat! Today Mok'Morokk eat tortoise, because black dragon very big and Mok'Morokk very busy being overlord. {pet} look tasty, but Mok'Morokk not eat it, because hunter look angry when Mok'Morokk say that." },
      },
      choices = {
        { text = "A real boss would hunt the dragon himself, Overlord.", next = "BACK", reply = "Real boss make others hunt dragon! That is what boss is for. You go hunt it.", fx = { align = { honor = 1 } } },
        { text = "Let others die for the dragon's head. That's what bosses do.", next = "BACK", reply = "Yes! Small one understand boss work very well. Mok'Morokk like you.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Need magic to kill black dragon that killed old chief! Mok'Morokk want big fire, bigger than Draz'Zilb's, and then Stonemaul go home." } },
      choices = {
        { text = "I'll help the Stonemaul, Overlord. Your people deserve a home.", next = "BACK", reply = "Good, small one! Bring big fire, and Stonemaul go home and sing about you.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A dragon? Find someone else to get eaten.", next = "BACK", reply = "Then go away, small coward one. Mok'Morokk find someone braver.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhrogue = {
      big = true,
      lines = { { id = "xhrogue_default", text = "Everyone! Ogres steal, ogres lie, and every ogre want to be overlord, so Mok'Morokk watch Draz'Zilb most of all, because Draz'Zilb think too much." } },
      choices = {
        { text = "I'll watch for you, Overlord. Loyalty matters.", next = "BACK", reply = "Good! You watch Draz'Zilb, and Mok'Morokk watch you. Everybody watch everybody.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Maybe Draz'Zilb deserves the job, then.", next = "BACK", reply = "What? No! Mok'Morokk boss, Draz'Zilb not boss. You go now, before Mok'Morokk forget you nice.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Stonemaul have ogre magi, and ogre magi want gold and power, like Draz'Zilb. Orc shaman want nothing but to talk to wind, and Mok'Morokk not understand that at all." } },
      choices = {
        { text = "Shamans ask, and never take. That's the difference, Overlord.", next = "BACK", reply = "Ha! Mok'Morokk still not understand. But orc shaman never try to be boss, so they fine.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Power is power. Your magi have the right idea.", next = "BACK", reply = "Shh! Not so loud, or Draz'Zilb hear and get ideas. Mok'Morokk boss, not magi.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Mok'Morokk trust Draz'Zilb like Mok'Morokk trust swamp water, which is not very much. He talk soft and smile big, and every time he smile, the Stonemaul do what he want instead of what the boss want." } },
      choices = {
        { text = "A wise boss listens to his advisor. Trust Draz'Zilb.", next = "BACK", reply = "Hmph. Mok'Morokk listen, sometimes, when Draz'Zilb say food things. Other times, Mok'Morokk hit.", fx = { align = { order = 1 } } },
        { text = "Watch him closely. Clever ones always want the throne.", next = "BACK", reply = "Yes, yes, Mok'Morokk do that already. Small one smart.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let me ask you about something else, Overlord.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Stonemaul ogres argue all day about the food! Demon only does what boss says. A demon would carry the meat, smash the black dragon's children, and never once ask Mok'Morokk for more gold." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Demon do what boss says, like that one at your feet. Stonemaul ogres argue all day about the food. Mok'Morokk want one just like it, to carry meat and smash dragon children and never ask for more gold, so you tell Mok'Morokk how much it cost." },
      },
      choices = {
        { text = "Demons serve no one for long, Overlord. Trust your ogres.", next = "BACK", reply = "Hmph. Ogres argue, but ogres not eat Mok'Morokk. Maybe you right.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A good demon is worth ten ogres. You're not wrong.", next = "BACK", reply = "Ha! See? Small one agree. Mok'Morokk ask orc boss for demon tomorrow.", fx = { align = { order = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Stonemaul miss home, yes, but black dragon sit there now, big and mean. Mok'Morokk the boss here, so Mok'Morokk not miss it so much, but other ogres cry when they think boss not looking." } },
      choices = {
        { text = "Take your home back from the dragon one day.", next = "BACK", reply = "One day, yes, when dragon children gone. Then Stonemaul go home and Mok'Morokk boss there too.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Forget the old home. You're boss here now.", next = "BACK", reply = "Mok'Morokk think that too, most days. But other ogres still cry, and crying ogres not good at fighting.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xcl_ony = {
      big = true,
      lines = {
        { id = "xcl_ony_default", text = "Then the old Stonemaul chief can rest, and Stonemaul land is ogre land again, if Mok'Morokk can take it back from her little dragons. Mok'Morokk not cry, because ogres not cry, but Mok'Morokk feel something big in his chest, and he think it is happy." },
      },
      choices = {
        { text = "Go home, Overlord, and honour your chief's memory there.", next = "BACK", reply = "Mok'Morokk will, small one, and sing very loud. Thank you for big dragon head.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Forget the old chief. Brackenwall feeds you now.", next = "BACK", reply = "Hmph. Brackenwall feed, but Brackenwall not home. Mok'Morokk go home anyway, when little dragons gone.", fx = { align = { honor = -1 } } },
        { text = "Who was the Stonemaul chief she killed?", next = "xcl_ony2" },
      },
    },
    xcl_ony2 = {
      lines = { { id = "xcl_ony2_default", text = "He was big and strong and not very smart, like a good chief should be, and the dragon burn him in front of the whole clan. Mok'Morokk become boss that day, because nobody else want to." } },
      choices = {
        { text = "Then I'm glad she's paid for it, Overlord.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_pt_mokmorokk", tags = { "news" }, when = { party = { size = 4 } },
          text = "Mok'Morokk sees you come with many friends! A big boss always has a big gang, so maybe you are a bigger boss than you look." },
        { id = "h_cl_ony", tags = { "news" }, when = { cleared = "Onyxia's Lair" }, text = "You the one who kill the black dragon in her cave? The orcs say so, and now Mok'Morokk believe it, because the Stonemaul not hear her roar for many days." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" },
          text = "Hunter! Mok'Morokk like hunter, because hunter bring meat, and Mok'Morokk always hungry." },
        { id = "h_shamancl", when = { class = "SHAMAN", faction = "Horde" }, text = "You shaman! Orc shaman talk to rocks, and rocks listen. Mok'Morokk talk to rocks, and rocks do nothing." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "You priest! Mok'Morokk not care which god you talk to, as long as you fix Stonemaul when they get hurt." },
        { id = "h_hrogue", when = { class = "ROGUE", race = { "Orc", "Troll", "Scourge" } }, text = "Sneaky one! Mok'Morokk see you coming, because Mok'Morokk not stupid, so you keep hands off Mok'Morokk's food." },
        { id = "h_default", key = true, text = "Me Mok'Morokk, overlord of the Stonemaul! The black dragon killed our chief and drove us from our home, so now we live here, with the orcs, and Mok'Morokk the boss." },
        { id = "h_c0", when = { race = "Orc" }, text = "An orc! You good friends with Stonemaul, so Mok'Morokk let you talk. Talk fast, though." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "You make fire with your hands like Draz'Zilb! Mok'Morokk not like Draz'Zilb's fire, because it always point at Mok'Morokk when nobody look." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "Your little demon smell like old Gul'dan stories! Mok'Morokk like strong magic, so maybe you make Mok'Morokk a demon too?" },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "You druid! Mok'Morokk know druid, turn into bear. Mok'Morokk not scared of bear, because Mok'Morokk eat bear." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "Ha! Dead thing that shines! Mok'Morokk never see that before, and Mok'Morokk see lots of things." },
        { id = "h_dd_firemane", tags = { "news" }, when = { killed = { name = "Firemane", min = 30 } }, text = "You smash the Firemane! The black dragon's little lizard-men, they burn Stonemaul huts, and now they lie in the mud where they belong. Mok'Morokk likes you more now." },
      },
      again = { { id = "h_again", text = "You want more from Mok'Morokk?" }, { id = "h_again2", text = "Speak! Mok'Morokk hungry." } },
      choices = {
        { text = "Do the Stonemaul miss their old home?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Do the Stonemaul have shamans of their own?", next = "xhsham", when = { class = "SHAMAN", faction = "Horde" } },
        { text = "What does Brackenwall need from a spellcaster?", next = "xhcast", when = { class = "PRIEST", race = { "Orc", "Troll", "Scourge" } } },
        { text = "I'd guess someone in Brackenwall bears watching.", next = "xhrogue", when = { class = "ROGUE", race = { "Orc", "Troll", "Scourge" } } },
        { text = "What happened to the Stonemaul?", next = "b1_1" },
        { text = "You seem to have no shortage of strong ogres.", next = "b2_1" },
        { text = "Do the orcs respect you?", next = "b3_1" },
        { text = "I'm strong enough to fight for you.", next = "x_1", when = { class = "WARRIOR" } },
        { text = "Should the Stonemaul serve the Horde?", next = "s_1" },
        { text = "Do you trust Draz'Zilb's magic, Overlord?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Why would you want a demon, Overlord? They bite their masters.", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "What does the overlord like to hunt, then?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "A shining dead thing seems to scare Mok'Morokk.", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Onyxia is dead, Overlord. Your chief is avenged.", next = "xcl_ony", when = { cleared = "Onyxia's Lair" } },
        { text = "My friends follow me, Overlord. I'm the boss of this gang.", next = "xpt_mokmorokk", when = { party = { size = 4 } } },
        { text = "You don't like orcs much, do you, Overlord?", next = "pj_mok", when = { prejudiced = true } },
        { text = "I've smashed plenty of Firemane, Overlord.", next = "dd_firemane", when = { killed = { name = "Firemane", min = 30 } } },
        { text = "Farewell.", next = "END" },
      },
    },
    dd_firemane = {
      lines = {
        { id = "dd_firemane_1", text = "Good! The black dragon kill our old chief and take our land, and her lizard-men still come with fire. Mok'Morokk is overlord now, so Mok'Morokk says you can smash them any time, and Mok'Morokk will not even ask for a share." },
      },
      choices = {
        { text = "I'll smash them for the Stonemaul, Overlord.", next = "BACK", reply = "Ha, that is good! Mok'Morokk will tell the ogres you are almost an ogre yourself, which is very big praise.", fx = { align = { honor = 1 } } },
        { text = "I didn't do it for you. I did it for the loot.", next = "BACK", reply = "Hmph, that is rude, but it is honest. Mok'Morokk likes loot too, so maybe you are a little bit ogre after all.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind, Overlord.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b1_1_l", text = "The black dragon Onyxia, she come and kill our chief, and our home at Stonemaul burn. The ogres who live had to run, and Mok'Morokk led them here." } },
      choices = { { text = "And the orcs took you in?", next = "b1_2" }, { text = "I have another question for you.", next = "BACK" } },
    },
    b1_2 = {
      lines = { { id = "b1_2_l", text = "Now Brackenwall is our home, and the orcs give us protection. Mok'Morokk say thank you to Thrall, because that what a smart ogre do." } },
      choices = { { text = "Will the Stonemaul ever go home?", next = "b1_3" }, { text = "Let me ask you about something else.", next = "BACK" } },
    },
    b1_3 = {
      lines = { { id = "b1_3_l", text = "But Mok'Morokk not forget. One day Stonemaul ogres take back what is ours, and the dragon pay." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    b2_1 = {
      lines = { { id = "b2_1_l", text = "Mok'Morokk need strong ones to do dangerous things, because Mok'Morokk too important to risk. That how being boss work." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    b3_1 = {
      lines = { { id = "b3_1_l", text = "Orcs respect strength, and Mok'Morokk very strong. Anyone who say otherwise, they talk to Mok'Morokk's fists." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    x_1 = {
      lines = { { id = "x_1_l", text = "Ha! Then you good for Mok'Morokk, and you go smash things Mok'Morokk not want to smash himself." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    s_1 = {
      lines = { { id = "s_1_l", text = "Some ogres say Mok'Morokk should rule alone, without orcs. Others say the Horde keep us safe from dragon. Mok'Morokk not decide yet." } },
      choices = { { text = "The Horde keeps you safe. Stay loyal.", next = "BACK", reply = "Hmph. Horde keep Stonemaul safe, and Horde bring food. Mok'Morokk stay, for now.", fx = { affinity = 1, align = { order = 1 } } }, { text = "An overlord bows to no one. Rule alone.", next = "BACK", fx = { affinity = -1, align = { order = -1 } } }, { text = "I had something else on my mind.", next = "BACK" } },
    },
  },
  topics = {
    thrall = { { id = "tp_thrall", text = "The orc chief let Mok'Morokk keep his village, so Mok'Morokk let the orc chief be chief! It is good arrangement, very fair, mostly to Mok'Morokk." } },
    onyxia = { { id = "tp_onyxia", text = "The black dragon burn the Stonemaul village, so Mok'Morokk bring the clan north to Brackenwall! Mok'Morokk not afraid of dragon, Mok'Morokk just like it here better." } },
    theramore = { { id = "tp_theramore", text = "The little humans in the stone town think Mok'Morokk burn their inn, and Mok'Morokk not burn it! If Mok'Morokk burn something, everybody know who did it." } },
    blackrock_spire = { { id = "tp_blackrock_spire", text = "Many ogres live in the black mountain, and they think they are big and strong, but Mok'Morokk is bigger. Mok'Morokk never been there, and Mok'Morokk not need to go." } },
    booty_bay = { { id = "tp_booty_bay", text = "Goblins come to sell Mok'Morokk shiny things, and Mok'Morokk eat one goblin once. Now the goblins charge more, which Mok'Morokk think is very rude." } },
    _none = { { id = "tp_none", text = "Mok'Morokk not know, and Mok'Morokk not care!" } },
  },
}

P:NPC {
  key = "drazzilb", id = TODO_NPC("Draz'Zilb"), name = "Draz'Zilb",
  bible = "bibles/dustwallow.md", role = "questgiver", tier = "quest",
  impression = {
    first = "His quiet words carry more weight than his overlord's shouts.",
    third = "{name} met Draz'Zilb, the ogre mage advisor at Brackenwall Village.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You have returned, friend, and Brackenwall is better for it. Come, we may speak freely while the overlord sleeps." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. Speak softly and briefly, stranger, for I have my own work and the overlord has ears." },
    { id = "g_main", text = "Well met, stranger, but speak softly, for the overlord does not like competition." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, you have returned. Brackenwall still has need of capable hands." },
  },
  notice = {
    { id = "n_lock_armor", cat = "lock_armor", when = { class = "WARLOCK", aura = { 687, 696, 706, 1086, 11733, 11734, 11735 } },
      text = "You wear the demon's hide on your shoulders, and Draz'Zilb has seen it before, on the warlocks who taught the first ogre magi. It made them strong and it made them cruel, so Draz'Zilb hopes you are only borrowing it." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "I would tell him you are a dead thing the Light forgot to burn, and that you are useful, because he understands useful. What I do not understand is whether the Light forgot or whether it chose, and that question interests me far more." } },
      choices = {
        { text = "It chose. The Light doesn't forget.", next = "BACK", reply = "A confident answer, and perhaps the right one. I shall note it, and watch to see whether the Light agrees.", fx = { align = { light = 1 } } },
        { text = "It doesn't matter. Power is power.", next = "BACK", reply = "A practical answer, and one the overlord would understand. I find I prefer the question, but I respect the reply.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "The Stonemaul value whatever won the last fight, and for an ogre that is usually strength, hence the size of the overlord's chair. I have found that wits only earn respect when they arrive standing behind a large club, so I keep several large friends." } },
      choices = {
        { text = "Strength should serve wise counsel, not the other way round.", next = "BACK", reply = "Spoken like an advisor, and I could not have put it better. Do not say so near the overlord, however.", fx = { align = { order = 1 } } },
        { text = "Strength rules, and wits should know their place.", next = "BACK", reply = "Ah, the ogre view, from someone who is not an ogre. You would fit in well at the overlord's table, small one.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "That they are not simply wild beasts, and that something in the Wyrmbog wants the Stonemaul gone from this marsh entirely. The black dragon killed our chieftain, and I have studied every scale and claw your kind have brought back since." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "That they are not simply wild beasts, and that something in the Wyrmbog wants the Stonemaul gone from this marsh entirely. The black dragon killed our chieftain, and I have studied every scale and claw your kind have brought back since. Your {pet} keeps looking south, toward the Wyrmbog." },
      },
      choices = {
        { text = "Then I'll hunt the brood until the Stonemaul are avenged.", next = "BACK", reply = "The Stonemaul will thank you, and the overlord too, if he remembers it. Bring me every scale you find.", fx = { align = { honor = 1 } } },
        { text = "Your chieftain's death isn't my fight, advisor.", next = "BACK", reply = "No, it is not, and I would never ask it of you. Still, the brood threatens more than the Stonemaul, as you will learn.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "A home that is ours, and a leader who can think past his next meal, though I would never say that within the overlord's hearing. Until then I keep the Stonemaul fed and the orcs friendly, which is harder than any spell I know." } },
      choices = {
        { text = "Perhaps the Stonemaul need a wiser leader.", next = "BACK", reply = "Careful, small one, the walls of Brackenwall are thin. I did not hear you say that, and you did not say it.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Mok'Morokk leads. Your duty is to advise him well.", next = "BACK", reply = "And I do, every day, whether he listens or not. You are loyal, and that is rarer than wisdom here.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Ogres remember Gul'dan, who made the first ogre magi with fel magic and lies. When the black dragon drove us out, the orcs who offered us Brackenwall spoke to the elements instead of demons, and so we knew they had changed." } },
      choices = {
        { text = "The Horde has changed. We'll never go back to fel magic.", next = "BACK", reply = "I hope you are right, and I believe you, mostly. The Horde of today is not the Horde of Gul'dan.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Gul'dan had power, at least. Not every warlock was a fool.", next = "BACK", reply = "He was not a fool, and that was the trouble. A clever warlock does far more harm than a foolish one.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "It feels them as a wound feels the knife, small one. Since Onyxia's brood took the Wyrmbog, the beasts of the south marsh have grown savage, and even my spells taste of smoke down there." } },
      choices = {
        { text = "Then drive the brood out, and the marsh will heal.", next = "BACK", reply = "That is the plan, small one, though plans are easy and dragons are not. I will help however I can.", fx = { align = { light = 1 } } },
        { text = "Power is power. Learn what the dragons know.", next = "BACK", reply = "A dangerous thought, and an interesting one. Be careful what you learn from dragons, because they teach very expensive lessons.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Every advisor keeps ears in the village, because the overlord's moods change faster than the weather over the marsh. Nazeer and I share what we learn about Theramore, and we each keep a little back, which is how friends in the Horde stay friends." } },
      choices = {
        { text = "Keep your secrets. A wise advisor always holds something back.", next = "BACK", reply = "Spoken like a true advisor, small one. Keep a little back, and you will always have something to trade.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Share everything with your allies. Secrets rot alliances.", next = "BACK", reply = "A noble idea, and an expensive one. I share most things, and keep a little, and the alliance holds.", fx = { align = { honor = 1 } } },
        { text = "I had something else on my mind, Draz'Zilb.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Gul'dan bargained with the dark powers and poured them into ogres to make the first magi, so yes, our power has a fel root. Draz'Zilb has spent his life making it grow into something else, and he will thank you not to water the old root." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Gul'dan poured the dark powers into ogres to make the first magi, so yes, our power has a fel root, and Draz'Zilb can feel it stir now that your demon is near. Draz'Zilb has spent his life making it grow into something else, and he will thank you to keep that creature from watering the old root." },
      },
      choices = {
        { text = "The root is the strength. Embrace what Gul'dan gave you.", next = "BACK", reply = "I have heard that argument before, small one, and it ended in Gul'dan's ruin. I will tend my own root, thank you.", fx = { align = { light = -1 } } },
        { text = "You've grown past it. That takes more strength than power does.", next = "BACK", reply = "Thank you, small one, it does, and few ever notice. I will keep growing, and hope it never needs watering.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" },
          text = "A warrior. The overlord respects anyone who can lift more than he can, which is a short list, so you will find him easy to impress." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" },
          text = "A hunter. The black whelps of the Wyrmbog are clever, and they learn from every hunter who misses, so do try not to teach them anything." },
        { id = "h_shamancl", when = { class = "SHAMAN", faction = "Horde" }, text = "A shaman of Thrall's Horde. The Warchief's restoring of your old ways is the reason the Stonemaul trusted the orcs at all." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest. The Stonemaul have little use for prayer, but they have endless use for healing, and I would be grateful if you offered the second without preaching the first." },
        { id = "h_default", key = true, text = "I am Draz'Zilb, advisor to Overlord Mok'Morokk. While he leads the Stonemaul with his fists, I lead them with knowledge, and between us we keep Brackenwall standing." },
        { id = "h_c0", when = { class = { "MAGE", "WARLOCK" } }, text = "A fellow student of the arcane. Most ogres think magic is merely a loud kind of club, and it is pleasant to speak with someone who knows better." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID" },
          text = "A druid of the tauren, here among the Stonemaul. Draz'Zilb has long wondered whether your magic and his drink from the same well." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "You walk like a shadow, small one, and Draz'Zilb notices shadows, because the overlord's enemies use them and so does Draz'Zilb." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken who commands the Light. Curious, very curious, and the overlord will not understand it, so I will have to explain it to him slowly." },
      },
      again = { { id = "h_again", text = "Draz'Zilb hears you, small one. Ask your next question and be clever about it." }, { id = "h_again2", text = "I shall answer if I can." } },
      choices = {
        { text = "Why did shamans make the Stonemaul trust the orcs?", next = "xhsham", when = { class = "SHAMAN", faction = "Horde" } },
        { text = "What do the Stonemaul need most, Draz'Zilb?", next = "xhcast", when = { class = "PRIEST", race = { "Orc", "Troll", "Scourge" } } },
        { text = "The swamp must still feel the black dragons, Draz'Zilb.", next = "druid_q", when = { class = "DRUID" } },
        { text = "Tell me about Brackenwall.", next = "b1_1" },
        { text = "You don't sound like the overlord.", next = "b2_1" },
        { text = "What of the black dragons?", next = "b3_1" },
        { text = "Thrall values the Stonemaul.", next = "x_1", when = { race = "Orc" } },
        { text = "Your overlord seems more strong than wise.", next = "s_1" },
        { text = "Do you keep spies in Brackenwall, Draz'Zilb?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Did the ogre magi learn their power from demons, Draz'Zilb?", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "The Stonemaul seem to value strength over wits, Draz'Zilb.", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "What do you know of the black dragonflight's whelps, Draz'Zilb?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "How would you explain me to the overlord, Draz'Zilb?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Farewell.", next = "END" },
      },
    },
    b1_1 = {
      lines = { { id = "b1_1_l", text = "Brackenwall is the home of the Stonemaul ogres who fled the black dragon, and of the orcs who sheltered us. It is not grand, but it is ours." } },
      choices = { { text = "Is it safe here?", next = "b1_2" }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    b1_2 = {
      lines = { { id = "b1_2_l", text = "The marsh is dangerous, with Theramore to the east and Onyxia's brood to the south. We must be clever to survive here, and cleverness is my duty." } },
      choices = { { text = "Ogres aren't known for cleverness.", next = "b1_3" }, { text = "I had something else on my mind.", next = "BACK" } },
    },
    b1_3 = {
      lines = { { id = "b1_3_l", text = "Do not underestimate the ogres of Brackenwall, friend. We may seem slow, but we remember everything." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    b2_1 = {
      lines = { { id = "b2_1_l", text = "Every ogre speaks in his own way, friend. Mok'Morokk shouts because he must be heard, while I speak softly because I wish to be listened to." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    b3_1 = {
      lines = { { id = "b3_1_l", text = "Onyxia's brood rules the southern marsh, and they hate all who live here. Our people learned that lesson in fire." } },
      choices = { { text = "Let me ask something else.", next = "BACK" } },
    },
    x_1 = {
      lines = { { id = "x_1_l", text = "And the Stonemaul value Thrall, though some of us remember when orcs and ogres fought side by side in darker days. I prefer these days." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    s_1 = {
      lines = { { id = "s_1_l", text = "Mok'Morokk is strong, and strength holds our people together. But strength alone is a poor master, and I whisper what he does not think of." } },
      choices = { { text = "Strength holds a people together. Follow him.", next = "BACK", reply = "He holds them, yes, and I hold him, in my way. We shall see which of us holds longer.", fx = { affinity = 1, align = { order = 1 } } }, { text = "A leader without wisdom fails. You should lead.", next = "BACK", fx = { affinity = -1, align = { order = -1 } } }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },
  topics = {
    thrall = { { id = "tp_thrall", text = "The Warchief is wiser than most orcs, and that is why Brackenwall still stands under his protection. I advise the overlord to remember it, often and quietly." } },
    onyxia = { { id = "tp_onyxia", text = "Onyxia broke the Stonemaul clan from her lair in the south, and the survivors came here with nothing but grief and hunger. She is a patient creature, and patience in a dragon frightens me more than rage." } },
    theramore = { { id = "tp_theramore", text = "The humans of Theramore want someone to blame for the burned inn, and a village of ogres is very convenient to blame. I would prefer they found the truth before they found their swords." } },
    blackrock_spire = { { id = "tp_blackrock_spire", text = "There are ogres in Blackrock Spire who serve the Dark Horde and its warlords. They are fools, because a master who needs ogres for walls will spend them like stones." } },
    kirin_tor = { { id = "tp_kirin_tor", text = "I have heard of the human wizards of Dalaran and their tidy rules about magic. Ogre magi learn our arts in harder schools, and we keep fewer rules because we keep fewer survivors." } },
    scourge = { { id = "tp_scourge", when = { race = "Scourge" }, text = "You walked out of the plague and kept your mind, which is a feat I would like very much to understand. The overlord would only want to know if you are edible." } },
    _none = { { id = "tp_none", text = "Even I do not know everything, though I would never say so to Mok'Morokk." } },
  },
}
