-- Quinn Yorick, wounded upstairs in a farmhouse at the Ivar Patch. Voice: bibles/quinn.md
-- Rane's brother: laid up, dry as dust, and politely doubtful of every potion he's handed.
local P = RPGDialogueAPI:Pack("rpgd.silverpine")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "quinn", id = TODO_NPC("Quinn Yorick"), name = "Quinn Yorick",
  bible = "bibles/quinn.md", role = "soldier", tier = "quest",
  communities = { "sepulcher" }, temper = { "dry" }, values = { "loyal", "skeptical" },
  notices = { "wounds", "class" },
  impression = {
    first = "Wounded as he is, he is bored nearly to a second death.",
    third = "{name} met Quinn Yorick, a wounded deathstalker and Rane Yorick's brother, laid up at the Ivar Patch.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you. I'll not be getting up, but I'm glad to see you, which is almost as good." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I'll not be getting up, and I'll not be talking long." },
    { id = "g_bed", text = "I won't be getting up, I'm afraid. Ivar left me with fewer working parts than I started with, and the apothecaries are still arguing over the leg." },
    { id = "g_back", when = { metBefore = true }, text = "Oh. You're back? Good, because the ceiling and I ran out of things to say to each other." },
    { id = "g_potion", when = { questReady = TODO_QUEST("Return to Quinn") }, text = "Rane said someone was coming with a potion. If it has hearts in it, please don't tell me which kind." },
    { id = "g_eyes", when = { questActive = TODO_QUEST("Wild Eyes") }, text = "Renferrel wants murloc eyes from the lakeshore now. He'll grumble at whatever you bring, but at least he'll grumble with something new to try." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, and I've moved exactly once in that time, to throw a boot at a ghoul. I missed." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown up since you brought me that potion. I'd say I'm proud, but I've no right to it; I've spent the whole time lying down." },
  },

  notice = {
    { id = "n_wounds", cat = "wounds", when = { resSick = true },
      text = "You've died recently, I can see it on you. Lie down a moment, it's very restful, take it from an expert." },
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "Are those priest's robes? I don't suppose the Light does anything for us these days, but if your shadow can knit a leg, I'm not proud." },
  },

  start = "hello",
  nodes = {
    x3_stalk = {
      lines = {
        { id = "x3_stalk_1", text = "Goes where the Deathguard can't and comes back with what the High Executor needs to know, mostly about the worgen and the wizards at Ambermill. We're the Sepulcher's eyes, which is why it's so embarrassing that a farmer who's been dead for years caught me in his yard." },
      },
      choices = {
        { text = "What's the hardest part of the work?", next = "x3_stalk2" },
        { text = "Even the sharpest eyes get poked sometimes. Something else.", next = "BACK", reply = "That's kind of you, and I'm going to use it on Rane the next time she starts a lecture." },
      },
    },
    x3_stalk2 = {
      lines = {
        { id = "x3_stalk2_1", text = "Keeping still, which I was never good at, alive or otherwise. Rane can lie in the ferns outside Pyrewood all night and count every worgen that slinks past, while I'm composing jokes about them before midnight." },
      },
      choices = {
        { text = "Maybe the jokes keep you sane. Let's talk of something else.", next = "BACK" },
        { text = "Perhaps scouting isn't your calling, Quinn.", next = "BACK", reply = "Don't you dare tell the Executor that, because he's been looking for an excuse to put me on bat duty with Karos." },
      },
    },
    x3_cheer = {
      lines = {
        { id = "x3_cheer_1", text = "There's nothing else to be, lying up here with nothing to look at but rafters. Tell me something from outside, will you, because Rane only brings reports and the reports are all about worgen." },
      },
      choices = {
        { text = "Renee at the Gallows' End still serves ale nobody can taste.", next = "BACK", reply = "Ha! Renee would sell ale to a gravestone if it paid, and I miss that common room more than I miss my leg.", fx = { affinity = 1 } },
        { text = "There's not much to tell. What do you miss most?", next = "x3_cheer2" },
        { text = "Ivar's still out there, hoeing nothing.", next = "BACK", reply = "How kind. I'd nearly forgotten him for a whole minute." },
      },
    },
    x3_cheer2 = {
      lines = {
        { id = "x3_cheer2_1", text = "Walking without thinking about it, which you never value until a dead farmhand takes a bite out of your shin. That, and the Sepulcher's crypts, believe it or not, because at least down there I'd have someone to complain to besides the rafters." },
      },
      choices = {
        { text = "I'll listen to the complaining, then. Anything else?", next = "BACK" },
        { text = "Rest, Quinn. I'll leave you to the rafters.", next = "END" },
      },
    },
    w3_walk = {
      lines = {
        { id = "w3_walk_1", text = "Walk the length of Ivar's farm in broad daylight, with my hood down, just to prove to myself that I can. After that, I'll go back to the Pyrewood watch with Rane, and I'll let her lecture me for an hour about farmyards." },
      },
      choices = {
        { text = "Rane will lecture you?", next = "w3_rane" },
        { text = "Daylight and no hood seems bold.", next = "BACK", reply = "It's not bold, it's spite. Ivar's farmhands taught me fear, and I mean to give it back to the field." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w3_rane = {
      lines = {
        { id = "w3_rane_1", text = "At length, and fairly, and I'll deserve every word. She's been sitting at my bedside in her spare hours, pretending to read reports, and I've watched her turn the same page eleven times." },
      },
      choices = {
        { text = "She cares for you. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "visit_first", key = true, priority = 34, when = { metBefore = false,
          ["not"] = { any = { { questActive = TODO_QUEST("Return to Quinn") }, { questDone = TODO_QUEST("Return to Quinn") } } } },
          text = "If you're looking for Quinn Yorick, I'm the one lying here trying to talk his legs into working. Would you mind shutting the door?" },
        { id = "visit_kind", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Return to Quinn"), npcFlagBefore = "quinn_intro_kind", ["not"] = { npcFlag = "quinn_report" } },
          text = "Would you help me sit up again? That looks very much like a bottle from Renferrel." },
        { id = "visit_witty", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Return to Quinn"), npcFlagBefore = "quinn_intro_witty", ["not"] = { npcFlag = "quinn_report" } },
          text = "My legs and I have been discussing your arrival. Is that the potion that'll get us home?" },
        { id = "visit_ready", priority = 25, when = { questReady = TODO_QUEST("Return to Quinn"), ["not"] = { npcFlag = "quinn_report" } },
          text = "Is that Renferrel's potion? I've been listening for footsteps on those stairs." },
        { id = "h_default", key = true, text = "Quinn Yorick, deathstalker, currently a deathstalker who can't stalk anything. Ivar the Foul and his farmhands caught me in the yard, and I crawled up here to wait for Rane." },
        { id = "h_drank", tags = { "news" }, when = { questRecent = { TODO_QUEST("Return to Quinn"), days = 2 } },
          text = "I can feel the potion working, or I can feel something, at least. I'll soon be able to travel, and I'm told that's progress." },
        { id = "h_wild", when = { questDone = TODO_QUEST("Return to Quinn"), questBefore = TODO_QUEST("Wild Eyes") },
          text = "I wouldn't dare question Renferrel's formulae, but I'd be lying if I said that potion did very much. He's obsessed with hearts lately, so I've suggested he try murloc eyes instead, if only for a change." },
        { id = "h_again_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Return to Quinn (Again)"), days = 3 } },
          text = "That one worked, and I don't care what was in it. I can stand, and I can almost walk, and Ivar had better start worrying." },
        { id = "h_ivar_done", tags = { "news" }, when = { questDone = TODO_QUEST("Ivar the Foul") },
          text = "Rane told me about Ivar. I'd hoped to do it myself, but I'll admit I sleep better knowing his head is somewhere other than on his shoulders." },
        { id = "h_rogue", when = { class = "ROGUE", race = "Scourge" },
          text = "A fellow deathstalker, or near enough. Take a lesson from me, and never cross a farmyard in daylight because you're in a hurry." },
        { id = "h_dd_erland", when = { questDone = TODO_QUEST("Escorting Erland") },
          text = "Rane says you got Erland back to the Sepulcher in one piece, which is more than anyone managed for me. If you're collecting deathstalkers who need rescuing, you'll find I'm still available." },
      },
      again = {
        { id = "h_again", text = "I'm not going anywhere, which you'll have gathered." },
        { id = "h_again2", text = "Please, go on. Talking is the only exercise I'm allowed, and I'm getting very good at it." },
      },
      choices = {
        { text = "Can I make you more comfortable?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "quinn.visit_first", ["not"] = { npcFlag = "quinn_intro" } },
          reply = "Put that pillow under my knee, please. My sister Rane's gone to some trouble to get me a potion, and I'd like to sit up for it.",
          fx = { trait = { kind = 1 }, npcFlag = { set = { "quinn_intro", "quinn_intro_kind" } } } },
        { text = "Have your legs made any demands yet?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "quinn.visit_first", ["not"] = { npcFlag = "quinn_intro" } },
          reply = "They'd like to go home. For once, all the working parts of me are in complete agreement.",
          fx = { trait = { witty = 1 }, npcFlag = { set = { "quinn_intro", "quinn_intro_witty" } } } },
        { text = "I have your potion. Do you need a hand with the cork?", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Return to Quinn"), ["not"] = { npcFlag = "quinn_report" } },
          reply = "If you'd be so kind. I'd rather save what strength I've got for keeping it down.",
          fx = { trait = { kind = 1 }, npcFlag = "quinn_report" } },
        { text = "Here's the potion. I took the liberty of leaving the smell in the bottle.", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Return to Quinn"), ["not"] = { npcFlag = "quinn_report" } },
          reply = "Much obliged. If you could persuade it to stay in there while I drink, I'd be in your debt.",
          fx = { trait = { witty = 1 }, npcFlag = "quinn_report" } },
        { text = "What happened with Ivar?", next = "ivar" },
        { text = "You don't seem to trust Renferrel's potions.", next = "renferrel", when = { questDone = TODO_QUEST("Return to Quinn") } },
        { text = "Who is Rane?", next = "rane" },
        { text = "Let me look at that wound.", next = "wound", when = { class = { "PRIEST", "SHAMAN", "DRUID", "PALADIN" } } },
        { text = "What do you need?", next = "BUSINESS" },
        { text = "What will you do first, once you can walk?", next = "w3_walk" },
        { text = "What does a deathstalker do, when he's on his feet?", next = "x3_stalk" },
        { text = "You're cheerful, for a man with a chewed leg.", next = "x3_cheer" },
        { text = "Rest well, Quinn.", next = "END" },
      },
    },

    ivar = {
      lines = { { id = "iv_default", text = "Ivar owned this farm before the plague, and when it took him, it took his family and his farmhands too. They still work the patch, after a fashion, and they didn't like a stranger in their yard." } },
      choices = {
        { text = "So they're still working the farm.", next = "ivar_farm" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ivar_farm = {
      lines = { { id = "if_default", text = "Shambling up and down the rows, hoeing nothing, and eating anything that wanders in. It would be funny if one of them hadn't bitten through my leg." } },
      choices = {
        { text = "Is there anything of Ivar left in there?", next = "ivar_left" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ivar_left = {
      big = true,
      lines = { { id = "il_default", text = "Enough to know it's his farm, and not enough to know he's dead. Some nights I wonder how close I came to the same, and then I stop wondering, because it doesn't help my leg." } },
      choices = {
        { text = "He deserves to be put to rest, not hunted.", next = "BACK", reply = "Put to rest, yes, that's the kinder word for it. I'd like to think someone would do the same for me.", fx = { align = { light = 1 } } },
        { text = "He's a ghoul. Hunt him and be done.", next = "BACK", reply = "Hunt him, then, and don't tell me how it went. I knew him when he still had a face.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    renferrel = {
      lines = { { id = "re_default", text = "I trust that he means well, and that his potions are very interesting to him. Whether they're interesting to my leg is another question." } },
      choices = {
        { text = "Hearts again? What does he use them for?", next = "renferrel_hearts" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    renferrel_hearts = {
      lines = { { id = "rh_default", text = "You'd have to ask him, and I'd advise against it unless you've an hour spare. Just don't tell him I doubt the hearts, because I'd rather not find out what goes into the next potion." } },
      choices = {
        { text = "Your secret's safe with me.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "He's trying to help you, Quinn.", next = "BACK", fx = { trait = { kind = 1 } } },
      },
    },

    rane = {
      lines = { { id = "ra_default", text = "Rane's the clever one, and the patient one, and the one who isn't lying in a farmhouse with a chewed leg. She sent you, I expect, and she'll pretend she wasn't worried." } },
      choices = {
        { text = "She was worried. She hid it well.", next = "rane_worry" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    rane_worry = {
      lines = { { id = "rw_default", text = "She always does. We woke up in the same field, the two of us, and she took my hand before either of us knew our own names, and she's been minding me ever since." } },
      choices = {
        { text = "Then mind her back, once you're up.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    wound = {
      lines = {
        { id = "wo_default", text = "If you must, but it's not a pretty sight, even for a dead man. The bite went to the bone, and the bone's been complaining ever since." },
        { id = "wo_priest", when = { class = "PRIEST", race = "Scourge" }, text = "One of the Forgotten Shadow? Then you'll know what our flesh does and doesn't like. Go gently, and if it falls off, we'll both pretend it didn't." },
      },
      choices = {
        { text = "It's clean. It will hold until the potion works.", next = "BACK", fx = { affinity = 2 } },
        { text = "It's ugly, Quinn. Stay off it.", next = "BACK", fx = { affinity = 1, trait = { stern = 1 } } },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You're a good sort, for a living one or a dead one. I can't tell anymore." },
    },
    grievance = {
      { id = "dp_gv", text = "You've been rude to a wounded man, and I've fewer parts to be rude with." },
    },
    background = { { id = "tp_bg", text = "Deathstalker, Rane's brother, and lately a piece of furniture. That's about the shape of it." } },
    advice = { { id = "tp_ad", text = "Never cross a farmyard in daylight because you're in a hurry. It's the only advice I'm qualified to give." } },
    forsaken = { { id = "tp_forsaken", text = "I'm Forsaken, and I'm stuck in a farmhouse with a bad leg and a ghoul for a neighbor. The Dark Lady doesn't come to visit much, but my sister does, and that's worth more." } },
    scourge = { { id = "tp_scourge", text = "The Scourge's ghouls are thick around here, and they're not much for conversation. I keep telling them so, but they never listen." } },
    shadowfang = { { id = "tp_shadowfang", text = "I've heard the worgen howling from Shadowfang Keep since I got here. My sister says I shouldn't listen, but what else am I meant to do in this bed?" } },
    _none = { { id = "tp_none", text = "Ask Rane. She knows everything, and I just lie here and agree with her, which saves my stitches the strain." } },
  },
}
