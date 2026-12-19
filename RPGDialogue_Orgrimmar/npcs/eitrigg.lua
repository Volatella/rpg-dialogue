-- Eitrigg, the old Blackrock veteran at the Warchief's side in Grommash Hold. Voice: bibles/eitrigg.md
-- A tired soldier who left the old Horde in shame, owes his life to a human, and knows the Blackrock better than anyone.
local P = RPGDialogueAPI:Pack("rpgd.orgrimmar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "eitrigg", id = TODO_NPC("Eitrigg"), name = "Eitrigg",
  bible = "bibles/eitrigg.md", role = "noble", tier = "major",
  communities = { "orgrimmar" }, temper = { "calm" }, values = { "honorable", "wise", "loyal" },
  private = { "blackrock" },
  race = "Orc", likesTone = "blunt",
  notices = { "race", "soldier" },
  impression = {
    first = "He calls a human paladin named Tirion his brother, and means it.",
    third = "{name} spoke with Eitrigg in Grommash Hold, the aged Blackrock veteran who counsels the Warchief and owes his life to a human paladin.",
  },

  greetings = {


    { id = "g_rep2", when = { rep = { faction = "Orgrimmar", min = "Exalted" } }, text = "The whole city speaks your name with pride now. Thrall chose well in trusting you." },
    { id = "g_rep1", when = { rep = { faction = "Orgrimmar", min = "Honored" } }, text = "Orgrimmar honours you, and the Warchief hears of it. Few earn that, and fewer keep it." },
    { id = "g_overheard", when = { overheard = "ex_thrall_eitrigg_council" }, text = "You were close enough to hear all that, I suppose. Good, because the Warchief listens to old men, and young ones should too." },
    { id = "g_hold", text = "Speak plainly, {class}. The Warchief's hall has no patience for anything else, and neither have I." },
    { id = "g_rend", when = { questActive = TODO_QUEST("Eitrigg's Wisdom") }, text = "You carry word from the Steppes. Come here, and let me see what Goretooth has written." },
    { id = "g_rend_dead", when = { killed = { name = "Rend Blackhand" } }, text = "Rend is dead. I find I can say it without any joy, only relief." },
    { id = "g_away", when = { away = 21 }, text = "{away} gone, and you come back with new scars. Good, because an old soldier distrusts a young one without any." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 10 }, text = "You've grown into your weapons since we last spoke. I remember when I did the same, and I remember what I used them for, so choose better than I did." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "The hall talks, and it says you were caught in a lie. I served liars once, {class}, and I left the Horde over it, so think on that." },
    { id = "g_word_helped", when = { word = "helped" }, text = "They say in the Valley of Strength that you've been helping where you could. That is what the Warchief built this city for." },
    { id = "g_op_soft", when = { gossip = { topic = "warchief", stance = "soft" } }, text = "The hall tells me you think the Warchief soft. Come and say it to my face, {class}, and I'll tell you what soft looked like in the internment camps." },
    { id = "g_op_jaina", when = { gossip = { topic = "jaina", stance = "distrust" } }, text = "They tell me you still think the Lady of Theramore will betray us. Perhaps she will, but orcs said the same of me once, and they were wrong." },
  },

  notice = {
    { id = "n_undead", cat = "race", when = { race = "Scourge" },
      text = "One of the Dark Lady's people. Once you were human, and a human saved my life, so I find I look at you more kindly than most orcs do." },
    { id = "n_soldier", cat = "soldier", when = { class = "WARRIOR", race = "Orc" },
      text = "You carry yourself like a grunt who has seen a real fight. Keep your honor in front of your axe, and the axe will follow." },
  },

  start = "hello",
  nodes = {
    dd_deaths = {
      lines = {
        { id = "dd_de_default", text = "That I'd been fighting for the wrong master. I lay in the dirt with my blood running out and saw that Blackhand's Horde would never have mourned me, and it was a human, Tirion Fordring, who dragged me out of it. A warrior who dies often should ask whether the war he's dying in is worth it, young one." },
      },
      choices = {
        { text = "The Horde is worth it. I'd die for it again.", next = "BACK", reply = "Then I hope it stays worthy of you, because the Horde I left once wasn't. Thrall's Horde is better, and you keep it that way.", fx = { align = { honor = 1 } } },
        { text = "I die for my own reasons, not the Horde's.", next = "BACK", reply = "An honest answer, and an orc of my age respects honesty more than speeches. Just know your reasons well, so you can live with them.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else, Eitrigg.", next = "BACK" },
      },
    },
    xalt_eitrigg = {
      lines = {
        { id = "xalt_eitrigg_default", text = "I've talked with plenty of young ones who wanted me to swear the old Horde was glorious, and I send them off disappointed. The one you mean asked something better than that, so I remember them." },
        { id = "xalt_eitrigg_kin", when = { alt = { kin = true } }, text = "{alt}, the {altclass}. They asked me what I regretted from the Second War, and nobody asks an old soldier that, so I told them the truth and they heard me out to the end." },
      },
      choices = {
        { text = "A warrior should hear the hard truths, not the songs.", next = "BACK", reply = "I believe it too, and it's why I send the others off disappointed. The truth will keep you alive longer than any song.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Songs keep warriors fighting. The truth can wait.", next = "BACK", reply = "I've sung them too, in my time, around more fires than I can count. But the truth catches up eventually, and it's better to meet it early.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else, Eitrigg.", next = "BACK" },
      },
    },
    xorig_doom = {
      lines = { { id = "xdm_default", text = "Then we stood on the same field before Lordaeron's walls, you and I, though I doubt either of us saw much past the smoke. Tell me, when the lethargy finally lifted, what was the first thing you did with your hands?" } },
      choices = {
        { text = "I picked my axe back up.", next = "xorig_doom2", fx = { trait = { brave = 1 } } },
        { text = "I wept, Eitrigg, and I'm not ashamed of it.", next = "xorig_doom2", fx = { affinity = 1, trait = { kind = 1 } } },
      },
    },
    xorig_doom2 = {
      lines = { { id = "xdm2_default", text = "I did both, alone in the hills, while you did yours behind a camp fence. Those of us who remember the demon blood must speak of it plainly to the young ones, so do not let pride keep you quiet." } },
      choices = {
        { text = "I'll speak of it, Eitrigg.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you, Eitrigg.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_deaths", when = { deaths = { min = 20 } },
          text = "You've the look of someone who's been to the spirit healers more often than to the barber. I came near to dying once, alone in the hills of Lordaeron, and that once was enough to teach me patience, so I wonder what so many deaths are teaching you." },
        { id = "h_alt_kin", tags = { "news" }, when = { alt = { kin = true } },
          text = "I had a talk not long ago with {alt}, a {altclass} with your look about the eyes. Blood or chance, I can't say, but at my age you notice when the same fire shows up twice." },
        { id = "h_alt_higher", tags = { "news" }, when = { alt = { higher = true } },
          text = "{alt} came through here carrying more scars than you have yet, and asked me the same sort of questions you will. Whatever's between the two of you, I hope you're learning from that one and not the other way round." },
        { id = "h_default", key = true, text = "I am Eitrigg. I fought for Blackhand and for Doomhammer, I left the Horde when I learned what it had become, and a human saved my life before Thrall brought me home again. Now I stand in his hall and tell him what the old days cost us." },
        { id = "h_rend_q", tags = { "news" }, when = { questActive = TODO_QUEST("Eitrigg's Wisdom") },
          text = "Rend Blackhand alive? We thought him dead for decades, and Goretooth would not write it if he did not believe it. None know the Blackrock better than I do, so sit, and I will tell you what the Warchief must hear." },
        { id = "h_rend_done", tags = { "news" }, when = { killed = { name = "Rend Blackhand" } },
          text = "Rend called himself Warchief from his stolen mountain and called our people slaves. He died a Blackrock, as his father did, and I hope the clan's young ones learn something from how he ended." },
        { id = "h_orcwar", when = { race = "Orc", class = "WARRIOR" },
          text = "A young orc warrior in the Warchief's hall. When I was your age, I would have died for any chieftain who shouted loud enough, so learn from my mistakes and save yourself the trouble." },
        { id = "h_shaman", when = { class = "SHAMAN" },
          text = "Look at that, a shaman. When I left the old Horde, the warlocks ruled us and the spirits had turned their faces away, so seeing one of you in this hall still feels like a homecoming." },
        { id = "h_undead", when = { race = "Scourge" },
          text = "You were human once, and I owe a human my life, so you may speak freely. Few of my kind will say that to you, and I know why, but I am too old to hate by habit." },
      },
      again = {
        { id = "h_again", text = "I've more patience than most in this city think, {class}. Use some of it while it lasts." },
        { id = "h_again2", text = "An old soldier has more stories than he has hours, so pick the next one." },
        { id = "h_again3", when = { disposition = { min = 65 } }, text = "Ask what you will. I find I don't mind your questions." },
        { id = "h_tone_blunt", when = { chance = 0.5, tone = "blunt" }, text = "You say it straight, {class}. Good, because the old Horde drowned in fine words, and I have had my fill of them." },
        { id = "h_tone_blunt2", when = { chance = 0.5, tone = "blunt" }, text = "No flourishes and no flattery. Tirion spoke to me that way when I was dying in his fields, and it is how I would rather be spoken to still." },
        { id = "h_tone_polite", when = { chance = 0.5, tone = "polite" }, text = "You needn't call me elder at every turn, {class}. I am an old grunt who made bad choices, and plain words suit me better than titles." },
      },
      choices = {
        { text = "Did you know Orgrim Doomhammer?", next = "ei_orgrim" },
        { text = { normal = "I've died often enough. What did dying teach you?", polite = "I've died more than enough, elder. What did dying teach you?", blunt = "I keep dying. What did dying teach you?" }, next = "dd_deaths", when = { deaths = { min = 20 } } },
        { text = { normal = "You've spoken with someone close to me, Eitrigg.", polite = "I believe you've spoken with someone close to me, elder.", blunt = "You talked with someone close to me." }, next = "xalt_eitrigg", when = { alt = true } },
        { text = { normal = "You left the Horde? Why?", polite = "With respect, elder, why did you leave the Horde?", blunt = "Why did you leave the Horde?" }, next = "leaving" },
        { text = { normal = "Who saved your life?", polite = "If I may ask, elder, who saved your life?", blunt = "Who saved your life, then?" }, next = "tirion" },
        { text = { normal = "Tell me about the Blackrock clan.", polite = "I'd be grateful to hear about the Blackrock clan, elder.", blunt = "Tell me about the Blackrock." }, next = "blackrock" },
        { text = { normal = "What do you think of the Warchief?", polite = "If I may ask, elder, what do you think of the Warchief?", blunt = "What do you make of Thrall?" }, next = "thrall" },
        { text = { normal = "Goretooth sent me. Rend Blackhand lives.", polite = "Goretooth sent me to you, elder. Rend Blackhand lives.", blunt = "Goretooth sent me, and Rend lives." }, next = "rend", when = { questActive = TODO_QUEST("Eitrigg's Wisdom") } },
        { text = { normal = "Rend Blackhand is dead. I was there.", polite = "Rend Blackhand is dead, elder, and I was there to see it.", blunt = "Rend is dead, and I was there." }, next = "rend_dead", when = { killed = { name = "Rend Blackhand" } } },
        { text = { normal = "How should a warrior carry his honor?", polite = "If I may, elder, how should a warrior carry his honor?", blunt = "How does a warrior carry his honor?" }, next = "warrior", when = { class = "WARRIOR" } },
        { text = { normal = "You must hate my kind, since I was human once.", polite = "With respect, elder, you must hate my kind, since I was human once.", blunt = "I was human once, so you must hate my kind." }, next = "forsaken", when = { race = "Scourge" } },
        { text = { normal = "I fought under Doomhammer too, Eitrigg, and then sat in the camps.", polite = "I fought under Doomhammer too, elder, and then sat in the camps.", blunt = "I fought under Doomhammer too, then rotted in the camps." }, next = "xorig_doom", when = { origin = "orc_doomhammer_veteran" } },
        { text = { normal = "I'll leave you to the Warchief.", polite = "I'll leave you to the Warchief, elder, and thank you.", blunt = "I'll be off, then." }, next = "END" },
      },
    },
    ei_orgrim = {
      lines = {
        { id = "eio_default", narr = "The old orc leans on the haft of his axe and is quiet for a breath.", text = "I marched under him when he was still Blackhand's second, and I watched him put Blackhand in the ground and take the Horde. He was the best warchief the old Horde ever had, and the only one who ever looked ashamed of what we were becoming." },
      },
      choices = {
        { text = "Ashamed? What did he have to be ashamed of?", next = "ei_or_shame" },
        { text = "How did he die?", next = "ei_or_death" },
        { text = "He killed his chieftain. That's no kind of honor.", next = "ei_or_traitor", fx = { align = { honor = 1 } } },
        { text = "Blackhand was a puppet. Orgrim did what had to be done.", next = "ei_or_needed", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ei_or_shame = {
      lines = {
        { id = "eios_default", text = "He knew what Gul'dan was. He knew what the warlocks were doing to us, and he hunted them where he could. But he still needed their magic to win, and he hated himself for it. I saw it in his eyes every time a death knight rode past." },
      },
      choices = {
        { text = "That sounds like Thrall.", next = "BACK", reply = "Aye. Thrall carries that hammer for a reason, pup.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ei_or_death = {
      lines = {
        { id = "eiod_default", text = "He broke out of the humans' prison, found the boy Thrall, and marched with him to free the camps. A paladin's lance took him in the back during the fighting at one of the camps, and he died with his armor and hammer passed to his chieftain's son. I'd call that a good death, as they go." },
      },
      choices = {
        { text = "A good death, then.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ei_or_traitor = {
      lines = {
        { id = "eiot_default", narr = "He snorts.", text = "It was a common enough view, back then. But Blackhand was Gul'dan's hound, and Orgrim knew it. Sometimes honor means killing the chieftain before he kills the clan. I've had years in the mountains to think on that." },
      },
      choices = {
        { text = "Fair enough, old one.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ei_or_needed = {
      lines = {
        { id = "eion_default", text = "Hmph. You'd have fit in the old Horde, then. Maybe that's a compliment, maybe not. Orgrim would have said the same, then cursed himself for it later." },
      },
      choices = {
        { text = "I'll take it as one.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    leaving = {
      lines = { { id = "lv_default", text = "After the Second War, the Horde was beaten and scattered, and I had time to think on things Garona once told me about Gul'dan and the warlocks. I came to believe her, and once I believed her I could not wear the Horde's colors, so I went north to die somewhere quiet." } },
      choices = {
        { text = "Garona? The half-orc?", next = "garona" },
        { text = "And you didn't die.", next = "tirion" },
        { text = "Can we turn to something else, Eitrigg?", next = "BACK" },
      },
    },
    garona = {
      lines = { { id = "ga_default", text = "She served Gul'dan and the council, and she knew what they were before any of us. Most orcs remember her as a traitor or a tool, and I remember that she told the truth when it could have cost her everything." } },
      choices = {
        { text = "Truth told at a cost is worth the most.", next = "BACK", reply = "She paid for it, more than most will ever know. I hope you'll remember that when you hear her name.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A spy who switches masters is still a spy.", next = "BACK", reply = "Maybe, but a spy who tells the truth at the end is worth more than a loyal liar. I'll not judge her harshly.", fx = { align = { honor = -1 } } },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    tirion = {
      big = true,
      lines = { { id = "ti_default", key = true, text = "A paladin named Tirion Fordring found me living in an old tower near Hearthglen. We fought, the tower came down, and I pulled him out of the rubble because I was too tired of killing to leave him there." } },
      choices = {
        { text = "And then?", next = "tirion2" },
        { text = "An orc saving a paladin. What happened then?", next = "tirion2" },
      },
    },
    tirion2 = {
      lines = { { id = "t2_default", text = "His own people came to take me to Stratholme for execution, and Tirion stood between us. For that, they stripped him of his title and his lands, and still he came for me, with Thrall and the new Horde beside him." } },
      choices = {
        { text = "Where is Tirion now?", next = "tirion3" },
        { text = "He gave everything for you. Where is he now?", next = "tirion3" },
      },
    },
    tirion3 = {
      big = true,
      lines = {
        { id = "t3_default", text = "Exiled, last I heard, living alone somewhere in the Plaguelands his kingdom became. I call him my brother, and I mean it as I mean nothing else, and some of my people will never forgive me for that." },
      },
      choices = {
        { text = "Honor doesn't care what race it's born in.", next = "BACK", reply = "It doesn't, and Tirion proved it to me. I'm glad to hear a young orc say so.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "Humans killed our people. Debts to them are foolish.", next = "BACK", reply = "Foolish, is it? You'd have me forget the man who saved my life. I won't, and I don't ask you to understand it.", fx = { affinity = -1, align = { honor = -1 } } },
        { text = "I'd guess Thrall shares your view.", tag = "Persuade", next = "thrall_secret",
          check = { pass = { any = { { disposition = { min = 65 } }, { race = "Scourge" }, { trait = "kind" }, { class = "PALADIN" } } } },
          fail = { next = "thrall_closed", fx = { affinity = -1 } } },
      },
    },
    thrall_secret = {
      lines = { { id = "ts_default", text = "He does, more than he can say in this hall. Thrall was raised by humans, the worst of them and one of the best, and he knows better than any orc that both kinds exist. He cannot say so aloud while the grunts still remember the camps, so I say it for him when it needs saying." } },
      choices = {
        { text = "Then you're his voice in some things.", next = "BACK", fx = { affinity = 2 } },
        { text = "I'll keep that between us.", next = "BACK", fx = { affinity = 1, trait = { cautious = 1 } } },
      },
    },
    thrall_closed = {
      lines = { { id = "tc_default", text = "The Warchief's mind is his own to speak, {class}, not mine to lend out to whoever asks. Ask him yourself, if you have the nerve." } },
      choices = { { text = "I'll remember that. Something else.", next = "BACK" } },
    },
    blackrock = {
      lines = { { id = "br_default", text = "My father was a Blackrock, and his father before him, and so am I. But before anything else I am an orc, and that means honor first, and the Blackrock who follow Rend in the mountains have forgotten it." } },
      choices = {
        { text = "Where are the Blackrock now?", next = "blackrock_now", fx = { learn = { "blackrock" } } },
        { text = "You still seem bound to them.", next = "blackrock_bound" },
      },
    },
    blackrock_now = {
      lines = { { id = "bn_default", text = "In Blackrock Mountain, far to the east, in the Burning Steppes, holding the spire with dragons and ogres for allies. They call themselves the true Horde and call us slaves to a soft Warchief." } },
      choices = {
        { text = "Then they'll learn otherwise.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    blackrock_bound = {
      big = true,
      lines = { { id = "bb_default", text = "Bound by blood, yes, and that is why their shame is mine to answer. If I could pull one young Blackrock out of that mountain and bring him here, I would trade every battle I won for Blackhand to do it." } },
      choices = {
        { text = "Some of them might still be saved.", next = "BACK", reply = "Some might, and I'll keep hoping it. If you ever find one who wants to leave, bring him to me.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "They chose their side. Let them die on it.", next = "BACK", reply = "Many will, and I'll grieve them anyway, because they're still my blood. That's the shame I carry.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, Eitrigg.", next = "BACK" },
      },
    },
    thrall = {
      lines = { { id = "th_default", text = "The Warchief listens, which no chieftain of my youth ever did. He hears the old soldiers and the shamans and the trolls and the tauren, and then he decides, and the deciding is lonelier than any of you know." } },
      choices = {
        { text = "Then he's lucky to have you.", next = "BACK", fx = { affinity = 1 } },
        { text = "Some say he's too soft on the Alliance.", next = "soft" },
      },
    },
    soft = {
      lines = { { id = "so_default", text = "They called me soft too, for carrying a human paladin out of a fallen tower. Peace with the Alliance is not softness, it is the hardest thing the Warchief has ever tried, and it may fail, but it is worth the trying." } },
      choices = {
        { text = "Peace is worth the risk.", next = "BACK", reply = "It is. Say that in the Valley of Strength sometime, where the grunts can hear it, because the Warchief needs more voices like yours.", fx = { affinity = 1, align = { order = 1 }, opinion = { peace = "for" } } },
        { text = "The Alliance only understands strength.", next = "BACK", reply = "They understand it, aye, but they also understand honor, as Tirion showed me. Don't judge them all by their worst.", fx = { align = { order = -1 }, opinion = { peace = "against" } } },
        { text = "And Jaina Proudmoore? Does the Warchief trust her too far?", next = "jaina_op" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    rend = {
      big = true,
      lines = { { id = "re_default", text = "Rend was Blackhand's son, and he and his brother Maim fled into the mountain when the Horde fell. If he lives and leads the Blackrock, then every Blackrock in that mountain is a sword pointed at this city, so take this to the Warchief at once and tell him Eitrigg agrees: no orc should be denied his vengeance." } },
      choices = {
        { text = "I'll go to the Warchief now.", next = "END", fx = { affinity = 1 } },
        { text = "So you knew Rend.", next = "rend_knew" },
      },
    },
    rend_knew = {
      lines = { { id = "rk_default", text = "I knew his father better, and that was enough. Blackhand drank the blood and called it strength, and his sons learned at his knee, so do not expect Rend to bargain or to break." } },
      choices = { { text = "Then I'll go to Thrall.", next = "END", fx = { learn = { "blackrock" } } } },
    },
    rend_dead = {
      lines = { { id = "rd_default", text = "Then I thank you, and I will not pretend to mourn him. I knew his father, and I hoped the son might turn out better, and he didn't, so now the young Blackrock in that mountain have one less voice telling them lies." } },
      choices = { { text = "It was a hard fight.", next = "BACK", fx = { affinity = 2 } } },
    },
    warrior = {
      lines = { { id = "wa_default", text = "In front of you, where your enemy can see it. If you ever have to hide what you did with your axe, then you did the wrong thing with it, and I learned that one far too late." } },
      choices = {
        { text = "I'll keep it in front, then.", next = "BACK", reply = "Keep it there, and you'll never lie awake wondering whether you did right. I've done enough of that for both of us.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Winning matters more than how it looks.", next = "BACK", reply = "Until you have to live with how you won. I learned that one far too late, and I hope you don't.", fx = { align = { honor = -1 } } },
      },
    },
    jaina_op = {
      lines = {
        { id = "jo_default", text = "He trusts her, and she earned it when she chose us over her own father at Theramore. I have never met the woman, so tell me, {class}, since the young ones always have a view: what do you make of her?" },
        { id = "jo_undead", when = { race = "Scourge" }, text = "You may have heard her name before you died, when she was a student in Dalaran. The Warchief trusts her, and she earned it at Theramore, but I would hear what one of the Dark Lady's people makes of her." },
      },
      choices = {
        { text = "She chose honor over her own blood. I respect that.", next = "jaina_respect", fx = { affinity = 1, align = { honor = 1 }, opinion = { jaina = "respect" } } },
        { text = "A woman who'd let her father die will betray anyone.", next = "jaina_distrust", fx = { align = { honor = -1 }, opinion = { jaina = "distrust" } } },
        { text = "She's useful while she keeps Theramore's soldiers at home.", next = "jaina_useful", fx = { trait = { skeptical = 1 }, opinion = { jaina = "useful" } } },
        { text = "She sailed west and left Lordaeron to the plague.", next = "jaina_hate", when = { race = "Scourge" }, fx = { opinion = { jaina = "hate" } } },
        { text = "I've no view on her yet, Eitrigg.", next = "BACK" },
      },
    },
    jaina_respect = {
      lines = { { id = "jr_default", text = "So do I, and so does the Warchief. Honor that costs you your own family is the only kind I fully believe in, because I know what mine cost me." } },
      choices = { { text = "I have another question for you, Eitrigg.", next = "BACK" } },
    },
    jaina_distrust = {
      lines = { { id = "jd_default", text = "Tirion's own people turned on him for my sake, and I call that honor, not betrayal. Think on why you would judge her differently, and whether the reason does you credit." } },
      choices = { { text = "I'll think on it.", next = "BACK" } },
    },
    jaina_useful = {
      lines = { { id = "ju_default", text = "That's a quartermaster's answer, and it isn't wrong. Only don't let the Warchief hear you weigh his friends like sacks of grain, because he never weighs his." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    jaina_hate = {
      lines = { { id = "jh_default", text = "Many of your people say the same, and I won't argue with the dead about what they lost. Only remember that she and the Warchief stood together at Hyjal when the whole world might have burned." } },
      choices = { { text = "I'll remember. Something else.", next = "BACK" } },
    },
    forsaken = {
      lines = { { id = "fo_default", text = "No. Humans and orcs both did terrible things, and your people are paying a price neither of ours ever paid. Serve the Horde well, and you'll find this old orc on your side when the others mutter." } },
      choices = { { text = "I'll hold you to that, old soldier.", next = "BACK", fx = { affinity = 2 } } },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "I've been praised by better liars than you, {class}, so I know honest words when I hear them. I'll take those, and I thank you for them." },
        { id = "s2", text = "An old orc doesn't hear much of that, and less still that he believes. You meant it, I think, and so it sits well with me." },
      },
      fail = {
        { id = "f1", text = "Save the honey for the merchants in the Drag, because I spent too many years among flatterers in Blackrock Spire to have any taste left for it." },
        { id = "f2", text = "I know what I am and what I've done, and neither deserves words that sweet. Speak plainly to me or don't speak at all." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! It's been a long time since anyone in this hall dared prod the old deserter, and I find I've missed it. You have a spine, and the Horde can use it." },
        { id = "s2", text = "You've a sharp tongue, and you aimed it at me without flinching, which is more than most of the Warchief's guards would do. I respect that, though I'd not make a habit of it." },
      },
      fail = {
        { id = "f1", text = "I've been called worse by orcs I had to kill afterward, so your jabs fall well short. Mind your tongue in the Warchief's hall." },
        { id = "f2", text = "A pup barks at an old wolf because it doesn't yet know what teeth are for. I'll let it pass once, and only once." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "I've stood before warlords, and few of them had that look in their eye. I'm too old to fear you, but I'm not too old to take you seriously, and I do." },
        { id = "s2", text = "There's real strength behind that, and I'd be a fool to pretend otherwise. Very well, you have my attention, and I'll not waste yours." },
      },
      fail = {
        { id = "f1", text = "I stood on a human gallows in Stratholme with the rope around my neck, and I didn't beg then. You'll have to do far better than that to move me." },
        { id = "f2", text = "Threats work on those who still have something to lose, and I gave most of that up in the hills of Lordaeron. Lower your voice, {class}, because you shame yourself." },
      },
    },
  },
  confides = {
    { id = "cnf_1", text = "Blackrock grunts mark their patrol routes with scratched sigils at shoulder height, and anyone who knows the signs can read where the next sentry stands." },
    { id = "cnf_2", text = "The Warchief's guards in this hold change watch an hour before dawn, and that is when the bold ones bring Thrall their quiet business." },
    { id = "cnf_3", text = "Tirion Fordring lives in a hut by the water in the Eastern Plaguelands, at the edge of the woods, and he will speak with an orc who comes in peace." },
  },
  blurts = {
    { id = "bl1", text = "Rend keeps his throne in the upper halls of Blackrock Spire, behind his arena and his dragons. He calls himself Warchief because he could never bear that Thrall carries the name." },
    { id = "bl2", text = "Tirion Fordring lives alone in a hut in the Plaguelands, cast out by his own order for sparing my life. If you ever pass that way, he would welcome word that I still live." },
    { id = "bl3", text = "There are Blackrock grunts in that mountain who follow Rend only because they fear the dragons more than him. I have never told the Warchief how many, because I do not truly know." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "At your age I was a worse soldier than you, {class}, because you seem to know what you fight for. I had to lose everything before I learned that much." },
      { id = "rg_2", when = { fondness = "earned" }, text = "Twice now you've done right by me and asked nothing for it. A human did the same for me once in Lordaeron, and I have measured people by that ever since." },
      { id = "rg_3", when = { fondness = "values" }, text = "You keep your honor where I can see it, and you don't make a show of it. That is the kind of orc Thrall hoped to raise from the camps, whatever blood you carry." },
      { id = "rg_al", when = { alignment = { axis = "honor", min = 30 } }, text = "Your word holds, {name}, and the hall knows it. In the old Horde we had strength to spare and no word worth anything, so I value yours above most things here." },
    },
    confide = {
      { id = "cf_1", text = "I do not sleep well in this hold, and I walk the Valley of Strength before dawn when only the peons are awake. An old deserter is never quite at ease under a warchief's roof, even a good one." },
      { id = "cf_2", text = "I still know Blackrock signs and war-cries, and I could walk halfway into Rend's Spire before anyone thought to question me. That is not a thing I am proud of knowing." },
    },
    trust = {
      { id = "tr_1", text = "Trust the Warchief, and trust the grunts who stood in the camps and came out still decent. Those who boast of the old wars, keep at a distance, because most of them miss the wrong parts." },
      { id = "tr_2", text = "Trust the Kor'kron at the door with the Warchief's life and Vol'jin with the city's secrets. As for the Cleft of Shadow, trust nothing that comes up those stairs smiling." },
    },
    watchout = {
      { id = "wo_1", text = "Watch for orcs who talk fondly of the days before Thrall, when the clans had warlocks and no shame. That fondness is how the Burning Blade finds its recruits." },
      { id = "wo_2", text = "If your road takes you near Blackrock Mountain, do not trust a Blackrock who claims he wants to come home. Some do, but Rend sends the others." },
    },
    worries = {
      { id = "wy_1", text = "I worry that the young ones think the Horde was always this. They never saw what we were under Blackhand and Gul'dan, and what you never saw, you cannot fear properly." },
      { id = "wy_2", text = "Tirion Fordring is alone in the Plaguelands with the dead all around him, and I owe him my life. Every season I hear nothing, I fear the worst." },
    },
    hopes = {
      { id = "hp_1", text = "Before I die, I want to see Rend fall, not for vengeance, but so the Blackrock name can mean something other than slavery to dragons. My clan deserves a better end than him." },
      { id = "hp_2", text = "Someday I mean to stand in front of Tirion again and tell him his mercy was not wasted. I would like to say it while we both still have breath." },
    },
    favor = {
      { id = "fv_1", text = "If you ever ride through the Plaguelands, look for an old man in a hut by the water and tell him Eitrigg still lives. That is all I would ever ask of you." },
      { id = "fv_2", text = "Fight the Blackrock in their Spire if you have the strength, and spare those who throw down their weapons. Some of them were boys when Rend took them." },
    },
    friendship = {
      { id = "fr_1", text = "I do, {name}. I have had few friends in my life, and two of them were not orcs, so you are in strange company, but good company." },
      { id = "fr_2", when = { fondness = { best = "earned" } }, text = "A friend is someone whose deeds you have seen when nobody else was watching. I have seen yours, and I count you one gladly." },
    },
    never_told = {
      { id = "nt_1", text = "When the humans put the rope around my neck in Stratholme, I was not afraid to die. I was afraid that no one would remember I had walked away from the Horde, and that I would die as only a Blackrock." },
      { id = "nt_2", text = "Some nights I still hear the war drums of the Second War, and my hands remember what they did to the beat. I have never told the Warchief, because he would only look at me with kindness, and I could not bear it." },
    },
    grievance = {
      { id = "gv1", text = "I have known too many orcs who mistook cruelty for strength, and you remind me of them. I left the Horde once over that sort, and I am too old to keep quiet about it now." },
      { id = "gv_wronged", when = { grudge = "wronged" }, text = "You spoke to me as if I were some broken old deserter good for nothing but sitting in the Warchief's shadow. I have been called that before, and I liked it no better then." },
      { id = "gv_values", when = { grudge = "values" }, text = "Honor is the only thing that separates the Horde from the Blackrock in their mountain. I have watched how you carry yours, and I find it thin." },
      { id = "gv_enemy", when = { grudge = "enemy" }, text = "You stand in Grommash Hold under the wrong banner. I owe my life to one human, but that debt does not extend to every one who walks in here." },
    },
    amends = {
      { id = "am1", text = "Deeds, not words. Fight for something better than yourself, and let the Warchief's people see you do it." },
      { id = "am_wronged", when = { grudge = "wronged" }, text = "Speak to me as one soldier speaks to another, plainly and without the sneer. I will hear you if you do." },
    },
    spite = {
      { id = "sp1", text = "You remind me of myself at your age: strong and blind and pleased with yourself. It took me years in the hills to undo it, and I doubt you have the patience." },
      { id = "sp_values", when = { grudge = { worst = "values" } }, text = "I think Rend Blackhand would have found a place for you in his Spire. That is the worst thing I know how to say about anyone." },
    },
    _gated = {
      { id = "gt1", text = "That's a thing I speak of with those who've earned it, and you haven't yet. Show me what kind of {class} you are, and ask again." },
      { id = "gt2", text = "I'll keep that to myself for now, because I don't know you well enough to hand you the heavier parts of my life." },
    },
    knows = {
      { id = "tp_knows", text = "I have lived long enough to have opinions about most things, and to know which ones are worth saying aloud. Ask, and I'll tell you what I can." },
      { id = "tp_knows_warm", when = { disposition = { min = 65 } }, text = "Sit, then, and ask. I tell you more than I tell most, and I think you know why." },
    },
    background = { { id = "tp_bg", text = "A Blackrock grunt, then a deserter, then a prisoner, and now an old man at the Warchief's elbow. The middle part is the only part I'm proud of." } },
    advice = { { id = "tp_ad", text = "Never follow a leader because he shouts the loudest. I did that for most of my life, and I am still paying for it." } },
    blackrock = {
      { id = "tp_br", text = "My clan, and my shame. They hold the mountain in the east and call it the true Horde, and they are wrong.", next = "blackrock" },
      { id = "tp_br2", text = "The Blackrock were the strongest clan in the Horde once. Strength without honor rots, and they are the proof." },
    },
    scarlet_crusade = { { id = "tp_sc", text = "Fanatics who wear the Light like armor. Tirion was everything they claim to be, and his own people cast him out for it." } },
    burning_blade = { { id = "tp_bb", text = "Orcs still bowing to demons, after everything the demons cost us. The Warchief is patient with them, and I am not." } },
    holy_light = { { id = "tp_holy_light", text = "I've seen the Light work through a human who chose an orc's life over his own oath. Tirion Fordring lost everything for it, and I still don't understand the Light, but I understand him." } },
    forsaken = { { id = "tp_forsaken", text = "The Forsaken were Lordaeron's people once, the same people Tirion swore to protect. I try to remember that when they make my skin crawl, and mostly I manage." } },
    second_war = { { id = "tp_second_war", text = "I fought for the old Horde in the Second War, and I fought well, and I fought for the wrong reasons. When I understood that, I walked away, and I'd still be walking if Thrall hadn't found me." } },
    internment = { { id = "tp_internment", text = "I was never in the camps, because I went into the hills alone and stayed there. I've heard enough from those who were to know I was lucky." } },
    lordaeron = { { id = "tp_lordaeron", text = "I lived in the hills of Lordaeron for years, alone, and I watched that kingdom die from the edges in. It was a beautiful land once, and the humans who loved it deserved better." } },
    thrall = { { id = "tp_thrall", text = "Thrall is Durotan's son, and he has Durotan's honour, and something else besides that none of us had. He gave me back my place among my people, and he asked nothing for it." } },
    scourge = { { id = "tp_scourge", text = "The Scourge took Lordaeron, and Tirion is still there, somewhere, watching it rot. If I could, I'd go back and stand beside him, but the Warchief needs me here." } },
    stratholme = { { id = "tp_stratholme", text = "Stratholme was a city of humans, and their prince put the whole city to the sword rather than let the plague take it. Tirion told me about it once, and he didn't sleep that night." } },
    _none = { { id = "tp_none", text = "I don't know that one, and I'll not guess at it. Old soldiers who pretend tend to get young ones killed." } },
  },
}
