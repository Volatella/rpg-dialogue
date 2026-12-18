-- Outside Farholde's walls: Turner's Logging Camp, Wheeler's Grange and Eastwind Shore (Captain Bentcoin). Voice: bibles/riverglades.md
local P = RPGDialogueAPI:Pack("rpgd.riverglades")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "hurley", id = TODO_NPC("Hurley"), name = "Hurley",
  bible = "bibles/riverglades.md", role = "worker", tier = "quest",
  communities = { "farholde" }, temper = { "nervous" }, values = { "loyal", "kind" },
  notices = { "kit" },

  impression = {
    first = "He worries for a living, and mostly about Curly.",
    third = "{name} met Hurley, a fretful logger at Turner's camp who looks out for his friend Curly.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you, and I'm glad! Mind the stumps and come sit; I've no word of Curly, but I've missed the company." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Mind the stumps, and please don't make me more nervous than I already am." },
    { id = "g_default", text = "Mind the stumps." },
    { id = "g_curly", text = "You haven't seen Curly, have you? No, of course you haven't." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "You look like Curly after a lunch break. Sit down before something else falls off you." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "If they do, they get their own back; one's flattened Curly twice this month. Turner says trees don't have feelings, but Turner's never had one fall on him." } },
      choices = {
        { text = "Thank the trees before you cut them.", next = "BACK", reply = "Quietly, when Turner isn't looking. It feels daft, but it feels dafter not to.", fx = { align = { light = 1 } } },
        { text = "Trees are timber. Cut them and be done.", next = "BACK", reply = "That's Turner's view, word for word. I'll keep my quiet thanks to myself, then.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_reapers", when = { killed = { name = "Reaper", min = 20 } },
          text = "Benjy Wheeler came by for timber to mend his fence and said you'd been smashing the reapers in his fields. Curly wants to go and watch next time, which is exactly why I'm not telling him when." },
        { id = "h_default", key = true, text = "Name's Hurley. I cut trees for Halligan Turner and keep my partner Curly from getting himself killed, and the trees are the easy part." },
        { id = "h_helping", tags = { "news" }, when = { questActive = TODO_QUEST("Helping Hands") },
          text = "Come on, come on. Curly's in trouble out there and we haven't much time." },
        { id = "h_after", tags = { "news" }, key = true, when = { questRecent = { TODO_QUEST("Helping Hands"), days = 3 } },
          text = "Curly's on his feet, mostly. He says thank you, and he also says he had it handled, which he didn't." },
        { id = "h_warcl", when = { class = "WARRIOR" }, text = "Oh good, a fighter. If you're staying a bit, could you stand near Curly? He wanders, and the woods don't like wanderers." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "You've a holy look about you! Could you say a word for Curly while you're here? He'd laugh at it, but I'd feel better." },
        { id = "h_huntcl", when = { class = "HUNTER" }, text = "You've a hunter's nose, or your beast does. Has your beast smelled anything odd in the woods? Because I keep smelling something odd, and Curly says it's me." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "Oh! You gave me a start. Do you always come up on folk so quiet? Curly does that, and it takes a year off me every time." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Oh no, a priest! Please tell me nobody's hurt; it's not Curly, is it?" },
        { id = "h_magecl", when = { class = "MAGE" }, text = "A mage. You couldn't conjure up a bit of luck, could you? I'm running short." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "You've got a... friend with you. Is it friendly? It isn't, is it? Could it stand over there, maybe?" },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Oh, a shaman! You couldn't ask the trees to fall the right way, could you? Curly's been flattened twice this month." },
      },
      again = { { id = "h_again", text = "Something else? Quick, before Curly wanders off again." } },
      choices = {
        { text = "Who's Curly?", next = "curly" },
        { text = "Someone's been raiding your woodpiles, by the look of it.", next = "raids" },
        { text = "This looks like good logging country.", next = "logging" },
        { text = "How's Curly holding up?", next = "curly_after", when = { questDone = TODO_QUEST("Helping Hands") } },
        { text = "I'm a druid. These trees aren't yours to fell.", next = "xdruid", when = { class = "DRUID" } },
        { text = "What's out in those woods, Hurley?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Would a blessing really help?", next = "xapala", when = { class = "PALADIN" } },
        { text = "What kind of odd smell?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Shall I keep an eye on the woodpiles at night?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Someone at the camp must be hurt.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "You seem short on luck, Hurley.", next = "xmage", when = { class = "MAGE" } },
        { text = "Does my companion frighten you, Hurley?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Do the trees here mind being cut, Hurley?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good luck, Hurley.", next = "END" },
      },
    },
    curly = {
      lines = { { id = "c_default", text = "He's my partner, strong as an ox with the sense of a smaller one. I've found two gray hairs this month, and both have his name on them." } },
      choices = {
        { text = "What keeps you working with him?", next = "curly_why" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    curly_why = {
      lines = { { id = "cw_default", text = "I hold the other end of the saw because he asked, and he's never asked anyone else. He'd do the same for me." } },
      choices = { { text = "That's a good reason.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } } },
    },
    raids = {
      lines = { { id = "r_default", text = "Somebody's been at the woodpiles at night, and spear-length pieces have gone missing. Halligan, the camp boss, thinks it's the Horde. I think so too, but I like to let Halligan be right first." } },
      choices = {
        { text = "I'll keep watch.", next = "BACK", fx = { affinity = 1, standing = { farholde = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    logging = {
      lines = { { id = "l_default", text = "Good timber, bad neighbours. Every beam in Farholde's walls came out of these woods, and probably every arrow in the cultists' quivers too." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    curly_after = {
      lines = { { id = "ca_default", text = "Bandaged, grumpy, and eating for three. Halligan's docking his pay for the axe he lost, and he'll pay it, and I'll help." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 1 } } },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdr_default", text = "Not mine, no, they're Turner's, or the Brotherhood's, or Stormwind's if anyone there remembers us. But the keep needs walls and the walls need timber, and every tree I fell is a soldier I don't have to bury." } },
      choices = {
        { text = "Walls first. The forest will grow back.", next = "BACK", reply = "Turner's the one paying, so walls it is. The forest's patient, I suppose.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Take what you need, and not one tree more.", next = "BACK", reply = "I'd like that, and so would the deer. Tell Turner, though, not me.", fx = { align = { order = -1 } } },
      },
    },
    xwarcl = {
      big = true,
      lines = {
        { id = "xwc_default", text = "Cultists sometimes, Horde raiders after the woodpiles, and whatever eats the deer, which I've never seen and don't want to. Curly says he could take any of them, and that's exactly what worries me." },
      },
      choices = {
        { text = "I'll stand with Curly. Nothing gets past me.", next = "BACK", reply = "Oh, good. Curly's brave, but he'd stand there and let a raider take the axe out of his hands.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Let Curly get bitten, then. He'll learn.", next = "BACK", reply = "Bitten, he'd only laugh it off and go back to felling. He never learns, that's the trouble.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = {
        { id = "xpa_default", text = "It would for me. Curly's strong as an ox, but oxen get stuck in bogs too, and I've nothing to keep him safe but nagging, and a blessing's better than nagging." },
      },
      choices = {
        { text = "The Light watches over good men. I'll bless him.", next = "BACK", reply = "Bless him, then, and I'll owe you for it. He'll not even notice, but I will.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Blessings won't save him. Teach him some caution.", next = "BACK", reply = "I've tried for three years, friend, and he still walks into bogs. A blessing might stick better.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhc_default", text = "Like wet fur and campfire, down by the north woodpiles, the mornings after things go missing. Halligan says that's the Horde, and I expect he's right, but I wish they'd wash." },
      },
      choices = {
        { text = "I'll track them back and warn the Brotherhood.", next = "BACK", reply = "Good. The Brotherhood will want to know, and Turner will want them to know first.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll track them and deal with it myself.", next = "BACK", reply = "Just come back and tell me what it was. I'd like to sleep without wondering.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xro_default", text = "Would you? Halligan pays the lookout in stew, so I can't promise you much, but nobody hears a raider better than someone who walks the way you do." },
      },
      choices = {
        { text = "I'll catch them alive, for the Brotherhood to question.", next = "BACK", reply = "Alive's better, aye. The Brotherhood will have questions, and so will Turner.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "If they come, they won't be leaving.", next = "BACK", reply = "Then I'll sleep easier, and I'll not ask what happened. Stew's on the fire.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = {
        { id = "xap_default", text = "Not today, thank the Light. Curly's always cutting himself, though, and he won't let anyone look at it till it's gone green, so if you've anything for stubborn men, that's what we need." },
      },
      choices = {
        { text = "I'll see to him, whether he likes it or not.", next = "BACK", reply = "He'll not like it, but he'll thank you after. Maybe.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A grown man can tend his own cuts.", next = "BACK", reply = "He can, but he doesn't, and then he bleeds on the timber. Turner hates that.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmg_default", text = "Curly gets all of it. Every tree he fells lands a foot from his head, and every time I think, well, there goes another bit of luck." },
      },
      choices = {
        { text = "Luck runs out. Teach him to fell properly.", next = "BACK", reply = "I've tried, and he nods, and then a tree lands a foot from his head again. You try.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Some men are just lucky. Let him be.", next = "BACK", reply = "Lucky, aye, so far. I just wish he'd spread it around a bit.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlk_default", text = "A little, yes, no offense meant. Curly would want to pet it, and then I'd have to stop him, and I'm tired enough already." },
      },
      choices = {
        { text = "Don't worry. It stays on a short leash.", next = "BACK", reply = "Good. Curly will still want to pet it, but at least I'll know it won't bite.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "It's harmless, unless I say otherwise.", next = "BACK", reply = "Unless you say otherwise is what worries me. Keep it away from Curly, please.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I'm a logger, with an axe in my hands since I was twelve, and a worrier since I met Curly." } },
    advice = { { id = "tp_ad", text = "If you hear singing in the woods and it isn't us, run." } },
    twilights_hammer = { { id = "tp_twilights_hammer", text = "The cult takes people from the glades, and they never come back. I worry about Curly every day he goes into the woods, and every day he comes back, I worry about tomorrow." } },
    thrall = { { id = "tp_thrall", text = "The Horde raids our woodpiles, and Turner says they're just stealing timber, but I don't sleep well knowing they're out there. I'd sleep better if they were somewhere else." } },
    holy_light = { { id = "tp_holy_light", text = "I pray every night that Curly comes home safe. I don't know if the Light's listening, but it doesn't hurt to ask." } },
    _none = { { id = "tp_none", text = "Couldn't tell you. Ask Halligan; he knows things, or says he does." } },
  },
}

P:NPC {
  key = "halligan", id = TODO_NPC("Halligan Turner"), name = "Halligan Turner",
  bible = "bibles/riverglades.md", role = "worker", tier = "quest",
  communities = { "farholde" }, temper = { "gruff" }, values = { "stern", "loyal" },
  notices = { "kit", "class" },

  impression = {
    first = "I'd wager he is softer on his people than he shows.",
    third = "{name} met Halligan Turner, the gruff boss of the logging camp that feeds Farholde its timber.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Well, look who it is, and I'll admit it's good to see you. Pick up a saw if you like; I'll even pay you for it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back at the mill? I've timber stacked to the eaves and no time for idle hands, so either work or move along." },
    { id = "g_default", text = "If you're buying timber, talk. If you're just standing around, there's an axe over there." },
    { id = "g_back", when = { metBefore = true }, text = "Standing about again, eh? Pick up a saw or pick a direction." },
  },

  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "Arms like that, and you swing a sword? That's a waste; you'd fell an oak in an afternoon." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I mind anyone who's not working. If you can keep the cultists off the timber, you can talk to the trees all you like." } },
      choices = {
        { text = "I'll keep the cultists off your timber.", next = "BACK", reply = "Then talk to the trees all you like, and I'll stop minding. The cultists are worse than any spirits.", fx = { align = { order = 1 } } },
        { text = "The spirits don't work for loggers, Turner.", next = "BACK", reply = "No, but they don't pay rent either. Keep out of the way of the axes, at least.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Halligan Turner. This camp feeds Farholde its timber, the Brotherhood keeps the cultists off it, mostly, and I keep the loggers off each other." },
        { id = "h_after", tags = { "news" }, key = true, when = { questRecent = { TODO_QUEST("Helping Hands"), days = 3 } },
          text = "You brought Curly back. He's a good worker when he isn't being an idiot, so... thanks, and that's all you're getting." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Holy plate, is it? If you're here to bless the trees, they're getting cut down anyway, so save your breath." },
        { id = "h_huntcl", when = { class = "HUNTER" }, text = "You've the look of a tracker, good. My meat store keeps getting raided, and my lads couldn't track a cart down a road." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "I know your sort. Keep your hands where I can see them when you're near the payroll." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Robes, out here? Has Sister Rowland sent you to nag me about the lads' cuts again?" },
        { id = "h_magecl", when = { class = "MAGE" }, text = "Those are mage's robes. Don't you start any fires in my camp, or you'll be paying for the timber." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "I don't care what you are, so long as that pet of yours can carry logs. Can it?" },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "Leaves in your hair, druid? Go on, then, tell me I'm cutting down your cousins; Hurley already warned me you lot would." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Don't just stand there, shaman. Everybody here works, so if your spirits can carry a log, put them to it." },
      },
      again = { { id = "h_again", text = "Daylight's money, so be quick." } },
      choices = {
        { text = "Is it safe, logging this far out?", next = "safe" },
        { text = "Working for the Brotherhood can't pay much.", next = "brotherhood" },
        { text = "Hurley says you're hard on Curly.", next = "curly", when = { heardLine = "hurley.h_default" } },
        { text = "I worked land like this, once.", next = "farmhand", when = { origin = "human_westfall_farmhand" } },
        { text = "I could swing an axe for you, if you're short.", next = "xwarrior", when = { class = "WARRIOR" } },
        { text = "Do the lads ever need a healer out here?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Something's been raiding your meat store.", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Worried about your payroll, Turner?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Are your loggers well looked after?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Fire frightens you that much?", next = "xmage", when = { class = "MAGE" } },
        { text = "You'd really put my pet to work, Turner?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "I'd hope you replant what you cut.", next = "xdruid", when = { class = "DRUID" } },
        { text = "Do you mind a shaman in your camp, Turner?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good day.", next = "END" },
      },
    },
    safe = {
      lines = { { id = "s_default", text = "No. We post a lookout, work in pairs, and sing loud so we know where everyone is. The Horde hears us too, but you can't have everything." } },
      choices = {
        { text = "And when they come?", next = "safe_come" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    safe_come = {
      lines = { { id = "sc_default", text = "We drop the axes and run for the keep. Logs don't care who wins." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    brotherhood = {
      lines = { { id = "b_default", text = "They pay in silver when they have it and in promises when they don't, and I've had more promises than silver this year. Commander Brant keeps his promises, eventually." } },
      choices = {
        { text = "Is their protection worth the silver?", next = "bh_ask", fx = { learn = { "brotherhood_horse" } } },
        { text = "I have another question for you.", next = "BACK", fx = { learn = { "brotherhood_horse" } } },
      },
    },
    -- Opinion pass: Halligan asks the player how he should deal with the raids.
    bh_ask = {
      big = true,
      lines = { { id = "bq_default", text = "Some months it is and some it isn't, with the Horde still raiding my woodpiles. You've seen both banks of the river, so you tell me: do I keep paying the Brotherhood, or make my own peace with the orcs and save the silver?" } },
      choices = {
        { text = "Pay the Brotherhood. They're all that stands between you and Rog'mar.", next = "bh_ask_pay", fx = { opinion = { brotherhood_horse = "trust" }, align = { order = 1 }, affinity = 1 } },
        { text = "Make your own peace. A woodpile isn't worth a life.", next = "bh_ask_peace", fx = { opinion = { peace = "for" }, align = { order = -1 } } },
        { text = "Arm your loggers and teach the raiders a lesson.", next = "bh_ask_fight", fx = { opinion = { peace = "against", horde = "hate" }, trait = { brave = 1 } } },
        { text = "That's your business, Turner.", next = "BACK" },
      },
    },
    bh_ask_pay = {
      lines = { { id = "bqp_default", text = "Sensible, though my purse argues otherwise every month. Fine; Brant gets his silver, and I get to complain about it, which is half the pleasure." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    bh_ask_peace = {
      lines = { { id = "bqn_default", text = "Peace with orcs? Brant would have me hanged off my own sawhorse. But I'll own I've thought it, on the nights I'm counting what's missing." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    bh_ask_fight = {
      lines = { { id = "bqf_default", text = "My loggers can swing an axe, I'll give them that, but they swing it at trees. I'll not send Curly against a war party, and neither would you if you'd met him." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    curly = {
      lines = { { id = "c_default", text = "Hard? I'm keeping him alive, and if that's hard, so be it." } },
      choices = { { text = "That's fair.", next = "BACK", fx = { affinity = 1 } } },
    },
    farmhand = {
      lines = { { id = "f_default", text = "Long day out here, isn't it? Grab a saw if you get bored; I pay in stew." } },
      choices = { { text = "Maybe I will.", next = "BACK", fx = { affinity = 2 } } },
    },
    xwarrior = {
      lines = { { id = "xwa_default", text = "Short? I'm always short, and a fighter who knows which way a trunk will fall is worth two who don't. Stay an afternoon, and if the raiders come, you'll already be holding the right tool for them as well." } },
      choices = {
        { text = "An afternoon, then.", next = "BACK", fx = { affinity = 2 } },
        { text = "Is it safe out here?", next = "safe" },
      },
    },
    xapala = {
      big = true,
      lines = {
        { id = "xpa_default", text = "Every week. Axes slip, trees roll, and Curly exists, so I send them up to the keep, and Sister Rowland sends them back with a lecture for me. Stay a day if you like; you'd save me the lecture." },
      },
      choices = {
        { text = "I'll stay. Your lads deserve better care.", next = "BACK", reply = "Good. They'll grumble, and they'll be glad of you. Rowland will too.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Better tools mean fewer accidents. That's your job, not mine.", next = "BACK", reply = "Better tools cost money I haven't got, and Curly would find a way to cut himself on a spoon. Suit yourself.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhc_default", text = "Something with four legs and no manners, I'd guess. The Horde takes the wood, but it doesn't take the bacon, and the bacon's going too, so find out what, and I'll owe you." },
      },
      choices = {
        { text = "I'll track it and drive it off.", next = "BACK", reply = "Good. Drive it off and the lads will stop jumping at shadows.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'll track it down and skin it.", next = "BACK", reply = "Skin it, and bring me the hide. We'll call it the camp's trophy.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xro_default", text = "Worried? I've got eleven men and one silver box, and I count both twice a day. You do the sums on which one keeps me up at night." },
      },
      choices = {
        { text = "Your silver's safe from me, Turner.", next = "BACK", reply = "Glad to hear it. I'll still count the box twice tonight, mind.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A box like that wants a better lock.", next = "BACK", reply = "Wants one and won't get one, like me; Farholde's locks are dear. I'll make do with counting.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = {
        { id = "xap_default", text = "Looked after? They're fed, they're paid, mostly, and they're alive, which out here is the best I can do. If you want to do better, there's a bucket and bandages by the saw pit." },
      },
      choices = {
        { text = "Then I'll do better. Show me the bucket.", next = "BACK", reply = "Try, by all means. The bucket's by the stumps, and the lads will be grateful.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Fed and paid is enough. Grown men mend.", next = "BACK", reply = "That's my view too, mostly. They're tougher than they look.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmg_default", text = "Dry timber and sawdust, the whole camp, and one careless spark puts me out of business by suppertime. The cultists tried it once, and the lads put it out with their lunch." },
      },
      choices = {
        { text = "Fair. I'll keep my spells cold here.", next = "BACK", reply = "Cold spells I can live with, and so can the sawdust.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A careful mage doesn't start fires by accident.", next = "BACK", reply = "Careful, yes, and the last careful mage burnt my tent. Keep it cold, please.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlk_default", text = "Ha! If it can, I'll pay it in stew, same as everyone. If it can't, keep it out of the sawdust, because I don't want to know what it does when it's bored." },
      },
      choices = {
        { text = "It'll haul logs. Better than what it usually does.", next = "BACK", reply = "It'll haul logs? Then it's the hardest worker here, and I'll pay it in stew like the rest.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "My servant isn't for hire, Turner.", next = "BACK", reply = "Not for hire, then, and not near my sawdust either. We'll get along fine.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = {
        { id = "xdr_default", text = "When I can, and I can't often. Farholde needs walls more than the glades need saplings, and I'll plant when the war's done, if anyone ever tells me when that is." },
      },
      choices = {
        { text = "Plant now. The glades won't wait for peace.", next = "BACK", reply = "Aye, I know it. I'll plant a few saplings this spring, whatever the keep says.", fx = { align = { light = 1 } } },
        { text = "Walls first. Saplings can wait.", next = "BACK", reply = "Right, and Farholde agrees. The glades can wait a season.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "Loggers gossip worse than fishwives, and I hear all of it whether I want to or not. Ask what you want." },
    },
    background = { { id = "tp_bg", text = "This is Turner's camp. My name's on it, so the blame is too." } },
    advice = { { id = "tp_ad", text = "Never stand downhill of a falling tree, or of a falling logger." } },
    brotherhood_horse = { { id = "tp_brotherhood", text = "Best customers I've got, and the only customers I've got." } },
    thrall = { { id = "tp_thrall", text = "The Horde's new warchief can call himself honorable all he likes, but his warriors steal my timber twice a week. Honor doesn't pay for lost wood." } },
    bolvar = { { id = "tp_bolvar", text = "The Regent wants the Riverglades held, and he wants it held cheaply, which means me and my loggers holding it with axes. I'd like to see him swing one." } },
    second_war = { { id = "tp_second_war", text = "The old war came through these woods, and my father cut timber for Farholde's walls. I'm still cutting it, and the walls still need it." } },
    _none = { { id = "tp_none", text = "That's not my business; trees are my business." } },
  },
}

P:NPC {
  key = "benjy", id = TODO_NPC("Benjy Wheeler"), name = "Benjy Wheeler",
  bible = "bibles/riverglades.md", role = "farmer", tier = "quest",
  communities = { "farholde" }, temper = { "stubborn" }, values = { "practical" },
  notices = { "kit" },

  impression = {
    first = "He has the look of a man who stopped expecting good news.",
    third = "{name} met Benjy Wheeler at Wheeler's Grange, where harvest reapers have overrun the fields.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you're back! Come on in, and mind the fence, but don't mind me, I'm just glad of the company." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Careful by the fence, and careful with my patience while you're at it." },
    { id = "g_default", text = "Careful by the fence. Those reapers don't stay in the field." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "They walk the rows all night and never stop. If the earth can feel them, I hope it hates them as much as I do." } },
      choices = {
        { text = "Stay and fight for the grange, Benjy.", next = "BACK", reply = "I'm trying, I am, but there's only me and the porch. If you're staying too, I'll stay longer.", fx = { align = { order = 1 } } },
        { text = "Leave the grange. Fields can be planted again.", next = "BACK", reply = "Maybe they can, but my father planted these. I'll not leave them to the reapers yet.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Benjy Wheeler, and this is Wheeler's Grange. It was a farm, before the harvest reapers got into the fields, and now it's a farmhouse with a view of trouble." },
        { id = "h_night", when = { timeOfDay = "night" }, text = "Hear that clicking? That's them, all night, up and down the rows." },
        { id = "h_warcl", when = { class = "WARRIOR" }, text = "A fighter. Good; the reapers don't care about hoes, but they might care about that." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "There's a knight of the Light out at the Grange. I'll not say no to the Light, though I'd take a sharpened scythe just as gladly." },
        { id = "h_huntcl", when = { class = "HUNTER" }, text = "You've a bow, I see. The deer won't come near the fields anymore, so I hope you're not hungry for venison." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "You crept up on me like a reaper, except they click and you don't, and I'm not sure that's better." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "You'll be a priest, then. Folk out here used to walk to Farholde's chapel on rest days, before the reapers, and now nobody walks anywhere." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "They say mages can make fire from nothing. If you can melt one of those reapers, I'll feed you till you burst." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "Whatever that is beside you, keep it off the rows. I've enough things walking in them already." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "You've the look of the wild about you. The soil's still good, you know; it's only the things walking on it that have gone wrong." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Reaper", min = 20 } }, text = "The clicking's quieter at night, and I've counted fewer reapers in the near rows this week. Somebody's been breaking them, and I've a fair idea who." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "You're one who listens to the earth, aren't you? Can you hear the reapers in the rows? The ground has to feel that clicking too." },
      },
      again = { { id = "h_again", text = "That fence won't mend itself, but it can wait a breath." } },
      choices = {
        { text = "Where did the reapers come from?", next = "reapers" },
        { text = "Why stay?", next = "stay" },
        { text = "Farholde's close. Can't they help?", next = "farholde" },
        { text = "Harvest golems ran my family off our farm too.", next = "westfall", when = { origin = "human_westfall_farmhand" } },
        { text = "Those reapers are machines. I could take one apart.", next = "xgnome", when = { race = "Gnome" } },
        { text = "There seem to be a great many reapers out there.", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Could the Light drive the reapers off?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Where did the deer go?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Do the reapers ever leave the fields?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Folk don't walk to the chapel any more?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "What are the reapers made of?", next = "xmage", when = { class = "MAGE" } },
        { text = "Afraid of my companion, Benjy? You should be.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "The soil looks good under all this.", next = "xdruid", when = { class = "DRUID" } },
        { text = "What do the reapers do to your fields, Benjy?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Take care, Benjy.", next = "END" },
      },
    },
    reapers = {
      lines = { { id = "r_default", text = "Nobody tells a farmer that. They walk the rows like they're working them, but they're not; they're cutting anything that moves." } },
      choices = {
        { text = "What do they do at night?", next = "reapers_night" },
        { text = "I'll clear some of them out.", next = "BACK", fx = { affinity = 2, standing = { farholde = 1 } } },
      },
    },
    reapers_night = {
      lines = { { id = "rn_default", text = "They keep walking the rows, and you can hear them from the porch, click, click, click, till sunup. I've stopped noticing, and that's what worries me." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    stay = {
      lines = { { id = "s_default", text = "Somebody's got to keep the house standing, and nobody else is going to." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { trait = { brave = 1 } } } },
    },
    farholde = {
      lines = { { id = "f_default", text = "They help when they can, but they've a war on and I've a fence, and I know which one the Commander's watching." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    westfall = {
      lines = { { id = "w_default", text = "Westfall? I heard it's bad over there, so you know they don't stop for anything. Stay off the rows after dark." } },
      choices = { { text = "I will.", next = "BACK", fx = { affinity = 2 } } },
    },
    xgnome = {
      lines = { { id = "xgn_default", text = "Take one apart? I'd be glad to see it in pieces, so long as nobody puts it back together after. They click all night in the rows, and I can't tell anymore whether I'm hearing them or dreaming them." } },
      choices = {
        { text = "I'll bring you a gear for luck.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "Where did they come from?", next = "reapers" },
      },
    },
    xwarcl = {
      big = true,
      lines = {
        { id = "xwc_default", text = "Too many to count from the porch, and I've tried. Every one you break, another seems to turn up the next week, though I couldn't tell you from where." },
      },
      choices = {
        { text = "I'll clear the near rows first, one at a time.", next = "BACK", reply = "One row at a time is more than I've managed in months. Bless you for it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll wade in and smash every one I see.", next = "BACK", reply = "Then I'll watch from the porch and cheer you on. Mind the blades; they don't stop.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = {
        { id = "xpa_default", text = "Couldn't say. They're machines, and I don't know that the Light pays much mind to machines, but it might give a man the courage to walk out past the fence, and that'd be something." },
      },
      choices = {
        { text = "Courage is the Light's gift. I'll walk out with you.", next = "BACK", reply = "Would you? Then maybe I'll find the nerve after all. Thank you.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Courage won't stop a blade. Stay behind the fence.", next = "BACK", reply = "You're right, and I'll stay behind it. I'm not brave, only stubborn.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhc_default", text = "Up the hills, past the woods, where it's quiet. The reapers cut anything that moves in the rows, and the deer learned that faster than we did." },
      },
      choices = {
        { text = "Then leave them be. They've earned some peace.", next = "BACK", reply = "I'd like that. Something on this farm should get to rest.", fx = { align = { light = 1 } } },
        { text = "I'll bring one back for your table anyway.", next = "BACK", reply = "That's kind of you, though I'd rather the deer kept their peace. Still, I'll not say no to supper.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xro_default", text = "Sometimes, and that's the worst of it. One came right up to the porch last month and stood there clicking till dawn, and I sat inside with the poker across my knees the whole night." },
      },
      choices = {
        { text = "Send for me next time. You shouldn't face that alone.", next = "BACK", reply = "I will, I promise. I sat there shaking for an hour, and I'd rather not do it again.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "You should have fought it. Sitting doesn't help.", next = "BACK", reply = "With what, a rake? I'd be in pieces in the rows before I'd swung it twice. But maybe you're right.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = {
        { id = "xap_default", text = "Between the reapers and the road, nobody risks the walk now. It's been a long time without a rest-day sermon, and I miss it more than I'd have guessed." },
      },
      choices = {
        { text = "Then I'll say a few words for you, right here.", next = "BACK", reply = "Would you? It's been so long since anyone did. Thank you.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Sermons won't clear the road. Swords will.", next = "BACK", reply = "They won't, and I know it. But a word or two might help me sleep.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmg_default", text = "Iron and old wood, and something that keeps them moving that I don't understand. Melt the iron and the rest would burn well enough, I'd guess." },
      },
      choices = {
        { text = "Careful. Fire in a field spreads fast.", next = "BACK", reply = "Careful, aye, the weeds are dry. Burn them on the road, if you can.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Then I'll burn them, row by row.", next = "BACK", reply = "Then I'll stand back and watch, and pray the barn doesn't go with them.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlk_default", text = "Afraid? No. I'm afraid of the reapers, and of the winter, and of the Commander forgetting us out here, so your friend's somewhere down the list." },
      },
      choices = {
        { text = "Good. It's no threat to honest folk.", next = "BACK", reply = "Good. I've enough to be afraid of without your friend.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "It ought to be higher on the list.", next = "BACK", reply = "Maybe it should, but there's only so much room on the list. I'll put it fifth.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = {
        { id = "xdr_default", text = "Good and dark, the best around Farholde. It's only the reapers that keep us off it, and the weeds have taken whatever rows the reapers haven't." },
      },
      choices = {
        { text = "Then it can be saved. I'll help clear it.", next = "BACK", reply = "First who's said so in a year. Thank you, truly.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Let the weeds have it. It's past saving.", next = "BACK", reply = "Maybe it is, but I'll not give it up yet. My father planted these rows.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A farmer: was, is, and will be. There's nothing more to say about it that the dirt doesn't." } },
    advice = { { id = "tp_ad", text = "Stay off the rows after dark. The reapers don't sleep, and they don't ask who you are." } },
    holy_light = { { id = "tp_holy_light", text = "I used to pray for a good harvest, and now I pray the reapers stop clicking. Neither prayer seems to get answered." } },
    bolvar = { { id = "tp_bolvar", text = "Stormwind doesn't care about the fields out here, and it never has. We grow what we can, and we keep our heads down." } },
    gnomeregan = { { id = "tp_gnomeregan", text = "Somebody said a gnome could fix the reapers, but no gnome's come this far east. I'd pay well for one, if I had anything to pay with." } },
    _none = { { id = "tp_none", text = "I'm a farmer, so ask me about weather, or about reapers even, but not that." } },
  },
}

---------------------------------------------------------------------------
-- Captain Bentcoin (Eastwind Shore)
---------------------------------------------------------------------------
P:NPC {
  key = "rg_bentcoin", id = TODO_NPC("Captain Bentcoin"), name = "Captain Bentcoin", title = "Captain",
  bible = "bibles/riverglades.md", role = "questgiver", tier = "quest",
  communities = {}, temper = { "sly", "jovial" }, values = { "greedy", "practical" },
  notices = { "class", "purse" },

  impression = {
    first = "He counted my purse with his eyes before he said hello.",
    third = "{name} met Captain Bentcoin, a smuggler who keeps his boat and his business on Eastwind Shore, well away from anyone's flag.",
  },

  barks = {
    { id = "b_shore", text = "Tide's turning, lads, so load it quick and load it quiet!" },
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's my favourite pair of hands, back on my bit of beach! Come, friend, I've a job that needs a clean worker." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ahoy again, friend. Don't stand about on the sand where folk can see you, and tell me what you want." },
    { id = "g_default", text = "Well now, a visitor on my bit of beach, and one who didn't come by boat. Speak up, friend, and tell me what you're buying." },
    { id = "g_back", when = { metBefore = true }, text = "Returned to port, have you? Either you liked the company or you've found something worth selling, and I'm hoping it's the second." },
    { id = "g_active", when = { questActive = TODO_QUEST("Smuggler's Special") }, text = "You've not finished my little errand yet, so don't stand about on the sand where folk can see you. Off you go, and quietly." },
    { id = "g_done", when = { questDone = TODO_QUEST("Smuggler's Special") }, text = "There's my favourite pair of hands! You did that job clean, friend, and clean is a rare thing on this coast." },
  },

  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You walk soft and you keep your back to the water, which tells me you've done a bit of my sort of work. I'll not ask where, if you'll not ask me." },
    { id = "n_rich", cat = "purse", when = { money = { min = 500000 } },
      text = "That's a heavy purse to carry down a lonely shore, friend. I'd keep a hand on it, because not everyone round here is as honest as old Bentcoin." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      narr = "He sits on an upturned crate with a ledger on his knee, and he shuts it before you can read a line.",
      lines = {
        { id = "h_default", key = true, text = "Captain Bentcoin, master of the finest boat on Eastwind Shore, which isn't saying much, since it's the only one. I carry goods that other folk would rather not carry, and I carry them where other folk would rather not go." },
        { id = "h_horde", when = { faction = "Horde" }, text = "Horde, is it? Put the axe away, friend, because I don't fly a flag and I don't take sides. Rog'mar's coin spends the same as Farholde's, and I've had a fair bit of both." },
        { id = "h_human", when = { race = "Human", faction = "Alliance" }, text = "A Stormwind face out here, and not in Brotherhood colours either. I was a Stormwind lad myself once, before I learned there's better money on the water than under a king." },
      },
      again = {
        { id = "h_again", text = "Make it quick, because the tide won't wait and neither will I." },
        { id = "h_again2", text = "I'll charge for the good answers, mind." },
      },
      choices = {
        { text = "What sort of goods do you carry?", next = "cargo" },
        { text = "You're a long way from any proper harbour.", next = "shore" },
        { text = "Who else works this coast?", next = "coast" },
        { text = "Does the Brotherhood know what you're doing out here?", next = "brotherhood" },
        { text = "You've got a job for me, I hear.", next = "job", when = { any = { { questBefore = TODO_QUEST("Smuggler's Special") }, { questActive = TODO_QUEST("Smuggler's Special") } } } },
        { text = "I know a smuggler's crate when I see one, Captain.", next = "rogue", when = { class = "ROGUE" } },
        { text = "Rog'mar trades with you, then?", next = "horde", when = { faction = "Horde" } },
        { text = "I'll leave you to your tide.", next = "END" },
      },
    },
    cargo = {
      lines = {
        { id = "c_default", text = "Whatever pays, friend, and whatever nobody wants to see go past a customs house. Powder, cloth, wine, the odd crate I don't open, all of it moving up and down this shore while the soldiers are busy with their war." },
      },
      choices = {
        { text = "Crates you don't open? That sounds like trouble.", next = "cargo_crates" },
        { text = "Every war needs somebody moving the goods.", next = "BACK", reply = "Now there's a sensible head on your shoulders! Somebody's got to feed a war, and it may as well be someone who smiles while he does it.", fx = { align = { order = -1 } } },
        { text = "Smuggling while the Brotherhood bleeds is a coward's trade.", next = "BACK", reply = "Coward's trade, is it? I'll have you know I've been shot at by better folk than you, and I'm still here, which is more than most heroes can say.", fx = { align = { order = 1 } } },
        { text = "Let me ask you another question.", next = "BACK" },
      },
    },
    cargo_crates = {
      lines = {
        { id = "cc_default", text = "Trouble pays the best of anything, friend, and a man who opens every crate soon has no customers. I've a rule: I don't ask what's inside, and I don't ask who's buying, and I sleep like a baby." },
      },
      choices = {
        { text = "Not even when it's bound for the cultists?", next = "cargo_hammer" },
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    cargo_hammer = {
      big = true,
      narr = "His smile slips for a moment, and he glances north toward Sunnyglade.",
      lines = {
        { id = "ch_default", text = "Now that's where old Bentcoin draws a line, and you can believe it or not as you please. The Twilight's Hammer don't pay in coin, they pay in promises, and I've seen what's left of the folk who took them." },
      },
      choices = {
        { text = "Then even a smuggler has a conscience.", next = "BACK", reply = "Call it a conscience if it makes you feel better, friend. I call it good business, because dead men don't settle their accounts.", fx = { affinity = 1 } },
        { text = "I'll keep my own lines, thanks. Something else.", next = "BACK" },
      },
    },
    shore = {
      lines = {
        { id = "s_default", text = "That's the beauty of it, friend, because a proper harbour has a harbourmaster, and a harbourmaster has a ledger, and a ledger has my name in it. Eastwind Shore has sand and murlocs and nobody asking questions." },
      },
      choices = {
        { text = "The murlocs don't bother you?", next = "shore_murlocs" },
        { text = "The goblins at Powderfuse Port have a harbour.", next = "shore_port" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    shore_murlocs = {
      lines = {
        { id = "sm_default", text = "They bother me every night, friend, but they can't count and they can't talk to the Brotherhood, so they're the best neighbours a man in my line could ask for. I lose a barrel of fish to them now and then and call it rent." },
      },
      choices = { { text = "Cheap rent. Something else.", next = "BACK" } },
    },
    shore_port = {
      lines = {
        { id = "sp_default", text = "A harbour and a fee for everything: a docking fee, a mooring fee, a fee for standing on the pier and a fee for looking at it. I buy from the goblins when I must, but I'll not tie up under their noses and pay them for the privilege." },
      },
      choices = {
        { text = "They'd say you're cutting into their trade.", next = "BACK", reply = "And they'd be right, which is why I do it from down here. A goblin respects a man who undercuts him, mostly, after he's done shouting." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    coast = {
      lines = {
        { id = "co_default", text = "Pirates, mostly, the Eastsea lot, who've holed up in the ruins of Windstead like rats in an old barn. They take what they want from anyone on the water, and they'd take my boat too if I gave them half a chance." },
      },
      choices = {
        { text = "You're not one of them?", next = "coast_pirates" },
        { text = "What's at Windstead?", next = "coast_windstead" },
        { text = "Let's speak of something else, Captain.", next = "BACK" },
      },
    },
    coast_pirates = {
      lines = {
        { id = "cp_default", text = "I'm a smuggler, friend, and there's a difference, though I'll grant you it's a thin one on a dark night. A pirate takes your cargo, and a smuggler carries it for you and takes only his fee." },
      },
      choices = {
        { text = "Pirates or smugglers, the law should hang the lot.", next = "BACK", reply = "Then I'm glad the law's busy dying at Farholde. No offence meant, friend, but I like my neck the length it is.", fx = { align = { order = 1 } } },
        { text = "A fair fee for honest carrying. I respect that.", next = "BACK", reply = "Honest carrying! I'll have that painted on the boat, friend, right under the name I'm not telling you.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    coast_windstead = {
      lines = {
        { id = "cw_default", text = "Old stones by a hidden lake, built by folk who ran from the orcs a long time ago. It was a good place to hide once, and the pirates have worked that out for themselves." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    brotherhood = {
      lines = {
        { id = "br_default", text = "The Brotherhood knows a great many things it chooses not to see, friend, because Farholde needs powder and bandages and Stormwind sends neither. A starving keep doesn't ask too hard where its supplies came from." },
      },
      choices = {
        { text = "So you're keeping Farholde alive?", next = "brotherhood_supply" },
        { text = "I'll be telling the Knight Commander about you.", next = "brotherhood_tell" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    brotherhood_supply = {
      lines = {
        { id = "bs_default", text = "I'd not go that far, and I'd not want Demar Brant to hear you say it, either, because he'd rather starve than thank a smuggler. But some of what's in that keep came off my boat, and so did some of what's in Rog'mar." },
      },
      choices = {
        { text = "Selling to both sides keeps the war going.", next = "BACK", reply = "The war was going long before I got here, friend, and it'll keep going long after. I just see it doesn't go hungry.", fx = { align = { honor = 1 } } },
        { text = "Both sides need feeding. That's only business.", next = "BACK", reply = "Now there's a merchant's head! You'd do well on the water, friend, if you can stand the smell of fish.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    brotherhood_tell = {
      lines = {
        { id = "bt_default", text = "Tell him, then, and he'll nod and say he knows, and then he'll go back to his maps. That man has a hundred troubles bigger than one old captain on a beach." },
      },
      choices = { { text = "Fair point. Something else.", next = "BACK" } },
    },
    job = {
      lines = {
        { id = "j_default", text = "My special, I call it, because it needs a special sort of person: quick, quiet and not too curious. The details are between you and me, friend, so lean in and keep your voice down." },
        { id = "j_active", when = { questActive = TODO_QUEST("Smuggler's Special") }, text = "You've already got the job, friend, so stop talking to me about it out here in the open. Finish it quietly and come back to me." },
      },
      choices = {
        { text = "You won't do it yourself?", next = "job_why" },
        { text = "Quick and quiet suits me. Tell me the rest.", next = "BUSINESS", when = { questBefore = TODO_QUEST("Smuggler's Special") } },
        { text = "Let me think on it.", next = "BACK" },
      },
    },
    job_why = {
      lines = {
        { id = "jw_default", text = "Your face is the one nobody on this coast knows yet, friend, and mine they all do. That's worth more to me than you'd think, and it won't last long, so let's make use of it." },
      },
      choices = {
        { text = "All right, I'll take your special.", next = "BUSINESS", when = { questBefore = TODO_QUEST("Smuggler's Special") } },
        { text = "Not yet. Something else.", next = "BACK" },
      },
    },
    rogue = {
      lines = {
        { id = "ro_default", text = "Ha! Course you do, and I'll wager you've opened a few you shouldn't have. Keep your fingers off mine, friend, and we'll get along fine, because I've a soft spot for folk in the trade." },
      },
      choices = {
        { text = "Thieves keep faith with thieves. Your crates are safe.", next = "BACK", reply = "I like to hear it, though I'll count them after you've gone all the same.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Safe until someone pays me more than you.", next = "BACK", reply = "Now that's honest, and I can't fault you for it. I'd only ask that you tell me the price first, so I can match it.", fx = { align = { honor = -1 }, trait = { witty = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    horde = {
      lines = {
        { id = "hz_default", text = "Rog'mar trades with anyone who doesn't try to rob them, and I'm careful never to try. Your folk drive a hard bargain and pay on time, which is more than I can say for the Stormwind crown." },
      },
      choices = { { text = "Good to know. Something else.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Born in Stormwind, raised on the docks, and gone to sea the moment I could lift an oar. The rest I keep in the ledger, friend, and the ledger stays shut." } },
    advice = { { id = "tp_ad", text = "Never stand on a beach after dark with a lantern, unless you want to meet the pirates or the murlocs, and I'd not wish either on you." } },
    _none = { { id = "tp_none", text = "Never heard of it, friend, and if I had, I'd want paying before I said so." } },
  },
}
