-- Lord Ello Ebonlocke, mayor of Darkshire, Town Hall. Voice: bibles/ello.md
-- Every conversation comes back to one question: where is the Stormwind Army?
local P = RPGDialogueAPI:Pack("rpgd.duskwood")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "ello", id = TODO_NPC("Lord Ello Ebonlocke"), name = "Lord Ello Ebonlocke",
  rivals = { "althea" },
  bible = "bibles/ello.md", role = "noble", tier = "major",
  communities = { "darkshire" }, temper = { "proud" }, values = { "lawful", "ambitious" },
  likesTone = "polite",
  notices = { "status", "stormwind" },

  impression = {
    first = "He is courteous, a little grand, and quietly desperate under it.",
    third = "{name} met Lord Ello Ebonlocke, mayor of Darkshire, who has long petitioned Stormwind for soldiers the Night Watch badly needs.",
  },

  greetings = {
    { id = "g_hu", when = { race = "Human" }, priority = 5,
      text = "A {g:son|daughter} of Stormwind in Darkshire! Or near enough, at any rate. Come in, come in, and tell me the Keep still remembers it has a town in these woods." },
    { id = "g_hu_north", when = { race = "Human", origin = "human_lordaeron_refugee" }, priority = 6,
      text = "Ah. You've the north in your voice, I think. Darkshire has taken in a good many of Lordaeron's people, and I am sure they are very grateful." },
    { id = "g_hu_soft", when = { race = "Human", npcFlagBefore = "ello_hu_soft" }, priority = 10,
      text = "There you are, my friend from the north. I have been practising a speech to the council about Lordaeron's debt, and I would value your ear on it." },
    { id = "g_op_watch_soldiers", when = { opinion = { topic = "night_watch", stance = "needs_soldiers" } }, text = "Ah, my ally in correspondence! The twelfth letter has gone, with your opinion in it underlined, and I await the Crown's twelfth refusal with great interest." },
    { id = "g_mayor", text = "The mayor's time is precious, {class}, and Darkshire's is more precious still." },
    { id = "g_army", when = { minLevel = 25 }, text = "Has Stormwind sent you? Please, tell me that Stormwind has finally sent you." },
    { id = "g_hero", when = { townStanding = { town = "darkshire", min = 55 } }, text = "Ah, Darkshire's favourite! Come in, come in, and mind the council's chairs, because they're older than they look." },
    { id = "g_distrust", when = { townStanding = { town = "darkshire", max = -20 } }, text = "The Night Watch keeps a file on you, and I'm told it's a thick one." },
    { id = "g_bride", when = { questActive = TODO_QUEST("Bride of the Embalmer") }, text = "Have you brought the heart? Don't make that face at me; you know perfectly well which heart I mean." },
    { id = "g_away", when = { away = 14 }, text = "You've been away {away}, {class}, and Darkshire has buried two more of its own while you were gone. Do sit, and tell me Stormwind has finally stirred." },
    { id = "g_away_long", when = { away = { min = 30, levels = 5 } }, text = "Back after {away}, and looking far more like an army than anything Stormwind has sent me! The council will be delighted, or they would be, if they were ever delighted." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The council tells me you've been of real service to Darkshire these past days. I shall mention it in my next letter to the Crown, for all the good it will do." },
    { id = "g_word_angered", when = { word = "angered" }, text = "I hear you've offended someone in my town, {class}. Darkshire has precious few friends left, so I'd thank you not to cost it any more." },
  },

  notice = {
    { id = "n_tabard", cat = "stormwind", when = { class = { "PALADIN", "WARRIOR" }, minLevel = 25 },
      text = "You've a soldier's bearing about you. Are you the vanguard, then, with the Army marching behind? No, of course you aren't." },
    { id = "n_shabby", cat = "status", when = { durability = { max = 0.25 } },
      text = "I shan't offer you a seat, I'm afraid, because the council's upholstery has suffered enough this year." },
  },

  start = "hello",
  nodes = {
    op_watch = {
      lines = {
        { id = "op_watch_a", text = "Every night, around the second bottle of Smitts's red. Councilman Millstipe says the Night Watch is all the army Darkshire will ever get, so we ought to stop begging and start drilling bakers. I say a baker with a pike is still a baker. Which of us is right?" },
      },
      choices = {
        { text = "Millstipe's right. The Night Watch has held this long; trust it.", next = "op_watch_1", fx = { opinion = { night_watch = "holding", stormwind = "abandoned_its_own" }, align = { order = -1 } } },
        { text = "You're right, Lord Mayor. Darkshire needs real soldiers. Keep writing.", next = "op_watch_2", fx = { opinion = { night_watch = "needs_soldiers", stormwind = "patience" }, align = { order = 1 }, affinity = 2 } },
        { text = "Drill the bakers and keep writing. Do both.", next = "op_watch_3", fx = { opinion = { night_watch = "holding" }, trait = { practical = 1 }, affinity = 1 } },
        { text = "Write to Ironforge instead. They answer letters.", next = "op_watch_4", when = { race = "Dwarf" }, fx = { opinion = { night_watch = "needs_soldiers", dwarves = "loyal" } } },
        { text = "I'm sure the council knows best, Lord Mayor.", next = "BACK" },
      },
    },
    op_watch_1 = {
      lines = { { id = "op_watch_r1", text = "My kinswoman would agree with you, and she'd say it with a pike in her hand, which is a persuasive way to say anything. I'll keep writing all the same, because I'm a politician, and it's the only weapon I'm good with." } },
      choices = { { text = "Let me ask you about something else, Lord Mayor.", next = "BACK" } },
    },
    op_watch_2 = {
      lines = { { id = "op_watch_r2", text = "Thank you. I'll put that in the twelfth letter, that a traveller of some standing agrees with the Lord Mayor, and I'll underline it twice." } },
      choices = { { text = "Let's speak of something else, Lord Mayor.", next = "BACK" } },
    },
    op_watch_3 = {
      lines = { { id = "op_watch_r3", text = "Both! Of course both; it's so obvious I'm embarrassed nobody on the council said it. I'll propose it as a motion and take the credit, if you don't mind." } },
      choices = { { text = "I have another question for you, Lord Mayor.", next = "BACK" } },
    },
    op_watch_4 = {
      lines = { { id = "op_watch_r4", text = "I have, you know, twice, and I received a very courteous reply and a crate of something that exploded in the Town Hall. I'll write again, with your name in it." } },
      choices = { { text = "I had something else on my mind, Lord Mayor.", next = "BACK" } },
    },
    xcl_stocks = {
      big = true,
      lines = { { id = "xcl_stocks_default", text = "Darkshire cares about one prisoner in that place, and the rest may rot or riot as they please. Dextren Ward sold our dead to a necromancer and I sentenced him for it, and the House of Nobles took him from us on a point of law, which I have not forgiven and do not intend to." } },
      choices = {
        { text = "The law is the law, my lord, even when it's slow.", next = "BACK", reply = "I serve it, my lord or no, though my patience grows thin while the House debates. Darkshire is still a loyal town, whatever my mood suggests.", fx = { align = { order = 1 } } },
        { text = "Darkshire's justice should be Darkshire's, whatever the House says.", next = "BACK", reply = "Careful, friend, such talk has hanged better men than either of us. Though I'll confess I've had the same thought on long nights.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "What would you have done with Ward?", next = "xcl_stocks2" },
      },
    },
    xcl_stocks2 = {
      lines = { { id = "xcl_stocks2_default", text = "Hanged him at the edge of Raven Hill, where the families could see it done, and buried him somewhere nobody would think to dig. It isn't mercy, I know, but I'm a mayor and not a priest, and Darkshire ran out of mercy for men like him some time ago." } },
      choices = {
        { text = "Then I hope Darkshire gets its justice yet, my lord.", next = "BACK" },
      },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Rarely, and never with enough, so I'm courteous but desperate, and a shaman's help would be very welcome." } },
      choices = {
        { text = "Then I'll help Darkshire, my lord. Count on it.", next = "BACK", reply = "Then I'll count on it, shaman, and gladly. Darkshire has precious few friends it can count on these days.", fx = { align = { order = 1 } } },
        { text = "Stop waiting on Stormwind. Rule Darkshire yourself.", next = "BACK", reply = "I'd not insult my king by declaring myself his rival, however long he takes to answer. Darkshire is Stormwind's, and so am I.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "I begin to doubt it, and I say that as a loyal subject of the crown. Stormwind has its own troubles, I'm told, but the dead don't stop walking because the nobles are busy, so until they come, the Night Watch and warriors like you are all we have." } },
      choices = {
        { text = "Then I'll fight for Darkshire until Stormwind remembers you.", next = "BACK", reply = "That is a loyalty Stormwind hasn't earned, and I'll not forget you offered it. The Night Watch will be glad of you.", fx = { align = { order = 1 } } },
        { text = "Stormwind won't come. You should stop asking and start hiring.", next = "BACK", reply = "Hiring with what, friend, my letters? I'll keep asking until the crown answers, because I don't know how to stop.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else, my lord.", next = "BACK" },
      },
    },
    xrogue = {
      lines = { { id = "xro_default", text = "I've considered every road to Stormwind's ear, including the less respectable ones, and I'm ashamed to say I've written to people I'd never have dined with. If you have such a road, I won't ask what it costs you." } },
      choices = {
        { text = "I'll use the proper channels, my lord.", next = "BACK", reply = "I'd expect nothing less, and I'm glad of it. The respectable roads are slow, but they're still roads.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Shadows open doors that petitions don't.", next = "BACK", reply = "I suppose so, and I've no right to judge after what I've tried. I'll not ask what doors, and I'll be grateful if they open.", fx = { align = { honor = -1 } } },
        { text = "What does Darkshire need from Stormwind?", next = "need" },
      },
    },
    xmage = {
      lines = { { id = "xma_default", text = "Medivh's tower has troubled this valley since before my grandfather's time, and some say the forest darkened in the same years his madness grew. I don't know if that's true, mage, but I'd send no one up that pass alone." } },
      choices = {
        { text = "Such places need the Kirin Tor's oversight.", next = "BACK", reply = "They would be welcome, if Dalaran ever answered my letters either. I've written to them twice.", fx = { align = { order = 1 } } },
        { text = "Some towers are best left to the brave and curious.", next = "BACK", reply = "The brave and curious seem to go up that pass and stay there. Do come back down, mage, if you can.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Surely Stormwind could send an army?", next = "army" },
      },
    },
    xlock = {
      lines = { { id = "xlo_default", text = "My town fears everything, and with good reason, so you'll forgive them if they cross the road. I'm a courteous man and a desperate one, and I'll judge you by whether the wolves are fewer when you leave." } },
      choices = {
        { text = "Judge me on deeds. I'll earn it.", next = "BACK", reply = "Then earn it, and you'll find this town more grateful than it looks. Deeds are all Darkshire can afford to judge by.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Fear is useful. Let them keep it.", next = "BACK", reply = "Useful, perhaps, but it keeps my town from sleeping, and they need what sleep they can get. Keep yours where I can't see it.", fx = { align = { honor = -1 } } },
        { text = "Tell me about the Night Watch.", next = "watch" },
      },
    },
    hu_ello = {
      lines = {
        { id = "hue_default", key = true,
          text = "Fell, yes, though not as Stormwind fell, if you'll pardon the distinction. We fell to orcs, which is a calamity; Lordaeron fell to its own prince, which is something else entirely, and one does wonder what sort of court raises an Arthas." },
      },
      choices = {
        { text = "Any kingdom might raise an Arthas, my lord.", next = "BACK", reply = "Perhaps, my dear, though I sit on a council of farmers in a haunted wood, so I'm hardly one to boast. Stormwind's line has held, mostly, and I thank the Light for it." },
        { text = "You think Stormwind's nobles are better men?", next = "hu_ello_2" },
      },
    },
    hu_ello_2 = {
      big = true,
      narr = "He tugs at his collar and lowers his voice, though there is nobody else in the hall.",
      lines = {
        { id = "hue2_default",
          text = "Better men? I sit on a council of farmers in a haunted wood, my dear, so I am hardly one to boast. But I will say that Stormwind's line has held, mostly, and that Darkshire has fed a great many northern mouths, and I do sometimes wonder whether they appreciate it." },
      },
      choices = {
        { text = "Lordaeron housed Stormwind's refugees first. The debt runs north, my lord.", next = "BACK",
          reply = "Does it? I was a boy then, and one forgets which way the boats went. I shall have to think about that, which is never comfortable.",
          fx = { align = { honor = 1 }, opinion = { lordaeron = "debt" } } },
        { text = "Stormwind owes the north nothing. Let them earn their bread.", next = "BACK",
          reply = "Well, I'd not put it quite so baldly in front of the council, but I confess the sentiment has occurred to me on long evenings.",
          fx = { align = { honor = -1 }, opinion = { lordaeron = "burden" } } },
        { text = "Let's speak of something else, my lord.", next = "BACK" },
      },
    },
    hu_ello_x = {
      lines = {
        { id = "huex_default", key = true,
          text = "Coolly? I am sure I spoke with every courtesy. I only meant that the north had its troubles, and that some of us in the south have had to pay for them, which is a perfectly ordinary thing for a councillor to say." },
      },
      choices = {
        { text = "My family fed Stormwind's refugees after the first war, my lord.", tag = "Persuade", next = "hu_ello_soft",
          check = { pass = { any = { { disposition = { min = 55 } }, { townStanding = { town = "darkshire", min = 30 } }, { questDone = TODO_QUEST("Translation to Ello") } } } },
          fail = { next = "hu_ello_fail", fx = { affinity = -1 } } },
        { text = "The north paid with everything it had, my lord.", next = "BACK",
          reply = "I am sure it did, and I am sorry for it. Now, was there some other matter?",
          fx = { affinity = -1 } },
        { text = "I'd like to talk about something else, my lord.", next = "BACK" },
      },
    },
    hu_ello_soft = {
      lines = {
        { id = "hues_default", key = true, fx = { npcFlag = { set = { "ello_hu_soft" } } },
          text = "Did they? Then I owe you an apology, and your family a good deal more than that. I was a boy when the boats went north, and I suppose I chose to remember Stormwind's grief and nobody else's, which is a thing a councillor ought to be ashamed of." },
      },
      choices = {
        { text = "Then we're square, my lord.", next = "BACK", fx = { affinity = 2 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hu_ello_fail = {
      lines = {
        { id = "huef_default", text = "That's very touching, I'm sure, and every refugee in the inn has a story much like it. Do something for Darkshire first, and perhaps the council will listen to stories." },
      },
      choices = {
        { text = "I have another question for you, my lord.", next = "BACK" },
      },
    },
    hu_ello_n = {
      lines = {
        { id = "huen_default", key = true,
          text = "Oh, a great many things, and most of them foolish. Our kingdoms, our old names, a good hall with a fire in it; we fell to the orcs and built Stormwind again inside a generation, and we have been unbearable about it ever since, myself included." },
      },
      choices = {
        { text = "A people that rebuilds a city has earned some pride.", next = "BACK",
          reply = "You are very generous, and I shall tell the council you said so. They will not believe me, but I shall tell them.",
          fx = { align = { order = 1 }, opinion = { humans = "admire" } } },
        { text = "Pride is what brought your northern kingdom down, my lord.", next = "BACK",
          reply = "That is a harsh thing to say to a man in his own hall, and the worst of it is that I can't think how to answer it.",
          fx = { align = { order = -1 }, opinion = { humans = "arrogant" } } },
        { text = "Can we turn to something else, my lord?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_hu", when = { race = "Human" },
          text = "One forgets, out here, what it is to see a proper citizen of the kingdom, and not a woodcutter or a watcher or something with too many legs. Forgive me if I seem pleased." },
        { id = "h_cl_stocks", tags = { "news" }, when = { cleared = "The Stockade", faction = "Alliance" },
          text = "I'm told you've been down through Stormwind's Stockade and put its riot to rest. If you passed a cell with Dextren Ward in it, I hope you looked him in the eye for Darkshire, because the House of Nobles never will." },
        { id = "h_rivalfav", when = { rivalFavor = { min = 2 } },
          text = "Althea speaks well of you, which means you told her pikes are worth more than paper. Perhaps they are, this week, but I'll still be writing to Stormwind when the pikes need replacing." },
        { id = "h_rivalfoe", when = { rivalFavor = { max = -2 } },
          text = "My kinswoman tells me you don't think much of her Watch. She's wrong about my letters, and you may be wrong about her farmers, so sit down and we'll see which of us is more wrong." },
        { id = "h_default", key = true,
          text = "I am Lord Ello Ebonlocke, mayor of Darkshire and head of its council. I have petitioned Stormwind for soldiers more times than I can count, because the Night Watch cannot do this alone." },
        { id = "h_messenger", tags = { "news" }, when = { questActive = TODO_QUEST("Messenger to Darkshire") },
          text = "A letter from Lakeshire, and Solomon wants my help? I wrote to Stormwind for help. Perhaps Stormwind could write to Solomon, and we'd all save on ink." },
        { id = "h_embalmer", tags = { "news" }, when = { questActive = TODO_QUEST("Note to the Mayor") },
          text = "A letter for me, from an Abercrombie? I know no one by that name. And this script is ancient; I can't read a word of it." },
        { id = "h_translate", when = { questActive = TODO_QUEST("Translate Abercrombie's Note") },
          text = "Sirra reads the old scripts, though he reads them slowly. Today, of all days, I would like him to read quickly." },
        { id = "h_revenge", tags = { "news" }, when = { questRecent = { TODO_QUEST("Translation to Ello"), days = 1 } },
          text = "Whatever that hermit made is coming for Darkshire, so stop it before it reaches the square! I'll be in the Town Hall, directing." },
        { id = "h_bride", when = { questActive = TODO_QUEST("Bride of the Embalmer") },
          text = "Abercrombie put his own heart in his dead wife's breast. Nannies tell that story to frighten children, and now I'm asking you to dig it up." },
        { id = "h_revenge_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Bride of the Embalmer"), days = 5 } },
          text = "The council has voted you its thanks, unanimously, which has never once happened before. Please don't make a habit of being necessary." },
        { id = "h_westfall", when = { thread = { id = "westfall_left", beat = "b3_danuvin" } },
          text = "Westfall feels forgotten? Stormwind pulled its soldiers out of Duskwood when the king vanished, and we've been forgotten so long we've started to rot." },
        { id = "h_skyborne", when = { race = "Skyborne" },
          text = "One of the sky folk! I don't suppose your people can do anything about the dark? A pity, because you'd be very popular here if you could." },
        { id = "h_priest", when = { class = "PRIEST" },
          text = "A priest of the Church, in my hall. Stormwind sends us its prayers by letter, you know, and you're the first one that ever walked here." },
        { id = "h_noble", when = { origin = "human_minor_noble" },
          text = "You've the manners of the capital, so you'll know the House of Nobles. Perhaps you even know who reads my petitions, if anyone does." },
        { id = "h_letter", when = { metBefore = true }, text = "I have written to Stormwind again, eloquently and at great length. I expect the King's court is using my letters to start its fires; it's cold in the capital, I hear." },
        { id = "h_night", when = { timeOfDay = "night" }, text = "This is night in Darkshire. Listen to that howling, and then tell me again that Stormwind has no cause to send soldiers." },
        { id = "h_warm", when = { disposition = { min = 70 } },
          text = "Ah, my friend, come in, come in! The council is delighted to see you, and so, unofficially and without minutes, am I." },
        { id = "h_cold", when = { disposition = { max = 34 } },
          text = "The council has no appointments today, and I have even fewer for you. What is it?" },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior, and welcome, for I have asked Stormwind for a hundred of you and received a polite letter instead. One will do very nicely to be going on with." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman. I've asked Stormwind for soldiers more times than I can count. Will your spirits answer where they won't?" },
      },
      again = {
        { id = "h_again", text = "The council can wait, as the council always waits." },
        { id = "h_again2", text = "Is there more? Be brief if you can, because I've a letter to finish." },
        { id = "h_again3", when = { timeOfDay = "night" }, text = "Ask away. Nobody in Darkshire sleeps before the howling stops anyway." },
      },
      choices = {
        { text = "What does Darkshire need?", next = "need" },
        { text = "Has Stormwind sent no soldiers at all?", next = "army" },
        { text = "Tell me about the Night Watch.", next = "watch" },
        { text = "What does the council actually decide?", next = "council" },
        { text = "Who is this Embalmer?", next = "embalmer", when = { questDone = TODO_QUEST("Translation to Ello") } },
        { text = "Lakeshire needed your Watch, my lord.", next = "solomon", when = { questDone = TODO_QUEST("Messenger to Darkshire") } },
        { text = "Has anyone prayed over Raven Hill's graves?", next = "priest", when = { class = "PRIEST" } },
        { text = "My family sits in the House of Nobles.", next = "noble", when = { origin = "human_minor_noble" } },
        { text = "The Army isn't coming. I'm here.", next = "soldier", when = { class = { "WARRIOR", "PALADIN" } } },
        { text = "What do you know of the grove in the heart of the wood?", next = "druid", when = { class = "DRUID" } },
        { text = "Your wolves are thinning. I've been hunting them.", next = "hunter", when = { class = "HUNTER" } },
        { text = "Ironforge has its own wars, my lord, but I came.", next = "dwarf", when = { race = "Dwarf" } },
        { text = "There are quieter roads to Stormwind's ear, my lord.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Karazhan is close. Its shadow must trouble Darkshire.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "I doubt Stormwind will ever send soldiers here, my lord.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Your town fears me, Lord Ebonlocke.", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Stormwind doesn't seem to answer your requests, Lord Ebonlocke.", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "The Stockade is quiet now, my lord. Does Darkshire care?", next = "xcl_stocks", when = { cleared = "The Stockade", faction = "Alliance" } },
        { text = "Lordaeron fell too, my lord. Darkshire isn't alone.", next = "hu_ello", when = { race = "Human" } },
        { text = "Some say you speak of the north rather coolly, my lord.", next = "hu_ello_x", when = { race = "Human", origin = "human_lordaeron_refugee", ["not"] = { npcFlag = "ello_hu_soft" } } },
        { text = "What makes a human proud, my lord?", next = "hu_ello_n", when = { race = { "Dwarf", "Gnome", "NightElf" } } },
        { text = "Good day, my lord.", next = "END" },
      },
    },

    need = {
      lines = {
        { id = "n_default", text = "Soldiers, walls, and a light that lasts past noon. Failing those, we have the Night Watch and whatever adventurers wander in out of the fog." },
      },
      choices = {
        { text = "Then I'll help the Night Watch.", next = "BACK", reply = "The Watch could use you. Commander Althea is at the town hall, and she'll be glad of another sword. The Watch is mostly farmers with spears, so a true fighter will be worth half a dozen of them.", fx = { affinity = 2, standing = { darkshire = 1 }, align = { order = 1 } } },
        { text = "I'd sooner hunt these woods alone than march with the Watch.", next = "BACK", reply = "Then hunt them, and I'll not stop you, though the woods have swallowed hunters before you. The Watch would welcome you if you change your mind.", fx = { align = { order = -1 } } },
        { text = "I saw no walls around Darkshire.", next = "need_walls" },
        { text = "Sounds grim.", next = "BACK" },
      },
    },
    need_walls = {
      lines = {
        { id = "nw_default", text = "We have a fence, a gate and a great many lanterns. The dead climb badly and the worgen climb well, so the council has resolved, by a vote of four to one, not to discuss the worgen after dark." },
      },
      choices = {
        { text = "Then why does anyone stay?", next = "need_stay" },
        { text = "I have another question for you, my lord.", next = "BACK", fx = { learn = { "worgen" } } },
      },
    },
    need_stay = {
      big = true,
      lines = {
        { id = "ns_default", text = "Our graves are here. This was Grand Hamlet long before it was Darkshire. Besides, I'm the mayor, and mayors who leave are called something else." },
      },
      choices = {
        { text = "That's courage, my lord.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Or stubbornness.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
      },
    },

    army = {
      big = true,
      lines = {
        { id = "a_default", text = "Letters of support are what Stormwind sends instead; I could paper the Town Hall with them. Duskwood is far from the Keep and close to everything that frightens it, so they leave the fog to us." },
      },
      choices = {
        { text = "Darkshire deserves better.", next = "BACK", fx = { affinity = 2, opinion = { stormwind = "abandoned_its_own" } } },
        { text = "Maybe the Night Watch is enough.", next = "enough", fx = { opinion = { stormwind = "patience" } } },
        { text = "How many letters have you sent?", next = "letters" },
      },
    },
    enough = {
      lines = { { id = "e_default", text = "Then tell that to the families at Raven Hill, and tell it loudly, because they're hard of hearing, being dead." } },
      choices = {
        { text = "That was careless of me.", next = "BACK", fx = { affinity = 1 } },
        { text = "Someone has to say it.", next = "BACK", fx = { affinity = -1, trait = { stern = 1 } } },
      },
    },
    letters = {
      lines = {
        { id = "l_default", text = "Eleven this year, each more eloquent than the last, and the replies grow shorter every time. The latest was two lines and a seal, and I've had it framed." },
      },
      choices = {
        { text = "Has the council ever thought of not asking Stormwind at all?", next = "op_watch" },
        { text = "What did the two lines say?", next = "letters_reply" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    letters_reply = {
      lines = {
        { id = "lr_default", text = "That the Crown is aware of Darkshire's situation. Aware! I am aware of the fog, too, and being aware of it has never once made it lift." },
      },
      choices = {
        { text = "The court is slow for everyone.", next = "BACK", fx = { opinion = { stormwind = "patience" } } },
        { text = "Write a twelfth, then, shorter and angrier.", next = "BACK", fx = { affinity = 2, trait = { witty = 1 } } },
      },
    },

    watch = {
      lines = {
        { id = "w_default", text = "My kinswoman Althea commands it, and it's made of farmers, smiths and a baker or two. Stormwind took its guard home, so we raised and trained our own." },
      },
      choices = {
        { text = "Could you spare any of them elsewhere?", next = "solomon" },
        { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "night_watch" } } },
      },
    },
    solomon = {
      lines = {
        { id = "so_default", text = "Magistrate Solomon of Lakeshire asked me for my Watch to fight his orcs. Had I sent them, the dead would have been in our square before they ever reached the forest's edge, and I told him so as politely as I could." },
        { id = "so_done", when = { questDone = TODO_QUEST("Messenger to Darkshire") },
          text = "You carried his plea here and my refusal back, and I'm sorry you had to. Solomon will curse me for it, and he'll be right to, and I would do it again." },
      },
      choices = {
        { text = "Lakeshire's fighting orcs alone.", next = "solomon_push", fx = { align = { honor = 1 } } },
        { text = "You chose your own people. That's fair.", next = "BACK", reply = "I'm glad someone sees it that way, because Solomon certainly doesn't. A town must keep its own lamps lit before it can lend its light to anyone else.", fx = { affinity = 1, learn = { "blackrock" }, align = { honor = -1 } } },
      },
    },
    solomon_push = {
      lines = {
        { id = "sp_default", text = "And we fight the dead alone. Tell Solomon I'm sorry, and then tell him to write to Stormwind, since they adore letters there." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = -1 } },
        { text = "That isn't the whole reason, is it, my lord?", tag = "Persuade", next = "solomon_whole",
          check = { pass = { any = { { disposition = { min = 65 } }, { class = "PRIEST" }, { townStanding = { town = "darkshire", min = 30 } } } } },
          fail = { next = "solomon_stiff", fx = { affinity = -1 } } },
      },
    },

    council = {
      lines = {
        { id = "c_default", text = "Roads, graves and quarrels, and justice too, when Stormwind permits it. This year we sentenced a grave robber to death, and Stormwind took him off our hands instead." },
      },
      choices = {
        { text = "Who was he?", next = "council_ward" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    council_ward = {
      big = true,
      lines = {
        { id = "cw_default", text = "Dextren Ward, who sold our dead out of Raven Hill to Morbent Fel, the necromancer on the hill. The House of Nobles keeps him in their Stockade, and Councilman Millstipe hasn't slept since.",
          fx = { learn = { "morbent_fel" } } },
      },
      choices = {
        { text = "He should have hanged.", next = "BACK", reply = "Darkshire would agree with you, and I'd sign the order myself. The House of Nobles disagreed, as the House does.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Prison is still punishment.", next = "BACK", reply = "Not the punishment the dead deserve, though. I'll keep that opinion out of my next letter to the House.", fx = { affinity = -1, align = { light = 1 } } },
      },
    },

    embalmer = {
      big = true,
      lines = {
        { id = "em_default", text = "It's a nursery tale, about a kind alchemist who couldn't let his wife go. We tell it to make children come home before dark, and until this month I thought it was only a story." },
      },
      choices = {
        { text = "I carried his supplies. I didn't know.", next = "embalmer_guilt" },
        { text = "How do we break him?", next = "embalmer_heart" },
      },
    },
    embalmer_guilt = {
      lines = {
        { id = "eg_default", text = "No one did. You were kind to a lonely old man, and that kindness nearly doomed this town, so let's see what it can do for us now." },
      },
      choices = {
        { text = "I'll make it right.", next = "BACK", reply = "Good, because Darkshire needs friends who make things right. Start with the abomination, if you would.", fx = { affinity = 2, align = { honor = 1 }, standing = { darkshire = 1 } } },
        { text = "It wasn't my doing, and I won't carry it.", next = "BACK", reply = "That's fair, and I'll not ask you to. But the town will remember who helped, whatever started it.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    embalmer_heart = {
      lines = {
        { id = "eh_default", text = "In the story he put his own heart in her, and the curse made her hungry, so he keeps her buried. His heart is his power, so take it from her and bring it to me.",
          fx = { learn = { "embalmer" } } },
      },
      choices = {
        { text = "That's grotesque.", next = "BACK" },
        { text = "Then I'll find her grave.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
      },
    },

    priest = {
      lines = {
        { id = "pr_default", text = "Prayed over it? There's more cemetery at Raven Hill than village now. Pray if you like, and then pray the dead hear you and stay where they're put." },
      },
      choices = {
        { text = "Nobody seems to tend those graves anymore.", next = "priest_graves" },
        { text = "I'll go at dawn.", next = "BACK", reply = "At dawn, then, and may the Light go with you. I'll have the Watch know to expect you on the road.", fx = { affinity = 2, align = { light = 1 }, standing = { darkshire = 1 } } },
        { text = "Prayers won't keep the dead in the ground, but steel will.", next = "BACK", reply = "Steel has kept them there for a while, priest, until it doesn't. I'll take both, if you're offering.", fx = { align = { light = -1 } } },
      },
    },
    priest_graves = {
      lines = {
        { id = "pg_default", text = "Not since a knight came home from Lordaeron, found his family's stones and cut down the attendants. Few go up there to tend anything now; ask Sirra if you want the whole tale.",
          fx = { learn = { "ladimore" } } },
      },
      choices = {
        { text = "Then the graves need a priest more than ever.", next = "BACK", reply = "You'd be the first priest up there in years. Go carefully, because the knight doesn't care about your robes.", fx = { affinity = 2, align = { light = 1 }, trait = { pious = 1 } } },
        { text = "Those graves are better left alone now.", next = "BACK", reply = "Perhaps they are, and that's a grief in itself. The families who loved them can't even visit.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    noble = {
      lines = {
        { id = "nb_default", text = "Ah, you've sat in that chamber yourself. When my letters are read aloud, does anyone actually listen, or do they wait politely for luncheon?" },
      },
      choices = {
        { text = "They wait for luncheon.", next = "BACK", reply = "I suspected as much, though it stings to hear it said so plainly. I'll keep writing all the same, because one day the luncheon may run late and someone may be bored enough to listen.", fx = { affinity = 1, trait = { witty = 1 }, align = { honor = -1 } } },
        { text = "Some of them listen.", next = "BACK", reply = "Some of them, you say, which is more than I'd hoped. I'll write more letters, then, and perhaps the right ones will listen.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll speak for Darkshire there.", next = "BACK", fx = { affinity = 3, standing = { darkshire = 2 } },
          journal = { first = "Told Lord Ello Ebonlocke I'd speak for Darkshire in the House of Nobles.",
                      third = "{name} promised the mayor of Darkshire a voice in the House of Nobles." } },
      },
    },
    soldier = {
      lines = {
        { id = "sd_default", text = "One sword, then. Stormwind sends me soldiers one at a time, by accident, on their way somewhere else, and I'll gladly take it. Report to Althea before you change your mind." },
      },
      choices = {
        { text = "I'll report to her.", next = "BACK", fx = { affinity = 2, standing = { darkshire = 1 }, learn = { "night_watch" } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    solomon_whole = {
      big = true,
      lines = {
        { id = "sw_default", text = "No, it isn't. I counted the Watch the night his letter came, every farmer and baker of them, and there was no number I could send to Lakeshire that didn't leave one side of Darkshire dark." },
        { id = "sw_twelfth", text = "So I did the only thing a mayor without soldiers can do: my eleventh letter to the Crown wasn't about Darkshire at all, it was about Lakeshire. It came back with the same two lines as all the others, and I've not had the heart to tell Solomon I tried." },
      },
      choices = {
        { text = "He'd want to know, my lord.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "That was a decent thing to do.", next = "BACK", fx = { affinity = 2 } },
      },
    },
    solomon_stiff = {
      lines = {
        { id = "ss_default", text = "The council's decision is a matter of record, and the record is quite complete without any further commentary from its mayor. Good day to that subject." },
        { id = "ss_default2", text = "I have explained myself once, which is once more than the Crown ever explains itself to me. I'll not do it again for every traveller who passes through." },
      },
      choices = {
        { text = "As you say, my lord.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    druid = {
      lines = {
        { id = "dr_default", text = "The Twilight Grove? Very little, and I prefer it that way. The trees there are green when nothing else in Duskwood is, and the few hunters who went to look came back very quiet and wouldn't say why." },
      },
      choices = {
        { text = "Something there is worth protecting.", next = "druid_protect" },
        { text = "Perhaps it's best left alone.", next = "BACK", fx = { trait = { cautious = 1 } } },
      },
    },
    druid_protect = {
      lines = { { id = "dp_default", text = "Then protect it, by all means, and the council will thank you in a formal motion. I only ask that whatever lives there doesn't follow you back to my town hall." } },
      choices = {
        { text = "I'll go gently.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else, my lord.", next = "BACK" },
      },
    },
    hunter = {
      lines = { { id = "hu_default", text = "Have you really? Then you've done more for Darkshire's roads this week than Stormwind has all year, and I'll say so to the council. Tell me, are they worgen or simply wolves? My people can't agree." } },
      choices = {
        { text = "Both, and the worgen are worse.", next = "BACK", fx = { affinity = 1, learn = { "worgen" } } },
        { text = "Mostly wolves. Your people scare easily.", next = "BACK", fx = { affinity = -1, trait = { skeptical = 1 } } },
      },
    },
    dwarf = {
      lines = { { id = "dw_default", text = "A dwarf! I've written to Ironforge as well as the capital, you know. The King under the Mountain sent a very handsome letter declining, on very handsome paper." } },
      choices = {
        { text = "Ironforge keeps its promises when it makes them.", next = "BACK", fx = { affinity = -1, trait = { stern = 1 } } },
        { text = "Then I'll be Ironforge's answer.", next = "BACK", fx = { affinity = 2, standing = { darkshire = 1 } } },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "Why, that is most gracious, {class}, and it has been a long while since anyone recognised what this office demands. I shall mention your good sense in my next letter to the Crown." },
        { id = "s2", text = "At last, a visitor with discernment! The Ebonlockes have kept Darkshire's lamps lit through its worst years, and it warms me to hear that said aloud." },
      },
      fail = {
        { id = "f1", text = "I am the mayor of Darkshire, and I have been courted by better tongues than yours at council. Fine words will not move me, though soldiers might." },
        { id = "f2", text = "You flatter, and I have no leisure for it. If you admired this town as much as that, you would be out in the fog defending it and not standing in my hall." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Hm! All those letters to the Crown and not one soldier; yes, yes, I know it better than you do. Still, you say it to my face, which is more than the council dares, and I find I respect that." },
        { id = "s2", text = "Well, really. You have a bold tongue, and I suppose a town like ours has more use for boldness than for manners these days. I shall overlook it, and even smile a little." },
      },
      fail = {
        { id = "f1", text = "You forget yourself. I hold this town together with ink and patience while the dead walk at its edge, and I will not be made sport of in my own hall." },
        { id = "f2", text = "The Night Watch has a way with insolent strangers, and I have only to open that door to call them. Do reconsider your tone." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "There is, ah, no need for that, none whatever. I am a reasonable man, and I am quite prepared to grant the point if you will kindly step back from the table." },
        { id = "s2", text = "Very well, very well! I have enough terrors outside the town without one in my own hall, so you shall have your way in this." },
      },
      fail = {
        { id = "f1", text = "I have lived for years with worgen in the woods and the dead on Raven Hill, and you imagine a raised voice will undo me? It will not." },
        { id = "f2", text = "This is the town hall of Darkshire, and the Night Watch stands within call of it. One word from me and you will be explaining yourself to the Commander, who is a good deal less patient than I am." },
      },
    },
  },
  confides = {
    { id = "cnf_1", text = "The Scarlet Raven's back room is where the town council actually meets, whatever the notices in the Town Hall say. If you want something done in Darkshire, find Smitts before you find me." },
    { id = "cnf_2", text = "Clerk Daltry keeps a fair copy of every letter I've sent to Stormwind, which is more than the Keep seems to do. If you ever need proof of how long Darkshire has begged for help, he'll show you the whole stack." },
    { id = "cnf_3", text = "The old Ebonlocke family vault under the chapel has a passage that comes out beyond the town wall, built in my grandfather's day for a siege. If Darkshire ever falls, that's the way out, and I've told precious few people where it is." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "A person of quality, {name}, whatever your birth, and I don't say that of many who come through those doors. You have the bearing of someone who could take a seat on any council." },
      { id = "rg_2", text = "Between us, you've done more for this town than every noble house in Stormwind combined. I've half a mind to write them a letter saying so, though I suppose they'd not read that one either." },
      { id = "rg_earned", when = { fondness = { best = "earned" } }, text = "You've served Darkshire as if it were your own home, and you asked nothing grand in return. I find that rather humbling, and I'm not easily humbled, as my kinswoman will tell you." },
      { id = "rg_order", when = { alignment = { axis = "order", min = 30 } }, text = "You respect proper authority, {name}, even in a town where authority has only ink and paper to show for itself. I can't tell you how refreshing that is." },
      { id = "rg_chaos", when = { alignment = { axis = "order", max = -30 } }, text = "You have, shall we say, an independent attitude to the proprieties. I'd disapprove more if you hadn't done Darkshire so much good with it." },
    },
    confide = {
      { id = "cf_1", text = "The town treasury is down to a single locked chest, {name}, and half of what's in it is my family's silver. I've told the council the town's finances are sound, and I've told them so firmly." },
      { id = "cf_2", text = "I am frightened every night, and I take great care that nobody sees it. A lord's fear spreads faster than any plague, and Darkshire has quite enough to be afraid of already." },
      { id = "cf_3", text = "The Commander and I quarrel in council because someone must argue with her, and nobody else dares. She's usually right, and I would sooner be eaten by worgen than admit it in public." },
    },
    trust = {
      { id = "tr_1", text = "Trust Commander Althea with this town's defence, for nobody alive does it better. Trust her temper rather less, though that's a family matter." },
      { id = "tr_2", text = "Trust Clerk Daltry and Sirra Von'Indi at the Town Hall to keep honest records, and Smitts to keep honest ale. That's the backbone of any decent town, {name}." },
      { id = "tr_3", text = "Do not trust anyone in Stormwind who promises soldiers, and do not trust the hermit on Raven Hill, however harmless he seems. I've no proof against either, only a long memory." },
    },
    watchout = {
      { id = "wo_1", text = "Beware the Raven Hill cemetery after dark, and beware the lights in that hermit's hut. Whatever he grows in his garden, I'd wager it isn't vegetables." },
      { id = "wo_2", text = "Beware the Dark Riders on the Deadwind road, {name}. They're no common bandits, and whoever sent them has a purse deeper than Darkshire's and a purpose darker still." },
      { id = "wo_3", text = "Beware the Mistmantle manor to the north. There are stories about that house that this town has kept quiet for a generation, and they're quiet for good reason." },
    },
    worries = {
      { id = "wy_1", text = "I worry that Darkshire will simply be forgotten, {name}, not destroyed but erased, a name on an old map that no one in Stormwind remembers. I think that would be worse." },
      { id = "wy_2", text = "I worry that I'm a lord of nothing, presiding over a council of the frightened. My father held this seat with dignity, and I hold it with letters nobody answers." },
      { id = "wy_3", text = "I worry for the Commander, though she'd have my head for saying so. She takes every death on herself, and one day the weight of it will be too much." },
    },
    hopes = {
      { id = "hp_1", text = "I hope to see a company of the Stormwind Army march into Darkshire square with banners flying. I'd host a feast the like of which this town hasn't seen in thirty years, if we had the food." },
      { id = "hp_2", text = "I hope to restore the Ebonlocke name to what it was in Brightwood's day, when lords from Stormwind came here to hunt and stayed for the summer. Darkshire was a fine town once." },
      { id = "hp_3", text = "I'd like the Commander and me to agree on something, just once, in front of the whole council. It would cause a sensation, and the minutes would be fascinating." },
    },
    favor = {
      { id = "fv_1", text = "If you go to Stormwind, call at the House of Nobles and ask, in a loud voice, whether they've received my letters. Somebody there is burying them, and I'd like them to feel watched." },
      { id = "fv_2", text = "Speak well of Darkshire on your travels, {name}. Tell them we're still here, and still proud, and that our ale is better than anything in Lakeshire." },
    },
    friendship = {
      { id = "fr_1", text = "I count you a friend, {name}, and I'll put it in the council minutes if you like. It's the most important thing anyone's recorded there all year." },
      { id = "fr_2", text = "A friend, indeed, and a dear one. The Ebonlockes have long memories, and we don't forget those who stood by us when no one else would." },
      { id = "fr_order", when = { alignment = { axis = "order", min = 40 } }, text = "A friend, and a true servant of the realm's law, which is rarer than you'd think in a forest full of the dead. I'd be proud to have you at my table." },
    },
    never_told = {
      { id = "nt_1", text = "I've written my own resignation letter, {name}, addressed to the Regent, and kept it in my desk for a year. I'm terrified that if I send it, it'll be the first letter Stormwind ever answers." },
      { id = "nt_2", text = "I nearly sold my family's lands to a Stormwind merchant last winter and took my household to Elwynn. I had the papers drawn, and I tore them up the morning the Watch buried two more of their own." },
    },
    _gated = {
      { id = "gt1", text = "That is council business, and I do not share council business with those who have yet to prove themselves friends of Darkshire." },
      { id = "gt2", text = "I shall keep my own counsel on that, {class}. Earn the town's regard, and the mayor's will follow." },
    },
    knows = {
      { id = "tp_knows", text = "The council hears everything that goes bump in Duskwood, usually at great length and in the middle of the night. Ask me about any of this." },
      { id = "tp_knows_warm", when = { disposition = { min = 70 } }, text = "For a friend of Darkshire, the council's knowledge is entirely at your disposal, minutes and all. Ask away." },
    },
    background = { { id = "tp_bg", text = "I'm the mayor of Darkshire, head of its council, and the author of more letters to the Crown than any man living. The town is my story, and it's a long one." } },
    advice = { { id = "tp_ad", text = "Keep to the road and inside the lamplight. If you must die in Duskwood, do it in Darkshire, where we still bury people properly." } },
    night_watch = { { id = "tp_watch", text = "They're brave, underpaid and outnumbered. My kinswoman runs it, and I'll admit she runs it better than I would." } },
    worgen = { { id = "tp_worgen", text = "They're in the woods every night, and closer every season. The council does not discuss them after dark." } },
    stalvan = { { id = "tp_stalvan", text = "That's old and unpleasant business. Ask Smitts at the Raven, because he never let it go." } },
    blackrock = { { id = "tp_blackrock", text = "The Blackrock orcs are Lakeshire's problem, and we have more than enough of our own." } },
    morbent_fel = { { id = "tp_morbent", text = "A necromancer in a house above Raven Hill, buying our dead. If Stormwind wants a reason to send soldiers, there it sits." } },
    embalmer = {
      { id = "tp_embalmer_next", when = { questDone = TODO_QUEST("Translation to Ello") }, text = "It's a nursery tale that came walking down the road at us. Ask what you came to ask.", next = "embalmer" },
      { id = "tp_embalmer", text = "It's a story nannies tell in Darkshire, about a husband, a dead wife and his own heart. I'd like it to stay a story." },
    },
    _none = { { id = "tp_none", text = "The council has no position on that, though it has far too many positions on everything else." } },
    varian = { { id = "tp_varian", text = "I have written to the king more times than any man living, and since he went missing I write to the Highlord instead. The army has not come, and I begin to wonder whether my letters arrive at all." } },
    bolvar = { { id = "tp_bolvar", text = "Highlord Bolvar is a paladin of great honor, and I've no doubt he would send men if he could. Somebody in that Keep is telling him he can't, and I would very much like to know who." } },
    prestor = {
      { id = "tp_prestor", text = "Lady Prestor sends Darkshire the most beautiful refusals I have ever read. I keep them in a drawer, and some evenings I read them aloud to the council, for practice." },
      { id = "tp_prestor2", when = { disposition = { min = 65 } }, text = "Between us, every refusal from the Keep since Lady Prestor came to court has had the same gracious turn of phrase. I accuse nobody, but I've stopped believing it's a coincidence." },
    },
    raven_hill = { { id = "tp_raven_hill", text = "Raven Hill was a thriving village under this council's care, and we lost it to the dead in a single winter. Its cemetery is the town's shame, and I'll not rest easy until it's quiet." } },
    dark_riders = { { id = "tp_dark_riders", text = "The Dark Riders come out of Deadwind Pass, burn what they please and ride back again. The council has reported them to Stormwind eleven times, and I can show you the copies." } },
    scourge = { { id = "tp_scourge", text = "Lordaeron fell to its dead within a year, and Darkshire has held out against its own for longer than that with farmers and lanterns. I should like someone in Stormwind to consider that before they tell me the army is stretched." } },
    holy_light = { { id = "tp_holy_light", text = "Darkshire's chapel lights its candles every evening, and the Light has kept us better than the Crown has. I say that as a loyal man, and I have the tax receipts to prove it." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "I once petitioned the Darkmoon Faire to come to Darkshire and lift the town's spirits. They sent a most courteous letter declining, which I filed beside the Keep's." } },
    grievance = {
      { id = "gv_1", text = "I am the mayor of a loyal town, and I am owed some courtesy for it. You have shown me precious little." },
      { id = "gv_wr", when = { grudge = { worst = "wronged" } }, text = "You spoke to me as though I were a clerk who'd forgotten his place. I am a lord of Stormwind, and I've not forgotten what you said." },
      { id = "gv_rival", when = { grudge = "rival" }, text = "You've been running errands for the Commander, I'm told. Althea has her watchers, and she seems to believe that makes her the town." },
      { id = "gv_town", when = { grudge = "town" }, text = "The council talks, and none of it about you is flattering. I can't be seen to favour someone Darkshire distrusts." },
    },
    amends = {
      { id = "am_1", text = "Do some good for Darkshire, and do it where people can see. A mayor must be seen to reward the deserving." },
      { id = "am_wr", when = { grudge = "wronged" }, text = "A little courtesy would go a long way, and it costs nothing. Address me properly next time, and we'll begin again." },
    },
    spite = {
      { id = "sp_1", text = "Stormwind sends us your sort instead of soldiers, and I'm tired of being grateful for it." },
      { id = "sp_rival", when = { grudge = "rival" }, text = "I think you've taken the Commander's side, as everyone in this town eventually does. Then go and stand on her wall." },
    },
  },
  blurts = {
    { id = "bl_1", text = "That old hermit on Raven Hill isn't harmless, whatever the watchers think. Lights burn in his hut at strange hours, and I've heard of things walking down from that hill." },
    { id = "bl_2", text = "I've written to the House of Nobles every week for a year, and not one has been answered with more than two lines and a seal. Somebody in the Keep is burying them, and I'd give a great deal to know who." },
  },
}
