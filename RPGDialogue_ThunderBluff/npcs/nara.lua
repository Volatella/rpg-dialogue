-- Nara Wildmane, young druid in the Hall of Elders, haunted by the Druids of the Fang. Voice: bibles/nara.md
-- Fierce, restless and honest about her nightmares, she wants the Barrens healed and the faces out of her dreams.
local P = RPGDialogueAPI:Pack("rpgd.thunderbluff")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "nara", id = TODO_NPC("Nara Wildmane"), name = "Nara Wildmane",
  bible = "bibles/nara.md", role = "priest", tier = "quest",
  communities = { "thunder_bluff" }, temper = { "fierce" }, values = { "nature", "brave" },
  notices = { "form", "class" },
  impression = {
    first = "The Druids of the Fang haunt her sleep.",
    third = "{name} met Nara Wildmane on the Elder Rise, a young druid haunted by the leaders of the Druids of the Fang.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You've come back, {class}, and I slept a little better knowing you were out there. Sit, and tell me what news you bring." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back so soon? I've had little enough sleep this week, so say what you need, and then leave me to my troubles." },
    { id = "g_hall", when = { ["not"] = { questDone = TODO_QUEST("Leaders of the Fang") } }, text = "Some truths only come to us in dreams, {class}, though lately I wish they'd find another door." },
    { id = "g_active", when = { questActive = TODO_QUEST("Leaders of the Fang") }, text = "Cobrahn, Anacondra, Pythas, Serpentis. Bring me their gems, and bring yourself back too." },
    { id = "g_done", when = { questDone = TODO_QUEST("Leaders of the Fang") }, text = "I slept through the night last night, under Mu'sha's light and nothing else. I'd almost forgotten how." },
    { id = "g_away", when = { away = 14 }, text = "{away} gone! I dreamed of you once while you were away, and you were somewhere green." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown stronger since we last spoke. I can feel it the way the grass feels rain coming." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "The elders speak well of you, and they don't speak well of anyone young. Take it as a rare gift, like rain in the Barrens." },
  },

  notice = {
    { id = "n_form", cat = "form", when = { form = { "bear", "cat", "travel", "aquatic" } },
      text = "Changed shape and came to the Hall like that? Hamuul will scold you, and I'll pretend I didn't see." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "Another druid! Then you know what it is to dream with your eyes open. Be careful whose dreams you wander into." },
  },

  start = "hello",
  nodes = {
    x7_moon = {
      lines = { { id = "x7_moon_l", text = "Once, when Turak Runetotem sent me to the Great Bear Spirit, as he sends every young druid of the tribes. The night elves there were polite to me the way you are polite to a calf that has wandered into your tent." } },
      choices = {
        { text = "What did the Bear Spirit teach you?", next = "x7_moon2" },
        { text = "I knelt before the Great Bear Spirit too.", next = "x7_moon2_g", when = { class = "DRUID" } },
        { text = "Let's leave Moonglade to the night elves.", next = "BACK" },
      },
    },
    x7_moon2 = {
      lines = {
        { id = "x7_moon2_l", text = "That a bear's strength is in its patience, not its claws, and that the heart has to be as steady as the body. I think of that when the dream gets loud, though I don't always manage it." },
      },
      choices = {
        { text = "Patience never came easily to me either.", next = "BACK", reply = "Then we'll both keep practising. Hamuul says he's been at it for a hundred winters and still hasn't finished.", fx = { affinity = 1 } },
        { text = "Tell me about something else, Nara.", next = "BACK" },
      },
    },
    x7_moon2_g = {
      lines = {
        { id = "x7_moon2_dr", when = { class = "DRUID" }, text = "Then you heard it too, that the heart must be as steady as the body. I think of it when the dream gets loud, and I hope you will, out in the Barrens." },
      },
      choices = {
        { text = "Patience never came easily to me either.", next = "BACK", reply = "Then we'll both keep practising. Hamuul says he's been at it for a hundred winters and still hasn't finished.", fx = { affinity = 1 } },
        { text = "Tell me about something else, Nara.", next = "BACK" },
      },
    },
    x7_zamah = {
      lines = { { id = "x7_zamah_l", text = "Does she? She keeps her pots by the Pools of Vision under Spirit Rise, and she knows more about the serpentbloom than anyone I've met. I was frightened of her the first week, I'll admit it, and now I take her my questions." } },
      choices = {
        { text = "What frightened you about her at first?", next = "x7_zamah2" },
        { text = "A Forsaken in the Pools of Vision seems wrong to me.", next = "x7_zamah2" },
        { text = "I'd rather hear something else.", next = "BACK" },
      },
    },
    x7_zamah2 = {
      lines = { { id = "x7_zamah2_l", text = "I know what she is. She's dead, she doesn't pretend otherwise, and she smells of the Undercity's alchemy. But serpentbloom grows only in the caverns where the nightmare is strongest, and she's the one who sees what it does to living things." } },
      choices = {
        { text = "The tribes are right to welcome her learning.", next = "BACK", reply = "The tribes have that much right. The Earth Mother never asked whether the hands that study her are warm.", fx = { align = { light = -1 } } },
        { text = "She should study her poisons in her own city.", next = "BACK", reply = "Some of the elders would say the same. I only know she has never once lied to me, which is more than the Druids of the Fang can claim.", fx = { align = { light = 1 } } },
        { text = "Let's talk of other things.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Leaders of the Fang") } }, key = true, text = "I'm Nara Wildmane, and I study with the druids of the Hall of Elders. Lately I dream of the Barrens every night, and in every dream the Druids of the Fang are watching me." },
        { id = "h_sent", when = { questActive = TODO_QUEST("Nara Wildmane") },
          text = "Hamuul sent you to me? Then you've heard some of it already, and he trusts you, so I'll tell you the rest." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Leaders of the Fang") },
          text = "The Druids of the Fang in the Wailing Caverns were once a noble order that meant to heal the Barrens. Now they want to remake that land to match their own twisted dreams, and I see the faces of their four leaders every time I close my eyes." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Leaders of the Fang"), days = 3 } },
          text = "You did it, {name}. My dreams are free of their faces, and you've helped save the Barrens from a cursed future, so I thank you for myself, for the druids of Thunder Bluff, and for the land." },
        { id = "h_after", when = { questDone = TODO_QUEST("Leaders of the Fang") }, text = "I'm Nara Wildmane, and my dreams are my own again. Most nights I dream of nothing at all, and you'd be surprised how precious nothing can be." },
        { id = "h_dr_fang", when = { class = "DRUID", minLevel = 15, maxLevel = 24, ["not"] = { questDone = TODO_QUEST("Leaders of the Fang") } },
          text = "You're a druid, and old enough now to feel the Dream when you sleep, so listen to me before you go near the Barrens oases. The Druids of the Fang were druids just like us once, and the nightmare that took them is still looking for more." },
        { id = "h_cleared", tags = { "news" }, when = { cleared = "Wailing Caverns" }, text = "You've been to the depths of the Wailing Caverns. Did you see Naralex? Did he look peaceful, or was he still trapped in the dream?" },
        { id = "h_dd_serpent", tags = { "news" }, when = { questDone = TODO_QUEST("Serpentbloom") }, text = "Apothecary Zamah told me you brought her serpentbloom out of the caverns, which means you've walked through the place in my dreams. I hope you came out with your sleep unspoiled, because not everyone does." },
      },
      again = {
        { id = "h_again", text = "I'm awake, at least, and the sun's still up. Ask while it is." },
        { id = "h_again2", text = "Stay a while. Talking keeps the dreams away, and the Earth Mother knows I need that." },
      },
      choices = {
        { text = "Who are the Druids of the Fang?", next = "fang" },
        { text = "What are your dreams like?", next = "dreams" },
        { text = "What's it like studying under Hamuul?", next = "hamuul" },
        { text = "I walk the dream too, sometimes.", next = "druid", when = { class = "DRUID" } },
        { text = "How do I keep the nightmare out of my own sleep?", next = "d_sleep", when = { class = "DRUID", minLevel = 15 } },
        { text = "I've seen the caverns. Naralex still sleeps.", next = "naralex", when = { cleared = "Wailing Caverns" } },
        { text = "What can I do?", next = "BUSINESS" },
        { text = "What do you do, the moment you wake from those dreams?", next = "w5_wake" },
        { text = "Have you ever been to Moonglade?", next = "x7_moon" },
        { text = "Apothecary Zamah seems to think highly of you.", next = "x7_zamah" },
        { text = "Sleep well, Nara.", next = "END" },
      },
    },
    w5_wake = {
      lines = { { id = "w5_wake_l", text = "I walk. Out across the bridge to the edge of Elder Rise, where the wind comes straight off the plains, and I stand there until I can smell grass instead of the cavern damp. Some nights the Honor Guard pretend not to see me. Some nights they bring me a blanket." } },
      choices = {
        { text = "Does it help, standing in the wind?", next = "w5_wake2" },
        { text = "My grandmother walked the rises at night too.", next = "BACK", when = { race = "Tauren" }, reply = "Then perhaps it is in our blood, this walking. I find that a comfort, strangely." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w5_wake2 = {
      lines = { { id = "w5_wake2_l", text = "It reminds me which world I am in. In the dream, the Barrens are green and wrong and whispering. Out on the rise, Mulgore is only Mulgore, golden and quiet, with the kodo lowing far below. I hold on to that until the sun comes up, and then I go back to my studies." } },
      choices = {
        { text = "Hold on to the wind, then. It's real.", next = "BACK", reply = "I will. Thank you. It helps to hear someone else say it." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    fang = {
      lines = { { id = "f_default", text = "They were followers of a night elf druid named Naralex, who went into the caverns beneath the Barrens to heal the land through the Emerald Dream. Something went wrong down there, and Naralex fell into a sleep he can't wake from, and his followers turned." } },
      choices = {
        { text = "Turned how?", next = "turned", fx = { learn = { "wailing_caverns" } } },
        { text = "Let me take this another way, Nara.", next = "BACK", fx = { learn = { "wailing_caverns" } } },
      },
    },
    turned = {
      lines = { { id = "t_default", text = "They began to dream his nightmare instead of their own. Now they call themselves the Druids of the Fang, and they twist the caverns' beasts into serpents and raptors that obey them, and they think it's healing." } },
      choices = {
        { text = "Perhaps they can still be saved.", next = "saved" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    saved = {
      big = true,
      lines = { { id = "s_default", text = "Some of the lesser ones, maybe, if Naralex wakes. The four leaders, Cobrahn and Anacondra and Pythas and Serpentis, carry the nightmare in their dream gems, and I don't think anything is left in them to save." } },
      choices = {
        { text = "Then end the four, and spare the rest if we can.", next = "BACK", reply = "Then we think alike, and I'm glad of it. Cut the nightmare out at its root, and maybe the ones it only brushed will wake and find their way home.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "They chose this. End them all.", next = "BACK", reply = "You sound like the dreams sound at their worst, and I don't like hearing it in daylight. Kill the four, yes, but leave me some hope for the rest.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    dreams = {
      lines = { { id = "d_default", text = "I walk the Barrens in my sleep, and the grass is green and wrong, and four faces watch me from the water. Hamuul says it's the Dream reaching out, but it feels more like the Dream is reaching in." } },
      choices = {
        { text = "That sounds frightening.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Maybe the Dream is warning you.", next = "BACK", fx = { trait = { curious = 1 } } },
      },
    },
    hamuul = {
      lines = { { id = "h2_default", text = "He's patient with me, which I don't always deserve. He studied with the night elves, the first of us to do it, and he tells me a druid's first duty is to listen, though I'd rather act." } },
      choices = {
        { text = "Acting without listening gets people killed.", next = "BACK", reply = "Hamuul would like you, and he'd tell me to listen to you, too. I suppose I'm hearing it twice now, so the Earth Mother must mean it.", fx = { align = { order = 1 } } },
        { text = "Sometimes listening is just waiting too long.", next = "BACK", reply = "Yes! That's what I keep telling him, though he only smiles and pours more tea. The Barrens are dying while we sit and listen to the wind.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    druid = {
      lines = { { id = "dr_default", text = "Then be careful in the Barrens. The Dream there is sick, and it'll follow you home if you let it, so wake up somewhere green, where the Earth Mother is still well." } },
      choices = { { text = "I'll be careful.", next = "BACK", fx = { affinity = 2, learn = { "cenarion_circle" } } } },
    },
    d_sleep = {
      big = true,
      lines = {
        { id = "dr_ns_default", text = "Wake somewhere green, the way I told you, and never lie down near the Lushwater or the Stagnant Oasis with your mind open. Hamuul taught me to sing a little herding song to myself before sleep, the kind calves hear, and it sounds foolish, but the nightmare doesn't like simple things." },
        { id = "dr_ns_elf", when = { race = "NightElf" }, text = "Your people have walked the Dream for ten thousand years, so you'll know more tricks than I do. Still, never lie down near the Barrens oases with your mind open, because Naralex was a kaldorei too, and wiser than either of us." },
      },
      choices = {
        { text = "A druid should face the nightmare, not hide from it.", next = "d_sleep2",
          reply = "The Druids of the Fang went down into the caverns to face it, every one of them. Look at what came back up.",
          fx = { align = { order = -1 }, trait = { brave = 1 } } },
        { text = "Then I'll sing the herding song, foolish or not.", next = "BACK",
          reply = "Good! Hamuul will be delighted, and so will I, because it means I'm not the only grown druid humming to herself at night.",
          fx = { affinity = 1, align = { order = 1 }, opinion = { druids = "balance" } } },
        { text = "Let's speak of something else, Nara.", next = "BACK" },
      },
    },
    d_sleep2 = {
      lines = { { id = "dr_ns2_default", text = "I'm not saying never face it, only face it awake, with your feet on the ground and friends at your side. The Dream is a door, and the nightmare is patient, and a druid who walks through that door alone and angry is exactly what it's waiting for." } },
      choices = { { text = "Awake, then, and not alone.", next = "BACK", fx = { affinity = 1 } } },
    },
    naralex = {
      lines = { { id = "n_default", text = "Still sleeping, after everything? Then the nightmare isn't finished with him yet, and I'll keep dreaming about those caverns until Mu'sha shows me otherwise." } },
      choices = { { text = "We'll find a way to wake him.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A druid of the Hall of Elders, young and impatient, or so Hamuul tells me. I'd say determined." } },
    advice = { { id = "tp_ad", text = "Pay attention to your dreams. They're often trying to tell you something you already know." } },
    wailing_caverns = { { id = "tp_wc", text = "Beneath the Barrens, where Naralex sleeps. Don't go down there alone, and don't drink the water.", next = "fang" },
      { id = "tp_wc2", text = "The caverns were meant to be the start of healing the Barrens. Now they're the sickness at its heart." } },
    cenarion_circle = { { id = "tp_cc", text = "The druids of the night elves and of the tauren, together. Hamuul believes in it with his whole heart, and I'm starting to." } },
    emerald_dream = { { id = "tp_emerald_dream", text = "The Dream is where my nightmares come from, I think, and where the Druids of the Fang went wrong. They wanted to heal the Barrens, and instead they let the Dream sicken them." } },
    green_dragons = { { id = "tp_green_dragons", text = "The green dragons guard the doors to the Dream, and I have seen them in my sleep. They are beautiful and terrible, and they never speak." } },
    elune = { { id = "tp_elune", text = "The night elves pray to Elune, and Hamuul says she watches over the druids too. I pray to her sometimes, when the nightmares are bad." } },
    cairne = { { id = "tp_cairne", text = "Cairne is a great chieftain, and he believes in the druids. I hope I can repay his faith by ending the nightmares." } },
    _none = { { id = "tp_none", text = "I haven't dreamed of that one. Ask Hamuul; he's walked the Dream longer than any tauren alive." } },
  },
}
