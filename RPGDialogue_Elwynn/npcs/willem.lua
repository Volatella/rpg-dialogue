-- Deputy Willem, outside Northshire Abbey. Voice: bibles/willem.md
local P = RPGDialogueAPI:Pack("rpgd.elwynn")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "willem", id = TODO_NPC("Deputy Willem"), name = "Deputy Willem",
  bible = "bibles/willem.md", role = "questgiver", tier = "quest",
  communities = { "northshire" }, temper = { "steady" },
  notices = { "newcomer", "thief", "stranger", "lock_soulstone" },
  impression = {
    first = "If there's trouble in the valley, he has already heard of it.",
    third = "{name} met Deputy Willem on the Northshire road, who keeps the Marshal's tallies and an eye on every stranger.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Good to see you. Northshire's a little safer with you about, and I'll say so to anyone." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Keep moving; I've no time for you today." },
    { id = "hum_g1", when = { race = "Human" }, priority = 5,
      text = "Another face from Elwynn! You'll know the valley, then, or you will by sundown, and I'm glad of someone who doesn't need the Abbey pointed out." },
    { id = "g_morning", when = { timeOfDay = { "dawn", "day" } }, text = "Morning! Keep to the road and you'll keep your purse." },
    { id = "g_tally", when = { questObjective = { TODO_QUEST("Brotherhood of Thieves"), left = { min = 1 } } }, text = "More bandanas for the tally? You're short a few yet." },
    { id = "g_piece", text = "Still in one piece? Good, see that you keep it that way." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away} and back in one piece! I'd heard nothing, and I hear about everything in this valley, so you must have been well out of it." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've come up in the world since you were collecting bandanas for my tally! I'll bet the Defias run when they see you coming now." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "Somebody in the valley says they caught you telling a fib. I keep careful count of things like that, friend, so mind yourself." },
    { id = "g_word_helped", when = { word = "helped" }, text = "I hear you've been helping folk around the Abbey. That's the kind of news I like adding to my tally!" },
  },

  notice = {
    { id = "n_rogue", cat = "thief", when = { class = "ROGUE" },
      text = "A rogue, is it? I'll count the bandanas twice when you hand them in, and it's nothing personal." },
    { id = "n_level1", cat = "newcomer", when = { maxLevel = 1, metBefore = false },
      text = "Look at you, not a scratch on you yet. That won't last, mind; it never does." },
    { id = "n_far", cat = "stranger", when = { outOfPlace = "far", race = { "NightElf", "Skyborne" } },
      text = "Don't get many of your sort coming down the Abbey road. Lost, or looking for work?" },
    { id = "n_lock_soulstone", cat = "lock_soulstone", when = { ["not"] = { class = "WARLOCK" }, aura = { 20707, 20762, 20763, 20764, 20765 } },
      text = "There's a pale look about you, as if part of you were kept somewhere else, and Drusilla La Salle's students get that look about the folk whose souls they've stoned. Did one of them do that to you, or did you ask?" },
  },

  react = {
    { id = "r_stealth", on = "stealth", text = "Don't do that. Every time someone does that around here, a crate goes missing." },
  },

  start = "hello",
  nodes = {
    dd_hogger_w = {
      lines = {
        { id = "dd_hogger_w_a", text = "Very much, and I'll tell you why. I sent three recruits down that road this spring with a bounty notice in their packs, and only two of them came back, so every time somebody tells me Hogger's dead I want to hear it twice." },
      },
      choices = {
        { text = "He's dead. Your recruit is avenged.", next = "dd_hogger_w2", fx = { align = { honor = 1 } } },
        { text = "Then stop sending green recruits after a gnoll warlord.", next = "dd_hogger_w2", fx = { align = { order = -1 } } },
      },
    },
    dd_hogger_w2 = {
      lines = {
        { id = "dd_hogger_w2a", text = "You're right, and you're right, and I'll carry both. I'll light a candle for the lad at vespers tonight, and I'll tell the brothers who to thank for it." },
      },
      choices = { { text = "Light one for me too. Something else.", next = "BACK" } },
    },

    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "There are kobolds in the mine, wolves in the woods, and Defias in the vineyard. Your spirits might help, if you're willing." } },
      choices = {
        { text = "I'll help keep the valley safe, Willem. Count on it.", next = "BACK", reply = "Good, and I'll put your name at the top of the bounty board. Start with the kobolds, they're closest.", fx = { align = { order = 1 } } },
        { text = "The valley can handle itself. I've places to be.", next = "BACK", reply = "It can't, friend, or I'd not be asking. Go on, then, and mind the wolves on your way out.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Candles, as far as I can tell, because they shout 'You no take candle!' at anyone who comes near, so I reckon they're afraid of the dark in those tunnels. I'd almost feel sorry for them, if they weren't digging up the vineyard." } },
      choices = {
        { text = "Drive them back into the mine. The vineyard comes first.", next = "BACK", reply = "That's the job, and I'll chalk it on the stable door. Milly loses a row of vines every week they keep digging.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Leave them their candles and they'll stop digging. Fear makes them bold.", next = "BACK", reply = "Maybe they would, but they've had the Abbey's candles already. I'd rather they stopped digging under the vines.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Walk in and take their bandanas, and make it hard enough that they think twice about coming back. The Marshal wants a full count, and I want the vineyard clear before the grapes are ruined." } },
      choices = {
        { text = "I'll take the bandanas and clear the vineyard.", next = "BACK", reply = "Exactly right. The Marshal will be glad of the count, and mind the ones in the rows.", fx = { align = { honor = 1 } } },
        { text = "I'll take the bandanas. The vineyard's not my concern.", next = "BACK", reply = "The bandanas will do, friend, and the vineyard will clear itself if you take enough. Off you go.", fx = { align = { honor = -1 } } },
        { text = "Let me take this another way, Willem.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Bold enough to take a sheep from the Abbey's fold, in daylight, with a guard watching. I'd sooner a hunter thinned them than send the recruits, because the recruits come back bitten." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Bold enough to take a sheep from the Abbey's fold, in daylight, with a guard watching. Your {pet} looks like it could handle a wolf or two, but don't let it bring one back to the fold." },
      },
      choices = {
        { text = "I'll thin the pack, for the Abbey's sake.", next = "BACK", reply = "The Abbey will be grateful, and so will the recruits. The sheep, too.", fx = { align = { honor = 1 } } },
        { text = "I'll hunt them, but the bounty's mine.", next = "BACK", reply = "It's yours, fair and square, and I'll pay it gladly. Just bring me proof.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "They're digging under the vines and stealing candles from the Abbey, and the Marshal's short of men to deal with them. A mage who can clear a burrow without burning the grapes would make my tally a lot shorter." } },
      choices = {
        { text = "I'll clear the kobolds without harming the vines, deputy.", next = "BACK", reply = "I hoped you'd say so, and Milly will thank you for it. Mind the vines.", fx = { align = { order = 1 } } },
        { text = "If a few vines burn, the kobolds burn with them.", next = "BACK", reply = "Milly would have your hide for that, and so would I. Find another way, if you please.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I trust anyone who helps with the Defias, but I'll admit I sleep easier when Drusilla La Salle's students are on the far side of the Abbey. The Marshal says they're useful, and I take him at his word, mostly." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I trust anyone who helps with the Defias, but I'll admit I sleep easier when Drusilla La Salle's students are on the far side of the Abbey, along with whatever they've got watching me the way that one is. The Marshal says they're useful, and I take him at his word, mostly." },
      },
      choices = {
        { text = "I'll prove myself useful and keep what I carry leashed, deputy.", next = "BACK", reply = "That's all I ask, and I'll sleep a little easier for it. The Marshal will hear about it.", fx = { align = { light = 1 } } },
        { text = "Your trust doesn't matter. The Marshal's word is enough.", next = "BACK", reply = "Enough for me, I suppose, and I'll not argue with him. Just mind the Abbey on your way past.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Not badly yet, a few cuts and a farmhand's broken arm, but they're getting bolder, and bold thieves end up using their knives. Milly Osworth's family hasn't slept properly in a month, and that's a wound too, whatever the Marshal says." } },
      choices = {
        { text = "Fear is a wound like any other. I'll see to them.", next = "BACK", reply = "Thank you. Milly's family will be glad of it, because the Light knows they need some rest.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "No blood, no wound. Let the Marshal handle the rest.", next = "BACK", reply = "You've not met Milly, then, after a week of no sleep. I'll leave it to the Marshal.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else, Willem.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Men, and he won't get them, because the army's gone abroad and the Abbey's sworn to heal, not fight. So he takes recruits off the road and makes soldiers of them, and some days I think he's making them out of nothing at all." } },
      choices = {
        { text = "Then I'll serve him as long as he needs me.", next = "BACK", reply = "Good, he needs every one of you. Report to him when you're ready.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I came to protect people, not to follow a Marshal.", next = "BACK", reply = "Following him is how you protect people round here, friend. But I'll not argue the point.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else, Willem.", next = "BACK" },
      },
    },
    hu_home = {
      lines = {
        { id = "hum_home", key = true,
          text = "Near enough, and I've hardly left it since, which the Marshal calls loyalty and Milly calls a lack of imagination. I've seen the city, mind, and it's very grand, but the city doesn't have the Abbey bells in the morning or Milly's vineyard in the evening." },
      },
      choices = {
        { text = "The city could use some of the valley's sense.", next = "hu_home2" },
        { text = "Let's speak of something else, Willem.", next = "BACK" },
      },
    },
    hu_home2 = {
      lines = {
        { id = "hum_home2",
          text = "It could, and I'd say so to the House of Nobles if they ever asked a deputy anything. The valley looks after its own, but when the city forgets to, folk out here go hungry, and hungry folk start putting on masks." },
      },
      choices = {
        { text = "Then the city has to be reminded, and loudly.", next = "BACK",
          reply = "Loudly's good! I'll let you do the shouting, though, because the Marshal says I've a voice like a startled goose.",
          fx = { align = { order = -1 } } },
        { text = "The city's doing what it can, Willem. Be patient.", next = "BACK",
          reply = "I'm trying, honestly I am, and I know the Marshal's right. It's only hard to be patient with Garrick Padfoot's lot camped by the vineyard.",
          fx = { align = { order = 1 } } },
        { text = "Just passing through, Willem.", next = "END" },
      },
    },
    hu_masks = {
      lines = {
        { id = "hum_masks", key = true,
          text = "That's the worst of it, isn't it? Half the thieves by the vineyard were honest folk from Westfall or the city a year ago, and I've caught myself thinking I knew one of them from market day." },
      },
      choices = {
        { text = "A thief's a thief, whatever he was last year.", next = "BACK",
          reply = "That's fair, and I'd get a dressing-down for saying otherwise. I only wish they'd stop looking so much like my cousins.",
          fx = { align = { order = 1 } } },
        { text = "Talk to them first. Some of them might come home.", next = "BACK",
          reply = "Talk to a Defias? Well, there's no law against it, though Padfoot's not much of a talker. I'll think on it, truly I will.",
          fx = { align = { order = -1 } } },
        { text = "Can we turn to something else, Willem?", next = "BACK" },
      },
    },
    hu_what = {
      lines = {
        { id = "hum_what", key = true,
          text = "Oh, that's a good one! I'd say it's knowing everyone in your valley by name and still wanting to see what's over the next hill, and then coming home to complain about it, which I suppose makes us the ones stuck halfway." },
      },
      choices = {
        { text = "Let me take this another way, Willem.", next = "BACK" },
        { text = "Just passing through.", next = "END" },
      },
    },
    hello = {
      lines = {
        { id = "hum_h1", when = { race = "Human" },
          text = "Northshire's where half of Stormwind's soldiers took their first step, you know, and I like to think we send them off proper. You've the look of someone who'll make the valley proud." },
        { id = "dd_hogger_willem", tags = { "news" }, when = { questDone = TODO_QUEST("WANTED: \"Hogger\"") },
          text = "A runner from Goldshire says Hogger's claw is pinned to Marshal Dughan's board and that one of our own Northshire recruits put it there. I told the brothers I'd always known you had it in you, which was very nearly true." },
        { id = "dd_rep_willem", when = { reputation = { faction = "Stormwind", min = "honored" } },
          text = "Word gets back to the Abbey about who's doing right by Stormwind, and your name's been on a few lips in the city lately. Mind you keep it there for good reasons." },

        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Priest, listen. Brother Paxton's always short of hands on his rounds, so if you've the time, he'll be glad of yours." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Paladin! The Marshal will want to see you, because he's been asking Stormwind for paladins since the snow melted." },
        { id = "h_default", text = "I'm Willem, deputy to Marshal McBride. If it's trouble in this valley, I've likely heard of it already." },
        { id = "h_new", when = { questBefore = TODO_QUEST("A Threat Within"), band = "Greenhorn" },
          text = "Fresh off the road? Head on inside the Abbey; Marshal McBride sees every new recruit himself." },
        { id = "q_thieves_before", when = { questBefore = TODO_QUEST("Brotherhood of Thieves"), questDone = TODO_QUEST("A Threat Within") },
          text = "There are red bandanas in the vineyard, and if you see one, it isn't fashion; it's the Defias. Come to me when you're ready to do something about it." },
        { id = "q_thieves_short", when = { questObjective = { TODO_QUEST("Brotherhood of Thieves"), left = { min = 1 } } },
          text = "That's not enough bandanas yet, because the Marshal won't believe a short count, and he barely believes a full one." },
        { id = "q_thieves_active", when = { questActive = TODO_QUEST("Brotherhood of Thieves") },
          text = "How many bandanas so far? I keep a tally on the stable door. Don't laugh, it's the only way the Marshal believes me." },
        { id = "q_thieves_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Brotherhood of Thieves"), days = 2 } },
          text = "Fewer red bandanas in the vineyard since you went through. Milly Osworth might even sleep tonight." },
        { id = "q_garrick_active", when = { questActive = TODO_QUEST("Bounty on Garrick Padfoot") },
          text = "Garrick Padfoot's holed up in a shack on the hillside, bold as you like. Bring me proof and the bounty's yours." },
        { id = "q_garrick_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Bounty on Garrick Padfoot"), days = 3 } },
          text = "Garrick's done for. The rest of them will pick a new leader by week's end, mind; they always do." },
        { id = "e_mcbride_defias", tags = { "news" }, when = { heardLine = "mcbride.d_default" },
          text = "The Marshal talked to you about the Defias? He's been chewing on that for weeks, and he says they march like soldiers." },
        { id = "o_mercy", tags = { "news" }, when = { gossip = { topic = "defias", stance = "mercy" } },
          text = "The Marshal says you'd give the Defias a chance to surrender. He couldn't decide if that was brave or soft, and neither can I." },
        { id = "o_hardline", tags = { "news" }, when = { gossip = { topic = "defias", stance = "hardline" } },
          text = "Heard you told the Marshal a thief's a thief. Good, somebody had to say it to his face." },
        { id = "o_leaders", tags = { "news" }, when = { gossip = { topic = "defias", stance = "follow_the_leaders" } },
          text = "You asked the Marshal who's behind the Defias? He's been pacing about it ever since, so thanks for that." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "Long way from the mountains, aren't you? You'll find our hills a bit gentle." },
        { id = "h_novice", when = { origin = "human_abbey_novice" },
          text = "One of the brothers' novices, out the front door with a weapon? The Abbey must be emptying its pews for the Marshal. I'm not complaining." },
        { id = "h_veteran", when = { minLevel = 20, metBefore = true },
          text = "Look at you! I sent you up those steps with nothing but a shirt and a stick, and now look at you. I'll be telling the new ones about you." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage on the Abbey road. Khelden Bremen's sent you down to the vineyard, I'd wager, because the kobolds have been at it again." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "Coming down from Drusilla La Salle's graveyard, are you? I'll ask you to keep that thing on a short leash, because the horses don't like it." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior? Good, because the bandanas in the vineyard won't count themselves, and the Marshal wants a full tally." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Hunter, the wolves on the north slope have been bold this week, and the recruits are nervous." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid on the Abbey road! I've a tally of kobolds as long as my arm, so I hope you've come to help me shorten it." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman on the Abbey road! I've heard of everything in the valley, and now I've seen you too." },
      },
      again = {
        { id = "h_again", text = "The road won't watch itself, so I'll keep one eye on it while we talk." },
        { id = "h_again2", text = "I'm listening, with one eye on the road, mind." },
      },
      choices = {
        { text = "Hogger's dead, Deputy. I thought you'd want to know.", next = "dd_hogger_w", when = { questDone = TODO_QUEST("WANTED: \"Hogger\"") } },

        { text = "Any trouble I can help with?", next = "BUSINESS" },
        { text = "What sort of trouble is there in the valley?", next = "thieves" },
        { text = "Who else in the valley needs a hand?", next = "valley" },
        { text = "You don't sound like a deputy.", next = "beat" },
        { text = "The Defias took my farm in Westfall.", next = "westfall", when = { origin = "human_westfall_farmhand" } },
        { text = "I hear Stormwind takes volunteers from far away.", next = "far", when = { race = { "Dwarf", "Gnome", "NightElf", "Skyborne" } } },
        { text = "The kobolds seem to be giving the vineyard trouble.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Do you trust La Salle's students, deputy?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "What can a warrior do about the Defias in the vineyard?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "The wolves seem to have grown bold, Deputy.", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Has anyone in the valley been hurt lately, Willem?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "What does the Marshal need most, Willem?", next = "xapala", when = { class = "PALADIN" } },
        { text = "What are the kobolds after, Willem?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Is there trouble in the valley today, Willem?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Have you always lived in the valley, Willem?", next = "hu_home", when = { race = "Human" } },
        { text = "The Defias here look like any Elwynn farmhand, Willem.", next = "hu_masks", when = { race = "Human" } },
        { text = "What does being human mean to you, Willem?", next = "hu_what", when = { race = { "Dwarf", "Gnome", "NightElf" } } },
        { text = "Just passing through.", next = "END" },
      },
    },
    thieves = {
      lines = {
        { id = "t_default", key = true, text = "The Defias, with their red bandanas and sharp knives, and they've decided the vineyard is theirs now.",
          fx = { learn = { "defias" } } },
      },
      choices = {
        { text = "Who leads them up here?", next = "garrick" },
        { text = "I can't see why anyone would join them.", next = "why", fx = { trait = { curious = 1 } } },
        { text = "Then I'll clear them out.", next = "BACK", reply = "Good. The camp's in the north rows, and I'll have the chalk ready for your tally.", fx = { align = { order = 1 }, trait = { brave = 1 }, affinity = 1 } },
        { text = "The vineyard's not my problem, Deputy.", next = "BACK", reply = "It's all our problem, friend, if they get bolder. But I'll not force you.", fx = { align = { order = -1 } } },
      },
    },
    why = {
      lines = {
        { id = "w_default", text = "Hungry, mostly, or angry. Some say Stormwind owes them, but I'm a deputy, not a judge, so I'll leave that to the judges." },
      },
      choices = {
        { text = "Maybe Stormwind does owe them.", next = "BACK", reply = "Maybe it does, and I'll not argue. But I'll still stop them stealing Milly's grapes.", fx = { align = { order = -2 }, opinion = { defias = "sympathetic" } } },
        { text = "Owed or not, theft is theft.", next = "BACK", reply = "That's my view, and the Marshal's too. I'll leave the rest to the judges.", fx = { align = { order = 2 }, opinion = { defias = "hardline" } } },
      },
    },
    garrick = {
      lines = {
        { id = "ga_default", text = "Garrick Padfoot, a cutthroat with a gang of thugs and a shack east of the vineyards, over the bridge. He's been bleeding the farmers and merchants for weeks." },
        { id = "ga_done", when = { questDone = TODO_QUEST("Bounty on Garrick Padfoot") },
          text = "That was Garrick Padfoot, and you saw to him. Someone else wears his bandana now, I'd bet, but nobody's sitting in his shack yet." },
      },
      choices = {
        { text = "Is there a bounty?", next = "BUSINESS", fx = { trait = { greedy = 1 } } },
        { text = "Weeks, and nobody's gone after him.", next = "garrick_why" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    garrick_why = {
      lines = {
        { id = "gw_default", text = "Who would? I'm one deputy with a door to watch, which is why I put bounties up, and people like you are the nearest thing to a patrol I've got." },
      },
      choices = {
        { text = "Then I'm your patrol.", next = "BACK", reply = "Good, then I'll stop worrying about the north road. Report back when you can.", fx = { affinity = 2, align = { order = 1 }, standing = { northshire = 1 } } },
        { text = "I'm nobody's patrol, and I'm in it for the bounties.", next = "BACK", reply = "That's honest, and the bounties are real. Bring me proof and you'll get paid.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    valley = {
      lines = {
        { id = "v_default", text = "Eagan Peltskinner, round the side of the Abbey, has more wolves this season than he can skin, and Milly, with her wagon by the stable, has Defias in her vines. Help either one, or both if you've the legs for it." },
      },
      choices = {
        { text = "Tell me about Milly.", next = "valley_milly" },
        { text = "And Eagan?", next = "valley_eagan" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    valley_milly = {
      lines = {
        { id = "vm_default", text = "She's a friend, and as stubborn as her vines. She'll tell you I'm stuck at this door and can't help her, and she's right, so I'm sending you." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { affinity = 1 } } },
    },
    valley_eagan = {
      lines = {
        { id = "ve_default", text = "He says ten words a day and means all of them. He wants the wolves for the pot and the pelts for his wife's orders, so don't get between him and either." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    beat = {
      lines = {
        { id = "b_default", text = "Truth be told, I'm a city guard. I'd be walking a beat in Stormwind if so much of the guard weren't off fighting in other lands, so here I am, deputized and handing out bounties." },
      },
      choices = {
        { text = "Fighting where?", next = "beat_where" },
        { text = "You seem good at it.", next = "BACK", fx = { affinity = 2 } },
      },
    },
    beat_where = {
      lines = {
        { id = "bw_default", text = "Wherever they're sent. I don't ask; I'd only get an answer I didn't like. Meanwhile we've kobolds, wolves and thieves, and a Marshal who won't sleep." },
      },
      choices = {
        { text = "Then I'll help where I can.", next = "BACK", reply = "Thank you. The Marshal won't say it, so I will: we need every pair of hands we can get.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Somebody should ask.", next = "BACK", reply = "Somebody should, aye, and it'll not be a deputy. Ask it in Stormwind if you like.", fx = { align = { order = -1 }, trait = { skeptical = 1 } } },
      },
    },
    westfall = {
      big = true,
      lines = {
        { id = "wf_default", text = "You know them better than I do, then. Tell the Marshal what you saw out there; he listens to anyone who's lost something to them." },
      },
      choices = {
        { text = "I'd rather take it back from them.", next = "BACK", fx = { trait = { stern = 1 }, opinion = { defias = "hardline" } } },
        { text = "Some of them were my neighbours.", next = "westfall_neighbours" },
      },
    },
    westfall_neighbours = {
      lines = {
        { id = "wn_default", text = "That's the worst of it, isn't it? I don't know what I'd do if it were folk I knew under those bandanas. I hope I never find out." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { affinity = 2, opinion = { defias = "sympathetic" } } } },
    },
    far = {
      lines = {
        { id = "f_default", text = "It takes anyone willing to defend their home and the Alliance; that's what the Marshal said, and the Alliance is yours as much as ours. Welcome to Northshire." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { affinity = 2 } } },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You've done right by Northshire, and I've seen it. That counts for a lot." },
    },
    grievance = {
      { id = "dp_gv", text = "You've given me cause to watch you, and I'm a deputy, so watching's what I do." },
    },
    knows = {
      { id = "tp_knows", text = "I keep the Abbey gate, so I see everyone who comes and goes, and I count them too. Ask me about any of this." },
    },
    background = { { id = "tp_bg", text = "A Stormwind guard, deputized and stuck at a door when I'd rather be out on patrol. Don't tell the Marshal I said so.", next = "beat" } },
    advice = { { id = "tp_ad", text = "Stay on the road after dark. The wolves don't, and neither do the Defias, so be where they aren't." } },
    northshire_abbey = { { id = "tp_abbey", text = "The Marshal's inside, the brothers are inside, and I'm outside. That's the order of things." } },
    defias = { { id = "t_defias", text = "The Defias wear red so we know who to chase, which is very considerate of them." } },
    kobolds = { { id = "t_kobolds", text = "Kobolds are the Marshal's worry; I've got thieves to count." } },
    _none = { { id = "t_none", text = "Not something a deputy would know. Try the brothers in the Abbey." } },
    echo_ridge = { { id = "tp_echo_ridge", text = "The recruits I count out toward Echo Ridge come back either limping or bragging. I count both, and I prefer the limpers." } },
    brotherhood_northshire = { { id = "tp_brotherhood_northshire", text = "The brothers feed me, pray for me and remind me to wipe my boots, in that order. I'd guard their gate even if the Marshal didn't make me." } },
    varian = { { id = "tp_varian", text = "I'd rather be on patrol than at a door, and I expect the king would rather be home than wherever he is. We all have our burdens." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "When the Faire's in Goldshire, every recruit suddenly finds a reason to go to Goldshire. I count them out and I count them back, and the numbers never match." } },
  },
}
