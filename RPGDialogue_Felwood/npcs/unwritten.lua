-- Felwood folk with no conversation until now: Altsoba Ragetotem, weaponsmith of Bloodvenom Post.
local P = RPGDialogueAPI:Pack("rpgd.felwood")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Altsoba Ragetotem
---------------------------------------------------------------------------
P:NPC {
  key = "fw_altsoba", id = TODO_NPC("Altsoba Ragetotem"), name = "Altsoba Ragetotem",
  role = "vendor", tier = "service", race = "Tauren",
  communities = { "bloodvenom_post" }, temper = { "grim", "steady" }, values = { "craft", "strength" },
  impression = {
    first = "A tauren weaponsmith who keeps his blades oiled against Felwood's rot.",
    third = "{name} met Altsoba Ragetotem, the tauren who sells weapons at Bloodvenom Post in Felwood.",
  },
  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "You came back through the stink to see me. I respect that. Show me your weapon and I'll see what I can do." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hm. You. Buy or leave; I've got a forge to keep hot, and that's all I'll say." },
    { id = "g_default", text = "Hm. You'll want a weapon, coming through Felwood. Everyone does, sooner or later." },
    { id = "g_tauren", when = { race = "Tauren" }, text = "One of the shu'halo, here in this sick place. The Earth Mother guard you, for this land will not." },
  },
  start = "hello",
  nodes = {
    x8_quench = {
      lines = {
        { id = "x8_quench_1", text = "Not in the river, young one, never in the river. The Bloodvenom falls run green, and a blade quenched in that water comes out pitted and weeps rust within a week, so I carry my quenching water up from the clean springs and guard every barrel of it like a kodo guards her calf." },
        { id = "x8_quench_2", when = { profession = "Blacksmithing" }, text = "Not in the river, smith, and you of all people know why. The Bloodvenom falls run green, and a blade quenched there pits and weeps rust within a week, so I carry my water from the clean springs and guard each barrel like a kodo guards her calf." },
      },
      choices = {
        { text = "How far are the clean springs?", next = "x8_quench2" },
        { text = "Hauling water for your craft shows real care.", next = "x8_quench2" },
        { text = "Keep your barrels safe. I'll ask of something else.", next = "BACK" },
      },
    },
    x8_quench2 = {
      lines = {
        { id = "x8_quench2_1", text = "Far enough that a smith learns to waste nothing. The druids of the Circle told me where to find them, and I do not tell anyone else, for a clean spring in Felwood is worth more than any blade on my rack." },
      },
      choices = {
        { text = "I won't ask you to tell me, then.", next = "BACK", reply = "Good. The Earth Mother keeps her secrets, and so do I.", fx = { affinity = 1 } },
      },
    },
    x8_prowl = {
      lines = {
        { id = "x8_prowl_1", text = "The satyrs of Jadefire, at night, laughing in the trees beyond the fires, and the Deadwood furbolgs, who come close when the madness is strong in them. The satyrs I do not fear, for they are cowards, but the furbolgs were once a proud people, and I am sad each time one must be put down." },
      },
      choices = {
        { text = "Do the satyrs ever attack?", next = "x8_prowl2" },
        { text = "You grieve for an enemy. That's a rare thing.", next = "BACK", reply = "They were not always enemies, young one. The Earth Mother asks us to remember what a thing was, not only what it became." },
      },
    },
    x8_prowl2 = {
      lines = {
        { id = "x8_prowl2_1", text = "Once, when the post was new, and they learned what a Ragetotem axe can do. Since then they only laugh and throw stones, and I let them, because a creature that only laughs at you has already decided it cannot win." },
      },
      choices = {
        { text = "Spoken like a warrior.", next = "BACK" },
      },
    },

    xcame = {
      narr = "He runs a whetstone down a long blade without looking at it.",
      lines = { { id = "xcame_default", text = "The Horde needed a smith who would not run from the stink. My tribe does not run. So I walked north from Mulgore, past the Barrens and through Ashenvale, and set my anvil here." } },
      choices = {
        { text = "A smith who stays where others flee has earned respect.", next = "BACK", reply = "Hm. Most just complain about the smell. You are not most.", fx = { align = { honor = 1 } } },
        { text = "Only a fool would set up shop in this rotting place.", next = "BACK", reply = "Then a fool is selling you your weapon. Pay me, and leave the fool to his work.", fx = { align = { honor = -1 } } },
        { text = "Was it a hard road?", next = "xroad" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xroad = {
      lines = { { id = "xroad_default", text = "No harder than any. I was ambushed twice, once by Sentinels and once by a bear with green fur and no reason left in it. I kept the bear's claws. The Sentinels I let go." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    xweapon = {
      lines = { { id = "xweapon_default", text = "Something heavy that does not need to be sharp to kill. The ooze here eats an edge in a week. A good mace does not care what it hits, and Felwood has many things that should be hit." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    xforsaken = {
      lines = { { id = "xforsaken_default", text = "The alchemist laughs too much and collects things that should be burned. But the Horde has made them allies, and an ally is an ally. Do you trust them?" } },
      choices = {
        { text = "They're Horde. That's enough for me.", next = "BACK", reply = "A better ally than I am, then. I will try to match you.", fx = { align = { order = 1 } } },
        { text = "No. I watch them as I watch the demons.", next = "BACK", reply = "Quietly, then. Do not let the warchief's people hear you.", fx = { align = { order = -1 } } },
      },
    },
    xwarrior = {
      lines = { { id = "xwarrior_default", text = "Strike the corrupted things hard and early, before the poison spreads to you. And clean your weapon every night, even when you are tired. The blade that is cared for will care for you." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    xkin = {
      lines = { { id = "xkin_default", text = "She has not much reach in this place, young one, but I carry her in my chest anyway. When you return to Mulgore, put your hands in the grass for me. I miss the feel of it." } },
      choices = { { text = "I will, elder.", next = "BACK", reply = "Good. Now buy a weapon; you will need it." } },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Altsoba of the Ragetotem. I sell weapons to those who pass through Bloodvenom Post, and I keep them sharp, because in Felwood a dull blade is a death sentence." },
      },
      again = {
        { id = "h_again", text = "My whetstone is never far from my hand, young one." },
        { id = "h_again2", text = "Speak, though my hands are busy." },
      },
      choices = {
        { text = "How did you come to Bloodvenom Post?", next = "xcame" },
        { text = "Which weapon would you carry here?", next = "xweapon" },
        { text = "What do you think of the Forsaken here?", next = "xforsaken" },
        { text = "I am a warrior. Give me your counsel.", next = "xwarrior", when = { class = "WARRIOR" } },
        { text = "Earth Mother guard you as well, elder.", next = "xkin", when = { race = "Tauren" } },

        { text = "What makes Felwood so dangerous?", next = "danger" },
        { text = "The Ragetotem? I don't know that tribe.", next = "tribe" },
        { text = "Show me your weapons.", next = "BUSINESS" },
        { text = "What's the best blade you ever made?", next = "w_best" },
        { text = "How do you quench steel here, with the water so foul?", next = "x8_quench" },
        { text = "What comes prowling near Bloodvenom Post?", next = "x8_prowl" },
        { text = "Farewell, Altsoba.", next = "END" },
      },
    },
    danger = {
      lines = { { id = "da_default", text = "Demons poisoned this forest long ago, and the poison never left. The furbolgs went mad from it, the satyrs thrive in it, and the river runs green with it." } },
      choices = {
        { text = "Can it ever be healed?", next = "danger2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    danger2 = {
      lines = { { id = "d2_default", text = "The druids of the Emerald Circle say so. Winna Hazzard says she'd rather study it. I say keep your weapon close until someone decides." } },
      choices = {
        { text = "Then the forest must be cleansed, whatever it takes.", next = "BACK", reply = "Bold words. Felwood has eaten bolder.", fx = { align = { light = 1 } } },
        { text = "Some poisons are worth understanding, not destroying.", next = "BACK", reply = "Say that to Winna. She'll love you for it.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    tribe = {
      lines = { { id = "tr_default", text = "We are warriors, mostly, and few in number. My tribe taught me that a weapon is a promise you make to yourself, so I make my promises well." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    w_best = {
      lines = {
        { id = "w_best_default", text = "A great axe for my father, before he went to the Barrens to fight the centaur, young one. I quenched it in the river at the foot of Thunder Bluff, and I sang the Ragetotem war song over it until my voice broke." },
      },
      choices = {
        { text = "Does he still carry it?", next = "w_best2" },
        { text = "A proud thing to make for a father.", next = "w_best2" },
      },
    },
    w_best2 = {
      lines = {
        { id = "w_best2_default", text = "He fell at the Stagnant Oasis, with the axe in his hands, and the Kolkar did not take it from him. A Bloodhoof hunter carried it home to my mother. It hangs in our lodge now, and I have never made a better one, though I try every season." },
        { id = "w_best2_w1", when = { race = "Tauren" }, text = "You are Shu'halo. When you are in Thunder Bluff, stop at the Ragetotem lodge and look at it. Tell my mother her son still sings over every blade." },
      },
      choices = {
        { text = "He died well.", next = "BACK", fx = { align = { honor = 1 } }, reply = "He did. That is the only comfort a warrior's son is given." },
        { text = "No axe is worth a father.", next = "BACK", fx = { align = { honor = -1 } }, reply = "No. But he chose his road, and I chose mine." },
        { text = "I have another question for you, Altsoba.", next = "BACK" },
      },
    },
  },
  topics = {
    ragetotem = { { id = "tp_xrage", text = "My tribe. Warriors first, smiths second, and talkers never." } },
    bloodvenom_post = { { id = "tp_xpost", text = "A small fire in a sick wood. We keep it burning." } },
  },
}

-- Elder Nightwind: a night elf ancestor-spirit by the Bloodvenom River during the Lunar Festival.
P:NPC {
  key = "fw_elder_nightwind", id = 15603, name = "Elder Nightwind", gender = "male",
  role = "elder", tier = "quest",
  temper = { "grave", "steadfast" }, values = { "memory", "the forest" },
  notices = { "race" },
  impression = {
    first = "A night elf spirit stands just south of the poisoned river, sorrow in every line of him.",
    third = "{name} honoured Elder Nightwind in Felwood at the Lunar Festival.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back, traveller, and even this poisoned wood seems a little gentler for it. Be welcome, friend." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Welcome back, though the forest weeps around us, as always, and I would ask you not to add to its sorrows." },
    { id = "g_default", text = "Be welcome, traveller, though this is no glad place to meet. The forest weeps around us." },
    { id = "g_festival", when = { holiday = "lunar" }, text = "Another year turned and another festival come. Even in this poisoned wood, the ancestors find their way to those who remember them." },
    { id = "g_back", when = { metBefore = true }, text = "You come back to this blighted wood. That takes courage, or foolishness." },
    { id = "g_quest", when = { questActive = TODO_QUEST("Nightwind the Elder") }, text = "You seek the elders' blessing, even here. Then you shall have mine." },
  },
  notice = {
    { id = "n_elf", cat = "race", when = { race = "NightElf" }, text = "A kaldorei, come to the woods our people lost. Do not despair; the land remembers us." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" }, text = "You're of the Circle, so you feel how sick this forest is far better than I can tell it." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I am Nightwind, and in life I walked these woods when they were green and whole. Now the festival brings me back to see them poisoned, and still I come." } },
      again = {
        { id = "h_again", text = "What more, traveller? The river does not sleep, and I sleep little more than it does." },
        { id = "h_again2", text = "Quietly, now. The demons have long ears in these woods." },
      },
      choices = {
        { text = "Doesn't it pain you, resting in a forest so poisoned?", next = "nw_poison" },
        { text = "What happened to this forest?", next = "forest" },
        { text = "Why return to a place so ruined?", next = "why" },
        { text = "Is there any hope for Felwood?", next = "hope" },
        { text = "I am a druid. Can the wood be healed?", next = "druid", when = { class = "DRUID" } },
        { text = "What was this forest like, before?", next = "before" },
        { text = "Tell me why the elders gather each new year.", next = "festival" },
        { text = "Who did you love, here?", next = "w_love" },
        { text = "Farewell, Elder.", next = "END" },
      },
    },
    nw_poison = {
      lines = {
        { id = "nwp_default", narr = "The spirit lays a pale hand on the twisted bark of a nearby tree.", text = "Green and deep and full of furbolg song: that was this land before it had the name Felwood, traveller, until the demons fouled it in the war at Hyjal. It was not always poisoned. If the elders abandon a land when it sickens, who will remember what it was meant to be?" },
      },
      choices = {
        { text = "Can it be healed?", next = "nw_po_heal" },
        { text = "What happened to the furbolgs?", next = "nw_po_furbolg" },
        { text = "Burn the corruption out, even if the forest burns with it.", next = "nw_po_burn", fx = { align = { light = -1 } } },
        { text = "Heal it slowly, tree by tree. It's worth the patience.", next = "nw_po_slow", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    nw_po_heal = {
      lines = {
        { id = "nwph_default", text = "The Cenarion Circle believes so. They have planted cleansing seeds near Emerald Sanctuary, and some of them grew. Slowly. A forest takes a thousand years to grow and an afternoon to poison. Healing it will take longer than either of us has." },
      },
      choices = {
        { text = "Then we start now.", next = "BACK", reply = "Yes. That is the only answer that has ever saved a forest.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    nw_po_furbolg = {
      lines = {
        { id = "nwpf_default", text = "Most went mad, drinking the poisoned water. The Timbermaw in the north held out, in their tunnels, and they remember who their friends are. Be kind to them, if they let you near. They have lost more than anyone." },
      },
      choices = {
        { text = "I will.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    nw_po_burn = {
      lines = {
        { id = "nwpb_default", narr = "The spirit's face grows sorrowful.", text = "Many have said so. But fire does not choose between the sick tree and the healthy one. Burn Felwood, and you are left with ash, which is only a quieter kind of poison." },
      },
      choices = {
        { text = "I hadn't thought of that.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    nw_po_slow = {
      lines = {
        { id = "nwps_default", text = "Yes. That is the old way, and the right one. Plant a seed, guard it, wait. The forest will not thank you, but its children will walk under trees you never lived to see." },
      },
      choices = {
        { text = "That's enough thanks for me.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    forest = {
      lines = { { id = "f_default", text = "The demons came in the war against the Legion and left their corruption in the soil. The satyrs and the Shadow Council keep it festering still, in Jaedenar and beyond." } },
      choices = {
        { text = "Who are the Shadow Council?", next = "council" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    council = {
      lines = { { id = "c_default", text = "Warlocks who serve the Burning Legion, the same who once raised the Horde for war. They hide in the ruins of Jaedenar and call more demons to them." } },
      choices = {
        { text = "They must be destroyed, every one.", next = "BACK", reply = "Go with strength, and with friends.", fx = { align = { honor = 1 } } },
        { text = "Better to avoid them entirely.", next = "BACK", reply = "Perhaps. But they will not avoid you.", fx = { align = { honor = -1 } } },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Would you leave a friend alone in grief? Those who loved a place should not abandon it in its grief either. If I remember Felwood as it was, then something of it survives." } },
      choices = { { text = "A fine reason. Something else.", next = "BACK" } },
    },
    hope = {
      lines = { { id = "h2_default", text = "There is always hope. The Cenarion Circle works at the Emerald Sanctuary to cleanse the land, and the Timbermaw in the north hold on." } },
      choices = { { text = "I'll help where I can. Something else.", next = "BACK" } },
    },
    druid = {
      lines = { { id = "d_default", text = "Slowly, with patience and much hard work. The Circle's druids are trying; go and lend them your strength." } },
      choices = { { text = "I will. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    before = {
      lines = { { id = "bf_default", text = "It was the northern reach of Ashenvale, and no one thought to call it anything else. The great trees stood shoulder to shoulder from the mountains to the sea, and the moonwells along its paths shone so brightly that travellers needed no torch at night." } },
      choices = {
        { text = "Were there towns here?", next = "before2" },
        { text = "It's hard to picture, looking at it now.", next = "BACK", reply = "It is, child, and I have stopped trying to picture it. I remember it instead, which hurts less." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    before2 = {
      lines = { { id = "bf2_default", text = "Shrines more than towns, and the Ruins of Constellas, where kaldorei once studied the stars. The satyrs hold Constellas now, and they have made a mockery of what was taught there. I walked its halls once, long ago, and I would rather not see them again as they are." } },
      choices = {
        { text = "Then remember them as they were.", next = "before3" },
        { text = "I had something else on my mind, Elder.", next = "BACK" },
      },
    },
    before3 = {
      lines = { { id = "bf3_default", text = "That is what an elder is for, traveller. The young remember battles, and the old remember the quiet between them. If no one remembers the quiet, there will be no reason to make peace when the battles are done." } },
      choices = { { text = "Wise words. Something else.", next = "BACK" } },
    },
    festival = {
      lines = { { id = "fs_default", text = "To remember those who came before, and to be remembered in turn. Each elder keeps watch over a place that matters to their people, and at the turning of the year, travellers seek us out, and we speak a blessing. Then the elders go to Moonglade and stand together under the moon." } },
      choices = {
        { text = "Felwood seems a strange place to keep watch.", next = "festival2" },
        { text = "Moonglade must be a sight on that night.", next = "festival2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    festival2 = {
      lines = { { id = "fs2_default", text = "Look around and count the other elders here, traveller. There are none. They keep watch over cities and great halls, where a blessing is easy to give, yet Felwood needs one more than any of them, and I would not have the ancestors look down and see it forgotten by their own children." } },
      choices = {
        { text = "I'm a night elf. Thank you for not forgetting.", next = "festival3", when = { race = "NightElf" } },
        { text = "Can we turn to something else, then?", next = "BACK" },
      },
    },
    festival3 = {
      lines = { { id = "fs3_default", text = "You need not thank me, child of Elune. Carry this forest in your memory as I do, and when you are old, come back and stand here in my place. That is the only thanks an elder ever asks." } },
      choices = { { text = "I'll remember. Something else.", next = "BACK" } },
    },
    w_love = {
      lines = {
        { id = "w_love_default", text = "A woman who kept bees in the hollows of the old oaks near Constellas, child. She sold honey at the shrine and laughed at the Sentinels when they tried to buy it with arrows. She went to Hyjal with the rest of us, and she did not come back." },
      },
      choices = {
        { text = "Do you see her, at the festival?", next = "w_love2" },
        { text = "I'm sorry.", next = "BACK", reply = "You are kind, child. It was a long time ago, though it never feels so at the festival." },
      },
    },
    w_love2 = {
      lines = {
        { id = "w_love2_default", text = "Not yet, in all these years. Perhaps she is honoured in some other place, by some other village, and comes back there instead. I like to think so. The oaks where her bees lived are black now, and I stand beside them every year and wait." },
        { id = "w_love2_w1", when = { class = "PRIEST" }, text = "You serve Elune. If ever she shows you a woman with honey on her fingers, among the elders, tell her Nightwind still waits by the oaks." },
      },
      choices = {
        { text = "She'll find you one day.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let me take this another way, Elder.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "A kaldorei elder who loved Felwood when it was green." } },
    _none = { { id = "tp_none", text = "I cannot say, traveller. Ask the druids of the sanctuary." } },
  },
}

---------------------------------------------------------------------------
-- Arko'narin, freed: outside Shadow Hold after Rescue From Jaedenar. Sends the
-- player back in for Rakaiah and for Trey's remains (Retribution of the Light).
-- Voice: bibles/arkonarin.md (fierce, proud, grieving for Trey).
---------------------------------------------------------------------------
P:NPC {
  key = "arkonarin_free", id = 11018, name = "Arko'narin",
  bible = "bibles/arkonarin.md", role = "questgiver", tier = "quest",
  communities = { "felwood_wilds" }, temper = { "fierce", "grieving" }, values = { "loyal", "brave" },
  notices = { "class" },
  impression = {
    first = "A Sentinel with fresh welts on her wrists, breathing the clean air as if she had forgotten what it tasted like.",
    third = "{name} freed Arko'narin from Shadow Hold, and she has not forgotten it.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are! My hands have finally stopped shaking, friend, so let me thank you properly this time." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back, are you? I'm out and I'm grateful, but Rakaiah's still down there, so don't waste my time standing about." },
    { id = "g_default", text = "Out. We're actually out. I'll thank you properly when my hands stop shaking." },
    { id = "g_q", when = { questActive = TODO_QUEST("Retribution of the Light") }, text = "Rakaiah's still down there, and so is Trey. Don't come back up without both of them settled." },
    { id = "g_done", when = { questDone = TODO_QUEST("Retribution of the Light") }, text = "Rakaiah's dead, and Trey's no longer alone in the dark. I owe you more than I can carry." },
    { id = "g_back", when = { metBefore = true }, text = "There you are. I keep looking at the cave mouth, waiting for something to crawl out after us." },
  },
  notice = {
    { id = "n_paladin", cat = "class", when = { class = "PALADIN" }, text = "You fight with Trey's Light. Take it back down there and let it finish what he started." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "The Shadow Council kept me in a cage and killed my friend Trey Lightforge in front of me. Their warlock Rakaiah did it, and she's still down there, gloating over his sword." },
      },
      again = { { id = "h_again", text = "Tell me what you need, then go and finish it." } },
      choices = {
        { text = "How long were you held in Shadow Hold?", next = "yark_long" },
        { text = "I'm a Sentinel's {g:brother|sister} too. What do you need?", next = "yark_elf", when = { race = "NightElf" } },
        { text = "Tell me about Trey.", next = "trey" },
        { text = "Who is Rakaiah?", next = "rakaiah" },
        { text = "Where will you go now?", next = "home" },
        { text = "I carry the Light, as Trey did.", next = "light", when = { class = "PALADIN" } },
        { text = "What was Trey like, outside the fighting?", next = "w_trey" },
        { text = "I'll go back in.", next = "END" },
      },
    },
    trey = {
      lines = { { id = "tr_default", text = "A paladin of the Silver Hand, too stubborn to leave a Sentinel to die alone. We came to scout Jaedenar together. He laughed at everything, even when they caught us. Especially then." } },
      choices = {
        { text = "He deserves a proper burial.", next = "BACK", reply = "He does. Bring back what's left of him, and Jessir will see to the rest.", fx = { align = { light = 1 } } },
        { text = "The living matter more than bones.", next = "BACK", reply = "Then do it for me, if not for him. I'm still living.", fx = { align = { light = -1 } } },
        { text = "What were you two scouting in Jaedenar?", next = "jaedenar" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    jaedenar = {
      lines = { { id = "ja_default", text = "The Shadow Council's hold, and how deep it runs. Satyrs, felguard and cultists, all of them feeding the corruption that's killing Felwood. We got further than anyone, and look what it bought us." } },
      choices = {
        { text = "What did you see down there?", next = "shadowhold" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    shadowhold = {
      lines = { { id = "sh_default", text = "Cages, altars and a great deal of blood. They're calling something up from the dark, or trying to, and the Sentinels need to know before it answers." } },
      choices = { { text = "Then Darnassus will hear it. Something else.", next = "BACK" } },
    },
    light = {
      lines = { { id = "li_default", text = "You know what he was, then. Trey used to say the Light didn't care whether you prayed to it or to Elune, so long as you stood up when it counted. Stand up for him down there." } },
      choices = { { text = "I will. Something else.", next = "BACK" } },
    },
    rakaiah = {
      lines = { { id = "ra_default", text = "A satyr-loving warlock who thinks pain is a form of conversation. She cut Trey down and kept his weapon like a trophy. I want her dead, and I'm not ashamed to say it." } },
      choices = {
        { text = "Vengeance is a fair price for what she did.", next = "BACK", reply = "We understand each other.", fx = { align = { honor = -1 } } },
        { text = "Justice, not vengeance. Let it be clean.", next = "BACK", reply = "Clean or messy, I just want it done.", fx = { align = { honor = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    home = {
      lines = { { id = "ho_default", text = "To Darnassus, to tell the Sentinels what Jaedenar has become. Then to sleep for a week, if the dreams let me." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    yark_long = {
      lines = {
        { id = "yyark_long_d", text = "Eleven days, by the light through the cracks, though I lost count near the end. They fed us once a day and questioned us twice, and Trey made them laugh during the questions just to make them angry. I never knew if that was courage or madness." },
      },
      choices = {
        { text = "What did they want to know?", next = "yark_want" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yark_want = {
      narr = "Arko'narin rubs the welts on her wrists without seeming to notice she is doing it.",
      lines = {
        { id = "yyark_want_d", text = "Where the Sentinels watch from, and how many of us there are at Talonbranch and Emerald Sanctuary. I told them nothing, and Trey told them a great many very funny lies. That was why they killed him first, I think, because he made them look foolish." },
      },
      choices = {
        { text = "Do you blame yourself for his death?", next = "yark_blame" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yark_blame = {
      lines = {
        { id = "yyark_blame_d", text = "Every hour. If I had told them something, anything, they might have kept him alive longer, long enough for someone to find us. The Sentinels would call that treason, and Trey would call it mercy, and I do not know which of them is right." },
      },
      choices = {
        { text = "Silence was your duty. You did right.", next = "BACK", reply = "Yes. That is what the Sentinels will say, and I will try to believe it.", fx = { align = { order = 1 } } },
        { text = "A life was worth a few words. Trey mattered.", next = "BACK", reply = "You speak like him. That is a kind of comfort, and a kind of wound.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yark_elf = {
      lines = {
        { id = "yyark_elf_d", text = "Then stay close to Jaedenar and watch for anything that crawls out of the cave. I need to reach Talonbranch Glade and send word to Darnassus, and I cannot do it if the Shadow Council follows me there." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w_trey = {
      lines = {
        { id = "w_trey_default", text = "Terrible at cooking, and worse at being quiet. He sang hymns of the Light badly at every campfire, and he insisted on learning our words for things, and he got every one of them wrong. I called him a fool every day, and I loved him like a brother." },
      },
      choices = {
        { text = "What word did he get most wrong?", next = "w_trey2" },
        { text = "He sounds like a good friend.", next = "BACK", reply = "He was the best one I had. I just never told him so, because he'd never have let me forget it." },
      },
    },
    w_trey2 = {
      lines = {
        { id = "w_trey2_default", text = "Ishnu-alah. He said it like a sneeze, every morning, very solemnly. I never corrected him, because I liked hearing it. Now I can't say it myself without hearing his version, and I don't know if I want to laugh or weep." },
        { id = "w_trey2_w1", when = { class = "PALADIN" }, text = "You serve the Light, as he did. Say a prayer for him in your own words, sometime. He'd have liked that more than any of ours." },
      },
      choices = {
        { text = "Remember him with laughter.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let me take this another way, Arko'narin.", next = "BACK" },
      },
    },
  },
  topics = {
    shadow_hold = { { id = "tp_yshadow_hold", text = "The Shadow Council's cave in Jaedenar. Eleven days in a cage." } },
    talonbranch_glade = { { id = "tp_ytalonbranch_glade", text = "The Sentinel camp in Felwood. I must reach it before the Council follows me." } },
  },
}

---------------------------------------------------------------------------
-- Remains of Trey Lightforge: the paladin's body in Shadow Hold. He does not
-- speak; the lines describe what the player finds (The Remains of Trey Lightforge).
---------------------------------------------------------------------------
P:NPC {
  key = "trey_remains", id = 11020, name = "Remains of Trey Lightforge",
  role = "citizen", tier = "service",
  communities = { "felwood_wilds" }, temper = { "still" }, values = { "the Light" },
  impression = {
    first = "A paladin's broken body lies against the cave wall, his tabard of the Silver Hand torn and stained.",
    third = "{name} found the remains of Trey Lightforge in Shadow Hold.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Trey's body lies where you left it, his hand still curled around the empty air, and the cave is quiet as you return." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "The cave is cold and still, and Trey's body lies where it fell, untouched since you last came here." },
    { id = "g_default", text = "The body lies where it fell, one hand still curled as if around a hilt that is no longer there." },
    { id = "g_q", when = { questActive = TODO_QUEST("Retribution of the Light") }, text = "This must be Trey. Arko'narin's friend lies quiet, and someone has taken his weapon." },
  },
  start = "hello",
  nodes = {
    x8_sword = {
      lines = {
        { id = "x8_sword_1", text = "His sword lies an arm's length from his open hand, the edge notched in a dozen places and blackened near the hilt, as if it had struck something that burned. He kept hold of it, by the look of things, until the very end." },
      },
      choices = {
        { text = "Look closer at the blackened steel.", next = "x8_sword2" },
        { text = "Set the sword beside him, within reach.", next = "x8_sword2" },
      },
    },
    x8_sword2 = {
      lines = {
        { id = "x8_sword2_1", text = "The black marks are not soot but a scorching that runs into the metal itself, the kind fel fire leaves behind. Whatever he faced here, Trey Lightforge met it with steel and the Light, and he did not go down easily." },
      },
      choices = {
        { text = "He fought well. Turn back to the body.", next = "BACK" },
      },
    },
    x8_listen = {
      lines = {
        { id = "x8_listen_1", text = "Beneath the drip of water, there is another sound, far back in the hold: low voices chanting, and the scrape of something heavy being dragged. The Shadow Council is still at work in the deeper caves, and they have not bothered to come back for the man they killed." },
        { id = "x8_listen_2", when = { class = "PALADIN" }, text = "Beneath the drip of water, far back in the hold, voices chant and something heavy scrapes the stone. The Shadow Council is at work in the deeper caves, and you feel the Light in you draw tight, as it must have in him." },
      },
      choices = {
        { text = "Hold your breath and keep listening.", next = "x8_listen2" },
        { text = "Draw your weapon.", next = "x8_listen2" },
      },
    },
    x8_listen2 = {
      lines = {
        { id = "x8_listen2_1", text = "The chanting rises and falls and goes on, unhurried, as if the cultists had all the time in the world. Nobody comes. Whatever Trey came here to stop, it did not stop with him, and the silence around his body suddenly feels like a charge left for you." },
      },
      choices = {
        { text = "Step back to the body.", next = "BACK" },
      },
    },

    xcave = {
      narr = "Your eyes slowly adjust to the gloom.",
      lines = { { id = "xcave_default", text = "Scrapes on the stone show where something heavy was dragged deeper into the cave. Black ichor has dried on the rocks, and among it lies a broken arrow of jadefire make." } },
      choices = {
        { text = "Follow the drag marks.", next = "xdrag" },
        { text = "Turn back to the body.", next = "BACK" },
      },
    },
    xdrag = {
      lines = { { id = "xdrag_default", text = "The marks end at a pool of foul water a few paces on. Whatever took his blade took it this way, and it was not human, by the size of the claws gouged into the edge." } },
      choices = { { text = "Return to the body.", next = "BACK" } },
    },
    xarmor = {
      lines = { { id = "xarmor_default", text = "His plate is dented in a dozen places, each one facing forward. He held his ground to the very end. The symbol of the Silver Hand on his chest has been scratched, deliberately, by something that hated it." } },
      choices = {
        { text = "Clean the symbol with your sleeve.", next = "BACK", reply = "The silver catches what little light there is. It seems right, somehow." },
        { text = "Turn back to the body.", next = "BACK" },
      },
    },

    hello = {
      narr = "The torchlight catches a silver hand stitched on his tabard.",
      lines = {
        { id = "h_default", key = true, text = "Trey Lightforge died fighting here, by the look of the cave floor. Whatever was done to him after, he did not die on his knees." },
      },
      again = { { id = "h_again", text = "The remains lie still. There is nothing more to see." } },
      choices = {
        { text = "Look at his face.", next = "ytre_face" },
        { text = "Lay his hands at rest.", next = "ytre_hands" },
        { text = "Look around the cave.", next = "xcave" },
        { text = "Examine his armor.", next = "xarmor" },

        { text = "Search the body.", next = "search" },
        { text = "Say a prayer over him.", next = "pray" },
        { text = "Look at the ground around him.", next = "w_ground" },
        { text = "Look at his sword.", next = "x8_sword" },
        { text = "Listen to the cave.", next = "x8_listen" },
        { text = "Leave him for now.", next = "END" },
      },
    },
    search = {
      lines = { { id = "se_default", text = "A small book of prayers sits in his belt pouch, its pages marked with a pressed leaf from Ashenvale. Someone gave it to him, and he kept it." } },
      choices = {
        { text = "I'll take his remains to Jessir.", next = "BACK", fx = { align = { light = 1 } } },
        { text = "The dead don't need keepsakes. I'll take what's useful.", next = "BACK", fx = { align = { light = -1 } } },
        { text = "Leave it be.", next = "BACK" },
      },
    },
    pray = {
      lines = { { id = "pr_default", text = "The cave stays dark and silent while you speak. For a moment the air feels a little lighter, or perhaps you only hope it does." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    ytre_face = {
      lines = {
        { id = "yytre_face_d", text = "His face is young beneath the blood, younger than you expected, and there are laugh lines at the corners of his eyes. Whatever he saw at the end, his mouth is set in something very like a smile." },
      },
      choices = {
        { text = "Close his eyes.", next = "ytre_close" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ytre_close = {
      narr = "The cave's silence presses close as you kneel.",
      lines = {
        { id = "yytre_close_d", text = "His eyelids are cold, and they close easily. For a moment, in the dim light, he looks only asleep, a tired paladin resting after a long road. The Silver Hand on his tabard catches what little light there is." },
      },
      choices = {
        { text = "Look for anything else he carried.", next = "ytre_carried" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ytre_carried = {
      lines = {
        { id = "yytre_carried_v0", when = { class = "PALADIN" }, text = "Tucked behind his breastplate is a folded letter of commission from the Silver Hand, signed by a name you recognise from the order's rolls. The seal is broken, and the letter has been read many times." },
        { id = "yytre_carried_d", text = "Tucked behind his breastplate is a folded letter, sealed and addressed in a careful hand to someone in Stormwind. The ink has blurred with damp, and you cannot read the name." },
      },
      choices = {
        { text = "Carry the letter to Stormwind. It must be delivered.", next = "BACK", reply = "The letter is light in your hand, and heavy all the same.", fx = { align = { honor = 1 } } },
        { text = "Leave it with him. It belongs to the dead.", next = "BACK", reply = "You tuck the letter back behind his breastplate, where it has lain all this time.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ytre_hands = {
      lines = {
        { id = "yytre_hands_d", text = "You fold his hands across his chest, over the torn symbol of the Silver Hand. They are stiff and cold, and the gauntlets are scarred from a hundred blows, but they lie still now, as though in prayer." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w_ground = {
      lines = {
        { id = "w_ground_default", text = "The floor is scored by boots, many of them, all facing his body in a half circle. A broken shield lies a pace to his left, split clean through. Whoever fought him came in numbers, and they did not get close easily." },
      },
      choices = {
        { text = "Look at the shield.", next = "w_ground2" },
        { text = "Count the boot marks.", next = "w_ground2" },
      },
    },
    w_ground2 = {
      lines = {
        { id = "w_ground2_default", text = "The shield bears the hammer of the Silver Hand, and beside it someone has scratched a small crescent moon into the stone, a kaldorei mark. Arko'narin's, perhaps, made through the bars of a cage. It is the only thing in the cave that looks like a prayer." },
      },
      choices = {
        { text = "Leave the shield where it lies.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Step back from the body.", next = "BACK" },
      },
    },
  },
  topics = {
    silver_hand = { { id = "tp_ysilver_hand", text = "The order of paladins whose symbol he wore to the end." } },
    jaedenar = { { id = "tp_yjaedenar", text = "The Shadow Council's stronghold, where he died." } },
  },
}

-- Bloodvenom Post Brave
P:NPC {
  key = "road_bloodvenom_post_brave", id = TODO_NPC("Bloodvenom Post Brave"), name = "Bloodvenom Post Brave",
  role = "guard", tier = "service",
  impression = {
    first = "A strip of clean cloth covers the muzzle.",
    third = "{name} spoke with Bloodvenom Post Brave.",
  },
  greetings = {
    { id = "g_first", text = "Keep your waterskin closed near the river." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Keep your waterskin closed near the river. At Bloodvenom Post we carry every drop we mean to drink." },
        { id = "h_return", when = { metBefore = true }, narr = "A strip of clean cloth covers the muzzle.", text = "I remember you. Come a little closer." },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "Does the cloth help?", next = "detail" },
        { text = "What gives you hope here?", next = "place" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "It keeps the worst of the smell away when the wind changes. I would trust it for little else." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "A new leaf on a branch I took for dead. I pass it twice each watch to be certain." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}
