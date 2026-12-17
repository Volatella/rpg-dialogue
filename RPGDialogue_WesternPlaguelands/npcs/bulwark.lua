-- The Bulwark: the Forsaken wall between Tirisfal and the Plaguelands. Voice: bibles/westernplaguelands.md
local P = RPGDialogueAPI:Pack("rpgd.westernplaguelands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "derrington", id = TODO_NPC("High Executor Derrington"), name = "High Executor Derrington",
  bible = "bibles/westernplaguelands.md", role = "questgiver", tier = "major",
  communities = { "bulwark" }, temper = { "sharp", "steady" }, values = { "practical", "cunning" },
  likesTone = "blunt", private = { "background" },
  notices = { "race", "class" },

  impression = {
    first = "He cares only for whoever is still standing at dawn.",
    third = "{name} met High Executor Derrington, the Forsaken commander holding the Bulwark against the Scourge of the Plaguelands.",
  },

  greetings = {
    { id = "g_wall", text = "This is the Bulwark, built of junk and timber and the stubbornness of the dead, so speak quickly." },
    { id = "g_back", when = { metBefore = true }, text = "You came back through the gate, which not everyone manages. Report, then." },
    { id = "g_xremember", when = { origin = "forsaken_scourge_remembered" }, text = "You remember what the Lich King had you do; it's written on your face plainer than any brand. Then you know exactly what's on the other side of this wall, and you won't need a speech from me." },
    { id = "g_hero", when = { questDone = TODO_QUEST("Mission Accomplished!") }, text = "The cauldron-breaker returns, and the Dark Lady has your name now. Try to deserve it a second time." },
    { id = "g_away", when = { away = { min = 14, max = 59 } }, text = "You were gone {away}, and the wall still stands, no thanks to your absence. Report, then." },
    { id = "g_away_long", when = { away = 60 }, text = "I had you counted among the lost after {away} away. Since you're standing, you can serve, so report." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown considerably more capable since we last spoke. The Scourge will find you harder to kill, and that pleases me." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "I'm told you were caught in a lie at the Bulwark. Lie to the Scourge as much as you like, but the Dark Lady's servants are owed the truth." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Word along the wall is that you've done the Bulwark a service. Good, for we remember who keeps the gate shut." },
  },

  notice = {
    { id = "n_living", cat = "race", when = { race = { "Orc", "Tauren", "Troll" } },
      text = "One of our living allies, I see. You'll want to sleep with your mouth covered; the plague air out there gets into the lungs." },
    { id = "n_warlock", cat = "class", when = { class = { "WARLOCK", "PRIEST" } },
      text = "You deal in the darker arts, or near enough, and good. Out here delicacy is a luxury the Bulwark can't afford." },
  },

  start = "hello",
  nodes = {
    op_argent_dawn = {
      big = true,
      lines = {
        { id = "opad_default", text = "No. Officer Garush answers to the Dawn, the Dawn answers to Light's Hope, and I answer to the Dark Lady, so we're all very polite. His order is full of paladins who once marched with Uther, and they hand out commissions to Forsaken now. What do you make of the Argent Dawn?" },
      },
      choices = {
        { text = "They fight the Scourge beside us. That's good enough.", next = "op_argent_dawn_r1", fx = { align = { honor = 1 }, opinion = { argent_dawn = "trust" } } },
        { text = "They're the Crusade in kinder colours. Watch them.", next = "op_argent_dawn_r2", fx = { affinity = 1, align = { honor = -1 }, trait = { skeptical = 1 }, opinion = { argent_dawn = "distrust" } } },
        { text = "My people honour anyone who heals the land.", next = "op_argent_dawn_r3", fx = { trait = { kind = 1 }, opinion = { argent_dawn = "respect" } }, when = { race = "Tauren" } },
        { text = "I'll leave the Dawn to you, High Executor.", next = "BACK" },
      },
    },
    op_argent_dawn_r1 = {
      lines = { { id = "opad_r1", text = "It's good enough for the Bulwark, at least while the Scourge is at the wall. I'll grant that Garush has never once flinched when my deathguards walk past." } },
      choices = { { text = "Let me ask you about something else, High Executor.", next = "BACK" } },
    },
    op_argent_dawn_r2 = {
      lines = { { id = "opad_r2", text = "I do watch them, every day, and I've yet to catch them at anything. That only makes me watch harder." } },
      choices = { { text = "I had something else on my mind, High Executor.", next = "BACK" } },
    },
    op_argent_dawn_r3 = {
      lines = { { id = "opad_r3", text = "You'll like them, and I'll not argue with you. Healing the land is slow work, though, and the Bulwark needs fast work this season." } },
      choices = { { text = "Let's speak of something else, High Executor.", next = "BACK" } },
    },
    xpt_forsaken = {
      big = true,
      lines = { { id = "xpt_forsaken_default", text = "We fight it without any hope of going home, which makes us patient, and we know its tricks because we were its tricks. Your Forsaken friend will tell you that every ghoul at these gates was somebody's neighbour once, and that is why we never miss." } },
      choices = {
        { text = "Burn them all, whoever they used to be.", next = "BACK", reply = "That's the Bulwark's view, and it keeps the gates standing. Your friend may not like it, but your friend isn't on the wall at midnight.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "They were people once. They deserve a mercy before the blade.", next = "BACK", reply = "A mercy, then, and a quick one, because they're past wanting anything else. Just don't let it slow your arm.", fx = { align = { light = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xcl_strat = {
      big = true,
      lines = { { id = "xcl_strat_default", text = "You've done what the Dark Lady's armies couldn't, and Undercity will be calling it policy by supper. Baron Rivendare served Kel'Thuzad in life before he ever served him in death, and I knew men who sat at his table, so I'll not pretend there's anything personal in it, except that there is." } },
      choices = {
        { text = "The Dark Lady should hear it first. It was her war.", next = "BACK", reply = "It was, and she'll hear it, though I'll make sure the Bulwark's name comes up in the telling.", fx = { align = { order = 1 } } },
        { text = "Let Undercity squabble over the credit. The Bulwark knows the truth.", next = "BACK", reply = "The Bulwark does, and the Bulwark doesn't need a parade. Good work, {class}.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "You knew men who sat at the Baron's table?", next = "xcl_strat2" },
      },
    },
    xcl_strat2 = {
      lines = { { id = "xcl_strat2_default", text = "Lordaeron's nobility was a small world, and I wore its colours once, and the Baron was the kind of host who made sure you knew it. I'll admit I enjoy thinking of his chair empty, which is a very petty thing for a dead man to enjoy." } },
      choices = {
        { text = "Petty or not, he earned it.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "They whisper about everything in Undercity, and a dead knight who still prays to the Light gives them plenty to whisper about. I don't care whose side you were on before the plague, so long as you're on the wall when the Scourge comes out of Andorhal." } },
      choices = {
        { text = "I'll be on the wall. My past stays buried.", next = "BACK", reply = "Then we'll get on fine. The wall doesn't care who you used to be.", fx = { align = { order = 1 } } },
        { text = "My past is my own. I'll carry it as I choose.", next = "BACK", reply = "As you like, so long as it doesn't slow you down when the Scourge comes over.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Healed? I'd settle for held. The apothecaries talk of cleansing the soil with their brews, and your people talk of growing it back, and I'll take whichever works first, so long as the Scourge stays on the other side of the wall." } },
      choices = {
        { text = "Hold the wall first. Healing can wait.", next = "BACK", reply = "Good. Get up on the west parapet, then; that's where they come over first.", fx = { align = { order = 1 } } },
        { text = "Healing is how you win. Walls only buy time.", next = "BACK", reply = "Perhaps, but a wall buys the time healing needs, and I'm short of both. Grow it back, druid, and I'll hold until you do.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "I could, and I'll point it at Andorhal eventually, but not yet. I've watched too many brave living soldiers march down that road and come back to the Bulwark as Scourge, so I'd sooner you learned the ground first and fought second." } },
      choices = {
        { text = "Then I'll learn the ground and take the city properly.", next = "BACK", reply = "That's the answer I wanted. Andorhal will still be there when you know it properly.", fx = { align = { order = 1 } } },
        { text = "Waiting breeds rot. I'll go now and cut my own road.", next = "BACK", reply = "I've buried a great many who said that, {class}. I'll keep a place on the wall for you when you come back.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else, Executor.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "That the plague doesn't stay in the cauldrons. The wolves carry it out to the farms and the bats carry it over the hills, and each sick beast is a map of where the Scourge has been, if anyone bothers to read it." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Keep {pet} on a short leash past the Bulwark, {class}. A beast that eats one wrong carcass out there will turn on you before the night's out, and I've no wish to put down the pair of you." },
      },
      choices = {
        { text = "I'll read their trails and report every one to you.", next = "BACK", reply = "Good. A map drawn in wolf tracks is still a map, and I'll use every line of it.", fx = { align = { honor = 1 } } },
        { text = "I'll drive the sick ones toward the Crusade and let them choke.", next = "BACK", reply = "Ha! Now there's a thought I like. The Dawn won't, but the Dawn isn't here.", fx = { align = { honor = -1 } } },
        { text = "Let us speak of something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Nothing, which was the point of their complaint. They said the ground past the wall was like a drum with the skin cut, and one of them wept, which I'd not seen an orc do before. I don't pretend to understand your spirits, but if they've abandoned the Plaguelands, I'd like to know before I send more of you east." } },
      choices = {
        { text = "The spirits are wounded, not gone. We'll heal them.", next = "BACK", reply = "Then heal them, and I'll hold the wall while you do. Tell the orcs I'm sorry about the drum.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "If the spirits have fled, steel will have to do.", next = "BACK", reply = "It usually does, out here. I'll take steel and spirits both, if you find them.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else, High Executor.", next = "BACK" },
      },
    },
    dd_termites = {
      lines = {
        { id = "dd_termites_1",
          text = "Worth it? The Crusade needs timber for palisades, siege ladders and gallows, and Northridge was where they cut it. Now they'll be hauling wood from Hearthglen under my archers' noses, and every wagon they lose is a wall they don't build." },
        { id = "dd_termites_2",
          text = "Undercity will say it was the apothecaries' victory, of course. Let them, so long as the Crusade knows it was the Bulwark that did it to them." },
      },
      choices = {
        { text = "The Crusade deserves every pestilence we can give it.", next = "BACK", fx = { align = { light = -1 } } },
        { text = "Using plague still turns my stomach, Executor.", next = "BACK", fx = { align = { light = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_termites", when = { questDone = TODO_QUEST("A Plague Upon Thee") },
          text = "Levine tells me her termites ate the Crusade's lumber yard at Northridge from the inside out, and that you carried them there. I've seen worse uses of a plague, and I've seen very few better." },
        { id = "h_dd_scarlet", when = { killed = { name = "Scarlet", min = 40 } },
          text = "My deathstalkers count Scarlet dead the way the living count coins, and lately they keep finding your work along the Hearthglen road. Keep at it; every crusader in the dirt is one fewer at my wall." },
        { id = "o_pcwar", tags = { "news" }, when = { gossip = { topic = "peace", stance = "war" } }, text = "Apothecary Dithers says you'd sooner fight Chillwind than share a word with it. Hold that thought until Andorhal falls, and then we'll talk." },
        { id = "h_pt_forsaken", tags = { "news" }, when = { party = { race = "Scourge" }, faction = "Horde" },
          text = "You travel with {companion}, one of the Dark Lady's own, and that pleases me. The living fight the Scourge out of fear, but we fight it because we remember exactly what it did to us." },
        { id = "h_default", key = true,
          text = "High Executor Derrington. In Undercity they scheme over who sits nearest the throne, and here we scheme over who stays standing until morning, and I much prefer our kind of politics." },
        { id = "h_cauldrons", tags = { "news" }, when = { questActive = TODO_QUEST("The Scourge Cauldrons") },
          text = "Four cauldrons in the west spew plague for the Scourge, and Shadow Priestess Vandis has a plan for them. Do as she says, and whatever you do, don't ask her about the Light." },
        { id = "h_diversion", tags = { "news" }, when = { questActive = TODO_QUEST("Scarlet Diversions") },
          text = "The Crusade's camped between Felstone Field and Dalson's Tears, so burn their command tent and plant this Scourge banner in the ashes. Let the dead and the zealots wear each other out for a change." },
        { id = "h_diverted", when = { questRecent = { TODO_QUEST("Scarlet Diversions"), days = 3 } },
          text = "My scout reports that the Crusade took the bait, and they're hunting ghouls with tremendous enthusiasm. I very nearly admire them for it." },
        { id = "h_towers", tags = { "news" }, when = { questActive = TODO_QUEST("All Along the Watchtowers") },
          text = "Andorhal's towers direct their troops, so mark each of them with the beacon. We have one torch and five charges, and I'm told the charges are not refundable." },
        { id = "h_araj", tags = { "news" }, when = { questActive = TODO_QUEST("Alas, Andorhal") },
          text = "Araj the Summoner is a lich, and he sits at the heart of Andorhal. Take allies, take his phylactery, and take your time dying if you must, only not before he does." },
        { id = "h_cl_strat", tags = { "news" }, when = { cleared = "Stratholme", faction = "Horde" },
          text = "Stratholme's lost its masters, I hear, and the dead beyond my wall have been shuffling about all morning as if somebody forgot to give them orders. I'll take confusion over discipline in the enemy, and I'm told I've you to thank for it." },
        { id = "h_araj_dead", when = { questDone = TODO_QUEST("Alas, Andorhal") },
          text = "Araj is destroyed, and the Dark Lady will be told it was the Bulwark's doing. You'll be mentioned too, briefly, which is how glory works in Undercity." },
        { id = "h_living", when = { metBefore = true },
          text = "Our living allies eat three times a day and expect thanks for it. I don't mind, really, since it reminds me what we're guarding." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" },
          text = "A mage of the Horde, and welcome, {class}. Kel'Thuzad was a magus of the Kirin Tor before he taught the Scourge its craft, so you'll forgive me if I watch what you study." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" },
          text = "A warrior of the Horde, and a sound one by the look of that shield. The Deathguard can hold a wall, {class}, but they can't take Andorhal without someone who enjoys the charge." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" },
          text = "A hunter. The beasts west of here are plagued to the marrow, {class}, so whatever you skin out there, don't eat it, and don't sell it to anyone you like." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID", faction = "Horde" }, text = "A tauren druid in the Bulwark. The land beyond the wall is dead, druid, and I doubt even your Earth Mother can do much about it." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman at the Bulwark. Tell me quickly whether the spirits still answer you this far north, {class}, because I've had orcs come back from Andorhal swearing the earth had gone deaf." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A paladin of the Forsaken, at the Bulwark. In Undercity they whisper about whether your kind can be trusted, and out here I only ask whether you'll still be standing at dawn." },
      },
      again = {
        { id = "h_again", text = "Something else? Make it useful, and make it quick." },
        { id = "h_again2", text = "The wall can spare me for another minute." },
      },
      choices = {
        { text = "Northridge burned. Was it worth it?", next = "dd_termites", when = { questDone = TODO_QUEST("A Plague Upon Thee") } },
        { text = "How do you fight two enemies with one wall?", next = "play", when = { questBefore = TODO_QUEST("Mission Accomplished!") } },
        { text = "The Bulwark looks thrown together from rubble.", next = "wall" },
        { text = "What's to be done about Andorhal?", next = "andorhal" },
        { text = "You don't think much of Undercity's politics.", next = "politics" },
        { text = "We both serve the Dark Lady, Executor.", next = "forsaken", when = { race = "Scourge" } },
        { text = "The Forsaken seem to trust the living here, for now.", next = "living", when = { race = { "Orc", "Tauren", "Troll" } } },
        { text = "Our warlocks could turn the dead on the Crusade, Executor.", next = "x_warlock", when = { class = "WARLOCK" } },
        { text = "I prefer a knife in the dark to a banner.", next = "x_rogue", when = { class = "ROGUE" } },
        { text = "Do you hold every mage to account for Kel'Thuzad?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "You look like you could use another blade, Executor.", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "What do the plagued beasts tell you about Andorhal?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "The Plaguelands need healing, High Executor.", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "What did your orcs hear from the earth at Andorhal, High Executor?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Do they really whisper about paladins in the Undercity, High Executor?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I've come back from Stratholme, High Executor.", next = "xcl_strat", when = { cleared = "Stratholme", faction = "Horde" } },
        { text = "Do the Forsaken fight the Scourge differently?", next = "xpt_forsaken", when = { party = { race = "Scourge" }, faction = "Horde" } },
        { text = "Send me east.", next = "END", fx = { affinity = 1, standing = { bulwark = 1 } } },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Every living one, and a few dead ones too, for more than a few of the cultists who poisoned these fields learned their letters in Dalaran's libraries. Burn the Scourge out of Andorhal and I'll forget where you studied, on my word as executor." } },
      choices = {
        { text = "Hold me to account. I'll answer with fire.", next = "BACK", reply = "Good. Fire is the only apology Dalaran owes us that I'll accept.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A mage's teachers don't decide the mage's sins.", next = "BACK", reply = "No, but they taught the cultists their letters, and I'll hold that against them a while yet. Burn Andorhal and we'll talk again.", fx = { align = { order = -1 } } },
        { text = "Let's speak of the Bulwark instead.", next = "BACK" },
      },
    },
    play = {
      big = true,
      lines = {
        { id = "p_default", text = "With arithmetic, and not very well. I have one wall and not nearly enough soldiers for two wars. The Crusade would kill every Forsaken and the Scourge would kill everything, so while they're busy killing each other, they aren't killing us." },
      },
      choices = {
        { text = "Clever.", next = "BACK", reply = "It is, and it keeps my soldiers on the wall instead of in the ground.", fx = { affinity = 2, align = { honor = -1 } } },
        { text = "Waiting for your enemies to kill each other is a coward's game.", next = "BACK", reply = "Coward's game or not, I've two enemies and one wall. Come back when you've a better plan.", fx = { affinity = -1, align = { honor = 1 } } },
        { text = "There's no honor in it.", next = "honor" },
      },
    },
    honor = {
      lines = {
        { id = "ho_default", text = "Honor, yes, I remember it well enough. I had plenty of it when I was alive and losing, and I've since found I much prefer winning." },
      },
      choices = {
        { text = "Winning suits you, then. I'll not argue.", next = "BACK", reply = "It does, and you'll find it suits most of us, given a few defeats first.", fx = { align = { honor = 1 } } },
        { text = "I'll keep mine, all the same.", next = "BACK", reply = "Keep it, then, and keep it on the wall where it's useful. I'll keep winning.", fx = { align = { honor = 1 }, trait = { stubborn = 1 } } },
      },
    },
    wall = {
      lines = {
        { id = "w_default", text = "When the capital fell, its survivors fled here, to a camp Uther's followers had built, and now it's our wall of debris, enough to keep the mindless dead out of Tirisfal. It wouldn't stop an army, of course, which is what we're for." },
      },
      choices = {
        { text = "Uther's camp?", next = "wall_uther" },
        { text = "Then I'll help hold it.", next = "BACK", fx = { affinity = 2, standing = { bulwark = 1 } } },
        { text = "Does the Argent officer here answer to you?", next = "op_argent_dawn" },
      },
    },
    wall_uther = {
      lines = {
        { id = "wu_default", text = "The living gathered here once under the Lightbringer's banner, and some of them are still here, after a fashion, standing on the other side of the gate. I find that history has a sense of humor, if not a kind one." },
      },
      choices = {
        { text = "That's grim.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    andorhal = {
      lines = {
        { id = "a_default", text = "Andorhal is where the Scourge gathers its strength in the west, under a lich who once ran the Scholomance. Break that city and the farms beyond it are ours to take back, for the Dark Lady.", fx = { learn = { "andorhal" } } },
      },
      choices = {
        { text = "Tell me about the lich.", next = "andorhal_araj" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    andorhal_araj = {
      lines = {
        { id = "aa_default", text = "Araj the Summoner keeps his life bound up in a phylactery, as liches do, so bring me that along with the news of his death. I'll rest easier with it in my hands than in his." },
      },
      choices = {
        { text = "I'll bring the phylactery.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    politics = {
      lines = {
        { id = "po_default", text = "In the Royal Quarter they count favors, and here we count arrows, and I know which sum keeps Tirisfal safe. Let them have their whispering, so long as they keep sending me supplies." },
      },
      choices = {
        { text = "They'd hear that as disloyalty.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "Can we turn to something else?", next = "BACK", fx = { affinity = 1 } },
      },
    },
    forsaken = {
      lines = {
        { id = "fo_default", text = "We do, and she freed us both from the same master, so I'll expect more of you than of the living. The Scourge out there was us, once, and they'd make us theirs again given half a chance." },
      },
      choices = {
        { text = "Never again.", next = "BACK", fx = { affinity = 2, standing = { bulwark = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    living = {
      lines = {
        { id = "li_default", text = "Trust is a large word for such a small wall. Your people fight out there beside mine and die beside them too, and for now that's all the trust either of us needs." },
      },
      choices = {
        { text = "That will do.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_warlock = {
      lines = {
        { id = "xw_default", text = "They could, and some of them are already trying, which pleases me rather more than it pleases the Dawn's officers at the gate. I care what works, warlock; bring me a demon that will burn a Scarlet camp, and I'll find it a place on the wall." },
      },
      choices = {
        { text = "Then I'll set the Crusade burning, and listen to them scream.", next = "BACK", reply = "Good. Bring me the ashes of a Scarlet camp and I'll buy you a drink you can't taste.", fx = { affinity = 2, align = { honor = -1 } } },
        { text = "Some weapons cost more than they're worth, Executor.", next = "BACK", reply = "Some do, and the Dawn would agree with you. I'll judge the cost after the camp is ash.", fx = { affinity = -1, align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    x_rogue = {
      lines = {
        { id = "xr_default", text = "So do I, and so does the Dark Lady, whatever the politicians in Undercity like to pretend. Set the Crusade and the Scourge at each other's throats and walk away clean, and you'll have done more for this wall than a regiment." },
        { id = "xr_stalker", when = { origin = "forsaken_deathstalker_recruit" }, text = "A deathstalker, or near enough to one. Good, because the Bulwark has too many soldiers and nowhere near enough knives." },
      },
      choices = {
        { text = "Let them kill each other. I'll watch from the trees.", next = "BACK", reply = "Exactly that, and I'll want a report from the trees. Well done.", fx = { affinity = 2, align = { honor = -1 } } },
        { text = "I'd rather face them than trick them.", next = "BACK", reply = "Then face them, and I'll send someone to fetch what's left. Tricks keep more of my soldiers alive.", fx = { affinity = -1, align = { honor = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "It's a wall of junk and timber, and you've the sense to see what it's holding back. I don't hear that often, and I'll not pretend it's unwelcome." },
        { id = "s2", text = "The court sends me orders and the Scourge sends me corpses, so a kind word makes a change from both. Well said; now don't spoil it." },
      },
      fail = {
        { id = "f1", text = "Flattery belongs in the Royal Quarter, where they've the leisure for it. Out here I count who's still standing at dawn, and pretty words have never once been among them." },
        { id = "f2", text = "You want something, and you thought to grease the hinge first. I'd have respected you more if you'd simply asked." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "You've a tongue on you, and you'd need one to last out here. Keep it sharp, because the Plaguelands have dulled better." },
        { id = "s2", text = "I've had ghouls show me more respect, though none of them were half as entertaining. You've nerve, and nerve is what I'm shortest of on this wall." },
      },
      fail = {
        { id = "f1", text = "I buried my patience some while ago, and you've just gone digging for it. Mock the Bulwark again and you can sleep on the far side of the gate tonight." },
        { id = "f2", text = "My soldiers hold this line every night while you find it amusing. Watch your mouth, or go and practise your wit on the dead in Felstone Field." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "You've the look of someone who'd go through me if I stood in the way. I've no wish to test it, since I need every fighter I can get pointed east." },
        { id = "s2", text = "That's a cold stare, and I've stood opposite the Scourge often enough to know a real one. Fair enough; say your piece, and I'll listen." },
      },
      fail = {
        { id = "f1", text = "There are more dead beyond that gate than anyone has counted, and every one of them means me harm. If you want to frighten me, you'll have to wait your turn." },
        { id = "f2", text = "Lean on me again and I'll have the Deathguard walk you through the gate at dusk, unarmed. We'll see who is frightened then." },
      },
    },
  },
  confides = {
    { id = "cnf_1", text = "The Scourge always tests the wall just before dawn, so the Deathguard double the watch for the last hour of the night." },
    { id = "cnf_2", text = "Alexi Barov has been quietly selling his family's old Caer Darrow papers to anyone who'll pay, and some of them are forgeries." },
    { id = "cnf_3", text = "There's an old cellar under the Bulwark's south tower where the living defenders hid their last stores, and some of the casks are still good." },
  },
  blurts = {
    { id = "bl1", text = "The lich in Andorhal is Araj the Summoner, and the dead in that town rise at his word. Kill him and take what he carries, and the whole west breathes easier." },
    { id = "bl2", text = "Alexi Barov plays the loyal Forsaken on my wall, but his family sold Caer Darrow to the Cult of the Damned. He wants the deeds back, and so does his brother at Chillwind." },
    { id = "bl3", text = "Vandis and Dithers can sour the plague cauldrons on the farms, but the Cult sets a cauldron lord over each one, and he carries the key. Kill the keeper first, or you'll get nowhere near the cauldron." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "I think you're still standing at dawn more often than most, {name}, and that's the only measure that counts on this wall. I've stopped expecting to lose you, which is as warm as I get." },
      { id = "rg_earned", when = { fondness = "earned" }, text = "You've gone past the wall for me and come back with what I asked, every time. The Deathguard have started saving you a place on the parapet, and they don't do that for politicians." },
      { id = "rg_tone", when = { fondness = "tone" }, text = "You say what you mean and leave the flourishes in the Undercity, where they belong. Out here that's a kindness, and I notice it." },
      { id = "rg_al_cunning", when = { alignment = { axis = "honor", max = -30 } }, text = "You understand that winning matters more than winning prettily. The Crusade could learn from you, and so could half the Dark Lady's court." },
      { id = "rg_al_honor", when = { alignment = { axis = "honor", min = 30 } }, text = "You fight fair, which out here is a luxury, and you've somehow survived it. I'll not argue with results, though I'd sleep easier if you cheated a little." },
    },
    confide = {
      { id = "cf_1", text = "The court sends me letters about protocol while the Scourge sends me ghouls by the hundred. I answer the ghouls first and the letters never, and so far nobody's noticed." },
      { id = "cf_2", text = "I set the Crusade and the Scourge on each other whenever I can manage it. Every zealot who dies at Hearthglen's gate is one I don't have to spend a soldier on." },
    },
    trust = {
      { id = "tr_1", text = "Trust the Deathguard on the wall, who've held it every night without one complaint worth hearing. Trust Vandis with the cauldrons and Dithers with anything that bubbles." },
      { id = "tr_2", text = "Trust Alexi Barov to want his family's deeds back more than anything else in this world. Everything he does makes sense once you remember that." },
      { id = "tr_living", when = { faction = "Horde" }, text = "Trust the orcs who stand beside my Deathguard, because they eat like wolves and fight like them too. A hungry ally tells you plainly what he wants." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the plague cauldrons on the farms, and kill their keepers before you go near them. The air around those things will rot you faster than any ghoul." },
      { id = "wo_2", text = "Watch Andorhal, where Araj raises the dead faster than we can burn them. Never go in with fewer friends than you'd want at your funeral." },
      { id = "wo_3", text = "Watch the Scarlet riders from Hearthglen, who'd sooner burn a Forsaken than a Scourge. They patrol the north road in pairs, and one of the pair always runs for help." },
    },
    worries = {
      { id = "wy_1", text = "That the Undercity will forget this wall exists until the night it falls. I've asked for more soldiers three times, and the court sent me a herald." },
      { id = "wy_2", text = "That Kel'Thuzad will turn west in earnest one day. We hold against what he sends us now, but he isn't sending us his best, not yet." },
    },
    hopes = {
      { id = "hp_1", text = "I hope to see Andorhal burned clean and the west handed back to the Dark Lady field by field. After that, I'd like one quiet night on this wall." },
      { id = "hp_2", text = "I hope to outlast every courtier who ever sneered at the Bulwark, and then to send them a polite letter about it." },
    },
    favor = {
      { id = "fv_1", text = "Burn whatever you kill out there, and tell me what you saw before you burn it. Every scrap of news from past the wall is worth more than a dead ghoul." },
      { id = "fv_2", text = "If you go to the Undercity, tell anyone who'll listen that the Bulwark still holds, and that it won't hold forever on promises." },
    },
    friendship = {
      { id = "fr_1", text = "I don't make friends on this wall, because the wall takes them. You've lasted, though, and I've started counting on you, which is as close as I come." },
      { id = "fr_earned", when = { fondness = { best = "earned" } }, text = "You've held this wall beside my Deathguard and bled with them. That's a friend, by the only measure I keep." },
      { id = "fr_al_cunning", when = { alignment = { axis = "honor", max = -30 } }, text = "You think like a tactician and you don't waste time on glory. If I'm to call anyone friend, it ought to be someone who'd win the war rather than die gloriously in it." },
    },
    never_told = {
      { id = "nt_1", text = "I was a minor lord of Lordaeron before the plague, and I'd only ever held a sword for show. Everything I know about war, I learned on this wall after I died." },
      { id = "nt_2", text = "The survivors who held the Bulwark before us were still alive when I first came here, and I couldn't save them. I keep their names in a drawer in my desk, and I read them on the bad nights." },
    },
    grievance = {
      { id = "gv1", text = "You cost me time, and time on this wall is counted in the living who can still be saved. I don't waste it on people who don't pull their weight." },
      { id = "gv_tone_p", when = { grudge = "tone", tone = "polite" }, text = "You dress up every request like a courtier in the Royal Quarter. This is the Bulwark, and out here we say what we mean or we die." },
      { id = "gv_enemy", when = { grudge = "enemy" }, text = "You're Alliance, inside a Forsaken fort on the edge of the Plaguelands. I'll use you if the Scourge comes over the wall, but I won't pretend to like it." },
      { id = "gv_town", when = { grudge = "town" }, text = "The Deathguard on this wall trust each other with their unlives, and none of them trust you. I've learned to listen when they agree." },
    },
    amends = {
      { id = "am1", text = "Go out past the wall, kill something that needs killing and burn it. Do that enough times, and we'll call it even." },
      { id = "am_town", when = { grudge = "town" }, text = "Earn the wall's trust one night at a time. The Deathguard remember who stood with them." },
    },
    spite = {
      { id = "sp1", text = "I think you'd run from the first ghoul over the wall and call it a strategic withdrawal. I've seen your kind before, and I've buried what was left of them." },
      { id = "sp_enemy", when = { grudge = "enemy" }, text = "I think the Alliance sends people like you to look at our defences, and I think you've seen too much already. Leave by the gate while it's still open." },
    },
    knows = {
      { id = "tp_knows", text = "Everything that comes over this wall crosses my desk first, and I remember all of it. Ask about these, and keep it useful." },
    },
    background = { { id = "tp_ba", text = "I died, I rose, and the Dark Lady gave me back my mind and a wall to hold. The rest isn't your concern." } },
    advice = { { id = "tp_ad", text = "Burn whatever you kill out there, if you've the time. The Scourge wastes nothing, and neither should you." } },
    andorhal = { { id = "tp_andorhal", text = "That's where the Scourge gathers in the west, under a lich, and if we break it, the west is ours to reclaim for the Dark Lady.", next = "andorhal" }, { id = "tp_andorhal2", text = "It's east of the wall, and it's the one place I'd send my best and expect to lose some." } },
    scarlet_crusade = { { id = "tp_scarlet", text = "They're fanatics from Hearthglen, and useful fanatics, when they're pointed the right way." } },
    plague_cauldrons = { { id = "tp_cauldrons", text = "The cauldrons are the Lich King's breath on the land, and Shadow Priestess Vandis and Apothecary Dithers mean to sour it." } },
    scourge = {
      { id = "tp_scourge", text = "The Scourge sits east of this wall in numbers no one has bothered to count, because the count would only frighten the living. We hold the Bulwark against it every night, and we'll hold it tomorrow." },
      { id = "tp_scourge2", when = { race = "Scourge" }, text = "You know what's out there, because you marched with it. Each one we put down is one less voice you'll hear in your sleep, if you slept." },
    },
    forsaken = { { id = "tp_forsaken", text = "The Forsaken are the only people in Lordaeron who can stand on this line without flinching, because we've already died once and found it overrated. The Dark Lady knows it, and so does every orc who's served here." } },
    sylvanas = { { id = "tp_sylvanas", text = "The Dark Lady sends me soldiers and supplies, and she leaves me to hold the line as I see fit. The court in the Undercity can play its games, and I'll keep the Scourge out of their drawing rooms." } },
    kelthuzad = { { id = "tp_kelthuzad", text = "Kel'Thuzad holds the east from his necropolis and sends his liches west to Andorhal and Caer Darrow. When the Dark Lady turns her armies on him, I mean the Bulwark to be the first gate they march through." } },
    thrall = {
      { id = "tp_thrall", text = "The Warchief's orcs stand on this wall beside my Deathguard, and they've never once broken. I don't care much for his politics, but I'll gladly take his soldiers." },
      { id = "tp_thrall2", when = { faction = "Horde" }, text = "Your Warchief sends good fighters here, and they eat more than I'd like. I'll take a hungry ally over a full enemy every time." },
    },
    stratholme = { { id = "tp_stratholme", text = "Stratholme is the Scourge's crown in the east, and the Crusade wastes its zealots on the gates. I'd let them keep at it, since every Crusader who dies there is one I won't have to kill myself." } },
    lordaeron = { { id = "tp_lordaeron", text = "The Bulwark was the last refuge of the capital's survivors, and they held here until they couldn't. We hold it now, for different reasons." } },
    _none = { { id = "tp_none", text = "Does it come over the wall? If not, take it to Undercity, where they have time for such things." } },
    _gated = {
      { id = "gt1", text = "That's my own business, and I don't hand it to people I haven't seen fight. Come back through that gate a few more times and ask again." },
      { id = "gt2", text = "I'll not speak of that to you, not yet. Trust is rationed on this wall, the same as everything else." },
    },
  },
}

P:NPC {
  key = "vandis", id = TODO_NPC("Shadow Priestess Vandis"), name = "Shadow Priestess Vandis",
  bible = "bibles/westernplaguelands.md", role = "questgiver", tier = "quest",
  communities = { "bulwark" }, temper = { "sharp" }, values = { "practical", "faithless" },
  notices = { "class", "race", "lock_shadow" },

  impression = {
    first = "I'm fairly sure she was counting my fingers while we talked.",
    third = "{name} met Shadow Priestess Vandis at the Bulwark, who means to turn the plague cauldrons against their makers.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back from the farms, and with something foul, I hope. You've a good eye for rot, and I'm always pleased to see you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Speak, and be quick. I'm counting your fingers again, out of habit, and I don't much care for what I find." },
    { id = "g_dry", text = "Speak, I'm listening, though I'm also counting your fingers, out of habit." },
    { id = "g_back", when = { metBefore = true }, text = "Back from the farms, are you? I hope you've brought me something foul." },
    { id = "g_xchapel", when = { origin = "forsaken_chapel_priest" }, text = "You preached the Light in some chapel out here once, didn't you? The farms past this wall heard sermons like yours every Sunday before they turned, and I'd find that funny if I still found anything funny." },
    { id = "g_away", when = { away = 14 }, text = "You've been gone {away} and still came back with all your fingers, which I've counted. Speak." },
    { id = "g_word_scared", when = { word = "intimidated" }, text = "I hear you frightened someone at the Bulwark. How refreshing, since most of us here are long past being frightened by anything." },
    { id = "g_word_deceived", when = { word = "deceived" }, text = "Someone here was taken in by your tongue, I'm told. I'd admire it more if I weren't listening so carefully now." },
  },

  notice = {
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "Another priest, holy or shadow, and don't bother telling me which. Out there they both kill ghouls, and that's the only sermon I believe in." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren, praying to the Earth Mother at the edge of the Plaguelands. She isn't listening here, I'm afraid, and neither is anything else." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "Your shadow sits on you differently than mine sits on me, {class}. I grew mine in the dark of my own grave, and yours was lent to you by something that will want it back." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "It turned from me first, and from every soul in Lordaeron when the plague came. You went back to it, and I find that either very brave or very foolish. I haven't decided which, though I'll grant it takes nerve." } },
      choices = {
        { text = "It didn't turn from us. We have to reach for it.", next = "BACK", reply = "Reach, then, and tell me what you find. I reached once and came back empty.", fx = { align = { light = 1 } } },
        { text = "Perhaps you're right, and I'm only stubborn.", next = "BACK", reply = "Stubborn's no sin, {class}, not out here. It's kept me on this wall longer than faith ever did.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "The apothecaries mean to turn the plague back on the Scourge, which seems fitting to me. Your Earth Mother might not approve, but your Earth Mother isn't standing at the Bulwark, watching the dead walk the fields." } },
      choices = {
        { text = "Turn it on them. The Scourge earned the plague.", next = "BACK", reply = "It did, and I'd like to see it choke on its own poison. Let the apothecaries brew.", fx = { align = { light = -1 } } },
        { text = "Plague has no masters. Don't trust it to choose.", next = "BACK", reply = "It hasn't so far, I'll grant you. I'll keep a close eye on the apothecaries, for once.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "It mends you well enough to stand and fight, which is all the Light ever promised a soldier anyway. It simply doesn't pretend to love you while it does it." } },
      choices = {
        { text = "Given the choice, I'll take the Light's kind of healing.", next = "BACK", reply = "Then take it, if it comes. I'll take what works and spare you the sermon.", fx = { align = { light = 1 } } },
        { text = "I don't need love from my healer, only my feet under me.", next = "BACK", reply = "Good. My healing will do exactly that, and nothing more, which is all a soldier needs.", fx = { align = { light = -1 } } },
        { text = "Back to the samples, then.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "I've opened three wolves from Felstone Field on that table, and their blood was thicker than tar. Bring me a sample from each cauldron instead, and the apothecaries will learn more in an hour than I learned in a week of cutting." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "I've opened three wolves from Felstone Field on that table, and their blood was thicker than tar. Bring me a sample from each cauldron instead, and the apothecaries will learn more in an hour than I learned in a week of cutting. {pet} stays outside my tent, {class}." },
      },
      choices = {
        { text = "Then I'll put the sick ones down quickly and spare them that.", next = "BACK", reply = "Kind of you, and they'd thank you if they could. Quick is the only mercy left for them.", fx = { align = { light = 1 } } },
        { text = "A wolf on your table teaches more than a dead one. Cut on.", next = "BACK", reply = "Cut on, then, and I'll take notes. Bring me the cauldron samples while you're out.", fx = { align = { light = -1 } } },
        { text = "I want to ask about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Not directly, or the Cult would have been washed out of Andorhal long ago. But the water spirits run under every field in the west, and Apothecary Dithers thinks the counter agent spreads further if it's poured where they still move. If you can find such a place, tell me, and I'll send the next sample there." } },
      choices = {
        { text = "I'll find where the water still runs clean.", next = "BACK", reply = "Dithers can't manage that much, and I'll make sure he knows you did.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Pour it anywhere. The spirits can sort it out.", next = "BACK", reply = "The spirits might not, and the Dawn would hear of it. Mind where you pour, {class}.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else, priestess.", next = "BACK" },
      },
    },
    dd_deaths = {
      lines = {
        { id = "dd_deaths_1",
          text = "Every death leaves a mark, if you know where to look, and I have had some practice looking. The spirit healers send you back, and each time a little less of the warmth comes with you." },
        { id = "dd_deaths_2",
          text = "I don't say it to frighten you. Most of us in the Bulwark died only once and had no say in the matter, so you'll understand if we find your carelessness a little indulgent." },
      },
      choices = {
        { text = "Death's just a road. I'll walk it as often as I need.", next = "BACK", fx = { align = { light = -1 } } },
        { text = "I'd rather not lose any more of myself. I'll be careful.", next = "BACK", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind, Priestess.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_deaths", when = { deaths = { min = 10 } },
          text = "You've crossed the threshold more than a few times, haven't you? I can smell the grave on you, and it suits you better than you'd think." },
        { id = "h_default", key = true,
          text = "Shadow Priestess Vandis. Bring me a sample from each of the four cauldrons and the apothecaries will turn the plague on its makers, which is all the miracle we're likely to get." },
        { id = "h_sample", tags = { "news" }, when = { questActive = TODO_QUEST("Return to the Bulwark") },
          text = "You have a bottle, so hand it over carefully. Apothecary Dithers will have it opened, sniffed and argued with before you've found somewhere to sit." },
        { id = "h_returned", when = { questRecent = { TODO_QUEST("Return to the Bulwark"), days = 2 } },
          text = "Dithers is pleased with your sample, and he actually hummed. I've never heard him hum before, and I found it rather unsettling." },
        { id = "h_faith", when = { metBefore = true },
          text = "When I was alive I prayed to the Light, and once it answered me. When I died I prayed again and heard nothing, so I learned to stop asking and start taking." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" },
          text = "A warlock, and the candle in this tent gutters toward you like an old friend. Sit, {class}, for you're the first visitor today who doesn't flinch at me." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" },
          text = "A mage, and still in possession of all ten fingers, I see. The cauldrons hate fire, {class}, so you may be more useful to me than most of the volunteers." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" },
          text = "You came in without a sound, {class}, which is either good training or very bad manners. Here, the two are often the same thing." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" },
          text = "A warrior. You'll bleed on my floor and expect me to mend it, {class}, which I will, though the shadow mends rougher than the Light ever did." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" },
          text = "A hunter. The beasts that drink near the cauldrons die slowly, {class}, and I've wondered whether that's what the samples would do to us." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID", faction = "Horde" }, text = "A tauren druid. You'll find the earth here sick beyond anything you've known, but the Forgotten Shadow has seen sickness before, and we've learned to use it." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman. You'll find the elements sullen out here, {class}, for the cauldrons have soured the very air, and I suspect the spirits like it even less than I do." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A paladin. I prayed to the Light once, as earnestly as you do, and it let me die all the same, so forgive me if I watch you the way I watch the cauldrons." },
      },
      again = {
        { id = "h_again", text = "Is there more? Ask it, then, I've samples waiting." },
        { id = "h_again2", text = "Still curious? It won't save you out there, but go on." },
      },
      choices = {
        { text = "You can tell how often I've died?", next = "dd_deaths", when = { deaths = { min = 10 } } },
        { text = "Why shadow, not the Light?", next = "shadow" },
        { text = "How do the samples help?", next = "samples" },
        { text = "Derrington seems a hard commander.", next = "derrington" },
        { text = "I'm a priest too. Does the shadow cost much?", next = "priest", when = { class = "PRIEST" } },
        { text = "The Earth Mother's light isn't like yours.", next = "x_tauren", when = { race = "Tauren" } },
        { text = "Shadow and fel make good allies, priestess.", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Fire alone could destroy the cauldrons.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "I'd rather fetch the samples quietly.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Will your shadow mend a soldier as well as the Light?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "You must have studied what the cauldrons do to beasts.", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Should we turn the plague on its makers?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Can the elements help cleanse the cauldrons, priestess?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Why did you turn from the Light, Shadow Priestess?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I'll fetch your samples.", next = "END", fx = { affinity = 1, standing = { bulwark = 1 }, learn = { "plague_cauldrons" } } },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "I would rather you fetched them at all; most volunteers come back with excuses. The cauldron guardians watch the front of each pot, so a careful thief who comes in from behind and fills a vial will spare the Bulwark a long week of burying." } },
      choices = {
        { text = "No glory in sneaking, but it works.", next = "BACK", reply = "It does, and the Society won't ask how you got the vials. Neither will I.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I'd rather cut the guardians down in the open.", next = "BACK", reply = "All at once, then, and I'll have to send someone to collect you. Suit yourself.", fx = { align = { honor = 1 } } },
        { text = "Understood. Let's talk of something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Fire would scatter the plague on the wind, and the Bulwark would breathe it by morning. No, we need the samples and the apothecaries' patience, and then we turn the brew back on the Scourge and let it choke on what it made." } },
      choices = {
        { text = "Then fire waits. Patience kills more cleanly.", next = "BACK", reply = "Good. Derrington says the agent's three days off, and I'd rather wait three days than breathe that smoke for a month.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Burn them anyway. I won't wait on apothecaries.", next = "BACK", reply = "Derrington will hear of it when the wind turns. Burn far from the wall, at least.", fx = { align = { order = -1 } } },
        { text = "Very well. Something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Good allies and poor friends, as anyone in this ruined kingdom could tell you. The Scourge was built on bargains with darker things than yours, so use your demons on the cauldron guards, {class}, and keep your own bargains small." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Good allies and poor friends, and yours is watching me as though it knows which of the two it means to be. The Scourge was built on bargains with darker things, so use {pet} on the cauldron guards, {class}, and keep your own bargains small." },
      },
      choices = {
        { text = "Small bargains are wise. I won't be another Kel'Thuzad.", next = "BACK", reply = "Good. Kel'Thuzad started small too, but he never knew when to stop.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Power comes from large bargains. I'll take what I need.", next = "BACK", reply = "Then I'll be watching what you take, warlock, because so did the Cult of the Damned.", fx = { align = { light = -1 } } },
        { text = "I'll keep that in mind. Something else.", next = "BACK" },
      },
    },
    shadow = {
      big = true,
      lines = {
        { id = "s_default", text = "The Light chose who it would stay with when the plague came, and it wasn't us. The shadow doesn't choose; it's there for anyone willing to reach for it, and I reached." },
      },
      choices = {
        { text = "The Light may still answer you.", next = "faith", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Reaching works.", next = "BACK", reply = "It does, and nobody here will tell you otherwise. Keep reaching.", fx = { affinity = 2, align = { light = -1 } } },
      },
    },
    faith = {
      lines = {
        { id = "fa_default", text = "Perhaps it might, and perhaps the cauldrons will empty themselves out of shame. I've work to do in the meantime, and I don't intend to wait on either of them." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    samples = {
      lines = {
        { id = "sa_default", text = "Every cauldron brews its plague a little differently, so the apothecaries need a taste of each before they can spoil it. You kill the cauldron lord, take his key, fill the bottle, and we do the rest.", fx = { learn = { "plague_cauldrons" } } },
      },
      choices = {
        { text = "Who does the spoiling, then?", next = "dithers" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    dithers = {
      lines = {
        { id = "di_default", text = "Dithers does the spoiling, and the talking, and occasionally the singing. He's the best apothecary the Society could spare, and I suspect they were glad to spare him." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    derrington = {
      lines = {
        { id = "de_default", text = "He's clever and cold and he never wastes a soldier, which is rare in a commander, living or dead. I don't like him much, but I'd follow him." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    priest = {
      lines = {
        { id = "pr_default", text = "It costs exactly what you let it, and no more, whatever the priests in the cathedrals told you. Keep your wits and keep your purpose, and it'll serve you better than the Light ever served me." },
      },
      choices = {
        { text = "I still trust the Light.", next = "BACK", reply = "Then trust it, and I hope it serves you better than it served me. I'll be here when it doesn't.", fx = { align = { light = 1 } } },
        { text = "I'll remember that.", next = "BACK", reply = "Good. Remember it on the wall, when the Scourge comes over.", fx = { affinity = 1, align = { light = -1 } } },
      },
    },
    x_tauren = {
      lines = {
        { id = "xt_default", text = "Nobody's light is like mine, tauren, which is rather the point of shadow. Your Earth Mother hasn't come to the Plaguelands that I've noticed, so until she does, I'll keep using what works." },
      },
      choices = {
        { text = "She's here, in whatever's left of the land.", next = "BACK", reply = "Perhaps she is, and perhaps you'll find her for us. I'll keep what works until then.", fx = { affinity = -1, align = { light = 1 } } },
        { text = "Use what works, then. I won't judge.", next = "BACK", reply = "Thank you. That's more than most in the Bulwark ever say to a shadow priest.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "I listen more than I pray these days, and I hear plenty. These I'll speak to, if you're asking." },
    },
    background = { { id = "tp_ba", text = "I prayed to the Light when I was alive, and then I was dead, and now I'm a priestess of something that actually answers. That's all the story there is.", next = "shadow" } },
    advice = { { id = "tp_ad", text = "Don't pray aloud where the dead can hear you out there, for they've learned what the sound means." } },
    plague_cauldrons = { { id = "tp_cauldrons", text = "Kill the cauldron lord, take his key and fill a bottle, which is simple enough, if you don't count the dying." } },
    holy_light = {
      { id = "tp_holy_light", text = "The Light answered me once, when I was alive, and never again. I traded it for the shadow, and the shadow answers every time." },
      { id = "tp_holy_light2", when = { class = "PALADIN" }, text = "You carry the Light in a body it doesn't want, and it burns you for it. I'd call that devotion, if I believed in devotion anymore." },
    },
    forsaken = { { id = "tp_forsaken", text = "The Forsaken pray to no god, and I've found that freeing. A faith built on your own will can't be taken away by anyone but you." } },
    scourge = { { id = "tp_scourge", text = "The Scourge is hunger without a soul, and I've seen enough of it from this wall to know it never stops. I count fingers because the Scourge never does." } },
    sylvanas = { { id = "tp_sylvanas", text = "The Dark Lady is the only power I kneel to now, and she has never once asked me to pray. I find that a very great relief." } },
    _none = { { id = "tp_none", text = "I don't care to guess, so ask Derrington, who enjoys knowing things." } },
  },
}

P:NPC {
  key = "dithers", id = TODO_NPC("Apothecary Dithers"), name = "Apothecary Dithers",
  bible = "bibles/westernplaguelands.md", role = "questgiver", tier = "quest",
  communities = { "bulwark", "apothecarium" }, temper = { "jovial" }, values = { "curious", "morbid" },
  notices = { "craft", "race", "lock_shards" },

  impression = {
    first = "He forecasts the weather with an exposed knee and seems proud.",
    third = "{name} met Apothecary Dithers, the Royal Apothecary Society's cheerful chemist on loan to the Bulwark.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "My favourite courier returns! My knee says the weather's turning, and my heart says it's turning for the better now you're here." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Weather's turning, my knee says, and so is my mood. Please, be quick about whatever it is you need." },
    { id = "g_knee", text = "Weather's turning, my knee says so, or at least the bit of it that's still showing does." },
    { id = "g_back", when = { metBefore = true }, text = "My favorite courier! Don't tell the others, though I don't have any others, so don't tell them anyway." },
    { id = "g_xcult", when = { origin = "forsaken_cult_remnant" }, text = "Goodness, you were with the Cult of the Damned before you died? Then you'll have seen how they spoiled these farms, and I'd dearly like to pick your brain about it, purely for science, you understand." },
    { id = "g_away", when = { away = 14 }, text = "You've been away {away}, and my knee's been predicting your return the whole time, though it predicts rain just as often. Welcome back, courier!" },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "Goodness, you've come up in the world since we last spoke! I'll have to find you errands with sharper teeth." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "Someone on the wall was nearly cheerful after talking to you, which I'd have said was medically impossible. Do keep it up." },
  },

  notice = {
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy" },
      text = "An alchemist, how lovely, come and smell this! No? Very wise, though I can't smell much at all anymore, which in my line of work is a real advantage." },
    { id = "n_living", cat = "race", when = { race = { "Orc", "Troll", "Tauren" } },
      text = "Living, are you? Then don't lick anything out here, which I say to everyone, and which the living never listen to." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 10 } },
      text = "All those shards, and every one of them a soul with nowhere to go! I've been building my key out of bones, but I expect a soul would turn the lock far more willingly, if you ever found yourself with one to spare." },
  },

  start = "hello",
  nodes = {
    op_peace = {
      big = true,
      lines = {
        { id = "oppc_default", text = "Notes? With Arbington, their alchemist? Ha! He'd faint if I sent him so much as a postcard, though I'll confess his counter-agent's not half bad. Should the Forsaken and the Alliance work together out here against the Scourge, do you think?" },
      },
      choices = {
        { text = "The Scourge is everyone's enemy. Work with them.", next = "op_peace_r1", fx = { align = { honor = 1 }, opinion = { peace = "peace" } } },
        { text = "Never. They'd stab us the moment Andorhal falls.", next = "op_peace_r2", fx = { align = { honor = -1 }, trait = { stern = 1 }, opinion = { peace = "war" } } },
        { text = "They'll never work with us, so why bother asking?", next = "op_peace_r3", fx = { trait = { skeptical = 1 }, opinion = { peace = "hopeless" } }, when = { race = "Scourge" } },
        { text = "I'll stay out of that, Apothecary.", next = "BACK" },
      },
    },
    op_peace_r1 = {
      lines = { { id = "oppc_r1", text = "That's my view too, though I'd never say it near the High Executor. One sensible cauldron agent between us and Andorhal would be a lovely thing." } },
      choices = { { text = "I'd like to talk about something else, Apothecary.", next = "BACK" } },
    },
    op_peace_r2 = {
      lines = { { id = "oppc_r2", text = "Oh, very likely, but they'd stab us more politely with a better counter-agent. I'll keep my notes to myself, then." } },
      choices = { { text = "I have another question for you, Apothecary.", next = "BACK" } },
    },
    op_peace_r3 = {
      lines = { { id = "oppc_r3", text = "I would very much like to be standing there to see the look on Arbington's face, the day one of them finally says yes." } },
      choices = { { text = "Let me take this another way, Apothecary.", next = "BACK" } },
    },
    xcl_scholo = {
      big = true,
      lines = { { id = "xcl_scholo_default", text = "Splendid, splendid! The Society sent me out here to break the cauldrons, but between you and me, half the recipes in those cauldrons were first written down in Gandling's classrooms." } },
      choices = {
        { text = "Then the Society should seize his notes before the Cult does.", next = "BACK", reply = "Seize them, yes, before the Cult does, and before anyone else gets curious. Faranell will want them first.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Burn his recipes. Nobody should brew those again.", next = "BACK", reply = "Burn them? Every lovely, dreadful page? Oh, very well, but let me read them first.", fx = { align = { light = 1 } } },
        { text = "How do you know where the recipes came from?", next = "xcl_scholo2" },
      },
    },
    xcl_scholo2 = {
      lines = { { id = "xcl_scholo2_default", text = "The handwriting, mostly, for necromancers are terribly vain about their penmanship, and the same flourishes turn up on every scrap of cauldron notes I've ever pried loose. I keep a little collection of them, purely for reference, and I'd thank you not to mention it to Vandis." } },
      choices = {
        { text = "Your secret's safe with me, Apothecary.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "It might, which is the exciting part! The Light burns the plague and so does my agent, and if the two get along, the Bulwark could cleanse a cauldron twice as fast. If they don't, well, my knee says it'll rain tomorrow anyway, so we'd hardly notice the smoke." } },
      choices = {
        { text = "Then let's cleanse the cauldrons together, Light and alchemy.", next = "BACK", reply = "Splendid! Light and alchemy, hand in hand, and my knee will be the judge.", fx = { align = { light = 1 } } },
        { text = "The Light's too slow. Your agent will do the work.", next = "BACK", reply = "Very kind of you, though I'd not say that in front of the paladins. They've very sharp hammers.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Oh, very much so, for the herbs that survive the cauldrons come up twisted, and some of them glow faintly at night. They're useful, I'll admit, but I wouldn't want to eat them, and I'm already dead." } },
      choices = {
        { text = "Then burn them. Nothing that grows from plague is safe.", next = "BACK", reply = "Burn them? Oh, but they're so interesting, and some of them glow. I'll keep a few in a jar, very carefully.", fx = { align = { light = 1 } } },
        { text = "Use them. Strange doesn't mean useless.", next = "BACK", reply = "Exactly! Strange is just useful that hasn't been catalogued yet.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "It makes your heart beat as though it were trying to escape, which in my case it would have to restart first. Bring me the reagents and I'll brew you a bottle, though I'd recommend you drink it only once the ghouls are already close." } },
      choices = {
        { text = "I'll fight on my own strength and keep the potion for emergencies.", next = "BACK", reply = "Very sensible, very sensible indeed. Your heart will thank you, assuming it still beats.", fx = { align = { order = 1 } } },
        { text = "I'll drink it at the gate and charge whatever's waiting.", next = "BACK", reply = "Then I'll take notes from a safe distance, and do try to come back with all your limbs.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else, apothecary.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "It recovered, mostly, and it now forecasts rain better than my knee does. The beasts of the Plaguelands are a marvellous record of what the plague does, so if you shoot anything odd, I'll happily take it off your hands." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "It recovered, mostly, and it now forecasts rain better than my knee does. The beasts of the Plaguelands are a marvellous record of what the plague does, so if you shoot anything odd, I'll happily take it off your hands. Might I take the tiniest sample from {pet}, {class}?" },
      },
      choices = {
        { text = "Nothing I shoot goes in your jars. The beasts deserve better.", next = "BACK", reply = "Fair enough, fair enough, the beasts have suffered enough. I'll find my specimens elsewhere.", fx = { align = { light = 1 } } },
        { text = "Science needs specimens, and I've arrows to spare. I'll bring some.", next = "BACK", reply = "Splendid! Odd ones only, mind, the stranger the better.", fx = { align = { light = -1 } } },
        { text = "Let us talk of something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Not as such, because the Society frowns on freelance work, and Master Faranell frowns harder. But I'll admit that a few of my failed counter agents would make a splendid coating for a blade, and I've been meaning to find a field test that doesn't involve my knee." } },
      choices = {
        { text = "Keep your failures on the shelf. The Society knows best.", next = "BACK", reply = "It does, mostly, and Master Faranell more than most. I'll leave them on the shelf, then.", fx = { align = { order = 1 } } },
        { text = "Lend me a failed batch. I'll run your field test.", next = "BACK", reply = "Splendid! Do take notes, and don't tell Master Faranell.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I'd like to talk about something else, Apothecary.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "One did, once, and she was very kind about it, but it turns out the Light doesn't care for dead joints, and the shadow just makes them ache in a more interesting way. I've decided the knee is a scholarly matter now, and I take notes on it every morning, which is more than most priests do for their patients." } },
      choices = {
        { text = "Let me try anyway. A dead knee hasn't much left to lose.", next = "BACK", reply = "Very kind of you, and I'll write down whatever happens. Science thanks you, and so does my knee.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Keep your notes, Apothecary. Shadow's no friend to bone.", next = "BACK", reply = "Quite right, quite right, and I'll keep my notes. The knee remains a scholarly matter.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind, Apothecary.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Interview it, rather, for it's the most successful thing ever made in Lordaeron, and nobody's asked it a single civil question. Don't look so cross, {class}; I mean to kill it, I only want to understand it first, which is the Society's way and, I suspect, a little bit yours." } },
      choices = {
        { text = "Understand it, then end it. That's a sound plan.", next = "BACK", reply = "Exactly my thinking! Understanding first, ending second, and both done thoroughly.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Some things should be killed, not understood, Apothecary.", next = "BACK", reply = "Some things, yes, but this one's so very well made. Very well, I'll kill it quickly and wonder later.", fx = { align = { order = -1 } } },
        { text = "I have another question for you, Apothecary.", next = "BACK" },
      },
    },
    dd_felstone = {
      lines = {
        { id = "dd_felstone_1",
          text = "Beautifully, mostly. The grain round the field went grey and the rats stopped breeding, which tells me the plague's broken, though I'll admit the grass didn't care for it either." },
        { id = "dd_felstone_2",
          text = "Undercity sends me a letter asking whether the agent could be turned the other way, to make a plague instead of cure one. I always lose those letters, you understand, at least until someone asks twice." },
      },
      choices = {
        { text = "Turning it into a weapon would win the war.", next = "BACK", fx = { align = { light = -1 } } },
        { text = "Keep losing those letters, Apothecary.", next = "BACK", fx = { align = { light = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_felstone", when = { questDone = TODO_QUEST("Target: Felstone Field") },
          text = "The Felstone cauldron is spent, and Vandis says it was your hand that tipped the agent in! My knee was aching all afternoon, which I'm choosing to take as a sign of approval." },
        { id = "h_default", key = true,
          text = "Apothecary Dithers, of the Royal Apothecary Society, on loan to the Bulwark. I make the counter agent for the cauldrons and sell the quickener, and I'm building a key to the Scholomance out of bones, so it's a busy sort of afterlife." },
        { id = "h_fragments", tags = { "news" }, when = { questActive = TODO_QUEST("Skeletal Fragments") },
          text = "Skeletal fragments, please, and the sturdier the better. Andorhal's skeletons are lovely and dense, but don't tell them I said so." },
        { id = "h_mold", tags = { "news" }, when = { questActive = TODO_QUEST("Mold Rhymes With...") },
          text = "There's a goblin in Gadgetzan, Krinkle Goodsteel, who makes molds for the unspeakable. Bring him the fragments and your purse, and mostly your purse." },
        { id = "h_scarab", tags = { "news" }, when = { questActive = TODO_QUEST("Araj's Scarab") },
          text = "Araj ran the Scholomance before he moved to Andorhal, so his scarab ought to fit that door like a ring on a finger. A dead finger, naturally, but you know what I mean." },
        { id = "h_cl_scholo", tags = { "news" }, when = { cleared = "Scholomance", faction = "Horde" },
          text = "Something's worked, because Gandling's gone and my knee's stopped aching for the first time in a month. I'll put it down to the weather, but I know better." },
        { id = "h_key", when = { questDone = TODO_QUEST("The Key to Scholomance") },
          text = "You've got the key! Bring me back a souvenir, would you, a note or a bone or a recipe, only not a student, please. Students follow you home." },
        { id = "h_knee", when = { metBefore = true },
          text = "I can tell a storm three days off by the ache in my knee, or two if it's the exposed bit. The Society wanted to study it, and they can have it when I'm finished with it." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" },
          text = "A warlock at the Bulwark! Do tell me, {class}, does your imp's blood boil at room temperature, or only when it's cross? I've always wondered." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" },
          text = "A mage! Splendid, for I need someone to keep the samples cold, and my knee says it's going to be a warm week. Do you do frost, {class}?" },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" },
          text = "A warrior! You'll be wanting the quickener, I expect, {class}, for it puts a spring in a soldier's step that I'm told is quite alarming to watch." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" },
          text = "A hunter, how lovely! Don't let anything of yours near the samples, {class}, for the last pet that licked a vial in here barked for three days and then barked backwards." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID", faction = "Horde" }, text = "A tauren druid. Do you know your herbs? Some of what I need grows only here now, and it's grown very strange in the poisoned soil." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "A rogue! Do mind the shelves, {class}, for some of these bottles will kill you and the rest are merely rude, and I've stopped labelling which is which." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest! Splendid, my knee could use a word with whatever you pray to, {class}, though I suspect it would only complain about the weather." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman! I've always wanted to ask one of you, {class}, whether the plague counts as an element, because I'd have a great many questions for it." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A paladin! How splendid, because I've a counter agent for the cauldrons that I've never tried on anyone holy, and you look like you'd survive almost anything, having already survived the worst." },
      },
      again = {
        { id = "h_again", text = "More questions? Marvelous, I love questions, they're so much tidier than answers." },
        { id = "h_again2", text = "Yes, yes, what else? Mind the green bottle, it's in a mood." },
      },
      choices = {
        { text = "Did the counter agent work at Felstone?", next = "dd_felstone", when = { questDone = TODO_QUEST("Target: Felstone Field") } },
        { text = "Your counter agent sounds clever.", next = "agent" },
        { text = "How does one get into the Scholomance, Dithers?", next = "key" },
        { text = "How's the knee?", next = "knee" },
        { text = "What's in your quickener?", next = "alch", when = { profession = "Alchemy" } },
        { text = "My knee aches too, Apothecary.", next = "x_forsaken", when = { race = "Scourge" } },
        { text = "My imp isn't a sample, apothecary. Put the scalpel down.", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "I'm not a cold box, apothecary.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "What does your quickener do to a warrior, exactly?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "What became of that poor pet, apothecary?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "The plague must change the herbs that grow here.", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Do you ever brew poisons for rogues, Apothecary?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "A priest ought to look at that knee.", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "You'd want to talk to the plague, Apothecary?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Would the Light help with your counter agent, Apothecary?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Gandling is dead, Dithers. The Scholomance has lost its master.", next = "xcl_scholo", when = { cleared = "Scholomance", faction = "Horde" } },
        { text = "I'll gather what you need.", next = "END", fx = { affinity = 1 } },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Of course not, of course not, though you'd make a fine one. The counter agent spoils if it warms, you see, and the Society would sooner lose an apothecary than a batch, and that's the Society in a sentence." } },
      choices = {
        { text = "The work matters more than any one of us.", next = "BACK", reply = "Very true, and very Society of you. I'll keep the batch cold and myself colder.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Your Society treats you poorly, and you shouldn't stand for it.", next = "BACK", reply = "Poorly, yes, but so it treats everyone, and the work's ever so interesting. I'll grumble privately.", fx = { align = { order = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Everything's a sample if you look at it properly, but I take your point and I withdraw the scalpel. The key to the Scholomance wants bones, not imps, and I've enough to do without a fire-sprite loose in my cabinet." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Everything's a sample if you look at it properly, but your demon is looking at my scalpel rather pointedly, so I take your point and I put it down. The key to the Scholomance wants bones, not demons, and I've enough to do without your servant loose in my cabinet." },
      },
      choices = {
        { text = "Cutting demons open could teach us how to kill them.", next = "BACK", reply = "It could, it could, and I'd love to, but not today. Today it's bones.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Some things shouldn't be cut open, apothecary.", next = "BACK", reply = "Quite right, and the imp agrees, I think. The scalpel stays sheathed.", fx = { align = { light = 1 } } },
        { text = "Let's talk of the key instead.", next = "BACK" },
      },
    },
    agent = {
      lines = {
        { id = "a_default", text = "Every cauldron brews its own stew, so we find what makes it sing and add a note that sours it, quickener and runecloth and the right bits of the right dead. The quickener spoils in half an hour, though, so you'll have to run.", fx = { learn = { "plague_cauldrons" } } },
      },
      choices = {
        { text = "Why does it spoil so fast?", next = "agent_quick" },
        { text = "Fascinating.", next = "BACK", fx = { affinity = 2, trait = { curious = 1 } } },
        { text = "Do you ever trade notes with Chillwind Camp?", next = "op_peace" },
      },
    },
    agent_quick = {
      lines = {
        { id = "aq_default", text = "Rather like the living, really: burning bright and going off in no time at all. Anything strong enough to quicken a reaction is strong enough to quicken itself right out of usefulness." },
      },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { trait = { curious = 1 } } } },
    },
    key = {
      lines = {
        { id = "k_default", text = "The Scholomance won't open for just anyone, so we make a key it can't refuse, out of the bones of the dead it already knows. A goblin pours the mold, a volcano sets it, and Araj's scarab gives it the right face." },
      },
      choices = {
        { text = "Who's this goblin?", next = "key_krinkle" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    key_krinkle = {
      lines = {
        { id = "kk_default", text = "Krinkle Goodsteel, a smith in Gadgetzan, who'll make anything at all if you pay him enough, and he always asks for enough. I've never met him, but I admire his total lack of curiosity." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    knee = {
      lines = {
        { id = "kn_default", text = "It's very well, thank you for asking, and nobody ever does. Part of it is gone, which helps with the forecasting, and the rest of it creaks in a way I find quite companionable." },
      },
      choices = {
        { text = "Glad to hear it.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    alch = {
      lines = {
        { id = "al_default", text = "Ah, a fellow professional, but I'm afraid the Society would have my other knee if I told you. Let's say it's mostly very angry arcane powder, and leave it there." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { affinity = 1 } } },
    },
    x_forsaken = {
      lines = {
        { id = "xf_default", text = "Does it? Splendid, I mean, how dreadful, but splendid for science, because I've been trying to prove the ache is a weather sense and nobody will lend me their knee. Which one is it, left or right, and does it go off before rain or before wind?" },
      },
      choices = {
        { text = "The left, and always before wind.", next = "BACK", fx = { affinity = 2, trait = { witty = 1 } } },
        { text = "My knees are my own business.", next = "BACK", fx = { affinity = -1 } },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "Oh, I know all sorts of things, most of them rather alarming, and my knee knows the rest. Ask me about any of these!" },
    },
    background = { { id = "tp_ba", text = "I'm an apothecary of the Royal Society, and I was something else before I died, but I find this suits me far better." } },
    advice = { { id = "tp_ad", text = "Label everything you carry out there, or you'll forget which bottle was which, and the ghouls certainly won't remind you." } },
    scholomance = { { id = "tp_scholomance", text = "It's a school of necromancy, and just imagine the library! Actually, don't, since I've imagined it, and I didn't sleep, though of course I don't sleep anyway.", fx = { learn = { "scholomance" } } } },
    plague_cauldrons = { { id = "tp_cauldrons", text = "They're my life's work, this month at least. Next month it'll be something else that wants to kill everyone." } },
    forsaken = { { id = "tp_forsaken", text = "The Forsaken are a scientific people at heart, my friend, because we've already conquered the great unknown and come back to take notes! I've a knee that tells me the weather, and I'm the envy of the Apothecarium." } },
    scourge = { { id = "tp_scourge", text = "The Scourge's plague is a fascinating piece of work, all crude and brilliant at once. We'll make something even better, purely for the Scourge's benefit, of course, if you see what I mean." } },
    new_plague = { { id = "tp_new_plague", text = "The Society's great work goes on, and I do my part out here on the front line. I'll say no more, except that you oughtn't sniff anything green." } },
    kelthuzad = { { id = "tp_kelthuzad", text = "Kel'Thuzad's notes would be the most valuable thing in Lordaeron to an apothecary, and I'd give my other knee to read them. Sadly he's not much for sharing." } },
    _none = { { id = "tp_none", text = "I really couldn't say, and my knee doesn't know either." } },
  },
}

P:NPC {
  key = "alexi", id = TODO_NPC("Alexi Barov"), name = "Alexi Barov",
  bible = "bibles/westernplaguelands.md", role = "noble", tier = "quest",
  communities = { "bulwark" }, temper = { "proud", "sharp" }, values = { "greedy", "vengeful" },
  notices = { "race", "kit", "lock_soulstone" },

  impression = {
    first = "He spoke of his brother's death like a late payment.",
    third = "{name} met Alexi Barov, the Forsaken heir of House Barov, who waits at the Bulwark for his brother's fortune.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You again, and you've brought something interesting this time, I hope. I'll admit you're less tiresome than most, which is rare." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, you again. How tiresome. Do try to be interesting, though I'm not holding out much hope." },
    { id = "g_bored", text = "Mm? Oh, another one of you, how tiresome. Do try to be interesting." },
    { id = "g_back", when = { metBefore = true }, text = "You again, is it? Tell me you've brought me something other than your face." },
    { id = "g_xcult", when = { origin = "forsaken_cult_remnant" }, text = "The Cult of the Damned, before you died? How deliciously awkward. My family's dealings with that crowd are a story I'd rather not tell, so let's both be gracious and say nothing at all." },
  },

  notice = {
    { id = "n_forsaken", cat = "race", when = { race = "Scourge" },
      text = "One of us, freed by the Dark Lady as I was. Of course, I was a Barov before I was a corpse, and what you were I really don't need to know." },
    { id = "n_rags", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Your armor is a disgrace. Bring me my fortune and you can buy better, and you'll still be a peasant, but at least a well-dressed one." },
    { id = "n_lock_soulstone", cat = "lock_soulstone", when = { aura = { 20707, 20762, 20763, 20764, 20765 } },
      text = "Someone has put your soul in a stone for safekeeping, I see, and good for you. My family sold ours to Kel'Thuzad outright, so a short lease with a warlock looks like very sound business by comparison." },
  },

  start = "hello",
  nodes = {
    xcl_scholo = {
      big = true,
      lines = { { id = "xcl_scholo_default", text = "Then the house has a chance of being a house again, and I mean to be the one holding its deeds when it is. Kel'Thuzad promised us forever, and I'm the only Barov who saw what forever looked like and walked out, so I think I've earned the keys, don't you?" } },
      choices = {
        { text = "The house should go to your family's victims, not its heirs.", next = "BACK", reply = "The victims? There aren't any left to hold deeds, {class}. I'll hold them, and I'll hold them well.", fx = { align = { honor = 1 } } },
        { text = "You walked out of there. That's claim enough for me.", next = "BACK", reply = "It is, and I'm glad someone sees it. Find me those deeds and the rest is paperwork.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Did you see your parents, before you left?", next = "xcl_scholo2" },
      },
    },
    xcl_scholo2 = {
      lines = { { id = "xcl_scholo2_default", text = "I saw Father at the head of the table, pouring wine for a man who'd been dead a week and laughing at something the man hadn't said. I left that night and took nothing with me, which is the one decision of my life I've never been able to defend at a dinner party." } },
      choices = {
        { text = "It may be the best one you ever made.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "My father would have tried to buy you, and my mother would have asked whether the Light came with land. We Barovs measured everything by what it would fetch, which is how we ended up selling ourselves to Kel'Thuzad, so I'd not take our opinion of anything too seriously." } },
      choices = {
        { text = "The Light can't be bought, Alexi. Remember that.", next = "BACK", reply = "I'll remember it, and I'll still ask the price. Old habits, you understand.", fx = { align = { honor = 1 } } },
        { text = "Everything has its price. Even the Light, perhaps.", next = "BACK", reply = "Ah, a person after my own heart. We'll get along famously.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Returned to the land? They should be returned to me, druid, once Weldon is dead and the Scholomance is a ruin. After that, if you'd like to plant a tree or two, I'll not stop you." } },
      choices = {
        { text = "The land doesn't care who owns it. Let it heal.", next = "BACK", reply = "The land doesn't care, but the courts in Stormwind will. Let it heal on my deed, then.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "A Barov claim is still a claim. Fight for it.", next = "BACK", reply = "Exactly, and I mean to. Fight beside me and you'll be remembered generously.", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else, Barov.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Weldon took lessons from the finest fencing master in Lordaeron and spent them admiring his reflection in the blade. Find my deeds, and you'll have done more with a sword in a week than he has in his whole life." } },
      choices = {
        { text = "I won't draw steel on a man over an inheritance.", next = "BACK", reply = "A pity. Men like that never get rich. Find the deeds and leave the swords to Weldon.", fx = { align = { honor = 1 } } },
        { text = "A sword's worth what it's paid. Name your price, Barov.", next = "BACK", reply = "A mercenary! How very sensible. I'll pay well, and I'll pay on time, which is more than my father did.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Barov?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Every autumn, with forty hounds and twice as many servants, and the deer were so tame you could hardly call it hunting. The deer are dead now and the hounds walk on without them, which is about what the Barovs deserve, I suppose." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Every autumn, with forty hounds and twice as many servants, and the deer were so tame you could hardly call it hunting. The deer are dead now and the hounds walk on without them, which is about what the Barovs deserve, I suppose. And that beast is {pet}, is it?" },
      },
      choices = {
        { text = "A hunt should be earned. Your father's was only theatre.", next = "BACK", reply = "Theatre, yes, and expensive theatre. You'd have hated my father.", fx = { align = { honor = 1 } } },
        { text = "Tame deer and easy kills sound like sensible hunting to me.", next = "BACK", reply = "Sensible and fattening. We were very good at both.", fx = { align = { honor = -1 } } },
        { text = "Let us talk of something else.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Want it? I'd want to know what it fetched, first, for the Barovs never sold anything cheap. The Dark Lady gave me my mind back, and that's all the soul I need for the business ahead, which is getting my lands out of Weldon's hands and into mine." } },
      choices = {
        { text = "Your soul matters more than any deed, Barov.", next = "BACK", reply = "Perhaps, but souls don't buy back estates. Shall we talk business?", fx = { align = { light = 1 } } },
        { text = "Deeds pay better than souls. Let's talk business.", next = "BACK", reply = "There we are, a reasonable person at last. Find me the deeds.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "I'd like to talk about something else, Barov.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "To whoever holds the paper, and the paper says Barov. My grandfather bought half these fields from the crown of Lordaeron, and the crown is gone and the fields are rotting, but a deed outlives both, and I mean to hold mine when the plague burns off." } },
      choices = {
        { text = "Paper doesn't own the earth, Barov. It never did.", next = "BACK", reply = "It never did, but the courts think it does, and that's what matters. Let the earth argue with them.", fx = { align = { honor = 1 } } },
        { text = "Paper's as good a claim as any, I suppose.", next = "BACK", reply = "It is, and the best one going. We'll talk again when you've found them.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Let me take this another way, Barov.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "o_bvforfeit", tags = { "news" }, when = { opinion = { topic = "barov", stance = "forfeit" } }, text = "Word is you think House Barov forfeited everything. Clever of you, and I agree, which is precisely why the deeds belong to the Barov who paid for the bargain with his life, and that's me." },
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("The Last Barov") } }, key = true,
          text = "Alexi Barov. My family sold its soul to Kel'Thuzad and I'm the one who got free of him, while my brother Weldon kept his breath and now imagines he gets the money too.",
          fx = { hear = "barov_heir" } },
        { id = "h_fortune", tags = { "news" }, when = { questActive = TODO_QUEST("Barov Family Fortune") },
          text = "There are four deeds lost somewhere in the Scholomance, for Caer Darrow, Brill, Tarren Mill and Southshore. Fetch them, and don't read them, or you'll only feel poor." },
        { id = "h_last", tags = { "news" }, when = { questActive = TODO_QUEST("The Last Barov") },
          text = "My brother hides at Chillwind Camp behind the Alliance's skirts, so slay him and bring me his head. Do hurry, because I'm told heads go off." },
        { id = "h_cl_scholo", tags = { "news" }, when = { cleared = "Scholomance", faction = "Horde" },
          text = "I'm told the Darkmaster's gone and my family's dining hall has no one at the head of the table. I'll raise a glass to that, though I can't taste it, which is very much the Barov luck." },
        { id = "h_done", when = { questDone = TODO_QUEST("The Last Barov") },
          text = "So Weldon's gone, then. He spared me once, you know, the sentimental fool, and I've no such weakness, I've checked." },
        { id = "h_signet", when = { metBefore = true },
          text = "I still wear the family signet, though my fingers are thinner now and I had it sized. A Barov keeps up appearances, even this Barov." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" },
          text = "A warlock, and of the Horde, which makes you a far better class of guest than my brother. Did you know, {class}, that the Scholomance teaches the shadow arts to anyone with ambition and a strong stomach?" },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" },
          text = "A mage. My family once paid a Kirin Tor tutor more than a village earns in a year, {class}, and I learned nothing from him but how to look interested." },
        { id = "h_warcl", when = { ["not"] = { questDone = TODO_QUEST("The Last Barov") }, class = "WARRIOR", faction = "Horde" },
          text = "A warrior. My brother sleeps with a sword under his blanket, {class}, as though steel ever saved a Barov from anything, and I'd enjoy watching someone use one properly for once." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" },
          text = "A hunter. My father kept hounds at Caer Darrow and rode them round the lake every autumn, {class}, and I've never forgiven the plague for the smell it left there instead." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID", faction = "Horde" }, text = "A tauren druid. My family's lands were the finest in Lordaeron once, and now they grow nothing but bones, so I'll not be asking your advice on gardening." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest. If you've come to save my soul, {class}, I'm afraid my father sold it before I was old enough to object, and Kel'Thuzad never gave receipts." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman. I hear your kind claim the land belongs to nobody, {class}, which is a charming idea, and one I'd ask you to keep well away from my deeds." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A paladin of the Forsaken. My family knew the Silver Hand well, as we knew everyone worth knowing, and I can assure you they'd have found you very hard to explain at dinner." },
      },
      again = {
        { id = "h_again", text = "You're still here, I see. Well, go on, amuse me." },
        { id = "h_again2", text = "Another question? How very thorough of you." },
      },
      choices = {
        { text = "Weldon is still your brother. Doesn't that matter?", next = "spared", when = { ["not"] = { questDone = TODO_QUEST("The Last Barov") } } },
        { text = "What's in it for me?", next = "pay" },
        { text = "Your family must have been very grand.", next = "family" },
        { text = "We were both freed by the Dark Lady.", next = "forsaken", when = { race = "Scourge" } },
        { text = "I could take care of Weldon for you.", next = "x_rogue", when = { ["not"] = { questDone = TODO_QUEST("The Last Barov") }, class = "ROGUE" } },
        { text = "Are you suggesting I study there, Barov? I might enjoy it.", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Kel'Thuzad was Kirin Tor. I'd guess that's how he found your family.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "I doubt your brother knows how to use that sword.", next = "xwarcl", when = { ["not"] = { questDone = TODO_QUEST("The Last Barov") }, class = "WARRIOR", faction = "Horde" } },
        { text = "Your family must have hunted the woods around Caer Darrow.", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Would you want your soul back, if you could buy it?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Who does the land belong to, Barov, if not the spirits?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "What would the Barovs have made of a Forsaken paladin, Alexi?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I've been inside Caer Darrow, Alexi. Gandling is dead.", next = "xcl_scholo", when = { cleared = "Scholomance", faction = "Horde" } },
        { text = "I'll look for the deeds.", next = "END", when = { ["not"] = { questDone = TODO_QUEST("The Last Barov") } }, reply = "Splendid. Find them, and the house of Barov will remember you, which is more than it remembers most.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Should the Barov lands be returned to the land itself?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "I won't do a Barov's dirty work, living or dead.", next = "END", when = { ["not"] = { questDone = TODO_QUEST("The Last Barov") } }, reply = "Then go and find dirtier work elsewhere. There's plenty of it in the Plaguelands.", fx = { affinity = -1, align = { honor = 1 } } },
        { text = "Enjoy the deeds, Alexi. They're yours now.", next = "END", when = { questDone = TODO_QUEST("The Last Barov") }, reply = "I shall, though I can't feel the paper any more, which takes some of the pleasure out of it.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "You had your own brother killed, Alexi. I won't forget it.", next = "END", when = { questDone = TODO_QUEST("The Last Barov") }, reply = "Nor will I, and I find I sleep perfectly well, chiefly because I don't sleep at all.", fx = { affinity = -1, align = { honor = 1 } } },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "He found my parents' vanity, which was easier, and he flattered it until they gave him the keys to Caer Darrow. In a sense they got what they wanted, for the Barov name now hangs over the finest school of necromancy in Lordaeron." } },
      choices = {
        { text = "They chose this. Your family should own its shame.", next = "BACK", reply = "Own its shame? We own very little else these days. I'll add it to the inventory.", fx = { align = { honor = 1 } } },
        { text = "They were fooled. The blame is Kel'Thuzad's.", next = "BACK", reply = "He was very convincing, and they were very greedy. I'll split the blame, if you insist.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Let's speak of something less grim.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Heavens, no, I'm suggesting you burn it down, though I'd want the deeds out first. Gandling keeps the halls, and his students are the kind of ambitious I recognise from family dinners, so you'll find them very easy to hate." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Heavens, no, I'm suggesting you burn it down, and your demon looks as though it would enjoy the work. Gandling keeps the halls, and his students are the kind of ambitious I recognise from family dinners, so do take the creature along, though I'd want the deeds out first." },
      },
      choices = {
        { text = "Burn it all, deeds included. That school deserves nothing.", next = "BACK", reply = "Burn the deeds? You're as bad as Weldon. Bring them out first, and burn whatever you like after.", fx = { align = { light = 1 } } },
        { text = "I'll bring your deeds out first. Business is business.", next = "BACK", reply = "Good. Business is business, and I knew we'd understand each other.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Let me ask you about something else, Barov.", next = "BACK" },
      },
    },
    spared = {
      big = true,
      lines = {
        { id = "s_default", text = "Brother? He had me at his mercy once and couldn't do it, which was squeamishness, not mercy. If he'd finished me, he'd have his fortune, so that's his mistake, not my debt." },
      },
      choices = {
        { text = "That's cold, even for the dead.", next = "BACK", reply = "Cold is all the dead have, {class}. I'll keep my warmth for when the deeds are in my hands.", fx = { affinity = -1, align = { light = 1 } } },
        { text = "You must hate him.", next = "hate" },
        { text = "Understood.", next = "BACK", reply = "Good. Then you understand my family better than most.", fx = { affinity = 1, align = { light = -1 } } },
      },
    },
    hate = {
      lines = {
        { id = "ha_default", text = "Hate is for people with time on their hands, and I have eternity, which is quite different. I simply want what's mine, and he happens to be standing on it." },
      },
      choices = {
        { text = "You don't sound nearly as bored as you pretend.", tag = "Persuade", next = "hate_truth",
          check = { pass = { any = { { disposition = { min = 65 } }, { race = "Scourge" }, { trait = "witty" } } } },
          fail = { next = "hate_bored", fx = { affinity = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    pay = {
      lines = {
        { id = "p_default", text = "Gold, and heaps of it, more than you've ever seen in one place, I'd wager. I would know, having seen your boots." },
      },
      choices = {
        { text = "Deal.", next = "BACK", fx = { affinity = 1 } },
        { text = "And what's in the deeds for you?", next = "deeds" },
      },
    },
    deeds = {
      lines = {
        { id = "de_default", text = "The family's lands, of course, every acre from Caer Darrow to Southshore, and never mind who's living on them now. Kingdoms fall, but titles keep, and I intend to keep mine." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    family = {
      lines = {
        { id = "fa_default", text = "We were rich, and we were bored, and when Kel'Thuzad offered us forever we were foolish enough to accept. Father turned our home into his school, and the rest of us paid the tuition." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { learn = { "scholomance" } } } },
    },
    forsaken = {
      lines = {
        { id = "fo_default", text = "Freed, yes, though some of us had rather more worth freeing. Still, you have the look of someone who could fetch a deed without losing it, which already puts you ahead of most." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 1 } } },
    },
    hate_truth = {
      big = true,
      lines = {
        { id = "ht_default", text = "Clever thing. Since you insist: what I can't forgive is that he looked at me and saw a monster, and spared me the way one spares a dog, while I was still in here, darling, every bit of me. As for the deeds, he'll swear Father meant them for him, and I'll swear the opposite, and Father isn't taking questions." },
      },
      choices = {
        { text = "So it isn't about the money.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "Then let the deeds decide it.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hate_bored = {
      lines = {
        { id = "hb_default", text = "How touching, a peasant who thinks they can read a Barov's face. Mine stopped moving some time ago, so you're reading tea leaves, and badly." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    x_rogue = {
      lines = {
        { id = "xr_default", text = "Could you? How refreshing, a guttersnipe with initiative. But no, I want the deeds first and my brother second, and I want to see his face when he understands which order it went in." },
      },
      choices = {
        { text = "Deeds first, then. Your coin, your order.", next = "BACK", reply = "Exactly so. Deeds first, and I'll want to watch his face.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I don't kill on command, Barov.", next = "BACK", reply = "Nobody gets rich in Lordaeron that way. Find the deeds and leave the killing to me.", fx = { affinity = -1, align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "I know a great many things, darling, most of them about my family and none of them flattering. Ask about these, if you must." },
      { id = "tp_knows_cold", when = { disposition = { max = 34 } }, text = "You'll get the short list, since you've hardly earned the long one. Choose quickly; I'm already bored." },
    },
    background = { { id = "tp_ba", text = "I'm a Barov of Caer Darrow, dead and free and owed a fortune. What more could you possibly need to know?", next = "family" } },
    advice = { { id = "tp_ad", text = "Never trust family, darling, and never, ever trust a brother with a conscience." } },
    scholomance = { { id = "tp_scholomance", text = "It was our home, until Father turned it into a school for necromancers, and the tuition was everyone we knew." } },
    forsaken = { { id = "tp_forsaken", text = "I'm one of the Forsaken now, which is a step down from a Barov, socially speaking. Still, the Dark Lady has better manners than most of the nobility I knew." } },
    lordaeron = { { id = "tp_lordaeron", text = "The Barovs were one of the great families of Lordaeron, with lands and gold and an island on Darrowmere Lake. We kept the lands a little too long, as it turned out." } },
    kelthuzad = { { id = "tp_kelthuzad", text = "My father made a bargain with Kel'Thuzad to keep our family fortune past our lifespans. It worked, after a fashion, though I'd not recommend the terms." } },
    scourge = { { id = "tp_scourge", text = "The Scourge took my family's island and my family's lives, and gave us back something we didn't ask for. I bear it no gratitude." } },
    alterac = { { id = "tp_alterac", text = "Alterac's nobles sold their kingdom for a crown, and my father sold his family for a fortune. I've never thought myself in a position to judge them." } },
    _none = { { id = "tp_none", text = "How tedious. Is there money in it? No? Then why are we still talking about it?" } },
  },
}

P:NPC {
  key = "garush", id = TODO_NPC("Argent Officer Garush"), name = "Argent Officer Garush",
  bible = "bibles/westernplaguelands.md", role = "questgiver", tier = "quest",
  communities = { "bulwark", "argent_dawn" }, temper = { "steady" }, values = { "honorable", "fair" },
  prejudice = { class = "WARLOCK", amount = 14, why = "An old orc who watched Gul'dan's warlocks bring the blood-curse on his people." },
  notices = { "race", "class", "lock_taint" },

  impression = {
    first = "He speaks plainly and means every word.",
    third = "{name} met Argent Officer Garush, the orc who serves the Argent Dawn at the Bulwark.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You have fought the dead beside us, warlock, and kept your demon leashed. I am glad to see you, though I still watch." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You stink of demon blood still, warlock. The Dawn tells me to stand beside you. It does not tell me to like it." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "Gul'dan's warlocks taught my people to drink demon blood, and I spent half my life paying for it. You stink of the same pit, so speak and then step away from me." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "The Dawn tells me to stand beside anyone who fights the dead. It does not tell me to like it, warlock." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You have fought the dead beside us often enough that the officers stopped asking about you. I have not stopped watching, but I will say it: you fight well." },
    { id = "g_dawn", text = "For the Dawn, friend! Say it with me, and say it like a war cry, because out here it is one." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, and you've brought me stones or a story. I'll gladly take either one." },
    { id = "g_xknight", when = { origin = "forsaken_risen_knight" }, text = "A knight of the old Silver Hand, risen, and the Light still comes when you call it? The Dawn has room for you, friend, and nobody under this banner will tell you otherwise." },
  },

  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "Another orc. Then you know what it is to be a weapon someone else aimed. The Dawn aims at one thing only, and I like that about it." },
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "A shaman, so you'll feel how sick the spirits are here. Fight anyway, and they'll thank you for it when they're well again." },
    { id = "n_lock_taint", cat = "lock_taint", when = { taint = { min = 30 } },
      text = "You smell of the green fire, and it's the smell of my grandfather's tent in the camps before Thrall. I've spent my whole life getting that smell out of my nose, so stand downwind of me and we'll get on fine." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Easier, as it happens, because you and I wore the same colours before either of us wore the Dawn's. The Dawn says every race faces one enemy here, and you're proof of it, because the Light chose you after everything that should have kept it away." } },
      choices = {
        { text = "Then we stand together, Garush, Horde and Dawn alike.", next = "BACK", reply = "Together, aye, and that's the Dawn's whole meaning. Welcome, {g:brother|sister}.", fx = { align = { honor = 1 } } },
        { text = "We fight together. That doesn't make old wars forgotten.", next = "BACK", reply = "No, it doesn't, and I'll not ask you to forget them. Fight beside me and we'll see what we remember after.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Not with swords, it can't, but swords will clear the way for those who can. I've seen your kind make grass grow where the Scourge had walked, and I'd like to see that done on every field from here to Stratholme." } },
      choices = {
        { text = "Then let's clear the way. The Dawn fights for all.", next = "BACK", reply = "Good. Clear the way, and let your kind follow with the grass.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Swords only make more corpses. Healing comes first.", next = "BACK", reply = "It does, but the swords keep the healers breathing. I'll swing, and you grow.", fx = { align = { light = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "I miss knowing every face in the line, but I don't miss what the old Horde fought for. Here a human, a dwarf and an orc hold the same ground against the same dead, and I've never felt cleaner in battle." } },
      choices = {
        { text = "Holding the line side by side is all the honour I need.", next = "BACK", reply = "As much an orc as any I knew. Hold it with me.", fx = { align = { order = 1 } } },
        { text = "Lines are for soldiers. I fight best alone, and fast.", next = "BACK", reply = "Fast and alone, like I used to fight, and I've the scars to show what it cost. Watch yourself, {class}.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else, Garush.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "The plague sends the beasts mad, and the mad ones run toward the dead rather than away from them. Follow a sick wolf far enough, and more often than not you'll find a cult camp or a ghoul pit at the end of the trail." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "The plague sends the beasts mad, and the mad ones run toward the dead rather than away from them. Follow a sick wolf far enough, and more often than not you'll find a cult camp or a ghoul pit at the end of the trail. {pet} has a keen nose, I can see it." },
      },
      choices = {
        { text = "Then I'll put the mad ones down before I follow their trails.", next = "BACK", reply = "Good. I've watched a mad wolf chew its own leg to the bone, and no beast should be left like that.", fx = { align = { light = 1 } } },
        { text = "I'll let the sick wolves run, and follow them to the nests.", next = "BACK", reply = "Clever. Follow them, but don't let them lead you into a pit.", fx = { align = { light = -1 } } },
        { text = "Tell me something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "It was, the first time, at Light's Hope, when a knight in Silver Hand plate put himself between me and a ghoul without being asked. He died, and I carried him to the chapel myself, and after that it wasn't hard anymore, only sad that it took the end of the world to make it so." } },
      choices = {
        { text = "Then we honour him by standing together now.", next = "BACK", reply = "We do, and I'll tell you his name some evening, so you can carry it too.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Old enemies stay enemies. The Dawn won't change that.", next = "BACK", reply = "They did, for me, until that day. Stay a while at the Bulwark and you might find the same.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else, Garush.", next = "BACK" },
      },
    },
    xpriest = {
      big = true,
      lines = { { id = "xpriest_default", text = "The commission stones, mostly, and the soldiers who carry them, because the Scourge's taint creeps in through cuts and doubts alike. The Dawn doesn't ask whose god you pray to, only that you pray where it does some good, and that's on the far side of this wall." } },
      choices = {
        { text = "I'll pray where it's needed, on the far side.", next = "BACK", reply = "Good. Nobody's prayed past the Felstone fields in a year, and it shows.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Prayers won't stop ghouls. I'll trust my own strength.", next = "BACK", reply = "Then trust your strength, and I'll trust mine. Just carry a commission stone.", fx = { align = { light = -1 } } },
        { text = "Let me take this another way, Garush.", next = "BACK" },
      },
    },
    dd_scourge = {
      lines = {
        { id = "dd_scourge_1",
          text = "I do. When I fought for the old Horde, there were farmers and children among the dead, and the demon blood made it feel like glory. The Scourge has no children, and nothing that falls to my axe here was ever going to wake up and forgive me." },
        { id = "dd_scourge_2",
          text = "That is a kind of peace, and I did not expect to find it in the Plaguelands. Perhaps you will find it too, if you keep at it long enough." },
      },
      choices = {
        { text = "Glory is glory, whoever's blood buys it.", next = "BACK", fx = { align = { honor = -1, light = -1 } } },
        { text = "I think I understand. There's no shame in this fight.", next = "BACK", fx = { align = { honor = 1 } } },
        { text = "I have another question for you, Garush.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_scourge", when = { killed = { name = { "Skeletal", "Ghoul", "Rotting", "Zombie" }, min = 60 } },
          text = "The scouts say the dead lie thicker on the roads you walk, {class}. Once I killed for a warchief who wanted blood, and now I kill for the Dawn, and you seem to have found the same honest work." },
        { id = "o_addistrust", tags = { "news" }, when = { gossip = { topic = "argent_dawn", stance = "distrust" } }, text = "The High Executor tells me you think the Dawn wants watching. Watch, then; we have nothing here we'd hide from you." },
        { id = "h_default", key = true,
          text = "Argent Officer Garush, orc, Horde-born, and a soldier of the Argent Dawn, where every race faces one enemy. I fought for the Horde all my life, and now I fight for everybody." },
        { id = "h_commission", tags = { "news" }, when = { questActive = TODO_QUEST("Argent Dawn Commission") },
          text = "Wear the commission, and you'll find the dead out there carry scourgestones, what's left of the will that drives them. Bring them here, and every stone you bring is one less thing walking." },
        { id = "h_everlook", tags = { "news" }, when = { questActive = TODO_QUEST("The Everlook Report") },
          text = "A report from Everlook, in Gregor Greystone's hand? He writes small and I read slowly, but we always get there in the end." },
        { id = "h_pureheart", when = { metBefore = true },
          text = "Officer Pureheart's at Chillwind Camp on the Alliance side, and the two of us write to each other. Ten years ago one of us would have killed the other, and now we argue about rations." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "My father wasted away in the internment camps when the demon's blood finally left him, and it was warlocks who gave it to him. I serve the Dawn, so I will hear you, but do not ask me to smile." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You again. The blood-curse was not your doing, and I have had to remind myself of that more than once. Say what you need." },
        { id = "h_lockcl", when = { class = "WARLOCK" },
          text = "I saw what the old Horde's warlocks made of my people, {name}, the blood-curse and the madness. You carry the same stink, and I'll not pretend I'm glad to see you." },
        { id = "h_magecl", when = { class = "MAGE" },
          text = "A mage, and the Plaguelands need fire more than steel some days. Burn the bodies, {class}, so they don't get up again." },
        { id = "h_roguecl", when = { class = "ROGUE" },
          text = "In the old Horde we called your kind the quiet blades, {class}, and I never knew whether to thank them or watch them. In the Dawn I thank them, for the dead don't care how they're put down." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "A warrior, good. I was a grunt before I was anything else, {class}, and my old sergeant told me the Scourge never breaks, so you must never break first." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "A hunter. The Dawn needs eyes on these hills, {class}, and the plagued beasts know where the Scourge gathers long before any scout does." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "A druid! The Argent Dawn has use for every healer and every claw, and yours would be welcome against the Scourge." },
        { id = "h_apaladin", when = { class = "PALADIN", faction = "Alliance" }, text = "A paladin of the Alliance, at the Bulwark of all places. I fought your kind at Hillsbrad in the Second War, {class}, and now I'll fight beside you, and by my tusks, that's strange." },
        { id = "h_priestcl", when = { class = "PRIEST" }, text = "A priest. The Dawn's stones need blessing before they'll hold the Scourge's taint, {class}, and I'm an orc with a soldier's hands, so I'll be glad of you." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A paladin of the Forsaken, at the Bulwark. I fought the Light's knights in the Second War, and now one of the dead carries it beside me against the Scourge, and the world has turned stranger than any shaman foretold." },
      },
      again = {
        { id = "h_again", text = "Put it plain, {class}, and I'll answer plain, the way orcs always have." },
        { id = "h_again2", text = "Something more? Ask it, I'm here at the wall until the sun goes down." },
      },
      choices = {
        { text = "You call killing the Scourge honest work?", next = "dd_scourge", when = { killed = { name = { "Skeletal", "Ghoul", "Rotting", "Zombie" }, min = 60 } } },
        { text = "An orc in the Argent Dawn is a rare sight.", next = "why" },
        { text = "What do the stones do?", next = "commission" },
        { text = "I hear you write to an Alliance officer.", next = "pureheart" },
        { text = "I'm Alliance. Am I welcome here?", next = "alliance", when = { faction = "Alliance" } },
        { text = "The Horde must need you more than the Dawn does.", next = "orc", when = { race = "Orc" } },
        { text = "Can the spirits even be heard here, Garush?", next = "x_shaman", when = { class = "SHAMAN" } },
        { text = "Then why does the Dawn accept people like me, Garush?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Fire seems the answer to the Scourge.", next = "xmage", when = { class = "MAGE" } },
        { text = "Does the Dawn have work for a quiet blade?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "You must miss fighting under the Horde's banner, Garush.", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Do the sick beasts lead you to the Scourge, Garush?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Can the Argent Dawn heal the Plaguelands, Garush?", next = "xdruid", when = { class = "DRUID" } },
        { text = "Is it hard, fighting beside a paladin, Garush?", next = "xapala", when = { class = "PALADIN", faction = "Alliance" } },
        { text = "What does the Dawn need blessed, Garush?", next = "xpriest", when = { class = "PRIEST" } },
        { text = "Is a Forsaken paladin harder to fight beside than a human one?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I'll bring you stones.", next = "END", fx = { affinity = 1, learn = { "argent_dawn" } } },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Better than a loud one, for cauldron guards and Scarlet scouts alike die easier when they don't see it coming. I was a loud blade all my life, and I've buried friends who'd still be breathing if we'd learned your way sooner." } },
      choices = {
        { text = "I still fight with honor, even unseen.", next = "BACK", reply = "Good. Honour doesn't need an audience, only a clean blade.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Honor is for the living. The dead get no warning.", next = "BACK", reply = "Maybe not, and maybe that's right out here. I've buried enough honourable friends to stop arguing.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else, officer.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Fire is the answer to the dead who won't stay down, and nothing else I know is as quick. But these fields are still somebody's farms, and the Dawn means to give them back one day, so burn the corpses and spare the barns." } },
      choices = {
        { text = "Then I'll burn carefully. The land deserves a future.", next = "BACK", reply = "Good. Somebody may farm those fields again one day, and I'd like them to find soil and not cinders.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Burn everything. Clean ash is better than tainted barns.", next = "BACK", reply = "Clean ash is clean, I'll grant you. The Dawn will want words with you, though.", fx = { align = { light = -1 } } },
        { text = "Understood. Something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I'm trying to learn the Dawn's lesson late in life: look at the enemy, not the weapon. Turn that power of yours on the Scourge and I'll stand beside you. Turn it on the living, and I'll be the first to stop you." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "The Dawn looks at the enemy, not the weapon. It is harder when the weapon stands at your heel and stinks of the blood my people drank. Turn that thing on the Scourge and I'll stand beside you, but if it turns on the living, I'll be the first to stop it." },
      },
      choices = {
        { text = "Fair. If I ever fall to it, stop me.", next = "BACK", reply = "I will, and I'll do it cleanly. Fair is fair.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "It's only a weapon, officer. Your fear makes you weak.", next = "BACK", reply = "Perhaps, but I've seen what that weapon did to my people. I'll keep my fear and my axe both.", fx = { align = { light = -1 } } },
        { text = "Let's talk of other things.", next = "BACK" },
      },
    },
    why = {
      big = true,
      lines = {
        { id = "w_default", text = "I had years in the camps after the war to think, and when I got out, I wanted a fight I could be proud of. The Scourge is the only enemy everyone agrees on, and that's a rare thing.", fx = { learn = { "argent_dawn" } } },
      },
      choices = {
        { text = "That's honorable.", next = "BACK", reply = "It's late, and it's honest. I'll take that.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "The camps?", next = "camps" },
        { text = "The Horde needs you more.", next = "BACK", reply = "Maybe it does, but the Horde has many warriors and the Dawn has few orcs. I'll stay.", fx = { affinity = -1, align = { order = 1 } } },
      },
    },
    camps = {
      lines = {
        { id = "ca_default", text = "The humans' internment camps, where a great many orcs sat out the years after the Second War. Thrall freed us, and I honor him for it, but I'll spend what's left of my life where it does the most good." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    commission = {
      lines = {
        { id = "cm_default", text = "A scourgestone is the binding that holds a dead thing up, made solid when it falls. Bring them to me, and they'll never hold anything up again." },
      },
      choices = {
        { text = "And what do I get?", next = "stones" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    stones = {
      lines = {
        { id = "st_default", text = "The Dawn's respect, which counts for more than it sounds, for the Dawn keeps count and its quartermasters remember. Mostly you get fewer dead, though, and fewer graves for my grunts to dig." },
      },
      choices = {
        { text = "It's enough.", next = "BACK", reply = "It is. The Dawn remembers, and so do I.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Respect won't feed me, so I'll want something more solid.", next = "BACK", reply = "The quartermasters will see to the solid things, if you've earned them. I only count graves.", fx = { align = { honor = -1 } } },
      },
    },
    pureheart = {
      lines = {
        { id = "pu_default", text = "I do, and she writes back, mostly about rations and the weather and how many we've each lost that week. It's strange to share a war with someone you'd have fought ten years ago, but I wouldn't trade it." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 1 } } },
    },
    alliance = {
      lines = {
        { id = "al_default", text = "At my table, yes, and at the wall, so long as you fight the dead. The Forsaken won't love you, but they'll leave you be if I ask, and I've asked." },
      },
      choices = { { text = "Thank you, Garush.", next = "BACK", fx = { affinity = 2 } } },
    },
    orc = {
      lines = {
        { id = "or_default", text = "The Horde has thousands of young warriors, {g:brother|sister}, and the Dawn has very few orcs. If the dead take Tirisfal, Undercity falls with it, so this is the Horde's fight too, whatever anyone in Orgrimmar says." },
      },
      choices = {
        { text = "Lok'tar, then.", next = "BACK", reply = "Lok'tar ogar, {g:brother|sister}.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "Orgrimmar's right, and the Forsaken can bury their own dead.", next = "BACK", reply = "Then Orgrimmar can bury Tirisfal, too, when it falls. I'll stay here and keep the dead out of it.", fx = { affinity = -1, align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    x_shaman = {
      lines = {
        { id = "xs_default", text = "The shamans who pass through the Bulwark say the spirits here mutter like a sick old wolf, and some days they can't be heard at all over the plague. They fight anyway, and that's all the Dawn asks of anyone." },
      },
      choices = {
        { text = "The spirits will wake again when the plague is burned.", next = "BACK", fx = { affinity = 2 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "I've walked these fields long enough to learn a few things worth telling. Ask about any of these, friend." },
    },
    background = { { id = "tp_ba", text = "I'm an orc who fought the Horde's wars, sat in the camps, and came out wanting a better fight. I found one here.", next = "why" } },
    advice = { { id = "tp_ad", text = "Keep moving out there. The dead are slow, but they never stop, and they never tire of following." } },
    argent_dawn = { { id = "tp_dawn", text = "There are no kings and no warchiefs in the Dawn, only the dead and the people who won't let them win." } },
    scourge = { { id = "tp_scourge", text = "The Scourge is the one enemy that every people in this world can hate together. I spent my life killing for the Horde, and now I kill for something bigger, and it sits better on my shoulders." } },
    thrall = {
      { id = "tp_thrall", text = "The Warchief freed my people from the camps and gave us honor again. I serve the Dawn now, but I would still die for him if he asked." },
      { id = "tp_thrall2", when = { faction = "Horde" }, text = "You serve the Warchief, so serve him well, and remember that the Scourge is everyone's enemy. He would tell you the same." },
    },
    internment = { { id = "tp_internment", text = "I spent years in the human camps after the Second War, and I came out of them a slave without a cause. Thrall gave me one, and the Dawn gave me another." } },
    forsaken = { { id = "tp_forsaken", text = "The Forsaken are strange allies, but they hold this wall, and they hold it well. I don't ask what they eat, and they don't ask what I think of them." } },
    second_war = { { id = "tp_second_war", text = "I fought the humans in the Second War, and I lost. Now I fight beside some of them, and I haven't decided yet whether that's a victory." } },
    _none = { { id = "tp_none", text = "I don't know, friend, so ask Derrington, who knows everything and tells you half. An orc would tell you all of it or nothing." } },
  },
}
