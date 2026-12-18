-- Teldrassil, folk we had missed: Sentinel Shayla Nightbreeze (the road west of Dolanaar), Porthannius
-- (Shadowglen, the herb delivery), and Dolanaar's druid trainer Kal, pet trainer Keldas, armorer Meri
-- Ironweave, weaponsmith Shalomon and cook Danlyia. Classic only.
-- Voice: bibles/more_folk.md
local P = RPGDialogueAPI:Pack("rpgd.teldrassil")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Sentinel Shayla Nightbreeze
---------------------------------------------------------------------------
P:NPC {
  key = "shayla", id = TODO_NPC("Sentinel Shayla Nightbreeze"), name = "Sentinel Shayla Nightbreeze",
  bible = "bibles/more_folk.md", role = "soldier", tier = "quest", gender = "female",
  communities = { "dolanaar" }, temper = { "stern", "steady" }, values = { "dutiful", "lawful" },
  notices = { "class", "race" },

  impression = {
    first = "She keeps a list of who has wronged the forest.",
    third = "{name} met Sentinel Shayla Nightbreeze, who patrols the road west of Dolanaar and speaks for the Council of the Forest.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You again, and walk with me gladly. The Council has spoken well of you, and I've taken your name off my list." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Walk with me if you must, but you're still on my list, and I've a long memory for names." },
    { id = "g_hello", text = "Halt a moment. The Council of the Forest has orders for those who walk this road." },
    { id = "g_back", when = { metBefore = true }, text = "You again. Walk with me, then; I don't stop on this road." },
    { id = "g_zenn", when = { ["not"] = { questDone = TODO_QUEST("Seek Redemption!") }, questDone = TODO_QUEST("Zenn's Bidding") }, text = "The Council knows what you did for the satyr Foulhoof. We should speak." },
    { id = "g_bounty", when = { questActive = TODO_QUEST("Gnarlpine Bounty") }, text = "Have you the fangs? The Council's decree stands until the Gnarlpine are no longer a danger." },
  },

  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "A druid of the Circle. Then you, of all people, should understand why the Council is so stern about the creatures of this forest." },
    { id = "n_outsider", cat = "race", when = { race = { "Human", "Dwarf", "Gnome" } },
      text = "An outlander on Teldrassil. You are welcome here, but the forest has laws, and you'll keep them as we do." },
  },

  start = "hello",
  nodes = {
    x5_road = {
      lines = {
        { id = "x5_road_default", text = "The bend past Starbreeze Village, where the Gnarlpine come down from the hills at dusk and the trees grow close enough to hide a bear. Starbreeze lost two families this season, and the rest sleep with their doors barred." },
      },
      choices = {
        { text = "Couldn't the families move to Dolanaar?", next = "x5_road2" },
        { text = "I'll walk that bend myself, then.", next = "BACK" },
      },
    },
    x5_road2 = {
      lines = {
        { id = "x5_road2_default", text = "They will not go, and I will not drag them. Their grandmothers planted the orchards there, and a kaldorei who leaves an orchard after one bad season is not one I have met yet." },
      },
      choices = {
        { text = "Stubborn, but I understand it.", next = "BACK" },
        { text = "I'd like to talk about something else, Sentinel.", next = "BACK" },
      },
    },
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "I do not need to ask, because I watch what people do on this road. Still, since you raise it, what do you think should be done with the Gnarlpine who have not yet gone mad?" },
      },
      choices = {
        { text = "Leave them be. They've done nothing wrong.", next = "x5_ask2" },
        { text = "Watch them closely. Madness spreads.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "I wish I knew that any of them were still untouched, but the fel cones fall wherever the trees sicken and the furbolgs eat what falls. The Council debates it every new moon, and every new moon there are fewer to debate." },
      },
      choices = {
        { text = "Then we should protect the ones still sane.", next = "BACK", reply = "If you find one, bring me word, and I will see it kept apart.", fx = { align = { light = 1 } } },
        { text = "Then it's already too late for them.", next = "BACK", reply = "Perhaps. I will not say so to the Council, but I have thought it.", fx = { align = { light = -1 } } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Sentinel Shayla Nightbreeze, and I carry the word of the Council of the Forest along this road. The Gnarlpine furbolgs have fallen to corruption, and the Council has decreed a bounty on them, by strict order." },
        { id = "h_zenn", tags = { "news" }, when = { ["not"] = { questDone = TODO_QUEST("Seek Redemption!") }, any = { { questDone = TODO_QUEST("Zenn's Bidding") }, { questActive = TODO_QUEST("Seek Redemption!") } } },
          text = "The Council has learned that you aided Zenn Foulhoof. The satyr is an enemy of the forest, and you killed nature's creatures at his bidding, so you must redeem yourself if you would remain a friend of Teldrassil." },
        { id = "h_redeemed", when = { questDone = TODO_QUEST("Seek Redemption!") },
          text = "Foulhoof croaks in the grass by Dolanaar, and the Council considers your debt paid. I'll not speak of it again, and neither should you." },
      },
      again = {
        { id = "h_again", text = "Walk with me, and talk while we go." },
        { id = "h_again2", text = "Be brief, for the road is long." },
      },
      choices = {
        { text = "What happened to the Gnarlpine?", next = "gnarlpine" },
        { text = "How do I redeem myself?", next = "redeem", when = { ["not"] = { questDone = TODO_QUEST("Seek Redemption!") }, any = { { questDone = TODO_QUEST("Zenn's Bidding") }, { questActive = TODO_QUEST("Seek Redemption!") } } } },
        { text = "What is the Council of the Forest?", next = "council" },
        { text = "You never stop walking, do you?", next = "patrol" },
        { text = "Is it true Sentinels pray before they shoot?", next = "ne_pray", when = { race = "NightElf" } },
        { text = "Do you keep a list of those who harm the forest, Shayla?", next = "w_list" },
        { text = "Which stretch of road worries you most?", next = "x5_road" },
        { text = "You haven't asked whose side I'm on.", next = "x5_ask" },
        { text = "I'll keep to the forest's laws.", next = "END" },
      },
    },

    gnarlpine = {
      lines = { { id = "gn_default", text = "They were friends to our people once, gentle and wise in their way, and they lived beside us in peace. Something has poisoned them, body and mind, and now they attack anyone who walks near Ban'ethil Hollow or the Fel Rock." } },
      choices = {
        { text = "What does the bounty require?", next = "bounty" },
        { text = "Killing old friends seems a cruel answer.", next = "cruel" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    bounty = {
      lines = { { id = "bo_default", text = "Bring me twenty Gnarlpine fangs as proof of your deeds, and the Council will reward you for clearing the menace from Kalidar. I take no pleasure in the asking, but I'll take the fangs." } },
      choices = {
        { text = "The Council has decided. I'll see it done.", next = "BACK", reply = "Good. The decree is clear, and so should our hands be.", fx = { align = { order = 1 } } },
        { text = "I'll hunt them, but not because a council says so.", next = "BACK", reply = "Your reasons are your own affair, so long as the fangs are real. Go carefully.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    cruel = {
      lines = { { id = "cr_default", text = "It is cruel, and the Council knows it. But a furbolg mad with corruption will tear the throat from a child on this road, and I'd rather mourn them than bury our young." } },
      choices = {
        { text = "Mercy can be a blade, too.", next = "BACK", reply = "It can. I think the old Gnarlpine would understand, if any of them were left to ask.", fx = { align = { light = 1 } } },
        { text = "They chose to turn. They earned it.", next = "BACK", reply = "I don't think they chose anything, but the end is the same either way.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    redeem = {
      lines = { { id = "re_default", text = "Fel cones fall from the sick trees of this forest, corrupted seeds that billow green smoke. Gather some and give them to Foulhoof outside Dolanaar; he'll think you've brought him a harmless snack, and he'll learn otherwise." } },
      choices = {
        { text = "What will the cones do to him?", next = "cones" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    cones = {
      lines = { { id = "co_default", text = "Nothing he doesn't deserve. Syral Bladeleaf says the corruption that made those cones will turn back on whatever corruption eats them, and I am content not to ask how." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    council = {
      lines = { { id = "cu_default", text = "The elders who keep the laws of Teldrassil, so that the new forest grows as it should. They speak through Sentinels like me, and through Syral Bladeleaf and Kyra Starsong in Dolanaar." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    patrol = {
      lines = { { id = "pa_default", text = "Not on this road. If I stop, something stops me, and the Council would rather that didn't happen. Walk with me as far as the bridge if you've more to say." } },
      choices = { { text = "Lead on. Something else.", next = "BACK" } },
    },
    ne_pray = {
      lines = {
        { id = "npr_default", text = "The first of us were priestesses, in the war against the Legion. They took up bows only because the temple stood in the path of the demons. We pray so that we never forget we are Elune's before we are anyone's soldiers." },
      },
      choices = {
        { text = "What do you pray for?", next = "ne_pray2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ne_pray2 = {
      lines = {
        { id = "npr2_default", text = "That the arrow goes where it should, and nowhere else. A Sentinel who hits what she did not mean to hit has failed twice over, and I have seen it break better archers than me." },
      },
      choices = { { text = "Let's speak of something else, Sentinel.", next = "BACK", fx = { affinity = 1 } } },
    },
    w_list = {
      lines = {
        { id = "w_list_default", text = "Every name on it has harmed the forest, and every name has a line beside it saying how they might put it right. Most of the lines are filled in, which surprises people. The Council does not want punishment so much as repair." },
        { id = "w_list_w1", when = { class = "HUNTER" }, text = "Hunters appear on it more than most, I am sorry to say, for taking beasts the glade could not spare. Yours is not there, and I would like it to stay so." },
      },
      choices = {
        { text = "Whose line is still empty?", next = "w_list2" },
        { text = "That's more merciful than I expected.", next = "BACK", reply = "Mercy is cheaper than war, and it grows back. Most of the names on this list have already mended what they broke." },
      },
    },
    w_list2 = {
      lines = {
        { id = "w_list2_default", text = "One furbolg's, a Gnarlpine elder named in my list only as the Grey-muzzle, who sang to the saplings with us when Teldrassil was a seedling. He went mad with the rest of them, and I have left his line empty because I cannot think what he could do to mend it." },
      },
      choices = {
        { text = "Then leave it empty and hope.", next = "BACK", fx = { align = { order = -1 } }, reply = "That is what I have done for three years. Hope is a poor Sentinel, but I keep her." },
        { text = "The law must judge him like the others.", next = "BACK", fx = { align = { order = 1 } }, reply = "It will, if he comes to it. I only ask that it not be my arrow." },
        { text = "I'd like to talk about something else, Sentinel.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I patrol the road between Dolanaar and Darnassus and carry the Council's orders. It is enough." } },
    sentinels = { { id = "tp_sentinels", text = "We guard the forest while the druids sleep and the priestesses pray. Someone must stay awake." } },
    furbolgs = { { id = "tp_furbolgs", text = "The Gnarlpine have gone mad with corruption. The Council has set a bounty on them, and I carry it." } },
    _none = { { id = "tp_none", text = "That is not the Council's concern, and so it isn't mine." } },
  },
}

---------------------------------------------------------------------------
-- Porthannius
---------------------------------------------------------------------------
P:NPC {
  key = "porthannius", id = TODO_NPC("Porthannius"), name = "Porthannius",
  bible = "bibles/more_folk.md", role = "questgiver", tier = "quest", gender = "male",
  communities = { "shadowglen" }, temper = { "gentle", "earnest" }, values = { "kind", "dutiful" },
  notices = { "class", "race" },

  impression = {
    first = "He is apologetic in a kindly, slightly fussy way.",
    third = "{name} met Porthannius in Shadowglen, who sends herbs to the Dolanaar inn.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You're back in Shadowglen! Oh, I am glad, young one; I've been hoping someone kind would come by and keep me company." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Well, I'm still here, as you see, though I'm rather busy, so do say what you need." },
    { id = "g_hello", when = { ["not"] = { questDone = TODO_QUEST("Dolanaar Delivery") } }, text = "Greetings, young one. Can you offer me aid? It's a small thing, I promise." },
    { id = "g_back", when = { metBefore = true }, text = "Back in Shadowglen? I'm still here, as you see. The druids have kept me talking." },
    { id = "g_active", when = { questActive = TODO_QUEST("Dolanaar Delivery") }, text = "Is the package still in your pack? Keldamyr will be waiting, so don't dawdle too long." },
    { id = "g_done", when = { questDone = TODO_QUEST("Dolanaar Delivery") }, text = "Keldamyr has the herbs, then. Thank you; you've saved an old elf a long walk." },
  },

  notice = {
    { id = "n_herb", cat = "class", when = { profession = "Herbalism" },
      text = "Those are an herbalist's stained fingers, if I am any judge. Then you will carry my package the right way up, which is more than I can say for the last messenger." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "Another of Shadowglen's druids, freshly woken to the world. The Conservator speaks well of the young ones this season." },
    { id = "n_outsider", cat = "race", when = { race = { "Human", "Dwarf", "Gnome" } },
      text = "You're far from your own lands to be starting out in Shadowglen. The forest will be kind to you, if you're kind to it." },
  },

  start = "hello",
  nodes = {
    folk = {
      lines = { { id = "fk_default", text = "After so many seasons, I ought to. Conservator Ilthalaine watches the balance of the glade, Melithar Staghelm sees to the young who have just woken, and Tenaron Stormgrip sits atop Aldrassil and thinks about the tree itself. I carry word and bundles between them, since none of the three cares to leave his post." } },
      choices = {
        { text = "And which of them worries most?", next = "folk2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    folk2 = {
      lines = { { id = "fk2_default", text = "Tenaron, though he hides it best. He has had water drawn from the moonwell and sent up to Darnassus more than once this year, and a druid does not send vials to the Arch Druid's own people because he is content. I do not ask, and I do notice." } },
      choices = {
        { text = "The young should be told if the tree is ailing.", next = "BACK", reply = "Perhaps so. I think they will be, when Tenaron knows what to tell them, and no sooner.", fx = { align = { order = -1 } } },
        { text = "Let the elders be sure before they speak.", next = "BACK", reply = "That is my own feeling, young one. A half-known fear does more harm than a whole one.", fx = { align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "teldrassil" } } },
      },
    },
    xherb = {
      lines = { { id = "xh_default", text = "By all means, only do not loosen the twine. You will see the silverleaf is cut above the second joint so that the plant comes again, and the peacebloom is taken with the dew still on it. The druids here are particular, and they have made me so." } },
      choices = { { text = "It's well gathered. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    xbalance = {
      lines = { { id = "xb_default", text = "So he told me, and I wrote your tally in my record beside his. It is a hard first lesson, to be asked to kill in order to keep a place whole, and I thought no less of the young ones who came back quiet from it." } },
      choices = {
        { text = "It was needed. I'd do it again.", next = "BACK", reply = "That is the Conservator's own view, and he has kept this glade a long while. Good.", fx = { align = { order = 1 } } },
        { text = "It sat badly with me, needed or not.", next = "BACK", reply = "Then it sat as it should. I would worry for a druid's glade if it sat easily with everyone.", fx = { align = { order = -1 } } },
      },
    },
    xdruid = {
      lines = { { id = "xdr_default", text = "More grells than last year by a third, and bolder ones, and nightsabers ranging closer to Aldrassil than they ought. The webwood spiders at Shadowthread Cave are larger with every count as well. I only record it, but Ilthalaine reads my pages twice." } },
      choices = { { text = "I'll keep my own eyes open. Something else.", next = "BACK", fx = { learn = { "teldrassil" } } } },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          when = { ["not"] = { questDone = TODO_QUEST("Dolanaar Delivery") } }, text = "I am Porthannius. I have a package of herbs that must reach Dolanaar, but I still have business with the druids of Shadowglen and cannot yet leave. Would you take it to Innkeeper Keldamyr at the inn, along the road to the south?" },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Dolanaar Delivery") },
          text = "Follow the road south out of Shadowglen and you can't miss Dolanaar. Keldamyr keeps the inn there, and he'll know the herbs by their smell before you've unwrapped them." },
        { id = "h_done", when = { questDone = TODO_QUEST("Dolanaar Delivery") },
          text = "You delivered the herbs, and Keldamyr is satisfied, I hope. He's a fine host, and a fine friend, though we've seasons of talk between us still unspoken." },
      },
      again = {
        { id = "h_again3", text = "Yes, young one? I am glad of the company, truth be told, for counting grells is lonely work." },
        { id = "h_again", text = "Something else, young one?" },
        { id = "h_again2", text = "The druids won't miss me for a moment." },
      },
      choices = {
        { text = "What sort of herbs are they?", next = "herbs" },
        { text = "What business keeps you here?", next = "business" },
        { text = "Who is Keldamyr?", next = "keldamyr" },
        { when = { ["not"] = { questDone = TODO_QUEST("Dolanaar Delivery") } }, text = "You could carry it yourself in an afternoon.", next = "lazy" },
        { text = "You know the folk of Shadowglen well.", next = "folk" },
        { text = "I gather herbs myself. Let me see the bundle.", next = "xherb", when = { profession = "Herbalism" } },
        { text = "The Conservator set me to thinning the glade.", next = "xbalance", when = { questDone = TODO_QUEST("The Balance of Nature") } },
        { text = "I'm of the Circle. What did your count show?", next = "xdruid", when = { class = "DRUID" } },
        { text = "What will you do once your business here is done?", next = "w_done" },
        { text = "I'll be on my way.", next = "END" },
      },
    },

    herbs = {
      lines = { { id = "he_default", text = "Peacebloom and silverleaf, gathered in the glade, and a few others the druids grow by the moonwell. Keldamyr uses them for his guests: a tea for the weary, a poultice for the wounded, that sort of thing." } },
      choices = {
        { text = "Does he need them urgently?", next = "urgent" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    urgent = {
      lines = { { id = "ur_default", text = "Not urgently, but those who come down from Shadowglen are tired and bruised, and the Gnarlpine have made the road worse this season. Every guest he can mend is one less who goes to Darnassus to be mended." } },
      choices = {
        { text = "Then I'll hurry. They need it.", next = "BACK", reply = "You're kind. I'll tell the druids that Shadowglen's young ones are as good as they look.", fx = { align = { light = 1 } } },
        { text = "They'll manage. A bruise never killed anyone.", next = "BACK", reply = "Perhaps not, but it has made a great many people very cross. Go when you're ready.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    business = {
      lines = { { id = "bu_default", text = "The druids are watching the creatures of the glade more closely than usual. Something has troubled the grells and the nightsabers, and I've been helping them count and record what they find." } },
      choices = {
        { text = "What troubles them?", next = "trouble" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    trouble = {
      lines = { { id = "tr_default", text = "Corruption, the druids say, though they don't say it loudly. The new tree is young, and young trees catch sickness more easily than old ones; I trust the Conservator to watch it, and I count what I'm asked to count." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },

    keldamyr = {
      lines = { { id = "ke_default", text = "The innkeeper of Dolanaar, and as fine a host as you'll find on Teldrassil. He believes that heroes must rest when they can, and he'll tell you so at length." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    lazy = {
      lines = { { id = "la_default", text = "I could, and I'd spend the afternoon talking with Keldamyr and the evening walking back, and the druids would be waiting for me cross. Besides, the walk will do you more good than it would me." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    w_done = {
      lines = {
        { id = "w_done_default", text = "Walk down to Dolanaar myself, sit by Keldamyr's fire and complain about my knees, which I have been looking forward to for a month. Then I shall write up what the druids have counted and send it to the Enclave with a very long covering letter." },
      },
      choices = {
        { text = "Does anyone read your letters?", next = "w_done2" },
        { text = "You've earned a rest by the fire.", next = "BACK", reply = "I have, and my knees agree with you very loudly." },
      },
    },
    w_done2 = {
      lines = {
        { id = "w_done2_default", text = "Mathrengyl Bearwalker reads them, I believe, because he once wrote back to correct my spelling of a grell's name. I was mortified and delighted in equal measure. A letter that someone corrects is a letter that was read." },
      },
      choices = {
        { text = "A careful reader is a rare thing.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I had something else on my mind, Porthannius.", next = "BACK" },
      },
    },
  },

  topics = {
    advice = { { id = "tp_advice", text = "Keep to the road between Shadowglen and Dolanaar, young one. It is short, and the Sentinels watch it, which they cannot do for the woods." } },
    background = { { id = "tp_bg", text = "I help the druids of Shadowglen and send what's needed down to Dolanaar. Small work, but it matters to someone." } },
    teldrassil = { { id = "tp_teldrassil", text = "The World Tree is young yet, and young things need watching. I try to be one of the watchers." } },
    _none = { { id = "tp_none", text = "I'm afraid I couldn't say. Ask Keldamyr when you see him; he hears everything at that inn." } },
  },
}

---------------------------------------------------------------------------
-- Kal
---------------------------------------------------------------------------
P:NPC {
  key = "kal", id = TODO_NPC("Kal"), name = "Kal", title = "Druid Trainer",
  bible = "bibles/more_folk.md", role = "trainer", tier = "quest", gender = "male",
  communities = { "dolanaar" }, temper = { "calm", "patient" }, values = { "nature", "balance" },
  notices = { "class", "form" },

  impression = {
    first = "Every word he speaks sounds weighed and found sufficient.",
    third = "{name} met Kal, the druid trainer of Dolanaar, who sends young druids on to Mathrengyl Bearwalker in Darnassus.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Peace to you, friend. Dolanaar is gladder for your return, and so am I, in my own quiet way." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. Walk gently in Dolanaar, as I asked before, and we'll have no trouble between us." },
    { id = "g_hello", text = "Peace to you. Dolanaar welcomes those who walk gently." },
    { id = "g_druid", when = { class = "DRUID" }, text = "Excuse me, friend. Word has come for you from Darnassus." },
    { id = "g_back", when = { metBefore = true }, text = "You've returned. Good; there's more to learn." },
    { id = "g_done", when = { questDone = TODO_QUEST("Heeding the Call") }, text = "You've met Mathrengyl, and the bear walks with you now. I can see it in your shoulders." },
    { id = "dr_g_hi", when = { metBefore = true, class = "DRUID", minLevel = 20 }, text = "You've come back to Dolanaar, and you walk like a cat now as well as a bear. I'm glad you remember where you started." },
  },

  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "You've grown since Shadowglen. The Conservator would be pleased." },
    { id = "n_bear", cat = "form", when = { form = "bear" },
      text = "Ah, the bear. You wear it well, though you might stand more lightly in town." },
  },

  start = "hello",
  nodes = {
    kv_hunt = {
      lines = {
        { id = "kv_hunt_l", narr = "He considers the question as though turning a smooth stone over in his hand.", text = "We do, little sapling, though not as often as the Gnarlpine would have you believe. The cat hunts because it is a cat, and when I wear its shape, I hunt too. But I thank each deer before it falls, and I take nothing the forest cannot spare, because the balance is not a law. It is a debt." },
      },
      choices = {
        { text = "How do you know what the forest can spare?", next = "kv_hu_spare" },
        { text = "Do the Sentinels hunt the same way?", next = "kv_hu_sent" },
        { text = "Take only what's needed, and give thanks. That's the right way.", next = "kv_hu_thank", fx = { align = { light = 1 } } },
        { text = "The forest is food and nothing more. Thanks won't fill a belly.", next = "kv_hu_food", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else, Kal.", next = "BACK" },
      },
    },
    kv_hu_spare = {
      lines = { { id = "kv_hu_spare_l", text = "By listening, which I know is an unsatisfying answer. When the deer grow thin, I hunt less, and when the nightsabers grow bold near the moonwell, there are too many deer. The forest tells you, if you are quiet long enough to hear it." } },
      choices = {
        { text = "I'll try to listen more.", next = "BACK", reply = "You have already begun the first lesson.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    kv_hu_sent = {
      lines = { { id = "kv_hu_sent_l", text = "They hunt as soldiers hunt, quickly and well, and they waste nothing. The Sentinels and the druids have argued over the forest since long before Teldrassil was a seed, and we will argue over it long after. It is a friendly argument, mostly." } },
      choices = {
        { text = "Mostly friendly. I see.", next = "BACK", reply = "They have glaives, and we have bears. It keeps everyone polite." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    kv_hu_thank = {
      lines = { { id = "kv_hu_thank_l", text = "Many who wear the shapes understand less. The Gnarlpine took more than they were given, toward the end, and look at them now. Remember the debt, and the forest will remember you." } },
      choices = {
        { text = "I'll remember.", next = "BACK", reply = "Good. Go gently." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    kv_hu_food = {
      lines = { { id = "kv_hu_food_l", text = "A belly is filled either way, that is true. But a forest treated as a larder empties like one, and then you are hungry and alone in a dead wood. I have seen it happen on the mainland, little sapling, long before you were born." } },
      choices = {
        { text = "Perhaps thanks costs nothing, then.", next = "BACK", reply = "It costs a moment. That is all the forest asks." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Kal, and I teach the young druids of Dolanaar what they're ready to learn. Those who aren't druids I simply wish well, and that is a lesson too." },
        { id = "h_druid", when = { class = "DRUID", minLevel = 10 },
          text = "Mathrengyl Bearwalker has put out word that he wishes to speak with you. Your training as a druid is about to take on a new life, and he will train you himself, in the Cenarion Enclave of Darnassus, on the second floor of the Arch Druid's tree." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Heeding the Call") },
          text = "Mathrengyl awaits you in the Enclave. Don't keep him waiting; he's the Arch Druid's own assistant, and his patience is long but not endless." },
      },
      again = {
        { id = "h_again", text = "Is there more you would ask of me, little sapling?" },
        { id = "h_again2", text = "There's time; say what you will." },
      },
      choices = {
        { text = "Do druids hunt, or eat meat at all?", next = "kv_hunt" },
        { text = "Train me.", next = "BUSINESS", when = { class = "DRUID" } },
        { text = "Who is Mathrengyl Bearwalker?", next = "mathrengyl" },
        { text = "What happens when I meet him?", next = "bear", when = { class = "DRUID" } },
        { text = "What does a druid learn in Dolanaar?", next = "learn" },
        { text = "Dolanaar seems peaceful.", next = "peace" },
        { text = "Will I ever join the Claw or the Talon?", next = "ne_orders", when = { race = "NightElf", class = "DRUID" } },
        { text = "The Gnarlpine just tear through my Entangling Roots.", next = "d_roots", when = { class = "DRUID", minLevel = 8, maxLevel = 14 } },
        { text = "What comes after the bear, Kal?", next = "d_after", when = { class = "DRUID", minLevel = 10 } },
        { text = "The Gnarlpine were friends to the druids once.", next = "d_gnarl", when = { race = "NightElf" } },
        { text = "How did you come to teach here?", next = "w_teach" },
        { text = "Farewell, Kal.", next = "END" },
      },
    },

    d_roots = {
      lines = { { id = "dr_roots", text = "They will, because the Gnarlpine are strong and the roots of this young tree don't yet run deep. Hold them long enough to step back and think, and you've used the spell as it was meant to be used." } },
      choices = { { text = "Step back and think. Something else.", next = "BACK" } },
    },
    d_after = {
      lines = { { id = "dr_after", text = "After the bear comes the poison, then the sea, then the cat, each by a trial the Circle sets, and each sends you somewhere new: Auberdine, Moonglade, the lake and the coast. You'll be tired of boats before you're done, and you'll come to love the spell that takes you home to Moonglade.", fx = { learn = { "cenarion_circle" } } } },
      choices = { { text = "I'll pack for the boats. Something else.", next = "BACK" } },
    },
    d_gnarl = {
      big = true,
      lines = { { id = "dr_gnarl", text = "They were, and they guarded these woods beside us until something in the young tree's roots sickened them. Some in Dolanaar say we must put them down like rabid wolves and some say we must heal them, and the druids are as divided on it as everyone else." } },
      choices = {
        { text = "Heal them, if it can be done.", next = "BACK", reply = "That is the side I take on most days. It may not be possible, but someone should try.", fx = { align = { light = 1 } } },
        { text = "Put them down before they kill more.", next = "BACK", reply = "The Sentinels would agree, and they bury the dead, so I don't argue with them lightly.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind, Kal.", next = "BACK" },
      },
    },
    mathrengyl = {
      lines = { { id = "ma_default", text = "The direct assistant to Arch Druid Fandral Staghelm himself, and one of the most sage and august druids on Teldrassil. When he sends for a student, the student goes." } },
      choices = {
        { text = "Is he a hard teacher?", next = "mathrengyl2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    mathrengyl2 = {
      lines = { { id = "m2_default", text = "Hard, and fair, and very slow to praise. He'll ask more of you than I have, and he'll be right to, because the bear asks more of you than anything I've taught." } },
      choices = {
        { text = "Good. I want to be tested.", next = "BACK", reply = "You will be, I promise you. Remember that you asked.", fx = { align = { order = 1 } } },
        { text = "I'll learn at my own pace, whatever he asks.", next = "BACK", reply = "Mathrengyl will enjoy that conversation, I think. Go gently with each other.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    bear = {
      lines = { { id = "be_default", text = "He'll teach you the ways of the bear, and strength of body and heart. The bear is the first great shape, and the one that teaches a druid that strength and patience are the same thing seen from two sides." } },
      choices = {
        { text = "Strength and patience, the same?", next = "bear2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    bear2 = {
      lines = { { id = "b2_default", text = "A bear sleeps all winter and wakes with the strength to move a tree. You'll understand it once you've worn the shape, and not before, so don't trouble yourself with it now." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },

    learn = {
      lines = { { id = "le_default", text = "To heal, to strike with the forest's wrath, to tend the roots and the wounded alike. The great shapes come later; first a druid must learn to listen." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },

    peace = {
      lines = { { id = "pe_default", text = "Inside the village, yes. Outside, the Gnarlpine grow wilder each season, and the Sentinels walk the roads with their glaives drawn. Peace is something we keep, not something we're given." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    ne_orders = {
      lines = {
        { id = "nod_default", text = "If you have the patience, and the old orders take you, and you are willing to sleep in the barrow dens when the forest does not need you. The Claw takes those who hold their ground and the Talon takes those who watch the sky, so ask yourself which you are before you ask them." },
      },
      choices = {
        { text = "I hold my ground.", next = "BACK", reply = "Then the bear is waiting for you, and so is Mathrengyl in the Enclave.", fx = { trait = { brave = 1 } } },
        { text = "I watch the sky.", next = "BACK", reply = "Then learn patience from the owls of this island, for the Talon has little use for haste.", fx = { trait = { cautious = 1 } } },
      },
    },
    w_teach = {
      lines = {
        { id = "w_teach_default", text = "Mathrengyl asked it of me after I came back from the Dream, and I said yes because he asked so seldom. I had slept a long age, little sapling, and I woke to find the young ones in need of someone who would answer them slowly." },
      },
      choices = {
        { text = "Why slowly?", next = "w_teach2" },
        { text = "Does slowness really matter so much?", next = "w_teach2" },
      },
    },
    w_teach2 = {
      lines = {
        { id = "w_teach2_default", text = "Does the forest hurry? The young are in a hurry, and if you answer them quickly they learn the answer, not the patience, and patience is the one thing a druid cannot be given. They must sit with a question until it ripens." },
        { id = "w_teach2_w1", when = { class = "DRUID" }, text = "You will feel it already, the pull to be done with each lesson. Let it pass. The bear does not hurry, and neither should the one who learns from her." },
      },
      choices = {
        { text = "Patience is its own lesson.", next = "BACK", fx = { trait = { patient = 1 } } },
        { text = "Let me ask you about something else, Kal.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I teach the young druids of Dolanaar, and send them on to Darnassus when they are ready." } },
    cenarion_circle = { { id = "tp_circle", text = "Every druid of Teldrassil is a child of the Circle. Mathrengyl and the Arch Druid lead it from the Enclave." } },
    _none = { { id = "tp_none", text = "I don't know. The forest doesn't tell me everything, and I've learned not to mind." } },
  },
}

---------------------------------------------------------------------------
-- Keldas
---------------------------------------------------------------------------
P:NPC {
  key = "keldas", id = TODO_NPC("Keldas"), name = "Keldas", title = "Pet Trainer",
  bible = "bibles/more_folk.md", role = "trainer", tier = "service", gender = "male",
  communities = { "dolanaar" }, temper = { "warm", "patient" }, values = { "nature", "kind" },
  notices = { "class", "pet" },

  impression = {
    first = "He talks to the animals before he talks to their owners.",
    third = "{name} met Keldas, the pet trainer of Dolanaar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Hello, friend, and hello to your companion! Come, let's see how you've both grown." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hello. Let's see your companion, and let's see how you've been treating it." },
    { id = "g_hello", text = "Hello, and hello to whoever's with you, if anyone is." },
    { id = "g_pet", when = { pet = { type = "Beast" } }, text = "And who is this? Hello, {pet}. Your hunter can wait a moment." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Let me see how your companion's coming along." },
  },

  notice = {
    { id = "n_dwarf", cat = "class", when = { race = "Dwarf", class = "HUNTER" },
      text = "A dwarf hunter! Your people favour bears and boars, I'm told, and good stout ones. I should like to meet one, if you ever bring it this far." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter. Have you found your first companion yet, or are you still looking?" },
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Your {pet} looks well fed and well treated. That's half of what I teach, and you've already learned it." },
  },

  start = "hello",
  nodes = {
    talk = {
      lines = { { id = "tk_default", text = "Always, because the animal will tell me the truth. A hunter says the bond is strong, and then I watch the beast flinch when a hand is raised, and I know what I am really here to mend. I say nothing sharp about it, and I simply begin with the hand." } },
      choices = {
        { text = "And when the hunter won't learn?", next = "talk2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    talk2 = {
      lines = { { id = "tk2_default", text = "Then I tell Dazalar, and he has a quiet word, and usually that is enough. Once it was not, and the nightsaber walked back into the glade of her own accord, and nobody here stopped her. A beast is a companion and never a possession, whatever was paid for the collar." } },
      choices = {
        { text = "You did right to let her go.", next = "BACK", reply = "The hunter didn't think so, at the time, though he came back a year later and said it.", fx = { align = { light = 1 } } },
        { text = "A tamed beast belongs to its hunter.", next = "BACK", reply = "So some believe, and their beasts know it. I would ask you to watch your own companion's eyes when you say that.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    stable = {
      lines = { { id = "sb_default", text = "Every day. Seriadne houses and feeds them, and I see to their schooling, and she tells me which ones were restless in the night before I have even asked. Between us we know every companion that has passed through Dolanaar this past century, and a fair number of their hunters." } },
      choices = { { text = "A good arrangement. Something else.", next = "BACK" } },
    },
    sick = {
      lines = { { id = "sk_default", text = "No, they are not, and you have a good eye to have seen it. The nightsabers nearest Ban'ethil have turned short-tempered, and the owls about the Oracle Glade fly by day as if something drove them from their roosts. I do not let my students tame from either place until the druids can tell me why." } },
      choices = {
        { text = "What do the druids say?", next = "sick2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    sick2 = {
      lines = { { id = "sk2_default", text = "That the tree is young and that young things take ill easily, which is what they say of everything this season. Denalan at Lake Al'Ameth is franker than most, and he tells me the plants have changed too. I trust the beasts' judgment above anyone's, and the beasts are uneasy." } },
      choices = { { text = "Then I'll watch them as I travel. Something else.", next = "BACK", fx = { learn = { "teldrassil" } } } },
    },
    xdruid = {
      lines = { { id = "xd_default", text = "A druid's way is the deepest there is, for you can ask the cat what troubles her in her own shape. I envy it a little. If you pass the kennels as a nightsaber, go gently, because my students' beasts will not know what to make of you." } },
      choices = { { text = "I'll walk past on two legs. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Keldas, and I help hunters teach their companions what they need to know. The beasts do most of the learning; I mostly teach the hunters to listen." },
      },
      again = {
        { id = "h_again3", text = "That young strider behind me has finished sulking, so I've a moment." },
        { id = "h_again", text = "Anything else, friend? Your companion looks as though he wants a treat." },
        { id = "h_again2", text = "My owl is listening, and so am I." },
      },
      choices = {
        { text = "Train my pet.", next = "BUSINESS", when = { class = "HUNTER" } },
        { text = "How do you train a beast?", next = "train" },
        { text = "What beast should I tame here?", next = "tame", when = { class = "HUNTER" } },
        { text = "Animals don't need teaching. They need leading.", next = "leading" },
        { text = "You talk to the animals before their owners.", next = "talk" },
        { text = "Seriadne keeps the stable here. You must work together.", next = "stable" },
        { text = "Not all the island's beasts are as they should be.", next = "sick" },
        { text = "I'm no hunter, but I've always had a way with animals.", next = "xdruid", when = { class = "DRUID" } },
        { text = "My companion grows more loyal. How does that work?", next = "hr_loyal", when = { class = "HUNTER", minLevel = 10 } },
        { text = "How does my companion learn new skills?", next = "hr_skills", when = { class = "HUNTER", minLevel = 10 } },
        { text = "Good day.", next = "END" },
      },
    },

    train = {
      lines = { { id = "tr_default", text = "Patiently, and with respect. A beast learns what you show it, so if you show it fear, it learns fear, and if you show it trust, it learns to put itself between you and harm." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    tame = {
      lines = { { id = "ta_default", text = "The nightsabers of the glades are the pride of our people, quick and quiet. The striders are sturdier than they look, and the owls are clever, if you can stand the hooting." } },
      choices = {
        { text = "Dazalar sent me to learn the beast's ways.", next = "dazalar" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    dazalar = {
      lines = { { id = "da_default", text = "You're in good hands. Dazalar teaches the taming and I teach what comes after, and between the two of us we've sent a great many fine pairs out into the world." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },

    leading = {
      lines = { { id = "le_default", text = "Some hunters think so, and their beasts follow them, right up until the day they don't. A companion who trusts you will follow you anywhere, and one who only obeys will follow you only as far as it must." } },
      choices = {
        { text = "Trust, then. You've convinced me.", next = "BACK", reply = "Good. Your companion will thank you, in its way.", fx = { align = { order = -1 } } },
        { text = "Obedience keeps a beast alive in a fight.", next = "BACK", reply = "I'll grant you that, so long as you're there to give the order.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hr_loyal = {
      lines = {
        { id = "hrl_default", text = "Slowly, the way any friendship does. A new companion is unruly, testing you, and if you feed it well and fight beside it, it becomes submissive, then dependable, then faithful, and after a long while the two of you will simply be best friends, which is the word we use for it, though it hardly covers it." },
      },
      choices = {
        { text = "And the more loyal it is, the more it can learn?", next = "hr_loyal2" },
        { text = "Let me take this another way, Keldas.", next = "BACK" },
      },
    },
    hr_loyal2 = {
      lines = {
        { id = "hrl2_default", text = "Exactly so. A beast that trusts you will let you teach it more, and you will find you have more to give it as its loyalty grows. That is the part I train, so come and see me whenever it has grown, and we will see what it is ready for." },
      },
      choices = { { text = "I'll bring it back often.", next = "BACK", fx = { affinity = 1 } } },
    },
    hr_skills = {
      lines = {
        { id = "hrs_default", text = "Some things I can teach it here, like holding its ground and taking a blow for you. Other things you must learn yourself, by taming a wild beast that already knows the trick, living with it a while until you understand how it does it, and then teaching that to the companion you keep." },
      },
      choices = {
        { text = "So I tame one beast to teach another?", next = "hr_skills2" },
        { text = "I have another question for you, Keldas.", next = "BACK" },
      },
    },
    hr_skills2 = {
      lines = {
        { id = "hrs2_default", text = "You do, and you let the first one go again afterward, with thanks. The cats of Teldrassil can teach you a good deal about claws, and the owls about diving, so watch every beast you meet and ask yourself what it knows that yours does not." },
      },
      choices = { { text = "Watch every beast. I will.", next = "BACK" } },
    },
  },

  topics = {
    cenarion_circle = { { id = "tp_cenarion_circle", text = "The druids ask me how the beasts are faring before they ask anyone else. I take that as the highest compliment I am likely to get." } },
    teldrassil = { { id = "tp_teldrassil", text = "The beasts were the first to notice that something on this island is amiss. They usually are, if anyone troubles to watch them." } },
    advice = { { id = "tp_advice", text = "Feed your companion before yourself at the end of a day's march. It costs you a few minutes and buys you a great deal." } },
    background = { { id = "tp_bg", text = "I train hunters' companions in Dolanaar. The beasts are better students than the hunters." } },
    _none = { { id = "tp_none", text = "I couldn't tell you. Ask me about beasts, and I'll be more use." } },
  },
}

---------------------------------------------------------------------------
-- Meri Ironweave
---------------------------------------------------------------------------
P:NPC {
  key = "meri", id = TODO_NPC("Meri Ironweave"), name = "Meri Ironweave", title = "Armorer & Shieldcrafter",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service", gender = "female",
  communities = { "dolanaar" }, temper = { "brisk", "cheerful" }, values = { "craft", "practical" },
  notices = { "class", "kit" },

  impression = {
    first = "She seems faintly amused by her own name.",
    third = "{name} met Meri Ironweave, the armorer of Dolanaar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Mail, shields, and a strap or two, friend. For you, I'll fit them properly." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Mail, shields, straps. Tell me what you need, and quickly." },
    { id = "g_hello", text = "Mail, shields, and a strap or two. What do you need?" },
    { id = "g_back", when = { metBefore = true }, text = "Still standing? Good, then my shields are doing their work." },
  },

  notice = {
    { id = "n_dwarf", cat = "class", when = { race = "Dwarf" },
      text = "A dwarf! Go on, then, say it. Ironweave. I've heard every jest your people have, and I've started keeping a tally of the good ones." },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "A warrior. You'll want a shield before you go near the Gnarlpine, trust me." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter? I've some light mail that won't spoil your aim, if you're interested." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Something light and well riveted, because you look like someone who'll run before you stand, and I don't say that as an insult. Tell me, do you mean to fight up close or from a distance?" },
      },
      choices = {
        { text = "Up close. I want to see their eyes.", next = "x5_ask2" },
        { text = "From a distance, if I can help it.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Then I'll put the weight where you need it and none where you don't. You'd be amazed how many young ones walk out of here wearing iron in all the wrong places because a cousin told them it looked brave." },
      },
      choices = {
        { text = "Looking brave won't save anyone.", next = "BACK", reply = "No, but it sells a lot of shields, so I don't complain too loudly." },
        { text = "I'd like to talk about something else, Meri.", next = "BACK" },
      },
    },
    x5_furbolg = {
      lines = {
        { id = "x5_furbolg_default", text = "By the dents. A furbolg used to strike once and pull back, and now they strike three times in the same place, as if they've lost the sense to stop. There's a shield on my wall with the rim folded nearly in half." },
      },
      choices = {
        { text = "That sounds like madness, not strength.", next = "x5_furbolg2" },
      },
    },
    x5_furbolg2 = {
      lines = {
        { id = "x5_furbolg2_default", text = "Aye, and madness is the worse of the two, because strength gets tired. I've told Shalomon and he went quiet for a whole day, which is a lot even for him." },
      },
      choices = {
        { text = "Then we should fight them before it spreads.", next = "BACK", reply = "Perhaps you are right. The young often see the fire before the old do.", fx = { align = { light = -1 } } },
        { text = "Madness can be cured, if someone tries.", next = "BACK", reply = "I hope Tarindrella and the druids find the cure before I run out of rims.", fx = { align = { light = 1 } } },
        { text = "Keep the rims coming. What else?", next = "BACK" },
      },
    },
    young = {
      lines = { { id = "yo_default", text = "Most of them do, I'm glad to say, and they come back with dents to show me as if I were their mother. Sentinel Kyra Starsong sends them up to Ban'ethil, and Tallonkai sends them to Gaerolas at the barrow, and I get to see what the Gnarlpine did to my shields on the way." } },
      choices = {
        { text = "What do the dents tell you?", next = "young2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    young2 = {
      lines = { { id = "yo2_default", text = "That the furbolgs are hitting harder than they used to. I've a shield on the back wall with the boss stove right in, and the girl who carried it swears a single Gnarlpine did it with a club. Ten years ago they'd have run from a raised voice." } },
      choices = {
        { text = "Then the young ones shouldn't be sent at all.", next = "BACK", reply = "I've thought it, some nights. But somebody must go, and I'd rather it were someone carrying my work.", fx = { align = { light = 1 } } },
        { text = "Hard knocks make hard fighters. Send them.", next = "BACK", reply = "When the fighter lives through them. That's my half of the bargain.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "furbolgs" } } },
      },
    },
    smiths = {
      lines = { { id = "sm_default", text = "All three, and good ones. Shalomon sells the blades and says about six words a day, Jeena Featherbow strings the bows, and Sinda cuts the leathers. We share one fire in the cold months, and I do all the talking for the four of us." } },
      choices = {
        { text = "Shalomon seems heavy-hearted.", next = "smiths2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    smiths2 = {
      lines = { { id = "sm2_default", text = "He is, bless him. He minds what his blades are used for, and it weighs on him more each season. I tell him that a shield is only ever a kindness, and that he ought to have taken up my trade, and once in a while he nearly smiles." } },
      choices = { { text = "He's lucky in his neighbour. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    xdwarf = {
      lines = { { id = "xd_default", text = "Ha! That's one for the tally, though it's the commonest. No beard, but I'll match rings with any smith in Ironforge, and I once made a dwarf from the boats admit my rivets were tidy, which I'm told is as near as your people come to weeping." } },
      choices = { { text = "Tidy is high praise. Something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    xsmith = {
      lines = { { id = "xs_default", text = "Gladly. Each ring's riveted, never butted, with a flat peen so nothing catches the cloth under it, and I work four into one the old way. It takes a week for a shirt, and I've never had one come back split." } },
      choices = { { text = "That's patient work. Something else.", next = "BACK" } },
    },
    xwar = {
      lines = { { id = "xw_default", text = "Then take the round one with the iron rim, and keep your elbow tucked. Kyra Windblade teaches the stance at the edge of the village, and she'll tell you what I do: the shield isn't there to hide behind, it's there so somebody else can." } },
      choices = { { text = "So somebody else can. I'll remember that.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Meri Ironweave, armorer and shieldcrafter of Dolanaar. Most of what I sell goes out the door on young shoulders heading for the Gnarlpine or the Fel Rock." },
      },
      again = {
        { id = "h_again3", text = "I can link rings in my sleep, so you'll not be keeping me from anything!" },
        { id = "h_again", text = "I've a rim cooling that I'd like to look at, but I can listen." },
        { id = "h_again2", text = "Can I mend or sell you anything more, before the light goes?" },
      },
      choices = {
        { text = "Let me see your wares.", next = "BUSINESS" },
        { text = "Ironweave? That's not a night elf name.", next = "name" },
        { text = "What should a newcomer wear?", next = "newcomer" },
        { text = "You must know which young ones come back.", next = "young" },
        { text = "Dolanaar's other smiths are your neighbours.", next = "smiths" },
        { text = "Any beard hidden, then?", next = "xdwarf", when = { race = "Dwarf" } },
        { text = "I've worked a forge. Show me how you close the rings.", next = "xsmith", when = { profession = "Blacksmithing" } },
        { text = "I'll be holding the line with this shield.", next = "xwar", when = { class = { "WARRIOR", "PALADIN" } } },
        { text = "What's the shield on the wall with the dent?", next = "w_dent" },
        { text = "What would you make for me, if I asked?", next = "x5_ask" },
        { text = "Furbolgs are hitting harder, you said. How do you know?", next = "x5_furbolg" },
        { text = "Good day.", next = "END" },
      },
    },

    name = {
      lines = { { id = "na_default", text = "It is now, since it's mine. My family took it for our craft, weaving rings of iron into mail, and the dwarves who come through always laugh and ask whether I've a beard hidden somewhere." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    newcomer = {
      lines = { { id = "ne_default", text = "Something that lets you run. The Gnarlpine are strong and the spiders at the Fel Rock are quick, and a newcomer in heavy armor tends to stand still and learn about both." } },
      choices = {
        { text = "Better to stand and fight than run.", next = "BACK", reply = "Then buy a shield, and buy the stout one. I'll be here when you need the next.", fx = { align = { honor = 1 } } },
        { text = "Running away is sound tactics.", next = "BACK", reply = "The soundest there is, and it's kept a great many young elves alive. Take the light mail, then.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w_dent = {
      lines = {
        { id = "w_dent_default", text = "That one came back last month on the arm of a young warrior from the Gnarlpine camps, and the dent is from a furbolg's club. They swing harder than they did a year ago, and I hung it up so the next lot would see." },
      },
      choices = {
        { text = "Did the warrior come back whole?", next = "w_dent2" },
        { text = "A furbolg club against a shield. Ouch.", next = "w_dent2" },
      },
    },
    w_dent2 = {
      lines = {
        { id = "w_dent2_default", text = "A broken wrist and a very proud grin. She told me the shield held, which it did, and I told her the wrist did not, which it didn't. I'm making her a better rim now, out of my own pocket, because she reminded me of myself at that age." },
        { id = "w_dent2_w1", when = { class = "WARRIOR" }, text = "You're the type that goes into places like Fel Rock on purpose, I can tell. Come and see me after, so I can see what they did to you." },
      },
      choices = {
        { text = "She was lucky to have you.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let me ask you about something else, Meri.", next = "BACK" },
      },
    },
  },

  topics = {
    sentinels = { { id = "tp_sentinels", text = "Kyra Starsong's Sentinels wear leather, but they send their recruits to me for a shield first. Sensible girls." } },
    teldrassil = { { id = "tp_teldrassil", text = "Everything rusts on this island, and faster each year, I'd swear. I oil my stock twice as often as my mother did." } },
    explorers_league = { { id = "tp_explorers_league", text = "A dwarf from the boats looked at my mail for an hour and then asked who my master was. I said my mother, and he took his hat off." } },
    furbolgs = { { id = "tp_furbolgs", text = "The Gnarlpine hit harder every season. I can read it in the shields that come back to me." } },
    advice = { { id = "tp_advice", text = "Oil your mail after rain, every time. This island's damp will rust a shirt in a week if you let it." } },
    background = { { id = "tp_bg", text = "I sell mail and shields in Dolanaar. It's honest work, and it keeps the young ones alive." } },
    _none = { { id = "tp_none", text = "I wouldn't know. Ask me about rivets and I'll talk your ear off." } },
  },
}

---------------------------------------------------------------------------
-- Shalomon
---------------------------------------------------------------------------
P:NPC {
  key = "shalomon", id = TODO_NPC("Shalomon"), name = "Shalomon", title = "Weaponsmith",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service", gender = "male",
  communities = { "dolanaar" }, temper = { "quiet", "dry" }, values = { "craft", "respect" },
  notices = { "class", "race" },

  impression = {
    first = "He says little and means all of it.",
    third = "{name} met Shalomon, the weaponsmith of Dolanaar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Blades and staves, friend. Take all the time you need. I'll find you the best." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Blades and staves. Choose, and pay." },
    { id = "g_hello", text = "Blades and staves. Take your time choosing." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Did the last blade serve you well?" },
  },

  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "A druid. I keep a few staves of Teldrassil wood, fallen and never cut. I thought you would wish to know that before you asked." },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "You hold yourself like someone who's been taught by a good master. The Warrior's Terrace, or your own people?" },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf. You'll find my steel light by your standards, I expect, but you'll also find it doesn't break." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "I have not, because the answer does not change the blade. But I will ask you this, since you offer: when you are done with it, will you bring it back, or bury it with you?" },
      },
      choices = {
        { text = "I'll bring it back for the next one.", next = "x5_ask2" },
        { text = "I'll be buried with it, I expect.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Either is fitting. I have a rack of blades brought back, and each one I have mended and sold again, so that something of the old owner goes out into the world with the new." },
      },
      choices = {
        { text = "That's a good way to honour a blade.", next = "BACK", reply = "It is the only way I know." },
        { text = "Can we turn to something else, Shalomon?", next = "BACK" },
      },
    },
    x5_kyra = {
      lines = {
        { id = "x5_kyra_default", text = "She buys a new edge each season and returns the old one notched. I read the notches the way some read letters, and they have told me more of what happens on the Ban'ethil road than she ever does." },
      },
      choices = {
        { text = "What did the last one tell you?", next = "x5_kyra2" },
      },
    },
    x5_kyra2 = {
      lines = {
        { id = "x5_kyra2_default", text = "That she has fought something with very hard skin, which is not a furbolg, and she would not say what. I think the Fel Rock has more in it than sprites." },
      },
      choices = {
        { text = "Then I'll go and see for myself.", next = "BACK", reply = "Take a heavier blade than you think you need." },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    fire = {
      lines = { { id = "fi_default", text = "We do. Meri Ironweave talks, Jeena Featherbow mends her strings, and I listen. It is the best hour of my day, though I have never found the way to say so to either of them." } },
      choices = {
        { text = "Meri worries for you.", next = "fire2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    fire2 = {
      lines = { { id = "fi2_default", text = "I know it, and I am sorry to be a cause of worry. She believes a shield is a kindness and a blade is a grief, and she is not wrong. But someone must sell the blades, and it had better be someone who takes no pleasure in it." } },
      choices = {
        { text = "That is exactly who should sell them.", next = "BACK", reply = "So I tell myself each morning. It is good to hear it in another voice.", fx = { align = { honor = 1 } } },
        { text = "A trade you grieve over is the wrong trade.", next = "BACK", reply = "Perhaps. I have thought of bows, or of ploughs. But the Gnarlpine would not wait while I learned.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    once = {
      lines = { { id = "on_default", text = "I did, at Hyjal, with a great many others. I will not make a tale of it. I came home and found that I could no longer bear to sharpen an edge for my own hand, and so I sharpen them for others, who still can." } },
      choices = {
        { text = "What do you tell the young who buy from you?", next = "once2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    once2 = {
      lines = { { id = "on2_default", text = "To come back. I say it to every one, and Sentinel Kyra Starsong has told me it has become a kind of blessing among her recruits, which I never intended. If it helps even one of them remember to turn for home, I do not mind." } },
      choices = { { text = "It's a good blessing. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    xsmith = {
      lines = { { id = "xs_default", text = "Slowly, in water from the moonwell, and never twice. Our steel is folded thin and trusts its edge more than its weight. A dwarf would call it a kitchen knife, until he had seen it turn a furbolg's club without a notch." } },
      choices = { { text = "I'd like to see that. Something else.", next = "BACK" } },
    },
    xguard = {
      lines = { { id = "xg_default", text = "Then I will not grieve over this one. Tallonkai Swiftroot will tell you where the Gnarlpine press hardest, and Athridas Bearmantle will tell you why. Listen to both before you draw it." } },
      choices = { { text = "I'll hear them first. Something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Shalomon, and I sell weapons to those who must defend Dolanaar and the roads beyond it. I would rather sell fewer, but there's no sign of that happening soon." },
      },
      again = {
        { id = "h_again3", text = "There is no hurry, and the blades are in less." },
        { id = "h_again", text = "What more would you have of me?" },
        { id = "h_again2", text = "Say it, and I will answer." },
      },
      choices = {
        { text = "Show me your weapons.", next = "BUSINESS" },
        { text = "You'd rather sell fewer? That's odd, for a merchant.", next = "fewer" },
        { text = "What weapon suits me?", next = "suits" },
        { text = "Meri says you share a fire in the cold months.", next = "fire" },
        { text = "You carried a blade yourself once, I think.", next = "once" },
        { text = "Light steel has its uses. Tell me how you temper it.", next = "xsmith", when = { profession = "Blacksmithing" } },
        { text = "I'll use what I buy to guard this village.", next = "xguard", when = { race = "NightElf" } },
        { text = "What do you think when a blade comes back?", next = "w_back" },
        { text = "You haven't asked what I'll use your blade for.", next = "x5_ask" },
        { text = "Kyra Starsong buys from you?", next = "x5_kyra" },
        { text = "Good day.", next = "END" },
      },
    },

    fewer = {
      lines = { { id = "fe_default", text = "When I was young, Teldrassil was barely a sapling and the forest asked nothing of us but care. Each blade I sell means something on this island needs killing. Now the Gnarlpine have gone mad, and I sell more every season." } },
      choices = {
        { text = "Weapons protect. There's no shame in selling them.", next = "BACK", reply = "No shame, perhaps. But no joy either, and I'd like a little joy in my work.", fx = { align = { light = 1 } } },
        { text = "The forest has always needed killing. That's nature.", next = "BACK", reply = "Perhaps that is nature, and perhaps you are right. I'll sell the blades either way.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    suits = {
      lines = {
        { id = "su_default", text = "Whatever you can hold without thinking about it. A blade you have to think about is a blade that slows you down." },
        { id = "su_rogue", when = { class = "ROGUE" }, text = "Something short and sharp, by the look of you, and something you can hide. I'll not ask why." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    w_back = {
      lines = {
        { id = "w_back_default", text = "That it was used, which is what I made it for, and that its owner is alive, which is what I hoped. Then I look at the edge to see what it struck, and that tells me what this island is becoming." },
      },
      choices = {
        { text = "What is it becoming?", next = "w_back2" },
        { text = "You read a blade like a book.", next = "BACK", reply = "Better than a book, for a blade cannot lie about what it struck." },
      },
    },
    w_back2 = {
      lines = {
        { id = "w_back2_default", text = "Harder. Two years ago the notches were from wood and the odd grell. Now there is furbolg bone in them, and Fel Rock stone, and once something green I could not clean off. I keep that blade under my bench, and I do not sell it." },
      },
      choices = {
        { text = "Someone should know about the green.", next = "BACK" },
        { text = "Let's speak of something else, Shalomon.", next = "BACK" },
      },
    },
  },

  topics = {
    sentinels = { { id = "tp_sentinels", text = "They are the reason I can sell fewer blades than I otherwise would. I am grateful to them every day." } },
    burning_legion = { { id = "tp_burning_legion", text = "I was at Hyjal. I do not speak of it, and I ask you not to press me." } },
    teldrassil = { { id = "tp_teldrassil", text = "The tree is young, and the creatures on it have grown fierce too quickly. I do not understand it, and I arm people against it all the same." } },
    furbolgs = { { id = "tp_furbolgs", text = "The Gnarlpine were neighbours once. I think of that with every blade I hand across." } },
    advice = { { id = "tp_advice", text = "Come back. That is all the advice I have, and I give it to everyone." } },
    background = { { id = "tp_bg", text = "I sell weapons in Dolanaar. More every season, for worse reasons every season." } },
    _none = { { id = "tp_none", text = "I don't know. I keep to my blades." } },
  },
}

---------------------------------------------------------------------------
-- Danlyia
---------------------------------------------------------------------------
P:NPC {
  key = "danlyia", id = TODO_NPC("Danlyia"), name = "Danlyia", title = "Food & Drink",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service", gender = "female",
  communities = { "dolanaar" }, temper = { "cheerful", "chatty" }, values = { "hospitality", "friendly" },
  notices = { "race", "weary" },

  impression = {
    first = "She tells you who is quarrelling with whom while wrapping your bread.",
    third = "{name} met Danlyia, who sells food and drink in Dolanaar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Hungry? Thirsty? Both, friend? Come in, and I'll give you the freshest of everything!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hungry? Thirsty? Food's on the table. Pay first." },
    { id = "g_hello", text = "Hungry? Thirsty? Both? Come in, everything's fresh today." },
    { id = "g_back", when = { metBefore = true }, text = "There you are again! I saved you a moonberry, or I meant to." },
  },

  notice = {
    { id = "n_druid", cat = "race", when = { class = "DRUID" },
      text = "A druid! Kal will have been at you about balance already, I expect. Have a pear, it's the only balanced thing I sell." },
    { id = "n_weary", cat = "weary", when = { resting = true },
      text = "You look worn through. Eat something before Keldamyr sees you, or he'll give you a lecture about rest." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome! I've some cheese from Darnassus you might like; I'm told it's not as good as Ironforge's, but it's closer." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Oh, you're in it already! Keldamyr says you tip well and Aldia says you buy too little rope, and somebody saw you talking to that satyr in the woods, though I didn't believe a word of it." },
      },
      choices = {
        { text = "I did talk to him. He seemed harmless.", next = "x5_ask2" },
        { text = "I'd never go near that satyr.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Well, now I know what's true, and so will half the village by supper, I'm sorry to say. Sentinel Kyra Starsong will want to hear it from you before she hears it from me, so do go and see her." },
      },
      choices = {
        { text = "Gossip does more harm than good.", next = "BACK", reply = "I know, I know, and I still can't stop.", fx = { align = { order = 1 } } },
        { text = "Talk is free. Let them talk.", next = "BACK", reply = "I always say so, friend.", fx = { align = { order = -1 } } },
        { text = "Wonderful. I suppose I'm famous now. What else?", next = "BACK" },
      },
    },
    x5_zenn = {
      lines = {
        { id = "x5_zenn_default", text = "Not the old folk, who know a satyr when they see one. It's the young ones who think he's a funny old creature with a sad story, and they go into the woods to bring him things, and come back without telling anyone what they brought." },
      },
      choices = {
        { text = "What does he ask them for?", next = "x5_zenn2" },
      },
    },
    x5_zenn2 = {
      lines = {
        { id = "x5_zenn2_default", text = "Bits of animals, I hear, and nothing good. Kyra won't tell me what, which means it's worse than I imagine, and I imagine a great deal." },
      },
      choices = {
        { text = "I'll warn the young ones I meet.", next = "BACK" },
        { text = "Poor young ones. Something else?", next = "BACK" },
      },
    },
    quarrel = {
      lines = { { id = "qu_default", text = "Well, since you ask. Zarrin and Nyoma are not speaking, because he changed her soup recipe in front of a student, and Syral Bladeleaf has told Tallonkai Swiftroot twice that he frets too much about the furbolgs, which only makes him fret more. It is all very gentle, as quarrels go, but it is what we have." } },
      choices = {
        { text = "And what does Tallonkai fret about?", next = "quarrel2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    quarrel2 = {
      lines = { { id = "qu2_default", text = "The Gnarlpine, friend, and I think he is right to. They were quiet neighbours at Ban'ethil when I was young, and now they snarl at the road and paint themselves with something green that glows. Athridas Bearmantle has been sending young ones up there to find out what has got into them." } },
      choices = {
        { text = "The village should stop bickering and stand together.", next = "BACK", reply = "Oh, it will, when it matters. We only bicker because nothing has frightened us quite enough yet.", fx = { align = { order = 1 } } },
        { text = "A little bickering keeps a village honest.", next = "BACK", reply = "Exactly! Nobody thanks me for it, mind.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "furbolgs" } } },
      },
    },
    island = {
      lines = { { id = "is_default", text = "Near enough! The pears and moonberries grow along the road to Darnassus, the cheese comes down from the city, and the water I draw at the moonwell with Corithras Moonrage's leave. He blesses it, I think, or at any rate he looks at it very seriously." } },
      choices = {
        { text = "Has the food changed since the tree was planted?", next = "island2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    island2 = {
      lines = { { id = "is2_default", text = "What a clever question. The fruit grows faster than it ever did on the mainland, and bigger, and Denalan down at the lake says some of the plants have gone strange besides. My pears are only large, thank Elune, and I mean to keep selling them until one of them looks back at me." } },
      choices = { { text = "I'll check mine before I bite. Something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    xnelf = {
      lines = { { id = "xn_default", text = "You see, I am doing the village a service! Somebody has to carry the news from the inn to the moonwell and back, and it might as well be someone who brings bread with it. Which village was yours? I shall know someone there, I always do." } },
      choices = { { text = "I'll tell you when the bread's wrapped. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    xcook = {
      lines = { { id = "xc_default", text = "Nyoma's, for the bread, and my grandmother's for everything else. If you want to learn properly, Zarrin teaches at the inn, but for pity's sake praise Nyoma's soup in front of him and let me watch." } },
      choices = { { text = "I'll keep out of that quarrel. Something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Danlyia, and I keep Dolanaar fed when Keldamyr's kitchen is busy. Bread, water, cheese and fruit, all of it from the island, or near enough." },
      },
      again = {
        { id = "h_again3", text = "Oh, do ask! I've been dying to tell somebody something all morning." },
        { id = "h_again", text = "I've time, the bread's still rising." },
        { id = "h_again2", text = "Pull up a seat, friend; I have news enough for a week." },
      },
      choices = {
        { text = "Let me see what you have.", next = "BUSINESS" },
        { text = "What's the news in Dolanaar?", next = "news" },
        { text = "You and Keldamyr are rivals, then?", next = "keldamyr" },
        { text = "So who is quarrelling with whom this week?", next = "quarrel" },
        { text = "Everything from the island, you said.", next = "island" },
        { text = "I grew up in a village like this. Nothing stays secret.", next = "xnelf", when = { race = "NightElf" } },
        { text = "I cook a little. Whose recipes do you use?", next = "xcook", when = { profession = "Cooking" } },
        { text = "Who's your best customer?", next = "w_best" },
        { text = "What's the gossip about me, then?", next = "x5_ask" },
        { text = "Do people in Dolanaar really go to Zenn?", next = "x5_zenn" },
        { text = "Good day.", next = "END" },
      },
    },

    news = {
      lines = { { id = "ne_default", text = "The Gnarlpine have been seen near the road again, and the Sentinels are all grim about it. And Zenn Foulhoof, that dreadful satyr by the lake, has been trying to get young adventurers to hunt for him, so if he asks, say no." } },
      choices = {
        { text = "What's wrong with helping him?", next = "zenn" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    zenn = {
      lines = { { id = "ze_default", text = "He's a satyr, friend, and satyrs serve nothing but their own hungers. The Council knows everything that happens on this island, too, so if you help him, you'll hear about it from a Sentinel soon enough." } },
      choices = {
        { text = "Good advice. I'll stay clear of him.", next = "BACK", reply = "Good. I'd hate to see you turned into an example.", fx = { align = { order = 1 } } },
        { text = "I'll judge him for myself.", next = "BACK", reply = "Well, don't say I didn't warn you. Come and tell me how it goes.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    keldamyr = {
      lines = { { id = "ke_default", text = "Rivals? Goodness, no. He has the inn and the beds, and I have the bread and the gossip, and we each send folk to the other. He just thinks everyone should rest more, and I think everyone should eat more." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    w_best = {
      lines = {
        { id = "w_best_default", text = "Sentinel Kyra Starsong, without a doubt, and she will never admit it. She comes by at the end of every watch for a pear and a heel of bread, and she eats it standing up while she watches the road, and she always pays twice what it costs." },
      },
      choices = {
        { text = "Why twice?", next = "w_best2" },
        { text = "A Sentinel with a sweet tooth?", next = "sa_sweet" },
      },
    },
    sa_sweet = {
      lines = {
        { id = "sa_sweet_1", text = "Only for pears, and only from my stall, though she would sooner face a furbolg than say so. I save her the ripest one under the counter every evening." },
      },
      choices = {
        { text = "I won't tell her you said so.", next = "BACK" },
      },
    },
    w_best2 = {
      lines = {
        { id = "w_best2_default", text = "She says the second coin is for the gossip, which she pretends not to listen to. Then she asks me, very casually, whether anyone has seen anything on the road to Ban'ethil, and I tell her everything, and she nods and goes." },
      },
      choices = {
        { text = "You're half a scout yourself.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I have another question for you, Danlyia.", next = "BACK" },
      },
    },
  },

  topics = {
    sentinels = { { id = "tp_sentinels", text = "Kyra Starsong hasn't smiled in a month, and when a Sentinel stops smiling I start baking extra. That's how serious it is." } },
    teldrassil = { { id = "tp_teldrassil", text = "Everything grows so big here! My pears, the spiders, the opinions. It's the tree, they say." } },
    cenarion_circle = { { id = "tp_cenarion_circle", text = "The druids are dears, but you cannot get a plain answer out of one. I asked Kal the time once and heard about the seasons." } },
    furbolgs = { { id = "tp_furbolgs", text = "The Gnarlpine used to trade honey for my bread at the edge of the village. Now Tallonkai won't let me walk the Ban'ethil road alone." } },
    advice = { { id = "tp_advice", text = "Eat something before you go up to the Fel Rock, friend. Everyone who comes back from there says they lost their appetite for a week." } },
    background = { { id = "tp_bg", text = "I sell food and drink in Dolanaar. I also know everyone's business, but that's free." } },
    _none = { { id = "tp_none", text = "Oh, I haven't heard a thing about that, and I hear most things. Ask Keldamyr?" } },
  },
}

---------------------------------------------------------------------------
-- Tarindrella
---------------------------------------------------------------------------
P:NPC {
  key = "tarindrella", id = TODO_NPC("Tarindrella"), name = "Tarindrella",
  bible = "bibles/more_folk.md", role = "questgiver", tier = "quest", gender = "female",
  communities = { "shadowglen" }, temper = { "watchful", "gentle" }, values = { "nature", "dutiful" },
  notices = { "class", "race" },

  impression = {
    first = "Tarindrella is a dryad who has come back to Shadowglen after years away, because something foul is growing on the creatures of the new World Tree. She is gentle in manner and entirely serious about what she has found.",
    third = "{name} met the dryad Tarindrella in Shadowglen, who is tracing a taint among the glade's creatures.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You have come back, young one, and the glade sighs gladly at your step. Sit with me, and let the forest hear your voice again." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You have returned. The glade is listening, young one, and it does not care for what it hears in your walk today." },
    { id = "g_hello", text = "Softly, young one. The glade is listening, and I should like to know what it hears when you walk in it." },
    { id = "g_back", when = { metBefore = true }, text = "You have come back to me. The forest remembers your step, and so do I." },
    { id = "g_active", when = { questActive = TODO_QUEST("The Woodland Protector") }, text = "Have you the fel moss? Handle it with a leaf, never with your bare fingers." },
    { id = "g_done", when = { questDone = TODO_QUEST("The Woodland Protector") }, text = "The moss is burned and the ash is buried deep. You did the glade a service, and I have told the Conservator so." },
  },

  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "A young druid, newly woken. Then you may feel it as I do, a sourness under the green, like a note sung a little flat." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter. You will have seen it in the eyes of the grells before you loosed, a meanness that was not there in years past." },
    { id = "n_outsider", cat = "race", when = { race = { "Human", "Dwarf", "Gnome" } },
      text = "A child of the far lands, here under Aldrassil! The trees do not know your scent yet. Walk gently, and they will learn it." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Your eyes, and your patience, and a little of your courage, young one. The grells are only the first sign, and I need someone to walk to the furbolg barrow at Ban'ethil and tell me whether the moss is there too." },
      },
      choices = {
        { text = "I'll go. The forest needs a protector.", next = "BACK", reply = "Thank you, little one. Go softly, and come back to tell me what you see." },
        { text = "Couldn't you go yourself?", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "In their madness, they would see a daughter of Cenarius and lose what little reason they have left, for the furbolgs know me. You they do not know, and you may walk closer than I can." },
      },
      choices = {
        { text = "Then I'll go in your place.", next = "BACK", reply = "Then go gently, and the wood will thank you." },
        { text = "Let me ask something else first.", next = "BACK" },
      },
    },
    x5_ilthalaine = {
      lines = {
        { id = "x5_ilthalaine_default", text = "He did, and he is wiser than he lets on. He counts the beasts of the glen every season, and when the count of grells doubled, he did not shrug as others might have. He called for help, and I came." },
      },
      choices = {
        { text = "Do the druids of Shadowglen trust a dryad?", next = "x5_ilthalaine2" },
      },
    },
    x5_ilthalaine2 = {
      lines = {
        { id = "x5_ilthalaine2_default", text = "Some trust me as they would trust Cenarius himself, and some remember that my father fell to the orcs in Ashenvale and wonder why his children did not come sooner. I do not blame either, for I wonder too." },
      },
      choices = {
        { text = "You're here now. That's what matters.", next = "BACK", reply = "You are kind, young one." },
        { text = "I have another question for you, Tarindrella.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Tarindrella, a daughter of Cenarius and a keeper of the wood. I had not thought to walk under this tree, for it was raised without my father's blessing. But the forest spirits whispered of a taint in Shadowglen, and I could not stay away." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("The Woodland Protector") }, text = "The grells and grellkin to the north-west carry a moss upon them that is not of this world. Gather it from them, eight pieces if you can, so that I may see how far it has spread." },
        { id = "h_done", when = { questDone = TODO_QUEST("The Woodland Protector") }, text = "It was fel moss, as I feared, and it grows on the grells because something has fed it. The Gnarlpine furbolgs carry it too, I think. Tell Melithar that the dryad's worry was well founded." },
      },
      again = {
        { id = "h_again", text = "Patience is the wood's gift, young one, and I have learned it." },
        { id = "h_again2", text = "What more would you know? Speak softly, and I will answer the same way." },
        { id = "h_again3", text = "Something else? The spirits and I are listening." },
      },
      choices = {
        { text = "What brings a dryad to Shadowglen?", next = "why" },
        { text = "What is the taint you sense?", next = "taint" },
        { text = "The tree was raised without Cenarius's blessing?", next = "blessing" },
        { text = "I burned the moss. What fed it, do you think?", next = "xdone", when = { questDone = TODO_QUEST("The Woodland Protector") } },
        { text = "I am of the Circle. Teach me to hear what you hear.", next = "xdruid", when = { class = "DRUID" } },
        { text = "I've never met one of your kind. What are you?", next = "xrace", when = { race = { "Human", "Dwarf", "Gnome" } } },
        { text = "What is it like, to be a daughter of Cenarius?", next = "w_father" },
        { text = "What do you need from me, Tarindrella?", next = "x5_ask" },
        { text = "Conservator Ilthalaine noticed it first?", next = "x5_ilthalaine" },
        { text = "Walk in peace, Tarindrella.", next = "END" },
      },
    },
    why = {
      lines = {
        { id = "why_default", text = "The moths and the mice of Shadowglen have been uneasy for a season, and a forest speaks first through its least creatures. The small things called, and I came. Melithar Staghelm sensed that I was near, and he was wise enough to send someone to ask rather than assume." },
      },
      choices = {
        { text = "The druids here didn't notice themselves?", next = "why2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    why2 = {
      lines = {
        { id = "why2_default", text = "Conservator Ilthalaine noticed that the beasts were too many and too bold, and he set the young to thinning them. That was sound. But he looked at the numbers, and I looked at the fur, and the answer was in the fur." },
      },
      choices = {
        { text = "The druids should have looked closer.", next = "BACK", reply = "Perhaps. But they are few, and the tree is vast, and they asked for help when it was offered.", fx = { align = { order = -1 } } },
        { text = "They did their duty. You saw what they couldn't.", next = "BACK", reply = "That is kindly put, and true. We each see a different part of the wood.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    taint = {
      lines = {
        { id = "taint_default", text = "A growth, green and faintly bright, that clings to the grells like lichen to a stone. It is fel moss, a thing that feeds where demon magic has touched. It makes the creature that bears it quarrelsome first, and cruel after." },
      },
      choices = {
        { text = "Demon magic, on Teldrassil?", next = "taint2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    taint2 = {
      lines = {
        { id = "taint2_default", text = "So it would seem, and I do not yet know whence. The Legion was broken at Hyjal, but its leavings are in the soil of half Kalimdor, and this tree drank from that soil as it grew. I would rather you heard that from me than guessed it." },
      },
      choices = {
        { text = "Better to know. Something else.", next = "BACK", fx = { learn = { "fel_moss" } } },
      },
    },
    blessing = {
      lines = {
        { id = "blessing_default", text = "It was. The Arch Druid Staghelm and his followers planted Teldrassil to win back what our people lost at Hyjal, and they did not wait for the consent of Nature or the Aspects. I do not say this to shame them. I say it because a tree with no blessing has no shield." },
      },
      choices = {
        { text = "They were wrong to plant it. Pride has a price.", next = "BACK", reply = "And the wood pays it before the planters do. Yet the tree lives, and living things deserve tending.", fx = { align = { order = 1 } } },
        { text = "They saved their people's home. I'd have done it too.", next = "BACK", reply = "Many would. I only ask that those who planted it now watch over it as closely as I do.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK", fx = { learn = { "teldrassil" } } },
      },
    },
    xdone = {
      lines = {
        { id = "xdone_default", text = "Something in the furbolgs' barrow at Ban'ethil should have been left buried, and the grells have been stealing scraps of it. Athridas Bearmantle in Dolanaar fears the same. When you go south, tell him what we burned here." },
      },
      choices = {
        { text = "I'll carry word to Athridas. Something else.", next = "BACK", fx = { learn = { "furbolgs" } } },
      },
    },
    xdruid = {
      lines = {
        { id = "xdruid_default", text = "Then sit, and be still, and do not try. Let the nearest sound go, and the next, until you hear the one beneath them, which is the wood breathing. Where the breath catches, there is the hurt. It took me a hundred years, so do not be discouraged by an afternoon." },
      },
      choices = {
        { text = "I'll begin this afternoon. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xrace = {
      lines = {
        { id = "xrace_default", text = "I am a dryad, a daughter of the forest lord Cenarius, with a deer's four legs and a woman's two hands, and I do admire how hard you are trying not to stare. We keep the wild places. You are the first of your people I have spoken with, and you are less noisy than I was told." },
      },
      choices = {
        { text = "I'll take that as praise. Something else.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    w_father = {
      lines = {
        { id = "w_father_default", text = "It is like being a branch of a very old tree, and feeling the wind in the trunk before it reaches you. Since my father fell, there is a stillness in that trunk where the wind used to be, and all of his daughters feel it." },
      },
      choices = {
        { text = "He fell? How?", next = "w_father2" },
        { text = "I'm sorry for your loss.", next = "BACK", reply = "Thank you. The wind will come back to the trunk one day, I think, though perhaps not in my season." },
      },
    },
    w_father2 = {
      lines = {
        { id = "w_father2_default", text = "In Ashenvale, against the orcs, when their warlord had drunk the blood of a demon. Your kind and mine have made a kind of peace since then, but we dryads remember. That is part of why I came here, though this tree was raised without his blessing: someone must listen for him." },
        { id = "w_father2_w1", when = { race = "Orc" }, text = "You are one of those people, and I do not hate you. The one who struck him paid for it, and the demon is dead. But you will understand why I do not smile." },
      },
      choices = {
        { text = "Grief and peace can live together.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let's speak of something else, Tarindrella.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_background", text = "I am a dryad, a keeper of the wood. I came to Shadowglen because its smallest creatures were afraid." } },
    fel_moss = { { id = "tp_fel_moss", text = "It grows where demon magic has touched, and it turns a creature's temper before it turns its heart. Burn it, and bury the ash." } },
    teldrassil = { { id = "tp_teldrassil", text = "The tree is young and unblessed, and so it sickens easily. I would see it tended, whatever I think of its planting." } },
    cenarion_circle = { { id = "tp_cenarion_circle", text = "The druids are my father's students, and I love them as an elder sister does: dearly, and with some exasperation." } },
    _none = { { id = "tp_none", text = "The wood has not told me that, young one. Ask the druids of Aldrassil, who read more than I do." } },
  },
}

---------------------------------------------------------------------------
-- Dazalar
---------------------------------------------------------------------------
P:NPC {
  key = "dazalar", id = TODO_NPC("Dazalar"), name = "Dazalar", title = "Hunter Trainer",
  bible = "bibles/more_folk.md", role = "trainer", tier = "quest", gender = "male",
  communities = { "dolanaar" }, temper = { "quiet", "exacting" }, values = { "patience", "nature" },
  notices = { "class", "pet" },

  impression = {
    first = "Dazalar trains Dolanaar's hunters and gives each of them a taming rod and a long silence in which to think about what they are doing. He measures a student by how the beast looks at them afterward.",
    third = "{name} met Dazalar, who trains hunters in Dolanaar.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You walk more quietly now. Good; the forest has noticed, and so have I, and you're welcome here." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You still walk loudly. Stand there, with the wind behind you, and tell me what you need before the beasts hear you." },
    { id = "g_hello", text = "You walk loudly. That can be mended. What brings you to me?" },
    { id = "g_hunter", when = { class = "HUNTER" }, text = "A hunter. Stand there, where the wind is behind you, and tell me what you smell." },
    { id = "g_back", when = { metBefore = true }, text = "You return. Let me see how you carry your bow before you speak." },
    { id = "g_done", when = { questDone = TODO_QUEST("Taming the Beast") }, text = "You have a companion at your side, and it chose to stay. Good. That is all the proof I ask." },
    { id = "g_path", when = { any = { { questActive = TODO_QUEST("The Hunter's Path") }, { questActive = TODO_QUEST("Taming the Beast") } } }, text = "You come to be tested, and the beasts of Teldrassil will do the testing. I only hand you the rod and watch." },
    { id = "g_trained", when = { questDone = TODO_QUEST("Training the Beast") }, text = "The hunter who went to Darnassus with a beast at heel. It gladdens me to see you both again." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Your {pet} watches me and does not hide behind you. You have been fair to it, and it shows." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Your string hand is steady, but your eyes go to the target too soon. Watch the ground first, and the beast will tell you where it means to go." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Dazalar. I teach those of Dolanaar who would hunt, and before I teach them to kill I teach them to befriend, for a hunter alone in the forest is only half a hunter." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Taming the Beast") }, text = "Take the rod and find the beast I named. Stand your ground while it tests you, and do not strike it. When it stops fighting, it has decided, and you will know." },
        { id = "h_done", when = { questDone = TODO_QUEST("Taming the Beast") }, text = "You have tamed the stalker, the owl and the spider, and released each as I asked. Now choose one for yourself, and go to Jocaste in Darnassus, who will teach you to train it." },
      },
      again = {
        { id = "h_again", text = "Say it, and I will answer in as few words as it needs." },
        { id = "h_again2", text = "Would you learn more of the bow and the beast?" },
        { id = "h_again3", text = "Even the forest will wait a moment." },
      },
      choices = {
        { text = "Train me.", next = "BUSINESS", when = { class = "HUNTER" } },
        { text = "How does a hunter tame a beast?", next = "tame" },
        { text = "Which beasts do you send your students to?", next = "beasts" },
        { text = "Keldas says you leave the schooling to him.", next = "keldas" },
        { text = "Why make me release the ones I tamed?", next = "xrelease", when = { questDone = TODO_QUEST("Taming the Beast") } },
        { text = "I hunt with a rifle. Does that offend you?", next = "xdwarf", when = { race = "Dwarf", class = "HUNTER" } },
        { text = "A druid needs no rod. The beasts know me.", next = "xdruid", when = { class = "DRUID" } },
        { text = "My companion stays now. What do I owe it?", next = "hr_owe", when = { class = "HUNTER", minLevel = 10 } },
        { text = "Which of the three should I keep, Dazalar?", next = "hr_keep", when = { class = "HUNTER", questActive = TODO_QUEST("Taming the Beast") } },
        { text = "The Sentinels ride nightsabers. Is that the same bond?", next = "ne_saber", when = { race = "NightElf" } },
        { text = "Keen eyes, Dazalar.", next = "END" },
      },
    },
    tame = {
      lines = {
        { id = "tame_default", text = "By standing still while it tries to drive you off. The rod carries a small enchantment that lets the beast feel your intent, and nothing more. If your intent is to own it, it will fight until one of you falls. If it is to walk beside it, it will tire of fighting and look at you." },
      },
      choices = {
        { text = "And if it never stops fighting?", next = "tame2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    tame2 = {
      lines = {
        { id = "tame2_default", text = "You were not ready, or it was not, and you let it go and try another day. I have had students who took a season to tame a single owl. They are among my best now, because they learned what the quick ones never had to." },
      },
      choices = {
        { text = "Patience is the hunter's first weapon.", next = "BACK", reply = "It is the only one I teach first. The bow comes after.", fx = { align = { order = 1 } } },
        { text = "A season for one owl? I'd find a faster way.", next = "BACK", reply = "There are faster ways. The beasts they make do not stay when the leash breaks.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    beasts = {
      lines = {
        { id = "beasts_default", text = "Three, each harder than the last. A nightsaber stalker, for courage, since it will come straight at you. A strigid screecher, for patience, since it will not. And a webwood lurker from the caves, for nerve, since nobody likes to hold still before a spider." },
      },
      choices = {
        { text = "A spider, of all creatures? What's the lesson?", next = "beasts2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    beasts2 = {
      lines = {
        { id = "beasts2_default", text = "Would you love only what pleases you, and call that a lesson? The forest is not made only of things we find beautiful, and a hunter who befriends the cat and not the spider has learned nothing. Few keep the lurker, but all remember it." },
      },
      choices = {
        { text = "I'll remember it too. Something else.", next = "BACK", fx = { trait = { curious = 1 } } },
      },
    },
    keldas = {
      lines = {
        { id = "keldas_default", text = "I do. I can bring a beast and a hunter together, and after that I have little to say to either. Keldas has the gift of talking to them both, and Seriadne houses them between lessons. A village does well when each does the part that suits him." },
      },
      choices = {
        { text = "Three hands, one craft. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xrelease = {
      lines = {
        { id = "xrelease_default", text = "So that you would know you could. The first taming is a lesson, and a lesson is not a companion. A hunter who cannot open his hand does not have a friend, only a captive. Now that you have let three go, the fourth will trust that you might." },
      },
      choices = {
        { text = "It was hard, and it was right.", next = "BACK", reply = "Hard and right, yes. That is how it is learned properly. Go and choose well.", fx = { align = { light = 1 } } },
        { text = "It seemed a waste of three good beasts.", next = "BACK", reply = "They are still in the forest, and still good. Nothing was wasted but your wish to keep them.", fx = { align = { light = -1 } } },
      },
    },
    xdwarf = {
      lines = {
        { id = "xdwarf_default", text = "It startles me, and it startles the game for a league around. But I have seen your people shoot, and they do not miss, and a clean death is a clean death. I would only ask that you tame with the rod and not the noise." },
      },
      choices = {
        { text = "Rod first, thunder after. Something else.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    xdruid = {
      lines = {
        { id = "xdruid_default", text = "They know you as kin, and that is a different bond from mine, and perhaps a deeper one. Kal teaches your path, by the moonwell. I will say only that a beast which walks beside a hunter does so by choice, each morning, and I have always thought that worth the trouble." },
      },
      choices = {
        { text = "Chosen each morning. That's well said.", next = "BACK" },
      },
    },
    hr_owe = {
      big = true,
      lines = {
        { id = "hro_default", text = "Food it likes, given before it asks, and your attention, given every day. A companion's loyalty grows slowly, from unruly to faithful over many months, and it can fall in a single hungry week, so if it ever looks at the trees as if they called to it, feed it and stay." },
        { id = "hro_pet", when = { pet = { type = "Beast" } }, text = "Look at {pet} and tell me, not with words. Food it likes, given before it asks, and your attention every day; its loyalty grows over months and can fall in one hungry week, so feed it before you feed yourself." },
      },
      choices = {
        { text = "It eats before I do. Always.", next = "BACK", reply = "Then it will follow you into places you would not go alone. That is the whole of the bargain.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "It's a beast. It'll eat when the hunt's done.", next = "BACK", reply = "Then one morning you will wake alone, and you will have earned it. Mind me.", fx = { align = { honor = -1 } } },
        { text = "What happens if it does leave?", next = "hr_owe2" },
      },
    },
    hr_owe2 = {
      lines = {
        { id = "hro2_default", text = "It goes back to the forest, and it does not come back for you, and you will feel it as a hollowness in your chest for a long time. I lost a strigid owl that way when I was young and proud, and I have not been proud since." },
      },
      choices = { { text = "I won't let that happen.", next = "BACK", fx = { trait = { kind = 1 } } } },
    },
    hr_keep = {
      lines = {
        { id = "hrk_default", text = "That is not mine to say, and if I said it you would keep the wrong one. The stalker will hunt beside you and the owl will see for you and the spider will wait with you, so ask yourself which of those you most need, and then which you most like, and if the answers differ, trust the second." },
      },
      choices = { { text = "Trust the second. I'll remember.", next = "BACK" } },
    },
    ne_saber = {
      lines = {
        { id = "nsa_default", text = "Close to it, and older than it. The Sentinels' sabers are bred and raised among them from cubs, as war companions are, while a hunter goes out into the wild and asks a grown beast to come home with her. Both are bonds, but only one of them begins with a stranger." },
      },
      choices = {
        { text = "Which is the stronger bond?", next = "ne_saber2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ne_saber2 = {
      lines = {
        { id = "nsa2_default", text = "The one that was chosen, by both of you, with neither of you owing the other anything at the start. That is why I make my students release their first beasts, so they learn the choosing before they learn the keeping." },
      },
      choices = { { text = "I understand now. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    background = { { id = "tp_background", text = "I teach hunters in Dolanaar. First the taming, then the bow, and never the other way about." } },
    furbolgs = { { id = "tp_furbolgs", text = "The Gnarlpine frighten the game toward the village and then follow it. My students have had more targets than I wished them." } },
    teldrassil = { { id = "tp_teldrassil", text = "The beasts of this tree are larger than their kin on the mainland, and quicker to anger. I teach my students to notice it." } },
    advice = { { id = "tp_advice", text = "Feed your companion before you feed yourself. It is watching to see which of you matters more." } },
    _none = { { id = "tp_none", text = "I do not know. I know tracks and wind, and little that cannot be read from them." } },
  },
}

---------------------------------------------------------------------------
-- Huntress Nhemai
---------------------------------------------------------------------------
P:NPC {
  key = "nhemai", id = TODO_NPC("Huntress Nhemai"), name = "Huntress Nhemai",
  bible = "bibles/more_folk.md", role = "guard", tier = "service", gender = "female",
  communities = { "dolanaar" }, temper = { "terse", "alert" }, values = { "dutiful", "loyal" },
  notices = { "class", "race" },

  impression = {
    first = "Huntress Nhemai rides the road between Dolanaar and Darnassus beside Moon Priestess Amara, and her eyes are on the trees even when she is speaking. She says what is needed and no more.",
    third = "{name} met Huntress Nhemai, who guards Moon Priestess Amara on the Darnassus road.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, friend. Walk where you like. The verges are safe enough with you about." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Keep to the middle of the road. The verges are not safe, and neither, I think, are you." },
    { id = "g_hello", text = "Keep to the middle of the road, traveler. The verges belong to the Gnarlpine this season." },
    { id = "g_back", when = { metBefore = true }, text = "You again. The road has been kind to you so far." },
    { id = "g_done", when = { questDone = TODO_QUEST("The Road to Darnassus") }, text = "The ambushers are thinned, and the Priestess rides easier. You have a huntress's thanks." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "You watch the left treeline while I watch the right. Good. I did not have to ask." },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "A warrior on foot. If the furbolgs come, stand by the Priestess's saber and let us do the riding." },
    { id = "n_outsider", cat = "race", when = { race = { "Human", "Dwarf", "Gnome" } },
      text = "An outlander on the temple road. The Priestess says you are welcome. I say stay where I can see you, and we shall both be right." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Look up when you ride that road. The Gnarlpine hide in the branches now, which they never used to do. A furbolg is heavy and slow in a tree, but they drop on a rider from above, and a mount that is struck from above throws its rider." },
      },
      choices = {
        { text = "Do they ever drop on Amara?", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Once, and I put an arrow through the furbolg before it reached her. She healed the furbolg's wound after, and it ran off into the woods, and I have not decided whether that was kind or foolish." },
      },
      choices = {
        { text = "Mercy is never foolish.", next = "BACK", reply = "Amara would agree, and I will not argue with her.", fx = { align = { light = 1 } } },
        { text = "You should have finished the job.", next = "BACK", reply = "I would have, if she had let me.", fx = { align = { light = -1 } } },
        { text = "Mercy or not, she lives. Another question.", next = "BACK" },
      },
    },
    x5_saber = {
      lines = {
        { id = "x5_saber_default", text = "Rhosha. Yaeliura will tell you her own Shalana is faster, which is untrue, and I will not argue it, because Rhosha does the arguing for me on the road." },
      },
      choices = {
        { text = "Where did you find Rhosha?", next = "x5_saber2" },
      },
    },
    x5_saber2 = {
      lines = {
        { id = "x5_saber2_default", text = "On the slopes below Darnassus, as a cub too small to keep up with her mother. Lelanai on the Warrior's Terrace showed me how to raise her, and she has carried me through more ambushes than I have counted." },
      },
      choices = {
        { text = "A good saber is worth more than gold.", next = "BACK" },
        { text = "I'd like to talk about something else, Huntress.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Huntress Nhemai. Yaeliura and I ride escort for Moon Priestess Amara from Dolanaar to the city gate and back. The Gnarlpine have taken to lying in wait near the path to Ursal's den, so we no longer ride it carelessly." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("The Road to Darnassus") }, text = "The Priestess has asked you to deal with the ambushers. They gather in the hollows either side of the road west of here. Strike the ones with the green on their fur first." },
      },
      again = {
        { id = "h_again", text = "These eyes stay on the trees, but I am listening." },
        { id = "h_again2", text = "Keep it brief." },
        { id = "h_again3", text = "Something more, traveler? I watch the road while we speak." },
      },
      choices = {
        { text = "Does a priestess really need huntresses?", next = "escort" },
        { text = "Tell me about the ambushes.", next = "ambush" },
        { text = "Who is Ursal?", next = "ursal" },
        { text = "You ride well. Who trained your saber?", next = "xhunter", when = { class = "HUNTER" } },
        { text = "I'd ride escort with you, if you'd have me.", next = "xnelf", when = { race = "NightElf" } },
        { text = "Do Sentinels and hunters train together?", next = "hunt_sent", when = { class = "HUNTER" } },
        { text = "What is Moon Priestess Amara like on the road?", next = "w_amara" },
        { text = "You ride with your eyes on the trees. Why?", next = "x5_ask" },
        { text = "What's your saber's name?", next = "x5_saber" },
        { text = "Safe road, Huntress.", next = "END" },
      },
    },
    escort = {
      lines = {
        { id = "escort_default", text = "She would tell you that she does not. Amara walks the road for the sake of those who use it, and she would do so alone. The Temple asked two of us to see that she did not, and we have never regretted the posting." },
      },
      choices = {
        { text = "You admire her.", next = "escort2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    escort2 = {
      lines = {
        { id = "escort2_default", text = "I have ridden behind her for many years. When the furbolgs first attacked, she dismounted to tend one of theirs that Yaeliura had shot. I thought it folly. The creature wept, and went back into the trees, and that stretch of road was quiet for a month." },
      },
      choices = {
        { text = "Mercy like that is strength.", next = "BACK", reply = "So I have come to think. I did not learn it easily.", fx = { align = { light = 1 } } },
        { text = "Mercy like that gets escorts killed.", next = "BACK", reply = "It may yet. That is what we are here for.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ambush = {
      lines = {
        { id = "ambush_default", text = "They come from both sides at once, four or six together, and they go for the mounts first. A year ago a Gnarlpine would not have dared the road at all. Now they do it at midday, with something green and shining matted in their fur." },
      },
      choices = {
        { text = "Has anyone been lost?", next = "ambush2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ambush2 = {
      lines = {
        { id = "ambush2_default", text = "Two travelers, before we began riding the full length. None since. Sentinel Shayla Nightbreeze walks this road as well, and carries the Council's bounty on Gnarlpine fangs, so between us there is always a blade within call." },
      },
      choices = {
        { text = "Then it's well kept. Something else.", next = "BACK", fx = { learn = { "furbolgs" } } },
      },
    },
    ursal = {
      lines = {
        { id = "ursal_default", text = "The Gnarlpine's great bear, the Mauler, who dens up the path to the north. He is older than this tree and twice as ill-tempered. The furbolgs revere him, and I suspect they ambush here because it is his doorstep." },
      },
      choices = {
        { text = "Kill the Mauler and the ambushes end.", next = "BACK", reply = "Perhaps. Or they find a new totem and a new road. But I would not weep for him.", fx = { align = { order = -1 } } },
        { text = "Leave the old bear. He's not the cause.", next = "BACK", reply = "No. The cause is whatever glows in their fur, and that is the druids' to find.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhunter = {
      lines = {
        { id = "xhunter_default", text = "I trained her myself, from a cub, on the slopes below the city. Lelanai on the Warrior's Terrace breeds the best of the line, and Dazalar in Dolanaar taught me to be worth her. You sit a hunter's seat. Keep your weight further back in a turn." },
      },
      choices = {
        { text = "Further back. I'll try it. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xnelf = {
      lines = {
        { id = "xnelf_default", text = "Then fall in behind Yaeliura and keep ten paces. Do not speak unless you see something, and if you see something, do not speak, point. We shall see by the bridge whether you ride as well as you offer." },
      },
      choices = {
        { text = "Ten paces, and silent. Something else first.", next = "BACK" },
      },
    },
    hunt_sent = {
      lines = {
        { id = "hst_default", text = "Often, and the hunters teach us more about tracking than we will admit in front of them. We teach them to stand a watch through the whole night, and they teach us to find what has walked past a watch without being seen." },
      },
      choices = {
        { text = "And the beasts? Do Sentinels tame them?", next = "hunt_sent2" },
        { text = "Can we turn to something else, Huntress?", next = "BACK" },
      },
    },
    hunt_sent2 = {
      lines = {
        { id = "hst2_default", text = "We ride sabers raised from cubs, but we do not go out into the wild and tame a grown beast as you do. I tried once, with a nightsaber stalker on this very road, and I have the scar on my wrist to show how it went." },
      },
      choices = { { text = "It takes practice. Something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    w_amara = {
      lines = {
        { id = "w_amara_default", text = "Quiet, until something goes wrong, and then very loud indeed. She prays the whole length of the road under her breath, and when the Gnarlpine came at us last spring she turned and called down the moonlight before I had my glaive free." },
      },
      choices = {
        { text = "Then why does she need you?", next = "w_amara2" },
        { text = "A fierce priestess.", next = "BACK", reply = "Fierce when she must be, and gentle the moment it is over. I have never seen her lose her temper, only her patience." },
      },
    },
    w_amara2 = {
      lines = {
        { id = "w_amara2_default", text = "Somebody must strike first, and she will not. She heals the furbolgs she has just wounded, if she can reach them, and Yaeliura and I hold the others off while she does it. It is the strangest duty I have ever had, and I would not give it up." },
        { id = "w_amara2_w1", when = { class = "PRIEST" }, text = "You would understand her, I think. You priests seem to feel the wound you make as much as the one you mend." },
      },
      choices = {
        { text = "Mercy needs a guard.", next = "BACK", fx = { align = { light = 1 } }, reply = "I am proud to be one. Even when the mercy goes to those who would gut me." },
        { text = "Healing the enemy is foolish.", next = "BACK", fx = { align = { light = -1 } }, reply = "Perhaps. I have said so myself. She smiles and heals them anyway." },
        { text = "Let me take this another way, Huntress.", next = "BACK" },
      },
    },
  },

  topics = {
    elune = { { id = "tp_elune", text = "I ride for Her priestess. That is prayer enough for a huntress." } },
    teldrassil = { { id = "tp_teldrassil", text = "The road was safe when the tree was planted. It is my work to make it so again." } },
    background = { { id = "tp_background", text = "I ride escort for Moon Priestess Amara on the Darnassus road. It is a short road and it wants watching." } },
    furbolgs = { { id = "tp_furbolgs", text = "The Gnarlpine ambush at midday now. Something has made them bold, and it is not courage." } },
    sisterhood_of_elune = { { id = "tp_sisterhood_of_elune", text = "The Sisters heal and we guard them while they do it. It is an old arrangement, and a good one." } },
    advice = { { id = "tp_advice", text = "On this road, watch the mounts. They hear the furbolgs before you do." } },
    _none = { { id = "tp_none", text = "I do not know. Ask the Priestess. She will answer more gently than I would." } },
  },
}

---------------------------------------------------------------------------
-- Janna Brightmoon
---------------------------------------------------------------------------
P:NPC {
  key = "janna", id = TODO_NPC("Janna Brightmoon"), name = "Janna Brightmoon", title = "Clothier",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service", gender = "female",
  communities = { "shadowglen" }, temper = { "warm", "fussy" }, values = { "care", "community" },
  notices = { "class", "race" },

  impression = {
    first = "Janna Brightmoon sells cloth armor inside Aldrassil and sees off every young elf who leaves Shadowglen with a straightened collar. She worries about them in general and by name.",
    third = "{name} met Janna Brightmoon, the clothier of Aldrassil.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Come in, come in, friend! Let me look at you. Oh, you look well. I'm so glad." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Come in, and let me look at you. Hmm. You could do with better manners, I think." },
    { id = "g_hello", text = "Come in, come in, and let me look at you. Is that what you mean to go out into the world wearing?" },
    { id = "g_back", when = { metBefore = true }, text = "There you are, and still in one piece. Turn round, let me see the hem." },
  },

  notice = {
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "One of Shanda's young ones. She sends you all to me with your sleeves too long, and I shorten them, and she lengthens them again." },
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "A mage, under Aldrassil! I have only ever cut for druids and priestesses. Tell me where you need the cloth to give, and I shall learn something." },
    { id = "n_worn", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Oh, look at the state of that. No, do not apologise, only stand still while I find a needle." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Everything, which is the trouble. A young druid named Ilaril bought a green robe from me and went to the Fel Rock, and the Sentinels brought the robe back without her. I keep it folded in a chest under the counter." },
      },
      choices = {
        { text = "Why keep it?", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "So it waits, on that shelf. Her mother came to fetch it and could not bear to take it, and I could not bear to throw it away. Someday her mother will be ready, and I will give it to her mended." },
      },
      choices = {
        { text = "That's a gentle thing to do.", next = "BACK" },
        { text = "Let's talk about something happier.", next = "BACK" },
      },
    },
    x5_dye = {
      lines = {
        { id = "x5_dye_default", text = "From Dolanaar, where Narret Shadowgrove keeps it in spools by colour and lends nothing. I send for it once a moon, and it always comes with a note telling me I've ordered too much green." },
      },
      choices = {
        { text = "Have you?", next = "x5_dye2" },
      },
    },
    x5_dye2 = {
      lines = {
        { id = "x5_dye2_default", text = "Of course I have, and I always will, because the young ones always want green. It's the colour of the glade, and it makes them feel at home, even when they're far from it." },
      },
      choices = {
        { text = "Then keep ordering green.", next = "BACK" },
        { text = "A kind thing. Let's speak of lighter things.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Janna Brightmoon, and I clothe the young of Shadowglen before they go down the road to Dolanaar. Robes, gloves and good soft shoes, all cut to last longer than their owners expect to need them." },
        { id = "h_nelf", when = { race = "NightElf" }, text = "Another of ours setting out. I have dressed every child of this glade for more years than I shall admit to, and I mean to see you go properly, too." },
      },
      again = {
        { id = "h_again", text = "Yes, dear? Ask, I have only the one sleeve left to pin." },
        { id = "h_again2", text = "Questions for a clothier? I can talk and stitch at the same time." },
        { id = "h_again3", text = "With a needle in my hand I talk better, so keep going." },
      },
      choices = {
        { text = "Show me your wares.", next = "BUSINESS" },
        { text = "You've dressed every young one in Shadowglen?", next = "young" },
        { text = "Who are your neighbours in the tree?", next = "tree" },
        { text = "Is cloth enough, out there?", next = "enough" },
        { text = "I sew. Why the double stitch at the shoulder?", next = "xtailor", when = { profession = "Tailoring" } },
        { text = "I'll come back and show you it lasted.", next = "xnelf", when = { race = "NightElf" } },
        { text = "Do any of them ever come back to you?", next = "w_back" },
        { text = "What do you remember about the ones who never came back?", next = "x5_ask" },
        { text = "Where do you get your thread?", next = "x5_dye" },
        { text = "Thank you, Janna.", next = "END" },
      },
    },
    young = {
      lines = {
        { id = "young_default", text = "Every one, and I remember what each of them took. Some want the plainest thing I have, and I know they will be careful. Some want the finest, and I sew the seams twice, because those are the ones who run at things." },
      },
      choices = {
        { text = "Do they come back?", next = "young2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    young2 = {
      lines = {
        { id = "young2_default", text = "Most do, taller in the way they stand, and they bring me their first torn robe as if it were a trophy. I keep one from each year, on the shelf behind me. Melithar says I am sentimental. I say he keeps a whole tree." },
      },
      choices = {
        { text = "Keep them. A place should remember its children.", next = "BACK", reply = "That is just what I think. Thank you, dear; I shall tell Melithar I have an ally.", fx = { align = { order = 1 } } },
        { text = "Let them go. The young shouldn't be clung to.", next = "BACK", reply = "I do let them go, every one. I only keep the sleeve. Allow an old seamstress that.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    tree = {
      lines = {
        { id = "tree_default", text = "Khardan Proudblade sells the blades across the way, and Dellylah the food, and between us nobody leaves Aldrassil unarmed, hungry or cold. The trainers are on the upper boughs, and they send their students down to us with lists." },
      },
      choices = {
        { text = "And what do the trainers ask for?", next = "tree2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    tree2 = {
      lines = {
        { id = "tree2_default", text = "Shanda wants her priests in white, Mardant Strongoak wants his druids in anything that will survive being a bear, and Frahun Shadewhisper wants his in grey and asks me not to say so. I oblige all three, and I say nothing, as you see." },
      },
      choices = {
        { text = "Your secret's safe. Something else.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    enough = {
      lines = {
        { id = "enough_default", text = "Against a grell's claws, no, and I never tell them it is. Cloth keeps the rain off and the hands free, and for the rest they must rely on what the trainers taught them. But I do line the cuffs, where a caster is bitten first." },
      },
      choices = {
        { text = "You've seen what comes back torn.", next = "enough2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    enough2 = {
      lines = {
        { id = "enough2_default", text = "I have. This past year it is more at the forearm and the throat, which means the creatures of the glade are leaping, where they used to snap and run. I told Conservator Ilthalaine. A seamstress sees these things before a druid does." },
      },
      choices = {
        { text = "He should listen to you. Something else.", next = "BACK", fx = { learn = { "teldrassil" } } },
      },
    },
    xtailor = {
      lines = {
        { id = "xtailor_default", text = "A single stitch looks finer, and it lasts a month. That is where a pack strap rubs, and where a young one first wears through. I had rather they thought me plain and came home with both sleeves." },
      },
      choices = {
        { text = "Plain and whole. I'll use it. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xnelf = {
      lines = {
        { id = "xnelf_default", text = "See that you do. Bring it torn, bring it stained, only bring it on your own back. That is all I ask of any of you." },
      },
      choices = {
        { text = "On my own back. I promise.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    w_back = {
      lines = {
        { id = "w_back_default", text = "Oh, often. A young hunter came back last week with the sleeve of her robe torn clean off by a webwood spider, and she held it out to me as proudly as a trophy. I mended it, of course, and I sewed a little white thread in the seam so she'd know." },
      },
      choices = {
        { text = "Know what?", next = "w_back2" },
        { text = "You care for them like a mother.", next = "BACK", reply = "Like an aunt, perhaps, the kind who mends things and asks no thanks. Their mothers are in Darnassus." },
      },
    },
    w_back2 = {
      lines = {
        { id = "w_back2_default", text = "That it had been mended by someone who was glad she came home. I do it for all of them, and none of them have noticed yet. Perhaps one day, years from now, one of them will find the thread and wonder, and that is enough for me." },
      },
      choices = {
        { text = "That's a lovely secret.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let's speak of something else, Janna.", next = "BACK" },
      },
    },
  },

  topics = {
    sentinels = { { id = "tp_sentinels", text = "They wear leather, the dear things, and I only get them for their cloaks. I make the cloaks very warm." } },
    elune = { { id = "tp_elune", text = "Shanda's young priests leave here in white, and I say a little word over each robe. She does not know, and need not." } },
    background = { { id = "tp_background", text = "I sell cloth armor inside Aldrassil. I have seen off every young elf of this glade, and I worry about all of them." } },
    teldrassil = { { id = "tp_teldrassil", text = "The creatures of the glade tear a sleeve higher than they used to. I notice, because I am the one who mends it." } },
    advice = { { id = "tp_advice", text = "Keep a needle and thread in your pack. A small tear mended tonight is a robe saved next month." } },
    cenarion_circle = { { id = "tp_cenarion_circle", text = "The druids are hard on their clothes, dear. I have stopped asking what happens to the robe when they turn into a bear." } },
    _none = { { id = "tp_none", text = "Oh, I would not know, dear. Ask Melithar, by the roots; he knows everything that happens in this tree." } },
  },
}

---------------------------------------------------------------------------
-- Byancie
---------------------------------------------------------------------------
P:NPC {
  key = "byancie", id = TODO_NPC("Byancie"), name = "Byancie", title = "First Aid Trainer",
  bible = "bibles/more_folk.md", role = "trainer", tier = "service", gender = "female",
  communities = { "dolanaar" }, temper = { "calm", "practical" }, values = { "care", "dutiful" },
  notices = { "class", "kit" },

  impression = {
    first = "Byancie teaches bandaging at the inn in Dolanaar and has a habit of looking a traveler over for injuries while they are still saying hello. She is calm in the way of someone who has seen a good deal of blood.",
    third = "{name} met Byancie, who teaches first aid in Dolanaar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Good day, friend. Your feet are sound today. I'm glad to see it." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Good day. You're favouring your left foot. Perhaps you kicked something you shouldn't have." },
    { id = "g_hello", text = "Good day. You are favouring your left foot, did you know? Sit down and tell me what you need." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Let me see how that last wound closed before we talk of anything else." },
    { id = "g_aid", when = { profession = "First Aid" }, text = "Someone has taught you to tie a proper knot. Good. Shall we go on from there?" },
    { id = "g_camp", when = { questActive = TODO_QUEST("Camping 101: First Aid") }, text = "Lyreena sent you to me about her camps, did she? Good, because a fire with no bandages beside it is only a warm place to bleed." },
  },

  notice = {
    { id = "n_hurt", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Your armor is in ribbons, and I would guess the skin under it is not much better. Hold still, please." },
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "A priest. You can close a wound with a word, and I envy it. But the word fails when you are spent, and a bandage does not, so learn both." },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "A warrior. You are the sort who says it is only a scratch. Show me the scratch." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "A scrape on the left hand that you've not cleaned, and you hold your shoulder a little stiff. Neither will kill you, but both will slow you down if you don't tend them." },
        { id = "x5_ask_c1", when = {class = "PRIEST"}, text = "You've healed others all week and never once yourself, I'd wager. A priest who forgets their own hurts is no use to anyone." },
      },
      choices = {
        { text = "It's nothing. I'll tend it later.", next = "x5_ask2" },
        { text = "You're right. Show me how to bind it.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Later is what they all say, and later is when it festers. Sit, and I'll clean it now while you tell me where you've been." },
      },
      choices = {
        { text = "A wound tended now saves a life later.", next = "BACK", reply = "You'd make a fine student, friend.", fx = { align = { order = 1 } } },
        { text = "Some pain is worth carrying.", next = "BACK", reply = "Pride, I'd call it. But I'll not force you.", fx = { align = { order = -1 } } },
        { text = "Fine. Something else while you work?", next = "BACK" },
      },
    },
    x5_fel = {
      lines = {
        { id = "x5_fel_default", text = "It burns without heat, and it leaves the skin grey around the edges instead of red. I've bound three of those wounds now, and all three healed slowly, as if the body didn't know what had happened to it." },
      },
      choices = {
        { text = "That sounds like demon magic.", next = "x5_fel2" },
      },
    },
    x5_fel2 = {
      lines = {
        { id = "x5_fel2_default", text = "I fear so, and so does Tarindrella, who came to look at the third. She didn't say much, but she took a strip of the bandage with her, and I've never seen a dryad frown like that." },
      },
      choices = {
        { text = "I'll tell the Sentinels what you've seen.", next = "BACK" },
        { text = "I'll pass it on. One more question.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Byancie, and I teach the binding of wounds to anyone going out past the village. Linen, pressure and a clean knot have saved more young elves on this island than any spell, simply because they are always to hand." },
      },
      again = {
        { id = "h_again", text = "I can talk while I roll these bandages, so ask away." },
        { id = "h_again2", text = "Hands like mine know the work without me, so talk freely." },
        { id = "h_again3", text = "Something more? Hold out your arm, and I will check that scrape while you ask." },
      },
      choices = {
        { text = "Teach me first aid.", next = "BUSINESS" },
        { text = "What injuries do you see most?", next = "wounds" },
        { text = "You work out of Keldamyr's inn.", next = "inn" },
        { text = "Isn't healing the Temple's business?", next = "temple" },
        { text = "I can heal with magic. What can linen do that I can't?", next = "xheal", when = { class = { "PRIEST", "PALADIN", "DRUID" } } },
        { text = "I've bandaged in the field. Tell me what I do wrong.", next = "xaid", when = { profession = "First Aid" } },
        { text = "What belongs in a camp's healing kit?", next = "camp", when = { questActive = TODO_QUEST("Camping 101: First Aid") } },
        { text = "What's the worst wound you've ever bound?", next = "w_worst" },
        { text = "Look me over, then. What do you see?", next = "x5_ask" },
        { text = "The green fire the shamans throw. What does it do?", next = "x5_fel" },
        { text = "Steady hands, Byancie.", next = "END" },
      },
    },
    wounds = {
      lines = {
        { id = "wounds_default", text = "Claw wounds, long and shallow, from the Gnarlpine, and those I can teach anyone to dress. Spider bites from the Fel Rock and the webwood caves, which swell and want a poultice. And burns, lately, from young ones who went into Ban'ethil Barrow Den and will not say what burned them." },
      },
      choices = {
        { text = "Burns, in a barrow?", next = "wounds2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    wounds2 = {
      lines = {
        { id = "wounds2_default", text = "So I asked. One of them told me the furbolg shamans throw green fire, which I had never heard of a furbolg doing. I dressed it as I would any burn and I sent word to Athridas Bearmantle, because a wound is also a message, if someone reads it." },
      },
      choices = {
        { text = "You did right. The druids need to know.", next = "BACK", reply = "I thought so. I am only a bandager, but I can count, and the count is rising.", fx = { align = { order = 1 } } },
        { text = "You should have kept his confidence.", next = "BACK", reply = "I named no one. But I will not sit on a thing that may burn the next child worse.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK", fx = { learn = { "furbolgs" } } },
      },
    },
    inn = {
      lines = {
        { id = "inn_default", text = "I do. Keldamyr gives me the corner by the hearth and a kettle, and in return his guests are mended before they bleed on his floors. Zarrin feeds them after. It is the nearest thing Dolanaar has to an infirmary, and it smells of soup." },
      },
      choices = {
        { text = "Keldamyr believes in rest.", next = "inn2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    inn2 = {
      lines = {
        { id = "inn2_default", text = "He does, and he is right, though he says it too often. Half of what I mend would not have happened to someone who had slept. I bind the wound, and he tells them to lie down, and between us they sometimes listen." },
      },
      choices = {
        { text = "A good partnership. Something else.", next = "BACK", fx = { trait = { kind = 1 } } },
      },
    },
    temple = {
      lines = {
        { id = "temple_default", text = "For the grave wounds, yes, and I send those up the road to the Sisters without delay. But the Temple is an hour away, and a cut bleeds now. I teach what can be done in that hour by whoever happens to be standing nearest." },
      },
      choices = {
        { text = "Everyone should learn it, then.", next = "BACK", reply = "I say so to every traveler. One in five stays for the lesson.", fx = { align = { light = 1 } } },
        { text = "Leave healing to the healers.", next = "BACK", reply = "And when the healer is the one bleeding? No, I will keep teaching.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xheal = {
      lines = {
        { id = "xheal_default", text = "It can be done by a friend while you are the one lying in the road. It can be done in silence, with an enemy near. And it asks nothing of you but your hands, when your spirit is spent. I do not say it is better, only that it is there." },
      },
      choices = {
        { text = "Then I'll carry linen as well. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xaid = {
      lines = {
        { id = "xaid_default", text = "Show me your knot. There, you tie over the wound, and so the knot presses on it and it weeps. Tie to the side, on sound flesh, and fold the linen flat first. It is a small thing, and it halves the healing time." },
      },
      choices = {
        { text = "To the side, on sound flesh. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    camp = {
      lines = { { id = "ca_default", text = "Clean linen, boiled water and somebody who knows how to use them. Lyreena builds a fine fire, and I see to it that those who sit by it are fit to walk on in the morning.", fx = { learn = { "camping" } } } },
      choices = { { text = "I'll tell her so. Something else.", next = "BACK" } },
    },
    w_worst = {
      lines = {
        { id = "w_worst_default", text = "A Sentinel from the Ban'ethil road, last winter, with a furbolg's claws through her side, carried in on a door by two farmers. I bound her on Keldamyr's table with the whole inn watching, and my hands shook for a week after." },
      },
      choices = {
        { text = "Did she live?", next = "w_worst2" },
        { text = "On the inn table?", next = "sa_table" },
      },
    },
    sa_table = {
      lines = {
        { id = "sa_table_1", text = "On the inn table, with the supper plates swept onto the floor, because it was the only flat thing long enough to hold her. Keldamyr still will not serve stew at that end of it." },
      },
      choices = {
        { text = "I'll sit at the other end.", next = "BACK" },
      },
    },
    w_worst2 = {
      lines = {
        { id = "w_worst2_default", text = "She did, and she was back on that road within a season. I asked her afterward why she had let herself be carried here rather than to the Temple, and she said I was closer. That is the whole reason I teach: somebody must always be closer." },
        { id = "w_worst2_w1", when = { class = "PRIEST" }, text = "You can heal with a prayer, and I envy you. But teach your companions to tie a knot, all the same; one day you will be the one on the table." },
      },
      choices = {
        { text = "Being close is what matters.", next = "BACK", fx = { trait = { practical = 1 } } },
        { text = "I'd like to talk about something else, Byancie.", next = "BACK" },
      },
    },
  },

  topics = {
    teldrassil = { { id = "tp_teldrassil", text = "The island's creatures bite deeper than they did, and the bites fester more quickly. I have changed my poultice twice this year." } },
    cenarion_circle = { { id = "tp_cenarion_circle", text = "A druid can mend with a touch what takes me an hour. They are seldom nearby when the bleeding starts, which is why I teach." } },
    elune = { { id = "tp_elune", text = "I do not pray over a wound until it is bound. I think She would rather I used both hands first." } },
    background = { { id = "tp_background", text = "I teach first aid in Dolanaar, from a corner of the inn. Most of the island's young adventurers have bled on my linen." } },
    furbolgs = { { id = "tp_furbolgs", text = "The Gnarlpine's claws I know how to dress. It is the burns from their barrow that trouble me." } },
    sisterhood_of_elune = { { id = "tp_sisterhood_of_elune", text = "The Sisters mend what I cannot, and I keep their patients alive on the road to them. We think well of each other." } },
    advice = { { id = "tp_advice", text = "Wash the wound before you bind it, every time, however much of a hurry you are in." } },
    _none = { { id = "tp_none", text = "That is outside my learning. If it bleeds, bring it to me; otherwise ask Keldamyr." } },
  },
}

---------------------------------------------------------------------------
-- Aldia
---------------------------------------------------------------------------
P:NPC {
  key = "aldia", id = TODO_NPC("Aldia"), name = "Aldia", title = "General Supplies",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service", gender = "female",
  communities = { "dolanaar" }, temper = { "practical", "friendly" }, values = { "community", "thrift" },
  notices = { "class", "race" },

  impression = {
    first = "Aldia keeps Dolanaar's general supplies and packs a traveler's bag for them if they let her, in the order they will need things. She has opinions about how much rope is enough.",
    third = "{name} met Aldia, who sells general supplies in Dolanaar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back to Dolanaar, friend! Whatever you've forgotten, I'll find it for you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Welcome to Dolanaar. Whatever you've forgotten, I probably have. Pay for it, please." },
    { id = "g_hello", text = "Welcome to Dolanaar. Whatever you have forgotten to pack, I probably sell it." },
    { id = "g_back", when = { metBefore = true }, text = "Back so soon? You ran out of something. Let me guess: torches." },
    { id = "g_pelts", when = { questActive = TODO_QUEST("Soft Saber Pelts") }, text = "Have the nightsabers given up their coats yet? I want the soft ones, mind, and not anything a boar has rolled on." },
    { id = "g_pelts_done", when = { questDone = TODO_QUEST("Soft Saber Pelts") }, text = "Those pelts are already cut and stitched, {class}, and half of Dolanaar has asked where I got them." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter. You will want arrows from Jeena, but the quiver oil and the spare string you can have from me, and you will want both." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome! I have a small pack that nobody here will buy because it sits too high on the shoulders. I think I have been keeping it for you." },
    { id = "n_worn", cat = "kit", when = { durability = { max = 0.3 } },
      text = "You look as if the road has been using you for a doormat. Sit, and I will see what can be replaced." },
  },

  start = "hello",
  nodes = {
    x5_cart = {
      lines = {
        { id = "x5_cart_default", text = "Not yet. Kyra Starsong says she can spare no one for a cart of rope and flour, and the driver says he'll stop driving if he's set upon again. I've offered him extra coin and a wooden club, and he's taken the club." },
      },
      choices = {
        { text = "What happened to him last time?", next = "x5_cart2" },
      },
    },
    x5_cart2 = {
      lines = {
        { id = "x5_cart2_default", text = "A pair of Gnarlpine came out of the trees and took a whole barrel of dried pears, and left the rest alone. The driver swears they were laughing, which I've never heard of a furbolg doing." },
      },
      choices = {
        { text = "Laughing furbolgs. That's a bad sign.", next = "BACK", reply = "It's no good sign, I'll say that." },
        { text = "I'll keep an eye on the road. Something else.", next = "BACK" },
      },
    },
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Gladly. Water first, on the right, where you can reach it, then flint, then torches, then rope, then bread on top so it doesn't crush. Where are you going?" },
      },
      choices = {
        { text = "To the Ban'ethil barrow.", next = "x5_ask2" },
        { text = "To Darnassus, then beyond.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Take more torches than you think and less bread than you'd like. A full stomach slows you on the way back, and the way back is when you'll want to be quick." },
      },
      choices = {
        { text = "Good advice. Thank you, Aldia.", next = "BACK" },
        { text = "I'll pack my own. Something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Aldia, and I sell the plain things: packs, rope, torches, flint and a skin for water. Nobody thanks me for them until they are halfway to the Fel Rock without one." },
      },
      again = {
        { id = "h_again", text = "I am only counting flints, so take your time." },
        { id = "h_again2", text = "While I pack you a waterskin you'll forget to fill, tell me what else you need." },
        { id = "h_again3", text = "Is there anything more you need for the road to Dolanaar?" },
      },
      choices = {
        { text = "Show me your supplies.", next = "BUSINESS" },
        { text = "What does a traveler here forget most?", next = "forget" },
        { text = "Dolanaar seems well supplied.", next = "supply" },
        { text = "You know everyone who passes through.", next = "pass" },
        { text = "I'm off to Darkshore. What should I carry?", next = "xnelf", when = { race = "NightElf" } },
        { text = "I skin what I hunt. Do you buy pelts?", next = "xskin", when = { profession = "Skinning" } },
        { text = "What do you want with saber pelts?", next = "pelts", when = { questActive = TODO_QUEST("Soft Saber Pelts") } },
        { text = "What does your own pack hold?", next = "w_pack" },
        { text = "The cart driver wants a Sentinel. Will he get one?", next = "x5_cart" },
        { text = "Pack my bag for me, then.", next = "x5_ask" },
        { text = "Good day, Aldia.", next = "END" },
      },
    },
    forget = {
      lines = {
        { id = "forget_default", text = "Light, always. They leave at noon under a bright sky and forget that the barrows and the spider caves are black as a sealed jar. I sell more torches to people coming back than to people going out." },
      },
      choices = {
        { text = "And rope?", next = "forget2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    forget2 = {
      lines = {
        { id = "forget2_default", text = "Never enough of it. Twenty paces, I tell them, and they buy ten, and then they come back from the Oracle Glade asking for twenty. I have stopped arguing. I simply keep the second ten ready behind the counter." },
      },
      choices = {
        { text = "Prepare properly, or don't go.", next = "BACK", reply = "That is my view exactly. It would spare me a great many sheepish faces.", fx = { align = { order = 1 } } },
        { text = "Travel light. You can't plan for everything.", next = "BACK", reply = "True, and half of them say so. The other half are the ones buying torches at dusk.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    supply = {
      lines = {
        { id = "supply_default", text = "No accident at all. Narret Shadowgrove and I send a cart every third day, since the city is an hour's walk. He trades in thread and ore and such, I carry the common goods, and we split the cost of the saber that pulls it." },
      },
      choices = {
        { text = "Does the cart get through?", next = "supply2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    supply2 = {
      lines = {
        { id = "supply2_default", text = "It has so far. The driver has begun to ask for a Sentinel on the stretch past Ursal's den, since the Gnarlpine took to watching it. Sentinel Shayla walks with him when she can. I have started ordering a little more each time, in case the day comes that it does not." },
      },
      choices = {
        { text = "A sensible precaution. Something else.", next = "BACK", fx = { learn = { "furbolgs" } } },
      },
    },
    pass = {
      lines = {
        { id = "pass_default", text = "Everyone needs a water skin, so yes. The young from Shadowglen, all eagerness, and lately folk from across the sea, who look up at the branches as if they expect them to fall. I like the outlanders. They ask what things are for." },
      },
      choices = {
        { text = "What do you tell them?", next = "pass2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    pass2 = {
      lines = {
        { id = "pass2_default", text = "That the island is gentler than it looks and less gentle than it was. That Keldamyr's beds are good, and Corithras Moonrage at the moonwell will answer a courteous question. And that the satyr by the lake is to be left alone, which they never do." },
      },
      choices = {
        { text = "Nobody ever does. Something else.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    xnelf = {
      lines = {
        { id = "xnelf_default", text = "Then pack for wet. A waxed cloak, a second pair of foot wraps, and salt, because nothing dries on that coast and food spoils in a day. And coin for the boat. I have seen proud young Sentinels turned back at Rut'theran for want of it." },
      },
      choices = {
        { text = "Wet, salt and coin. Thank you. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xskin = {
      lines = {
        { id = "xskin_default", text = "Soft ones, yes, if they are clean. Nightsaber and strider, for lining packs. Take the heavy hides to Nadyia Maneweaver on the road north; she and her brother work them, and she pays better than I can for anything fit to be armor." },
      },
      choices = {
        { text = "Soft to you, heavy to Nadyia. Something else.", next = "BACK" },
      },
    },
    pelts = {
      lines = { { id = "pe_default", text = "A nightsaber's winter coat is softer than anything a loom can make, and it lines a satchel or a bedroll better than cloth. The cats have bred far too many on this tree of late, so taking a few does the forest a kindness as well." } },
      choices = { { text = "Clean pelts, then. Something else.", next = "BACK" } },
    },
    w_pack = {
      lines = {
        { id = "w_pack_default", text = "A spare candle, a coil of thin rope, a dried pear and a little horn of salt, and I have carried exactly those four things since before the tree was planted. Twice in all that time they have saved my life, and both times it was the salt." },
      },
      choices = {
        { text = "The salt? How?", next = "w_pack2" },
        { text = "That's a very particular pack.", next = "BACK", reply = "Particular, and proven. A pack you trust is lighter than one you wonder about." },
      },
    },
    w_pack2 = {
      lines = {
        { id = "w_pack2_default", text = "Once to clean a bite on the road from Darkshore, and once to draw a line across a doorway that a restless spirit would not cross. The second I learned from an old Sentinel and did not believe until I tried it. Pack the salt, friend, whatever else you leave." },
        { id = "w_pack2_w1", when = { race = "Human" }, text = "Your people say the same about salt and spirits, I have heard. Perhaps it is one of the few things everyone agrees on." },
      },
      choices = {
        { text = "I'll pack the salt.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "I had something else on my mind, Aldia.", next = "BACK" },
      },
    },
  },

  topics = {
    sentinels = { { id = "tp_sentinels", text = "Sentinel Shayla walks beside our supply cart when she can spare the hour. I send her home with lamp oil she pretends not to want." } },
    cenarion_circle = { { id = "tp_cenarion_circle", text = "The druids buy nothing but twine and never say what for. I have stopped guessing." } },
    explorers_league = { { id = "tp_explorers_league", text = "A dwarf came through asking for forty torches and a chisel. I sold him the torches and sent him to Darkshore for the rest." } },
    background = { { id = "tp_background", text = "I sell general supplies in Dolanaar. Packs, rope and light, mostly, to people who thought they would not need them." } },
    furbolgs = { { id = "tp_furbolgs", text = "The Gnarlpine watch the cart road now. I order a little extra each time, to be safe." } },
    advice = { { id = "tp_advice", text = "Twenty paces of rope and two torches more than you think. I have never had anyone come back to complain of the weight." } },
    teldrassil = { { id = "tp_teldrassil", text = "The island is gentler than it looks, and less gentle than it was. I tell every newcomer both halves." } },
    _none = { { id = "tp_none", text = "I could not tell you. Ask Keldamyr at the inn; travelers tell him what they would never tell a shopkeeper." } },
  },
}

---------------------------------------------------------------------------
-- Narret Shadowgrove
---------------------------------------------------------------------------
P:NPC {
  key = "narret", id = TODO_NPC("Narret Shadowgrove"), name = "Narret Shadowgrove", title = "Trade Supplies",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service", gender = "male",
  communities = { "dolanaar" }, temper = { "dry", "precise" }, values = { "craft", "thrift" },
  notices = { "craft", "race" },

  impression = {
    first = "Narret Shadowgrove sells trade supplies in Dolanaar and knows what every crafter on the island is working on by what they have run out of. He is dry, exact, and mildly disappointed in most people's stitching.",
    third = "{name} met Narret Shadowgrove, the trade supplier of Dolanaar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, friend. Tell me your craft, and I'll give you the best of what I have." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Thread, flux, vials, dye and salt. Tell me your craft, and pay for what you take." },
    { id = "g_hello", text = "Thread, flux, vials, dye and salt. Tell me your craft and I shall tell you what you have forgotten." },
    { id = "g_back", when = { metBefore = true }, text = "You are back. You ran short of thread, I expect; everyone underestimates thread." },
    { id = "g_craft", when = { profession = { "Tailoring", "Leatherworking", "Alchemy", "Blacksmithing", "Enchanting" } }, text = "A working crafter, by your hands. Good. I can speak to you in plain terms." },
  },

  notice = {
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy" },
      text = "Stained fingertips and a smell of peacebloom. Cyndra Kindwhisper's student, or soon will be. You will want the leaded vials; the plain ones cloud." },
    { id = "n_tailor", cat = "craft", when = { profession = "Tailoring" },
      text = "A tailor. I shall say nothing about that hem. You may buy the fine thread and draw your own conclusions." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf. You will ask whether my flux is any good, and I will tell you that it came from Ironforge by way of Auberdine, and then we may both relax." },
  },

  start = "hello",
  nodes = {
    x5_denalan = {
      lines = {
        { id = "x5_denalan_default", text = "Seed pouches, of all things, and twine, and far more than one druid could use. He's doing some experiment at Lake Al'Ameth with the sprouts of the timberlings, and he talks about it to anyone who stands still." },
      },
      choices = {
        { text = "What is he trying to learn?", next = "x5_denalan2" },
      },
    },
    x5_denalan2 = {
      lines = {
        { id = "x5_denalan2_default", text = "Why the timberlings have turned bad, he says, and whether the soil itself is sick. If he's right, it's a matter for the Council. If he's wrong, he's wasted a great deal of twine." },
      },
      choices = {
        { text = "I hope he's wrong.", next = "BACK", reply = "So do I, though it would be bad for business.", fx = { affinity = 1 } },
        { text = "Twine and hope. Something else?", next = "BACK" },
      },
    },
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "If you insist. Hmm, the seam at your shoulder was sewn by someone in a hurry, and the hem by someone who cared, so either you had help or you've learned something since. Neither is worth boasting about." },
      },
      choices = {
        { text = "Is that a compliment?", next = "x5_ask2" },
        { text = "I'll take it as praise.", next = "BACK", reply = "I'd not, but you may." },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "From me, it's as near as you'll get. I've told Sinda twice this year that her work was acceptable, and she still mentions it." },
      },
      choices = {
        { text = "Then I'll treasure it.", next = "BACK" },
        { text = "Can we turn to something else, Narret?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Narret Shadowgrove. I supply the crafters of Dolanaar and those passing through with what their work consumes. I do not make anything myself, which leaves me free to notice how everyone else makes theirs." },
      },
      again = {
        { id = "h_again", text = "Yes? Ask. I am only tallying spools." },
        { id = "h_again2", text = "Whatever you say, I will note, as I note everything." },
        { id = "h_again3", text = "Something further?" },
      },
      choices = {
        { text = "Show me your supplies.", next = "BUSINESS" },
        { text = "You can tell what people are making?", next = "tell" },
        { text = "Who are Dolanaar's crafters?", next = "crafters" },
        { text = "Where does your stock come from?", next = "stock" },
        { text = "What do my purchases say about me?", next = "xcraft", when = { profession = { "Tailoring", "Leatherworking", "Alchemy", "Blacksmithing", "Enchanting" } } },
        { text = "An elf who sells Ironforge flux. Times change.", next = "xdwarf", when = { race = "Dwarf" } },
        { text = "What's running short in Dolanaar right now?", next = "w_short" },
        { text = "You said Denalan has bought a lot of something.", next = "x5_denalan" },
        { text = "Look at my stitching, then. Be honest.", next = "x5_ask" },
        { text = "Good day, Narret.", next = "END" },
      },
    },
    tell = {
      lines = {
        { id = "tell_default", text = "Invariably. A sudden demand for coarse thread means someone is making packs, which means someone is leaving. Vials by the dozen mean Cyndra has a new student. And when Meri Ironweave doubles her order of flux, the Sentinels are expecting trouble from Ban'ethil." },
      },
      choices = {
        { text = "And what is the village making this month?", next = "tell2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    tell2 = {
      lines = {
        { id = "tell2_default", text = "Bandages and shields. Byancie has had every bolt of linen I could bring down from the city, and Meri has not slept. I draw no conclusions aloud. I merely order more linen." },
      },
      choices = {
        { text = "You should warn people what you see.", next = "BACK", reply = "I tell Athridas Bearmantle, who is the one to tell. A shopkeeper crying alarm sells only panic.", fx = { align = { order = 1 } } },
        { text = "Wise. No use frightening folk over thread.", next = "BACK", reply = "Quite. Though I notice you are now looking at the shields.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "furbolgs" } } },
      },
    },
    crafters = {
      lines = {
        { id = "crafters_default", text = "Cyndra Kindwhisper teaches alchemy and wastes nothing. Malorne Bladeleaf gathers her herbs and overcharges her for them, affectionately. Nadyia Maneweaver works leather up the road with her brother Radnaal, and their work is the only stitching on this island I have never been able to fault." },
      },
      choices = {
        { text = "High praise, from you.", next = "crafters2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    crafters2 = {
      lines = {
        { id = "crafters2_default", text = "It is the only praise I have given this decade, and I should thank you not to repeat it to her. She would raise her prices, and I buy my own boots there." },
      },
      choices = {
        { text = "Not a word. Something else.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    stock = {
      lines = {
        { id = "stock_default", text = "From Darnassus, by Aldia's cart and mine, every third day. The metals and flux come further, across the sea from the dwarves, and I pay what the boats ask. I do not haggle with a people who have been smelting since before we had a word for it." },
      },
      choices = {
        { text = "The outlanders have been good for trade.", next = "stock2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    stock2 = {
      lines = {
        { id = "stock2_default", text = "They have been good for my shelves. Whether they are good for the island is a question for the Arch Druid. I will say that a dwarf examined my whetstones for a quarter hour last spring and then bought all of them, and I have rarely felt so well understood." },
      },
      choices = {
        { text = "Trade binds peoples. The Alliance is a good thing.", next = "BACK", reply = "On the evidence of the whetstones, I am inclined to agree.", fx = { align = { order = -1 } } },
        { text = "We managed ten thousand years without them.", next = "BACK", reply = "We did. We also managed without good flux. I know which I prefer.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xcraft = {
      lines = {
        { id = "xcraft_default", text = "That you buy slightly less than you need and return slightly sooner than you planned. It is the commonest fault in a young crafter, and the most curable. Buy the extra spool. It will not spoil." },
      },
      choices = {
        { text = "The extra spool, then. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xdwarf = {
      lines = {
        { id = "xdwarf_default", text = "They do. I resisted for a century and then tried the flux, and I have not looked back. I am told there is a human saying about old dogs. I should prefer you did not finish it." },
      },
      choices = {
        { text = "I'd never dream of it. Something else.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    w_short = {
      lines = {
        { id = "w_short_default", text = "Linen, as I said, and arrows, and lamp oil, which last means someone is sitting up at night who did not used to. Cyndra Kindwhisper has begun buying vials by the dozen, and she wastes nothing, so somebody is getting hurt." },
      },
      choices = {
        { text = "Who's sitting up at night?", next = "w_short2" },
        { text = "You see a great deal from a counter.", next = "BACK", reply = "Everything passes a counter sooner or later. I only keep count." },
      },
    },
    w_short2 = {
      lines = {
        { id = "w_short2_default", text = "The Sentinels on the Ban'ethil road, I suspect, and Denalan at Lake Al'Ameth, who has bought more oil this season than in the last five together. I do not ask what he studies by its light. I only note that the oil goes north." },
        { id = "w_short2_w1", when = { class = "DRUID" }, text = "You are of the Circle; perhaps you know what keeps Denalan up. I only sell the oil, and I do not like what the quantity suggests." },
      },
      choices = {
        { text = "Someone should look in on Denalan.", next = "BACK" },
        { text = "I had something else on my mind, Narret.", next = "BACK" },
      },
    },
  },

  topics = {
    sentinels = { { id = "tp_sentinels", text = "The Sentinels buy whetstones and bowstring wax, in exact quantities, on the same day each month. I approve of them entirely." } },
    teldrassil = { { id = "tp_teldrassil", text = "Dyes take differently in this island's water than they did on the mainland. I have had to relabel half my jars." } },
    background = { { id = "tp_background", text = "I sell trade supplies in Dolanaar. I make nothing, and I see everything that is made." } },
    furbolgs = { { id = "tp_furbolgs", text = "When the village buys linen and flux together, I know what is expected from Ban'ethil. It has bought a great deal of both." } },
    advice = { { id = "tp_advice", text = "Buy the extra spool. It is the cheapest lesson I can offer, and nobody takes it the first time." } },
    explorers_league = { { id = "tp_explorers_league", text = "The dwarves ask precise questions and pay without sighing. I have no complaint of them whatever." } },
    _none = { { id = "tp_none", text = "I do not know, and I prefer not to speculate. Athridas Bearmantle may; he has the leisure for large questions." } },
  },
}

---------------------------------------------------------------------------
-- Nyoma
---------------------------------------------------------------------------
P:NPC {
  key = "nyoma", id = TODO_NPC("Nyoma"), name = "Nyoma", title = "Cooking Supplies",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service", gender = "female",
  communities = { "dolanaar" }, temper = { "generous", "teasing" }, values = { "hospitality", "friendship" },
  notices = { "craft", "race" },

  impression = {
    first = "Nyoma sells cooking supplies in Dolanaar and keeps the village's recipes in a book she lends more readily than she admits. She and the cook Zarrin disagree about nearly everything in a pot.",
    third = "{name} met Nyoma, who sells cooking supplies in Dolanaar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Spices, flour, and for you, friend, a little extra sweet milk. You deserve it." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Spices, flour, sweet milk and salt. And no, I'm not offering you any extra." },
    { id = "g_hello", text = "Spices, flour, sweet milk and salt. And if you are hungry now, say so, for there is always something on my own fire." },
    { id = "g_back", when = { metBefore = true }, text = "You are back! Good, taste this and tell me it does not need more thyme, because Zarrin says it does." },
    { id = "g_active", when = { questActive = TODO_QUEST("Reminders of Home") }, text = "Sister Aquinne sent you for my recipes, did she? That is so like her. Sit a moment while I find the book." },
    { id = "g_done", when = { questDone = TODO_QUEST("Return to Nyoma") }, text = "Aquinne has her book and I have her letter, and I have read it four times. Thank you for carrying both." },
  },

  notice = {
    { id = "n_cook", cat = "craft", when = { profession = "Cooking" },
      text = "You have a cook's burn on that knuckle. Then you and I shall get on, so long as you do not side with Zarrin about the soup." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf! I have a jar of something your people call mustard, which I bought from a sailor and am afraid to open. You must tell me what it is for." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Let me see your hands first. Hmm, calloused and scratched, so you're not a cook by trade. I'll give you the herb broth, because a fool can make it and a hungry fool will be grateful for it." },
        { id = "x5_ask_c1", when = {profession = "Cooking"}, text = "You've cooked before, I can tell by the burn on your knuckle. I'll give you something harder, then: the rabbit with wild thyme." },
      },
      choices = {
        { text = "What's in the herb broth?", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Water, a handful of wild herbs, a little salt, and patience, which is the ingredient Zarrin always forgets. Simmer it till it smells like the forest after rain, and not a moment before." },
      },
      choices = {
        { text = "Patience is the secret of all good cooking.", next = "BACK", reply = "You're more sensible than you look, dear.", fx = { align = { order = 1 } } },
        { text = "I'd just eat the herbs raw.", next = "BACK", reply = "You'd regret it, I promise.", fx = { align = { order = -1 } } },
        { text = "I'll try it. Something else, Nyoma?", next = "BACK" },
      },
    },
    x5_grow = {
      lines = {
        { id = "x5_grow_default", text = "A jam that keeps for a season, and a sauce for roasted boar that Zarrin says is too sweet, which it isn't. They're too large to eat raw without making a mess." },
      },
      choices = {
        { text = "Should they really grow that big?", next = "x5_grow2" },
      },
    },
    x5_grow2 = {
      lines = {
        { id = "x5_grow2_default", text = "No, and I don't like it, though I'll cook them all the same. Denalan at the lake says something in the soil makes the plants grow too fast, and too fast is never good." },
      },
      choices = {
        { text = "I'll ask Denalan about it.", next = "BACK" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Nyoma, and I keep Dolanaar's cooks in spices and its recipes in order. Zarrin teaches the craft at the inn, and I supply it, and we have been arguing about salt since before this tree was planted." },
        { id = "h_done", when = { questDone = TODO_QUEST("Return to Nyoma") }, text = "Aquinne writes that the Temple kitchen smells of Dolanaar now, and that the novices ask for the spiced bread by name. It does me good to think of it. She was the best friend I had in this village before she took her vows." },
      },
      again = {
        { id = "h_again", text = "Stir that for me while you ask, dear." },
        { id = "h_again2", text = "I am listening, and so is the soup." },
        { id = "h_again3", text = "Something more? There is always time." },
      },
      choices = {
        { text = "Show me your supplies.", next = "BUSINESS" },
        { text = "You and Zarrin argue about salt?", next = "zarrin" },
        { text = "Tell me about your recipe book.", next = "book" },
        { text = "What grows on Teldrassil that's worth cooking?", next = "grows" },
        { text = "Sister Aquinne misses this village, I think.", next = "xaquinne", when = { questDone = TODO_QUEST("Return to Nyoma") } },
        { text = "I cook. Lend me one recipe to carry with me.", next = "xcook", when = { profession = "Cooking" } },
        { text = "Which recipe in the book is oldest?", next = "w_old" },
        { text = "Lend me something from the recipe book to try?", next = "x5_ask" },
        { text = "What do you make with the giant moonberries?", next = "x5_grow" },
        { text = "Thank you, Nyoma.", next = "END" },
      },
    },
    zarrin = {
      lines = {
        { id = "zarrin_default", text = "About salt, thyme, how long to rest a roast, and whether soup should be seen through. He is a very fine cook and he is wrong about all four. He changed my moonberry broth in front of a student last month, and I have not yet decided to forgive him." },
      },
      choices = {
        { text = "Will you?", next = "zarrin2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    zarrin2 = {
      lines = {
        { id = "zarrin2_default", text = "By the next new moon, I expect, when he will come by for sweet milk and pretend nothing happened, and I shall pretend to believe him. We have done it for centuries. A village needs one good quarrel that nobody means." },
      },
      choices = {
        { text = "Forgive him now. Life's uncertain these days.", next = "BACK", reply = "Oh, now you have made it serious. Very well, I shall take him a loaf tonight.", fx = { align = { light = 1 } } },
        { text = "Make him apologise first. He was in the wrong.", next = "BACK", reply = "He was! I knew you had sense. One more week of sulking, then.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    book = {
      lines = {
        { id = "book_default", text = "It is every dish Dolanaar has cooked since the village was a camp, written in six hands, mine the worst. Spiced bread, spider kabobs for the brave, the charred wolf Zarrin swears by. I say I do not lend it, and then I lend it." },
      },
      choices = {
        { text = "Who have you lent it to?", next = "book2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    book2 = {
      lines = {
        { id = "book2_default", text = "Sister Aquinne, most lately, up at the Temple. She and I learned to cook at the same fire, and when she took her vows she said she would miss the food more than the company, and I chose to be flattered. A copy has gone to her kitchen." },
      },
      choices = {
        { text = "A good use for it. Something else.", next = "BACK", fx = { learn = { "sisterhood_of_elune" } } },
      },
    },
    grows = {
      lines = {
        { id = "grows_default", text = "A great deal, and faster than on the mainland. Moonberries the size of a fist, a mushroom under the roots that tastes of smoke, and the strider here is plump where Darkshore's is all leg. Danlyia sells the fruit. I only sell what makes it taste of something." },
      },
      choices = {
        { text = "Fruit that large seems strange.", next = "grows2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    grows2 = {
      lines = {
        { id = "grows2_default", text = "It is strange, and I say so, and Danlyia says a large pear is a blessing. Denalan at the lake has plants that have grown teeth, mind you. I cook with what I know and I taste everything twice, and so far the island has been kind to my pot." },
      },
      choices = {
        { text = "Taste twice. Sound advice. Something else.", next = "BACK", fx = { learn = { "teldrassil" } } },
      },
    },
    xaquinne = {
      lines = {
        { id = "xaquinne_default", text = "She says not, and writes eight pages. The Temple is a great honour and a cold kitchen, I think. I shall send her thyme with the next cart, and a note saying Zarrin has not improved." },
      },
      choices = {
        { text = "She'll be glad of both. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xcook = {
      lines = {
        { id = "xcook_default", text = "One! You bargain like a Sentinel. Very well, the spiced bread, since it travels and forgives a bad fire. Mild spice, not hot, whatever a dwarf tells you, and let the dough rest twice as long as seems reasonable." },
      },
      choices = {
        { text = "Rest it twice as long. Thank you. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    w_old = {
      lines = {
        { id = "w_old_default", text = "A flatbread of acorn flour and honey that the first families baked on hot stones when they came to this island, before there was a single oven. Nobody makes it now, because it tastes of acorns and hardship, and I make it once a year anyway." },
      },
      choices = {
        { text = "Only once a year?", next = "w_old2" },
        { text = "It sounds terrible.", next = "BACK", reply = "It is terrible, and that is the whole point of it." },
      },
    },
    w_old2 = {
      lines = {
        { id = "w_old2_default", text = "On the night we first landed here, so that somebody remembers we arrived hungry. Zarrin says it is morbid, and then he eats two pieces and says it needs salt, and for once I agree with him." },
        { id = "w_old2_w1", when = { profession = "Cooking" }, text = "You cook, so you will know: some dishes are not for pleasure. They are for remembering, and they are very hard to get right." },
      },
      choices = {
        { text = "Memory has a taste.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let me ask you about something else, Nyoma.", next = "BACK" },
      },
    },
  },

  topics = {
    furbolgs = { { id = "tp_furbolgs", text = "The Gnarlpine used to trade me honey for flatbread at the wood's edge. I still bake a few extra, out of habit, and then eat them myself." } },
    background = { { id = "tp_background", text = "I sell cooking supplies in Dolanaar and I keep the village's recipes. I also keep an argument going with Zarrin, as a public service." } },
    sisterhood_of_elune = { { id = "tp_sisterhood_of_elune", text = "My dearest friend serves in the Temple kitchen. I think of the Sisterhood kindly, and I think they are underfed." } },
    teldrassil = { { id = "tp_teldrassil", text = "Everything grows large on this tree, and quickly. I taste it twice before it goes in the pot." } },
    advice = { { id = "tp_advice", text = "Carry salt and one spice you love. They weigh nothing, and they make a cold camp bearable." } },
    _none = { { id = "tp_none", text = "I have no idea, dear. Ask Danlyia; if it has been said aloud in Dolanaar, she has heard it." } },
  },
}

---------------------------------------------------------------------------
-- Khardan Proudblade
---------------------------------------------------------------------------
P:NPC {
  key = "khardan", id = TODO_NPC("Khardan Proudblade"), name = "Khardan Proudblade", title = "Weaponsmith",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service", gender = "male",
  communities = { "shadowglen" }, temper = { "proud", "kindly" }, values = { "craft", "tradition" },
  notices = { "class", "race" },

  impression = {
    first = "Khardan Proudblade sells weapons inside Aldrassil to the young of Shadowglen and makes each of them hold a blade properly before he will take their coin. He is proud of his steel and prouder of the hands it goes to.",
    third = "{name} met Khardan Proudblade, the weaponsmith of Aldrassil.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back, young one. You may touch the edge, friend. You know how." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Welcome, young one. Do not touch the edge. I mean it." },
    { id = "g_hello", text = "Welcome, young one. Do not touch the edge to see whether it is sharp. It is." },
    { id = "g_back", when = { metBefore = true }, text = "You return, and your blade with you. Let me see what you have done to it." },
    { id = "g_warrior", when = { class = "WARRIOR" }, text = "One of Alyissia's students. Stand straight, then, and show me your grip before you show me your purse." },
  },

  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You hold your hands as Frahun's students do, a little too still. I have daggers for you. They are honest steel, whatever use you put them to." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter. Keina sells the bows, by the door, but you will want a knife for close work, and that is mine to provide." },
    { id = "n_outsider", cat = "race", when = { race = { "Human", "Dwarf", "Gnome" } },
      text = "An outlander, in Aldrassil. You will find our blades lighter than you are used to. Swing one before you judge it." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Then take this one, and hold it as you would if a grell leapt at you from the grass. Show me." },
        { id = "x5_ask_c1", when = {class = "WARRIOR"}, text = "You'll hold it well enough, I've no doubt, but show me how you'd hold it after a long day of fighting, when your arm aches." },
      },
      choices = {
        { text = "Like this. Tight, and close to the body.", next = "x5_ask2" },
        { text = "Like this. Loose, ready to swing.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Hmm. Better than most, though you squeeze too hard, which tires the wrist. Relax the last two fingers and let the blade do the work." },
      },
      choices = {
        { text = "I'll practise that. Thank you, smith.", next = "BACK" },
        { text = "My grip works for me.", next = "BACK" },
      },
    },
    x5_glaive = {
      lines = {
        { id = "x5_glaive_default", text = "Not anymore. My mother forged them, and I have her tools, but the Sentinels buy their glaives in Darnassus now, from smiths with bigger forges. I make the small blades for the young ones instead." },
      },
      choices = {
        { text = "Does it trouble you?", next = "x5_glaive2" },
      },
    },
    x5_glaive2 = {
      lines = {
        { id = "x5_glaive2_default", text = "A little, in the evenings, when I look at her tools. But the young ones need a first blade, and someone must make it well, and I would sooner make a dagger that saves a child's life than a glaive that hangs on a captain's wall." },
      },
      choices = {
        { text = "Small work can matter as much as great work.", next = "BACK", reply = "I believe so, and I'm glad you do too.", fx = { align = { honor = 1 } } },
        { text = "A smith should aim for the finest work.", next = "BACK", reply = "Perhaps, and I may yet. But not today.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else, Khardan.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Khardan Proudblade. I arm the young of Shadowglen for their first steps beyond this tree, as my mother did before the Sundering for those who marched against the Legion. The steel is plainer now, but the purpose is the same." },
      },
      again = {
        { id = "h_again", text = "Haste is not my way. What would you ask?" },
        { id = "h_again2", text = "Yes, young one?" },
        { id = "h_again3", text = "Something more? The whetstone will keep." },
      },
      choices = {
        { text = "Show me your weapons.", next = "BUSINESS" },
        { text = "Your family has armed elves since the Sundering?", next = "family" },
        { text = "What does a young one need first?", next = "first" },
        { text = "Who else outfits the glade?", next = "glade" },
        { text = "Check my grip, then, smith.", next = "xwar", when = { class = { "WARRIOR", "ROGUE", "HUNTER" } } },
        { text = "I've worked a forge. Is this folded steel?", next = "xsmith", when = { profession = "Blacksmithing" } },
        { text = "What did your mother forge for the Sentinels?", next = "w_mother" },
        { text = "You make them hold a blade first. Test me.", next = "x5_ask" },
        { text = "Do you still forge glaives?", next = "x5_glaive" },
        { text = "Elune guard you, Khardan.", next = "END" },
      },
    },
    family = {
      lines = {
        { id = "family_default", text = "Longer. The Proudblades forged glaives for the Sentinels when Zin-Azshari still stood. I have my mother's hammer, and her habit of testing a buyer before a blade. She held that a weapon given to the wrong hand was the smith's shame as much as the wielder's." },
      },
      choices = {
        { text = "Have you ever refused a sale?", next = "family2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    family2 = {
      lines = {
        { id = "family2_default", text = "Three times in my life. Once to a youth who smiled at the edge in a way I did not like. He came back a year on, steadier, and I sold him the same sword. The other two I have never seen again, and I do not regret them." },
      },
      choices = {
        { text = "A smith should judge who he arms.", next = "BACK", reply = "So my mother taught. It has cost me coin and never sleep.", fx = { align = { honor = 1 } } },
        { text = "A smith sells steel. Judging isn't his place.", next = "BACK", reply = "Then I am a poor smith by your measure, and content to be.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    first = {
      lines = {
        { id = "first_default", text = "A blade short enough to control and plain enough to lose without grief. They all want the long one on the wall. I tell them they may have it when they bring me the short one worn down by use, and not before." },
      },
      choices = {
        { text = "Do they bring it back?", next = "first2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    first2 = {
      lines = {
        { id = "first2_default", text = "The good ones do. They come in from Dolanaar with a nicked and sharpened dagger and a different look, and I take the long sword down myself. It is the best part of my trade. Alyissia sends me word when one is ready, though I can generally tell." },
      },
      choices = {
        { text = "That's a proud moment. Something else.", next = "BACK", fx = { trait = { kind = 1 } } },
      },
    },
    glade = {
      lines = {
        { id = "glade_default", text = "Janna Brightmoon clothes them, and frets. Dellylah feeds them. Keina strings their bows and Andiss fits their first mail. We are all within a few steps of one another around the trunk, and no child of Shadowglen leaves without passing every one of us." },
      },
      choices = {
        { text = "A whole tree seeing them off.", next = "glade2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    glade2 = {
      lines = {
        { id = "glade2_default", text = "It is how it should be. When I was young we were sent off by a whole city. There are fewer of us now, and fewer children, and so each one is seen off the more carefully. I do not think they know how closely they are watched down that road." },
      },
      choices = {
        { text = "They'll know one day. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xwar = {
      lines = {
        { id = "xwar_default", text = "Hold it out. Thumb along the spine, there, and loosen the last two fingers, for you are strangling it. A blade is held as one holds a bird, firmly enough that it cannot fly and gently enough that it lives. Better. Again, and slower." },
      },
      choices = {
        { text = "Like a bird. I'll practise. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xsmith = {
      lines = {
        { id = "xsmith_default", text = "Eight folds, quenched in moonwell water. You will find it harder than dwarven steel and less forgiving, and it must be oiled, for Teldrassil is damp. If you have a forge of your own, I should be glad to hear how your people draw out a tang." },
      },
      choices = {
        { text = "We'll trade methods. Something else.", next = "BACK" },
      },
    },
    w_mother = {
      lines = {
        { id = "w_mother_default", text = "Glaives, mostly, three-bladed and balanced for the throw, and a few swords for the captains who wanted them. She made one for Tyrande Whisperwind, before the Sundering, and she never spoke of it, because she said the glaive was the Priestess's and not hers." },
      },
      choices = {
        { text = "Do you have any of her work?", next = "w_mother2" },
        { text = "Your family's work is in good hands.", next = "BACK", reply = "I hope so. I measure every blade I make against hers, and most of them fall short." },
      },
    },
    w_mother2 = {
      lines = {
        { id = "w_mother2_default", text = "One small knife she made for me when I was a child, with a blade no longer than my thumb. I keep it on a cord around my neck, and I have never sharpened it, because the edge she put on it is still the best I have ever seen." },
      },
      choices = {
        { text = "Some edges shouldn't be touched.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I had something else on my mind, Khardan.", next = "BACK" },
      },
    },
  },

  topics = {
    sentinels = { { id = "tp_sentinels", text = "The Sentinels forge their own glaives, as they should. But most of them held one of my daggers first." } },
    highborne = { { id = "tp_highborne", text = "My family made blades for the palace guard, once. We do not boast of it, and we do not forget how that city ended." } },
    background = { { id = "tp_background", text = "I am the weaponsmith of Aldrassil. My family has armed our people's young since before the Sundering." } },
    burning_legion = { { id = "tp_burning_legion", text = "My mother's glaives went to the war against the Legion. I pray mine never need go to another." } },
    teldrassil = { { id = "tp_teldrassil", text = "The damp of this tree rusts a blade in a week. I tell every young one to oil it nightly, and half of them remember." } },
    advice = { { id = "tp_advice", text = "Oil the blade each night and learn the short one before the long. Everything else is practice." } },
    _none = { { id = "tp_none", text = "That I do not know, young one. Ask Tenaron Stormgrip, at the crown; he has thought about most things." } },
  },
}

---------------------------------------------------------------------------
-- Dellylah
---------------------------------------------------------------------------
P:NPC {
  key = "dellylah", id = TODO_NPC("Dellylah"), name = "Dellylah", title = "Food & Drink",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service", gender = "female",
  communities = { "shadowglen" }, temper = { "bright", "motherly" }, values = { "hospitality", "community" },
  notices = { "race", "weary" },

  impression = {
    first = "Dellylah sells food and drink inside Aldrassil and is usually the first to feed a young elf on the morning they set out. She remembers what each of them liked, long after they have forgotten Shadowglen.",
    third = "{name} met Dellylah, who sells food and drink in Aldrassil.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Good morning, friend, or evening! Whatever it is, it's better now you're here." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Good morning, or evening. I lose track. What do you want?" },
    { id = "g_hello", text = "Good morning, or evening, I lose track under the boughs. Have you eaten? No, I can see you have not." },
    { id = "g_back", when = { metBefore = true }, text = "Back again! The same as last time, or shall I surprise you?" },
  },

  notice = {
    { id = "n_weary", cat = "weary", when = { resting = true },
      text = "You are worn to a thread. Sit on the root there and drink this before you say another word." },
    { id = "n_outsider", cat = "race", when = { race = { "Human", "Dwarf", "Gnome" } },
      text = "Oh! A visitor from over the sea. I have never fed one of your people before. You must tell me honestly if any of this is not to your taste." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "One of Mardant's young druids. He works you till you forget your supper, I know. Take two, and say I insisted." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Hmm, let me look at you. Something sweet but not too sweet, and something to carry, because you look like you don't stop to eat. A moonberry tart, I think, and a bit of bread." },
      },
      choices = {
        { text = "That's exactly right.", next = "x5_ask2" },
        { text = "I'd rather have plain bread.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Then I'll remember that, and next time you come I'll have it ready. That's the whole of my trade, you see, remembering what people want before they know they want it." },
      },
      choices = {
        { text = "That's a fine trade.", next = "BACK" },
        { text = "Let me ask you about something else, Dellylah.", next = "BACK" },
      },
    },
    x5_grell = {
      lines = {
        { id = "x5_grell_default", text = "Stealing, throwing, and spoiling what they don't take. They came right up to the pool last week and spat in the berry baskets, which I've never seen a grell do in all my years here." },
      },
      choices = {
        { text = "Something's driving them mad.", next = "x5_grell2" },
      },
    },
    x5_grell2 = {
      lines = {
        { id = "x5_grell2_default", text = "Something, yes, and the wise ones look very grim about it. All I know is that I've lost three baskets, and the young ones are going hungry on their first morning." },
      },
      choices = {
        { text = "I'll clear the grells from the pool.", next = "BACK", reply = "Bless you, dear. Come back for a tart when you're done." },
        { text = "I'll come back for a tart. Another question.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Dellylah, and I keep the young of Shadowglen fed: spring water, moonberry juice, bread and whatever fruit the glade has given this week. Nobody starts a long road well on an empty stomach." },
        { id = "h_nelf", when = { race = "NightElf" }, text = "Another one setting out! You all have the same look, half brave and half hungry. I can do something about the second half, at least." },
      },
      again = {
        { id = "h_again", text = "No one hurries in Aldrassil, dear, so stay a while." },
        { id = "h_again2", text = "Oh, I like company while I slice!" },
        { id = "h_again3", text = "Something more? Have a berry while you think." },
      },
      choices = {
        { text = "Let me see your food.", next = "BUSINESS" },
        { text = "You remember what everyone liked?", next = "remember" },
        { text = "Where does your fruit come from?", next = "fruit" },
        { text = "What's the talk in the tree?", next = "talk" },
        { text = "I started out here. Do you remember me?", next = "xnelf", when = { race = "NightElf" } },
        { text = "I cook a little. What's in the juice?", next = "xcook", when = { profession = "Cooking" } },
        { text = "What do you feed the ones who come back hurt?", next = "w_hurt" },
        { text = "What do you think I'd like?", next = "x5_ask" },
        { text = "The grells are stealing food now?", next = "x5_grell" },
        { text = "Thank you, Dellylah.", next = "END" },
      },
    },
    remember = {
      lines = {
        { id = "remember_default", text = "Every one. Alyissia's warriors want bread and plenty of it, Shanda's priests ask for the juice and then are too shy to ask for more, and Ayanna Everstride's hunters would live on dried strider if I let them. It is a way of knowing people, what they reach for first." },
      },
      choices = {
        { text = "And what do the ones who leave reach for?", next = "remember2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    remember2 = {
      lines = {
        { id = "remember2_default", text = "Something to carry. They stand here on their last morning and suddenly want a loaf for the road, though Dolanaar is barely an hour's walk. I wrap it for them, and I put a moonberry in the cloth, and I do not tell them it is there." },
      },
      choices = {
        { text = "Small kindnesses hold a people together.", next = "BACK", reply = "I am doing my part, then. It is the only kind I am any good at.", fx = { align = { light = 1 } } },
        { text = "You coddle them. The world won't.", next = "BACK", reply = "No, it will not. All the more reason they should remember one place that did.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    fruit = {
      lines = {
        { id = "fruit_default", text = "From the glade itself, mostly. The moonberries grow by the pool to the north, and I gather them at first light before the grells are about. They used to scatter when I came. Now they sit and watch me, and I gather rather faster." },
      },
      choices = {
        { text = "The grells have grown bold.", next = "fruit2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    fruit2 = {
      lines = {
        { id = "fruit2_default", text = "Bold, and mean with it. One threw a stone at me last week, which I have never known a grell do. Gilshalan Windwalker has been sending the young ones to deal with them, and I am sorry for it, but I should like to pick my berries in peace." },
      },
      choices = {
        { text = "So you should. Something else.", next = "BACK", fx = { learn = { "teldrassil" } } },
      },
    },
    talk = {
      lines = {
        { id = "talk_default", text = "That a dryad has been seen south-west of the tree, which nobody can remember happening before. Melithar Staghelm went quite still when he heard. And Janna Brightmoon says the robes are coming back torn higher up, whatever that means, and she has told the Conservator." },
      },
      choices = {
        { text = "You hear a great deal, selling bread.", next = "talk2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    talk2 = {
      lines = {
        { id = "talk2_default", text = "Everybody eats, dear, and nobody minds what they say in front of the bread seller. I do not carry tales. But if a young one asks me whether the glade is as safe as it was, I tell them the truth, and I give them a second loaf." },
      },
      choices = {
        { text = "Good. The young deserve the truth.", next = "BACK", reply = "They do. It sits better with something to eat.", fx = { align = { order = -1 } } },
        { text = "Better not to frighten them before they've begun.", next = "BACK", reply = "I thought so once. Then one came back hurt, and asked why nobody had said.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xnelf = {
      lines = {
        { id = "xnelf_default", text = "Let me look at you. Yes! Bread with the crust torn off, and you took the juice and pretended you did not want it. You have grown into your shoulders. Sit, and tell me everything since." },
      },
      choices = {
        { text = "Crust torn off. You do remember.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xcook = {
      lines = {
        { id = "xcook_default", text = "Moonberries, crushed and strained through linen, a spoon of honey from the hives above Dolanaar, and a leaf of mint if I have it. The trick is to let it stand a night in the cool of the roots. It is never as good made in a hurry." },
      },
      choices = {
        { text = "A night in the cool. Something else.", next = "BACK" },
      },
    },
    w_hurt = {
      lines = {
        { id = "w_hurt_default", text = "Warm bread and moonberry juice with a little extra honey, and I don't ask what happened until they've finished the cup. Then they tell me, mostly, about the grells and the spiders, and I listen and say it was very brave." },
      },
      choices = {
        { text = "And was it?", next = "w_hurt2" },
        { text = "They're lucky to have you.", next = "BACK", reply = "I am lucky to have them. Bread is easy; coming home is the hard part." },
      },
    },
    w_hurt2 = {
      lines = {
        { id = "w_hurt2_default", text = "It usually was, in its way, and sometimes it was very foolish as well. I tell them the brave part and let Shanda tell them the foolish part. They come back to me afterward for more bread, and by then they're laughing at themselves." },
        { id = "w_hurt2_w1", when = { race = "NightElf" }, text = "Did you come home to me hurt, the first time? I don't remember it, which means you hid it well, or Shanda got to you first." },
      },
      choices = {
        { text = "Bread and courage go together.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Can we turn to something else, Dellylah?", next = "BACK" },
      },
    },
  },

  topics = {
    sentinels = { { id = "tp_sentinels", text = "The Sentinels on the Dolanaar road stop for water and never stay to talk. I put a berry in the cup, and they pretend not to notice." } },
    elune = { { id = "tp_elune", text = "I leave the first berry of each morning's picking at the moonwell. It is always gone by noon, and I choose not to ask who takes it." } },
    background = { { id = "tp_background", text = "I sell food and drink inside Aldrassil. I have fed nearly every young elf of this glade on the morning they left it." } },
    teldrassil = { { id = "tp_teldrassil", text = "The grells sit and watch me pick berries now, where once they ran. I do not like it, and I have said so." } },
    advice = { { id = "tp_advice", text = "Eat before you set out, and carry one thing you can eat walking. The road always takes longer than they tell you." } },
    cenarion_circle = { { id = "tp_cenarion_circle", text = "The druids forget their suppers when they are learning a new shape. I send it up to them and they send back the bowl licked clean." } },
    _none = { { id = "tp_none", text = "Oh, I would not know that, dear. Ask Melithar; he is down by the roots and he likes to be asked." } },
  },
}

---------------------------------------------------------------------------
-- Alanna Raveneye
---------------------------------------------------------------------------
P:NPC {
  key = "alanna", id = TODO_NPC("Alanna Raveneye"), name = "Alanna Raveneye", title = "Enchanting Trainer",
  bible = "bibles/more_folk.md", role = "trainer", tier = "service", gender = "female",
  communities = { "teldrassil_wilds" }, temper = { "absorbed", "gentle" }, values = { "learning", "craft" },
  notices = { "craft", "class" },

  impression = {
    first = "Alanna Raveneye teaches enchanting in the Oracle Glade, well away from the villages, because she says the work wants quiet. She tends to answer a question a moment after it is asked, as though returning from somewhere.",
    third = "{name} met Alanna Raveneye, who teaches enchanting in the Oracle Glade.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you, friend. Come, listen to this ring with me. It sings for you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hm? Oh. Forgive me. I was listening to a ring, and I'd rather go on listening." },
    { id = "g_hello", text = "Hm? Oh, forgive me. I was listening to a ring. You are welcome here; do sit, and mind the dust on that stone." },
    { id = "g_back", when = { metBefore = true }, text = "You have come back to the Glade. Good. I think I have remembered what I meant to tell you last time." },
    { id = "g_ench", when = { profession = "Enchanting" }, text = "You carry a rod, and it has been used. Then we may skip the part where I explain what dust is." },
    { id = "g_camp", when = { questActive = TODO_QUEST("Camping 101: Enchanting") }, text = "Lyreena's lessons have reached even the Oracle Glade, I see. Sit, and I will show you what an enchanter can add to a camp, which is less than you hope and more than nothing." },
  },

  notice = {
    { id = "n_ench", cat = "craft", when = { profession = "Enchanting" },
      text = "There is strange dust on your gloves, and a little essence under the nail. You have been unmaking things. Was it hard, the first time? It is for everyone." },
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "A mage. You pull magic out of the air, and I only coax out what is already sleeping in a thing. I should think my way would seem very slow to you." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "One moment. There. Your weapon hums low, as if it has been used often and well, and your pack holds something that hums a little wrong, like a cracked bell. Did you take something from the Oracle Glade?" },
      },
      choices = {
        { text = "I did. A harpy dropped it.", next = "x5_ask2" },
        { text = "No. I've taken nothing.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Then it is harpy work, whatever it is, and you should not keep it. Bring it to me and I'll unmake it, so that it hums no more." },
      },
      choices = {
        { text = "I'll bring it to you.", next = "BACK", reply = "Good. The quiet will thank you." },
        { text = "I'll keep it for now. Something else?", next = "BACK" },
      },
    },
    x5_arynia = {
      lines = {
        { id = "x5_arynia_default", text = "She guards the Oracle Tree, and she sits by my fire some evenings, and she tells me the harpies come closer every week. She is very calm about it, which frightens me more than if she were not." },
      },
      choices = {
        { text = "Why should calm frighten you?", next = "x5_arynia2" },
      },
    },
    x5_arynia2 = {
      lines = {
        { id = "x5_arynia2_default", text = "I hear it in her voice, the way I hear it in a blade that has been used too often. She has seen a great deal, and the calm ones are the ones who have stopped expecting things to get better." },
      },
      choices = {
        { text = "Then I'll help her drive the harpies back.", next = "BACK", reply = "She would be grateful, though she would never say it." },
        { text = "Let's speak of something else, Alanna.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Alanna Raveneye, and I teach the art of enchantment to those willing to walk this far for it. I keep to the Oracle Glade because the craft is half listening, and one cannot listen in a village." },
        { id = "h_ench", when = { profession = "Enchanting" }, text = "You have begun the art already. There is more I can show you, when you have gathered the dusts and essences for it and are ready to give up something you made." },
      },
      again = {
        { id = "h_again", text = "Yes? Ask. I am here, mostly." },
        { id = "h_again2", text = "Tell me, and I shall catch up." },
        { id = "h_again3", text = "Something more? One moment. There. Go on." },
      },
      choices = {
        { text = "Teach me enchanting.", next = "BUSINESS" },
        { text = "What's wrong with teaching in Dolanaar?", next = "far" },
        { text = "How does one enchant a thing?", next = "how" },
        { text = "The Oracle Glade isn't as safe as it was.", next = "glade" },
        { text = "Unmaking a fine blade for dust feels like waste.", next = "xench", when = { profession = "Enchanting" } },
        { text = "Our ancestors' enchantments nearly ended the world.", next = "xnelf", when = { race = "NightElf" } },
        { text = "What can an enchanter do for a camp?", next = "camp", when = { questActive = TODO_QUEST("Camping 101: Enchanting") } },
        { text = "What does a made thing sound like?", next = "w_sound" },
        { text = "What do you hear when you listen to me?", next = "x5_ask" },
        { text = "Tell me about Sentinel Arynia Cloudsbreak.", next = "x5_arynia" },
        { text = "Quiet hours, Alanna.", next = "END" },
      },
    },
    far = {
      lines = {
        { id = "far_default", text = "Listen, and you will hear the difference. Every made thing hums, very faintly, and in Dolanaar there are a thousand made things humming at once. Here there is the wind, the Oracle Tree and the sea below the bough, and I can hear a single ring across the clearing. My students complain of the walk and stop complaining after the first lesson." },
      },
      choices = {
        { text = "Does no one else live out here?", next = "far2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    far2 = {
      lines = {
        { id = "far2_default", text = "Sentinel Arynia Cloudsbreak keeps the watch by the Oracle Tree, and we share a fire some evenings without saying much, which suits us both. There is a great nightsaber called Mist who goes where she pleases. And harpies, on the rise to the north, whom I could do without." },
      },
      choices = {
        { text = "Quiet company, harpies aside. Something else.", next = "BACK", fx = { trait = { curious = 1 } } },
      },
    },
    how = {
      lines = {
        { id = "how_default", text = "You begin by unmaking. A thing that has held magic can be persuaded to give it up, as dust or essence or a shard, and then it is no longer a thing. With what you have gathered you may wake a new property in something else. So every enchantment is paid for with another's ending." },
      },
      choices = {
        { text = "That seems a sad sort of craft.", next = "how2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    how2 = {
      lines = {
        { id = "how2_default", text = "I find it honest. Nothing is conjured from nothing; I cannot pretend to more than I was given. The Highborne forgot that. They thought power was a well with no bottom, and you know what came of it." },
      },
      choices = {
        { text = "Magic with a cost is magic kept in check.", next = "BACK", reply = "That is the whole of what I teach, under the formulas. I am glad it shows.", fx = { align = { order = 1 } } },
        { text = "Limits are for the timid. Power should be sought.", next = "BACK", reply = "So said Queen Azshara's court, very beautifully. I shall keep to my dust.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "highborne" } } },
      },
    },
    glade = {
      lines = {
        { id = "glade_default", text = "No. The Bloodfeather harpies have grown in number and come lower than they did, and I have had to set a ward on my worktable, which I resent. Sentinel Arynia has been asking travelers to thin them. I hear their belts when they fly over, cheap charms, badly made." },
      },
      choices = {
        { text = "You can hear a harpy's belt?", next = "glade2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    glade2 = {
      lines = {
        { id = "glade2_default", text = "One hears what one has trained to hear. It is a nasty little sound, like a cracked bell. Someone is making trinkets for them, or they are stealing them, and either way I should like to know from whom. If you find one intact, bring it to me before you sell it." },
      },
      choices = {
        { text = "I'll bring one if I can. Something else.", next = "BACK", fx = { trait = { curious = 1 } } },
      },
    },
    xench = {
      lines = {
        { id = "xench_default", text = "It should feel so, a little, every time. On the day it stops, put down the rod for a season. I still thank each piece before I unmake it, under my breath, and my students laugh at me, and then I notice the better ones doing the same." },
      },
      choices = {
        { text = "I'll thank the next one. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xnelf = {
      lines = {
        { id = "xnelf_default", text = "They did, and that is why some of the elders would have me teach nothing at all. But the arcane and the enchanter's art are cousins and not twins. I draw nothing from any well. I only move what is already in the world from one small vessel to another, and I ask first." },
      },
      choices = {
        { text = "A fair distinction. Something else.", next = "BACK" },
      },
    },
    camp = {
      lines = { { id = "ca_default", text = "A little light that needs no oil, and a ward on the bedroll that keeps the damp out, and a rod that hums when something large comes near in the dark. None of it is grand, but all of it is listening on your behalf while you sleep.", fx = { learn = { "camping" } } } },
      choices = { { text = "Listening while I sleep. Something else.", next = "BACK" } },
    },
    w_sound = {
      lines = {
        { id = "w_sound_default", text = "A sword hums like a plucked string, low and long. A cloak whispers. A ring from the old days, before the Sundering, sings so sweetly that I have to put it down and walk away, because it remembers far more magic than it should." },
      },
      choices = {
        { text = "Why walk away from it?", next = "w_sound2" },
        { text = "I'd like to hear that ring.", next = "BACK", reply = "No, you would not, and I hope you never do. Some songs are better left unheard." },
      },
    },
    w_sound2 = {
      lines = {
        { id = "w_sound2_default", text = "The Highborne were people who kept listening, and it tempts me to do the same. I take what I need from a thing and I stop. That is the whole of the craft as I teach it, and it is harder than any rune." },
        { id = "w_sound2_w1", when = { class = "MAGE" }, text = "You hear the arcane too, I expect, in your own way. Do you ever find it hard to stop? I ask without judgment." },
      },
      choices = {
        { text = "Knowing when to stop is wisdom.", next = "BACK", fx = { align = { order = 1 } }, reply = "The only wisdom our people paid quite so dearly for, I think." },
        { text = "Listening never hurt anyone.", next = "BACK", fx = { align = { order = -1 } }, reply = "Tell that to the ruins under the Veiled Sea. They listened for a very long time." },
        { text = "I had something else on my mind, Alanna.", next = "BACK" },
      },
    },
  },

  topics = {
    cenarion_circle = { { id = "tp_cenarion_circle", text = "The druids think my craft a small unwisdom, and tell me so kindly. I think theirs a large patience, and tell them the same." } },
    elune = { { id = "tp_elune", text = "I work by moonlight when I can. The essences settle better, and so do I." } },
    background = { { id = "tp_background", text = "I teach enchanting in the Oracle Glade. It is a long walk, and that is partly the point." } },
    highborne = { { id = "tp_highborne", text = "They believed power had no bottom. Every lesson I give begins by showing that it has." } },
    teldrassil = { { id = "tp_teldrassil", text = "The tree hums, too, if you are quiet enough. Of late the note has not been quite true, and I cannot tell you why." } },
    advice = { { id = "tp_advice", text = "Before you unmake a thing, be sure you will not want it tomorrow. Dust does not go back into a sword." } },
    _none = { { id = "tp_none", text = "I do not know. Forgive me, I am seldom thinking of anything further off than this table." } },
  },
}

-- Second sweep: Dolanaar's and Aldrassil's remaining vendors, and Orenthil Whisperwind.

---------------------------------------------------------------------------
-- Sinda
---------------------------------------------------------------------------
P:NPC {
  key = "sinda", id = TODO_NPC("Sinda"), name = "Sinda", title = "Leather Armor Merchant",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service", gender = "female",
  communities = { "dolanaar" }, temper = { "quiet", "exacting" }, values = { "craft", "thrift" },
  notices = { "craft", "class" },

  impression = {
    first = "Sinda cuts and sells leather armor in Dolanaar, and she speaks less than her neighbours but notices more. She judged the fit of what I was wearing before I had said a word.",
    third = "{name} met Sinda, who sells leather armor in Dolanaar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ishnu-alah, friend. For you, the best jerkins, the ones I keep in back." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Ishnu-alah. Jerkins, bracers, boots. Choose, and pay." },
    { id = "g_hello", text = "Ishnu-alah. I have jerkins, bracers and boots, all of them cut here in Dolanaar, and all of them cut to last." },
    { id = "g_back", when = { metBefore = true }, text = "You are back, and that strap I looked at has stretched further. Sit, and let me see it." },
    { id = "g_lw", when = { profession = "Leatherworking" }, text = "You work hide yourself, by the look of your thumbs. Then you will know what you are looking at on my table." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = { "HUNTER", "ROGUE", "DRUID" } },
      text = "You move like someone who needs quiet leather, and what you have on creaks at the shoulder. I can mend that, or sell you something that never learned to creak." },
    { id = "n_skin", cat = "craft", when = { profession = "Skinning" },
      text = "Your knife has been through nightsaber hide lately, for the smell stays in the sheath. If the cuts were clean, Nadyia Maneweaver will want to see them." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Very well. When it wears through, will you bring it to me to be mended, or will you buy something new and throw the old away?" },
      },
      choices = {
        { text = "I'll mend it. Good leather deserves it.", next = "x5_ask2" },
        { text = "I'll buy new. I don't have time to wait.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Then I know what kind of customer you are, and I'll cut accordingly. Those who mend get a thicker hide and a looser seam, so that it can be opened and closed again." },
      },
      choices = {
        { text = "Mending honours the beast that gave the hide.", next = "BACK", reply = "A skinner's answer. The beast would thank you.", fx = { align = { honor = 1 } } },
        { text = "A new piece is a fresh start.", next = "BACK", reply = "Some would say so. I would not.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind, Sinda.", next = "BACK" },
      },
    },
    x5_radnaal = {
      lines = {
        { id = "x5_radnaal_default", text = "He teaches skinning in Dolanaar, and his students bring me their best hides. He is old and gruff, and he makes them thank every animal aloud, which some find foolish and I find right." },
      },
      choices = {
        { text = "Do you thank the animals too?", next = "x5_radnaal2" },
      },
    },
    x5_radnaal2 = {
      lines = {
        { id = "x5_radnaal2_default", text = "Every time I cut a hide. Not aloud, as he does, but I do it all the same, because a jerkin that was taken without thanks never sits right on the shoulders." },
      },
      choices = {
        { text = "Then I'll thank my kills too.", next = "BACK" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Sinda. I cut the leathers for Dolanaar, and I share a fire with Shalomon, Jeena Featherbow and Meri Ironweave, who see to the blades, the bows and the mail. Between us the village goes out dressed for the forest, which is all I ask." },
      },
      again = {
        { id = "h_again", text = "Something more? The jerkins on that peg are newly oiled, if you want to feel them." },
        { id = "h_again2", text = "Talk, and I will answer as I work." },
        { id = "h_again3", text = "Busy as my hands are, my ears are not." },
      },
      choices = {
        { text = "Show me your leathers.", next = "BUSINESS" },
        { text = "Where do your hides come from?", next = "hides" },
        { text = "You four share one fire.", next = "fire" },
        { text = "You sized me up the moment I walked in.", next = "sized" },
        { text = "What would you put on a cat's shoulders?", next = "xdruid", when = { class = "DRUID" } },
        { text = "Does Nadyia buy from outsiders too?", next = "xskin", when = { profession = "Skinning" } },
        { text = "What's the most important piece you make?", next = "w_piece" },
        { text = "You asked me once if I'd mend or replace. Ask again.", next = "x5_ask" },
        { text = "Who is Radnaal Maneweaver?", next = "x5_radnaal" },
        { text = "Elune light your path, Sinda.", next = "END" },
      },
    },
    hides = {
      lines = {
        { id = "hides_default", text = "From Teldrassil, every one of them. Radnaal Maneweaver and his students skin the nightsabers and the striders on the road to Darnassus, and Nadyia tans what they bring. I take the hides that are too good to be practised on." },
      },
      choices = {
        { text = "Are there hides you refuse?", next = "hides2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hides2 = {
      lines = {
        { id = "hides2_default", text = "I refuse anything taken from the timberlings or from beasts near the furbolg village. The hide may look sound, but it goes soft and sour within a season, and I will not sell a jerkin that rots on its owner. Whatever ails the Gnarlpine is in the animals around them too." },
      },
      choices = {
        { text = "A careful seller is worth the extra silver.", next = "BACK", reply = "It costs me trade, and I have never once regretted it.", fx = { align = { order = 1 } } },
        { text = "Sour leather still sells, to someone.", next = "BACK", reply = "And then it fails them in the forest. I would rather keep my name.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    fire = {
      lines = {
        { id = "fire_default", text = "We do, in the cold months. Meri talks for all of us, Jeena hums while she strings, and Shalomon says perhaps six words between dusk and dawn. I find it restful, for nobody there expects me to be clever." },
      },
      choices = {
        { text = "What do the six words tend to be?", next = "fire2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    fire2 = {
      lines = {
        { id = "fire2_default", text = "Usually they are about the edge on a blade, and once in a long while about Hyjal. He was there, and Meri knows better than to ask him. When he does speak of it, the rest of us put down our work and listen." },
      },
      choices = {
        { text = "Some silences have been earned. Something else.", next = "BACK", fx = { trait = { kind = 1 } } },
      },
    },
    sized = {
      lines = {
        { id = "sized_default", text = "I did, and I do it to everyone, so do not take it as a discourtesy. A seam tells me where its wearer has been and how hard they were pressed there. Yours tell me you have been running more than you have been resting." },
      },
      choices = {
        { text = "You are not wrong.", next = "sized2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    sized2 = {
      lines = {
        { id = "sized2_default", text = "Then let me ask you something in return. When it wears through, will you mend what you have, or will you buy new?" },
      },
      choices = {
        { text = "I mend. A thing I've repaired is a thing I trust.", next = "BACK", reply = "That is how I was taught, and it is how I would teach you, if you ever had a season to spare.", fx = { trait = { patient = 1 }, affinity = 1 } },
        { text = "I buy new. The road doesn't wait on stitching.", next = "BACK", reply = "That is honest, and it keeps me in trade. Buy well, then, so that you buy seldom." },
      },
    },
    xdruid = {
      lines = {
        { id = "xdruid_default", text = "Very little, and that is the art of it. A druid's harness must lie flat on two legs and on four, so I cut it loose at the shoulder and leave no buckle where a foreleg bends. Kal sends his students to me once they have torn their first one in the change." },
      },
      choices = {
        { text = "Loose at the shoulder. I will remember. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xskin = {
      lines = {
        { id = "xskin_default", text = "She buys from anyone whose cuts are straight, and she is kinder about crooked ones than I am. Take your hides to her before they dry, and tell her where each beast fell, for she will ask." },
      },
      choices = {
        { text = "I'll take them today. Something else.", next = "BACK" },
      },
    },
    w_piece = {
      lines = {
        { id = "w_piece_default", text = "Gloves, though nobody believes it. A young one will fight in a torn jerkin and never notice, but a glove that slips on a bow or a hilt gets them killed, and so I spend twice as long on a glove as on anything else." },
      },
      choices = {
        { text = "What makes a good glove?", next = "w_piece2" },
        { text = "Gloves seem a small thing.", next = "BACK", reply = "Small, until one slips. I have seen what a bad glove costs, and I will not sell one." },
      },
    },
    w_piece2 = {
      lines = {
        { id = "w_piece2_default", text = "A thin palm, so you can feel what you hold, and a thick back, so the claws find leather and not knuckle. I learned that from Jeena Featherbow, who came to me with blisters from a bow she had made herself and asked me to fix her hands." },
        { id = "w_piece2_w1", when = { class = "HUNTER" }, text = "You draw a bow, so look at your own palms. If there is a callus at the base of the first finger, your glove is too thick there." },
      },
      choices = {
        { text = "Small things save lives.", next = "BACK", fx = { trait = { practical = 1 } } },
        { text = "Let me take this another way, Sinda.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_background", text = "I cut and sell leather armor in Dolanaar. I have done so since the village was planted." } },
    furbolgs = { { id = "tp_furbolgs", text = "I will not buy a hide taken near the Gnarlpine. Something has soured the beasts there, as it soured them." } },
    teldrassil = { { id = "tp_teldrassil", text = "The leather tells me the tree is not well. Hides from the eastern boughs have not cured properly for some years." } },
    sentinels = { { id = "tp_sentinels", text = "The Sentinels wear leather, and Meri fits their shields. They come to me for the straps, which matter more than they admit." } },
    advice = { { id = "tp_advice", text = "Oil your leather before the rain, never after it. Most of what I mend was ruined by kindness that came too late." } },
    _none = { { id = "tp_none", text = "That is beyond my bench. Ask Innkeeper Keldamyr, for he hears everything that passes through Dolanaar." } },
  },
}

---------------------------------------------------------------------------
-- Brannol Eaglemoon
---------------------------------------------------------------------------
P:NPC {
  key = "brannol", id = TODO_NPC("Brannol Eaglemoon"), name = "Brannol Eaglemoon", title = "Clothier",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service", gender = "male",
  communities = { "dolanaar" }, temper = { "gentle", "wry" }, values = { "craft", "community" },
  notices = { "class", "race" },

  impression = {
    first = "Brannol Eaglemoon sells cloth and robes in Dolanaar with a gentle, wry patience. He seems to know every novice in the village by the state of their hems.",
    third = "{name} met Brannol Eaglemoon, the clothier of Dolanaar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back, friend. Robes, shirts, and a little conversation, if you like." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Welcome. Robes, shirts, plain things. Buy what you need." },
    { id = "g_hello", text = "Welcome, friend. I have robes, shirts and good plain cloth, and nothing here will weigh on you the way mail does." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, you have returned, and with a new tear at the cuff, I see. The forest has been at you again." },
    { id = "g_caster", when = { class = { "PRIEST", "MAGE", "WARLOCK" } }, text = "A robe-wearer, at last. I had begun to think all the world went about in leather." },
  },

  notice = {
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "You carry yourself like one of Laurna Morninglight's pupils, though your hem says you kneel on rougher ground than hers do. I have a heavier weave that forgives the knees." },
    { id = "n_human", cat = "race", when = { race = { "Human", "Dwarf", "Gnome" } },
      text = "You are not of the forest, and yet you came to a night elf for your cloth. I am flattered, and I shall try to remember that your people prefer sleeves." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Brannol Eaglemoon, and I clothe Dolanaar, or as much of it as will stand still to be measured. Laurna's novices come to me for their robes, and half the village comes for mending it is too proud to do at home." },
      },
      again = {
        { id = "h_again", text = "What more may I tell you?" },
        { id = "h_again2", text = "Cloth is patient, and so am I." },
        { id = "h_again3", text = "Yes, friend? Stand still a moment and I'll measure while we talk." },
      },
      choices = {
        { text = "Show me what you have.", next = "BUSINESS" },
        { text = "Who do you sew for, mostly?", next = "sew" },
        { text = "Your cloth is paler than Darnassus cloth.", next = "pale" },
        { text = "You must hear a great deal, measuring people.", next = "hear" },
        { text = "What weave suits a priestess on the road?", next = "xpriest", when = { class = "PRIEST" } },
        { text = "Is it true the looms were sung to, once?", next = "xnelf", when = { race = "NightElf" } },
        { text = "Keldamyr says you fought on the slopes of Hyjal.", next = "ne_hyjal", when = { race = "NightElf" } },
        { text = "What's the hardest garment to make?", next = "w_hard" },
        { text = "Walk in peace, Brannol.", next = "END" },
      },
    },
    sew = {
      lines = {
        { id = "sew_default", text = "The novices, first of all, because Laurna Morninglight will not have them at prayer in travelling clothes. After them come the young druids, who tear everything they own learning to change shape, and who are always surprised by it." },
      },
      choices = {
        { text = "Do the druids pay for all that tearing?", next = "sew2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    sew2 = {
      lines = {
        { id = "sew2_default", text = "Kal pays, and sighs, and tells me that I am part of their instruction. He believes a student who must walk through Dolanaar to my door in a ruined shirt learns care faster than one who is lectured. I think he is right, though it is hard on the shirts." },
      },
      choices = {
        { text = "Shame teaches quickly. Kal knows his work.", next = "BACK", reply = "So he says, and the tears do grow smaller each season.", fx = { align = { order = 1 } } },
        { text = "That's a hard lesson to hand a child.", next = "BACK", reply = "So I mend them quickly and say nothing while I do it.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    pale = {
      lines = {
        { id = "pale_default", text = "You have a good eye. I bleach mine in moonlight on the lake shore at Al'Ameth, as it was done before there was a Darnassus to buy from. It takes three nights longer, and it gives a grey that the city dyers cannot quite match." },
      },
      choices = {
        { text = "Is the lake still safe for that?", next = "pale2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    pale2 = {
      lines = {
        { id = "pale2_default", text = "Less than it was. Denalan keeps his camp there now, studying the sick plants, and he has asked me to stay off the eastern bank where the timberlings walk. I spread my cloth nearer the road, and I bring it in before the mist comes down." },
      },
      choices = {
        { text = "A wise caution. Something else.", next = "BACK", fx = { learn = { "teldrassil" } } },
      },
    },
    hear = {
      lines = {
        { id = "hear_default", text = "Far more than I repeat. A person being measured must stand still and has nothing to do but talk, and so I know who is homesick, who is frightened of the furbolgs, and who has been sneaking toward Ban'ethil to look at them." },
      },
      choices = {
        { text = "And what do you do with it?", next = "hear2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hear2 = {
      lines = {
        { id = "hear2_default", text = "Very little, and that is why they keep telling me. If a child is truly in danger, I mention to Sentinel Kyra Starsong that a certain path might want watching, and I name no names. What would you do with such knowledge, I wonder?" },
      },
      choices = {
        { text = "Keep it. A confidence is a debt.", next = "BACK", reply = "Then you are a friend of this shop. You may be measured here whenever you like.", fx = { align = { honor = 1 } } },
        { text = "Use it. Secrets are worth more than cloth.", next = "BACK", reply = "Perhaps they are, in other shops. In mine they are only kept.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xpriest = {
      lines = {
        { id = "xpriest_default", text = "A close wool for the body and linen at the wrists, where the hands must be free for blessing. Do not be tempted by silk until you have stopped sleeping on the ground. Shanda's pupils from Shadowglen all learn that in their first rain." },
      },
      choices = {
        { text = "Wool and linen. Thank you. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xnelf = {
      lines = {
        { id = "xnelf_default", text = "My grandmother swore to it. She said the old weavers of Suramar sang the warp straight, and that a robe so made never frayed. I hum at my own loom, in case she was right, and my robes fray just as everyone's do." },
      },
      choices = {
        { text = "Keep humming. It can't hurt. Something else.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    ne_hyjal = {
      lines = {
        { id = "nhj_default", text = "Keldamyr says a great many things over his counter. I carried water and arrows up the mountain for the Sentinels, which is fighting of a sort, and I saw Archimonde from further away than I would like you to believe when I tell it at the inn." },
      },
      choices = {
        { text = "What did you see?", next = "ne_hyjal2" },
        { text = "I'd like to talk about something else, Brannol.", next = "BACK" },
      },
    },
    ne_hyjal2 = {
      lines = {
        { id = "nhj2_default", text = "Light, at the end, pouring out of the World Tree like the whole sky had caught fire, and then a silence I have never heard before or since. The next morning my hair had a grey thread in it, and that was how I learned we could grow old." },
      },
      choices = { { text = "A strange way to learn it. Something else.", next = "BACK", fx = { learn = { "nordrassil" } } } },
    },
    w_hard = {
      lines = {
        { id = "w_hard_default", text = "A novice's first robe, every time. It must be plain enough that she does not think herself grand, and fine enough that she does not think herself forgotten, and Laurna Morninglight inspects every one by lamplight." },
      },
      choices = {
        { text = "Has Laurna ever refused one?", next = "w_hard2" },
        { text = "That's a delicate balance.", next = "BACK", reply = "It is, and I miss it as often as I strike it. Laurna sees every miss." },
      },
    },
    w_hard2 = {
      lines = {
        { id = "w_hard2_default", text = "Twice. Once because the hem was a finger too long, which was fair, and once because I had sewn a little silver moon inside the collar where nobody would see it. She made me take it out, and then the next day she asked me to sew one into her own." },
        { id = "w_hard2_w1", when = { class = "PRIEST" }, text = "You have worn such a robe, I think, or will. Look inside the collar, someday. Some tailors cannot help themselves." },
      },
      choices = {
        { text = "Laurna has a soft side.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I'd like to talk about something else, Brannol.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_background", text = "I am the clothier of Dolanaar. I bleach my own cloth by the lake, and I mend what the forest tears." } },
    furbolgs = { { id = "tp_furbolgs", text = "The children creep toward Ban'ethil to stare at the Gnarlpine. I wish they feared them a little more than they do." } },
    teldrassil = { { id = "tp_teldrassil", text = "Denalan says the plants by the lake are sick. I only know that my cloth dries slower there than it used to." } },
    elune = { { id = "tp_elune", text = "I bleach by Her light, and so I count every robe I sell as partly Her work." } },
    advice = { { id = "tp_advice", text = "Buy your robe a hand too long. The forest will shorten it for you soon enough." } },
    _none = { { id = "tp_none", text = "I could not say, friend. Ask Athridas Bearmantle, who knows the tree better than any of us." } },
  },
}

---------------------------------------------------------------------------
-- Andiss
---------------------------------------------------------------------------
P:NPC {
  key = "andiss", id = TODO_NPC("Andiss"), name = "Andiss", title = "Armorer & Shieldcrafter",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service", gender = "male",
  communities = { "shadowglen" }, temper = { "steady", "plainspoken" }, values = { "protection", "duty" },
  notices = { "class", "level" },

  impression = {
    first = "Andiss fits the young of Shadowglen for their first mail and shields. He is steady and plain, and he will not let anyone leave his bench with a strap done up wrongly.",
    third = "{name} met Andiss, the armorer and shieldcrafter of Aldrassil.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Well met, friend. Mail, leather, shields, all sized for you, and a fair price." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Well met. Mail, leather and shields. Sized for most. Not discounted for you." },
    { id = "g_hello", text = "Well met. Mail, leather and shields, all sized for those who are only beginning. Hold out your arm and let me see the length of it." },
    { id = "g_back", when = { metBefore = true }, text = "You have come back whole, and so the armor did its work. Let me look at the dents and learn what hit you." },
    { id = "g_war", when = { class = "WARRIOR" }, text = "A warrior. Then Alyissia has sent you, and she will have told you a shield is half of fighting. She is right." },
  },

  notice = {
    { id = "n_war", cat = "class", when = { class = "WARRIOR" },
      text = "You carry your shield a hand too low. Every one of Alyissia's students does it in the first month, and every one of them has a bruise on the collarbone to show for it." },
    { id = "n_young", cat = "level", when = { maxLevel = 8 },
      text = "You have not been out of the glen long, for there is still no scratch on you. Let us keep it so for as long as we may." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Hold still. Hmm, your arm strap is done up too tight, so the shield will pull your shoulder when you're struck, and the grip is worn smooth, so it will slip when your palm sweats." },
      },
      choices = {
        { text = "How do I fix the grip?", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Wrap it in a strip of fresh leather, and rough it with a file before you go out. A shield that slips in the hand is worse than no shield at all." },
      },
      choices = {
        { text = "I'll see to it. Thank you, Andiss.", next = "BACK" },
        { text = "Can we turn to something else, Andiss?", next = "BACK" },
      },
    },
    x5_ironforge = {
      lines = {
        { id = "x5_ironforge_default", text = "A pauldron, and a lesson. He showed me how his people rivet a shoulder plate so that it moves with the arm, and I've used his method ever since, though I make it lighter." },
      },
      choices = {
        { text = "Do you trust dwarven ways?", next = "x5_ironforge2" },
        { text = "So outsiders taught a kaldorei armorer.", next = "x5_ironforge2" },
      },
    },
    x5_ironforge2 = {
      lines = {
        { id = "x5_ironforge2_default", text = "I trust what works, whoever teaches it. Our people have been alone for ten thousand years, and I think we forgot that others might know things we did not." },
      },
      choices = {
        { text = "The Alliance makes us all stronger.", next = "BACK", reply = "Most of us believe so, though not everyone in Dolanaar agrees.", fx = { align = { order = 1 } } },
        { text = "Our ways served us well enough before.", next = "BACK", reply = "They did. And yet the dwarven rivet holds better than ours.", fx = { align = { order = -1 } } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Andiss, and I make the first armor that most children of Shadowglen ever wear. Khardan Proudblade puts a blade in their hands and Keina a bow, but it is my work that brings them home again to complain about the weight." },
      },
      again = {
        { id = "h_again", text = "Louder, if you please, over the hammer." },
        { id = "h_again2", text = "Rivet by rivet, I'll listen while you talk." },
        { id = "h_again3", text = "Yes? I have a moment between shields." },
      },
      choices = {
        { text = "Let me see your armor.", next = "BUSINESS" },
        { text = "What do the young ones break first?", next = "breaks" },
        { text = "Night elf mail looks lighter than the dwarves' work.", next = "light" },
        { text = "Have you much call for shields in Shadowglen?", next = "call" },
        { text = "What should I check before every fight?", next = "xwar", when = { class = { "WARRIOR", "HUNTER" } } },
        { text = "I've heard Darnassus has its own armorers.", next = "city" },
        { text = "Who taught you to make armor?", next = "w_teach" },
        { text = "Check my straps, then.", next = "x5_ask" },
        { text = "The Ironforge smith left you something?", next = "x5_ironforge" },
        { text = "Elune guard you, Andiss.", next = "END" },
      },
    },
    breaks = {
      lines = {
        { id = "breaks_default", text = "The straps, always. They pull a buckle tight in fear and never loosen it again, and by the third day the leather has torn at the hole. I replace more straps than I sell shields, and I do not grudge it." },
      },
      choices = {
        { text = "What breaks after the straps?", next = "breaks2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    breaks2 = {
      lines = {
        { id = "breaks2_default", text = "Their confidence, the first time a webwood spider comes over the shield's rim instead of politely striking the front of it. I cannot rivet that back on. I can only tell them that Gilshalan Windwalker still looks over his shoulder in the cave, and he has hunted those spiders for longer than they have been alive." },
      },
      choices = {
        { text = "Fear that keeps you careful is worth keeping.", next = "BACK", reply = "That is what I tell them, in more words and with less grace.", fx = { align = { order = 1 } } },
        { text = "Better they learn to laugh at the spiders.", next = "BACK", reply = "The ones who laugh come back with the worst bites. But they do come back.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    light = {
      lines = {
        { id = "light_default", text = "It is lighter, and it is meant to be. A Sentinel must run a league through the boughs and still draw a bow at the end of it. Dwarven plate would stop more, I grant you, but its wearer would still be on the road when the fight was over." },
      },
      choices = {
        { text = "Have you handled dwarven work yourself?", next = "light2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    light2 = {
      lines = {
        { id = "light2_default", text = "Since the Alliance came to us, yes. A smith of Ironforge passed through and left me a pauldron to study, and I have had it on my bench for two years. I admire it very much, and I would not wear it up a tree for all the silver in his mountain." },
      },
      choices = {
        { text = "Each folk armors for its own ground. Something else.", next = "BACK", fx = { trait = { curious = 1 } } },
      },
    },
    call = {
      lines = {
        { id = "call_default", text = "A great deal, I am sorry to say. The grells in the north of the glen throw stones, and a thrown stone is the first thing a shield teaches you about. Then there are the nightsabers, which teach the second thing, that a shield is no use if you do not turn with it." },
      },
      choices = {
        { text = "And the third thing?", next = "call2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    call2 = {
      lines = {
        { id = "call2_default", text = "The third is that it is heavy, and that you will carry it all the same. Conservator Ilthalaine sends the young out to thin the beasts, and I see them go by with their shields slung on their backs like cradles. They come home carrying them in front, and that is how I know they have learned." },
      },
      choices = {
        { text = "A good way to mark it. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xwar = {
      lines = {
        { id = "xwar_default", text = "Check the grip, the arm strap and the rim, in that order, and do it with your eyes shut so that your hands learn it. A cracked rim will turn a blade the first time and guide it into you the second. I have told Alyissia so until she is tired of hearing it." },
      },
      choices = {
        { text = "Grip, strap, rim. I'll learn it blind. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    city = {
      lines = {
        { id = "city_default", text = "Darnassus has one, and a fine one. Cylania keeps the armorer's stall there, and her mail is prettier than mine. I make what a beginner can afford to dent, and when they have outgrown me I send them up the road to her with a clear conscience." },
      },
      choices = {
        { text = "No rivalry, then? Something else.", next = "BACK" },
      },
    },
    w_teach = {
      lines = {
        { id = "w_teach_default", text = "A Sentinel quartermaster in Ashenvale, who had no patience for anything that was not exactly right. She would throw a badly riveted shirt into the river and make me fish it out, and she said that was so I would remember it was meant to be carried wet." },
      },
      choices = {
        { text = "Did that work?", next = "w_teach2" },
        { text = "That sounds harsh.", next = "BACK", reply = "Harsh, and right. I have never once made a shirt that rusts at the rivets." },
      },
    },
    w_teach2 = {
      lines = {
        { id = "w_teach2_default", text = "It did. I have never once made a shirt that rusts at the rivets, and I think of her every time I close one. She fell at the Battle of Mount Hyjal, holding a gate with a spear she had made herself, and I have tried to make armor worthy of her since." },
        { id = "w_teach2_w1", when = { class = "WARRIOR" }, text = "You stand in the front, so you will know how much depends on a rivet you will never see. That is what she taught me." },
      },
      choices = {
        { text = "Hard teachers leave lasting marks.", next = "BACK", fx = { align = { order = 1 } }, reply = "They do. Hers is on every shirt I make, whether anyone knows it or not." },
        { text = "She could have taught more gently.", next = "BACK", fx = { align = { order = -1 } }, reply = "She could have. But I am not sure I would have listened." },
        { text = "I had something else on my mind, Andiss.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_background", text = "I am the armorer and shieldcrafter of Aldrassil. I make what the young wear on their first day out." } },
    sentinels = { { id = "tp_sentinels", text = "Half the Sentinels on this tree wore my mail before they wore the Temple's. I look for my rivets when they pass." } },
    teldrassil = { { id = "tp_teldrassil", text = "The grells grow bolder each season, and I sell more shields because of it. I take no pleasure in the trade." } },
    advice = { { id = "tp_advice", text = "Loosen your buckles when the fighting is done. Leather that is never rested tears when you need it most." } },
    _none = { { id = "tp_none", text = "I know armor and little else. Tenaron Stormgrip, up in the tree, is the one to ask." } },
  },
}

---------------------------------------------------------------------------
-- Keina
---------------------------------------------------------------------------
P:NPC {
  key = "keina", id = TODO_NPC("Keina"), name = "Keina", title = "Bowyer",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service", gender = "female",
  communities = { "shadowglen" }, temper = { "bright", "teasing" }, values = { "skill", "patience" },
  notices = { "class", "race" },

  impression = {
    first = "Keina strings bows by the door in Aldrassil and teases every young hunter who buys one. Under the teasing she is watching how they stand, and she corrects it before they leave.",
    third = "{name} met Keina, the bowyer of Aldrassil.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Good day to you, friend! Bows, arrows, and a wink for my favorite customer!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Good day. Bows, arrows and quivers. No winks today." },
    { id = "g_hello", text = "Good day to you! Bows, arrows and quivers, and a word of advice with each, whether you want it or not." },
    { id = "g_back", when = { metBefore = true }, text = "You again! Tell me you still have all your arrows, and I shall know you are lying." },
    { id = "g_hunter", when = { class = "HUNTER" }, text = "A hunter. Ayanna sent you down, did she? Then stand over there and let me see your draw before I sell you anything." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Your string has a fray two fingers below the nock. It will hold for perhaps ten more shots, and it will choose the worst of them to part." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf! I have heard that your people shoot with powder and thunder. It must be difficult to creep up on anything." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Show me. Hmm, your elbow drops at the end of the draw, so the arrow flies low, and you hold your breath too long. Breathe out as you loose, and keep the elbow high." },
        { id = "x5_ask_c1", when = {class = "HUNTER"}, text = "You draw well, but you watch the arrow instead of the target. Let it go and keep your eyes where it's going." },
      },
      choices = {
        { text = "I'll keep my elbow up.", next = "x5_ask2" },
        { text = "My aim has never failed me.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Then try it my way once, at that knot by the pool, and see if you don't hit it closer. If you don't, I'll say no more." },
      },
      choices = {
        { text = "I'll try it.", next = "BACK" },
        { text = "Let's speak of something else, Keina.", next = "BACK" },
      },
    },
    x5_ayanna = {
      lines = {
        { id = "x5_ayanna_default", text = "Ayanna teaches the young to shoot, and I make their bows, and we argue every evening about whose fault it is when they miss. She says it's the bow, and I say it's the hunter." },
      },
      choices = {
        { text = "Who's right?", next = "x5_ayanna2" },
      },
    },
    x5_ayanna2 = {
      lines = {
        { id = "x5_ayanna2_default", text = "Both of us, depending on the student. A bad bow will ruin a good archer, and a bad archer will ruin a good bow, and the young ones are often both." },
      },
      choices = {
        { text = "Then you need each other.", next = "BACK" },
        { text = "Both your faults, then. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Keina, and I make the bows for Shadowglen. Ayanna Everstride teaches the young to shoot them, Khardan sells them a knife for when they miss, and I stand here by the door and count how many arrows come home." },
      },
      again = {
        { id = "h_again", text = "I can talk and string at once." },
        { id = "h_again2", text = "The glue wants a moment to set anyway, so ask." },
        { id = "h_again3", text = "Something more? Stand straighter while you ask it." },
      },
      choices = {
        { text = "Show me your bows.", next = "BUSINESS" },
        { text = "How many arrows do come home?", next = "home" },
        { text = "You watch how every buyer stands.", next = "stance" },
        { text = "What wood do you use?", next = "wood" },
        { text = "What would you make of a rifle?", next = "xgun", when = { race = { "Dwarf", "Gnome", "Human" } } },
        { text = "My string keeps fraying at the same place.", next = "xhunter", when = { class = "HUNTER" } },
        { text = "Do you ever shoot yourself?", next = "w_shoot" },
        { text = "Watch me draw, then. What do I do wrong?", next = "x5_ask" },
        { text = "Tell me about Ayanna Everstride.", next = "x5_ayanna" },
        { text = "Shoot straight, Keina.", next = "END" },
      },
    },
    home = {
      lines = {
        { id = "home_default", text = "About one in three, in a student's first week. The rest are in the grass, in the pool, or in trees that have done nothing to deserve it. I have asked Conservator Ilthalaine whether the young might be set to gathering them, and he says the forest will give them back in its own time." },
      },
      choices = {
        { text = "Does it give them back?", next = "home2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    home2 = {
      lines = {
        { id = "home2_default", text = "In a manner of speaking. The grells collect them. I have seen one of the little brutes with four of my arrows stuck in its belt like trophies, and every one of them had missed it. I was not sure whether to be insulted for myself or for the student." },
      },
      choices = {
        { text = "For the student. The arrows flew true enough.", next = "BACK", reply = "You are kind, and you are wrong, but I shall take it.", fx = { trait = { witty = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    stance = {
      lines = {
        { id = "stance_default", text = "Of course I do. A bow is cut to a body, and a body that stands badly will blame the bow. So I watch the feet first, and if the feet are wrong I say so, and nobody thanks me until about a month later." },
      },
      choices = {
        { text = "Do you sell to the ones who won't listen?", next = "stance2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    stance2 = {
      lines = {
        { id = "stance2_default", text = "Sadly, though I have thought about refusing. A bow in clumsy hands is still better than no bow, out among the nightsabers. But I sell them the plain one, and I keep the good yew for someone who will hear me." },
      },
      choices = {
        { text = "Right. Fine work should go to careful hands.", next = "BACK", reply = "So I tell myself, each time I put the yew back on the hook.", fx = { align = { order = 1 } } },
        { text = "Their coin is as good as anyone's. Sell them the yew.", next = "BACK", reply = "Their coin is, yes. It is their elbows I object to.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    wood = {
      lines = {
        { id = "wood_default", text = "Fallen wood only, from Teldrassil itself. I take no living bough, for the tree is young and Melithar Staghelm would have a great deal to say about it. The grain is quick and springy, and a little wild, as you would expect of wood that grew so fast." },
      },
      choices = {
        { text = "Wild how?", next = "wood2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    wood2 = {
      lines = {
        { id = "wood2_default", text = "It moves with the weather more than old Ashenvale wood ever did. A bow I cut in the dry will pull a finger heavier in the mist. I tell my buyers to learn their bow again each morning, and the good ones do. Dazalar in Dolanaar says the same, and he is harder to please than I am." },
      },
      choices = {
        { text = "A bow you must greet each morning. Something else.", next = "BACK", fx = { learn = { "teldrassil" } } },
      },
    },
    xgun = {
      lines = {
        { id = "xgun_default", text = "I should want to stand a long way behind it. One of your kind let me hold his, and it was heavy and cold and smelled like a forge. He told me it never frays. I told him it never sings either, and we parted friends." },
      },
      choices = {
        { text = "You should hear one echo off a mountain. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xhunter = {
      lines = {
        { id = "xhunter_default", text = "Your nock has a burr in it, and no string will last until it is filed smooth. Give it here. It is the work of a moment, and I would rather do it than hear that one of Ayanna's pupils was let down by a bow." },
      },
      choices = {
        { text = "Thank you, Keina. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    w_shoot = {
      lines = {
        { id = "w_shoot_default", text = "Every evening, after the door is shut, at a knot on the far side of the pool. Ayanna Everstride says I shoot like a bowyer, which means I am more interested in watching the bow bend than in where the arrow goes." },
      },
      choices = {
        { text = "Is she right?", next = "w_shoot2" },
        { text = "That's a strange insult.", next = "BACK", reply = "It is a bowyer's insult, which means it is half a compliment. I have chosen to hear the second half." },
      },
    },
    w_shoot2 = {
      lines = {
        { id = "w_shoot2_default", text = "Completely. I watch the limbs on every draw to see whether they come back true, and I hit the knot perhaps one time in five. But I know every bow I have made better than its owner ever will, and that is what I am for." },
        { id = "w_shoot2_w1", when = { class = "HUNTER" }, text = "You shoot better than I do, I can tell by the way you stand. Never mind. Come and let me watch your bow bend some evening." },
      },
      choices = {
        { text = "Everyone has their own skill.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I had something else on my mind, Keina.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_background", text = "I am the bowyer of Aldrassil. Every hunter in Shadowglen takes a first bow from my hands." } },
    teldrassil = { { id = "tp_teldrassil", text = "The wood of this tree is quick and restless. I make good bows of it, and I do not pretend it is Ashenvale yew." } },
    sentinels = { { id = "tp_sentinels", text = "The Sentinels string their own bows and trust nobody else to do it. I respect that, and I sell them the staves." } },
    advice = { { id = "tp_advice", text = "Unstring your bow at night. A bow kept bent forgets how to spring." } },
    _none = { { id = "tp_none", text = "I have not the faintest notion. Ask Tenaron Stormgrip, and climb carefully on your way up." } },
  },
}

---------------------------------------------------------------------------
-- Lyrai
---------------------------------------------------------------------------
P:NPC {
  key = "lyrai", id = TODO_NPC("Lyrai"), name = "Lyrai", title = "General Supplies",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service", gender = "female",
  communities = { "shadowglen" }, temper = { "brisk", "kindly" }, values = { "preparedness", "community" },
  notices = { "level", "race" },

  impression = {
    first = "Lyrai sells general supplies to the young of Shadowglen and checks their packs as if they were her own children's. She is brisk about it, and plainly fond of them.",
    third = "{name} met Lyrai, who sells general supplies in Aldrassil.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Good day, friend. Water, bread, and a little something extra for your road." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Good day. Water, bread, a bedroll. That's all I've got." },
    { id = "g_hello", text = "Good day. Water, bread, a bedroll and a bag to carry them in, which is everything you need and more than most remember." },
    { id = "g_back", when = { metBefore = true }, text = "Back already? Open your pack, then, and show me what you ran out of." },
    { id = "g_young", when = { maxLevel = 8 }, text = "Your first day out of the glen, is it? Then we shall go slowly, and you will not leave without a waterskin." },
  },

  notice = {
    { id = "n_young", cat = "level", when = { maxLevel = 8 },
      text = "Your pack is nearly empty and you are smiling, so I gather nobody has told you yet how far it is to Dolanaar. I shall tell you now, and then I shall sell you bread." },
    { id = "n_outl", cat = "race", when = { race = { "Human", "Dwarf", "Gnome" } },
      text = "An outlander in Shadowglen is a rare thing. Mind the pool, for it is deeper than it looks, and mind the grells, for they are smaller than they sound." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Let me see. Water, yes, but only half a skin. Bandages, none. A candle, no. You'll be lucky to reach Dolanaar without a scraped knee and a dark road." },
      },
      choices = {
        { text = "I'll manage without them.", next = "BACK", reply = "Many have said so on this road, and many came back limping. Take a candle, at least." },
        { text = "What should I add?", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Linen from Byancie in Dolanaar, a candle from me, and a full skin from the pool. It's not much weight, and it's the difference between a bad night and a dangerous one." },
      },
      choices = {
        { text = "I'll take your advice.", next = "BACK" },
        { text = "Let me take this another way, Lyrai.", next = "BACK" },
      },
    },
    x5_melithar = {
      lines = {
        { id = "x5_melithar_default", text = "Kin of the Archdruid's, as he'll tell you himself, though he'd rather you didn't make much of it. He watches over the young ones in Shadowglen and doesn't like them leaving before they're ready." },
      },
      choices = {
        { text = "Does he think they leave too soon?", next = "x5_melithar2" },
      },
    },
    x5_melithar2 = {
      lines = {
        { id = "x5_melithar2_default", text = "Every one of them, and he isn't shy about it. He's right half the time, to my mind, and wrong the other half, and the trick is knowing which half a child belongs to." },
      },
      choices = {
        { text = "The young need to learn for themselves.", next = "BACK", reply = "Whether he likes it or not, they will.", fx = { align = { order = -1 } } },
        { text = "Better they stay until they're ready.", next = "BACK", reply = "I tell them so, but they never listen.", fx = { align = { order = 1 } } },
        { text = "Good luck with that. Another question.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Lyrai. I keep the stores for Aldrassil, and I see every one of our young before they go out through the gate. Dellylah feeds them and Janna Brightmoon clothes them, and I make sure they are carrying something to put it all in." },
      },
      again = {
        { id = "h_again", text = "Shall I dig something else out from the back of the stall?" },
        { id = "h_again2", text = "Yes, dear? Ask." },
        { id = "h_again3", text = "I am only counting candles. Ask." },
      },
      choices = {
        { text = "Show me your supplies.", next = "BUSINESS" },
        { text = "What do the young forget most?", next = "forget" },
        { text = "You see everyone before they leave.", next = "leave" },
        { text = "Where do your stores come from?", next = "stores" },
        { text = "What should an outlander carry here?", next = "xout", when = { race = { "Human", "Dwarf", "Gnome" } } },
        { text = "I remember buying my first pack from you.", next = "xnelf", when = { race = "NightElf" } },
        { text = "Who was the hardest to send off?", next = "w_hard" },
        { text = "Check my pack, then. What have I forgotten?", next = "x5_ask" },
        { text = "Melithar Staghelm. Any relation to the Archdruid?", next = "x5_melithar" },
        { text = "Thank you, Lyrai. Farewell.", next = "END" },
      },
    },
    forget = {
      lines = {
        { id = "forget_default", text = "Water, though they are setting out from beside a pool. After that it is anything to make a fire with, because they have been told the forest dislikes fire and have concluded they must never be warm. I tell them a small careful fire offends nobody." },
      },
      choices = {
        { text = "Does the forest truly mind?", next = "forget2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    forget2 = {
      lines = {
        { id = "forget2_default", text = "Melithar Staghelm minds, and he speaks for a good deal of it. He and I have settled on dead wood, a ring of stones, and no flame left burning when you sleep. He inspects my flint and tinder each spring, as if they had grown more dangerous over the winter." },
      },
      choices = {
        { text = "He's right to be strict. Fire forgives nothing.", next = "BACK", reply = "So he says, and I let him inspect. It costs me an hour and buys a year of peace.", fx = { align = { order = 1 } } },
        { text = "A cold child is worse than a singed branch.", next = "BACK", reply = "That is what I told him, a little more politely, and it is why they are allowed any fire at all.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    leave = {
      lines = {
        { id = "leave_default", text = "Every one, and I remember each of them. They come to me bold and loud, and they go out through the gate a little quieter once the pack is on their shoulders and has some weight in it. I like them better quiet, for the quiet ones listen for the nightsabers." },
      },
      choices = {
        { text = "Do they all come back?", next = "leave2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    leave2 = {
      lines = {
        { id = "leave2_default", text = "Nearly all. Iverron went north after the spiders not long ago and was brought home poisoned, and Dirania Silvershine sat with him for days. He lived, and I have sold a great many more antidotes since, because fear is a better merchant than I am." },
      },
      choices = {
        { text = "Fear has its uses. Something else.", next = "BACK", fx = { trait = { kind = 1 } } },
      },
    },
    stores = {
      lines = {
        { id = "stores_default", text = "The bread and fruit are Dellylah's, and the bags are stitched in Dolanaar. The candles, the flint and the cord come up from Rut'theran by the portal, through Darnassus, and down the road by cart. Aldia in Dolanaar and I split each load, and we argue over the candles every time." },
      },
      choices = {
        { text = "Who wins?", next = "stores2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    stores2 = {
      lines = {
        { id = "stores2_default", text = "She does, because Dolanaar has an inn and an inn eats candles. But I have the young, and the young lose everything, and so I get the larger share of the cord. It is a fair peace, and it has lasted longer than some treaties I could name." },
      },
      choices = {
        { text = "Longer than most, I'd wager. Something else.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    xout = {
      lines = {
        { id = "xout_default", text = "Carry more water than you think you need, for you are not used to climbing, and all of Teldrassil is a climb. Take a light too, since your eyes are not ours and the boughs make it dusk by midday. I shall not think the less of you for a lantern." },
      },
      choices = {
        { text = "A lantern it is. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xnelf = {
      lines = {
        { id = "xnelf_default", text = "Did you? Then you will remember that I made you carry it twice around the trunk before I let you pay. I do that still. A pack that rubs in the first hundred paces will have you bleeding by Dolanaar." },
      },
      choices = {
        { text = "Twice around. I cursed you the whole way. Something else.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
      },
    },
    w_hard = {
      lines = {
        { id = "w_hard_default", text = "A little druid named Iverron, who went north after the spiders and came back on a litter. He was the one who had argued with me about carrying a second water skin, and I gave him one anyway, and it was empty when they found him." },
      },
      choices = {
        { text = "He drank it all?", next = "w_hard2" },
        { text = "I'm sorry. Is he well now?", next = "w_hard2" },
      },
    },
    w_hard2 = {
      lines = {
        { id = "w_hard2_default", text = "Every drop, and it kept him alive until the antidote reached him. He came to me on his feet a week later, very pale, and said nothing at all, and then he bought a third water skin. I have never been so pleased to sell anything." },
      },
      choices = {
        { text = "That second skin saved him.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "I have another question for you, Lyrai.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_background", text = "I sell general supplies in Aldrassil. I see every one of our young before they pass the gate." } },
    teldrassil = { { id = "tp_teldrassil", text = "The grells come closer to the path each year. I sell more lanterns now than I ever did." } },
    cenarion_circle = { { id = "tp_cenarion_circle", text = "Melithar Staghelm inspects my flint each spring. The druids are careful folk, and I should not wish them otherwise." } },
    advice = { { id = "tp_advice", text = "Pack your water first and your pride last. Only one of them will be any use by nightfall." } },
    _none = { { id = "tp_none", text = "I could not tell you, dear. Go up and ask Tenaron Stormgrip, who has the long view." } },
  },
}

---------------------------------------------------------------------------
-- Freja Nightwing
---------------------------------------------------------------------------
P:NPC {
  key = "freja", id = TODO_NPC("Freja Nightwing"), name = "Freja Nightwing", title = "Leather Armor Merchant",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service", gender = "female",
  communities = { "shadowglen" }, temper = { "dry", "watchful" }, values = { "craft", "independence" },
  notices = { "class", "craft" },

  impression = {
    first = "Freja Nightwing sells leather armor in Aldrassil with a dry tongue and a hunter's eye. She says she would rather be out among the trees, and I believed her.",
    third = "{name} met Freja Nightwing, who sells leather armor in Aldrassil.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Well met, friend. I have leather, and I'll find you the best of it." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Well met. I have leather. I'll watch you while you look at it." },
    { id = "g_hello", text = "Well met. I have leather for those who would rather not be heard coming. Have a look and tell me what you hunt." },
    { id = "g_back", when = { metBefore = true }, text = "Still alive, I see, and still in my leather. I shall take the credit for one of those." },
    { id = "g_rogue", when = { class = { "ROGUE", "HUNTER" } }, text = "You walk softly already. Good, for I do not much enjoy selling quiet leather to noisy feet." },
  },

  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You stepped around the loose board at my door without looking down. Frahun Shadewhisper teaches that, and very few of his pupils learn it so soon." },
    { id = "n_lw", cat = "craft", when = { profession = "Leatherworking" },
      text = "You have been stitching with waxed thread, for I can smell it on you. Good. Unwaxed thread is the reason half my mending exists." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Webwood spiders, lately, though I don't care for them. I hunt them to keep their numbers down, because they've grown bold and the young ones go into the cave thinking it's a game." },
      },
      choices = {
        { text = "What makes them bolder?", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "The same thing that makes the grells bolder, I think, though I couldn't say what it is. Ilthalaine says it's the balance, and Tarindrella says it's something worse. I only know they're bigger than they were." },
      },
      choices = {
        { text = "I'll hunt them with you.", next = "BACK", reply = "Then come at dusk, and bring a torch.", fx = { affinity = 1 } },
        { text = "Dusk, with a torch. What else?", next = "BACK" },
      },
    },
    x5_frahun = {
      lines = {
        { id = "x5_frahun_default", text = "All the time, because they need leathers quiet enough for creeping, and mine are the quietest in Shadowglen. Frahun Shadewhisper sends them over in pairs, and they always try to sneak up on me, and they never manage it." },
      },
      choices = {
        { text = "Why not?", next = "x5_frahun2" },
      },
    },
    x5_frahun2 = {
      lines = {
        { id = "x5_frahun2_default", text = "One small sound too many; a creature that sneaks always makes it. I've hunted these woods since before they were born, and I tell them so, and they go away sulking." },
      },
      choices = {
        { text = "Then teach them how to be quiet.", next = "BACK", reply = "That's Frahun's work, not mine." },
        { text = "I have another question for you, Freja.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Freja Nightwing. I sell jerkins, leggings and gloves to the young of Shadowglen, most of whom would sooner have mail because it shines. I tell them that the nightsaber has never worn mail and has never needed to." },
      },
      again = {
        { id = "h_again", text = "Quickly, if you can; the light is going and I mean to be in the trees." },
        { id = "h_again2", text = "Dusk is a long way off, and I have nowhere to be until then." },
        { id = "h_again3", text = "Anything else before I go?" },
      },
      choices = {
        { text = "Show me your leathers.", next = "BUSINESS" },
        { text = "You'd rather be hunting than selling.", next = "rather" },
        { text = "You'd pick leather over mail?", next = "why" },
        { text = "A Nightwing teaches the druids in Darnassus.", next = "kin" },
        { text = "What do you make of Frahun's pupils?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Who tans for you?", next = "xlw", when = { profession = { "Leatherworking", "Skinning" } } },
        { text = "How long will leather serve a hunter?", next = "hunt_leather", when = { class = "HUNTER" } },
        { text = "What have you seen near Shadowthread Cave?", next = "w_cave" },
        { text = "You'd rather be hunting. What do you hunt?", next = "x5_ask" },
        { text = "Frahun's pupils come to you for leathers?", next = "x5_frahun" },
        { text = "Good hunting, Freja.", next = "END" },
      },
    },
    rather = {
      lines = {
        { id = "rather_default", text = "Is it so plain? I hunted these woods before Aldrassil had a door to stand beside. But somebody must dress the children, and I had the hides and the knack, and so here I stand for most of the day." },
      },
      choices = {
        { text = "And after dusk?", next = "rather2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    rather2 = {
      lines = {
        { id = "rather2_default", text = "After dusk I go north toward the Shadowthread Cave and see what the webwood have been doing. Gilshalan Windwalker studies them, and I only count them. There are more each season, and they hang their lines lower over the path than they once did." },
      },
      choices = {
        { text = "Someone should thin them. I may see to it.", next = "BACK", reply = "Then speak to Gilshalan first, and do not go in alone. I mean that as more than a courtesy.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    why = {
      lines = {
        { id = "why_default", text = "Shake a mail shirt and listen. Every ring rubs its neighbour, and a strider can hear that at a hundred paces. Leather keeps its own counsel. You give up something when the blow lands, I admit, but far fewer blows find you." },
      },
      choices = {
        { text = "Andiss would argue the point.", next = "why2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    why2 = {
      lines = {
        { id = "why2_default", text = "He does argue it, every evening, and he is not a fool. He says a young fighter will be hit whatever they wear, and had better be wearing something that stops it. I say they had better learn not to be hit. Which of us would you send a child to?" },
      },
      choices = {
        { text = "To you. Not being struck beats being armored.", next = "BACK", reply = "I thought you had the look of it. Do not tell Andiss, for he sulks.", fx = { align = { order = -1 } } },
        { text = "To Andiss. Skill fails; mail doesn't.", next = "BACK", reply = "A sober answer, and he will be glad of it. I shall sell you gloves all the same.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    kin = {
      lines = {
        { id = "kin_default", text = "Fylerian. Yes, I know of him, and he knows of me, and we have managed for a very long time on that. The Nightwings are an old family with many branches, and not all of them went to the druids or the Temple. Some of us only wanted to walk in the woods." },
      },
      choices = {
        { text = "No quarrel between you, then?", next = "kin2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    kin2 = {
      lines = {
        { id = "kin2_default", text = "None at all. He serves the Enclave, and it is not easy service these days, from what comes down the road. I should not trade my stall for his place beside the Arch Druid, though his has the better view." },
      },
      choices = {
        { text = "Nor would I, from what I hear. Something else.", next = "BACK", fx = { learn = { "cenarion_circle" } } },
      },
    },
    xrogue = {
      lines = {
        { id = "xrogue_default", text = "They are quick, and they are too pleased with themselves, as the quick always are. Frahun cures them of it by sending them to pick the pockets of people who are expecting them. I sell them dark gloves afterward, and I never ask how it went." },
      },
      choices = {
        { text = "I won't tell you how it went. Something else.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    xlw = {
      lines = {
        { id = "xlw_default", text = "I tan my own, in a pit behind the trunk, and I am told it can be smelled from the pool. For the finer hides I send to Nadyia Maneweaver, on the road to Darnassus. If you have skins to sell, take them to her, for she pays better than I do." },
      },
      choices = {
        { text = "Nadyia Maneweaver. I'll remember. Something else.", next = "BACK" },
      },
    },
    hunt_leather = {
      lines = {
        { id = "hlt_default", text = "Until the beasts you hunt start biting harder than leather can stand, which for most hunters is somewhere past Ashenvale and before Feralas. After that you will want mail, and I will be sorry to lose you to the armorers, but come back for your bracers anyway." },
      },
      choices = { { text = "I'll come back for the bracers.", next = "BACK", fx = { affinity = 1 } } },
    },
    w_cave = {
      lines = {
        { id = "w_cave_default", text = "More webwood spiders than there ought to be, and bigger, and bolder about the daylight. Last week one came out to the edge of the trees and watched me for a whole hour, and I swear it was counting the arrows in my quiver." },
      },
      choices = {
        { text = "Have you told the Conservator?", next = "w_cave2" },
        { text = "Spiders don't count arrows.", next = "BACK", reply = "This one did. I moved three arrows to the other side of the quiver, and it watched them go." },
      },
    },
    w_cave2 = {
      lines = {
        { id = "w_cave2_default", text = "I have, and Ilthalaine nodded and wrote it down, and said the balance of the glen was being watched. Watched is not the same as kept, and I told him so. He did not like it, but he did not tell me I was wrong." },
        { id = "w_cave2_w1", when = { class = "HUNTER" }, text = "You hunt, so you know the look of a beast that has stopped being afraid. That is the look I saw, and I did not like it." },
      },
      choices = {
        { text = "Something is upsetting the glen.", next = "BACK" },
        { text = "I have another question for you, Freja.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_background", text = "I sell leather armor in Aldrassil. Before that I hunted these boughs, and I still do, after dusk." } },
    teldrassil = { { id = "tp_teldrassil", text = "The webwood spiders are spinning lower over the paths. I count them, and the count does not please me." } },
    cenarion_circle = { { id = "tp_cenarion_circle", text = "I have kin in the Enclave. I am content to leave the Circle's business to him." } },
    advice = { { id = "tp_advice", text = "Walk as if the forest were listening, because it is. Leather helps, but only feet can do the rest." } },
    _none = { { id = "tp_none", text = "That is no business of mine. Ask Conservator Ilthalaine, who makes everything his business." } },
  },
}

---------------------------------------------------------------------------
-- Orenthil Whisperwind
---------------------------------------------------------------------------
P:NPC {
  key = "orenthil", id = TODO_NPC("Orenthil Whisperwind"), name = "Orenthil Whisperwind",
  bible = "bibles/more_folk.md", role = "citizen", tier = "service", gender = "male",
  communities = { "shadowglen" }, temper = { "courteous", "bookish" }, values = { "hospitality", "learning" },
  notices = { "race", "level" },

  impression = {
    first = "Orenthil Whisperwind greets newcomers under the boughs of Aldrassil with a scholar's courtesy. He seems to have appointed himself to the task, and nobody has thought to stop him.",
    third = "{name} met Orenthil Whisperwind, who welcomes newcomers to Shadowglen.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ishnu-alah, friend, and welcome. It's always a pleasure to see you here." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Ishnu-alah. I am told some things about you. I'll try not to believe all of them." },
    { id = "g_hello", text = "Ishnu-alah, and welcome. I am told that somebody ought to say so to each new face, and I have taken the duty upon myself." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, we have met. You are welcome again, and that is a shorter speech, you will be glad to hear." },
    { id = "g_young", when = { maxLevel = 8 }, text = "A new face in Shadowglen! Be welcome under the boughs. Has anyone yet shown you where the pool is, and where the grells are not?" },
    { id = "g_voucher", when = { questActive = TODO_QUEST("Welcome!") }, text = "Ah, you carry a voucher with my name upon it. Be welcome, and let me see it, for I have been expecting you." },
  },

  notice = {
    { id = "n_outl", cat = "race", when = { race = { "Human", "Dwarf", "Gnome" } },
      text = "A guest from the eastern kingdoms, here in our nursery glen. You are the reason I began this work, for I thought it shameful that the Alliance should arrive and find nobody at the door." },
    { id = "n_young", cat = "level", when = { maxLevel = 8 },
      text = "You have the look of someone who woke only this morning with the whole world still ahead. I envy you a little, and I shall try not to lecture." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Orenthil Whisperwind. I hold no post in Aldrassil, as Conservator Ilthalaine will hasten to tell you. I simply stand where the path comes in, and I see that nobody begins their life on Teldrassil without a kind word and directions to the bread." },
      },
      again = {
        { id = "h_again", text = "What more would you hear? The wind has carried me many tales lately." },
        { id = "h_again2", text = "Please, I have all the day and half the night." },
        { id = "h_again3", text = "Yes, friend? I am always glad to be asked." },
      },
      choices = {
        { text = "Whisperwind. Are you kin to the High Priestess?", next = "name" },
        { text = "Tell me about this glen.", next = "glen" },
        { text = "You welcome everyone yourself.", next = "welcome" },
        { text = "What should I know about Aldrassil's people?", next = "people" },
        { text = "What do you make of us outlanders?", next = "xout", when = { race = { "Human", "Dwarf", "Gnome" } } },
        { text = "Were you here when the tree was planted?", next = "xnelf", when = { race = "NightElf" } },
        { text = "About this voucher I carry.", next = "voucher", when = { questActive = TODO_QUEST("Welcome!") } },
        { text = "What made you take up this welcome?", next = "w_why" },
        { text = "Thank you for the welcome, Orenthil.", next = "END" },
      },
    },
    name = {
      lines = {
        { id = "name_default", text = "Everyone asks, and I wish I had a grander answer. It is an old name and a wide one, and if Tyrande Whisperwind and I share a great-grandmother, neither of us has ever found her. I have never spoken with the High Priestess, though I bowed to her once, from some way off." },
      },
      choices = {
        { text = "A famous name must open doors.", next = "name2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    name2 = {
      lines = {
        { id = "name2_default", text = "It opens a few, and then it closes them again when people learn I am only myself. I decided long ago to be neither proud of it nor sorry for it. What do you think a name is worth?" },
      },
      choices = {
        { text = "Nothing. Deeds are the only name worth having.", next = "BACK", reply = "That is very nearly what I concluded, though it took me some centuries longer.", fx = { align = { honor = 1 } } },
        { text = "A great deal, if you use it well.", next = "BACK", reply = "You are more practical than I am. I never had the nerve to try.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    glen = {
      lines = {
        { id = "glen_default", text = "Shadowglen is where our young are raised now, in the shade of Aldrassil. The pool lies to the north, with the grells beyond it, and the Shadowthread Cave past them, which you should leave alone until Gilshalan Windwalker says otherwise. The road south leads out to Dolanaar." },
      },
      choices = {
        { text = "Isn't it risky raising children near grells and spiders?", next = "glen2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    glen2 = {
      lines = {
        { id = "glen2_default", text = "The Conservator holds that a little danger, watched over, makes a better teacher than none, and there is nowhere on this tree quite free of them anyway. I was raised more softly myself, long ago in Ashenvale, and I cannot say it made me braver." },
      },
      choices = {
        { text = "He may be right, then. Something else.", next = "BACK", fx = { trait = { curious = 1 } } },
      },
    },
    welcome = {
      lines = {
        { id = "welcome_default", text = "I do. When the kaldorei joined the Alliance, I thought of how it would be to cross the sea and climb into a stranger's tree and be met by nothing but stares. We are not a warm people at first sight, and I thought one of us ought to try." },
      },
      choices = {
        { text = "Does anyone thank you for it?", next = "welcome2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    welcome2 = {
      lines = {
        { id = "welcome2_default", text = "The dwarves do, loudly, and they try to give me ale. The young of our own people think me a harmless oddity, and I daresay they are right. I do not do it for thanks. I do it because the first hour in a strange place colours every hour after." },
      },
      choices = {
        { text = "It does. Mine was kinder for meeting you.", next = "BACK", reply = "Then I have done today's work, and done it well. Thank you.", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    people = {
      lines = {
        { id = "people_default", text = "Tenaron Stormgrip sits at the top of the tree and misses nothing below it. Dirania Silvershine tends the sick, Melithar Staghelm tends the beasts, and the trainers stand about the trunk, each convinced their own art is the one that matters. Be courteous to Dellylah, who has the food." },
      },
      choices = {
        { text = "Sound advice, that last. Something else.", next = "BACK" },
      },
    },
    xout = {
      lines = {
        { id = "xout_default", text = "I think you are loud, hurried and brave, and that we have been in need of all three. My people remember ten thousand years and it has made us slow to begin anything. You begin things before breakfast. I find it alarming and rather wonderful." },
      },
      choices = {
        { text = "We haven't your years. We have to hurry.", next = "BACK", reply = "Just so, and I try to remember it when one of you is impatient with me.", fx = { affinity = 1 } },
      },
    },
    xnelf = {
      lines = {
        { id = "xnelf_default", text = "I was, in a crowd, a long way back, and I could not see a thing. I remember the druids singing and somebody's child crying, and afterward a seedling no taller than my knee. I have never felt so hopeful about anything so small." },
      },
      choices = {
        { text = "And now we live in its branches. Something else.", next = "BACK", fx = { learn = { "teldrassil" } } },
      },
    },
    voucher = {
      lines = { { id = "vo_default", text = "It is an old courtesy to those who came early and gave generously, and I am glad to honour it. Hand it to me when you are ready, and we will see it done properly." } },
      choices = { { text = "I will. Something else.", next = "BACK" } },
    },
    w_why = {
      lines = {
        { id = "w_why_default", text = "A human sailor, the first I ever met, who came up through Rut'theran and stood under Aldrassil with his mouth open, and nobody said a word to him. He stood there for an hour. I finally went over and said good morning, and he nearly wept." },
      },
      choices = {
        { text = "What became of him?", next = "w_why2" },
        { text = "One kindness, and a new calling.", next = "BACK", reply = "One kindness is all a calling needs. The rest is only doing it again." },
      },
    },
    w_why2 = {
      lines = {
        { id = "w_why2_default", text = "He went back to his ship the next day and I never saw him again. But he sent a letter, years later, from a harbour called Menethil, to say that the elf who said good morning was the thing he remembered most about Kalimdor. I have the letter still." },
        { id = "w_why2_w1", when = { race = "Human" }, text = "You are one of his people. If you ever meet an old sailor in Menethil who talks about a tree, tell him Orenthil still says good morning." },
      },
      choices = {
        { text = "A small welcome can mean much.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let me ask you about something else, Orenthil.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_background", text = "I welcome newcomers to Shadowglen. Nobody asked me to, and nobody has asked me to stop." } },
    tyrande = { { id = "tp_tyrande", text = "I share the High Priestess's name and nothing else that I can prove. I have bowed to her once, at a distance." } },
    teldrassil = { { id = "tp_teldrassil", text = "I saw this tree when it was a seedling at my knee. I try to remember that when people speak ill of it." } },
    advice = { { id = "tp_advice", text = "Learn where the bread is and where the grells are. Everything else about Shadowglen can wait until tomorrow." } },
    _none = { { id = "tp_none", text = "I am afraid I do not know. Tenaron Stormgrip will, if you do not mind the climb." } },
  },
}

---------------------------------------------------------------------------
-- Forest Wisp: a wisp near the road to Darnassus who carries word of Eranikus's fall to Tyrande and Remulos.
---------------------------------------------------------------------------
P:NPC {
  key = "tel_forest_wisp", id = 15624, name = "Forest Wisp", gender = "neutral",
  role = "questgiver", tier = "quest",
  temper = { "gentle" }, values = { "nature" },
  notices = { "race", "class" },
  impression = {
    first = "A small wisp drifts among the roots near the road to Darnassus, pulsing with a soft green light. When you come near, its glow brightens, and a voice like rustling leaves speaks inside your mind.",
    third = "{name} met a Forest Wisp near the gates of Darnassus.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Your light has returned to these roots. I am glad, walking one; the forest feels less lonely when you are near." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You have returned. Your light is unsettled today, walking one, and I would rather drift away than share it." },
    { id = "g_default", text = "You hear me, then. Few walking ones do, and fewer stop to listen." },
    { id = "yg_0", when = { race = "NightElf" }, text = "A kaldorei. Your light is familiar. Perhaps we walked these woods together, before I was what I am now." },
    { id = "yg_1", when = { class = "DRUID" }, text = "Little druid. The trees told me you would come. They are glad of it." },
  },
  start = "hello",
  nodes = {
    y_before = {
      lines = {
        { id = "y_y_before", text = "I do not know who I was. A fragment of memory comes sometimes: a bow, a blue river, someone laughing. Then it fades, and I am only light again. I think I was happy, once. I think that is why I stayed." },
      },
      choices = {
        { text = "Do you wish you remembered?", next = "y_wish" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_wish = {
      lines = {
        { id = "y_y_wish", text = "Sometimes. But remembering would mean grieving, and the forest does not need my grief. It needs my light. So I let the memories go, and I keep the light, and that is enough." },
        { id = "y_y_wish_v0", when = { race = "NightElf" }, text = "Sometimes. You will become light too, one day, kaldorei. When you do, you will understand. The forest needs the light, not the grief." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_kin = {
      lines = {
        { id = "y_y_kin", text = "There are many of us in Teldrassil, more than the walking ones know. We gather at the moonwells at night and share what the trees have told us. Lately, the trees speak of fear. Something in the roots does not sleep well." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_stance = {
      lines = {
        { id = "y_y_stance", text = "Some of the wisps want to show themselves to the walking ones, to warn them of what stirs in the roots. Others say we should stay hidden and tend the forest quietly. Which is right?" },
      },
      choices = {
        { text = "Show yourselves. Warn them.", next = "BACK", reply = "Then we will try. The walking ones may not listen, but we will try.", fx = { align = { order = 1 } } },
        { text = "Stay hidden. Tend the forest quietly.", next = "BACK", reply = "Yes. That is the old way. It has kept us safe.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am a spirit of this forest, as my kin are spirits of every forest the kaldorei have tended. I listen to the trees and carry what they say to those who need to hear it." },
        { id = "h_q", when = { questActive = TODO_QUEST("Eranikus, Tyrant of the Dream") }, text = "You carry news of the Tyrant of the Dream, I can feel it on you like frost. Tell me, and I will see that it reaches those who must know." },
        { id = "h_druid", when = { class = "DRUID" }, text = "A walker of the Dream comes to me. The trees speak of you, little druid, and they speak kindly." },
      },
      again = {
        { id = "h_again", text = "The trees are listening. What else?" },
        { id = "h_again2", text = "If the forest knows, I will answer." },
      },
      choices = {
        { text = "What is it like, to be a wisp?", next = "wi_like" },
        { text = "What are you, exactly?", next = "what" },
        { text = "What do the trees tell you?", next = "trees" },
        { text = "Who is the Tyrant of the Dream?", next = "eranikus" },
        { text = "Do the wisps remember the Battle of Mount Hyjal?", next = "hyjal", when = { race = "NightElf" } },
        { text = "Who were you, before?", next = "y_before" },
        { text = "Are there many wisps?", next = "y_kin" },
        { text = "Should the wisps warn us?", next = "y_stance" },
        { text = "What do the wisps do when a kaldorei dies?", next = "w_death" },
        { text = "Farewell, little spirit.", next = "END" },
      },
    },
    wi_like = {
      lines = {
        { id = "wil_default", narr = "The little light drifts closer and pulses softly, like a slow heartbeat.", text = "Quiet, walking one. No hunger, no cold, no hurry. I feel the roots drinking and the leaves turning toward the moon. I am a small thing now, but I am part of every tree in this glade. That is not a bad way to be." },
      },
      choices = {
        { text = "Do you ever wish to rest completely?", next = "wi_li_rest" },
        { text = "Are there many wisps here?", next = "wi_li_many" },
        { text = "Stay and guard the forest. It needs you.", next = "wi_li_stay", fx = { align = { light = -1 } } },
        { text = "When you're ready, let yourself rest. You've earned it.", next = "wi_li_go", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    wi_li_rest = {
      lines = {
        { id = "wilr_default", text = "Some days. When the wind is warm and the moon is full, I think I could let go, and the light would spread into the roots and be still. But then a walking one like you comes along and asks me questions, and I want to answer." },
      },
      choices = {
        { text = "Then I'm glad I asked.", next = "BACK", reply = "So am I. Ask me another, before the moon moves.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    wi_li_many = {
      lines = {
        { id = "wilm_default", text = "Many more than you see. Most of us drift low, near the roots, where the living rarely look. We tend the saplings and sing to the seedlings at night. The druids say the forest grows faster where we gather. I like to think that is true." },
      },
      choices = {
        { text = "That's a lovely thought.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    wi_li_stay = {
      lines = {
        { id = "wils_default", narr = "The light flickers, brighter for a moment.", text = "Yes. The forest is young, and Teldrassil is not yet strong. While it needs us, we will stay. A wisp's work is never finished, only passed to the next light." },
      },
      choices = {
        { text = "Thank you for staying.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    wi_li_go = {
      lines = {
        { id = "wilg_default", text = "You are kind, walking one. Not yet. But when I go, I will go into the oldest tree in this glade, so that something of me remains. Come and lean against it, someday, and listen." },
      },
      choices = {
        { text = "I will.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    what = {
      lines = { { id = "w_default", text = "When a kaldorei passes, sometimes a part of them lingers in the forest as a light. I do not remember who I was, but I remember that I loved these woods." } },
      choices = {
        { text = "That's a sad thing to forget.", next = "BACK" },
        { text = "That sounds like a peaceful end.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    trees = {
      lines = { { id = "t_default", text = "They tell me Teldrassil is young and uneasy, and that something in its roots does not sleep well. The Gnarlpine furbolgs were the first to feel it, and they went mad before anyone else noticed." } },
      choices = {
        { text = "Should we be worried?", next = "worried" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    worried = {
      lines = { { id = "wr_default", text = "Worry does not heal a tree, but care does. Tend the forest, kill what is corrupted, and leave the rest to grow, and Teldrassil may yet become what Nordrassil was." } },
      choices = {
        { text = "The kaldorei should never have planted it.", next = "BACK", fx = { align = { order = -1 } } },
        { text = "Fandral knows what he is doing.", next = "BACK", fx = { align = { order = 1 } } },
      },
    },
    eranikus = {
      lines = { { id = "e_default", text = "A green dragon, once a consort of Ysera, who fell to the nightmare beneath the Sunken Temple. If he is ever cleansed, Tyrande and Remulos must be told at once.", fx = { learn = { "eranikus" } } } },
      choices = {
        { text = "Tyrande and Remulos both?", next = "why" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "wy_default", text = "Tyrande speaks for Elune and Remulos speaks for the Dream, and both have grieved for Eranikus's fall. Carry the word to them, and the forest will be grateful." } },
      choices = { { text = "I will, if I can.", next = "BACK" } },
    },
    hyjal = {
      lines = { { id = "h2_default", text = "My kin flew in their thousands against Archimonde at the World Tree, and their light undid him. I was not among them, or if I was, I do not remember it, but the forest does." } },
      choices = { { text = "Thank you, spirit.", next = "BACK" } },
    },
    w_death = {
      lines = {
        { id = "w_death_default", text = "We gather, softly, at the place where they fell, and we listen for whatever part of them wishes to stay. Most of them go on to Elune. Some linger a while, and we keep them company until they are ready, as someone once kept me." },
      },
      choices = {
        { text = "Who kept you company?", next = "w_death2" },
        { text = "That's a gentle duty.", next = "BACK", reply = "Gentle, and never finished. There is always another wisp waking somewhere." },
      },
    },
    w_death2 = {
      lines = {
        { id = "w_death2_default", text = "I do not remember, only that there was a light beside me that did not leave. When a new wisp wakes now, frightened and without a name, I try to be that light for them. It is the only thing I am certain I was taught." },
        { id = "w_death2_w1", when = { race = "NightElf" }, text = "You are of the kaldorei. One day, long from now, you may see us gathering. Do not be afraid of it; it is only the forest saying goodbye." },
      },
      choices = {
        { text = "Thank you for keeping them.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Farewell for now, little spirit.", next = "BACK" },
      },
    },
  },
  topics = {
    teldrassil = { { id = "tp_yteldrassil", text = "Teldrassil is young, and uneasy. Its roots do not sleep well." } },
    moonwells = { { id = "tp_ymoonwells", text = "The wisps gather at the moonwells at night, to share what the trees have said." } },
    _none = { { id = "tp_none", text = "The trees do not know that. Ask the Sentinels, walking one." } },
  },
}
