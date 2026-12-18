-- Deathguard Podrig, keeping the Sepulcher's stores. Voice: bibles/podrig.md
-- A soldier who discovered he's better with a ledger than a blade, and takes the ledger very seriously.
local P = RPGDialogueAPI:Pack("rpgd.silverpine")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "podrig", id = TODO_NPC("Deathguard Podrig"), name = "Deathguard Podrig",
  bible = "bibles/podrig.md", role = "soldier", tier = "quest",
  communities = { "sepulcher" }, temper = { "fussy" }, values = { "dutiful", "orderly" },
  notices = { "kit", "purse" },
  impression = {
    first = "He counts swords the way other soldiers count their kills.",
    third = "{name} met Deathguard Podrig, who keeps the Sepulcher's stores in order for High Executor Hadrec.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you. Forty-two... yes, come in, I'll find you something from the good stores." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Forty-one, forty-two... you. Don't make me lose my place." },
    { id = "g_count", text = "Forty-one, forty-two... yes? Speak up, but don't make me lose my place." },
    { id = "g_back", when = { metBefore = true }, text = "Back at the stores, I see. I've recounted since you were last here, so if anything's gone missing, I'll know." },
    { id = "g_order", when = { questActive = TODO_QUEST("Supplying the Sepulcher") }, text = "The order goes to Karos Razok first, for the bat, and then to Gordon Wendham in the Undercity. Don't lose it, because I'll have to write it again." },
    { id = "g_crate", when = { questActive = TODO_QUEST("Return to Podrig") }, text = "Have you got Gordon Wendham's crate from the Undercity? You appear to be on official business, which is how I like people to appear." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, and in that time we lost six blades and a shield in the woods, plus one helmet a ghoul is still wearing. I'm keeping a list." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You're better armed than when you first ran errands for me. I'd like to know where it came from, purely for the records." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Word is you've been useful about the Sepulcher. Useful people are the only kind my ledger has room for." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Your armor's a disgrace, and I mean that kindly. A Deathguard who came back looking like that would be on my list by evening." },
    { id = "n_purse", cat = "purse", when = { money = { max = 100 } },
      text = "You look short of coin. I'm short of weapons, so we're both suffering, though only one of us is keeping proper accounts of it." },
  },

  start = "hello",
  nodes = {
    x3_audit = {
      lines = {
        { id = "x3_audit_1", text = "Everyone who'll hold still, and a few who won't. Apothecary Renferrel signs for more bone meal than any three men could use, and when I asked him why, he said \"for the hearts\", so I've decided not to follow that thread any further." },
      },
      choices = {
        { text = "And the High Executor? Does he keep tidy books?", next = "x3_audit2" },
        { text = "Leave the apothecary his secrets. What else, Podrig?", next = "BACK" },
      },
    },
    x3_audit2 = {
      lines = {
        { id = "x3_audit2_1", text = "Hadrec keeps no books at all, which is either the mark of a great commander or of a terrible one, and he's kind enough to let me keep them for him. Between us, I think he likes knowing that someone has counted the Sepulcher, so that he can stop thinking about it and think about Pyrewood instead." },
      },
      choices = {
        { text = "A good commander knows whom to trust. Something else.", next = "BACK" },
        { text = "So you're the one who really runs the place.", next = "BACK", reply = "Don't say that where he can hear it, please. I'd have to write myself up, and I'd do it in triplicate.", fx = { trait = { witty = 1 } } },
      },
    },
    x3_kit = {
      lines = {
        { id = "x3_kit_1", text = "Write it all down the night you get it, and check it against the list each morning, which nobody ever does until something's missing. Tell me honestly, do you know what's in your pack right now without looking?" },
      },
      choices = {
        { text = "Every item, down to the last copper.", next = "BACK", reply = "Either lying or a quartermaster in hiding, and I'd like to recruit you in either case.", fx = { trait = { practical = 1 } } },
        { text = "Not a chance. Is that so bad?", next = "x3_kit2" },
        { text = "I'm a rogue. Other people's packs are my inventory.", next = "BACK", when = { class = "ROGUE" }, reply = "I'll pretend I didn't hear that, and I'll count the Sepulcher's spoons again once you've gone." },
      },
    },
    x3_kit2 = {
      lines = {
        { id = "x3_kit2_1", text = "It's how most of my losses begin, so yes, a little. A Deathguard who knows he has three bandages fights differently from one who only hopes he has some, and the ones who know tend to come home with the bandages unused." },
      },
      choices = {
        { text = "Fair. I'll start a list tonight. Something else, then.", next = "BACK" },
        { text = "I'll go and count my bandages.", next = "END" },
      },
    },
    w3_weapon = {
      lines = {
        { id = "w3_weapon_1", text = "A sword from the Undercity's armoury, issued with my uniform, and I've never once drawn it outside of inspection. It's the only blade in the Sepulcher that I can guarantee is accounted for, because it's never been anywhere." },
      },
      choices = {
        { text = "Never drawn it in a fight?", next = "w3_never" },
        { text = "A clean blade is a well-kept one.", next = "BACK", reply = "Exactly so. The High Executor says I ought to be ashamed, and I've noted his opinion in the margin." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w3_never = {
      lines = {
        { id = "w3_never_1", text = "I'm a quartermaster, not a swordsman, and I'd sooner lose my place in a column than my blade in a worgen. If the worgen ever reach my desk, the Sepulcher will have far worse problems than whether my sword is sharp." },
      },
      choices = {
        { text = "Fair point. Something else.", next = "BACK" },
      },
    },
    dd_rothide = {
      lines = { { id = "dd_rothide_default", text = "Taking them off the Deathguard who fell, mostly, and dragging them back to their dens. I've found two of our swords in a gnoll camp already, and I'd like the rest back, though I suppose the Deathguard who carried them are beyond caring." } },
      choices = {
        { text = "I'll bring back any I find. Every blade counts.", next = "BACK", reply = "That's the sort of thing a quartermaster likes to hear, and I don't hear it often. I'll leave a space in the ledger.", fx = { align = { order = 1 } } },
        { text = "Whatever I find on a gnoll, I'm keeping.", next = "BACK", reply = "Then I'll mark it as lost to the field, which is what it was anyway. I'd rather not know more than that.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else, Podrig.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "Deathguard Podrig. High Executor Hadrec asked me to take stock of the Sepulcher's equipment, and I've taken it, twice, and I'd take it a third time if anyone let me." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Supplying the Sepulcher") },
          text = "We're well stocked in general, which is a relief, but we're short of weapons. The Deathguard keep losing them in the woods, along with the occasional Deathguard." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Return to Podrig"), days = 3 } },
          text = "Good work. These weapons will make sure our Deathguard aren't caught unprepared, and you've done the Dark Lady a real service, whatever anyone says about errands." },
        { id = "h_hadrec", when = { questDone = TODO_QUEST("Return to Podrig") },
          text = "The High Executor read my report from start to finish, which almost nobody does. I've decided to take that as praise." },
        { id = "h_warrior", when = { class = "WARRIOR" },
          text = "Ah, a fellow soldier. Then you'll understand that a soldier without a blade is just a very determined corpse, and I won't have any of those on my watch." },
        { id = "h_dd_rothide", tags = { "news" }, when = { killed = { name = "Rot Hide", min = 25 } },
          text = "The Rot Hide gnolls are fewer in the woods since you started hunting them, and my count of lost weapons has gone down by three this week. I've written that in the ledger, with your name next to it." },
      },
      again = {
        { id = "h_again", text = "This column's a long one, but I'll stop for you." },
        { id = "h_again2", text = "I'll remember where I stopped; I always do." },
      },
      choices = {
        { text = "How did the garrison run so short of weapons?", next = "short" },
        { text = "What's in the woods that takes them?", next = "woods" },
        { text = "You seem to enjoy counting swords.", next = "ledger" },
        { text = "Do you have a list of your losses?", next = "list", when = { class = { "ROGUE", "WARRIOR", "HUNTER" } } },
        { text = "Any work for me?", next = "BUSINESS" },
        { text = "What weapon do you carry, Podrig?", next = "w3_weapon" },
        { text = "I'd wager you've audited everyone at the Sepulcher by now.", next = "x3_audit" },
        { text = "How should a traveller keep track of their own gear?", next = "x3_kit" },
        { text = "I'll let you count.", next = "END" },
        { text = "Were the gnolls taking your Deathguard's weapons, Podrig?", next = "dd_rothide", when = { killed = { name = "Rot Hide", min = 25 } } },
      },
    },

    short = {
      lines = { { id = "sh_default", text = "Nobody goes back for the sword. A Deathguard who falls in Silverpine falls with it in his hand, and there it stays. I'd send for more soldiers as well, if anybody were taking orders for those." } },
      choices = {
        { text = "Someone must be supplying you.", next = "short_supply" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    short_supply = {
      lines = { { id = "ss_default", text = "Gordon Wendham in the Undercity, who sells weapons and keeps his own accounts nearly as well as I keep mine. Karos Razok's bats carry the orders up and the crates back, when the bats are in a mood to fly." } },
      choices = {
        { text = "And if the order goes astray?", next = "short_astray" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    short_astray = {
      big = true,
      lines = { { id = "sa_default", text = "Then a patrol walks into the worgen with half its blades, and I spend a week writing letters to explain why. I'd rather send a reliable runner, which is where you come in." } },
      choices = {
        { text = "Careful work saves lives. I'll treat it that way.", next = "BACK", reply = "Thank you, truly. You've no idea how rare that is out here, or how few letters I'll have to write.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Patrols should scavenge what they need. Less paper.", next = "BACK", reply = "Less paper and more dead patrols, you mean. I'll keep my ledgers, thank you.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    woods = {
      lines = { { id = "wo_default", text = "Scourge, and worse, as the High Executor puts it. Worgen out of Pyrewood, the Dalaran wizards behind their wall at Ambermill, and gnolls in the southern hills who'll take a sword just to have something shiny." } },
      choices = {
        { text = "I'd guess the worgen are the worst.", next = "woods_worst" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    woods_worst = {
      lines = { { id = "ww_default", text = "The worgen, by my figures. Gnolls take swords, but worgen take the whole patrol, and the ledger can't account for what it never sees come back." } },
      choices = {
        { text = "I'll bring back what I can find.", next = "BACK", fx = { affinity = 1, learn = { "worgen" } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    ledger = {
      lines = { { id = "le_default", text = "Enjoy is a strong word, but I'll admit I'm better at it than I ever was at fighting. When I was alive I couldn't keep a purse straight, and now I can tell you how many arrows are in that barrel without looking." } },
      choices = {
        { text = "How many, then?", next = "ledger_arrows" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ledger_arrows = {
      lines = { { id = "la_default", text = "Two hundred and eleven, and one of them's bent, which I'll be raising with the fletcher. Don't look so impressed; it's only arithmetic." } },
      choices = {
        { text = "I'm impressed anyway.", next = "BACK", fx = { affinity = 2 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    list = {
      lines = { { id = "li_default", text = "Longer than I'd like. If you come across a Deathguard blade in the woods, with the Sepulcher's mark on the hilt, I'd be grateful to know where it fell, even if you can't carry it home." } },
      choices = {
        { text = "I'll keep an eye out for the mark.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You're careful with the stores, and that's all I ask. Rare, these days." },
    },
    grievance = {
      { id = "dp_gv", text = "You've been careless with my stores, and I've counted every one." },
    },
    background = { { id = "tp_bg", text = "A soldier who turned out to be a better clerk. The Deathguard needs both, whatever the young ones think." } },
    advice = { { id = "tp_ad", text = "Count your arrows before the fight, not after, because after is too late to send for more." } },
    worgen = { { id = "tp_worgen", text = "The worgen cost me more blades than everything else in Silverpine put together, and I've the numbers to prove it." } },
    forsaken = { { id = "tp_forsaken", text = "The Forsaken need every sword I can find, and I keep the Sepulcher's racks full because no one else bothers. You'd be amazed how quickly a soldier loses track of his blade when he can't feel his hand." } },
    shadowfang = { { id = "tp_shadowfang", text = "Arugal's keep is full of worgen and worse, and the Deathguard keeps a close eye on its gates. If they ever come out in force, I mean for us to be overstocked, not caught short." } },
    scourge = { { id = "tp_scourge", text = "The Scourge still wanders in from the north and east, and each one that does gets a blade through the skull. I count those too, though I count the blades more carefully." } },
    gilneas = { { id = "tp_gilneas", text = "The Gilneans hide behind their wall, and their wall is very well built. I've never seen a Gilnean soldier, and I'd like to count their swords one day." } },
    _none = { { id = "tp_none", text = "That isn't in my ledger. Ask Bates at the inn; he keeps a different kind of accounts." } },
  },
}
