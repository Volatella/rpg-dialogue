-- Ghost Walker Post: Gurda Wildmane (Magram Alliance / Gelkis Alliance), Harnor (food and drink),
-- Kireena (trade goods). Horde. Voice: bibles/ghost_walker_post.md
local P = RPGDialogueAPI:Pack("rpgd.desolace")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Gurda Wildmane: tauren shaman who sets the centaur clans against each other.
P:NPC {
  key = "gurda_wildmane", id = TODO_NPC("Gurda Wildmane"), name = "Gurda Wildmane",
  bible = "bibles/ghost_walker_post.md", role = "questgiver", tier = "quest",
  communities = { "ghost_walker" }, temper = { "shrewd", "solemn" }, values = { "cunning", "devout" },
  notices = { "race", "class", "rep" },
  impression = {
    first = "She tends dying kodo gently and plays the centaur clans coldly.",
    third = "{name} met Gurda Wildmane, the tauren shaman of Ghost Walker Post who means to break the centaur by their own hatreds.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back, {class}. The spirits of the kodo rest easier when you are near, and so, I admit, do I." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You walk here again. The spirits are listening, and so am I, so mind what you say on this ground." },
    { id = "g_default", text = "Walk softly, {class}. The kodo come here to die, and their spirits are listening." },
    { id = "g_magram", when = { questActive = TODO_QUEST("Magram Alliance") }, text = "You've chosen the Magram, then. Every Gelkis you cut down is a word in the Magram's ear, and they are listening." },
    { id = "g_gelkis", when = { questActive = TODO_QUEST("Gelkis Alliance") }, text = "You walk with the Gelkis now. The Magram will learn to fear your name, and the Gelkis will learn to trust it." },
    { id = "g_done", when = { any = { { questDone = TODO_QUEST("Magram Alliance") }, { questDone = TODO_QUEST("Gelkis Alliance") } } }, text = "One clan calls you friend and the other calls you butcher, and both of them are talking to us now. That is how the Horde wins in Desolace." },
    { id = "g_away", when = { away = 14 }, text = "You've been gone {away}. Three kodo came to the graveyard while you were away, and I sang for each of them." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "The braves speak well of you, {name}. Words travel fast across grey land." },
  },

  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A child of the Earth Mother. The centaur have hunted our people since before the tribes were united, and you of all people will understand why I don't weep for them." },
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "You hear the spirits too. Then you can feel them here, the old kodo walking toward the bones, and you'll know to step aside." },
    { id = "n_magram_rep", cat = "rep", when = { reputation = { faction = "Magram Clan Centaur", min = "friendly" } },
      text = "You smell of Magram smoke. Good; it means they let you close enough to sit by their fires." },
    { id = "n_gelkis_rep", cat = "rep", when = { reputation = { faction = "Gelkis Clan Centaur", min = "friendly" } },
      text = "The Gelkis have marked you as a friend; I can see the earth-paint on your boots. Use it while it lasts." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_dd_kolkar", when = { killed = { name = "Kolkar", min = 30 } },
          text = "The Kolkar have been weaker in their raids lately, and the braves say you've been thinning them out. Good, because a weaker Kolkar clan makes the Gelkis and Magram bolder, and bolder centaur fight each other instead of us." },
        { id = "h_default", key = true,
          text = "I am Gurda Wildmane. The centaur clans rule the wastes of Desolace, and if they ever stood together, they would be a terrible force. It is good, then, that they bicker and war among themselves, and better still that we help them do it." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Magram Alliance") },
          text = "To beat the centaur, we use their hatred against them. Ally with one clan, slay its rivals, and through it we learn how to break them all; choose the Magram and kill Gelkis, or choose the Gelkis and kill Magram." },
        { id = "h_active_m", tags = { "news" }, when = { questActive = TODO_QUEST("Magram Alliance") },
          text = "Kill the Gelkis in the southwest, and the Magram will come to respect you. When they do, find their spokesman Warug at the edge of their village in the southeast." },
        { id = "h_active_g", tags = { "news" }, when = { questActive = TODO_QUEST("Gelkis Alliance") },
          text = "Slay the Magram, and the Gelkis will hear of it. When they honour you, find Uthek the Wise, their shaman, at the edge of their village in the southwest." },
        { id = "h_after", when = { any = { { questDone = TODO_QUEST("Magram Alliance") }, { questDone = TODO_QUEST("Gelkis Alliance") } } },
          text = "You stand in a clan's favour now, and through you, so does the Horde. Listen to what they tell you about their enemies, and remember all of it, because one day we will need it." },
        { id = "h_cleared", tags = { "news" }, when = { cleared = "Maraudon" },
          text = "The earth under the post is quiet for the first time in my life, and the shaman say the centaur's mother is dead below Maraudon. I don't know whether to give thanks or to brace for what the clans do without her." },
      },
      again = {
        { id = "h_again", text = "What else would you ask, {class}? The spirits are patient, and so am I." },
        { id = "h_again2", text = "Speak. The wind carries nothing away here that it doesn't bring back." },
      },
      choices = {
        { text = "Why turn the clans on each other?", next = "plan" },
        { text = "Which clan should I choose?", next = "choose" },
        { text = "What is this place?", next = "graveyard" },
        { text = "Where do the centaur come from?", next = "origin" },
        { text = "Do you hate the centaur?", next = "hate" },
        { text = "What would you have me do?", next = "BUSINESS" },
        { text = "I'd sit with the dying kodo a while, if you'll allow it.", next = "sit", when = { race = "Tauren" } },
        { text = "The spirits here are restless, Gurda.", next = "spirits", when = { class = "SHAMAN" } },
        { text = "Earth Mother keep you, Gurda.", next = "END" },
      },
    },

    plan = {
      lines = {
        { id = "pl_default", text = "Because we are few out here and they are many, and every brave I lose to a centaur raid is a brave I cannot replace. If the Magram kill Gelkis for us, or the Gelkis kill Magram, then the Horde keeps its warriors and the clans pay the price." },
      },
      choices = {
        { text = "Isn't that dishonourable?", next = "plan_honour" },
        { text = "What happens when one clan wins?", next = "plan_win" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    plan_honour = {
      big = true,
      lines = {
        { id = "ph_default", text = "Some of the braves say so, and Takata Steelblade would rather ride out and fight them all with the Warchief's blessing. But honour won't bring back the families the centaur trampled in the Barrens, and I'm a shaman, not a song." },
      },
      choices = {
        { text = "Better a clever peace than an honest grave.", next = "BACK", reply = "That is my thinking too, and the Earth Mother would rather see her children alive and clever than proud and buried.", fx = { align = { honor = -1 } } },
        { text = "I'd rather face them openly, blade to blade.", next = "BACK", reply = "Then you and Takata will get along, and I will not stop either of you, but I will count the graves afterwards.", fx = { align = { honor = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    plan_win = {
      lines = {
        { id = "pw_default", text = "Neither will win, if we're careful, because we will always lean on the one that is losing. A clan that thinks it's about to win stops needing friends, and that is when it turns on us." },
      },
      choices = {
        { text = "You've thought about this a long time.", next = "plan_long" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    plan_long = {
      lines = {
        { id = "plg_default", text = "Every night since I came to this post, with the bones of the kodo shining under the moon. The dead are good company for thinking, because they never interrupt." },
      },
      choices = {
        { text = "I'll remember the lesson.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    choose = {
      lines = {
        { id = "ch_default", text = "The Magram are strong and proud, and they boast that they are the true heirs of the centaur. The Gelkis are fewer and more devout, and they honour the earth spirit they call their mother; each will tell you the other is a pack of fools." },
        { id = "ch_done", when = { any = { { questDone = TODO_QUEST("Magram Alliance") }, { questDone = TODO_QUEST("Gelkis Alliance") } } },
          text = "You've already chosen, and you can't easily take it back, though some have tried. Stand by your clan for now, because a friend who changes sides is trusted by no one." },
      },
      choices = {
        { text = "I'll side with the Magram. Strength wins wars.", next = "choose_m" },
        { text = "I'll side with the Gelkis. Faith binds harder.", next = "choose_g" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    choose_m = {
      big = true,
      lines = {
        { id = "cm_default", text = "Then go and earn their respect in Gelkis blood. Warug will judge you, and he judges harshly, so don't come to him with a light bag." },
      },
      choices = {
        { text = "They're centaur. I'll kill as many as it takes.", next = "BACK", reply = "Then go, but remember that a Magram bag full of foals will shame you before Warug, and before me.", fx = { align = { light = -1 } } },
        { text = "I'll kill warriors, not their young.", next = "BACK", reply = "That is the line I would draw too, and I think the Earth Mother draws it there as well.", fx = { align = { light = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    choose_g = {
      big = true,
      lines = {
        { id = "cg_default", text = "Then go and earn their trust in Magram blood. Uthek the Wise is old, and she will want to know why a stranger would spill blood for her clan, so have an answer ready." },
      },
      choices = {
        { text = "For the Horde. That's answer enough.", next = "BACK", reply = "It will satisfy me, and it may satisfy Uthek, though she is old and will look at you a long time before she decides.", fx = { align = { order = 1 } } },
        { text = "For the coin and the glory, if I'm honest.", next = "BACK", reply = "Honest, at least, and Uthek respects honesty, though she may not respect what you were honest about.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    graveyard = {
      lines = {
        { id = "gr_default", text = "The kodo graveyard lies just beyond the post. When a kodo knows its time has come, it walks here from wherever it is, sometimes across the whole of Kalimdor, and lies down among the bones of its ancestors." },
      },
      choices = {
        { text = "And you watch over them?", next = "graveyard_watch" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    graveyard_watch = {
      lines = {
        { id = "gw_default", text = "We sing them into their next lives, my shaman and I, and we drive off the scavengers who would pick at them before their spirits have left. Some kodo spirits linger, angry, and those we must calm or send away." },
        { id = "gw_tauren", when = { race = "Tauren" }, text = "We sing them on, as our grandmothers did, and we keep the scavengers from the bones until the spirit has gone. You will have heard such songs in Mulgore, though here they are longer, because the land is sadder." },
      },
      choices = {
        { text = "That's a gentle duty in a hard land.", next = "graveyard_hard" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    graveyard_hard = {
      lines = {
        { id = "gh_default", text = "It is the only gentle thing I do, and it keeps me honest about the rest. I sing for the kodo in the morning and count dead centaur in the evening, and I ask the Earth Mother to forgive whichever of those needs it." },
      },
      choices = {
        { text = "She'll understand, I think.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    origin = {
      lines = {
        { id = "or_default", text = "The Gelkis say they were born of the earth spirit who sleeps beneath Maraudon, and the Magram say that's nonsense and they came from a great khan. The druids of Nijel's Point tell something stranger, and they tell it better than I do." },
      },
      choices = {
        { text = "What do the druids say?", next = "origin_druids" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    origin_druids = {
      lines = {
        { id = "od_default", text = "That the centaur are the children of a son of Cenarius and a princess of the earth, and that the father was murdered by his own children. If it's true, it explains much about the way they treat everyone else." },
      },
      choices = {
        { text = "That's a dark tale.", next = "BACK", fx = { trait = { curious = 1 }, learn = { "cenarion_circle" } } },
        { text = "Let me ask you about something else.", next = "BACK", fx = { learn = { "cenarion_circle" } } },
      },
    },

    hate = {
      big = true,
      lines = {
        { id = "ha_default", text = "I hate what they do. They raided our camps in Mulgore and the Barrens for generations, and they killed my mother's brother at the Red Rocks when I was a calf. But I don't hate the foals, and I won't let a brave touch one, whatever the others say." },
      },
      choices = {
        { text = "Mercy for their young is right.", next = "BACK", reply = "I am glad you see it, because the braves do not always, and I need them to remember it when their blood is up.", fx = { align = { light = 1 } } },
        { text = "Foals grow into raiders. Mercy is a mistake.", next = "BACK", reply = "Perhaps they do, but I would rather fight a raider tomorrow than be the kind of tauren who kills a foal today.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    sit = {
      narr = "She shifts to make room beside a grey-muzzled kodo whose breath comes slow.",
      lines = {
        { id = "sit_d", text = "I would be glad of it, and so would they. Put your hand on the old one's brow and say nothing, because they have heard every word there is and only want the company now." },
      },
      choices = {
        { text = "I'll stay until it sleeps.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    spirits = {
      lines = {
        { id = "spirits_d", text = "They are, and they have reason. The centaur take bones from this ground for their trophies, and a kodo whose bones are scattered cannot find its way on, so it walks here and waits for somebody to set things right." },
      },
      choices = {
        { text = "Then the bones should be brought home.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I'm Wildmane by blood and shaman by calling, sent here by Thunder Bluff to watch the clans and sing for the kodo." } },
    advice = { { id = "tp_ad", text = "Never let a centaur see that you've chosen a side, unless it's theirs." } },
    _none = { { id = "tp_none", text = "The spirits haven't told me that, and I don't guess about things that matter." } },
  },
}

-- Harnor: tauren food and drink vendor.
P:NPC {
  key = "harnor", id = TODO_NPC("Harnor"), name = "Harnor", title = "Food & Drink",
  bible = "bibles/ghost_walker_post.md", role = "vendor", tier = "service",
  communities = { "ghost_walker" }, temper = { "cheerful", "earnest" }, values = { "hospitality", "nature" },
  notices = { "race", "hunger", "weary" },
  impression = {
    first = "He worries about whether people have eaten, and he means it.",
    third = "{name} met Harnor, the cheerful tauren who sells food and drink at Ghost Walker Post.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "You! Sit, sit; I saved a slice of the good cheese for you. Don't tell the others." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Bread and water, the usual price. Pay up, please." },
    { id = "g_default", text = "Have you eaten? You haven't; I can see it. Sit, and let me sell you something that isn't trail bread." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, and still thin. Desolace does that to everyone, so let's fix it." },
    { id = "g_back2", when = { metBefore = true }, text = "You came back, and in time for the pot. Sit, sit." },
    { id = "g_away", when = { away = 14 }, text = "{away} out there, and I can see without asking that you did not eat properly." },
  },

  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "You have a Mulgore look, well fed and wide in the eye. Give this land a week, and you will be asking me for second helpings like the rest." },
    { id = "n_scourge", cat = "race", when = { race = "Scourge" },
      text = "One of the Forsaken. I never know what to offer your people, so I'll offer water and not be offended if you say no." },
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "An orc! Felgur and Takata eat like a warband between them, and I'm always glad of another orc appetite to keep the bread from going stale." },
    { id = "n_weary", cat = "weary", when = { durability = { max = 0.3 } },
      text = "You look like the centaur rode over you. Eat first, then go and rest, and fight tomorrow." },
  },

  start = "hello",
  nodes = {
    hn_centaur = {
      lines = {
        { id = "hn_centaur_l", narr = "He stirs the pot slowly before answering.", text = "The Magram come close enough to shout, and the Gelkis close enough to watch, but neither come to my fire. Once, a young Gelkis stood at the edge of the light all night, too proud to ask and too hungry to leave. In the morning I left a loaf on a stone, and by noon it was gone." },
      },
      choices = {
        { text = "Did he ever come back?", next = "hn_ce_back" },
        { text = "What did the others at the post say?", next = "hn_ce_post" },
        { text = "Feeding a hungry stranger is right, centaur or not.", next = "hn_ce_feed", fx = { align = { light = 1 } } },
        { text = "That loaf will feed the warriors who raid us.", next = "hn_ce_refuse", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hn_ce_back = {
      lines = { { id = "hn_ce_back_l", text = "Not to the fire. But three days later there was a bundle of desert sage on the same stone, tied with a strip of hide. I still use it in the stew, and it's the best seasoning I've had since Mulgore." } },
      choices = {
        { text = "That's a fair trade.", next = "BACK", reply = "The fairest I've made out here, and I've made a great many trades.", fx = { affinity = 1 } },
        { text = "Let me ask about something else, Harnor.", next = "BACK" },
      },
    },
    hn_ce_post = {
      lines = { { id = "hn_ce_post_l", text = "Gurda said nothing, which from her means she approved. Felgur said I'd be feeding our own killers, and he may be right. Takata only asked whether there was more bread, which is Takata's answer to everything." } },
      choices = {
        { text = "Takata has the right idea.", next = "BACK", reply = "He usually does, though he'd never say so aloud." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hn_ce_feed = {
      lines = { { id = "hn_ce_feed_l", text = "So the Earth Mother teaches, and so my mother taught me before her. A hungry youngster is a hungry youngster, whatever their hooves. I'd do it again, though I won't be telling Felgur." } },
      choices = {
        { text = "Your secret is safe with me.", next = "BACK", reply = "Then there's a bowl for you, for keeping it.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hn_ce_refuse = {
      lines = { { id = "hn_ce_refuse_l", narr = "He sets down the ladle and is quiet for a moment.", text = "Perhaps, and I've turned it over many a night. But a centaur who was fed remembers that a tauren once fed him. I would rather plant that memory than another grudge, even in this grey ground." } },
      choices = {
        { text = "I hope you're right.", next = "BACK", reply = "So do I, friend. Now eat, while it's warm." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I'm Harnor, and I keep the post fed: bread, cheese, melon juice and clean water, carried down from Thunder Bluff because nothing here grows. If you leave hungry, it's because you refused, and I'll hold that against you." },
        { id = "h_tauren", when = { race = "Tauren" }, text = "I'm Harnor, and I keep the post fed. You are one of ours, so I will tell you plainly that the food here is carried a long way and tastes of the road, but there is always enough." },
      },
      again = {
        { id = "h_again3", text = "Yes, friend? There is stew if you have changed your mind." },
        { id = "h_again", text = "What else? There's still bread, if you're only asking to be polite." },
        { id = "h_again2", text = "Go on, ask. I'm good company while you eat." },
      },
      choices = {
        { text = "Keeping the post fed is a noble work.", next = "BACK", reply = "It's not glamorous, but it matters. Thank you for noticing.", fx = { align = { honor = 1 } } },
        { text = "Food's food. Doesn't matter where it comes from.", next = "BACK", reply = "It matters when it comes from a long way off and costs a fortune. Pay up.", fx = { align = { honor = -1 } } },
        { text = "How do you get food out here?", next = "supply" },
        { text = "Do the centaur ever come near the post?", next = "hn_centaur" },
        { text = "Why does nothing grow here?", next = "grey" },
        { text = "Is it hard to stay cheerful here?", next = "cheer" },
        { text = "Let me see your food.", next = "BUSINESS" },
        { text = "Who eats at your fire?", next = "post" },
        { text = "You must miss Mulgore's green.", next = "mulgore", when = { race = "Tauren" } },
        { text = "I could cook for the post while I'm here.", next = "cook", when = { profession = "Cooking" } },
        { text = "What's the best meal you've made out here?", next = "w7_feast" },
        { text = "I've eaten, thank you. Farewell.", next = "END" },
      },
    },
    w7_feast = {
      lines = {
        { id = "w7_feast_l1", text = "The night the braves came back from Thunder Axe Fortress with every one of them still walking. I had saved a wheel of Mulgore cheese for half a year, and I melted it over kodo flank with the last of the sweet onions, and even Felgur Twocuts sat down to eat it." },
      },
      choices = {
        { text = "Felgur sat down? That's a feat.", next = "w7_feast2" },
        { text = "You should save the next wheel for me.", next = "w7_feast3" },
        { text = "Let's speak of something else, Harnor.", next = "BACK" },
      },
    },
    w7_feast2 = {
      lines = {
        { id = "w7_feast2_l1", text = "He did, for nearly the whole meal, which no one at this post has seen before or since. He said nothing at all, but he wiped the bowl with his bread, and from an orc that is as good as a speech." },
        { id = "w7_feast2_l2", when = { race = "Orc" }, text = "He did, and you'll know what it means when an orc of his years puts down his map to eat. He said nothing, but he wiped the bowl clean, and that is as good as a song from your people." },
      },
      choices = {
        { text = "That's high praise from him.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w7_feast3 = {
      lines = {
        { id = "w7_feast3_l1", text = "Bring the braves home whole, and I'll melt two. That is the only price I've ever asked for the good cheese." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    supply = {
      lines = {
        { id = "su_default", text = "By kodo, all the way from Thunder Bluff, and the kodo go slow across the grey land, because they can feel the graveyard calling. Some of the old ones never make the trip back, and we let them walk to the bones in peace." },
      },
      choices = {
        { text = "That must be sad to watch.", next = "supply_sad" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    supply_sad = {
      big = true,
      lines = {
        { id = "ss_default", text = "It is, and the drovers weep, but it's the kodo's right to choose where it dies. A young drover from the Barrens once whipped an old one past the graveyard to finish a run, and Gurda had him sent home." },
      },
      choices = {
        { text = "Gurda was right. The kodo chose.", next = "BACK", reply = "She was, and the drovers know it now, and none of them have whipped a kodo past the graveyard since.", fx = { align = { order = -1 } } },
        { text = "A drover has a duty to finish the run.", next = "BACK", reply = "Perhaps, but a kodo has walked a long way for us, and I think it has earned the right to stop where it pleases.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    grey = {
      lines = {
        { id = "gr_default", text = "The shaman say the land is sick, that something under it poisons the roots, and the centaur have trampled what little was left. I tried to plant melons by the totems once, and they came up grey and tasted of dust." },
      },
      choices = {
        { text = "Melons, in Desolace? That was brave, Harnor.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    cheer_who = {
      lines = {
        { id = "cw_default", text = "Takata, though he'd never admit it; he comes back from Thunder Axe and eats without tasting anything. Felgur eats like a wolf and talks to nobody, and somehow that worries me less." },
      },
      choices = {
        { text = "Keep feeding them, Harnor.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    cheer = {
      lines = {
        { id = "ch_default", text = "It's hard, but someone has to be, and the braves come back from the centaur camps with nothing in their eyes. A full bowl and a friendly word bring a little of it back, and that's my part of the fighting." },
      },
      choices = {
        { text = "That's a good part to play.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Who comes back worst?", next = "cheer_who" },
        { text = "Farewell, Harnor.", next = "END" },
      },
    },
    post = {
      lines = {
        { id = "post_d", text = "All of them, sooner or later. Felgur Twocuts eats standing up with a map in his hand, Gurda Wildmane forgets unless I carry it to her, and Maurin Bonesplitter sends his bowl back clean and never says a word." },
      },
      choices = {
        { text = "And the craftsfolk?", next = "post_craft" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    post_craft = {
      lines = {
        { id = "post_craft_d", text = "Muuran eats enough for two and says his arm needs it for the hammer. Narv Hidecrafter and Kireena share a pot between them and argue about whose turn it is to fetch water, which in Desolace is a real argument." },
      },
      choices = {
        { text = "Water is life out here.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    mulgore = {
      lines = {
        { id = "mulgore_d", text = "Every morning, when I open my eyes and the first thing I see is grey. I tell the young braves that the grass at home is still growing whether we look at it or not, and that seems to help them." },
      },
      choices = {
        { text = "We hold this land so Mulgore stays green.", next = "BACK", reply = "That is exactly what I say over the stew. You may take my place if I ever lose my voice.", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    cook = {
      lines = {
        { id = "cook_d", text = "Would you? Then take the big pot for an evening and let me sit down. Use the dried kodo sparingly, mind, and the roots from the western gully not at all, because Kireena says they are fine and Kireena was ill for three days." },
      },
      choices = {
        { text = "No roots. I understand.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I cooked for my family in Mulgore, and then for a whole post in Desolace. The bowls got bigger." } },
    advice = { { id = "tp_ad", text = "Carry water. Never drink from the pools near Maraudon, whatever colour they are." } },
    _none = { { id = "tp_none", text = "I don't know, friend, but I'll feed you while you find out." } },
  },
}

-- Kireena: tauren trade goods vendor.
P:NPC {
  key = "kireena", id = TODO_NPC("Kireena"), name = "Kireena", title = "Trade Goods",
  bible = "bibles/ghost_walker_post.md", role = "vendor", tier = "service",
  communities = { "ghost_walker" }, temper = { "quiet", "shrewd" }, values = { "craft", "practical" },
  notices = { "craft", "race" },
  impression = {
    first = "She is not sentimental about where her goods come from.",
    third = "{name} met Kireena, who sells trade goods at Ghost Walker Post.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, you. The braves speak well of you. I have the good thread saved, and I'll give you the clan price." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Trade goods. Prices are on the tags. I'll buy clean hides. That is all." },
    { id = "g_default", text = "Trade goods, {class}. Thread, vials, salt and dye, and I buy hides if they're clean." },
    { id = "g_back", when = { metBefore = true }, text = "You again. Good; you paid without haggling last time, and I remember that." },
  },

  notice = {
    { id = "n_skin", cat = "craft", when = { profession = { "Skinning", "Leatherworking" } },
      text = "You work hides. The scorpids out on the flats have tough shells and good leather under them, if you can get a knife past the tail." },
    { id = "n_tailor", cat = "craft", when = { profession = "Tailoring" },
      text = "A tailor. Centaur weave a coarse cloth that takes dye well, if you're not too proud to unpick what you find in their camps." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "Darkspear. The trolls at Shadowprey trade me fish oil for salt, and they always try to cheat me, and I always let them think they have." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_dd_magram", when = { reputation = { faction = "Magram Clan Centaur", min = "honored" } },
          text = "The Magram ride past this post without loosing a single arrow now, and the braves say it's because the clan thinks well of you. I don't know how you managed it, but my trade goods have never been safer on the road." },
        { id = "h_default", key = true,
          text = "Kireena. I keep the crafters at this post supplied, which isn't many, and I buy what the braves carry back from the camps, which is plenty. Desolace has little that grows, but plenty that can be taken." },
      },
      again = {
        { id = "h_again", text = "Anything else? I'm counting spools, and I keep losing my place." },
        { id = "h_again2", text = "Ask, then, but quickly. Light's going." },
      },
      choices = {
        { text = "Peace with the Magram is worth protecting.", next = "BACK", reply = "It is. Every day without arrows is a good day to trade.", fx = { align = { light = 1 } } },
        { text = "The Magram only respect strength. We should crush them.", next = "BACK", reply = "And then who would trade with us? Buy something or move on.", fx = { align = { light = -1 } } },
        { text = "What do the braves bring back?", next = "loot" },
        { text = "Who trades with you out here?", next = "traders" },
        { text = "What's worth taking in Desolace?", next = "worth" },
        { text = "Show me your goods.", next = "BUSINESS" },
        { text = "What do you hear of the Kodo Graveyard?", next = "kodo" },
        { text = "Ghost Walker Post is a grim name for a camp.", next = "gname" },
        { text = "Your braves look at me as if I'm one of the ghosts.", next = "forsaken_g", when = { race = "Scourge" } },
        { text = "How do you price a hide out here?", next = "w7_price" },
        { text = "Farewell, Kireena.", next = "END" },
      },
    },
    w7_price = {
      lines = {
        { id = "w7_price_l1", text = "By the weight, the cut and the smell, in that order, and by who carried it in. A brave who skinned it clean gets my best price, and a goblin who found it already lying in the dust gets a much shorter conversation." },
      },
      choices = {
        { text = "Why does it matter who carried it?", next = "w7_price2" },
        { text = "A hide is a hide. Pay the same for all.", next = "w7_price3" },
        { text = "I had something else on my mind, Kireena.", next = "BACK" },
      },
    },
    w7_price2 = {
      lines = {
        { id = "w7_price2_l1", text = "Because a hide taken by someone who knew what they were doing will be worked into something that lasts, and a scavenged one might have come from the graveyard. I'll not buy the dead's skins and sell them on to Narv; he'd know, and he'd never forgive me." },
        { id = "w7_price2_l2", when = { profession = "Skinning" }, text = "Because you can tell a clean cut from a hacked one, as I can, and a hacked hide splits in Narv's hands. Bring me clean work and I'll always pay you as if you were one of the braves." },
      },
      choices = {
        { text = "Fair dealing.", next = "BACK", reply = "It's the only kind that lasts at a post this small." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w7_price3 = {
      lines = {
        { id = "w7_price3_l1", text = "Then you'd make a poor trader and a worse neighbour. Every merchant at this post knows who brings what, and we'd all go hungry if we pretended otherwise." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    kodo = {
      lines = { { id = "kodo_d", text = "That the old kodo still walk there to die, and that a goblin called Smeed Scrabblescrew has set up north of it to round up the ones that aren't quite done. He pays in coin and kodo bone, and I pay him for the bone, so we get along well enough." } },
      choices = {
        { text = "What good is kodo bone to you?", next = "kodo_bone" },
        { text = "A goblin profiting from dying kodo. Of course.", next = "BACK", reply = "He'd call it a service, and so would I, when the bone comes in cheap." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    kodo_bone = {
      lines = { { id = "kodo_bone_d", text = "Needles, hooks, handles and buttons, and powder for the alchemists who come through on their way to Maraudon. The braves won't touch it themselves, because they say the graveyard bones belong to the Earth Mother, so I'm the one who buys and the one who sells." } },
      choices = {
        { text = "Someone has to do the work nobody likes.", next = "BACK", reply = "That's what I tell myself, and it's even true some days." },
        { text = "Another question, then.", next = "BACK" },
      },
    },
    gname = {
      lines = { { id = "gname_d", text = "It's an honest one, though. On cold nights you can see shapes walking out on the plain between here and the graveyard, and the braves won't chase them, and I don't blame them." } },
      choices = {
        { text = "Are the braves afraid of them?", next = "gname_braves" },
        { text = "I've seen worse than ghosts in Desolace.", next = "gname_worse" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    gname_braves = {
      lines = { { id = "gname_braves_d", text = "They're careful, which is different. Maurin Bonesplitter will tell you the real danger lives in Thunder Axe Fortress, where the Burning Blade call up demons, and a brave can fight a demon but not a mist." } },
      choices = {
        { text = "The Burning Blade are worse than any ghost.", next = "BACK", reply = "Far worse. I won't buy anything they've touched, and I've turned away good coin to say so." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    gname_worse = {
      lines = { { id = "gname_worse_d", text = "So has everyone at this post, and that's why we don't talk about the ghosts much. Between the centaur raids and the demons at Mannoroc Coven, a quiet shape on the plain is the least of anyone's worries." } },
      choices = {
        { text = "Then I'll worry about the demons first.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    forsaken_g = {
      lines = { { id = "forsaken_g_d", text = "Some of them do, and you'll forgive them for it. They've seen what walks out on that plain at night, so a {g:dead man|dead woman} at my counter in daylight takes a moment to get used to." } },
      choices = {
        { text = "I'm the kind that pays in coin.", next = "BACK", reply = "Then you're the kind I'm glad to see, whatever the braves think." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    loot = {
      lines = {
        { id = "lo_default", text = "Centaur cloth, arrowheads, the odd bead or bone charm, and once a whole saddle, which I sold to a goblin for more than it was worth. The braves bring it to me because Gurda won't have them selling to Kolkar traders." },
      },
      choices = {
        { text = "You sell centaur trophies?", next = "loot_trophy" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    loot_trophy = {
      big = true,
      lines = {
        { id = "lt_default", text = "Not trophies, goods, and there's a difference, because I won't buy anything made of a centaur. Cloth and beads are just cloth and beads, whoever wove them, and leaving them in the dirt honours no one." },
      },
      choices = {
        { text = "Spoils of war belong to the victors.", next = "BACK", reply = "They do, and the Horde agrees, though I still won't buy anything made from the centaur themselves.", fx = { align = { light = -1 } } },
        { text = "Their things should be left with their dead.", next = "BACK", reply = "Perhaps, but the dead won't wear them, and the living need the thread, so I take what I can use.", fx = { align = { light = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    traders = {
      lines = {
        { id = "tr_default", text = "The trolls at Shadowprey, a goblin caravan that crawls past now and then, and the Thunder Bluff kodo when they come. The goblins sell to the dwarves at Nijel's Point too, and they think I don't know." },
      },
      choices = {
        { text = "Does that bother you?", next = "traders_goblins" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    traders_goblins = {
      big = true,
      lines = {
        { id = "tg_default", text = "Not much. A goblin who sells to both sides is a goblin who comes back, and thread from a cheat still sews. Gurda would say I'm feeding the Alliance, and she might be right." },
      },
      choices = {
        { text = "Trade is trade. Let the goblins sell to anyone.", next = "BACK", reply = "That's how I see it too, and Gurda can scold me all she likes, because my shelves need filling.", fx = { align = { honor = -1 } } },
        { text = "Turn them away until they choose a side.", next = "BACK", reply = "Then my shelves would be empty by next moon, and the braves would be patching their tunics with grass.", fx = { align = { honor = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    worth = {
      lines = {
        { id = "wo_default", text = "Scorpid shell, kodo bone that's been left long enough to be honest, and salt from the flats in the south. Stay away from the Burning Blade's things at Thunder Axe, though, because nothing they touch is safe to sell." },
      },
      choices = {
        { text = "I'll keep that in mind.", next = "BACK", fx = { trait = { cautious = 1 }, learn = { "burning_blade" } } },
        { text = "Farewell, Kireena.", next = "END", fx = { learn = { "burning_blade" } } },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I'm a trader's daughter from Bloodhoof, and I go where the trade is thin and make it thicker." } },
    advice = { { id = "tp_ad", text = "Never sell to the first buyer. Never buy from the first seller, either." } },
    _none = { { id = "tp_none", text = "I don't know. It isn't for sale, so I haven't asked." } },
  },
}
