-- Vargus, Cenarion Hold's tauren blacksmith (0.72.0). Voice: bibles/vargus.md
-- Fights the sand more than the bugs; respects chitin, distrusts anything the cult has touched.
local P = RPGDialogueAPI:Pack("rpgd.silithus")
local TODO_NPC = P.TODO_NPC

P:NPC {
  key = "vargus", id = TODO_NPC("Vargus"), name = "Vargus", title = "Blacksmith",
  bible = "bibles/vargus.md", role = "blacksmith", tier = "service",
  communities = { "cenarion_hold" }, temper = { "steady", "gruff" }, values = { "craft", "patient" },
  notices = { "kit", "craft" },
  impression = {
    first = "He respects silithid chitin over most steel.",
    third = "{name} met Vargus, the tauren blacksmith who keeps the Cenarion Hold forge burning.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, it's you. Set it down, and I'll do the job right, not quick. You've earned that much." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Put it on the anvil. Tell me what broke. I'll fix it, and that's all you'll get from me." },
    { id = "g_default", text = "Set it on the anvil and tell me what broke. Then tell me what broke it, because that matters more; my father said the hunt is in the wound, not the spear." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, and with more sand in your armor, I'd wager. Let me see." },
    { id = "g_away", when = { away = 14 }, text = "You were gone {away}, and the forge never cooled once. Neither did the sand, though I pray to An'she for a cooler day." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The Hold speaks well of you. Good; a smith likes to know whose armor he's mending." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Earth Mother, look at that. You've been to the hives in that and come back, which says more for you than for the armor." },
    { id = "n_smith", cat = "craft", when = { profession = "Blacksmithing" },
      text = "A smith. You'll know, then, that sand in a hinge is worse than any blade, and you'll forgive my temper about it." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Vargus, and I keep the forge for the Hold. Bugs, cultists and stone giants all break armor, but it's the sand that ruins it, so that's what I fight, every day, with the patience the Earth Mother gave my people." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "One of the people, so far from the plains. The Wildmane brothers will be glad of you, and so am I." },
        { id = "h_warrior", when = { class = { "WARRIOR", "PALADIN" } },
          text = "Plate, in this heat. You must be either very brave or very stubborn, and I've not yet met a warrior who was only one." },
      },
      again = {
        { id = "h_again", text = "Something else? The iron won't wait long, though I will." },
        { id = "h_again2", text = "I can listen and hammer." },
      },
      choices = {
        { text = "What does the sand do to armor?", next = "sand" },
        { text = "What do you make of silithid chitin?", next = "chitin" },
        { text = "I'd guess a few cultist blades come through here.", next = "cult" },
        { text = "Any advice for a fellow smith?", next = "smith", when = { profession = "Blacksmithing" } },
        { text = "Fix my gear, Vargus.", next = "BUSINESS" },
        { text = "What was your father, Vargus?", next = "father" },
        { text = "The stone giants. What do they break?", next = "giants" },
        { text = "Does the Brigade ever bring you their armor?", next = "w9_brig" },
        { text = "Thank you, Vargus.", next = "END" },
      },
    },

    w9_brig = {
      lines = { { id = "w9_brig_d", text = "Rarely. The dwarves have their own smiths outside Hive'Zora, and they would sooner wear a dent home than let a tauren put a hammer to Ironforge steel. Once, though, a rifleman came in with his breastplate split down the middle and no smith left alive in his camp." } },
      choices = {
        { text = "Did you fix it?", next = "w9_brig2" },
        { text = "Dwarves are proud about their steel.", next = "BACK", reply = "Proud, and rightly. Their steel is good, if a little stubborn, like them." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    w9_brig2 = {
      lines = { { id = "w9_brig2_d", text = "I did, and I did it the Ironforge way, with the rivets where their smiths put them, though I think my way is better. He looked at the seam a long while, said it would do, and came back the next week with his friend's helm, which from a dwarf is the warmest praise there is." } },
      choices = {
        { text = "A craftsman's respect crosses any line.", next = "BACK", reply = "The anvil has no banner, friend, only the work." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    sand = {
      lines = { { id = "s_default", text = "It gets into every rivet and grinds, and grinds, until a strap snaps in the middle of a fight. Clean your buckles every night, even when you're tired, and especially when you're tired." } },
      choices = {
        { text = "Every night?", next = "sand_night" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    sand_night = {
      lines = { { id = "sn_default", text = "Every night. The soldiers here grumble, and then one of them loses a pauldron to a stinger and stops grumbling. I'd sooner you learned it from me." } },
      choices = { { text = "I'll learn it from you.", next = "BACK", fx = { affinity = 1, trait = { cautious = 1 } } } },
    },
    chitin = {
      lines = { { id = "c_default", text = "Light, and harder than it has any right to be, and it shrugs off a blade the way good plate does. I have studied pieces the soldiers bring back, and I respect it, though I like the creatures that grow it not at all." } },
      choices = {
        { text = "Would you forge with it?", next = "chitin_forge" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    chitin_forge = {
      big = true,
      lines = { { id = "cf_default", text = "Some smiths would, and some leatherworkers already do. I am not sure it is wise to wear the enemy's shell, but I am not sure it is foolish either, and out here the useful thing usually wins." } },
      choices = {
        { text = "Use every advantage. The bugs would.", next = "BACK", reply = "You may be right, young one, and if the bugs had a forge, I think they would already be wearing ours, so I will heat the coals.", fx = { align = { order = -1 } } },
        { text = "Some lines are worth keeping, even here.", next = "BACK", reply = "Wise words, and the Earth Mother would nod at them, though she has never had to stand in this sand with a hive at her back.", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    cult = {
      lines = { { id = "cu_default", text = "Now and then a soldier brings me a Twilight blade to melt down. I melt them, and I don't keep the metal, because some of them hum in the fire, and a smith knows when to listen to his forge." } },
      choices = { { text = "Wise of you.", next = "BACK" } },
    },
    smith = {
      lines = { { id = "sm_default", text = "Quench in oil, not water, out here; the water's too precious and the steel cools too fast in this heat anyway. And keep your hammer out of the sand, or you'll be filing grit off your work till your arms ache." } },
      choices = { { text = "Good advice.", next = "BACK", fx = { affinity = 1 } } },
    },
    father = {
      lines = { { id = "fa_default", text = "He was a hunter of the Mulgore plains, and he could read a kill the way an elder reads the stars. He used to say the spear only tells you what you did, but the wound tells you what the beast was doing. I bring that to the anvil, and it has served me well." } },
      choices = {
        { text = "What does a broken strap tell you?", next = "father2" },
        { text = "So a smith is a kind of hunter.", next = "BACK", reply = "A kind of tracker, at least. Every broken strap leaves a trail." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    father2 = {
      lines = { { id = "fa2_default", text = "Whether the wearer was running or standing, and from what. A strap snapped at the back means a soldier who turned too late. A strap snapped at the front means one who stood, and those I mend with extra care, because they will stand again." } },
      choices = { { text = "Extra care for those who stand. Something else.", next = "BACK" } },
    },
    giants = {
      lines = { { id = "gt_default", text = "Everything, all at once. A giant's fist doesn't dent armor, it folds it, and I've had soldiers carried in with their breastplates bent around them like a kodo's hide around a frame. Usually I have to cut the plate off before the druids can get at the wounds." } },
      choices = {
        { text = "Where do the giants come from?", next = "giants2" },
        { text = "Then it's better not to be hit at all.", next = "BACK", reply = "Much better, and I tell every soldier so, and they are hit anyway." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    giants2 = {
      lines = { { id = "gt2_default", text = "From the rocks to the south and west, and the druids say something has stirred them, the same thing that stirs the hives. I don't know about that. I know that a giant who walks out of a cliff has no business walking, and that the earth is unhappy when it does." } },
      choices = {
        { text = "I'm a warrior. I'll take the blows so others don't.", next = "BACK", reply = "Then come back to me after, and I'll unfold you. That's a promise from one stubborn soul to another.", when = { class = "WARRIOR" } },
        { text = "Let me ask you about something else, Vargus.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A smith of the people, come south with the Circle because the Circle needed someone to keep its soldiers in one piece." } },
    advice = { { id = "tp_ad", text = "Clean your buckles. I will keep saying it until somebody listens." } },
    twilights_hammer = { { id = "tp_twh", text = "Their blades hum in my fire, and I don't like the tune. That's all I want to know about them." } },
    silithid_hives = { { id = "tp_silithid_hives", text = "Silithid chitin from the hives is stronger than most steel, and lighter, and it takes an edge if you're patient. I respect it more than I respect the bugs." } },
    dark_iron = { { id = "tp_dark_iron", text = "The Dark Iron forge well, and they forge for the Firelord, and I'll not touch their work. Good metal in bad hands is still bad metal." } },
    ahn_qiraj = { { id = "tp_ahn_qiraj", text = "The armor of the old night elf soldiers who fought at Ahn'Qiraj is still out there in the sand, and it's still good. They knew their craft, those smiths." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan sends me coal when they remember and sand when they don't. I can't forge sand, I've tried." } },
    _none = { { id = "tp_none", text = "Ask someone who doesn't spend all day at an anvil. That's most of the Hold, and the Earth Mother bless them for it." } },
  },
}
