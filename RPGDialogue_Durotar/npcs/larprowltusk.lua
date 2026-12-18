-- Lar Prowltusk, the Darkspear scout who crept into Kolkar Crag. Voice: bibles/larprowltusk.md
-- Quiet, watchful, and more interested in battles that never happen than in ones that do.
local P = RPGDialogueAPI:Pack("rpgd.durotar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "larprowltusk", id = TODO_NPC("Lar Prowltusk"), name = "Lar Prowltusk",
  bible = "bibles/larprowltusk.md", role = "questgiver", tier = "quest",
  communities = { "senjin" }, temper = { "calm" }, values = { "careful", "loyal" },
  notices = { "stealth", "class" },
  impression = {
    first = "He would rather burn the centaur's battle plans than win the battle.",
    third = "{name} met Lar Prowltusk near Sen'jin Village, a Darkspear scout who uncovered the Kolkar centaur's plan to attack Durotar.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you be back, mon. De ridge be quiet, and it be quiet because of you, so sit a while." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hssh, it be you. Lower your voice, mon, de wind carry, and I not be in de mood to explain myself twice." },
    { id = "g_low", text = "Lower your voice, mon. The wind carry from here to the ridge, and so do careless words." },
    { id = "g_active", when = { questActive = TODO_QUEST("Thwarting Kolkar Aggression") }, text = "Three Kolkar leaders each carry a piece of the plan, mon. Burn all three pieces, or the centaur only lose a little time." },
    { id = "g_done", when = { questDone = TODO_QUEST("Thwarting Kolkar Aggression") }, text = "The ridge be quiet since the Kolkar plans burned, mon, and I like it quiet." },
    { id = "g_away", when = { away = 14 }, text = "You been gone {away}, mon. I watch the ridge the whole time, so I can tell you nothing come over it." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You walk different now, mon, heavier and surer. The Kolkar would see you coming, but they'd think twice about it." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "Somebody say you got caught in a lie, mon. A scout lives on true words, so I listen to yours a little closer today." },
  },

  notice = {
    { id = "n_stealth", cat = "stealth", when = { stealthed = true },
      text = "Quiet steps, mon, but these old ears still catch them. The centaur would not have heard you at all." },
    { id = "n_hunter", cat = "class", when = { class = { "HUNTER", "ROGUE" } },
      text = "You got the quiet feet, I see. Good, because Kolkar Crag be no place for loud ones." },
  },

  start = "hello",
  nodes = {
    x4_harp = {
      lines = {
        { id = "x4_harp_1", text = "De harpies of Razorwind Canyon, mon, who fly over de Kolkar at night an' steal from dem as much as from us. Dey scream when dey see me, an' den de Kolkar know I be close, so I hate dem more dan any centaur." },
      },
      choices = {
        { text = "Have the harpies ever given you away?", next = "x4_harp2" },
        { text = "The harpies might be useful.", next = "BACK", reply = "Useful to whoever dey scream for, mon, an' dey never scream for me." },
        { text = "I'll stay out of the canyon. Something else.", next = "BACK" },
      },
    },
    x4_harp2 = {
      lines = {
        { id = "x4_harp2_1", text = "Twice, mon, an' twice I ran faster dan I ever knew I could. De second time I left my best knife in a centaur's tent, an' I still think about dat knife. If you go dat way, cover your head an' keep low." },
      },
      choices = {
        { text = "I'll keep low.", next = "BACK", reply = "Low, an' quiet, an' never under open sky." },
        { text = "I'll find your knife.", next = "BACK", reply = "Ha! Den you be a better scout dan me, mon.", fx = { affinity = 1 } },
      },
    },
    x4_voljin = {
      lines = {
        { id = "x4_voljin_1", text = "He knows, mon. He told me to watch de Kolkar an' send word to Razor Hill when dey move, an' to burn what I can before de grunts have to bleed for it. Vol'jin don't want de Darkspear spending lives for nothin'." },
      },
      choices = {
        { text = "Does Gar'Thok know?", next = "x4_voljin2" },
        { text = "Vol'jin is wise.", next = "BACK", reply = "Wise an' patient, mon, an' dat be why I go where he points an' don't ask twice." },
        { text = "I'll leave that between you two. Something else.", next = "BACK" },
      },
    },
    x4_voljin2 = {
      lines = {
        { id = "x4_voljin2_1", text = "Gar'Thok knows what I tell him, mon, an' dat be enough for an orc who likes a straight fight. What about you, you a straight fighter or a shadow one?" },
      },
      choices = {
        { text = "A straight fighter. I want them to see me coming.", next = "BACK", reply = "Den you an' Gar'Thok be friends, mon. Just don't stand too close to de plans.", fx = { trait = { brave = 1 } } },
        { text = "A shadow. Nobody sees me coming.", next = "BACK", reply = "Den come see me some night, mon, an' we'll find out.", fx = { trait = { discreet = 1 } } },
        { text = "I'm a rogue. You know the answer.", when = { class = "ROGUE" }, next = "BACK", reply = "Ha! I do, mon. Go burn somethin' important.", fx = { affinity = 1 } },
      },
    },
    w2ration = {
      lines = { { id = "w2rt_default", text = "Dried fish from Sen'jin an' a little cactus fruit, mon, an' never a fire. De Kolkar can smell smoke from de Crag, an' a scout who wants a hot supper be a scout who gets an arrow for dessert." } },
      choices = {
        { text = "Don't you get cold?", next = "w2ration2" },
        { text = "I couldn't go a night without a fire.", next = "BACK", reply = "Den you'd be seen by every centaur from here to de Crag, mon. A scout learns to sit wit' de cold." },
        { text = "Let me ask you about something else, scout.", next = "BACK" },
      },
    },
    w2ration2 = {
      lines = {
        { id = "w2rt2_rogue", when = { class = "ROGUE" }, text = "Every night, mon, an' you'll learn it too if you work de shadows. De trick be to stop fightin' de cold an' let it sit wit' you like an old dog. It keeps you awake, an' awake be what keeps you alive." },
        { id = "w2rt2_default", text = "Every night, mon. De trick be to stop fightin' de cold an' let it sit wit' you like an old dog. It keeps you awake, an' awake be what keeps a scout alive." },
      },
      choices = { { text = "A hard way to live.", next = "BACK" }, { text = "I had something else on my mind.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Lar Prowltusk, scout of the Darkspear. I watch the ridge to the west, because over it be Kolkar Crag, and the centaur there got more on their minds than raiding." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Thwarting Kolkar Aggression") },
          text = "Lower your voice, {class}. Last night while the Kolkar were out raiding, I crept into their village and found their plans, and the dirty beasts mean to strike at Durotar's trolls and orcs in three places at once." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Thwarting Kolkar Aggression"), days = 3 } },
          text = "All three plans be ashes, mon, and the Kolkar must start over with nothing. You spared a lot of warriors a fight they didn't need, and that be the best kind of victory." },
        { id = "h_later", when = { questLater = { TODO_QUEST("Thwarting Kolkar Aggression"), days = 10 } },
          text = "The Kolkar still ride the ridge some nights, mon, but they ride like centaur with no plan. There will be blood before this be done, but less of it than there would have been." },
        { id = "h_troll", when = { race = "Troll" }, text = "A cousin, ya, good. Sit low beside me, and watch the ridge while we talk." },
      },
      again = {
        { id = "h_again", text = "Keep it soft, mon." },
        { id = "h_again2", text = "Quiet now, mon, de ridge got ears." },
      },
      choices = {
        { text = "What are the centaur planning?", next = "plans" },
        { text = "How do you watch them without being seen?", next = "sneak" },
        { text = "Is Durotar worth that much to the centaur?", next = "kolkar" },
        { text = "I move unseen too. Let me scout the Crag.", next = "rogue", when = { class = "ROGUE" } },
        { text = "I'll see what needs doing.", next = "BUSINESS" },
        { text = "What do you eat, watching the ridge all night?", next = "w2ration" },
        { text = "What else do you watch, besides the centaur?", next = "x4_harp" },
        { text = "Does Vol'jin know about your work?", next = "x4_voljin" },
        { text = "I'll keep my voice down. Farewell.", next = "END" },
      },
    },
    plans = {
      lines = { { id = "p_default", text = "A three-tiered attack, mon, written out on hides. The Kolkar split the plans among three of their leaders, so no one centaur carry the whole thing, and that be clever for a beast that smell like that." } },
      choices = {
        { text = "Then we kill the three leaders.", next = "plans_kill" },
        { text = "Wouldn't it be simpler to warn Razor Hill and let them come?", next = "plans_wait" },
      },
    },
    plans_kill = {
      lines = { { id = "pk_default", text = "Kill them if you must, but burn the plans, because that be the part that matter. A dead leader get replaced by morning, but a lost plan cost the Kolkar the whole season." } },
      choices = {
        { text = "Then the plans burn. Something else.", next = "BACK" },
        { text = "Why do you care so much about the plans?", next = "bloodshed" },
      },
    },
    plans_wait = {
      lines = { { id = "pw_default", text = "Gar'Thok in Razor Hill would love that, mon, a big fight on open ground. But every warrior who fall on that ground be one the Horde lose for nothing, when we could have stopped it with a torch." } },
      choices = {
        { text = "Then we stop it with a torch.", next = "BACK", reply = "Dat be de plan, mon, an' de Kolkar won't know it until de smoke reaches dem." },
        { text = "Let me ask you about something else, Lar.", next = "BACK" },
      },
    },
    bloodshed = {
      big = true,
      lines = { { id = "b_default", text = "Sand in Tanaris and blood in these times, mon, and there will be plenty of both before we be through. The Darkspear lose too many already, on the isles and before that in the jungle, and I won't spend more where I don't have to." } },
      choices = {
        { text = "A war won without bloodshed is the best kind.", next = "BACK", reply = "Dat be the best kind, mon, and the hardest to find. The Darkspear been bleeding long enough, so I hunt for it every day.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Some blood should be spilled. They'd spill ours.", next = "BACK", reply = "They would, and they will, if we let them. When the time come, I'll spill it gladly, but not one drop before.", fx = { align = { honor = -1 } } },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    sneak = {
      lines = { { id = "s_default", text = "The Kolkar raid at night and leave the old ones and the young ones behind, so the village be half empty. I wait in the brush until the fires burn low, and then I walk in like I belong there, which be the whole trick." } },
      choices = {
        { text = "That took nerve.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to learn that myself.", next = "teach" },
      },
    },
    teach = {
      lines = { { id = "te_default", text = "Patience be the whole lesson, mon, and nobody want to learn it. Sit in the brush until your legs hurt, then sit some more, and then you be ready." } },
      choices = { { text = "I'll practice. Something else.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
    kolkar = {
      lines = { { id = "k_default", text = "The centaur been in these lands longer than us, mon, and they don't like sharing them with orcs and trolls. The Kolkar raid the caravans and the farms, and now they think they got enough spears to take more." } },
      choices = {
        { text = "They were here first. Maybe they have a claim.", next = "BACK", reply = "A claim, maybe, but they make it with spears on our caravans. Speak to the spirits about it, {class}, and see what they say.", fx = { align = { order = -1 } } },
        { text = "This land is the Horde's now. That's the end of it.", next = "BACK", reply = "Dat be what the Warchief say, and I stand with him. The Kolkar going to learn it, one way or the other, and I'd rather it be the quiet way.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    rogue = {
      lines = { { id = "r_default", text = "Maybe so, mon, because you got the feet for it. Go in when the fires burn low, and remember the plans be the prize, not the throats." } },
      choices = { { text = "The plans first. I understand.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A Darkspear scout, mon. I watch, I listen, and I come back, and most scouts only manage two of those." } },
    advice = { { id = "tp_ad", text = "Lower your voice, mon. The Kolkar hear a loud mouth from a mile off, and so do the vultures." } },
    echo_isles = { { id = "tp_isles", text = "I can see them from the shore, mon, but I don't look long. A scout keep his eyes on the danger in front of him." } },
    centaur = { { id = "tp_centaur", text = "The Kolkar at the Crag think Durotar be empty because it red and dry. Dey wrong, mon, and I got the battle plans to prove it, though I'd rather they never need usin'." } },
    darkspear = { { id = "tp_darkspear", text = "My people cross the sea with Thrall, and we been payin' him back since. I be Darkspear to my bones, and I watch the ridge so Sen'jin can sleep." } },
    voljin = { { id = "tp_voljin", text = "Vol'jin don't say much he don't mean, mon. When he tells me to watch the ridge, I watch the ridge, and I don't ask why." } },
    thrall = { { id = "tp_thrall", text = "The Warchief save us from the murlocs and the humans both, back on the islands. A troll don't forget a debt like that, and a Darkspear don't let anyone else forget it either." } },
    _none = { { id = "tp_none", text = "That be nothing I scouted, mon. Ask somebody who sit by a fire, not in a bush." } },
  },
}
