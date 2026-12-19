-- Watcher Backus, on the road west of Darkshire. Voice: bibles/watcher_backus.md
-- Elling Trias's quiet contact in the Night Watch; helps with the Missing Diplomat, and wants no credit for it.
local P = RPGDialogueAPI:Pack("rpgd.duskwood")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "watcher_backus", id = TODO_NPC("Watcher Backus"), name = "Watcher Backus",
  title = "The Night Watch",
  bible = "bibles/watcher_backus.md", role = "soldier", tier = "quest",
  communities = { "darkshire" }, temper = { "wary" }, values = { "careful", "loyal" },
  notices = { "stealth", "soldier" },

  impression = {
    first = "He helped me, then asked me to forget that he had.",
    third = "{name} met Watcher Backus of the Night Watch, a careful man on the western road who quietly helped track the Defias.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Evening, friend. Good to see someone on this road I don't have to watch." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I'm watching you as close as I watch the woods, and that's close." },
    { id = "g_road", text = "Evening. Keep moving if you've nowhere to be; this road's no place to stand about." },
    { id = "g_back", when = { metBefore = true }, text = "Shh, it's you. Keep your voice down, would you?" },
    { id = "g_docket", when = { questActive = TODO_QUEST("The Missing Diplomat") }, text = "Be careful out there. I know Trias sent you, but that doesn't mean the woods care." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}. I'd started to think the Defias had found you, so I'm glad they hadn't." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've come a long way since you were poking about Addle's Stead for me. I hardly need to warn you about the woods now." },
    { id = "g_word_helped", when = { word = "helped" }, text = "People in Darkshire say you've been a help. That's good; just don't let them say you had help from me." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "They tell me you were caught out in a lie. In my line of work that gets people killed, so learn from it." },
  },

  notice = {
    { id = "n_rogue", cat = "stealth", when = { class = "ROGUE" },
      text = "You walk like someone who doesn't want to be heard. Good. Out here, that keeps you breathing." },
    { id = "n_soldier", cat = "soldier", when = { class = "WARRIOR" },
      text = "Stand with us, warrior. If anything comes out of the trees, I'll be glad to have you here." },
  },

  start = "hello",
  nodes = {
    x6_brownell = {
      lines = {
        { id = "x6_brownell_l0", text = "Does she? She's a good girl, and she wants my post, and the Commander's right not to give it her yet. I'd rather she wanted it for ten more years and stayed in town with the lamps than got it next month and learned what this road does to people." },
      },
      choices = {
        { text = "She admires you, Backus. You know that.", next = "x6_brownell2" },
        { text = "Perhaps she's readier than you think.", next = "x6_brownell2" },
      },
    },
    x6_brownell2 = {
      lines = {
        { id = "x6_brownell2_l0", text = "Aye, and it worries me more than the worgen do. Tell her, if you see her, that the bravest thing on this road is coming home at dawn, and that I'd like her to be good at that before she's good at anything else." },
      },
      choices = {
        { text = "I'll tell her.", next = "BACK", fx = { affinity = 1 } },
        { text = "Tell her yourself. She'd listen.", next = "BACK", reply = "Maybe I will, next time I'm in town. If I'm in town." },
      },
    },
    x6_neighbours = {
      lines = {
        { id = "x6_neighbours_l0", text = "A hermit called Abercrombie in a shack off the road, for one, who keeps to himself and buys more lamp oil and twine than any hermit has a use for. Then the Yorgens' old farm, and a few cottages with the shutters nailed down, and after that only crows." },
      },
      choices = {
        { text = "What does a hermit want with all that twine?", next = "x6_neighbours2" },
        { text = "A hermit with a shopping list. Odd.", next = "x6_neighbours2" },
      },
    },
    x6_neighbours2 = {
      lines = {
        { id = "x6_neighbours2_l0", text = "I've asked him, and he told me he mends nets, and there's no water within a mile of his door. I've no proof of anything and no time to look, but I walk a little faster past his window, and I'd do the same, if I were you." },
      },
      choices = {
        { text = "I'll keep an eye on that shack.", next = "BACK" },
        { text = "Let me ask about something else, Backus.", next = "BACK" },
      },
    },
    dd_backus_s = {
      lines = {
        { id = "dd_backus_s_a", text = "They won't. I'll walk it a little slower for that. Mind, the Watch is stretched so thin that the Commander had to beg for help to stop one dead thing, and that ought to worry anyone who's thinking about what comes next." },
      },
      choices = {
        { text = "Then Stormwind should send more soldiers.", next = "dd_backus_s2", fx = { align = { order = 1 } } },
        { text = "Darkshire should stop waiting for the king and arm itself.", next = "dd_backus_s2", fx = { align = { order = -1 } } },
      },
    },
    dd_backus_s2 = {
      lines = {
        { id = "dd_backus_s2a", text = "I won't say which I think is right, because I'd lose my post for it. But I'll say this: the people who help us out here aren't the ones in fine coats, and I've noticed." },
      },
      choices = { { text = "Let me ask you about something else, Backus.", next = "BACK" } },
    },

    hello = {
      lines = {
        { id = "dd_stitches_backus", when = { killed = { name = "Stitches" } },
          text = "My stretch of road has been quieter since that abomination was cut down, and I hear it was you who did the cutting. I've walked this road at night with Stitches somewhere behind me in the fog, so you've spared me a good many grey hairs." },

        { id = "h_default", key = true, text = "Watcher Backus, Night Watch. I walk this road from Darkshire out toward the old manor and back, and I see more than I get credit for." },
        { id = "h_defias", tags = { "news" }, when = { questActive = TODO_QUEST("The Missing Diplomat") },
          text = "Defias activity? There's always some, but a couple of weeks ago a few of their agents gathered at Addle's Stead, south of the road as you come in from Westfall. I'd start there." },
        { id = "h_found", when = { questDone = TODO_QUEST("The Missing Diplomat") },
          text = "That docket was too complex to be a decoy. I hope Trias made sense of it, and I hope he kept my name out of it." },
        { id = "h_night", when = { timeOfDay = "night" },
          text = "Worst hour of the night to be on this road. The worgen come down from the hills, and the dead come up out of Raven Hill, and I'm stuck between the two." },
      },
      again = {
        { id = "h_again", text = "Say it close and quiet, friend; the trees on this road have ears I don't trust." },
        { id = "h_again2", text = "Watch the trees while you talk." },
      },
      choices = {
        { text = "Stitches won't walk your road again, Backus.", next = "dd_backus_s", when = { killed = { name = "Stitches" } } },

        { text = "You're awfully secretive for a watchman.", next = "secret" },
        { text = "Who hears what you see, besides the Watch?", next = "trias" },
        { text = "This road seems lonely for one watchman.", next = "road" },
        { text = "What was in that Defias docket?", next = "docket", when = { questDone = TODO_QUEST("The Missing Diplomat") } },
        { text = "What do you need?", next = "BUSINESS" },
        { text = "What's at the old manor at the end of your road?", next = "e3_manor" },
        { text = "Watcher Brownell asks after you a great deal.", next = "x6_brownell" },
        { text = "Who lives along your road, besides the dead?", next = "x6_neighbours" },
        { text = "Watch yourself, Backus.", next = "END" },
      },
    },
    secret = {
      lines = { { id = "s_default", text = "If my superiors found out I knew about the Defias business and didn't share it with them first, they'd likely hang me. The Watch has its own way of doing things." },
      },
      choices = {
        { text = "Then why not just tell them?", next = "secret_why" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    secret_why = {
      big = true,
      lines = { { id = "sw_default", text = "The council would sit on it for a month arguing, and Trias moves faster; this is bigger than Darkshire. Tell me straight, do you think I'm doing wrong?" },
      },
      choices = {
        { text = "Yes. Your oath is to the Watch first.", next = "BACK", reply = "There's sense in that, and if the commander ever finds out, I'll tell her the same thing I told you. But the Defias don't wait on oaths, and I'd rather be wrong and useful.", fx = { align = { order = 1 } } },
        { text = "No. Do what works, and let the council argue.", next = "BACK", reply = "That's what keeps me walking out here, and it's good to hear it from someone else. Just keep my name out of it, as we agreed.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "I'm not one to judge.", next = "BACK" },
      },
    },
    trias = {
      lines = { { id = "t_default", text = "A man named Elling Trias does; he sells cheese in Stormwind, and he hears things the way some men hear music. I pass him what I see out here when it seems to matter, and I don't ask what he does with it." },
      },
      choices = {
        { text = "A cheesemonger. That's an odd friend for a watchman.", next = "trias_cheese" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    trias_cheese = {
      lines = { { id = "tc_default", text = "The sign says so, and I'd keep believing it, if I were you. Some questions are safer left unasked in Stormwind." },
      },
      choices = { { text = "Understood. Something else.", next = "BACK", fx = { trait = { discreet = 1 } } } },
    },
    road = {
      lines = { { id = "r_default", text = "Worgen in the woods to the north, and a house on the hill nobody goes near, and the Defias passing through from Westfall like they own the place. I count what I see and report what I'm allowed." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    docket = {
      lines = { { id = "d_default", text = "I shouldn't even have looked at it, and I only skimmed. Names, dates, and a plan that wanted something very badly. Don't tell me any more than that." },
      },
      choices = { { text = "I won't. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    e3_manor = {
      lines = {
        { id = "e3_manor_l0", text = "Nothing you'd want to meet, and nothing I'd want to name after dark. The windows stay black, the door stays shut, and every so often the crows go up off the roof all at once as if something inside had told them to." },
      },
      choices = {
        { text = "Has anyone gone in?", next = "e3_manor2" },
        { text = "Then I'll pass it by quickly.", next = "BACK" },
      },
    },
    e3_manor2 = {
      lines = {
        { id = "e3_manor2_l0", text = "Two of the Watch, a year back, on a dare, and only one came out, and he's never said a word about it since. The Commander's ordered us to turn at the milestone, and I turn at the milestone, and I'm glad of the order." },
      },
      choices = {
        { text = "Wise order. Something else.", next = "BACK" },
        { text = "Someone should find out what's in there.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You're steady in the dark, and that's the only quality I care about on this road." },
    },
    grievance = {
      { id = "dp_gv", text = "You've given the Watch cause to doubt you, and we don't doubt lightly. Keep walking." },
    },
    background = { { id = "tp_bg", text = "I walk a road for the Night Watch. That's all you need to know, and all I'll tell." } },
    advice = { { id = "tp_ad", text = "Never stand still in Duskwood after dark. Something always notices." } },
    defias = { { id = "tp_defias", text = "They pass through here from Westfall more often than the council knows.", next = "road" } },
    _none = { { id = "tp_none", text = "Couldn't say, and wouldn't if I could. Ask in Darkshire." } },
    raven_hill = { { id = "tp_raven_hill", text = "Raven Hill's on the far side of my road, and some nights I can hear the bell from my post. I stay on the road and let it ring." } },
    dark_riders = { { id = "tp_dark_riders", text = "I've seen them pass twice on the road to the manor, and both times I stood very still and let them go. A watcher who lives is worth more than a brave one who doesn't." } },
    scourge = { { id = "tp_scourge", text = "If the dead in the north are anything like ours, I'm glad I'm not up there. I'm not sure I'd be glad to be anywhere else, either." } },
  },
}
