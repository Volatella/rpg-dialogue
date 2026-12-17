-- Stormwind, part four: the general at the gate, the goblin at SI:7, the captain in the
-- throne room, and the baker who never stops walking. Voice: bibles/city4.md
local P = RPGDialogueAPI:Pack("rpgd.stormwind")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "marcus", id = TODO_NPC("General Marcus Jonathan"), name = "General Marcus Jonathan",
  bible = "bibles/city4.md", role = "soldier", tier = "major",
  communities = { "stormwind" }, temper = { "steady" }, values = { "dutiful", "courteous" },
  likesTone = "polite",
  prejudice = { class = "WARLOCK", amount = 12, why = "Commanded troops in the Second War and lost men to warlock fire and the Horde's demons." },
  notices = { "soldier", "kit", "lock_shards", "lock_steed" },
  impression = {
    first = "He reads every letter from the provinces twice and answers too few.",
    third = "{name} met General Marcus Jonathan, High Commander of Stormwind's defence, who watches over the Valley of Heroes.",
  },

  greetings = {
    { id = "g_prejlock1", when = { prejudiced = true }, text = "I commanded men in the Second War, and too many of them died screaming under warlock fire. You'll forgive me if I don't stand any closer." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "The crown tolerates the Lamb's cellar, and so I tolerate you. Don't confuse either one with approval." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "Your service to the city speaks for you, and I've read the reports. I still don't trust your craft, but I'll take your report." },
    { id = "g_gate", text = "Well met. The Valley of Heroes is open to all who come in peace. Keep your blade sheathed and you'll find us friendly." },
    { id = "g_back", when = { metBefore = true }, text = "Good, you've come back. I like faces that come back." },
    { id = "g_away", when = { away = 14 }, text = "Welcome back to the Valley of Heroes. You've been gone {away}, and the roads have been hard on good folk, so I'm glad to see you whole." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've come a long way since you last stood at my gate, and it shows in how you carry your blade. Stormwind could use a hundred more like you." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The watch tells me you've been doing good work for the city's folk. That's the sort of thing I like to find in my reports." },
    { id = "g_word_intim", when = { word = "intimidated" }, text = "I've heard you've been leaning hard on folk in the city. Keep your blade sheathed inside these walls, as I asked you the first time." },
  },

  notice = {
    { id = "n_soldier", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You stand like a soldier. Stormwind's army could use you, if you ever tire of the road. We all tire of it eventually." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "You've been in a real fight, so get to the smiths in the Dwarven District before you go back out. That's an order, though a friendly one." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 20 } },
      text = "You're carrying a fortune in soul shards, {class}, and every one of them is a creature that'll never trouble the walls again. I've written that we need more like you and less of what you carry, and I'm still not sure which half I believe." },
    { id = "n_lock_steed", cat = "lock_steed", when = { class = "WARLOCK", aura = { 5784, 23161 } },
      text = "Your mount leaves scorch marks on my parade ground, and the cavalry horses won't go near the place it stood. If I could field a hundred like it against the Blackrock, I'd put up with the smell." },
  },

  start = "hello",
  nodes = {
    dd_marcus_w = {
      lines = {
        { id = "dd_marcus_w_a", text = "Barely is what I'd expected, and it's better than I'd feared. Stoutmantle was a good soldier before he was a farmer's champion, and he's holding Sentinel Hill with ploughmen because the House of Nobles won't spare me a single company for him." },
      },
      choices = {
        { text = "Then the House of Nobles should answer for it.", next = "dd_marcus_w2", fx = { align = { order = -1 } } },
        { text = "The walls here come first. I understand why.", next = "dd_marcus_w2", fx = { align = { order = 1 } } },
      },
    },
    dd_marcus_w2 = {
      lines = {
        { id = "dd_marcus_w2a", text = "I'll not say a word against the nobles in my own guardhouse, but I'll say this much: the people who keep Westfall alive aren't the ones who sit in the Keep. Keep helping him, and send word if he's ever close to breaking." },
      },
      choices = { { text = "I will, General. Something else.", next = "BACK" } },
    },

    xpt_marcus = {
      big = true,
      lines = { { id = "xpt_marcus_default", text = "Look at the levies we raise now: farmers' sons who've never held a line. Too many of our veterans are buried in Lordaeron or guarding the roads to Lakeshire. A pair who already know how to fight together would teach a company more in a week than my sergeants manage in a season." } },
      choices = {
        { text = "Then perhaps we owe the kingdom a season of service.", next = "BACK", reply = "You do, and I'd welcome you on the wall any season you choose. The farm boys learn faster beside someone who's bled.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "We do more good on the road than drilling farm boys.", next = "BACK", reply = "Perhaps you do, and I'll not argue the bounties. But a road with nobody behind it is only a road to a grave.", fx = { align = { order = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xcl_brd = {
      big = true,
      lines = { { id = "xcl_brd_default", text = "You've been where the Dark Irons have hidden since the Second War, when they threw in with the Horde and made Ironforge pay for it. They held Reginald Windsor in that mountain too, an old comrade of mine, and I'll not pretend to mourn the man who kept him there." } },
      choices = {
        { text = "A soldier doesn't gloat over a dead enemy, General.", next = "BACK", reply = "No, he doesn't, and you'd have made a good officer for saying so. Still, I'll drink to Ironforge's peace tonight.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "He made war on us. I'm glad he's dead, and I'll say so.", next = "BACK", reply = "Say it, then, and say it in the Pig and Whistle, where the Ironforge lads will buy you a round for it.", fx = { align = { honor = -1 } } },
        { text = "The Dark Irons may trouble Stormwind next.", next = "xcl_brd2" },
      },
    },
    xcl_brd2 = {
      lines = { { id = "xcl_brd2_default", text = "Less than they'll trouble Ironforge, I'd wager, because their quarrel was always with Magni's people first. Still, a city of angry dwarves under a mountain full of fire doesn't go quiet because its emperor dies, so I'll keep a watch on the Redridge road." } },
      choices = {
        { text = "Keep them watched, General. I'll go back if I'm needed.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "The army has a place for anyone who'll stand on a wall and face the enemy, and I've seen warlocks hold a line at Lakeshire when the regulars broke. But I've also buried men who trusted a summoned thing to watch their backs, and I'll not have one near my gates." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "The army has a place for anyone who'll stand on a wall, and I've seen warlocks hold a line at Lakeshire when the regulars broke. But I've buried men who trusted a summoned thing to watch their backs, so you'll understand why my sentries have had their eyes on yours since you passed the gate." },
      },
      choices = {
        { text = "Then I'll serve where you put me, General.", next = "BACK", reply = "Good. Discipline on the wall is all I ask, and the gates are where they stay.", fx = { align = { order = 1 } } },
        { text = "Your walls need what I bring, General, gates or not.", next = "BACK", reply = "It may, and I'll use it if the walls are breached. Until then, keep it outside my gates.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else, General.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Gladly, if the Keep ever lets the army march anywhere, because a healer who can take a wolf's shape and run would be worth a squad. I've read the reports from Ashenvale, and I'd trust your people on a flank." } },
      choices = {
        { text = "Send for us, General, and we'll come.", next = "BACK", reply = "I'll hold you to that, and I'll be glad of it when the Keep finally lets me march.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "My people fight for Ashenvale first, General, not for Stormwind's wars.", next = "BACK", reply = "Then fight well there, and I hope Ashenvale holds. If it falls, the Horde's next stop is Darkshore, and after that, my wall.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "I trust Shaw to do his work and my soldiers to do theirs, but I'd rather the two didn't meet in a dark street. An army needs to know who's standing beside it, and SI:7 never tells anyone." } },
      choices = {
        { text = "Then SI:7 should sign the book like everyone else.", next = "BACK", reply = "They should, and they won't, because Shaw would sooner sign nothing at all. It's an old argument.", fx = { align = { order = 1 } } },
        { text = "SI:7 works best when nobody knows it's there, General.", next = "BACK", reply = "Maybe it does, but my soldiers would still like to know who's at their back. I'll keep asking.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Ask the Mage Quarter who it answers to, and listen to how long the answer takes. Half of them still look to Dalaran before they look to us. I don't blame them for it, but I can't hold a wall with men who are waiting for a letter." } },
      choices = {
        { text = "A mage of Stormwind should serve Stormwind first, General.", next = "BACK", reply = "I'd like to hear that from all of them. You'd be a rare mage in the Quarter, I suspect.", fx = { align = { order = 1 } } },
        { text = "A mage serves knowledge first, General, not any crown.", next = "BACK", reply = "Then knowledge had better learn to hold a wall, mage, because the Horde won't stop for a lecture.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Out in the provinces, frankly, where the army can't go because I'm ordered to keep it here. Lakeshire, Westfall and Duskwood are all crying for help, and every paladin who answers them is one less letter I have to write saying no." } },
      choices = {
        { text = "Then I'll go where the army can't. The provinces won't stand alone.", next = "BACK", reply = "Then the provinces owe you more than the army can say. Tell them Stormwind hasn't forgotten them, even if it's only me who remembers.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "The city comes first, General. The provinces must hold themselves.", next = "BACK", reply = "That's the Keep's view, and I follow orders. But I've a cousin in Lakeshire, and he'd not thank you for it.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dd_militia_marcus", when = { questDone = TODO_QUEST("The People's Militia") },
          text = "Gryan Stoutmantle's reports from Westfall name you more than once, and I read them twice, as I read all the letters from the provinces. The Crown can't send him soldiers, so I'm glad somebody went in their place." },
        { id = "dd_exalted_marcus", when = { reputation = { faction = "Stormwind", min = "exalted" } },
          text = "There are few names that come up in the Keep as often as yours these days, and I hear them from people who don't praise lightly. You've served this city as well as any soldier on my walls." },

        { id = "h_pt_marcus", tags = { "news" }, when = { party = { class = "WARRIOR" } },
          text = "{companion} has the look of a soldier, and you've the look of someone who keeps soldiers alive. If you ever tire of wandering, the Stormwind army would take the pair of you and be glad of it." },
        { id = "h_cl_brd", tags = { "news" }, when = { cleared = "Blackrock Depths", faction = "Alliance" },
          text = "Word came up from the Burning Steppes that Thaurissan is dead in his own throne room, and that you were standing in it. I marched under Turalyon to the foot of that mountain once, and none of us ever went down into it." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin. I could use a dozen of you on the walls, and the Keep sends me letters about the budget instead." },
        { id = "h_default", key = true,
          text = "General Marcus Jonathan, High Commander of Stormwind's defence. I keep the city's walls and its army, such as the kingdom can spare of it, and Lakeshire's letters remind me daily how little that is." },
        { id = "h_messenger", tags = { "news" }, when = { questActive = TODO_QUEST("Messenger to Stormwind") },
          text = "Magistrate Solomon writes again, asking reinforcements for Lakeshire. I'll take it to the throne myself, and you can tell him the army hasn't forgotten Redridge." },
        { id = "h_messenger_done", when = { questDone = TODO_QUEST("Messenger to Stormwind") },
          text = "I promised Solomon support, and I meant it. Whether the Keep lets me send it is another matter. Between us." },
        { id = "h_solomon", when = { heardLine = "solomon.s_default" },
          text = "Solomon's letters reach me, every one, and I read them twice. I can't answer them the way he'd like, and that sits badly with me." },
        { id = "h_insignia", tags = { "news" }, when = { questActive = TODO_QUEST("Bloodied Insignia") },
          text = "Lordaeron insignia, from those ruins in the north? Set them down here, carefully. Many who fled that kingdom came to us, and some of their kin will want these back." },
        { id = "h_priest", when = { class = "PRIEST" },
          text = "My guards stand in the rain all night, and a blessing does more for them than another cloak. I'm glad you came by the gate." },
        { id = "h_night", when = { timeOfDay = "night" },
          text = "The statues look taller at night. I walk the valley before the watch changes and say good evening to each of them, though they never answer." },
        { id = "h_guard", when = { origin = "human_city_guard" },
          text = "One of the Watch's own, come back up the valley with a warrior's kit. I remember the recruits who leave for the provinces; you were right to go, and I'm sorry we couldn't keep you." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "SI:7's people come through my gate at odd hours and never sign the book, and I've given up asking them to. Are you one of theirs, or only shy?" },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage at the Valley gate. The army could use more of you, if the Quarter could spare any, because fire wins sieges." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "A druid at the Valley gate. The kaldorei are new to this Alliance and my soldiers stare, I'll admit, but they'll learn their manners." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "You've the look of the Lamb's cellar about you. The army has had dealings with your sort, and I'd prefer they stayed few, but I'll hear you out." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "A warlock, at the gates of Stormwind's army. I've seen what your craft did to my soldiers in the Second War, so speak plainly and don't waste my time." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You again. Your record speaks well of you, and I'll admit as much, though I still keep an eye on whatever walks at your heel." },
      },
      again = {
        { id = "h_again", text = "Something else, citizen? Ask away; it's a quiet watch." },
        { id = "h_again2", text = "The gate can spare me a moment more." },
      },
      choices = {
        { text = "Did you serve under Anduin Lothar, General?", next = "mj_lothar" },
        { text = "Gryan's militia is holding, General, but barely.", next = "dd_marcus_w", when = { questDone = TODO_QUEST("The People's Militia") } },

        { text = "The army doesn't seem to be helping Lakeshire.", next = "army" },
        { text = "Tell me about the statues.", next = "statues" },
        { text = "A city this size must be hard to defend.", next = "walls" },
        { text = "There's a fisherman down by the water.", next = "jorgen" },
        { text = "What becomes of the Lordaeron insignia?", next = "insignia",
          when = { any = { { questActive = TODO_QUEST("Bloodied Insignia") }, { questDone = TODO_QUEST("Bloodied Insignia") }, { origin = "human_lordaeron_refugee" } } } },
        { text = "Shall I bless your guards?", next = "priest", when = { class = "PRIEST" } },
        { text = "Reporting for duty, General.", next = "duty", when = { class = "WARRIOR" } },
        { text = "Do you need scouts in the hills, General?", next = "scouts", when = { class = "HUNTER" } },
        { text = "Ironforge's soldiers would come if you asked, General.", next = "dwarves", when = { race = "Dwarf" } },
        { text = "The Sentinels hold Ashenvale with fewer than you have.", next = "sentinels", when = { race = "NightElf" } },
        { text = "Ironforge's shamans could help guard your walls, General.", next = "shaman", when = { class = "SHAMAN" } },
        { text = "Do you trust SI:7, General?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Why doesn't the army have more mages, General?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Where would a paladin serve Stormwind best, General?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Would the army ever march beside druids, General?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Has the army any place for someone with my talents, General?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Emperor Thaurissan is dead, General. I went down into the Depths.", next = "xcl_brd", when = { cleared = "Blackrock Depths", faction = "Alliance" } },
        { text = "Why does the army want people like us, General?", next = "xpt_marcus", when = { party = { class = "WARRIOR" } } },
        { text = "Good day, General.", next = "END", fx = { affinity = 1 } },
      },
    },

    mj_lothar = {
      lines = {
        { id = "mjl_default", narr = "He straightens his back, as if the old commander might still be watching.", text = "I did, as a young lieutenant in the Second War, from the exodus out of burning Stormwind to the gates of Blackrock Spire. The Lion of Azeroth. He led from the front, slept in the mud with his men, and never once asked a soldier to do what he would not." },
      },
      choices = {
        { text = "How did he die?", next = "mj_lo_death" },
        { text = "What did you learn from him?", next = "mj_lo_learn" },
        { text = "A commander belongs at the front, like Lothar.", next = "mj_lo_front", fx = { align = { honor = 1 } } },
        { text = "A general who dies leaves an army leaderless.", next = "mj_lo_back", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    mj_lo_death = {
      lines = {
        { id = "mjld_default", text = "At the foot of Blackrock Spire, in single combat with the orc Warchief, Orgrim Doomhammer. I was close enough to hear his blade shatter. Turalyon took up his banner, and we won the war, but I don't think any of us ever stopped feeling we'd lost him." },
      },
      choices = {
        { text = "That's a heavy memory.", next = "BACK", reply = "The heaviest I carry, and I carry a good many.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mj_lo_learn = {
      lines = {
        { id = "mjll_default", text = "That a soldier will follow orders, but he will only follow a man he trusts into the fire. Trust is built in the small things. Remembering a name. Sharing a ration. I try to do those things still, though my men are many more now." },
      },
      choices = {
        { text = "Good lessons.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    mj_lo_front = {
      lines = {
        { id = "mjlf_default", narr = "He nods slowly.", text = "Spoken like a true soldier of Stormwind. Lothar would have liked you. Though I'll admit, at my age, I lead from the gate more than the front, and the gate is quite far enough." },
      },
      choices = {
        { text = "The gate needs leading too.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    mj_lo_back = {
      lines = {
        { id = "mjlb_default", text = "There is wisdom in that, and I won't pretend otherwise. When Lothar fell, it was Turalyon's steadiness that saved us, not his courage alone. A general must choose his battles, and his death, with care." },
      },
      choices = {
        { text = "Wise words, General.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    army = {
      big = true,
      lines = {
        { id = "a_default", text = "It will, when the orders come. I've asked and I keep asking, but the Regent has many voices in his ear, and not all of them speak for the soldiers." },
      },
      choices = {
        { text = "Whose voices?", next = "voices", fx = { trait = { curious = 1 } } },
        { text = "What did you write to Solomon?", next = "army_letter", when = { any = { { questActive = TODO_QUEST("Messenger to Stormwind") }, { questDone = TODO_QUEST("Messenger to Stormwind") }, { heardLine = "solomon.s_default" } } } },
        { text = "Keep asking.", next = "BACK", reply = "I will, and I'll keep asking until my voice gives out or the orders come. Thank you.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "Stop asking and march without orders, General.", next = "BACK", reply = "Without orders? That's treason, friend, and I'll not hear it in my own gate. I'll keep asking.", fx = { align = { order = -1 } } },
      },
    },
    voices = {
      lines = { { id = "v_default", text = "That's above a general's rank to say. I'll only say I salute the Regent, and I watch the court." } },
      choices = {
        { text = "Understood. Something else.", next = "BACK", reply = "Good. Some things a soldier only says with his eyes.", fx = { align = { order = 1 } } },
        { text = "A general who only watches the court won't save Lakeshire.", next = "BACK", reply = "No, but a general who marches without orders loses his army and his head. I'll keep watching.", fx = { align = { order = -1 } } },
      },
    },
    army_letter = {
      lines = { { id = "al_default", text = "That the army stands with Lakeshire and I'd carry his words to the throne. The rest I wrote in confidence. Don't break the seal on the road." } },
      choices = {
        { text = "I wouldn't.", next = "BACK", reply = "Good. Carry it straight to Lakeshire, and the Magistrate will thank you.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I make no promises about seals, General.", next = "BACK", reply = "Then I'll find another courier, and you'll hand that letter back. Seals are a soldier's word.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    statues = {
      lines = { { id = "st_default", text = "The five who went through the Dark Portal to close it from the other side: Turalyon, Khadgar, Alleria, Danath and Kurdran. Presumed dead, the plaques say." } },
      choices = {
        { text = "Did you know any of them?", next = "turalyon" },
        { text = "Kurdran was a Wildhammer. My kin, near enough.", next = "kurdran", when = { race = "Dwarf" } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    turalyon = {
      big = true,
      lines = { { id = "tu_default", text = "I served under Turalyon in the Second War, beside Reginald Windsor, and he was a paladin who could plan a campaign. I salute his statue every morning, and he'd have hated that." } },
      choices = {
        { text = "And Windsor?", next = "windsor" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    windsor = {
      lines = { { id = "wi_default", text = "A good soldier, and better than me with a map. I haven't had word of him in a long while, and in my trade, that's rarely good news." } },
      choices = { { text = "I hope you hear soon.", next = "BACK", fx = { affinity = 1 } } },
    },
    kurdran = {
      lines = { { id = "ku_default", text = "Near enough, if you ride gryphons. Falstad Wildhammer wrote the epitaph on his statue, so read it; it says more in four lines than the court says in a season." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { affinity = 1 } } },
    },

    walls = {
      lines = { { id = "wa_default", text = "With fewer men than I'd like. The City Guard keeps the streets, the army keeps the walls, and the court decides how many of either can be spared. Rarely enough." } },
      choices = {
        { text = "Westfall seems to have been forgotten.", next = "walls_westfall" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    walls_westfall = {
      lines = { { id = "ww_default", text = "Stoutmantle holds it with farmers and a hill, and I'd be ashamed if I weren't so grateful. A soldier's matter, I say, though the court says otherwise.",
        fx = { learn = { "people_militia", "westfall" } } } },
      choices = {
        { text = "Then send soldiers.", next = "BACK", reply = "I would if I could, and the court says I can't. Stoutmantle deserves better than my apologies.", fx = { align = { honor = 1 }, opinion = { westfall = "send_soldiers" } } },
        { text = "The court has its reasons.", next = "BACK", reply = "They have reasons for everything. I've stopped asking what they are.", fx = { align = { order = 1 }, affinity = -1 } },
      },
    },

    jorgen = {
      lines = { { id = "jo_default", text = "Jorgen. He fishes the moat and keeps his own counsel. The guards like him. I've never once seen him catch anything, and I've never once seen him mind." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    insignia = {
      lines = { { id = "in_default", text = "When Lordaeron fell, its people ran here and its dead stayed. I give each insignia to whoever can name the soldier who wore it. Some days nobody can." } },
      choices = {
        { text = "My family's name might be on one.", next = "insignia_name", when = { origin = "human_lordaeron_refugee" } },
        { text = "Someone should remember every one of those names.", next = "BACK", reply = "Someone should, and for now it's me. Some nights I think it's more than I can carry.", fx = { align = { honor = 1 } } },
        { text = "Those names are better left in the ground.", next = "BACK", reply = "Perhaps, for you. But a soldier's name in a list is the last thing he has, and I'll keep it.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    insignia_name = {
      lines = { { id = "inn_default", text = "Then come back when you're ready, and we'll look together. I keep the list in my own hand. Nobody else reads it." } },
      choices = {
        { text = "Thank you, General.", next = "BACK", reply = "Thank you for asking at all. Most don't.", fx = { affinity = 3, align = { light = 1 } } },
        { text = "I'm not sure I want to know, General.", next = "BACK", reply = "Few do, and that's no shame. The list will be here if you change your mind.", fx = { align = { light = -1 } } },
      },
    },

    priest = {
      lines = { { id = "pr_default", text = "Walk the wall at dusk, when the watch changes, and say whatever priests say. They'll pretend not to listen, but they'll listen." } },
      choices = {
        { text = "I'll be there at dusk.", next = "BACK", reply = "They'll pretend not to notice, and they'll stand straighter for it. Thank you.", fx = { affinity = 2, align = { light = 1 }, standing = { stormwind = 1 } } },
        { text = "The watch has heard enough sermons, so I'll let them be.", next = "BACK", reply = "Fair enough. Most of them would agree with you, but it doesn't hurt to have someone there.", fx = { align = { light = -1 } } },
      },
    },
    duty = {
      big = true,
      lines = {
        { id = "duty_l", text = "I've no regiment to put you in, soldier, and I'll not pretend otherwise. The army Lothar and Turalyon marched to Blackrock Spire is scattered across four provinces, and half of what's left is guarding nobles' warehouses." },
        { id = "duty_dwarf", when = { race = "Dwarf" },
          text = "A dwarf reporting to a Stormwind general, and I'll take it gladly, though I've no regiment to put you in. The army Lothar and Turalyon led is scattered across four provinces." },
      },
      choices = {
        { text = "Then what should a soldier do?", next = "duty_what" },
        { text = "Guarding warehouses is still duty, General.", next = "BACK", reply = "It is, and the warehouses are grateful, after their fashion. I'll find you something better when I can.", fx = { align = { order = 2 } } },
        { text = "Then I'll fight where I'm needed, not where I'm posted.", next = "BACK", reply = "That's the spirit the Second War was won on, and I'll not stop you. Write to me when you've found it.", fx = { align = { order = -1 }, trait = { brave = 1 } } },
      },
    },
    duty_what = {
      lines = { { id = "duty_what_l", text = "What Lothar's soldiers did when the orders ran out: find the nearest people in trouble and stand in front of them. Redridge, if you want my advice; Lakeshire's watch can't hold that bridge alone." } },
      choices = { { text = "I had something else on my mind, General.", next = "BACK", fx = { affinity = 1 } } },
    },
    scouts = {
      lines = { { id = "scouts_l", text = "I need them everywhere. The army never trained many; a human with a bow and a hound was a poacher, in my day, and now I'd pay one in gold to tell me what the Blackrock orcs are doing in the Redridge hills." } },
      choices = {
        { text = "Times change, General.", next = "scouts_change" },
        { text = "I'll take a look at Redridge.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
      },
    },
    scouts_change = {
      lines = { { id = "scouts_change_l", text = "They do, and an old soldier has to change with them or be left on the wall with the statues. Bring me what you see; I'll read it twice, like the letters." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    dwarves = {
      lines = { { id = "dwarves_l", text = "They would, and Magni has said so himself. But Ironforge has the Dark Irons at its back door and troggs in Gnomeregan, and I'll not ask a friend to bleed for our neglect when he's busy with his own." } },
      choices = {
        { text = "That's pride talking, General.", next = "BACK", reply = "Pride, perhaps, but it's my pride and Stormwind's, and I'd sooner owe Ironforge less than more.", fx = { affinity = -1, align = { order = -1 } } },
        { text = "That's how allies should treat each other.", next = "BACK", reply = "Exactly, and Magni would say the same. A friend who never asks for help is the kind you keep.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Kurdran's statue stands in your valley. Did you know him?", next = "kurdran" },
      },
    },
    sentinels = {
      lines = { { id = "sentinels_l", text = "So I hear, and I hear they do it well. Your Sentinels are all volunteers and all soldiers, which is more than I can say of the Watch; I'd learn from them if Darnassus weren't so far." } },
      choices = {
        { text = "They'd teach you, if you asked.", next = "sentinels_ask" },
        { text = "I had something else on my mind, General.", next = "BACK" },
      },
    },
    sentinels_ask = {
      lines = { { id = "sentinels_ask_l", text = "Then perhaps I will. The Watch would grumble at taking lessons from elves, and that's precisely why they should." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 1 } } },
    },
    shaman = {
      lines = { { id = "shaman_l", text = "Shamans on Stormwind's walls. The men who fought the Horde would choke on their ale to hear it, and I'm one of them. Still, if Ironforge vouches for you, I'll judge you by how you stand a watch, not by what you call on." } },
      choices = {
        { text = "That's all I ask, General.", next = "BACK", reply = "And all I'll ask of you is that you stand the wall when it's your turn. Welcome.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "The spirits don't care what old soldiers think.", next = "BACK", reply = "Maybe not, but the men on this wall do, and you'll be standing beside them. Keep that in mind.", fx = { affinity = -1, align = { order = -1 } } },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "That's good of you to say, and I'll pass it on to the guards at the gate, since they've earned it more than I have. A kind word goes a long way on a cold watch." },
        { id = "s2", text = "Well met, and well said. I've kept these walls a good many years, and it's pleasant to hear that someone coming through them noticed." },
      },
      fail = {
        { id = "f1", text = "You've a smooth tongue, friend, and I've heard smooth tongues at this gate from peddlers and worse. I judge folk by how they carry their blades, so let's leave it there." },
        { id = "f2", text = "I thank you, but the heroes on those plinths earned their praise the hard way, and I've not earned mine yet. Keep it for them." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! Turalyon's sergeants talked to me like that when I was a green captain, and it did me no harm. You'd have fitted in well on the march north." },
        { id = "s2", text = "You've cheek, I'll give you that, and I've always preferred it to cringing. A soldier who can't take a jest at the gate won't take an arrow on the wall." },
      },
      fail = {
        { id = "f1", text = "I've buried men who earned the right to talk to me like that, and you're not one of them. Mind your manners in the Valley of Heroes." },
        { id = "f2", text = "That's poor talk at the feet of Lothar's companions, friend. I'll let it pass once, for the sake of the peace I'm sworn to keep here." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "Steady, now. You've made yourself plain, and I'd sooner settle it with words than have my guards settle it another way, so tell me what you want." },
        { id = "s2", text = "I've seen that look across a shield wall, and I know better than to shrug it off. You'll have your say, friend, and then you'll keep your blade sheathed as every visitor does." },
      },
      fail = {
        { id = "f1", text = "I watched the Horde break on Lordaeron's walls, and you're a long way short of the Horde. Take your hand off that hilt and walk on." },
        { id = "f2", text = "You're standing at the front gate of Stormwind with my guards on every wall above you. I'd think very carefully about the next thing you do." },
      },
    },
  },
  blurts = {
    { id = "bl1", text = "I could retake the Stockade in an afternoon, and I've told the Keep so twice. The order to wait came from someone close to Lady Prestor, not from the Regent himself." },
    { id = "bl2", text = "Gryan Stoutmantle writes every week asking for soldiers to clear the Defias out of the Moonbrook mines. I have none to send, and I've begun to suspect the Keep likes it that way." },
    { id = "bl3", text = "The Blackrock in Redridge are bolder than the reports admit, and Lakeshire's walls wouldn't hold a real assault. Magistrate Solomon is right about that, and I can't say so publicly." },
  },
  confides = {
    { id = "cnf_1", text = "The patrols on the Westfall road are drawn from the city watch, not the Army, and they turn back at the Westbrook Garrison. Past it, you're on your own until Sentinel Hill." },
    { id = "cnf_2", text = "The Blackrock in Redridge are being supplied from the Burning Steppes through the pass beyond Stonewatch. Cut that road and the orcs at Stonewatch would be hungry within a month." },
    { id = "cnf_3", text = "The Army's muster rolls show four thousand men, and fewer than half of them could be put in the field tomorrow. The rest are guarding nobles' estates, by long arrangement with the House." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "I think you're a credit to the Alliance, {name}, and I say that having read the reports of a great many who weren't. You've conducted yourself as well as any officer under my command." },
      { id = "rg_2", text = "I think you've done what my soldiers would have done, if the Keep had ever let me send them. That earns more of my respect than a medal could." },
      { id = "rg_earned", when = { fondness = "earned" }, text = "Your name keeps turning up in letters from the provinces, and always next to the word thanks. I've learned to read those letters first." },
      { id = "rg_order", when = { alignment = { axis = "order", min = 30 } }, text = "You respect the chain of command even when it fails you, which is the hardest discipline there is. I know, because I practise it every day." },
      { id = "rg_chaos", when = { alignment = { axis = "order", max = -30 } }, text = "You go where you're needed without waiting for orders, and as a general I ought to disapprove. As a man who watches Westfall burn by letter, I find I envy you." },
    },
    confide = {
      { id = "cf_1", text = "I keep every letter Gryan Stoutmantle sends me in a drawer of my desk, and there are more than fifty now. I answer each one, and each answer says the same thing, and I hate writing it." },
      { id = "cf_2", text = "I proposed retaking the Stockade in a single afternoon, with a plan drawn to the last man. It came back from the Keep with one word written across it, and the word was patience." },
      { id = "cf_3", text = "Some days I stand at the gate to the Valley of Heroes and count the statues of men I served beside. It's a soldier's habit, and not a cheerful one." },
    },
    trust = {
      { id = "tr_1", text = "Trust the Regent, {name}; he's an honest man who hears too much bad counsel. Trust Gryan Stoutmantle and Magistrate Solomon, who've never once asked me for anything they didn't need." },
      { id = "tr_2", text = "Trust Major Samuelson with any task and any secret. He's been at my side since the Second War, and he's never let a thing slip." },
      { id = "tr_3", text = "Trust the soldiers on the walls before the officers in the Keep. The ones who stand watch know where the trouble is, while the others only know where the money goes." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the Stockade riot; it's better armed than any rabble ought to be. Someone's supplying them from outside, and I'd like very much to know who." },
      { id = "wo_2", text = "Watch the Blackrock in the mountains east of here. They're not raiders any more, {class}; they're an army waiting for a general, and I fear they'll find one." },
      { id = "wo_3", text = "Watch the politics in the Keep as closely as you'd watch a flank. A soldier can be killed by an order as surely as by an orc." },
    },
    worries = {
      { id = "wy_1", text = "I worry that the next war will come before we've finished the last, and I'll be asked to win it with soldiers I've been forbidden to train. That's how Lordaeron fell." },
      { id = "wy_2", text = "I worry for Lakeshire. The Blackrock could take it in a night, and I'd learn of it from a letter Solomon didn't live to sign." },
      { id = "wy_3", text = "I worry that I've grown too good at obeying, {name}. A younger man would have marched on the Stockade without leave and been hanged a hero." },
    },
    hopes = {
      { id = "hp_1", text = "I hope to march the Army west one day and clear Westfall from the Jangolode to the sea. I've had the plan drawn up for a year, and I keep it current." },
      { id = "hp_2", text = "I hope to see the King ride back through this gate, and hand him the Army in better shape than he left it. I'm failing at the second part, but I haven't given up." },
      { id = "hp_3", text = "I'd like to retire to a small house near Lakeshire, of all places, and fish the lake. I was stationed there as a young man, and it was the happiest year of my life." },
    },
    favor = {
      { id = "fv_1", text = "If you're riding west or east, look in on Sentinel Hill and Lakeshire and tell their commanders the Army hasn't forgotten them. It's a poor substitute for soldiers, but it's what I can give." },
      { id = "fv_2", text = "Keep alive, {name}, and keep doing what my men can't. That's the only order I'd give you if I could." },
    },
    friendship = {
      { id = "fr_1", text = "I do, {name}, and a general has few enough of those. Most people who seek me out want soldiers, and you've only ever given." },
      { id = "fr_2", text = "Aye, and I'd count it an honour to serve beside you, if the Keep ever lets me serve anywhere but this gate. A friend in the field is worth a regiment." },
      { id = "fr_order", when = { alignment = { axis = "order", min = 40 } }, text = "A friend and a comrade, for you keep faith with duty as I try to. There's no closer bond I know of between two soldiers." },
    },
    never_told = {
      { id = "nt_1", text = "In the First War, I ran from the burning of Stormwind with the refugees, and I was not a child; I was a soldier. I've spent every year since trying to be the man who'd have stayed." },
      { id = "nt_2", text = "I've drafted my resignation three times since the King was lost. Each time, I've remembered that whoever replaced me would obey the Keep even more readily, and torn it up." },
    },
    grievance = {
      { id = "gv1", text = "I try to treat every visitor courteously, and I've treated you so. I'm afraid that courtesy is all you'll have from me now." },
      { id = "gv_prej", when = { grudge = "prejudice" }, text = "I commanded men in the Second War who died screaming under warlock fire. You'll forgive me if I find your craft hard to overlook." },
      { id = "gv_wronged", when = { grudge = "wronged" }, text = "You spoke to me as if a general of Stormwind were a gatekeeper in a fancy coat. I've held this city's walls since the Second War, and I've earned some respect." },
      { id = "gv_enemy", when = { grudge = "enemy" }, text = "You come to Stormwind wearing the colours of the Horde that burned it. The peace allows it, but my memory does not." },
    },
    amends = {
      { id = "am1", text = "Serve the city, help the provinces, and let the reports reach my desk. I read every one of them, twice." },
      { id = "am_prej", when = { grudge = "prejudice" }, text = "Fight for Westfall or Redridge, and let the men there see your craft on their side. I'll believe it when they write to me." },
    },
    spite = {
      { id = "sp1", text = "I think you're the sort of soldier who gets {g:his|her} whole squad killed and lives to tell the tale. I've written too many letters to widows because of soldiers like you." },
      { id = "sp_prej", when = { grudge = { worst = "prejudice" } }, text = "I think warlock fire killed better soldiers than you will ever be. I'll keep my courtesy, but not my respect." },
    },
    _gated = {
      { id = "gt1", text = "That's not something I discuss with every traveller who rides through my gate. Come back when I know you better, and I may." },
      { id = "gt2", text = "I'll keep that to myself for now, friend. A general learns to be careful with what he says and to whom he says it." },
    },
    valley_of_heroes = {
      { id = "tp_valley_of_heroes", text = "The Valley of Heroes is Stormwind's front door, and I've stood guard over it since the day the statues went up. Those heroes gave everything, and I'll not let anyone pass beneath them who means the city harm." },
      { id = "tp_valley_of_heroes2", when = { disposition = { min = 65 } }, text = "I knew some of the people those statues are carved for, and they weren't marble then, only tired soldiers. I walk the Valley at dawn to say good morning to them, and I'd thank you not to tell anyone." },
    },
    second_war = { { id = "tp_second_war", text = "I was a captain in the Second War, and I watched the Horde break against Lordaeron's walls. We won, and we paid for it in lives I can still count, and I still count them." } },
    the_stockade = { { id = "tp_the_stockade", text = "The prisoners have the Stockade, and I've told the Keep that I can take it back in an afternoon if they'll let me. They won't let me, and I'm told it's for reasons above my rank." } },
    deadmines = { { id = "tp_deadmines", text = "The Defias have a nest under Moonbrook, and Stoutmantle's been asking for soldiers to clear it out for months. I've none to send, and I've told him so, and he still writes every week." } },
    thrall = { { id = "tp_thrall", text = "Thrall's orcs keep to Kalimdor, and he's made peace with Theramore, and I'm told I'm to treat that as good news. I'll treat it as good news when the Blackrock in Redridge hear about it." } },
    scourge = { { id = "tp_scourge", text = "The Scourge took Lordaeron, and they're the greatest threat this kingdom has ever faced. If they ever come south, I'll hold this gate until the last man falls, and I'd like a few more men to hold it with." } },
    dark_portal = { { id = "tp_dark_portal", text = "The Dark Portal stands broken in the Black Morass, and Nethergarde watches it from the cliffs. I've read their reports, and I'm glad I'm not stationed there." } },
    internment = { { id = "tp_internment", text = "The internment camps cost this kingdom a fortune and kept the orcs fed for years. When Thrall broke them open, the coin went with them, and I've not stopped hearing the nobles complain." } },
    bolvar = { { id = "tp_bolvar", text = "The Highlord's a good soldier and a better man, and he's doing the job of a king without the crown. I'd serve him to the end, and I've told him so." } },
    varian = { { id = "tp_varian", text = "The King would have given me the men I need, I believe that, and he'd have given them gladly. I miss him every time I read a letter from Lakeshire." } },
    knows = {
      { id = "tp_knows", text = "The Watch reports to me on most things that happen inside these walls and a few that happen outside them. Ask me about any of this, and I'll answer as a soldier should." },
    },
    background = { { id = "tp_bg", text = "I fought the Second War under Turalyon, and now I keep the walls of this city. A soldier's life is short to tell, if it's a lucky one.", next = "turalyon" } },
    advice = { { id = "tp_ad", text = "Know where your exits are before you need them. Every general who forgot that has a statue or a grave." } },
    defias = { { id = "tp_defias", text = "The Defias are a Westfall matter, the court says, and a soldier's matter, I say. We'll see who's right." } },
    blackrock = { { id = "tp_blackrock", text = "The Blackrock orcs are in Redridge, near enough to see from Lakeshire's walls, and near enough to worry me." } },
    westfall = { { id = "tp_westfall", text = "Westfall fed this city once, and now it feeds the Defias, while Stoutmantle does my job with pitchforks.", next = "walls_westfall" } },
    _none = { { id = "tp_none", text = "That's not a military matter, I'm afraid. Try the clerks in the Keep." } },
  },
}

P:NPC {
  key = "renzik", id = TODO_NPC("Renzik \"The Shiv\""), name = "Renzik \"The Shiv\"",
  bible = "bibles/city4.md", role = "trainer", tier = "quest",
  communities = { "stormwind" }, temper = { "prickly" }, values = { "proud", "practical" },
  notices = { "class", "stealth", "lock_eyes" },
  impression = {
    first = "He speaks of himself by name, like a goblin selling a legend.",
    third = "{name} met Renzik the Shiv, the goblin who serves as second at SI:7 and decides what good means there.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Well, look who's back! Renzik's best investment, walkin' in on two feet, and still payin' dividends, pal. Come on in." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again? Renzik remembers you, and Renzik don't remember people he likes the way Renzik remembers you, pal." },
    { id = "g_rogue", when = { class = "ROGUE" }, text = "You got potential, pal, and Renzik can price potential from across the room. Renzik can also see you're about to get yourself killed, which is a lousy return on the investment, so let's fix that." },
    { id = "g_other", when = { ["not"] = { class = "ROGUE" } }, text = "You lost, pal? This ain't the bank, and Renzik don't do visitors, 'cause visitors take time and nobody's payin' Renzik for it." },
  },

  notice = {
    { id = "n_stealth", cat = "stealth", when = { stealthed = true },
      text = "Cute, but Renzik saw you come in, pal. Renzik sees everybody come in, 'cause that's the job, and the crown pays him real well not to miss nothin'." },
    { id = "n_lock_eyes", cat = "lock_eyes", when = { class = "WARLOCK", aura = { 132, 2970, 11743 } },
      text = "Renzik sees you seein' him, pal, and that's a trick most folk don't have. Somethin' in your eyes catches the shadows Renzik's lot stand in, so do Renzik a favour and stop lookin' at the corners." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Renzik wants ears, chum, ears that hear the wind and the stone, and good ears are worth good silver in this business. Renzik don't care who you pray to, only whether you can listen without bein' noticed." } },
      choices = {
        { text = "I'll serve the kingdom, but openly. I don't skulk.", next = "BACK", reply = "Openly? Sure, chum, you be the face, and Renzik'll be the ears. Everybody wins, nobody's invoiced.", fx = { align = { honor = 1 } } },
        { text = "Ears for coin? Renzik, you might have a deal.", next = "BACK", reply = "There ya go, now we're talkin' business, pal. Renzik'll draw up the paperwork, nothin' in writin', naturally.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Renzik keeps a file on everybody, pal, and yours is real thin, which is either good news or very good acting, and Renzik pays a clerk by the page to find out which. The Lamb's cellar is the best-watched cellar in Stormwind, and the folk down there pretend not to know it, which suits everybody nicely." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Renzik keeps a file on everybody, pal, and yours just got a page longer, because Renzik's clerk charges extra to describe whatever that thing is. The Lamb's cellar is the best-watched cellar in Stormwind, so tell your friend to quit sniffing Renzik's boots, because those cost more than you do." },
      },
      choices = {
        { text = "Then keep the file thin. I'll give you no reason.", next = "BACK", reply = "They all say so, pal, and the thin ones are always the most expensive. Renzik's watchin'.", fx = { align = { order = 1 } } },
        { text = "Files burn, Renzik. Mine especially.", next = "BACK", reply = "Files burn, sure, and Renzik keeps copies, pal, in three places, one of 'em fireproof. Try harder.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else, Renzik?", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Renzik pays for results, chum, and a cat nobody notices gets results nobody can trace, which is the most expensive kind there is. But you'd be workin' for Renzik, not for some tree, so if the tree calls, you tell it to wait its turn like every other client." } },
      choices = {
        { text = "The forest comes first, Renzik. Your coin won't change that.", next = "BACK", reply = "Sure, sure, the trees, Renzik respects the trees. But the trees don't pay, chum, and Renzik does.", fx = { align = { honor = 1 } } },
        { text = "Pay me well enough and the trees can wait.", next = "BACK", reply = "Now that's a druid Renzik can work with! Trees ain't gonna miss ya for a week or two, pal.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Once or twice, sure, when the boss needed somethin' read that was written in sparkles, and the mage billed us like it was written in gold. Renzik likes his secrets dark, though, 'cause a secret that glows ain't a secret for long." } },
      choices = {
        { text = "SI:7 has its rules, Renzik, and I'll keep to them.", next = "BACK", reply = "Rules, sure, Renzik loves rules, especially when somebody else is followin' 'em. Good for you, pal.", fx = { align = { order = 1 } } },
        { text = "I work my own way, Renzik, glow and all.", next = "BACK", reply = "Glow and all, eh? Renzik can work with that, as long as ya glow somewhere nobody's lookin'.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Sometimes we need a distraction, pal, and nobody's more distracting than somebody big yellin' in a courtyard, and you come cheaper than a barrel of blasting powder. While you're gettin' stabbed at the front, Renzik's people slip in the back, and everybody wins except the guy who was guardin' the back." } },
      choices = {
        { text = "I'll make the noise, if it gets the job done for the kingdom.", next = "BACK", reply = "There ya go, pal! Loud and patriotic, that's what Renzik likes. It's the cheapest kind of brave.", fx = { align = { order = 1 } } },
        { text = "I'm nobody's distraction. Find someone else to get stabbed.", next = "BACK", reply = "Fair enough, but you ain't gettin' stabbed, pal, that's the point. You're just gettin' looked at, real hard.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "When we need somebody watched from a long way off, sure, and Renzik pays by the hour, not by the arrow. Hunters see things from a rooftop that Renzik's people would need to be standin' on the guy's toes to see, and the beast makes a good alarm." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "When we need somebody watched from a long way off, sure, and Renzik pays by the hour, not by the arrow. And that {pet} of yours, does it bark when somebody sneaks up? Good, keep it that way, kid, 'cause the boss hates surprises and Renzik hates payin' for 'em." },
      },
      choices = {
        { text = "I'll watch for SI:7 if the kingdom needs it.", next = "BACK", reply = "That's a deal, chum, and Renzik pays real good for real good eyes. Kingdom'll be grateful, Renzik too.", fx = { align = { order = 1 } } },
        { text = "I don't spy on people. Hire someone else.", next = "BACK", reply = "Suit yourself, pal. Renzik's got a hundred rooftops and only so many hunters to put on 'em.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Sure, for the front door, when we need somebody loud and honest to walk in while Renzik's people go in the back. You'd be surprised how often a big shiny distraction closes the deal, and paladins never even ask for a cut." } },
      choices = {
        { text = "I'll be no one's distraction. I go in openly or not at all.", next = "BACK", reply = "Honest or not at all, huh? That's real noble, pal, and real useless, and Renzik's gonna find a use for it anyway.", fx = { align = { honor = 1 } } },
        { text = "If it gets the job done, I'll walk in the front door.", next = "BACK", reply = "Ha! Now there's a paladin who gets it. Renzik'll send word when the back door needs a front.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dd_lescovar_renzik", when = { killed = { name = "Lescovar" } },
          text = "Renzik heard you were in the garden when Lescovar made his last mistake, and Renzik doesn't hear things by accident. That was clean work, friend, and Renzik's been known to remember the names of people who do clean work." },
        { id = "dd_defias_renzik", when = { killed = { name = "Defias", min = 100 } },
          text = "Renzik's been reading the reports, and a lot of red bandanas stopped breathing with your name somewhere nearby. SI:7 likes that, though officially SI:7 doesn't like anything." },

        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin, huh? Renzik don't usually get the shiny ones, but Renzik ain't complainin', so long as you don't preach at him, 'cause sermons ain't in the budget." },
        { id = "h_default", key = true,
          text = "Name's Renzik, pal, and people call him the Shiv, second to the boss here at SI:7. Renzik don't like people much, but he likes bein' the guy they gotta be polite to, and that's worth more than the wages." },
        { id = "h_si7", tags = { "news" }, when = { questActive = TODO_QUEST("SI:7") },
          text = "So you wanna work for us? Good, but first you gotta not die, 'cause a dead recruit's a total loss on Renzik's books, so go see Lucius in Redridge. He'll teach you the parts that keep you breathin'." },
        { id = "h_redridge", when = { questActive = TODO_QUEST("Redridge Rendezvous") },
          text = "Lucius is a pro, kid, so do what he says, how he says it. Don't improvise, 'cause improvisers end up in rivers, and Renzik don't get a refund on 'em." },
        { id = "h_shakedown", when = { questActive = TODO_QUEST("Kingly Shakedown") },
          text = "Some people forget who they owe, so remind 'em, and Renzik means the whole balance, interest and all. Politely, if they're polite, and the other way if they ain't." },
        { id = "h_shaw", when = { heardLine = "shaw.h_default" },
          text = "Talked to the boss, huh? He don't say much, so Renzik says the rest and bills the crown for both, and that's the arrangement." },
        { id = "h_erion", tags = { "news" }, when = { questActive = TODO_QUEST("Erion's Behest") },
          text = "Long trip from Darnassus, huh? Erion says you're good, pal, but Erion ain't the one signin' your pay, so Renzik decides what good means around here." },
        { id = "h_priest", when = { class = "PRIEST" },
          text = "Holy robes, in SI:7? Now Renzik's seen everything, so are you here to bless the knives or confess to somethin'? Either way, pal, Renzik's takin' notes." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage, in SI:7? Renzik don't like mages, pal, 'cause they make everything glow, and every agent who glows is an agent Renzik's gotta pay to replace." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior, huh? You're about as quiet as a dropped anvil, pal, but at least you don't pretend otherwise, and Renzik respects honest merchandise." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter, huh? Renzik knows your type, kid: you sit in a bush six hours waitin' for one shot, and Renzik respects a guy who knows what his time's worth." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid in SI:7! Renzik's heard your people turn into cats and sneak about, which is a real valuable skill, so Renzik wants to know who's payin' you and how much." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "Renzik sees ash on your cuffs, pal, and Renzik wonders if you know SI:7 keeps a file on every one who comes up from the Lamb, paid for by the crown." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Renzik sees a dwarf with totems, and Renzik thinks a shaman might be worth somethin' to SI:7, if the shaman can keep quiet. Quiet's the expensive part, chum." },
      },
      again = {
        { id = "h_again", text = "Renzik's got a schedule, pal, and every minute you stand there is a minute nobody's payin' him for." },
        { id = "h_again2", text = "Talk, chum, 'cause Renzik's always listenin', and listenin' is half of what the crown pays him for." },
        { id = "h_again3", text = "Still here, pal? Renzik likes a customer who knows what he wants, so ask, and ask quick, 'cause the next guy in line pays better." },
      },
      choices = {
        { text = "Why do you talk about yourself like that?", next = "third" },
        { text = "A goblin in SI:7?", next = "goblin" },
        { text = "I'd wager SI:7's rogues come from all over.", next = "recruits" },
        { text = "Train me.", next = "BUSINESS", when = { class = "ROGUE" } },
        { text = "Bless the knives, then?", next = "bless", when = { class = "PRIEST" } },
        { text = "Has SI:7 ever worked with a mage?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "I doubt SI:7 has work for a warrior, Renzik.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Do you ever use hunters for SI:7 jobs, Renzik?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Does SI:7 have any use for a paladin, Renzik?", next = "xapala", when = { class = "PALADIN" } },
        { text = "A druid who prowls as a cat could be useful, Renzik.", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "So SI:7 keeps a file on me, Renzik.", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "What would SI:7 want with a shaman, Renzik?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "I'll go.", next = "END" },
      },
    },
    third = {
      big = true,
      lines = {
        { id = "t_default", text = "Renzik's a reputation, pal, and a reputation's an asset. Me, I'm just a goblin in a back room, but Renzik is the guy nobody wants to meet in an alley, and an asset like that's gotta be fed." },
      },
      choices = {
        { text = "Then I'll stay out of Renzik's alleys.", next = "BACK", fx = { affinity = 2 } },
        { text = "Does anyone know the real you?", next = "third_real" },
      },
    },
    third_real = {
      lines = { { id = "tr_default", text = "The boss, maybe. That's one more than Renzik likes and one less than Renzik admits, so don't go sellin' that to nobody, pal." } },
      choices = { { text = "Your secret's safe.", next = "BACK", fx = { affinity = 1 } } },
    },
    goblin = {
      lines = { { id = "g_default", text = "Sure, and think about it, pal: what happens when a goblin walks into Orgrimmar? Nothin', 'cause nobody looks twice at a goblin who looks like he's sellin' somethin', and you just try that with a human." } },
      choices = {
        { text = "A goblin working for Stormwind seems odd.", next = "goblin_why" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    goblin_why = {
      lines = { { id = "gw_default", text = "Pay's good, pal, and folks here gotta be polite to me, which no trade prince ever threw in on a contract. Back home a goblin's feared or ignored, but here Renzik gets called sir, and Renzik likes sir." } },
      choices = { { text = "Sir it is.", next = "BACK", fx = { affinity = 2, trait = { witty = 1 } } } },
    },
    recruits = {
      lines = { { id = "re_default", text = "Everywhere, pal, 'cause talent's a market like any other. Erion sends night elves from Darnassus, and Hulfdan in Ironforge sends dwarves, him bein' an old friend of Renzik's, and every last one of 'em goes through Lucius first." } },
      choices = {
        { text = "Who's Lucius?", next = "recruits_lucius" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    recruits_lucius = {
      lines = { { id = "rl_default", text = "He works the Lakeshire docks lookin' like a layabout, and he is a layabout, but he's also the best teacher of not-dyin' Renzik ever paid for, and Renzik's seen what dyin' costs." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    bless = {
      lines = { { id = "b_default", text = "Ha! Go on, then, 'cause Renzik's knives could use the luck, and luck's the one thing the quartermaster don't stock. Just don't tell the boss; he thinks luck's for amateurs." } },
      choices = { { text = "Blessed. Something else.", next = "BACK", fx = { affinity = 2 } } },
    },
  },

  topics = {
    si7 = { { id = "tp_si7", text = "SI:7 is the finest outfit in Stormwind, and Renzik is the finest blade in it, after the boss. Renzik doesn't say that to brag, only to inform." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay is where Renzik learned his trade, and where he learned that everything's for sale, including loyalty. Renzik found something better to sell himself to, and he's never looked back." } },
    steamwheedle = { { id = "tp_steamwheedle", text = "The Steamwheedle Cartel would sell their grandmothers if the price was right, and Renzik knows because he's met their grandmothers. Renzik prefers working for a kingdom, because kingdoms pay on time, mostly." } },
    ravenholdt = { { id = "tp_ravenholdt", text = "Ravenholdt is a manor in the Alterac foothills full of people who think they're better than SI:7. Renzik has been invited, and Renzik declined, because Renzik doesn't need to be told he's good." } },
    the_stockade = { { id = "tp_the_stockade", text = "The Stockade's riot is a mess, and Renzik could clean it up in an evening if the boss would only let him. The boss says wait, so Renzik waits, and sharpens things." } },
    deadmines = { { id = "tp_deadmines", text = "VanCleef's down in the Moonbrook mines with a ship and an army of masons, and Renzik's been in there once. Renzik came out, which is the important part of that story." } },
    background = { { id = "tp_bg", text = "Renzik's past is Renzik's business, pal, and Renzik's present is SI:7, so that's all you get, and you didn't even have to pay for it." } },
    advice = { { id = "tp_ad", text = "Never trust a guy who says he's got nothin' to hide, 'cause everybody's carryin' somethin' off the books. The honest ones just know it." } },
    defias = { { id = "tp_defias", text = "That's SI:7's business, which means none of yours, pal, unless you want it to be, and then you talk to Renzik and Renzik names the terms." } },
    _none = { { id = "tp_none", text = "Renzik don't know, pal, and if Renzik don't know it, it ain't worth the price of askin'." } },
  },
}

P:NPC {
  key = "samuelson", id = TODO_NPC("Major Samuelson"), name = "Major Samuelson",
  bible = "bibles/city4.md", role = "guard", tier = "quest",
  communities = { "stormwind" }, temper = { "curt" }, values = { "dutiful" },
  prejudice = { class = "WARLOCK", amount = 13, why = "Guards a boy king; treats any demon-caller near the throne as a threat to be watched." },
  notices = { "soldier", "lock_shadow" },
  impression = {
    first = "He expects visitors to know exactly where they are standing.",
    third = "{name} met Major Samuelson, captain of the guard in Stormwind Keep, a man of few words and fewer exceptions.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You've come and gone from this hall without trouble, and I've noted it. You may approach, and with my thanks for your conduct." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "This is the King's throne room. Conduct yourself accordingly, and keep your hands where my guards can see them." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "You'll not set one foot nearer the king with that stink on you. Speak from there, and keep your hands at your sides." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "A demon-caller in the throne room, with the king still a boy. If anything of yours so much as twitches, my guards will put you down." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You've come and gone from this hall without trouble, and I've noted it. You're still not welcome near the throne." },
    { id = "g_throne", text = "This is the King's throne room. Conduct yourself accordingly." },
  },

  notice = {
    { id = "n_soldier", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You carry yourself like you've been drilled. Good. Too many come in here like they're entering a tavern." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The torches by the throne dimmed when you came up the steps, and they don't do that for anyone else who walks into this Keep. You'll keep your hands where I can see them and your business brief." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "There is a rule against anything I don't understand in the hall. You are welcome; your totems are not. That's all you need to know." } },
      choices = {
        { text = "The hall has its rules. I'll respect them.", next = "BACK", reply = "Good. That's all I ask of anyone in this hall.", fx = { align = { order = 1 } } },
        { text = "Rules for the sake of rules make poor guards, Major.", next = "BACK", reply = "Rules that keep a boy king alive make the best guards there are. Mind yours.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Nobody is trusted in the Keep, and you least of all, because I've read the histories of what the Guardian Medivh's meddling brought down on this city. You'll stand where you're told and speak when you're spoken to, and you'll do it without anything at your heel." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Nobody is trusted in the Keep, and you least of all, because you've walked a demon past three of my guards as if the histories of Medivh's meddling meant nothing. Send it away this instant, and then you'll stand where you're told and speak when you're spoken to." },
      },
      choices = {
        { text = "Understood, Major. I'll keep my hands in sight.", next = "BACK", reply = "Good. Keep them there, and we'll get along.", fx = { align = { order = 1 } } },
        { text = "Your reports tell half of it, Major.", next = "BACK", reply = "Then I'll read the other half too, and I'll keep both eyes on you while I do.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, Major.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "It does, and it's forbidden the same as any fireball, because I don't care whether the magic comes from a book or a goddess. You walked in on two legs and you'll leave on them." } },
      choices = {
        { text = "The king's hall has its laws, Major, and I'll keep them.", next = "BACK", reply = "Thank you. That's all the Major asks.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "My shape is my own, Major, not a spell for you to forbid.", next = "BACK", reply = "Then keep it outside the throne room, and we'll both be satisfied.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Every day, and more so since the king vanished on the road to Theramore, because a boy on a throne is an easy target. Lady Prestor tells me the court is quite safe, and I keep my men exactly where they are regardless." } },
      choices = {
        { text = "Vigilance is right, Major. The king's safety comes first.", next = "BACK", reply = "It does. Every man in this hall knows it.", fx = { align = { order = 1 } } },
        { text = "No guard stops a blade that's patient enough, Major.", next = "BACK", reply = "That's why I'm patient too. Keep your thoughts on that to yourself.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Could you tell a parlour trick from an attack in the half a heartbeat you'd get? I can't, and neither can my men. The Regent agreed with me and Lady Prestor agreed with the Regent, so it's the rule, and it'll stay one." } },
      choices = {
        { text = "A sensible rule, Major, and I'll keep to it.", next = "BACK", reply = "Good. The Regent will appreciate it, and so will I.", fx = { align = { order = 1 } } },
        { text = "Rules like that make a court weaker, not safer.", next = "BACK", reply = "Weaker, perhaps, but alive. I'll take that trade.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "On the walls, at night, when the lamps don't reach the harbor road. A hunter on the battlements sees what my guards miss, though I'd not say that in front of them." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "On the walls, at night, when the lamps don't reach the harbor road. Your {pet} will stay out of the throne room, but it can sit by the gate. It looks better behaved than some of the nobles." },
      },
      choices = {
        { text = "I'll keep to your rules, Major. The Keep deserves order.", next = "BACK", reply = "Good. The Keep is orderly because people like you keep it so.", fx = { align = { order = 1 } } },
        { text = "My pet goes where I go, Major. That's the bargain.", next = "BACK", reply = "Your pet waits at the gate, and you'll wait beside it. That's my bargain.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Before every change of the watch, though the men would never say so aloud. The king himself is missing, so if a prayer helps them stand a little straighter, I won't forbid it." } },
      choices = {
        { text = "Faith keeps a guard steady, Major. Let them pray.", next = "BACK", reply = "I'd never stop them. Half my night shift says a prayer at the gate before they take the torch, and they stand straighter for it.", fx = { align = { light = 1 } } },
        { text = "Discipline keeps a guard steady. Prayer is for afterwards.", next = "BACK", reply = "After is often too late. I'll let them do both.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "I guard the throne room, and the young king sits in it, so yes, near enough. Highlord Fordragon is a paladin like you, and I'll serve him to the end, but I sleep better knowing the Keep's doors are mine." } },
      choices = {
        { text = "Order in the Keep keeps the kingdom safe. Your work matters.", next = "BACK", reply = "Thank you. Most paladins I meet don't see it that way.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A paladin answers to the Light, Major, not to court rules.", next = "BACK", reply = "And the Light answers to the Regent in this room. I'd keep that in mind.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest. Bishop DeLavey keeps his place near the throne, and I'll thank you to keep your voice low on the way to him." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin. You'll stand where you're told in the throne room, {class}, the same as anyone, Silver Hand or not." },
        { id = "h_default", key = true,
          text = "Major Samuelson, captain of the guard in the Keep. I keep the throne room orderly and the people in it safe. That's all you need to know." },
        { id = "h_farren", when = { heardLine = "farren.h_default" },
          text = "Orinelle? I trained him. He's a good officer who thinks he's wasted in Southshore, and he isn't, but don't tell him I said so." },
        { id = "h_reassign", tags = { "news" }, when = { questActive = TODO_QUEST("Reassignment") },
          text = "Orinelle's asking to come home again. Tell him his request has been received. Tell him nothing else." },
        { id = "h_priest", when = { class = "PRIEST" },
          text = "Clergy approach the court through Bishop DeLavey in the Petitioner's Chamber, not through me, and certainly not today." },
        { id = "h_guard", when = { origin = "human_city_guard" },
          text = "I remember you from the Trade District rolls; you were one of the few recruits who could stand a whole night watch without leaning on the lamp-post. Don't lean on anything in here, either." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "I've a guard at every pillar in this room for a reason, so whatever you're thinking of doing, my guards have already thought of it." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "No spells in the throne room. The last mage who thought to show off for the young king spent a night in the guardroom." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter, in the Keep. Your animal stays by the door, and you'll keep your bow unstrung while you're in the throne room." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid in the throne room. You'll keep whatever shape you walked in with, because a bear before the king is not something my guards are paid to handle." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "You've the cellar's smell on you. You'll leave whatever follows you at the doors of the Keep, and you'll keep your hands where my guards can see them." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "I know exactly what you are, and I don't care who vouched for you. Stand where my guards can see you and keep that creature out of this hall." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You again. You've given my guards no cause yet, so you may speak, but you'll do it from right where you stand." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman in the throne room. Behave as though you know where you are standing, and keep your spirits outside the hall." },
      },
      again = {
        { id = "h_again", text = "Anything else? Briefly." },
        { id = "h_again2", text = "Yes?" },
      },
      choices = {
        { text = "You never seem to leave the throne room.", next = "leave" },
        { text = "You must guard more than the throne.", next = "guard" },
        { text = "I'd like to conduct myself properly here.", next = "conduct" },
        { text = "Lieutenant Orinelle speaks of you.", next = "farren",
          when = { any = { { heardLine = "farren.h_default" }, { questActive = TODO_QUEST("Reassignment") } } } },
        { text = "The Keep guard could use another warrior, Major.", next = "warrior", when = { class = "WARRIOR" } },
        { text = "Do you worry about assassins in the throne room?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Why are spells forbidden in the throne room?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Does the Keep guard ever need a hunter's eye, Major?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Does the Keep's guard ever ask for prayers, Major?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Do you guard the young king yourself, Major?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Does changing shape count as spellwork in the throne room, Major?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Am I not trusted in the Keep, Major?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Is there a rule against spirits in the hall, Major?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "I'll go.", next = "END" },
      },
    },
    guard = {
      lines = { { id = "g2_default", text = "The Regent, the young King and the court: everyone who stands in this room, whether I'd choose to guard them or not." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    leave = {
      lines = {
        { id = "l_watch", text = "Rarely. The boy king needs every sword in this room while his father is missing. I'll rest when King Varian comes home." },
      },
      choices = {
        { text = "I hope that's soon.", next = "BACK", fx = { affinity = 1 } },
        { text = "Do you think he will?", next = "leave_varian" },
      },
    },
    leave_varian = {
      lines = { { id = "lv_default", text = "A guard who answers that in this room is a fool. I keep the room ready, and that's my answer." } },
      choices = {
        { text = "A ready room is answer enough for me.", next = "BACK", reply = "Good. Then you know where you're standing, and so do I.", fx = { align = { order = 1 } } },
        { text = "A guard who won't answer is hiding something.", next = "BACK", reply = "Everyone in this room is hiding something. My job is to make sure it isn't a knife.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    conduct = {
      lines = { { id = "co_default", text = "Speak when spoken to. Keep your hands where the guard can see them. Bow to the King, then the Regent, in that order." } },
      choices = {
        { text = "Does everyone follow that order?", next = "conduct_court" },
        { text = "Understood.", next = "BACK", reply = "Good. Carry on.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll bow to whoever I please.", next = "BACK", reply = "Then bow outside the Keep, and quickly. You'll not stay long in here otherwise.", fx = { align = { order = -1 } } },
      },
    },
    conduct_court = {
      lines = { { id = "cc_default", text = "Some of the court forget it. You won't. I notice who forgets, and I don't forget who forgets." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    farren = {
      lines = { { id = "fa_default", text = "Orinelle is a good officer who thinks Southshore is beneath him. His reports are excellent, which is exactly why he's still there." } },
      choices = {
        { text = "You could bring him home.", next = "farren_review" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    farren_review = {
      lines = { { id = "fr_default", text = "I review assignments next month, and he'll hear when he hears. If you see him, he heard none of this from you." } },
      choices = { { text = "Not a word.", next = "BACK", fx = { affinity = 1 } } },
    },
    warrior = {
      lines = { { id = "warrior_l", text = "The Keep guard is chosen, not recruited, and chosen from men who've stood the Watch for years. You'd do more good in Redridge than standing beside me looking at tapestries." } },
      choices = {
        { text = "Guarding the king matters more than Redridge.", next = "BACK", reply = "It does, and that's why we choose carefully. Serve the Watch for a few years, and come back.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Then Redridge it is. The tapestries can guard themselves.", next = "BACK", reply = "Good. Redridge needs you more than the tapestries ever will.", fx = { align = { order = -1 } } },
      },
    },
  },

  topics = {
    bolvar = { { id = "tp_bolvar", text = "The Highlord holds the throne for the boy king, and I hold the throne room for the Highlord. That's all you need to know about the chain of command." } },
    varian = { { id = "tp_varian", text = "I stood in this hall the day the King left for Theramore, and I'll stand here the day he returns. Until then, I keep the room as he'd want it kept." } },
    prestor = { { id = "tp_prestor", text = "Lady Prestor is the Regent's most trusted adviser, and she's never once broken the protocols of this room. I wish I could say the same for most of the nobles." } },
    valley_of_heroes = { { id = "tp_valley_of_heroes", text = "Visitors to the throne room pass beneath the Valley of Heroes, and I expect them to arrive with that in mind. Many don't, and I correct them, politely." } },
    background = { { id = "tp_bg", text = "Captain of the guard, and before that, a guard. That's all the background this room needs." } },
    advice = { { id = "tp_ad", text = "Stand straight in the Keep. People decide who you are from the doorway." } },
    _none = { { id = "tp_none", text = "That's not my concern; my concern is this room." } },
  },
}

P:NPC {
  key = "thomas_miller", id = TODO_NPC("Thomas Miller"), name = "Thomas Miller",
  bible = "bibles/city4.md", role = "vendor", tier = "service",
  communities = { "stormwind" }, temper = { "cheerful" }, values = { "hardworking" },
  notices = { "hunger", "lock_shadow" },

  barks = {
    { id = "b_bread", text = "Bread! Hot from the oven, or near enough!" },
    { id = "b_loaf", text = "A loaf for the road, a loaf for the pocket, a loaf for later!" },
  },
  impression = {
    first = "He presses a roll into your hand before you know you're hungry.",
    third = "{name} met Thomas Miller, the Trade District's walking baker, whose basket always wins the argument with his feet.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's my regular! I set a warm loaf aside this morning, hoping you'd come by." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. The bread's on the board and the price is on the bread, so take it or leave it." },
    { id = "g_bread", text = "Bread, friend? Best price in the Trade District, and I'll stand behind every crust." },
  },

  notice = {
    { id = "n_hungry", cat = "hunger", when = { durability = { max = 0.25 } },
      text = "You look like you haven't eaten since Goldshire. Have a roll, go on, and then buy six." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "My bread went flat in the basket the moment you stepped up, and I've baked long enough to know a cold draught when it costs me. You've a shadow that sits on you like a damp cellar, friend, and dough hates that." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Better than any almanac, though it complains about everything. Maybe your spirits and my foot are kin, eh?" } },
      choices = {
        { text = "A baker who sells yesterday's loaf as fresh ought to be shamed.", next = "BACK", reply = "Too right, friend, and that's why I bake before the bells every morning.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "If nobody can tell it's stale, it's as good as fresh.", next = "BACK", reply = "Spoken like the fellow at the other end of the street, and I'll thank you not to buy from him.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "I'd take your kindness over any almanac, Thomas.", next = "BACK", reply = "You're very kind, friend, and my foot agrees. It's grumbling about the rain already.", fx = { align = { light = 1 } } },
        { text = "Your foot's a fine prophet. Charge for it.", next = "BACK", reply = "Charge for it? Light, my wife would love that, but my customers would never believe a word.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "A fair bit, because the folk from the Lamb come up hungry and pale and buy six rolls at once, and I never ask what kept them below so long. I sell to the Cathedral at noon and the Lamb at dusk, and I'm fairly sure I'm the only man in the city who does both." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "A fair bit, because the folk from the Lamb come up hungry and pale and buy six rolls at once, though none has brought the thing along to stare at my loaves. I sell to the Cathedral at noon and the Lamb at dusk, and if yours keeps breathing on the crust, I'll not be selling these to either." },
      },
      choices = {
        { text = "Then I'll pay for my roll and keep your secret.", next = "BACK", reply = "Thank you, friend. Some secrets taste better with butter.", fx = { align = { honor = 1 } } },
        { text = "Six rolls? I'll take them, and pay you next time.", next = "BACK", reply = "Next time, is it? That's what the last one said, friend, and the one before. Still, take them.", fx = { align = { honor = -1 } } },
        { text = "Let me take this another way, Thomas.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Something with berries in it, and I'd charge the same as for anything else. My foot says walk faster and my wife says sell more, so if you like it, tell your friends in the Park." } },
      choices = {
        { text = "I'll tell them. A city should feed everyone who walks it.", next = "BACK", reply = "Bless you, friend. Tell them Thomas's rolls are worth the walk.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "My friends gather their own food, Thomas. They don't need your rolls.", next = "BACK", reply = "Of course, friend, but if they ever change their minds, the berry rolls are fresh at dawn.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "A few a day, mostly to canal children, and I've stopped chasing them because my feet won't take it. I count it as charity, and I tell myself the Light keeps a tally." } },
      choices = {
        { text = "That's a good heart, Thomas. Let them eat.", next = "BACK", reply = "Thank you, friend. The Light's been kind to me, so I'll be kind to them.", fx = { align = { light = 1 } } },
        { text = "Chase them down, because theft is theft, even of bread.", next = "BACK", reply = "My feet won't take it, friend, and neither will my heart. Let the Light judge them.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Not much, because it's dry as parchment and tastes of nothing, and folk come back to mine within the week. Still, every time I see a mage pull a loaf from the air, my feet ache a little more." } },
      choices = {
        { text = "A good trade is worth keeping, even when magic is easier.", next = "BACK", reply = "I keep telling myself so, friend, every time a mage conjures a loaf.", fx = { align = { order = 1 } } },
        { text = "If magic does the job better, the trade should change.", next = "BACK", reply = "Maybe it will, friend, but not before my foot gives out. Good bread doesn't conjure.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "All the time, because the Barracks cooks bake like they're punishing someone. I sell soldiers my hard-crust rolls by the dozen, and I like to think I've kept more warriors fighting than any priest." } },
      choices = {
        { text = "Good bread keeps an army marching. I'll take a dozen.", next = "BACK", reply = "Ha! A soldier after my own heart. A dozen hard-crusts, coming right up.", fx = { align = { order = 1 } } },
        { text = "I'd rather fight hungry than carry bread around.", next = "BACK", reply = "A rumbling belly's an awful noise in a quiet ambush, friend.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Now and then a hunter swaps me a brace of rabbits for a basket of rolls, and my wife makes the best pie in the Trade District from them. Never let it be said the bakers and hunters of Stormwind don't look after each other." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Now and then a hunter swaps me a brace of rabbits for a basket of rolls, and my wife makes the best pie in the Trade District from them. Your {pet} has been sniffing my basket since you walked up. I'll pretend I didn't see it, just this once." },
      },
      choices = {
        { text = "A fair swap between working folk. I like that.", next = "BACK", reply = "So do I, friend, and my wife's pies prove it. Bring me rabbits anytime.", fx = { align = { honor = 1 } } },
        { text = "I'll buy my bread with coin. Rabbits are for me.", next = "BACK", reply = "Fair enough, friend. Coin's welcome too, and it doesn't need skinning.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Every morning there's a basket for the orphans and another for the poor at the steps, and the Cathedral pays when it can. My foot says I shouldn't walk that far, but the children are always waiting, so the foot loses again." } },
      choices = {
        { text = "That's holy work, Thomas, and the children are lucky.", next = "BACK", reply = "So am I, to have bread to give them. Some weeks the ovens barely manage it. Thank you, friend.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "You'll ruin yourself giving it away. Charge them full price.", next = "BACK", reply = "Maybe I will, friend, but there's worse ways to go broke. My wife says the same, only louder.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Dozens a day, friend, and most of them heading out to Westfall or Redridge. I used to sell to the same faces every week, but now half of them buy once and I never see them again." } },
      choices = {
        { text = "Then I'll make sure some of them come home.", next = "BACK", reply = "Would you? Then I'll bake extra for when they do. Light keep them all.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "That's a soldier's lot. They knew it when they signed.", next = "BACK", reply = "They knew, I suppose, but knowing doesn't make it lighter. I'll keep baking.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dd_grown_tmiller", when = { metBefore = true, levelsSince = { min = 10 } },
          text = "Well, look at you, all grown up and bristling with steel since the last time I put a roll in your hand! You'll still have one, mind, because heroes need bread the same as anyone." },

        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest! Here, take a roll, because you look like you've been up with the sick, and the sick never let anyone eat." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin! Take a roll for your march, {class}, because a hero on an empty stomach is only a hungry {g:man|woman} in armour." },
        { id = "h_default", text = "Thomas Miller, baker. I walk the Trade District from dawn to dusk with a basket, and my feet hate me but my customers love me, so it evens out." },
        { id = "h_foot", when = { metBefore = true }, text = "My left foot's been talking to me all morning, telling me to sit down, but my basket says keep walking, and the basket wins." },
        { id = "h_night", when = { timeOfDay = "night" }, text = "These are the last loaves of the day, a bit squashed, but they taste the same, mostly." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "Mind your hands near the basket, friend, because a roll that walks off without paying is a roll I've baked for nothing." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage! Don't you go conjuring bread in front of me, because I've been baking since before dawn and it's bad for a baker's spirits." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior! You'll be wanting a loaf that doesn't crumble in a pack, and I've got just the one, baked hard enough to use as a shield." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter! You'll be living on what you catch, I suppose, but take a loaf anyway; venison's lonely without bread." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid! You'll be wanting something wholesome, I expect, because your people look at my sweet rolls as if they'd done something wrong." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "You've the look of someone who's been below the Lamb all night! Would your little friend like a roll? No? Well, you'll have one, then, because you look half-starved." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Here, have a roll. A shaman needs bread like anyone else. My left foot says rain's coming; maybe your spirits would agree." },
      },
      again = {
        { id = "h_again", text = "Something else, friend? Walk with me; I can't stop." },
        { id = "h_again2", text = "Another question? Ask while I've crusts left." },
      },
      choices = {
        { text = "Show me your bread.", next = "BUSINESS" },
        { text = "You could open a shop instead.", next = "shop" },
        { text = "Flour is dear these days, I hear.", next = "flour" },
        { text = "My family grew wheat in Westfall.", next = "westfall", when = { origin = "human_westfall_farmhand" } },
        { text = "Do many rolls walk off without paying?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Does conjured bread hurt your trade, Thomas?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Soldiers must buy plenty of bread from you, Thomas.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Hunters must trade with you now and then, Thomas.", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Do you ever bake for the Cathedral, Thomas?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Do many soldiers buy bread from you, Thomas?", next = "xapala", when = { class = "PALADIN" } },
        { text = "What would you bake for someone who lives on berries, Thomas?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Does the Lamb's cellar crowd buy much bread, Thomas?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Does your foot really tell the weather, Thomas?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Not hungry.", next = "END" },
      },
    },
    shop = {
      lines = { { id = "s_default", text = "A shop waits for customers. A basket goes and finds them. Besides, the rent in this city would make a dwarf weep." } },
      choices = { { text = "Ha! Now, something else I wanted to ask.", next = "BACK", fx = { affinity = 1 } } },
    },
    flour = {
      lines = { { id = "f_default", text = "It is, and it comes from Elwynn's mills these days. Half the bread in this city was Westfall wheat once, but not since the farms went.",
        fx = { learn = { "westfall" } } } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    westfall = {
      lines = { { id = "w_default", text = "Did they? Then I've likely baked your family's work, because it was the best wheat there was. I'd give you a roll for it, if my margins let me, but they don't." } },
      choices = { { text = "I'll buy one, then.", next = "BUSINESS", fx = { affinity = 2 } }, { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
  },

  topics = {
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "I sold bread at the Darkmoon Faire one summer, and I walked so far my left foot went on strike for a week. Never again, I said, and I say that about every faire, and I go to every faire." } },
    deadmines = { { id = "tp_deadmines", text = "The Defias are hiding in the mines under Moonbrook, and they're eating Westfall's bread that should be in my basket. I'd walk there and tell them so, but my foot says no." } },
    holy_light = { { id = "tp_holy_light", text = "I say a little prayer every morning for my left foot, and the Light has yet to answer. Bishop Farthing says the Light works in mysterious ways, and I say it works slowly." } },
    valley_of_heroes = { { id = "tp_valley_of_heroes", text = "I start my rounds at the Valley of Heroes every morning, because the guards there are always hungry. They buy more rolls than the rest of the city put together." } },
    background = { { id = "tp_bg", text = "A baker with a basket and two bad feet. If there's more to me, it's flour." } },
    advice = { { id = "tp_ad", text = "Never leave Stormwind without bread in your pack. The road's full of things that want to eat you, and you'll want to eat first." } },
    _none = { { id = "tp_none", text = "I only know bread, friend. And which streets have the best customers." } },
  },
}
