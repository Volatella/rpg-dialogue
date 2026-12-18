-- The open swamp, between towns: Galen Goodward in his cage at the Fallow Sanctuary, and the Fallen Hero of the Horde by the road to the Blasted Lands. Voice: bibles/swampofsorrows.md
-- The Fallen Hero: Thrall's Grasp and his shame only; his name (Trebor) and the demon lord's name stay out (see bible).
local P = RPGDialogueAPI:Pack("rpgd.swampofsorrows")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "galen", id = TODO_NPC("Galen Goodward"), name = "Galen Goodward",
  bible = "bibles/swampofsorrows.md", role = "questgiver", tier = "quest",
  communities = { "swamp_of_sorrows" }, temper = { "nervous", "chatty" }, values = { "greedy", "self-preserving" },
  notices = { "class", "weary" },

  impression = {
    first = "I am not sure whether he wants freedom or his strongbox more.",
    third = "{name} found Galen Goodward caged at the Fallow Sanctuary in the Swamp of Sorrows.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back! I knew you would; you've got a kind face, and I'll never forget what you did for me." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. You again. I don't suppose you've come to help with the strongbox, so what is it you want?" },
    { id = "g_default", when = { ["not"] = { questDone = TODO_QUEST("Galen's Escape") } }, text = "Oh, thank the Light, a face that isn't scaly! Please, friend, get me out of this cage before they come back!" },
    { id = "g_back", when = { metBefore = true }, text = "You came back! I knew you would, I said to myself, that one's got a kind face." },
  },

  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You look like someone who's opened a lock or two, and I won't ask how, I promise, if you'll just open this one." },
    { id = "n_weary", cat = "weary", place = "before", when = { resSick = true },
      text = "You look half drowned, friend, but still better than me, and I've been in this cage for days." },
  },

  start = "hello",
  nodes = {
    op_goblins = {
      lines = {
        { id = "opg_default", text = "Especially goblins, friend, because they've got the coin and the roads, from here to Booty Bay. Some of my old partners say they're crooks with nice ledgers, and some say they're the only honest traders left. What do you say?" },
      },
      choices = {
        { text = "They're all crooks with better ledgers.", next = "op_goblins_crooks", fx = { align = { honor = 1 }, opinion = { goblins = "distrust" } } },
        { text = "They keep trade moving. Good for them.", next = "op_goblins_useful", fx = { affinity = 1, align = { honor = -1 }, opinion = { goblins = "useful" } } },
        { text = "Gnomes and goblins both tinker. Only one of us cheats.", next = "op_goblins_crooks", fx = { trait = { witty = 1 }, opinion = { goblins = "rivals" } }, when = { race = "Gnome" } },
        { text = "Let's get you out of that cage first.", next = "BACK" },
      },
    },
    op_goblins_crooks = {
      lines = {
        { id = "opgc_default", text = "Ha, you sound like my late partner, who said the same thing right up until a goblin bought his debts. Me, I'd rather be cheated by a goblin than robbed by a murloc, and I've now tried both." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    op_goblins_useful = {
      lines = {
        { id = "opgu_default", text = "See, a sensible sort, I knew it! Gold's gold, friend, and a goblin's gold spends just as well as a dwarf's, and I'm not proud about where it's been." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "With what, my ledger? I'm a trader, friend, not a soldier! There were about twenty of them and one of me, and they had nets. A warrior like you would have scattered them in a heartbeat, which is exactly why you should be the one to get me out." } },
      choices = {
        { text = "I'll free you and see you safely on your way.", next = "BACK", reply = "Bless you, friend, truly, and I'll sing your praises in every inn from here to Stormwind. Quickly, if you can manage it.", fx = { align = { honor = 1 } } },
        { text = "I'll free you once you tell me what's in that strongbox.", next = "BACK", reply = "What's in it? My life savings and a very good map, if you must know. Now get me out before they come back.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Into their huts by the water, I imagine, because murlocs love anything shiny and haven't the faintest idea what's actually in it. Follow the smell of fish and the trail of wet footprints, and you'll find it." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Into their huts by the water, I imagine, because murlocs love anything shiny and haven't the faintest idea what's actually in it. Follow the smell of fish and the trail of wet footprints, and you'll find it. And maybe {pet} could sniff it out, since it smells of me, and I haven't washed in a week." },
      },
      choices = {
        { text = "I'll find your strongbox and return it untouched.", next = "BACK", reply = "Untouched! Friend, you're an honest one, and I'll not forget it. Follow the smell; you can't miss it.", fx = { align = { honor = 1 } } },
        { text = "Finders keepers, Galen, unless the reward's worth it.", next = "BACK", reply = "Worth it? I'd pay you twice what's in it if I could, but I can't, so let's say generously and leave it there.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "They chant at the water every night and wave my strongbox at it, which I'd find funny if it weren't mine. If they think their gods want my coin, their gods have excellent taste, but I'd rather they didn't get it." } },
      choices = {
        { text = "I'll free you, Galen, and ask nothing in return.", next = "BACK", reply = "Nothing? Then you're a saint, friend, and the swamp doesn't deserve you. Please hurry.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll free you, but that strongbox had better pay well.", next = "BACK", reply = "It'll pay, friend, or I'll pay you in gratitude until my dying day. Let's get me out first and haggle after.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    druid_talk = {
      lines = { { id = "dt_default", text = "A fool chasing treasure, gods help me, with a map that turned out to be more hope than ink. The swamp has a way of making a man regret his choices, and the murlocs have a way of making him regret them faster." } },
      choices = {
        { text = "Greed brought you here. I'll free you anyway.", next = "BACK", reply = "Greed, aye, I'll admit it, and I've paid for it with a week in this cage. Thank you for not holding it against me.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Perhaps the swamp should keep you awhile.", next = "BACK", reply = "Keep me awhile? Friend, I've learned my lesson twice over. Please don't leave me to the lizardfolk.", fx = { align = { light = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "They've got a sort of oracle who waves bones at the water and squeals, and every time he does, the cage goes cold. I'm a trader, not a scholar, but I'd take it as a kindness if you dealt with him first." } },
      choices = {
        { text = "I'll face the oracle head on.", next = "BACK", reply = "Head on! Brave, friend, very brave, and I'll be cheering from my cage. Mind the bones.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll take him from behind before he can squeal.", next = "BACK", reply = "From behind, yes, quick and quiet, before he gets the cage cold again. Do be quick.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Worth? My eternal gratitude, and whatever's left of my strongbox, if the murlocs haven't eaten it. Just get me out, friend, because they come back to stare at me at dusk, and I've started to think they're deciding something." } },
      choices = {
        { text = "Your gratitude is enough. Let's get you out.", next = "BACK", reply = "More than enough, friend, and you're a rare one for saying so. Let's go, before they come back.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Gratitude doesn't spend. That strongbox had better be full.", next = "BACK", reply = "Full? I'll make it full, friend, if I have to sell my boots. Just get me out.", fx = { align = { honor = -1 } } },
        { text = "On to other things.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Would you? Murloc sheep, oh, they'd deserve it for the smell alone. But it won't last, will it, so let's be quick about getting me out before they remember they've got spears." } },
      choices = {
        { text = "Mercy's wasted on murlocs. I'll burn them.", next = "BACK", reply = "Burn them, then, and I'll not weep. Only mind the cage, friend; it's wood.", fx = { align = { light = -1 } } },
        { text = "A sheep hurts nobody. I'll spare them if I can.", next = "BACK", reply = "You'd spare them? You're a better soul than me, friend. Sheep them and let's be off.", fx = { align = { light = 1 } } },
        { text = "Let's leave that there.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Well, most nights, and the others I was too busy shouting at the murlocs. I'll confess I wasn't much for prayer back home, but a cage in the Swamp of Sorrows does wonders for a man's piety." } },
      choices = {
        { text = "A prayer from a cage still counts. The Light heard you.", next = "BACK", reply = "Did it? I'll take your word for it, friend, and I'll pray more often from now on, cage or no cage.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Faith that only shows up in a cage isn't faith.", next = "BACK", reply = "Maybe not, friend, but it's a start, isn't it? Even a cage can teach a man something.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "I'd hoped murlocs had at least that much sense, friend; everything sensible runs from a paladin. They swarm a man the moment he looks weak, so a great shining warrior standing by my cage seems like the very thing to keep them back." } },
      choices = {
        { text = "I'll stand by you. No one deserves to be left here.", next = "BACK", reply = "Bless you, friend, from the bottom of my heart. Stand by me, and we'll get through this.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'm no one's bodyguard, Galen. Your cage isn't my concern.", next = "BACK", reply = "Not your concern? Then why did you stop, friend? Go on, then, and leave me to the murlocs.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { ["not"] = { questDone = TODO_QUEST("Galen's Escape") }, class = "PRIEST", faction = "Alliance" },
          text = "A priest of the Light! Oh, I knew it, I prayed every night in this cage and here you are, so please, friend, tell me you've brought a key along with your blessings." },
        { id = "h_apaladin", when = { ["not"] = { questDone = TODO_QUEST("Galen's Escape") }, class = "PALADIN" },
          text = "My goodness, a paladin! Oh, a real one, in plate and everything, so the murlocs will run now, won't they? Please tell me they'll run." },
        { id = "h_magecl", when = { ["not"] = { questDone = TODO_QUEST("Galen's Escape") }, class = "MAGE" }, text = "Are you a mage? Can you turn the murlocs into sheep? I've heard your lot can do that, and I'd dearly love to see it." },
        { id = "h_roguecl", when = { ["not"] = { questDone = TODO_QUEST("Galen's Escape") }, class = "ROGUE" }, text = "Thank the Light, you look like a rogue! Thank the Light, because you can open a lock, can't you? Please say you can open a lock." },
        { id = "h_shamancl", when = { ["not"] = { questDone = TODO_QUEST("Galen's Escape") }, class = "SHAMAN" }, text = "A shaman! Can't you just ask the earth to open this cage? No? Well, a strong arm will do just as nicely, I suppose." },
        { id = "h_druidx", when = { ["not"] = { questDone = TODO_QUEST("Galen's Escape") }, class = "DRUID" },
          text = "A druid, thank the Light! Thank the Light. Get me out of this cage and I'll swear never to speak ill of the woods again." },
        { id = "h_hpriest", when = { ["not"] = { questDone = TODO_QUEST("Galen's Escape") }, class = "PRIEST", race = { "Troll", "Scourge" } },
          text = "Oh, Light, you're not exactly who I was praying for, but you're not a murloc, and a man in a cage can't be choosy, so please, friend, just open the door." },
        { id = "h_hlock", when = { ["not"] = { questDone = TODO_QUEST("Galen's Escape") }, class = "WARLOCK", race = { "Orc", "Scourge" } },
          text = "That's a demon, isn't it, and it's looking at me through the bars like I'm supper. Please, friend, I'm worth far more to you alive and grateful." },
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Galen's Escape") } }, key = true,
          text = "Galen Goodward, at your service, or I would be if I weren't stuck in here. The murlocs of this sanctuary caught me on the road and threw me in this cage, and they took my strongbox too, which had everything I own in it." },
        { id = "h_quest", when = { questActive = TODO_QUEST("Galen's Escape") },
          text = "We're going, we're going! Stay close to me, friend, and keep those fish-men off my back until we're clear of this place." },
        { id = "h_done", when = { questDone = TODO_QUEST("Galen's Escape") },
          text = "You saved my neck, friend, and I'll not forget it, not for a good while anyway. Did you find my strongbox, by any chance?" },
        { id = "h_warcl", when = { ["not"] = { questDone = TODO_QUEST("Galen's Escape") }, class = "WARRIOR" }, text = "You're a warrior! Oh, thank goodness, you look like you could bend these bars with your bare hands, and I'd be ever so grateful if you tried." },
        { id = "h_huntcl", when = { class = "HUNTER" }, text = "You've a hunter's eyes! You wouldn't have a sharp eye for things that glitter, would you, because my strongbox is out there somewhere in a murloc's nest." },
      },
      again = {
        { id = "h_again", text = "Quickly, please, before they come back." },
        { id = "h_again2", text = "I'm not going anywhere, worse luck." },
      },
      choices = {
        { text = "Do the murlocs here worship anything, Galen?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Do the murlocs here use any magic, Galen?", next = "xhcast", when = { class = { "PRIEST", "WARLOCK" }, race = { "Orc", "Troll", "Scourge" } } },
        { text = "Only a fool would come into this swamp alone.", next = "druid_talk", when = { class = "DRUID" } },
        { text = "You must have walked straight into the murlocs.", next = "caught" },
        { text = "What's in this strongbox?", next = "box" },
        { text = "This place stinks of murloc.", next = "place" },
        { text = "Did you get your strongbox back?", next = "after", when = { questDone = TODO_QUEST("Galen's Escape") } },
        { text = "I could pick this lock, Galen. What's it worth?", next = "xrogue", when = { ["not"] = { questDone = TODO_QUEST("Galen's Escape") }, class = "ROGUE" } },
        { text = "Shall I turn your guards into sheep, Galen?", next = "xmage", when = { ["not"] = { questDone = TODO_QUEST("Galen's Escape") }, class = "MAGE" } },
        { text = "I'd guess you prayed every night in that cage.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Would murlocs really run from a paladin, Galen?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Couldn't you fight off the murlocs, Galen?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Where might the murlocs have taken your strongbox, Galen?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "I'll be back.", next = "END" },
      },
    },
    caught = {
      lines = {
        { id = "ca_default", text = "I was taking a shortcut through the swamp, which was my first mistake. The road to Stonard is long, and I thought I could cut through the sanctuary, but the murlocs had other ideas, and here I am." },
      },
      choices = {
        { text = "You travel the swamp alone?", next = "caught_alone" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    caught_alone = {
      lines = {
        { id = "cal_default", text = "A dozen times I crossed this swamp, and a dozen times nothing happened. Guards cost money, and a trader who pays for guards doesn't stay a trader long. Then came the thirteenth." },
      },
      choices = {
        { text = "Serves you right for being cheap.", next = "caught_lesson", fx = { align = { light = -1 } } },
        { text = "Bad luck could catch anyone.", next = "caught_lesson", fx = { align = { light = 1 } } },
        { text = "What did you trade?", next = "caught_lesson" },
      },
    },
    caught_lesson = {
      lines = {
        { id = "cl_default", text = "Cheap or unlucky, friend, I'm the one the murlocs caught. As for my trade, it's this and that, whatever sells, with anybody who pays honest coin, and next time I'll hire a guard, I swear it, though I said the same last time too." },
      },
      choices = {
        { text = "Even goblins?", next = "op_goblins" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    box = {
      lines = {
        { id = "bo_default", text = "My savings, my papers, a few things I was carrying for clients, nothing that'd interest you, really. The murlocs took it off somewhere in the sanctuary, and I'd be ever so grateful if you found it once I'm free." },
      },
      choices = {
        { text = "Nothing that would interest me?", next = "box_suspicious" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    box_suspicious = {
      lines = {
        { id = "bs_default", text = "Well, it'd interest you a little, I suppose, since it's mine and there's coin in it. But you're a hero, aren't you, and heroes don't go through other people's boxes." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    place = {
      lines = {
        { id = "pl_default", text = "The Fallow Sanctuary, they call it, though there's nothing holy about it now. There are murlocs everywhere, and worse things in the deep water, and the only folk who come out here are fools and traders, which some say are the same thing." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    after = {
      lines = {
        { id = "af_default", text = "Some of it, and I owe you for that, friend. I'll be taking the long road from now on, and paying for a guard like a sensible man." },
      },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I'm a trader, friend, an honest one, mostly. I buy cheap and sell dear, and sometimes I get caught by murlocs." } },
    advice = { { id = "tp_ad", text = "Don't take shortcuts through the swamp, friend. Take it from a man who's been sitting in a cage for days." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay's where I'd sell this strongbox's contents, friend, if I ever get out of this cage. Help me out, and I'll tell you what's in it." } },
    bolvar = { { id = "tp_bolvar", text = "Highlord Fordragon's a fine man, friend, I'm sure, but he's never sent a single patrol to this swamp. A trader's on his own out here." } },
    second_war = { { id = "tp_second_war", text = "I was a boy in Stormwind during the Second War, and I learned then that a trader should always keep one foot out the door. I forgot the lesson, apparently." } },
    sunken_temple = { { id = "tp_sunken_temple", text = "The trolls around the Sunken Temple are bad for business, friend, and worse for your health. I'd keep well clear." } },
    _none = { { id = "tp_none", text = "I don't know anything about that, friend. Can we talk about getting me out of here?" } },
  },
}


P:NPC {
  key = "fallen_hero", id = TODO_NPC("Fallen Hero of the Horde"), name = "Fallen Hero of the Horde",
  bible = "bibles/swampofsorrows.md", role = "questgiver", tier = "quest",
  communities = { "swamp_of_sorrows" }, temper = { "grave", "brooding" }, values = { "honor" },
  prejudice = { class = "WARLOCK", amount = 15, why = "Remembers Gul'dan's warlocks selling orc blood for power; his grunts feared them more than demons." },
  notices = { "race", "class", "lock_soulstone" },

  impression = {
    first = "He blames orders that never came, and he blames himself more.",
    third = "{name} met the Fallen Hero of the Horde, an orc spirit in the Swamp of Sorrows near the Blasted Lands.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and you have kept that fire leashed. I set my grudge down for you, and I am glad to see you again." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You carry Gul'dan's stink still. Speak, if you must, and I will listen with my axe in my hand." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "The warlocks of the old Horde sold my people's blood for power, and I watched them do it. Even dead, I will not pretend you are welcome." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "You carry the stink of Gul'dan's council. Speak, if you must, and I will listen with my axe in my hand." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You have served the Horde and kept that fire leashed. My grudge is older than you are, but I will set it down while we talk." },
    { id = "g_default", text = "You see me, then. Few stop for a dead orc's grief, so stay a moment and listen." },
    { id = "g_back", when = { metBefore = true }, text = "You come back to this road, and to me. Speak, then, for I have nowhere else to be." },
  },

  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "An orc, and young, with the Warchief's freedom on you. My soldiers had that look once, and I led them here." },
    { id = "n_human", cat = "race", when = { race = "Human" },
      text = "A human, on this road? Your mages at Nethergarde watch the Portal as I do, though they cannot see what I have seen." },
    { id = "n_lock_soulstone", cat = "lock_soulstone", when = { aura = { 20707, 20762, 20763, 20764, 20765 } },
      text = "Your soul is bound in a stone against the day you fall, and I can see the tether of it, bright as a chain. I had no such stone when I fell, and you see what came of that." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Not the Light, I think, but the truth. My soldiers died waiting for orders that never came, and until I know why, no blessing will let me rest. Still, it comforts me to see one of the dead who found something besides grief." } },
      choices = {
        { text = "When the truth is found, the Light will carry you to rest.", next = "BACK", reply = "Perhaps it will, and perhaps I will let it. When the truth is found, ask me again.", fx = { align = { light = 1 } } },
        { text = "Peace comes from vengeance, not from the Light.", next = "BACK", reply = "Vengeance, yes, I have felt it calling. But vengeance without truth is only another kind of madness.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "They were the best I ever knew, and the most loyal, which is why they held their ground and waited for orders that never came. I trained them to obey, and their obedience killed them, and I have had a long time to wonder whether I trained them wrong." } },
      choices = {
        { text = "Obedience is a soldier's duty, even when it costs everything.", next = "BACK", reply = "They did it well. But it cost them their lives, and I taught them to pay it.", fx = { align = { order = 1 } } },
        { text = "A good soldier knows when to break from orders.", next = "BACK", reply = "A good soldier, yes, and a good captain should teach that. I did not, and they died for it.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Signs of whoever was sent to us and never arrived: bones, a satchel, tracks in the red earth that end too soon. Someone or something stopped them, and I would know what, before I am allowed to rest." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Signs of whoever was sent to us and never arrived: bones, a satchel, tracks in the red earth that end too soon. Someone or something stopped them, and I would know what, before I am allowed to rest. Your {pet} will smell the old blood out there before you see it, and it will not like what it finds." },
      },
      choices = {
        { text = "I'll find the truth, whatever it costs, and bring it back plainly.", next = "BACK", reply = "Plainly, yes, however it cuts. Find it, and bring it, and I will thank you from beyond the grave.", fx = { align = { honor = 1 } } },
        { text = "Some truths are better left buried, spirit.", next = "BACK", reply = "Better buried? Not for my soldiers. They deserve to know why they died.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "The ancestors cannot give what only the truth can, shaman. When I know who held back those orders, my soldiers will rest and I will follow them, but not one hour before." } },
      choices = {
        { text = "Then I'll find the truth for you and your soldiers.", next = "BACK", reply = "You will have my gratitude, and theirs. Find it, shaman, and we will rest.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Some truths aren't worth haunting a swamp for. Let it go.", next = "BACK", reply = "Let it go? I cannot, and I would not if I could. My soldiers waited for me; I will wait for them.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = {
        { id = "xhcast_default", text = "The Portal itself is cold stone now, but the things that gather around it are not, and one of them unmade my regiment. A spellcaster who goes there should guard their mind as closely as their body." },
      },
      choices = {
        { text = "Then I'll go there and avenge your regiment.", next = "BACK", reply = "Avenge them, then, and I will watch from here. Go carefully; the Portal's shadow is long.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll stay clear. More dead won't avenge the dead.", next = "BACK", reply = "Wise, and it is the choice I wish I had made for my soldiers. Stay clear, and live.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Nothing troubles my rest, for I have none to trouble. But the demons south of here gather like flies on a carcass, and a warlock who walks among them had better know whose leash is whose." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Nothing troubles my rest, for I have none to trouble, though your servant stares at me as if it hopes to change that. The demons south of here gather like flies on a carcass, and that one knows them by smell, so a warlock who walks among them had better know whose leash is whose." },
      },
      choices = {
        { text = "I know whose leash it is. Mine.", next = "BACK", reply = "Yours, then, and I hope you keep it. Many before you thought the same.", fx = { align = { order = 1 } } },
        { text = "Leashes break. I'll take my chances, spirit.", next = "BACK", reply = "Your chances, then, and I will not stop you. But I have seen what happens when leashes break.", fx = { align = { order = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Stolen, lost, dropped in the mud by a dying runner; I do not know, and that is my torment. Find the truth, whatever it is, and I will thank you, even if it is a truth I would rather not hear." } },
      choices = {
        { text = "The truth, then, however it hurts.", next = "BACK", reply = "However it hurts, yes. That is all I ask, and more than I can give myself.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Some truths are better left buried, spirit.", next = "BACK", reply = "Better buried? For you, perhaps, but not for me. I will wait for someone braver.", fx = { align = { honor = -1 } } },
        { text = "Another question, then.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Nothing returns to the earth in the Blasted Lands, and my regiment's bones lie there. I cannot rest until they are honored. Your elders say the earth takes back what it gave, but the land around the Portal takes nothing back, and I fear it never will." } },
      choices = {
        { text = "Then their bones should be carried home, to earth that still lives.", next = "BACK", reply = "Home, yes, to earth that still lives. That would be honor enough for any of them.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "The dead are past honor now. Let their bones lie where they fell.", next = "BACK", reply = "Past honor? Not mine, and not theirs. I will wait for someone who still believes in it.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "You move as a shadow does. Orders do not vanish on their own, and you would know better than most how a letter goes missing on a road." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "You carry the stink of the fel. My grunts feared your kind more than any demon in the lands to the south, because they knew what the fel had made of their fathers." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman. You hear me better than most of the living, then, and you'll know why a spirit cannot rest with its duty undone." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } },
          text = "A priest, on this road. Pray for my soldiers, if your gods will listen, for they will not hear me." },
        { id = "h_hmage", when = { class = "MAGE", race = { "Troll", "Scourge" } },
          text = "You carry the arcane, mage. The air toward the Portal is thick with old magic, and you will feel it long before you see the stones, so walk carefully." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "I remember what Gul'dan's warlocks made of my people, and I see the same fire in you. Say what you want of a dead orc, and do not linger." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You have done right by Thrall's Horde, even with that fire in your hands. I will hear you." },
        { id = "h_default", key = true,
          text = "I led a regiment of the Horde called Thrall's Grasp, and it was destroyed in the lands beyond this swamp. Nineteen of my soldiers could have been spared, had the orders reached us, and I cannot rest until I know why they did not." },
        { id = "h_quest", when = { questActive = TODO_QUEST("The Disgraced One") },
          text = "Go to Stonard and speak to Dispatch Commander Ruag. He will know what became of the orders, or he will know who does." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "You have a warrior's eyes. I led warriors once, in Thrall's Grasp, and I see their faces in yours, so let an old orc look at you a while." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "Your eyes are a hunter's. You see what others pass over, and that is what I need, for the truth of what befell my regiment is buried somewhere out there." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID", faction = "Horde" }, text = "A druid of the tauren. Your people give their dead back to the earth and let them go, and I envy them, for this swamp will not let me go at all." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "You are dead, as I am, and yet the Light burns in you. I did not think such a thing was possible, and I do not know whether to envy you." },
      },
      again = {
        { id = "h_again", text = "What more would you hear from a coward's ghost? Ask, and I will answer if I can." },
        { id = "h_again2", text = "The dead have nothing but time." },
      },
      choices = {
        { text = "Shall I ask the ancestors to give you peace?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Is the magic around the Dark Portal still dangerous?", next = "xhcast", when = { class = { "PRIEST", "MAGE" }, race = { "Orc", "Troll", "Scourge" } } },
        { text = "What happened to Thrall's Grasp?", next = "grasp" },
        { text = "What became of your regiment, spirit?", next = "orders" },
        { text = "What lies in the Blasted Lands?", next = "lands" },
        { text = "Ruag swears he sent those orders.", next = "ruag", when = { questDone = TODO_QUEST("The Missing Orders") } },
        { text = "My demons seem to trouble your rest, spirit.", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "I'd wager someone stole your orders.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Thrall's Grasp must have been fine warriors.", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "What should a hunter look for out there, spirit?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Why won't the swamp let you rest, Fallen Hero?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Could the Light bring you peace, spirit?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I'll leave you to your road.", next = "END" },
      },
    },
    grasp = {
      lines = {
        { id = "gr_default", text = "We marched south against the evil that gathers past the swamp, and something waiting there was stronger than we were. What it did to my soldiers I will tell only to someone who has earned my trust." },
      },
      choices = {
        { text = "Then let me earn it.", next = "grasp_trust" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    grasp_trust = {
      lines = {
        { id = "gt_default", text = "Courage is a start, but trust is earned by deeds. Help me learn the truth about the orders first, and know that whatever you find, the fault for those deaths may still be mine." },
      },
      choices = {
        { text = "A commander answers for his soldiers.", next = "grasp_blame", fx = { align = { honor = 1 } } },
        { text = "Blame won't bring the dead back.", next = "grasp_blame", fx = { align = { honor = -1 } }, reply = "No, it will not, and still I carry it." },
        { text = "Do you blame yourself?", next = "grasp_blame" },
      },
    },
    grasp_blame = {
      lines = {
        { id = "gb_default", text = "Every night that does not end, I blame myself. I gave the order to march, and my soldiers followed me as orcs follow their chief, and that blame is mine whatever Stonard says." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    orders = {
      lines = {
        { id = "or_default", text = "Thrall's Grasp died beyond this swamp for want of orders from Stonard that would have turned us back, or so I believe. They never came, and Stonard has said nothing since, and silence from one's own people is a bitter thing." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    lands = {
      lines = {
        { id = "la_default", text = "There is red earth, and ogres, and the Dark Portal where my people first came into this world. Worse than any of that waits there, and the humans and the Horde squabble over scorched earth while it grows." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    ruag = {
      lines = {
        { id = "ru_default", text = "Then the orders were lost on the road, and it was murlocs, not cowardice, that killed my soldiers. It is a strange comfort, but it is a comfort, and I thank you for it." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I was a commander of the Horde, and now I am a shade on a swamp road. That is all the tale I'll tell for now." } },
    advice = { { id = "tp_ad", text = "When you lead, young one, know where your orders are. I did not, and nineteen soldiers paid for it." } },
    thrall = { { id = "tp_thrall", text = "The Warchief named my regiment for himself, and I gave the orders that broke it. I hope he never learns my name, so he can't curse it." } },
    second_war = { { id = "tp_second_war", text = "I fought in the Second War when I was young, and I came through it whole. This swamp did what the Alliance couldn't." } },
    dark_portal = { { id = "tp_dark_portal", text = "The demons came from the Portal's shadow, from the Tainted Scar, and they took my soldiers one by one until none were left." } },
    burning_legion = { { id = "tp_burning_legion", text = "The Legion's servants still walk the Blasted Lands, and they remember the old Horde's pacts. They used that to break my regiment." } },
    _none = { { id = "tp_none", text = "I know nothing of that. The dead hear little news." } },
  },
}
