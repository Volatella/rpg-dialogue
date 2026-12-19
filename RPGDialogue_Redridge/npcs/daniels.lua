-- Barkeep Daniels, Lakeshire Inn. Voice: bibles/daniels.md
-- The orcs have cut off his shipments, and a dry bar is a sad bar.
local P = RPGDialogueAPI:Pack("rpgd.redridge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "daniels", id = TODO_NPC("Barkeep Daniels"), name = "Barkeep Daniels",
  bible = "bibles/daniels.md", role = "innkeeper", tier = "quest",
  communities = { "lakeshire" }, temper = { "steady" }, values = { "generous", "witty" },
  notices = { "drink", "travel" },

  impression = {
    first = "He is cheerful like a man trying hard not to be miserable.",
    third = "{name} met Barkeep Daniels of Lakeshire, whose shipment of drink never came after the orcs struck the road.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Well, look who's back! Pull up a stool, friend, and I'll find something from the good shelf for you, if there's anything left." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "What'll it be? Don't say ale, because I'm nearly out, and I'm not saving the last of it for you." },
    { id = "g_bar", when = { ["not"] = { questDone = TODO_QUEST("Dry Times") } }, text = "What'll it be? Don't say ale, because I'm nearly out of ale." },
    { id = "g_dry", when = { questActive = TODO_QUEST("Dry Times") }, text = "Any luck? Tell me there's a keg in that pack." },
    { id = "g_after", when = { questDone = TODO_QUEST("Dry Times") }, text = "My saviour! The good bottles are back on the shelf, thanks to you." },
    { id = "g_away", when = { away = 14 }, text = "Well, look who's back after {away}! Pull up a stool, and I'll find you something from the good shelf if there's anything left on it." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "Somebody at my bar was singing your praises last night, friend! That's the best gossip I've poured in a month." },
    { id = "g_word_deceived", when = { word = "deceived" }, text = "Word over the bar is you sold someone round here a tall tale, and they bought it. I've heard every story there is, mind, so don't bother with me." },
  },

  notice = {
    { id = "n_drunk", cat = "drink", when = { drunk = { min = 2 } },
      text = "You've had plenty somewhere else, which is a shame; I could've used the custom." },
    { id = "n_travel", cat = "travel", when = { visited = "Darkshire" },
      text = "You've been to Darkshire! Did you try the moonshine? Course you did, you've got the look." },
  },

  start = "hello",
  nodes = {
    dd_keeshan_d = {
      lines = {
        { id = "dd_keeshan_d_a", text = "I know, and so does everyone in Lakeshire, because Keeshan won't stop telling it. He's not the same lad who rode out with the 12th Sabres, mind; he jumps when the door bangs and he won't sit with his back to the window." },
      },
      choices = {
        { text = "Give him time. The men who come back need patience.", next = "dd_keeshan_d2", fx = { align = { light = 1 } }, reply = "I'm giving him all the time I've got, and a quiet corner besides, because he's earned both." },
        { text = "He's a soldier. He'll need to toughen up and get back out there.", next = "dd_keeshan_d2", fx = { align = { light = -1 } }, reply = "Toughen up? He's tougher than either of us, friend, and you'd not say that if you'd heard him at night." },
        { text = "What happened to the rest of his squad?", next = "dd_keeshan_d2" },
      },
    },
    dd_keeshan_d2 = {
      lines = {
        { id = "dd_keeshan_d2a", text = "Most of his regiment didn't come home, and he knows their names and says them over his water when he thinks nobody's listening. I keep his stool free, and I'll keep yours free too, for what that's worth in an empty bar." },
      },
      choices = { { text = "It's worth plenty. Something else, Daniels.", next = "BACK" } },
    },

    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Bad enough that I'm cheerful on purpose, and folk are jumpy besides. The Blackrock have their own shamans up in those hills, so mind how you say the word in here." } },
      choices = {
        { text = "I'll show them a shaman can be a friend, Daniels.", next = "BACK", reply = "That'd be a fine thing to see, and I'll put in a word with the regulars. Just smile a lot, it helps.", fx = { align = { honor = 1 } } },
        { text = "Let them flinch. They'll learn what I am soon enough.", next = "BACK", reply = "They will, I'm sure, and I'll be pouring the water while they do. Mind you don't scare off my last customers.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Clear that road, and I'd have casks in a week and remember who to thank. The orcs hit the wagons on the Lakeridge Highway, and the drivers won't go out again till someone does." } },
      choices = {
        { text = "I'll clear the road. Lakeshire deserves its ale.", next = "BACK", reply = "Lakeshire does, and I'll drink to you when the casks roll in. Light knows the town needs a reason to cheer.", fx = { align = { honor = 1 } } },
        { text = "I'll clear it, but I'll want the first cask.", next = "BACK", reply = "The first cask, eh? I'll tell you what, I'll raise the first glass in your name, which is the best a dry barkeep can offer.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you, Daniels.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Boar, if you can get it, and condor if you can't, though condor's tough as a saddle. Sherman over at the inn's block takes whatever's clean, so bring it to him and tell him I sent you." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Boar, if you can get it, and condor if you can't, so take it to Sherman at the inn's block and tell him I sent you. Your {pet} has the look of a beast that eats better than my customers, {class}." },
      },
      choices = {
        { text = "I'll hunt for the soldiers. They've earned a good meal.", next = "BACK", reply = "Good of you, friend, and the soldiers will know who fed them. Tell Sherman I sent you.", fx = { align = { honor = 1 } } },
        { text = "I'll hunt, but the price goes up when the road's cut.", next = "BACK", reply = "Everything does when the road's cut, I know it well. Sherman will haggle, but he'll pay.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind, Daniels.", next = "BACK" },
      },
    },
    xrogue = {
      lines = { { id = "xro_default", text = "Smugglers might, and I'd not ask too many questions if one turned up with a cask of Stormwind ale, I'll tell you that for free. But Bailiff Conacher drinks here, so keep your voice down when you say that word." } },
      choices = {
        { text = "I'll keep it quiet. A barkeep needs his ale.", next = "BACK", reply = "Good, because I'd hate for Conacher to frown at me over his water. He's a fine man, just very attentive.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Conacher's right to watch. Laws matter here.", next = "BACK", reply = "Oh, they do, and I'd never say otherwise in front of him. I'll keep my mouth shut and my bar dry, then.", fx = { align = { honor = 1 } } },
        { text = "What's the news in Lakeshire?", next = "news" },
      },
    },
    xmage = {
      lines = { { id = "xma_default", text = "Your lot in Stormwind drink at the Blue Recluse, I've heard, and argue about spells all night. Here they drink what I've got, which is mostly water and complaints, until the road's open again." } },
      choices = {
        { text = "Water's fine. A clear head keeps the spells sharp.", next = "BACK", reply = "Wise of you, though I'll miss the profit. Water's free, at least, so I can't complain about the price.", fx = { align = { order = 1 } } },
        { text = "Then I'll drink and complain like everyone else.", next = "BACK", reply = "Now you're one of us, friend. Pull up a stool, and we'll grumble about the road together.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "The bar's run dry? What happened?", next = "dry" },
      },
    },
    xlock = {
      lines = { { id = "xlo_default", text = "I didn't think you were, but thanks for saying it out loud, because the regulars were starting to stare. Order something and smile, and they'll forget the glow round your hands quick enough." } },
      choices = {
        { text = "I'll smile. These folk have seen enough.", next = "BACK", reply = "They'll take to you, I'm sure of it. A smile goes a long way when the ale's run out.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Let them stare. Fear keeps people careful.", next = "BACK", reply = "Careful, maybe, but nervous and thirsty is a bad combination in a bar. I'll do what I can.", fx = { align = { light = -1 } } },
        { text = "Even the guards look worried about the orcs.", next = "guards" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Over a drink they do, when I've got drink, and now that I don't, they mostly sit and stare at the wall. A barkeep hears confession whether he wants to or not, and lately it's been the kind that doesn't fit in a mug." } },
      choices = {
        { text = "Then I'll sit with them a while and listen.", next = "BACK", reply = "That'd be a kindness, and it'd give me a rest from being the only one who listens. Thank you.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Soldiers should keep their troubles to themselves.", next = "BACK", reply = "Easy said, but they're boys from farms, not stone. An innkeeper's ear is cheaper than a priest's, and I pour while I listen.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else, Daniels?", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Mostly, though a dry bar makes for short tempers, and I've had two scuffles this week over the last of the milk. The Marshal's lads are good boys, but they've nowhere to put their fear except on each other." } },
      choices = {
        { text = "They need discipline. The Marshal should come down hard.", next = "BACK", reply = "He might, but I'd rather they had a drink and a laugh. Discipline doesn't fill a mug.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let them brawl a little. It's better than breaking.", next = "BACK", reply = "Better a brawl than a breakdown, as long as they don't break my stools. I've only got the six left.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else, Daniels?", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "The Blackrock cut the road from Stormwind, so the wagons stopped, and the last cask went the night the militia came back from Stonewatch. I've tried brewing from what grows round the lake, but it came out tasting like the lake." } },
      choices = {
        { text = "Wait for the road to reopen. Proper ale is worth waiting for.", next = "BACK", reply = "I'll wait, then, though waiting's thirsty work. When it comes, you'll be the first to know.", fx = { align = { order = 1 } } },
        { text = "Brew wild. Bramble wine never hurt anyone.", next = "BACK", reply = "I'd try, but the last attempt tasted like fish. Maybe you could show me what grows that's worth drinking.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dd_keeshan_d", tags = { "news" }, when = { questDone = TODO_QUEST("Missing In Action") },
          text = "Corporal Keeshan sat at that very stool last night, thin as a rake and drinking water, and he told the whole room who brought him out of that Blackrock cave. I'd pour you something for it if I had anything worth pouring." },
        { id = "dd_gath_d", when = { killed = { name = "Gath'Ilzogg" } },
          text = "They're saying Gath'Ilzogg's dead in Stonewatch Keep, and the soldiers have been singing about it badly all week. If you had a hand in that, friend, every one of those terrible songs is for you." },

        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Dry Times") } }, key = true,
          text = "Daniels. I keep the bar, or I did when there was something to keep, but the orcs hit the road and my shipment never came." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Dry Times") },
          text = "A proper bar needs four bottles: Thunderbrew lager from the Westfall hills, merlot from Stormwind, moonshine from Darkshire and sweet rum from Goldshire. Right now I've got none of them." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Dry Times") },
          text = "Bring me all four bottles, mind, and don't drink them on the way. I'll know; I always know." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Dry Times"), days = 3 } },
          text = "Listen to that room. That's the sound of Lakeshire forgetting about orcs for an evening, and you did that." },
        { id = "h_after", when = { questDone = TODO_QUEST("Dry Times") }, text = "Daniels. I keep the bar, and thanks to you there's finally something behind it again. Pull up a stool, because the lager's cold and the room's in a better mood than it's been all year." },
        { id = "h_wiley", when = { metBefore = true },
          text = "Wiley's in the corner, if you're looking for him. Nobody's ever looking for Wiley, except the ones who are." },
        { id = "h_skyborne", when = { race = "Skyborne" },
          text = "Do sky folk drink? I'd wager they do, and whatever they pour up there, down here you'll get whatever I've got left." },
        { id = "h_barrel", when = { metBefore = true }, text = "Welcome in! Lakeshire's had a hard year, so a familiar face at my bar is worth more than you'd think." },
        { id = "h_warcl", when = { ["not"] = { questDone = TODO_QUEST("Dry Times") }, class = "WARRIOR", faction = "Alliance" }, text = "Back from the hills with that blade, you'll be wanting a drink, and I'll be wanting to give you one, and the Blackrock have made sure neither of us gets what we want." },
        { id = "h_huntcl", when = { ["not"] = { questDone = TODO_QUEST("Dry Times") }, class = "HUNTER", faction = "Alliance" }, text = "I've no drink to sell you, hunter, but I'd gladly buy some meat for the table, because the soldiers are sick of bread." },
        { id = "h_apriest", when = { ["not"] = { questDone = TODO_QUEST("Dry Times") }, class = "PRIEST", faction = "Alliance" }, text = "Bless you for stopping in, priest. I've nothing to pour you, but I've a few regulars who could do with a kind word more than a drink." },
        { id = "h_apaladin", when = { ["not"] = { questDone = TODO_QUEST("Dry Times") }, class = "PALADIN" }, text = "One of the Silver Hand, in my bar. I'd pour you something proper if the Blackrock had let a single cask through." },
        { id = "h_druidcl", when = { ["not"] = { questDone = TODO_QUEST("Dry Times") }, class = "DRUID", faction = "Alliance" }, text = "You wouldn't know, druid, how to brew something from berries and moss, would you, because I've an empty cellar and I'm getting desperate." },
        { id = "h_dshaman", when = { ["not"] = { questDone = TODO_QUEST("Dry Times") }, class = "SHAMAN", faction = "Alliance" }, text = "Welcome, shaman. I've a bar and very little behind it since the orcs cut the road. If your spirits can conjure ale, you're hired." },
      },
      again = {
        { id = "h_again", text = "Stay a while; the stool's yours as long as you want it." },
        { id = "h_again2", text = "I'm listening; a barkeep's half ears anyway." },
      },
      choices = {
        { text = "I brought Keeshan home, Daniels.", next = "dd_keeshan_d", when = { questDone = TODO_QUEST("Missing In Action") } },

        { text = "Pour me whatever you've got.", next = "BUSINESS" },
        { text = "Heard anything?", next = "news" },
        { text = "This bar looks drier than a Westfall field.", next = "dry", when = { ["not"] = { questDone = TODO_QUEST("Dry Times") } } },
        { text = "Who's that in the corner?", next = "wiley" },
        { text = "Who keeps this place running?", next = "inn" },
        { text = "A dwarf brewed your lager, I hope.", next = "dwarf", when = { race = "Dwarf" } },
        { text = "I've been to Darkshire. The moonshine's real.", next = "moonshine", when = { visited = "Darkshire" } },
        { text = "Do you get many kaldorei through Lakeshire?", next = "nightelf", when = { race = "NightElf" } },
        { text = "The road's cut, but smugglers must still get through.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "This bar could use some of the Blue Recluse's cheer.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Why haven't your shipments come through, Daniels?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "What game would sell well at your bar, Daniels?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Whatever the Blackrock casters are, Daniels, I'm not one of theirs.", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Do the soldiers tell you what they've seen out there?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Do the soldiers keep the peace in your bar, Daniels?", next = "xapala", when = { class = "PALADIN" } },
        { text = "What became of your stock, Daniels?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "How bad has it been since the road was cut, Daniels?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Just passing through.", next = "END" },
      },
    },

    news = {
      lines = {
        { id = "n_default", text = "Guards drink, and guards talk. The orcs are getting bolder, the bridge is getting nowhere, and the magistrate's writing another letter." },
      },
      choices = {
        { text = "The guards must talk about the orcs over their drinks.", next = "guards" },
        { text = "Sounds about right.", next = "BACK", fx = { learn = { "blackrock" } } },
      },
    },
    guards = {
      lines = { { id = "gu_default", text = "They say there's more of them every week, and they march like soldiers. Guards don't like saying that sober, so they say it here." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { learn = { "blackrock" } } } },
    },
    dry = {
      lines = { { id = "dr_default", text = "The last shipment's long overdue. The orcs own half the roads and the gnolls own the rest. A bar runs on four roads, and I've lost all four." } },
      choices = {
        { text = "Four roads?", next = "four" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    four = {
      lines = { { id = "fo_default", text = "One from each: the Westfall hills, Stormwind, Darkshire, Goldshire. A proper bar's a map of the kingdom, and mine's gone blank." } },
      choices = {
        { text = "I'll fill in your map.", next = "BUSINESS", fx = { affinity = 2, standing = { lakeshire = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    wiley = {
      lines = { { id = "wi_default", text = "That's Wiley. He pays on time, tips nothing and sees everything, and now and then somebody comes up from Westfall asking for him." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { trait = { curious = 1 } } } },
    },
    inn = {
      lines = { { id = "in_default", text = "Brianna has the rooms, I have the bar, and my wife has the needle. Half the cloaks in Lakeshire are her stitching." } },
      choices = {
        { text = "Your wife must be handy with a needle.", next = "wife" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    wife = {
      lines = { { id = "wf_default", text = "She's the finest seamstress in Redridge. She thanks people with cloaks and I thank them with drinks, and hers last longer." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { affinity = 1 } } },
    },
    dwarf = {
      lines = { { id = "dw_default", text = "Grimbooze Thunderbrew, up in the Westfall hills. Best lager this side of Ironforge, he says, and I've never had the nerve to argue." } },
      choices = { { text = "He's right.", next = "BACK", fx = { affinity = 2 } } },
    },
    moonshine = {
      lines = { { id = "mo_default", text = "You know what I'm missing. Darkshire's moonshine could strip paint, and some nights that's what Lakeshire needs." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { affinity = 1 } } },
    },
    nightelf = {
      lines = { { id = "ne_default", text = "I've never poured for one of your folk before, and I've been wondering all evening what your lot drinks. If it's moonlight and dew, I'm afraid I'm out of both, along with everything else." } },
      choices = {
        { text = "Water from a clean spring will do.", next = "BACK", fx = { affinity = 1 } },
        { text = "Whatever the dwarves drink.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
      },
    },
  },

  topics = {
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay rum used to come up the road by the cask, and now it doesn't come at all, because the orcs sit astride the only road there is. I'd pay goblin prices again just to have something goblin-priced to sell." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "When the Darkmoon Faire camps by Goldshire, half my regulars ride over and come back broke and grinning. I don't mind, because a man with no money and a good story still buys a mug of water and tells it." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "A goblin from Gadgetzan once sold me a barrel of something he swore was cactus wine. It ate through the bung by morning, and I kept the barrel as a lesson." } },
    blackrock_spire = { { id = "tp_blackrock_spire", text = "My cousin says every orc in the Burning Steppes goes back to that mountain to drink, and that they've got a better cellar than mine. That's the most bitter thing I've heard all year." } },
    theramore = { { id = "tp_theramore", text = "They say the Lady Proudmoore has a harbour full of ships and a tavern on every corner over in Theramore. I'd move my whole bar there if the road out of Redridge didn't run through orcs first." } },
    knows = {
      { id = "tp_knows", text = "A barkeep hears everything said over a mug, and Lakeshire says plenty. Ask me about any of this." },
    },
    background = { { id = "tp_bg", text = "I pour, and before the orcs, I poured more." } },
    advice = { { id = "tp_ad", text = "Never drink the last bottle in the house. It's bad luck, and it's mine." } },
    blackrock = { { id = "tp_blackrock", text = "They stopped my wagons, and that's personal." } },
    everstill_bridge = { { id = "tp_bridge", text = "The bridge crew drink here. They drink like men who've rebuilt the same thing three times." } },
    _none = { { id = "tp_none", text = "A barkeep hears everything and remembers nothing; that's the house rule." } },
  },
}

-- Innkeeper Brianna, Lakeshire Inn. Voice: bibles/daniels.md (Brianna section)
-- Makes the inn a home for tired travelers; has a pet, Narnie.
P:NPC {
  key = "brianna", id = TODO_NPC("Innkeeper Brianna"), name = "Innkeeper Brianna",
  bible = "bibles/daniels.md", role = "innkeeper", tier = "service",
  communities = { "lakeshire" }, temper = { "steady" }, values = { "kind", "generous" },
  notices = { "guest", "pet" },

  impression = {
    first = "She makes me feel at home before I've decided to stay.",
    third = "{name} found a room with Innkeeper Brianna, who keeps the beds in Lakeshire and does her best to keep the town calm.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back home again! Narnie's on your chair, as usual, and she'll pretend she was never there." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Coin on the counter first, if you please. I've learned that much about you, and so has Narnie." },
    { id = "dp_pt_any", when = { party = true }, text = "A whole party, and the orcs are bold in the hills this season. I'm glad you're not walking these roads alone." },
    { id = "g_home", text = "Out of the wind, now. Make yourself at home; that's what an inn's for." },
    { id = "g_bound", when = { homeInn = { "Lakeshire", "Lakeshire Inn" } }, text = "Back home! Narnie's kept your chair warm, so shoo her off; she won't mind. Well, she'll mind." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Oh, mind Narnie; she's not fond of other animals. {pet} looks friendly enough, but Narnie won't care, she never does." },
    { id = "n_guest", cat = "guest", when = { durability = { max = 0.25 } },
      text = "Been up Render's Valley? You look it, so sit down before you fall down, and let me find you some soup." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Some do, after what the Blackrock have done. But fear's no excuse for bad manners in my inn. You're welcome here." } },
      choices = {
        { text = "Thank you, Brianna. Kindness answers fear best.", next = "BACK", reply = "I'll keep telling them so. Welcome, love, you're one of mine while you're under this roof.", fx = { align = { light = 1 } } },
        { text = "Fear keeps people alive. I don't blame them.", next = "BACK", reply = "No, nor do I, but they'll not show it rudely here. Fear's welcome; bad manners aren't.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Not from thieves, no, for there's little in Lakeshire worth stealing since the gnolls took the farms. What I get is soldiers who can't pay, and I let them stay anyway, because they're the only thing standing between us and the hills." } },
      choices = {
        { text = "You're right to keep them. They've earned it.", next = "BACK", reply = "They have, every one of them, and I'll not hear otherwise. Lakeshire stands on their shoulders.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Charge them. Kindness doesn't keep an inn open.", next = "BACK", reply = "Then I'd have a full till and an empty town, love. I'll take the soldiers and the risk.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Brianna?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Twice a week, lately, and every time it's gnolls on the south road or orcs on the far shore. The guards do their best, but half of them are farm boys, and they'd stand a little taller with a real warrior beside them." } },
      choices = {
        { text = "I'll answer the bell while I'm here.", next = "BACK", reply = "Ta, love, the guards will be glad of you. The bell's on the corner post, you'll hear it.", fx = { align = { honor = 1 } } },
        { text = "I paid for a room, Brianna. The guards can answer it.", next = "BACK", reply = "You did, and I'll not argue with a paying guest. I'll send the stable boy to bang on the guardhouse door instead.", fx = { align = { honor = -1 } } },
        { text = "Let me take this another way, Brianna.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Good hunting, and bad company, because the gnolls hunt the same hills you will. Chef Breanna buys condor and boar for the soldiers' stew, and she pays fair, though she'll tell you what's wrong with every cut." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Good hunting, and bad company, because the gnolls hunt the same hills, and Chef Breanna buys condor and boar for the soldiers' stew. Your {pet} is welcome under my roof, {class}, and I'll put a blanket down for it." },
      },
      choices = {
        { text = "I'll hunt for Breanna's stew. The soldiers need feeding.", next = "BACK", reply = "That's good of you, love, and Breanna will tell you everything wrong with the cut and pay you anyway.", fx = { align = { honor = 1 } } },
        { text = "I'll hunt for my own pot first.", next = "BACK", reply = "A hunter's got to eat. Bring the extra to Breanna if you've any.", fx = { align = { honor = -1 } } },
        { text = "Let me take this another way, Brianna.", next = "BACK" },
      },
    },
    xmage = {
      lines = { { id = "xma_default", text = "That's a lovely offer, and the wounded upstairs would thank you for the warmth. Only mind the rafters, because Daniels swears the whole roof is held up by old varnish and good intentions." } },
      choices = {
        { text = "Carefully, then. One hearth at a time.", next = "BACK", reply = "Gentle and steady, love, just so. The wounded will thank you, and so will the rafters.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A roaring fire cheers everyone. Let's go big.", next = "BACK", reply = "Oh, mind the varnish, love, and mind Daniels, he'll faint. Gently, if you please.", fx = { align = { order = -1 } } },
        { text = "How are the wounded?", next = "wounded" },
      },
    },
    xlock = {
      lines = { { id = "xlo_default", text = "Quiet I can give you, but if your work makes smoke or screaming, I'll ask you to take it out past the stables. There are soldiers upstairs who've seen enough of the Blackrock's shadow magic for one lifetime." } },
      choices = {
        { text = "I'll work outside. They need their rest.", next = "BACK", reply = "Bless you for that, love. They'll sleep easier, and so will I.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "They'll survive a little shadow.", next = "BACK", reply = "They might, but I'd rather not find out. Out past the stables, please, or not at all.", fx = { align = { light = -1 } } },
        { text = "How is the town holding up?", next = "town" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "I keep the kettle on and count heads, and I keep my voice level, because everyone looks to the inn to see if they ought to panic. If Brianna's still pouring tea, the town reckons it's not the end of the world." } },
      choices = {
        { text = "I'll be first down those stairs when the bell rings.", next = "BACK", reply = "I'll keep the tea on for you, love, and I'll know who's coming down. That's a comfort.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "When that bell rings, I'll be looking after myself.", next = "BACK", reply = "That's honest, at least, and I can't blame you. Just don't knock over my kettle on the way out.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you, Brianna.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Fewer every week, and most of those are soldiers or folk running from somewhere worse. You're the first of your people I've had under this roof, so you'll tell me if the beds are too short, won't you?" } },
      choices = {
        { text = "Keep your doors open. Travellers need a safe place now.", next = "BACK", reply = "They'll stay open as long as I'm standing, love. A town without an inn is just a ruin waiting.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Turn strangers away until the road is safe again.", next = "BACK", reply = "Turn them away into the gnolls? Not in my inn, love, not while there's a bed and a blanket.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dd_bridge_b", when = { questDone = TODO_QUEST("The Everstill Bridge") },
          text = "Foreman Oslow was in for supper grinning like a boy, which I've not seen in a year, and he says you helped get his bridge going again. If the wagons cross that lake again before winter, I'll have guests in these rooms instead of soldiers." },
        { id = "dd_deaths_b", when = { deaths = { min = 10 } },
          text = "You've the look of someone who's been laid out on a cot more than once, love. Take the room by the stairs tonight, where it's warm, and let the gnolls wait a day." },

        { id = "h_default", text = "I'm Brianna. I keep the rooms and Daniels keeps the bar, when he has anything to keep, and between us we keep Lakeshire from losing its mind." },
        { id = "h_dry", when = { questDone = TODO_QUEST("Dry Times") },
          text = "You found Daniels his drink! He's been whistling ever since, and it's terrible, and I've never been happier to hear it." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "You'll want a room near the stairs, I expect, warrior, so you can be first down if the bell rings, and it rings more than I'd like." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "That beast of yours can sleep in the room with you, so long as it doesn't mind Daniels snoring through the wall." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin under my roof! You'll have the room by the stairs, if you don't mind being first down when the bell goes." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid! I'll give you the room by the lake, because you'll want to hear the water, and nobody else wants to hear the murlocs." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "I know a rogue when I see one, love. The rooms lock from the inside, so you'll want to try the window if you're planning anything, and the window sticks." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "You look tired, shaman. Sit down, love. Folk here have had a hard time with orcs, so if anyone stares, you send them to me." },
      },
      again = {
        { id = "h_again", text = "The kettle's on and Narnie's asleep." },
        { id = "h_again2", text = "Narnie's listening too, though she'll pretend she isn't." },
      },
      choices = {
        { text = "A room, please.", next = "BUSINESS" },
        { text = "Is that your pet by the hearth?", next = "narnie" },
        { text = "How's the town holding up?", next = "town" },
        { text = "You look like you've been tending the wounded.", next = "wounded", when = { class = "PRIEST" } },
        { text = "I could light every hearth in the inn tonight.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "How often does the alarm bell ring in Lakeshire, Brianna?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Is there good hunting near Lakeshire, Brianna?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "I'll need somewhere quiet to work, Brianna.", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "How do you keep the town calm when the bell rings?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Few travellers can reach Lakeshire with the roads so dangerous.", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Do you get much trouble from thieves at the inn, Brianna?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Do people in Lakeshire fear shamans, Brianna?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Just passing through.", next = "END" },
      },
    },
    narnie = {
      lines = { { id = "n_default", text = "That's Narnie, and she's the real owner of this inn. I just pay the bills." } },
      choices = {
        { text = "Ha.", next = "BACK", fx = { affinity = 1 } },
        { text = "Does she like guests?", next = "narnie_guests" },
      },
    },
    narnie_guests = {
      lines = { { id = "ng_default", text = "She likes the warm side of the hearth, and guests sit there, so no. She tolerates the ones who leave early." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    town = {
      lines = { { id = "t_default", text = "Better on a full stomach, and worse when the drums start in the hills. Mostly we keep the fire lit and the door open, and hope that's enough." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { learn = { "blackrock" } } } },
    },
    wounded = {
      lines = { { id = "w_default", text = "Two upstairs from the last raid, and a guard who won't admit his arm's broken. I've done what soup can do. They'd be glad of you." } },
      choices = {
        { text = "Show me to them.", next = "BACK", reply = "This way, love, and mind the third step. The guard with the arm will tell you he's fine; he isn't.", fx = { affinity = 2, align = { light = 1 }, standing = { lakeshire = 1 } } },
        { text = "They'll mend on their own, and I've other work.", next = "BACK", reply = "They might, love, but it'll be slow and it'll be sore. If you change your mind, the stairs are just there.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "I took Narnie to the Darkmoon Faire once, and she ate a whole tray of cakes off a gnome's table before anyone noticed. We left early, and I still apologise to that gnome in my head." } },
    holy_light = { { id = "tp_holy_light", text = "The Light keeps this inn as much as I do, I think, because nobody's burned it yet. I say a little prayer over every room before a guest sleeps in it, and it's done no harm so far." } },
    second_war = { { id = "tp_second_war", text = "My mother hid me in the inn's cellar when the orcs came through in the Second War, and I still can't stand the smell of potatoes. That's why I keep this inn bright and the cellar locked." } },
    theramore = { { id = "tp_theramore", text = "A guest of mine sailed from Menethil to Theramore last spring and wrote back that it's warm, wet and full of soldiers. I don't know why anyone would want more soldiers, though Lakeshire could use some." } },
    background = { { id = "tp_bg", text = "I keep the rooms and Narnie keeps me; that's the arrangement." } },
    advice = { { id = "tp_ad", text = "Make an inn your home before you need one. You'll come back to it more than you think." } },
    blackrock = { { id = "tp_blackrock", text = "We hear the drums some nights. Everyone goes very quiet and orders another round." } },
    _none = { { id = "tp_none", text = "No idea, dear; I keep rooms, not secrets." } },
  },
}
