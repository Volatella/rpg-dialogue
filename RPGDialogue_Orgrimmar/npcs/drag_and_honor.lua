-- Zilzibin Drumlore, the troll scholar in the Mighty Pen who can't get the Horde to listen about
-- the silithid, and Orokk Omosh, last smith of his line in the Valley of Honor. Voices: bibles/drag_and_honor.md
local P = RPGDialogueAPI:Pack("rpgd.orgrimmar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Zilzibin Drumlore: scholar of alien creatures, ignored and furious about it.
---------------------------------------------------------------------------
P:NPC {
  key = "zilzibin", id = TODO_NPC("Zilzibin Drumlore"), name = "Zilzibin Drumlore",
  bible = "bibles/drag_and_honor.md", role = "scholar", tier = "quest",
  communities = { "orgrimmar" }, temper = { "anxious", "sharp" }, values = { "curious", "honest" },
  notices = { "class", "race" },
  impression = {
    first = "He warns of the silithid, and nobody important is listening.",
    third = "{name} met Zilzibin Drumlore, a troll scholar in the Drag who studies the silithid.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my friend, come in, come in! You be one of de few who listen when I talk about de silithid, mon, and dat mean a great deal to me." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Bah, it's you. Mind de scrolls, and if you come to laugh at me about de silithid, Nerog already did it better." },
    { id = "g_hi", text = "Careful with the scrolls, please, because Nerog, who owns this shop, has them sorted by a system only he understands. Did you need somethin' from me?" },
    { id = "g_report", when = { questActive = TODO_QUEST("Zukk'ash Report") }, text = "Is that a report from Camp Mojache under your arm? Hadoken say he send one, so give it here, quick, mon." },
  },

  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren, good, your people listen to the land better than mine. Has anyone in Thunder Bluff felt the earth shiver down south lately?" },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "A druid of the Cenarion Circle, maybe? Your Circle's people in Silithus see more of these creatures than anyone, and I'd trade my whole shelf of Tanaris rubbings to read their notes." },
  },

  start = "hello",
  nodes = {
    w2bug = {
      lines = {
        { id = "w2b_troll", when = { race = "Troll" }, text = "Only a dead one, cousin, and that was plenty. Fizzledowser shipped me a leg from Tanaris packed in salt, longer than my arm, and I swear by every loa on the Echo Isles that it twitched when I first lifted the lid." },
        { id = "w2b_default", text = "Only a dead one, and that was plenty for me. Fizzledowser shipped me a leg from Tanaris packed in salt, longer than my arm, and I swear by the loa it twitched when I first lifted the lid." },
      },
      choices = {
        { text = "What did you learn from it?", next = "w2bug2" },
        { text = "A twitching leg sounds like your imagination.", next = "BACK", reply = "My imagination don't scratch at the lid of the jar all night, friend." },
        { text = "I have another question for you, Zil.", next = "BACK" },
      },
    },
    w2bug2 = {
      lines = { { id = "w2b2_default", text = "I learned the shell is harder than bronze and lighter than wood, and that the joints are built for digging, not for walking. Nothin' grow a leg like dat unless it means to spend its whole life tunnelling under someone else's feet." } },
      choices = { { text = "That is an unpleasant thought.", next = "BACK" }, { text = "I would rather hear about something else.", next = "BACK" } },
    },
    zz_nerog = {
      lines = { { id = "zz_nerog_l", text = "Nerog minds, but I buy more ink than anyone else in Orgrimmar, so he minds quietly. He keeps threatenin' to file me with the old scrolls if I sit still too long, and some days I think he means it." } },
      choices = {
        { text = "Does Nerog believe your warnings?", next = "zz_nerog2" },
        { text = "You do sit very still when you read.", next = "BACK", reply = "Still as a stone, so I don't miss a word. Somebody in this city has to read them." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    zz_nerog2 = {
      lines = { { id = "zz_nerog2_l", text = "He believes the reports are real, and he thinks they're somebody else's problem, which be what most of Orgrimmar think. I've stopped arguin' with him and started makin' him copies, so at least the warnings are kept somewhere safe." } },
      choices = {
        { text = "Copies are a good idea.", next = "BACK" },
        { text = "I had something else on my mind, Zil.", next = "BACK" },
      },
    },
    zz_isles = {
      lines = { { id = "zz_isles_l", text = "I left before Zalazane took them, which I count as luck and not wisdom. My elders thought a troll who wanted to read was a troll who didn't want to hunt, and dey weren't entirely wrong." } },
      choices = {
        { text = "Do you regret it?", next = "zz_isles2" },
        { text = "Reading has its own kind of hunting.", next = "BACK", reply = "Ya, mon, and the tracks I follow be on paper. They lead somewhere worse than any jungle." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    zz_isles2 = {
      lines = { { id = "zz_isles2_l", text = "Some days, when the reports are bad and nobody listens. But a hunter tracks what he can see, and a scholar tracks what's comin', and I'd rather see the silithid comin' than hear about them when they're at the gates." } },
      choices = {
        { text = "The Horde should heed you before it's too late.", next = "BACK", reply = "Been sayin' it for years, friend. Tell the Warchief's officers you heard it from a troll with ink on his fingers.", fx = { align = { order = -1 } } },
        { text = "The Horde has enemies enough close to home.", next = "BACK", reply = "Plenty, mon, and dat be the trouble. The enemy you can see always gets the axes first.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK", fx = { learn = { "silithid" } } },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Zilzibin Drumlore, scholar, though my friends call me Zil, and I have spent a long time studying the creatures that don't belong to any ordinary part of Azeroth. Lately one kind of creature takes up all my time, and it frighten me more dan any Alliance army." },
        { id = "h_zukk", when = { questDone = TODO_QUEST("Zukk'ash Report") },
          text = "Hadoken was wise to send that report, and you with it. The Zukk'ash in Feralas are silithid, sure as anything, and the Horde keeps choosin' to look the other way." },
        { id = "h_calm", when = { questDone = TODO_QUEST("Calm Before the Storm") },
          text = "Pestlezugg's report is the clearest yet, and I thank you for carryin' it. I only wish I knew what good it will do, because the Horde ignores every threat that doesn't fly an Alliance banner." },
      },
      again = {
        { id = "h_again", text = "Quick, mon, before Nerog file you." },
        { id = "h_again2", text = "I be listenin', though half my mind be on the next report." },
      },
      choices = {
        { text = "What are the silithid?", next = "silithid" },
        { text = "Who sends you these reports?", next = "reports" },
        { text = "Does nobody in the Horde listen to you?", next = "council" },
        { text = "What is this place, the Mighty Pen?", next = "pen" },
        { text = "The Circle has seen them in Silithus.", next = "circle", when = { class = "DRUID" } },
        { text = "Nerog doesn't seem to mind you taking up his shop.", next = "zz_nerog" },
        { text = "You left the Echo Isles to study?", next = "zz_isles" },
        { text = "Have you ever seen a silithid with your own eyes?", next = "w2bug" },
        { text = "Good luck with your studies, Zil.", next = "END" },
      },
    },
    silithid = {
      lines = { { id = "si_default", text = "Insects, on the surface, the size of a kodo and hungry in ways that don't make sense for any honest beast. They come up out of the ground in Silithus, in Tanaris, now in Feralas and Un'Goro, and every report say dere be more dan the last." } },
      choices = {
        { text = "Where do they come from?", next = "silithid2" },
        { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "silithid" } } },
      },
    },
    silithid2 = {
      big = true,
      lines = { { id = "s2_default", text = "From deep, deeper than anyone has dug, and I think something down there is drivin' them, though I can't prove it yet. They're a threat to the Horde and the Alliance both, and to the land itself, and I'd sit down with a human scholar tomorrow, ya, if it meant stoppin' them." } },
      choices = {
        { text = "Then work with the Alliance. This is bigger than us.", next = "BACK", reply = "You see it too, then, and I can't tell you how rare dat be in dis city. Help me get word to someone who'll listen, Horde or Alliance.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "The Horde should handle its own threats alone.", next = "BACK", reply = "And when the silithid come up through Orgrimmar's floor, the Horde can handle that alone too. I hope you be right, friend.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "silithid" } } },
      },
    },
    reports = {
      lines = { { id = "re_default", text = "Friends, mostly, scattered wherever the trouble be. Senior Surveyor Fizzledowser in Tanaris, Hadoken Swiftstrider at Camp Mojache, and Pestlezugg the alchemist in Gadgetzan, who studies the crater in Un'Goro." } },
      choices = {
        { text = "Goblins and tauren, writing to a troll?", next = "reports2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    reports2 = {
      lines = { { id = "r2_default", text = "Scholars write to whoever will read, friend, and I read everything. A goblin's report be mostly invoices, but whatever's left between the bills is usually right." } },
      choices = { { text = "Can we turn to something else, Zil?", next = "BACK" } },
    },
    council = {
      big = true,
      lines = { { id = "co_default", text = "The Warchief himself might act if the facts were laid before him, but he's beset on every side by advisers who'd have us chase the Alliance out of Ashenvale first. Meanwhile the ground under Silithus gets hollower every season, and the fools call dat patience." } },
      choices = {
        { text = "The Alliance is the threat we can see. Deal with it first.", next = "BACK", reply = "The Warchief's advisers say the same, and they've never seen a silithid hive. The Alliance can wait; what be under Silithus won't.", fx = { align = { honor = -1 } } },
        { text = "Then I'll carry your reports wherever they need to go.", next = "BACK", reply = "Would you? Oh, friend, dat be more help than I've had in a year. Take these, and get them to someone who'll read them.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    pen = {
      lines = { { id = "pn_default", text = "Nerog's shop, scrolls and inks and paper, and the only quiet place in the Drag. He lets me keep my desk here so long as I buy my ink from him, which I would anyway, since nobody else in Orgrimmar sells any worth havin'." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    circle = {
      lines = { { id = "ci_default", text = "You've seen more of Silithus than anyone in Orgrimmar, and I beg you, mon, write it down for me. If the Circle and the Horde's scholars kept the same notes, we might find out what's under that desert before it finds us." } },
      choices = { { text = "Let me take this another way, Zil.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I left the Echo Isles to study, which my family thought was a terrible waste of a good spear arm. Dey probably right." } },
    advice = { { id = "tp_ad", text = "Write everythin' down, friend. A thing you saw once is a story, but a thing you wrote down is evidence." } },
    _none = { { id = "tp_none", text = "Not my field, mon, and I got too many fields as it is." } },
  },
}

---------------------------------------------------------------------------
-- Orokk Omosh: the last of twenty generations of smiths.
---------------------------------------------------------------------------
P:NPC {
  key = "orokk", id = TODO_NPC("Orokk Omosh"), name = "Orokk Omosh",
  bible = "bibles/drag_and_honor.md", role = "blacksmith", tier = "quest",
  communities = { "orgrimmar" }, temper = { "proud", "warm" }, values = { "loyal", "honest" },
  notices = { "craft", "class" },
  impression = {
    first = "He is the last Omosh and seeks someone worthy of his secrets.",
    third = "{name} met Orokk Omosh, the last smith of the Omosh line in Orgrimmar's Valley of Honor.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "The one who carries the Omosh secrets! Orokk is so glad to see you, friend, and he has been saving a story for you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Orokk sees you have come back. Orokk is working, so stand back from the sparks and say what you want, quickly." },
    { id = "g_hi", text = "Orokk is working, so stand back from the sparks, or stand close and learn something." },
    { id = "g_smith", when = { profession = "Blacksmithing" }, text = "A smith! Orokk can see it in your forearms. Come, come, let Orokk look at your hands." },
    { id = "g_dance", when = { questDone = TODO_QUEST("Joys of Omosh") }, text = "There is the one who carries the Omosh secrets! Orokk is happy every time he sees you." },
  },

  notice = {
    { id = "n_craft", cat = "craft", when = { profession = "Blacksmithing" },
      text = "Your hammer hand has burns on the knuckles. That is good, because it means you lean in close, the way an Omosh does." },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "Your pauldron is riveted badly, warrior. Orokk would not let an apprentice send that out of the forge." },
  },

  start = "hello",
  nodes = {
    x4_drae = {
      lines = {
        { id = "x4_drae_1", text = "Orokk remembers a red sky and the smell of the forge in his grandfather's tent, and little else, because Orokk was very small. What he remembers best is the hammer, which was the same then as now, and that is a comfort." },
      },
      choices = {
        { text = "What did the forge look like?", next = "x4_drae2" },
        { text = "A hammer is a strange thing to remember first.", next = "BACK", reply = "Not for an Omosh. Orokk heard the hammer before he ever heard his father's voice." },
        { text = "Orokk has kept the best of it. Something else.", next = "BACK" },
      },
    },
    x4_drae2 = {
      lines = {
        { id = "x4_drae2_1", text = "It was dug into a hillside, and the wolves of the chieftains came to it in a line to be shod, and they never once bit an Omosh. Orokk's grandfather said a wolf knows who cares for its feet, and Orokk has found this true of orcs as well." },
      },
      choices = {
        { text = "That's a wise saying.", next = "BACK", reply = "It was his, and now it is yours. Keep it well." },
        { text = "Orcs and wolves aren't so different.", next = "BACK", reply = "Not so different at all. The best of both bite only when they must." },
      },
    },
    x4_name = {
      lines = {
        { id = "x4_name_1", text = "Orokk is the last. The Omosh are one now, and if Orokk does not say the name, no one will. When Orokk is gone, the name goes with him, unless someone else carries it." },
      },
      choices = {
        { text = "Could someone carry it who is not Omosh?", next = "x4_name2" },
        { text = "I'll remember the name, Orokk.", next = "BACK", reply = "The name lives a little longer, friend. Orokk thanks you for that." },
        { text = "That's a lonely thing. Something else.", next = "BACK" },
      },
    },
    x4_name2 = {
      lines = {
        { id = "x4_name2_1", text = "Orokk has wondered this for many winters. A name is not blood, and a smith who learns the Omosh way might carry it as well as any son. What do you think, friend, would you carry a name not your own?" },
      },
      choices = {
        { text = "I would, if I earned it with my hands.", next = "BACK", reply = "Then perhaps Orokk has found more than a student. Come and show Orokk your work.", fx = { trait = { kind = 1 } } },
        { text = "A name should stay with its blood.", next = "BACK", reply = "That is what Orokk's father said. Orokk is no longer sure he was right.", fx = { trait = { stern = 1 } } },
        { text = "I'm a blacksmith. I'll honour the Omosh at my anvil.", when = { profession = "Blacksmithing" }, next = "BACK", reply = "Then every bar you fold will say the name, and Orokk will be glad of it.", fx = { affinity = 1 } },
      },
    },
    w2hammer = {
      lines = { { id = "w2h_default", text = "This hammer came through the Dark Portal on the back of Orokk's grandfather, wrapped in a wolfskin, because he would not leave it on Draenor. When the humans put Orokk in the camps, Orokk buried it under the floor of his pen and slept on top of it for nine winters." } },
      choices = {
        { text = "The guards never found it?", next = "w2hammer2" },
        { text = "Nine winters sleeping on iron. That is stubborn.", next = "BACK", reply = "Stubborn is the Omosh way. Orokk would sleep on it nine more winters if he had to." },
        { text = "Let's speak of something else, Orokk.", next = "BACK" },
      },
    },
    w2hammer2 = {
      lines = {
        { id = "w2h2_smith", when = { profession = "Blacksmithing" }, text = "Never, because Orokk mended their locks so well that they stopped looking at Orokk at all. You are a smith, so you understand: a good tool is a piece of the family, and you do not give family to a jailer." },
        { id = "w2h2_default", text = "Never, because Orokk mended their locks so well that they stopped looking at Orokk at all. A good hammer is family, and Omosh do not give family to jailers." },
      },
      choices = { { text = "Your grandfather would be proud of you.", next = "BACK", fx = { affinity = 1 } }, { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Barbaric Battlements") } }, key = true, text = "Orokk Omosh, last of the Omosh, and this hammer has passed through twenty pairs of Omosh hands. Mountains of iron our family has shaped, and it stops with Orokk, because Orokk has no kin left and no children to teach." },
        { id = "h_smith", when = { ["not"] = { questDone = TODO_QUEST("Barbaric Battlements") }, profession = "Blacksmithing" },
          text = "Orokk cannot let the secrets of Omosh die with him, so the legacy will go to a stranger if it must, Omosh or not. Prove to Orokk that you are a blacksmith, and Orokk will teach you what his father taught him." },
        { id = "h_after", when = { questDone = TODO_QUEST("Barbaric Battlements") },
          text = "The bloodline will fade, but the legend of Omosh will go on in your forge. Orokk sleeps better now, and that is true." },
      },
      again = {
        { id = "h_again", text = "Orokk can talk and hammer at the same time." },
        { id = "h_again2", text = "The forge is hot and Orokk is in a good mood. Good time to ask." },
      },
      choices = {
        { text = "Tell me about the Omosh family.", next = "family" },
        { text = "What would you have me prove?", next = "test", when = { ["not"] = { questDone = TODO_QUEST("Barbaric Battlements") }, profession = "Blacksmithing" } },
        { text = "What is the Omosh Dance of Joy?", next = "dance", when = { questDone = TODO_QUEST("Joys of Omosh") } },
        { text = "Who else works the forges here?", next = "neighbours" },
        { text = "I'm no smith. Could I learn?", next = "learn", when = { class = "WARRIOR" } },
        { text = "Tell Orokk the story of his hammer.", next = "w2hammer" },
        { text = "Do you remember Draenor at all?", next = "x4_drae" },
        { text = "You always speak of yourself by name.", next = "x4_name" },
        { text = "I'll let you work.", next = "END" },
      },
    },
    family = {
      lines = { { id = "fa_default", text = "The first Omosh shod the wolves of the Frostwolf chieftains in Draenor, before there was ever a Horde. Orokk's father made axes for the Second War, and Orokk mended the guards' locks in the camps, which is a smaller thing, but it got some of us out." } },
      choices = {
        { text = "Mending locks for the guards? Tell me.", next = "keys" },
        { text = "Why not take an apprentice of your blood?", next = "heir" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    keys = {
      lines = { { id = "ke_default", text = "The humans made Orokk mend their locks, because Orokk was good with small metal. Orokk mended them, and he kept a few spare keys in his cheek, and when Thrall came, there were some doors the guards could not hold shut." } },
      choices = { { text = "I have another question for you, Orokk.", next = "BACK", fx = { affinity = 1 } } },
    },
    heir = {
      big = true,
      lines = { { id = "he_default", text = "There is no Omosh blood left but Orokk's, and Orokk is old. Some say a family secret should die with the family, but Orokk thinks a secret that dies is only a waste of good iron." } },
      choices = {
        { text = "Skill matters more than blood. Teach whoever is worthy.", next = "BACK", reply = "Orokk thinks the same, but Orokk's fathers would not. Perhaps you'll help Orokk find someone worthy.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "A family's secrets belong to the family.", next = "BACK", reply = "So the secret dies with Orokk, and so do twenty generations of good iron. Orokk does not like that ending.", fx = { align = { order = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    test = {
      lines = { { id = "te_default", text = "Bring Orokk two patterned bronze bracers, two bronze greatswords and two sharp claws, so Orokk can see your work and judge it. Then Orokk has more: iron pauldrons, and a breastplate with tusks, and horns that make the enemy afraid." } },
      choices = {
        { text = "Sharp claws on bracers? Is that tradition?", next = "claws" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    claws = {
      lines = { { id = "cl_default", text = "Orokk's father put claws on the bracers, and his father before him, and Orokk will not be the one who stops. Also, a smith who can hunt the beast for his own trimmings waits on no one." } },
      choices = { { text = "Let's speak of something else, Orokk.", next = "BACK" } },
    },
    dance = {
      lines = { { id = "da_default", text = "Orokk is not crying, there is soot in his eye. The dance is the last Omosh secret, and you know it now, so when you finish a great piece you must dance, because the Omosh always dance, and then the iron remembers." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    neighbours = {
      lines = { { id = "ne_default", text = "Saru Steelfury trains the young smiths, and he is good, but he is always in a hurry. The weaponsmiths and armorsmiths keep their own fires nearby and argue about which is better, and Orokk says both are better when they stop arguing." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    learn = {
      lines = { { id = "lr_default", text = "Go to Saru Steelfury and learn to fold the metal first, friend. When your hands know the hammer, come back to Orokk, and he will see if they know the Omosh way." } },
      choices = { { text = "Can we turn to something else, Orokk?", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Orokk was born under a forge in Draenor and has been under one ever since. It is a good place to be born." } },
    advice = { { id = "tp_ad", text = "Never quench a blade in anger. The iron knows, and it will break when you need it most." } },
    _none = { { id = "tp_none", text = "Orokk does not know. Orokk knows metal, and that is not metal." } },
  },
}

---------------------------------------------------------------------------
-- Mayhoa Skyhoof, "Girl with Puppies": a tauren calf who walks the Drag and the Valley of Honor
-- with a basket of prairie wolf pups to sell. Light entry.
---------------------------------------------------------------------------
P:NPC {
  key = "mayhoa_skyhoof", id = TODO_NPC("Mayhoa Skyhoof"), name = "Mayhoa Skyhoof", title = "Girl with Puppies",
  gender = "female", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "cheerful" }, values = { "nature" },
  notices = { "race", "class", "pet" },
  impression = {
    first = "A tauren calf wandering the Drag with a carrier full of prairie wolf pups, every one of them trying to climb out at once.",
    third = "{name} met Mayhoa Skyhoof, a tauren girl selling prairie wolf pups in Orgrimmar.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Oh, it's you! Come see the puppies! They've been asking for you, I swear they have." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "The puppies are sleeping. Please keep your voice down, and your hands to yourself." },
    { id = "g_default", text = "Do you want to see the puppies? They're prairie wolves from Mulgore, and they need good homes before they chew through my basket." },
    { id = "g_tauren", when = { race = "Tauren" }, text = "You're from home! Do you want a puppy? They're Mulgore wolves, so they'll like you better than these orcs." },
    { id = "g_hunter", when = { class = "HUNTER", pet = { type = "Beast" } }, text = "You've got a pet already, so you'll know how to look after one of mine, won't you?" },
    { id = "g_back", when = { metBefore = true }, text = "It's you again! I've only got four left now. Well, four and a half; one's very small." },
  },
  notice = {
    { id = "n_scourge", cat = "race", when = { race = "Scourge" },
      text = "The puppies are growling at you. Don't be sad; they growl at every Forsaken on the Drag, and at the bats." },
    { id = "n_wolf", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Oh, look, {pet} wants to sniff them! Gently, gently. See, they're friends already." },
  },
  start = "hello",
  nodes = {
    x4_names = {
      lines = {
        { id = "x4_names_1", text = "All of them! That one's Stomp, because he walks on everybody, and the grey one's Rain, because she cried the whole first night, and the little one with one white paw is Grass, which my uncle says is a silly name but it isn't." },
      },
      choices = {
        { text = "Grass? That's his name?", next = "x4_names2" },
        { text = "Those are good tauren names.", next = "BACK", reply = "You are kind! I picked every one of them myself." },
        { text = "I can't keep track of them all. Something else.", next = "BACK" },
      },
    },
    x4_names2 = {
      lines = {
        { id = "x4_names2_1", text = "He loves to roll in it! There isn't any grass here at all, so he has to roll in dust instead, and he looks so sad about it. I promised him I'd take him home to Mulgore one day so he can roll in real grass." },
      },
      choices = {
        { text = "He'll love that.", next = "BACK", reply = "I know! I tell him every night so he doesn't forget.", fx = { affinity = 1 } },
        { text = "A wolf won't remember a promise.", next = "BACK", reply = "He will so! He's very smart. Smarter than Stomp, anyway." },
      },
    },
    x4_home = {
      lines = {
        { id = "x4_home_1", text = "Every single day! There's no grass here and everything is red and loud, and the orcs shout even when they're happy. But my uncle says we're going home after he sells his hides, so I only have to be brave a little longer." },
      },
      choices = {
        { text = "What do you miss most?", next = "x4_home2" },
        { text = "You're very brave already.", next = "BACK", reply = "Do you really think so? I'm only brave in the daytime, though." },
        { text = "Then I hope he sells them quickly. Something else.", next = "BACK" },
      },
    },
    x4_home2 = {
      lines = {
        { id = "x4_home2_1", text = "The smell after the rain, and my mother's cornbread, and lying in the grass at Bloodhoof watching the kodo walk past. Have you been to Mulgore? Did you like it?" },
      },
      choices = {
        { text = "I have. It's the most peaceful place I've seen.", next = "BACK", reply = "It is! I'm going to tell my mother you said so.", fx = { trait = { kind = 1 } } },
        { text = "I grew up there, little one.", when = { race = "Tauren" }, next = "BACK", reply = "Oh! Then you know about the rain smell! Nobody here believes me about it.", fx = { affinity = 1 } },
        { text = "Not yet, but I'd like to go.", next = "BACK", reply = "You should! Go to Bloodhoof and say Mayhoa sent you, and they'll give you cornbread, probably." },
      },
    },
    w2feed = {
      lines = {
        { id = "w2f_tauren", when = { race = "Tauren" }, text = "Same as at home, plainstrider scraps and a little milk, only here I have to beg for the scraps. The cooks at the inn give me bones if I sweep for them, and the puppies think I'm the greatest hunter in Durotar." },
        { id = "w2f_default", text = "Meat scraps, mostly, and a little milk when I can get it. The cooks at the inn give me bones if I sweep for them, and the puppies think I'm the greatest hunter in all of Durotar." },
      },
      choices = {
        { text = "Does Little Thunder share with the others?", next = "w2feed2" },
        { text = "Sweeping for bones. You work hard for them.", next = "BACK", reply = "Somebody has to! They'd eat the floor if I let them." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w2feed2 = {
      lines = { { id = "w2f2_default", text = "No! She steals from everybody and then hides it in my bedroll, so I wake up on a pile of bones. My uncle says that means she'll be a good hunter, and I said she'd better be, because she smells terrible." } },
      choices = { { text = "She sounds like a fine little wolf.", next = "BACK" }, { text = "Let me take this in another direction.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I walk up and down the Drag and through the Valley of Honor all day, because the warriors there are the ones who pretend they don't want a puppy and then buy two. This one's the runt, but she's the bravest, and she bit a grunt yesterday." },
      },
      again = {
        { id = "h_again", text = "Hold still, he's chewing your boot. Was there more?" },
        { id = "h_again2", text = "Oh, don't mind that one, he only licks. What did you want to know?" },
      },
      choices = {
        { text = "Where did you find wolf pups?", next = "where" },
        { text = "Isn't Orgrimmar a rough place for a calf?", next = "rough" },
        { text = "Tell me about the runt.", next = "runt" },
        { text = "Does your family know you're here?", next = "family" },
        { text = "Who's bought one so far?", next = "buyers" },
        { text = "How should I care for a wolf pup?", next = "care", when = { class = "HUNTER" } },
        { text = "Orcs ride wolves, you know. Big ones.", next = "frostwolf", when = { race = "Orc" } },
        { text = "Let me see the puppies.", next = "BUSINESS" },
        { text = "What do you feed all these puppies?", next = "w2feed" },
        { text = "Have you named all of them, or just Little Thunder?", next = "x4_names" },
        { text = "Do you miss Mulgore?", next = "x4_home" },
        { text = "Good luck finding them homes.", next = "END" },
      },
    },
    where = {
      lines = { { id = "w_default", text = "Their mother was hurt out on the plains near Bloodhoof, and the braves brought the pups in. My family said I could keep one if I found homes for the rest, so I came all the way to Orgrimmar because there are more people here to say yes." } },
      choices = {
        { text = "What happened to the mother?", next = "mother" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    mother = {
      lines = { { id = "mo_default", text = "A Venture Company trap got her leg. The braves let her go after they took it off, and she ran away limping, and I cried for a whole day. I still think she's out there looking for them." } },
      choices = {
        { text = "Then the goblins should pay for it.", next = "BACK", reply = "My uncle said that! He said it a lot louder, though.", fx = { align = { honor = -1 } } },
        { text = "She's free, and her pups are safe. That's enough.", next = "BACK", reply = "You think so? I like that. I'll tell the puppies tonight.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    rough = {
      lines = { { id = "r_default", text = "Everyone says that, but the orcs are nice when you have puppies. The big ones in the Valley of Honor go all soft, and one of them told me the Frostwolf clan rides wolves into battle, so it's practically a Horde tradition." } },
      choices = {
        { text = "A calf shouldn't be wandering alone here.", next = "BACK", fx = { align = { order = 1 } } },
        { text = "Good for you. Go where you please.", next = "BACK", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    runt = {
      lines = { { id = "ru_default", text = "Her name is Little Thunder, and she's going to be my one, the one I keep. She bit the grunt because he poked the basket with his axe handle, and he laughed so hard he gave me a copper for her bravery." } },
      choices = {
        { text = "She'll make a fine wolf someday.", next = "runt2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    runt2 = {
      lines = { { id = "ru2_default", text = "She will, and when I'm grown I'm going to be a hunter like the ones on Hunter Rise, and she'll walk beside me everywhere. Mother says I have to grow first, which is very unfair." } },
      choices = { { text = "Growing goes faster than you think. Something else.", next = "BACK" } },
    },
    family = {
      lines = { { id = "fa_default", text = "Of course they do! My uncle walked the caravan road through the Barrens with me and he's at the inn, probably, talking to the orcs about kodo. There are lots of Skyhoofs, so if you meet one in Mulgore, say Mayhoa sold you a puppy." } },
      choices = { { text = "I'll do that. Something else.", next = "BACK" } },
    },
    buyers = {
      lines = { { id = "bu_default", text = "A troll from Sen'jin who said he'd teach it to dance, and an orc warrior who pretended it was for his son but kissed it on the nose when he thought I wasn't looking. And a Forsaken lady who wanted one, but the puppy wouldn't stop growling at her." } },
      choices = {
        { text = "Poor Forsaken lady.", next = "BACK", reply = "She is! So I gave her a scratch behind the puppy's ear instead, for free, and she almost smiled." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    care = {
      lines = { { id = "ca_default", text = "You're asking me? You're the hunter! Well, my mother says feed them meat, not bread, let them run every day, and never yell, because a wolf remembers yelling longer than it remembers kindness." } },
      choices = { { text = "Your mother sounds wise. Something else.", next = "BACK" } },
    },
    frostwolf = {
      lines = { { id = "fw_default", text = "That's what he said! Big as kodo, the grunt said, though I think he was teasing. Do you think one of mine could grow that big if I fed her enough?" } },
      choices = {
        { text = "If you feed her very well, maybe.", next = "BACK", reply = "Then I'm feeding her twice as much starting tonight!", fx = { affinity = 1 } },
        { text = "No, but she'll be a good wolf anyway.", next = "BACK", reply = "That's all right. I like her the size she is, really." },
      },
    },
  },
  topics = {
    venture_company = { { id = "tp_venture", text = "They hurt the puppies' mother with a trap. I don't like them at all." } },
    _none = { { id = "tp_none", text = "I don't know! Ask somebody grown up. Do you want a puppy, though?" } },
  },
}
