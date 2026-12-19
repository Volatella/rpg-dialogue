-- Felwood folk missed in earlier passes: Ivy and Tenell Leafrunner of the Emerald Circle (Emerald Sanctuary) and
-- Nalesette Wildbringer, pet trainer at Talonbranch Glade. Voice: bibles/missed_folk.md
local P = RPGDialogueAPI:Pack("rpgd.felwood")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Ivy Leafrunner (Emerald Sanctuary: To Winterspring!)
---------------------------------------------------------------------------
P:NPC {
  key = "ivy", id = TODO_NPC("Ivy Leafrunner"), name = "Ivy Leafrunner", title = "Emerald Circle",
  bible = "bibles/missed_folk.md", role = "questgiver", tier = "quest",
  communities = { "emerald_sanctuary" }, temper = { "earnest", "bright" }, values = { "nature", "hope" },
  notices = { "craft", "class" },
  impression = {
    first = "Ivy Leafrunner works with the Emerald Circle at the southern edge of Felwood and keeps her hope carefully, as one keeps a seedling in bad soil. She would rather show a visitor one clean leaf than describe a thousand tainted ones.",
    third = "{name} met Ivy Leafrunner of the Emerald Circle at the Emerald Sanctuary in Felwood.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You've come back out of the wood, and safely, too. Good; I worry less with you walking north, and I'm glad to see you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've come back. Breathe while you can, but I'd ask you to keep your business short; I've seedlings to tend." },
    { id = "g_default", text = "Welcome to the Sanctuary. Breathe while you can, for the air is cleaner here than anywhere north of us." },
    { id = "g_2", when = { metBefore = true }, text = "Out of the wood again, and whole. Good, for I worry over everyone who walks north from here." },
    { id = "g_3", when = { questActive = TODO_QUEST("To Winterspring!") }, text = "The road to Winterspring runs through Timbermaw Hold. Go carefully, and give Wynd Nightchaser my greeting when you reach Starfall." },
    { id = "g_4", when = { questDone = TODO_QUEST("To Winterspring!") }, text = "So you reached Starfall, and came back to tell me. Was the snow as clean as they say?" },
  },
  notice = {
    { id = "n_1", cat = "craft", when = { profession = "Herbalism" },
      text = "You gather, and you have been gathering here, for I can smell the taint on your hands. Wash them in the moonwell before you eat anything." },
    { id = "n_2", cat = "class", when = { class = "DRUID" },
      text = "You are one of the Circle, so you feel it as we do, how the trees are still alive under the sickness, and still asking for help." },
  },
  start = "hello",
  nodes = {
    x8_flow = {
      lines = {
        { id = "x8_flow_1", text = "Most of them sicken and spread the sickness, and a few do something stranger: they keep blooming, but the bloom turns green and bitter and seems to draw the fel into itself. The druids have learned to cleanse some of those with salve and patience, and a cleansed bloom is the loveliest thing in this wood." },
        { id = "x8_flow_2", when = { profession = "Herbalism" }, text = "Most of them sicken, and you'll have seen the green bitterness in the petals if you've tried to gather here. A few keep blooming and seem to draw the fel into themselves, and the druids can cleanse those with salve and patience until they bloom clean again." },
      },
      choices = {
        { text = "Lovelier than a healthy flower elsewhere?", next = "x8_flow2" },
        { text = "So the sickness can be drawn out. That gives me hope.", next = "BACK", reply = "It should. A flower that comes back is a small thing, but small things are how a forest starts again." },
        { text = "I'll look closer at the flowers later. Something else.", next = "BACK" },
      },
    },
    x8_flow2 = {
      lines = {
        { id = "x8_flow2_1", text = "Lovelier because it was lost and came back, I think, which is the same reason a recovered friend looks dearer than a stranger. If the druids can draw the poison from a flower, then one day, with enough of us, they may draw it from a tree." },
      },
      choices = {
        { text = "I hope you live to see that tree.", next = "BACK", reply = "So do I, friend. I would plant the seed from it myself." },
      },
    },
    x8_ten = {
      lines = {
        { id = "x8_ten_1", text = "Every one, and he writes the numbers on a strip of bark he keeps in his belt, and he will not tell me how many have gone north and not returned. I know why he keeps them, but I wish he would let himself count the seedlings once in a while instead." },
      },
      choices = {
        { text = "Someone must keep the hard count.", next = "x8_ten2" },
        { text = "You two balance each other, I think.", next = "x8_ten2" },
      },
    },
    x8_ten2 = {
      lines = {
        { id = "x8_ten2_1", text = "That is what our mother used to say: one of us to plant and one of us to watch the fence. She would be glad, I think, that we came to Felwood together, though she would scold us both for coming at all." },
      },
      choices = {
        { text = "She raised you well, both of you.", next = "BACK", reply = "She did, didn't she? I will tell Tenell you said so, and he will pretend not to be pleased.", fx = { affinity = 1 } },
      },
    },

    hello = {
      lines = {
        { id = "hello_default", key = true, text = "I am Ivy Leafrunner, of the Emerald Circle. We came here to cleanse what the Legion fouled, a leaf and a root at a time, and to learn whether a whole forest can be brought back from this." },
        { id = "hello_2", when = { questBefore = TODO_QUEST("To Winterspring!") }, text = "There are friends of the Circle beyond the mountains, at Starfall Village in Winterspring. If your road takes you north, seek out Wynd Nightchaser there, for he knows that land and would welcome a capable hand." },
        { id = "hello_3", when = { questActive = TODO_QUEST("To Winterspring!") }, text = "Follow the road north to its end, and pass through the Timbermaw tunnels if the furbolgs will allow it. Starfall stands on a hill east of the frozen lake." },
      },
      again = {
        { id = "hello_again1", text = "I can spare the time." },
        { id = "hello_again2", text = "Hope grows better when it is talked about, friend." },
        { id = "hello_again3", text = "Seedlings can wait a little." },
      },
      choices = {
        { text = "What does the Emerald Circle do here?", next = "circle" },
        { text = "These trees look past saving.", next = "saving" },
        { text = "What lies north of the Sanctuary?", next = "north" },
        { text = "Can the land itself be heard, under the taint?", next = "heard", when = { class = { "DRUID", "SHAMAN" } } },
        { text = "Is anything that grows here still safe to use?", next = "safe", when = { profession = { "Herbalism", "Alchemy" } } },
        { text = "Is there work for me?", next = "BUSINESS" },
        { text = "What's the first plant you ever saved here?", next = "w_first" },
        { text = "What becomes of the tainted flowers in Felwood?", next = "x8_flow" },
        { text = "Your brother Tenell counts every traveller who passes.", next = "x8_ten" },
        { text = "May your seedlings thrive, Ivy.", next = "END" },
      },
    },
    circle = {
      lines = {
        { id = "circle_default", text = "We tend the tainted plants and coax them back to health, and we send out those who can fight to thin the things that keep the wood sick. Greta Mosshoof leads us on the tauren side, and Jessir Moonbow among the kaldorei." },
      },
      choices = {
        { text = "Tauren and night elves, working together?", next = "circle_together" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    circle_together = {
      lines = {
        { id = "circle_together_default", text = "Side by side, and we quarrel less than you would think. The corruption does not ask which banner a druid follows, and so we have stopped asking as well." },
      },
      choices = {
        { text = "That's rarer than it ought to be.", next = "circle_rare" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    circle_rare = {
      lines = {
        { id = "circle_rare_default", text = "It is. Taronn Redfeather says that the forest is teaching us manners, and that it is a harsh teacher. I think that he is right on both counts." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    saving = {
      big = true,
      lines = {
        { id = "saving_default", text = "Many say so. They see the green slime and the withered boughs, and they say that it would be kinder to burn it all and to plant anew." },
      },
      choices = {
        { text = "Don't burn it. What lives can still be healed.", next = "BACK", reply = "We are here to prove exactly that. Thank you, for I needed to hear someone else say it today.", fx = { align = { light = 1 } } },
        { text = "Burn it. Some rot is too deep to cure.", next = "BACK", reply = "I have thought so myself, on the bad days. But I have seen one cleansed sapling put out a true leaf, and I cannot unsee it.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    north = {
      lines = {
        { id = "north_default", text = "The Deadwood furbolgs, who were gentle once and are now mad with the taint. Beyond them lie the ruins where the Jadefire satyrs keep their fouled moonwells, and Jaedenar, where the Shadow Council has dug itself in." },
      },
      choices = {
        { text = "And beyond all of that?", next = "north_beyond" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    north_beyond = {
      lines = {
        { id = "north_beyond_default", text = "There is Talonbranch Glade, where the Alliance keeps a post, and Bloodvenom Post for the Horde. At the very end of the road is Timbermaw Hold, the last of the furbolgs who kept their minds, and I honour them for it." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    heard = {
      lines = {
        { id = "heard_default", text = "Faintly. It is like a voice heard through a wall, and it is weary, but it has not given up. On the days when I doubt, I go and sit by the moonwell and listen until I hear it again." },
      },
      choices = {
        { text = "Then it's worth fighting for.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    safe = {
      lines = {
        { id = "safe_default", text = "Very little, and nothing that has not first been cleansed. Bring what you gather to the Circle, and we shall tell you what may be used and what must be buried deep." },
      },
      choices = {
        { text = "I'll bring it to you first.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w_first = {
      lines = {
        { id = "w_first_default", text = "A single silverleaf, by the moonwell, that came up grey the first spring we were here. I watered it by hand with moonwell water for a whole season, and it turned green in the autumn, all at once, overnight. I sat beside it and wept." },
      },
      choices = {
        { text = "Is it still growing?", next = "w_first2" },
        { text = "One plant, after a season.", next = "w_first2" },
      },
    },
    w_first2 = {
      lines = {
        { id = "w_first2_default", text = "It seeded, and there are eleven now in a little ring around the well. Tenell counts them, of course, because he counts everything. I tell him that eleven is more than one, and that is all the proof of hope anyone should need." },
        { id = "w_first2_w1", when = { profession = "Herbalism" }, text = "You gather, so you will see it at once. Look at the ring by the well before you go. Those are the cleanest herbs in Felwood." },
      },
      choices = {
        { text = "Eleven is more than one.", next = "BACK", fx = { align = { order = -1 } }, reply = "Tenell will agree, after he counts them again." },
        { text = "Eleven plants won't save a forest.", next = "BACK", fx = { align = { order = 1 } }, reply = "Not yet. But nothing that saves a forest ever starts larger." },
        { text = "I'd like to talk about something else, Ivy.", next = "BACK" },
      },
    },
  },
  topics = {
    knows = { { id = "tp_knows", text = "This wood is my study: what ails it, and the little that we have learned of mending it. Ask, and I shall share whatever may help." } },
    background = { { id = "tp_background", text = "I gather for the Emerald Circle. My brother Tenell and I came here together, and neither of us will leave before the other." } },
    cenarion_circle = { { id = "tp_cenarion_circle", text = "We are their hands in Felwood. They send us seeds and counsel, and we send them back what we have learned." } },
    timbermaw = { { id = "tp_timbermaw", text = "They are the last furbolgs here who are still themselves. Earn their trust if you can, for the road north runs through their halls." } },
    satyrs = { { id = "tp_satyrs", text = "They were kaldorei once, and they chose this. I have less pity for them than I have for the trees." } },
    _none = { { id = "tp_none", text = "I do not know, friend. My learning stops at the edge of this wood." } },
  },
}

---------------------------------------------------------------------------
-- Tenell Leafrunner (Emerald Sanctuary, Emerald Circle)
---------------------------------------------------------------------------
P:NPC {
  key = "tenell", id = TODO_NPC("Tenell Leafrunner"), name = "Tenell Leafrunner", title = "Emerald Circle",
  bible = "bibles/missed_folk.md", role = "citizen", tier = "service",
  communities = { "emerald_sanctuary" }, temper = { "dry", "watchful" }, values = { "nature", "protective" },
  notices = { "class", "weary" },
  impression = {
    first = "Tenell Leafrunner keeps watch at the Emerald Sanctuary while the rest of the Emerald Circle tends its plants. He counts everyone who goes north into Felwood and notices who fails to return.",
    third = "{name} met Tenell Leafrunner of the Emerald Circle, who keeps watch at the Emerald Sanctuary.",
  },
  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Ah, it's you. Your eyes are clear, as always. Come, the road has been quiet, and I'd welcome the company." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Stop there. I'll look you over twice, and then you may pass, and then you may keep walking." },
    { id = "g_default", text = "Hold there a moment. Good, your eyes are clear. One must look, in this wood." },
    { id = "g_2", when = { metBefore = true }, text = "Still yourself, I see. I marked you down as likely to return, and I am glad to be right." },
  },
  notice = {
    { id = "n_1", cat = "weary", when = { durability = { max = 0.35 } },
      text = "You have been in the deep wood, and it has left its mark on your gear. Clean all of it before the slime dries, for it eats leather." },
    { id = "n_2", cat = "class", when = { class = { "HUNTER", "ROGUE" } },
      text = "You move quietly. That will serve you well among the Deadwood, who strike at whatever they hear." },
  },
  start = "hello",
  nodes = {
    x8_dead = {
      lines = {
        { id = "x8_dead_1", text = "Close enough that I hear their drums at night, south and west of here, in the village they have held since before the corruption. They were our neighbours once, and good ones, and now they foam at the mouth and kill anything that wanders into their trees." },
        { id = "x8_dead_2", when = { race = "NightElf" }, text = "Close enough that I hear their drums at night, and you will know what that sound once meant to our people: a friendly village keeping the old rites. They were good neighbours to us once, and now they kill anything that wanders into their trees." },
      },
      choices = {
        { text = "Can any of them be saved?", next = "x8_dead2" },
        { text = "The corruption took them whole, then.", next = "BACK", reply = "Whole, or near enough. I have not seen a Deadwood come back from it, and I have watched for years." },
        { text = "I'll steer clear of the drums. Something else.", next = "BACK" },
      },
    },
    x8_dead2 = {
      lines = {
        { id = "x8_dead2_1", text = "The Timbermaw think not, and they know their own kin better than I do. They ask travellers to thin the Deadwood out, and I hate that it has come to that, but I have seen what the madness does, and I cannot call it cruel to end it." },
      },
      choices = {
        { text = "Then I'll answer the Timbermaw if they ask.", next = "BACK" },
      },
    },
    x8_count = {
      lines = {
        { id = "x8_count_1", text = "I count everyone, so yes, and I will count you when you come back, which is the number I care about. Before you go, tell me plainly: are you the kind who knows when to turn around?" },
        { id = "x8_count_2", when = { class = { "HUNTER", "ROGUE" } }, text = "I count everyone, and the quiet ones like you are the hardest to count, because you slip past without a word. Before you go, tell me plainly: are you the kind who knows when to turn around?" },
      },
      choices = {
        { text = "I'll come back. I always know when to retreat.", next = "BACK", reply = "Good. That is the only answer that keeps my count honest.", fx = { trait = { cautious = 1 } } },
        { text = "I don't turn around. Whatever's out there, I'll face it.", next = "BACK", reply = "For you, I'll watch the road a little longer than for most.", fx = { trait = { brave = 1 } } },
        { text = "What happens to the ones who don't come back?", next = "x8_count2" },
      },
    },
    x8_count2 = {
      lines = {
        { id = "x8_count2_1", text = "Some I find, when I have the time to look, and I carry what is left of them to the edge of the clearing and bury them under clean soil. The rest I mark on the bark with a little notch, and I do not take the notches off." },
      },
      choices = {
        { text = "I'd rather not be a notch, then.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "hello_default", key = true, text = "I am Tenell Leafrunner. My sister Ivy tends the seedlings, and I watch the road, because someone must, and because I am better with a bow than with a trowel." },
        { id = "hello_2", when = { faction = "Horde" }, text = "The Sanctuary stands open to the Horde as it does to the Alliance, by the Circle's word. Keep the peace here, and you will find that I am no enemy of yours." },
      },
      again = {
        { id = "hello_again1", text = "What more? I can talk and watch at once." },
        { id = "hello_again2", text = "The road through Felwood is empty for the moment, and I would rather talk than listen to it." },
        { id = "hello_again3", text = "Even here among the dead trees, the Circle's ear is open." },
      },
      choices = {
        { text = "The road must be watched, whatever it costs.", next = "BACK", reply = "It must. I stood on worse roads in the war, and I'll stand on this one while the rest of the world forgets.", fx = { align = { order = 1 } } },
        { text = "Watching the road is pointless. Clear out the corruption at its root.", next = "BACK", reply = "Bold words from someone who will be gone tomorrow. I will still be here.", fx = { align = { order = -1 } } },
        { text = "What do you watch for?", next = "watch" },
        { text = "What were you looking for in my eyes?", next = "eyes" },
        { text = "Your sister seems more hopeful than you are.", next = "ivy" },
        { text = "Guarding a garden is a waste of a good bow.", next = "waste" },
        { text = "What should I fear most on the road north?", next = "fear", when = { class = { "HUNTER", "ROGUE", "WARRIOR" } } },
        { text = "Does Darnassus send you any aid?", next = "aid", when = { race = "NightElf" } },
        { text = "Who taught you the bow?", next = "w_bow" },
        { text = "The Deadwood furbolgs are close to the Sanctuary.", next = "x8_dead" },
        { text = "Will you count me when I go north?", next = "x8_count" },
        { text = "Keep a good watch, Tenell.", next = "END" },
      },
    },
    watch = {
      lines = {
        { id = "watch_default", text = "Deadwood furbolgs, who wander south when the madness drives them, and now and then something worse from the ruins. And travellers, who are the greater number, and whom I count." },
      },
      choices = {
        { text = "You count the travellers?", next = "watch_count" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    watch_count = {
      lines = {
        { id = "watch_count_default", text = "So that someone knows when one fails to come back. I keep a tally on that post, with a notch for each who goes north and a second cut for each who returns. There are more single notches on it than I would like." },
      },
      choices = {
        { text = "Has anyone ever gone looking for them?", next = "watch_looking" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    watch_looking = {
      lines = {
        { id = "watch_looking_default", text = "I go, when the count has stood a week. Twice I have found them alive. The other times I have brought back what there was, so that the Circle might say the words over it." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    eyes = {
      lines = {
        { id = "eyes_default", text = "The taint shows there first, as a green cast at the edge of the white. The Deadwood all have it, and the beasts as well. I have never yet seen it in a traveller, and I do not mean to be surprised by the first." },
      },
      choices = {
        { text = "What would you do if you saw it?", next = "eyes_seen" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    eyes_seen = {
      lines = {
        { id = "eyes_seen_default", text = "I would take them to Greta Mosshoof and the moonwell, and I would hope. And I would keep an arrow on the string while I hoped, because I have a sister inside that wall." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ivy = {
      lines = {
        { id = "ivy_default", text = "I thank Elune for it, since one of us ought to be. Ivy sees the one leaf that has healed, and I see the thousand that have not. Between the two of us, we see the wood as it is." },
      },
      choices = {
        { text = "It takes both kinds.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    waste = {
      big = true,
      lines = {
        { id = "waste_default", text = "I have heard that from Sentinels who were passing through. They say that the fight is in the north, at Jaedenar, and that a bow which guards seedlings is a bow thrown away." },
      },
      choices = {
        { text = "They're wrong. Without the garden there's nothing to fight for.", next = "BACK", reply = "So I tell myself at each change of the watch. It is good to hear it in another's voice.", fx = { align = { order = 1 } } },
        { text = "They're right. Take the fight to the source.", next = "BACK", reply = "Perhaps I shall, one day. But on that day I shall first need to know who is standing at this gate.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    fear = {
      lines = {
        { id = "fear_default", text = "The oozes. A furbolg you will hear, and a satyr you will smell, but the slimes lie still in the pools and look like water. Test the ground with a stick before you cross anything green." },
      },
      choices = {
        { text = "A stick. I'll cut one before I go.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    aid = {
      lines = {
        { id = "aid_default", text = "A little, and late. The Archdruid has his mind on Teldrassil, and Felwood is a long way from his new tree. Most of what we have comes from Moonglade, and from travellers like you." },
      },
      choices = {
        { text = "Then travellers will have to do.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w_bow = {
      lines = {
        { id = "w_bow_default", text = "A Sentinel at Astranaar, long ago, who said I held the bow like a man holding a spade. She was right; I had been a gardener before. She made me shoot a thousand arrows into a hay bale before I could touch a living target." },
      },
      choices = {
        { text = "Did it work?", next = "w_bow2" },
        { text = "A gardener with a bow.", next = "BACK", reply = "A gardener with a bow, yes, and Ivy says I still hold it like a spade when I am tired." },
      },
    },
    w_bow2 = {
      lines = {
        { id = "w_bow2_default", text = "Well enough that I am still alive in Felwood, which is a kind of proof. Ivy kept the gardening and I kept the bow, and between us we make one useful druid. I think the Sentinel would laugh to see me now, guarding a garden with what she taught me." },
        { id = "w_bow2_w1", when = { class = "HUNTER" }, text = "You shoot; I can tell by your shoulders. If you go north, aim for the Deadwood's knees. They were people once, and they do not need to die to be stopped." },
      },
      choices = {
        { text = "Every garden needs a guard.", next = "BACK", fx = { trait = { practical = 1 } } },
        { text = "Let me take this another way, Tenell.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_background", text = "Before the Circle called for hands, I hunted in Ashenvale. I came because Ivy came, and I have stayed because the work is worth doing." } },
    advice = { { id = "tp_advice", text = "Do not drink from anything here that you did not carry in with you." } },
    furbolgs = { { id = "tp_furbolgs", text = "The Deadwood were our neighbours once. I take no joy in shooting them, and I shoot them all the same." } },
    burning_legion = { { id = "tp_burning_legion", text = "They did this, and they are doing it still at Jaedenar. Whatever we heal, they would foul again if they could reach it." } },
    _none = { { id = "tp_none", text = "I cannot say. I watch one road, and I know that road well." } },
  },
}

---------------------------------------------------------------------------
-- Nalesette Wildbringer (Talonbranch Glade, pet trainer)
---------------------------------------------------------------------------
P:NPC {
  key = "nalesette", id = TODO_NPC("Nalesette Wildbringer"), name = "Nalesette Wildbringer", title = "Stable Master",
  bible = "bibles/missed_folk.md", role = "trainer", tier = "service",
  communities = { "talonbranch" }, temper = { "gentle", "firm" }, values = { "nature", "patient" },
  notices = { "pet", "class" },
  impression = {
    first = "Nalesette Wildbringer keeps the stables at Talonbranch Glade and frets over each one that has walked through Felwood's poison. She trusts an animal's judgment of a person well before her own.",
    third = "{name} met Nalesette Wildbringer, who tends hunters' beasts at Talonbranch Glade.",
  },
  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Ishnu-alah, old friend. Bring your companion close; I will look at it first, and then we may talk as long as you like." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "If you have a beast to stable, I will see to it. I will see to it for the beast's sake, not yours." },
    { id = "g_default", text = "Ishnu-alah. If you have a beast with you, let me see its eyes and its paws before anything else." },
    { id = "g_2", when = { metBefore = true }, text = "Back from the road, I see. And how is your companion's appetite? That is the first thing to go, in this wood." },
  },
  notice = {
    { id = "n_1", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Your {pet} has walked through the slime, I see. Hold it still, and I shall wash those paws before it licks them." },
    { id = "n_2", cat = "class", when = { class = "DRUID" },
      text = "The beasts here calmed when you came near. They know one who has worn a wild shape, and they are glad of you." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "hello_default", key = true, text = "I am Nalesette Wildbringer. I keep the stables here and look after the hunters' companions, and I mend what Felwood does to them, which is the larger part of my work in these days." },
        { id = "hello_2", when = { class = "HUNTER", faction = "Alliance" }, text = "Your companion's paws are muddy, hunter, so your beast comes first and you second, as is proper. Bring it here, and let us see what it has learned and what it has suffered." },
      },
      again = {
        { id = "hello_again1", text = "My owl is settled, so I may listen." },
        { id = "hello_again2", text = "Softly, if you would, and I will answer what I can." },
        { id = "hello_again3", text = "Beasts do not mind your voice." },
      },
      choices = {
        { text = "A companion is owed the same care as a friend.", next = "BACK", reply = "It is. Most hunters know it, but few say it so plainly.", fx = { align = { light = 1 } } },
        { text = "A beast is a beast. If it's sick, get another.", next = "BACK", reply = "You should not keep one. I will look after it, and you may wait outside.", fx = { align = { light = -1 } } },
        { text = "My companion needs training.", next = "BUSINESS", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "What does Felwood do to a beast?", next = "felwood" },
        { text = "Who else keeps the Glade running?", next = "glade" },
        { text = "A sick beast should be put down. It's kinder.", next = "kinder" },
        { text = "Is there any beast here worth taming?", next = "taming", when = { class = "HUNTER" } },
        { text = "Do the wild ones here still know themselves?", next = "wild", when = { class = "DRUID" } },
        { text = "My companion drank from a stream here. Will it sicken?", next = "hnt_water", when = { class = "HUNTER", pet = { type = "Beast" } } },
        { text = "The furbolgs here were never meant to be enemies.", next = "kal_furb", when = { race = "NightElf" } },
        { text = "Which companion was hardest to save?", next = "w_hard" },
        { text = "Elune watch your charges, Nalesette.", next = "END" },
      },
    },
    felwood = {
      lines = {
        { id = "felwood_default", text = "It gets into them through the water and the grass. First they refuse their food, and then the eyes turn, and at the last they do not know the hand that raised them." },
      },
      choices = {
        { text = "Can you stop it?", next = "felwood_stop" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    felwood_stop = {
      lines = {
        { id = "felwood_stop_default", text = "If I catch it early. I wash them in moonwell water, I feed them only what was carried in from Ashenvale, and I keep them close to me. I have brought back eleven, and lost four." },
      },
      choices = {
        { text = "Do you remember the four?", next = "felwood_four" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    felwood_four = {
      lines = {
        { id = "felwood_four_default", text = "By name, each of them. A hunter's bear was the last, and he sat with her until the end and would not let me do it for him. I have thought better of hunters ever since." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    glade = {
      lines = {
        { id = "glade_default", text = "Mishellena keeps the hippogryphs, and she and I share our remedies. Kaerbrus teaches the hunters themselves, and Malygen sells what little the caravans bring this far." },
      },
      choices = {
        { text = "It's a small post for such a dangerous wood.", next = "glade_small" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    glade_small = {
      lines = {
        { id = "glade_small_default", text = "Small, and it was never meant to be more than that. We are here so that those who fight in Felwood have somewhere to mend, and their beasts as well." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    kinder = {
      big = true,
      lines = {
        { id = "kinder_default", text = "Sometimes it is, and I have done it with my own hands. But too many reach for the knife at the first dull eye, when a week of clean water would have brought the creature back." },
      },
      choices = {
        { text = "Try to heal first. Every life deserves the chance.", next = "BACK", reply = "My own rule. It costs me my sleep, and I would not change it.", fx = { align = { light = 1 } } },
        { text = "A quick end spares it suffering. Don't prolong it.", next = "BACK", reply = "I understand why you say so. I shall still give each of them the week.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    taming = {
      lines = {
        { id = "taming_default", text = "Not from this wood. Whatever you tame here carries the taint in its blood, and one day it will turn. Go north to Winterspring for a frostsaber or an owl, where the snow is clean." },
      },
      choices = {
        { text = "Winterspring, then.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    wild = {
      lines = {
        { id = "wild_default", text = "Fewer each season. The bears go first, and the wolves hold out longer. I leave clean water at the edge of the Glade for those that still know to seek it, and each morning it is gone." },
      },
      choices = {
        { text = "Then some of them still remember.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hnt_water = {
      lines = { { id = "hwa_d", text = "Bring it here and let me see its eyes. Clear, good, and its nose is cold, so it likely drank from the clean runoff above the glade and not from a fel pool. Next time, carry water for it, and let it see you drink first, because it trusts what you trust." } },
      choices = { { text = "I'll carry water for us both. Something else.", next = "BACK", fx = { trait = { kind = 1 } } } },
    },
    kal_furb = {
      lines = { { id = "kfu_d", text = "No, they were not, and the Deadwood still wear charms our grandmothers gave theirs. The Timbermaw to the north kept themselves clean, and they will trade with any who prove a friend, so not every furbolg is lost, only the ones who drank too long from Felwood's cup." } },
      choices = {
        { text = "Then we should earn the Timbermaw's friendship.", next = "BACK", reply = "Earn it slowly, because they have little reason to trust anyone now. Their gate is north of the Glade.", fx = { align = { honor = 1 } } },
        { text = "The Deadwood chose their cup. I'll not mourn them.", next = "BACK", reply = "They did not choose it, they were poisoned, but I see you have made up your mind. Be quick about it, then, and clean.", fx = { align = { honor = -1 } } },
      },
    },
    w_hard = {
      lines = {
        { id = "w_hard_default", text = "A wolf, belonging to a dwarf hunter from Ironforge, who had drunk from the Bloodvenom and started snapping at his own master. I washed him in moonwell water every hour for three nights. The dwarf never left his side, and he never stopped talking to him." },
      },
      choices = {
        { text = "Did the wolf recover?", next = "w_hard2" },
        { text = "The dwarf sounds devoted.", next = "BACK", reply = "Devoted to the bone, and the wolf knew it. I have rarely seen a hunter and his beast so bound to each other." },
      },
    },
    w_hard2 = {
      lines = {
        { id = "w_hard2_default", text = "He did, on the fourth morning, and licked the dwarf's face as if nothing had happened. The dwarf cried into his beard and tried to pay me with a whole bag of gold, and I took one coin, for the moonwell. I think the talking saved him as much as the water." },
        { id = "w_hard2_w1", when = { race = "Dwarf" }, text = "One of your own, so you'll understand. Your folk do not give up on a friend, and I have come to love that about you." },
      },
      choices = {
        { text = "Love heals, sometimes.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I have another question for you, Nalesette.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_background", text = "I raised nightsabers in Ashenvale. When the Glade was founded, they asked for someone who would not turn a sick animal away." } },
    advice = { { id = "tp_advice", text = "Carry your companion's water in with you, and never let it drink from a pool in this wood." } },
    elune = { { id = "tp_elune", text = "Her wells are the only clean water here. I think of that each time I fill a bowl." } },
    furbolgs = { { id = "tp_furbolgs", text = "The Deadwood went the way the bears go, only more slowly, and knowing it. I find that hard to think about." } },
    _none = { { id = "tp_none", text = "I do not know. Ask Kaerbrus, for he hears the hunters' news." } },
  },
}
