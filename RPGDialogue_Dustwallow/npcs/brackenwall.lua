-- Brackenwall Village: the Horde's camp in Dustwallow Marsh. Voice: bibles/dustwallow.md
local P = RPGDialogueAPI:Pack("rpgd.dustwallow")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "krog", id = TODO_NPC("Krog"), name = "Krog",
  bible = "bibles/dustwallow.md", role = "soldier", tier = "major",
  communities = { "brackenwall" }, temper = { "blunt" }, values = { "loyal", "dutiful" },
  likesTone = "blunt", race = "Orc",
  notices = { "race", "kit", "lock_shards", "lock_steed" },

  impression = {
    first = "Someone made a liar of his Warchief, and he takes it personally.",
    third = "{name} met Krog, the orc who commands Brackenwall Village and investigates the burning of the Shady Rest Inn.",
  },

  greetings = {
    { id = "g_boss", text = "You're here because the Warchief wants answers, and so do I, so talk plainly, the way an orc should." },
    { id = "g_back", when = { metBefore = true }, text = "Back, good. What did you find, and is there blood on it?" },
    { id = "g_away", when = { away = 14 }, text = "You've been gone {away}, and the marsh hasn't gotten any quieter while you were away. Tell me you found something worth the wait." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You're stronger than when I first sent you out, and that's good, because what I need from you now is harder, and the Horde honors those who carry the hard things." },
    { id = "g_word_threat", when = { word = "intimidated" }, text = "I hear you scared someone in camp half to death, and I don't care unless it gets back to Theramore. Keep your fists for the people I point you at." },
    { id = "g_word_deceived", when = { word = "deceived" }, text = "Word is you talked circles around somebody in the camp and they believed every word, which is a useful skill, so long as you never try it on me." },
  },

  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren, good. You'll know the difference between your people and the Grimtotem who'd shame them." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Something chewed on you, so get patched; I need you on your feet." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 5 } },
      text = "That bag of yours clinks like a cutthroat's purse, and it's colder than the marsh water. Whatever souls you've got in there, keep them out of sight of Theramore's men, because they'll call them evidence." },
    { id = "n_lock_steed", cat = "lock_steed", when = { class = "WARLOCK", aura = { 5784, 23161 } },
      text = "You rode a burning horse into Brackenwall, warlock, through the reeds where Theramore's scouts watch. Proudmoore's men are looking for any proof the Horde fired that inn, so walk it in next time, or leave it in the swamp." },
  },

  start = "hello",
  nodes = {
    op_jaina = {
      lines = {
        { id = "opj_q", text = "The Warchief trusts the human woman in Theramore. Krog trusts the Warchief. But you've seen her, so tell Krog: what is she?" },
      },
      choices = {
        { text = "She's honest. She wants peace as much as Thrall does.", next = "op_jaina_r1", fx = { affinity = 1, align = { honor = 1 }, opinion = { jaina = "trust" } } },
        { text = "She's a human. She'll turn on the Horde the moment it suits her.", next = "op_jaina_r2", fx = { align = { honor = -1 }, trait = { skeptical = 1 }, opinion = { jaina = "distrust" } } },
        { text = "She fought beside Thrall at Mount Hyjal. That earns respect.", next = "op_jaina_r3", fx = { affinity = 2, opinion = { jaina = "respect" } } },
        { text = "I've barely spoken to her, Krog.", next = "BACK" },
      },
    },
    op_jaina_r1 = {
      lines = {
        { id = "op_jaina_r1", text = "Then Krog will keep the line, and the one who burned that inn will answer to us both." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    op_jaina_r2 = {
      lines = {
        { id = "op_jaina_r2", text = "Maybe. Krog watches the island every day. But the Warchief gave his word, and Krog does not break it on a maybe." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    op_jaina_r3 = {
      lines = {
        { id = "op_jaina_r3", text = "Hyjal, yes. She threw fire at the demons and not at the Horde, and the Warchief remembers it, so Krog remembers it too." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xpt_krog = {
      big = true,
      lines = { { id = "xpt_krog_default", text = "The truth is that the Shady Rest burned and both sides are blaming the other, and the Warchief's peace is only as strong as the next rumor. A war band like yours could ask hard questions on either side of the marsh, so long as you don't start the war I'm trying to stop." } },
      choices = {
        { text = "We'll keep the peace, Krog. Thrall gave his word.", next = "BACK", reply = "Good, that's the answer I need from every band that passes through here. Ask your questions, and bring the answers to me before you bring them to anyone else.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "If the humans did it, we strike first and ask later.", next = "BACK", reply = "And then the Warchief's peace burns faster than that inn did. Strike first here, and you'll answer to me before you answer to Theramore.", fx = { align = { honor = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "No. They'd see one of the dead wearing their Light and decide you stole it, and the peace is thin enough without that. Keep to the Horde's side of the marsh until I find who burned that inn." } },
      choices = {
        { text = "I'll keep to our side. The Warchief's peace matters.", next = "BACK", reply = "Good, that's one less fire for me to put out. I'll send word when I know who did this.", fx = { align = { order = 1 } } },
        { text = "Let them think what they like. I won't hide.", next = "BACK", reply = "Then don't hide, but don't wander either, because I can't defend you on their side of the marsh. A dead paladin on their road would start the war for them.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "If Thrall ordered it I'd march, and I'd do it well, but he hasn't, and I won't let some inn-burner give the order in his place. A warrior who swings at whoever he's told to hate is just a weapon in someone else's hand." } },
      choices = {
        { text = "The Warchief's word is the line. I hold it.", next = "BACK", reply = "The kind of grunt I want in this camp. Hold it, and let the inn-burner sweat.", fx = { align = { order = 1 } } },
        { text = "If Theramore spills orc blood, I won't wait for orders.", next = "BACK", reply = "If they do, you'll have orders soon enough, and I'll give them myself. Until then, the Warchief's word is the only one that matters here.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Hoofprints, heavy ones, among the boot marks, and they lead off toward the hills rather than toward Brackenwall. I'm no tracker, but I know an orc's tread when I see one, and none of those were ours." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Hoofprints, heavy ones, among the boot marks, and they lead off toward the hills rather than toward Brackenwall. I'm no tracker, but I know an orc's tread when I see one, and none of those were ours. Put {pet} on the scent near the inn, because a beast's nose doesn't care whose story is convenient." },
      },
      choices = {
        { text = "I'll follow that trail wherever it leads, even into the Horde.", next = "BACK", reply = "Good, that's the honest answer, and the hard one. If it leads into the Horde, I'll want to know before anyone else does.", fx = { align = { honor = 1 } } },
        { text = "The trail leads where Brackenwall needs it to lead.", next = "BACK", reply = "Brackenwall needs the truth, hunter, not a trail that suits us. Follow it where it really goes, or don't follow it at all.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "I think they wear her name like a stolen cloak. You'd know better than an orc whether the earth still answers them, but I know a traitor when I see one." } },
      choices = {
        { text = "They should face judgment before their own elders.", next = "BACK", reply = "Their elders would welcome that, I think, and so would Cairne. Bring them back alive if you can, and let the tauren decide.", fx = { align = { order = 1 } } },
        { text = "Elders talk too much. Let the marsh have them.", next = "BACK", reply = "The marsh would have them quickly enough, I'll grant you. But the tauren will want to know what happened, so leave someone alive to tell it.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Near the burned inn, where somebody left Horde weapons lying about a little too neatly. Real orcs don't leave their axes behind, so whoever did this wanted them found, and I want to know who carried them there." } },
      choices = {
        { text = "I'll find the liar and let the Warchief judge him.", next = "BACK", reply = "Good, Thrall will want to see his face. Bring him to me, and I'll send him north in chains.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll find the liar and deal with him myself.", next = "BACK", reply = "I'll not weep for him, but I'd rather the Warchief had his say first. Bring me his name, at least, before you settle anything.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else, Krog.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "One glimpse is all it would take. Theramore already believes we burned that inn, and something from the Nether loping past their sentries would be all the proof they need. Lady Proudmoore holds her people back, but even she cannot hold them forever if we hand them a reason." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Look at the road, then at your demon. Theramore already believes we burned that inn, and that thing in plain sight would be all the proof they need. Lady Proudmoore holds her people back, but not forever, so send it away before a scout sees it from the trees." },
      },
      choices = {
        { text = "You're right. I'll keep what serves me close until this is settled.", next = "BACK", reply = "Good, that's the sense I need from everyone in this camp. When this is over, you can let them stretch their legs.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let the humans see what the Horde can call. Fear keeps peace.", next = "BACK", reply = "Fear keeps nothing but grudges, and grudges keep nothing but war. Keep your servants close, or I'll keep you close instead.", fx = { align = { order = -1 } } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Not if I can help it. But the Grimtotem want a war, and some of the grunts here want one too, because they never stopped fighting in their heads, so I need someone in Brackenwall who can calm them as well as heal them." } },
      choices = {
        { text = "I'll calm them. The Warchief's peace is worth keeping.", next = "BACK", reply = "Good, they need it more than they'll ever admit. Start with the old ones, they remember the camps.", fx = { align = { honor = 1 } } },
        { text = "Let them have their anger. The humans earned it.", next = "BACK", reply = "Earned it or not, their anger won't hold the line if the Grimtotem start a war. Calm them, priest, for the Horde's sake if not for theirs.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Fear is the wrong word. Their Lady could have burned Brackenwall to the mud any night she liked, and she hasn't, which tells me more about her than any treaty. Still, I'd like to know what Archmage Tervosh keeps in that tower of his." } },
      choices = {
        { text = "I'll respect their peace. They've kept their word.", next = "BACK", reply = "They have, and I'll keep mine as long as they keep theirs. That's one worry I can cross off, at least.", fx = { align = { honor = 1 } } },
        { text = "I'll find out what's in that tower, quietly.", next = "BACK", reply = "Quietly, then, and don't get caught, or Tervosh will have something new in that tower. Tell me what you find.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xcl_ony = {
      big = true,
      lines = {
        { id = "xcl_ony_default", text = "Then the Warchief will hear of it, and he'll be glad, because that dragon cost the Horde more grunts in this marsh than the humans ever did. Rexxar always said she was more than she looked, and I never doubted him, but I never got close enough to find out." },
      },
      choices = {
        { text = "The grunts who fell to her earned this victory too.", next = "BACK", reply = "They did, and I'll see their names carried to Orgrimmar with the news. Thank you for remembering them, I won't forget it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I didn't do it for the Horde. I did it for her hoard.", next = "BACK", reply = "Ha! Honest, at least, and the grunts will cheer you either way. Keep your gold, and I'll keep the credit for the Horde.", fx = { align = { honor = -1 } } },
        { text = "Will Thrall hang her head in Orgrimmar?", next = "xcl_ony2" },
      },
    },
    xcl_ony2 = {
      lines = { { id = "xcl_ony2_default", text = "He might, and I'd walk all the way to Durotar to see it. The old Horde chained dragons once, and Thrall doesn't like to be reminded of it, but a black one who hunted his people is a different story." } },
      choices = {
        { text = "Then I'll look for it on the gate, Krog.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_pt_krog", tags = { "news" }, when = { party = { size = 4 }, faction = "Horde" },
          text = "A full war band, walking into Brackenwall like you own it. Good, because if the Theramore humans are lying about that inn, we may need every one of you." },
        { id = "h_cl_ony", tags = { "news" }, when = { cleared = "Onyxia's Lair", faction = "Horde" }, text = "The grunts say you went into the dragon's cave in the Wyrmbog and came out with her dead. Good, because Onyxia's whelps have been raiding our patrols since before Brackenwall had a wall." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" },
          text = "A warrior. Good, because if this turns to blood with Theramore I want axes I can count on, though I'd rather it never came to that." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" },
          text = "A hunter. You read tracks, so go read the ones around the Shady Rest, and tell me what Theramore's soldiers missed." },
        { id = "h_default", key = true,
          text = "Krog. The Warchief ordered the Horde to leave Theramore's humans in peace, and now a human inn has burned with our name on it. Thrall gave us back our honor after the camps, and I'll find who tried to make a liar of him." },
        { id = "h_command", when = { any = { { questActive = TODO_QUEST("Warchief's Command: Dustwallow Marsh!") }, { questActive = TODO_QUEST("Flight to Brackenwall") } } },
          text = "The Warchief sent you, so you know what's at stake: a peace he worked for, burning on a road in the fog." },
        { id = "h_ruins", tags = { "news" }, when = { questActive = TODO_QUEST("Inspecting the Ruins") },
          text = "Go to the burned inn, and see what's there, not what the humans say is there." },
        { id = "h_hoofprints", tags = { "news" }, when = { questActive = TODO_QUEST("Suspicious Hoofprints") },
          text = "Hoofprints in the mud by the inn? Quilboar, maybe, or centaur out of the Barrens; either would do a thing like that. I'll send Kagoro, our best tracker, to follow them and see where they lead." },
        { id = "h_badge", when = { questActive = TODO_QUEST("Lieutenant Paval Reethe") },
          text = "A Theramore badge in the ashes, with a name on it. Now that is interesting, and I want to know what a human lieutenant was doing in an inn that burned." },
        { id = "h_shield", when = { questActive = TODO_QUEST("The Black Shield") },
          text = "A plain iron shield hung over a human fireplace? Even humans don't decorate like that, so somebody put it there on purpose, as a warning or a threat." },
        { id = "h_return", when = { questActive = TODO_QUEST("Return to Krog") },
          text = "Mosarn's best customers are the Grimtotem, is that what he said? Then he's helped us more than he knows, and we have our first suspects." },
        { id = "h_plot", when = { questActive = TODO_QUEST("The Grimtotem Plot") },
          text = "Grimtotem: tauren who want a war and want the Horde to pay for it. The Warchief will hear of this." },
        { id = "h_justice", when = { questActive = TODO_QUEST("Justice Dispensed") },
          text = "It's done. Whoever wanted war wanted it badly, and they'll have to want it from somewhere else now." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID" },
          text = "A tauren druid in Brackenwall, good. You'll know better than I do what the Earth Mother makes of tauren who'd start a war in her name." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "A rogue. Good, because the truth about that inn won't be found by shouting at the gates of Theramore, and you know how to listen where others stomp." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "Thrall forgives the old ways in those who serve him well, and I can smell you've kept some of them. I'll do the same, but keep anything you've called away from the human road while the inn still smokes." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde. Good, because if this turns ugly with Theramore there'll be wounded on both sides of the marsh, and I want you on this side of it." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "A mage of the Horde. Theramore's full of your kind, wearing blue and doing the Lady's bidding, and I'd like someone on our side who knows what they're capable of." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Grimtotem", min = 20 } }, text = "Word is the Grimtotem in the marsh are a good deal fewer than they were, and they're not happy about it. Neither am I, though only because I'd have liked to watch." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin. The humans of Theramore have paladins too, and they'd look at you and see something worse than an orc." },
        { id = "h_dd_spies", tags = { "news" }, when = { questDone = TODO_QUEST("Theramore Spies") }, text = "Nazeer says you cleared out the Theramore spies on the islands. Good work, but I'd rather the humans never hear whose hands did it." },
      },
      again = {
        { id = "h_again", text = "Speak, and make it useful." },
        { id = "h_again2", text = "I'm listening, and the marsh isn't." },
      },
      choices = {
        { text = "What do you make of Mok'Morokk?", next = "kr_mok" },
        { text = "Do the Grimtotem shame the Earth Mother, Krog?", next = "druid_q", when = { class = "DRUID" } },
        { text = "Why do you care about a human inn?", next = "why" },
        { text = "I know little enough about this burning.", next = "inn" },
        { text = "Who is Paval Reethe?", next = "reethe", when = { any = { { questActive = TODO_QUEST("Lieutenant Paval Reethe") }, { questDone = TODO_QUEST("Lieutenant Paval Reethe") } } } },
        { text = "Brackenwall looks more ogre than orc to me.", next = "village" },
        { text = "If tauren did this, they're no kin of mine.", next = "tauren", when = { race = "Tauren" } },
        { text = "Nazeer says the peace is only on paper.", next = "nazeer", when = { heardLine = "nazeer.h_default" } },
        { text = "Reethe's dead. Theramore soldiers killed him.", next = "reethe_dead", when = { questDone = TODO_QUEST("Questioning Reethe") } },
        { text = "Thrall's peace with the humans sits badly with me.", next = "x_orc", when = { race = "Orc" } },
        { text = "The spirits of this marsh are angry, Krog.", next = "x_shaman", when = { class = "SHAMAN" } },
        { text = "The Forsaken would gladly see Theramore burn.", next = "x_forsaken", when = { race = "Scourge" } },
        { text = "Do you expect the fighting to start again, Krog?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "You must fear Theramore's mages, Krog.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Onyxia is dead, Krog. Her lair is empty.", next = "xcl_ony", when = { cleared = "Onyxia's Lair", faction = "Horde" } },
        { text = "We fight together, Krog. Point us at the truth.", next = "xpt_krog", when = { party = { size = 4 }, faction = "Horde" } },
        { text = "I'll find the truth.", next = "END", reply = "Good. Come back with it, and come back before Theramore does, and Brackenwall will owe you a drink.", fx = { affinity = 2, align = { honor = 1 }, standing = { brackenwall = 1 } } },
        { text = "Where would you have me look for the truth, Krog?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Why keep what I call off the road, Krog?", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Would you march on Theramore if the Warchief ordered it, Krog?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "You'll have read the tracks near the Shady Rest, Krog.", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Would Theramore's humans trust a Forsaken paladin, Krog?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "You'd keep the spies quiet, Krog? They were spying on us.", next = "dd_spies", when = { questDone = TODO_QUEST("Theramore Spies") } },
        { text = "Blame it on the humans and save us the trouble.", next = "END", reply = "Then the war will save us the trouble of living, too. Get out of my camp until you're ready to do the job properly.", fx = { affinity = -1, align = { honor = -1 } } },
      },
    },
    kr_mok = {
      lines = {
        { id = "krm_default", narr = "Krog glances toward the ogre's hut and lowers his voice.", text = "He was chief of the Stonemaul until the black dragon drove them out of their own land. Now he sits in our village, eats our grain, and tells my grunts he could rule this swamp better than the Warchief. I have heard it. So has he, that I have heard it." },
      },
      choices = {
        { text = "Why let him stay?", next = "kr_mok_stay" },
        { text = "Is he dangerous?", next = "kr_mok_danger" },
        { text = "A chief who lost his clan has no claim. Send him off.", next = "kr_mok_off", fx = { align = { honor = -1 } } },
        { text = "He lost everything. Give him a chance to earn respect.", next = "kr_mok_chance", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    kr_mok_stay = {
      lines = {
        { id = "krms_default", text = "Count the Stonemaul who lived through it. They follow him, and with Theramore across the water the Horde needs every axe in this marsh. An ogre at your back is better than an ogre in the reeds. Most days." },
      },
      choices = {
        { text = "Most days?", next = "BACK", reply = "On the other days I sleep with my axe. Go on, now.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    kr_mok_danger = {
      lines = {
        { id = "krmd_default", text = "Only to himself, and to anyone fool enough to lend him coin. He is proud and he is bitter, but he is not stupid. He knows the Horde is the only roof he has left." },
      },
      choices = {
        { text = "Pride and bitterness make a poor mix.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    kr_mok_off = {
      lines = {
        { id = "krmo_default", narr = "He shakes his head slowly.", text = "Thrall was a slave with no clan at all when the Frostwolves took him in. I will not turn away a chief who lost his. That is not the Horde I serve, whatever the old Horde would have done." },
      },
      choices = {
        { text = "Fair point, Krog.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    kr_mok_chance = {
      lines = {
        { id = "krmc_default", text = "That is what I am giving him. Every day he does not stir up trouble is a day he earns a little more. If he ever leads the Stonemaul against the black dragon's brood, I will drink to him myself." },
      },
      choices = {
        { text = "I'd like to see that.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    dd_spies = {
      big = true,
      lines = {
        { id = "dd_spies_1", text = "Of course they were spying. Theramore watches us and we watch Theramore, and that's how two old enemies keep a peace without trusting each other. But dead spies make angry captains, and an angry captain in Theramore is one step from a war the Warchief doesn't want." },
      },
      choices = {
        { text = "They watched us first. They got what they asked for.", next = "BACK", reply = "Maybe so, and Nazeer would say the same. Just don't brag about it in a Theramore tavern, or you'll be the spark I've spent all year putting out.", fx = { align = { order = -1 } } },
        { text = "You're right. Quiet keeps the peace. I'll say nothing.", next = "BACK", reply = "Good. Thrall's peace is held together by people who know when to keep their mouths shut, and you're one of them now.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let's speak of something else, Krog.", next = "BACK" },
      },
    },

    why = {
      big = true,
      lines = {
        { id = "w_default", text = "I don't care about the inn. I care that the Warchief gave an order and someone spat on it, and that I don't forgive." },
      },
      choices = {
        { text = "His word matters that much?", next = "why_word" },
        { text = "That's fair.", next = "BACK", fx = { affinity = 2, trait = { stern = 1 }, learn = { "grimtotem" } } },
      },
    },
    why_word = {
      lines = {
        { id = "ww_default", text = "His word is the only wall between this marsh and another war. The humans keep to their island and we keep to ours, as long as nobody crosses the line, and someone just set fire to the line." },
      },
      choices = {
        { text = "What do you make of Lady Proudmoore?", next = "op_jaina" },
        { text = "I have another question for you.", next = "BACK", fx = { opinion = { peace = "for" } } },
      },
    },

    inn = {
      lines = {
        { id = "i_default", text = "The humans built an inn called the Shady Rest on the edge of the Barrens, and weeks ago it burned to the ground. It wasn't only the building, either; the owner's woman and his pup died in it, and that's bad business for everyone." },
      },
      choices = {
        { text = "The burners must have left something behind at the ruins.", next = "inn_clues" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    inn_clues = {
      lines = {
        { id = "ic_default", text = "Rows of hoofprints running off into the mud, a Theramore badge under the rubble, and a blackened iron shield fixed to the chimney. Each one points somewhere different, which is exactly how I'd lay it out if I wanted to start a fight." },
      },
      choices = {
        { text = "Who do you suspect?", next = "inn_suspects" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    inn_suspects = {
      lines = {
        { id = "is_default", text = "Everyone, until I don't. Quilboar and centaur leave hoofprints, a human lieutenant left his badge, and a shield doesn't hang itself, so I'll follow every trail to its end." },
        { id = "is_grimtotem", when = { questDone = TODO_QUEST("Return to Krog") },
          text = "The Grimtotem, now, since Mosarn told us they buy his shields by the cartload. Tauren with a grudge against the Horde's peace would burn a human inn and let us take the blame." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },

    reethe = {
      lines = {
        { id = "r_default", text = "A human lieutenant from Theramore who deserted his fellows and now hides in the woods, pathetic even for his kind. Some here think he's been stealing from our supplies, so I've sent Ogron to track him down." },
      },
      choices = {
        { text = "Ogron? The ogre?", next = "reethe_ogron" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    reethe_ogron = {
      lines = {
        { id = "ro_default", text = "One of the Stonemaul, and a better tracker than he looks. He's quiet for an ogre, and he only bashes a skull when the skull's owner won't talk." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },

    village = {
      lines = {
        { id = "v_default", text = "It's the Stonemaul ogres' village, and the Horde stands with them. The humans claimed a good piece of this marsh, and the Stonemaul, with our help, have pushed them back." },
      },
      choices = {
        { text = "Orcs and ogres, side by side?", next = "village_ogres" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    village_ogres = {
      lines = {
        { id = "vo_default", text = "The Stonemaul fight like ogres and keep their word like orcs, which is more than I can say for some orcs. Black dragons drove them out of their old village in the south, and they've no love for anything that flies." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },

    tauren = {
      lines = {
        { id = "t_default", text = "I believe you, and I'll say so to anyone who asks. If tauren did this, they did it to shame the Earth Mother's people as much as to shame the Warchief, so you've as much reason as I do to find them." },
      },
      choices = {
        { text = "Then I'll find them.", next = "BACK", reply = "Good, then we'll find them together. Bring me what you learn, and I'll make sure Cairne hears it too.", fx = { affinity = 3, align = { honor = 1 }, learn = { "grimtotem" } } },
        { text = "I'll not spill tauren blood for the Warchief's peace.", next = "BACK", reply = "Then don't, and I'll not ask it of you. But find them all the same, so their own people can judge them.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    nazeer = {
      lines = {
        { id = "nz_default", text = "Nazeer would say that; it's his job to expect a knife behind every smile. Mine is to make sure the knife isn't ours." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    reethe_dead = {
      lines = {
        { id = "rd_default", text = "Killed by his own people before he could tell you anything, so someone in Theramore wanted him quiet more than they wanted him punished. That's another thread snapped, and another reason to pull harder on the next one." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 1 } } },
    },
    x_orc = {
      lines = {
        { id = "xo_default", text = "It sits badly with plenty of us, but the Warchief gave his word, and his word holds whether we like the taste of it or not. Whoever burned that inn wanted us to forget his word and remember the old hate, and I won't give them the satisfaction." },
        { id = "xo_grunt", when = { origin = "orc_razor_hill_grunt" }, text = "You stood the line at Razor Hill, so you know an order isn't there to be liked. This one says leave the humans be, and someone in this marsh broke it." },
      },
      choices = {
        { text = "The Warchief's word holds. So will I.", next = "BACK", reply = "Good, then we hold it together. The inn-burner will choke on it before I let him win.", fx = { affinity = 2, align = { order = 1 }, standing = { brackenwall = 1 } } },
        { text = "Humans broke the peace before. They'll do it again.", next = "BACK", reply = "Some did, and some will again, I don't doubt it. But this time, whoever burned that inn wants us to believe it, and that's enough to make me doubt.", fx = { affinity = -1, align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    x_shaman = {
      lines = {
        { id = "xs_default", text = "Angry at us, or at the humans? Don't tell me, I've got enough people guessing already. If the spirits want to name whoever set that fire, they can say it plainly, and until then I'll trust hoofprints over omens." },
      },
      choices = {
        { text = "The spirits don't take sides in your hunt.", next = "BACK", fx = { trait = { skeptical = 1 } } },
        { text = "Then I'll look at the hoofprints.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_forsaken = {
      lines = {
        { id = "xf_default", text = "Then the Forsaken can keep that wish to themselves while they're in my marsh. The Warchief made his peace with Lady Proudmoore, and the Banshee Queen can make what deals she likes up north, but down here his word is the only one that counts." },
      },
      choices = {
        { text = "The Warchief's word is enough for me.", next = "BACK", reply = "Good, keep it that way while you're here. The marsh has enough trouble without the Forsaken adding theirs.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The living make treaties. The dead remember.", next = "BACK", reply = "They do, and so do I, but I remember the Warchief's word too. Keep it here, and we'll talk about the dead somewhere else.", fx = { affinity = -1, align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "Hm. I don't hear much praise in this swamp, and I didn't think I wanted any, but that was well said. You see clearly." },
        { id = "s2", text = "You honor me, and you do it without groveling, which I respect. The Warchief chose well if you are the kind he sends." },
      },
      fail = {
        { id = "f1", text = "Save your soft words for the ogres, who are easy to please. An orc shows respect with deeds, and I have seen none from you yet." },
        { id = "f2", text = "I am not a goblin to be buttered before a bargain. Say what you want, plainly, or leave my watch." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! You have tusks, whether I can see them or not. I would rather be challenged by a bold tongue than bowed to by a coward, so I'll let that one stand." },
        { id = "s2", text = "You've got nerve, speaking to me like that in a village full of ogres who answer to me. Good, because I need people with nerve in this marsh." },
      },
      fail = {
        { id = "f1", text = "Watch your mouth. I answer to the Warchief, and I won't be mocked by someone who has done nothing for the Horde in my sight." },
        { id = "f2", text = "In the old days an orc would have answered that with an axe. I am more patient than that, but not by much." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "You don't back down, and I can respect that. I've no wish to spill Horde blood in Brackenwall over this, so I'll hear what you want." },
        { id = "s2", text = "Hm. There is real strength behind that, and I'm not too proud to see it. You have my attention, so use it." },
      },
      fail = {
        { id = "f1", narr = "He steps close enough that you can smell the marsh on his armor.", text = "I have fought humans, demons and worse, and I did not blink then. If you want to test me, draw your weapon and we will settle it the honest way." },
        { id = "f2", text = "You growl like a pup. Every ogre in this village obeys me, so think about what your threat is worth here." },
      },
    },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "I think you do your work and keep your mouth shut about it, {class}, and that's what a soldier is. Brackenwall's got room for you any time." },
      { id = "rg_2", when = { fondness = "earned" }, text = "You helped me get to the bottom of that business at Shady Rest when nobody else would. I don't forget who stood with the Warchief's name." },
      { id = "rg_3", when = { fondness = "tone" }, text = "You speak straight and you don't waste my time. In this swamp, that's the only kind of talk I trust." },
      { id = "rg_al", when = { alignment = { axis = "honor", min = 30 } }, text = "You keep your word, and that matters here more than anywhere. Somebody tried to make a liar of the Warchief in this marsh, and you're the opposite of them." },
    },
    confide = {
      { id = "cf_1", text = "I don't believe Jaina had anything to do with Shady Rest, whatever my grunts say. Somebody wants us at each other's throats, and I mean to find out who." },
      { id = "cf_2", text = "Brackenwall's got fewer grunts than it ought to, because Orgrimmar keeps forgetting we're here. If Theramore marched tomorrow, we'd hold a day, maybe two." },
    },
    trust = {
      { id = "tr_1", text = "Trust the scouts who come back muddy. The ones who come back clean haven't been anywhere worth going." },
      { id = "tr_2", text = "Trust the Warchief and his word, even out here. Don't trust anyone in a Theramore tabard who won't look you in the eye, and don't trust a deserter of any colour." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the black dragons coming out of the Wyrmbog to the south. They come further every month, and something big is feeding them in there." },
      { id = "wo_2", text = "The Bloodfen raptors hunt in packs and come out of the reeds without a sound. Keep your back to solid ground and your eyes on the water." },
    },
    worries = {
      { id = "wy_1", text = "I worry somebody will start a war in this marsh, and the Warchief will have to finish it. Shady Rest was a match, {name}, and this swamp is full of dry tinder." },
      { id = "wy_2", text = "Those black dragons are getting bolder, and whatever's feeding them in the Wyrmbog isn't a beast. If it turns its eye on Brackenwall, we'll need more than axes." },
    },
    hopes = {
      { id = "hp_1", text = "I hope to find whoever burned Shady Rest and drag them to the Warchief in chains. Then nobody can say the Horde broke the peace." },
      { id = "hp_2", text = "I'd like to see Brackenwall become a real village one day, with families and fires instead of just grunts and mud. A man can hope." },
    },
    favor = {
      { id = "fv_1", text = "Go into the marsh north of here and find those Theramore deserters, and get the truth out of them about Shady Rest. That's worth more than any trophy." },
      { id = "fv_2", text = "If you pass through Orgrimmar, remind them we're still out here. A word from you might get me more grunts." },
    },
    friendship = {
      { id = "fr_1", text = "Aye, you're a friend. You've stood in the mud with me, and out here that's what counts." },
  confides = {
    { id = "cnf_1", text = "The Theramore deserters camp in the marsh north of Brackenwall, near the old ruins, and they post a lookout on the highest stone." },
    { id = "cnf_2", text = "The black dragonkin in the Wyrmbog gather near a cave at the southern end of the marsh, and whatever feeds them goes in and out of there." },
    { id = "cnf_3", text = "Theramore soldiers patrol the road past Brackenwall every few days, and their sergeant is a fair one who'll talk to an orc if nobody's watching." },
  },
      { id = "fr_2", when = { fondness = { best = "earned" } }, text = "You helped me clear the Warchief's name when it mattered, and I don't forget that. I'd trust you at my back in the Wyrmbog." },
    },
    never_told = {
      { id = "nt_1", text = "When I first heard about Shady Rest, I wanted war. I was ready to march on Theramore that night, and only the Warchief's orders stopped me." },
      { id = "nt_2", text = "Some nights I wonder if the Warchief sent me here because I'm useful or because I'm out of the way. I've never asked him, because I'm afraid of the answer." },
    },
    _gated = {
      { id = "gt1", text = "That is not for you to hear yet. Prove your worth to the Horde in this marsh, and then I will speak of it." },
      { id = "gt2", text = "I know the answer, and I don't give it to those I haven't measured. Come back when you've shown me what you are." },
    },
    knows = {
      { id = "tp_knows", text = "The scouts bring me word from every corner of this marsh. Ask, and I'll tell you straight." },
    },
    grimtotem = { { id = "tp_grimtotem", text = "Cairne's problem, and now mine too. They'd burn the whole peace to warm their hands." } },
    background = { { id = "tp_ba", text = "The Warchief put me in charge of finding out who burned that inn. That's all you need to know about me, and it's all I need to know about myself until it's done.", next = "inn" } },
    advice = { { id = "tp_ad", text = "In this marsh, trust tracks before you trust words. Mud doesn't lie about who walked through it." } },
    thrall = { { id = "tp_thrall", text = "The Warchief made a peace with the human Lady, and he made it with his own word, so every orc in this marsh carries that word on his back. Whoever burned that inn spat on Thrall, and I mean to find the mouth." } },
    jaina = { { id = "tp_jaina", text = "She is a human and a wizard, and I do not love either, but she kept her word when her own father would not. I can deal with a woman like that." } },
    theramore = { { id = "tp_theramore", text = "Theramore is stone walls and nervous soldiers, and they watch Brackenwall the way a wolf watches a fire. As long as they only watch, we keep the peace." } },
    onyxia = { { id = "tp_onyxia", text = "The black dragon nests in the south of this marsh, and her children burn whatever wanders close. Ask old Tharg what is left of the Stonemaul village, if you want to hear it from someone who saw.", fx = { learn = { "black_dragonflight" } } } },
    scourge = { { id = "tp_scourge", text = "The dead walk in the north, in the old human lands, and I am glad of the sea between us. Let the humans bury their own mistakes." } },
    sylvanas = { { id = "tp_sylvanas", text = "The Banshee Queen keeps her word to the Warchief, so far. I would watch her hands, but I watch everyone's hands." } },
    centaur = { { id = "tp_centaur", text = "The Kolkar raid caravans in the Barrens, and they think a horse's legs make them a horde. A good axe cuts the legs the same as anything else." } },
    _none = { { id = "tp_none", text = "I don't care about that. Find me the burners, and bring me deeds, not talk." } },
    grievance = {
      { id = "gv_1", text = "My problem is that I have a burned inn, dead travellers, and no time for anyone who isn't helping. You haven't helped." },
      { id = "gv_enemy", when = { grudge = "enemy" }, text = "You come from Theramore's side of the marsh, and an inn burned with my Warchief's name on it. I'll want better than your word before I trust you." },
      { id = "gv_wr", when = { grudge = { worst = "wronged" } }, text = "You spoke to me like a grunt who doesn't know {g:his|her} work. I command Brackenwall, and I remember who forgets that." },
    },
    amends = {
      { id = "am_1", text = "Find out who burned the Shady Rest, and bring the answer to me first. Then we'll talk." },
      { id = "am_enemy", when = { grudge = "enemy" }, text = "Bring me proof that Theramore had no hand in the burning. I'll believe a peace that's earned, not one that's promised." },
    },
    spite = {
      { id = "sp_1", text = "I think you're one more stranger in the marsh with more questions than answers. The Warchief's name deserves better than you." },
      { id = "sp_enemy", when = { grudge = "enemy" }, text = "I think the Lady keeps peace in her tower and lets her soldiers do as they please in the marsh. You smell like one of them." },
    },
  },
  blurts = {
    { id = "bl_1", text = "Deserters from Theramore hide in the marsh north of here, and they've no love for either side. If you want answers about that inn, start with them." },
    { id = "bl_2", text = "Black dragons nest in the Wyrmbog to the south, and their whelps come further every month. Something big in there is feeding them, and it isn't a beast." },
  },
}

P:NPC {
  key = "nazeer", id = TODO_NPC("Nazeer Bloodpike"), name = "Nazeer Bloodpike",
  bible = "bibles/dustwallow.md", role = "soldier", tier = "quest",
  communities = { "brackenwall" }, temper = { "suspicious" }, values = { "loyal", "cunning" },
  notices = { "class", "stealth", "lock_soulstone" },

  impression = {
    first = "He trusts paper peace about as far as the marsh stays dry.",
    third = "{name} met Nazeer Bloodpike, the suspicious orc spymaster who watches Theramore from Brackenwall.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and I find I'm glad of it. You're one of the few I don't count among the smiles and knives." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. I've counted your smiles, and I've not yet counted the knife behind them, but I will." },
    { id = "o_orcs_redeem", when = { opinion = { orcs = "redeemable" } }, text = "Word from the island is that you speak up for the orcs to their Lady. Hmph. I'll believe the Alliance means it when their soldiers stop sharpening blades at Sentry Point." },
    { id = "g_watch", text = "The Alliance smiles from its island. I keep count of the smiles, and of the knives behind them, as any orc who remembers the internment camps should." },
    { id = "g_away", when = { away = 14 }, text = "You've been gone {away}, and I counted the Alliance patrols while you were away, as I always do. There were more of them than before, which I'm sure is a coincidence." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "I'm told someone here caught you in a lie, and I keep count of liars just as I keep count of smiles. You're on my list now, so give me a reason to take you off it." },
    { id = "g_word_persuaded", when = { word = "persuaded" }, text = "I hear you talked someone in camp round to your view, and I'd like to know what you told them, because a tongue like that would be useful on the road to Theramore." },
  },

  notice = {
    { id = "n_rogue", cat = "stealth", when = { class = "ROGUE" },
      text = "Quiet feet, good. I've work for those who can listen at a window without being seen." },
    { id = "n_lock_soulstone", cat = "lock_soulstone", when = { aura = { 20707, 20762, 20763, 20764, 20765 } },
      text = "Someone holds your soul in a stone, and in my trade that's the first question I'd ask. Who carries it, and do they want you back, or do they only want you to owe them?" },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Think on what their paladins swear: to put the dead back in the ground. And here you walk about with their Light in your hands. I'm glad you're ours, but I'd keep you well away from the marsh road. A paper peace burns quickly." } },
      choices = {
        { text = "I'll keep off their road and keep the peace.", next = "BACK", reply = "Good, that's one less paladin I'll have to explain to the Lady. Stay on our side of the marsh, and the peace holds.", fx = { align = { order = 1 } } },
        { text = "If their paladins want a fight, they'll get one.", next = "BACK", reply = "And then I'll have a war on my hands, and a dead paladin to explain. Keep off their road, and save the fight for when the Warchief calls it.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Every soldier drills, so it means nothing, unless it means something, and that's the whole of my trade. Proudmoore's guard is disciplined and well fed and very close to my doorstep, and a peace on paper doesn't make a sword any shorter." } },
      choices = {
        { text = "Drilling isn't war. Keep the peace until they break it.", next = "BACK", reply = "That's my thinking, mostly, and I'll keep watching them drill. Until they break it, we watch.", fx = { align = { order = 1 } } },
        { text = "Strike before they're ready. Paper won't stop their blades.", next = "BACK", reply = "Strike first, and we'll find out what paper is made of when the Warchief hangs us both. Watch, warrior, and wait.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "It means Lady Proudmoore can put more fire on a wall than all our shamans together, and she knows it, and so do I. I count her mages the way I count her soldiers, and I'd be glad of someone who can tell me what her towers are really for." } },
      choices = {
        { text = "Peace on paper won't stop fire. We should prepare.", next = "BACK", reply = "I do, quietly, and I'd be glad of help. Count the towers, and tell me what you see.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Proudmoore keeps the peace. We should keep it too.", next = "BACK", reply = "I'd like to believe she does, and I watch to make sure. Keep it, then, and keep your eyes open while you do.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Lady Proudmoore has stood beside Thrall and knows what a shaman is, so she doesn't fear you, but her soldiers do. I'd keep it that way, because fear is cheaper than walls." } },
      choices = {
        { text = "Fear breeds war. Better they learn what we really are.", next = "BACK", reply = "Maybe so, and maybe that's the shaman's way. But I'll not stop counting their soldiers while they learn.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Let them fear us. It keeps the peace in our favor.", next = "BACK", reply = "It does, for now, and I'll not complain. Fear is cheaper than walls, as I said, and cheaper than graves.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Their mages are the walls Proudmoore never had to build, and they all watched Dalaran fall. I've watched them ward the docks and the tower at night, and I don't think they sleep any more than I do." } },
      choices = {
        { text = "Respect them. A frightened mage keeps the peace better than a proud one.", next = "BACK", reply = "There's sense in that, and I've seen proud mages do worse than frightened ones. I'll respect them, and keep watching.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Every ward has a gap. Find it before they need to.", next = "BACK", reply = "Every ward does, and I'd be glad if you found it before they knew to close it. Quietly, mind, and don't touch anything.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I'd send it if I trusted it to come back with the truth and not with a fire behind it. The peace hangs on a thread, and one demon caught in the Lady's halls would cut it for good, so for now I keep my spies on two legs." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I'd send it if I trusted it to come back with the truth and not with a fire behind it, and the one at your side does not look like it tells the truth. One demon caught in the Lady's halls would cut the peace for good, so for now I keep my spies on two legs, and yours stays here with me." },
      },
      choices = {
        { text = "Peace on paper is still peace. Don't risk it.", next = "BACK", reply = "It is, and I'll not risk it lightly. My spies stay on two legs until the Warchief says otherwise.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Use every tool. The Alliance surely does.", next = "BACK", reply = "The Alliance surely does, and I don't doubt it. But the first demon caught in their halls ends the peace, and I'll not be the one who sent it.", fx = { align = { order = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "As long as Jaina and Thrall want it to, and no longer than the first fool on either side decides otherwise. I watch, I report, and I don't trust the swamp to keep anyone's secrets, ours or theirs." } },
      choices = {
        { text = "Peace with humans is wet paper. Stay ready.", next = "BACK", reply = "It is, and I keep my axe close. Stay ready, and stay quiet about it.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Hold to the peace. Thrall gave his word.", next = "BACK", reply = "He did, and I'll hold to it, as long as the Lady does. My eyes stay open all the same.", fx = { align = { honor = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" },
          text = "A warrior. Theramore's soldiers drill on their walls every morning where we can see them, and I'd like to know what someone like you makes of that." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman. You'll hear the marsh better than my spies do, so tell me if the water ever carries a voice from Theramore." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde, in the marsh. Theramore's chaplains will want to talk theology with you, so don't, because everything you tell them ends up in a report." },
        { id = "h_default", key = true,
          text = "Nazeer Bloodpike, and I watch Theramore for the Horde. There's a peace, on paper, and Thrall paid for it in blood, but in the marsh paper gets wet." },
        { id = "h_head", tags = { "news" }, when = { questActive = TODO_QUEST("The Severed Head") },
          text = "You've brought a severed head, and the question is whose. Someone wants us to read something into it, and I'd like to know who first." },
        { id = "h_witchdoctor", when = { questActive = TODO_QUEST("The Troll Witchdoctor") },
          text = "The witch doctor Kin'weelay, at Grom'gol, can make the dead speak if anyone can. Take the head to him and listen carefully." },
        { id = "h_marg", when = { questActive = TODO_QUEST("Marg Speaks") },
          text = "So Marg's spirit sent you crab-hunting along the coast, did it? Find that pendant, and we'll see what he died for." },
        { id = "h_zor", when = { questActive = TODO_QUEST("Report to Zor") },
          text = "This goes to Zor Lonetree in Orgrimmar. Don't stop to chat on the way." },
        { id = "h_spies", when = { questActive = TODO_QUEST("Theramore Spies") },
          text = "Their infiltrators sit on the islands east of here and count our ogres. Make sure their masters get a different sort of report back." },
        { id = "h_wet", when = { metBefore = true }, text = "Another report from Theramore, soaked through. Everything in this marsh is soaked through, even the secrets." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "A mage of the Horde. Theramore is full of your kind, Kirin Tor refugees with long memories, so I'd like to hear how you think one of them thinks." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "I hear you keep a little helper. One that could slip under Theramore's walls easier than any of my spies, and I've thought about it more than once, I'll admit." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID", faction = "Horde" }, text = "A tauren druid in the marsh. Your people know this swamp better than mine, and the Stonemaul trust you more than they trust me." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin. Theramore would count you a threat twice over, and for once I think they'd be right." },
        { id = "h_dd_justice", tags = { "news" }, when = { questDone = TODO_QUEST("Justice Dispensed") }, text = "Krog tells me the business of the burned inn is finished, and that you finished it. I'll admit I didn't think the peace would survive that one, so I'm glad to be wrong, for once." },
      },
      again = {
        { id = "h_again", text = "Anything else? Lower your voice when you ask it." },
        { id = "h_again2", text = "Nobody's listening; I've checked twice." },
      },
      choices = {
        { text = "Will the peace with Theramore hold?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Does Theramore fear the shamans of the Horde?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "What does Theramore's magic mean for Brackenwall?", next = "xhcast", when = { class = "PRIEST", race = { "Orc", "Troll", "Scourge" } } },
        { text = "Who was your agent near Theramore?", next = "marg" },
        { text = "This peace with Theramore looks thin to me.", next = "peace" },
        { text = "Krog seems set on his hunt.", next = "krog", when = { heardLine = "krog.h_default" } },
        { text = "What does the pendant mean?", next = "pendant", when = { questDone = TODO_QUEST("Marg Speaks") } },
        { text = "Kin'weelay can speak to the dead, they say.", next = "witchdoctor", when = { heardLine = "kinweelay.h_default" } },
        { text = "I can listen at windows.", next = "rogue", when = { class = "ROGUE" } },
        { text = "I know wounds. Let me hear about Marg's.", next = "x_hunter", when = { class = "HUNTER" } },
        { text = "Do Theramore's mages worry you, Nazeer?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Would you really send my little helper to spy on Theramore, Nazeer?", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Theramore's soldiers drilling has Brackenwall uneasy, I'd guess.", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Why would Theramore count me a threat, Nazeer?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I'll keep my ears open.", next = "END", fx = { affinity = 1, trait = { curious = 1 } } },
      },
    },

    marg = {
      lines = {
        { id = "m_default", text = "Marg Nighteye, stationed outside Theramore with orders to watch the city, and he spent weeks at it. His last report came back in a dead hand, which tells me his last mission went badly." },
      },
      choices = {
        { text = "How did he die?", next = "marg_wound" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    marg_wound = {
      lines = {
        { id = "mw_default", text = "That ragged cut on his neck could be a blade or a beast, and I won't guess which. If it was the Alliance, the peace is thinner than anyone admits, and if it was a beast, I've lost a good agent to bad luck." },
        { id = "mw_done", when = { questDone = TODO_QUEST("Marg Speaks") },
          text = "A muckshell, one of those crab-men, caught him on his way home with a stolen pendant. So it was bad luck after all, though the pendant is anything but." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    peace = {
      big = true,
      lines = {
        { id = "p_default", text = "The Warchief and the Lady of Theramore agreed to leave each other alone, and in Orgrimmar that's the end of it. Out here, both sides keep watchers in the reeds, and watchers sometimes don't come home." },
      },
      choices = {
        { text = "Theramore spies on us too?", next = "peace_spies" },
        { text = "Then we should keep the peace anyway.", next = "BACK", reply = "We should, and I will, as long as the Warchief asks it. But I'll keep my watchers in the reeds.", fx = { align = { light = 1 }, opinion = { peace = "for" } } },
        { text = "Then let's stop pretending.", next = "BACK", reply = "If we stop pretending, we start burying. I'd rather pretend a while longer, thank you.", fx = { align = { honor = -1 }, opinion = { peace = "against" } } },
      },
    },
    peace_spies = {
      lines = {
        { id = "ps_default", text = "Of course they do, from the islands east of the village, and they report our every move back to their citadel. I'd think less of them if they didn't, and I'd think less of myself if I let them." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    krog = {
      lines = {
        { id = "k_default", text = "Krog wants the truth about that inn because the Warchief asked for it, and he'll get it. I want to know what the humans will do when they learn it, which is a different question and a more useful one." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },

    pendant = {
      lines = {
        { id = "pe_default", text = "A noble's pendant, heavy with gems, worn by a common Stormwind soldier on a beach near Theramore. Either its owner was in disguise, or the soldiers stole it, and I don't like either answer." },
      },
      choices = {
        { text = "Zor Lonetree seems a strange choice for this.", next = "pendant_zor" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    pendant_zor = {
      lines = {
        { id = "pz_default", text = "Zor knows the politics of the Alliance better than any orc alive, and he'll know whether that jewel has a history among Stormwind's nobles. Some secrets are told by what people wear." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    witchdoctor = {
      lines = {
        { id = "wd_default", text = "The strongest witch doctor the Darkspear have, sitting in Grom'gol with a cauldron and a grudge. If Marg's spirit is still hanging about, Kin'weelay will find it and make it talk." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    rogue = {
      lines = {
        { id = "ro_default", text = "Good, because Theramore's windows are many and its guards are bored. Listen for names, not secrets; a name tells you who to watch, and watching tells you the secrets." },
      },
      choices = { { text = "Understood.", next = "BACK", fx = { affinity = 2, trait = { discreet = 1 } } } },
    },
    x_hunter = {
      lines = {
        { id = "xh_default", text = "You hunt, so you'll know a wound when you see one. The cut on Marg's neck is too ragged for a good blade and too clean for a beast, and I've lost sleep deciding which it was." },
      },
      choices = {
        { text = "A beast with claws like pincers. Something off the shore.", next = "BACK", fx = { affinity = 1, trait = { curious = 1 } } },
        { text = "A blade, made to look like a beast's work.", next = "BACK", fx = { affinity = 1, trait = { skeptical = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "I watch Theramore, and I know more about it than the humans would like. Ask, and keep your voice low." },
    },
    background = { { id = "tp_ba", text = "I'm the Horde's spymaster in this marsh, and a spymaster's story is the one thing he never tells, not even to his own clan." } },
    advice = { { id = "tp_ad", text = "Keep a copy of every report in your head as well as in your pack. Marg's report came home in his hand, and his head came home separately." } },
    theramore = { { id = "tp_theramore", text = "Theramore has more soldiers than a peace needs and fewer than a war needs, which tells me they have not decided yet. I count their boats when they come in." } },
    jaina = { { id = "tp_jaina", text = "The Lady smiles at the Warchief and means it, I think, but she is not the only human in Theramore. The ones behind her smile less." } },
    thrall = { { id = "tp_thrall", text = "Thrall chose peace with Theramore, and I serve Thrall, so I keep a peace I do not trust. That is what it means to follow a warchief worth following." } },
    onyxia = { { id = "tp_onyxia", text = "Nobody goes into the dragon's caves in the south and comes back without burns, and most do not come back at all. If the humans want to go poking at her, I will not stop them." } },
    booty_bay = { { id = "tp_booty_bay", text = "Goblins sell to everyone, and in Booty Bay they sell you the knife and then sell your enemy the armor. I respect it, though I would not turn my back there." } },
    ratchet = { { id = "tp_ratchet", text = "Our boats come through Ratchet and the goblins take their cut, as goblins do. The water between here and there is full of pirates who take a bigger one." } },
    _none = { { id = "tp_none", text = "If I knew, I'd have reported it, and I haven't, so I don't." } },
  },
}
