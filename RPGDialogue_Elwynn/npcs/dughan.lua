-- Marshal Dughan, Goldshire. Voice: bibles/dughan.md
-- Agenda: keep Goldshire calm with too few guards, so he plays the Defias down.
local P = RPGDialogueAPI:Pack("rpgd.elwynn")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "dughan", id = TODO_NPC("Marshal Dughan"), name = "Marshal Dughan",
  bible = "bibles/dughan.md", role = "questgiver", tier = "major",
  communities = { "goldshire" }, temper = { "proud" }, values = { "stern", "brave" }, likesTone = "polite",
  prejudice = { class = "WARLOCK", amount = 12, why = "Second War veteran who saw what the Horde's warlocks did to men on the line; leaves the inn cellar alone on orders, not by choice." },
  notices = { "reputation", "bounty", "lock_shards", "lock_steed" },
  impression = {
    first = "He looks at me like one more pair of hands.",
    third = "{name} met Marshal Dughan, who keeps Goldshire standing on stubbornness and very little sleep.",
  },

  greetings = {
    { id = "hum_g1", when = { race = "Human" }, priority = 5,
      text = "Stormwind born, by the look of you, so I'll spare you the speech I give the foreigners. You know what this county's been through, and I'll expect you to carry yourself like it." },
    { id = "g_nelf", when = { race = "NightElf" }, priority = 5,
      text = "A kaldorei, in Goldshire. Your people were a long while finding their way to the Alliance, so you'll forgive an old soldier if he's slow finding his way to a welcome." },
    { id = "g_nelf_soft", when = { race = "NightElf", npcFlagBefore = "dughan_nelf_soft" }, priority = 10,
      text = "Ah, the night elf who set me straight. I've told the story at the Lion's Pride twice now, and I only got it wrong the once." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "Don't think I don't know what you are, or where you sleep, under the Lion's Pride. I'm told to leave that cellar alone, so I will, but don't mistake an order for a welcome." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "In the Second War I saw what the Horde's warlocks did to the men on the line. You'll forgive me if I keep my hand near my sword while we talk." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You've done right by Goldshire, and I've counted every time. I still don't like what follows you, and I'll still be watching it." },
    { id = "g_op_peace_against", when = { gossip = { topic = "peace", stance = "against" } }, text = "Farley tells me you'd never make peace with the orcs. Good, keep that, but save it for the orcs, and not for every Defias in a scarf." },
    { id = "g_op_varian_dead", when = { opinion = { topic = "varian", stance = "dead" } }, text = "Ah, it's you. I'll ask you again not to tell my farmers the king is dead; they've enough to frighten them with the gnolls." },
    { id = "g_desk", text = "Make it quick, friend; I've half of Elwynn on this desk." },
    { id = "g_liked", when = { townStanding = { town = "goldshire", min = 30 } }, text = "Good to see you, and I mean it. Don't let it go to your head." },
    { id = "g_distrust", when = { townStanding = { town = "goldshire", max = -20 } }, text = "Keep your hands where my guards can see them, and we'll get along." },
    { id = "g_mine", when = { questActive = TODO_QUEST("The Fargodeep Mine") }, text = "The Fargodeep Mine won't scout itself, friend." },
    { id = "g_away", when = { away = 14 }, text = "You left {away} ago, and the pile on this desk hasn't shrunk an inch since. Pull up a chair, friend." },
    { id = "g_away_long", when = { away = { min = 30, levels = 5 } }, text = "Look at you, back after {away} and walking like a veteran. I sent a greenhorn out of this town, and I'll take back whatever this is gladly." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "When I first sent you after kobolds, you could barely hold that blade straight. Now I'd put you on my roster before half my guards." },
    { id = "g_word_intim", when = { word = "intimidated" }, text = "One of my guards says you've been leaning on folk in Goldshire. I'll have no bullying in my town, whatever good you've done me." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Word from Goldshire says you've been pitching in, and folk have noticed. Take a number like everyone else, but take my thanks first." },
  },

  notice = {
    { id = "n_bounty", cat = "bounty", place = "before", when = { questReady = TODO_QUEST("WANTED: \"Hogger\"") },
      text = "Is that what I think it is? Put it on the desk, slowly, because I want the guards to see it." },
    { id = "n_town_hero", cat = "reputation", when = { townStanding = { town = "goldshire", min = 55 } },
      text = "The Lion's Pride wants to buy you a drink and the farmers out east want to name a pig after you, and I've told them both to wait." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 10 } },
      text = "How many of those purple stones are you carrying? My guards count them like contraband when your sort come through, and I'd like to know whose souls I'm letting into Goldshire before I let them in." },
    { id = "n_lock_steed", cat = "lock_steed", when = { aura = { 5784, 23161 } },
      text = "Get that horse off my road before it sets the hedges alight, because I've already had one report of scorched hoofprints on the Goldshire road and I'm not writing a second. Stormwind's stables don't breed beasts with burning feet, so I won't ask where you got it." },
  },

  start = "hello",
  nodes = {
    dd_mcbride = {
      lines = {
        { id = "dd_mcbride_a", text = "For a while, aye, and that's all any of us win out here. They breed in the mines faster than we can count them, and Fargodeep and Jasperlode are both crawling, so the work you did up the hill is the same work waiting for you down here." },
      },
      choices = {
        { text = "Then put me to it. I'd rather finish the job.", next = "dd_mcbride_2", fx = { align = { order = 1 } }, reply = "I'll put you to it gladly, because there's precious few others left to ask." },
        { text = "Seal the mines and let the kobolds rot inside.", next = "dd_mcbride_2", fx = { align = { order = -1, light = -1 } }, reply = "Seal them with what, and with whose hands? I haven't the men to dig the kobolds out, let alone wall them in." },
        { text = "Where have all the soldiers gone?", next = "dd_mcbride_2" },
      },
    },
    dd_mcbride_2 = {
      lines = {
        { id = "dd_mcbride_2a", text = "Count the soldiers in Goldshire sometime; it won't take you long. The army's gone to the borders, the Stonemasons' money went with it, and what's left is me and a handful of guards stretched across half of Elwynn, so people like you are the difference." },
      },
      choices = { { text = "Understood, Marshal. Something else.", next = "BACK" } },
    },

    op_varian = {
      lines = {
        { id = "op_varian_a", text = "Officially, the crown expects His Majesty's return any day, and I've said so to every frightened farmer who's asked. Unofficially, I'm a sergeant at heart, and sergeants want to know what the man beside them believes. So what do you believe?" },
      },
      choices = {
        { text = "He's alive. A king like Varian doesn't simply vanish.", next = "op_varian_1", fx = { opinion = { varian = "alive" }, align = { light = 1 }, affinity = 1 } },
        { text = "He's dead, Marshal, and the court is lying to keep order.", next = "op_varian_2", fx = { opinion = { varian = "dead", stormwind = "abandoned_its_own" }, align = { light = -1 }, trait = { blunt = 1 } } },
        { text = "Alive or not, the boy needs good men around him now.", next = "op_varian_3", fx = { opinion = { varian = "unknown", bolvar = "trusted" }, align = { order = 1 }, trait = { practical = 1 } } },
        { text = "Someone at court wanted him gone. I'd look there first.", next = "op_varian_4", fx = { opinion = { varian = "betrayed", prestor = "distrust" }, trait = { skeptical = 1 } } },
        { text = "That's above my station, Marshal.", next = "BACK" },
      },
    },
    op_varian_1 = {
      lines = { { id = "op_varian_r1", text = "I'd like to think so, and I'd like it in writing from someone who knows. Until then I'll keep his peace for him, the same as if he were coming home tomorrow." } },
      choices = { { text = "I'd like to talk about something else, Marshal.", next = "BACK" } },
    },
    op_varian_2 = {
      lines = { { id = "op_varian_r2", text = "Lower your voice in my office. You may be right, and that's exactly why it shouldn't be said where Remy can hear it and sell it by supper." } },
      choices = { { text = "Let me ask you about something else, Marshal.", next = "BACK" } },
    },
    op_varian_3 = {
      lines = { { id = "op_varian_r3", text = "That's a soldier's answer, and the one I'd have given. Highlord Bolvar's a good man, and Goldshire will hold for the boy whether his father comes home or not." } },
      choices = { { text = "I have another question for you, Marshal.", next = "BACK" } },
    },
    op_varian_4 = {
      lines = { { id = "op_varian_r4", text = "That's the kind of thought that gets a marshal posted to the Burning Steppes. I didn't hear it, and you didn't say it, and we'll both sleep better." } },
      choices = { { text = "Let me ask you about something else, Marshal.", next = "BACK" } },
    },
    xpt_dughan = {
      big = true,
      lines = { { id = "xpt_dughan_default", text = "Name me a barracks with men to spare, and I'll march there myself. Stormwind's soldiers are guarding Stormwind, and the rest are in Redridge, on the road to Lakeshire or watching the Stockade. So I've a handful of guards and whatever good-hearted adventurers wander through, and you'd be surprised how far that goes." } },
      choices = {
        { text = "The Crown should do its duty and garrison Elwynn properly.", next = "BACK", reply = "I've written as much to Stormwind more times than I can count. The answer's always the same, so I make do with you.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Folk like us do the job better than any garrison.", next = "BACK", reply = "Some days I'd agree with you, and some days I'd rather have a dozen men who follow orders. Today you're what I've got.", fx = { align = { order = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xcl_stocks = {
      big = true,
      lines = { { id = "xcl_stocks_default", text = "Some of them will, when their sentences run out, because a cell never cured a hungry man of stealing. I've a handful of guards for a whole county, and I'd sooner folk believed the Defias are a nuisance than a war, since a frightened town is harder to keep than an angry one." } },
      choices = {
        { text = "People have a right to the truth, Marshal, frightened or not.", next = "BACK", reply = "If I had men enough to face it, I'd tell them. Until then I'll keep the town planting.", fx = { align = { honor = 1 } } },
        { text = "Keep them calm, Marshal. A little quiet is worth a little lying.", next = "BACK", reply = "It's not lying, friend, it's keeping the peace with what I've got. I'll thank you not to call it that in the street.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "What becomes of a thief after the Stockade, Marshal?", next = "xcl_stocks2" },
      },
    },
    xcl_stocks2 = {
      lines = { { id = "xcl_stocks2_default", text = "Most come home to Goldshire with nothing, and the Brotherhood is waiting with a meal and a mask, so I see the same faces twice. I can't feed them all, so I watch them, and I hope the Light does better with the rest than I can." } },
      choices = {
        { text = "Then I'll keep an eye on them too, Marshal.", next = "BACK" },
      },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I trust anyone who kills gnolls and kobolds and doesn't loot the dead. Show me that, and I'll not care what you talk to at night." } },
      choices = {
        { text = "I'll follow your orders, Marshal, and earn that trust.", next = "BACK", reply = "Good, that's all I ask. Check the board by the door and we'll see how you do.", fx = { align = { order = 1 } } },
        { text = "I'll fight my way, Marshal. Judge me by results.", next = "BACK", reply = "Results I'll take, but I'll still want to know how you got them. My town, my rules.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Fargodeep and Jasperlode are crawling with kobolds, and a fireball clears a tunnel faster than any sword I've got. Clear the mine mouths for me and I'll worry about the paperwork afterwards." } },
      choices = {
        { text = "Put me on your roster, Marshal. I'll follow your orders.", next = "BACK", reply = "Glad to have you. You'll find the roster by the door. Fargodeep first, if you please.", fx = { align = { order = 1 } } },
        { text = "I'll clear the mines my own way, roster or no roster.", next = "BACK", reply = "Clear them however you like, so long as the farmers can go back to work. I'll do the paperwork.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Someone in Stormwind with more braid on his shoulders than me decided you're useful, that's how. With the king missing and half my guards marched off, I've no men spare to argue, so I'll leave it alone so long as nothing comes up those stairs that didn't go down them." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Orders, from someone in Stormwind with more braid than me who decided you're useful. With the king missing and half my guards marched off, I've no men spare to argue. I see you've brought one of your creatures up those stairs already, so keep it at your heel in my town hall and we'll get along." },
      },
      choices = {
        { text = "Nothing will come up those stairs while I'm down there.", next = "BACK", reply = "That's all I ask, and I'll hold you to it. My guards have enough to worry about.", fx = { align = { light = 1 } } },
        { text = "What happens below those stairs is my business, Marshal, not the Guard's.", next = "BACK", reply = "It becomes the Guard's business the moment it comes up those stairs. Remember that.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "Some, aye, if they'd stay off the roads, but the wolves have been bold this year, and I've farmers to look after." } },
      choices = {
        { text = "The farmers come first. I'll help.", next = "BACK", reply = "The farmers will be glad of it. The wolves are thickest by the river.", fx = { align = { order = 1 } } },
        { text = "The wolves were here before the farmers.", next = "BACK", reply = "The wolves were, I'll grant you, but the farmers are the ones paying taxes. I'll keep the wolves thin and the families fed.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Too many, and fewer than I feared, and all of them too young for it. The army's away and the gnolls know it, so I send farm boys to do soldiers' work, and then I write to their mothers." } },
      choices = {
        { text = "Let me help you write those letters, Marshal.", next = "BACK", reply = "That's kind of you, and I'll take you up on it. The words don't come easy any more.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Soldiers die, Marshal. That's what the uniform is for.", next = "BACK", reply = "You've never had to write the letter, I can tell. I'll thank you to keep that to yourself.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else, Marshal.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Westbrook, if you ask me, where Deputy Rainer's holding the border with what's left after the kingdom sent its soldiers abroad. Or Hogger's camp, if you're feeling bold, though bold is how most of the names on my notices got there." } },
      choices = {
        { text = "I'll go where you send me, Marshal. That's the oath.", next = "BACK", reply = "Good. Westbrook first, and mind Hogger's lot on the way.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll go where the Light leads me, not where you point.", next = "BACK", reply = "Then I hope the Light leads you to Westbrook, because that's where you're needed. Go well.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else, Marshal.", next = "BACK" },
      },
    },
    xalt_dughan = {
      big = true,
      lines = { { id = "xalt_dughan_default", text = "{alt}, a {altrace} {altclass}, came through Goldshire green as grass and left Hogger's pack a good deal thinner and a fair name at the Lion's Pride. Whether you're kin or only a likeness, you've a reputation to live up to on this road." } },
      choices = {
        { text = "I'll make my own name, Marshal, not borrow one.", next = "BACK", reply = "I'll be glad to see it. A name you earn yourself is worth ten borrowed ones.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "If the likeness gets me better work, I'll take it.", next = "BACK", reply = "Fair enough; I'll not stop you. But you'll have to earn it all the same once you're here.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else, Marshal.", next = "BACK" },
      },
    },
    dg_nelf = {
      lines = {
        { id = "dgn_default", key = true,
          text = "I'd want to know who trained them. I fought the Horde from Lordaeron to Blackrock Spire and buried friends all along the way. I never saw a night elf on the line, and that still weighs on me." },
        { id = "dgn_default_more", once = true, when = { heardLine = "dughan.dgn_default" },
          text = "I'd still have my doubts about a night elf on watch. I spent the Second War looking down the road for help, and their people were nowhere to be seen." },
        { id = "dgn_dwarf", when = { race = "Dwarf" },
          text = "Your folk and mine held the passes of Khaz Modan together in the Second War, so you'll understand me. In all those years I never once saw a night elf on the line, and that still sits badly with me." },
      },
      choices = {
        { text = "They didn't know the Horde existed, Marshal. Different continent.", next = "dg_nelf_2" },
        { text = "Where were they when Elwynn burned?", next = "dg_nelf_2" },
      },
    },
    dg_nelf_2 = {
      big = true,
      lines = {
        { id = "dgn2_default",
          text = "That's what the envoys say, and I suppose it's true, since nobody sailed to Kalimdor before Lady Proudmoore did. But they had ten thousand years behind their trees to look about them, and now the city fawns over Darnassus while I've six guards for a whole county." },
      },
      choices = {
        { text = "They fought the Legion at Hyjal. That's debt enough.", next = "BACK",
          reply = "Maybe so, and I'll grant they fought something worse than orcs. I only wish they'd fought a little of it closer to Goldshire.",
          fx = { align = { honor = 1 }, opinion = { night_elves = "respect" } } },
        { text = "You're right. They joined when it suited them.", next = "BACK",
          reply = "Don't say it too loudly in the city, because the House of Nobles is very fond of their envoys this year. But aye, that's how it looks from a desk in Goldshire.",
          fx = { align = { honor = -1 }, opinion = { night_elves = "distrust" } } },
        { text = "What would you have them do now, Marshal?", next = "dg_nelf_3" },
      },
    },
    dg_nelf_3 = {
      lines = {
        { id = "dgn3_default",
          text = "Send a few of those Sentinels down to the Redridge line for a season and let them see what we've been holding. I'd stand a round at the Lion's Pride for the first one who came, and I'd mean it." },
      },
      choices = {
        { text = "I'll hold you to that round. Something else.", next = "BACK" },
        { text = "Good day, Marshal.", next = "END" },
      },
    },
    dg_xnelf = {
      lines = {
        { id = "dgx_default", key = true,
          text = "I don't, and I'll not insult you by pretending otherwise. While my company buried men from Lordaeron to the Redridge hills, your people were asleep under their trees, and the first I heard of you was a herald telling me we were allies now." },
      },
      choices = {
        { text = "We bled at Hyjal for your world too, Marshal.", next = "BACK",
          reply = "So the envoys tell us, and I've no reason to doubt them. Hyjal's a long way from Goldshire, but I'll mind my tongue about it.",
          fx = { align = { honor = 1 } } },
        { text = "Then don't look to my people for friendship, Marshal.", next = "BACK",
          reply = "I wasn't then, and I'll not start now. Do your work and keep the peace, and you'll get fair dealing from me, if nothing warmer.",
          fx = { align = { honor = -1 }, affinity = -1 } },
        { text = "Judge me by what I do for Goldshire, not my people.", tag = "Persuade", next = "dg_xnelf_soft",
          check = { pass = { any = { { disposition = { min = 60 } }, { questDone = TODO_QUEST("WANTED: \"Hogger\"") }, { townStanding = { town = "goldshire", min = 30 } } } } },
          fail = { next = "dg_xnelf_fail", fx = { affinity = -1 } } },
      },
    },
    dg_xnelf_soft = {
      lines = {
        { id = "dgxs_default", key = true, fx = { npcFlag = { set = { "dughan_nelf_soft" } } },
          text = "That's a soldier's answer, and I've no reply to it but the honest one. You've done more for this county than most of the men Stormwind sends me, so I'll judge you by that and keep my grudge for the envoys." },
      },
      choices = {
        { text = "That's all I ask, Marshal.", next = "BACK", fx = { affinity = 2 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    dg_xnelf_fail = {
      lines = {
        { id = "dgxf_default", text = "Fine words, and I've heard the envoys say them in better cloth. Take a few jobs off that board by the door, and we'll see what they weigh." },
      },
      choices = {
        { text = "Then I'll take a job. Something else.", next = "BACK" },
        { text = "Good day, Marshal.", next = "END" },
      },
    },
    dg_nsoft = {
      lines = {
        { id = "dgns_default", text = "You're tall enough to hit the rafters. I've told it twice and got the battle of Hyjal right the second time. Guard Thomas wants to know if your people sleep for years on end, so I told him to ask you himself." },
      },
      choices = {
        { text = "Tell Thomas only the druids do. Something else.", next = "BACK", fx = { affinity = 1 } },
        { text = "Good day, Marshal.", next = "END" },
      },
    },
    hu_war = {
      lines = {
        { id = "hum_war", key = true,
          text = "Then they'll have told you Elwynn burned once, every field of it from the Abbey to the river, and that Stormwind itself fell to the Horde. I was a young footman when we sailed north to Lordaeron with what was left of us, and I came home to rebuild a county I hardly knew." },
      },
      choices = {
        { text = "Lordaeron took us in then. Now Lordaeron's gone.", next = "hu_war2" },
        { text = "What was it like, coming home?", next = "hu_war_home" },
        { text = "I'd like to talk about something else, Marshal.", next = "BACK" },
      },
    },
    hu_war_home = {
      lines = {
        { id = "hum_warhome",
          text = "Like walking into your own house after the bailiffs have been, with every stone where it was and nothing where it ought to be. We built it back with Lordaeron's gold and our own backs, and some of the men who did the building are in Westfall now with masks on." },
      },
      choices = {
        { text = "Lordaeron paid for it, and now Lordaeron's gone.", next = "hu_war2" },
        { text = "I have another question for you, Marshal.", next = "BACK" },
      },
    },
    hu_war2 = {
      big = true,
      lines = {
        { id = "hum_war2",
          text = "Lordaeron took us in when we'd nothing but what we fled in, and now its people come south with even less, and there are folk in the city who spit at them for it. That shames me more than any Defias, friend, because we were the refugees once, and we've forgotten it in a single generation." },
      },
      choices = {
        { text = "We owe them what Lordaeron gave us. It's that simple.", next = "BACK",
          reply = "Aye, it is, and I'd thank you to say it at the Lion's Pride, where it might do some good. The ones who need to hear it drink there.",
          fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Our own come first. The city can't feed the whole north.", next = "BACK",
          reply = "I've heard that said in finer coats than yours, and maybe the sums agree with you. I'll only say the sums didn't feed me in Lordaeron, and somebody's kindness did.",
          fx = { align = { light = -1 } } },
        { text = "Does anyone in Goldshire still remember it?", next = "hu_war3" },
      },
    },
    hu_war3 = {
      lines = {
        { id = "hum_war3",
          text = "The older farmers do, the ones who've raised their barns twice, and Remy does, though he tells it three different ways before supper. The young ones only know the war as a story, and I suppose that was the point of winning it." },
      },
      choices = {
        { text = "Then someone has to keep telling it. Something else.", next = "BACK" },
        { text = "Good day, Marshal.", next = "END" },
      },
    },
    hu_selfcrit = {
      lines = {
        { id = "hum_self", key = true,
          text = "The worst? No, but we've a gift for forgetting, and that's nearly as bad. The city that left the Stonemasons unpaid is the same city that cheers when I send a Defias to the Stockade, and it's our city, friend, yours and mine." },
      },
      choices = {
        { text = "Then we mend it from the inside. That's our duty.", next = "BACK",
          reply = "Duty's a good word, and I've built my life on it, but mind it doesn't turn into a speech. Mend it one farm at a time, the way Stoutmantle does in Westfall.",
          fx = { align = { order = 1 } } },
        { text = "Duty to that city? It never kept its duty to us.", next = "BACK",
          reply = "Careful, now, because that's how every Defias I've ever caught began his story. I'll grant you half of it, and I'll keep the other half for the magistrate.",
          fx = { align = { order = -1 } } },
        { text = "Do you ever think the Defias have a point?", next = "hu_selfcrit2" },
      },
    },
    hu_selfcrit2 = {
      lines = {
        { id = "hum_self2",
          text = "On a bad night, when the reports come in from Westfall, I think a mason who builds a city ought to be paid for it, and I'll not apologise for thinking so. Then I read what they did to the farms out there, and the thought goes out like a candle." },
      },
      choices = {
        { text = "I'd like to talk about something else, Marshal.", next = "BACK" },
        { text = "Good day, Marshal.", next = "END" },
      },
    },
    hu_what = {
      lines = {
        { id = "hum_what", key = true,
          text = "Stubbornness, mostly. We've short lives and long memories, and we'll rebuild a burned town on the same spot three times because our grandfathers are buried under it, and I don't say that's wise, but I've never met anything that could stop it." },
      },
      choices = {
        { text = "And what are your people bad at, Marshal?", next = "hu_what2" },
        { text = "Can we turn to something else, Marshal?", next = "BACK" },
      },
    },
    hu_what2 = {
      lines = {
        { id = "hum_what2",
          text = "Keeping the promises we make in good years, I'd say. Ask a Westfall farmer what a royal promise is worth these days, and you'll learn more about us than I'd like you to." },
      },
      choices = {
        { text = "That's an honest answer. Something else.", next = "BACK" },
        { text = "Good day, Marshal.", next = "END" },
      },
    },
    voice_watch = {
      rotating = true,
      lines = {
        { id = "voice_watch_ask", narr = "The marshal steadies a bent brass pin with the tip of his thumbnail.",
          text = "Two families have asked for a guard tonight. One saw a bandit's red scarf in the trees, and the other won't say a word in front of the children. I've one man to send." },
      },
      choices = {
        { text = "Send him to the quiet house. I know that sort of silence.", next = "BACK",
          reply = "So do I. I was halfway through asking the father a second time when I saw his little girl watching his mouth.",
          fx = { affinity = 1, trait = { kind = 1 }, npcFlag = { set = { "dughan_watch", "dughan_watch_children" } } } },
        { text = "Let the bandits settle in at the first farm. Then grab the whole lot.", next = "BACK",
          reply = "And if they're comfortable enough to go inside? You can set a snare with your own family in it if you like.",
          fx = { affinity = -1, trait = { cruel = 1 }, npcFlag = { set = { "dughan_watch", "dughan_watch_bait" } } } },
        { text = "You've got two men, Marshal. Give me the pin and buckle your sword on.", next = "BACK",
          reply = "You can put that pin right back. I know the way to both farms, and I can still do up my own belt.",
          fx = { affinity = 1, trait = { stern = 1 }, npcFlag = { set = { "dughan_watch", "dughan_watch_marshal" } } } },
        { text = "I'd look for a boot print before I sent anyone chasing scarves.", next = "BACK", when = { class = "HUNTER" },
          reply = "Then you'll appreciate this. The boy who saw it says the same branch was red the day before, in the same wind.",
          fx = { affinity = 1, trait = { cautious = 1 }, npcFlag = { set = { "dughan_watch", "dughan_watch_trail" } } } },
        { text = "[Back]", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "voice_watch_children", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "dughan_watch_children" },
          text = "The little girl let our man in by the dairy door. She'd put a stool up against the latch so she could reach." },
        { id = "voice_watch_bait", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "dughan_watch_bait" },
          text = "That family slept in the barn. I've had your little plan going through my head every time I pass it." },
        { id = "voice_watch_marshal", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "dughan_watch_marshal" },
          text = "Farley says I walked past his door at dawn with straw in my hair. One word from you and you're on stable duty." },
        { id = "voice_watch_trail", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "dughan_watch_trail" },
          text = "I sent a tracker round by daylight. That scarf had been tied to a branch to frighten birds off the peas." },
        { id = "hum_h1", when = { race = "Human" },
          text = "Our own folk don't need Goldshire explained to them, and that's a mercy, because I've no time to explain it. Tell me what you need, and tell me straight, the way we do in Elwynn." },
        { id = "h_nelf", when = { race = "NightElf" },
          text = "Kaldorei don't often come down the Goldshire road, and the ones who do look at our fields as if we'd skinned something. Say your business, and I'll try to be fair about it." },
        { id = "dd_kobolds_mcbride", when = { questDone = TODO_QUEST("Kobold Camp Cleanup") },
          text = "Marshal McBride's report came down from Northshire with your name in it, which is rare, because McBride doesn't name recruits unless he means to remember them. The kobold camps are quieter, he says, and that's one less worry on my desk." },
        { id = "dd_defias_dughan", when = { questDone = TODO_QUEST("Bounty on Garrick Padfoot") },
          text = "Deputy Willem tells me Garrick Padfoot won't be lurking by the Abbey vineyards any longer. That's good work, and the Defias who are left will think twice before they gather that close to Northshire." },

        { id = "h_alt_kin", when = { alt = { kin = true }, metBefore = false },
          text = "You've the look of {alt}, a {altclass} who cleared a fair few gnolls off the Goldshire road for me. Same family, I'd guess, and if you work half as hard I'll be glad to see you." },
        { id = "h_alt_higher", when = { alt = { higher = true }, metBefore = true }, cooldown = "5d",
          text = "Word from the city is that {alt}, who once took my bounties the way you do, is off fighting in places I've only seen on maps. Goldshire breeds them hardy, it seems, so keep at it." },
        { id = "h_pt_dughan", tags = { "news" }, when = { party = true },
          text = "Ah, a proper party. Good, because I've been sending lone farmhands after the gnolls for weeks and I'm running out of farmhands, so if you and your friends have a spare afternoon, Elwynn has a spare gnoll or two." },
        { id = "h_cl_stocks", tags = { "news" }, when = { cleared = "The Stockade", faction = "Alliance" },
          text = "I sent a good many of Goldshire's thieves to that Stockade, so I'm glad to hear you've put the riot down. Keep the tale short at the inn, if you would, because Elwynn has enough nerves about the Defias as it is." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "You heal? Good, because Priestess Josetta upstairs at the inn could use someone to share the wounded with, and my men keep finding new ways to get hurt." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Paladin, you're in my office. If you've come to tell me the Light's on my side, I'll take it, but I'd sooner have your hammer on the west road." },
        { id = "h_default", text = "Marshal Dughan. If you've a complaint, take a number. If you've a sword, take a job." },
        { id = "h_from_mcbride", key = true, tags = { "news" }, when = { questRecent = { TODO_QUEST("Report to Goldshire"), days = 2 } },
          text = "Marshal McBride's papers from Northshire, then. He speaks well of you, which is rare, so don't make a liar of him." },
        { id = "q_hogger_before", when = { questBefore = TODO_QUEST("WANTED: \"Hogger\""), band = "Greenhorn" },
          text = "You've seen the poster for Hogger, then, the big gnoll in the southwest woods. Don't go after him alone at your size, because he's sent better back on a cart." },
        { id = "q_hogger_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("WANTED: \"Hogger\""), days = 3 } },
          text = "Hogger's claw, on my desk! Goldshire will drink to you tonight, and I'll pretend not to notice.",
          fx = { standing = { goldshire = 10 }, expose = "hogger_unbeatable" } },
        { id = "q_hogger_later", when = { questLater = { TODO_QUEST("WANTED: \"Hogger\""), days = 7 } },
          text = "The gnolls have gone quiet since Hogger, too quiet for my liking. They're choosing a new leader, mark me." },
        { id = "q_fargodeep", when = { questActive = TODO_QUEST("The Fargodeep Mine") },
          text = "There are kobolds in the tunnels at Fargodeep. Count them and come back, and don't try to fight all of them." },
        { id = "q_concerns", when = { questActive = TODO_QUEST("Further Concerns") },
          text = "Remy's tale of murlocs, then. I'd have laughed, but Guard Thomas hasn't sent word from the bridge in days." },
        { id = "q_concerns_later", tags = { "news" }, when = { questDone = TODO_QUEST("Further Concerns"), heardClaim = "murlocs_in_elwynn" },
          text = "So there are murlocs, and Remy was right. Don't tell him I said so, or he'll repeat it until the Light takes us all.",
          fx = { expose = "murlocs_in_elwynn" } },
        { id = "lie_hogger", tags = { "news" }, once = true, priority = 10, when = { lieCaught = "player_killed_hogger" },
          text = "Farley's telling the whole inn you killed Hogger, which is strange, because there's no claw on my desk.",
          fx = { standing = { goldshire = -6 }, npcFlag = { set = { "caught_lying" } } } },
        { id = "h_standing_low", when = { townStanding = { town = "goldshire", max = -20 } },
          text = "I hear things about you, and none of them good. Give me a reason to stop hearing them." },
        { id = "h_skyborne", when = { race = "Skyborne" },
          text = "One of the sky elves. Stormwind's calling your people friends now, and I'll take all the friends I can get. Keep the peace in my town and we'll get along fine." },
        { id = "q_jasperlode", when = { questActive = TODO_QUEST("The Jasperlode Mine") },
          text = "Jasperlode's further out: east along the road to the Tower of Azora, then north into the foothills. Scout it, but don't try to clear it." },
        { id = "q_jasperlode_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("The Jasperlode Mine"), days = 2 } },
          text = "Kobolds in Jasperlode too, and every report's worse than the last. Thank you for it anyway; I'd sooner know." },
        { id = "q_manhunt", tags = { "news" }, when = { questRecent = { TODO_QUEST("Manhunt"), days = 3 } },
          text = "The Collector won't be collecting again, but that ring bothers me. Why does a thief in a pumpkin patch carry a Stonemasons' Guild ring?",
          fx = { learn = { "the_collector", "defias" } } },
        { id = "h_veteran", when = { minLevel = 20, metBefore = true },
          text = "Look who's back. You carried Marshal McBride's papers to this desk once. Now half my reports have your name in them." },
        { id = "h_warm", when = { disposition = { min = 70 } },
          text = "Ah, you. Pull up that crate, because you're one of the few people who walks into this office and makes my day shorter instead of longer." },
        { id = "h_cold", when = { disposition = { max = 34 } },
          text = "I've a desk full of trouble already, and I'm told some of it has your name on it. What do you want?" },
        { id = "h_woodsman", when = { origin = "human_eastvale_woodsman" },
          text = "An Eastvale woodsman with a bow on his back instead of an axe. Marshal Haggard says you lot can track a wolf across bare rock, so I've a gnoll problem you might like." },
        { id = "h_druidcl", when = { class = "DRUID" },
          text = "A druid in Goldshire! We've wolves and kobolds and murlocs to spare, so if you've a way of turning them, I'd hear it." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "I've no blessed idea where to put a mage on the duty roster. The Guard's stretched across the whole of Elwynn and I'll take any help that can throw fire." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "You'll be from the cellar under the Lion's Pride, I expect, which I've been told isn't there and which I'm told to leave alone. Keep your voice down in my square." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "A warlock in my square, out in the daylight. Say your business plainly, and then go back down to that cellar where I don't have to look at you." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "Back in Goldshire, I see. I've stopped reaching for my sword when you walk in, which is more than I can say for the rest of that cellar's lot." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman, in Goldshire. Light's sake, the last shamans I saw were burning farms for the Horde, but I need hands, and yours look steady." },
      },
      again = {
        { id = "voice_watch_again", text = "Stand to this side, will you? You're casting a shadow over the east road." },
        { id = "h_again", text = "Out with it; the desk isn't getting any emptier." },
        { id = "h_again2", text = "Next, and quickly, now." },
        { id = "h_again3", when = { townStanding = { town = "goldshire", min = 30 } }, text = "Go on; for you, I've a minute more." },
        { id = "h_tone_polite", when = { chance = 0.5, tone = "polite" }, text = "Manners, and in this office! Most folk bang on the desk and shout, so you've earned a minute more than they get." },
        { id = "h_tone_blunt", when = { chance = 0.5, tone = "blunt" }, text = "You've a short way of talking, friend. I'll answer, but I earned this rank the hard way, and a 'Marshal' now and then wouldn't hurt." },
      },
      choices = {
        { text = "Marshal, why keep moving that pin between two farms on your map?", next = "voice_watch",
          when = { ["not"] = { npcFlag = "dughan_watch" } } },
        { text = { normal = "McBride's kobolds won't trouble Northshire for a while, Marshal.",
                 polite = "If it pleases you, Marshal, McBride's kobolds won't trouble Northshire for a while.",
                 blunt = "McBride's kobolds won't trouble Northshire for a while." }, next = "dd_mcbride", when = { questDone = TODO_QUEST("Kobold Camp Cleanup") } },

        { text = { normal = "Some of the beasts could surely be left alone.",
                 polite = "With respect, Marshal, some of the beasts could surely be left alone.",
                 blunt = "Some of those beasts should be left alone." }, next = "druid_q", when = { class = "DRUID" } },
        { text = { normal = "Any work for me?",
                 polite = "Would you have any work for me, Marshal?",
                 blunt = "Got work?" }, next = "BUSINESS" },
        { text = { normal = "What about the Defias?",
                 polite = "If I may ask, Marshal, what about the Defias?",
                 blunt = "What about the Defias, then?" }, next = "defias" },
        { text = { normal = "McBride says someone is training them.",
                 polite = "Forgive me, Marshal, but McBride says someone is training them.",
                 blunt = "McBride says they're being trained." }, next = "confront",
          when = { any = { { heardLine = "mcbride.d_default" }, { heardClaim = "defias_trained" } } } },
        { text = { normal = "Tell me about Hogger.",
                 polite = "Would you tell me about Hogger, Marshal?",
                 blunt = "Tell me about Hogger, then." }, next = "hogger", when = { questBefore = TODO_QUEST("WANTED: \"Hogger\"") } },
        { text = { normal = "How bad is Elwynn, really?",
                 polite = "If I may ask, Marshal, how bad is Elwynn, really?",
                 blunt = "How bad is it out there?" }, next = "threats" },
        { text = { normal = "Goldshire seems short of soldiers.",
                 polite = "With respect, Marshal, Goldshire seems short of soldiers.",
                 blunt = "You're short of soldiers." }, next = "army" },
        { text = { normal = "Tell me about yourself, Marshal.",
                 polite = "Would you tell me a little about yourself, Marshal?",
                 blunt = "Tell me about yourself." }, next = "dg_self" },
        { text = { normal = "I'm from Westfall. Nobody came for us.",
                 polite = "I'm from Westfall, Marshal, and I'm sorry to say nobody came for us.",
                 blunt = "I'm from Westfall, and nobody came for us." }, next = "farmhand", when = { origin = "human_westfall_farmhand" } },
        { text = { normal = "My family has a name in the city.",
                 polite = "My family has a name in the city, Marshal, for what it's worth.",
                 blunt = "My family has a name in the city." }, next = "noble", when = { origin = "human_minor_noble" } },
        { text = { normal = "I could say words for the footmen you lost.",
                 polite = "If you'd allow it, Marshal, I could say words for your lost footmen.",
                 blunt = "I can say words for your dead footmen." }, next = "footmen", when = { class = "PRIEST", questDone = TODO_QUEST("Discover Rolf's Fate") } },
        { text = { normal = "I've a sword, Marshal. You said take a job.",
                 polite = "I've a sword, Marshal, and I'd be glad to take a job.",
                 blunt = "I've a sword. Give me a job." }, next = "warrior", when = { class = "WARRIOR" } },
        { text = { normal = "I can track Hogger's gnolls for you.",
                 polite = "I'd be glad to track Hogger's gnolls for you, Marshal.",
                 blunt = "I can track Hogger's gnolls." }, next = "hunter", when = { class = "HUNTER" } },
        { text = { normal = "The Defias move like trained thieves, Marshal.",
                 polite = "If I may say, Marshal, the Defias move like trained thieves.",
                 blunt = "The Defias move like trained thieves." }, next = "rogue", when = { class = "ROGUE" } },
        { text = { normal = "Do dwarves turn up in Goldshire much, Marshal?",
                 polite = "If ye don't mind my asking, Marshal, do dwarves come to Goldshire much?",
                 blunt = "Do dwarves turn up here much?" }, next = "dwarf", when = { race = "Dwarf" } },
        { text = { normal = "Where could a mage be of use to you, Marshal?",
                 polite = "How might a mage be of use to you, Marshal?",
                 blunt = "Where do you want a mage?" }, next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = { normal = "Why would you leave the cellar alone, Marshal?",
                 polite = "If I may ask, Marshal, why would you leave the cellar alone?",
                 blunt = "Why leave the cellar alone?" }, next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = { normal = "You must have lost a good many soldiers this season, Marshal.",
                 polite = "Forgive me, Marshal, but you must have lost many soldiers this season.",
                 blunt = "You've lost a lot of soldiers this season." }, next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = { normal = "Where would a paladin do the most good in Elwynn, Marshal?",
                 polite = "Where would you have a paladin serve in Elwynn, Marshal?",
                 blunt = "Where does a paladin do the most good here?" }, next = "xapala", when = { class = "PALADIN" } },
        { text = { normal = "You don't seem to trust a shaman to fight for Goldshire.",
                 polite = "With respect, Marshal, you don't seem to trust a shaman to fight for Goldshire.",
                 blunt = "You don't trust a shaman to fight for you." }, next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = { normal = "The Stockade's quiet now, Marshal. Your prisoners won't trouble Goldshire.",
                 polite = "The Stockade's quiet now, Marshal, so your prisoners won't trouble Goldshire.",
                 blunt = "The Stockade's quiet. Your prisoners are handled." }, next = "xcl_stocks", when = { cleared = "The Stockade", faction = "Alliance" } },
        { text = { normal = "Why doesn't Stormwind send more soldiers to Goldshire?",
                 polite = "If I may ask, Marshal, why doesn't Stormwind send more soldiers here?",
                 blunt = "Why won't Stormwind send more soldiers?" }, next = "xpt_dughan", when = { party = true } },
        { text = { normal = "Who's this other one you compare me to, Marshal?",
                 polite = "Who is this other one you compare me to, if I may ask, Marshal?",
                 blunt = "Who's this other one you compare me to?" }, next = "xalt_dughan", when = { alt = true } },
        { text = "Would you trust a night elf to stand watch here?", next = "dg_nelf" },
        { text = "You don't care much for my people, Marshal.", next = "dg_xnelf", when = { race = "NightElf" } },
        { text = "How tall am I in your story at the inn now, Marshal?", next = "dg_nsoft", when = { race = "NightElf", npcFlagBefore = "dughan_nelf_soft" } },
        { text = "My family fought in the Second War too, Marshal.", next = "hu_war", when = { race = "Human" } },
        { text = "Folk say Stormwind's own are the worst of the lot, Marshal.", next = "hu_selfcrit", when = { race = "Human" } },
        { text = "What makes a human, to your mind, Marshal?", next = "hu_what", when = { race = { "Dwarf", "Gnome", "NightElf" } } },
        { text = { normal = "Good day, Marshal.",
                 polite = "Good day to you, Marshal, and thank you.",
                 blunt = "Good day." }, next = "END" },
      },
    },

    defias = {
      lines = {
        { id = "d_common_thieves", key = true,
          text = "The Defias? Common thieves with matching scarves, and Westfall's problem, mostly. Goldshire is safe.",
          fx = { hear = "defias_common_thieves", learn = { "defias" } } },
      },
      choices = {
        { text = "Glad to hear it.", next = "BACK", fx = { affinity = 1 } },
        { text = "That's not what I've seen.", next = "confront", fx = { trait = { skeptical = 1 } } },
      },
    },

    confront = {
      big = true,
      lines = {
        { id = "c_default", text = "McBride sees an army in every bandit. A panic starts with one loud voice in an inn, and I'd rather the loudest voice in this one was a calm one." },
        { id = "c_collector", when = { questDone = TODO_QUEST("The Collector") },
          text = "...Fine. Someone is paying them, and paying well, and you've seen the schedule yourself, so that stays between us.",
          fx = { expose = "defias_common_thieves" } },
        { id = "c_ring", when = { questDone = TODO_QUEST("Manhunt") },
          text = "...You found the ring, then. A Stonemasons' Guild ring on a thief who was collecting gold from my mines; I can't call that common, can I, not to you.",
          fx = { expose = "defias_common_thieves" } },
      },
      choices = {
        { text = "The town deserves to know what it's facing.", tag = "Persuade", next = "admit",
          check = { pass = { any = { { disposition = { min = 65 } }, { townStanding = { town = "goldshire", min = 30 } }, { questDone = TODO_QUEST("The Collector") } } } },
          fail = { next = "rebuff", fx = { affinity = -1 } } },
        { text = "Calm streets matter. I understand.", next = "BACK",
          fx = { align = { order = 2 }, trait = { cautious = 1 }, affinity = 1 } },
        { text = "Then you're lying to them.", next = "BACK",
          fx = { align = { honor = 2 }, affinity = -2, standing = { goldshire = -1 } } },
      },
    },
    admit = {
      lines = {
        { id = "ad_default", key = true,
          text = "You're right, and I hate that you're right: they're organized, and someone's training them, and I don't have the guards to say it out loud.",
          fx = { expose = "defias_common_thieves", hear = "defias_trained" } },
      },
      choices = {
        { text = "Then let me help.", next = "BACK", fx = { affinity = 2, standing = { goldshire = 3 }, trait = { brave = 1 } } },
        { text = "Who do you think is training them?", next = "admit_who" },
      },
    },
    admit_who = {
      lines = {
        { id = "aw_default", text = "Someone who was owed money and never got it. That's all I'll guess aloud, because a marshal who guesses aloud is a marshal who starts riots." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "defias" } } } },
    },
    rebuff = {
      lines = { { id = "rb_default", text = "I don't take lessons in keeping the peace from someone who hasn't kept any. Good day." } },
      choices = { { text = "Good day, Marshal.", next = "END" } },
    },

    hogger = {
      lines = {
        { id = "hg_default", text = "A gnoll the size of a cart horse, with the temper of two. He's been in the southwest for weeks, and he's sent every hunter home on a cart.",
          fx = { learn = { "hogger" } } },
      },
      choices = {
        { text = "I'd have thought the army would deal with him.", next = "hogger_army" },
        { text = "I'll bring you his claw.", next = "BACK", fx = { trait = { brave = 1 } } },
        { text = "Not my problem.", next = "BACK", fx = { standing = { goldshire = -1 } } },
      },
    },
    hogger_army = {
      lines = {
        { id = "ha_default", text = "The army put a bounty on him, which is what the army does when it can't spare a squad, and he's beaten every attempt to take him so far." },
      },
      choices = {
        { text = "How big is the bounty?", next = "BUSINESS", fx = { trait = { greedy = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    threats = {
      hub = true,
      lines = {
        { id = "t_default", text = "Kobolds in the mines, north and south, gnolls and thieves to the west, and Remy swears there are murlocs in the east. Pick one, and I'll tell you how bad it is." },
      },
      again = {
        { id = "t_again", text = "Another one? There's no shortage of them." },
        { id = "t_again2", text = "Which one next? They all keep me up." },
      },
      choices = {
        { text = { normal = "The mines.",
                 polite = "The mines, if you would, Marshal.",
                 blunt = "Tell me about the mines." }, next = "mines" },
        { text = { normal = "The west.",
                 polite = "The west, if you would, Marshal.",
                 blunt = "Tell me about the west." }, next = "west" },
        { text = { normal = "Murlocs, this far inland. That's hard to credit.",
                 polite = "Murlocs this far inland, Marshal? Forgive me, but that's hard to credit.",
                 blunt = "Murlocs this far inland is hard to believe." }, next = "murlocs" },
        { text = { normal = "Back to other business.",
                 polite = "If you don't mind, Marshal, back to other business.",
                 blunt = "Let's get back to other business." }, next = "hello" },
      },
    },
    mines = {
      lines = {
        { id = "m_default", text = "Fargodeep's due south, between the Stonefield and Maclure farms, and Jasperlode's past the Tower of Azora in the foothills. Northshire's mine isn't the only one with kobolds.",
          fx = { learn = { "kobolds" } } },
      },
      choices = {
        { text = "Who's working the mines now?", next = "mines_gold" },
        { text = "Another threat.", next = "BACK" },
      },
    },
    mines_gold = {
      big = true,
      lines = {
        { id = "mg_default", text = "Nobody of ours, because we haven't had our people in those mines for months, so whoever's taking gold out of them isn't working for the crown." },
        { id = "mg_schedule", when = { questDone = TODO_QUEST("The Collector") },
          text = "You saw the schedule: gold from my mines, picked up at the Brackwell pumpkin patch by this Collector. Who he collects for, I can't say.",
          fx = { learn = { "the_collector" } } },
      },
      choices = {
        { text = "The kobolds, then?", next = "BACK", fx = { learn = { "gold_dust" } } },
        { text = "Could a merchant be buying it up?", next = "mines_remy" },
      },
    },
    mines_remy = {
      lines = {
        { id = "mr_books", when = { thread = { id = "elwynn_gold", state = "soured" } },
          text = "My man spent a whole day at Remy's stall and caught him giving a widow two coppers too much. Now nobody wants to trade with a guard looking over their shoulder." },
        { id = "mr_default", text = "Remy's always dealt in what the kobolds drop, a pouch at a time, and it's legal, barely. Whoever's taking it by the shipment is another matter." },
      },
      choices = {
        { text = "Remy swears he's the only buyer. His figures might tell us more.", next = "remy_books",
          when = { thread = { id = "elwynn_gold", state = { "stirring", "unfolding" }, beat = "b1_dust" },
            ["not"] = { flag = "elwynn_remy_spared" },
            any = { { thread = { id = "elwynn_gold", beat = "b2_riders" } },
                    { thread = { id = "elwynn_gold", beat = "b3_schedule" } },
                    { thread = { id = "elwynn_gold", beat = "b_remy_talks" } } } } },
        { text = "Another threat.", next = "BACK", fx = { learn = { "gold_dust" } } },
      },
    },
    remy_books = {
      lines = {
        { id = "mr_signature", text = "I can put a guard at his elbow and have him account for every grain. By supper the whole inn will know, and by morning he'll have precious little trade. Are you willing to sign your name to that?" },
      },
      choices = {
        { text = "I'll sign. Send a guard to examine Remy's books.", next = "BACK",
          reply = "Then sign here. I'll send a man who can count, though that leaves me precious few to choose from.",
          fx = { thread = { id = "elwynn_gold", choice = "report_remy", state = "soured" } },
          journal = { first = "I signed my name under Remy's in Marshal Dughan's book.",
                      third = "{name} asked Marshal Dughan to have a guard examine Remy's books." } },
        { text = "Leave Remy out of it. The riders are worth following.", next = "BACK",
          reply = "Aye, a horse leaves a better trail than a pouch of dust. I'll have Thomas keep an eye on the eastern road.",
          fx = { thread = { id = "elwynn_gold", choice = "spare_remy" }, flag = "elwynn_remy_spared" },
          journal = { first = "I kept Remy's name out of the Marshal's book and sent the watch east.",
                      third = "{name} asked Marshal Dughan to watch the eastern road and leave Remy in peace." } },
        { text = "Give me time to think it over.", next = "BACK", reply = "Take it. Ink's cheap, but a man's good name takes a while to earn back." },
      },
    },
    west = {
      lines = {
        { id = "w_default", text = "Westbrook Garrison, on the western border, has more gnolls and thieves every week. Deputy Rainer wants soldiers, and I've none to spare, so I send him people like you." },
      },
      choices = {
        { text = "And past Westbrook? Westfall?", next = "westfall" },
        { text = "Another threat.", next = "BACK" },
      },
    },
    westfall = {
      lines = {
        { id = "wf_default", text = "It's not mine to hold. Gryan Stoutmantle holds Sentinel Hill with farmers and whatever help walks in. When you're ready, I'll send you to him.",
          fx = { learn = { "westfall", "people_militia" } } },
      },
      choices = { { text = "Another threat.", next = "BACK" } },
    },
    murlocs = {
      lines = {
        { id = "mu_default", text = "I respect Remy as a merchant, rather less as a scout. Until I get a military report of murlocs, I can't send troops east on a rumor." },
        { id = "mu_confirmed", when = { questDone = TODO_QUEST("Further Concerns") },
          text = "Guard Thomas confirmed it: murlocs have settled in the eastern streams, aggressive and cleverer than they look. Remy was right, for once.",
          fx = { learn = { "murlocs_east", "eastvale" } } },
        { id = "mu_lost", when = { questDone = TODO_QUEST("Discover Rolf's Fate") },
          text = "Rolf Hartford and Malakai Stone were two of mine, sent north along the river, and the murlocs had them before I'd believed a word of Remy's.",
          fx = { learn = { "lost_footmen" } } },
      },
      choices = {
        { text = "That wasn't your fault.", next = "BACK", when = { questDone = TODO_QUEST("Discover Rolf's Fate") }, fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Another threat.", next = "BACK" },
      },
    },

    army = {
      lines = {
        { id = "ar_default", text = "That's because the army's abroad, doing who knows what, for who knows which noble. I keep the order here with whoever's left, and whoever walks through that door." },
      },
      choices = {
        { text = "Do you think King Varian's coming back, Marshal?", next = "op_varian" },
        { text = "That sounds like a complaint, Marshal.", next = "army_politics" },
        { text = "Then I'll walk through it more often.", next = "BACK", reply = "Good. Take a number like everyone else, and I'll see you're near the front of the line.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "The nobles' wars aren't my concern, Marshal.", next = "BACK", reply = "Nor mine, friend, but Goldshire is, and I'd thank you to remember that. Off you go.", fx = { align = { order = -1 } } },
      },
    },
    army_politics = {
      lines = {
        { id = "ap_default", text = "It's a report. Politics is hard to keep track of these days, so I've stopped trying and I keep track of kobolds instead." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },

    farmhand = {
      big = true,
      lines = {
        { id = "fh_default", text = "I know. I'd nothing to send, so Westfall got nothing, and Gryan Stoutmantle holds Sentinel Hill with farmers like you. That's the truth, and I'm not proud of it.",
          fx = { learn = { "westfall" } } },
      },
      choices = {
        { text = "Then send me.", next = "BACK", reply = "I would, if I'd the authority to send anyone. Go to Westfall, then, and tell Stoutmantle Dughan said so.", fx = { affinity = 3, align = { order = 1 }, trait = { brave = 1 } } },
        { text = "I won't fight for a city that left us to starve.", next = "BACK", reply = "I'll not ask you to, and I'll not blame you. But Goldshire didn't do it to you, and I'd ask you to remember that.", fx = { align = { order = -1 } } },
        { text = "Stormwind should be ashamed.", next = "farmhand_shame" },
      },
    },
    farmhand_shame = {
      lines = {
        { id = "fs_default", text = "Some of it is, though not the part sitting at this desk. Say it in the city if you like, and say it louder than I'm allowed to." },
      },
      choices = {
        { text = "Then I'll say it, loud enough for the nobles to hear.", next = "BACK", reply = "Good. I'll be glad to hear it echo back to me. I've been whispering it for years.", fx = { align = { order = -1 }, opinion = { defias = "sympathetic" } } },
        { text = "Shouting won't feed Westfall, so I'll leave it to the city.", next = "BACK", reply = "It won't, you're right, but neither will silence. Do what you think best.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    noble = {
      lines = {
        { id = "no_default", text = "Then tell your family Goldshire would like its soldiers back, politely; I'm told that's how it's done in the city." },
      },
      choices = {
        { text = "I'll tell them.", next = "BACK", reply = "Thank you, and politely, mind. The city's prickly about tone.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'm not carrying messages for the garrison, Marshal.", next = "BACK", reply = "Understood, and I'll not press it. I'll keep asking myself, then.", fx = { align = { order = -1 } } },
        { text = "My family doesn't listen to me.", next = "noble_listen" },
      },
    },
    noble_listen = {
      lines = {
        { id = "nl_default", text = "Then we've something in common. Take a sword and be useful out here. The younger ones of good houses used to, before the city got comfortable." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { trait = { brave = 1 } } } },
    },

    footmen = {
      lines = {
        { id = "fo_default", text = "Would you? There's been no one to do it. Say them at the bridge, where Guard Thomas stands, because I'd like to think they'd want it there." },
      },
      choices = {
        { text = "I will. And one for you, Marshal.", next = "BACK", reply = "I'll take mine quietly, if you don't mind. Go to the bridge.", fx = { affinity = 3, align = { light = 2 }, trait = { pious = 1 }, standing = { goldshire = 2 } } },
        { text = "I'm no priest, Marshal, and prayers won't bring them back.", next = "BACK", reply = "No, they won't, and I'd not hoped they would. I just thought somebody should say the words.", fx = { align = { light = -2 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    warrior = {
      lines = {
        { id = "warrior_l", text = "I did, and I meant it. The posters by the door are the jobs: murlocs east, kobolds in the mines, gnolls west and Hogger worst of all, and every one of them pays in coin and in Goldshire sleeping easier." },
        { id = "warrior_guard", when = { origin = "human_city_guard" },
          text = "City Watch, weren't you, with that walk? Then you know how a posting works: the posters by the door are the jobs, and each pays in coin and in Goldshire sleeping easier." },
      },
      choices = {
        { text = "Which one's the worst?", next = "warrior_worst" },
        { text = "I'll take them in order, Marshal.", next = "BACK", reply = "You'll find me grateful at every step. Start with the murlocs.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll take whichever pays best.", next = "BACK", reply = "They all pay, friend, and Goldshire's grateful either way. Pick one and get going.", fx = { align = { order = -1 } } },
      },
    },
    warrior_worst = {
      lines = { { id = "warrior_worst_l", text = "Hogger, and don't go at him alone; I've buried two who thought a sword and a temper were enough. Bring a friend with a prayer, or come back taller." } },
      choices = { { text = "Let me ask you about something else, Marshal.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
    hunter = {
      lines = {
        { id = "hunter_l", text = "Can you, now? The Riverpaw move at night and leave the forest floor looking like a herd of pigs went through it, so any fool can follow them, and what I need is somebody who knows where they'll be tomorrow." },
        { id = "hunter_human", when = { race = "Human" },
          text = "A human with a bow and a beast; Eastvale breeds a few of you, I suppose. The Riverpaw leave a trail any fool can follow, so I need someone who can guess where they'll be tomorrow." },
      },
      choices = {
        { text = "They'll be near water. Gnolls always are.", next = "hunter2", fx = { trait = { curious = 1 } } },
        { text = "I'll find out and report back.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    hunter2 = {
      lines = { { id = "hunter2_l", text = "The river by the Brackwell farm, then, and the old camp at Forest's Edge. If you're right, I'll owe you a drink, and if you're wrong, take a number." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    rogue = {
      big = true,
      lines = { { id = "rogue_l", text = "Trained thieves are still thieves, and that's what I tell Goldshire, because a town that thinks an army's coming stops planting. You'd know how a thief moves, I suppose, so I'll ask you to keep the rest to yourself." } },
      choices = {
        { text = "Goldshire deserves the truth.", next = "BACK", reply = "One day it'll get it. But not today, and not from you, if you please.", fx = { affinity = -1, align = { honor = 2 } } },
        { text = "Keeping folk calm is wise. I'll keep quiet.", next = "BACK", reply = "I'll remember it. Goldshire sleeps better for not knowing.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "What do you really make of them?", next = "defias" },
      },
    },
    dwarf = {
      lines = { { id = "dwarf_l", text = "Now and then, on the way to the city with a cart full of Ironforge steel. They drink Farley out of ale and pay without arguing, which makes them the best guests in Elwynn." } },
      choices = {
        { text = "Any trouble with them?", next = "dwarf2" },
        { text = "Let's speak of something else, Marshal.", next = "BACK" },
      },
    },
    dwarf2 = {
      lines = { { id = "dwarf2_l", text = "Once, over a song, and the song started it. If you want work, the Jasperlode and Fargodeep mines are full of kobolds, and a dwarf knows a mine better than any footman I've got." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 1 } } },
    },

    -- 0.71.0 depth: Dughan himself (sub-hub): his past, his guards and Stormwind's answer, his neighbours, a farmers' militia, what he asks of you.
    dg_self = {
      hub = true,
      lines = {
        { id = "dxs_default", text = "About me? There's a desk, a town and not enough guards, and that's most of it. Still, you've asked civilly, and that doesn't happen often in this office, so go on." },
        { id = "dxs_warm", when = { disposition = { min = 70 } }, text = "For you I'll put the pen down, which I don't do for the Regent's couriers. Ask what you like." },
      },
      again = {
        { id = "dxs_again", text = "I've a report to sign, but it'll keep a minute. What is it?" },
        { id = "dxs_again2", text = "Be quick about it, because McBride's runner is due." },
        { id = "dxs_tone_polite", when = { chance = 0.5, tone = "polite" }, text = "You keep saying 'Marshal' as though you mean it. I'll admit I like the sound of it more than a man of my years should." },
      },
      choices = {
        { text = { normal = "How did you come to be marshal here?",
                 polite = "If I may ask, how did you come to be marshal here?",
                 blunt = "How'd you become marshal?" }, next = "dg_past" },
        { text = { normal = "You can't have many guards to spare.",
                 polite = "Forgive me, Marshal, but you can't have many guards to spare.",
                 blunt = "You've no guards to spare." }, next = "dg_guards" },
        { text = { normal = "What do you make of the other marshals?",
                 polite = "What do you make of the other marshals, if I may ask?",
                 blunt = "What about the other marshals?" }, next = "dg_others" },
        { text = { normal = "What do you need from me, Marshal?",
                 polite = "How can I be of help to you, Marshal?",
                 blunt = "What do you need from me?" }, next = "dg_ask" },
        { text = { normal = "Should Elwynn's farmers arm themselves, Marshal?",
                 polite = "Would it be wise for Elwynn's farmers to arm themselves, Marshal?",
                 blunt = "Should the farmers arm themselves?" }, next = "dg_militia" },
        { text = { normal = "I walked the Trade District for the Watch, Marshal.",
                 polite = "I walked the Trade District for the Watch, Marshal, if it helps.",
                 blunt = "I walked the Trade District for the Watch." }, next = "dg_watch", when = { origin = "human_city_guard" } },
        { text = { normal = "My family came through Goldshire on the road east.",
                 polite = "My family came through Goldshire on the road east, Marshal.",
                 blunt = "My family passed through here on the road east." }, next = "dg_road", when = { origin = "human_westfall_farmhand" } },
        { text = { normal = "My training stopped when the Silver Hand broke apart.",
                 polite = "My training stopped when the Silver Hand broke apart, Marshal, I'm sorry to say.",
                 blunt = "My training ended when the Silver Hand broke." }, next = "dg_squire", when = { origin = "human_paladin_squire" } },
        { text = { normal = "The brothers of Northshire raised me, Marshal.",
                 polite = "The good brothers of Northshire raised me, Marshal.",
                 blunt = "Northshire's brothers raised me." }, next = "dg_novice", when = { origin = "human_abbey_novice" } },
        { text = { normal = "When did you last sleep, Marshal?",
                 polite = "Forgive me, Marshal, but when did you last get some sleep?",
                 blunt = "When did you last sleep?" }, next = "dg_tired", when = { disposition = { min = 65 } } },
        { text = { normal = "Back to business.",
                 polite = "Back to business, if you would, Marshal.",
                 blunt = "Back to business." }, next = "hello" },
      },
    },

    dg_past = {
      lines = {
        { id = "dxp_default", text = "Back in the Second War I made sergeant, and when the army went abroad and somebody had to stay and mind Elwynn, they gave the job to the man with the neatest reports. I've regretted keeping neat reports ever since." },
      },
      choices = {
        { text = "And before the war?", next = "dg_past2" },
        { text = "Let's speak of something else, Marshal.", next = "BACK" },
      },
    },
    dg_past2 = {
      lines = {
        { id = "dxp2_default", text = "Goldshire born, over the smithy, and I learned my letters from the old marshal before me, who said a town runs on ledgers and lanterns. I've kept the lanterns lit and the ledgers straight, and some weeks that's all the law there is between here and Westbrook." },
      },
      choices = {
        { text = "Ledgers and lanterns. That's good advice.", next = "BACK", fx = { affinity = 1, trait = { patient = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    dg_guards = {
      lines = {
        { id = "dxg_default", text = "Fewer than you'd guess and more than Stormwind thinks I need, and that's the whole of the quarrel. I've a few men in town, Guard Thomas at the bridge and Deputy Rainer at Westbrook with a handful, so if three things go wrong on the same night, one of them waits until morning." },
      },
      choices = {
        { text = "What did Stormwind say when you asked for more?", tag = "Persuade", next = "dg_letter",
          check = { pass = { any = { { disposition = { min = 65 } }, { origin = "human_city_guard" }, { townStanding = { town = "goldshire", min = 30 } } } } },
          fail = { next = "dg_letter_no", fx = { affinity = -1 } } },
        { text = "Then count me as one more pair of hands.", next = "BACK", fx = { affinity = 2, standing = { goldshire = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    dg_letter = {
      lines = {
        { id = "dxl_default", text = "...Fine, but it doesn't leave this office. I wrote to the Keep three times this year, and the third answer came from a clerk I'd never heard of, saying the council judged Elwynn adequately garrisoned and thanking me for my diligence, and I keep it in the drawer for whenever I'm tempted to think someone's coming." },
      },
      choices = {
        { text = "Adequately garrisoned? With what?", next = "dg_letter2" },
        { text = "It stays here, Marshal. You have my word.", next = "BACK", fx = { affinity = 1, trait = { discreet = 1 } } },
      },
    },
    dg_letter2 = {
      lines = {
        { id = "dxl2_default", text = "With me and a desk, apparently, and whoever wanders through that door. I'm not a man who sees plots under every bed, I leave that to McBride, but somebody in that city has decided Elwynn can manage on promises, and I'd dearly like to know who." },
      },
      choices = {
        { text = "So would I, Marshal.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    dg_letter_no = {
      lines = {
        { id = "dxln_default", text = "What Stormwind said is between Stormwind and this desk. Take a number if you want the gossip, and you'll find the line's very long and moves very slowly." },
      },
      choices = {
        { text = "Then I'll stop asking, Marshal.", next = "BACK" },
      },
    },

    dg_others = {
      lines = {
        { id = "dxo_default", text = "McBride's a good soldier who sees an army behind every bandit, and Stoutmantle's a good soldier holding Westfall with pitchforks, and between the two of them I sometimes think I'm the only one who's noticed there's paperwork. Ask about either, if you like." },
      },
      choices = {
        { text = "What about McBride?", next = "dg_mcbride" },
        { text = "And Gryan Stoutmantle?", next = "dg_gryan" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    dg_mcbride = {
      lines = {
        { id = "dxm_default", text = "McBride and I go back to the Second War, and he's been right about the Defias more often than I'd like, which I'll deny if you repeat it. He sends me his recruits with their papers in order, and I send him back my worst news along with his own." },
      },
      choices = {
        { text = "Then why play the Defias down, Marshal?", next = "confront" },
        { text = "Let's speak of something else, Marshal.", next = "BACK" },
      },
    },
    dg_gryan = {
      lines = {
        { id = "dxgr_default", text = "Stoutmantle went to Lordaeron a farm boy and came home a knight to find Westfall in thieves' hands, and he's never once written to ask me for soldiers, because he knows I haven't any. I send him every volunteer I can spare, and I'd send more if Elwynn didn't need them too." },
      },
      choices = {
        { text = "I'm not sure he can hold.", next = "dg_gryan2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    dg_gryan2 = {
      lines = {
        { id = "dxgr2_default", text = "If anyone can, though that's not the same as yes. If Westfall falls, the Brotherhood's on my western border with nothing between them and Goldshire but Deputy Rainer and a fence, so every volunteer I send west is one I'm sending to guard this town as well." },
      },
      choices = {
        { text = "Then send me west when I'm ready.", next = "BACK", fx = { affinity = 1, learn = { "westfall", "people_militia" } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    dg_militia = {
      big = true,
      lines = {
        { id = "dxmi_default", text = "That's the very question that's been sitting on my desk a fortnight. Some of the farm families south of town want to arm their hands and ride the roads themselves, the way Stoutmantle does in Westfall, and I've to say yes or no by the month's end, so what would you tell me?" },
      },
      choices = {
        { text = "Keep the law in the Guard's hands, Marshal.", next = "BACK", reply = "My gut agrees, though my gut's never had to hold a county with six men. I'll think on it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let them arm. Folk have a right to defend their own.", next = "BACK", reply = "The other half of my gut says the same, and it's the louder half some nights. I'll weigh it before the month's out.", fx = { align = { order = -1 } } },
        { text = "What will you tell them?", next = "dg_militia2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    dg_militia2 = {
      lines = {
        { id = "dxmi2_default", text = "I'll tell them yes, so long as every man of them answers to my guard, and that anyone who rides into the Riverpaw camps on his own will be fined before the gnolls can get to him. It isn't what Stoutmantle would do, but Stoutmantle hasn't a town full of old feuds that would love an excuse to carry pitchforks." },
      },
      choices = {
        { text = "That sounds like a marshal's answer.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    dg_ask = {
      lines = {
        { id = "dxa_default", text = "I'll ask you one first, since you're in a talking mood. You've walked more of Elwynn this month than my guards have, so tell me straight: what are folk saying about Goldshire out on the roads?" },
      },
      choices = {
        { text = "That it's safe, and that's thanks to you.", next = "dg_ask2", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "That the Guard's stretched thin, and everyone knows it.", next = "dg_ask2", fx = { affinity = 1, trait = { stern = 1 } } },
        { text = "That the Defias are coming, and you won't admit it.", next = "dg_ask2", fx = { affinity = -1, trait = { skeptical = 1 } } },
        { text = "I don't repeat road gossip, Marshal.", next = "dg_ask2", fx = { trait = { discreet = 1 } } },
      },
    },
    dg_ask2 = {
      lines = {
        { id = "dxa2_default", text = "Hm. That's worth knowing, and I thank you for it, because my guards only tell me what they think I'd like to hear. What I need from you is simple: scout before you fight, report before you rest, and if you see a red bandana east of Westbrook, I want to hear it from you before I hear it at the inn." },
      },
      choices = {
        { text = "You'll hear it from me first, Marshal.", next = "BACK", fx = { affinity = 2, standing = { goldshire = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    dg_watch = {
      lines = {
        { id = "dxw_default", text = "Then you know how it works: the Trade District gets the lanterns and the halberds, and the rest of the kingdom gets a letter. Tell me, did your sergeants ever mention Elwynn without sighing?" },
      },
      choices = {
        { text = "Only to complain about the mud on the road.", next = "dg_watch2", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "Never, Marshal. The Watch only looks inward.", next = "dg_watch2", fx = { affinity = 1, trait = { stern = 1 } } },
      },
    },
    dg_watch2 = {
      lines = {
        { id = "dxw2_default", text = "That's about what I expected. If you've kept the Watch's habits, do me a kindness and walk the square at dusk once or twice while you're in town, because folk sleep better for seeing a soldier in the lamplight, even one who isn't mine." },
      },
      choices = {
        { text = "I'll walk it tonight, Marshal.", next = "BACK", fx = { affinity = 2, standing = { goldshire = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    dg_road = {
      lines = {
        { id = "dxr_default", text = "A great many came through that way, families with carts and families without, and I gave what the town could give, which was a night in Farley's stable and directions to the city. I kept a list of names for a while in case anyone came asking after them, and I stopped when the list grew longer than the town." },
      },
      choices = {
        { text = "Did anyone ever come asking?", next = "dg_road2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    dg_road2 = {
      lines = {
        { id = "dxr2_default", text = "Two or three, and I was glad of every one. The list is still in the bottom drawer, though I'll warn you that most of the entries end with 'went on to Stormwind' and nothing after it." },
      },
      choices = {
        { text = "Thank you for keeping it, Marshal.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    dg_squire = {
      lines = {
        { id = "dxq_default", text = "The Silver Hand's squires used to pass through Goldshire on their way north, each one very sure of himself and very fond of Farley's pies. You kept the oaths with nobody left to hold you to them, and that's the kind of soldier I'd put on the Westbrook road tomorrow." },
      },
      choices = {
        { text = "Then put me there, Marshal.", next = "BACK", fx = { affinity = 2, standing = { goldshire = 1 } } },
        { text = "The oaths are mine to keep, not the Guard's.", next = "BACK", fx = { trait = { stern = 1 } } },
      },
    },
    dg_novice = {
      lines = {
        { id = "dxn_default", text = "Northshire, eh? You'll know the brothers better than I do, and you'll know McBride sends every recruit down to me with a note on how they behaved in chapel. It's quieter than Goldshire and I expect you miss it, though I'd be grateful for a prayer for my guards before you go back." },
      },
      choices = {
        { text = "I'll pray for them, Marshal.", next = "BACK", fx = { affinity = 2, trait = { pious = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    dg_tired = {
      lines = {
        { id = "dxt_default", text = "Two nights ago, I think, and only because Farley came over and turned my lamp down himself. Since you ask kindly, here's what I don't tell the guards: some nights I sit here in the dark and count the farms I couldn't send anyone to, and wonder how many seasons Elwynn can be held together with adventurers and luck." },
      },
      choices = {
        { text = "Then let me carry some of it.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Elwynn's held this long, Marshal. It'll hold.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "Well, that's civil of you, and I get little enough of it between the farmers' complaints and the Keep's silences. I'll admit it sits well, though I'll deny it if Remy asks." },
        { id = "s2", text = "You've an eye for the work, then, since most folk only see a man behind a desk. Thank you, friend; I'll go back to these reports in a better temper." },
      },
      fail = {
        { id = "f1", text = "I've half of Elwynn on this desk and no room on it for compliments. If you want something from the garrison, ask for it straight." },
        { id = "f2", text = "The last man who praised me that warmly wanted a patrol pulled off the Westfall road, and he's in the Stockade now. I trust you're after something more honest." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! All those years a soldier and I've ended up a clerk with a sword, so you'll get no argument from me. It takes some nerve to say it across my own desk, and I can use nerve." },
        { id = "s2", text = "Well, you're not shy, and I've guards who could stand to learn that from you. I was a footman under Lothar's banner, friend, and I've been ribbed by harder men, though not by many better at it." },
      },
      fail = {
        { id = "f1", text = "I'll thank you to keep a civil tongue in my garrison. I've gnolls at the river and Defias on the road, and no patience left over for a jester." },
        { id = "f2", text = "Mock the Marshal of Goldshire again and you can carry your wit out to Hogger's hill and try it on him. I've work to do." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "Steady. I've stood against orcs, so I'll not be bullied, but I can tell when someone's in earnest, and you are. Say what you want, and I'll weigh it fairly." },
        { id = "s2", text = "There's no need to lean on me, friend, for I take the point. I'll give ground on this one, since I've too few fighters in Elwynn to make an enemy of one who means it." },
      },
      fail = {
        { id = "f1", text = "I held a line against the Horde in the Second War, and you think to frighten me at my own post? Step back from the desk." },
        { id = "f2", text = "You threaten an officer of the Stormwind Army with his guards within call. I call that foolish, and I'll warn you that there's a cell in the Stockade for anyone who tries it twice." },
      },
    },
  },
  alignment = { order = 1 },
  confides = {
    { id = "cnf_1", text = "Guard Thomas at the eastern bridge sees every rider who comes in from Redridge, and he keeps a better log than I do. If you want to know who's been on the road, ask him before you ask me." },
    { id = "cnf_2", text = "The riders who pay Remy in gold dust come in from the west at night and never stay till morning. I've a man watching the Westbrook road, and he's yet to see where they go." },
    { id = "cnf_3", text = "The kobolds in Fargodeep Mine have dug a lower level right under the farms, and the Stonefields and Maclures hear scratching beneath their cellars at night. I've told them it's rats, and I don't believe it." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "Few who come through Goldshire leave it better than they found it, and you're one of them. That goes in my report, and my reports are not generous." },
      { id = "rg_2", text = "You do the work and don't make a song about it, which is all I ask of anyone. You'd be surprised how few manage both halves of that." },
      { id = "rg_town", when = { fondness = "town" }, text = "Half of Goldshire has stopped by my desk to tell me you helped them, {name}. I'd complain about the interruptions, but it's the first good news I've had all season." },
      { id = "rg_order", when = { alignment = { axis = "order", min = 30 } }, text = "You respect the law and the chain of command, and you don't need a guard standing over you to do it. If I had six like you, I could sleep through the night." },
      { id = "rg_chaos", when = { alignment = { axis = "order", max = -30 } }, text = "You've a habit of settling things your own way and telling me after, and that's not how a marshal likes it done. Still, the things you settle stay settled, and I can't say that of my own guards." },
    },
    confide = {
      { id = "cf_1", text = "I play the Defias down in the inn because the town would panic if I didn't. The truth is they're organised, they're paid, and they're closer than anyone in Goldshire knows." },
      { id = "cf_2", text = "I've written to Stormwind four times for more guards and been told four times to make do. I keep the replies in a drawer, in case anyone ever asks why the woods weren't safe." },
      { id = "cf_3", text = "Marshal McBride and I don't always see eye to eye, but I'd trust him with my life. Don't tell him I said so; he'd be insufferable for a month." },
    },
    trust = {
      { id = "tr_1", text = "Trust Farley at the Lion's Pride; he knows everyone and lies to no one, which is more than I can say for his regulars. Trust Guard Thomas on the eastern bridge with anything." },
      { id = "tr_2", text = "Trust Marshal McBride up at Northshire, though he'll see an army behind every bush. And trust the Brotherhood at the Abbey, who've never once asked me for a favour they didn't need." },
      { id = "tr_3", text = "Not Remy, not with your coin and not with your secrets, though he's harmless enough otherwise. A man who talks that much eventually says something he's been paid to say." },
    },
    watchout = {
      { id = "wo_1", text = "Watch Forest's Edge in the southwest, where Hogger runs with the Riverpaw. He's killed better soldiers than you think you are, so go with friends or don't go at all." },
      { id = "wo_2", text = "Watch the Westfall border and anyone in a red bandana. They're not stray thieves, whatever I say in the inn, and they don't work alone." },
      { id = "wo_3", text = "Watch the inn cellar, and don't go asking questions about it in my hearing. Stormwind's orders, and I don't care for them, but I follow them." },
    },
    worries = {
      { id = "wy_1", text = "I worry that the day the Defias decide to take Goldshire, I'll have nine guards and a desk to stop them. I've done the sums, and I don't like them." },
      { id = "wy_2", text = "I worry about the farmers on the southern edge, the ones closest to the Riverpaw. Every week one of them asks me when they'll be safe, and I've run out of honest answers." },
      { id = "wy_3", text = "I worry I've become a clerk with a sword, {name}. I joined the Army to hold a line, and I spend my days stamping complaints about kobolds." },
    },
    hopes = {
      { id = "hp_1", text = "What I want is Hogger's head on a pike outside the Lion's Pride, and then I'd like a week of nothing. Not peace, mind, just nothing." },
      { id = "hp_2", text = "Maybe one day Stormwind will remember Goldshire is the door to the capital, and send soldiers before somebody kicks it in. I'm not holding my breath." },
      { id = "hp_3", text = "I'd like to retire to a farm by Crystal Lake, if I ever reach retirement. I'd keep pigs, because a pig has never once filed a complaint." },
    },
    favor = {
      { id = "fv_1", text = "If you see anything odd on the Westfall road, write it down and bring it to me, with dates. I can do more with one honest report than a dozen rumours from the inn." },
      { id = "fv_2", text = "Keep the young ones out of Forest's Edge, {name}. They hear about Hogger's bounty and go chasing it, and I'm the one who writes to their mothers." },
    },
    friendship = {
      { id = "fr_1", text = "I'll say it once, because I'm not a man who says such things twice. You're a friend to me and to this town, and that's the same thing as far as I'm concerned." },
      { id = "fr_2", text = "If anyone in Goldshire gives you trouble, {name}, they'll be giving it to me. Take a number, as I'd tell anyone else, but you go to the front." },
      { id = "fr_order", when = { alignment = { axis = "order", min = 40 } }, text = "A friend, and the closest thing to a reliable officer I've had in years. I'd give you a commission tomorrow if Stormwind would pay for it." },
    },
    never_told = {
      { id = "nt_1", text = "In the Second War, I froze the first time I saw a warlock's fire take a man, and the sergeant beside me died pulling me out of it. I've been trying to be worth that ever since." },
      { id = "nt_2", text = "I asked to be posted to Lordaeron before it fell, and they sent me here instead. Every man in my old company who went north is dead or worse, and I've never known whether to be grateful." },
    },
    kaldorei = { { id = "tp_kaldorei", text = "The night elves are our allies now, and I keep the peace with anyone the crown names a friend. I'd only like to have seen one of them on the line before the war was won." } },
    _gated = {
      { id = "gt1", text = "That's garrison business, and I don't share it with folk I've no reason yet to trust. Do right by Goldshire, and we'll speak again." },
      { id = "gt2", text = "I'll keep that to myself for the present. You'll find me freer with my words once I know what you're made of." },
    },
    knows = {
      { id = "tp_knows", text = "Every complaint in Goldshire ends up on this desk sooner or later, so I know a little of everything. Ask me about any of this." },
      { id = "tp_knows_warm", when = { disposition = { min = 70 } }, text = "For you, I'll even tell you what I don't put in the reports. Ask away." },
    },
    background = { { id = "tp_bg", text = "I'm Marshal of Goldshire, with too much forest, too few guards and a desk I see more of than my bed.", next = "army" } },
    advice = { { id = "tp_ad", text = "Scout before you fight and report before you rest, and never believe a rumor until a soldier's seen it, even one of Remy's." } },
    defias = { { id = "t_defias", text = "They're thieves, Westfall's thieves, and I'd thank you not to say otherwise in the inn.", fx = { hear = "defias_common_thieves" } } },
    hogger = { { id = "t_hogger", text = "There's a bounty on Hogger, so bring me proof, not stories." } },
    murlocs_east = { { id = "t_murlocs", text = "Murlocs in the east are rumors, until Guard Thomas tells me otherwise." } },
    the_collector = { { id = "t_collector", text = "Where did you hear that name? Don't repeat it in the inn." } },
    gold_dust = { { id = "t_dust", text = "That's Remy's trade, and it's legal, barely. I keep an eye on it." } },
    kobolds = { { id = "tp_kobolds", text = "They're in Fargodeep, in Jasperlode and in my sleep, so count them before you fight them.", next = "threats" } },
    westfall = { { id = "tp_westfall", text = "It's not mine to hold. Some days I wish it were, and other days I'm glad it isn't." } },
    _none = { { id = "t_none", text = "Not a matter for the Guard." } },
    varian = {
      { id = "tp_varian", text = "The king has been missing for months and the army's been told to say nothing, so I'll say nothing too. I'll only tell you I'd give a year's pay to see him ride back through the gate." },
      { id = "tp_varian2", when = { disposition = { min = 70 } }, text = "Between us, I think somebody in the Keep knows more than they've told the army. I've no proof of it, so it stays between us and this desk." },
    },
    bolvar = { { id = "tp_bolvar", text = "Highlord Bolvar holds the kingdom together for the boy king, and he does it without lining his own pockets. I've served under worse men and been paid more for it." } },
    prestor = { { id = "tp_prestor", text = "Lady Prestor has the Highlord's ear and the House of Nobles in her pocket, and she's done more for the nobles than she's ever done for Goldshire. That's all a marshal ought to say about a lady of the court." } },
    scourge = { { id = "tp_scourge", text = "Refugees came south after Lordaeron fell, and they told stories I didn't believe until the second hundred told the same ones. Pray it stays north of the Thandol Span." } },
    second_war = { { id = "tp_second_war", text = "I marched as a young footman under Lord Lothar's banner in the Second War, and I've been holding lines ever since. The orcs were the worst thing I ever faced, until the paperwork." } },
    the_stockade = { { id = "tp_the_stockade", text = "Every Defias I catch goes to the Stockade in the city, and the warden writes to me complaining that it's full. I send him more Defias by way of reply." } },
    stonemasons = { { id = "tp_stonemasons", text = "Westfall's thieves started as the city's stonemasons, unpaid for raising the walls, and I'll grant they had a grievance. A grievance doesn't give a man the right to burn a farm, though." } },
    heroes_vigil = { { id = "tp_heroes_vigil", text = "The stone on the island in Stone Cairn Lake remembers Goldshire's dead from the First War, and now rogue wizards squat on it. It shames me every time I ride past, and I haven't the men to fix it." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "When the Faire camps near Goldshire I double the night watch and still lose three purses a day. I like the music well enough, I'll say that." } },
    si7 = { { id = "tp_si7", text = "SI:7 doesn't report to marshals, and marshals don't ask SI:7 questions. I'll leave it there, and so should you." } },
    thrall = { { id = "tp_thrall", text = "They say the orcs have a new warchief across the sea, one who broke out of an internment camp and freed the prisoners in the other camps after him. I stood guard at one of those camps once, and I'm not sorry I'm in Goldshire now.", fx = { learn = { "internment" } } } },
    grievance = {
      { id = "gv_1", text = "I've a village to keep, and you've made my job harder rather than easier. That's my problem with you." },
      { id = "gv_prej", when = { grudge = "prejudice", class = "WARLOCK" }, text = "I saw what the Horde's warlocks did to men on the line in the Second War. Your trade doesn't sit easy with me, {class}, and it never will." },
      { id = "gv_tone", when = { grudge = "tone", tone = "blunt" }, text = "You speak to an officer of the Stormwind Guard as if he were a farmhand. I expect better manners than that in Goldshire." },
      { id = "gv_town", when = { grudge = "town" }, text = "Half the complaints on my desk this week have your name on them. I'd rather they didn't." },
    },
    amends = {
      { id = "am_1", text = "Do some honest work for Goldshire, and do it properly. I've a board full of it." },
      { id = "am_tone", when = { grudge = "tone" }, text = "Address me properly and keep a civil tongue. I'll meet courtesy with courtesy, but not with anything else." },
    },
    spite = {
      { id = "sp_1", text = "I think you're one more pair of hands I'd rather not have, and I take any hands I can get." },
      { id = "sp_prej", when = { grudge = { worst = "prejudice" } }, text = "I think your sort should be kept in that cellar with the rest of them, under lock and key." },
    },
  },
  blurts = {
    { id = "bl_1", text = "There are warlocks in the cellar of the Lion's Pride, and Stormwind has ordered me to leave them be. I don't like it, and I'll thank you to forget you heard it." },
    { id = "bl_2", text = "Hogger runs with the Riverpaw at Forest's Edge in the southwest, and he's killed more of my guards than I care to count. Bring me his claw and I'll forget a great deal." },
  },
}
