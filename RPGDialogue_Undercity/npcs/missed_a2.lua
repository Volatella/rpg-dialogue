-- Undercity folk the rosters missed, part two: the last of the ring's auctioneers, the War Quarter's apprentice smith,
-- fletcher, pit fighter and spectators, the Apothecarium's doctors and their zombie, and a few who only walk the city.
-- Voice: bibles/missed_a.md
local P = RPGDialogueAPI:Pack("rpgd.undercity")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Boyle: zombie in the Apothecarium, a flask always in hand.
P:NPC {
  key = "uc_boyle", id = TODO_NPC("Boyle"), name = "Boyle", gender = "male",
  bible = "bibles/missed_a.md", role = "worker", tier = "service",
  communities = { "undercity", "apothecarium" }, temper = { "slow", "placid" }, values = { "obedient" },
  notices = { "craft" },
  impression = {
    first = "Boyle is a zombie who stands in the Apothecarium holding a flask very level, as he was told to. He talks about the flask and about very little else, and he seems content with that.",
    third = "{name} met Boyle, the zombie who minds a flask in the Apothecarium.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Friend is back! Boyle is still holding the flask very level. Boyle would wave, but he must not." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Please do not come close to Boyle. Last time Boyle nearly spilled. Boyle remembers." },
    { id = "g_default", text = "Boyle is holding the flask, and he must not spill it. You can talk, but please do not bump Boyle." },
    { id = "g_back", when = { metBefore = true }, text = "Boyle saw you before, and Boyle did not spill it then either." },
  },
  notice = {
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy" },
      text = "You smell like the green room. You are a potion person, so you know why Boyle has to hold still." },
  },
  start = "hello",
  nodes = {
    d2_doctors = {
      lines = {
        { id = "d2_doctors_1", text = "Sometimes. They say hold it higher, and Boyle holds it higher, and they say good, and they write in their books. The tall doctor with the cold voice says Boyle is the best holder they have ever had." },
      },
      choices = {
        { text = "Who is the tall doctor?", next = "d2_doctors2" },
        { text = "He sounds important. Who is he?", next = "d2_doctors2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    d2_doctors2 = {
      lines = {
        { id = "d2_doctors2_1", text = "The others call him Master Faranell, and they stand up straight when he walks past. He looked at Boyle's flask once and said it was coming along nicely, and Boyle felt proud, though he does not know what it is coming along to." },
      },
      choices = {
        { text = "Maybe better not to know.", next = "BACK", reply = "Boyle thinks so too. Knowing is for the doctors, and holding is for Boyle." },
        { text = "Ask Boyle something else.", next = "BACK" },
      },
    },
    d2_see = {
      lines = {
        { id = "d2_see_1", text = "Boyle sees the green water, and the doctors going in and out, and the cages along the wall. Sometimes there are living people in the cages, and they are very loud, and then later they are quiet." },
      },
      choices = {
        { text = "What happens to them?", next = "d2_see2" },
        { text = "That's a grim view. Where do the quiet ones go?", next = "d2_see2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    d2_see2 = {
      lines = {
        { id = "d2_see2_1", text = "Boyle does not know. The doctors take them through the door at the back, and Boyle is not allowed through the door, because the flask must stay here. Boyle is glad about the door, a little." },
      },
      choices = {
        { text = "Stay on this side, Boyle.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    d2_well = {
      lines = {
        { id = "d2_well_1", text = "Thank you. Nobody says that to Boyle except Algernon, and Algernon says it to the flowers too. Boyle will hold the flask even more level now." },
      },
      choices = {
        { text = "Keep it up.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Boyle holds the flask for the doctors until they want it. It is a careful job, and they gave it to Boyle because Boyle does not get bored." },
      },
      again = {
        { id = "h_again", text = "Boyle is still here, and the flask is still full." },
        { id = "h_again2", text = "You can ask another thing. Boyle is not going anywhere." },
      },
      choices = {
        { text = "What's in the flask?", next = "flask" },
        { text = "How long have you been holding it?", next = "long" },
        { text = "Do you know Algernon?", next = "algernon" },
        { text = "Do you remember anything before the flask?", next = "by_before" },
        { text = "Do the doctors talk to you?", next = "d2_doctors" },
        { text = "What can you see from where you stand?", next = "d2_see" },
        { text = "You're doing well, Boyle.", next = "d2_well", when = { race = "Scourge" } },
        { text = "Hold steady, Boyle.", next = "END" },
      },
    },
    flask = {
      lines = { { id = "f_default", text = "It is green, and it is warm, and sometimes it moves when Boyle is not moving. The doctors said not to drink it, and Boyle said he would not, and he has not." } },
      choices = {
        { text = "What happens if it spills?", next = "spill" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    spill = {
      lines = { { id = "s_default", text = "There was another one who held the flask before Boyle, and he spilled it. Now there is a mark on the floor over there, and the doctors walk around it." } },
      choices = { { text = "Then I'll stand well back. Something else.", next = "BACK" } },
    },
    long = {
      lines = { { id = "l_default", text = "Boyle does not count the days, because the lamps down here never go out. He thinks it has been a long time, since the doctor with the loud voice has changed his coat twice." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    algernon = {
      lines = { { id = "a_default", text = "Algernon is the other slow one, and he has the flowers. He walks past with the herbs and says good morning to Boyle every time, even when it is not morning, and Boyle likes that." } },
      choices = { { text = "It's good to have a friend. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    by_before = {
      lines = { { id = "by_b_default", text = "Boyle remembers a cart, and a horse that did not like Boyle. Then there was a long walking, with many others, and somebody shouting inside Boyle's head. Then the shouting stopped, and the doctors came, and the flask came." } },
      choices = {
        { text = "Who was shouting inside your head?", next = "by_shout" },
        { text = "That shouting was the Lich King. I heard it too.", next = "BACK", when = { race = "Scourge" }, reply = "You heard it too? Then you know why Boyle likes the quiet flask better." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    by_shout = {
      lines = { { id = "by_s_default", text = "Boyle does not know the name. It was very big and very cold, and it wanted Boyle to bite people. Boyle did not want to bite people, but Boyle did anyway. Now Boyle holds the flask, and nobody wants Boyle to bite anybody." } },
      choices = {
        { text = "Do you like the doctors better than the shouting?", next = "by_stance" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    by_stance = {
      lines = { { id = "by_st_default", text = "The doctors are not kind, but they are quiet. They say Boyle is useful. Boyle thinks useful is a good thing to be. Do you think useful is a good thing to be?" } },
      choices = {
        { text = "Yes, Boyle. Doing your task well is a fine thing.", next = "BACK", reply = "Boyle thinks so too. Boyle will hold the flask very well.", fx = { align = { order = 1 } } },
        { text = "You should choose your own task, Boyle.", next = "BACK", reply = "Choose? Boyle will think about that. Slowly, so the flask does not spill.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    scourge = { { id = "tp_scourge_x", text = "The big cold shouting. Boyle does not want to hear it again." } },
    advice = { { id = "tp_advice_x", text = "Hold it level. That is all Boyle knows, and it is enough." } },
    background = { { id = "tp_bg", text = "Boyle woke up, and somebody put a flask in his hand. That is all of it." } },
    _none = { { id = "tp_none", text = "Boyle does not know that. Boyle knows the flask." } },
  },
}

-- Cedric Stumpel: wanders the Rogues' Quarter.
P:NPC {
  key = "uc_cedric_stumpel", id = TODO_NPC("Cedric Stumpel"), name = "Cedric Stumpel", gender = "male",
  bible = "bibles/missed_a.md", role = "citizen", tier = "service",
  communities = { "undercity" }, temper = { "wary", "sly" }, values = { "secretive" },
  notices = { "class" },
  impression = {
    first = "Cedric Stumpel drifts about the Rogues' Quarter with no stall and no errand, and he looks at a stranger's purse before he looks at the stranger's face. He answers a question with another one more often than not.",
    third = "{name} met Cedric Stumpel, who wanders the Rogues' Quarter and gives very little away.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are again, quiet as you like. Did you miss me, or only the conversation?" },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Walking loudly again, are we? Is it me you've come to bother, or are you lost?" },
    { id = "g_default", text = "You're walking loudly for this quarter, friend. Was it me you wanted, or only somebody like me?" },
    { id = "g_back", when = { metBefore = true }, text = "The same face twice in one quarter. I shall start to think you're following me." },
    { id = "g_rogue", when = { class = "ROGUE" }, text = "I didn't hear you come up, and I don't say that to many. What does the trade want with old Cedric?" },
  },
  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You've been keeping your purse on the inside since you came down the stairs. Good, because somebody taught you properly." },
  },
  start = "hello",
  nodes = {
    x3_vantal = {
      lines = {
        { id = "x3_vantal_1", text = "Did I? Then you were listening, which I'll remember. Graham Van Talen teaches engineering by the far wall, and every so often a small part of the Rogues' Quarter goes up in smoke, and every rogue in it reaches for a dagger before remembering it's only a lesson." },
      },
      choices = {
        { text = "Does anyone ever get hurt?", next = "x3_vantal2" },
        { text = "Rogues and engineers. A lively quarter. Something else.", next = "BACK" },
      },
    },
    x3_vantal2 = {
      lines = {
        { id = "x3_vantal2_1", text = "Hurt? Ask the eyebrows of half the quarter, which haven't grown back since spring. Nobody's died of it yet, which down here counts as a remarkable safety record, and the Deathstalkers like the noise, since it covers a great deal of quieter business." },
      },
      choices = {
        { text = "Clever, using the noise. Something else, Cedric.", next = "BACK" },
        { text = "So the explosions are on purpose?", next = "BACK", reply = "Did I say that? I don't believe I did. Why would you think I did?" },
      },
    },
    x3_why = {
      lines = {
        { id = "x3_why_1", text = "Haven't I? I was waiting to see whether you'd tell me, since most do, eventually. Well, then: what brings you to the Rogues' Quarter, of all the corners of this city?" },
      },
      choices = {
        { text = "I'm a rogue. Where else would I be?", next = "BACK", when = { class = "ROGUE" }, reply = "Somewhere you'd be noticed less, if you were a good one. Still, it's a fine place to be seen not being noticed." },
        { text = "I got lost on the way to the bank.", next = "BACK", reply = "Did you? The bank's the other way, and you'd know that, since you walked past it. I like a liar with a sense of humour.", fx = { trait = { witty = 1 } } },
        { text = "That's my business, not yours.", next = "BACK", reply = "Good answer. The quarter respects a closed mouth, and so do I, though I'll go on wondering.", fx = { trait = { discreet = 1 } } },
        { text = "Would you believe me if I told you?", next = "x3_why2" },
      },
    },
    x3_why2 = {
      lines = {
        { id = "x3_why2_1", text = "Probably not, friend, since a stranger who wanders in here for no reason is either a fool or a very good liar. Fools I can help and liars I can sell, so either way your being here is worth something to someone, which ought to comfort you." },
      },
      choices = {
        { text = "Oddly, it doesn't. Something else.", next = "BACK" },
        { text = "Mind how you go, Cedric.", next = "END" },
      },
    },
    w3_price = {
      lines = {
        { id = "w3_price_1", text = "Depends on the secret, friend, and on who you are. For a stranger, a silver, and I'll give you one that's worth about that much, which is that you're not the only one in this quarter who watches feet." },
      },
      choices = {
        { text = "Who else watches feet?", next = "w3_gothard" },
        { text = "I'll keep my silver.", next = "BACK", reply = "Wise. Most secrets down here are worth less than the coin, and the rest are worth more than your life." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w3_gothard = {
      lines = {
        { id = "w3_gothard_1", text = "Gothard Winslow, the old tracker, who reads the floor the way I read faces. We've never spoken, him and me, but we nod, and I'd wager he knows I've been talking to you before you've reached the end of the bridge." },
      },
      choices = {
        { text = "Then I'll walk carefully. Something else.", next = "BACK" },
      },
    },
    ylife = {
      lines = { { id = "ylife_x", text = "Where did I live? Why does anyone ask that, here? Stratholme, since you insist, over a chandler's shop on the market road. I watched the square from my window for thirty years, and I never got out of the habit." } },
      choices = {
        { text = "Were you there when Stratholme fell?", next = "ystrat" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ystrat = {
      lines = { { id = "ystrat_x", text = "Was I? I watched the prince's soldiers come through the gate, and I drew my shutters, and I don't remember much after. Have you ever wondered whether the ones who drew their shutters deserved what came next?" } },
      choices = {
        { text = "No. They were victims, nothing more.", next = "BACK", reply = "Kind of you. Do you say that because it's true, or because it's easier?", fx = { align = { light = 1 } } },
        { text = "Perhaps. Doing nothing is a choice too.", next = "BACK", reply = "Hard words. I think them every night, so I can hardly argue.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yworst = {
      lines = { { id = "yworst_x", text = "The worst? A cutpurse who robbed an apothecary, and was sent for by the Society the next morning. Nobody's seen him since. Do you see why I only watch, and never touch?" } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    yspies = {
      lines = { { id = "yspies_x", text = "Would I tell you if I did? Let's say that a man who watches the Rogues' Quarter all day finds his observations are sometimes worth a meal, and that the people who buy them prefer not to be named." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Cedric Stumpel, and that's as much as I give away for nothing. I walk this quarter because I like to know who else is walking it, and tonight that seems to be you." },
        { id = "yh_rogue", when = { class = "ROGUE" }, text = "One of the trade, then. You walked in with your hand near your purse, which is wise in this quarter." },
      },
      again = {
        { id = "h_again", text = "Still here? Ask, then, and I'll see whether it's worth an answer." },
        { id = "h_again2", text = "The round can spare me a minute, and so can the eyes on it." },
      },
      choices = {
        { text = "What do you do down here?", next = "work" },
        { text = "You watch people very closely.", next = "watch" },
        { text = "Who runs this quarter?", next = "runs" },
        { text = "Does Mennet Carkad have work for one of us?", next = "trade", when = { class = "ROGUE" } },
        { text = "Where did you live before?", next = "ylife" },
        { text = "What's the worst thing you've seen here?", next = "yworst" },
        { text = "Do you work for the Dark Lady's spies?", next = "yspies" },
        { text = "What would a secret of yours cost me?", next = "w3_price" },
        { text = "You mentioned the Van Talens blowing things up.", next = "x3_vantal" },
        { text = "You haven't asked why I'm here, Cedric.", next = "x3_why" },
        { text = "Mind how you go, Cedric.", next = "END" },
      },
    },
    work = {
      lines = { { id = "w_default", text = "I walk, I listen, and now and then I mention what I've heard to people who find it useful. It's not a trade with a title, which is rather the best thing about it." } },
      choices = {
        { text = "Mention it to whom?", next = "whom" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    whom = {
      lines = { { id = "wh_default", text = "Now that would be giving it away for nothing, wouldn't it? I'll say only that the Deathstalkers like to know who comes and goes, and that I've never yet been short of boot leather." } },
      choices = { { text = "Understood. Something else.", next = "BACK" } },
    },
    watch = {
      lines = { { id = "wa_default", text = "It's an old habit, from a life spent in places where you counted the exits before you ordered a drink. Dying cured me of the drink, but the counting seems to have stayed." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    runs = {
      lines = { { id = "r_default", text = "Nobody does, officially, and Mennet Carkad does in every way that matters. The trainers teach, the Moores tan their hides, the Van Talens blow things up, and all of them step aside when he walks by." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    trade = {
      lines = { { id = "t_default", text = "He always has, for hands that are quick and mouths that stay shut. Go and stand where he can see you, say little, and let him decide what you're good for." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
  },
  topics = {
    stratholme = { { id = "ytp_strat", text = "Stratholme? Who wants to know, and why? It burned. Leave it there." } },
    rogues_quarter = { { id = "ytp_rq", text = "Every purse in this quarter has two owners, the one carrying it and the one watching it. Which are you?" } },
    background = { { id = "tp_bg", text = "I've been a good many things in a good many ports, and I answer for none of them now. Death wipes a slate very clean." } },
    _none = { { id = "tp_none", text = "I might know, and I might not. Either way, it isn't the kind of thing I say aloud." } },
  },
}

-- Chloe Curthas: spectator at the War Quarter's fighting pit; kin to Angela Curthas, the warrior trainer.
P:NPC {
  key = "uc_chloe_curthas", id = TODO_NPC("Chloe Curthas"), name = "Chloe Curthas", gender = "female",
  bible = "bibles/missed_a.md", role = "citizen", tier = "service",
  communities = { "undercity" }, temper = { "sharp", "critical" }, values = { "competitive" },
  notices = { "class" },
  impression = {
    first = "Chloe Curthas watches the pit fights with her arms folded and finds fault with every stroke. She has a warrior trainer for a kinswoman, and she has borrowed all of the opinions and none of the lessons.",
    third = "{name} met Chloe Curthas, a sharp-tongued spectator at the War Quarter's fighting pit.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You're back! Good, watch Tyler's feet with me; you're the only one here who listens." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Did you learn to watch the feet yet, or are you still staring at the blades?" },
    { id = "g_default", text = "If you've come to watch, watch Tyler's feet. Everyone here stares at the blades, and they miss the whole of it." },
    { id = "g_back", when = { metBefore = true }, text = "Back at the rail? Then you've sense, or at least a taste for blood, and either will do." },
    { id = "g_warrior", when = { class = "WARRIOR" }, text = "Warrior? Good, then you can tell Andrew that I'm right about footwork, since he won't hear it from me." },
  },
  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "Angela would have you run the stairs in that armour before she taught you a thing. She says a tired fighter is the only honest one." },
  },
  start = "hello",
  nodes = {
    x3_learn = {
      lines = {
        { id = "x3_learn_1", text = "Where the feet go, never where the blade goes, because a blade only goes where the feet have already decided. Watch Tyler's left heel when the ghoul comes through the gate and you'll see the whole fight before it happens, and then you'll understand why Andrew loses money every week." },
      },
      choices = {
        { text = "And Edward's feet?", next = "x3_learn2" },
        { text = "Watch the heel. I'll remember that. Something else.", next = "BACK" },
      },
    },
    x3_learn2 = {
      lines = {
        { id = "x3_learn2_1", text = "Planted like a fencepost, which is a fine thing when what's coming at you is slow and stupid, and a very bad thing when it isn't. I'll grant him this, though: nothing has ever knocked him over, and that includes the abomination, which knocked over the wall behind him." },
      },
      choices = {
        { text = "A fencepost with a sword. Something else, Chloe.", next = "BACK" },
        { text = "Angela would be proud of that eye.", next = "BACK", reply = "Angela would tell me to stop talking and pick up a sword. But thank you, all the same." },
      },
    },
    x3_you = {
      lines = {
        { id = "x3_you_1", text = "Since you walked up, yes, and you'll not like all of it. You stand with your weight on your heels, which tells me you're used to stepping back before you step in, so which are you, a fighter who waits or one who rushes?" },
      },
      choices = {
        { text = "I wait, then strike once.", next = "BACK", reply = "I thought so. Patient, like Edward, only lighter on your feet, and don't let anyone talk you out of it.", fx = { trait = { cautious = 1 } } },
        { text = "I rush. Waiting gets you killed.", next = "BACK", reply = "Then fix your heels, because right now your body's arguing with your nerve, and your body is winning.", fx = { trait = { brave = 1 } } },
        { text = "I'd rather you didn't read me like that.", next = "x3_you2" },
      },
    },
    x3_you2 = {
      lines = {
        { id = "x3_you2_1", text = "Then don't stand at the rail of a fighting pit beside a woman who's done nothing but read fighters since she was a girl. Everyone here reads everyone, {class}; I'm only rude enough to say it aloud." },
      },
      choices = {
        { text = "Fair enough. Read away. Something else.", next = "BACK" },
        { text = "Enjoy the bout, Chloe.", next = "END" },
      },
    },
    w3_bets = {
      lines = {
        { id = "w3_bets_1", text = "Every night, and Andrew and Marla bet against each other every round and lose to each other in turns. I never wager a copper, because I know who'll win, and knowing takes all the fun out of losing money." },
      },
      choices = {
        { text = "If you know, why not bet and win?", next = "w3_win" },
        { text = "You don't seem to enjoy much at all.", next = "BACK", reply = "I enjoy being right. It's a quieter pleasure than shouting at the sand, but it lasts longer." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w3_win = {
      lines = {
        { id = "w3_win_1", text = "And lose my audience? They'd stop asking my opinion and start asking for my winnings back, and I'd rather be listened to than rich. Besides, Brother Malach doesn't care for wagering, and I'd not like him to summon something just for me." },
      },
      choices = {
        { text = "Sensible. Something else.", next = "BACK" },
      },
    },
    ylife = {
      lines = { { id = "ylife_x", text = "I sold ribbons in a Lordaeron market and watched the tourney grounds every holiday. I knew every knight's colours and every flaw in their seat. Nobody ever asked my opinion then, either." } },
      choices = {
        { text = "What frightens you now?", next = "yworry" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yangela = {
      lines = { { id = "yangela_x", text = "Angela trains real warriors and tells me to pick up a blade or hush. She doesn't understand that some of us are born to see a fight, not fight it. Every great general watched from a hill, didn't they?" } },
      choices = {
        { text = "Angela's right, you should fight. Has Malach never offered?", next = "ymalach" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ymalach = {
      lines = { { id = "ymalach_x", text = "He did offer, once, against a single Scarlet captive with a broken arm. I said no. I told myself it was because the fight was beneath me, but my hands were shaking and I think he saw it." } },
      choices = {
        { text = "Good. A crippled prisoner is no fair fight.", next = "BACK", reply = "I'd only ever said it to myself. Thank you for saying it aloud.", fx = { align = { honor = 1 } } },
        { text = "A Scarlet is a Scarlet. You should've taken it.", next = "BACK", reply = "Perhaps I should have. Angela would say the same, and I'd hate that you agreed with her.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yworry = {
      lines = { { id = "yworry_x", text = "What frightens me is that I'll stand at this rail forever, being clever about other people's courage. The dead have a long time to regret things, and I'm building up quite a list." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Chloe Curthas. I come for the fighting, and I stay for the pleasure of telling Andrew Hartwell he has backed the wrong man again. Tyler is the better of the two, and anyone with eyes can see it." },
        { id = "yh_warrior", when = { class = "WARRIOR" }, text = "Warrior! Finally, someone who might agree with me that Edward drops his guard on every third swing." },
      },
      again = {
        { id = "h_again", text = "Talk while they're resetting the sand, and watch Tyler's left foot." },
        { id = "h_again2", text = "I'm watching the gate while I listen, so don't take it personally." },
      },
      choices = {
        { text = "You'd back Tyler over Edward?", next = "tyler" },
        { text = "Curthas. You're related to the trainer?", next = "angela" },
        { text = "Have you ever fought down there yourself?", next = "fought" },
        { text = "Footwork wins fights. You're right.", next = "right", when = { class = "WARRIOR" } },
        { text = "What did you do in life?", next = "ylife" },
        { text = "Does Angela take you seriously?", next = "yangela" },
        { text = "Would you fight if Malach let you?", next = "ymalach" },
        { text = "Do people bet on these bouts?", next = "w3_bets" },
        { text = "What should I learn from watching the pit?", next = "x3_learn" },
        { text = "You've a sharp eye. Ever turned it on me?", next = "x3_you" },
        { text = "Enjoy the bout.", next = "END" },
      },
    },
    tyler = {
      lines = { { id = "t_default", text = "Edward stands his ground and trades blows, which looks very fine until the abomination comes out. Tyler never stops moving, and against a thing with a cleaver on a chain, that's all that keeps your arms attached." } },
      choices = {
        { text = "Has the abomination ever won?", next = "abom" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    abom = {
      lines = { { id = "a_default", text = "Not against those two together, not yet. Brother Malach keeps stitching it back up in the hope that one day it will, and I think half this crowd comes to be here when it does." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    angela = {
      lines = { { id = "an_default", text = "Angela Curthas is my kin, and she trains the Dark Lady's warriors across the quarter. She says I've the eye for it and none of the discipline, and she says it at every family occasion we still have." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    fought = {
      lines = { { id = "f_default", text = "Never once, so don't smirk at me for it. I know exactly what should be done down there, and I know just as well that my arms wouldn't do it, which is more self-knowledge than Andrew has ever managed." } },
      choices = { { text = "Knowing it is half of it. Something else.", next = "BACK" } },
    },
    right = {
      lines = { { id = "r_default", text = "Thank you! Say it again, and louder, in the direction of the man with the big mouth on my left." } },
      choices = { { text = "I'll leave that war to you.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    angela_curthas = { { id = "ytp_angela", text = "Angela's the warrior in the family. I'm the one who tells her what she did wrong." } },
    the_pit = { { id = "ytp_pit", text = "The pit is the only honest place in the War Quarter. Everyone shows you exactly what they're worth." } },
    background = { { id = "tp_bg", text = "The Curthas family kept arms for the old kingdom, and Angela keeps them for the new one. I keep the commentary." } },
    _none = { { id = "tp_none", text = "I've no idea. Ask me about a fight, and I'll tell you who ought to have won it." } },
  },
}

-- Davitt Hickson: strolls the Magic and Trade Quarters with Selina Pickman and Reginald Grimsford.
P:NPC {
  key = "uc_davitt_hickson", id = TODO_NPC("Davitt Hickson"), name = "Davitt Hickson", gender = "male",
  bible = "bibles/missed_a.md", role = "citizen", tier = "service",
  communities = { "undercity" }, temper = { "idle", "sardonic" }, values = { "sociable" },
  notices = { "race" },
  impression = {
    first = "Davitt Hickson walks the Magic and Trade Quarters with two companions and no evident purpose, passing remarks on everything he sees. He treats the Undercity as a promenade and its citizens as the entertainment.",
    third = "{name} met Davitt Hickson, who strolls the Undercity with Selina Pickman and Reginald Grimsford.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Our fellow walker returns! Fall in, do; we're going round a third time and could use the conversation." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ah, you again. We're walking the other way today, I think, the far side of the canal." },
    { id = "g_default", text = "Good day to you. Fall in beside us if you like, since we're only walking, and we've been round twice already." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, it's you again. We've done another circuit since, and I can report that nothing has improved." },
    { id = "g_living", when = { ["not"] = { race = "Scourge" } }, text = "A living visitor, in our humble sewer! Selina, Reginald, do come and see, and try not to stare at the breathing." },
  },
  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "An orc, come down from all that red dust. You'll find our climate damp and our company drier." },
  },
  start = "hello",
  nodes = {
    x3_garden = {
      lines = {
        { id = "x3_garden_1", text = "Roses along the east wall, a fountain from King Terenas's grandfather's day that nobody liked, and a hedge maze in which I once lost a fiancée for an entire afternoon. She married someone with a better sense of direction in the end, and the maze is ash now, and I find I miss neither of them as much as the fountain." },
      },
      choices = {
        { text = "Have you been back up to see the ruins?", next = "x3_garden2" },
        { text = "You miss an ugly fountain. Very Forsaken. Something else.", next = "BACK" },
      },
    },
    x3_garden2 = {
      lines = {
        { id = "x3_garden2_1", text = "Once, with Selina, who said it was vulgar to visit one's own past, and Reginald, who agreed with her and then wept quite openly by the gate. The fountain is still there, cracked through and full of rainwater, and I sat on its rim for an hour pretending to feed ducks that weren't there." },
      },
      choices = {
        { text = "That's a strange kind of comfort. Something else.", next = "BACK" },
        { text = "You should take Reginald again.", next = "BACK", reply = "Perhaps I should. He'd agree, of course, since I'd be the last to speak.", fx = { trait = { kind = 1 } } },
      },
    },
    x3_leisure = {
      lines = {
        { id = "x3_leisure_1", text = "It is one, and harder than it looks, since one must be entertaining without ever appearing to try. And you, {class}, when you are not off killing things for the Horde, what do you do with an idle hour?" },
      },
      choices = {
        { text = "Read, when I find something worth it.", next = "BACK", reply = "Then come and walk with us one day, and I'll lend you the only three books I own. Two of them are dreadful.", fx = { trait = { curious = 1 } } },
        { text = "I don't have idle hours.", next = "BACK", reply = "How dreadful for you. I shall take one in your honour this afternoon and think of you working.", fx = { trait = { stern = 1 } } },
        { text = "What would you suggest I try?", next = "x3_leisure2" },
      },
    },
    x3_leisure2 = {
      lines = {
        { id = "x3_leisure2_1", text = "Find a bench in the Trade Quarter near the auction house, sit, and watch Bauhaus count other people's money, because it's better than any play. Selina says I have the attention of a moth, but even she admits the auctioneers are good theatre." },
      },
      choices = {
        { text = "I'll try the auction house bench. Something else.", next = "BACK" },
        { text = "Enjoy your walk, Davitt.", next = "END" },
      },
    },
    w3_gossip = {
      lines = {
        { id = "w3_gossip_1", text = "Royal Overseer Bauhaus fined a goblin from the zeppelin tower for spitting in the canal, and the goblin paid in copper pieces, one at a time, while singing. It took an hour and a half, and I've not enjoyed anything so much since I died." },
      },
      choices = {
        { text = "What did Bauhaus do?", next = "w3_bauhaus" },
        { text = "You live for scandal, Hickson.", next = "BACK", reply = "I live for nothing, strictly speaking, but scandal makes a very fine substitute." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w3_bauhaus = {
      lines = {
        { id = "w3_bauhaus_1", text = "He counted every coin aloud, and wrote a receipt, and thanked the fellow for his custom, which is either the driest joke in the Undercity or no joke at all. Selina insists it was a joke, and Reginald insists Bauhaus has never made one, and we've talked of nothing else for two laps." },
      },
      choices = {
        { text = "I'd side with Reginald. Something else.", next = "BACK" },
        { text = "I'd side with Selina. Something else.", next = "BACK" },
      },
    },
    ylife = {
      lines = { { id = "ylife_x", text = "A gentleman of leisure in Lordaeron, which is to say my father had money and I had opinions. I walked the capital's gardens every afternoon. Now I walk its cellars, and I find the company improved." } },
      choices = {
        { text = "Improved? How?", next = "yimproved" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yimproved = {
      lines = { { id = "yimproved_x", text = "Nobody here pretends. In life every lord smiled and hated his neighbour. Down here a Forsaken tells you plainly that he'd sooner see you dissected. One knows where one stands, and I call that refreshing." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    yworry = {
      lines = { { id = "yworry_x", text = "Only that one day the Dark Lady will remember idle men like me and find us a use. I hear the Bulwark is always short of hands. Should a gentleman do his part, do you think, or keep his walk?" } },
      choices = {
        { text = "Do your part. Every Forsaken owes the city.", next = "BACK", reply = "How dreadfully civic. I'll consider it, on a day with fewer interesting people about.", fx = { align = { order = 1 } } },
        { text = "Keep walking. Your unlife is your own.", next = "BACK", reply = "A sensible answer. I knew I liked you from the moment you stopped me.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yroyal = {
      lines = { { id = "yroyal_x", text = "Grim, beautiful and entirely closed to people like me, which only makes me fonder of it. Reginald swears he's seen the Dark Lady pass on the bridge. Selina says nothing, which means she's seen her more than once." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Davitt Hickson. Selina Pickman, Reginald Grimsford and I take a turn through the Magic Quarter and the Trade Quarter each day, because one must do something with eternity, and we were none of us brought up to work." },
        { id = "yh_tauren", when = { race = "Tauren" }, text = "A tauren, down in the city! Selina, look, they've let the mountains in. Forgive me, friend, but you are the most interesting thing on today's walk." },
      },
      again = {
        { id = "h_again", text = "We've the whole ring ahead of us, and Reginald has nothing, so what shall we talk of?" },
        { id = "h_again2", text = "Do go on. Reginald has run out of things to say, and I welcome the change." },
      },
      choices = {
        { text = "You just walk, all day?", next = "walk" },
        { text = "Tell me about your companions.", next = "friends" },
        { text = "What's worth seeing on your round?", next = "sights" },
        { text = "What do you make of your living allies?", next = "allies", when = { ["not"] = { race = "Scourge" } } },
        { text = "What were you in life?", next = "ylife" },
        { text = "Does anything in the city worry you?", next = "yworry" },
        { text = "What do you think of the Royal Quarter?", next = "yroyal" },
        { text = "What's the talk on your round today?", next = "w3_gossip" },
        { text = "What were the palace gardens like, before?", next = "x3_garden" },
        { text = "You make idleness sound like a profession.", next = "x3_leisure" },
        { text = "Enjoy your walk.", next = "END" },
      },
    },
    walk = {
      lines = { { id = "w_default", text = "All day, every day. I'll thank you not to sound so shocked. We used to take the air in the palace gardens above, and since the gardens are ash and the air is no use to us, we've kept the walking and dropped the rest." } },
      choices = {
        { text = "The Dark Lady has no task for you?", next = "task" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    task = {
      lines = { { id = "t_default", text = "I dare say she will find one, and when she does, I shall go wherever I'm pointed, since she is the only reason I have a will to waste. Until then I consider it my duty to keep up the city's conversation." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    friends = {
      lines = { { id = "f_default", text = "Selina has a warlock for a relation and a tongue to match, and Reginald agrees with whoever spoke last. They are the best company I have, and I should be dreadfully bored in the ground without them." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    sights = {
      lines = { { id = "s_default", text = "Stop at the Magic Quarter when Jezelle Pruitt is showing her pupils a demon, which is as good as a play. Then come round to the Trade Quarter and watch the auctioneers, who are a comedy when the bidding turns sour." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    allies = {
      lines = { { id = "a_default", text = "You're loud, you're warm, and you track mud down the elevators, and I confess the city is livelier for it. Don't repeat that to Selina, who maintains that she finds you all unbearable." } },
      choices = { { text = "Your secret is safe.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    selina_pickman = { { id = "ytp_selina", text = "Selina hears everything and repeats nothing. It's maddening and I adore her for it." } },
    lordaeron = { { id = "ytp_lord", text = "The gardens above were lovely once. I walk the cellars now and pretend they're the same paths." } },
    background = { { id = "tp_bg", text = "I had a small estate and no occupation, in the old kingdom. I've lost the estate and kept the lack of occupation." } },
    _none = { { id = "tp_none", text = "I couldn't say, and I make it a rule never to look things up. Ask someone industrious." } },
  },
}

-- Edrick Killian: walks the War Quarter and the inner ring with Mattie Alred; kin to Brom and Sarah Killian.
P:NPC {
  key = "uc_edrick_killian", id = TODO_NPC("Edrick Killian"), name = "Edrick Killian", gender = "male",
  bible = "bibles/missed_a.md", role = "citizen", tier = "service",
  communities = { "undercity" }, temper = { "gruff", "dry" }, values = { "practical" },
  notices = { "craft" },
  impression = {
    first = "Edrick Killian walks the War Quarter and the inner ring beside Mattie Alred, talking as they go about ore, weather and the stupidity of the living. He comes from a mining family and looks at the Undercity's walls as a miner looks at a seam.",
    third = "{name} met Edrick Killian, who walks the Undercity's inner ring with Mattie Alred.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, good timing. Fall in, Mattie and I were just arguing about the rock in this wall." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Keep walking on your own, if you please; Mattie and I have our own pace." },
    { id = "g_default", text = "Walk along if you want a word, because Mattie and I don't stop, or we'd never start again." },
    { id = "g_back", when = { metBefore = true }, text = "Back for another lap? We've been round the ring a time or two since, and it's the same ring." },
    { id = "g_miner", when = { profession = "Mining" }, text = "That's a pick on your back, and a used one. You'll have met my kinsman Brom, then, and been lectured for your pains." },
  },
  notice = {
    { id = "n_dwarfish", cat = "craft", when = { profession = "Mining" },
      text = "You've rock dust in your seams that no laundress will ever shift. It's the mark of the trade, and I say it with respect." },
  },
  start = "hello",
  nodes = {
    x3_deep = {
      lines = {
        { id = "x3_deep_1", text = "Plenty, if you know where the drafts come from, because a breath of cold air on your cheek always means a passage someone's bricked over. There's one behind the War Quarter's east wall that whistles in a north wind, and I'd wager it runs clear under the old palace to the river, though nobody's let me take a hammer to it." },
      },
      choices = {
        { text = "Have you asked anyone about it?", next = "x3_deep2" },
        { text = "Bricked-over passages. I'll leave those be. Something else.", next = "BACK" },
      },
    },
    x3_deep2 = {
      lines = {
        { id = "x3_deep2_1", text = "I mentioned it to a Deathguard once, and he mentioned it to somebody else, and the next week there were two more bricks in the wall and a guard standing beside it. I've taken that as an answer, since a miner who digs where he's told not to doesn't stay a miner for long." },
      },
      choices = {
        { text = "Wise of you. Something else, Edrick.", next = "BACK" },
        { text = "Now I'm curious what's behind it.", next = "BACK", reply = "So am I, friend, so am I. Curiosity's a fine thing in the dark, until it isn't.", fx = { trait = { curious = 1 } } },
      },
    },
    x3_light = {
      lines = {
        { id = "x3_light_1", text = "Never did, to tell the truth, since a miner spends his life below and only comes up to sleep and argue. Mattie misses it terribly, and she drags me up the lifts once a week to stand in the courtyard and complain about the clouds, so tell me, which are you, the sky or the stone?" },
      },
      choices = {
        { text = "The stone. It doesn't change on you.", next = "BACK", reply = "Now that's a Killian answer. Brom would hand you a pick on the spot.", fx = { trait = { reserved = 1 } } },
        { text = "The sky, and the open plains beneath it.", next = "BACK", when = { race = "Tauren" }, reply = "Plains! I've never seen a horizon that wasn't a cave wall or a hedge. You'll have to describe one to Mattie sometime." },
        { text = "The sky. I need air above me.", next = "BACK", reply = "You and Mattie would get on. You can take her up the lifts next week instead of me." },
        { text = "Does Mattie mind that you don't share it?", next = "x3_light2" },
      },
    },
    x3_light2 = {
      lines = {
        { id = "x3_light2_1", text = "She minds that I don't pretend to, which is a different thing. I go up with her anyway, every week, and stand there with my hands in my pockets while she names the clouds, and she knows I'm there for her and not the sky, which I think is better." },
      },
      choices = {
        { text = "It sounds like a good friendship. Something else.", next = "BACK" },
        { text = "I'll let you walk, Edrick.", next = "END" },
      },
    },
    w3_lifts = {
      lines = {
        { id = "w3_lifts_1", text = "That whoever rigged them knew his pulleys and didn't trust his ropes, which is the right way round. I ride them every day and listen to the winch, and the day it changes its tune, I'll be taking the stairs with the living." },
        { id = "w3_lifts_2", when = { profession = "Mining" }, text = "The same as you would, I'd guess: good pulleys, honest counterweights, and rope I'd check twice before I hung a lamp from it. The day that winch changes its tune, I'm taking the stairs." },
      },
      choices = {
        { text = "Who looks after the winches?", next = "w3_winch" },
        { text = "I'll take the stairs as well, then.", next = "BACK", reply = "Do, if you like, but the stairs have ghouls' worth of steps in them, and Mattie won't manage them." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w3_winch = {
      lines = {
        { id = "w3_winch_1", text = "The abominations turn the great wheels when the power falters, and a pair of old engineers grease them under Graham Van Talen's eye. I've a word with them now and then about the ropes, and they listen, which is more than Brom ever does." },
      },
      choices = {
        { text = "Then the city's in good hands. Something else.", next = "BACK" },
      },
    },
    yfamily = {
      lines = { { id = "yfamily_x", text = "The Killians worked the hills around Lordaeron for four generations. Brom teaches the pick now, and Sarah sells the tools. We all woke dead within a month of each other, which Sarah calls the family's last great coincidence." } },
      choices = {
        { text = "Do you still work together?", next = "ytogether" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ytogether = {
      lines = { { id = "ytogether_x", text = "Not really. Brom wants me back at the face, and I keep finding reasons not to go. A cave-in killed my partner the spring before the plague, and every time I hold a pick I hear the timber crack. Should a man go back to it?" } },
      choices = {
        { text = "Go back. Family needs you at the face.", next = "BACK", reply = "Brom would kiss you for saying that. I'll think on it, honestly.", fx = { align = { order = 1 } } },
        { text = "No. You've earned the right to walk away.", next = "BACK", reply = "You and Mattie both, then. Maybe I'll start listening.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ymattie = {
      lines = { { id = "ymattie_x", text = "Mattie complains about the weather above as if she still feels it. She kept an inn by the Thondroril before the plague, and she can't stop counting the city's lanterns like they were rooms to let." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    ymining = {
      lines = { { id = "ymining_x", text = "Tin in the Silverpine hills, and copper wherever Tirisfal's rock shows grey. Mind the Scarlets near the old mines, and never trust a ceiling that drips. That's Killian wisdom, and it's cost us plenty." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Edrick Killian. That's Mattie Alred beside me, and we take the ring and the War Quarter at a walking pace every day. It keeps the joints from seizing, and it lets us see what the city is up to." },
        { id = "yh_dwarf", when = { race = "Dwarf" }, text = "A dwarf in the Undercity? You'd appreciate these walls, I'd wager, though I'd not let the Deathguard catch you admiring them." },
      },
      again = {
        { id = "h_again", text = "Keep up while you ask it." },
        { id = "h_again2", text = "Mattie doesn't mind, and I mind only a little, so long as we keep walking." },
      },
      choices = {
        { text = "Killian. Like the mining trainer?", next = "family" },
        { text = "What's the city up to, then?", next = "city" },
        { text = "You look at these walls like a mason.", next = "walls" },
        { text = "Where's the good ore near here?", next = "ore", when = { profession = "Mining" } },
        { text = "Tell me about your family.", next = "yfamily" },
        { text = "What's Mattie Alred like?", next = "ymattie" },
        { text = "I'm a miner. Any advice?", next = "ymining", when = { profession = "Mining" } },
        { text = "What does an old miner make of the lifts?", next = "w3_lifts" },
        { text = "Are there places down here nobody goes?", next = "x3_deep" },
        { text = "Do you ever miss the daylight above?", next = "x3_light" },
        { text = "I'll let you walk.", next = "END" },
      },
    },
    family = {
      lines = { { id = "f_default", text = "Brom teaches the mining and Sarah sells the picks, and I'm the Killian who put his down. Three of us got up out of the ground again, which is fitting enough for a family that spent its whole life under it." } },
      choices = {
        { text = "What made you put the pick down?", next = "pick" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    pick = {
      lines = { { id = "p_default", text = "I spent forty years in the dark below Lordaeron and then woke up in a grave, and it seemed to me I'd had my fill of holes. So now I walk in a city that's one great hole, and Mattie has the grace not to point it out." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    city = {
      lines = { { id = "c_default", text = "The War Quarter's louder than it was, with more recruits at the dummies and more steel going out the gates. Somebody upstairs means to push east at the Scarlets or the Scourge before long, and I'd not care to wager which." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    walls = {
      lines = { { id = "w_default", text = "These were the old king's sewers and crypts, cut by men who expected nobody to look at them. The stone's sound, mind you, and it's held a ruined palace on its back all these years without a crack that I can find." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    ore = {
      lines = { { id = "o_default", text = "There's copper all through the Tirisfal hills if you follow the ridges, and tin once you cross into Silverpine. Brom will tell you the same, and take a deal longer about it." } },
      choices = { { text = "My thanks. Something else.", next = "BACK" } },
    },
  },
  topics = {
    brom_killian = { { id = "ytp_brom", text = "Brom teaches mining in the city. He'll tell you I'm wasted on walking, and he's probably right." } },
    mattie_alred = { { id = "ytp_mattie", text = "Mattie's the best company in the city, provided you don't mind hearing about rain." } },
    background = { { id = "tp_bg", text = "A miner, and a miner's son. The family's still in the trade, and I'm still in the family, and that's the sum of it." } },
    _none = { { id = "tp_none", text = "Couldn't tell you. Ask Mattie, who hears more than I do, or says she does." } },
  },
}

-- Edward: fights in the War Quarter pit beside Tyler against whatever Brother Malach sends in.
P:NPC {
  key = "uc_edward", id = TODO_NPC("Edward"), name = "Edward", gender = "male",
  bible = "bibles/missed_a.md", role = "soldier", tier = "service",
  communities = { "undercity" }, temper = { "terse", "steady" }, values = { "disciplined" },
  notices = { "class" },
  impression = {
    first = "Edward fights in the War Quarter's pit beside a man named Tyler, against captives, ghouls and worse, and he talks only in the gaps between them. He keeps his eyes on the gate the whole time he is speaking.",
    third = "{name} met Edward, one of the two fighters in the War Quarter's pit.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Good, it's you. Stand where I can see you and the gate both, and say what you came to say." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. I've a gate to watch, and I'd rather not watch you as well." },
    { id = "g_default", text = "Say it quickly, because Brother Malach doesn't wait for conversations to finish before he opens that gate." },
    { id = "g_back", when = { metBefore = true }, text = "Between rounds again, I see. You've a knack for the timing, I'll give you that." },
    { id = "g_warrior", when = { class = "WARRIOR" }, text = "You know what this is, by the way you stand. Keep to the edge of the sand, and we'll talk until the gate moves." },
  },
  notice = {
    { id = "n_living", cat = "class", when = { ["not"] = { race = "Scourge" } },
      text = "You're alive, so stay out of the middle. The abomination doesn't check whose side a warm body is on." },
  },
  start = "hello",
  nodes = {
    x3_malach = {
      lines = {
        { id = "x3_malach_1", text = "Fair, in his way, which is more than I expected of a priest who keeps abominations. He tells us what's coming before it comes, he heals us after with the Forgotten Shadow's blessing, and he's never once sent something through the gate we couldn't beat, though the crowd swears otherwise." },
      },
      choices = {
        { text = "How does a priest come to run a fighting pit?", next = "x3_malach2" },
        { text = "Fair is rare down here. Something else, Edward.", next = "BACK" },
      },
    },
    x3_malach2 = {
      lines = {
        { id = "x3_malach2_1", text = "He says the Forsaken must learn to fight the things they fear most, and the pit is cheaper than a battlefield for learning it. I think he also likes the crowd's coin, but I keep that to myself, since he's the one with the healing hands." },
      },
      choices = {
        { text = "A sensible silence. Something else.", next = "BACK" },
        { text = "You trust him, then?", next = "BACK", reply = "I trust him to heal me. Beyond that I trust the gate, and Tyler, and very little else." },
      },
    },
    x3_after = {
      lines = {
        { id = "x3_after_1", text = "The Deathguard, I expect, and a posting at the Bulwark or out in Silverpine, wherever the Dark Lady needs men who don't freeze. Tyler wants to stay on the sand forever, because he likes the cheering, and I've not yet told him that I'll go when I'm sent, with him or without." },
      },
      choices = {
        { text = "Will you tell him?", next = "x3_after2" },
        { text = "The sand's no place to stay forever. Something else.", next = "BACK" },
      },
    },
    x3_after2 = {
      lines = {
        { id = "x3_after2_1", text = "When the order comes, and not before, because he'll argue, and I'd rather have the argument once than every night until then. He ran from a post once, years ago, and I think he's afraid I'll make him choose between running again and staying with me." },
      },
      choices = {
        { text = "He'll choose you, I'd guess. Something else.", next = "BACK" },
        { text = "Watch the gate, Edward.", next = "END" },
      },
    },
    w3_lost = {
      lines = {
        { id = "w3_lost_1", text = "Once. A zombie went down and I turned to the next, and it wasn't as down as I thought, and it put its teeth through my calf to the bone. Tyler finished it, and Malach stitched me, and I walk a little stiff on that side now." },
      },
      choices = {
        { text = "And what did you learn from it?", next = "w3_learn" },
        { text = "Tyler had your back. That's what counts.", next = "BACK", reply = "He did, and he's never once mentioned it, which is how I know he's a friend." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w3_learn = {
      lines = {
        { id = "w3_learn_1", text = "That nothing on the sand is dead until it's in pieces, and the crowd cheering doesn't mean it's over. I finish everything now, twice, and the rail calls me slow for it." },
      },
      choices = {
        { text = "Let them call you slow. Something else.", next = "BACK" },
      },
    },
    ywhy = {
      lines = { { id = "ywhy_x", text = "The pit keeps my hands steady. Out in the Plaguelands a man freezes, thinking of his old life. Down here there's only the gate and whatever comes through it, and I like that very much." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    ylife = {
      lines = { { id = "ylife_x", text = "A footman in Lordaeron's army, posted on the walls at Andorhal. Tyler was a deserter from the same garrison. I never told the captains, and he's never let me forget that he owes me." } },
      choices = {
        { text = "A soldier keeps his oath, even when his friend breaks his.", next = "BACK", reply = "I broke mine, and I don't regret it. That's a soldier's trouble, though.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Oaths to a dead king mean nothing. Look after your friends.", next = "BACK", reply = "That's how I've lived since Andorhal, and Tyler's still beside me.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Why didn't you turn him in?", next = "yturnin" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yturnin = {
      lines = { { id = "yturnin_x", text = "I was a coward, plainly. He ran to warn his family about the grain, the captains wouldn't listen, and he was right. You'd have reported him, wouldn't you?" } },
      choices = {
        { text = "Yes. An army can't stand on deserters.", next = "BACK", reply = "You'd have done your duty, and Tyler would be ash. I'm glad I'm not you.", fx = { align = { order = 1 } } },
        { text = "No. He was right to go to his kin.", next = "BACK", reply = "Aye. That's what I tell myself between bouts.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yfear = {
      lines = { { id = "yfear_x", text = "That Malach will send in someone I served with. A Scarlet, wearing the same face as a man I shared bread with. I don't know if I'd hold my sword steady. I'd like to think so." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Edward. Tyler and I hold the sand, and Brother Malach sends things in to see whether we still can. It's training, and it's a show for that lot at the rail, and I try to think of it only as the first." },
        { id = "yh_warrior", when = { class = "WARRIOR" }, text = "Another warrior, watching. Good. Watch his left side, he always drops it." },
      },
      again = {
        { id = "h_again", text = "Something more? Say it plain; Malach's circle is warming again and I'll need both hands." },
        { id = "h_again2", text = "Quick, while the gate's still shut and Tyler's still stretching." },
      },
      choices = {
        { text = "What does he send in?", next = "sends" },
        { text = "How do you and Tyler fight together?", next = "tyler" },
        { text = "What do you make of the crowd?", next = "crowd" },
        { text = "How do you bring down the abomination?", next = "abom", when = { class = { "WARRIOR", "ROGUE", "PALADIN" } } },
        { text = "What draws you to fight in the pit?", next = "ywhy" },
        { text = "Who were you before?", next = "ylife" },
        { text = "What do you fear most down there?", next = "yfear" },
        { text = "Have you ever lost a bout on the sand?", next = "w3_lost" },
        { text = "What's Brother Malach like to fight for?", next = "x3_malach" },
        { text = "What happens when Malach has finished training you?", next = "x3_after" },
        { text = "Watch the gate, Edward.", next = "END" },
      },
    },
    sends = {
      lines = { { id = "s_default", text = "Three human captives to begin with, then a ghoul and a zombie, and an abomination to finish. It's the same order each time, and it's the same things the Deathguard meets in the field, which is the reason for it." } },
      choices = {
        { text = "The captives. Does that sit easily?", next = "captives" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    captives = {
      lines = { { id = "c_default", text = "They're given steel and they come at us meaning it, so it's a fight and not a butchering. I end it quickly, which is the one mercy the sand allows me, and I don't look at the rail while I do." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    tyler = {
      lines = { { id = "t_default", text = "I stand and he moves. Whatever comes through the gate has to choose between the one who won't give ground and the one it can't catch, and it mostly chooses wrong." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    crowd = {
      lines = { { id = "cr_default", text = "They shout advice, and none of it has ever been of use. One of them has backed me every bout this season and still tells me how to hold my shield, and I'll thank you not to encourage him." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    abom = {
      lines = { { id = "a_default", text = "You stay inside the swing of its chain, where the cleaver can't reach you, and you cut the stitching and not the meat. One of us holds its eye and the other opens the seams, and it comes apart like a badly sewn sack." } },
      choices = { { text = "I'll remember that in the Plaguelands.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    tyler = { { id = "ytp_tyler", text = "Tyler fights like a man with nothing to lose, which is half true." } },
    brother_malach = { { id = "ytp_malach", text = "Malach pays in silver and sermons. I keep the silver." } },
    background = { { id = "tp_bg", text = "I carried a spear for Lordaeron, and I died holding it. They gave me a sword when I got up, and I've not been idle since." } },
    _none = { { id = "tp_none", text = "Can't say. I watch the gate, and that takes all the attention I have." } },
  },
}
