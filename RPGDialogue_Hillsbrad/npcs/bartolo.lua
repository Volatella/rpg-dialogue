-- Bartolo Ginsetti: Southshore's cloak-maker, who considers himself the greatest one alive. Voice: bibles/bartolo.md
local P = RPGDialogueAPI:Pack("rpgd.hillsbrad")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "hb_bartolo", id = TODO_NPC("Bartolo Ginsetti"), name = "Bartolo Ginsetti",
  bible = "bibles/bartolo.md", role = "questgiver", tier = "quest",
  communities = { "southshore" }, temper = { "proud", "jovial" }, values = { "proud", "ambitious", "craft" },
  notices = { "craft", "kit" },

  impression = {
    first = "He talks about himself in the third person, often while flexing.",
    third = "{name} met Bartolo Ginsetti, Southshore's flamboyant maker of yeti fur cloaks.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my most discerning patron! Come, behold my latest masterpiece, for you alone have the eye." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The great Bartolo has no time for the undiscerning today." },
    { id = "g_default", text = "You there! Yes, you! Come closer and behold the great Bartolo, for such chances are rare." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, you return to bask in the greatness of Bartolo! Wise, very wise." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, and still you come back to Bartolo. They always come back to Bartolo." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You have grown more impressive, almost impressive enough to wear a Ginsetti cloak without shaming it." },
    { id = "g_cloak", when = { questActive = TODO_QUEST("Bartolo's Yeti Fur Cloak") }, text = "For your cloak, Bartolo needs wool, thread, a Hillman's cloak and yeti fur, of course! Bring them, and witness genius." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Southshore says you have done good deeds, and Bartolo approves. Not as much as he approves of Bartolo, but still." },
  },

  notice = {
    { id = "n_tailor", cat = "craft", when = { profession = { name = "Tailoring" } },
      text = "A tailor! A humble one, I hope, for you stand in the presence of the master." },
    { id = "n_lw", cat = "craft", when = { profession = { name = "Leatherworking" } },
      text = "A leatherworker! You could make the Hillman's cloak yourself, and then Bartolo would make it magnificent." },
    { id = "n_naked", cat = "kit", when = { nearlyNaked = true },
      text = "By all that is stitched, you are barely dressed! Bartolo weeps, and then Bartolo offers his services." },
  },

  start = "hello",
  nodes = {
    x7_wear = {
      lines = { { id = "x7_wear_l", text = "A plain brown coat, my friend, with a patch at the elbow! A master does not wear his masterpiece, for then he would only be a man in a cloak, and Bartolo is a man who makes cloaks, which is a far greater thing." } },
      choices = {
        { text = "That's very modest of Bartolo.", next = "x7_wear2" },
        { text = "Or Bartolo can't afford his own prices.", next = "x7_wear2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_wear2 = {
      lines = { { id = "x7_wear2_l", text = "Ha! Both, perhaps, but you will only ever hear Bartolo admit the first. And on the coldest night of winter, my friend, Bartolo wears one, at home, where nobody can see, and he sleeps like a king." } },
      choices = {
        { text = "Your secret is safe with me.", next = "BACK", reply = "Bartolo trusts you, for you have the face of a customer." },
        { text = "Let's speak of something else, Bartolo.", next = "BACK" },
      },
    },
    x7_buyers = {
      lines = { { id = "x7_buyers_l", text = "The militia at the north post, who freeze all night watching for the dead from Tarren Mill. Their captain buys one cloak a season and they pass it from man to man at the change of watch, which wounds Bartolo deeply." } },
      choices = {
        { text = "What is it about the cloaks that wounds you?", next = "x7_buyers2" },
        { text = "That's a soldier's sense, sharing it.", next = "x7_buyers2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_buyers2 = {
      lines = {
        { id = "x7_buyers2_l", text = "A Bartolo cloak should fit one man perfectly, not ten men badly! But they stand out there for Southshore, so every spring Bartolo mends it for nothing and tells no one. It would be very bad for business." },
        { id = "x7_buyers2_t", when = { profession = "Tailoring" }, text = "You are a tailor, so you feel it too: a cloak should fit one man, not ten! But they stand out there for Southshore, so Bartolo mends it for nothing every spring, and you will tell no one, as one tailor to another." },
      },
      choices = {
        { text = "Bartolo is kinder than he lets on.", next = "BACK", reply = "Bartolo is exactly as kind as he lets on, which is very kind indeed, as Bartolo always says.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w3_complaint = {
      lines = {
        { id = "w3_complaint_1", text = "Complained? About a Ginsetti cloak? Once, a dwarf said it was too warm, which Bartolo took as the finest compliment of his career and had written on a sign, though the dwarf was very angry about it." },
      },
      choices = {
        { text = "Where's the sign now?", next = "w3_sign" },
        { text = "A dwarf, too warm? That is praise.", next = "BACK", reply = "Is it not! The dwarves live in a mountain of snow, and still Bartolo's cloak was too much for him. Bartolo weeps with pride." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w3_sign = {
      lines = {
        { id = "w3_sign_1", text = "Over the door, my friend, beneath the lamp, so that every fisherman in Southshore reads it on his way to the docks. \"Too warm,\" it says, \"by order of Ironforge,\" and the dwarf has never come back to Southshore, which is his loss." },
      },
      choices = {
        { text = "Bartolo, you're incorrigible. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Bartolo Ginsetti, and I make the world-famous, Alliance-renowned yeti fur cloak! Travel the world and find yourself a better cloak, I dare you, but you will come back, for there is none, as Bartolo always says." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Bartolo's Yeti Fur Cloak") },
          text = "Bring Bartolo a bolt of wool, fine thread, a Hillman's cloak and ten clumps of yeti fur, and you shall be a happy customer. The yetis are in Alterac, and they do not give their fur willingly, but that is your concern and not mine." },
        { id = "h_ready", tags = { "news" }, when = { questReady = TODO_QUEST("Bartolo's Yeti Fur Cloak") },
          text = "You have everything? Then it is time for the great Bartolo to work his magic, and I need no wizard's staff for it, only a needle and thread!" },
        { id = "h_done", when = { questDone = TODO_QUEST("Bartolo's Yeti Fur Cloak") },
          text = "And how is the cloak? Warm, yes? Admired, yes? Do not answer; Bartolo already knows." },
        { id = "h_mage", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage! You may conjure water and bread, but you cannot conjure a cloak like Bartolo's." },
        { id = "h_rogue", when = { class = "ROGUE", faction = "Alliance" },
          text = "A rogue, I think, from the way you are looking at my fabrics. Hands off the cloaks, my friend, for Bartolo counts them nightly." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf! Your people know cold, so you will know true warmth when you feel it in a Ginsetti cloak." },
      },
      again = {
        { id = "h_again", text = "There is so much more to know about Bartolo!" },
        { id = "h_again2", text = "Bartolo is generous with his wisdom. Ask, ask!" },
      },
      choices = {
        { text = "Your cloaks look warmer than most.", next = "cloak" },
        { text = "Where do I find yeti fur?", next = "yeti" },
        { text = "Do you sell to anyone outside Southshore?", next = "fame" },
        { text = "Why do you talk about yourself like that?", next = "third" },
        { text = "I'm a tailor too, Bartolo.", next = "tailor", when = { profession = { name = "Tailoring" } } },
        { text = "Has anyone ever complained about a cloak?", next = "w3_complaint" },
        { text = "What does Bartolo himself wear?", next = "x7_wear" },
        { text = "Who buys most of your cloaks in Southshore?", next = "x7_buyers" },
        { text = "Farewell, great Bartolo.", next = "END" },
      },
    },

    cloak = {
      lines = {
        { id = "cl_default", text = "Yeti fur from the Alterac snows, which keeps out a cold that would freeze a dwarf's beard solid. Then wool beneath and a sturdy Hillman's cloak at its heart, and the stitches of Bartolo binding them, which is the part nobody else can copy." },
      },
      choices = {
        { text = "Tell me about the Hillman's cloak.", next = "cloak_hillman" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    cloak_hillman = {
      lines = {
        { id = "ch_default", text = "A cloak needs bones, my friend, and leather gives it bones. A skilled leatherworker makes the cloak, and if you learn the trade you can make it too, but you cannot make what Bartolo makes from it. Nobody can." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    yeti = {
      lines = {
        { id = "ye_default", text = "North into Alterac, where the yetis keep to the caves and the snow. They are large and angry and smell of wet dog, so bring friends, and do not bring the smell back to my shop." },
      },
      choices = {
        { text = "It seems cruel to hunt them for cloaks.", next = "yeti_cruel" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yeti_cruel = {
      big = true,
      lines = {
        { id = "yc_default", text = "Cruel? The yetis come down to the farms in hard winters and take sheep, and sometimes shepherds. Bartolo turns them into warmth, which is more than they ever did for anyone." },
      },
      choices = {
        { text = "Fair. Better a cloak than a dead shepherd.", next = "BACK", reply = "You see it as Bartolo sees it, and that is a rare thing. A shepherd's widow does not weep for the yeti, I promise you.", fx = { align = { light = -1 } } },
        { text = "They're only hungry beasts, Bartolo.", next = "BACK", reply = "Hungry, yes, and so are the shepherds' children when the flock is gone. Bartolo feels for the beasts, truly, but he feels more for the children.", fx = { align = { light = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    fame = {
      lines = {
        { id = "fa_default", text = "Not yet, not yet! One day I will make my fortune, and everyone from here to Ironforge will know the name of Bartolo Ginsetti. The Ginsetti label will be the envy of every noble in Stormwind." },
      },
      choices = {
        { text = "And until then?", next = "fame_now" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    fame_now = {
      big = true,
      lines = {
        { id = "fn_default", text = "Until then, Bartolo makes cloaks for fishermen and soldiers and anyone who brings the fur. Even the greatest must begin somewhere, and Southshore is somewhere, though only barely." },
        { id = "fn_warm", when = { disposition = { min = 65 } },
          text = "Until then, Bartolo talks very loudly so that nobody notices how small his shop is. You understand, yes? You will not tell anyone this." },
      },
      choices = {
        { text = "Dream big, Bartolo. You'll get there.", next = "BACK", reply = "Ah, you have the eye for greatness, my friend! One day the lords of Stormwind will ask whose cloak that is, and they will hear the name Ginsetti.", fx = { affinity = 2, align = { order = -1 } } },
        { text = "A good craftsman needs no fame. Be content.", next = "BACK", reply = "Content? Bartolo was born in Alterac with needles in his fingers, and contentment is for men who stitch sacks. Still, you mean it kindly, so he forgives you.", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    third = {
      lines = {
        { id = "th_default", text = "Like what? Like Bartolo? Because Bartolo is worth mentioning twice, my friend, and some things should be said in full." },
      },
      choices = {
        { text = "I'll take your word on that, Bartolo.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    tailor = {
      lines = {
        { id = "ta_default", text = "Bartolo sympathizes, for you will always be the second-best tailor in any room he is in. Watch my hands, and learn, and do not try to copy the stitch, for it is patented in my heart." },
      },
      choices = {
        { text = "I'll learn what I can, master.", next = "BACK", fx = { affinity = 2 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You have taste, my friend, true taste! It is rare, and Bartolo treasures it." },
    },
    grievance = {
      { id = "dp_gv", text = "You have insulted the great Bartolo, and the great Bartolo does not forgive so easily." },
    },
    knows = { { id = "tp_knows", text = "Bartolo knows fabric, fur and the hearts of customers. Ask, and be dazzled." } },
    background = { { id = "tp_bg", text = "Born in Lordaeron, gifted at birth, and making cloaks since my hands could hold a needle." } },
    advice = { { id = "tp_ad", text = "Never wear wet wool in the hills. Wear Bartolo's cloak instead." } },
    alterac = { { id = "tp_alterac", text = "Alterac is all snow, yetis, ogres and bandits, so Bartolo goes there only in his thoughts." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Faire's strongman challenged Bartolo to a contest of strength, and Bartolo won, naturally. The Faire did not invite Bartolo back, which Bartolo considers a compliment." } },
    forsaken = { { id = "tp_forsaken", text = "The dead men up the hill buy no cloaks, because they do not feel the cold, which is a tragedy for Bartolo's business. Bartolo pities them a little, and fears them very much more." } },
    scourge = { { id = "tp_scourge", text = "Bartolo has never met the Scourge and intends never to meet them, since Bartolo is far too handsome to rot. Southshore's guards tell stories that make Bartolo hold his cloak a little tighter." } },
    _none = { { id = "tp_none", text = "Bartolo does not know, and if Bartolo does not know, it is not worth knowing." } },
  },
}
