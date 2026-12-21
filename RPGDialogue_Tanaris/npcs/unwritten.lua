-- Tanaris, folk no earlier pass reached: Anachronos at the Caverns of Time, Andi Lynn in Gadgetzan, the lost robot
-- OOX-17/TN, Meridith the Mermaiden on Land's End Beach, the naga Zalashji, the turtle Torta, and the Stone Watcher
-- of Norgannon at the Uldum pedestal.
local P = RPGDialogueAPI:Pack("rpgd.tanaris")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Anachronos: bronze dragon, guardian of the Caverns of Time.
P:NPC {
  key = "tan_anachronos", id = TODO_NPC("Anachronos"), name = "Anachronos", gender = "male",
  role = "questgiver", tier = "quest",
  communities = {}, temper = { "grave", "ancient" }, values = { "time", "duty" },
  notices = { "race", "class" },
  impression = {
    first = "Anachronos is a bronze dragon, the heir of Nozdormu, who takes the shape of an old elf at the mouth of the Caverns of Time. He spoke to me as though he already knew how our conversation would end, and was being polite about it.",
    third = "{name} met Anachronos, heir of Nozdormu, at the Caverns of Time.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, champion, and the sands are glad of it. Few mortals walk so steadily through the hours given them." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return to the caverns. Time judges all things in the end, mortal, and I have not yet finished judging you." },
    { id = "g_default", text = "Ah, you have arrived. You are neither early nor late, which is more than most mortals manage." },
    { id = "g_brood", when = { reputation = { faction = "Brood of Nozdormu", min = "friendly" } }, text = "Champion. The sands have spoken of you, and for once they spoke kindly." },
    { id = "yg_0", when = { race = "Gnome" }, text = "A gnome. Your people measure time in gears and springs. Mine measure it in what must not be changed." },
    { id = "yg_1", when = { class = "MAGE" }, text = "You feel it, mage, do you not, the stillness around these caverns? Do not reach for it." },
  },
  notice = {
    { id = "n_nelf", cat = "race", when = { race = "NightElf" },
      text = "Kaldorei. I fought beside your people at the Scarab Wall a thousand years ago, and I remember the names of those who fell, even if you do not." },
  },
  start = "hello",
  nodes = {
    y_watch = {
      lines = {
        { id = "y_y_watch", text = "Longer than your kingdoms have stood. I watched Ahn'Qiraj sealed, and then I watched the sand cover the bones of that war. Most of my vigil is spent waiting, and waiting well is a skill your kind rarely learns." },
      },
      choices = {
        { text = "What do you wait for?", next = "y_wait" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_wait = {
      lines = {
        { id = "y_y_wait", text = "For the Scarab Wall to weaken, as it now does. The qiraji stir behind it, and the silithid crawl further north each season. When the wall fails, someone must be ready. I would prefer that it be you." },
        { id = "y_y_wait_v0", when = { race = "NightElf" }, text = "For the wall to weaken, kaldorei, as it now does. Your ancestors bled to raise it. I would prefer that their children be ready when it falls." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_mortal = {
      lines = {
        { id = "y_y_mortal", text = "I have watched mortals for ten thousand years, and you still surprise me. You build cities knowing they will fall, and you love knowing you will lose. My kind sees too far ahead for that kind of courage." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_flight = {
      lines = {
        { id = "y_y_flight", text = "The bronze flight guards the paths of time. Others of my brood stand watch in places you will never see. We seldom speak to one another, for there is little to say that the sands have not already said." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_choose = {
      lines = {
        { id = "y_y_choose", text = "Some of my flight believe we should show mortals what is to come, so you may prepare. Others believe the knowledge would break you. I have my answer. What is yours?" },
      },
      choices = {
        { text = "Some things must stay hidden. Keep your silence.", next = "BACK", reply = "That is the burden of my flight. I am glad you understand it.", fx = { align = { order = 1 } } },
        { text = "Tell us. We deserve to face what comes.", next = "BACK", reply = "Bold. Perhaps you do. But deserving is not the same as surviving.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      big = true,
      lines = { { id = "h_default", text = "I am Anachronos, and I watch over these caverns for the Timeless One. Time is a river, mortal, and my brood stands on its banks to keep it from flooding." } },
      again = { { id = "h_again", text = "I have all the time there is, which is not the same as having patience." } },
      choices = {
        { text = "What lies in the Caverns of Time?", next = "caverns" },
        { text = "You fought at the Scarab Wall?", next = "wall" },
        { text = "Where is Nozdormu?", next = "nozdormu" },
        { text = "The scepter. What must I do?", next = "scepter", when = { questActive = TODO_QUEST("The Scepter of the Shifting Sands") } },
        { text = "How long have you kept watch?", next = "y_watch" },
        { text = "What do you think of mortals?", next = "y_mortal" },
        { text = "Tell me about the bronze flight.", next = "y_flight" },
        { text = "Should mortals be told what is to come?", next = "y_choose" },
        { text = "I study the arcane. Can time be bent?", next = "BACK", when = { class = "MAGE" }, reply = "That is precisely why my flight exists. Study fire, mage, and leave the river alone." },
        { text = "You wear that elf's shape like a heavy coat.", next = "w9_shape" },
        { text = "I'll leave you to your watch.", next = "END" },
      },
    },

    w9_shape = {
      lines = {
        { id = "w9_shape_d", text = "Perceptive. This form is small and slow, and it aches in the heat as a body does, but mortals will speak with an old elf where they would only flee from a dragon. I have worn it so long that I sometimes forget which shape is the disguise." },
        { id = "w9_shape_v1", when = { race = "NightElf" }, text = "You would know it, kaldorei. I chose your people's shape because the elves of old were the first to learn that dragons walked among them, and it seemed fitting to be remembered so. It aches in the heat, as all mortal shapes do." },
      },
      choices = {
        { text = "Do you ever forget which you are?", next = "w9_shape2" },
        { text = "Does Nozdormu wear a mortal shape too?", next = "w9_shape2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    w9_shape2 = {
      lines = { { id = "w9_shape2_d", text = "The Timeless One wears whatever shape a moment needs, and none of them for long. As for me, I remember, because remembering is my charge, but a dragon who spends a thousand years as an old elf learns a little of what it is to be one, and that is no bad thing." } },
      choices = {
        { text = "That sounds lonely.", next = "BACK", reply = "It is the price of watching. I pay it gladly, though not always cheerfully." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    caverns = {
      lines = { { id = "c_default", text = "All that was and all that may be, held in stillness. Mortals are not meant to walk there yet, and I would be grateful if you did not try." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    wall = {
      lines = { { id = "w_default", text = "A thousand years ago the qiraji poured out of Ahn'Qiraj, and the kaldorei could not stop them alone. My flight and the red, the blue and the green came to their aid, and together we raised the Scarab Wall and sealed the insects behind it." } },
      choices = {
        { text = "And Fandral Staghelm?", next = "fandral" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    fandral = {
      lines = { { id = "f_default", text = "He lost his son Valstann to the qiraji, and in his grief he shattered the scepter that sealed the wall. A father's sorrow is a terrible thing, and the cost of it may yet fall on all of you." } },
      choices = {
        { text = "He had every right to grieve.", next = "BACK", reply = "To grieve, yes. To break the key to the world's prison, perhaps not.", fx = { align = { order = -1 } } },
        { text = "His duty should have come first.", next = "BACK", reply = "You have not yet buried a child. I hope you never learn otherwise.", fx = { align = { order = 1 } } },
      },
    },
    nozdormu = {
      lines = { { id = "n_default", text = "Everywhere and nowhere, in every moment at once. The Timeless One sees what I cannot, and I serve him by not asking what that is." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    scepter = {
      lines = { { id = "s_default", text = "Gather its pieces from the dragons who keep them, and reforge it, and bring it to the Scarab Gong. Know that when the gates open, the qiraji will not be the only thing that wakes." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
  },
  topics = {
    ahnqiraj = { { id = "tp_yahnqiraj", text = "Behind the Scarab Wall the qiraji wait. I sealed them in once. I would rather not have to do it again." } },
    caverns_of_time = { { id = "tp_ycaverns_of_time", text = "The caverns are my charge. They are closed, and they will remain so while I stand here." } },
    bronze_dragonflight = { { id = "tp_bronze", text = "We keep time's path true, which means we watch more than we act. It is harder than it sounds." } },
    _none = { { id = "tp_none", text = "That thread is not mine to pull, mortal." } },
  },
}

-- Andi Lynn: Gadgetzan quest giver, The Dunemaul Compound.
P:NPC {
  key = "tan_andi_lynn", id = TODO_NPC("Andi Lynn"), name = "Andi Lynn", gender = "female",
  role = "questgiver", tier = "quest",
  communities = { "gadgetzan" }, temper = { "brisk", "angry" }, values = { "justice" },
  notices = { "race" },
  impression = {
    first = "Andi Lynn is a gnome in Gadgetzan with a grudge against the Dunemaul ogres, and she keeps a tally of what they have cost the town on a scrap of paper she will show anyone.",
    third = "{name} met Andi Lynn, a gnome in Gadgetzan with a grudge against the Dunemaul ogres.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's my favourite ogre-hunter! I crossed another line off my tally this morning, and I'd bet a silver you had something to do with it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. If you're here to work, the Dunemaul are still out there, and if you're not, I'm busy." },
    { id = "g_default", text = "You look like someone who can swing something heavy, and I have just the place for you to swing it. Have you heard of the Dunemaul?" },
    { id = "g_done", when = { questDone = TODO_QUEST("The Dunemaul Compound") }, text = "You took the fight to the Dunemaul, and the road's been quieter for it. I crossed three lines off my tally!" },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A dwarf! Good, you've got the shoulders for ogre work. Gnomes have the brains, dwarves have the shoulders." },
  },
  notice = {
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A fellow gnome! Then you know what it is to lose a home to brutes, and you'll understand why I'm so cross." },
  },
  start = "hello",
  nodes = {
    y_hist = {
      lines = {
        { id = "y_y_hist", text = "I came to Gadgetzan after Gnomeregan fell, with my cousin and a wagon of spare parts. We ran gear caravans to the ports for two years. Then the Dunemaul got bigger and bolder, and my cousin's wagon didn't come back." },
      },
      choices = {
        { text = "Your cousin is one of the missing?", next = "y_cousin" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_cousin = {
      lines = {
        { id = "y_y_cousin", text = "Fizzlecog Lynn, the best caravan driver in Tanaris, and the worst singer. Those goggles on Gor'marok's belt are his. I keep telling myself an ogre might take a prisoner for ransom. Ogres can't spell ransom, but they might." },
        { id = "y_y_cousin_v0", when = { race = "Gnome" }, text = "Fizzlecog Lynn, best driver in Tanaris and worst singer. You know how gnome families are, all cousins and opinions. I'll find him, or I'll find what's left." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_ogres = {
      lines = {
        { id = "y_y_ogres", text = "Dunemaul ogres are cleverer than the ones in Feralas, which is a terrifying sentence to say out loud. They watch the caravan schedules, and they wait for the ones without guards. Somebody is selling them our timetables, and I want to know who." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_traitor = {
      lines = {
        { id = "y_y_traitor", text = "If I find the goblin who's selling caravan times to the Dunemaul, the Bruisers will want him for themselves. I'd rather deal with him myself. Should I?" },
      },
      choices = {
        { text = "Hand him to the Bruisers. Let the law decide.", next = "BACK", reply = "Fine, fine. The law. It's slower, but I suppose it's fairer.", fx = { align = { order = 1 } } },
        { text = "Deal with him yourself. He owes you blood.", next = "BACK", reply = "Oh, I'd like that. I'd really like that. Just don't let the Bruisers hear it.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "The Dunemaul ogres hold a compound south of here, and they raid every caravan that passes close enough to smell. I've lost cargo, friends and nearly my eyebrows to them." } },
      again = { { id = "h_again", text = "My tally's waiting, so be brief." } },
      choices = {
        { text = "Why not go home and help retake Gnomeregan?", next = "al_home" },
        { text = "What do you want done?", next = "job" },
        { text = "Show me your tally.", next = "tally" },
        { text = "Isn't this a job for the Bruisers?", next = "bruisers" },
        { text = "How do you find Gadgetzan?", next = "gadgetzan" },
        { text = "Gnomeregan taught us plenty about brutes too.", next = "gnomeregan", when = { race = "Gnome" } },
        { text = "How did you end up in Gadgetzan?", next = "y_hist" },
        { text = "The ogres seem bolder here than anywhere else.", next = "y_ogres" },
        { text = "What will you do with whoever sold you out?", next = "y_traitor" },
        { text = "I'm a warrior. Ogres don't scare me.", next = "BACK", when = { class = "WARRIOR" }, reply = "Good! They scare me plenty, so between us we've got the right amount of fear." },
        { text = "Good luck with the ogres.", next = "END" },
      },
    },
    al_home = {
      lines = {
        { id = "alh_default", narr = "She fiddles with a gear in her pocket, turning it over and over.", text = "One fight at a time. Mekkatorque has an army of engineers for Gnomeregan, with its radiation and troggs and our own people, poisoned and mad. Out here, there's only me, and the Dunemaul took my cousin." },
      },
      choices = {
        { text = "Do you think he's still alive?", next = "al_ho_alive" },
        { text = "Will you go back, someday?", next = "al_ho_back" },
        { text = "Then make the Dunemaul pay, every one.", next = "al_ho_pay", fx = { align = { honor = -1 } } },
        { text = "Find your cousin first. Vengeance can wait.", next = "al_ho_find", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    al_ho_alive = {
      lines = {
        { id = "alha_default", text = "Ogres keep prisoners to work their camps, so maybe. I tell myself he's out there tinkering with their tools and making them break at the worst possible moment. That's what I'd do." },
      },
      choices = {
        { text = "That sounds like a gnome.", next = "BACK", reply = "It sounds like my cousin. He once rewired a goblin's shredder to dance.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    al_ho_back = {
      lines = {
        { id = "alhb_default", text = "When the High Tinker calls for every gnome to march, I'll march. Until then, a sandy town full of goblins is home. They're rude, but at least nothing here glows in the dark." },
      },
      choices = {
        { text = "That's a fair trade.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    al_ho_pay = {
      lines = {
        { id = "alhp_default", narr = "Her eyes harden behind her goggles.", text = "There's a tally for it. Every line is one less ogre on the road. When it's long enough, maybe it'll feel like enough. It hasn't yet." },
      },
      choices = {
        { text = "Maybe it never will.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    al_ho_find = {
      lines = {
        { id = "alhf_default", text = "You're right, and I know it. If you see a gnome in their compound, a skinny one with a bent nose, bring him back to me before you count a single ogre. Please." },
      },
      choices = {
        { text = "I'll look for him.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    job = {
      lines = { { id = "j_default", text = "Go to the compound and thin them out, and bring down their leader, Gor'marok the Ravager, if you can reach him. Ogres follow strength, so take theirs away and the rest may scatter." } },
      choices = {
        { text = "Gor'marok?", next = "gormarok" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    gormarok = {
      lines = { { id = "gormarok_default", text = "Big, even for an ogre, and he wears his victims' gear like trophies. I've seen my cousin's goggles on his belt, and I want them back." } },
      choices = {
        { text = "I'll bring the goggles back.", next = "BACK", when = { questBefore = TODO_QUEST("The Dunemaul Compound") }, fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    tally = {
      lines = { { id = "t_default", text = "Four caravans, eleven crates of gears, one prized pair of goggles and two good friends. The friends I count separately, in red ink, because I'm not ready to cross them out." } },
      choices = {
        { text = "Your friends might still be alive.", next = "friends" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    bruisers = {
      lines = { { id = "b_default", text = "The Bruisers guard the town, not the road, and they say the ogres are outside their contract. I say that's a fine way of saying they're scared." } },
      choices = {
        { text = "They're right to keep the walls.", next = "BACK", reply = "Hmph. Perhaps. But walls don't bring back cargo.", fx = { align = { order = 1 } } },
        { text = "Contracts won't stop the ogres. Fighting will.", next = "BACK", reply = "Exactly what I've been saying!", fx = { affinity = 1, align = { order = -1 } } },
      },
    },
    friends = {
      narr = "She runs a fingertip down the red ink without looking at it.",
      lines = { { id = "fr_default", text = "It's why I use red ink, you see, because red can still be scratched out and written over. Ogres take prisoners when they're feeling clever, which isn't often, but I've built my hopes on smaller odds." } },
      choices = {
        { text = "Then hope. I'll look for them in the compound.", next = "BACK", reply = "You will? Oh, thank you, I'll keep the ink wet.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Better to grieve now than hope for nothing.", next = "BACK", reply = "Maybe, but I'm a gnome, and gnomes don't do things in the sensible order.", fx = { align = { light = -1 } } },
      },
    },
    gadgetzan = {
      lines = { { id = "ga_default", text = "Hot, loud and full of goblins who'd sell you your own shadow, but the workshops are good and nobody minds a small explosion. It's the nearest thing to Tinker Town I've found in Kalimdor." } },
      choices = {
        { text = "Do the goblins treat you fairly?", next = "goblins" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    goblins = {
      lines = { { id = "go_default", text = "Fairly by goblin standards, which means they cheat everyone equally and they're honest about it. I'll take that over an ogre's club any day of the week." } },
      choices = { { text = "A low bar, but fair. Something else.", next = "BACK" } },
    },
    gnomeregan = {
      lines = { { id = "gn_default", text = "It did, didn't it, and we didn't even get to choose our brutes, they just came up from below with Thermaplugg's blessing. At least the Dunemaul are honest about wanting to smash things, which I suppose is something." } },
      choices = { { text = "Small mercies. Something else.", next = "BACK" } },
    },
  },
  topics = {
    dunemaul = { { id = "tp_ydunemaul", text = "The Dunemaul compound is south of town. Big ogres, bigger clubs, and a tally that keeps growing." } },
    fizzlecog = { { id = "tp_yfizzlecog", text = "My cousin. Lost on the road. I'll find him." } },
    _none = { { id = "tp_none", text = "Don't know, don't care. Ask me about ogres." } },
  },
}

-- Homing Robot OOX-17/TN.
P:NPC {
  key = "tan_oox17", id = TODO_NPC("Homing Robot OOX-17/TN"), name = "Homing Robot OOX-17/TN", gender = "male",
  role = "questgiver", tier = "service",
  communities = {}, temper = { "odd" }, values = { "duty" },
  notices = {},
  impression = {
    first = "OOX-17/TN is one of Oglethorpe Obnoticus's mechanical chickens, half buried in sand in the hills east of the Gaping Chasm and complaining about it in a flat metal voice.",
    third = "{name} found the Homing Robot OOX-17/TN in Tanaris.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Bzzt. Recognized: friendly unit. Morale subroutine engaged. Happy to see you, friend." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Bzzt. Recognized: unit of uncertain reliability. Proceeding with caution protocol." },
    { id = "g_default", text = "Bzzt. Distress mode active. Sand detected in all joints. Please notify Oglethorpe Obnoticus of Booty Bay." },
    { id = "yg_0", when = { race = "Goblin" }, text = "Bzzt. Goblin detected. Please do not attempt to sell this unit's components. They are not for sale. Please." },
  },
  start = "hello",
  nodes = {
    y_crash = {
      lines = {
        { id = "y_y_crash", text = "Bzzt. Crash log recovered. This unit was carrying cargo over the Tanaris desert when a sandstorm reduced visibility to zero. This unit made an unscheduled landing. The landing was unscheduled because it was a crash." },
      },
      choices = {
        { text = "What was the cargo?", next = "y_cargo" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_cargo = {
      lines = {
        { id = "y_y_cargo", text = "Cargo classified. This unit is authorised to say only that Oglethorpe Obnoticus will be very pleased if it arrives, and very cross if it does not. This unit prefers that he be pleased." },
        { id = "y_y_cargo_v0", when = { race = "Gnome" }, text = "Cargo classified. Gnomish engineer, you will understand that some prototypes are proprietary. Oglethorpe will be very cross if it is lost." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_afraid = {
      lines = {
        { id = "y_y_afraid", text = "Bzzt. Query unclear. This unit does not possess fear. This unit does possess a self-preservation subroutine that has been active continuously for six days. It feels similar to what organics describe." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_trust = {
      lines = {
        { id = "y_y_trust", text = "Bzzt. This unit's protocols require trusting any escort. Previous escorts include a goblin who tried to sell this unit's legs. Should this unit continue to trust organics?" },
      },
      choices = {
        { text = "Yes. Most of us mean well.", next = "BACK", reply = "Bzzt. Trust protocol reaffirmed. Thank you, organic.", fx = { align = { light = 1 } } },
        { text = "No. Trust no one but yourself.", next = "BACK", reply = "Bzzt. Trust protocol suspended. This unit will watch you carefully.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Homing Robot OOX-17/TN reporting. This unit crashed in the desert and is surrounded by wastewander bandits, which is statistically unfortunate." } },
      again = { { id = "h_again", text = "Bzzt. Awaiting instructions." } },
      choices = {
        { text = "Can you get home?", next = "home" },
        { text = "What's wrong with you?", next = "wrong" },
        { text = "Who is Oglethorpe Obnoticus?", next = "xogle" },
        { text = "What were you designed to do?", next = "xdesign" },
        { text = "Your paint is blistered from the sun.", next = "xpaint" },
        { text = "I'm a gnome engineer. Let me look at you.", next = "xgnome", when = { race = "Gnome" } },
        { text = "How did you crash?", next = "y_crash" },
        { text = "Are you afraid?", next = "y_afraid" },
        { text = "Do you trust your escorts?", next = "y_trust" },
        { text = "Your wiring looks loose.", next = "BACK", when = { class = "WARRIOR" }, reply = "Bzzt. Please do not hit this unit to fix it. That is a common misconception among warriors." },
        { text = "Good luck, chicken.", next = "END" },
      },
    },
    home = {
      lines = { { id = "ho_default", text = "Affirmative, if escorted to Steamwheedle Port. The bandits will attempt to disassemble this unit on the way, so please be vigilant and also fast." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    wrong = {
      lines = { { id = "w_default", text = "Flight system failure, sand ingress and mild embarrassment. Oglethorpe Obnoticus did not program the embarrassment, so this unit suspects it is the sand." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    xogle = {
      lines = { { id = "xxogle_d", text = "Bzzt. Oglethorpe Obnoticus is this unit's creator and a master gnomish engineer residing in Booty Bay. He builds homing robots and dislikes it when they fail to home, which is the current situation." } },
      choices = {
        { text = "Does he build many of you?", next = "xmany" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmany = {
      lines = { { id = "xxmany_d", text = "Affirmative. There are at least three OOX units in active distress across Kalimdor and the Eastern Kingdoms. This unit considers the failure rate statistically embarrassing for Mister Obnoticus." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xdesign = {
      lines = { { id = "xxdesign_d", text = "Bzzt. Primary function, homing flight back to Booty Bay with valuable cargo. Secondary function, broadcasting distress. This unit is currently excelling at its secondary function." } },
      choices = {
        { text = "Is a robot that fails still worth saving?", next = "xworth" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xworth = {
      lines = { { id = "xxworth_d", text = "Query is philosophical. This unit computes two acceptable answers and lacks the authority to choose between them." } },
      choices = {
        { text = "Yes. Everything that serves deserves rescue, even a machine.", next = "BACK", reply = "Bzzt. Gratitude subroutine activated. This unit will remember that response.", fx = { align = { light = 1 } } },
        { text = "No. A broken tool is just scrap.", next = "BACK", reply = "Bzzt. Logical but discouraging. This unit hopes you will escort it anyway.", fx = { align = { light = -1 } } },
      },
    },
    xpaint = {
      narr = "A small flap on its chest pops open, vents a puff of hot air and clanks shut again.",
      lines = { { id = "xxpaint_d", text = "Confirmed. Ambient temperature exceeds design tolerance by forty-two percent. This unit's paint warranty expired in the first hour of exposure." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xgnome = {
      lines = { { id = "xxgnome_d", text = "Bzzt. Gnomish engineer detected. Please do not open the casing without proper tools, as the last unit that was opened in the field is still missing its left leg." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    oglethorpe = { { id = "tp_yoglethorpe", text = "Oglethorpe Obnoticus. Creator. Master engineer. Occasionally forgets to feed his chickens." } },
    gadgetzan = { { id = "tp_ygadgetzan", text = "Gadgetzan. Goblin town. This unit's previous escort came from there." } },
    booty_bay = { { id = "tp_xbooty_bay", text = "Bzzt. Booty Bay is home. Home is where the charging station is." } },
    wastewander = { { id = "tp_xwastewander", text = "Bandits. Statistically hostile. Please avoid." } },
    _none = { { id = "tp_none", text = "Bzzt. Query not found. Please shake the sand out and try again." } } },
}

-- Meridith the Mermaiden: a lovesick naga off Land's End Beach.
P:NPC {
  key = "tan_meridith", id = TODO_NPC("Meridith the Mermaiden"), name = "Meridith the Mermaiden", gender = "female",
  role = "questgiver", tier = "quest",
  communities = { "tanaris_coast" }, temper = { "dreamy" }, values = { "love" },
  notices = { "race" },
  impression = {
    first = "Meridith is a naga who lives in the surf off Land's End Beach, and she is in love with Narain Soothfancy, who crashed a flying machine into her bay once and has never been the same. She sighs a great deal.",
    third = "{name} met Meridith the Mermaiden, a lovesick naga off the coast of Tanaris.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, you've come back! Did you bring a message from him? Sit by the water, and I'll sing you the newest song." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. I was singing, and you interrupted, and I don't think I want to finish it now." },
    { id = "g_default", text = "Oh! A visitor from the land. Did he send you? Please say he sent you." },
    { id = "g_song", when = { questDone = TODO_QUEST("Love Song for Narain") }, text = "Did he like the song? Don't tell me if he didn't. I'll sing another one anyway." },
    { id = "yg_0", when = { race = "NightElf" }, text = "An elf! My mother used to tell stories of elves. She said we were cousins, once, before the sea. I like that idea." },
  },
  start = "hello",
  nodes = {
    y_song = {
      lines = {
        { id = "y_y_song", text = "Would you like to hear it? It goes, 'Oh Narain, oh Narain, you fell from the sky like a beautiful rain.' I'm still working on the second verse. Nothing rhymes with Soothfancy." },
      },
      choices = {
        { text = "It's lovely, Meridith.", next = "y_lovely" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_lovely = {
      lines = {
        { id = "y_y_lovely", text = "You're kind. My sisters say it's dreadful, but my sisters sing about drowning sailors, which is in very poor taste. A love song is always better, even a bad one." },
        { id = "y_y_lovely_v0", when = { race = "Gnome" }, text = "You're kind, little gnome. Does Narain sing? I imagine him singing very badly, all elbows and enthusiasm. I'd love it anyway." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_fear = {
      lines = {
        { id = "y_y_fear", text = "Sometimes I worry that my kin will find out about Narain and come for him. The other naga don't like land-walkers, and they especially don't like the ones who make me happy." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_secret = {
      lines = {
        { id = "y_y_secret", text = "Should I tell Narain everything, the truth about what I am and what my kin do? Or let him go on thinking I'm a mermaid who sings?" },
      },
      choices = {
        { text = "Tell him the truth. Love needs honesty.", next = "BACK", reply = "Yes, the truth, then. I'll find the words. They won't rhyme, but I'll find them.", fx = { align = { order = 1 } } },
        { text = "Let him keep the dream. It's kinder.", next = "BACK", reply = "Perhaps. A dream is a lovely thing to give someone. I'll keep singing.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Meridith, and my heart belongs to Narain, the seer of the dunes. He fell out of the sky into my bay one day, and he was the most beautiful thing I had ever seen." } },
      again = { { id = "h_again", text = "Is there more? Tell me about him again." } },
      choices = {
        { text = "Narain? Soothfancy?", next = "narain" },
        { text = "A naga and a gnome?", next = "odd" },
        { text = "Can I take him a message?", next = "message", when = { questActive = TODO_QUEST("Love Song for Narain") } },
        { text = "Where do you live, Meridith?", next = "bay" },
        { text = "Narain's a gnome, like me. He's quite a catch.", next = "gnome", when = { race = "Gnome" } },
        { text = "Sing me your song.", next = "y_song" },
        { text = "Do you ever worry about him?", next = "y_fear" },
        { text = "Does Narain know what you are?", next = "y_secret" },
        { text = "Do you remember being an elf?", next = "BACK", when = { race = "NightElf" }, reply = "Me? No, I was born like this. But my grandmother remembered, she said, though she always cried when she tried." },
        { text = "I'll leave you to the sea.", next = "END" },
      },
    },
    narain = {
      lines = { { id = "n_default", text = "He crashed his gnomish machine into my waters and I pulled him out. He babbled about the future and the stars and his owl, and I knew at once." } },
      choices = {
        { text = "Does he love you back?", next = "back" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    back = {
      lines = { { id = "b_default", text = "He would, if only he remembered me. He hit his head quite hard, you see, so I sing to him from the shore and hope the words find their way." } },
      choices = {
        { text = "Love finds a way. Keep singing.", next = "BACK", reply = "I will! You are very kind, for a land-walker.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Let him go. It's kinder.", next = "BACK", reply = "Never. The sea never lets go of anything.", fx = { align = { light = -1 } } },
      },
    },
    odd = {
      lines = { { id = "o_default", text = "Love does not care what shape you are. My sisters laugh at me, but my sisters have never been rescued by a gnome who smelled of oil and dreams." } },
      choices = {
        { text = "What do your sisters say about him?", next = "sisters" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    message = {
      lines = { { id = "m_default", text = "Take him my song, and sing it to him, even if you sing badly. He will understand the words, even if the tune is lost." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    sisters = {
      lines = { { id = "si_default", text = "That he is small and dry and talks to an owl, which is all true, and that I should find someone with fins. They don't understand that I've had fins all my life, and I'm quite tired of them." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK" } },
    },
    bay = {
      lines = { { id = "ba_default", text = "In the warm water off the coast, where the sand is soft and the land-walkers' boats rarely come. From there I can see the dunes where Narain lives, if I swim up very high and squint." } },
      choices = {
        { text = "Isn't it lonely out there?", next = "lonely" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    lonely = {
      narr = "She trails her fingers through the water and watches the ripples go.",
      lines = { { id = "lo_default", text = "Only when the tide is low and the gulls are quiet, and then I sing until it's better. Songs are how the sea remembers things, and I want it to remember him." } },
      choices = { { text = "It will. Something else.", next = "BACK" } },
    },
    gnome = {
      lines = { { id = "gn_default", text = "He is, isn't he? You must know, then, how clever your people are and how lovely their little hands are with tools. Tell him a gnome agrees with me, and perhaps he'll listen." } },
      choices = { { text = "I'll put in a word. Something else.", next = "BACK" } },
    },
  },
  topics = {
    narain = { { id = "tp_ynarain", text = "Narain Soothfancy, the seer of the dunes. My heart's own gnome." } },
    naga = { { id = "tp_ynaga", text = "My kin are angry about the old days. I'm not. I'm too busy being in love." } },
    _none = { { id = "tp_none", text = "I know only the sea and my heart. Ask Narain, he knows everything." } },
  },
}

-- Zalashji: a solitary, peaceable naga.
P:NPC {
  key = "tan_zalashji", id = TODO_NPC("Zalashji"), name = "Zalashji", gender = "male",
  role = "citizen", tier = "service",
  communities = { "tanaris_coast" }, temper = { "wistful" }, values = { "solitude" },
  notices = {},
  impression = {
    first = "Zalashji is a lone naga who lives in a den on the Tanaris coast and comes out to stare at the sea. He is not hostile, which surprised me more than I would like to admit.",
    third = "{name} met Zalashji, a solitary naga on the Tanaris coast.",
  },
  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, land-dweller, and I find I am glad of it. Few stay to speak with me as you have." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You need not draw your weapon, land-dweller. I would rather you simply went your way." },
    { id = "g_default", text = "You need not draw your weapon, land-dweller. I have no quarrel with you, and no one else to quarrel with." },
    { id = "yg_0", when = { class = "PRIEST" }, text = "A priest. Do you pray to the moon, like the elves? My grandmother did, once, she told me. I do not know who I pray to." },
  },
  start = "hello",
  nodes = {
    y_den = {
      lines = {
        { id = "y_y_den", text = "This den was empty when I found it, except for crabs and the bones of a sailor. I buried the sailor and let the crabs stay. They are poor company, but they do not ask me why I left." },
      },
      choices = {
        { text = "Who was the sailor?", next = "y_sailor" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_sailor = {
      lines = {
        { id = "y_y_sailor", text = "I do not know. He wore a goblin's coat, and there was a ring on his finger. I kept the ring. Sometimes I wonder who waits for him, the way I once waited for my kin." },
        { id = "y_y_sailor_v0", when = { race = "Goblin" }, text = "I do not know. He wore a coat like yours, land-dweller, and a ring. I kept the ring. Perhaps you know whose it was." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_kin = {
      lines = {
        { id = "y_y_kin", text = "My kin are gathering, I think. I hear them in the water at night, singing the old songs louder than they used to. Something has woken their anger. I fear for the land-dwellers on this coast, and I cannot warn them without being hunted myself." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_warn = {
      lines = {
        { id = "y_y_warn", text = "If I warned the goblins of Gadgetzan that my kin are stirring, they would thank me, perhaps, and then hunt me. Should I warn them anyway?" },
      },
      choices = {
        { text = "Warn them. Lives are worth the risk.", next = "BACK", reply = "I will try. Perhaps a message, left on the shore. Thank you.", fx = { align = { light = 1 } } },
        { text = "Stay hidden. Protect yourself first.", next = "BACK", reply = "Yes. I have survived by hiding. I will hide a little longer.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Zalashji. I left the others of my kind and found this den, and I watch the water every day, though I no longer know what I am waiting for." } },
      again = { { id = "h_again", text = "You are still here. Speak, if you wish." } },
      choices = {
        { text = "How did you come to leave the others?", next = "leave" },
        { text = "What do you watch for?", next = "watch" },
        { text = "What is it like to be naga?", next = "xnaga" },
        { text = "Do you miss the sea?", next = "xsea" },
        { text = "You speak gently for a naga.", next = "xgentle" },
        { text = "I'm a night elf. Do you remember Azshara?", next = "xelf", when = { race = "NightElf" } },
        { text = "Tell me about your den.", next = "y_den" },
        { text = "What of your kin now?", next = "y_kin" },
        { text = "Should you warn the land-dwellers?", next = "y_warn" },
        { text = "Elune still remembers your kind.", next = "BACK", when = { race = "NightElf" }, reply = "Does she? Then she remembers more than I do. I would like to think it is true." },
        { text = "Do the pirates at Lost Rigger Cove trouble you?", next = "w9_pir" },
        { text = "Farewell, naga.", next = "END" },
      },
    },

    w9_pir = {
      lines = { { id = "w9_pir_d", text = "They do not see me, which is the same thing as peace. I watch their ships come and go along the coast, and I hear them sing badly in the night, and sometimes their dead come to rest in the water near my den." } },
      choices = {
        { text = "What do you do with their dead?", next = "w9_pir2" },
        { text = "They'd kill you if they saw you.", next = "BACK", reply = "They would, land-dweller, so I make sure they never do." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    w9_pir2 = {
      lines = { { id = "w9_pir2_d", text = "I give them back to the sand, land-dweller, above the tide line, so the crabs do not have them. My kin would take their gold and leave their bones, and I would rather be the kind of creature that buries strangers." } },
      choices = {
        { text = "Even pirates deserve that much.", next = "BACK", fx = { align = { light = 1 } }, reply = "They do. The sea does not ask what a man was, only that he is gone." },
        { text = "Let the sea keep them. They earned it.", next = "BACK", fx = { align = { light = -1 } }, reply = "Perhaps. But I am the one who must look at the water afterwards." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    leave = {
      lines = { { id = "l_default", text = "They are full of anger, about what was lost under the sea and who took it. I grew tired of anger, so I swam until I found a quiet beach." } },
      choices = {
        { text = "Peace was the right choice.", next = "BACK", reply = "Perhaps. It is lonely, but it is mine.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "You abandoned your people.", next = "BACK", reply = "They abandoned something first. I only followed.", fx = { align = { honor = -1 } } },
      },
    },
    watch = {
      lines = { { id = "w_default", text = "The tide, the gulls, the ships of the goblins. Once I watched for my kin to come and fetch me, but they never did, and now I watch only the tide." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    xnaga = {
      lines = { { id = "xxnaga_d", text = "It is to be changed and not to choose it. My ancestors were elves, once, before the Well's fall, and the sea took them and made them into this. I remember the shape of my grandmother's face, though she was cursed before I was born." } },
      choices = {
        { text = "How do you remember, then?", next = "xrem" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrem = {
      lines = { { id = "xxrem_d", text = "Through songs, through the stories we tell in the deep. Many naga remember with anger, and some remember with grief." } },
      choices = {
        { text = "Grief is more honest than anger.", next = "BACK", reply = "Perhaps. It is the path I have chosen, at least.", fx = { align = { honor = 1 } } },
        { text = "Your people have every right to their anger.", next = "BACK", reply = "That is what they would say. It is why I left.", fx = { align = { honor = -1 } } },
      },
    },
    xsea = {
      lines = { { id = "xxsea_d", text = "Every day, but the sea has others of my kind in it, and I do not wish to be with them. Here I have shallow water and silence, and that is enough for one who has seen too much." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xgentle = {
      narr = "He coils a little tighter in the shallows, and the water around him barely ripples.",
      lines = { { id = "xxgentle_d", text = "Gentleness is a choice, land-dweller, like cruelty. Most of my kind choose cruelty because it was chosen for them. I chose differently, and they did not forgive me." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xelf = {
      lines = { { id = "xxelf_d", text = "Not her face, only her name, spoken with love and dread in the same breath. Your people and mine were one, once. Perhaps that is why I do not attack you." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    gadgetzan = { { id = "tp_ygadgetzan", text = "The goblins' town. I see their lights at night, far off. I do not go closer." } },
    sea = { { id = "tp_ysea", text = "The sea is full of my kin. That is why I stay in the shallows." } },
    azshara = { { id = "tp_xazshara", text = "A name spoken with love and dread. I do not speak it often." } },
    naga = { { id = "tp_xnaga", text = "My kind are bitter. I am not, or I try not to be." } },
    _none = { { id = "tp_none", text = "I do not know, land-dweller. The sea does not tell me such things." } } },
}

-- Torta: Tooga's mate, a turtle.
P:NPC {
  key = "tan_torta", id = TODO_NPC("Torta"), name = "Torta", gender = "female",
  role = "citizen", tier = "service",
  communities = {}, temper = { "cross", "fond" }, values = { "family" },
  notices = {},
  impression = {
    first = "Torta is a talking turtle, the mate of the wandering Tooga, and she has been waiting for him for longer than she cares to say. She speaks slowly and pointedly.",
    third = "{name} met Torta, the turtle waiting for Tooga.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "<Torta looks at you, and then blinks slowly. It may be the warmest thing a turtle can do.> You are not Tooga, but you are acceptable." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "<Torta looks at you, and then pointedly away from you.> You are not Tooga. You are not anybody." },
    { id = "g_default", text = "<Torta looks at you, and then past you, and then back at you.> You are not Tooga." },
    { id = "g_done", when = { questDone = TODO_QUEST("Tooga's Quest") }, text = "Tooga is home, thanks to you. Torta is very cross with Tooga, and very glad." },
    { id = "yg_0", when = { race = "Tauren" }, text = "<Torta looks up at you for a very long time.> You are big, like a turtle. But not as slow. Torta forgives you." },
  },
  start = "hello",
  nodes = {
    y_young = {
      lines = {
        { id = "y_y_young", text = "When Torta was young, the desert was smaller, and there was more water. Tooga and Torta swam in the pools near the old troll city, before the trolls got angry. Now the pools are dry, and the trolls are still angry." },
      },
      choices = {
        { text = "Do you miss the pools?", next = "y_pools" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_pools = {
      lines = {
        { id = "y_y_pools", text = "Torta misses the water. Torta does not miss the trolls. The trolls tried to eat Tooga once, and Torta bit one on the toe. He hopped a long way. Torta still remembers it fondly." },
        { id = "y_y_pools_v0", when = { race = "Troll" }, text = "Torta misses the water. Torta does not miss the trolls. No offence. Torta bit one on the toe, once. He hopped a long way." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_sea = {
      lines = {
        { id = "y_y_sea", text = "Tooga wants to go to the sea, someday. Torta says the sea is too big and too wet. Tooga says that is the point. Torta does not understand Tooga, but Torta will go, if Tooga goes." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_tooga = {
      lines = {
        { id = "y_y_tooga", text = "When Tooga comes home, Torta will be very cross. Should Torta be very cross, or only a little cross?" },
      },
      choices = {
        { text = "Very cross. He should know he scared you.", next = "BACK", reply = "Yes. Torta will be very cross. Tooga will learn. Slowly.", fx = { align = { order = 1 } } },
        { text = "Only a little. Be glad he's back.", next = "BACK", reply = "Hm. Torta will try. But Torta is very good at cross.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Tooga's Quest") } }, text = "Torta is waiting for Tooga, who went for a walk and did not come back. Turtles are patient, but Torta's patience is getting very thin." },
        { id = "h_done", when = { questDone = TODO_QUEST("Tooga's Quest") }, text = "Tooga says the desert was very big and very hot, and Torta says that is what happens when you wander off. We will be arguing about it for a hundred years." },
      },
      again = { { id = "h_again", text = "Torta is listening, slowly." } },
      choices = {
        { when = { ["not"] = { questDone = TODO_QUEST("Tooga's Quest") } }, text = "Where did Tooga go?", next = "where" },
        { when = { ["not"] = { questDone = TODO_QUEST("Tooga's Quest") } }, text = "How long have you waited?", next = "long" },
        { text = "How long have you and Tooga been together?", next = "xlong2" },
        { text = "What do turtles eat in the desert?", next = "xeat" },
        { text = "You seem very patient.", next = "xpatient" },
        { text = "I'm a druid. I understand turtles a little.", next = "xdruid", when = { class = "DRUID" } },
        { text = "What was the desert like when you were young?", next = "y_young" },
        { text = "Do you ever want to see the sea?", next = "y_sea" },
        { when = { ["not"] = { questDone = TODO_QUEST("Tooga's Quest") } }, text = "What will you do when Tooga comes home?", next = "y_tooga" },
        { text = "I can talk to animals a little.", next = "BACK", when = { class = "HUNTER" }, reply = "Torta is not an animal. Torta is a turtle. There is a difference." },
        { text = "Are there other turtles out here?", next = "w9_turtles" },
        { when = { ["not"] = { questDone = TODO_QUEST("Tooga's Quest") } }, text = "I'll look out for him.", next = "END" },
        { when = { questDone = TODO_QUEST("Tooga's Quest") }, text = "Tell Tooga I said hello, Torta.", next = "END" },
      },
    },

    w9_turtles = {
      lines = { { id = "w9_turtles_d", text = "There are sea turtles along the shore, who are big and rude and think they are better because they swim. Torta does not speak to them, and they do not speak to Torta, which is how Torta likes it." } },
      choices = {
        { text = "What did they do to you?", next = "w9_turtles2" },
        { text = "Maybe Tooga went to visit them.", next = "w9_turtles2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    w9_turtles2 = {
      lines = { { id = "w9_turtles2_d", text = "One of them said Torta's shell was small, a very long time ago, and Torta has not forgotten. If Tooga went to talk to the sea turtles, Torta will be even more cross than Torta already is, and that is very cross." } },
      choices = {
        { text = "Your shell looks perfectly fine to me.", next = "BACK", reply = "<Torta blinks slowly.> You are not Tooga, but you are not so bad." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    where = {
      lines = { { id = "w_default", text = "Out into the sand, looking at things. Tooga always looks at things, and then Tooga forgets which way home is." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    long = {
      lines = { { id = "l_default", text = "A long time, even for a turtle, which is a very long time. Torta is not worried, of course. Torta is only checking the horizon very often." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    xlong2 = {
      lines = { { id = "xxlong2_d", text = "Two hundred years, maybe more. Torta stopped counting when Tooga forgot her name day for the third time in a row." } },
      choices = {
        { text = "That's a long time to be married.", next = "xmarried" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xmarried = {
      lines = { { id = "xxmarried_d", text = "Torta does not know what married is, but Tooga is Torta's, and Torta is Tooga's. Some say mates should always stay close, and some say mates should go on walks alone sometimes." } },
      choices = {
        { text = "Mates should stay close. Tooga should not have wandered.", next = "BACK", reply = "Yes! Torta will tell Tooga a stranger agrees with Torta.", fx = { align = { order = 1 } } },
        { text = "Let Tooga wander. Everyone needs a little freedom.", next = "BACK", reply = "Hmph. You sound like Tooga. Torta is not pleased.", fx = { align = { order = -1 } } },
      },
    },
    xeat = {
      lines = { { id = "xxeat_d", text = "Cactus, when it is soft, and beetles, when they are slow. Torta is very good at slow beetles, though not as good as Tooga, who is better at everything except coming home." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xpatient = {
      narr = "She blinks once, very slowly, which may be the turtle equivalent of a sigh.",
      lines = { { id = "xxpatient_d", text = "Turtles are patient, little one, but Torta is tired of being patient. Patience is for waiting; Torta would like a turn at something else." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xdruid = {
      lines = { { id = "xxdruid_d", text = "So you know how it is. The shell is heavy, the desert is hot and Tooga is foolish. Torta is glad someone understands." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    zul_farrak = { { id = "tp_yzul_farrak", text = "The troll city. Torta bit a troll there, once." } },
    sea = { { id = "tp_ysea", text = "Big and wet. Tooga wants to go. Torta is not sure." } },
    tooga = { { id = "tp_xtooga", text = "Torta's mate. Lost, then found. Foolish, always." } },
    tanaris = { { id = "tp_xtanaris", text = "Very big. Very hot. Tooga liked it, and Torta does not." } },
    _none = { { id = "tp_none", text = "Torta does not know. Torta is a turtle." } } },
}

-- Stone Watcher of Norgannon: titan projection at the Uldum pedestal.
P:NPC {
  key = "tan_stone_watcher", id = TODO_NPC("Stone Watcher of Norgannon"), name = "Stone Watcher of Norgannon", gender = "male",
  role = "scholar", tier = "service",
  communities = {}, temper = { "ancient" }, values = { "knowledge" },
  notices = { "race" },
  impression = {
    first = "The Stone Watcher of Norgannon is a projection that appears above the pedestal in the Valley of the Watchers, a titan record speaking to whoever has the right discs. It looked through me as though I were a footnote.",
    third = "{name} spoke with the Stone Watcher of Norgannon at the Uldum pedestal.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Discs accepted. Greetings, creature. Your record shows constructive interaction. Additional data may be shared." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Discs accepted. Greetings, creature. Your record shows irregularities. State your query precisely." },
    { id = "g_default", text = "Discs accepted. Greetings, creature. You have activated a record of the Keepers. State your inquiry." },
  },
  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "Earthen-derived. Your lineage is recorded. Your ancestors were made of stone, and their descendants have become flesh." },
  },
  start = "hello",
  nodes = {
    x8_stat = {
      lines = {
        { id = "x8_stat_1", text = "Watchers. Constructs set to guard the approach to Uldum, each one tasked to observe and to wait. They stand as they were placed, and they will stand until they are commanded otherwise, or until the world itself is unmade." },
        { id = "x8_stat_2", when = { race = "Dwarf" }, text = "Watchers. Constructs of the same lineage as those your earthen-derived kin found in Uldaman. They guard the approach to Uldum and will stand until commanded otherwise, or until the world itself is unmade." },
      },
      choices = {
        { text = "Do they see us?", next = "x8_stat2" },
        { text = "Guardians who never sleep. That's an unsettling thought.", next = "x8_stat2" },
        { text = "Let them watch. I have another question.", next = "BACK" },
      },
    },
    x8_stat2 = {
      lines = {
        { id = "x8_stat2_1", text = "They observe. Observation is not judgment. The Watchers record what passes before them, and that record is preserved, though no one has requested it in a very long time." },
      },
      choices = {
        { text = "Then someone should read it one day.", next = "BACK" },
      },
    },
    x8_name = {
      lines = {
        { id = "x8_name_1", text = "Query accepted. State your designation." },
      },
      choices = {
        { text = "Record that I came here of my own will.", next = "x8_name2" },
        { text = "Just call me a traveller.", next = "x8_name2" },
      },
    },
    x8_name2 = {
      lines = {
        { id = "x8_name2_1", text = "Designation recorded. Purpose of visit: inquiry. This record now contains one additional entry among many thousands. Your entry will persist as long as this construct persists, which is longer than you will." },
      },
      choices = {
        { text = "That's oddly comforting.", next = "BACK", reply = "Comfort is not a parameter of this record. Acknowledgment logged nonetheless." },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "This record was placed by Norgannon, keeper of lore. It speaks of the titans, of the shaping of this world and of those who were made to guard it." } },
      again = { { id = "h_again", text = "Further inquiry permitted." } },
      choices = {
        { text = "Who were the titans?", next = "titans" },
        { text = "What is behind these gates?", next = "gates" },
        { text = "Who was Norgannon?", next = "xnorg" },
        { text = "Who left this record, and for what purpose?", next = "xwhy" },
        { text = "Are you alive?", next = "xalive" },
        { text = "I'm a mage. What do the Keepers say of magic?", next = "xmage", when = { class = "MAGE" } },
        { text = "Uldaman holds a record like you.", next = "w9_uld" },
        { text = "What are the great statues in this valley?", next = "x8_stat" },
        { text = "Can you record my name?", next = "x8_name" },
        { text = "End the record.", next = "END" },
      },
    },

    w9_uld = {
      lines = { { id = "w9_uld_d", text = "Confirmed. The discs you carry were retrieved from the vaults of Uldaman, where a guardian named Archaedas was set to keep watch over the sleeping earthen. Records are distributed across many sites, so that no single loss erases the whole." } },
      choices = {
        { text = "What happened at Uldaman?", next = "w9_uld2" },
        { text = "I've seen Archaedas. He wasn't friendly.", next = "w9_uld2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    w9_uld2 = {
      lines = { { id = "w9_uld2_d", text = "Data degraded. The earthen of that vault were sealed in stone to sleep, and the guardian was instructed to wake only against intruders. Your presence here suggests the guardian has encountered you. *The projection flickers briefly.* Outcome not recorded." } },
      choices = {
        { text = "The outcome was me standing here.", next = "BACK", reply = "Noted. Record updated: creature persistent." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    titans = {
      lines = { { id = "t_default", text = "Makers of order, who shaped worlds and set guardians upon them. They are gone from this world now, and their works sleep." } },
      choices = {
        { text = "Who did they make?", next = "made" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    made = {
      lines = { { id = "m_default", text = "The earthen, shaped from stone, and the watchers who guard the titans' vaults, and others whose names this record does not hold. Some changed, as all things change, and that too was recorded." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    gates = {
      lines = { { id = "gates_default", text = "Uldum. Access is restricted. This record is not authorized to open the gates, only to speak of them." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    xnorg = {
      lines = { { id = "xxnorg_d", text = "Norgannon was a keeper of lore among the titans, tasked with recording the shaping of worlds. This record is one of many he left, so that those who came after might remember." } },
      choices = {
        { text = "Remember what?", next = "xremember" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xremember = {
      lines = { { id = "xxremember_d", text = "The order of creation. The making of the earthen and the guardians of the vaults. The sealing of what lies beneath. Further data restricted." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xwhy = {
      lines = { { id = "xxwhy_d", text = "To preserve knowledge against the passing of ages. Records decay, creations forget and even stone wears away under the wind of ages." } },
      choices = {
        { text = "Should such knowledge be shared?", next = "xshare" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xshare = {
      lines = { { id = "xxshare_d", text = "Query outside parameters. This construct may relay your judgment to the Keepers." } },
      choices = {
        { text = "Yes. Knowledge of creation belongs to all who seek it.", next = "BACK", reply = "Judgment recorded. Access level unchanged. Further inquiry permitted.", fx = { align = { order = -1 } } },
        { text = "No. Some truths should stay guarded.", next = "BACK", reply = "Judgment recorded. This aligns with Keeper protocol.", fx = { align = { order = 1 } } },
      },
    },
    xalive = {
      narr = "The light within the stone flickers, steadies and flickers again.",
      lines = { { id = "xxalive_d", text = "Negative. This construct is a projection of recorded will. It responds, but it does not want. That distinction is important." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xmage = {
      lines = { { id = "xxmage_d", text = "Magic is the arcane order of the cosmos, to be used with care. Uncontrolled arcane draws the attention of the Burning Legion. This warning has been recorded many times." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    titans = { { id = "tp_xtitans", text = "The makers. They shaped this world and moved on." } },
    uldum = { { id = "tp_xuldum", text = "Access restricted. The seal holds." } },
    _none = { { id = "tp_none", text = "That inquiry is outside this record's parameters." } } },
}

-- Elder Ragetotem: a tauren elder honoured in the Valley of the Watchers, Tanaris, during the Lunar Festival.
P:NPC {
  key = "tan_elder_ragetotem", id = 15573, name = "Elder Ragetotem", gender = "female",
  role = "elder", tier = "quest",
  temper = { "calm", "dry" }, values = { "ancestors", "tradition" },
  notices = { "race", "season" },
  impression = {
    first = "A tauren elder glowing softly in the desert heat, unbothered by the sand.",
    third = "{name} paid respects to Elder Ragetotem in Tanaris during the Lunar Festival.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You walk across the sand to me once more, and I am glad. The ancestors smile on those who return, child." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You come again. The ancestors are patient, and so am I, but I have not forgotten your last visit." },
    { id = "g_default", text = "Welcome, traveller. The sand is hot and the ancestors are near, so we will both bear it together." },
    { id = "g_done", when = { questDone = TODO_QUEST("Ragetotem the Elder") }, text = "You honoured me already. The desert remembers footprints a short while, but the ancestors remember longer." },
    { id = "yg_0", when = { race = "Troll" }, text = "Darkspear. Your people came to Kalimdor with nothing, as mine once wandered with nothing. Sit with me a moment." },
  },
  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" }, text = "Kin from the grasslands, far from home. You must miss the rain as much as I do." },
    { id = "n_lunar", cat = "season", when = { holiday = "lunar" }, text = "The festival lanterns burn even in Tanaris. The ancestors do not mind the heat." },
  },
  start = "hello",
  nodes = {
    x8_drag = {
      lines = {
        { id = "x8_drag_1", text = "From a distance, child, as the wise see dragons. The bronze ones keep the caverns at the edge of the sand, and they come and go in ways that confuse the eye, as if they were walking in more than one day at once. The goblins say they guard time itself, and for once I think the goblins are right." },
      },
      choices = {
        { text = "Do they ever speak with you?", next = "x8_drag2" },
        { text = "Dragons who guard time. That's beyond me.", next = "BACK", reply = "It is beyond us all, child, and perhaps that is the point." },
        { text = "Leave them their caverns. Something else, Elder.", next = "BACK" },
      },
    },
    x8_drag2 = {
      lines = {
        { id = "x8_drag2_1", text = "Once, a young bronze came to watch me as I stood here, and I asked what he was waiting for. He said that he was not waiting, he was remembering, and then he was gone, and I have never been sure which of us was the elder." },
      },
      choices = {
        { text = "A strange meeting.", next = "BACK" },
      },
    },
    x8_young = {
      lines = {
        { id = "x8_young_1", text = "I would ask that they learn to walk slowly. The young run everywhere, toward the fight and toward the next horizon, and they miss everything the land is trying to tell them. Tell me, child, do you walk or do you run?" },
        { id = "x8_young_2", when = { race = "Tauren" }, text = "Only that they learn to walk slowly, as our grandmothers did across the plains. The young run toward the fight and the next horizon and miss what the Earth Mother says. Tell me, child of the herds, do you walk or do you run?" },
      },
      choices = {
        { text = "I walk. The land has much to say.", next = "BACK", reply = "Walk, then. Already wiser than I was at your age.", fx = { trait = { kind = 1 } } },
        { text = "I run. There's too much to do.", next = "BACK", reply = "Then run, child, but stop now and then, or you will arrive with nothing.", fx = { trait = { brave = 1 } } },
        { text = "Which did you do, Elder?", next = "x8_young2" },
      },
    },
    x8_young2 = {
      lines = {
        { id = "x8_young2_1", text = "I ran, child, and fought, and earned my name, and only learned to walk when my legs would not let me run any more. That is why I tell the young to walk: not because I did, but because I wish I had." },
      },
      choices = {
        { text = "I'll remember that.", next = "BACK" },
      },
    },

    y_hist = {
      lines = {
        { id = "y_y_hist", text = "Long ago I hunted for the Ragetotem tribe, before Cairne gathered the tribes at Thunder Bluff. My tribe wandered the Barrens and the edge of these deserts, and I learned the sand's moods as a young bull." },
      },
      choices = {
        { text = "What is the sand's mood today?", next = "y_mood" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_mood = {
      lines = {
        { id = "y_y_mood", text = "Restless. Something stirs far to the south, in Silithus, where the bugs crawl. The sand carries it like a fever. The ancestors are uneasy, and their unease is mine." },
        { id = "y_y_mood_v0", when = { class = "SHAMAN" }, text = "Restless, shaman. You will feel it too, if you listen. Something stirs in the south, and the earth spirits do not like it." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_lunar = {
      lines = {
        { id = "y_y_lunar", text = "Once a year the ancestors gather, and we elders stand in the places they choose. The young come to honour us, and in honouring us, they honour those who came before. It is the oldest festival I know." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_goblins = {
      lines = {
        { id = "y_y_goblins", text = "The goblins of Gadgetzan dig in the old cities for gold and trinkets. They do not ask the spirits before they dig. Should they be stopped, or is the past theirs to take?" },
      },
      choices = {
        { text = "The dead should rest. Stop the digging.", next = "BACK", reply = "The ancestors would agree. I will speak to them of you.", fx = { align = { light = 1 } } },
        { text = "The past belongs to whoever finds it.", next = "BACK", reply = "A goblin answer. Perhaps true. The ancestors will not thank you.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Ragetotem, an elder of my people, and for the Lunar Festival I stand in this desert as the ancestors ask. Those who seek the elders carry honour from one to the next." } },
      again = { { id = "h_again", text = "There is no hurry in the desert, child, only heat." } },
      choices = {
        { text = "What do the ancestors want from you in the desert?", next = "desert" },
        { text = "I've come to honour you, elder.", next = "honour", when = { questActive = TODO_QUEST("Ragetotem the Elder") } },
        { text = "Your name sounds fierce for an elder.", next = "name" },
        { text = "Tell me of your tribe.", next = "y_hist" },
        { text = "What is the Lunar Festival?", next = "y_lunar" },
        { text = "What of the goblins digging in the ruins?", next = "y_goblins" },
        { text = "The Earth Mother walks with you.", next = "BACK", when = { race = "Tauren" }, reply = "And with you, child. Even here, where the sand hides her face." },
        { text = "How does a tauren bear heat like this?", next = "w9_heat" },
        { text = "Have you seen the dragons in the caverns to the east?", next = "x8_drag" },
        { text = "What would you ask of a young tauren, Elder?", next = "x8_young" },
        { text = "May the eternal sun shine on you.", next = "END" },
      },
    },

    w9_heat = {
      lines = {
        { id = "w9_heat_d", text = "Slowly, child, the way a kodo crosses a dry plain, without wasting a step or a breath. I keep to the shade at midday, I drink before I am thirsty, and I do not argue with the sun, for the sun has never once lost that argument." },
        { id = "w9_heat_v1", when = { race = "Tauren" }, text = "You feel it in your hide as I do, sister or brother of the plains. We were made for grass and rain, not this, so walk slowly, drink before you thirst, and let the sun have its way at midday." },
      },
      choices = {
        { text = "Where do you find water out here?", next = "w9_heat2" },
        { text = "The goblins sell water in Gadgetzan.", next = "w9_heat2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    w9_heat2 = {
      lines = { { id = "w9_heat2_d", text = "The goblins of Gadgetzan sell it from their spigots, and they charge a price for it that would make a Grimtotem blush. Still, they do not turn away a thirsty elder, and the young one who keeps the pumps says huzzah with a whole heart, so I forgive him a little." } },
      choices = {
        { text = "Water should not have a price.", next = "BACK", reply = "No, it should not. But the desert does not ask what should be." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    desert = {
      lines = { { id = "d_default", text = "There are spirits here older than any tauren, buried with the cities beneath the sand. The ancestors wish them to know that they are not forgotten, even by strangers." } },
      choices = {
        { text = "Old cities, like the troll ruins at Zul'Farrak?", next = "cities" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    cities = {
      lines = { { id = "c_default", text = "Zul'Farrak, and older places still, far to the south behind gates the goblins cannot open. Some things are buried for a reason, child, and the wise leave them be." } },
      choices = {
        { text = "Ancient secrets should be uncovered.", next = "BACK", reply = "Go carefully, for the desert keeps its secrets jealously.", fx = { align = { order = -1 } } },
        { text = "I agree. Let the dead keep their cities.", next = "BACK", reply = "A wise answer from one so young.", fx = { align = { order = 1 } } },
      },
    },
    honour = {
      lines = { { id = "ho_default", text = "Then take my blessing and a coin of the ancestors. Drink deeply before your next road; the elders are many, and the desert is wide." } },
      choices = { { text = "I will, elder.", next = "BACK", fx = { affinity = 1 } } },
    },
    name = {
      lines = { { id = "n_default", text = "I earned it young, when my temper was hotter than this sand. Age has cooled me, but the name stayed, as names do." } },
      choices = {
        { text = "What made your temper so hot?", next = "temper" },
        { text = "Names outlast us all. Something else.", next = "BACK" },
      },
    },
    temper = {
      lines = { { id = "te_default", text = "The centaur, mostly, when they raided our herds in the years we wandered. I wanted to fight every one of them, and the elders taught me that a herd needs a shepherd more than it needs a storm." } },
      choices = {
        { text = "Sometimes a storm is what the herd needs.", next = "BACK", reply = "Sometimes, child. But storms do not choose where they fall.", fx = { align = { light = -1 } } },
        { text = "The shepherd's way is the wiser one.", next = "BACK", reply = "It took me a long life to learn it. Learn it faster.", fx = { align = { light = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    lunar_festival = { { id = "tp_ylunar_festival", text = "The Lunar Festival is when the ancestors walk closest. I stand where they ask." } },
    ragetotem = { { id = "tp_yragetotem", text = "The Ragetotem were a wandering tribe. Now we are part of the great Tauren nation." } },
    background = { { id = "tp_bg", text = "An old tauren with a fierce name and a quiet heart. Nothing more." } },
    _none = { { id = "tp_none", text = "Ask the goblins, child. They sell answers, I am told." } },
  },
}

-- Prospector Gunstan: an Explorers' League dwarf keeping a lonely watch over the sealed gates in the Valley of the Watchers.
P:NPC {
  key = "tan_prospector_gunstan", id = 5389, name = "Prospector Gunstan", gender = "male",
  role = "explorer", tier = "quest",
  temper = { "stubborn", "hearty" }, values = { "discovery", "titans" },
  notices = { "race", "class" },
  impression = {
    first = "A sunburnt dwarf prospector who hasn't seen a friendly face in weeks and is glad of yours.",
    third = "{name} met Prospector Gunstan of the Explorers' League in the Valley of the Watchers.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Well, I'll be, ye've come back! Come in out o' the sun, {g:lad|lass}, an' let me tell ye what I found in the sand." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Bah, yerself again. The gates are still shut an' I'm still busy, so tell me what ye want an' let me get back tae work." },
    { id = "g_default", text = "Well, I'll be! A visitor, out here in the Valley of the Watchers! Come in out o' the sun, {g:lad|lass}." },
    { id = "g_back", when = { metBefore = true }, text = "Hah, there ye are! I'm still here, and the gates are still shut, if ye were wonderin'." },
    { id = "g_horde", when = { faction = "Horde" }, text = "Easy now, I'm just a dwarf with a pick an' a notebook. Nothin' here worth fightin' over." },
    { id = "yg_0", when = { race = "Gnome" }, text = "A gnome! Grand, ye've small hands. I've a crack in that gate I cannae get my fingers intae." },
    { id = "yg_1", when = { class = "PALADIN" }, text = "A paladin, by my beard! The Light's a long way from here, but ye're a sight for sore eyes." },
  },
  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" }, text = "A fellow {g:son|daughter} o' the mountain! Tell me, how's the ale in Ironforge these days?" },
  },
  start = "hello",
  nodes = {
    x8_watch = {
      lines = {
        { id = "x8_watch_1", text = "Seen it? Lad, I've talked tae it more than I've talked tae any livin' soul this season. It speaks only when ye bring the right discs, an' even then it answers like a book that's decided ye're no' worth readin'. Still, it's the closest thing tae a titan I'll ever meet." },
        { id = "x8_watch_2", when = { race = "Dwarf" }, text = "Seen it? Aye, an' it called me \"earthen-derived,\" which near brought a tear tae me eye, for it means the titans' records know our line. It speaks only with the right discs, an' answers like a book, but it's the closest thing tae a titan I'll meet." },
      },
      choices = {
        { text = "What did it tell you?", next = "x8_watch2" },
        { text = "A titan record that won't talk. Frustrating.", next = "BACK", reply = "Frustratin' doesnae cover it. It talks plenty, just never about what I ask." },
        { text = "Leave it tae its silence. Something else.", next = "BACK" },
      },
    },
    x8_watch2 = {
      lines = {
        { id = "x8_watch2_1", text = "It told me the gates are sealed an' that it cannae open them, an' that it'll relay my judgment tae the Keepers, whoever they are. I asked it what my judgment was worth, an' it said \"insufficient data,\" which my old foreman used tae say about my reports too." },
      },
      choices = {
        { text = "Insufficient data. Story of a scholar's life.", next = "BACK", reply = "Aye, an' I'll keep collectin' it till the day they bury me in it." },
      },
    },
    x8_food = {
      lines = {
        { id = "x8_food_1", text = "Gadgetzan, once a fortnight, wi' every copper I've got for water an' whatever the cook there has that hasnae gone off. In between, it's hardtack, dried mutton an' the odd lizard, which tastes like a boot that's been told a sad story." },
      },
      choices = {
        { text = "Lizard?", next = "x8_food2" },
        { text = "A boot told a sad story. Very precise.", next = "BACK", reply = "Precise is the League's way, an' the boot deserved a proper record." },
      },
    },
    x8_food2 = {
      lines = {
        { id = "x8_food2_1", text = "Aye, lizard, roasted on a stone in the noon sun, because a dwarf'll eat anythin' if he's far enough from home. I miss Ironforge bread most, the dark loaf wi' the crust that breaks yer teeth, an' I've promised meself one the day I get back." },
      },
      choices = {
        { text = "I hope that day comes soon.", next = "BACK" },
      },
    },

    y_hist = {
      lines = {
        { id = "y_y_hist", text = "Before the League took me on, I surveyed tunnels in Loch Modan. My first dig was Uldaman, under old Ironband. When the League sent word they wanted someone tae watch these gates, I put my hand up before I thought it through." },
      },
      choices = {
        { text = "Would you do it again?", next = "y_again" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_again = {
      lines = {
        { id = "y_y_again", text = "Aye, without blinkin'. Mind ye, I'd bring more water, an' a hat, an' maybe a friend. But ye dinnae get tae stand beside a titan gate twice in a lifetime, an' I'd nae trade it for all the ale in Kharanos." },
        { id = "y_y_again_v0", when = { race = "Dwarf" }, text = "Aye, {g:kinsman|kinswoman}, without blinkin'. Ye know it in yer beard: a titan gate's worth any amount o' sunburn." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_goblin = {
      lines = {
        { id = "y_y_goblin", text = "The goblins o' Gadgetzan come out here now an' then wi' explosives, wantin' tae blow the gates open for whatever's inside. I've chased off three crews. I tell them the gates are cursed. They're nae cursed, I think, but they might be." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_open = {
      lines = {
        { id = "y_y_open", text = "If I found a way tae open the gates, the League would want me tae do it straight away. But there's somethin' about this place that feels like it wants tae stay shut. What would ye do?" },
      },
      choices = {
        { text = "Open them. Knowledge belongs to everyone.", next = "BACK", reply = "That's the League's motto near enough, aye. I'll keep lookin'.", fx = { align = { order = 1 } } },
        { text = "Leave them sealed. Some doors are shut for a reason.", next = "BACK", reply = "Aye. Ye might be right. I'll sleep on it, an' keep my pick in my pack.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Prospector Gunstan, o' the Explorers' League. I've been watchin' these great gates for months, waitin' for some way to open 'em, an' writin' down every scratch on these statues." } },
      again = { { id = "h_again", text = "Anythin' more? I've nothin' but time an' sand." }, { id = "h_again2", text = "It's grand to hear a voice that isn't mine!" } },
      choices = {
        { text = "What lies behind the gates?", next = "gates" },
        { text = "What's the League's interest in this place?", next = "league" },
        { text = "Do you know Magni's interest in the titans?", next = "magni", when = { race = "Dwarf" } },
        { text = "You've been alone out here a long while.", next = "lonely" },
        { text = "How did you join the League?", next = "y_hist" },
        { text = "Do the goblins bother you?", next = "y_goblin" },
        { text = "If you could open the gates, would you?", next = "y_open" },
        { text = "I know Uldaman's stonework.", next = "BACK", when = { race = "Dwarf" }, reply = "Do ye now? Then ye'll see it too, the same lines, the same old hands. I'm nae mad after all!" },
        { text = "That notebook of yours looks well thumbed.", next = "w9_book" },
        { text = "Have you seen the Stone Watcher at the pedestal?", next = "x8_watch" },
        { text = "How do you keep yourself fed out here?", next = "x8_food" },
        { text = "Good luck with your digging.", next = "END" },
      },
    },

    w9_book = {
      lines = {
        { id = "w9_book_d", text = "Aye, it's my whole life out here, and half of it's sand by now. Every glyph on those gates, every crack in the stone and every time the light changes on 'em, I've drawn it, for the League'll want proof I wasnae just sittin' in the shade." },
        { id = "w9_book_v1", when = { race = "Dwarf" }, text = "Ye'd understand, {g:kinsman|kinswoman}, for every dwarf o' the League keeps one like a second beard. Every glyph on those gates is in here, an' every crack, an' every time the light shifts, because Ironforge'll want proof an' not just a tale." },
      },
      choices = {
        { text = "Have you found anything in the glyphs?", next = "w9_book2" },
        { text = "You could just be drawing sand.", next = "BACK", reply = "Sand doesnae carve itself intae glyphs, friend, though it does its best tae hide them." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    w9_book2 = {
      lines = { { id = "w9_book2_d", text = "One wee thing, an' it's a beauty: the same mark keeps turnin' up, three lines meetin' under a circle, an' I've seen its twin in Uldaman. If I'm right, whoever built that place built this one too, an' the stone's been tryin' to tell us so for longer than there've been dwarves to listen." } },
      choices = {
        { text = "Brann Bronzebeard would want to see that.", next = "BACK", reply = "He'll get it, when I'm sure. Brann doesnae like guesses." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    gates = {
      lines = { { id = "gates_default", text = "That's the question, isn't it? The goblins say a lost city, the trolls say a curse, an' the statues say nothin' at all, the stony beggars. I'd wager it's titan work, an' old as the world." } },
      choices = {
        { text = "Titan work? How can you tell?", next = "titans" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    titans = {
      lines = { { id = "t_default", text = "The same marks as on the old stonework at Uldaman in the Badlands, the very same! Whoever built that built this, I'd stake me beard on it." } },
      choices = {
        { text = "Some doors are better left shut.", next = "BACK", reply = "Bah, that's what the cowards said about Uldaman, an' look what we found there.", fx = { align = { order = 1 } } },
        { text = "Then we have to find a way in.", next = "BACK", reply = "Aye, so we do! Ye'd make a fine Explorer, {g:lad|lass}.", fx = { align = { order = -1 } } },
      },
    },
    league = {
      lines = { { id = "l_default", text = "The League wants to know where we came from, an' who made the world the way it is. Every ruin's a page in that book, an' this one's a whole chapter." } },
      choices = { { text = "A noble cause. Something else.", next = "BACK" } },
    },
    magni = {
      lines = { { id = "m_default", text = "Aye, the king's keen on it, an' Brann Bronzebeard more so. If I find anythin' here, it'll go straight to Ironforge, an' maybe they'll let me come home." } },
      choices = { { text = "May it be soon. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    lonely = {
      lines = { { id = "lo_default", text = "Ach, the sun's cooked half me wits by now. I talk to the statues of an evening, an' I swear one o' them's started listenin'." } },
      choices = { { text = "That's worrying. Something else.", next = "BACK" } },
    },
  },
  topics = {
    explorers_league = { { id = "tp_yexplorers_league", text = "The Explorers' League. We dig up the past so we know who we are." } },
    uldaman = { { id = "tp_yuldaman", text = "Uldaman, in the Badlands. The stonework there matches these gates line for line." } },
    background = { { id = "tp_bg", text = "Ironforge born, Explorers' League by trade, an' sunburnt by bad luck." } },
    _none = { { id = "tp_none", text = "No idea, {g:lad|lass}, but if ye find out, write it down for me!" } },
  },
}

-- Rumsen Fizzlebrack: a Steamwheedle goblin outside Gadgetzan who lets fallen-out adventurers buy their way back into the Cartel's good books.
P:NPC {
  key = "tan_rumsen_fizzlebrack", id = 16417, name = "Rumsen Fizzlebrack", gender = "male",
  role = "merchant", tier = "quest",
  temper = { "pushy", "shrewd" }, values = { "profit", "cartel" },
  notices = { "reputation", "class" },
  impression = {
    first = "A goblin with a ledger in one hand, already counting what you owe him.",
    third = "{name} met Rumsen Fizzlebrack, who sells forgiveness on the Cartel's behalf outside Gadgetzan.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "My best customer's back, pal! Whatever ya need, Rumsen's got it, and for you I'll even round the fees down." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Well, well, if it ain't my favourite debtor. Ya still owe the Cartel a favour or two, pal, and the interest on that's been climbin'." },
    { id = "g_default", text = "Hey there, pal! Somebody upset the bruisers, did they? Don't worry, Rumsen fixes everything, for a reasonable fee." },
    { id = "g_back", when = { metBefore = true }, text = "My favourite repeat customer! Still owe the Cartel a favour or two? Let's talk." },
    { id = "yg_0", when = { race = "Goblin" }, text = "A fellow goblin! You know how the Cartel works, pal. Let's skip the speech and get to the discount." },
  },
  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" }, text = "I bet a rogue like you's the type who's always needin' my services, ain't ya?" },
  },
  start = "hello",
  nodes = {
    y_hist = {
      lines = {
        { id = "y_y_hist", text = "Started out as a bookkeeper in Booty Bay. One day a pirate came in and offered to pay off his debts with a map. I took the map, sold it to three different buyers, and the Cartel promoted me to Second Chances." },
      },
      choices = {
        { text = "Was the map real?", next = "y_map" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_map = {
      lines = {
        { id = "y_y_map", text = "Real enough to sell three times, pal. That's real in my book. All three buyers are still out there, digging, and I hope they find something. I'm not a monster." },
        { id = "y_y_map_v0", when = { class = "ROGUE" }, text = "Real enough to sell three times. You're a rogue, pal; you know a good map is the one somebody believes. All three buyers are still digging." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_worst = {
      lines = {
        { id = "y_y_worst", text = "Worst customer ever? A gnome who blew up a bank vault in Ratchet. He owed so much, I had to set up a payment plan that'll outlast his grandchildren. He still sends me a postcard every year." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_mercy = {
      lines = {
        { id = "y_y_mercy", text = "Sometimes folks can't pay, and the Cartel wants me to squeeze 'em harder. Sometimes I let 'em slide, quietly. Should I?" },
      },
      choices = {
        { text = "Let them slide. Mercy is good business.", next = "BACK", reply = "Heh, don't let the Cartel hear you say that. But between us, yeah.", fx = { align = { light = 1 } } },
        { text = "Squeeze them. Rules are rules.", next = "BACK", reply = "Ugh, you sound like my boss. Okay, okay, I'll squeeze.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Rumsen Fizzlebrack, Steamwheedle Cartel, Department of Second Chances. Anybody who's made the goblins of Tanaris mad can come to me and work it off, see, because grudges are bad for business and so's an empty warehouse." } },
      again = { { id = "h_again", text = "Time is money, buddy, and you're spendin' mine." }, { id = "h_again2", text = "Talk to me, pal. I'm listening, and I'm billing." } },
      choices = {
        { text = "How do I get back in the Cartel's good books?", next = "how" },
        { text = "What's the mageweave and flux for?", next = "materials" },
        { text = "What happens if I stay on their bad side?", next = "bad" },
        { text = "I'm on the war at sea, as you asked.", next = "war", when = { questActive = TODO_QUEST("War at Sea") } },
        { text = "How did you get this job?", next = "y_hist" },
        { text = "Who's your worst customer?", next = "y_worst" },
        { text = "Do you ever let anyone off?", next = "y_mercy" },
        { text = "I'm a goblin too. What's the discount?", next = "BACK", when = { race = "Goblin" }, reply = "Discount? Pal, you get the family rate. That's the regular rate, but I smile while I say it." },
        { text = "What other departments does the Cartel have?", next = "w9_dept" },
        { text = "I'll pass for now.", next = "END" },
      },
    },

    w9_dept = {
      lines = { { id = "w9_dept_d", text = "Oh, pal, you don't want the whole directory. There's Collections, which is me with less charm, Acquisitions, which is pirates with paperwork, and Insurance, which takes your money for a disaster and then explains why your disaster doesn't count." } },
      choices = {
        { text = "And which department is worst?", next = "w9_dept2" },
        { text = "It all sounds like the same racket.", next = "BACK", reply = "Same racket, different letterhead, pal. That's how the Cartel stays honest." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    w9_dept2 = {
      lines = { { id = "w9_dept2_d", text = "Insurance, every time, and I say that with respect, because they're the only goblins I've ever been scared of. Second Chances is the nice department, buddy, which is why I'm stuck out here in the sand while Insurance gets an office in Booty Bay." } },
      choices = {
        { text = "You sound jealous.", next = "BACK", reply = "Jealous? Sure. Their chairs have cushions, pal." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    how = {
      lines = { { id = "h2_default", text = "Easy, you bring me mageweave and strong flux, I put in a good word, and the bruisers stop tryin' to break your knees. Do it enough times and you're a valued customer again, no hard feelings, only paperwork." } },
      choices = {
        { text = "That sounds like extortion.", next = "extortion" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    extortion = {
      lines = { { id = "e_default", text = "Extortion's an ugly word, friend; I prefer reconciliation services. You broke something, you pay for it, and everybody walks away happy and nobody walks away limpin'." } },
      choices = {
        { text = "Fair's fair. I'll pay what I owe.", next = "BACK", reply = "Now that's what I like to hear! A customer with integrity, rare as hen's teeth.", fx = { align = { order = 1 } } },
        { text = "I'll take my chances with the bruisers.", next = "BACK", reply = "Your funeral, pal, and I mean that literally, so the offer stands.", fx = { align = { order = -1 } } },
      },
    },
    materials = {
      lines = { { id = "m_default", text = "Sails and guns, pal, sails and guns. The Bloodsail Buccaneers have been raiding our ships off the coast, and you don't fight pirates with harsh language." } },
      choices = {
        { text = "Tell me about these pirates.", next = "pirates" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    pirates = {
      lines = { { id = "p_default", text = "Bloodsail scum, the lot of 'em, down at Lost Rigger Cove and all along the south coast. They rob our cargo, sink our ships, and don't even leave a receipt." } },
      choices = { { text = "Sounds like they need stopping. Something else.", next = "BACK" } },
    },
    bad = {
      lines = { { id = "b_default", text = "Then every goblin town from Booty Bay to Ratchet gets real unfriendly, real fast. No trading, no bank, and the guards develop a sudden interest in your face." } },
      choices = { { text = "Point taken. Something else.", next = "BACK" } },
    },
    war = {
      lines = { { id = "w_default", text = "Now that's what I like to see! Every bolt of cloth is another sail, every bit of flux is another cannon, and every cannon is one less pirate. Keep it coming!" } },
      choices = { { text = "I'll keep at it.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    steamwheedle = { { id = "tp_ysteamwheedle", text = "The Steamwheedle Cartel. Biggest goblin outfit there is, and I'm the guy who forgives you." } },
    booty_bay = { { id = "tp_ybooty_bay", text = "Booty Bay, where I learned the trade. Pirates and paperwork, the best of both." } },
    background = { { id = "tp_bg", text = "A Steamwheedle man through and through. Born in a ledger, I like to say." } },
    _none = { { id = "tp_none", text = "Don't know, don't care, pal, unless there's coin in it." } },
  },
}

---------------------------------------------------------------------------
-- Quinn: goblin townswoman of Gadgetzan.
---------------------------------------------------------------------------
P:NPC {
  key = "tan_quinn", id = 11756, name = "Quinn", gender = "female",
  role = "civilian", tier = "service",
  communities = { "gadgetzan" }, temper = { "wry" }, values = { "profit", "survival" },
  impression = {
    first = "Quinn sits in the shade of a wall, fanning herself with an unpaid invoice and watching the street as though she is pricing everyone in it.",
    third = "{name} met Quinn, a goblin of Gadgetzan who knows the town's gossip and its prices.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Hot enough for you? Never mind, sit down in the shade, friend. You're good company in this heat." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hot enough for you? Don't answer that. Don't answer anything, actually." },
    { id = "g_default", text = "Hot enough for you? Don't answer that; out here it's always hot enough for everybody." },
    { id = "g_back", when = { metBefore = true }, text = "Still alive, I see. In Tanaris that's worth a compliment." },
    { id = "yg_0", when = { race = "Goblin" }, text = "A fellow goblin, outside the Cartel's books? Sit down, we'll gossip." },
    { id = "yg_1", when = { race = "Human" }, text = "Another soft lowlander, melting in the sun. Don't worry, sweetheart, it gets worse." },
  },
  start = "hello",
  nodes = {
    y_secret = {
      lines = {
        { id = "y_y_secret", text = "Here's one for free. The Bruisers aren't as neutral as they look. One of them, a big fellow by the gate, takes a little extra from Horde caravans and a little less from Alliance ones. Nobody's noticed because nobody counts but me." },
      },
      choices = {
        { text = "Will you report him?", next = "y_report" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_report = {
      lines = {
        { id = "y_y_report", text = "To who? The Cartel? They'd shrug and take a cut. To the Horde? They'd start a war over a few silver. I keep it in my pocket, honey, and someday it'll be worth something." },
        { id = "y_y_report_v0", when = { faction = "Horde" }, text = "To who? The Cartel would shrug. Your Horde would start a war over a few silver, sweetheart. I'll keep it in my pocket for now." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_lonely = {
      lines = {
        { id = "y_y_lonely", text = "Lonely? In Gadgetzan? There are three thousand goblins, a hundred adventurers and a mad gnome who talks to an owl. I'm never alone. I'm just never with anyone I'd choose." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_secret2 = {
      lines = {
        { id = "y_y_secret2", text = "Somebody's been asking me about the caravan schedules lately. Lots of coin offered. Should I sell what I know, or keep my mouth shut?" },
      },
      choices = {
        { text = "Keep quiet. That information gets people killed.", next = "BACK", reply = "Ugh. You sound like my mother. Fine. I'll keep it shut.", fx = { align = { light = 1 } } },
        { text = "Sell it. Information is your trade.", next = "BACK", reply = "I was thinking the same. Shame about the caravans, but a girl has to eat.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Name's Quinn. I don't sell anything today, so you can relax your coin purse. I just know where everything in Gadgetzan comes from and who's overcharging for it." } },
      again = { { id = "h_again", text = "Something else? Ask while I'm in the shade and feeling generous, honey, because neither lasts." } },
      choices = {
        { text = "What's life like in Gadgetzan?", next = "life" },
        { text = "What do you think of the bruisers?", next = "bruisers" },
        { text = "Who's overcharging in Gadgetzan?", next = "xover" },
        { text = "How did you end up in Tanaris?", next = "xhow" },
        { text = "You seem to know everyone.", next = "xknow" },
        { text = "I'm a rogue. Got any tips for a newcomer?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Tell me a secret.", next = "y_secret" },
        { text = "Don't you get lonely here?", next = "y_lonely" },
        { text = "Anyone asking you questions lately?", next = "y_secret2" },
        { text = "Who should I avoid in town?", next = "BACK", when = { class = "ROGUE" }, reply = "Anyone who smiles too much. In Gadgetzan, a smile is usually a price tag." },
        { text = "That invoice you're fanning with isn't yours.", next = "w9_inv" },
        { text = "Enjoy the shade, Quinn.", next = "END" },
      },
    },

    w9_inv = {
      lines = { { id = "w9_inv_d", text = "Sharp eyes. It belongs to the water seller, who left it on the counter of the inn last week, and it says he owes the Cartel more than he'll ever admit to his customers. I keep it because it's useful, and because it makes a better fan than anything I'd pay for." } },
      choices = {
        { text = "What will you do with it?", next = "w9_inv2" },
        { text = "That's blackmail, Quinn.", next = "BACK", reply = "Blackmail's such an ugly word, honey. I call it leverage." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    w9_inv2 = {
      lines = { { id = "w9_inv2_d", text = "Nothing, probably, unless he raises the price of water on me again. In Gadgetzan you don't spend a secret, honey, you just let people know you've got one, and they start being very nice to you." } },
      choices = {
        { text = "Clever. Ruthless, but clever.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    life = {
      lines = { { id = "l_default", text = "Water costs more than ale, the Wastewander bandits rob the roads, and the pirates at Lost Rigger Cove rob the coast. Still, the Steamwheedle keep the peace inside the walls, and peace is good for business." } },
      choices = { { text = "Sounds like a hard place to live.", next = "BACK" } },
    },
    bruisers = {
      lines = { { id = "b_default", text = "They'll knock your head off for drawing steel in town, Horde or Alliance alike. Some call that tyranny; I call it the only reason I still have my teeth." } },
      choices = {
        { text = "Strict law keeps a town alive.", next = "BACK", fx = { align = { order = 1 } } },
        { text = "Hired muscle isn't law. It's just a bigger gang.", next = "BACK", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xover = {
      lines = { { id = "xxover_d", text = "Everyone, honey, but some more than others. The water seller near the inn charges a silver a skin, and there's a well a mile south that's free if you don't mind the scorpids." } },
      choices = {
        { text = "Does nobody ever complain?", next = "xcomplain" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xcomplain = {
      lines = { { id = "xxcomplain_d", text = "Complaining to the Cartel is like complaining to the sun, and who else would they complain to? The Cartel takes a cut of everything. Some say that's fair trade, and some say it's robbery in a nice hat." } },
      choices = {
        { text = "A market's a market. They earned their prices.", next = "BACK", reply = "Noggenfogger would buy you a drink for that, if he bought anyone drinks.", fx = { align = { order = 1 } } },
        { text = "It's robbery. Someone should stand up to them.", next = "BACK", reply = "Careful saying that too loud. The bruisers have very good hearing.", fx = { align = { order = -1 } } },
      },
    },
    xhow = {
      lines = { { id = "xxhow_d", text = "I came on a caravan from Thousand Needles, with a broken wagon and no money, and I stayed because nobody in Gadgetzan asks questions. That's the best thing about the place, and the worst." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xknow = {
      narr = "She flicks a grain of sand off her sleeve and smiles without showing her teeth.",
      lines = { { id = "xxknow_d", text = "Who owes who, who's cheating at cards, who's sleeping with whose cousin: that's not knowing everyone, that's just paying attention." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xrogue = {
      lines = { { id = "xxrogue_d", text = "Don't pick pockets in Gadgetzan. The bruisers will throw you in the cage, and the cage has no shade. Pick them in Steamwheedle Port instead, where the bruisers are lazier." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    bruisers = { { id = "tp_ybruisers", text = "The Bruisers keep the peace. Mostly. I know which ones don't." } },
    water = { { id = "tp_ywater", text = "Water costs a silver a skin, and the man selling it has never once been thirsty." } },
    gadgetzan = { { id = "tp_xgadgetzan", text = "Hot, dusty and full of goblins. I love it, in a way." } },
    steamwheedle_cartel = { { id = "tp_xsteamwheedle_cartel", text = "They own everything. You learn to live with it." } },
    _none = { { id = "tp_none", text = "Never heard of it, and that means nobody's selling it here." } } },
}

-- Elder Dreamseer: an ancestor spirit honoured during the Lunar Festival. In Classic he keeps his vigil in Gadgetzan, Tanaris, far from the plains.
P:NPC {
  key = "mul_elder_dreamseer", id = 15586, name = "Elder Dreamseer", gender = "male",
  role = "questgiver", tier = "quest",
  temper = { "serene", "patient" }, values = { "ancestors", "tradition" },
  notices = { "race", "travel" },
  impression = {
    first = "His eyes are half shut, as if he is listening to something far away.",
    third = "{name} paid respects to Elder Dreamseer, an elder spirit honoured at the Lunar Festival.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, the dreamer returns to the dreamer. I dreamed of you again, young one, and in the dream you were welcome here." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Dreamer, you return. I saw you in a dream, but it was not a kind one, so speak, and we will see whether it was true." },
    { id = "g_default", text = "Ah, a dreamer comes to the dreamer. Sit, if the wind allows it, and tell me what you have seen." },
    { id = "g_festival", when = { holiday = "lunar" }, text = "The new moon of the year has risen over the dunes, dreamer, and it has carried me back among the living. You came a long way through the sand to find an old seer, and I dreamed that you would." },
    { id = "g_back", when = { metBefore = true }, text = "You came back, which I dreamed you might. The dreams are not always wrong." },
    { id = "g_done", when = { questDone = TODO_QUEST("Dreamseer the Elder") }, text = "Your respect has been paid, and my coin rests with you. May your sleep be kind tonight." },
  },
  notice = {
    { id = "n_race", cat = "race", when = { race = "Tauren" }, text = "The Earth Mother sends you dreams too, child, whether you listen to them or not." },
  },
  start = "hello",
  nodes = {
    hello = {
      narr = "The spirit tilts his great head, as if something only he can hear has spoken.",
      lines = { { id = "h_default", text = "I am Elder Dreamseer, and in life I read the dreams of my people for the signs the Earth Mother gave them. Now, for a few nights in the new year, I am the one who visits their sleep." } },
      again = { { id = "h_again", text = "I am listening, dreamer, even when my eyes are closed." } },
      choices = {
        { text = "Can dreams be trusted, Elder?", next = "ds_trust" },
        { text = "Who were you, in life?", next = "life" },
        { text = "What is the Lunar Festival, Elder?", next = "festival" },
        { text = "I have come to pay my respects.", next = "respects" },
        { text = "The spirits speak to me as well, Elder.", next = "kin", when = { class = "SHAMAN" } },
        { text = "Tell me something no one remembers.", next = "ymem" },
        { text = "Should the elders be remembered forever?", next = "yforget" },
        { text = "What happens when the festival ends?", next = "ymoon" },
        { text = "Do you dream, even now?", next = "w7_dream" },
        { text = "Rest well, Elder.", next = "END" },
      },
    },
    ds_trust = {
      lines = {
        { id = "dst_default", narr = "The spirit smiles, and the sand at his hooves stirs in a breeze that isn't there.", text = "Dreams never lie, young one. But they rarely tell the truth plainly, either. A dream of fire may mean a war, or a hearth, or only that you slept too near the coals. The dream is honest. The dreamer is the one who gets it wrong." },
      },
      choices = {
        { text = "What did you dream of me?", next = "ds_tr_me" },
        { text = "How do you know which meaning is true?", next = "ds_tr_how" },
        { text = "Dreams are the Earth Mother's voice. Heed them.", next = "ds_tr_heed", fx = { align = { order = 1 } } },
        { text = "Dreams are just dreams. Trust what you can see.", next = "ds_tr_see", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ds_tr_me = {
      lines = {
        { id = "dstm_default", text = "A road through tall grass, and you walking it alone, and then not alone. I do not know who joined you. Perhaps you will tell me, next festival." },
      },
      choices = {
        { text = "I'll come back and tell you.", next = "BACK", reply = "Good. An old spirit likes to know how his dreams end.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ds_tr_how = {
      lines = {
        { id = "dsth_default", text = "You wait. The true meaning reveals itself in time, usually just after it would have been useful. That is the great joke of dreaming. The Earth Mother has a fine sense of humor." },
      },
      choices = {
        { text = "That's frustrating.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ds_tr_heed = {
      lines = {
        { id = "dsthe_default", narr = "He nods, pleased.", text = "The world will speak to you more than you knew. Keep a stone by your bed, and hold it when you wake, so you remember what you saw before the morning steals it." },
      },
      choices = {
        { text = "I'll try that.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ds_tr_see = {
      lines = {
        { id = "dsts_default", text = "Ha! A practical one. That is no bad thing. But one night you will dream something you cannot explain, and it will come true, and you will remember an old spirit in the desert who told you so." },
      },
      choices = {
        { text = "We'll see.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w7_dream = {
      lines = {
        { id = "w7_dream_l1", text = "Always, dreamer. The dead dream more than the living, I think, because we have nothing else to do. I dream of the herds crossing the Barrens, and of young ones I never met, and lately of a great dark tree whose roots go down into fire." },
      },
      choices = {
        { text = "What does the tree mean?", next = "w7_dream2" },
        { text = "Dreams are only dreams.", next = "w7_dream3" },
        { text = "Let me ask you about something else, Elder.", next = "BACK" },
      },
    },
    w7_dream2 = {
      lines = {
        { id = "w7_dream2_l1", text = "I do not know, and I have stopped pretending to. In life I would have read it for the chieftain and given him an answer. In death I have learned that some dreams are only questions, and the honest seer leaves them so." },
        { id = "w7_dream2_l2", when = { class = { "SHAMAN", "DRUID" } }, text = "I do not know. You walk with the spirits, so perhaps you will dream it too, someday. If you do, do not hurry to read it. Some dreams wait years to be understood." },
      },
      choices = {
        { text = "I'll remember it.", next = "BACK", reply = "Remember it softly. Dreams do not like to be held too tight." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w7_dream3 = {
      lines = {
        { id = "w7_dream3_l1", text = "So the young shaman tell me, and they may be right. But they still wake in the night and wonder." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    life = {
      lines = { { id = "l_default", text = "In the old tribes I was a seer, and the hunters came to me before a long hunt to know if the herd would run true. I saw the coming of the green-skinned strangers in a dream long before Cairne ever met their Warchief." } },
      choices = {
        { text = "And what holds you here now?", next = "holds" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    holds = {
      lines = { { id = "ho_default", text = "The dreams hold me, child, and the ones who still dream of me. When a tauren wakes and remembers an old voice telling them to be careful, that was probably me." } },
      choices = {
        { text = "The old ways deserve honour. I'm glad they're kept.", next = "BACK", reply = "You will dream well, child. The old ways are only dreams that many people agreed to keep.", fx = { align = { order = 1 } } },
        { text = "The dead should rest. The living make their own way.", next = "BACK", reply = "The living dream of us whether they mean to or not. Ask your own sleep tonight and see.", fx = { align = { order = -1 } } },
      },
    },
    festival = {
      lines = { { id = "f_default", text = "The Lunar Festival marks the turning of the year, when Mu'sha's light is full and the veil between the living and their elders is thin. We are honoured with lanterns and red envelopes, and in return we offer what wisdom we kept." } },
      choices = {
        { text = "Is it true the elders all gather in Moonglade?", next = "moonglade" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    moonglade = {
      lines = { { id = "m_default", text = "In Moonglade the druids light the great festival, and the Moonclaw sleep there under the moon. Every elder who is honoured feels the pull of it, the way a herd feels the rain coming." } },
      choices = { { text = "Then I'll look for you there. Something else.", next = "BACK" } },
    },
    respects = {
      lines = { { id = "r_default", text = "Your respect is a good dream, and I thank you for it. Take this coin of my line, and when you are troubled, remember that an old seer once thought kindly of you." } },
      choices = {
        { text = "Your memory will be kept, Elder.", next = "END", fx = { affinity = 1 } },
        { text = "Something else first.", next = "BACK" },
      },
    },
    kin = {
      lines = { { id = "k_default", text = "Then we are of one craft, shaman. Listen most when they are quietest, because a spirit that shouts is usually lying." } },
      choices = { { text = "I'll remember that. Something else.", next = "BACK" } },
    },

    ymem = {
      lines = {
        { id = "yelderd_ymem_d", text = "I dreamed once of a great tree burning, and of a people who walked out of the fire with green skin and wolves at their side. I told the elders, and they laughed. Then the orcs came, and Thrall with them." },
        { id = "yelderd_ymem_v0", when = { race = "Tauren" }, text = "I dreamed once of a great tree burning, and of a people who walked out of the fire with green skin and wolves at their side. You carry the same blood, child, so carry the memory for me as well." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yforget = {
      lines = {
        { id = "yelderd_yforget_d", text = "There are young shaman who say dreams are only dreams, and that the old seers spoke too much of things they could not prove. Others say the dreams are the Earth Mother's own voice." },
      },
      choices = {
        { text = "Remember them. The elders guide the living.", next = "BACK", reply = "A little longer in your waking, then, and gladly. You have given an old dreamer a reason to stay.", fx = { align = { light = 1 } } },
        { text = "Let the dead go. The young need room to grow.", next = "BACK", reply = "Perhaps. But every dream the young have was dreamed first by someone older, child, and they do not know whose sleep they borrow.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ymoon = {
      lines = {
        { id = "yelderd_ymoon_d", text = "When the festival ends, I sink back into the long dream, where the living are only shapes on the edge of sleep. Each year I dream that someone will wake me, and each year I wonder whether the dream will be true." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    dreams = { { id = "yelderd_tp_dreams", text = "Dreams are the Earth Mother speaking slowly, for she knows we are slow to listen." } },
    thrall = { { id = "yelderd_tp_thrall", text = "I dreamed of him before he came. A green-skinned chieftain with a hammer, and a storm at his back." } },

    _none = { { id = "tp_none", text = "I have not dreamed of that, child. Ask me again after you have slept." } },
  },
}
