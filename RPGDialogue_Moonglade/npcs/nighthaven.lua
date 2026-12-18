-- Nighthaven and the Shrine of Remulos. Voice: bibles/nighthaven.md
-- Moonglade is neutral: nothing here assumes the player's faction.
local P = RPGDialogueAPI:Pack("rpgd.moonglade")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "remulos", id = TODO_NPC("Keeper Remulos"), name = "Keeper Remulos",
  bible = "bibles/nighthaven.md", role = "noble", tier = "major",
  communities = { "nighthaven" }, temper = { "serene" }, values = { "protective", "firm" },
  likesTone = "polite",
  spiritSensitive = true,
  prejudice = { class = "WARLOCK", amount = 12, why = "Son of Cenarius, slain by orcs drunk on Mannoroth's blood; fought the Legion at Hyjal." },
  notices = { "form", "fel", "race" },
  impression = {
    first = "A quiet sadness creeps in when he asks about Teldrassil's new tree.",
    third = "{name} met Keeper Remulos, son of Cenarius, who guards Moonglade for every druid whatever banner they fly.",
  },

  greetings = {


    { id = "g_rep2", when = { rep = { faction = "Cenarion Circle", min = "Exalted" } }, text = "There are archdruids who have done less for the balance than you have. Moonglade is your home whenever you need one." },
    { id = "g_rep1", when = { rep = { faction = "Cenarion Circle", min = "Honored" } }, text = "The Circle speaks well of you, little one, and the glade hears what the Circle says. Sit, and be welcome in my father's grove." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "My father died to orcs drunk on a demon's blood, and you drink from the same well. You may rest in this glade, but do not mistake me for your friend." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "Something of the Nether walks in my father's glade again. Speak, mortal, and keep it away from the water." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You have come to Moonglade often and kept its peace each time. I still feel the Nether on you, but I will grant that you have not let it loose here." },
    { id = "g_glade", text = "Be welcome in Moonglade, little one. Every creature that comes in peace may rest here." },
    { id = "g_druid", when = { class = "DRUID" }, text = "A child of the Circle. Come, walk with me a little, for the glade is glad of you." },
    { id = "g_initiate", when = { origin = "nightelf_druid_initiate" }, text = "One of the Circle's sleepers, newly woken, and still rubbing the Dream from your eyes. Come, little one, for the glade is the one place in this world that stayed as you left it." },
    { id = "g_back", when = { metBefore = true }, text = "You return. The trees remember your step, and so do I." },
    { id = "g_away", when = { away = 14 }, text = "You have been away {away}, little one, and Moonglade has waited as it waits for everything, patiently. Rest here, and tell me what the world has done to you." },
    { id = "g_away_long", when = { away = { min = 60, levels = 10 } }, text = "You have been gone {away} and grown much in that time, little one, and I can see the long roads in your step. Rest awhile, for Moonglade is patient with all who return to it." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You have grown since we last spoke, as a sapling grows between one spring and the next, so take care that you grow straight, little one, for strength bends easily." },
    { id = "g_word_angered", when = { word = "angered" }, text = "I am told that one of the glade's folk parted from you in anger, little one, and Moonglade is a place of peace. I trust you will remember that, as all who walk here must." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "One of the glade's folk spoke warmly of you to me today, and such words carry far in Moonglade, so the trees are glad of you, little one, and so am I." },
  },

  notice = {
    { id = "n_forsaken", cat = "race", when = { race = "Scourge" },
      text = "The dead walk into Moonglade, and the glade lets them. I have never seen it before, and I find I am more curious than afraid." },
    { id = "n_bear", cat = "form", when = { form = "bear" },
      text = "You wear the bear well: heavy, patient, slow to anger. Let the shape teach you while you wear it." },
    { id = "n_cat", cat = "form", when = { form = "cat" },
      text = "Swift and quiet, I see. The cat's is a sharp lesson, so mind it doesn't teach you only how to hunt." },
    { id = "n_warlock", cat = "fel", place = "before", when = { class = "WARLOCK" },
      text = "The fel clings to you like smoke to a cloak. You may stand here, but you may not call upon it here. Do we understand each other?" },
    { id = "n_skyborne_druid", cat = "race", when = { race = "Skyborne", class = "DRUID" },
      text = "You honour the winds first, and the moon after, if at all; I know it. The Circle has never asked every druid to kneel to the same sky." },
  },

  start = "hello",
  nodes = {
    d_road = {
      hub = true,
      lines = {
        { id = "dr_rmr_default", text = "Ask, little one. The Circle is wider than Moonglade, and I would have you know its whole shape, the gentle parts and the quarrelsome ones alike." },
        { id = "dr_rmr_tauren", when = { race = "Tauren" }, text = "Ask, child of the Earth Mother. You came into the Circle late and you have walked its roads faithfully, and you have earned the whole of its shape, the quarrelsome parts included." },
      },
      again = {
        { id = "dr_rmr_again", text = "The trees are patient, little one, and so am I. What more of the Circle?" },
        { id = "dr_rmr_again2", text = "I would rather you heard these things from me than from the quarrel itself." },
      },
      choices = {
        { text = "Darnassus and Thunder Bluff hardly speak. Is the Circle breaking?", next = "d_split" },
        { text = "What is the Emerald Circle doing in Felwood?", next = "d_emerald", when = { minLevel = 40 } },
        { text = "What's the Circle doing so far south, at Cenarion Hold?", next = "d_hold", when = { minLevel = 50 } },
        { text = "Something is wrong in the Dream, isn't it, Keeper?", next = "d_dream", when = { minLevel = 50 } },
        { text = "Where does Malfurion sleep, Keeper?", next = "d_storm", when = { minLevel = 60 } },
        { text = "Some kaldorei still resent that you taught my people.", next = "d_tauren", when = { race = "Tauren" } },
        { text = "Do the shen'dorei truly belong in your Circle?", next = "d_sky", when = { race = "Skyborne" } },
        { text = "Enough of the Circle for now, Keeper.", next = "BACK" },
      },
    },
    d_split = {
      big = true,
      lines = { { id = "dr_rms_default", text = "It is not breaking, little one, but it is stretched, the way a bough stretches in the wind. Darnassus looks to its Arch Druid and Thunder Bluff to Hamuul Runetotem, and both look to Moonglade when they remember to, and my task is to keep the glade a place they cannot help but remember." } },
      choices = {
        { text = "Then I'll be a druid of the glade first, not of a city.", next = "d_road", reply = "Then the glade is glad of you, and you will be caught between the cities often. Bear it gently, little one.", fx = { affinity = 2, align = { order = -1 }, opinion = { druids = "balance" } } },
        { text = "Each people should lead its own druids, Keeper. That's natural.", next = "d_road", reply = "Perhaps it is, as herds keep to their own pastures. Only remember that the forest does not know which herd is grazing it.", fx = { align = { order = 1 }, opinion = { druids = "wary" } } },
        { text = "What does Hamuul Runetotem make of it?", next = "d_split2" },
        { text = "Let me ask you about something else, Keeper.", next = "d_road" },
      },
    },
    d_split2 = {
      lines = { { id = "dr_rms2_default", text = "Hamuul thinks as a tauren thinks, slowly and kindly, and with little patience for the Arch Druid's pride. He has never asked anything of the Circle but teaching, and I have never refused him, and that has made some in Darnassus very cross with us both." } },
      choices = { { text = "I had something else on my mind, Keeper.", next = "d_road", fx = { learn = { "cenarion_circle" } } } },
    },
    d_emerald = {
      big = true,
      lines = { { id = "dr_rme_default", text = "The Emerald Circle are druids who chose to stay in Felwood when every sensible creature fled it, and they cleanse what they can, a pool, a songflower, a single grove at a time. They are few and tired, and the corruption is patient, and still they write to me as though they expect to win." } },
      choices = {
        { text = "They will win. A grove at a time is still winning.", next = "d_road", reply = "So I tell myself on the long nights. Go and help them, little one, and let me be right.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Felwood is lost. Spend the Circle's strength on living forests.", next = "d_road", reply = "Many say so, even in my glade. But a druid who abandons a dying forest has decided which life is worth saving, and that was never ours to decide.", fx = { align = { light = -1 } } },
        { text = "Who leads them, out there?", next = "d_emerald2" },
        { text = "Can we turn to something else, Keeper?", next = "d_road" },
      },
    },
    d_emerald2 = {
      lines = { { id = "dr_rme2_default", text = "No one, as the cities would understand leading. Eridan Bluewind plants her seedlings every morning, and Kelek reads the furbolgs' sorrows, and the others cleanse what they can reach, and between them they do more than any council I have sat with." } },
      choices = { { text = "Let's speak of something else, Keeper.", next = "d_road" } },
    },
    d_hold = {
      big = true,
      lines = { { id = "dr_rmh_default", text = "The desert was green once, little one, before an old war burned it, and something sleeps beneath those sands that the Circle swore long ago to watch. Cenarion Hold is that oath kept, by tauren and kaldorei shoulder to shoulder. There the Circle's quarrels are forgotten, for there is no time for them." } },
      choices = {
        { text = "The Hold should mend the desert, not only fight it.", next = "d_road", reply = "It should, and its druids would like nothing better. But you cannot plant a grove while the ground is still moving under you, little one.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Then send claws, Keeper, not healers. It's a war.", next = "d_road", reply = "Commander Mar'alith would agree with you, and he has buried more of his druids than I like to count. Go to him, if that is your heart.", fx = { align = { light = -1 } } },
        { text = "What sleeps beneath the sands?", next = "d_hold2" },
        { text = "I had something else on my mind, Keeper.", next = "d_road" },
      },
    },
    d_hold2 = {
      lines = { { id = "dr_rmh2_default", text = "Something the old war sealed and did not kill, little one, behind a wall the dragons raised. I will say no more than that in the open air, for the Hold's druids write that the sands have begun to listen." } },
      choices = { { text = "Let me take this another way, Keeper.", next = "d_road", fx = { trait = { cautious = 1 } } } },
    },
    d_dream = {
      big = true,
      lines = { { id = "dr_rmd_default", text = "Yes, little one, though I would rather say it quietly. The green dragons who guard the Dream's gates beside the great trees have been seen restless, and some of the druids who sleep in the barrow dens wake slow and troubled, speaking of shadow where there should be green, and I do not yet know what sours it." } },
      choices = {
        { text = "Then the Circle must go in and find out.", next = "d_road", reply = "Brave, and perhaps foolish, and I have thought the same at dawn. Not yet, little one, but when I know where to send you, I will.", fx = { align = { order = -1 }, learn = { "emerald_dream" } } },
        { text = "Then wake the sleepers, and keep the gates shut.", next = "d_road", reply = "That is the cautious road, and the Circle may take it yet. But the Dream is where Malfurion walks, and I cannot shut a door on my father's pupil.", fx = { align = { order = 1 }, learn = { "emerald_dream" } } },
        { text = "Which great trees, Keeper?", next = "d_dream2" },
        { text = "Let me take this another way, Keeper.", next = "d_road" },
      },
    },
    d_dream2 = {
      lines = { { id = "dr_rmd2_default", text = "There are four, in Ashenvale and Feralas, in Duskwood and the Hinterlands, each beside a gate into the Dream and each watched over by the Circle as well as it can be. If you pass one and the air there tastes of rot, come and tell me, little one, whatever hour it is." } },
      choices = { { text = "I'd like to talk about something else, Keeper.", next = "d_road" } },
    },
    d_storm = {
      big = true,
      lines = { { id = "dr_rmst_default", text = "Beneath the hills by the lake, in the Stormrage Barrow Dens, where the deepest sleepers lie. His body rests there and his spirit walks the Dream, and he has walked it so long that some of the young ones speak of him as a story rather than a druid who will one day wake." } },
      choices = {
        { text = "He'll wake when we need him most. I believe that.", next = "d_road", reply = "So I believe, little one, on most days. On the others I sit by his den and tell him what the world is doing, in case he can hear.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "We can't wait on Malfurion. The Circle must lead itself.", next = "d_road", reply = "You are right, and I think he would say so himself. He did not teach us so that we would sit and wait for him.", fx = { align = { order = -1 } } },
        { text = "May I see the barrow dens?", next = "d_storm2" },
        { text = "Can we turn to something else, Keeper?", next = "d_road" },
      },
    },
    d_storm2 = {
      lines = { { id = "dr_rmst2_default", text = "The wardens let druids walk the outer halls if they walk softly and wake no one, and you are welcome to. The deepest den is mine to keep, and I go there alone, and I would ask you not to follow." } },
      choices = { { text = "I had something else on my mind, Keeper.", next = "d_road" } },
    },
    d_tauren = {
      big = true,
      lines = { { id = "dr_rmt_default", text = "Some do, and they will for a while yet, for kaldorei grudges are counted in centuries. But I watch tauren druids come up the road with their trainers' blessings and their grandmothers' songs, and I have stopped wondering whether I chose rightly." } },
      choices = {
        { text = "Then I'll keep coming until they stop resenting us.", next = "d_road", reply = "That is the tauren way, the slow rain that wears the stone, and it will work, little one. It is already working.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "Their resentment is their burden, Keeper, not mine.", next = "d_road", reply = "That is true, and you need not carry it. Only do not set it down where they can trip on it, for the Circle's sake.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else, Keeper.", next = "d_road" },
      },
    },
    d_sky = {
      big = true,
      lines = { { id = "dr_rmsk_default", text = "You belong if you listen, little one, and you do, though you listen upward more than most. The shen'dorei are the newest of the Circle's children and the strangest, and I have found that the strange ones often see what the rest of us walked past." } },
      choices = {
        { text = "Then I'll bring the winds' wisdom into the Circle.", next = "d_road", reply = "Do, and the Circle will be the richer for it. The elders may grumble, but they grumbled at the tauren too.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "My people's druids should keep their own ways apart.", next = "d_road", reply = "That is your people's choice to make, and I will not make it for them. The glade will be here either way.", fx = { align = { order = 1 } } },
        { text = "Let me take this another way, Keeper.", next = "d_road" },
      },
    },
    op_ask = {
      big = true,
      lines = {
        { id = "op_ask_default", text = "In this glade, orc and kaldorei sleep under the same moon and draw no blade, and outside it they kill one another over trees. You walk in both worlds, mortal. Do you think the peace of Moonglade could ever spread beyond it?" },
      },
      choices = {
        { text = "Yes, if leaders like Thrall and Tyrande met here.", next = "op_r1", fx = { affinity = 1, align = { honor = 1 }, opinion = { peace = "peace" } } },
        { text = "No. The war is older than any truce.", next = "op_r2", fx = { align = { honor = -1 }, trait = { skeptical = 1 }, opinion = { peace = "war" } } },
        { text = "It holds because the Circle enforces it, nothing more.", next = "op_r3", fx = { trait = { practical = 1 }, opinion = { cenarion_circle = "respect" } } },
        { text = "The balance asks for war and peace both, Keeper.", next = "op_r4", fx = { trait = { curious = 1 }, opinion = { druidism = "balance" } }, when = { class = "DRUID" } },
        { text = "I don't know, Keeper.", next = "BACK" },
      },
    },
    op_r1 = {
      lines = { { id = "op_r1_default", text = "My father would have liked to see that meeting. I would like to see it too, though I have learned to want things patiently." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    op_r2 = {
      lines = { { id = "op_r2_default", text = "Older than you, mortal, though not older than me. I have seen wars end that everyone swore would never end." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    op_r3 = {
      lines = { { id = "op_r3_default", text = "It holds because those who come here want it to hold. The Circle only reminds them, gently at first, and then less gently." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    op_r4 = {
      lines = { { id = "op_r4_default", text = "Well said, young druid, and dangerously said. Be sure the balance you speak of is the forest's, and not merely your own convenience." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xpt_remulos = {
      big = true,
      lines = { { id = "xpt_remulos_default", text = "I have seen many heroes leave scorched ground behind their victories. A company of adventurers moves through the world like a storm, and a druid among them is the one who remembers that the world must recover afterward. It is usually the druids who come back to replant." } },
      choices = {
        { text = "We'll tread lightly, Keeper. The land matters as much as the battle.", next = "BACK", reply = "Then the land will remember your company kindly, little one, and so will I. A storm that knows where it treads is closer to rain.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Victory comes first. The land can recover later.", next = "BACK", reply = "It will recover, perhaps, but slowly, and long after your victory is a story. I have seen too many later springs that never came.", fx = { align = { light = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xcl_st = {
      big = true,
      lines = { { id = "xcl_st_default", text = "Ysera set him to guard the temple she drowned, and he was her consort, so she trusted him with it above all others. But the Atal'ai's hunger seeped into his sleep, and the watcher became something that hates what it watches, and the shade below is only the part of him that could not stay away." } },
      choices = {
        { text = "He can still be saved. Even a dragon may find his way back.", next = "BACK", reply = "I hope so with all that I am, little one, for he was noble once and Ysera loved him. Go gently with him, if you can.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "If he's lost, he must be put down before it spreads.", next = "BACK", reply = "It may come to that, and if it does, I will grieve it as Ysera will. But be very sure before you raise your blade against a green dragon.", fx = { align = { light = -1 } } },
        { text = "Does Ysera know what became of him?", next = "xcl_st2" },
      },
    },
    xcl_st2 = {
      lines = { { id = "xcl_st2_default", text = "She knows, as a mother knows a fever in the next room, and it grieves her. The Aspect of Dreams sleeps for the world's sake, little one, so she must watch the one she loves suffer in a dream she cannot wake him from." } },
      choices = {
        { text = "That is a heavy grief. Thank you for telling me.", next = "BACK" },
      },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "The stone is slow to speak, and your people have listened to it longer than most. If the spirits have found a new voice among the dwarves, perhaps the world is mending in ways even I did not foresee." } },
      choices = {
        { text = "The old ways of Ironforge will learn from this.", next = "BACK", reply = "They may, in time. Ironforge has learned slower lessons than this one, and learned them well in the end.", fx = { align = { order = 1 } } },
        { text = "Ironforge's old ways are too slow. The spirits are freer.", next = "BACK", reply = "Freer, perhaps, but the stone is patient for a reason, little one. Do not scorn the slow ways too quickly.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "My father fell in Ashenvale to warriors of the Horde, in the days when the demons' blood still ran in their veins. I do not hold their children to account for it, and the spirits plainly do not either. So I choose to see what you are, rather than what came before you." } },
      choices = {
        { text = "Thank you, Keeper. I'll honour that trust in your glade.", next = "BACK", reply = "And I will honour yours, as I have honoured every shaman who came in peace. Sit by the lake a while, for the spirits there are old friends of your kind.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "The Horde owes no one an apology for its past.", next = "BACK", reply = "Nor did I ask for one, little one. I only told you why the trees grow quiet when an orc walks among them.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Moonglade has room for anyone who comes to it in peace, and your Light, I think, is mostly peace dressed in armour. The druids sleep here and walk in the Emerald Dream, and all I ask is that you keep your voice low by the lake, and your hammer lower still." } },
      choices = {
        { text = "I'll walk gently here, Keeper. This is your father's place.", next = "BACK", reply = "You may walk any way you like, little one, as long as it is in peace. But I am glad you thought of him.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The Light needs no one's leave, not even here.", next = "BACK", reply = "It needs no leave, and none is asked of it. But even the Light may choose to be quiet among the sleeping.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "There is a place for anyone who comes in peace, little one, and many warriors find a stillness here they never knew in battle. The Sentinels guard our borders and the Circle guards the land, but within these hills, your strength may rest." } },
      choices = {
        { text = "Then I'll rest my blade here and honour the glade's peace.", next = "BACK", reply = "The glade will be a kind host, and perhaps the stillness will follow you a while. Rest well, little one.", fx = { align = { order = 1 } } },
        { text = "A warrior's blade never rests. Peace is only a pause between fights.", next = "BACK", reply = "Then I hope your pause is long and kind, little one. Even the fiercest wolf sleeps somewhere.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else, Keeper?", next = "BACK" },
      },
    },
    orc_re = {
      big = true,
      lines = {
        { id = "ore_default", text = "You are. Grom Hellscream slew my father with demon blood in his veins, and then he spent his life to kill the demon who gave it to him; I have had a long time to weigh those two deeds, and I find I cannot hate a people for the first without honouring the second." },
        { id = "ore_warsong", when = { origin = "orc_warsong_kin" },
          text = "Warsong, are you? Then you carry Grom's name closer than most. Carry it well in this glade, child of his clan, and remember that the forest his axe fell in is still bleeding." },
      },
      choices = {
        { text = "Grom freed us. I won't apologise for him.", next = "BACK", reply = "Nor do I ask you to, little one. Grom paid his debt in his own blood, and the Circle has weighed it with the rest.", fx = { align = { honor = 1 } } },
        { text = "His axe cost you dearly. I'm sorry for it.", next = "BACK", reply = "Thank you, little one, though the sorrow is not yours to carry. Grom carried it for you, and he carried it well at the end.", fx = { align = { honor = -1 }, affinity = 2 } },
        { text = "You seem to forgive very easily.", next = "orc_re2" },
      },
    },
    orc_re2 = {
      lines = {
        { id = "ore2_default", text = "Easily? No, not easily, and not quickly either. But I am a keeper of the Dream as well as a son, and the Dream does not hold grudges; it only remembers, and I try to do the same." },
      },
      choices = { { text = "Let me ask you about something else, Keeper.", next = "BACK" } },
    },
    warlock_re = {
      big = true,
      lines = {
        { id = "wre_default", text = "I would not turn anyone from Moonglade who comes in peace, for the glade is protected and you cannot harm it here. But the fel you carry is the same that rots Felwood beyond these hills, and I would ask you to look at that forest before you call on it again." },
      },
      choices = {
        { text = "I've looked, Keeper. I use it anyway, carefully and without regret.", next = "BACK", reply = "Honest, at least, and honesty is a beginning. Use it carefully, and remember what it did to my father's forest.", fx = { align = { light = -1 } } },
        { text = "I'll look, Keeper. Maybe it will change me.", next = "BACK", reply = "I hope it does, little one, and that the change is gentle. Felwood would welcome one less hand that harms it.", fx = { align = { light = 1 }, affinity = 2 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hunter_re = {
      lines = {
        { id = "hre_default", text = "Not here, within the glade, where every creature is under the Circle's protection. Beyond the hills the forest has its own laws, and a hunter who keeps them is no enemy of mine; my father hunted too, in his way." },
        { id = "hre_pet", when = { class = "HUNTER", pet = { named = true } },
          text = "{pet} knows the rule already; look how it walks, as if the grass might wake. The beasts understand the glade better than most of the druids who visit it." },
      },
      choices = {
        { text = "I'll keep the peace here.", next = "BACK", fx = { affinity = 1 } },
        { text = "How did Cenarius hunt?", next = "family" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "The glade turns away no one who comes in peace, and shadow is part of the night as surely as the moon is. But shadow fed too long forgets it was ever part of anything, and devours what it touches, so hold it as the night holds it, lightly, and give it back to the dawn." } },
      choices = {
        { text = "I'll hold it lightly, Keeper, and give it back.", next = "BACK", reply = "Good. Hold it so, little one, and the night will understand you. Give it back before it forgets to leave.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Shadow is mine to hold as tightly as I need.", next = "BACK", reply = "Then hold it well, for it will try to hold you back. I have seen shadow keep those who thought they kept it.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Nothing within these hills, for the glade is warded and no blade is drawn here. The world outside is another matter, and I know your craft keeps many alive out there, but I would ask you to remember how it felt to walk here unafraid." } },
      choices = {
        { text = "I'll remember, and walk openly while I'm here.", next = "BACK", reply = "Thank you, little one, and the glade will notice. Walking openly here costs you nothing.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Old habits keep me alive. I'll keep to the dark.", next = "BACK", reply = "Then keep to it, but keep to the paths as well, and harm nothing here. The glade will forgive the dark if not the blade.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "They remember it, which is not quite the same thing. Queen Azshara's Highborne drew on the Well until the Legion heard them, and the whole world paid, so the druids forswore that power, but I do not judge every mage for the sins of the Highborne." } },
      choices = {
        { text = "Power needs restraint, and the Highborne had none.", next = "BACK", reply = "They had none, and they called it greatness, and the world broke. I was there to see it, mortal, and I have not forgotten the sound.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Power is neutral, Keeper. Fearing it helps no one.", next = "BACK", reply = "Neutral, perhaps, but those who hold it rarely are. The druids' fear was earned, little one, and it was earned with ash.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xalt_remulos = {
      lines = {
        { id = "xalt_remulos_default", text = "{alt} came by the long road, as you did, rested by the water and asked me very little, which I thought wise. I do not keep accounts of my guests as Rabine does, little one, but I remember faces, and yours is very like." },
        { id = "xalt_remulos_other", when = { alt = { faction = "other" } }, text = "{alt} wore the other banner, and still sat where you are sitting and watched the moonwell the same way. Your peoples are at war, little one, but when I see faces like yours and {alt}'s, I think the war runs shallower than it looks." },
      },
      choices = {
        { text = "I'd welcome a day when both sides rest here together.", next = "BACK", reply = "As would I, little one, and perhaps one day the glade will see it. Rest by the water and dream of it.", fx = { align = { light = 1 } } },
        { text = "The war is real, Keeper. A shared look won't end it.", next = "BACK", reply = "I know it better than most. But a shared look is how every peace begins, little one.", fx = { align = { light = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    dd_felwood = {
      lines = {
        { id = "ddf_default", text = "Not yet, and perhaps not for a thousand years. The demons poured their filth into that forest during the war, and the satyrs and the Shadow Council keep it festering, so every patch of soil the Circle cleanses must also be guarded." },
      },
      choices = {
        { text = "Then the satyrs and the Council must be driven out first.", next = "BACK", reply = "My father's children have done that before, and will again. But a forest cleared of enemies and left sick is only an emptier sickness.", fx = { align = { order = 1 } } },
        { text = "Heal what you can and let the forest fight for itself.", next = "BACK", reply = "You have listened to the druids. The forest is stronger than it looks, and it remembers what it was.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, Keeper.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dr_rm_first", when = { class = "DRUID", maxLevel = 12 },
          text = "You are newly come by the Circle's road, little one, and Dendrite will set your first trial soon. Before he does, know that every druid who ever lived has stood where you stand now, and my father knew each of them by name." },
        { id = "dr_rm_mid", when = { class = "DRUID", minLevel = 40, maxLevel = 59 },
          text = "You have walked far on the Circle's road, little one, and I hear of you from Felwood and from the desert both. Sit, and tell me which of them is hurting most." },
        { id = "dr_rm_sixty", when = { class = "DRUID", minLevel = 60 },
          text = "You have learned every shape the Circle has to teach, little one, and still you come home to the glade. That is the last lesson, and fewer learn it than you would think." },
        { id = "h_dd_felwood", tags = { "news" }, when = { any = { { questDone = TODO_QUEST("Purified!") }, { questDone = TODO_QUEST("Cleansed Water Returns to Felwood") } } }, text = "The Emerald Circle sends word from Felwood that you have helped them heal a little of that poisoned ground, little one. It is slow work, slower even than the growing of a tree, and I am glad you lent your hands to it." },
        { id = "h_alt_other", when = { alt = { faction = "other" } },
          text = "You remind me of {alt}, little one, a {altrace} who came to my glade under the other banner and sat a long while by the moonwell. The glade does not keep your wars, and I confess I like to see the same quiet look on faces from both sides of them." },
        { id = "h_alt_kin", when = { alt = { kin = true }, metBefore = false },
          text = "Another of your people walked here before you, little one, a {altclass} named {alt}, and the trees still speak of the visit. I wonder whether you know one another, or whether the world is simply smaller than it looks from Moonglade." },
        { id = "h_alt_druid", when = { alt = { class = "DRUID" }, ["not"] = { class = "DRUID" } },
          text = "{alt} studied in my glade, as every druid does in time, and I see something of the same patience in you. Perhaps the Circle will call to you as well one day, little one, whatever path you walk now." },
        { id = "o_ashenvale_wrong", tags = { "news" }, when = { opinion = { topic = "ashenvale", stance = "wrong" } },
          text = "I am told you think the felling of Ashenvale is wrong. Many say so in this glade, and fewer say it where the axes can hear." },
        { id = "o_cenarion_circle_distrust", tags = { "news" }, when = { opinion = { topic = "cenarion_circle", stance = "distrust" } },
          text = "There are those who call the Circle's neutrality cowardice, and I am told you are among them. Sit, then, and I will tell you what our neutrality has cost us." },
        { id = "h_pt_remulos", tags = { "news" }, when = { party = { class = "DRUID" } },
          text = "{companion} wears the Circle's teaching lightly, but I can see it, and I'm glad you travel with a druid. Moonglade is quieter when a sister or brother of the Circle walks in it." },
        { id = "h_cl_st", tags = { "news" }, when = { cleared = "The Temple of Atal'Hakkar" }, text = "Something in the Dream eased tonight, little one, and I think it was your doing. You have walked to the bottom of the Sunken Temple, where Eranikus's green children keep their long and unhappy watch." },
        { id = "h_shamancl", when = { class = "SHAMAN", faction = "Horde" },
          text = "A shaman of the Horde, in my father's glade. The spirits walk with you, little one, and they are welcome here, as you are, though I will not pretend it is a simple thing for me to say." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "A paladin, in my father's glade. The Light you carry is not the light of Elune or of the moon, little one, but it is a kind and steady thing, and the glade does not object to it." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "You come armed into my father's glade, warrior. You carry your weapon lightly here, little one, and I thank you for it, for Moonglade has long been a place where blades rest." },
        { id = "h_default", key = true,
          text = "I am Remulos, son of Cenarius, keeper of this glade. Moonglade has been the heart of the druids' craft since Malfurion first learned it here, and I guard it for all of them, whatever banners they fly beyond its hills." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "The tauren came to the Circle late and were made welcome. Not everyone in Darnassus wished it, but I did, and I do still." },
        { id = "h_nightelf", when = { race = "NightElf" },
          text = "Child of the forest, tell me, does the new tree on Teldrassil sing to you? I listen for it, and I do not hear what I hoped to." },
        { id = "h_skyborne", when = { race = "Skyborne" },
          text = "Shen'dorei, the hidden people, come out of hiding. The winds kept you a long while, and I hope they taught you gently." },
        { id = "h_nightclaw", when = { origin = "skyborne_nightclaw" },
          text = "You were taught by the Nightclaw of your isle, I think, though you will not say so, and I will not ask what they asked you to keep. The Circle has kept a few secrets of its own, little one, and Moonglade does not pry." },
        { id = "h_hyjal", when = { origin = "nightelf_hyjal_survivor" },
          text = "You were at Hyjal, little one, when the Tree gave up its gifts. I felt it here, as the whole glade did, like a breath let out after ten thousand years, and I have wondered ever since what it felt like to those who stood beneath it." },
        { id = "h_seed", tags = { "news" }, when = { questActive = TODO_QUEST("Seed of Life") },
          text = "You smell of Maraudon's rot, little one, and yet there is something about you I almost know. Tell me why you have come to the shrine." },
        { id = "h_seed_done", when = { questDone = TODO_QUEST("Seed of Life") },
          text = "My brother's seed sleeps in good soil now. I thought Zaetar lost to us for good, and you brought me word that he was only waiting to be reborn." },
        { id = "h_warm", when = { disposition = { min = 75 } },
          text = "You walk gently in my glade, little one, and the trees have noticed it as well as I. Come, sit, and ask what you will." },
        { id = "h_visitor", when = { ["not"] = { class = "DRUID" } },
          text = "Few who are not druids find the road to Moonglade, for it runs through the furbolgs' tunnels and over the cold of Winterspring. You are welcome all the same." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde, in my father's glade. The trolls speak to their loa and the Forsaken to whatever answers them, and either way you are welcome here, little one, so long as you come in peace." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "A shadow-walker, in my father's glade. There is nothing to steal in Moonglade, little one, and nobody to hide from, so you may walk in the open here." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "I feel the arcane on you, child of the young races. The kaldorei learned the price of the arcane when the Well of Eternity tore the world apart, little one, so forgive my druids if they watch your hands." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "I fought the Legion at Hyjal beside my father's children, and I know what you have bound. The glade's peace protects you, not my goodwill." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You return, and the glade remains unharmed. I will hear you, though I have not forgotten what follows you." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "Something of the Nether walks in my father's glade. You may rest here in peace, as any guest may, but what you carry is the very thing my druids give their lives to cleanse." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A dwarf shaman, in my father's glade. The spirits walk with you, little one, and I am curious what led a child of the mountain to them." },
      },
      again = {
        { id = "h_again", text = "The glade is patient, and so am I. What else would you ask?" },
        { id = "h_again2", text = "Kindly, little one; the trees are listening too." },
      },
      choices = {
        { text = "Felwood is still so sick, Keeper. Is the Circle's work enough?", next = "dd_felwood", when = { any = { { questDone = TODO_QUEST("Purified!") }, { questDone = TODO_QUEST("Cleansed Water Returns to Felwood") } } } },
        { text = "Could the peace of this glade ever spread beyond it?", next = "op_ask" },
        { text = "What is the Cenarion Circle?", next = "circle" },
        { text = "Something seems to trouble you, Keeper.", next = "troubles" },
        { text = "You are Cenarius's son. Tell me of your family.", next = "family" },
        { text = "What is this place to the druids?", next = "glade" },
        { text = "I carry a seed from Zaetar's spirit.", next = "seed", when = { questActive = TODO_QUEST("Seed of Life") } },
        { text = "I'm a druid. What does the glade ask of me?", next = "druid", when = { class = "DRUID" } },
        { text = "I woke into a world the Circle slept through, Keeper.", next = "xinitiate", when = { origin = "nightelf_druid_initiate" } },
        { text = "I serve the Light. Is a priest welcome here?", next = "priest", when = { class = "PRIEST" } },
        { text = "A human, this far north. Do you see many of us?", next = "human", when = { race = "Human" } },
        { text = "You welcomed my people when others wouldn't.", next = "tauren", when = { race = "Tauren" } },
        { text = "An orc killed your father. Yet I'm welcome here?", next = "orc_re", when = { race = "Orc" } },
        { text = "You know what I bind, Keeper. Will you turn me away?", next = "warlock_re", when = { class = "WARLOCK" } },
        { text = "I hunt, Keeper. Does the glade allow it?", next = "hunter_re", when = { class = "HUNTER" } },
        { text = "Is shadow welcome in Moonglade?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Is there truly nothing here to hide from?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Do your druids still blame the arcane for the Sundering?", next = "xmage", when = { class = "MAGE" } },
        { text = "Is there any place for a warrior in Moonglade?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Does the Light have a place here?", next = "xapala", when = { class = "PALADIN" } },
        { text = "You hesitate to welcome a shaman, Keeper. May I ask why?", next = "xhsham", when = { class = "SHAMAN", faction = "Horde" } },
        { text = "What could a dwarf's spirits mean to you?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "What became of Eranikus?", next = "xcl_st", when = { cleared = "The Temple of Atal'Hakkar" } },
        { text = "Why does it matter to you that we travel with a druid?", next = "xpt_remulos", when = { party = { class = "DRUID" } } },
        { text = "Has anyone like me visited your glade before, Keeper?", next = "xalt_remulos", when = { alt = true } },
        { text = "The Circle sent me to Felwood, Keeper. The sickness has spread.", next = "xorig_grove", when = { origin = "nightelf_moonglade_keeper" } },
        { text = "Where is Malfurion, Keeper? Our people need him.", next = "kal_malf", when = { race = "NightElf" } },
        { text = "You fought in the War of the Ancients.", next = "kal_war", when = { race = "NightElf" } },
        { text = "Tauren druids sleep in the same glade as ours. Is that wise?", next = "kal_truce", when = { race = "NightElf" } },
        { text = "Horde and Alliance hunters share your glade. How?", next = "hnt_truce", when = { class = "HUNTER" } },
        { text = "Keeper, tell me what the Circle is now, beyond this glade.", next = "d_road", when = { class = "DRUID", minLevel = 20 } },
        { text = "I'll leave you to the glade.", next = "END", fx = { affinity = 1 } },
      },
    },
    xorig_grove = {
      lines = {
        { id = "xgr_default", text = "I know, little one, for I feel every league of it the way you would feel a bruise spreading under the skin. You raked these paths for years and never once complained, so tell me plainly, as you always did: how far south has it reached?" },
      },
      choices = {
        { text = "The streams run green as far as the Emerald Sanctuary.", next = "BACK", fx = { affinity = 1 } },
        { text = "Too far, Keeper. I don't know if it can be stopped.", next = "BACK" },
        { text = "Let me take this another way, Keeper.", next = "BACK" },
      },
    },
    xinitiate = {
      big = true,
      lines = {
        { id = "xin_default", text = "Slept through, yes, and you cannot sleep it back. While the Circle dreamed, the orcs came and my father fell in Ashenvale, and the kaldorei you woke beside must now share their forests with humans and tauren both. What will you make of that, little one, a loss or a beginning?" },
      },
      choices = {
        { text = "A beginning. The world grew while we slept, and that's good.", next = "BACK", reply = "A gracious answer. The world did grow, and the tauren who walk my glade now are proof that some of it is worth keeping.", fx = { affinity = 2, align = { order = -1 }, trait = { curious = 1 } } },
        { text = "A loss. We should have been awake to guard it.", next = "BACK", reply = "Perhaps we should have, and I have asked myself the same. But we cannot sleep it back, so we must wake well now.", fx = { affinity = 1, align = { order = 1 }, trait = { stern = 1 } } },
        { text = "Do you blame the Circle for sleeping, Keeper?", next = "xinitiate_blame" },
      },
    },
    xinitiate_blame = {
      lines = {
        { id = "xib_default", text = "No, though I have wished, on the worst nights, that someone had woken a little sooner. The Dream asks much of those who walk it, and it gave back Malfurion and the rest of you when the world needed you most, so I count that a fair trade, little one, if not a kind one." },
      },
      choices = {
        { text = "Then I'll try to be worth the trade.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Let me ask you about something else, Keeper.", next = "BACK" },
      },
    },
    circle = {
      lines = {
        { id = "c_default", text = "Druids of every people who will hear the wild: elves, tauren, others now. We keep the balance where we can, and grieve it where we can't." },
      },
      choices = {
        { text = "Do all of you agree?", next = "staghelm" },
        { text = "I'd like to help keep it.", next = "BACK", reply = "This glade welcomes you, and the wild will teach you in its own time. Begin by walking softly, and you will find the balance needs gentle hands more than strong ones.", fx = { affinity = 2, learn = { "cenarion_circle" }, align = { order = 1 } } },
        { text = "Balance is for the wild to keep, not a circle of druids.", next = "BACK", reply = "Perhaps the wild could keep it alone, once, before the Legion came and the Well shattered. Now it needs hands to help it, and the Circle's are some of the gentlest.", fx = { align = { order = -1 } } },
      },
    },
    staghelm = {
      lines = {
        { id = "st_default", text = "No, and the Archdruid and I agree least of all. He did not want the tauren taught our secrets, and I taught them. He raised a new World Tree without the Aspects' blessing, and I told him it was a selfish thing, done to win back what we lost." },
      },
      choices = {
        { text = "That's a hard thing to say to an Archdruid.", next = "BACK", fx = { trait = { curious = 1 }, learn = { "teldrassil" } } },
        { text = "Maybe he meant well.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let me ask you about something else, Keeper.", next = "BACK" },
      },
    },
    troubles = {
      big = true,
      lines = {
        { id = "t_default", key = true,
          text = "The Emerald Dream was the purest of places, and something has crept into it. Druids who walk there come back changed, or not at all, and I watch, and I do not like what I see." },
      },
      choices = {
        { text = "Can it be stopped?", next = "stopped", fx = { learn = { "cenarion_circle" } } },
        { text = "Someone must still walk there.", next = "sleepers" },
        { text = "I'll be careful in my dreams.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    stopped = {
      lines = { { id = "s_default", text = "Everything can be stopped, little one, if enough hands hold it back. When you are strong, come and lend me yours." } },
      choices = {
        { text = "I will.", next = "BACK", reply = "Then I will hold you to it, little one, and I will be glad of your hands. The Dream has waited long enough.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "The Dream's a druid problem, Keeper, and not mine.", next = "BACK", reply = "It may not seem so, little one, but the Dream touches every sleeper in this world. One day it will be your problem too.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    sleepers = {
      lines = {
        { id = "sl_default", text = "Those who gave up their waking lives to go into the Dream and guard it. Malfurion Stormrage himself walks there, and his body sleeps while his spirit wanders. I worry for them more each season, because the Dream has grown dangerous even for its friends." },
      },
      choices = {
        { text = "Then they need someone watching over them.", next = "BACK", reply = "The Circle keeps what watch it can over their sleeping bodies. If you would help, walk carefully in the waking world, because what is done here echoes in the Dream.", fx = { affinity = 2, learn = { "malfurion" }, align = { light = 1 } } },
        { text = "They chose to sleep, and the waking world has troubles enough.", next = "BACK", reply = "Some chose it, and some were chosen, and all of them carry the waking world on their backs. Be gentle when you speak of them.", fx = { align = { light = -1 } } },
        { text = "What else should I know?", next = "BACK", fx = { learn = { "malfurion" } } },
      },
    },
    family = {
      lines = {
        { id = "f_default", text = "My father fell in the war, when the demons' servants came into the forests, and his children carry on as best we can. My brother Ordanus keeps the great tree at Raynewood in Ashenvale. My son Celebras is a keeper like me and his sisters are dryads, and I have not seen them in far too long." },
      },
      choices = {
        { text = "Did Cenarius have other sons?", next = "zaetar" },
        { text = "You haven't said where Celebras is now.", next = "celebras" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    zaetar = {
      big = true,
      lines = {
        { id = "z_default", text = "Zaetar, the cunning one, who always thought the world looked at me first. He loved Princess Theradras of the earth, and I told him the union was cursed. He would not hear me, and their children were the centaur, who murdered their father almost the moment they knew him." },
      },
      choices = {
        { text = "I'm sorry for your loss.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "The centaur killed their own father?", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "You blame yourself for Zaetar, Keeper.", tag = "Persuade", next = "zaetar_regret",
          check = { pass = { any = { { disposition = { min = 65 } }, { class = "DRUID" }, { questDone = TODO_QUEST("Seed of Life") } } } },
          fail = { next = "zaetar_no", fx = { affinity = -1 } } },
      },
    },
    celebras = {
      lines = {
        { id = "ce_default", text = "He went into Maraudon in Desolace with his sisters to free Zaetar's spirit from Theradras, and the poison of that place took them instead. If you go down into those caves, look upon him gently, for he did not choose what he has become." },
      },
      choices = {
        { text = "I'll remember him, if I go there.", next = "BACK", reply = "Thank you, little one, and he will feel it, I think, even through the poison. He was a good son once.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Whatever he's become, I'll cut him down if he stands in my way.", next = "BACK", reply = "If you must, little one, then do it quickly and do it well. But remember he is my son, and I will grieve him.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    seed = {
      big = true,
      lines = {
        { id = "sd_default", text = "Zaetar's spirit gave you this, the first seed from the life his body fed? Then my brother has found his place in nature at last, as was always his duty. I feared his pride and his rage had cost us him forever, and he was only waiting to grow again." },
      },
      choices = {
        { text = "He said to tell you his spirit lives on.", next = "BACK", reply = "Then I believe it, little one, and I am glad you were the one who carried it. My brother has come home at last.", fx = { affinity = 3, align = { light = 1 } } },
        { text = "A seed seems a small thing to show for a whole life.", next = "BACK", reply = "To you, perhaps, but a seed is how every forest begins. My brother has given more than you can see.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else, Keeper.", next = "BACK" },
      },
    },
    glade = {
      lines = {
        { id = "gl_default", text = "It is the sacred centre of every druid's study, and it belongs to no kingdom and no warchief. Alliance and Horde druids sleep under the same trees here, and my wardens stop any quarrel before it is a fight." },
      },
      choices = {
        { text = "Who are your wardens?", next = "shrine" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    shrine = {
      lines = {
        { id = "sh_default", text = "Night elves and tauren alike, sworn to keep the peace in Nighthaven and at my shrine by the lake. Tajarri watches the shrine itself, and young druids take their Trial of the Lake under her eye." },
      },
      choices = {
        { text = "I'll keep the peace while I'm here.", next = "BACK", fx = { affinity = 1, standing = { nighthaven = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    druid = {
      lines = {
        { id = "d_default", text = "Only that you listen, and that you come home to it when the world is loud. Dendrite will set your trials, and the Great Bear Spirit will teach you what strength is for. The rest you will learn by walking." },
      },
      choices = {
        { text = "I'll listen, Keeper.", next = "BACK", reply = "Good. Listening is the first lesson and the last, and Dendrite will tell you that I still practise it every dawn.", fx = { affinity = 2, standing = { nighthaven = 1 }, align = { order = 1 } } },
        { text = "I'll learn by walking, Keeper, and find my own way.", next = "BACK", reply = "That is the best way, little one, and the only way the Circle truly teaches. The glade will be here when you return.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    priest = {
      lines = {
        { id = "p_default", text = "You are welcome, little one, and so is your Light, as long as it keeps its voice low among my trees. I have watched healers of many faiths kneel beside the same wounded beast, and I have never seen the beast ask whose prayer saved it." },
      },
      choices = {
        { text = "Then I'll heal what I can, and keep my voice low.", next = "BACK", reply = "Welcome, then. The wounded beasts by the lake will be glad of your hands.", fx = { affinity = 2, align = { light = 1 }, trait = { pious = 1 } } },
        { text = "My faith goes where I go, and I won't whisper it.", next = "BACK", reply = "You need not whisper, little one, only speak gently. The trees have heard louder prayers, and they have outlasted them.", fx = { align = { order = -1 } } },
        { text = "The Light answers anyone who asks.", next = "priest_light" },
      },
    },
    priest_light = {
      lines = {
        { id = "pl_default", text = "So does the wild, if they ask humbly enough, and few do. Perhaps your Light and my father's forest are not so far apart as your temples think." },
      },
      choices = {
        { text = "Perhaps not.", next = "BACK", fx = { affinity = 1, trait = { pious = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    human = {
      lines = {
        { id = "hu_default", text = "Few, and those few come with questions. There is one human who lives in Nighthaven, Umber, who keeps the Circle's archives and loses his books daily, and the druids think him brilliant. Ask Rabine where to find him, if you like your answers with a great many footnotes." },
      },
      choices = {
        { text = "I'll look for him.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    tauren = {
      lines = {
        { id = "ta_default", text = "I did, and I taught them secrets the Circle had guarded closely, because they had listened to the land all that while without being taught. Some in Darnassus have not forgiven me for it, and I find I do not need them to." },
      },
      choices = {
        { text = "My people remember it.", next = "BACK", fx = { affinity = 3, standing = { nighthaven = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    zaetar_regret = {
      lines = {
        { id = "zr_default", text = "I warned him that Theradras would be his ruin, and I was right, and being right has never once comforted me. I spoke to him as the son our father favored, little one, and I think that is all he heard." },
        { id = "zr_seed", when = { questDone = TODO_QUEST("Seed of Life") },
          text = "You carried his seed to me, so you have earned this. I warned Zaetar that Theradras would ruin him, and I was right, but I spoke as the son our father favored, and I think he heard only that before he went to her anyway." },
      },
      choices = {
        { text = "He chose her himself, Keeper. That was never your doing.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    zaetar_no = {
      lines = {
        { id = "zn_default", text = "Blame is a heavy word to carry into a glade this quiet, little one. Let it rest, and ask me something else." },
        { id = "zn_tauren", when = { race = "Tauren" },
          text = "Your people taught me that grief is shared, not handed over, and still this one I keep. Ask me something else, child of the plains." },
      },
      choices = {
        { text = "Of course, Keeper.", next = "BACK" },
      },
    },
    kal_malf = {
      big = true,
      lines = { { id = "kma_d", text = "Walking the Dream, as he has walked it since the War of the Ancients, though the druids who sleep beside him say his footsteps have grown harder to follow. He woke for Hyjal when Tyrande called him, and then he went back, and I do not know whether he is lost or only very far away." } },
      choices = {
        { text = "Then someone should go into the Dream and find him.", next = "kal_malf2" },
        { text = "He woke once when we needed him. He'll wake again.", next = "BACK", reply = "I believe it, little one, and I hold to it on the nights the Dream feels coldest.", fx = { align = { order = 1 } } },
        { text = "Our people can't wait forever for one sleeping druid.", next = "BACK", reply = "No, and Fandral says the same in Darnassus, with less patience. I only ask that you do not stop waiting entirely.", fx = { align = { order = -1 } } },
      },
    },
    kal_malf2 = {
      lines = { { id = "kma2_d", text = "Many have tried, and some have come back troubled, and a few have not come back. There is something in the Dream lately that the green dragons do not name, and until we know what it is, I will not send anyone after him who is not ready to be lost too." } },
      choices = { { text = "Then I'll make myself ready. Something else.", next = "BACK", fx = { learn = { "emerald_dream" } } } },
    },
    kal_war = {
      lines = { { id = "kwa_d", text = "I did, little one, at my father's side and at Malfurion's, when he was young and certain and the Highborne had flung open the door for the Legion. I remember Tyrande's priestesses holding the line at the forest's edge, and I remember the night the Well collapsed, and the silence afterward, which was worse than the battle." } },
      choices = {
        { text = "What was Malfurion like then?", next = "kal_war2" },
        { text = "I have another question for you, Keeper.", next = "BACK" },
      },
    },
    kal_war2 = {
      lines = { { id = "kwa2_d", text = "Stubborn, brave, and a little afraid of what my father was teaching him, which was the right thing to be afraid of. He gave up a great deal for the druidic path, including years at Tyrande's side, and I think he still wonders, when he walks in the Dream, whether it was worth the price." } },
      choices = { { text = "It was. We are still here. Something else.", next = "BACK", fx = { affinity = 1, learn = { "malfurion" } } } },
    },
    kal_truce = {
      big = true,
      lines = { { id = "ktr_d", text = "Wise or not, it is right. The tauren came to the Circle with a love for the land older than their quarrel with your people, and Moonglade belongs to the druids, not to any banner, so they sleep in my father's glade as you would, under the same moon." } },
      choices = {
        { text = "The land is above our wars. I'll keep the truce.", next = "BACK", reply = "Thank you, little one. The glade will remember who kept it.", fx = { align = { honor = 1 }, standing = { nighthaven = 1 } } },
        { text = "Their allies cut Ashenvale. The truce shelters them.", next = "BACK", reply = "It shelters you as well. I do not ask you to forget Ashenvale, only to leave it outside the hills.", fx = { align = { honor = -1 } } },
      },
    },
    hnt_truce = {
      lines = { { id = "htr_d", text = "By leaving the war at the edge of the hills, as everyone does. The hunters of both banners come here to be still for a while, and their beasts lie down together by the lake with less fuss than their masters, which I have always found instructive." } },
      choices = { { text = "Beasts make better neighbours. Something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "You speak gently, little one, and the glade hears it as I do. It is a rare gift to give kindness to one who asks nothing, and I thank you for it." },
        { id = "s2", text = "My father held that praise freely given was a kind of blessing, and he would have smiled to hear you. I receive your words in his name, and gladly." },
        { id = "s3", when = { class = "DRUID" }, text = "It gladdens me to hear that from a child of the Circle, for you know what the keeping of this place asks. Walk here as often as you wish, and the glade will always have room for you." },
      },
      fail = {
        { id = "f1", text = "The trees do not grow taller for being praised, little one, and I am much the same. Tell me what weighs on you instead, for I think that is why you speak so sweetly." },
        { id = "f2", text = "I have heard the courtesies of ten thousand years, and I have learned to love plain speech best. Let us set the fine words aside and talk as friends do." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "You are bold, to tease a keeper in his own grove, and I find there is no malice in it. The young of every forest test the old ones so, and I would not have it otherwise." },
        { id = "s2", text = "Ha. It has been long since anyone dared to speak to me so lightly, little one, and the glade is not offended. There is good spirit in you, and it does an old keeper good to meet it." },
      },
      fail = {
        { id = "f1", text = "Moonglade is a place of peace, little one, and that peace is kept in words as well as in deeds. I ask you to speak more gently while you stand beneath these boughs." },
        { id = "f2", text = "I will not answer mockery in kind, for nothing grows from it. But the glade has heard you, and it remembers longer than you might wish." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", narr = "Remulos regards you gravely, and the grove around him grows very still.", text = "There is strength in you that even the trees have marked, little one. I am not moved to fear, yet I will own that few mortals have made me weigh my words as you have just done." },
        { id = "s2", text = "You press hard, and with more force than I had looked for in a mortal. I will give you the answer you seek, for I see you will not be turned, and I do not wish this glade troubled." },
      },
      fail = {
        { id = "f1", text = "I am a son of Cenarius, and I have stood before the Legion in its strength. Put aside your threats, little one, for they have no place here and no power over me." },
        { id = "f2", text = "No blade is drawn in Moonglade and no hand is raised, and that law binds you as it binds every creature here. Remember it, or the glade's wardens will remind you." },
      },
    },
  },

  topics = {
    druids = { { id = "tp_dr_druids", text = "My father's students, and their students after them, of every people that has learned to listen. I would have them be one Circle, little one, and most days they very nearly are." } },
    _gated = {
      { id = "gt1", text = "That I will keep a while longer, little one. Walk gently in the glade and let me come to know you, and then ask me again." },
      { id = "gt2", text = "I do not speak of such things to those I have only lately met. The glade is patient, and I ask you to be patient also." },
    },
    knows = {
      { id = "tp_knows", text = "The glade hears much, and the trees tell me what they hear. Ask, little one, and I will answer as I can." },
      { id = "tp_knows_warm", when = { disposition = { min = 75 } },
        text = "You have always walked gently here, so ask what you will. I will keep little from you." },
    },
    background = { { id = "tp_bg", text = "I am a son of Cenarius, and Moonglade has been mine to keep since before your kingdoms had names.", next = "family" } },
    advice = { { id = "tp_ad", text = "Sleep lightly, little one, and do not go looking for the Dream. If it wants you, it will find you soon enough." } },
    cenarion_circle = { { id = "tp_circle", text = "My father's children, in a way, and not all of them agree with one another. That is how I know it lives." } },
    malfurion = { { id = "tp_malf", text = "He walks the Dream while his body sleeps, and I keep the glade for him until he wakes." } },
    worgen = { { id = "tp_worgen", text = "Wolves that are not wolves, in the human forests. I have heard of them, and I am troubled, for such things do not happen without a cause." } },
    emerald_dream = {
      { id = "tp_emerald_dream", text = "The Dream is the world as it was meant to be, before the Well and the Sundering, and Ysera keeps it. Lately something stirs at its edges that I do not like, little one, and I watch the glade more closely for it." },
      { id = "tp_emerald_dream2", when = { class = "DRUID" }, text = "You have walked the Dream's edges yourself, I think. If you see shadow where there should be green, come to me at once and tell me plainly." },
    },
    green_dragons = { { id = "tp_green_dragons", text = "Ysera's children are my old friends, and they have kept the Dream's gates since before the Sundering. Of late they speak less and watch more, and that is not their way." } },
    nordrassil = { { id = "tp_nordrassil", text = "Nordrassil is the oldest of the World Trees, and it bears the wounds of Hyjal still. I would sooner the Circle tended it than raise new trees in its place, but I am not asked." } },
    burning_legion = { { id = "tp_burning_legion", text = "My father fell to the orcs the Legion drove against him, and the Legion itself fell at Hyjal. It will come again one day, for it always does, and the glade will be ready." } },
    thrall = {
      { id = "tp_thrall", text = "The young warchief broke his people's chains, and his orcs fought beside the night elves at Hyjal. My father died at an orc's hand, and still I will not hate a people for the demon's blood they were made to drink." },
      { id = "tp_thrall2", when = { faction = "Horde" }, text = "Your warchief is welcome in Moonglade's peace, as you are. Tell him that his Warsong would honour my father's memory better by leaving Ashenvale's trees." },
    },
    tyrande = { { id = "tp_tyrande", text = "Tyrande Whisperwind has led her people since the Well, and she is the steadiest heart I know. She and Malfurion have waited for one another a long time, and I pray she does not wait much longer." } },
    cairne = { { id = "tp_cairne", text = "Cairne Bloodhoof understands the land as few mortals do, and his people honour the Circle. I am glad the tauren walk in Moonglade." } },
    elune = { { id = "tp_elune", text = "My father honoured Elune above all, and her light falls on this glade more gently than anywhere I know. Those who come here under her moon are always welcome." } },
    timbermaw = { { id = "tp_timbermaw", text = "The Timbermaw guard the passes to this glade, and they kept their minds when their cousins lost theirs. Treat them well, little one, because without them Moonglade would be harder to reach." } },
    highborne = { { id = "tp_highborne", text = "Azshara's court nearly ended the world, and my father fought to stop them. I remember, and so does every tree in this glade." } },
    _none = { { id = "tp_none", text = "That is beyond the glade, little one, and I have listened to the glade alone for ten thousand years. Rabine keeps better track of the world than I do." } },
    grievance = {
      { id = "gv_1", text = "The glade welcomes all who come in peace, little one, and you have not come in peace. That is my grievance." },
      { id = "gv_prej", when = { grudge = "prejudice", class = "WARLOCK" }, text = "My father was slain by those drunk on Mannoroth's blood, and you bargain with that same darkness. I cannot set it aside." },
      { id = "gv_val", when = { grudge = "values" }, text = "You treat the wild as a thing to be taken. The balance remembers, even when you do not." },
    },
    amends = {
      { id = "am_1", text = "Walk gently in the wild for a season, and harm nothing you do not need to. The glade will know, and so will I." },
      { id = "am_prej", when = { grudge = "prejudice" }, text = "Lay down the darkness, little one. Until then, I cannot help you, and I will not pretend I can." },
    },
    spite = {
      { id = "sp_1", text = "There is a storm in you that does not know it is a storm, and the forest will bend away from you." },
      { id = "sp_prej", when = { grudge = { worst = "prejudice" } }, text = "I think the demons will welcome you as one of their own one day, and I hope I am not there to see it." },
    },
    regard = {
      { id = "rg_1", text = "You walk gently in the glade, little one, and the trees noticed it before I did. They are slow to speak of mortals, and they speak well of you." },
      { id = "rg_earned", when = { fondness = "earned" }, text = "You have done the glade's work and the Circle's without asking what it was worth. My father valued that above all things in those he taught." },
      { id = "rg_tone", when = { fondness = "tone" }, text = "You speak with care in Moonglade, as one ought to in a place older than speech, and it pleases me more than you know." },
      { id = "rg_light", when = { fondness = "alignment", alignment = { axis = "light", min = 30 } }, text = "There is a stillness in you, little one, like moonlight on the lake at Nighthaven, and the darkness does not cling to you as it clings to so many." },
    },
    confide = {
      { id = "cf_1", text = "I am undying still, as my father was, and the night elves who sit with me in the glade are not anymore. I have begun to count their winters, little one, and it is a habit I do not like." },
      { id = "cf_2", text = "The Arch Druid hears my counsel less than he once did, and the Circle argues more than my father would have liked. I keep the peace here because I cannot keep it in Darnassus." },
    },
    trust = {
      { id = "tr_1", text = "Trust Rabine Saturna, who has kept Nighthaven's affairs in order since before it was a village, and trust the Timbermaw who guard the road. They have never once broken faith with me." },
      { id = "tr_2", text = "Within Moonglade you may trust every druid, of whatever people, for the glade's peace binds them all. Beyond it, little one, trust them as you would any mortal." },
    },
    watchout = {
      { id = "wo_1", text = "Do not sleep too deeply in strange groves, little one. The Dream is restless lately, and those who wander into it unready do not always find their way back." },
      { id = "wo_2", text = "Watch the Winterfall furbolgs on the Everlook road as well, for they have taken to a firewater brewed from Felwood's poison, and it makes them bold and cruel." },
    },
    worries = {
      { id = "wy_1", text = "Malfurion's spirit walks far in the Dream, and he has sent no word to me in a long while. I keep his rest as I promised, and I tell Tyrande it is only a long dream, though I do not know that it is." },
      { id = "wy_2", text = "Felwood was once the green heart of Ashenvale's north, and now its sickness creeps toward the glade a few trees every season. The Timbermaw hold the passes, but no furbolg can hold back a poison." },
    },
    hopes = {
      { id = "hp_1", text = "I hope to see Felwood green again, as it was when my father walked it. I have time enough to wait for it, little one, if only the world allows me." },
      { id = "hp_2", text = "I hope Malfurion wakes in a season of peace, so that he and Tyrande may have a few quiet years before the world asks anything more of them." },
    },
    favor = {
      { id = "fv_1", text = "Treat the Timbermaw kindly on your way through their tunnels, little one, and greet them in their own manner. Their friendship is the oldest wall this glade has." },
      { id = "fv_2", text = "If you pass through Felwood, bring me word of how the trees fare near Jaedenar. The wind carries me only half of what happens there." },
    },
    friendship = {
      { id = "fr_1", text = "Gladly, little one. I have been friend to few mortals in ten thousand years, for they pass so quickly, and I am glad to count you among them." },
      { id = "fr_earned", when = { fondness = { best = "earned" } }, text = "You have tended what my father loved and asked nothing for it, so yes, you are a friend of Moonglade and of its keeper." },
    },
    never_told = {
      { id = "nt_1", text = "I have never gone to my brother Zaetar's grave beneath Maraudon, little one, because Theradras guards it and her grief is greater than mine. I am ashamed that I have let her keep him alone." },
      { id = "nt_2", text = "When my father fell to the orcs, I felt it in every root of this glade, and for one night the whole of Moonglade withered. I let it grow back, but I have never forgotten how much I wanted it to stay dead." },
    },
  },
  blurts = {
    { id = "bl_1", text = "My brother Zaetar lies in Maraudon, and his beloved Theradras still guards his bones. I do not speak of it, and you will not either." },
    { id = "bl_2", text = "Teldrassil was planted without nature's blessing, and the corruption is already in its roots. Fandral will not hear it, and I have stopped telling him." },
    { id = "bl_3", text = "The green dragons who guard the Dream have been seen at the great trees in Ashenvale, Feralas, Duskwood and the Hinterlands. Something troubles them, and it is not the mortal world." },
  },
  confides = {
    { id = "cnf_1", text = "The Timbermaw tunnel out of Felwood is the one road into Moonglade the satyrs have never found, and the Timbermaw mean to keep it that way." },
    { id = "cnf_2", text = "The barrow dens beneath the glade are where the druids sleep when they walk the Dream, so tread softly on the stairs and do not wake them." },
    { id = "cnf_3", text = "The druids bring the sick of Felwood to rest on the lakeshore at Nighthaven, because nothing fel has ever lived long in that water." },
  },
}

P:NPC {
  key = "rabine", id = TODO_NPC("Rabine Saturna"), name = "Rabine Saturna",
  bible = "bibles/nighthaven.md", role = "questgiver", tier = "quest",
  communities = { "nighthaven" }, temper = { "grave" }, values = { "careful", "loyal" },
  notices = { "lore", "form", "lock_shards" },
  impression = {
    first = "He does not believe in chance, and weighed what my coming meant.",
    third = "{name} met Rabine Saturna, majordomo to Keeper Remulos, who watches over everything in Nighthaven the Keeper does not.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, friend of the Circle, and I am glad of it. I do not believe in chance, but I'm pleased whenever it brings you back." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. Be at ease here, as all are, but speak plainly, because the Keeper's house has much to tend." },

    { id = "g_rep1", when = { rep = { faction = "Cenarion Circle", min = "Honored" } }, text = "Ah, the Circle's friend. I set your name aside on my list of those who may have the better herbs without haggling." },
    { id = "g_house", text = "Be at ease here. I keep the Keeper's house in order, and the Keeper's visitors. Speak, please." },
    { id = "g_back", when = { metBefore = true }, text = "Again you come to Nighthaven, and I don't think that's chance. I don't believe in chance." },
    { id = "g_away", when = { away = 14 }, text = "You return to Nighthaven after {away}, and again I don't think it is chance. Speak, please, and tell me what has drawn you back." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "I am told that one of Nighthaven's people saw through a falsehood of yours, and the Keeper's house hears such things. Speak plainly here, please, for the peace of this glade rests on it." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The village speaks of the help you gave it, and I don't believe that was chance either, and the Keeper will hear of it if he hasn't already." },
    { id = "g_hyjal", when = { origin = "nightelf_hyjal_survivor" }, text = "You were at Hyjal; the Keeper told me so before you'd reached the door. Sit, please, and don't apologise for the gray at your temples, because every elder in Nighthaven has it now, whether they admit it or not." },
  },

  notice = {
    { id = "n_book", cat = "lore", when = { bookRead = "The Seven Kingdoms" },
      text = "A reader, good. The world remembers less than it thinks it does, and readers keep the rest." },
    { id = "n_form", cat = "form", when = { form = "travel" },
      text = "You came in at a run on four legs, so rest them. Nighthaven isn't going anywhere, and neither are its troubles." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 15 } },
      text = "That bag of yours is heavy with souls, and every one of them is another line on your account, warlock. I keep the ledger honestly, and I'd suggest you start paying down the debt before the Keeper reads it." },
  },

  start = "hello",
  nodes = {
    d_ledger = {
      big = true,
      lines = { { id = "dr_rbl_default", text = "I don't believe in chance, and I believe even less in a druid who 'meant to write'. Druids go into the Dream and don't always say when they'll be back, and someone must know who's missing. The ledger is how the Circle keeps count of its own." } },
      choices = {
        { text = "Write mine plainly, Rabine. I'll always come back.", next = "BACK", reply = "I'll hold you to it, and I'll underline it, which I almost never do. Mind you don't make a liar of my ink.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'd rather not be counted. Druids should come and go freely.", next = "BACK", reply = "Freely, yes, and you will. But the day you don't come back, you'll be glad somebody noticed.", fx = { align = { order = -1 } } },
        { text = "Do Horde and Alliance druids share the same pages?", next = "d_ledger2" },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    d_ledger2 = {
      lines = { { id = "dr_rbl2_default", text = "Side by side, in the order they arrived, which annoys certain readers in Darnassus a great deal. The Keeper asked for it that way, and I've never once been tempted to change it." } },
      choices = { { text = "Let's talk of something else.", next = "BACK", fx = { learn = { "cenarion_circle" } } } },
    },
    d_dens = {
      lines = { { id = "dr_rbd_default", text = "Druids of long years who've chosen to walk the Dream, and the Keeper's wardens, who watch over their bodies while they do. I'll tell you plainly that there are more names in the 'not yet woken' column lately than I'd like, and I don't believe that's chance either." } },
      choices = {
        { text = "What do the ones who wake say?", next = "d_dens2" },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    d_dens2 = {
      big = true,
      lines = { { id = "dr_rbd2_default", text = "Very little, and that's what troubles me. They come up the steps grey and slow and say the Dream is not as it was, and then they ask for tea, and I've stopped pressing them, because they look at me as though I'd asked about a death." } },
      choices = {
        { text = "Then someone should go down and see what they saw.", next = "BACK", reply = "Someone will, I expect, and I'd rather it were someone who'd come back and tell me. Speak to the Keeper before you volunteer.", fx = { align = { honor = 1 }, learn = { "emerald_dream" } } },
        { text = "Let the sleepers rest. Some wounds need time, not questions.", next = "BACK", reply = "That's kind, and probably wise, and very hard on an elf who keeps a ledger. I'll try to take your advice.", fx = { align = { honor = -1 }, learn = { "emerald_dream" } } },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    op_ask = {
      big = true,
      lines = {
        { id = "op_ask_default", text = "Their cultists turn up in Blackfathom and in Silithus with the same strange words on their lips, and the Circle is divided on how much to fear them. How do you see the Twilight's Hammer?" },
      },
      choices = {
        { text = "Madmen in robes. A few blades will end them.", next = "op_r1", fx = { align = { light = -1 }, trait = { brave = 1 }, opinion = { twilights_hammer = "contempt" } } },
        { text = "They're dangerous. Someone is giving them their orders.", next = "op_r2", fx = { affinity = 1, trait = { cautious = 1 }, opinion = { twilights_hammer = "dangerous" } } },
        { text = "Every cult is a cry for help. Talk to them.", next = "op_r3", fx = { align = { light = 1 }, trait = { kind = 1 }, opinion = { twilights_hammer = "pity" } } },
        { text = "I'll leave that to the Circle.", next = "BACK" },
      },
    },
    op_r1 = {
      lines = { { id = "op_r1_default", text = "I hope so. I've seen madmen end a great many blades, though, when they had enough of them." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    op_r2 = {
      lines = { { id = "op_r2_default", text = "That is my fear too, and I don't like whoever I imagine at the end of that chain. Tell Umber; he'll find you a book that frightens you properly." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    op_r3 = {
      lines = { { id = "op_r3_default", text = "You are kind, {class}, and I hope kindness keeps you alive in Blackfathom, because the cultists there are not kind at all." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xpt_rabine = {
      big = true,
      lines = { { id = "xpt_rabine_default", text = "Safe, because the Keeper wills it and the Circle keeps it, and nobody who has broken that peace has been welcomed back. I've watched sworn enemies share the same bridge here without a word between them, and it is the most hopeful thing I know." } },
      choices = {
        { text = "Neutral ground matters. Some places should stand above war.", next = "BACK", reply = "Moonglade is one of very few. I could name you the others on one hand and still have fingers left for the laundry.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Peace by decree only lasts while someone's watching.", next = "BACK", reply = "That's true, and someone is always watching. The Keeper never sleeps through a broken peace.", fx = { align = { order = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Often, though few of the Circle would admit it. The spirits of this glade are old and patient, and if they've drawn a dwarf all the way from Ironforge, look for their reason by the lake." } },
      choices = {
        { text = "The spirits guide me. I go where they send.", next = "BACK", reply = "Then they've chosen well, I think. I'd still keep a note of where they send you, since the Circle always asks and the spirits never say.", fx = { align = { order = -1 } } },
        { text = "I choose my own road. The spirits only advise.", next = "BACK", reply = "A sensible answer, and one the spirits will likely respect. They seldom force anyone.", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Often, though few of the Circle would say so aloud. The tauren druids among us hear the Earth Mother as you do, and the spirits of this glade are old and patient, so if they've drawn you here, there's something they wish you to see, most likely by the lake." } },
      choices = {
        { text = "I'll listen to them, and do what they ask.", next = "BACK", reply = "Then they'll be pleased with you, and so will the tauren druids. The Earth Mother keeps careful company.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I go where I choose. The spirits can follow if they like.", next = "BACK", reply = "They might, or they might find someone more willing. The spirits here are patient, but not endlessly.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "I couldn't say yet, but nobody finds the road through Timbermaw Hold by accident. Perhaps you've come to learn that strength can be gentle, which the Keeper teaches, or perhaps you've come to find something you didn't know was missing, and either way I'll be watching to see which." } },
      choices = {
        { text = "I came because I was meant to. I'll trust that.", next = "BACK", reply = "Likely you'll learn why soon enough. Moonglade has a way of showing people what they came for.", fx = { align = { order = 1 } } },
        { text = "I came because I chose to. Nothing sent me.", next = "BACK", reply = "Perhaps, and choice is no bad reason. But I'll be curious to see whether you leave the same way.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Rarely, because there is nothing here to fight, and that unsettles some of them more than a battle would. They pace the paths and polish their armour, and then they leave, and I write down that they were here and nothing happened." } },
      choices = {
        { text = "Then I'll see to it nothing happens. That's the right way here.", next = "BACK", reply = "Good, and the Keeper would be glad to hear it. Nothing happening is the whole point of Moonglade.", fx = { align = { order = 1 } } },
        { text = "A warrior without a fight is wasted. I'll find one beyond the hills.", next = "BACK", reply = "Then go and find it, and come back when you need the rest. The glade will still be here.", fx = { align = { order = -1 } } },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Nothing in the glade is prey while the Keeper watches it, and the deer here have never learned to fear an arrow. Hunting them would be like robbing a sleeping man. The Keeper would know, and so, eventually, would I." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Nothing in the glade is prey while the Keeper watches it, and {pet} must learn that too. I'll note it in the ledger as well; the Keeper likes to know who has been in his glade, beasts included." },
      },
      choices = {
        { text = "Then I'll hunt nothing here. Anything else would be dishonourable.", next = "BACK", reply = "That's the right answer, and the deer will never know it. The Keeper will, though, and so will my ledger.", fx = { align = { honor = 1 } } },
        { text = "Deer that don't fear arrows would be easy pickings.", next = "BACK", reply = "They would be, and that's why nobody here would dare. The Keeper would see to it, and so would I.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    forsaken_rb = {
      lines = {
        { id = "frb_default", text = "Welcome is a large word, and I'm a careful man with large words. You're permitted, as all are permitted who keep the peace; whether the druids will meet your eye is their business, though I'd note that most of them have been dead in all but body for centuries, asleep in the Dream." },
      },
      choices = {
        { text = "Permitted is enough. I'll keep the peace.", next = "BACK", reply = "Enough, and I'll note that you kept it. That column of my ledger is shorter than you'd think.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "I go where I like, permitted or not.", next = "BACK", reply = "Not in Moonglade, you won't, and I'll write that in the ledger too. The Keeper's patience has limits.", fx = { align = { order = -1 }, affinity = -1 } },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Perhaps to rest, or to be reminded that faith grows in more soil than one. The Circle has kept the balance in this glade since long before your people's grandmothers were born, and those who come asking questions usually leave carrying an answer they didn't expect." } },
      choices = {
        { text = "Then I'll listen, and see what the glade intends.", next = "BACK", reply = "That's all the glade asks, and you may find it intends kindness. It often does.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Nothing sent me, Rabine. I came because I chose to.", next = "BACK", reply = "Then I'll write it down just as you said it. In a season or two, we'll both see whether it was true.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "On everyone who matters, and on many who think they don't. I don't believe in chance, and a rogue who wanders into Moonglade has a reason, even if you haven't told it to yourself yet." } },
      choices = {
        { text = "No reason but rest. You can close the ledger.", next = "BACK", reply = "I'll not close it, but I'll write rest beside your name. That's the best entry most visitors ever get.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Write what you like. You'll never read my reasons.", next = "BACK", reply = "I never expected to, rogue. I write down what you do, and that says enough.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Ten thousand years is not so long to an elf. Some of the eldest of the Circle were alive when the Highborne's magic drew the Legion into this world. They don't expect you to answer for it, but they will notice whether you've learned from it." } },
      choices = {
        { text = "Then I'll show them a mage can practise restraint.", next = "BACK", reply = "Do, and the elders will see it, though they'll be slow to say so. Ten thousand years makes for slow trust.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll study as I please. The Highborne aren't my burden.", next = "BACK", reply = "They are not your burden, I'll grant you, but they are the Circle's memory. You'll find the welcome cooler for it.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Every sapling the fel has killed in Felwood is a debt someone owes, and your kind have run up a long account. I don't send collectors, mind; I simply wait, and sooner or later warlocks come here to pay it, whether they meant to or not." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Every sapling the fel has killed in Felwood is a debt someone owes, and your kind have run up a long account. You have even brought a piece of the debt with you to Nighthaven, standing at your heel, so I will simply wait, and sooner or later warlocks come here to pay, whether they meant to or not." },
      },
      choices = {
        { text = "Then I'll pay some of it back in Felwood.", next = "BACK", reply = "The ledger grows a little lighter that way, and the Circle a little warmer. Felwood will notice too.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I owe the Circle nothing. The fel was there before me.", next = "BACK", reply = "Someone summoned it, all the same. I'll leave the debt where it lies, but the druids won't forget.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Lists, mostly, and a good memory. The druids arrive from Darnassus and Thunder Bluff and expect the moonwell clean and the beds ready, and they are, because I see to it. Druids are wise about the forest and hopeless about laundry, I'm afraid, and someone has to be the opposite." } },
      choices = {
        { text = "You do good work, Rabine. Moonglade would be lost without you.", next = "BACK", reply = "Kind of you to say, and I won't pretend it's untrue. Someone has to keep the beds made while they dream.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Druids should tend themselves. Let them do their own laundry.", next = "BACK", reply = "Ha! I've said that to myself more than once, but don't tell them. They'd never manage it.", fx = { align = { order = -1 } } },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dr_rb_new", when = { class = "DRUID", maxLevel = 12 },
          text = "A new druid, and a new line in the ledger. I write every druid's name the first time they come home to Moonglade, and I'll confess I like the first visits best, because you all look so surprised to be here." },
        { id = "dr_rb_south", when = { class = "DRUID", minLevel = 55 },
          text = "You've the dust of the south on your boots, so I'll assume the Hold has had the use of you. Mar'alith's reports come across my desk before they reach the Keeper, and I'd be surprised if your name weren't in one." },
        { id = "h_dd_cleansing", when = { questDone = TODO_QUEST("Cleansing Felwood") }, text = "The Emerald Circle tells me you helped them cleanse some of Felwood's corruption. Good, because what grows there drifts north on the wind, and I would rather Moonglade's groves never learn the taste of it." },
        { id = "h_alt_other", when = { alt = { faction = "other" }, metBefore = false },
          text = "Your name isn't in my ledger yet, but I've a {altrace} written down called {alt}, from the other side of the war, and the likeness nearly had me writing you beside it. I don't believe in chance, so I'll assume the resemblance means something." },
        { id = "h_alt_kin", when = { alt = { kin = true, faction = "same" }, metBefore = false },
          text = "Another of your people, and the ledger says {alt} came before you, a {altclass}, quiet, polite and no trouble at all. I don't believe in chance, so I'll assume you'll be the same." },
        { id = "o_peace_war", tags = { "news" }, when = { gossip = { topic = "peace", stance = "war" } },
          text = "The Keeper says you don't believe the glade's peace could ever travel. A little advice from his majordomo: keep that thought outside the village." },
        { id = "h_pt_rabine", tags = { "news" }, when = { party = { size = 4 } },
          text = "Five of you, all at once, in the Keeper's own glade. Keep your voices low and your weapons sheathed, because Moonglade has been at peace since long before any of your kingdoms were born." },
        { id = "h_shamancl", when = { class = "SHAMAN", faction = "Horde" },
          text = "A shaman of the Horde. I don't believe in chance, so I'll assume the spirits sent you here for a reason, and I'd very much like to learn what it is." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "The Silver Hand, in Nighthaven. I don't believe in chance, so I'll assume the Light had some reason for sending you here, though I can't for the life of me imagine what it is." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "You came armed, warrior. I'll write your name in the ledger, as I do everyone's, and I'll note that you carried a weapon and kept it sheathed, which I hope you will." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "Your beast is welcome in Nighthaven, provided it hunts nothing within the hills, because the Keeper is particular about that." },
        { id = "h_default", text = "I am Rabine Saturna, majordomo to Keeper Remulos. He watches the glade, and I watch everything else so that he needn't, which is a quieter task than it sounds, most centuries." },
        { id = "h_locket", tags = { "news" }, when = { questActive = TODO_QUEST("A Reliquary of Purity") },
          text = "Southwind's ruins are deep in Silithus, and I've known for a while that a Reliquary of Purity lay there. I kept it quiet so as not to stir our enemies, but Eldre'Thalas leaves me no more time for quiet." },
        { id = "h_locket_done", when = { questDone = TODO_QUEST("Shards of the Felvine") },
          text = "The Felvine is sealed and in our keeping, and Milli's work is no longer a demon's plaything. You're welcome in this house as a hero of the Circle, and I don't say that lightly." },
        { id = "h_felvine", tags = { "news" }, when = { questActive = TODO_QUEST("Shards of the Felvine") },
          text = "Alzzin the Wildshaper holds the eastern halls of Eldre'Thalas, and the Felvine grows close to him. When he falls, seal what you can of it in the Reliquary and bring it here, with all the care you've got." },
        { id = "h_wasteland", when = { questActive = TODO_QUEST("Wasteland") },
          text = "Layo Starstrike waits at Valor's Rest, where Silithus buries its dead. Show him my letter and he'll trust you as I do." },
        { id = "h_remulos", when = { heardLine = "remulos.t_default" },
          text = "The Keeper spoke to you of the Dream? He doesn't tell many, so take it as a sign of trust, and a warning, both." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde. I don't believe in chance, so I'll assume you were meant to come here, and I'll be curious to learn why." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "You walk very softly. I keep the Circle's ledger, so I'll know if anything goes missing, and I'll know who was standing near it." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "The arcane clings to you, and the Keeper is patient with your kind, and so am I, but the druids remember the Highborne better than most, so I'd keep any spellwork modest while you're here." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "I'll write your name down, as I do everyone's, though the ink went cold when you stepped up. I'll be watching to see what you owe the Circle by the time you leave." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "A druid, home to Moonglade. Welcome back; Keeper Remulos may not say it himself, but he likes to see the Circle's children return, and I like to see them fed." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A dwarf shaman. I don't believe in chance, so I'll assume the spirits sent you here for a reason, and I'd very much like to learn what it is." },
      },
      again = {
        { id = "h_again", text = "I've a ledger to finish, but it can wait for a good question." },
        { id = "h_again2", text = "I'm listening, and I don't forget what I hear." },
      },
      choices = {
        { text = "What happens in Nighthaven?", next = "village" },
        { text = "I've always believed in chance myself.", next = "chance" },
        { text = "The Circle seems worried about something.", next = "silithus" },
        { text = "Another human lives here, I'm told?", next = "umber", when = { race = "Human" } },
        { text = "My people came from Eldre'Thalas, long ago.", next = "skyborne", when = { race = "Skyborne" } },
        { text = "The Keeper told me about the Dream.", next = "dream", when = { heardLine = "remulos.t_default" } },
        { text = "Is one of the Forsaken welcome in Moonglade?", next = "forsaken_rb", when = { race = "Scourge" } },
        { text = "Do you think a priest was meant to come here?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "You keep a ledger on everyone?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "The druids still remember the Highborne so keenly?", next = "xmage", when = { class = "MAGE" } },
        { text = "And what exactly do you think I owe the Circle?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Do warriors cause much trouble here?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Why can't my beast hunt in Moonglade?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "How do you keep Nighthaven running so smoothly?", next = "xdruid", when = { class = "DRUID" } },
        { text = "So why do you think I was sent here?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do the spirits and the Circle work together?", next = "xhsham", when = { class = "SHAMAN", faction = "Horde" } },
        { text = "Do the spirits and the Circle work together?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Is Moonglade truly safe for Horde and Alliance alike?", next = "xpt_rabine", when = { party = { size = 4 } } },
        { text = "How does the truce hold, with Horde druids sleeping here?", next = "truce" },
        { text = "You are kaldorei. Do you resent the Horde druids?", next = "kal_resent", when = { race = "NightElf" } },
        { text = "You write down every druid's name, Rabine?", next = "d_ledger", when = { class = "DRUID" } },
        { text = "Who sleeps in the barrow dens, Rabine?", next = "d_dens", when = { class = "DRUID", minLevel = 40 } },
        { text = "Goodbye, Rabine.", next = "END" },
      },
    },
    village = {
      lines = { { id = "v_default", text = "Druids come to learn and rest. Wardens keep the peace between peoples who'd otherwise not share a road. And I keep the ledger of who owes the Circle what." } },
      choices = {
        { text = "Who owes the Circle what?", next = "ledger" },
        { text = "Let me take this in another direction.", next = "BACK", fx = { learn = { "cenarion_circle" } } },
      },
    },
    ledger = {
      lines = { { id = "l_default", text = "Everyone who's been helped and hasn't yet helped back, which is nearly everyone. I don't send collectors, mind. I simply remember, and sooner or later the world brings them to my door." } },
      choices = {
        { text = "Then put my name down on the helping side.", next = "BACK", fx = { affinity = 2, standing = { nighthaven = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    chance = {
      big = true,
      lines = {
        { id = "c_default", text = "I've lived long enough to see the same patterns come round twice. When something seems like chance, it's usually a thread we haven't followed yet, and I'm following one now." },
      },
      choices = {
        { text = "What thread are you following?", next = "eldre", fx = { affinity = 2, trait = { curious = 1 } } },
        { text = "Sometimes chance is just chance.", next = "just" },
      },
    },
    just = {
      lines = { { id = "j_default", text = "Perhaps. Come back in a few hundred years and tell me if you still think so." } },
      choices = {
        { text = "You must be following some thread yourself.", next = "eldre" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    eldre = {
      lines = {
        { id = "e_default", text = "One that leads to Eldre'Thalas, the ruin most folk call Dire Maul now. It was a bastion of our magic long ago, and our agents have found something there that should have died in the War of the Ancients." },
      },
      choices = {
        { text = "What should have died?", next = "milli" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    milli = {
      big = true,
      lines = {
        { id = "m_default", text = "The Fruit of Fertility, the finest work of a naturalist named Millicent Serene, grown from a moonwell to protect and nourish the whole city. We thought it destroyed, and instead it lives on as the Felvine, rotting under a demon called Alzzin the Wildshaper. I won't let it be corrupted to the end, if only for Milli's memory." },
      },
      choices = {
        { text = "Then I'll help when I'm strong enough.", next = "BACK", reply = "Then I'll keep your name on the list, and send word when you're ready. The Felvine won't wait forever.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Burn the Felvine, then, because memories won't save anyone.", next = "BACK", reply = "Burn it if you can, and I'll not stop you. But Millicent's work deserves remembering, all the same.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    silithus = {
      lines = {
        { id = "si_default", text = "Silithus, west of Un'Goro, where our people fought a war long ago against something alien and terrible. It was sealed away, and now we suspect someone is trying to stir it." },
      },
      choices = {
        { text = "How much should the Circle fear the Twilight's Hammer?", next = "op_ask" },
        { text = "Who watches it for you?", next = "layo" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    layo = {
      lines = {
        { id = "la_default", text = "Layo Starstrike, at Valor's Rest, by the graves of those who fell in the wastes. When you're seasoned enough to survive Silithus, come to me and I'll give you a letter for him." },
      },
      choices = {
        { text = "I'll come when I'm ready.", next = "BACK", fx = { affinity = 1, trait = { cautious = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    umber = {
      lines = {
        { id = "u_default", text = "Umber, our archivist, who is brilliant and knows it and can never find the book he had a moment ago. He calls me the den mother of this bear camp. I let him, because he's the only one who'd dare." },
      },
      choices = {
        { text = "He sounds good company.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    skyborne = {
      lines = {
        { id = "sk_default", text = "From Eldre'Thalas? Then it's no coincidence at all that you're standing in my house while I worry about that city, and you know I don't believe in those. Tell me one day what your people remember of it, and I'll tell you what mine do." },
      },
      choices = {
        { text = "I will, one day.", next = "BACK", fx = { affinity = 2, trait = { curious = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    dream = {
      lines = {
        { id = "d_default", text = "You know what most of Nighthaven does not, so keep it close. The Keeper carries that worry so the rest of us can sleep, and it should stay with him." },
      },
      choices = {
        { text = "I'll keep it close.", next = "BACK", fx = { affinity = 2, trait = { cautious = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    truce = {
      lines = { { id = "tru_d", text = "The Keeper wills it, the Circle agrees, and I write down every name that crosses the hills and make certain everyone knows I do. A druid of Thunder Bluff and a druid of Darnassus may hate each other's banners, but here they share a moonwell. The ledger has not yet recorded a single drawn blade." } },
      choices = {
        { text = "The truce is a fine thing. It should spread.", next = "BACK", reply = "Perhaps one day. For now, I am content to keep it from shrinking.", fx = { align = { honor = 1 } } },
        { text = "It holds because no one dares cross you.", next = "BACK", reply = "That is a good half of it, yes. I am not offended.", fx = { align = { honor = -1 }, trait = { witty = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    kal_resent = {
      lines = { { id = "kre_d", text = "I resented the first ones, if I am honest, because they came the year the orcs were felling Ashenvale and I had cousins at Astranaar. Then a tauren elder sat by our moonwell for three nights mourning Cenarius as if he had been her own father, and I put the resentment away and have not found it since." } },
      choices = { { text = "That's a hard thing to put away. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "I keep track of everything that passes through Nighthaven, so the Keeper needn't. Ask, and I'll tell you what I've noted." },
    },
    background = { { id = "tp_bg", text = "I've served the Keeper as majordomo for longer than I'll admit, and I keep his house and the Circle's ledgers." } },
    advice = { { id = "tp_ad", text = "Write things down. The Keeper remembers ten thousand years, and he still asks me which day the Timbermaw honey is due." } },
    cenarion_circle = { { id = "tp_circle", text = "The Keeper's charge, the Archdruid's pride, and my paperwork, though not in that order, some days." } },
    timbermaw = { { id = "tp_timbermaw", text = "The Timbermaw guard the tunnels into Moonglade, and they guard them jealously. I keep a gift of honey in the ledger every season, and it's money well spent." } },
    emerald_dream = { { id = "tp_emerald_dream", text = "The Keeper worries over the Dream, and when the Keeper worries, I keep the ledgers in better order. It's my way of praying." } },
    thrall = { { id = "tp_thrall", text = "The Horde sends its druids to the Circle, and Thrall's envoys are always courteous. I keep their names in the ledger alongside the elves', and the Keeper insists on that." } },
    tyrande = { { id = "tp_tyrande", text = "The High Priestess writes to the Keeper twice a year, and he reads every line twice. I file them both times." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "Every year someone asks to bring the Darkmoon Faire to Moonglade, and every year I decline on the Keeper's behalf. We have our own festival, and it is quieter." } },
    _none = { { id = "tp_none", text = "I'd have to look into it, and I do look into things. Give me time; Nighthaven has never lacked for that." } },
  },
}

P:NPC {
  key = "dendrite", id = TODO_NPC("Dendrite Starblaze"), name = "Dendrite Starblaze",
  bible = "bibles/nighthaven.md", role = "questgiver", tier = "quest",
  communities = { "nighthaven" }, temper = { "formal" }, values = { "balance", "dutiful" },
  notices = { "form", "class", "lock_armor" },
  impression = {
    first = "There is a dry humour hiding under all that formality.",
    third = "{name} met Dendrite Starblaze, who guides young druids through the Cenarion Circle's first trials in Moonglade.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you return, and I find I'm glad of it, which is rare; I usually find returning visitors tiresome. Balance be with you, friend." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Balance be with you. If you've come for the trials, speak, and if not, the village is lovely and some distance from here." },

    { id = "g_rep1", when = { rep = { faction = "Cenarion Circle", min = "Revered" } }, text = "Word of your deeds reaches even my quiet corner of the glade. The Circle reveres you, and I see why." },
    { id = "g_trial", text = "Balance be with you. If you've come for the trials, you've come to the right elf. If not, the village is lovely this time of year." },
    { id = "g_druid", when = { class = "DRUID", maxLevel = 12 }, text = "A young druid, fresh from the trainer? Good. The Circle has been expecting you, even if you didn't know it." },
    { id = "g_away", when = { away = 14 }, text = "Balance be with you, and welcome back after {away}. The village is still lovely this time of year, I'm pleased to report, though it was lovely when you left as well." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown a good deal since your last visit, and I'd ask whether the trials did it, except I suspect you found harder ones on your own." },
    { id = "g_word_persuaded", when = { word = "persuaded" }, text = "I hear you talked someone in the village round, which is impressive, since most of them have been arguing with each other for a few thousand years, so do let me know your secret." },
  },

  notice = {
    { id = "n_bear", cat = "form", when = { form = "bear" },
      text = "Ah, the Great Bear Spirit's gift sits well on you. Remember where you learned it." },
    { id = "n_not", cat = "class", when = { ["not"] = { class = "DRUID" } },
      text = "Not a druid, are you? You're welcome all the same, though the trials are another matter." },
    { id = "n_lock_armor", cat = "lock_armor", when = { class = "WARLOCK", aura = { 687, 696, 706, 1086, 11733, 11734, 11735 } },
      text = "A druid wears the bear's shape and gives thanks for it, and you have wrapped yourself in a demon's hide and given nothing. The new druids are staring at you, so I'll ask you to keep it out of the trial grounds." },
  },

  start = "hello",
  nodes = {
    d_first = {
      big = true,
      lines = { { id = "dr_dnf_default", text = "Now you walk west along the mountains to the Great Bear Spirit and listen to it, then you go home and prove what you heard, and then you come back here, again and again, for the rest of your life. Most young druids find that last part the most surprising, and I promise you it's also the best part." } },
      choices = {
        { text = "Then I'll listen well, and come back often.", next = "BACK", reply = "Good, and I'll hold you to it, because I keep a list. Rabine keeps a better one, but mine has more remarks in the margins.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I came to learn shapes, not to sit in a glade.", next = "BACK", reply = "Everyone does, and I tell them all the same thing: the bear doesn't care what you came for. Go and meet it, and we'll talk again afterwards.", fx = { align = { order = -1 } } },
        { text = "The bear first? Not the cat or the sea lion?", next = "d_first2" },
        { text = "Let's speak of something else, Dendrite.", next = "BACK" },
      },
    },
    d_first2 = {
      lines = { { id = "dr_dnf2_default", text = "The Circle has tried other orders over the centuries, and I'll only say that the results were memorable. The bear protects, and a druid who learns to protect before learning to hunt or to swim tends to go on protecting." } },
      choices = { { text = "I had something else on my mind, Dendrite.", next = "BACK", fx = { trait = { curious = 1 } } } },
    },
    d_bh = {
      big = true,
      lines = { { id = "dr_dnb_default", text = "Nearly everyone does, and the Bear doesn't mind, because fumbling is how you find out which half you didn't understand. Body is power and swiftness held ready, and heart is the reason you act at all, so tell me which one you'd answer for first, and I'll tell you what that says about you." } },
      choices = {
        { text = "The heart. Strength without a reason is only noise.", next = "BACK", reply = "That's very nearly the Bear's own words, so either you listened or you've been reading over my shoulder. Either way, you'll do.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "The body. Reasons can come once I'm strong enough.", next = "BACK", reply = "That's honest, and most young druids think it without saying it. The Bear will ask you again someday, and I suspect you'll answer differently.", fx = { align = { honor = -1 } } },
        { text = "What is it about reasons that matters to the Bear?", next = "d_bh2" },
        { text = "Let me ask you about something else, Dendrite.", next = "BACK" },
      },
    },
    d_bh2 = {
      lines = { { id = "dr_dnb2_default", text = "Strength the Circle has plenty of. What it's always short of is druids who know why they're standing where they stand, and a bear that fights without that is only a beast that hasn't been fed, and the forests are full of those." } },
      choices = { { text = "Let's speak of something else, Dendrite.", next = "BACK" } },
    },
    d_cat = {
      big = true,
      lines = { { id = "dr_dnc_default", text = "It isn't a trick, though it will feel like one. The Great Cat Spirit teaches through play because the cat's whole art is knowing when the game ends and the hunt begins, and you can't learn that from someone who explains it to you, which is why I'm going to stop explaining now." } },
      choices = {
        { text = "Then I'll play in earnest, and learn when it ends.", next = "BACK", reply = "Good, and don't be embarrassed when you lose, because everyone does the first time. It's how the Cat knows you were trying.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I'd rather it simply taught me, plainly.", next = "BACK", reply = "So would most of my students, and the Cat has never once obliged any of them. Humour it; you'll be glad you did.", fx = { align = { order = 1 } } },
        { text = "Is the Cat older than the Bear?", next = "d_cat2" },
        { text = "I have another question for you, Dendrite.", next = "BACK" },
      },
    },
    d_cat2 = {
      lines = { { id = "dr_dnc2_default", text = "I've asked them both, and neither answered, which I took to mean they don't think it matters. The Bear says it's as old as the world and the Cat only yawns, and I've decided that's the same answer in two different accents." } },
      choices = { { text = "I'd like to talk about something else, Dendrite.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    d_after = {
      big = true,
      lines = { { id = "dr_dna_default", text = "After the lake, the Circle stops setting your trials and the world starts, which is less fair and a good deal more thorough. The Emerald Circle wants hands in Felwood and Cenarion Hold wants claws in Silithus, and both of them will teach you things I never could." } },
      choices = {
        { text = "Then I'll go wherever the Circle needs me most.", next = "BACK", reply = "Rabine will be delighted, because he has a list of exactly where that is.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll find my own trials, not the Circle's.", next = "BACK", reply = "Many of us did, and some came back wiser than the ones who followed orders. Only write now and then, so I know you're alive.", fx = { align = { order = -1 } } },
        { text = "Which is worse for a druid, Felwood or Silithus?", next = "d_after2" },
        { text = "Can we turn to something else, Dendrite?", next = "BACK" },
      },
    },
    d_after2 = {
      lines = { { id = "dr_dna2_default", text = "Felwood, I think, because you can hear it screaming, and Silithus has long since gone quiet. A forest that screams can still be saved; a land that has stopped crying out is harder, and the druids at Cenarion Hold know it better than anyone." } },
      choices = { { text = "Let me take this another way, Dendrite.", next = "BACK" } },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Closer than either side likes to admit, I think, though I'd not say it too loudly at a Circle gathering. You ask the spirits for their help, and we ask to borrow their shapes, and both of us end up with very muddy boots, which is how you can always tell a real practitioner." } },
      choices = {
        { text = "We're kin in spirit. The Circle should see that.", next = "BACK", reply = "Kin, yes, though the Circle is slow to say it. I'll mention it at the next gathering, quietly.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Druids and shamans walk different paths. Better to keep them apart.", next = "BACK", reply = "Perhaps, though I think the spirits would disagree. Come back muddy someday, and we'll argue it properly.", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "The druids' trials, to learn their forms, and they go off to the Great Bear Spirit or the sea or wherever they're sent, and come back changed. You'd find them very dull, I imagine, since the Light doesn't ask you to swim with the turtles, but I do enjoy watching your sort try to keep up." } },
      choices = {
        { text = "Every path has its trials. I respect theirs.", next = "BACK", reply = "As hard as any knight's vigil, theirs. I'm glad you see it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'll stick to my hammer. Turtles hold no wisdom for me.", next = "BACK", reply = "As you like, though the turtle would be offended, if it cared. It once taught a young druid to hold his breath for an hour, which is more than most hammers manage.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "That strength which cannot wait is only noise, which young druids hate hearing almost as much as young warriors do. I've seen a few of your kind sit with the Bear for an afternoon and come back very quiet, and I've never known whether that was good." } },
      choices = {
        { text = "Patience is a warrior's strength too. The Bear is right.", next = "BACK", reply = "I'm glad to hear a warrior say so. The Bear will be pleased, in his slow way.", fx = { align = { order = 1 } } },
        { text = "Strength that waits loses the fight. The Bear isn't a warrior.", next = "BACK", reply = "Some fights, yes, but not all of them. The Bear has outlasted more warriors than you've met.", fx = { align = { order = -1 } } },
        { text = "I have another question for you, Dendrite.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "The bear's, certainly, since it's mostly about patience and watching, and hunters watch for a living. The lake's trial would be harder, because hunters like to keep their feet dry, and the lake prefers students who don't." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "The bear's, certainly, since it's mostly patience and watching, and {pet} would sit through it better than the druid in bear form who knocked over my reading table this morning." },
      },
      choices = {
        { text = "The trials belong to your students. I'll leave them be.", next = "BACK", reply = "Thank you, they'll be glad of it, even if they don't say so. Students hate an audience.", fx = { align = { order = 1 } } },
        { text = "I'd take your trials for the sport of it, Circle or not.", next = "BACK", reply = "For the sport of it, the Bear would send you home before sunset, I suspect. He has very little patience for anyone who has a great deal of it.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    tauren_dn = {
      lines = {
        { id = "tdn_default", text = "The same trials, the same spirits, the same cold water, and I mark them the same way. Some in Darnassus would rather I didn't, but Moonglade answers to Remulos and to the Circle as a whole, and the Great Bear has never once asked which city you came from." },
        { id = "tdn_pupil", when = { origin = "tauren_hamuul_pupil" },
          text = "Hamuul's own student! He was one of the first of your people Malfurion taught, and he sends me the most stubborn ones, which I've come to take as a compliment." },
      },
      choices = {
        { text = "Then I'll pass them as any druid would.", next = "BACK", fx = { affinity = 2 } },
        { text = "Darnassus can think what it likes.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Patience, mostly, and that the world doesn't need you to fix it all at once. Our young druids learn to cure poison like any traveller with a satchel, because a druid who can only heal with grand magic hasn't learned to heal at all." } },
      choices = {
        { text = "Humble work keeps a healer honest. I'll remember that.", next = "BACK", reply = "You've learned in a sentence what takes our young ones a season, and I'll thank you not to tell them how easy it was.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll heal with whatever power gets it done.", next = "BACK", reply = "And the world will be grateful, mostly, though some power costs more than it saves. Choose your tools with care, healer.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Stealth? You'll find nobody in Nighthaven who'll teach it, and the spirit would only yawn at you. The bear's way is to stand where it can be seen and dare the world to move it." } },
      choices = {
        { text = "Standing in the open has its own courage.", next = "BACK", reply = "The bear has worn that courage for longer than any of us. I'm glad you can see it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Courage in the open gets you killed. I'll keep to shadows.", next = "BACK", reply = "Perhaps it does, and I'll not argue with your survival. But the bear will never understand you, I'm afraid.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Fear is a strong word, though fire in a grove does make us twitchy. The arcane takes from the world without asking, and our trials teach young druids the opposite, so please practise down by the lake, well away from the trees." } },
      choices = {
        { text = "Down by the lake, then. Your trees are safe from me.", next = "BACK", reply = "Thank you, and the trees will be glad, I'm sure. The lake is very forgiving of sparks.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The arcane is a craft like any other. I won't apologise.", next = "BACK", reply = "Nor should you, for a craft is a craft. But you'll understand if the druids keep their buckets close.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "A druid asks the bear for its strength and gives thanks, and you bind something that hates you and give it orders. Both are power, but one leaves the world as it found it, and the other leaves Felwood." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "A druid asks the bear for its strength and gives thanks, and a warlock binds a demon and gives orders, and I can see the one at your side waiting for its next. Both are power, but one leaves the world as it found it, and the other leaves Felwood behind it." },
      },
      choices = {
        { text = "Fair. What I keep will stay well away from the grove.", next = "BACK", reply = "That's all we ask. The grove has a very long memory and very little patience for brimstone.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Thanks or orders, the power's the same. Mine just obeys.", next = "BACK", reply = "Perhaps it does obey, for now. The bear has seen many obedient things turn on their masters.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dr_dn_arrive", when = { class = "DRUID", maxLevel = 11, metBefore = false },
          text = "Welcome to Moonglade, which you reached by a spell rather than a road, so you'll feel a little sick for a moment. That passes, and the bear comes next, and after the bear, I'm afraid, comes everything else." },
        { id = "dr_dn_cat", tags = { "news" }, when = { questActive = TODO_QUEST("The Great Cat Spirit") },
          text = "South along the cliffs, where the grass grows long, the Great Cat Spirit is waiting for you, and it'll want to play before it teaches. Play properly, because it can always tell when you're only humouring it." },
        { id = "dr_dn_catdone", when = { questDone = TODO_QUEST("The Great Cat Spirit"), maxLevel = 26 },
          text = "The Cat has seen you, then; you're walking lighter on the front of your feet. I'd say you'll be terrible company in a quiet room for a week or two, which is quite normal." },
        { id = "dr_dn_back", when = { class = "DRUID", minLevel = 30 },
          text = "One of mine, come back from the wide world. The trials end at the lake, I'm afraid, but I gather Felwood and Silithus have been setting you harder ones, and marking them less kindly than I did." },
        { id = "h_shamancl", when = { class = "SHAMAN" },
          text = "Ah, spirits and totems! You aren't here for the trials either, I suspect, but you'll understand them better than most, since your spirits and our forms are not such distant cousins." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "Plate and a holy symbol! You aren't here for the trials, I expect, so I'll tell you what I tell everyone: the village is lovely this time of year, and nobody will ask you to turn into a bear." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "A warrior! You aren't here for the trials, I assume, so I'll tell you the village is lovely this time of year, and that the Great Bear Spirit has opinions about strength you might enjoy." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "Bow and beast together! You aren't here for the trials, I'd guess, though you'd do better at some of them than my students, since you already know how to listen to a beast." },
        { id = "h_default", key = true,
          text = "I am Dendrite Starblaze, and I guide young druids through the Circle's first trials: the bear, the cleansing, the water. Each one teaches you something your trainer couldn't, as they taught me when Malfurion was still among us." },
        { id = "h_bear", tags = { "news" }, when = { questActive = TODO_QUEST("Great Bear Spirit") },
          text = "West along the mountains, you'll find the Great Bear Spirit, so listen to it. It doesn't say much, which makes what it says worth hearing." },
        { id = "h_bear_done", when = { questDone = TODO_QUEST("Great Bear Spirit"), maxLevel = 15 },
          text = "The Bear has seen you; I can tell by how you stand, rooted. Go back to your trainer now and claim what you've earned." },
        { id = "h_poison", when = { questActive = TODO_QUEST("Power over Poison") },
          text = "Poison is only nature turned the wrong way, so learn to turn it back. That's a druid's whole art, in small." },
        { id = "h_lake", tags = { "news" }, when = { questActive = TODO_QUEST("Trial of the Lake") },
          text = "The lake holds what you need. Dive, and keep diving until the water feels like a friend rather than a threat." },
        { id = "h_sealion", when = { questActive = TODO_QUEST("Trial of the Sea Lion") },
          text = "The pendant's two halves lie far from here, in deep water. Ask the folk of Moonglade where; our flight masters, Silva and Bunthen, know more than they let on." },
        { id = "h_aquatic", when = { questDone = TODO_QUEST("Aquatic Form") },
          text = "The sea's yours now, as much as the forest. Few druids feel at home in both, so try to be one of the few." },
        { id = "h_skyborne", when = { race = "Skyborne", class = "DRUID" },
          text = "A druid of the shen'dorei! There are few of you, I'm told, and you look to the winds before the moon, but the trials don't mind which. Balance is balance." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde. You aren't here for the trials, I suspect, so I'll tell you what I tell everyone: the village is lovely this time of year." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "My, you moved quietly! You aren't here for the trials, I take it, which is just as well, because the Great Bear Spirit finds sneaking rather rude." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "Ah, an arcanist. I'll tell you what I tell everyone who isn't a druid: the village is lovely this time of year, and please don't set any of it on fire." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "You've brought a smell of brimstone into Nighthaven. I'm obliged to be polite and I will be, but I'd be lying if I said the Circle's trials and your craft had anything in common." },
      },
      again = {
        { id = "h_again", text = "A student who asks nothing learns nothing, in my experience." },
        { id = "h_again2", text = "The trials will keep a moment longer. Ask." },
      },
      choices = {
        { text = "What are the trials for?", next = "trials" },
        { text = "Tell me about the trial of the water.", next = "water" },
        { text = "Why do young druids need a trial of cleansing at all?", next = "poison" },
        { text = "I'm no druid. May I watch the trials?", next = "nondruid", when = { ["not"] = { class = "DRUID" } } },
        { text = "I'll need to find the pendant halves somehow.", next = "pendant", when = { questActive = TODO_QUEST("Trial of the Sea Lion") } },
        { text = "My faith leans to the winds. Does that matter?", next = "winds", when = { race = "Skyborne", class = "DRUID" } },
        { text = "Hamuul taught me. Are the trials the same for tauren?", next = "tauren_dn", when = { race = "Tauren", class = "DRUID" } },
        { text = "Could a priest learn anything from the druids' trials?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Would the Great Bear Spirit really mind a little stealth?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Does the Circle really fear a mage's fire?", next = "xmage", when = { class = "MAGE" } },
        { text = "Is my craft really so unlike a druid's?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "What does the Great Bear Spirit say about strength?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Which trials would a hunter do well at?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "What are these trials you mentioned?", next = "xapala", when = { class = "PALADIN" } },
        { text = "How alike are shamans and druids, really?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "I've only just arrived. What happens now?", next = "d_first", when = { class = "DRUID", maxLevel = 12 } },
        { text = "The Great Bear asked about body and heart. I fumbled it.", next = "d_bh", when = { class = "DRUID", minLevel = 10, maxLevel = 16 } },
        { text = "The Great Cat Spirit wants to play. Is that a trick?", next = "d_cat", when = { class = "DRUID", minLevel = 18 } },
        { text = "I've finished your trials, Dendrite. What comes after?", next = "d_after", when = { class = "DRUID", minLevel = 20 } },
        { text = "Thank you, Dendrite.", next = "END" },
      },
    },
    trials = {
      big = true,
      lines = {
        { id = "t_default", text = "A druid who can wear a shape but doesn't understand it is just a person in a costume. The trials teach the understanding. The shapes come after." },
      },
      choices = {
        { text = "I understand.", next = "BACK", fx = { affinity = 2, learn = { "cenarion_circle" } } },
        { text = "The shapes seem like the fun part.", next = "fun" },
      },
    },
    fun = {
      lines = { { id = "f_default", text = "The fun part, and I'd never say otherwise. But a bear that doesn't know why it's a bear makes a very poor bear." } },
      choices = {
        { text = "Then the bear must be for something else.", next = "bear" },
        { text = "I'll take your word on bears.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    bear = {
      lines = {
        { id = "b_default", text = "Strength of body and strength of heart, as the Great Bear Spirit puts it, and the second matters more. A mother bear guarding her cubs isn't strong because she's large; she's strong because she will not move." },
      },
      choices = {
        { text = "I'll remember that.", next = "BACK", fx = { affinity = 2, trait = { brave = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    water = {
      lines = {
        { id = "w_default", text = "Two trials. First you dive Lake Elune'ara for a shrine bauble that crumbles if you dawdle, and carry it to the Shrine of Remulos, where Tajarri waits. Then you find the two halves of the Pendant of the Sea Lion and join them at the shrine." },
      },
      choices = {
        { text = "Tell me about the pendant in two halves.", next = "water2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    water2 = {
      lines = {
        { id = "w2_default", text = "One half holds the sea lion's agility and the other its endurance, and a druid in the water needs both in equal measure. Swim fast and tire early, and you drown; swim slow and never tire, and you never arrive." },
      },
      choices = {
        { text = "Balance again.", next = "BACK", fx = { affinity = 1, trait = { curious = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    poison = {
      lines = {
        { id = "p_default", text = "Cenarius gave us the power to purge poison with a word, and a gift that easy is easily misused. So we send our students to Auberdine's sick deer, or the Crossroads' sick gazelles, with nothing but salve and their own two hands." },
      },
      choices = {
        { text = "What was poisoning them?", next = "poison2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    poison2 = {
      lines = {
        { id = "p2_default", text = "Water, in both places: the falls of Cliffspring in Darkshore, and the pools atop Dreadmist Peak, which we think the Burning Blade fouled. Those animals are victims of a greater taint, and there are those in Darnassus who'd rather not see it." },
      },
      choices = {
        { text = "I'll keep my eyes open.", next = "BACK", reply = "Do, and send word if you find anything. The Circle in Darnassus may not listen, but I always will.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "If Darnassus won't look, I'll go and see for myself.", next = "BACK", reply = "Then go carefully, for those waters have poisoned stronger things than you. Bring back what you learn, if you can.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    nondruid = {
      lines = {
        { id = "n_default", text = "Watch, by all means, though most of the trials happen underwater or a long way off, so there isn't much to see. Moonglade welcomes anyone who respects nature, and our wardens will stop anyone who doesn't." },
      },
      choices = {
        { text = "I'll respect it.", next = "BACK", fx = { affinity = 1, standing = { nighthaven = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    pendant = {
      lines = {
        { id = "pe_default", text = "Ask Silva and Bunthen by the flight perches; between them they know where both halves were hidden. Then bring the halves back to the shrine and join them there, for they won't join anywhere else." },
      },
      choices = {
        { text = "I'll ask them.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    winds = {
      lines = {
        { id = "wi_default", text = "Not to me, and not to the Keeper, I think. The Circle has druids who pray to Elune and druids who pray to the Earth Mother, and the bears never seem to notice the difference." },
      },
      choices = {
        { text = "Good to know.", next = "BACK", fx = { affinity = 2 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "I've guided many young druids through their trials, and they ask me a great many things. Ask what you need." },
    },
    background = { { id = "tp_bg", text = "I'm the Circle's guide for young druids in Nighthaven, and I've watched more bears take their first clumsy steps than I can count." } },
    advice = { { id = "tp_ad", text = "Learn the lesson before you learn the spell. I once had a student turn into a bear before he knew why, and he spent a week in the Keeper's honey." } },
    cenarion_circle = { { id = "tp_circle", text = "Our order and our duty, and Nighthaven is its hearth." } },
    emerald_dream = {
      { id = "tp_emerald_dream", text = "Every young druid who comes here dreams green for the first time sooner or later. I tell them not to chase it, and to come back and tell me when it happens." },
      { id = "tp_emerald_dream2", when = { class = "DRUID" }, text = "You've felt the Dream already, haven't you, at the edge of sleep. Don't be frightened, and don't be greedy, and it'll show you more when you're ready." },
    },
    nordrassil = { { id = "tp_nordrassil", text = "Nordrassil is where our long lives come from, and every druid should see it once. Even the tauren ones go home quieter after." } },
    earth_mother = { { id = "tp_earth_mother", text = "The tauren druids here speak of the Earth Mother as we speak of Cenarius, and I've stopped thinking they mean different things. It's all the same green." } },
    timbermaw = { { id = "tp_timbermaw", text = "The young druids sometimes come through the Timbermaw tunnels and get chased out again. Be polite to the furbolgs, and bring something sweet." } },
    _none = { { id = "tp_none", text = "That's not my trial to teach, but Loganaar might know, or Rabine, who forgets nothing in all his long years." } },
  },
}

P:NPC {
  key = "loganaar", id = TODO_NPC("Loganaar"), name = "Loganaar",
  bible = "bibles/nighthaven.md", role = "trainer", tier = "service",
  prejudice = { { race = "Scourge", amount = 12, why = "a druid of balance who feels the Forsaken as a crack in the cycle of life and death" }, { class = "WARLOCK", amount = 10, why = "Druid of balance who sees the fel as hunger with no place on the scale at all." } },
  communities = { "nighthaven" }, temper = { "calm" }, values = { "balance", "kind" },
  notices = { "class", "lock_taint" },
  impression = {
    first = "Balance, he says, is something you carry, not somewhere you go.",
    third = "{name} met Loganaar, the calm druid trainer of Nighthaven, who teaches that balance begins within.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, my friend. The owls marked your coming before I did. Shall we see what the wild has left for you to learn?" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "I will teach you, because the Circle asks it of me. Whether you have earned more than that is another matter." },

    { id = "g_rep1", when = { rep = { faction = "Cenarion Circle", min = "Honored" } }, text = "The Circle counts you among its friends now. I am glad of it, and so, I think, are the owls." },
    { id = "g_dr_first", when = { class = "DRUID", maxLevel = 11 }, text = "You've come by the Circle's own road for the first time, I think, because you're still looking for the door you walked through. There isn't one, {g:brother|sister}, only the glade, so sit and let your feet catch up with you." },
    { id = "g_prejlock1", when = { class = "WARLOCK", prejudiced = true }, text = "There's no balance in the fel, only hunger, and you've chosen to feed it. I'll teach whoever comes, but I won't pretend I'm glad to see you." },
    { id = "g_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You've kept your hungry thing quiet in Nighthaven every time. I'm still watching the scale, but it hasn't tipped yet." },
    { id = "g_pj_dead", when = { race = "Scourge", prejudiced = true }, text = "One of the Forsaken, in Nighthaven. Honesty sits easier here than politeness, so I'll say it: everything that lives goes back to the soil, and you didn't, and I can't look at you without feeling the cycle has a crack in it." },
    { id = "g_pj_over", when = { race = "Scourge", prejudiced = "overcome" }, text = "I was unkind to you once, in my head if not aloud. I've thought about it since, and I think the crack in the cycle was never yours to mend, so sit, if you like." },
    { id = "g_calm", text = "Peace, friend. Even inside these stone walls it's there, if you stop long enough to find it." },
    { id = "g_druid", when = { class = "DRUID" }, text = "{g:Brother|Sister}, come in. If you're ready to learn, then I'm ready to teach." },
    { id = "g_initiate", when = { origin = "nightelf_druid_initiate" }, text = "Peace, initiate. You still move like someone half in the Dream, careful of a world that might change while you blink, and that's no bad thing, but sit, because Moonglade at least will stay put while you learn it." },
    { id = "g_away", when = { away = 14 }, text = "Peace, friend, and welcome back after {away}. I hope you found a little stillness on the road, because I suspect you needed it." },
    { id = "g_word_threat", when = { word = "intimidated" }, text = "I hear you frightened someone in the village. Fear is a storm that leaves the one who raised it shaking too, so sit a while and see whether that's true of you." },
  },

  notice = {
    { id = "n_not", cat = "class", when = { ["not"] = { class = "DRUID" } },
      text = "You're no druid, but sit if you like. The bench is free, and so is the birdsong." },
    { id = "n_lock_taint", cat = "lock_taint", when = { class = "WARLOCK", taint = { min = 30 } },
      text = "The scale tips green in you, warlock, further than your craft alone would tip it. Balance begins within, so I'd sit by the lake a while before you go back to Felwood." },
  },

  start = "hello",
  nodes = {
    d_road = {
      hub = true,
      lines = {
        { id = "dr_lgr_default", text = "The road's long, and every druid walks it differently, but it always comes back here, to this lake. Ask me about whatever stretch of it you're on, and I'll tell you what I packed for it." },
        { id = "dr_lgr_tauren", when = { race = "Tauren" }, text = "Hamuul sent you up the long road, I expect, and you'll have found the stretch from Thunder Bluff runs much like the one from Darnassus, only windier. Ask what you like, and I'll answer as I would any of my own." },
        { id = "dr_lgr_sky", when = { race = "Skyborne" }, text = "The shen'dorei have very few druids, so you'll have walked a lonelier road than most to reach my bench. Ask what you like, and I'll answer as I would anyone." },
      },
      again = {
        { id = "dr_lgr_again", text = "There's no hurry; the lake isn't going anywhere, and neither am I." },
        { id = "dr_lgr_again2", text = "Road questions are the ones I like best, because they change every time a druid comes back." },
      },
      choices = {
        { text = "Every druid keeps coming back to Moonglade, it seems.", next = "d_tele", when = { maxLevel = 19 } },
        { text = "The bear's shape feels heavy and slow on me.", next = "d_bear", when = { maxLevel = 19 } },
        { text = "Claws, for a druid of balance?", next = "d_cat", when = { minLevel = 20 } },
        { text = "Rebirth frightens me a little, Loganaar.", next = "d_rebirth", when = { minLevel = 20 } },
        { text = "With the travel shape, I hardly need the roads any more.", next = "d_travel", when = { minLevel = 30 } },
        { text = "The dire bear and Innervate. What do they teach?", next = "d_forty", when = { minLevel = 40 } },
        { text = "Some druids take the moonkin's shape. What do you think?", next = "d_moonkin", when = { minLevel = 40 } },
        { text = "The Circle seems split between Darnassus and Thunder Bluff.", next = "d_split", when = { minLevel = 20 } },
        { text = "Is it time for me to walk the Dream, Loganaar?", next = "d_sleep", when = { minLevel = 60 } },
        { text = "My elders say the Circle has gone soft, Loganaar.", next = "d_ne", when = { race = "NightElf" } },
        { text = "Some kaldorei still look at me like a guest.", next = "d_tau", when = { race = "Tauren" } },
        { text = "I pray to the winds. Am I truly a druid here?", next = "d_sky", when = { race = "Skyborne" } },
        { text = "Enough of the road for now, Loganaar.", next = "BACK" },
      },
    },
    d_tele = {
      big = true,
      lines = { { id = "dr_lgt_default", text = "This is where Malfurion first learned the craft from Cenarius, and every druid since has had to stand here at least once to be sure it was real. The Circle taught you Teleport: Moonglade so you'd never have an excuse to stay away. I've noticed that doesn't stop many from trying." } },
      choices = {
        { text = "Then I'll come home often, whatever the world asks.", next = "d_road", reply = "Good, and the lake will be glad of you every time. So will I, though I'll pretend I'm only glad of the company.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The world needs druids out there, not sitting by a lake.", next = "d_road", reply = "You'll be out there most of your days. But a druid who never comes home forgets what the fighting is for, and I've watched it happen to better druids than either of us.", fx = { align = { order = -1 } } },
        { text = "Cenarius taught Malfurion himself, here?", next = "d_tele2" },
        { text = "Back to the road.", next = "d_road" },
      },
    },
    d_tele2 = {
      lines = { { id = "dr_lgt2_default", text = "Here, in this very glade, before the Sundering, when the kaldorei had never heard the word druid and the Highborne thought the forest was furniture. Remulos was here too, though you'll have to ask him how much of it he remembers, because he only smiles whenever I do." } },
      choices = { { text = "Back to the road.", next = "d_road", fx = { learn = { "cenarion_circle" } } } },
    },
    d_bear = {
      big = true,
      lines = { { id = "dr_lgb_default", text = "It's meant to, at first, because the bear isn't a shape you wear so much as a weight you agree to carry for someone else. The Great Bear Spirit will have told you about the body and the heart, and the heaviness is the heart, so don't be in a hurry to be rid of it." } },
      choices = {
        { text = "Then I'll carry it, and stand where others can't.", next = "d_road", reply = "That's the bear's whole lesson, and you've said it better than most. Stand, then, and let the others get behind you.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'd rather be quick than heavy. The bear can wait.", next = "d_road", reply = "Many young druids say so, and most come back to the bear the first time a friend falls beside them. It'll still be there when you want it.", fx = { align = { honor = -1 } } },
        { text = "Did the bear feel heavy on you, at first?", next = "d_bear2" },
        { text = "Back to the road.", next = "d_road" },
      },
    },
    d_bear2 = {
      lines = { { id = "dr_lgb2_default", text = "Like wearing a wet cloak the size of a hillside, if I'm honest, and I fell over twice in front of Dendrite, who has never once let me forget it. It was a season before I stopped thinking about my feet and started thinking about who was behind me." } },
      choices = { { text = "Back to the road.", next = "d_road", fx = { trait = { witty = 1 } } } },
    },
    d_cat = {
      big = true,
      lines = { { id = "dr_lgc_default", text = "The cat isn't about killing, though it does that very well. It's patience of another kind: the stillness before the leap, the hunt that takes the weakest of the herd and leaves the rest stronger. A druid who learns the claws without the waiting has only learned half a cat." } },
      choices = {
        { text = "Then I'll learn the waiting before the claws.", next = "d_road", reply = "A cat the wild can trust is rarer than you'd think. Mind the waiting more than the claws, and the claws will take care of themselves.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Claws are claws. The wild won't care how patient I was.", next = "d_road", reply = "The wild cares a great deal, I promise you; it simply doesn't say so until it's too late. Watch a nightsaber hunt in Winterspring before you decide.", fx = { align = { order = -1 } } },
        { text = "Is there a spirit of the cat, as there is of the bear?", next = "d_cat2" },
        { text = "Back to the road.", next = "d_road" },
      },
    },
    d_cat2 = {
      lines = { { id = "dr_lgc2_default", text = "There is, in the south of the glade, where the long grass runs up to the cliffs, and Dendrite sends druids to it when their claws come in. The Great Cat Spirit is playful in a way the Bear never is, and it'll test you with a game, so don't be fooled into thinking the game doesn't matter." } },
      choices = { { text = "Back to the road.", next = "d_road" } },
    },
    d_rebirth = {
      big = true,
      lines = { { id = "dr_lgr2_default", text = "It should, a little, because it's the one gift Cenarius gave us that reaches past the edge of the cycle and pulls someone back across it. I use it when a life was taken before its season, never when its season was simply over, and I've had to learn the difference at a graveside more than once." } },
      choices = {
        { text = "Only when a life was stolen, then. I'll keep to that.", next = "d_road", reply = "Carry it well, and the cycle will forgive you the times you choose wrong, because at least you'll be choosing.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Nobody I love dies while I can bring them back.", next = "d_road", reply = "Some days that makes a good friend and a poor druid, and I can't tell you which matters more. Only listen to the ones who ask you not to.", fx = { align = { order = -1 } } },
        { text = "Have you ever refused to bring someone back?", next = "d_rebirth2" },
        { text = "Back to the road.", next = "d_road" },
      },
    },
    d_rebirth2 = {
      lines = { { id = "dr_lgr3_default", text = "Once, an old Sentinel in Ashenvale who asked me with her last breath to let her go to Elune. I did as she asked, and her daughter hasn't spoken to me since, and I still believe it was right, which is the hardest kind of right there is." } },
      choices = { { text = "Back to the road.", next = "d_road", fx = { trait = { kind = 1 } } } },
    },
    d_travel = {
      big = true,
      lines = { { id = "dr_lgtr_default", text = "You don't, and that's the danger of it, because a druid who never walks stops seeing what's passing by. The swift shape is a gift for the urgent days, when someone's waiting at the far end, and I'd ask you to walk the other days, so the land learns your feet." } },
      choices = {
        { text = "You're right. I'll walk when nothing's burning.", next = "d_road", reply = "Then the land will know you, and you'll know it, and that's worth more than any hour saved on the road.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Out there, something is always burning, Loganaar.", next = "d_road", reply = "Perhaps it is, for you, and I've been sitting by this lake a long while. Only promise me you'll stop and look about you sometimes.", fx = { align = { order = -1 } } },
        { text = "Where did the Circle learn such a swift shape?", next = "d_travel2" },
        { text = "Back to the road.", next = "d_road" },
      },
    },
    d_travel2 = {
      lines = { { id = "dr_lgtr2_default", text = "From watching, as every shape is learned. The plains cats of the Barrens run as though the ground were hurrying to meet them, and the druids who first wore their shape said it felt like being chased by joy, which is as good a description as I've heard." } },
      choices = { { text = "Back to the road.", next = "d_road" } },
    },
    d_forty = {
      big = true,
      lines = { { id = "dr_lgf_default", text = "The dire bear teaches that strength grows when it's needed and not before, and Innervate teaches the opposite lesson, that a druid can give away clarity of their own so someone else can keep going. Between them they're the two halves of being relied upon, and that's what you'll be from here on, whether you like it or not." } },
      choices = {
        { text = "Then let them rely on me. Someone has to stand there.", next = "d_road", reply = "Someone does, and it's harder than it sounds, because the ones who lean on you never see how tired you are. Come and sit here when you are.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll give to those who've earned it, not to anyone who asks.", next = "d_road", reply = "That's fair, and it'll keep you alive longer, I'll grant. But the ones who most need Innervate are rarely the ones who've earned it yet.", fx = { align = { honor = -1 } } },
        { text = "Where does the road lead after this?", next = "d_forty2" },
        { text = "Back to the road.", next = "d_road" },
      },
    },
    d_forty2 = {
      lines = { { id = "dr_lgf2_default", text = "Mostly to harder country: Felwood, where Golhine teaches beside the last clean moonwell at Talonbranch, and Silithus, where the Circle holds the desert's edge against the swarm. You'll train with whoever's nearest and come home here to rest, and that's how the Circle has always done it." } },
      choices = { { text = "Back to the road.", next = "d_road" } },
    },
    d_moonkin = {
      big = true,
      lines = { { id = "dr_lgm_default", text = "It's a strange shape and a beautiful one, half owl and half something older, and the druids who take it see further into the moon's light than I will. I think some take it because it's easier to stand back and call down the stars than stand in front with claws, and only you know which kind you are." } },
      choices = {
        { text = "I'd take it for the moon's sake, not to stand back.", next = "d_road", reply = "Then the moon will know it, and so will the moonkin of Darkshore, who are very particular about who borrows their shape.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Standing back is wise. Druids who stand in front die.", next = "d_road", reply = "Sometimes, and I've buried a few. I'll not argue with you, only ask you to remember who stood in front so you could stand back.", fx = { align = { light = -1 } } },
        { text = "Do the tauren take that shape too?", next = "d_moonkin2" },
        { text = "Back to the road.", next = "d_road" },
      },
    },
    d_moonkin2 = {
      lines = { { id = "dr_lgm2_default", text = "Some do, though they speak of Mu'sha, the Earth Mother's moon-eye, where we speak of Elune, and I've stopped thinking it matters. The moonkin don't ask whose goddess you pray to before they let you share their shape." } },
      choices = { { text = "Back to the road.", next = "d_road" } },
    },
    d_split = {
      big = true,
      lines = {
        { id = "dr_lgs_default", text = "It is split, and I won't pretend otherwise to you. Darnassus sends its druids to the Arch Druid's Enclave and Thunder Bluff sends its own to Hamuul Runetotem on the Elder Rise, and here in the glade they sit on the same benches because the Keeper insists, and some days that's all that holds it together." },
        { id = "dr_lgs_tauren", when = { race = "Tauren" }, text = "It is split, and you'll have felt it more than I have, I expect. Your people learn from Hamuul on the Elder Rise and mine from the Arch Druid in Darnassus, and the two of them don't write to each other unless the Keeper makes them, so this glade is the only place where the Circle is still one thing." },
      },
      choices = {
        { text = "One Circle, whatever the banners say. The Keeper's right.", next = "d_road", reply = "Sit on my bench any time, and on Hamuul's too, I suspect. It's the young who'll mend it, if anyone does.", fx = { affinity = 1, align = { order = -1 }, opinion = { druids = "balance" } } },
        { text = "Each people should lead its own druids. That's only natural.", next = "d_road", reply = "Perhaps it is, as herds keep to their own pastures. Only remember that the forest doesn't know which herd is grazing it.", fx = { align = { order = 1 }, opinion = { druids = "wary" } } },
        { text = "What do the tauren druids want from the Circle?", next = "d_split2" },
        { text = "Back to the road.", next = "d_road" },
      },
    },
    d_split2 = {
      lines = { { id = "dr_lgs2_default", text = "To learn, mostly, and to be left alone to do it, which is what most druids want. Cairne sent Hamuul to us asking for teaching and not for a seat at anyone's table, and Hamuul has never once asked for more than that, which is more than I can say for some of my own people." } },
      choices = { { text = "Back to the road.", next = "d_road", fx = { learn = { "cenarion_circle" } } } },
    },
    d_sleep = {
      big = true,
      lines = { { id = "dr_lgsl_default", text = "Not yet, I think, and perhaps not for a long while. The druids who sleep in the barrow dens beneath the hills walk the Dream for years at a time, as Malfurion does, and lately some of them have stayed under longer than they meant to and come back quieter than they went." } },
      choices = {
        { text = "When it calls, I'll go, whatever's troubling it.", next = "d_road", reply = "That's brave, and I won't stop you, but tell Rabine before you lie down, so someone knows where to look for you.", fx = { affinity = 1, align = { order = 1 }, learn = { "emerald_dream" } } },
        { text = "I'll stay awake. Someone must watch the waking world.", next = "d_road", reply = "Someone should, and I've chosen the same, most years. The Dream doesn't need every druid; the world needs some of us with our eyes open.", fx = { align = { order = -1 }, learn = { "emerald_dream" } } },
        { text = "Is Malfurion truly asleep in the barrow dens?", next = "d_sleep2" },
        { text = "Back to the road.", next = "d_road" },
      },
    },
    d_sleep2 = {
      lines = { { id = "dr_lgsl2_default", text = "His body rests there, in the deepest of the dens, and the Keeper's wardens guard it more closely than anything in Moonglade. Where the rest of him walks only the Dream knows, and the Dream has been keeping its own counsel lately." } },
      choices = { { text = "Back to the road.", next = "d_road" } },
    },
    d_ne = {
      big = true,
      lines = { { id = "dr_lgn_default", text = "They say it to me as well, every time I visit Darnassus, which is why I visit so rarely. They mean that the Circle teaches tauren and doesn't follow the Arch Druid's every word, and I've never thought either of those was softness." } },
      choices = {
        { text = "Our secrets should have stayed with our own people.", next = "d_road", reply = "Perhaps, if secrets kept the forest safe, but they never have. Ashenvale is felled every season whether the tauren know the bear's shape or not.", fx = { align = { order = 1 }, opinion = { druids = "wary" } } },
        { text = "Teaching the tauren was the wisest thing the Circle did.", next = "d_road", reply = "I'd stand by it before anyone. Say it in Darnassus, though, and mind the looks you get.", fx = { affinity = 1, align = { order = -1 }, opinion = { druids = "balance" } } },
        { text = "Back to the road.", next = "d_road" },
      },
    },
    d_tau = {
      big = true,
      lines = { { id = "dr_lgta_default", text = "Some will, for a few centuries yet, because ten thousand years of being the only druids in the world makes a people slow to share a bench. You came asking to learn, and you've listened better than half my own students, and the Keeper sees it even when the elders don't." } },
      choices = {
        { text = "Then I'll earn my place, however long they take.", next = "d_road", reply = "You've earned it already, but I know that's not what you meant. Earn it twice, then, and make them ashamed of the first time.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "The Earth Mother taught us before any elf did.", next = "d_road", reply = "She did, in her way. Only don't let it harden you, because hardness is the very thing they're waiting to see.", fx = { align = { honor = -1 } } },
        { text = "Did the kaldorei truly not want to teach us?", next = "d_tau2" },
        { text = "Back to the road.", next = "d_road" },
      },
    },
    d_tau2 = {
      lines = { { id = "dr_lgta2_default", text = "Some didn't, and the Arch Druid spoke against it, but the Keeper taught your people anyway, because he said they'd been listening to the land for ages without anyone teaching them. That's the story as I heard it in this glade, and I've never had reason to doubt it." } },
      choices = { { text = "Back to the road.", next = "d_road" } },
    },
    d_sky = {
      big = true,
      lines = { { id = "dr_lgsk_default", text = "You are, and nobody here will tell you otherwise. The Circle has druids who pray to Elune and druids who pray to the Earth Mother, and the winds are as good a place as any to hang your faith, so long as you listen to the ground as well as the sky." } },
      choices = {
        { text = "Then I'll learn to listen to both, ground and sky.", next = "d_road", reply = "Most of us only ever learned to listen down, so you'll make a better druid than we did. Come and tell me what the sky says.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The winds are enough for me, Loganaar.", next = "d_road", reply = "They may be, for now. But bears don't fly, and sooner or later you'll want to know what the ground is saying under your paws.", fx = { align = { order = -1 } } },
        { text = "Back to the road.", next = "d_road" },
      },
    },
    pj_logan = {
      lines = { { id = "pj_logan_default", text = "Do I? Then I'm worse at hiding it than I'd hoped. Balance means a thing is born, lives and goes back to the earth, and a druid feels it go back, but with you I feel nothing go anywhere, and that frightens me more than any beast." } },
      choices = {
        { text = "Is it me you fear, or what was done to me?", next = "pj_logan2" },
        { text = "Then teach me what the cycle asks of the dead.", next = "BACK", reply = "That's a brave request, and I'm not sure I know the answer. But I'll try, if you're willing to sit with me a while.", fx = { align = { order = 1 } } },
        { text = "The cycle broke. I'll make my own way outside it.", next = "BACK", reply = "Then I hope your way is kind to you. The cycle doesn't hate you, only misses you, I think.", fx = { align = { order = -1 } } },
        { text = "I don't blame you. I flinch at mirrors myself.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    pj_logan2 = {
      lines = { { id = "pj_logan2_default", text = "What was done to you, I think, though the two are hard to pull apart from where I sit. The plague was made by someone, and someone meant it, and I suppose I look at you and see their work instead of your face." } },
      choices = {
        { text = "My face is the one you'll be dealing with, druid.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "It means knowing when to be the storm and when to be the still water, and accepting that you won't always choose right. You shamans speak to the elements, and we become a part of them, but both of us have to listen far more than we speak, and that's the hardest lesson there is." } },
      choices = {
        { text = "Listening first is the shaman's way too. I agree.", next = "BACK", reply = "Then our paths meet there. Come and sit by the lake some evening, and we'll see which of us can stay quiet longer.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The elements answer strength, not patience.", next = "BACK", reply = "Sometimes, but even strength has to know when to wait. The storm that never rests blows itself out.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Balance is something you carry, and a man who's sure of everything carries it all on one side. I don't ask you to doubt your Light, only to wonder now and then whether the moon and the spirits see something it doesn't. That wondering is what keeps a person upright." } },
      choices = {
        { text = "There's wisdom in that. I'll keep some room for doubt.", next = "BACK", reply = "Thank you, and I don't think your Light will be any weaker for a little room. The best paladins I've known could laugh at themselves.", fx = { align = { order = -1 } } },
        { text = "My faith is my balance. I need nothing more.", next = "BACK", reply = "Then it's a steady faith, and I hope it holds. Only remember, the heaviest stone tips the scale in the end.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "The same way a druid does, by knowing when to fight and when not to, and most warriors only practise the first half. Sit a while in the glade, and you'll find the second half is harder, and worth more." } },
      choices = {
        { text = "Then I'll practise the second half. Knowing when to stop matters.", next = "BACK", reply = "Rare, for a warrior. Start here, on the bench, and see how long you last.", fx = { align = { order = 1 } } },
        { text = "My balance is in the fight. Stillness is for druids.", next = "BACK", reply = "For some, perhaps, and you may be one of them. But even the bear sleeps through winter.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, Loganaar.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Closer than either will admit, because both of us listen to the wild and take only what it gives. The difference is that a druid becomes the beast and a hunter walks beside it, and I've never been sure which is harder." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "More than either will admit, and {pet} seems to know it, the way it settles here. Beasts always do in Moonglade, as if they know how close the grove sits to the Dream." },
      },
      choices = {
        { text = "A hunter keeps the beast and the wild in balance. That's the way.", next = "BACK", reply = "There's room on my bench for you and your beast whenever you pass this way.", fx = { align = { order = 1 } } },
        { text = "I take what the wild gives, and sometimes more. That's the hunt.", next = "BACK", reply = "Sometimes more is how the wild grows thin, hunter. I'd ask you to watch the herds before you take.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    darnassus_lg = {
      lines = {
        { id = "dlg_default", text = "The Archdruid does, I know, and he says it loudly enough to be heard from here. I came to Moonglade because I wanted to teach where the Circle is whole, Horde and Alliance both, and if that makes me a fool then I'm a contented one." },
      },
      choices = {
        { text = "Fandral built our home. He's earned his say.", next = "BACK", reply = "He did, and I'll not take that from him. But a home can be built by one hand and kept by many.", fx = { align = { order = 1 } } },
        { text = "The Circle should be whole. You're right.", next = "BACK", reply = "Thank you. I'll keep teaching tauren and kaldorei side by side for as long as the Keeper lets me, and he shows no sign of stopping me.", fx = { align = { order = -1 }, affinity = 2 } },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Well enough, since the night needs its dark as surely as its moon. It's only when a healer forgets that shadow is half of a whole and starts treating it as the whole that the scale tips, and I've seen it tip in priests and druids alike." } },
      choices = {
        { text = "Then I'll mind the other half, and not let it tip.", next = "BACK", reply = "I'm glad. Your night will be the better for it, and that's all I ask of any healer.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Let it tip, then. Shadow gets results.", next = "BACK", reply = "Results, yes, but at what cost to you? I've seen healers who tipped and never came back up.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "You can try, and few rogues ever do. Your craft is always leaning one way or another, toward the knife in the dark or away from it, and balance is learning when to stop leaning." } },
      choices = {
        { text = "Then I'll learn to sit still, at least here.", next = "BACK", reply = "That's a start, and a good one. Most rogues I've taught couldn't sit through a single verse of birdsong.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Leaning keeps me alive. Balance can wait.", next = "BACK", reply = "It may, and I won't pretend otherwise. But balance doesn't wait forever, rogue.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "By remembering that the arcane isn't the whole world, only a very loud part of it. The Highborne forgot that and the sea took their cities, so I'd say a quiet hour by the lake is worth more to you than another tome." } },
      choices = {
        { text = "Then I'll take the quiet hour and set down the tome.", next = "BACK", reply = "The lake is a patient teacher, and quieter than any library. Go on, then.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The tome teaches more than any lake, Loganaar.", next = "BACK", reply = "It teaches much, I'm sure, but not everything. The Highborne read all their tomes and drowned anyway.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Perhaps, if the one carrying it is honest about the weight on the scale. Most aren't, and that's how a little fel in a satchel becomes a forest like Felwood, one excuse at a time." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Perhaps, if the warlock is honest about the weight on the scale, and the creature at your side is a heavy weight indeed. Most aren't honest about it, and that's how a little fel in a satchel becomes a forest like Felwood, one excuse at a time." },
      },
      choices = {
        { text = "Then I'll be honest about the weight I carry.", next = "BACK", reply = "Honesty like that is rare, and it earns you a place on my bench. I'll ask after that weight now and then, and I'll expect a true answer.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Balance is for druids. I carry what I must.", next = "BACK", reply = "Everyone carries something, and I'll not argue that. Only be careful how much.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    dd_aquatic = {
      lines = {
        { id = "dda_default", text = "It should, for a while. Each shape asks you to forget a little of yourself and remember a little of the beast, and the water asks more than most because it does not hold you up the way the ground does. Swim in Lake Elune'ara until it feels like breathing." },
      },
      choices = {
        { text = "I'll practise in the lake.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind, Loganaar.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dr_lg_bear", when = { class = "DRUID", minLevel = 10, maxLevel = 13 },
          text = "Dendrite will have sent you west to the Great Bear Spirit by now, or he's about to. Listen more than you speak up there, because the Bear says very little and means all of it." },
        { id = "dr_lg_cat", when = { class = "DRUID", minLevel = 20, maxLevel = 25 },
          text = "You've the look of someone ready for the cat's shape, and for Rebirth too, which is the heavier of the two lessons, though nobody believes me until they've used it." },
        { id = "dr_lg_travel", when = { class = "DRUID", minLevel = 30, maxLevel = 34 },
          text = "You'll be wanting the travel shape now, the swift one, and I'll teach it gladly, though I warn every druid that the road is the part of the journey that does the teaching." },
        { id = "dr_lg_forty", when = { class = "DRUID", minLevel = 40, maxLevel = 45 },
          text = "You'll be ready for the dire bear and for Innervate, I think, and some druids your age take the moonkin's shape as well. I'll tell you what I think of that, if you ask me, and probably even if you don't." },
        { id = "dr_lg_sixty", when = { class = "DRUID", minLevel = 60 },
          text = "You've learned everything I have to teach, and more than I ever learned myself. Sit anyway, because a druid at the end of the trainer's road is exactly the druid who most needs to remember how to sit." },
        { id = "h_dd_aquatic", tags = { "news" }, when = { questDone = TODO_QUEST("Aquatic Form") }, text = "Dendrite tells me you passed the trials of the lake and the sea lion, and that you take the seal's shape now. I remember the first time I swam as one, and I came up laughing like a cub." },
        { id = "h_shamancl", when = { class = "SHAMAN" },
          text = "You know balance better than most, shaman, because the elements are never still, and a shaman who tries to make them so soon learns how foolish that is." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "Welcome, paladin. You carry heavy armour and heavier certainty, and I'd wager the certainty weighs more, so sit a while, if you'd like to set it down." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "A warrior, in Nighthaven. You carry your balance in your shoulders, I see, which is good for a shield and poor for sitting still." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "Sit a moment, hunter. You carry your balance between you and your beast, I think, and that's a wise way to carry it." },
        { id = "h_default", text = "I am Loganaar, and I train the druids who find their way to Nighthaven. Balance isn't somewhere you go but something you carry, as Cenarius taught us, and I help you pack." },
        { id = "h_dream", when = { minLevel = 20, class = "DRUID" },
          text = "One day the Dream will call you, and you'll sleep a long while among the purest of things. Learn all you can awake, first." },
        { id = "h_tea", when = { metBefore = true }, text = "Sit, if you have a moment, not for training but only to sit. Most druids forget to, and it shows in their bears." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde, in Nighthaven. Balance is something you carry, priest, and yours looks heavier than most, so sit, if you'd like to set it down for a moment." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "You came in so softly. You carry your balance on the balls of your feet, I see, which is good for a quick exit and poor for sitting still." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "The grove stirred when you came in. You carry power enough that the grove can feel it, and power is the heaviest thing there is to keep in balance." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "I keep the balance, and the fel has no place on the scale at all. Speak your business, and keep your servant out of the glade." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "Back again, and the scale still steady. All right; what can I do for you?" },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "Balance is something you carry, and yours has something heavy and hungry sitting on one side of the scale, so I'd guess it's hard going." },
      },
      again = {
        { id = "h_again", text = "Something more? There's no hurry in Nighthaven, whatever they tell you in the cities." },
        { id = "h_again2", text = "I've packed a great many druids' questions, and there's always room for another." },
      },
      choices = {
        { text = "The sea lion's shape still feels strange to me.", next = "dd_aquatic", when = { questDone = TODO_QUEST("Aquatic Form") } },
        { text = "What brought you to Nighthaven?", next = "why" },
        { text = "Train me.", next = "BUSINESS", when = { class = "DRUID" } },
        { text = "Balance seems hard to find these days.", next = "balance" },
        { text = "Do you trust the tauren more than our allies?", next = "kin" },
        { text = "Narianna says the Circle gives its secrets to the Horde.", next = "kin_narianna", when = { heardLine = "narianna.ci_default" } },
        { text = "In Darnassus they call Moonglade's druids fools.", next = "darnassus_lg", when = { race = "NightElf", class = "DRUID" } },
        { text = "Can a priest of shadow keep the balance?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Could someone like me find balance just by sitting still?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "How does a mage keep that much power in balance?", next = "xmage", when = { class = "MAGE" } },
        { text = "Can someone like me ever truly be in balance?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "How does a warrior keep balance, then?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Do hunters and druids share any of the same wisdom?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Why would I want to set my certainty down?", next = "xapala", when = { class = "PALADIN" } },
        { text = "What does balance mean to a druid?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "You flinch when you look at me, druid.", next = "pj_logan", when = { race = "Scourge", prejudiced = true } },
        { text = "Tell me about the druid's road, Loganaar.", next = "d_road", when = { class = "DRUID" } },
        { text = "Farewell.", next = "END" },
      },
    },
    kin = {
      big = true,
      lines = {
        { id = "kin_default", key = true,
          text = "Trust is a large word, but I'll tell you honestly which I'd sooner sit with. A tauren druid comes to Nighthaven to listen, and a human envoy comes to ask how much timber Ashenvale can spare for Theramore's walls, and I know which of the two has learned anything about balance." },
        { id = "kin_human", when = { race = "Human" },
          text = "I'll answer honestly, since you've asked it honestly. The tauren listen to the land before they build on it, and your people build first and listen afterwards, if at all, so yes, I'm easier on a bench beside a tauren." },
        { id = "kin_tauren", when = { race = "Tauren" },
          text = "Between us, yes, and I'd say it in Darnassus if anyone there asked me. Your people came to the Circle asking to learn, which no other people has done in ten thousand years, and that has earned you a bench beside me." },
        { id = "kin_gnome", when = { race = { "Gnome", "Dwarf" } },
          text = "I'll be honest, since honesty sits easier here than politeness. The tauren learned the land by walking it for a thousand generations, and your people learned it by tunnelling under it, and I'm easier on a bench beside the ones who walked." },
      },
      choices = {
        { text = "What have the humans done to earn that?", next = "kin_why" },
        { text = "The tauren listen. Allies should be chosen by heart, not banner.", next = "BACK",
          reply = "That's the whole of the Circle in one sentence, and I wish I'd said it so neatly. The banners change; the forest doesn't.",
          fx = { affinity = 1, align = { order = -1 }, opinion = { tauren = "kin" } } },
        { text = "The humans bled with us at Hyjal. The tauren are still Horde.", next = "BACK",
          reply = "They did bleed with us, and I honour them for it, though Cairne's braves bled on that mountain too. I'll grant that a druid of balance ought to weigh both, and I may have let my bench decide for me.",
          fx = { align = { order = 1 }, opinion = { alliance = "loyal" } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    kin_why = {
      lines = {
        { id = "kw_default", text = "Nothing cruel, only hurried. They live a single breath, so they fell a grove to build a keep and never stay long enough to see what the hillside does without it, and the next generation builds again on the mud." },
      },
      choices = {
        { text = "That's harsh, for a druid of balance.", next = "kin_harsh" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    kin_harsh = {
      lines = {
        { id = "kh_default", text = "Harsh, and you're right to say it. I'm old enough to remember that my own people burned the world for the Highborne's pride, and the humans have never done anything half so foolish, so perhaps I should sit with one of them before I judge." },
      },
      choices = {
        { text = "Perhaps you should.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    kin_narianna = {
      lines = {
        { id = "kn_default", text = "She does, and she has every right; she stood two hundred years in Ashenvale while I sat by this lake. But I'd rather teach a tauren to feel what an axe does to a forest than leave the Horde with nobody who knows it." },
      },
      choices = {
        { text = "You're planting seeds in the Horde, then.", next = "BACK",
          reply = "Seeds, yes, and they're slow, and some will never come up. The Circle has always been patient with seeds.",
          fx = { align = { light = 1 } } },
        { text = "And while they grow, Ashenvale burns.", next = "BACK",
          reply = "Burns, yes, and I'll not pretend otherwise to someone who's seen it. I've no better answer than seeds, and I've looked for one.",
          fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    balance = {
      lines = { { id = "b_default", text = "Look inward before you look outward. Most of what's out of balance in the world started out of balance in someone." } },
      choices = { { text = "Thank you.", next = "END", fx = { affinity = 1 } } },
    },
    why = {
      lines = {
        { id = "w_quiet", text = "The stillness. Everywhere else the world kept asking something of me, but here it only asks that I listen, and my old knees are grateful for the rest." },
      },
      choices = { { text = "I'll try to listen.", next = "END", fx = { affinity = 2, trait = { patient = 1 } } } },
    },
  },

  topics = {
    druids = { { id = "tp_dr_druids", text = "Druids are people who agreed to carry a little of the wild about with them, and to set it down gently when they're done. Most of us are better at the first half than the second." } },
    knows = {
      { id = "tp_knows", text = "Balance comes from knowing a little of everything. Ask, and I'll share what I've learned." },
    },
    cenarion_circle = { { id = "tp_circle", text = "Home, for those of us who've no other, and for some who have." } },
    emerald_dream = { { id = "tp_emerald_dream", text = "The Dream is stillness itself, and that's why the young druids find it so hard to reach. They try too hard, and it slips away from them." } },
    tauren = { { id = "tp_tauren", text = "They came to the Circle asking to learn, and they listen better than most of my own people. I'd sooner share a bench with a tauren than with most envoys.", next = "kin" } },
    earth_mother = { { id = "tp_earth_mother", text = "The tauren call her the Earth Mother, and the way they speak of her has taught me more of stillness than many a druid has. Peace, friend, by any name." } },
    elune = { { id = "tp_elune", text = "Elune's moon over the lake is the best teacher of stillness I know. Sit, and watch it, and let it teach you." } },
    nordrassil = { { id = "tp_nordrassil", text = "Nordrassil's roots go deeper than any of us can feel, and I find that comforting. Some things are steady whatever happens." } },
    _none = { { id = "tp_none", text = "Ask Rabine. He keeps a ledger of everything, including, I suspect, how often I nap." } },
  },
}

P:NPC {
  key = "great_bear", id = TODO_NPC("Great Bear Spirit"), name = "Great Bear Spirit",
  bible = "bibles/nighthaven.md", role = "questgiver", tier = "quest",
  communities = { "nighthaven" }, temper = { "patient" }, values = { "strength", "patience" },
  spiritSensitive = true,
  notices = { "form", "lock_shadow" },
  impression = {
    first = "It says strength that cannot wait is only noise.",
    third = "{name} sat before the Great Bear Spirit in Moonglade, an ancient presence that teaches patience as the root of strength.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "The great bear's eyes soften as you approach. You return, little one, it rumbles, and the mountain is glad of your strength." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "The great bear watches you without moving. You return, little one, and I have not yet seen whether you can wait." },
    { id = "g_calm", text = "The great bear looks at you, calm and unhurried. Its voice, when it comes, is in your chest more than your ears." },
  },

  notice = {
    { id = "n_bear", cat = "form", place = "replace", when = { form = "bear" },
      text = "The spirit's gaze softens. You wear its shape, and it seems to know you, the way kin know kin." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The grass grew still when you came, little one, and the moonwell's surface does not show your face. The bear notices such things and waits, so sit, and we will see whether your shadow can learn patience too." },
  },

  start = "hello",
  nodes = {
    d_test = {
      lines = { { id = "dr_gbt_default", text = "The bear is quiet a long while, and then the voice comes up through the ground. A wolf comes for the cubs, little one, and the mother bear stands. Tell me, does she stand because she is strong, or is she strong because she stands?" } },
      choices = {
        { text = "She is strong because she stands. The heart moves first.", next = "d_test2" },
        { text = "She stands because she is strong. A weak bear would flee.", next = "d_test_body" },
        { text = "(Say nothing, and think on it.)", next = "d_test_quiet" },
      },
    },
    d_test_body = {
      lines = { { id = "dr_gbtb_default", text = "The bear rumbles, not unkindly. Then why do strong bears flee, little one, and why have I seen a thin old sow stand before a pack that could have eaten her twice over? Think again, and answer again." } },
      choices = {
        { text = "Then she is strong because she stands.", next = "d_test2" },
        { text = "(Bow your head and listen.)", next = "d_test2", fx = { trait = { patient = 1 } } },
      },
    },
    d_test_quiet = {
      lines = { { id = "dr_gbtq_default", text = "The bear waits with you, and the grass grows a little, and the moon moves along the ridge. Silence is a fair beginning, little one, but the Bear has asked, and so you must answer." } },
      choices = {
        { text = "She is strong because she stands.", next = "d_test2" },
        { text = "She stands because she is strong.", next = "d_test_body" },
      },
    },
    d_test2 = {
      lines = { { id = "dr_gbt2_default", text = "The bear's breath stirs the grass, and you think it is pleased. Yes, little one, and now the harder half: the wolf is gone, and the cubs are hungry, and the river is far. The heart alone will not carry them there, so what will?" } },
      choices = {
        { text = "The body: power and swiftness, kept ready for the need.", next = "d_pass" },
        { text = "Other bears. A mother alone can't carry everything.", next = "d_pass_kin" },
      },
    },
    d_pass = {
      big = true,
      lines = { { id = "dr_gbp_default", text = "Both halves, little one, and that is all the Bear ever teaches: a heart that knows why, and a body ready when it is called. Go home, and when your strength is tested, as it will be, remember which half moved first." } },
      choices = {
        { text = "I'll stand first, and find the strength after.", next = "BACK", reply = "Good. That is the mother bear's way, and the Circle has need of it, little one.", fx = { affinity = 2, align = { honor = 1 }, standing = { nighthaven = 1 } } },
        { text = "I'll make myself strong first, so I never need wonder.", next = "BACK", reply = "That is the elder bear's way, slow and sure, and it is not wrong, only lonelier. The Bear has walked both, little one.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "(Bow, and let the lesson settle.)", next = "BACK", fx = { affinity = 1 } },
      },
    },
    d_pass_kin = {
      lines = { { id = "dr_gbpk_default", text = "The bear's eyes half close, and something like a laugh moves in its great chest. That is not the answer the Bear asked for, little one, and it is a better one, for the Circle is many bears, and the strongest of them knows when to call the others." } },
      choices = {
        { text = "Then what of the body, great one?", next = "d_pass" },
        { text = "(Bow, and rise.)", next = "BACK", fx = { affinity = 2, learn = { "cenarion_circle" } } },
      },
    },
    d_dire = {
      big = true,
      lines = { { id = "dr_gbd_default", text = "The bear looks at you a long time. The shape grows because the need grew, little one, not because you did, so wear it as long as the need lasts and no longer, and it will always be mine and yours both." } },
      choices = {
        { text = "Then I'll set it down whenever the need has passed.", next = "BACK", reply = "The bear settles, content. Few remember to set it down, little one, so remember it for the others.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Some needs never pass, spirit. I'll keep it on.", next = "BACK", reply = "*a long, rumbling breath* Old bears tire too, little one, and the Bear will be here on the mountain when you need to sleep.", fx = { align = { order = -1 } } },
        { text = "(Sit with the spirit a while.)", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "That you hear the earth and the wind and do not always answer them. That is good, little one, because the one who answers every whisper is pulled in every direction, and the bear has seen many shamans grow thin from trying to please all of them at once." } },
      choices = {
        { text = "I'll choose which voices to answer, as you say.", next = "BACK", reply = "Good. The world will grow quieter around you, little one, and you will hear the voices that matter.", fx = { align = { order = -1 } } },
        { text = "The spirits deserve an answer, every one of them.", next = "BACK", reply = "Every wind, every voice? You will be pulled in every direction, little one, and you will tire. Even the mountain does not answer every wind.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Strength that waits. A bear does not charge at every noise in the woods; it waits, and it watches, and it rises only when it must. Your armour is strong, little one, but if you charge at every shadow, you will grow tired before the true enemy comes." } },
      choices = {
        { text = "I'll learn to wait, Great Bear. That is wisdom.", next = "BACK", reply = "It is. Sit with that word a while, little one, the way a bear sits with the winter.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Waiting lets evil grow. I'll strike when I see it.", next = "BACK", reply = "Sometimes it does, and the bear rises then. But the one who strikes at every shadow strikes his friends as well.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "It knows what all beasts know, little one, that the wild was here before the hunter and will be here after. A hunter who forgets that hunts poorly, and a hunter who remembers it hunts as the bear does, slowly and only for need." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "{pet} knows me, as all beasts remember the old spirits, and it sits easy before me as few mortals do. It does not hurry, little one, so learn from it." },
      },
      choices = {
        { text = "Then I'll hunt only for need, as the bear does.", next = "BACK", reply = "As the bear does. The wild will feed you gladly, little one. That is the old way.", fx = { align = { light = 1 } } },
        { text = "The wild doesn't care why I hunt. I'll hunt as I please.", next = "BACK", reply = "The wild does not care, little one, but it remembers. Those who forget it grow hungry in the end.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    warrior_gb = {
      lines = {
        { id = "wgb_default", text = "Strength. You use the word as if it were a weapon, little one, but the bear's strength is mostly standing still, and sleeping through winters, and not being moved. Can a warrior stand still?" },
      },
      choices = {
        { text = "When it matters, I won't be moved.", next = "BACK", reply = "*the great head dips, slow as a season* Nearer the bear than you know, little one.", fx = { align = { order = 1 }, affinity = 2 } },
        { text = "A warrior who stands still dies.", next = "BACK", reply = "Some do, little one, and some live because they did. Learn which is which, and you will be wiser than most.", fx = { align = { order = -1 } } },
        { text = "(Sit quietly with the spirit.)", next = "sit" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "The strength to stand between the wounded and what would finish them, and not be moved. A mother bear does not ask whether her cub deserves protecting, and a true healer does not ask it of the wounded either." } },
      choices = {
        { text = "Then I'll heal without asking who deserves it.", next = "BACK", reply = "The mother bear's strength is yours, and there is none greater in these hills.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Some don't deserve healing. I choose who I save.", next = "BACK", reply = "You may, little one, and the bear will not stop you. But the mother bear would never choose.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "When there is something behind you that cannot run, and nowhere left for it to go. Stealth serves you well in the forest, but a day will come when hiding is not enough, and you must decide what you are willing to stand for." } },
      choices = {
        { text = "Then I'll stand when it matters, spirit.", next = "BACK", reply = "When that day comes, little one, you will not stand alone. The bear remembers who sat with it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Standing is for bears. I'll find another way.", next = "BACK", reply = "Perhaps you will, little one, and perhaps there will be none. Remember the bear when you find yourself cornered.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "That power used in haste is only noise, as loud and as quickly gone. The Highborne were quick and clever and very sure of themselves, and the bear watched them drown, and slept, and woke, and is here still." } },
      choices = {
        { text = "Patience, then. I'll learn to wait before I strike.", next = "BACK", reply = "Good. The bear has watched many quick mages, little one, and few of them grew old.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Haste wins battles, spirit. Patience loses them.", next = "BACK", reply = "Some battles, little one, and some are lost by it. The Highborne were very quick.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "A demon is all hunger and no patience. The bear has outwaited many hungry things. The fel you carry will ask and ask of you, little one, and the strength the bear teaches is the strength to answer no." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "A demon is all hunger and no patience, and the bear has outwaited many hungry things, like the one that sits beside you now. It asks and asks of you, little one; I can see it asking even as we speak. The strength the bear teaches is the strength to answer no." },
      },
      choices = {
        { text = "Then I'll learn to tell it no, and mean it.", next = "BACK", reply = "Stronger than what you carry, then. The bear says no to hunger every winter, little one, and wakes thinner, and wiser.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "It asks. I answer as I please, and sometimes I make it beg.", next = "BACK", reply = "For now, little one, and the bear hopes it stays so. Hungry things are patient in their own way.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dr_gb_heart", tags = { "news" }, when = { questActive = TODO_QUEST("Body and Heart") },
          text = "You went home and came back with the question still in you, little one. Good, for the Bear's question is meant to be carried, not answered once and set down." },
        { id = "dr_gb_dire", when = { class = "DRUID", minLevel = 40 },
          text = "You are larger in my shape now, little one, and heavier, and you carry it as though you have stood in front of something terrible. The bear knows; the bear always knows." },
        { id = "h_shamancl", when = { class = "SHAMAN" },
          text = "One who speaks with the spirits sits before the bear. The spirits know me, little one, and they whisper that you listen well, which is rarer than you think." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "One in bright armour sits before the bear. You have strength, little one, and you wear it outside, where all can see, and the bear wonders whether you also wear it inside." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "One who walks with a beast comes before me. Your companion knows me, little one, though you do not, for all beasts remember the old spirits." },
        { id = "h_default", text = "Old as the hills you walked to reach me, I am, and I do not hurry. Sit, and when you are still, I will speak." },
        { id = "h_quest", tags = { "news" }, when = { questActive = TODO_QUEST("Great Bear Spirit") },
          text = "You come to learn the bear, so learn this first: strength that cannot wait is not strength. It is only noise." },
        { id = "h_not", when = { ["not"] = { class = "DRUID" } },
          text = "Not of the Circle, this one. Still, you came all this way to sit with an old bear. There is some wisdom in that." },
        { id = "h_return", when = { metBefore = true }, text = "You came back, and most do not. They think one visit is a lesson learned, when it is only a lesson begun." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A healer of the Horde sits before me. You have tended wounds, little one, and the bear understands that sort of strength." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "One who walks softly comes before me. The bear walks softly too, little one, but only until it needs to stand." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "A wielder of the old fire comes before me. Your power is quick, little one, and the bear is slow, yet the bear has outlived every mage who thought that mattered." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "One who carries a hungry thing comes before me. The bear smells it on you, little one, sour and restless, and the bear is not afraid of it." },
      },
      again = {
        { id = "h_again", text = "The bear settles again, watching you with calm, unhurried eyes, and waits for you to speak." },
        { id = "h_again2", text = "The spirit's breath stirs the grass. There is more, if you are still enough to ask." },
      },
      choices = {
        { text = "What does the bear teach?", next = "teach" },
        { text = "You must stand for something, spirit.", next = "represent" },
        { text = "I seek your blessing, to learn the way of the Claw.", next = "blessing", when = { class = "DRUID" } },
        { text = "I'm a priest. I came to pray where it's quiet.", next = "pray", when = { class = "PRIEST" } },
        { text = "(Sit quietly a while.)", next = "sit", fx = { affinity = 2 } },
        { text = "I'm a warrior. I came to learn strength, not shapes.", next = "warrior_gb", when = { class = "WARRIOR" } },
        { text = "What strength does the bear see in a healer?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "When should a quiet walker choose to stand?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "What can a slow bear teach a mage?", next = "xmage", when = { class = "MAGE" } },
        { text = "Doesn't the bear fear what I carry?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Does my beast know you?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "What does the Great Bear mean by strength inside?", next = "xapala", when = { class = "PALADIN" } },
        { text = "What do the spirits say of me?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Test me, Great Bear. Do I understand body and heart?", next = "d_test", when = { class = "DRUID" } },
        { text = "I wear your shape larger now. Is it still yours?", next = "d_dire", when = { class = "DRUID", minLevel = 40 } },
        { text = "(Rise and leave the spirit in peace.)", next = "END" },
      },
    },
    teach = {
      big = true,
      lines = {
        { id = "t_default", text = "To endure, and to protect what stands behind you, and to sleep when the world is cold and wake when it is ready. Most of what is worth doing is waiting well." },
      },
      choices = {
        { text = "Teach me the strength of the body.", next = "body" },
        { text = "Teach me the strength of the heart.", next = "heart" },
        { text = "I'll remember.", next = "BACK", fx = { affinity = 2, trait = { cautious = 1 } } },
      },
    },
    represent = {
      lines = {
        { id = "r_default", text = "The strength that holds up a young druid, and the strength under the feet of an old one. I have been part of this world for as long as there has been a world to be part of." },
      },
      choices = {
        { text = "Then teach me what you can.", next = "teach" },
        { text = "(Bow your head.)", next = "BACK", fx = { affinity = 1, trait = { pious = 1 } } },
      },
    },
    body = {
      lines = {
        { id = "bo_default", text = "Power and swiftness of action, little one, kept ready in mind as well as limb. The bear looks heavy, and those who think it slow and dull learn otherwise too late; let them think it." },
      },
      choices = {
        { text = "You haven't spoken of the heart.", next = "heart" },
        { text = "(Let the lesson settle.)", next = "BACK", fx = { trait = { brave = 1 } } },
      },
    },
    heart = {
      lines = {
        { id = "he_default", text = "The heart is what makes you act, for reasons that are clean and honest. Keeping the balance is not sitting still; a mother bear guarding her young does not weigh both sides, and neither does an old bear at the mouth of his den." },
      },
      choices = {
        { text = "Am I ready, then?", next = "ready" },
        { text = "(Let the lesson settle.)", next = "BACK", reply = "Good, little one, let it settle like snow on the mountain. The bear will be here when you are ready for the next.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Sometimes weighing both sides is what keeps a bear alive.", next = "BACK", reply = "Sometimes, and the bear has weighed many things in its time. But the heart knows when weighing is done.", fx = { align = { honor = -1 } } },
      },
    },
    ready = {
      lines = {
        { id = "re_default", text = "That remains to be seen, and the wisest and oldest druids are never ready when their time of testing comes. Go on all the same, for there will be a time when your strength is needed, and you will find it there." },
      },
      choices = {
        { text = "(Thank the spirit.)", next = "BACK", fx = { affinity = 2, trait = { brave = 1 } } },
      },
    },
    blessing = {
      lines = {
        { id = "bl_default", text = "You have heard me, and the rest is yours to carry, not mine to give. Go back to Dendrite, and let him see what you have taken from this place." },
      },
      choices = {
        { text = "(Bow, and rise.)", next = "BACK", fx = { affinity = 2, standing = { nighthaven = 1 } } },
      },
    },
    pray = {
      lines = {
        { id = "pr_default", text = "Pray, then, and I will keep still beside you, which is a thing I am very good at. Your Light and my mountain will not quarrel, little one; they have both been here too long for that." },
      },
      choices = {
        { text = "(Pray a while beside the bear.)", next = "BACK", reply = "There, you see, the mountain does not mind your Light at all, little one. Stay as long as you like, for I have nowhere to be, and I have not had company this quiet in a long while.", fx = { affinity = 2, trait = { pious = 1 }, align = { light = 1 } } },
        { text = "I'll sit with you, but I've no prayer in me today.", next = "BACK", reply = "Then sit without one, little one, for stillness is also a prayer. The mountain has never once asked me for words.", fx = { align = { light = -1 } } },
        { text = "(Rise.)", next = "BACK" },
      },
    },
    sit = {
      lines = { { id = "s_default", text = "Good; few sit. Most come wanting, and leave still wanting, but you may come back whenever the world is too loud." } },
      choices = {
        { text = "(Stay a little longer.)", next = "BACK", fx = { affinity = 1, trait = { cautious = 1 } } },
        { text = "(Rise and go.)", next = "END" },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "I have watched these hills a very long time, and I remember what I have seen. Ask, and I will answer slowly." },
    },
    background = { { id = "tp_bg", text = "The bear only looks at you. It has been here as long as the world has, and it does not seem to think that needs saying." } },
    advice = { { id = "tp_ad", text = "Keep yourself fit in body and in mind, little one, for the one without the other is only half a bear." } },
    emerald_dream = { { id = "tp_emerald_dream", text = "The bear's eyes half close. The Dream is where it rests, little one, and it is troubled now, the way the forest is troubled before a storm." } },
    earth_mother = { { id = "tp_earth_mother", text = "The bear rumbles, and the ground hums with it. The tauren call the mother of all things by that name, and the bear knows her by her heartbeat." } },
    nordrassil = { { id = "tp_nordrassil", text = "The spirit looks north, toward Hyjal. The great tree is old and wounded, and the bear remembers it young." } },
    burning_legion = { { id = "tp_burning_legion", text = "The bear's fur bristles. Fire came from the sky once, and the bear stood against it with the others. It does not forget the smell." } },
    _none = { { id = "tp_none", text = "The bear says nothing. It does not seem to think the question needs an answer." } },
  },
}

-- Great Cat Spirit: Forever gives druids its own cat quest (The Great Cat Spirit, from Dendrite; Skyborne
-- druids go to the Great Windborne Cat instead). A nightsaber spirit in the south of the glade. Authored voice:
-- playful where the Bear is patient; narration carries its silences.
P:NPC {
  key = "great_cat", id = TODO_NPC("Great Cat Spirit"), name = "Great Cat Spirit",
  bible = "bibles/nighthaven.md", role = "questgiver", tier = "quest",
  communities = { "nighthaven" }, temper = { "playful", "watchful" }, values = { "patience", "cunning" },
  spiritSensitive = true,
  notices = { "form", "class" },
  impression = {
    first = "It watches you the way a cat watches a moth, fond and entirely serious.",
    third = "{name} met the Great Cat Spirit in the south of Moonglade, a nightsaber spirit that teaches young druids the hunt through play.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "The great cat's tail flicks once, and its purr rolls through the grass. Little claw, you return, it says, and the hunt is gladder for it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "The great cat's ears flatten slightly. Little claw, you return, it says, and it does not yet know whether to welcome you." },
    { id = "g_default", text = "A great nightsaber lies in the long grass, and only its tail moves. When it speaks, the voice is close behind your ear, though the cat has not stirred." },
    { id = "g_druid", when = { class = "DRUID" }, text = "The great cat's ears turn toward you. Little claw, it purrs, you came at last, and I have been waiting so very patiently." },
    { id = "g_back", when = { metBefore = true }, text = "The cat is in a different place than you left it, and you did not see it move. It looks pleased about that." },
  },

  notice = {
    { id = "n_cat", cat = "form", place = "replace", when = { form = "cat" },
      text = "The spirit rolls onto its back in the grass and regards you upside down. My shape, it says, worn a little stiffly, little claw, but you will grow into the shoulders." },
    { id = "n_bear", cat = "form", when = { form = "bear" },
      text = "The spirit's whiskers twitch. You smell of the old bear on the mountain, little claw, all patience and no mischief, so put that coat away and come and play." },
    { id = "n_not", cat = "class", when = { ["not"] = { class = "DRUID" } },
      text = "The cat watches you without blinking, and you have the uneasy sense of being weighed as something that might be good to chase." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "The bear on the mountain teaches you to stand, little one, and I teach you when to leap, which is a great deal more fun and a great deal harder. Most of the hunt is waiting, and the rest is knowing the moment the waiting ends." },
        { id = "h_quest", tags = { "news" }, when = { questActive = TODO_QUEST("The Great Cat Spirit") },
          text = "Dendrite sent you, the dear dry thing, with his lists and his bears. Good, little claw, because I have a game for you, and I have been saving it." },
        { id = "h_done", when = { questDone = TODO_QUEST("The Great Cat Spirit") },
          text = "You played the game, and you lost the first time, as everyone does, and then you watched, which almost nobody does. The claws are yours, little one, and the waiting too." },
        { id = "h_sky", when = { race = "Skyborne", class = "DRUID" },
          text = "Your people's cat lives in your own sky, little claw, and she is very proud and very fast, and she would not thank me for teaching you. Sit anyway, and we will not tell her." },
        { id = "h_not", when = { ["not"] = { class = "DRUID" } },
          text = "You are not of my shape, little one, and you never will be, but you came all the way south through the grass to see a cat. That is curiosity, and I approve of curiosity, within reason." },
      },
      again = {
        { id = "h_again", text = "The cat's tail flicks once, which you have learned to take as an invitation to go on." },
        { id = "h_again2", text = "The spirit stretches, every claw showing, and settles again. Ask, little claw." },
      },
      choices = {
        { text = "What is the game, great cat?", next = "game", when = { class = "DRUID" } },
        { text = "You teach through play?", next = "play" },
        { text = "How is your lesson different from the Bear's?", next = "bear" },
        { text = "The cat is a hunter. Isn't that cruel, for a druid?", next = "cruel", when = { class = "DRUID" } },
        { text = "(Lie in the grass and watch the spirit.)", next = "watch" },
        { text = "What do you hunt, here in the glade?", next = "hunt" },
        { text = "(Ask about the moon on the lake.)", next = "moon" },
        { text = "(Ask what the cat dreams of.)", next = "w_dream" },
        { text = "(Leave the great cat to its waiting.)", next = "END" },
      },
    },
    game = {
      lines = { { id = "ga_default", text = "The spirit's eyes narrow to slits of gold. Somewhere in the grass between here and the lake is a thing I have hidden, and you will look for it, and I will watch you look, and at some moment you will stop looking and start listening. Then you will have won, and you will know it before I tell you." } },
      choices = {
        { text = "And if I never stop looking?", next = "game2" },
        { text = "Let's speak of something else, great cat.", next = "BACK" },
      },
    },
    game2 = {
      lines = { { id = "ga2_default", text = "*a purr like distant thunder* You will be very tired by moonset, little claw, and I will have had a lovely evening. Nobody fails my game, they only take longer, and the ones who take longest often hunt best of all." } },
      choices = { { text = "Can we turn to something else, great cat?", next = "BACK", fx = { trait = { patient = 1 } } } },
    },
    play = {
      big = true,
      lines = { { id = "pl_default", text = "A kitten that plays at the hunt learns it without fear, and fear spoils every leap. The old druids want their lessons solemn, little one, and the bear obliges them. The cat knows better. A lesson learned laughing is remembered longest." } },
      choices = {
        { text = "Then I'll learn it laughing, great cat.", next = "BACK", reply = "The cat makes a sound low in its chest that might be a purr. Good, little claw, and when you are old and solemn, remember that you laughed once.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "The hunt is serious. I'd rather learn it that way.", next = "BACK", reply = "It is serious, for the prey, and very serious for a hunter who misses. Learn it as you like, little one, only do not forget to enjoy the leap.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind, great cat.", next = "BACK" },
      },
    },
    bear = {
      lines = { { id = "be_default", text = "The bear stands and lets the storm wear itself out on him, and I go round the storm and come at it from behind, and we both think the other is a little foolish. A druid needs both of us, little one, and the wise ones learn which of us to listen to before the trouble starts." } },
      choices = {
        { text = "Does the Bear know you speak of him so?", next = "bear2" },
        { text = "Let me ask you about something else, great cat.", next = "BACK" },
      },
    },
    bear2 = {
      lines = { { id = "be2_default", text = "He knows, and he is far too patient to mind, which is the most annoying thing about him. Every few hundred years I steal a fish from his river to see whether he will chase me, and he never has, not once." } },
      choices = { { text = "Can we turn to something else, great cat?", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    cruel = {
      big = true,
      lines = { { id = "cr_default", text = "The spirit looks at you for a long, unblinking moment. The cat takes the slow one and the sick one, little claw, and the herd runs faster for it the next spring. Cruelty is taking more than you need, or taking for the joy of the fear, and a druid who wears my shape must never learn to like that." } },
      choices = {
        { text = "Then I'll take only what the balance asks.", next = "BACK", reply = "Good, and the herds will never know to thank you, which is how it should be.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A hunt is a hunt. I won't apologise for the kill.", next = "BACK", reply = "No cat ever apologised for a kill, little one. Only be sure you never come to want it more than you need it.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else, great cat.", next = "BACK" },
      },
    },
    watch = {
      lines = { { id = "wa_default", text = "You lie in the grass, and the cat does nothing at all for a long time, and then you realise it has moved closer without your seeing. It looks very pleased with itself, and you think that might have been the whole lesson." } },
      choices = {
        { text = "(Laugh, and sit up.)", next = "BACK", fx = { affinity = 2 } },
        { text = "(Rise and go.)", next = "END" },
      },
    },
    hunt = {
      lines = { { id = "ht_default", text = "Nothing at all, little one, for the Keeper would be very cross, and his wardens are no fun when they are cross. I hunt shadows on the water and moths at dusk and the attention of druids, which is the hardest prey of all, for they are always looking at their books." } },
      choices = {
        { text = "Do you ever catch them?", next = "hunt2" },
        { text = "So you hunt for the joy of it.", next = "BACK", reply = "The spirit's tail flicks. For joy, little claw, and for the druids' faces when they drop their books." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hunt2 = {
      lines = { { id = "ht2_default", text = "The spirit's tail flicks once. The druids? Always, little claw. I wait until they are certain I am asleep, and then I yawn, and they drop their books, and that is the whole of my joy. The Keeper says I am a bad influence, and he says it fondly." } },
      choices = { { text = "A very bad influence. Something else.", next = "BACK" } },
    },
    moon = {
      lines = { { id = "mn_default", text = "The great cat turns its head toward Lake Elune'ara, where the moon lies white on the water. The night elves say she watches over them, little one, and the cat says she watches over everything that hunts in the dark, which is almost everything, if you wait long enough." } },
      choices = {
        { text = "Does she watch over you too?", next = "moon2" },
        { text = "(Watch the moon on the water in silence.)", next = "BACK", reply = "The spirit settles beside you and watches too. The moon is the best hunter of all, little claw, for every night the whole world comes to her." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    moon2 = {
      lines = { { id = "mn2_default", text = "She does, and she does not mind when I chase her reflection, which is more than I can say for the bear. You see, little claw, the moon is the best hunter of all. She never moves, and every night the whole world comes to her." } },
      choices = {
        { text = "I'm a night elf. Elune watches us from that same lake.", next = "BACK", reply = "Ah, so you know her better than I do, little one, and I am a little jealous. Go and sit by her a while.", when = { race = "NightElf" } },
        { text = "I'd like to talk about something else, great cat.", next = "BACK" },
      },
    },
    w_dream = {
      lines = {
        { id = "w_dream_default", text = "The spirit stretches, long and slow, until its claws catch the moonlight. It dreams of the first hunt, little claw, before there were kaldorei or tauren to learn from it, when the whole world was grass and shadow and every leap was new." },
      },
      choices = {
        { text = "(Ask whether it misses that world.)", next = "w_dream2" },
        { text = "(Lie still and listen.)", next = "w_dream2" },
      },
    },
    w_dream2 = {
      lines = {
        { id = "w_dream2_default", text = "The cat's ears flatten, then rise. Miss it? A cat does not miss, little one; a cat waits. The world will be grass and shadow again one day, long after all of you, and I will leap through it as though no time had passed at all." },
        { id = "w_dream2_w1", when = { class = "DRUID" }, text = "It looks at you with sudden, piercing interest. You will leap through it too, if you learn well enough to stop counting time. That is the last lesson, and nobody learns it quickly." },
      },
      choices = {
        { text = "(Bow your head to the cat.)", next = "BACK", fx = { trait = { patient = 1 } } },
        { text = "(Rise from the grass.)", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The cat knows where every mouse in Moonglade sleeps, little one, and a few things besides. Ask, and it may answer, if the question is interesting." } },
    background = { { id = "tp_bg", text = "The spirit yawns, showing every tooth. It has hunted these hills since before there were names for them, and it does not seem to think that is worth discussing." } },
    advice = { { id = "tp_ad", text = "Wait one breath longer than you want to, little claw, and then leap. Almost everyone leaps one breath too soon." } },
    emerald_dream = { { id = "tp_emerald_dream", text = "The cat's fur lifts along its spine. The Dream is where I nap, little one, and lately there is something in the long grass there that I do not like the smell of." } },
    druids = { { id = "tp_druids", text = "Druids are kittens who never stopped asking questions, which is the nicest thing the cat can think of to say about anyone." } },
    _none = { { id = "tp_none", text = "The cat looks at something behind you that is not there, and you understand that the question has bored it." } },
  },
}

P:NPC {
  key = "silva", id = TODO_NPC("Silva Fil'naveth"), name = "Silva Fil'naveth",
  bible = "bibles/nighthaven.md", role = "flightmaster", tier = "service",
  communities = { "nighthaven" }, temper = { "warm" }, values = { "dutiful" },
  notices = { "class" },
  impression = {
    first = "She turns non-druids away so kindly that nobody stays cross.",
    third = "{name} met Silva Fil'naveth, keeper of the Cenarion Circle's hippogryphs at Nighthaven.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Oh, it's you! I'll give you the gentle bird, the one that doesn't dip over the lake. Climb up, friend." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Rut'theran, I suppose. The hippogryph will carry you, and I'll thank you not to tug its feathers." },
    { id = "g_flight", when = { class = "DRUID", faction = "Alliance" }, text = "Going home? The Circle's hippogryphs will carry you to Rut'theran, so climb on." },
    { id = "g_horde", when = { class = "DRUID", faction = "Horde" }, text = "Your flight's with Bunthen, friend, over by the wind riders. He'll see you to Thunder Bluff." },
    { id = "g_not", when = { ["not"] = { class = "DRUID" } }, text = "I'm sorry, but these birds fly for druids only. The Circle's rule, not mine." },
  },

  start = "hello",
  nodes = {
    d_tele = {
      lines = { { id = "dr_svt_default", text = "It does that to most people, though I've never felt it, because I've no talent for anything but birds. The good news is that the flight home is gentler, and the old one has never dropped anybody, at least not over land." } },
      choices = {
        { text = "At least not over land?", next = "d_tele2" },
        { text = "Can we turn to something else, Silva?", next = "BACK" },
      },
    },
    d_tele2 = {
      lines = { { id = "dr_svt2_default", text = "There was a druid who stood up in the saddle halfway over the sea to get a better look at Teldrassil, and the old one took it as a personal insult. He swam the rest of the way to Rut'theran as a sea lion and has never quite forgiven either of us." } },
      choices = { { text = "I'd like to talk about something else, Silva.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    d_horde = {
      big = true,
      lines = { { id = "dr_svh_default", text = "Never, by the old one's choice and the Circle's both, because Bunthen's riders carry the Horde's druids home and mine carry ours. We share the perch and the gossip and nothing else, and I think the arrangement suits the birds better than it suits us." } },
      choices = {
        { text = "Good. Some lines are worth keeping, even here.", next = "BACK", reply = "Perhaps, though I'd say the line is the sea and not the perch. Bunthen and I would both fly anyone, if our beasts would let us.", fx = { align = { order = 1 } } },
        { text = "One Circle ought to mean one perch, Silva.", next = "BACK", reply = "You'd have the Keeper's blessing for that, I think, and the old one's teeth against it. Tell her yourself; I'll watch.", fx = { affinity = 1, align = { order = -1 }, opinion = { druids = "balance" } } },
        { text = "Can we turn to something else, Silva?", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Better than I do, though they've never told me so in words. They grow restless before storms and calm when the lake is still, and you've the same feeling about you as a clear morning, so they're curious, and they're not often curious about anyone." } },
      choices = {
        { text = "Then I'll speak gently with them, and leave them be.", next = "BACK", reply = "That's kind of you, and they'll notice, even if they pretend not to. The old one might even bow to you, which she's never once done for me.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "They're just birds. Don't read too much into it.", next = "BACK", reply = "Perhaps, but they've never once been wrong about a storm. I'd rather read too much than too little.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "I'm sorry, since you've come so far, but I couldn't make them carry you if I tried. The Circle bred them to carry its own, and they've grown proud about it, as birds do, and the old one would sulk at me for a week." } },
      choices = {
        { text = "I understand. I'll respect their pride, and yours.", next = "BACK", reply = "Thank you, that's gracious, and they'll think better of you for it. Perhaps one day they'll change their minds.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Pride in a bird? Then they're spoiled, Silva.", next = "BACK", reply = "Oh, terribly spoiled, and the druids are to blame for it. Still, they're mine, and I'd not change them.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "They mind noise, and warriors tend to bring a lot of it, all clanking and stamping on the perch. The old one once took a warrior's helmet for an egg and sat on it for a whole afternoon, and he was too polite to ask for it back." } },
      choices = {
        { text = "I'll keep quiet near the birds. They deserve that respect.", next = "BACK", reply = "Thank you, and the old one will notice, I promise you. She remembers every quiet visitor.", fx = { align = { order = 1 } } },
        { text = "Steel clanks. Your birds will have to get used to it.", next = "BACK", reply = "They'll try, but the old one might take your helmet for another egg. Mind your head.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else, Silva?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Very, though they won't admit it, because hippogryphs are proud and pretend not to notice anything. The old one has been watching since you came up the path, and if she lowers her head, it means she approves." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Look, she's lowered her head to {pet}! That hasn't happened since a druid brought a bear cub up here, and that was years ago." },
      },
      choices = {
        { text = "My beast and I will mind our manners around her.", next = "BACK", reply = "Good, and she'll be watching, I promise. She's a fair judge of manners.", fx = { align = { order = 1 } } },
        { text = "Proud birds could do with taking down a peg, Silva.", next = "BACK", reply = "I'd not say that near her, if I were you. She has a very long memory and a very sharp beak.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "The old one hisses at anyone who smells of the grave, so she'd hiss at a Forsaken and at a few of my own kin besides. The young ones only care whether you've brought them anything to eat, which I think is a better way to judge people." } },
      choices = {
        { text = "Gentle words with them, then. They deserve kindness.", next = "BACK", reply = "They'll remember it, too. Bring them a scrap of fish as well, and you'll be friends for life.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A beast that hisses at me gets no gentleness.", next = "BACK", reply = "She'll give you none back, either. She's very fair that way.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Once, a goblin with a rope and boundless confidence, and he left with neither. They fly for druids only because they choose to, so a thief would get as far as the edge of the perch and then a very long way down." } },
      choices = {
        { text = "I wouldn't dream of it. They're yours to fly.", next = "BACK", reply = "Thank you, that's good of you to say. They'd only drop you in the lake, but it's still good of you.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "With the right rope and some patience, I'd manage it.", next = "BACK", reply = "You'd manage a rope burn and a long swim. The goblin managed both, and he's not been back.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "They feel it the way they feel a storm coming, all prickling feathers and wide eyes. The druids say the old Highborne magic still hangs over Azshara like a smell, and my birds won't fly that way for anything." } },
      choices = {
        { text = "Then I'll keep my magic well away from them.", next = "BACK", reply = "Thank you, and they'll fly calmer for it. The old one especially.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "They'll get used to it. Everything does, in time.", next = "BACK", reply = "Some things, yes, but not birds who remember the Highborne. They've had ten thousand years to not get used to it.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "As plain as smoke, and they hate it, because they've flown over Felwood and seen what it does. I don't think it makes you a bad person, but I'd rather the old one didn't bite you, because then I'd have to apologise to you both." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "As plain as smoke, and with that one standing beside you, plainer still, so you can see them all turning their heads away. They've flown over Felwood and seen what it does, and I don't think it makes you a bad person, but I'd rather the old one didn't bite it, because then I'd have to apologise to everyone." },
      },
      choices = {
        { text = "Then I'll keep my distance. Their fear is earned.", next = "BACK", reply = "Thank you, and they'll thank you too, in their way. Felwood taught them all to be wary.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "What I carry is power. Your birds will have to cope.", next = "BACK", reply = "They'll cope, but they won't forget, and neither will I. Please be careful near them.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dr_sv_first", when = { class = "DRUID", faction = "Alliance", maxLevel = 12 },
          text = "Your first time in Moonglade, I'd guess, by the way you keep looking up at the sky for the way you came in. The spell brings you here and the birds carry you home, and between the two of them you'll never have an excuse not to visit." },
        { id = "dr_sv_swift", when = { class = "DRUID", minLevel = 30 },
          text = "You've the swift shape now, I hear, and you'll tell me you don't need my birds any more. You'll still use them, though, because nothing with four legs crosses the sea to Rut'theran." },
        { id = "h_shamancl", when = { class = "SHAMAN" },
          text = "Hello, shaman! My birds only fly for druids, I'm afraid, but they can feel the spirits on you, I think, because the old one hasn't stopped staring since you came near." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "You shine a little, don't you? My birds only fly for druids, I'm afraid, but you're welcome to sit with them, and the old one at the end might even let you scratch its neck, if you ask it nicely." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "Oh dear, so much steel. I'm afraid my birds only fly for druids, and they'd find all that steel very heavy besides, but you're welcome to sit with them." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "What a lovely companion! My birds only fly for druids, I'm afraid, but they're curious about your companion, so you may stand close if it's polite." },
        { id = "h_default", text = "I am Silva, and I keep the Circle's hippogryphs. They fly one road only, to Rut'theran beneath Teldrassil, and only for druids, for they are as particular as any elder of the Enclave." },
        { id = "h_skyborne", when = { race = "Skyborne" },
          text = "You'd rather have your own wings, I imagine. These ones bite less than they look like they will, if only slightly less." },
        { id = "h_names", when = { metBefore = true }, text = "The oldest of my hippogryphs won't fly unless I say her name first, and politely. I've stopped finding it strange." },
        { id = "h_night", when = { timeOfDay = "night" }, text = "Night flights are the best. Teldrassil's lights come up out of the sea like someone's left a lantern for you." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde! My birds only fly for druids, I'm afraid, but you're welcome to sit with them, because they like a quiet voice and priests usually have one." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "A rogue, sneaking up on my hippogryphs? They'll hear you long before you hear them, I promise, and the old one bites." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "Please, mage, could you not conjure anything near the perches, please? The last spark that flew over here put the birds off their feed for a week." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "I'm sorry, but you'll need to stand a little further off, because the birds can smell the fel on you and it makes them very cross." },
      },
      again = {
        { id = "h_again", text = "The birds are restless, but they'll wait for you, as patient as the moon." },
        { id = "h_again2", text = "Rut'theran isn't going anywhere." },
      },
      choices = {
        { text = "Why only druids?", next = "rule" },
        { text = "I'm looking for half of the sea lion's pendant.", next = "pendant", when = { questActive = TODO_QUEST("Trial of the Sea Lion") } },
        { text = "Show me the flight.", next = "BUSINESS", when = { class = "DRUID" } },
        { text = "Do your birds mind a troll or a Forsaken near them?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Has anyone ever tried to steal one?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Do your birds really mind the arcane so much?", next = "xmage", when = { class = "MAGE" } },
        { text = "What exactly do your birds smell on me?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Do your birds mind warriors?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Are your hippogryphs curious about my beast?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Your birds fly only for druids, then?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do your birds sense the spirits?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Teleporting here turned my stomach, Silva.", next = "d_tele", when = { class = "DRUID", maxLevel = 20 } },
        { text = "Do your birds ever carry Horde druids?", next = "d_horde", when = { class = "DRUID" } },
        { text = "Farewell.", next = "END" },
      },
    },
    rule = {
      lines = {
        { id = "r_default", text = "The Circle keeps these birds for its own, so that a druid can come home to Moonglade and go back to the world without asking anyone's leave. Everyone else walks in through Felwood and Winterspring, I'm afraid." },
      },
      choices = {
        { text = "Couldn't you make one exception?", next = "exception", when = { ["not"] = { class = "DRUID" } } },
        { text = "That seems fair.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    exception = {
      lines = {
        { id = "e_default", text = "I could ask the old one, and she'd bite me, and then she'd bite you. The answer's no, but it's a kind no, and the walk is lovely if you don't mind furbolgs." },
      },
      choices = { { text = "I have another question for you, then.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    pendant = {
      lines = {
        { id = "p_alliance", when = { faction = "Alliance" },
          text = "North in Darkshore, where the Cliffspring River runs out into Mist's Edge, swim north until the sea floor drops away. There's a rock the fishermen call the Stone Claw, and what you seek is near it, but mind the threshers; they don't share." },
        { id = "p_horde", when = { faction = "Horde" },
          text = "In the northeast of the Barrens there's a pool the locals call the Sludge Fen, poisoned by the Venture Company's works. What you seek lies in the heart of it, and the goblins there hate a protector of nature on sight." },
        { id = "p_default", text = "One half lies in deep water, and I'll tell you where once you've taken the trial from Tajarri at the shrine." },
      },
      choices = {
        { text = "Thank you, Silva.", next = "BACK", fx = { affinity = 1 } },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "The hippogryphs carry riders, and riders carry news. Ask me what you like." },
    },
    background = { { id = "tp_bg", text = "I keep the Circle's hippogryphs and fly druids home to Teldrassil. That's the whole of it, apart from endless feather-sweeping." } },
    advice = { { id = "tp_ad", text = "Never walk behind a hippogryph you haven't been introduced to. I mean that more than I'd like to." } },
    nordrassil = { { id = "tp_nordrassil", text = "My birds fly the druids to Teldrassil, but each of them was hatched under Nordrassil's shade. They know which tree is the elder." } },
    timbermaw = { { id = "tp_timbermaw", text = "The Timbermaw don't like my birds overhead, and they make that very clear with stones. I fly high over their ground." } },
    everlook = { { id = "tp_everlook", text = "Everlook's goblins ask after my birds every time a druid flies through. My answer is always no, and they always ask again." } },
    _none = { { id = "tp_none", text = "I fly birds, friend; Rabine knows everything else, and has for longer than I have been alive." } },
  },
}

P:NPC {
  key = "bunthen", id = TODO_NPC("Bunthen Plainswind"), name = "Bunthen Plainswind",
  bible = "bibles/nighthaven.md", role = "flightmaster", tier = "service",
  communities = { "nighthaven" }, temper = { "steady" }, values = { "dutiful" },
  notices = { "class" },
  impression = {
    first = "He admits he misses the wind on the Bluff.",
    third = "{name} met Bunthen Plainswind, who keeps the Cenarion Circle's wind riders for druids flying home to Thunder Bluff.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Earth Mother keep you, friend. I always saddle the steadiest rider for those I trust, and today that's you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "The wind rider will fly you where you're going. That's my duty, and I'll do it, but I've nothing more to offer." },
    { id = "g_flight", when = { class = "DRUID", faction = "Horde" }, text = "Earth Mother keep you. The wind rider's saddled; Thunder Bluff is a long way and a short flight." },
    { id = "g_alliance", when = { class = "DRUID", faction = "Alliance" }, text = "Your flight's with Silva, little friend; her hippogryphs go to Rut'theran." },
    { id = "g_not", when = { ["not"] = { class = "DRUID" } }, text = "You're no druid, and these riders fly for the Circle alone. I'm sorry." },
  },

  start = "hello",
  nodes = {
    d_welcome = {
      big = true,
      lines = { { id = "dr_bpw_default", text = "Welcome, yes, and watched, also yes. The Keeper made us welcome and most of the elves have followed him, but there are kaldorei who still count the tauren benches in the glade and frown, and I have found a friendly word and a long patience answer them better than pride." } },
      choices = {
        { text = "Patience, then. The herd outlasts the storm.", next = "BACK", reply = "So does the grass the storm flattens, little one. Walk with the Earth Mother, and let them frown.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "We shouldn't have to earn what the Keeper gave freely.", next = "BACK", reply = "No, we shouldn't, and I won't tell you you're wrong. Only remember that a proud bull and a patient one reach the same water, and the patient one arrives less tired.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, Bunthen.", next = "BACK" },
      },
    },
    d_wind = {
      lines = { { id = "dr_bpwi_default", text = "Softer here, because Moonglade is a quiet place, but she is here, little one. Mu'sha watches the lake at night and An'she warms the meadows by day, and I have never felt far from home on this perch, though the riders would argue with me." } },
      choices = { { text = "I'd like to talk about something else, Bunthen.", next = "BACK", fx = { affinity = 1 } } },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Quieter than any I've known, and older, like grandfathers by a fire. I wonder whether the stone spirits of your mountains are as patient, or whether they grumble like your people." } },
      choices = {
        { text = "Patient, Bunthen, like the mountains themselves.", next = "BACK", reply = "Patient, aye, I thought as much, and I'm glad of it. The mountains and the mesas would get on, I think.", fx = { align = { order = 1 } } },
        { text = "They grumble, and they're right to.", next = "BACK", reply = "Ha, then they're like their dwarves, and I'll not hold it against them. A good grumble keeps the stone honest.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Quieter than the ones at home, friend, and older, I think, like grandfathers sitting by a fire. The wind spirits up on the Bluff are loud and restless, but here they hardly stir, and I wonder whether that's peace or only sleep." } },
      choices = {
        { text = "Peace, I think. Let them rest.", next = "BACK", reply = "Then they'll have it, friend, and I'll keep my voice low. Some spirits have earned their rest.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Sleep. Spirits that never stir have forgotten themselves.", next = "BACK", reply = "Perhaps, and I've wondered the same on quiet nights. But a sleeping spirit is still a spirit, friend.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Every day, friend, the wind over the mesas and the drums at night. But the Circle needs someone to keep the riders here, and a tauren who can sit still and listen to the lake is worth more to them than one who can't, so I stay, and I'm glad of company, whatever banner it flies." } },
      choices = {
        { text = "Your patience does you credit, Bunthen. I'm glad to share the perch.", next = "BACK", reply = "And I'm glad of your company, friend. The riders like a quiet visitor as much as I do.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'd never leave my home for someone else's cause.", next = "BACK", reply = "Your home is lucky to have you, friend. Some of us go where we're needed, and carry home with us.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "They like anyone who stands still and doesn't fuss, and warriors are good at standing still when they want to be. On the Bluff, the braves would sit with the riders before a hunt, and I think the beasts miss that, out here among druids who whisper at them." } },
      choices = {
        { text = "Then I'll sit with them a while, as the braves did.", next = "BACK", reply = "They'll be glad of it, friend, and so will I. Lean on the grey one, for she likes to lean back.", fx = { align = { light = 1 } } },
        { text = "I've no time to sit with beasts. There's fighting elsewhere.", next = "BACK", reply = "Then go with the Earth Mother, friend. The riders will be here when the fighting is done.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else, Bunthen?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "As much as I do, I think, because Moonglade is beautiful, but it's still, and wind riders are made for the open sky over Mulgore. I take them for a long flight over the lake when the druids aren't looking, and they come back happier." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "As much as I do, I think, and {pet} looks like it misses home too, wherever home was. The Earth Mother watch over it, friend." },
      },
      choices = {
        { text = "Every beast deserves the open sky it was born to.", next = "BACK", reply = "Every beast does, friend, and I'm glad you see it. I'll take them out over the lake again tonight.", fx = { align = { light = 1 } } },
        { text = "Beasts go where they're needed. Missing home is for people.", next = "BACK", reply = "Perhaps, but the riders have hearts as well as wings. I'd not tell them they can't miss the Bluff.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "The Earth Mother hears everyone who walks on her, friend, whether they call her by name or not. The trolls of our Horde have their loa and the Forsaken have their own dark faith, and I've never thought she minded, so long as the prayer was honest." } },
      choices = {
        { text = "Then I'll pray honestly, whatever name I use.", next = "BACK", reply = "Then she'll hear you, friend, whatever name you give her. The Earth Mother is not particular.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Honest prayers are rare. Mine are mostly useful.", next = "BACK", reply = "Useful prayers are still prayers, friend. The Earth Mother will take them, I'm sure.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "They take offence at nearly everyone, but quiet folk most, since anything that sneaks on the plains wants to eat them. Stomp a bit and hum a tune, and they'll grumble and leave you be, which is about as friendly as a wind rider gets." } },
      choices = {
        { text = "I'll stomp and hum, then. No need to startle them.", next = "BACK", reply = "Thank you, friend, and they'll grumble at you kindly. A tune goes a long way with a wind rider.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "If they can't hear me coming, all the better.", next = "BACK", reply = "Sneak up on one and you'll find its beak before its saddle. Hum a little, friend, for both our sakes.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "By me, on a cold night, yes, though the druids might frown if it got out of hand. The Circle remembers the Highborne and their burning, and a tauren knows better than most that a small fire on the plains can be a big one by morning." } },
      choices = {
        { text = "A small fire, well tended, then. I'll be careful.", next = "BACK", reply = "That's all I ask, friend, and the druids will thank you too. A small fire warms as well as a big one.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A fire that's never let loose is barely a fire.", next = "BACK", reply = "Perhaps, but a fire let loose is a burned forest, and the Circle remembers. Keep it small here, please.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "She turns from no one, but some turn from her, and the fel has a way of crowding out everything gentle. I won't refuse you a seat on the perch, friend, but leave your little friend at the bottom of the hill, because my wind riders have eaten smaller things than that." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "She turns from no one, but some turn from her, and the fel has a way of crowding out everything gentle. I won't refuse you a seat on the perch, friend, but that one must wait at the bottom of the hill, because my riders are already looking at it with very hungry eyes." },
      },
      choices = {
        { text = "I'll leave it below. The Earth Mother's welcome matters.", next = "BACK", reply = "Thank you, friend, and the Earth Mother will notice. The riders will too.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "My little friend goes where I go, Bunthen.", next = "BACK", reply = "Then keep it close and quiet, friend, and we'll manage. The riders will forgive you sooner than they forgive it.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dr_bp_first", when = { class = "DRUID", faction = "Horde", maxLevel = 12 },
          text = "Your first time up the Circle's road, little one? Hamuul's students always look as though the spell left a piece of them behind on the Bluff. It catches up, and my riders will carry the rest of you home." },
        { id = "dr_bp_swift", when = { class = "DRUID", faction = "Horde", minLevel = 30 },
          text = "You run the plains like a cheetah now, I'm told, and still you come to my perch. A tauren learns that the fastest feet in Mulgore still can't cross the sky." },
        { id = "h_shamancl", when = { class = "SHAMAN", faction = "Horde" },
          text = "Earth Mother's blessing on you, shaman, so far from the Bluff! My riders fly for druids alone, friend, but the spirits on you smell of home, and I'm very glad to see you." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "Light-bearer, you're so far from your own lands! My riders fly for druids alone, friend, but you're welcome to share the perch and a little conversation, since I miss the sound of voices up here." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "A warrior, all the way out in Moonglade! My riders fly for druids alone, friend, but you're welcome on the perch, and I'll confess they like a sturdy back to lean on." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "Welcome to the perch, hunter! The riders like your kind, friend, because you smell of open country and honest beasts, not lamp oil and city streets." },
        { id = "h_default", text = "Bunthen Plainswind is my name, and I keep the Circle's wind riders, who fly for druids to Thunder Bluff. It's a short road through the sky, from one home to another." },
        { id = "h_skyborne", when = { race = "Skyborne", faction = "Horde" },
          text = "From the sky to the Bluff, your folk came, I hear, and the Earthen Ring vouched for you. The winds are kind to you. Let my riders be kind too." },
        { id = "h_rider", when = { metBefore = true }, text = "My riders grumble at Nighthaven's quiet, because they like the wind on the Bluff. So do I, but don't tell the Keeper." },
        { id = "h_night", when = { timeOfDay = "night" }, text = "Mu'sha's eye is open over the lake, and it's a good night for flying. The riders know it too; listen to them fidget." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde, so far from the Bluff! My riders fly for druids alone, friend, but you're welcome to share the perch and a little conversation." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "That's a quiet step for someone at my perch. My riders don't trust anyone who moves that quietly, friend, so walk loud near them, for your own sake." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "You've come a long way from the cities, mage! The riders don't care for magic on the wind, but I've always thought a mage's fire would be welcome on a cold night by the lake." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "The Earth Mother keep you, friend, though there's a cold about you, and I wonder whether what follows you lets her near at all." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman, and a dwarf! The spirits on you smell of mountain stone instead of the plains, and I find I'm curious about it." },
      },
      again = {
        { id = "h_again", text = "Something more, friend? The riders can wait a little, as the herd waits for the slowest calf." },
        { id = "h_again2", text = "Wind riders aren't much for conversation, so I'm glad of it." },
      },
      choices = {
        { text = "The Circle's riders fly for druids alone?", next = "rule" },
        { text = "I'm looking for half of the sea lion's pendant.", next = "pendant", when = { questActive = TODO_QUEST("Trial of the Sea Lion") } },
        { text = "Show me the flight.", next = "BUSINESS", when = { class = "DRUID" } },
        { text = "Does a priest's prayer reach the Earth Mother?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Do your riders take offence at quiet folk?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Is a mage's fire really welcome here?", next = "xmage", when = { class = "MAGE" } },
        { text = "Would the Earth Mother turn away someone the spirits shun?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Do your riders take to warriors?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Do the riders miss the plains?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Do you miss Thunder Bluff?", next = "xapala", when = { class = "PALADIN" } },
        { text = "What do the spirits of Moonglade feel like?", next = "xhsham", when = { class = "SHAMAN", faction = "Horde" } },
        { text = "What do the spirits of Moonglade feel like?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Are tauren druids truly welcome in Moonglade, Bunthen?", next = "d_welcome", when = { class = "DRUID", race = "Tauren" } },
        { text = "Does the Earth Mother's wind reach this far north?", next = "d_wind", when = { class = "DRUID", faction = "Horde" } },
        { text = "Farewell.", next = "END" },
      },
    },
    rule = {
      lines = {
        { id = "r_default", text = "They were given to the Circle so its druids could come and go between Moonglade and their own people. Silva keeps the same rule with her hippogryphs, and between us we see every druid home, whatever their banner." },
      },
      choices = {
        { text = "You and Silva seem to get along.", next = "silva" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    silva = {
      lines = {
        { id = "s_default", text = "She flies elves and I fly tauren and our beasts glare at each other across the perches, but we have never once quarrelled. That is Moonglade for you, friend; out there it would be a war." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { affinity = 1, learn = { "cenarion_circle" } } } },
    },
    pendant = {
      lines = {
        { id = "p_alliance", when = { faction = "Alliance" },
          text = "Search the waters of Westfall, west and a little north of where the Gold Coast Quarry meets the shore, where an anchor marks a sunken boat. The deep there will crush a swimmer who goes too far, so look for the bubbling fissure and breathe there." },
        { id = "p_horde", when = { faction = "Horde" },
          text = "In Silverpine, along the North Tide's Run, an old boat lies wrecked on the shore. Swim west of it to a lockbox on the sea floor, and use the bubbling fissure for breath, or the deep will take you." },
        { id = "p_default", text = "One half lies in deep water far from here. Take the trial from Tajarri at the shrine first, and then come and ask me again." },
      },
      choices = {
        { text = "Thank you, Bunthen.", next = "BACK", fx = { affinity = 1 } },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "The wind riders bring travellers, and travellers bring stories. Ask, and I'll tell you what I've heard." },
    },
    background = { { id = "tp_bg", text = "I keep the wind riders for the Circle and fly druids home to the Bluff, and that is work enough for one tauren." } },
    advice = { { id = "tp_ad", text = "Hold on with your knees, not your hands, and don't look down until you're over water." } },
    cenarion_circle = { { id = "tp_circle", text = "The Circle took my people in when others would not, and we remember that. The tauren remember everything kind." } },
    earth_mother = { { id = "tp_earth_mother", text = "The Earth Mother's breath carries my wind riders, and her eye watches over them at night. I give thanks to her each time they land safely." } },
    cairne = { { id = "tp_cairne", text = "Cairne Bloodhoof is the wisest of us, and he sent many tauren to learn from the Circle. I am proud to fly them home to the Bluff." } },
    thrall = {
      { id = "tp_thrall", text = "The Warchief gave my people a place among the Horde when we needed it most. I will fly wherever he needs." },
      { id = "tp_thrall2", when = { faction = "Alliance" }, text = "You are of the Alliance, and still you ask after the Warchief kindly. He is a good leader, whatever your people say of him." },
    },
    centaur = { { id = "tp_centaur", text = "The centaur have made war on my people for longer than anyone remembers. I fly above them and I do not land." } },
    _none = { { id = "tp_none", text = "I fly the riders, friend. Ask the elves in the village; their memories are as long as the plains are wide." } },
  },
}
