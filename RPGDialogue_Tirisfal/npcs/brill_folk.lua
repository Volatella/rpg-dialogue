-- Brill's other residents: Deathguard Burgess (Proof of Demise), the Gallows' End trainers
-- (Dark Cleric Beryl, Cain Firesong, Marion Call), the riding trainer Velma Warnam, the
-- herbalist Faruza, and the shopkeepers Mrs. Winters and Abigail Shiel.
-- Voices: bibles/brill_folk.md
local P = RPGDialogueAPI:Pack("rpgd.tirisfal")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Deathguard Burgess
---------------------------------------------------------------------------
P:NPC {
  key = "burgess", id = TODO_NPC("Deathguard Burgess"), name = "Deathguard Burgess",
  bible = "bibles/brill_folk.md", role = "questgiver", tier = "quest",
  communities = { "brill" }, temper = { "proud", "sharp" }, values = { "loyal", "zealous" },
  notices = { "race", "kit" },

  impression = {
    first = "He writes down the names of anyone who doesn't praise Varimathras.",
    third = "{name} met Deathguard Burgess, who collects Scarlet insignia rings in Brill as proof of loyalty to the Dark Lady.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, {name}, back with Scarlet rings in your pockets, I trust. The Dark Lady's lieutenant would approve of you, and I'm of the same mind." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "I've seen your face before. Stand straight when you pass the town hall, {class}, because your name is in my book, and not kindly." },
    { id = "g_default", text = "Stand straight when you pass the town hall, {class}. The Dark Lady's lieutenant has eyes in Brill, and I am one pair of them." },
    { id = "g_back", when = { metBefore = true }, text = "Your pockets had better clink, because I've an empty box waiting for Scarlet rings." },
    { id = "g_away", when = { away = 14 }, text = "While you were off for {away}, the Crusade spent every day of it marching about in our fields. I trust you've been killing some of them somewhere else." },
  },

  notice = {
    { id = "n_living", cat = "race", when = { race = { "Orc", "Troll", "Tauren" } },
      text = "One of the Warchief's living folk, in Brill. The Crusade hates you very nearly as much as it hates us, so you'll find plenty to do here." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "The zealots have chewed your armor half to pieces. Get it mended before you go back out, because they won't stop at the armor next time." },
  },

  start = "hello",
  nodes = {
    dd_rothide = {
      lines = { { id = "dd_rothide_default", text = "That's because they are starving dogs. They came for the graves when the plague emptied the farms, and they've a taste for the dead now, so they'll not learn any lesson but the blade." } },
      choices = {
        { text = "They're vermin. I'll keep killing them until they stop coming.", next = "BACK", reply = "Good. That's the only treaty a gnoll understands, and Brill can't afford to offer another.", fx = { align = { light = -1 } } },
        { text = "They're only hungry. The plague took their game too.", next = "BACK", reply = "Hungry or not, they dig up our dead. Pity them if you must, but do it after they're buried.", fx = { align = { light = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Deathguard Burgess, at the Dark Lady's service and Lord Varimathras's. Brill stands because the Deathguard stands, and the Deathguard stands because we prove our loyalty every day, in Scarlet blood." },
        { id = "h_war", when = { questDone = TODO_QUEST("At War With The Scarlet Crusade") },
          text = "Executor Zygand tells me you've already been out killing Scarlet Crusaders, and he was pleased, which he rarely is. The Executor counts heads, though, and I count rings, so I have more work for you." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Proof of Demise") },
          text = "Ten Scarlet Insignia Rings, {class}, taken from ten Crusaders. A zealot's word is worth nothing, so his jewelry will have to speak for him." },
        { id = "h_done", when = { questDone = TODO_QUEST("Proof of Demise") },
          text = "Your rings went down to the Undercity in a sealed box, and I'm told Lord Varimathras looked at each one himself. You've been noticed, which is an honor or a warning, depending entirely on how you go on serving." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "A tauren, all the way from the Warchief's plains to my town hall. I'm told your people honor the living and the dead alike, which must make Tirisfal a very confusing place for you." },
        { id = "h_dd_rothide", tags = { "news" }, when = { killed = { name = "Rot Hide", min = 20 } },
          text = "The Rot Hide gnolls have gone quiet along the north road, and my patrols are coming back with fewer bites in them. Somebody's been thinning the pack, and I'm told it's you." },
      },
      again = {
        { id = "h_again", text = "Something else? Speak up, I've a road to watch." },
        { id = "h_again2", text = "Loyalty never minds a question, so long as it's the right one." },
      },
      choices = {
        { text = "The Scarlets were your own people once. Do you hate them?", next = "bu_scarlet" },
        { text = "What work do you have for me?", next = "quest" },
        { text = "Who is Lord Varimathras?", next = "varim" },
        { text = "What turned the Crusade so hard against the Forsaken?", next = "crusade" },
        { text = "What's it like keeping watch in Brill?", next = "watch" },
        { text = "Did you serve Lordaeron in life, Burgess?", next = "past", when = { race = "Scourge" } },
        { text = "Do the Forsaken hate all the living, Burgess?", next = "xliving", when = { race = { "Tauren", "Orc", "Troll" } } },
        { text = "For the Dark Lady.", next = "END", fx = { affinity = 1, standing = { brill = 1 } } },
        { text = "The Rot Hides fight like starving dogs.", next = "dd_rothide", when = { killed = { name = "Rot Hide", min = 20 } } },
      },
    },

    -- Proof of Demise
    bu_scarlet = {
      lines = {
        { id = "bus_default", narr = "His jaw creaks as he grinds his teeth.", text = "My cousin wears their tabard. I saw him in the fields last month, burning a Forsaken farmer who had been his neighbour in life. He didn't know me. Or he did, and called me a monster anyway. Either way, I hate him for it." },
      },
      choices = {
        { text = "What would you do if you met him again?", next = "bu_sc_cousin" },
        { text = "Why do the Scarlets hate you so?", next = "bu_sc_why" },
        { text = "They'd show you no mercy. Show them none.", next = "bu_sc_none", fx = { align = { light = -1 } } },
        { text = "Some of them are only afraid. Spare those you can.", next = "bu_sc_spare", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    bu_sc_cousin = {
      lines = {
        { id = "busc_default", text = "I've imagined it a hundred times. Sometimes I take his ring. Sometimes I tell him his mother's name and watch his face. I don't know which I'll choose until I'm standing there." },
      },
      choices = {
        { text = "I hope you choose well.", next = "BACK", reply = "So do I. Now, bring me rings, and maybe one day I'll find his among them.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    bu_sc_why = {
      lines = {
        { id = "busw_default", text = "Ask yourself who they're really burning. Every Forsaken is someone's brother, someone's wife, and it's easier to burn a monster than to look at your own grandmother and see what the plague made of her. We are what they fear they'll become." },
      },
      choices = {
        { text = "That's a hard truth.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    bu_sc_none = {
      lines = {
        { id = "busn_default", narr = "He nods sharply.", text = "That's the Dark Lady's way, and it keeps Brill standing. Bring me their rings. Every one is a Scarlet who won't light another pyre." },
      },
      choices = {
        { text = "I'll bring them.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    bu_sc_spare = {
      lines = {
        { id = "busp_default", text = "Only the living would say that. Maybe you're right, about some. The young recruits shake when they see us. But they shake and they still light the torch, and I've buried too many of ours to be generous." },
      },
      choices = {
        { text = "I understand.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    quest = {
      lines = {
        { id = "q_default", text = "Executor Zygand has the fields and I have the proof. Bring me ten Scarlet Insignia Rings from the Crusaders who camp across Tirisfal, and your name will go down to the Undercity with them as one who serves the Dark Lady properly." },
        { id = "q_done", when = { questDone = TODO_QUEST("Proof of Demise") }, text = "You've given me your proof already, and it was well received. The Crusade hasn't run short of rings, though, so if you're in the fields anyway, keep cutting." },
      },
      choices = {
        { text = "Rings, and not heads?", next = "quest_rings" },
        { text = "Where will I find the Crusaders?", next = "quest_where" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    quest_rings = {
      big = true,
      lines = { { id = "qr_default", text = "Heads rot, even for us, and they're awkward to carry down the stairs into the Undercity. A ring bears the Crusade's mark and fits in a box, and they wear them as a promise to their Light, which makes taking them all the sweeter." } },
      choices = {
        { text = "Kill them cleanly. Mocking their faith is beneath us.", next = "BACK", reply = "Beneath us, is it? The Crusade burns our people alive and calls it mercy, and you'd have me spare their feelings. Bring me the rings and keep your scruples to yourself.", fx = { align = { light = 1 } } },
        { text = "Good. Let them see their Light fail them.", next = "BACK", reply = "Exactly that, and I hope they feel it right to the end. Every ring in that box is one fewer prayer going up from the Scarlet Monastery.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    quest_where = {
      lines = { { id = "qw_default", text = "Solliden Farmstead to the west is crawling with them, and their watch posts line the road north toward the Monastery. Start at the farmstead, because the young ones there are careless and their rings come off easily." } },
      choices = {
        { text = "And the Monastery itself?", next = "quest_monastery" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    quest_monastery = {
      lines = { { id = "qm_default", text = "Leave the Monastery for when you're older and harder, because its halls are full of zealots who've done nothing but train and pray for years. The ones at the farmstead will do for now, and there are more than enough of them." } },
      choices = { { text = "The farmstead first, then. Let me ask something else.", next = "BACK" } },
    },

    -- Varimathras
    varim = {
      lines = { { id = "v_default", text = "Lord Varimathras is the Dark Lady's lieutenant, and he sees to it that our war on the Crusade is waged properly. He's no Forsaken, being a demon of the old sort, but he serves her, and that's the only question that matters in Brill." } },
      choices = {
        { text = "A demon, serving the Forsaken? Can he be trusted?", next = "varim_trust" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    varim_trust = {
      big = true,
      lines = { { id = "vt_default", text = "The Dark Lady trusts him, and I trust the Dark Lady, so the question never troubles me for long. Some of the deathguards mutter about it in the Gallows' End, and I write their names down, purely out of habit." } },
      choices = {
        { text = "The Dark Lady's judgment is good enough for me.", next = "BACK", reply = "Loyal to the bone, then, and your name will never turn up in my book. Varimathras serves her, and that is the whole of what we need to know.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'd keep a close eye on any demon, lieutenant or not.", next = "BACK", reply = "Careful, now, because that's the sort of thing the deathguards mutter in the Gallows' End. I'll not write your name down, this once, but I'd keep that opinion quieter.", fx = { affinity = -1, align = { order = -1 } } },
        { text = "You write down their names?", next = "varim_names" },
      },
    },
    varim_names = {
      lines = { { id = "vn_default", text = "Only so I remember who to watch, {class}. In Brill we say our loyalty aloud and often, and the ones who say it quietly get noticed, by me if by nobody else." } },
      choices = {
        { text = "I'll be sure to say it loudly, then.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    -- The Crusade
    crusade = {
      lines = { { id = "c_default", text = "They were Lordaeron's own once: soldiers, priests and farmers' sons who watched the plague take their kin and decided the cure was fire. Now they burn anything that walks without a heartbeat, and they'd burn Brill to its foundations if the Deathguard let them." } },
      choices = {
        { text = "Some of them must have been your neighbors.", next = "crusade_kin" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    crusade_kin = {
      lines = { { id = "ck_default", text = "One of them was my brother-in-law, if the face I saw at Solliden was his, though I didn't stop to ask. He called me an abomination and loosed an arrow at me, and I took his ring, so I'd say the family accounts are settled." } },
      choices = {
        { text = "That's a hard thing to carry, Burgess.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    -- Brill
    watch = {
      lines = { { id = "w_default", text = "Brill is quiet by day and quieter at night, apart from the bats and Gordo the abomination dragging his feet past the tavern. The trouble always comes in from the fields, so I stand by the town hall and watch the road, and I send people like you to do the walking." } },
      choices = {
        { text = "Who else should I know in Brill?", next = "watch_town" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    watch_town = {
      lines = { { id = "wt_default", text = "Magistrate Sevren runs the town, Executor Zygand runs the war, and the apothecaries in the hall run experiments I don't ask about. Renee keeps the Gallows' End, and if you want to know what Brill really thinks, buy a drink there and listen." } },
      choices = { { text = "I'll listen, then. Let me ask about something else.", next = "BACK" } },
    },

    -- Forsaken only
    past = {
      big = true,
      lines = { { id = "p_default", text = "I stood on a wall in Lordaeron's army, though I couldn't tell you which wall or which year, since the plague took that along with my heartbeat. I remember the Dark Lady's voice when she freed me, and I find that's all the past I need." } },
      choices = {
        { text = "She gave us everything. I'll serve her the same way.", next = "BACK", reply = "Then we're of one mind, and you'll find no truer purpose in Lordaeron. Serve her well and the past can rot as it likes.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "I'd rather remember who I was. All of it.", next = "BACK", reply = "All of it? Then I hope you find more pleasant memories than I did. Most of mine ended on a wall with the Scourge coming over it.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    -- The Warchief's people
    xliving = {
      lines = { { id = "xl_default", text = "Only the ones pointing arrows at us, and your people seem to be the exception. I respect the Warchief's bargain with the Dark Lady, and I'll respect you, so long as you bring me rings rather than sermons." } },
      choices = { { text = "Rings, not sermons, then. What else should I know?", next = "BACK" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "That's no question for a deathguard. Ask the Magistrate, or ask Renee, who hears more than he does." } },
  },
}

---------------------------------------------------------------------------
-- Velma Warnam
---------------------------------------------------------------------------
P:NPC {
  key = "velma", id = TODO_NPC("Velma Warnam"), name = "Velma Warnam", title = "Riding Trainer",
  bible = "bibles/brill_folk.md", role = "trainer", tier = "service",
  communities = { "brill" }, temper = { "brisk" }, values = { "practical", "kind" },
  notices = { "mount" },

  impression = {
    first = "She says a dead horse fears nothing, which is exactly the trouble.",
    third = "{name} met Velma Warnam, who teaches riding in Brill.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Sitting straight in the saddle now, I see. The horses have noticed, and they're glad to see you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back in the stables? Mind the hooves, take your lesson, and try not to frighten the beasts this time." },
    { id = "g_default", text = "Watch the hooves. They don't kick, but they don't look where they step either." },
    { id = "g_mounted", when = { mounted = true, metBefore = true }, text = "Sitting straighter than you did, I see. Your horse has noticed, even if you haven't." },
  },

  notice = {
    { id = "n_mounted", cat = "mount", when = { mounted = true },
      text = "Keep your heels down and your will up, and that beast will carry you to Orgrimmar and back without a single complaint." },
  },

  start = "hello",
  nodes = {
    w3_fallen = {
      lines = {
        { id = "w3_fallen_1", text = "Plenty, {class}, and most of them stood up again, which is the advantage of teaching the dead. The worst was a mage who tried to teleport home at a full gallop and arrived in the Undercity without the horse, which carried on to the Bulwark on its own." },
      },
      choices = {
        { text = "Did you get the horse back?", next = "w3_back" },
        { text = "Falling's the first lesson, really.", next = "BACK", reply = "It's the lesson everyone learns whether I teach it or not. I just try to make sure they learn it on soft ground." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w3_back = {
      lines = {
        { id = "w3_back_1", text = "A Deathguard rode it back three days later, very pleased with himself, and Zachariah charged the mage for the inconvenience. The horse stood at the field gate for an hour after, as if it had enjoyed the trip and wanted another." },
      },
      choices = {
        { text = "Perhaps it did. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Velma Warnam. I teach the riding of the dead horses that Zachariah Post sells, which is nothing like riding the live sort, and I'll thank you not to tell me how your uncle did it." },
        { id = "h_ready", when = { minLevel = 40 }, text = "You're seasoned enough to sit a horse now, I think, and the road to the Bulwark is a long walk on dead feet. Shall we begin?" },
        { id = "h_young", when = { maxLevel = 39 }, text = "You're young yet for a saddle, {class}. Come back when you've seen more of the world, and the horses will still be here, since they don't age either." },
      },
      again = {
        { id = "h_again", text = "Something else? The horses can wait. They're very good at it, better than you." },
      },
      choices = {
        { text = "A rider should treat a dead horse as well as a living one.", next = "BACK", reply = "Exactly. They can't feel it, but they know it, in their way, and they'll carry you further for it.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "A dead horse feels nothing. Drive it until its bones crack.", next = "BACK", reply = "Ride like that and you'd walk the rest of the way, and deserve to. I don't teach riders like that.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Teach me to ride.", next = "BUSINESS", when = { minLevel = 40 } },
        { text = "How is a dead horse different?", next = "horses" },
        { text = "Who rides them besides the Forsaken?", next = "others" },
        { text = "What's the first lesson in the saddle?", next = "lesson" },
        { text = "Tell me about Zachariah Post.", next = "zach" },
        { text = "Did you ride before you died, Velma?", next = "xlife", when = { race = "Scourge" } },
        { text = "Will a dead horse even carry one of the living?", next = "xliving", when = { race = { "Orc", "Troll", "Tauren" } } },
        { text = "Has anyone ever fallen off one of your horses?", next = "w3_fallen" },
        { text = "I'll go.", next = "END" },
      },
    },
    horses = {
      lines = { { id = "ho_default", text = "A living horse is frightened of everything and a dead one is frightened of nothing, which sounds better than it is, because it'll walk you straight off a cliff if you let it. You don't steer with kindness, you steer with your will, and the horse always knows which you're using." } },
      choices = {
        { text = "Do they remember being alive?", next = "horses2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    horses2 = {
      lines = { { id = "ho2_default", text = "Sometimes one of them will stop at a field gate and just stand there, as if it's waiting to be let in for the night. I don't push them on when they do, though Zachariah says I'm sentimental and that bones don't remember pasture." } },
      choices = {
        { text = "Let them stand. They've earned that much.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    others = {
      big = true,
      lines = { { id = "o_default", text = "The Forsaken, mostly, and the odd orc or troll who has done enough for the Undercity that the Dark Lady counts them a friend. Some of the living don't care for the smell or the clatter, and I tell them the horse feels the same about them." } },
      choices = {
        { text = "Only the Undercity's proven friends should ride them.", next = "BACK", reply = "Proven friends, aye, and the Dark Lady decides who those are. Still, I'm glad you understand that a skeletal horse isn't just a pony with fewer manners.", fx = { align = { order = 1 } } },
        { text = "A horse is a horse. Sell to anyone with coin.", next = "BACK", reply = "Coin's coin, I'll grant you, but the Dark Lady decides who rides her horses. I'll sell to whoever she says and let the rest grumble.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    lesson = {
      lines = { { id = "le_default", text = "Getting on, which sounds simple until the horse decides it's a statue and you're a fly. You put your foot in the stirrup and your will in the reins at the same moment, and if either one's late, you'll be sitting in the mud of Brill's main road." } },
      choices = {
        { text = "And the second lesson?", next = "lesson2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    lesson2 = {
      lines = { { id = "l2_default", text = "Stopping, which is harder, because a dead horse has no reason to want to. You think of a wall in front of it, a real one you remember, and the beast believes you, and that's why the old soldiers make the best riders." } },
      choices = {
        { text = "Why the old soldiers?", next = "lesson3" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    lesson3 = {
      lines = { { id = "l3_default", text = "Who knows walls better than an old soldier, {class}? They've stood on so many of them. The farmers think of fences and the horse jumps them, which is a lesson of its own, and a muddy one." } },
      choices = {
        { text = "I'll think of a very tall wall.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    zach = {
      lines = { { id = "za_default", text = "Zachariah sells the horses and I teach the riding, and he thinks that makes him the important one. He's a fair dealer and a poor rider, and he'd tell you the first and deny the second." } },
      choices = {
        { text = "Where does he get dead horses?", next = "zach2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    zach2 = {
      lines = { { id = "z2_default", text = "From the same place we all came from, the fields and stables the plague emptied, raised by the Undercity's people and sent up to Brill. I don't ask whose horse each one was, though now and then one of them knows the way to a farm that isn't there anymore." } },
      choices = {
        { text = "That's a sad thing, Velma.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xlife = {
      lines = { { id = "xl_default", text = "Every day, out to the fields north of here, on a grey mare who wouldn't cross running water for love or apples. I don't know what became of her, and I've stopped looking for her face among Zachariah's stock, mostly." } },
      choices = {
        { text = "Some things are better not found.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xliving = {
      lines = { { id = "xv_default", text = "It'll carry you without a complaint, though it won't warm to you, since it doesn't warm to anyone. The trouble is your own beast's nose, because a living horse or wolf smells the grave on these and wants nothing to do with them." } },
      choices = {
        { text = "Then I'll keep my own mount. Something else.", next = "BACK" },
      },
    },
  },

  topics = {
    forsaken = { { id = "tp_forsaken", text = "We rose with nothing, and the Dark Lady gave us back a town, a cause and, in time, a horse apiece for those who earned one. That's more than most kings managed." } },
    lordaeron = { { id = "tp_lordaeron", text = "Lordaeron had the finest horses in the north once, and its knights rode them proudly. I teach their bones now, and I like to think the bones remember the roads." } },
    _none = { { id = "tp_none", text = "Horses I know, and very little else. Ask Zachariah Post, or ask Magistrate Sevren." } },
  },
}

-- Darkcaller Yanka: Hallow's End, the Ruins of Lordaeron and the zeppelin towers.
P:NPC {
  key = "uc_darkcaller_yanka", id = TODO_NPC("Darkcaller Yanka"), name = "Darkcaller Yanka", gender = "female",
  role = "questgiver", tier = "quest",
  communities = { "brill" }, temper = { "grim", "proud" }, values = { "loyal", "ambitious" },
  impression = {
    first = "Darkcaller Yanka wears the black and orange of Hallow's End as if it were a uniform, and she speaks of the Wickerman the way a priest speaks of a cathedral.",
    third = "{name} met Darkcaller Yanka, who calls the Forsaken to the burning of the Wickerman at Hallow's End.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return for Hallow's End! You remember the day we broke the Lich King's chains, {class}, and I honour you for it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back at the Wickerman? Keep well away from it, and from me, until you show you understand what this festival means." },
    { id = "g_default", text = "Hallow's End is upon us, {class}. Tonight the Forsaken remember the day we threw off the Lich King's chains, and the Wickerman burns for it." },
    { id = "g_alliance", when = { faction = "Alliance" }, text = "A living thing from the south, at our festival? Keep well away from the Wickerman, or the guardians will make kindling of you." },
  },
  start = "hello",
  nodes = {
    w3_wands = {
      lines = {
        { id = "w3_wands_1", text = "Hallowed wands, sold by the innkeepers, that turn a friend into a bat or a skeleton or a ghost for a short while. The young ones in the city love them, and I'll admit there's a certain joy in turning a Deathguard into a pirate and watching him try to stay dignified." },
      },
      choices = {
        { text = "A pirate? On Hallow's End?", next = "w3_pirate" },
        { text = "Childish tricks, for a sacred night.", next = "BACK", reply = "Childish, yes. We were robbed of childish things by the plague, though, and if we take a few back on our night, I'll not stop us." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w3_pirate = {
      lines = {
        { id = "w3_pirate_1", text = "Don't ask me, {class}, I only light the fire. Some wandmaker in Booty Bay must have had a sense of humour, and now the Trade Quarter is full of parrots every autumn, and I've stopped trying to explain them to the Dark Lady's guards." },
      },
      choices = {
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    ylife = {
      lines = { { id = "ylife_x", text = "A farmer's wife near Brill, who carved turnip lanterns every autumn and set them on the gate to scare off the spirits. Then I became the spirit. I still carve the lanterns, out of spite more than tradition." } },
      choices = {
        { text = "Do you miss the old festival?", next = "yold" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yold = {
      lines = { { id = "yold_x", text = "Miss it? The old festival was the living hiding from the dead. Ours is the dead laughing back. I like ours better, though I'll admit I miss the smell of the bread." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    ywicker = {
      lines = { { id = "ywicker_x", text = "It's the night we burned our bonds. The Lich King held us, and the Dark Lady broke his grip, and so every year we build him in wicker and set him alight. The Scarlets see it from their walls, and I hope they shiver." } },
      choices = {
        { text = "Some say it mocks the living's holy day.", next = "ymock" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ymock = {
      lines = { { id = "ymock_x", text = "Some say that, aye, mostly priests from Stormwind who never set foot in Tirisfal. Should we keep their festival as they kept it, or make it ours?" } },
      choices = {
        { text = "Make it yours. You paid for it in death.", next = "BACK", reply = "Exactly so. You'll have a good seat at the burning.", fx = { align = { light = -1 } } },
        { text = "Keep some of the old prayers. They meant something.", next = "BACK", reply = "Perhaps. I'll say one for the farmer's wife, if no one's listening.", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ylady = {
      lines = { { id = "ylady_x", text = "She lets it happen, which for the Dark Lady is the same as approval. I've never seen her at the fire, though I've heard she watches the smoke from the Royal Quarter. I'd like to think so." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Darkcaller Yanka, and I keep the rites of Hallow's End for the Dark Lady's people. The humans made this a night of candles and sweets, but for us it is the night we were set free." },
        { id = "yh_human", when = { race = "Human" }, text = "A living human, here for Hallow's End? You've come to the right fire. Mind you don't stand too close." },
      },
      again = { { id = "h_again", text = "The fire won't light itself, and neither will I, so what more of the festival?" }, { id = "h_again2", text = "Say it before the fires are lit, if there is more." } },
      choices = {
        { text = { normal = "What is the Wickerman?", polite = "Would you tell me what the Wickerman is?", blunt = "What's the Wickerman?" }, next = "wicker" },
        { text = "Hallow's End is a human festival.", next = "human" },
        { text = "How can I help with the celebration?", next = "help" },
        { text = "Are you ready for the Wickerman's burning?", next = "ready", when = { questActive = TODO_QUEST("A Time to Build Up") } },
        { text = "Who were you before you died?", next = "ylife" },
        { text = "What does the Wickerman mean to you?", next = "ywicker" },
        { text = "Does the Dark Lady approve of all this?", next = "ylady" },
        { text = "What are those wands everyone's waving tonight?", next = "w3_wands" },
        { text = "I'll come back when the fires burn.", next = "END" },
      },
    },
    wicker = {
      lines = { { id = "w_default", text = "A great figure of wood and straw that stands outside the Undercity, built by Forsaken hands. When we set it alight, every one of us remembers the moment our wills came back to us, and the Scourge's grip burned away." } },
      choices = {
        { text = "Do the Alliance know of it?", next = "alliance" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    alliance = {
      lines = { { id = "a_default", text = "They know, and they send their soldiers from Southshore to douse it with their little buckets. The Wickerman guardians are there to see that they don't, and they do it with great enthusiasm." } },
      choices = {
        { text = "Let them try. They'll learn.", next = "BACK", reply = "Ha, one of us, through and through. I'll tell the guardians to save one for you.", fx = { align = { honor = -1 } } },
        { text = "A festival shouldn't be a battlefield.", next = "BACK", reply = "Then tell that to Southshore, {class}, because we didn't start the custom.", fx = { align = { honor = 1 } } },
      },
    },
    human = {
      lines = { { id = "hu_default", text = "Once, and most of us were human when it was. We have kept what we liked of it and burned the rest, which is how the Forsaken deal with most of what we inherited." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    help = {
      lines = { { id = "he_default", text = "Every flame needs fuel, and every celebration needs hands. Speak to the innkeepers across the Horde's lands; they keep treats for those who carry the season's message, and I've a task or two of my own." } },
      choices = {
        { text = "What sort of task?", next = "task" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    task = {
      lines = { { id = "t_default", text = "The Wickerman must be built up before it can be burned, and the shipments of wood and straw have a way of going astray between here and Brill. Bring me what I ask for, and you will have your place at the fire." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    ready = {
      lines = { { id = "r_default", text = "Nearly, if you have brought what I asked. Once it's built, you'll stand with us when it burns, and you will understand why we celebrate as we do." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },
  topics = {
    hallows_end = { { id = "ytp_he", text = "Hallow's End is ours now. We died for it, after all." } },
    wickerman = { { id = "ytp_wm", text = "The Wickerman burns at Brill. Come and watch, and bring a mask." } },
    _none = { { id = "tp_none", text = "Ask me again after the burning. Tonight I've thought only for the fire." } },
  },
}

-- Deathguard Tor — Dearest Elenia,
P:NPC {
  key = "event_deathguard_tor", id = TODO_NPC("Deathguard Tor"), name = "Deathguard Tor",
  role = "questgiver", tier = "quest",
  impression = {
    first = "A wax seal bears the print of a bare knuckle.",
    third = "{name} spoke with Deathguard Tor.",
  },
  greetings = {
    { id = "g_first", text = "I've watched three zeppelins come and go since I finished this letter to Elenia." },
    { id = "g_back", when = { metBefore = true }, text = "Have you been to the bank since we spoke?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I've watched three zeppelins come and go since I finished this letter to Elenia. Take it before I lose my nerve." },
        { id = "h_return", when = { metBefore = true }, text = "I can hear another zeppelin overhead. I hope you've better news than the last one brought." },
      },
      again = { { id = "h_again", text = "We can speak freely here." }, { id = "h_more", text = "Did I forget something?" } },
      choices = {
        { text = "What's in it?", next = "detail" },
        { text = "Will she know the seal?", next = "place" },
        { text = "Where do I find her?", next = "story" },
        { text = "Do you expect an answer?", next = "closer", when = { questActive = TODO_QUEST("Dearest Elenia,") } },
        { text = "I'll leave you to it.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "An invitation to walk through Brill with me when my watch ends. I've managed to make it sound quite pleasant." } },
      choices = {
        { text = "Is Brill pleasant these days?", next = "more" },
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "She'll know the hand. She once spent half an hour fitting that knuckle back into place." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Near the bank in the Undercity. Try not to let the envelope get damp on the way down." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "There's a patch of moonlight by the inn where you can almost see the old road." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll leave you to it.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "If she comes, I'll be at the foot of the tower. If she doesn't, I'm posted there anyway." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll leave you to it.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I haven't given it a moment's thought today." } } },
}

-- Elder Graveborn — Graveborn the Elder
P:NPC {
  key = "road_elder_graveborn", id = TODO_NPC("Elder Graveborn"), name = "Elder Graveborn",
  role = "elder", tier = "quest",
  impression = {
    first = "The spirit brushes pine needles off a stone.",
    third = "{name} paid respects to Elder Graveborn.",
  },
  greetings = {
    { id = "g_first", text = "When you pass through Brill, look at the little paths between the graves." },
    { id = "g_back", when = { metBefore = true }, text = "Aye, I know that step. Come closer to the light." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "When you pass through Brill, look at the little paths between the graves. Each one began with someone coming back." },
        { id = "h_return", when = { metBefore = true }, text = "The needles have fallen across the carving again. Help me brush them away." },
      },
      again = { { id = "h_again", text = "An old stone has a tale or two left in it." }, { id = "h_more", text = "Ask away while the lanterns burn." } },
      choices = {
        { text = "Have you a grave here?", next = "detail" },
        { text = "May I bring a friend to meet you?", next = "place" },
        { text = "Do you mind strangers visiting?", next = "story" },
        { text = "Did you hear me coming?", next = "closer", when = { class = "ROGUE" } },
        { text = "I'll remember you, Elder.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "No, but a stone needn't bear my name for me to keep it clear. This one has a lovely bit of carving." } },
      choices = {
        { text = "What does it show?", next = "more" },
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Gladly. A friend may tell the tale very differently when you get home, and then you will remember twice as much." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "The last stranger who stopped here knew a song I had forgotten. I am always glad of strangers now." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "A pair of hands passing a loaf between them. I should like to know which was the baker." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll remember you, Elder.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "The stones gave you away, child. They know the weight of even the lightest foot." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll remember you, Elder.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Even a long life leaves a few mysteries." } } },
}
