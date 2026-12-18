-- Supervisor Raelen, Eastvale Logging Camp. Voice: bibles/raelen.md
-- A lumber order, a deadline, and wolves sitting on the wood.
local P = RPGDialogueAPI:Pack("rpgd.elwynn")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "raelen", id = TODO_NPC("Supervisor Raelen"), name = "Supervisor Raelen",
  prejudice = { origin = "human_westfall_farmhand", amount = 10, why = "Lost two wagons of timber to Defias; reads every Westfall accent as a thief in waiting." },
  bible = "bibles/raelen.md", role = "questgiver", tier = "quest",
  communities = { "eastvale" }, temper = { "sharp" }, values = { "lawful", "ambitious" },
  notices = { "idle", "build", "lock_pact" },
  impression = {
    first = "She will never say thank you, but I think she keeps count.",
    third = "{name} met Supervisor Raelen of the Eastvale Logging Camp, for whom the lumber order comes before everything.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Good to see you. I'll not count the axes when you're around, and that's saying something." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I'm counting the axes twice tonight, and I'm watching you while I do it." },
    { id = "g_prej", when = { prejudiced = true }, text = "Westfall, is it? I can hear it in how you talk, and I'll tell you now that I count the axes every night, and I've counted fewer since the Defias came up the road from your country." },
    { id = "g_prej_over", when = { prejudiced = "overcome" }, text = "Ah, you. I had you down as one of the Westfall lot who'd run off with my axes, and instead you've done more honest work for this camp than my own crew." },
    { id = "g_busy", text = "Make it quick, will you, because that order won't fill itself." },
    { id = "g_bundles", when = { questActive = TODO_QUEST("A Bundle of Trouble") }, text = "Do you have my bundles? Then why are you standing there talking?" },
    { id = "g_after", when = { questDone = TODO_QUEST("A Bundle of Trouble") }, text = "The order went out on time, barely. I don't thank people, so consider this the closest I get." },
  },

  notice = {
    { id = "n_drunk", cat = "idle", when = { drunk = { min = 1 } },
      text = "You're drunk, on my camp, in the middle of the day. Do you know what an axe does to a drunk man's foot?" },
    { id = "n_shoulders", cat = "build", when = { class = "WARRIOR" },
      text = "Look at those shoulders. Ever swing an axe at something that isn't trying to kill you? It pays steady." },
    { id = "n_lock_pact", cat = "lock_pact", when = { aura = { 6307, 7804, 7805, 11766, 11767 } },
      text = "You're running hot as a forge-hand, I can see it on your face, and my lads are giving you a wide berth because they think it's fever. If it's catching, keep it off my mill floor, and if it isn't, pick up a bundle." },
  },

  start = "hello",
  nodes = {
    prej = {
      big = true,
      lines = { { id = "prej_default", text = "Not all of them, only the ones who come up the road with empty hands and hungry looks, which is most of them since the Defias burned out the Brackwell place and the farms along the west road. I lost two wagons of timber in a month, and the tracks went west." } },
      choices = {
        { text = "Westfall folk were starved off their land. Blame the crown, not us.", next = "prej_a", fx = { align = { order = -1 } } },
        { text = "The Defias are thieves, and Westfall should hang them itself.", next = "prej_b", fx = { align = { order = 1 } } },
        { text = "I'm here to work, Supervisor, not to steal.", next = "prej_calm", fx = { affinity = 1 } },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    prej_a = {
      lines = { { id = "prej_a_default", text = "Careful saying that this side of the border. I've heard it before from lads who later walked off with my saws, and I'll be watching, but I'll not say you're wrong." } },
      choices = { { text = "Let's speak of something else.", next = "BACK" } },
    },
    prej_b = {
      lines = { { id = "prej_b_default", text = "Now that's a Westfall voice I'd like to hear more of. Gryan Stoutmantle says the same, they tell me, and he's the only man out there I'd lend a saw to." } },
      choices = { { text = "Let's speak of something else.", next = "BACK" } },
    },
    prej_calm = {
      lines = { { id = "prej_calm_default", text = "Then work, and I'll judge you by that. I've been wrong before about where a man comes from, though I'd rather not say how often." } },
      choices = { { text = "Let's speak of something else.", next = "BACK" } },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I never have enough, and they're never fast enough. Your spirits won't carry timber, so I'll count you as one more pair of hands." } },
      choices = {
        { text = "Count me as one more pair, Raelen. I'll keep the pace.", next = "BACK", reply = "Good, and I'll hold you to it. The axes are by the shed.", fx = { align = { order = 1 } } },
        { text = "Deadlines can wait. Workers need rest.", next = "BACK", reply = "Tell that to Stormwind, friend, because they don't wait. My lads rest when the order's in.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I'd hire a gnoll if it stacked wood on time, and I very nearly have. The order's due every week, the lads are frightened of the woods, and I don't care who fetches the bundles, so long as they come back stacked and dry." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I'd hire a gnoll if it stacked wood on time, and I very nearly have. That creature of yours looks able to carry a bundle, and the lads are frightened of the woods anyway, so if it'll stack and keep the wood dry, I'll pretend I never saw what it is." },
      },
      choices = {
        { text = "You should care who does your work, Raelen.", next = "BACK", reply = "I care that it's done, and done right, and that's all. Everything else is Stormwind's problem.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Then we understand each other. Get the timber cut.", next = "BACK", reply = "Good, we'll get on fine, then. The bundles are by the river.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else, Raelen.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Fewer orders, and Stormwind isn't sending fewer, because the city's still rebuilding everything the orcs burned. Bring me a royal decree and I'll cut half as many, but I'm not holding my breath." } },
      choices = {
        { text = "Then I'll take it to Stormwind properly, through the right hands.", next = "BACK", reply = "If you can manage that, I'll eat my own hat. Go on, then, and tell me how it goes.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Decrees take too long. The forest can't wait on kings.", next = "BACK", reply = "Then the forest will keep waiting, and so will I. Until then the order stands.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Fight the bears, and then cut the wood, if you've an arm left, because the order's due and my lads are scared. I'd pay you for one and thank you for the other." } },
      choices = {
        { text = "I'll clear the bears and help with the wood.", next = "BACK", reply = "Good, and I'll pay you for the first and thank you for the second. The bears are north of the camp.", fx = { align = { honor = 1 } } },
        { text = "I'll fight the bears. Your lads can cut their own wood.", next = "BACK", reply = "Fair enough, and I'll pay you for that much. My lads will cut once the bears are gone.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Enough that my lads count them before they start work, and stop working when they lose count. The wolves came after the bears, following the scraps, so clear the one and the other will scatter." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Enough that my lads count them before they start work, and stop working when they lose count. Your {pet} could earn its keep up north, and I'd pay it in scraps if it weren't against my principles." },
      },
      choices = {
        { text = "I'll thin them so your lads can work safely.", next = "BACK", reply = "Good, my lads will thank you for it, and so will I. The wolves are thickest by the river.", fx = { align = { honor = 1 } } },
        { text = "I'll hunt them, but for the hides, not your order.", next = "BACK", reply = "Hides or orders, so long as they're gone. I'll not argue about your reasons.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "The Defias are, and they're selling it in Westfall for twice what Stormwind pays me, which is the only part of it I admire. If you know anyone who knows anyone, I'd like a word with them." } },
      choices = {
        { text = "I'll help you catch them and hand them to the Guard.", next = "BACK", reply = "The Guard would like that, and I'd like it more. Bring them to Dughan and I'll buy you a drink.", fx = { align = { order = 1 } } },
        { text = "I'll find them, but I'll settle it my own way.", next = "BACK", reply = "I'll not ask what that means, so long as my lumber stops walking. Go on, then.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "I'd rather have anything that keeps the orders on time, but I know a spell can't tell good timber from bad, and my lads can. Still, if you've a spell that keeps wolves off the cut wood, I'd pay for it." } },
      choices = {
        { text = "I'd trust your lads' saws over any spell, Raelen.", next = "BACK", reply = "Good, because my lads would be insulted otherwise. Keep the wolves off and we'll call it even.", fx = { align = { order = 1 } } },
        { text = "Magic's faster and cheaper. You should try it.", next = "BACK", reply = "Faster, aye, but cheaper's a stretch, and my lads need the work. I'll keep my saws.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "I sent word to Deputy Rainer at Westbrook, and he wrote back that I'd got the wrong end of the forest. Meanwhile my lads are getting chewed on and the order's due, and nobody in Stormwind cares about lumber until the beams don't come." } },
      choices = {
        { text = "Stormwind owes you protection. I'll see it given.", next = "BACK", reply = "That would be a first, and I'd be grateful. Tell them the beams won't come otherwise.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Don't wait on Stormwind. Arm your lads and fight.", next = "BACK", reply = "I've half a mind to, but my lads are loggers, not soldiers. Still, I'll think on it.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, Raelen.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "You, paladin! Can you carry wood? No, never mind; I'd rather you scared the bears off, and you'd have the lads' thanks, which is all I've got to give." },
        { id = "h_default", text = "Supervisor Raelen. I make sure the wood gets cut, stacked and shipped on time. Everybody else makes sure it doesn't." },
        { id = "h_before", when = { questBefore = TODO_QUEST("A Bundle of Trouble") },
          text = "The wolves and bears up north ran my lads off the cut wood, and now it's lying there with nobody willing to fetch it, and the order's due." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("A Bundle of Trouble") },
          text = "I need eight bundles of wood from up north, where the animals are, and not kindling or twigs, mind; proper bundles." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("A Bundle of Trouble"), days = 2 } },
          text = "The wagon's loaded with your bundles, and if the buyer complains about bark, that's on him." },
        { id = "h_rainer", key = true, text = "I told the deputy about the animals days ago; Rainer, his name is. Has anyone seen him since? Anyone at all?" },
        { id = "h_frontier", when = { questDone = TODO_QUEST("Protect the Frontier") },
          text = "Fewer wolves this week, so somebody's been busy. If that was you, the lads are grateful, and I'm too busy to be." },
        { id = "h_daylight", when = { timeOfDay = "day", metBefore = true },
          text = "Daylight's still on us, so the axes should be going. Hear that? Neither do I, so excuse me a moment while I go and shout at somebody." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "I've my eye on you, rogue. You'll want to steer clear of the stacks, because I've had enough timber walk off this camp at night." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage at my logging camp. I don't suppose you could turn a tree into planks with a wave of your hand?" },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Warrior, if you're here to fight bears, good; if you're here to cut wood, better, but I'll take either." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Hunter, the bears and wolves up north are your trade, I'd think, and they're my problem." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "A night elf, and if you've come to tell me the trees have feelings, get in line behind the bowyer. I've an order due in Stormwind by the week's end." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "If that thing at your heel can carry timber, I'll pay it a wage, and if it can't, I've no use for it." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Quickly, shaman. I've bundles to count and deadlines to meet. Talk quickly, and keep your spirits away from the timber." },
      },
      again = {
        { id = "h_again", text = "Be quick about it; daylight's money." },
        { id = "h_again2", text = "If you're still here, you'd better make it count." },
      },
      choices = {
        { text = "You think Westfall folk are all thieves, Supervisor.", next = "prej", when = { prejudiced = true } },
        { text = "Where's the deputy?", next = "rainer", when = { heardLine = "raelen.h_rainer" } },
        { text = "That's a lot of lumber.", next = "order" },
        { text = "Something seems to be chasing your workers off.", next = "animals" },
        { text = "Rainer says someone should tell you where Westbrook is.", next = "rainer_heard", when = { heardLine = "rainer.h_raelen" } },
        { text = "Your lads look done in. Let me tend them.", next = "priest", when = { class = "PRIEST" } },
        { text = "Westfall folk would work for you.", next = "farmhand", when = { origin = "human_westfall_farmhand" } },
        { text = "Is someone stealing timber from the camp at night?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Would you rather have magic than honest lumberjacks?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Would you rather I cut wood or fight bears?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "How many bears are we talking about, Raelen?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Stormwind doesn't seem to have sent you any protection, Raelen.", next = "xapala", when = { class = "PALADIN" } },
        { text = "What would it take to make the mill cut fewer trees?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Would you really hire whatever I could send you, Raelen?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "You look short of workers for these deadlines, Raelen.", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "I'll let you work.", next = "END" },
      },
    },

    rainer = {
      lines = {
        { id = "r_default", text = "At Westbrook, apparently, at the other end of the forest. I asked a deputy for help and got directions to a different deputy." },
      },
      choices = {
        { text = "Want me to have a word with him?", next = "rainer_word", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Sounds like you'll have to manage.", next = "BACK", fx = { affinity = -1 } },
      },
    },
    rainer_word = {
      lines = {
        { id = "rw_default", text = "Tell him the bears are east of him, east! And ask whether the army owns a map, because I'd buy them one if they'd use it." },
      },
      choices = {
        { text = "East, and a map. I'll tell him both, word for word.", next = "BACK", reply = "Thank you. If he still marches west after that, I'll go and turn him round myself.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    rainer_heard = {
      lines = {
        { id = "rh_default", text = "Oh, does he? I know where Westbrook is; I wrote to the deputy whose name I had. Next time I'll write to Guard Thomas, who's at least on a bridge in the right half of the forest." },
      },
      choices = {
        { text = "Thomas is closer.", next = "BACK", fx = { affinity = 1 } },
        { text = "You could just write to Marshal Dughan.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },

    order = {
      lines = {
        { id = "o_default", text = "It's all spoken for, and the orders come in faster than my lads can swing. Miss a deadline and the next order goes to someone else." },
      },
      choices = {
        { text = "Couldn't you hire more lads?", next = "order_hire" },
        { text = "I could swing an axe.", next = "order_axe", when = { class = "WARRIOR" } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    order_hire = {
      lines = {
        { id = "oh_default", text = "With whom? The army's taken Elwynn's strong backs abroad, and the ones left want to be adventurers, no offence meant." },
      },
      choices = {
        { text = "None taken.", next = "BACK", fx = { affinity = 1 } },
        { text = "Some taken.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    order_axe = {
      lines = {
        { id = "ox_default", text = "Could you? Pay's steady, and no tree's ever stabbed a lumberjack in the back. Come and see me when you're tired of glory." },
      },
      choices = { { text = "I'll keep it in mind.", next = "BACK", fx = { affinity = 2 } } },
    },

    animals = {
      lines = {
        { id = "a_default", text = "Wolves and bears, and they get bolder every week. Guard Thomas on the bridge says something deeper in the forest has them riled, but I say something has them hungry, and my lads look like supper." },
      },
      choices = {
        { text = "Something in the forest?", next = "animals_cause" },
        { text = "I'll thin them out.", next = "BACK", fx = { affinity = 1, standing = { eastvale = 1 } } },
      },
    },
    animals_cause = {
      lines = {
        { id = "ac_default", text = "Don't ask me; I count logs, not omens. Ask Thomas on the bridge, or the mage in the Tower of Azora, who's nearer the omens than I'll ever be." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { learn = { "eastvale" } } } },
    },

    priest = {
      lines = {
        { id = "p_default", text = "Can you do it without stopping them? No? Then be quick about it at the midday break, and bless the axes while you're there, because they need it more." },
      },
      choices = {
        { text = "Axes and men, both.", next = "BACK", reply = "Good, and quick about it. The axes are by the shed.", fx = { affinity = 2, align = { light = 1 }, standing = { eastvale = 1 } } },
        { text = "The men first, and then your deadline.", next = "BACK", reply = "The men first, aye, and I'll not argue with a priest. Be quick about it, though.", fx = { align = { light = 1 }, affinity = -1 } },
      },
    },
    farmhand = {
      lines = {
        { id = "fh_default", text = "Send them; I don't care where they're from as long as they can lift. A few came through already, and they don't complain about anything, which has me worried about them." },
      },
      choices = {
        { text = "They've seen worse than a deadline.", next = "BACK", fx = { affinity = 1, learn = { "westfall" } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You work hard and you work honest, and that's rare in a logging camp." },
    },
    grievance = {
      { id = "dp_gv", text = "You've given me cause to doubt you, and I doubt everyone already. Don't make it worse." },
    },
    background = { { id = "tp_bg", text = "I run the camp, and that's the whole story. The order ships at sundown, so next question." } },
    advice = { { id = "tp_ad", text = "Know your deadline, and then pretend it's a day sooner." } },
    eastvale = { { id = "tp_eastvale", text = "Best timber in Elwynn and the worst luck to go with it. You can write that on my stone." } },
    kobolds = { { id = "tp_kobolds", text = "Not my problem until they start eating lumber. Give it time." } },
    _none = { { id = "tp_none", text = "Does it ship? If it doesn't, I don't know about it, and I don't need to." } },
    lost_footmen = { { id = "tp_lost_footmen", text = "Two soldiers went up the river from Thomas's bridge and didn't come back, and now my loggers won't cut north of the stream. That's two men lost and a quarter of my quota with them." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "Faire week, half my loggers go off to Goldshire and come back with sore heads and empty pockets. I dock their wages and they go anyway." } },
    stonemasons = { { id = "tp_stonemasons", text = "The Stonemasons' Guild used to buy our timber for their scaffolds, and now half of them are Defias stealing my carts. I preferred them as customers." } },
    varian = { { id = "tp_varian", text = "No king, no orders and no new contracts from the city. I don't care where he went, I care that the lumber orders stopped coming." } },
  },
}
