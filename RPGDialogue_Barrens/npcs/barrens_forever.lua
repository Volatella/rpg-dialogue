-- The Barrens' Forever-only people: Gur'ak, who wants the Razormane butcher Chol'aruk dead,
-- Pallwick Boneset, the Crossroads' Forsaken bonesetter, and Sulhasa, a tauren treed by beasts
-- in the south. Voices: bibles/barrens_forever.md
local P = RPGDialogueAPI:Pack("rpgd.barrens")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

local QGA = TODO_QUEST("Chol'aruk the Ravener")
local QSU = TODO_QUEST("Field to Clear")

---------------------------------------------------------------------------
-- The Crossroads
---------------------------------------------------------------------------

-- Gur'ak: veteran at the Crossroads; Chol'aruk the Ravener.
P:NPC {
  key = "gurak", id = TODO_NPC("Gur'ak"), name = "Gur'ak",
  bible = "bibles/barrens_forever.md", role = "questgiver", tier = "quest",
  communities = { "crossroads" }, temper = { "grim" }, values = { "brave", "vengeful" },
  notices = { "class", "trophy", "race" },
  impression = {
    first = "He talks about taking Chol'aruk's head the way orcs talk about supper.",
    third = "{name} met Gur'ak, a grim veteran of the Crossroads who wants Chol'aruk the Ravener dead.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Throm-ka, and still breathing. Good. The Crossroads needs fighters who come back, not ones who end up in a pig's larder." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. If you're not here to kill something, you're in the way, and I've no use for that today." },
    { id = "g_default", text = "Another one off the road. Can you fight, or are you just passing through?" },
    { id = "g_active", when = { questActive = QGA }, text = "Chol'aruk's still breathing, I can smell it from here. Go and fix that." },
    { id = "g_ready", when = { questReady = QGA }, text = "Is that his head in your pack? Bring it here, and let me look at him." },
    { id = "g_done", when = { questDone = QGA }, text = "The one who took Chol'aruk's head. Sit down, and nobody at this fire will say a word against you." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown teeth since I saw you last. Good, because the Barrens has plenty more that need killing." },
  },
  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "You hold your weapon like you've been taught, not like a peon with a pick. Chol'aruk's cave is narrow, so you'll fit in there nicely." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Tauren. The Razormane hate your kind more than they hate us, and that's saying something, so they'll come at you screaming." },
    { id = "n_trophy", cat = "trophy", when = { killed = { name = "Razormane", min = 30 } },
      text = "You've been killing Razormane, I can smell them on you. Keep at it, because there's no shortage." },
  },
  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, when = { ["not"] = { questDone = QGA } }, text = "Gur'ak. I've held this crossroads against the quilboar since before the walls were finished, and I'll hold it till they bury me under it. You want to be useful, I've a pig that needs killing." },
        { id = "h_before", when = { questBefore = QGA },
          text = "There's a Razormane butcher called Chol'aruk who lairs in a cave up on Thorn Hill, east of here, and he eats what he kills. I want his head on a spike, and I'm too old to crawl into his hole and fetch it myself." },
        { id = "h_active", tags = { "news" }, when = { questActive = QGA },
          text = "The cave mouth is on the far side of Thorn Hill, and he's at the bottom of it. You'll hear his berserkers yelling his name before you see him, so be ready." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { QGA, days = 3 } },
          text = "Chol'aruk's head is on the spike by the gate, and the Razormane scouts have been giving the road a wide berth ever since. Thork says it's the quietest the hill's been all season." },
        { id = "h_done", when = { questDone = QGA },
          text = "They'll find another butcher, the Razormane always do, but that one's gone, and I sleep better for it. Remember that, if I ever ask you for another head." },
      },
      again = {
        { id = "h_again", text = "My ears are open, {class}. Talk." },
        { id = "h_again2", text = "Make it quick, the sun's hot." },
      },
      choices = {
        { text = "Who is Chol'aruk?", next = "cholaruk" },
        { text = "Tell me about the Razormane.", next = "razormane" },
        { text = "How long have you been here?", next = "long" },
        { text = "What's life like at the Crossroads?", next = "crossroads" },
        { text = "I'm a tauren. The quilboar are an old enemy of ours.", next = "xtauren", when = { race = "Tauren" } },
        { text = "Chol'aruk is dead. I took his head myself.", next = "xdone", when = { questDone = QGA } },
        { text = "I'll get his head.", next = "BUSINESS", when = { ["not"] = { questDone = QGA } } },
        { text = "I'll be on my way.", next = "END" },
      },
    },
    cholaruk = {
      lines = {
        { id = "c_default", text = "A quilboar war-chief, if you could call him a chief, with tusks like daggers and an appetite for flesh, any flesh. His berserkers scream 'blood and bones' when they charge, and they mean it, because they eat whatever doesn't run fast enough." },
      },
      choices = {
        { text = "They eat their enemies?", next = "eat" },
        { text = "He matters now? How so?", next = "why_now" },
        { text = "How do I kill him?", next = "kill" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    why_now = {
      lines = {
        { id = "wn_default", text = "Bold, that's what he's getting. His berserkers used to keep to the hill. Now they come down on the road at dusk, howling his name, and every caravan out of Orgrimmar runs the gauntlet past them." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    eat = {
      lines = {
        { id = "ea_default", text = "Enemies, friends, their own wounded if they're hungry enough. We lost a peon on the Thorn Hill road last month, and what we found of him wasn't worth burying, so don't ask me to talk about it." },
      },
      choices = {
        { text = "Then he deserves no mercy.", next = "vengeance" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    vengeance = {
      big = true,
      lines = {
        { id = "v_default", text = "No mercy, and no clean death either, if I had my way. But a dead pig is a dead pig, and the head will do. What do you say, should I want more than that?" },
      },
      choices = {
        { text = "Kill him cleanly. We're better than he is.", next = "BACK", reply = "Cleanly, then, because you're right that I'd shame that peon by becoming the beast that ate him. Bring me the head, and I'll bury the rest of my anger with it.", fx = { align = { light = 1 } } },
        { text = "Make him suffer the way that peon did.", next = "BACK", reply = "Your blood is talking, and I know its voice well, because it's been talking to me every night since. Bring me his head, then, and let the Ravener's last hour be a long one.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    kill = {
      lines = {
        { id = "k_default", text = "Hard and fast, before he gets angry, because angry he hits like a kodo and quicker. He'll go for your legs to slow you down and then cut you to bleed, so don't stand still, and bring friends if you have any." },
        { id = "k_lowlevel", when = { maxLevel = 17 }, text = "Not alone, not yet, and not at your size. He's a brute even among quilboar, so bring two or three friends and keep moving, or you'll be the next thing on his plate." },
      },
      choices = {
        { text = "Friends make it easier.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    razormane = {
      lines = {
        { id = "r_default", text = "Quilboar of the Barrens, thick as fleas on a dog. They have their kraals all over the hills, and they hate the orcs for building here and the tauren for being alive, so they raid the road whenever they think we're not looking." },
      },
      choices = {
        { text = "Why do they hate the tauren?", next = "tauren_hate" },
        { text = "Where do they live?", next = "kraals" },
        { text = "Can't we make peace with them?", next = "peace" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    kraals = {
      lines = {
        { id = "kr_default", text = "In thorny mounds they call kraals, all bramble and dung, on Thorn Hill east of here and scattered south across the plains. The biggest are far to the south, where the thorns grow taller than a tauren, and you don't want to go there yet." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    tauren_hate = {
      lines = {
        { id = "th_default", text = "Old business, before the Horde came, over land and over the bones of some boar god they worship. Ask a tauren if you want the whole story, but don't expect it to be a happy one." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    peace = {
      big = true,
      lines = {
        { id = "pe_default", text = "Peace? With a thing that eats peons? Thrall made peace with the tauren and the trolls, and that was wise, but the quilboar have never asked, and I'd not believe them if they did." },
      },
      choices = {
        { text = "Some of them might listen, if anyone tried.", next = "BACK", reply = "Sure, and the Ravener might take up farming. I've seen what they leave in their pens, and I'd sooner talk peace with the wind.", fx = { align = { honor = 1 } } },
        { text = "Some foes can't be reasoned with. Kill them all.", next = "BACK", reply = "Now you speak like a soldier of the Horde. Some beasts only understand the axe, and the quilboar have taught every grunt at the Crossroads that lesson.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    long = {
      lines = {
        { id = "l_default", text = "Since the first stakes went into the ground, when the Warchief wanted a post where the roads meet. Before that I fought in Thrall's war, and before that I sat in the human camps, which I don't talk about." },
      },
      choices = {
        { text = "The internment camps? What were they like?", next = "camps" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    camps = {
      lines = {
        { id = "ca_default", text = "I said I don't talk about them, and I meant it. Thrall broke the walls and we walked out, and that's all you need to know." },
      },
      choices = {
        { text = "I'm sorry I asked.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    crossroads = {
      lines = {
        { id = "cr_default", text = "Busy and loud and hot, with the caravans coming through from Orgrimmar and Ratchet. Sergra runs it, and Thork guards it, and I sit at the gate and glare at quilboar, which is what I'm good at." },
      },
      choices = {
        { text = "You sound content.", next = "content" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    content = {
      lines = {
        { id = "co_default", text = "Content's a big word, but I'm fed, I'm armed, and the enemy is close enough to see. An old orc could ask for worse." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xtauren = {
      lines = {
        { id = "xt_default", text = "So I hear, and I'll take any tauren who wants a quilboar head on a spike. Chol'aruk's raiders have hit your herds too, coming down off the hill, so this is your fight as much as mine." },
      },
      choices = {
        { text = "Then I'll take his head for both of us.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xdone = {
      lines = {
        { id = "xd_default", text = "So you did, and I looked at that ugly head a long while before I spiked it. Take the sword he had, if you haven't already, because a trophy from a monster is still a good blade." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I fought for Thrall, and now I fight for this post. That's all the story anybody needs." } },
    advice = { { id = "tp_ad", text = "Never turn your back on a quilboar, even a dead one. Sometimes they're not finished." } },
    _none = { { id = "tp_none", text = "Couldn't tell you, and wouldn't bother if I could. Ask Thork, he likes talking." } },
  },
}

-- Pallwick Boneset: Forsaken bonesetter at the Crossroads.
P:NPC {
  key = "pallwick", id = TODO_NPC("Pallwick Boneset"), name = "Pallwick Boneset",
  bible = "bibles/barrens_forever.md", role = "citizen", tier = "service",
  communities = { "crossroads" }, temper = { "dry" }, values = { "practical", "curious" },
  notices = { "wounds", "race" },
  impression = {
    first = "He seems to find living bodies endlessly interesting.",
    third = "{name} met Pallwick Boneset, a Forsaken who sets broken bones at the Crossroads.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, you. Nothing broken? Good, for once I'm glad. Sit, and let me talk to someone who listens." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Something broken? No? Then I have nothing for you." },
    { id = "g_default", text = "Something broken? No? Pity. I'm always looking for practice." },
    { id = "g_back", when = { metBefore = true }, text = "Not a single fracture on you, I see. How disappointing for me." },
  },
  notice = {
    { id = "n_wounds", cat = "wounds", when = { durability = { max = 0.3 } },
      text = "Your armor is in ruins, and I'd wager what's underneath isn't much better. Sit down and let me look at your ribs." },
    { id = "n_forsaken", cat = "race", when = { race = "Scourge" },
      text = "One of us. Tell me, how are your joints holding up in this heat? Mine creak like a gallows." },
  },
  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "Pallwick Boneset, and yes, it's an apt name. I set bones for the Crossroads, which means I spend my days with my hands inside orcs who are trying very hard not to look at me." },
        { id = "h_orc", when = { race = "Orc" }, text = "An orc who's actually looking me in the eye. Refreshing. Most of your kind would rather limp than let a corpse touch them, so you're a pleasant surprise." },
        { id = "h_tauren", when = { race = "Tauren" }, text = "A tauren. Your bones are magnificent, do you know that? I set a brave's thigh last week, and it was like mending a tree trunk." },
      },
      again = {
        { id = "h_again", text = "My patients are waiting, though not patiently. Quickly, then." },
        { id = "h_again2", text = "I've nowhere to be; I've been dead for years. Whatever you like." },
      },
      choices = {
        { text = "How does a Forsaken end up setting bones for orcs?", next = "why" },
        { text = "Do the orcs trust you?", next = "trust" },
        { text = "What's the worst you've seen?", next = "worst" },
        { text = "Can you set your own bones?", next = "own" },
        { text = "Who else heals at the Crossroads?", next = "healers" },
        { text = "What did you do before you died?", next = "before" },
        { text = "Do you ever lose a patient?", next = "w5_lose" },
        { text = "I'll leave you to your work.", next = "END" },
      },
    },
    w5_lose = {
      lines = { { id = "w5_lose_l", text = "Rarely to the injury. Occasionally to the shock of waking up and finding me leaning over them. But yes, now and then a grunt comes in from the Kolkar lines too far gone for splints, and then there is nothing to do but sit with him." } },
      choices = {
        { text = "What do you say to them, at the end?", next = "w5_lose2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w5_lose2 = {
      lines = { { id = "w5_lose2_l", text = "The truth, mostly. That it does not hurt as much as they fear, and that what comes after is less interesting than the priests promise. I am the only one at the Crossroads who can speak about dying from experience. It seems a waste not to." } },
      choices = {
        { text = "The dying deserve company, even a dead man's. Especially yours.", next = "BACK", reply = "How kind. You are the second person to tell me so. The first died shortly after, but he meant it.", fx = { align = { light = 1 } } },
        { text = "Time spent on the hopeless is time stolen from the living.", next = "BACK", reply = "A practical view. The living will still be waiting when I am done, I find. They always are.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    why = {
      lines = {
        { id = "w_default", text = "The Dark Lady sent a few of us south to prove the Horde should keep us, and I happen to be useful. I knew this work when I was alive. Funny thing: the dead remember their trades far better than their names." },
      },
      choices = {
        { text = "The Forsaken have earned their place in the Horde.", next = "BACK", reply = "We have. The Dark Lady will be pleased someone noticed.", fx = { align = { order = 1 } } },
        { text = "The Forsaken are a danger to the Horde.", next = "BACK", reply = "How original. Do try to get injured; I need the practice.", fx = { align = { order = -1 } } },
        { text = "What was your name, in life?", next = "name" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    name = {
      lines = {
        { id = "n_default", text = "Pallwick, I think, though it may have been someone else's. Boneset I chose myself, because it's honest, and I find honesty rather easier now that I've nothing to lose by it." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    trust = {
      lines = {
        { id = "t_default", text = "Trust is a strong word. They let me work because a grunt with a broken arm can't hold a shield, and they watch my hands the whole time, which I suppose is wise." },
      },
      choices = {
        { text = "They should be grateful.", next = "grateful" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    grateful = {
      big = true,
      lines = {
        { id = "g_default2", text = "Should they? Most of them have good reason to fear the dead, and I'm not going to argue them out of it. I'd rather they learned slowly, and I'm in no hurry." },
      },
      choices = {
        { text = "Fear is fair. Earn their trust, and they'll give it.", next = "BACK", reply = "Earned trust, yes, and it's kinder advice than I usually get from the living. I have time, which is the one thing the grave gave me in plenty, so I'll mend their bones and let them decide.", fx = { align = { order = 1 } } },
        { text = "They're allies. They should treat you like one.", next = "BACK", reply = "Allies, yes, on parchment signed in Orgrimmar and Undercity. A grunt who's watched the dead rise against him doesn't read parchment, though, and I'd rather he trusted my hands than a treaty.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    worst = {
      lines = {
        { id = "wo_default", text = "A grunt who'd been chewed on by a quilboar, half his leg gone and still swearing at me. I put what was left of him back together, and he limps now, but he walks, and he spat at me afterward, which I took as thanks." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    own = {
      lines = {
        { id = "o_default", text = "Some of them, with a mirror and a good deal of patience. The real trouble is that the dead don't heal, so every bone I set in myself is set for good, and I've made a few mistakes I'll be walking with forever." },
        { id = "o_forsaken", when = { race = "Scourge" }, text = "As you'll discover, yes, with a mirror and some patience. The dead don't heal, so take care of your knees, because they're the first to go." },
      },
      choices = {
        { text = "That's a grim way to live.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    healers = {
      lines = { { id = "hl_default", text = "Apothecary Helbrim, another of the Dark Lady's servants, who brews for the outpost and doesn't care to touch anyone. And the shaman who pass through, of course, who can close a wound with a word, which I find professionally insulting." } },
      choices = {
        { text = "Then why do the grunts need you at all?", next = "healers2" },
        { text = "A word doesn't set a bone straight.", next = "healers2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    healers2 = {
      lines = { { id = "hl2_default", text = "A shaman closes what's in front of him. He does not straighten it first. I've had grunts limp in a month after a shaman's blessing with a leg knit at the wrong angle. Then I break it again, and that does make them look at me." } },
      choices = { { text = "Break it again. How kind. Something else.", next = "BACK" } },
    },
    before = {
      lines = { { id = "bf_default", text = "As far as I can piece it together, I was a barber-surgeon in a market town north of Andorhal. I pulled teeth, I let blood, I set the legs of farmers who fell off their own carts. Then the grain came, and I died in my own shop with a patient on the table." } },
      choices = {
        { text = "Do you remember the patient?", next = "before2" },
        { text = "The plagued grain took a great many.", next = "BACK", reply = "It took me with it, and the patient too, I expect. The grain was never particular about whom it killed." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    before2 = {
      lines = { { id = "bf2_default", text = "Only the shape of him, and that he was afraid. I think I was telling him it would be all right, which was the last lie I told while I still had a pulse. I've found the dead are rather better at telling the truth." } },
      choices = {
        { text = "I remember Lordaeron too. It's best left buried.", next = "BACK", reply = "Only the Forsaken can say that and mean it. Welcome among us.", when = { race = "Scourge" } },
        { text = "Let me take this another way, Pallwick.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I set bones in life and I set them in death. The work hasn't changed much; the patients have." } },
    advice = { { id = "tp_ad", text = "Keep your knees bent when you land and your head tucked when you fall. Most of the breaks I see come from forgetting one or the other." } },
    _none = { { id = "tp_none", text = "That's past my knowing, I'm afraid. Bones I understand; most other things baffle me." } },
  },
}

---------------------------------------------------------------------------
-- The southern Barrens
---------------------------------------------------------------------------

-- Sulhasa: tauren stuck in a tree near the Dustwallow border; Field to Clear.
P:NPC {
  key = "sulhasa", id = TODO_NPC("Sulhasa"), name = "Sulhasa",
  bible = "bibles/barrens_forever.md", role = "questgiver", tier = "quest",
  temper = { "warm" }, values = { "practical", "brave" },
  notices = { "race", "form" },
  impression = {
    first = "She climbed a tree to escape the beasts and is stuck there.",
    third = "{name} met Sulhasa, a tauren treed by beasts on the southern edge of the Barrens.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are, friend! Seeing you down there makes this old tree feel a lot less lonely. Have you been keeping the beasts busy?" },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back again, are you? Well, I'm still up here, and you're still down there, and I don't see that you've done much about it." },
    { id = "g_default", text = "Hey! Up here!" },
    { id = "g_active", when = { questActive = QSU }, text = "I can still see them down there, friend. Keep at it, and I'll keep my hooves off the ground." },
    { id = "g_done", when = { questDone = QSU }, text = "I'm still up here out of habit, friend, but it's quieter now, and that's your doing." },
  },
  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Another tauren! Please, {g:brother|sister}, don't tell anyone in Taurajo you found me in a tree." },
    { id = "n_bear", cat = "form", when = { form = { "bear", "cat" } },
      text = "Oh! You gave me a fright, druid, I thought you were one of them. Stay like that, though, because they might run from you." },
  },
  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_after", when = { questDone = QSU }, text = "My legs finally remember how to be legs, friend, and the field below is quiet. I still climb up here sometimes, because the view of the plains is better than I ever noticed while I was stuck." },
        { id = "h_default", key = true, when = { ["not"] = { questDone = QSU } }, text = "Hey, up here! I'm Sulhasa, from Camp Taurajo, and I've been sitting in this tree since yesterday morning. The beasts in that field won't let me down, and I'm starting to talk to the leaves." },
        { id = "h_before", when = { questBefore = QSU },
          text = "Up here! Thank the Earth Mother, somebody with a weapon. The field below is crawling with beasts, and if you could clear it, I could get down and get home before my legs turn to wood." },
        { id = "h_active", tags = { "news" }, when = { questActive = QSU },
          text = "You're doing it, I can see it from here! There are still a few lurking in the grass, though, so watch your back and don't let them circle you." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { QSU, days = 3 } },
          text = "It's quiet down there now, and I can hear the wind again instead of growling. I'll climb down in a moment, friend, once my legs remember how to be legs." },
        { id = "h_druid", when = { ["not"] = { questDone = QSU }, class = "DRUID" }, text = "A druid! Maybe you could ask the beasts nicely to leave? No? I didn't think so, but it was worth asking." },
      },
      again = {
        { id = "h_again", text = "Take your time. These beasts below certainly are." },
        { id = "h_again2", text = "Stay if you like. I've got all day. All week, maybe." },
      },
      choices = {
        { text = "How did you end up in a tree?", next = "how" },
        { text = "What were you doing out here?", next = "why" },
        { text = "What's in the field?", next = "beasts" },
        { text = "Tell me about Camp Taurajo.", next = "taurajo" },
        { text = "Shall I tell Taurajo where you are?", next = "xtell", when = { race = "Tauren" } },
        { text = "I could carry you down, in bear form.", next = "xbear", when = { class = "DRUID" } },
        { text = "What happens to the field now?", next = "field_after", when = { questDone = QSU } },
        { text = "I'll clear the field.", next = "BUSINESS", when = { ["not"] = { questDone = QSU } } },
        { text = "Stay safe up there.", next = "END" },
      },
    },
    how = {
      lines = {
        { id = "ho_default", text = "Quickly, friend, very quickly, and I didn't know a tauren could climb that fast. One moment I was walking through the grass, and the next there were teeth snapping at my tail, so up I went." },
      },
      choices = {
        { text = "Couldn't you have fought them?", next = "fight" },
        { text = "I didn't know tauren could climb trees.", next = "climb" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    climb = {
      lines = {
        { id = "cl_climb", text = "Neither did I, friend, and neither did the tree, judging by the way it creaked. Fear is a wonderful teacher, and I learned very quickly that day." },
      },
      choices = {
        { text = "How long can you stay up there?", next = "food" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    food = {
      lines = {
        { id = "fo_default", text = "Longer than I'd like. I've eaten the last of my bread and tried a few of the leaves, and I'll tell you now, friend, the leaves are not worth it." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    fight = {
      big = true,
      lines = {
        { id = "fi_default", text = "One, maybe, or two. But there were more than two, and a brave who dies alone in a field doesn't help anyone, so I climbed. Was that cowardly, do you think?" },
      },
      choices = {
        { text = "No. Living to fight again is wise.", next = "BACK", reply = "I needed to hear that, because I've been asking myself that every hour I've hung up here. The Earth Mother didn't make me to die in a field for nothing, and I'd like to prove it once I'm down.", fx = { align = { honor = -1 } } },
        { text = "A tauren should face the beasts, whatever the odds.", next = "BACK", reply = "True, and I knew it when I started climbing, which is the worst part. When I'm on the ground again, I'll face them properly, though perhaps not all at once.", fx = { align = { honor = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    why = {
      lines = {
        { id = "wy_default", text = "Taurajo needs more grazing land for the kodos, and this field has good grass and water close by. I came to look at it, and the beasts that live here made it very clear they weren't interested in sharing." },
      },
      choices = {
        { text = "So you want the field cleared for grazing.", next = "clear" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    clear = {
      big = true,
      lines = {
        { id = "cl_default", text = "For grazing, and so the next tauren who walks through here doesn't end up where I am. I don't like killing beasts that are only defending their ground, but the herds have to eat. Does that sound wrong to you?" },
      },
      choices = {
        { text = "The land should be shared. Drive them off, don't slaughter them.", next = "BACK", reply = "That sits better with my heart, and with the Earth Mother too. Drive them east toward Dustwallow, then, and let them keep their lives somewhere the kodo don't graze.", fx = { align = { order = -1 } } },
        { text = "The herds come first. The tribe needs that field.", next = "BACK", reply = "You speak like an elder, and they'd agree with you, though it sits heavy on me. The tribe must eat, so I'll clear the field, but I'll thank each beast's spirit as I do.", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    beasts = {
      lines = {
        { id = "b_default", text = "Hungry things with sharp teeth, and too many of them, all lurking in the long grass. They hunt together, so if you see one, there are three more you can't see." },
      },
      choices = {
        { text = "How many are there?", next = "pack" },
        { text = "Then I'll watch the grass.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    pack = {
      lines = {
        { id = "pa_default", text = "I counted six from up here before I lost count, and there are more in the grass that I can't see. They take turns watching my tree, friend, which is very rude of them." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xtell = {
      big = true,
      lines = {
        { id = "xt_default", text = "Oh, Earth Mother, please don't. They'll be telling the story at the fire for the rest of my life. What would you tell them, if they asked?" },
      },
      choices = {
        { text = "The truth. They'll laugh, but they'll stop worrying.", next = "BACK", reply = "They'll laugh until the moon rises, and then they'll be glad I'm home. I suppose that's the better trade, though I'd still rather you told it gently.", fx = { align = { honor = 1 } } },
        { text = "That you were scouting. Nobody needs to know the rest.", next = "BACK", reply = "Scouting, yes, from a very good height, with an excellent view of the boars. You're a kind friend, and I'll owe you a story of your own one day.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xbear = {
      lines = {
        { id = "xb_default", text = "Carry me? Friend, I'm a tauren, and you'd be a very flat bear. Clear the field instead, and I'll walk down on my own hooves with what dignity I have left." },
      },
      choices = {
        { text = "Fair point.", next = "BACK" },
      },
    },
    field_after = {
      lines = {
        { id = "fa_default", text = "Now I go back to Taurajo and tell them it's good grazing, and the herders bring the kodos down before the season turns. Some new beasts will wander in, of course, but the kodos can handle a few." },
      },
      choices = {
        { text = "Will you come with them?", next = "herds" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    herds = {
      lines = {
        { id = "he_default", text = "I will, friend, and I'll stay on the ground this time. Though I'll admit I've been eyeing this tree as a good lookout, now that I know I can climb it." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    taurajo = {
      lines = {
        { id = "t_default", text = "Our camp in the southern Barrens, friend, where the herds rest on the way between Mulgore and the south. It's a good place, full of good people, and I'd very much like to be back there before supper." },
      },
      choices = {
        { text = "Who should I see there?", next = "who" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    who = {
      lines = {
        { id = "wh_default", text = "Everyone, really, but go to the fire first and they'll feed you. If anyone asks where I am, tell them I'm looking at grass, which is almost true." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
        { text = "I'll keep your secret.", next = "END", fx = { affinity = 1 } },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I'm from Taurajo, and I walk the plains looking for good grazing, usually from the ground." } },
    advice = { { id = "tp_ad", text = "Never walk through long grass alone. Trust me on this one." } },
    _none = { { id = "tp_none", text = "Couldn't say, friend. I've been up a tree; the news hasn't reached me." } },
  },
}

---------------------------------------------------------------------------
-- Durotar Supply and Logistics: the Forever supply camp outside the Crossroads.
-- Crafters who sell patterns to those in good standing with the camp, a kodo handler,
-- two off-duty pack kodo, and the Steamwheedle goblins who handle the auctions and the mail.
---------------------------------------------------------------------------

-- Aza'bek: jungle troll chef; feeds the camp and the caravans.
P:NPC {
  key = "azabek", id = TODO_NPC("Aza'bek"), name = "Aza'bek", title = "Chef", gender = "female",
  role = "vendor", tier = "service",
  communities = { "crossroads" }, temper = { "jolly" }, values = { "generous" },
  notices = { "craft", "race" },
  impression = {
    first = "She tastes everything twice and laughs at anyone who winces at the pepper.",
    third = "{name} met Aza'bek, the jungle troll who cooks for the Durotar Supply and Logistics camp outside the Crossroads.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Come in, friend! Aza'bek saved de best bowl for you. Nobody leave hungry, you least of all." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "De pot be on. Pay, eat, and go." },
    { id = "g_default", text = "Come in close, {g:mon|sister}, de pot be on and nobody leave my fire hungry." },
    { id = "g_back", when = { metBefore = true }, text = "You be back! Either de stew be good or you got nowhere else to eat, and I be happy either way." },
  },
  notice = {
    { id = "n_cook", cat = "craft", when = { profession = "Cooking" },
      text = "You smell like woodsmoke and onions, so you be a cook too. Sit down, and tell me what you put in your stew." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear at my fire! You know what real pepper taste like, so you can tell dese orcs dey be crying for nothin'." },
  },
  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "Aza'bek, and I cook for the whole camp, from the crafters to the kodo drivers who come in off de road with dust in their teeth. The Supply and Logistics feed the caravans, and somebody got to feed the Supply and Logistics, ya?" },
      },
      again = {
        { id = "h_again", text = "While de pot be bubbling, you can ask me anyting." },
        { id = "h_again2", text = "I be listening with one ear and stirring with de other, so speak up." },
      },
      choices = {
        { text = "What's in the pot today?", next = "pot" },
        { text = "What is this camp, exactly?", next = "camp" },
        { text = "You're a long way from the jungle.", next = "jungle" },
        { text = "Let me see what you're selling.", next = "BUSINESS" },
        { text = "What's the worst thing you ever cooked?", next = "worst" },
        { text = "The Echo Isles had trouble, didn't they?", next = "zalazane" },
        { text = "Your pepper would make a raptor weep.", next = "pepper" },
        { text = "Teach me a Darkspear recipe, cousin.", next = "recipe", when = { race = "Troll" } },
        { text = "My people don't eat kodo, Aza'bek.", next = "tauren_me", when = { race = "Tauren" } },
        { text = "I can't taste a thing anymore. Does it matter?", next = "forsaken", when = { race = "Scourge" } },
        { text = "I'll come back hungry.", next = "END" },
      },
    },
    pot = {
      lines = { { id = "p_default", text = "Zhevra, plainstrider, a little kodo dat Okamache swear died of old age, and enough pepper to make a grunt see his ancestors. De orcs complain every night and dey finish it every night, so I know I be doin' it right." } },
      choices = {
        { text = "A shared pot makes the camp strong.", next = "BACK", reply = "It do, mon! Everybody eat together.", fx = { align = { light = 1 } } },
        { text = "Every warrior should feed himself.", next = "BACK", reply = "Den feed yourself, mon. De pot be for friends.", fx = { align = { light = -1 } } },
        { text = "Do you cook for the tauren too?", next = "tauren" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    tauren = {
      lines = { { id = "t_default", text = "Pawani eat only de greens and de bread when kodo be in de pot, and I don't blame her, because dose beasts carry everything we own. So I keep a second pot for her, and she pay me in good leather aprons." } },
      choices = {
        { text = "Then cook what the tauren can eat, and spare the kodo.", next = "BACK", reply = "Dat be a kind thought, and maybe I try it one night. De orcs will riot, but dey riot every night anyway.", fx = { align = { honor = 1 } } },
        { text = "Meat's meat. A kodo that dies old should feed the camp.", next = "BACK", reply = "Dat be what I tell myself, mon, and de stew agree with me. Just don't say it where Okamache can hear you.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    camp = {
      lines = { { id = "c_default", text = "De Durotar Supply and Logistics, and they move everything the Horde need from Orgrimmar down the road and out to every camp in the Barrens. The crafters here sell their best patterns only to folk who help de camp, so if you want the good stuff, you got to earn it first." } },
      choices = {
        { text = "Who should I talk to here?", next = "who" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    who = {
      lines = { { id = "w_default", text = "Gor'mak at de anvil, Jim'bek wid his needles, and Pawani wid her hides. De Forsaken lady wid de bottles, Durelle, be smarter dan all of us, and de sky-elf, Beneris, be very polite and never eat my food, which I take personal." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    jungle = {
      lines = { { id = "j_default", text = "I be from de Echo Isles, mon, where de fish jump in de pot by demselves. De Barrens be dry and flat and full of bones, but de pay be steady, and here nobody try to put a spear in me while I cook." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    worst = {
      lines = { { id = "wo_default", text = "Scorpid tail, when I first come here, because a grunt swear it taste like crab. It taste like a boot dat been stung, mon, and de whole camp sick for two days, so now I ask Durelle before I cook anything wid a stinger." } },
      choices = {
        { text = "Durelle tests your cooking?", next = "worst_durelle" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    worst_durelle = {
      lines = { { id = "wd_default", text = "She test everything, dat one, wid her little bottles and her dead face. She can't taste nothin', so she tell me if it kill you, and I tell her if it be good, and between us we make one whole cook." } },
      choices = { { text = "A fine partnership. Something else.", next = "BACK" } },
    },
    zalazane = {
      lines = { { id = "za_default", text = "Ya, Zalazane, de witch doctor who go bad and take de isles wid his hexes. He turn our own people into his puppets, and Vol'jin take de rest of us to Sen'jin and Durotar. I left my mother's cooking pot on dat island, and I still be angry about de pot." } },
      choices = {
        { text = "Will the Darkspear take the isles back?", next = "zalazane_back" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    zalazane_back = {
      lines = { { id = "zb_default", text = "Vol'jin say one day, and Vol'jin don't say what he don't mean. Till den, de Darkspear owe Thrall a debt for givin' us a home, and a troll who forget a debt be no troll at all." } },
      choices = {
        { text = "Then the Darkspear should take the isles back by force.", next = "zalazane_stance" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    zalazane_stance = {
      big = true,
      lines = { { id = "zs_default", text = "Some de young ones say dat every night at my fire, wid deir spears in deir laps. What you say, {class}, do we wait for Vol'jin or do we go now?" } },
      choices = {
        { text = "Wait for Vol'jin. A people needs one voice.", next = "BACK", reply = "Dat be what de elders say, and I think de elders be right, even when it taste bitter.", fx = { align = { order = 1 } } },
        { text = "Go now. Every day Zalazane holds them, more are lost.", next = "BACK", reply = "Hoo, you got fire in you, mon. Don't say dat too loud near Sen'jin, but I hear you.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    pepper = {
      lines = { { id = "pe_default", text = "Good, because raptors deserve to weep for what dey do to de caravans. Jim'bek say my pepper burn holes in his cloth, and I tell him dat be his cloth's fault for bein' weak." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK" } },
    },
    recipe = {
      lines = { { id = "re_default", text = "Hah, a cousin who want to cook! Take de fish, wrap it in banana leaf, bury it in de coals wid three peppers, and pray to de loa it don't burn. Out here, no banana leaf, so I use plainstrider skin, and don't tell nobody." } },
      choices = { { text = "Your secret's safe. Something else.", next = "BACK", fx = { affinity = 2 } } },
    },
    tauren_me = {
      lines = { { id = "tm_default", text = "I know, I know, an' I keep a pot for Pawani already, so I keep a bowl for you too. Greens and bread and a little zhevra, and no kodo, I promise on my mother's pot." } },
      choices = { { text = "Thank you, Aza'bek. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    forsaken = {
      lines = { { id = "fo_default", text = "It matter to me, mon! Durelle say de same thing, and still I put de best bit on her plate, because cookin' be about de one who cook as much as de one who eat." } },
      choices = { { text = "Then I'll take a bowl. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    zalazane = { { id = "tp_zalazane", text = "He took de Echo Isles and my mother's pot. I want de pot back most of all." } },
    pepper = { { id = "tp_pepper", text = "More pepper fix most tings, mon. Not scorpid. Nothin' fix scorpid." } },
    _none = { { id = "tp_none", text = "Dat one be past me, mon, but I know de stew be ready in an hour." } },
  },
}

-- Beneris: Skyborne (Windshaper) enchanter; new to the Horde, polite and careful.
P:NPC {
  key = "beneris", id = TODO_NPC("Beneris"), name = "Beneris", title = "Enchanter", gender = "male",
  role = "vendor", tier = "service",
  communities = { "crossroads" }, temper = { "calm" }, values = { "curious" },
  notices = { "craft", "race" },
  impression = {
    first = "He speaks softly, and his eyes keep drifting to the sky as if he's listening for something.",
    third = "{name} met Beneris, a Skyborne enchanter at the Durotar Supply and Logistics camp outside the Crossroads.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Well met again, friend. The wind is quiet, and your company suits me." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Well met. I am busy with my work. Speak briefly." },
    { id = "g_default", text = "Well met, traveller. The wind is quiet today, which suits my work, if not my mood." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back. I hope the road was kind, or at least not unkind." },
  },
  notice = {
    { id = "n_ench", cat = "craft", when = { profession = "Enchanting" },
      text = "You carry dust and shards like an enchanter does, in every pocket at once. Then we speak the same language, whatever our tongues." },
    { id = "n_sky", cat = "race", when = { race = "Skyborne" },
      text = "One of our own, this far from Camp Gev'rek. The Barrens has little wind to speak of, but it is good to see a familiar face under it." },
  },
  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "I am Beneris, and I sell the formulae the camp trusts me with to those who have helped it. Thunder Bluff vouched for my people, so I came where the Horde had need of an enchanter, and here, it seems, is where the need was." },
      },
      again = {
        { id = "h_again", text = "Is there something more you wished to ask?" },
        { id = "h_again2", text = "No hurry here; I am in none, and neither is the dust." },
      },
      choices = {
        { text = "Who are your people?", next = "people" },
        { text = "How does an enchanter serve a supply camp?", next = "work" },
        { text = "You keep looking at the sky.", next = "sky" },
        { text = "Show me your formulae.", next = "BUSINESS" },
        { text = "Why did the wind spirits go quiet?", next = "quiet" },
        { text = "How do you find the orcs?", next = "orcs" },
        { text = "You don't eat Aza'bek's food, I hear.", next = "food" },
        { text = "Teach me something of your enchanting.", next = "craft", when = { profession = "Enchanting" } },
        { text = "I'm a shaman. The winds speak to me too.", next = "shaman", when = { class = "SHAMAN" } },
        { text = "What do the kodo drivers ask you to enchant?", next = "w5_drivers" },
        { text = "Farewell, Beneris.", next = "END" },
      },
    },
    w5_drivers = {
      lines = { { id = "w5_drivers_l", text = "Nothing I would call an enchantment. They ask for luck. A charm for the lead bell, a stone that will keep the Kolkar away, a feather that turns aside arrows. I tell them I cannot make luck, and they look at me as though I have refused them water." } },
      choices = {
        { text = "Do you make the charms anyway?", next = "w5_drivers2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w5_drivers2 = {
      lines = { { id = "w5_drivers2_l", text = "I make them something small. A faint warmth in the bell's metal, a stone that glows a little at dusk. It does nothing against arrows. But Okamache says the drivers who carry them sit straighter and watch the hills, and perhaps that is worth more than any rune." } },
      choices = {
        { text = "Tell them the truth. False comfort gets drivers killed.", next = "BACK", reply = "So I believe, and I have told them. They buy the charms regardless, and I cannot decide whether that is wisdom or folly.", fx = { align = { honor = 1 } } },
        { text = "If it makes them braver, let them believe.", next = "BACK", reply = "I tell myself so on the nights the wind will not speak to me.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    people = {
      lines = { { id = "p_default", text = "We are the Skyborne, and the Windshapers among us came to the Horde through the Earthen Ring. We owe a debt to the spirits of the wind, and they have gone quiet, so we came down to a world our ancestors left a very long time ago." } },
      choices = {
        { text = "The Horde is glad to have you.", next = "BACK", reply = "Generous words, and more than some of the grunts have said. I will try to earn it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Strangers from the sky should prove themselves before they're trusted.", next = "BACK", reply = "A fair demand, and it is what I would say in your place. I am trying, one enchanted bracer at a time.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    work = {
      lines = { { id = "w_default", text = "Every blade and boot that leaves this camp goes to someone who will fight with it, and a little enchantment can be the difference between a wound and a grave. Gor'mak makes the steel, and I make it remember it was meant to protect someone." } },
      choices = {
        { text = "Enchanting serves those who will fight.", next = "BACK", reply = "Every blade I bless might save a life, so I bless them carefully.", fx = { align = { light = 1 } } },
        { text = "Enchanting is just making things shiny.", next = "BACK", reply = "Spoken by someone who has never seen a blade fail.", fx = { align = { light = -1 } } },
        { text = "What does Gor'mak think of you?", next = "gormak" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    gormak = {
      lines = { { id = "gormak_default", text = "He thinks I am too thin and too quiet, and he says so every morning. But he brings me his best work before anyone else's, so I believe that is how an orc says he is pleased." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    sky = {
      lines = { { id = "s_default", text = "Do I? It is a habit, I think, from a lifetime of listening for the wind to speak. Here it only carries dust and the smell of Aza'bek's pepper, but I have not quite stopped listening." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    quiet = {
      lines = { { id = "qu_default", text = "We do not know, and that is what frightens the elders. A wind that falls silent after so long is like a friend who stops answering letters, and you begin to wonder what you said, or what has happened to them." } },
      choices = {
        { text = "Has the Earthen Ring any answers?", next = "quiet_ring" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    quiet_ring = {
      lines = { { id = "qr_default", text = "They listened with us, and they heard what we heard, which was nothing. It was they who spoke for us to Thunder Bluff, and for that I am grateful, even if they could not mend the silence." } },
      choices = {
        { text = "Should your people trust the Horde with this?", next = "quiet_stance" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    quiet_stance = {
      big = true,
      lines = { { id = "qs_default", text = "Some of my people say we should keep our troubles to ourselves until we understand them. Others say a people alone in a strange land is a people waiting to vanish. What would you tell them?" } },
      choices = {
        { text = "Stand with the Horde. It honours those who stand with it.", next = "BACK", reply = "I told my brother those very words, and he called me hopeful. I will tell him a stranger agreed.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Keep your secrets. Allies are useful, not family.", next = "BACK", reply = "A cold counsel, and perhaps a wise one. I will remember both halves of it.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    orcs = {
      lines = { { id = "or_default", text = "Loud, and direct, and kinder than they sound once they have decided you are not a fool. A grunt shared his water with me on my first day here, and then told me I would be dead by summer, and I believe he meant both as courtesies." } },
      choices = { { text = "That sounds like an orc. Something else.", next = "BACK" } },
    },
    food = {
      lines = { { id = "fo_default", text = "I have tried, truly, but our cooking was made of things that grow near the clouds, and her pepper sets my throat burning for an hour. She takes it as an insult, and I take her teasing as a kindness, and we go on like that." } },
      choices = { { text = "Try the greens she keeps for Pawani.", next = "BACK", reply = "Greens? I did not know there was such a pot. Thank you, I will ask her tonight.", fx = { affinity = 1 } } },
    },
    craft = {
      lines = { { id = "cr_default", text = "Then here is the one thing I was taught first: an enchantment is a promise you put into an object, and the object must be able to keep it. Put a promise of fire into flimsy leather, and the leather will break its word." } },
      choices = { { text = "I'll remember that. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    shaman = {
      lines = { { id = "sh_default", text = "Do they? Then tell me, when you call on the air, does it answer quickly, as it used to for us? <He leans closer, more eager than you have seen him.> Even a little news of the winds would be welcome." } },
      choices = {
        { text = "It answers me. Maybe it's waiting for you.", next = "BACK", fx = { affinity = 2 } },
        { text = "It's been sluggish lately, I admit.", next = "BACK", reply = "Then it is not only us. That is worse news and better news at once." },
      },
    },
  },
  topics = {
    skyborne = { { id = "tp_sky", text = "My people. We came down because the wind stopped speaking to us, and we are still learning how to live with the silence." } },
    gormak = { { id = "tp_gormak", text = "A fine smith and a gruff man. I suspect the two are related." } },
    _none = { { id = "tp_none", text = "I know little of that, I fear. I am still learning this world's names." } },
  },
}

-- Apothecary Durelle: Forsaken alchemist of the Royal Apothecary Society, lent to the camp.
P:NPC {
  key = "apothecary_durelle", id = TODO_NPC("Apothecary Durelle"), name = "Apothecary Durelle", title = "Alchemist", gender = "female",
  role = "vendor", tier = "service",
  communities = { "crossroads" }, temper = { "cold" }, values = { "clever" },
  notices = { "craft", "race" },
  impression = {
    first = "She measures you with the same flat look she gives her reagents.",
    third = "{name} met Apothecary Durelle, a Forsaken alchemist of the Royal Apothecary Society working at the Durotar Supply and Logistics camp.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, you. You may come closer to the bench. I trust you to know which is which." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Mind the bench. Some bottles are not medicine." },
    { id = "g_default", text = "Keep clear of the bench. Some of these bottles are medicine, and some are very much not." },
    { id = "g_back", when = { metBefore = true }, text = "Back from the dust, and still breathing, I see. The Barrens hasn't finished with you yet." },
  },
  notice = {
    { id = "n_alch", cat = "craft", when = { profession = { "Alchemy", "Herbalism" } },
      text = "Herb stains under the nails. Good, then you'll know not to touch anything on this table without asking." },
    { id = "n_undead", cat = "race", when = { race = "Scourge" },
      text = "One of the Dark Lady's own, out here in the sun. We both look worse for it, but at least we don't sweat." },
  },
  start = "hello",
  nodes = {
    dh_tauren = {
      lines = {
        { id = "dh_tauren_l", narr = "She sets down a flask and very nearly smiles.", text = "Some of them do, which surprised me more than anything else in this wretched place. An old tauren herbalist comes up with the Mulgore caravans, and she trades me her root poultices for my antivenom, recipe for recipe. Her methods are crude, all prayers and smoke and a great deal of humming, but her patients live, which is more than I can say for some of the Society's." },
      },
      choices = {
        { text = "What has she taught you?", next = "dh_ta_taught" },
        { text = "What does she make of you?", next = "dh_ta_think" },
        { text = "Healing should be shared with whoever needs it.", next = "dh_ta_share", fx = { align = { light = 1 } } },
        { text = "Keep the Society's secrets. Trade her nothing of value.", next = "dh_ta_keep", fx = { align = { light = -1 } } },
        { text = "Let's discuss something else.", next = "BACK" },
      },
    },
    dh_ta_taught = {
      lines = { { id = "dh_ta_taught_l", text = "That earthroot works better chewed than boiled, which offended me deeply as a chemist, and that a poultice of mageroyal draws a scorpid's venom out before it sets. I've tested both on the caravan drivers, with their permission, mostly, and she was right on both counts." } },
      choices = {
        { text = "You sound almost impressed.", next = "BACK", reply = "I am impressed. Don't repeat that, especially to her.", fx = { affinity = 1 } },
        { text = "Can we talk about something else?", next = "BACK" },
      },
    },
    dh_ta_think = {
      lines = { { id = "dh_ta_think_l", text = "She asked me once whether it hurt, being what I am, and then she laid a hand on my arm and hummed at me for a while. I told her it did nothing, which was true. I didn't tell her I've thought about it every day since, which is also true." } },
      choices = {
        { text = "Perhaps it did more than you think.", next = "BACK", reply = "Perhaps. I'll let you know if I start humming.", fx = { affinity = 1 } },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    dh_ta_share = {
      lines = { { id = "dh_ta_share_l", text = "A generous view, and a living one. I'll admit the trade has made me better at my work and the caravans healthier, and the Dark Lady loses nothing by it. If the Society disagrees, they're welcome to come out here and argue with me in the dust." } },
      choices = {
        { text = "I doubt they'd last a day out here.", next = "BACK", reply = "Neither do I, which is why I'm so confident.", fx = { affinity = 1 } },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    dh_ta_keep = {
      lines = { { id = "dh_ta_keep_l", text = "The Society would say so, and in the Undercity I'd have said it too. But out here a secret doesn't stop a snakebite, and she has given me more than I've given her. I'll keep the cellar recipes to myself, if that comforts you, and trade her the rest." } },
      choices = {
        { text = "Fair enough. The cellar recipes stay buried.", next = "BACK", reply = "Buried is a word we use carefully, but yes.", fx = { affinity = 1 } },
        { text = "Something else, Apothecary.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "Apothecary Durelle, of the Royal Apothecary Society, lent to this dusty camp to keep the Horde's caravans in elixirs. The recipes I sell are good ones, and I sell them only to those the camp has learned to trust." },
      },
      again = {
        { id = "h_again", text = "Something else? Be quick, the distillate won't wait." },
        { id = "h_again2", text = "Stay as long as you like. I have all the time in the world, unfortunately." },
      },
      choices = {
        { text = "Do the tauren healers share their remedies with you?", next = "dh_tauren" },
        { text = "I'd have thought the Society would keep you in Tirisfal.", next = "society" },
        { text = "What do the caravans need most?", next = "caravans" },
        { text = "You don't seem to like the living much.", next = "living" },
        { text = "Show me your recipes.", next = "BUSINESS" },
        { text = "What roots does the Barrens grow?", next = "roots" },
        { text = "Do you serve the Dark Lady's plague research?", next = "plague" },
        { text = "That green bottle is smoking.", next = "bottle" },
        { text = "Who are you, under the Society's robes?", next = "self" },
        { text = "Do the orcs here trust you?", next = "orcs", when = { race = { "Orc", "Troll", "Tauren" } } },
        { text = "Mix me something, sister. I'm one of you.", next = "sister", when = { race = "Scourge" } },
        { text = "I'll leave you to it.", next = "END" },
      },
    },
    society = {
      lines = { { id = "s_default", text = "The Dark Lady keeps her promises to the Horde, and this is one of them, in a bottle. The Barrens also grows a few roots that don't grow in Tirisfal, and I am not too proud to study them while I'm here." } },
      choices = {
        { text = "The Forsaken should share their craft freely with the Horde.", next = "BACK", reply = "Freely? Nothing is free, but I sell at a fair price, and that is generous enough for one of us.", fx = { align = { order = 1 } } },
        { text = "I'd keep the best recipes for Undercity, myself.", next = "BACK", reply = "So would most of the Society, and so we do. What I sell here is good, not best, and the orcs needn't know the difference.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    caravans = {
      lines = { { id = "c_default", text = "Antivenom, chiefly, because every snake and scorpid between here and Ratchet seems to want a bite of a kodo driver. After that, healing draughts, and after that, something to keep the grunts awake on the night watch." } },
      choices = {
        { text = "Antivenom saves the caravans.", next = "BACK", reply = "The snakes are relentless. So am I.", fx = { align = { light = 1 } } },
        { text = "Poison is more useful than medicine.", next = "BACK", reply = "For some. Mind the bench.", fx = { align = { light = -1 } } },
        { text = "Does Aza'bek's cooking count as poison?", next = "azabek" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    azabek = {
      lines = { { id = "a_default", text = "I have tested it, out of professional curiosity, and it isn't, though the pepper would strip rust. I have no sense of taste left, so she gives me a double helping to watch me not react, and we are both entertained." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    living = {
      lines = { { id = "l_default", text = "I like them well enough, as customers. I was one of them once, in a house in Lordaeron with a garden, and I don't miss it as much as you would expect, which is the most honest thing I'll tell you today." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    roots = {
      lines = { { id = "ro_default", text = "Earthroot, mageroyal, and a little peacebloom that the kodo trample before I can reach it. There's a pale weed near the Stagnant Oasis that I've not named yet, and I don't intend to share it until I've learned what it does to a rat." } },
      choices = {
        { text = "And what does it do to a rat?", next = "roots_rat" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    roots_rat = {
      lines = { { id = "rr_default", text = "So far, it makes the rat very calm and then very dead, in that order and rather quickly. Grand Apothecary Putress would be delighted, and that is exactly why I haven't written to him yet." } },
      choices = {
        { text = "You don't trust Putress?", next = "roots_putress" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    roots_putress = {
      big = true,
      lines = { { id = "rp_default", text = "I trust him to do what he likes with whatever I send him. The Society asks for loyalty, and the Horde asks for elixirs, and I sometimes wonder which I'm really out here for. Where would you send the weed, in my place?" } },
      choices = {
        { text = "To the Society. You're sworn to the Undercity first.", next = "BACK", reply = "How dutiful. I'll write the letter, eventually, once I've finished my own notes.", fx = { align = { order = 1 } } },
        { text = "Keep it. Some knowledge is safer in one head.", next = "BACK", reply = "Careful, now, that sounds almost like conscience. I'll pretend I didn't hear it.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    plague = {
      lines = { { id = "pl_default", text = "I make antivenom and healing draughts, which is what the Society tells the Horde we make. What the Society makes in its own cellars is the Society's business, and asking about it out here is a good way to be remembered by the wrong people." } },
      choices = { { text = "Understood. Something else.", next = "BACK" } },
    },
    bottle = {
      lines = { { id = "bo_default", text = "It does that. Don't breathe near it, and don't let Aza'bek borrow it for her stew, which she tried once, thinking it was vinegar. It was not vinegar." } },
      choices = { { text = "I'll keep my distance. Something else.", next = "BACK" } },
    },
    self = {
      lines = { { id = "se_default", text = "A woman who made perfume in Andorhal and sold it to the nobles' wives, if you must know. The plague made a chemist of me in the end, because a perfumer and a poisoner use the same flasks and need the same steady hands." } },
      choices = { { text = "That's quite a change of trade. Something else.", next = "BACK" } },
    },
    orcs = {
      lines = { { id = "oc_default", text = "They drink what I give them and don't ask what's in it, which is either trust or thirst. The tauren ask, politely, every time, and I've come to like them for it." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    sister = {
      lines = { { id = "si_default", text = "One of us, yes, and so you'll know I can't mix you a cure for anything that matters. I can give you advice for free, though: keep out of the sun at noon, and keep your stitches oiled, because the dust out here gets in everywhere." } },
      choices = { { text = "Good advice. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    putress = { { id = "tp_putress", text = "The Grand Apothecary. Ambitious, brilliant, and someone I'd rather write to than stand beside." } },
    antivenom = { { id = "tp_antivenom", text = "Every snake in the Barrens wants a kodo driver. I sell the answer by the vial." } },
    _none = { { id = "tp_none", text = "Neither do I, and I don't intend to find out. Was there anything else?" } },
  },
}

-- Gor'mak: orc blacksmith of the camp (not the Thunder Bluff Gor'mak).
P:NPC {
  key = "gormak_dsl", id = TODO_NPC("Gor'mak"), name = "Gor'mak", title = "Blacksmith", gender = "male",
  role = "blacksmith", tier = "service",
  communities = { "crossroads" }, temper = { "gruff" }, values = { "proud" },
  notices = { "craft", "class" },
  impression = {
    first = "He doesn't stop hammering to talk, and he doesn't need to.",
    third = "{name} met Gor'mak, the orc blacksmith at the Durotar Supply and Logistics camp outside the Crossroads.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, the one with sense. Good. Stand close; I'll show you a plan worth having." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Stand back from the sparks." },
    { id = "g_default", text = "Stand back from the sparks, unless you want a new scar to brag about." },
    { id = "g_back", when = { metBefore = true }, text = "Hah, it's the one who bought my blade. Is that blade still holding its edge, or did you come to tell me it broke?" },
  },
  notice = {
    { id = "n_bs", cat = "craft", when = { profession = "Blacksmithing" },
      text = "Those are smith's hands. Good, then you'll understand why I don't give my plans to just anyone." },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "Your armour's been hit hard and patched badly. Come back when you're ready to let a real smith look at it." },
  },
  start = "hello",
  nodes = {
    gm_prentice = {
      lines = {
        { id = "gmt_default", narr = "He brings the hammer down once more, harder than he needs to.", text = "One. A young troll from Sen'jin named Zan'jo, who had good arms and no patience. He lasted two winters at my anvil before he went to a smith in Orgrimmar who pays better and shouts less." },
      },
      choices = {
        { text = "Was Zan'jo any good?", next = "gm_good" },
        { text = "Would you take on another apprentice?", next = "gm_another" },
        { text = "An apprentice should obey the master without question.", next = "gm_obey", fx = { align = { order = 1 } } },
        { text = "A good apprentice should challenge his master.", next = "gm_challenge", fx = { align = { order = -1 } } },
        { text = "Let me change the subject.", next = "BACK" },
      },
    },
    gm_good = {
      lines = { { id = "gmgood_default", text = "Better than he knew. His welds were ugly, but they held, and that is the part that matters when an axe meets a centaur's skull. I never told him so. Perhaps I should have." } },
      choices = {
        { text = "It isn't too late to send him word.", next = "BACK", reply = "Hm. The kodo go to Orgrimmar every week. Perhaps.", fx = { affinity = 1 } },
        { text = "There's something else I wanted to ask.", next = "BACK" },
      },
    },
    gm_another = {
      lines = { { id = "gmanother_default", text = "Only one who sweeps my floor for a month without complaint. Most quit by the second week, because they came to make swords, not to tidy sparks. The one who stays is the one I will teach." } },
      choices = {
        { text = "Patience before steel. I understand.", next = "BACK", reply = "Patience first, aye. That puts you ahead of Zan'jo already.", fx = { affinity = 1 } },
        { text = "Let's turn to another matter.", next = "BACK" },
      },
    },
    gm_obey = {
      lines = { { id = "gmobey_default", text = "Yes. The forge does not forgive a careless hand, and neither do I. Zan'jo questioned everything, and twice it nearly cost him an eye." } },
      choices = {
        { text = "Discipline keeps the smith alive.", next = "BACK", reply = "Right, and it keeps alive the grunt who carries his work.", fx = { affinity = 1 } },
        { text = "I'll ask about something else now.", next = "BACK" },
      },
    },
    gm_challenge = {
      lines = { { id = "gmchallenge_default", text = "Hmph. Zan'jo would agree with you. He once told me my axe hafts were too heavy, and I threw him out of the camp for a day. He was right, and I changed them, and I still haven't told him that either." } },
      choices = {
        { text = "You owe him more than one message, Gor'mak.", next = "BACK", reply = "Hm. Maybe I do. But that stays between us.", fx = { affinity = 1 } },
        { text = "Back to my other questions, then.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "Gor'mak. I make the steel that goes out of this camp on the backs of kodo, to every grunt from the Crossroads to Camp Taurajo. My plans go to those who've helped the camp, because I won't have my work made badly by strangers." },
      },
      again = {
        { id = "h_again", text = "Talk between strokes, or the anvil talks over you." },
        { id = "h_again2", text = "Still here. Ask, then." },
      },
      choices = {
        { text = "Have you ever taken an apprentice?", next = "gm_prentice" },
        { text = "Where did you learn your trade?", next = "past" },
        { text = "You guard those plans like gold.", next = "plans" },
        { text = "The enchanter says you're fond of him.", next = "beneris" },
        { text = "Let me see your plans.", next = "BUSINESS" },
        { text = "What's the hardest thing you've ever forged?", next = "hardest" },
        { text = "Do you remember the internment camps well?", next = "camps" },
        { text = "Your anvil's seen some use.", next = "anvil" },
        { text = "I could use a smith's eye on my weapon.", next = "eye", when = { class = { "WARRIOR", "PALADIN", "SHAMAN" } } },
        { text = "My father was in the camps too.", next = "father", when = { race = "Orc" } },
        { text = "Where does your steel end up, mostly?", next = "w5_steel" },
        { text = "I'll go.", next = "END" },
      },
    },
    w5_steel = {
      lines = { { id = "w5_steel_l", text = "Everywhere the kodo go. The Crossroads towers, Taurajo's wall, the grunts at Mor'shan holding the elves back from the lumber road. Wherever the Horde is standing in the Barrens, there's a blade of mine nearby, unless somebody's lost it." } },
      choices = {
        { text = "Have any ever come back to you?", next = "w5_steel2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w5_steel2 = {
      lines = { { id = "w5_steel2_l", text = "One. A Mor'shan grunt brought it back on a kodo, notched clean through near the hilt by a Sentinel glaive. He'd held the gate with it for an hour before it broke. I keep it under the anvil, so I remember what my work is for." } },
      choices = {
        { text = "That's a better story than any plan could tell.", next = "BACK", reply = "Hm. It is. Don't tell Beneris I said so. He'll make it into a poem." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    past = {
      lines = { { id = "p_default", text = "In the camps, under human guards, mending their chains because they'd let no orc near a real forge. When Thrall broke us out I swore I'd never make another chain, and I've kept that oath, so now I make the things that keep chains off us." } },
      choices = {
        { text = "Then forge well, and let no orc wear chains again.", next = "BACK", reply = "No chains, ever again; every blade I make is a piece of that oath. Lok'tar.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "The humans earned what's coming from your steel.", next = "BACK", reply = "Some of them did, and some are dead already. The Warchief says peace, and I make steel either way.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    plans = {
      lines = { { id = "pl_default", text = "I've seen a good plan in a bad smith's head still make a bad sword, and some grunt died holding it. Help the camp, haul its loads and guard its roads, and I'll know you finish what you start." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    beneris = {
      lines = { { id = "b_default", text = "Fond? He's thin as a reed and talks to the sky. But he puts a light on my steel that makes it hold, and he never wastes my time, so I give him my best work first." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    hardest = {
      lines = { { id = "ha_default", text = "An axe for one of the Warchief's guards who wanted it light enough to throw and heavy enough to split a shield. I broke four blanks getting it right, and he never said thank you, but he came back alive, and that's thanks enough." } },
      choices = { { text = "That's a smith's pride. Something else.", next = "BACK" } },
    },
    camps = {
      lines = { { id = "ca_default", text = "Well enough. The humans fed us slop and watched us waste away, and most of us were too sick in the blood to care. I mended their chains because it was that or sit and rot." } },
      choices = {
        { text = "A good plan makes a good sword.", next = "BACK", reply = "Aye. Plan the blade before you heat the steel, and the steel forgives you.", fx = { align = { order = 1 } } },
        { text = "A good smith doesn't need plans.", next = "BACK", reply = "Then he makes bad swords.", fx = { align = { order = -1 } } },
        { text = "What broke the lethargy, for you?", next = "camps_thrall" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    camps_thrall = {
      lines = { { id = "ct_default", text = "Thrall. Word came that a young orc was raiding the camps and freeing us, and that he carried the old ways. I heard it, put down my hammer, and walked out of the gate when it opened, and I've never looked back." } },
      choices = {
        { text = "And now the Warchief talks peace with the humans.", next = "camps_stance" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    camps_stance = {
      big = true,
      lines = { { id = "cs_default", text = "Peace with the humans. I've chewed on that for years. Some grunts call it wisdom, and some call it weakness. Which is it, to you?" } },
      choices = {
        { text = "Wisdom. Endless war is how we got the demon blood.", next = "BACK", reply = "Hm. You speak like a shaman. Thrall would say the same, and he carries the Doomhammer while I carry a spear, so I'll not argue.", fx = { align = { order = 1 } } },
        { text = "Weakness. The humans haven't earned peace.", next = "BACK", reply = "My blood boils at it too. But I follow the Warchief, so I'll keep my hammer for raptors.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    anvil = {
      lines = { { id = "an_default", text = "It came off a Kul Tiran ship that ran aground on the Durotar coast. Good dwarven iron, it is, and I'm told the dwarves would be very angry to know an orc owns it, which makes me like it more." } },
      choices = { { text = "Fine spoils. Something else.", next = "BACK" } },
    },
    eye = {
      lines = { { id = "ey_default", text = "<He takes your weapon, sights down the edge and grunts.> You've been hitting bone with it, and the edge has rolled near the tip. Hone it on the back stroke, not the front, and stop chopping trees with it." } },
      choices = { { text = "I'll do that. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    father = {
      lines = { { id = "fa_default", text = "Every orc of our age knows what it took out of us. Honour him by making something, not by hating, because hate is easy and hate is what the camps were made of." } },
      choices = { { text = "I'll remember that, smith.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    thrall = { { id = "tp_thrall", text = "He opened the gates. That's all I need to know about him." } },
    camps = { { id = "tp_camps", text = "I mended chains there. I won't make another." } },
    _none = { { id = "tp_none", text = "Don't know. Ask someone who isn't busy." } },
  },
}

-- Jim'bek: jungle troll tailor; vain about his cloth, cheerful.
P:NPC {
  key = "jimbek", id = TODO_NPC("Jim'bek"), name = "Jim'bek", title = "Tailor", gender = "male",
  role = "vendor", tier = "service",
  communities = { "crossroads" }, temper = { "jolly" }, values = { "proud" },
  notices = { "craft", "race" },
  impression = {
    first = "He looks your clothes over before he looks at your face.",
    third = "{name} met Jim'bek, the jungle troll tailor at the Durotar Supply and Logistics camp outside the Crossroads.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, friend! Your stitching be better now, mon. Come, I show you somethin' new." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Look at dat stitching. Bad, mon. Very bad." },
    { id = "g_default", text = "Ah, look at dat stitching on you, mon. We can do better, ya, much better." },
    { id = "g_back", when = { metBefore = true }, text = "Back to Jim'bek! You finally decide to dress like you mean it, mon?" },
  },
  notice = {
    { id = "n_tailor", cat = "craft", when = { profession = "Tailoring" },
      text = "Needle calluses on de thumb! A tailor, and you still wearing dat? Shame on you, mon." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear cousin! You tell Aza'bek her pepper burn holes in my cloth, mon, 'cause she don't believe me." },
  },
  start = "hello",
  nodes = {
    x4_dye = {
      lines = {
        { id = "x4_dye_1", text = "From de land itself, mon, if you know where to look. De red comes from de Barrens dust boiled wit' salt, de blue from a root de tauren dig near de oases, an' de black from burnt thorn bark, which stains your hands for days, mon." },
      },
      choices = {
        { text = "Which is the hardest to make?", next = "x4_dye2" },
        { text = "Dust into dye. Which colour gives you the most trouble?", next = "x4_dye2" },
        { text = "I'll leave the dyeing to you. Something else.", next = "BACK" },
      },
    },
    x4_dye2 = {
      lines = {
        { id = "x4_dye2_1", text = "De blue, mon, every time, because de root grows thinner every season wit' de oases failing. De tauren say de druids in de caverns be dreamin' wrong, an' I say I just want my blue back." },
      },
      choices = {
        { text = "I'm a tailor. I'd pay well for that blue.", when = { profession = "Tailoring" }, next = "BACK", reply = "Den you an' me be rivals for de same root, mon. I like you already.", fx = { affinity = 1 } },
        { text = "The oases matter more than dye.", next = "BACK", reply = "Dey do, mon, but I be a tailor, so forgive me my blue." },
        { text = "Use the red more, then.", next = "BACK", reply = "Everybody in de Barrens wear red already, mon. Dat be de whole problem." },
      },
    },
    x4_haggle = {
      lines = {
        { id = "x4_haggle_1", text = "Every goblin who walks past, mon, an' Quickcoin at de auction counter tried once to sell my own robes back to me for twice what he paid. I laughed so hard I gave him a discount, which be de only time a goblin ever beat me." },
      },
      choices = {
        { text = "Did he really try that?", next = "x4_haggle2" },
        { text = "Wasn't he ashamed to try that on you?", next = "x4_haggle2" },
        { text = "I'll pay what you ask. Something else.", next = "BACK" },
      },
    },
    x4_haggle2 = {
      lines = {
        { id = "x4_haggle2_1", text = "He did, mon, an' he wasn't even ashamed. So tell me, when you buy somethin', do you haggle or do you pay what de man asks?" },
      },
      choices = {
        { text = "I haggle. Every copper counts.", next = "BACK", reply = "Den you an' Quickcoin should have dinner, mon. Leave me out of it.", fx = { trait = { witty = 1 } } },
        { text = "I pay what's asked. Good work deserves it.", next = "BACK", reply = "Ahh, mon, you be my favourite kind of customer.", fx = { trait = { kind = 1 } } },
        { text = "I don't buy what I can't afford.", next = "BACK", reply = "Wise. Most of my customers learn dat too late.", fx = { trait = { cautious = 1 } } },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "Jim'bek, tailor to de Horde's finest, or at least to de ones who stop by dis camp. My patterns be fire and shadow and moonlight, and I sell dem to de folk who help de camp, because good cloth be wasted on bad friends." },
      },
      again = {
        { id = "h_again", text = "Plenty of time and thread here, mon, so stay a while." },
        { id = "h_again2", text = "Jim'bek be sewing while you talk, mon." },
      },
      choices = {
        { text = "Fire and shadow? In cloth?", next = "patterns" },
        { text = "Where did you learn to sew?", next = "learn" },
        { text = "Let me see your patterns.", next = "BUSINESS" },
        { text = "Who's your best customer?", next = "customer" },
        { text = "What's wrong with my clothes, exactly?", next = "clothes" },
        { text = "Where do you get your cloth out here?", next = "cloth" },
        { text = "I'm a mage. Show me what your shadow weave does.", next = "mage", when = { class = { "MAGE", "WARLOCK", "PRIEST" } } },
        { text = "I've heard trolls make poor tailors.", next = "insult" },
        { text = "What would you sew for Thrall, if he stopped by?", next = "w5_thrall" },
        { text = "Where do your colours come from, out here in the dust?", next = "x4_dye" },
        { text = "Does anyone ever haggle with you?", next = "x4_haggle" },
        { text = "I'll be going.", next = "END" },
      },
    },
    w5_thrall = {
      lines = { { id = "w5_thrall_l", text = "Ahh, now you ask me a good question, mon. Somet'ing dark, wit' a little storm in de weave, so it move when he move. Not too fancy. De Warchief, he wear dat old plate of Doomhammer's, and nobody gonna tell him to take it off." } },
      choices = {
        { text = "Should a Warchief dress plainly?", next = "w5_thrall2" },
        { text = "My Warchief would never wear troll silk.", next = "BACK", when = { race = "Orc" }, reply = "Dat's because nobody ever offer him de good stuff, mon. One day." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w5_thrall2 = {
      lines = { { id = "w5_thrall2_l", text = "Dat be de argument, ya. Some say he should look like any grunt, so de grunts know he be one of dem. Some say he should look like a king, so de Alliance know who dey be dealin' wit'. Me, I say he should look like he chose it himself." } },
      choices = {
        { text = "A Warchief should look like his warriors.", next = "BACK", reply = "Dat be de orc way, and it be why orcs dress so bad. But I respect it, mon.", fx = { align = { order = -1 } } },
        { text = "A leader should look like a leader. Let him shine.", next = "BACK", reply = "Ya! Somebody understand. I make you somet'ing shiny too, if you got de coin.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    patterns = {
      lines = { { id = "p_default", text = "Ya, mon, de flame patterns hold a little fire in de weave, and de black ones drink de light. A mage wear my work and every spell come out a little hotter, and dat be worth more dan any plate armour." } },
      choices = {
        { text = "Fine cloth should go to whoever needs it, not whoever earns it.", next = "BACK", reply = "Ha! You be soft-hearted, mon, and I like dat. But de camp make de rules, not Jim'bek.", fx = { align = { order = -1 } } },
        { text = "Right. Make them earn it.", next = "BACK", reply = "Dat be de way. A cloak you earn, you take care of.", fx = { align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    learn = {
      lines = { { id = "l_default", text = "My mother sew nets on de Echo Isles, and nets be just cloth with big holes. I sew smaller holes, and den no holes, and den Orgrimmar start payin' me, and here I be." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    customer = {
      lines = { { id = "cu_default", text = "A Forsaken warlock from Undercity who come through every month and buy de black cloth by de bolt. She never smile, she never haggle, and she pay in gold, so she be my favourite customer in de whole world, mon." } },
      choices = {
        { text = "Good stitching is a craft worth learning.", next = "BACK", reply = "It be, mon! My mother taught me.", fx = { align = { order = 1 } } },
        { text = "Stitching's just sewing holes together.", next = "BACK", reply = "Den go sew your own holes, mon.", fx = { align = { order = -1 } } },
        { text = "And your worst?", next = "customer_worst" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    customer_worst = {
      lines = { { id = "cw_default", text = "An orc grunt who want a robe wid spikes on it. Cloth wid spikes, mon! I make it for him anyway, and he wear it into de Crossroads, and now three more grunts want one, so maybe he not my worst after all." } },
      choices = { { text = "Fashion is strange. Something else.", next = "BACK" } },
    },
    clothes = {
      lines = {
        { id = "cl_default", text = "De hem be crooked, de seams be loose, and dat colour don't suit you at all, {g:mon|sister}. You need somethin' wid a little red in it, to say you mean business." },
        { id = "cl_female", when = { gender = "female" }, text = "De hem be crooked and de colour be sad, sister. A woman who walk de Barrens should look like she own it, not like she got lost in it." },
      },
      choices = {
        { text = "Clothes are for keeping warm, not looking pretty.", next = "BACK", reply = "Ha! Den you be warm and ugly, and Jim'bek be very sad for you." },
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    cloth = {
      lines = { { id = "ct_default", text = "Wool from Mulgore, silk from de spiders, and mageweave dat de goblins sell me from who-knows-where at a price dat make me cry. Pawani give me leather for de trims, and I make her an apron every season to say thank you." } },
      choices = {
        { text = "Goblin cloth? Isn't that Alliance trade?", next = "cloth_stance" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    cloth_stance = {
      big = true,
      lines = { { id = "cs_default", text = "Maybe, maybe not, mon, de goblins don't say and I don't ask. Some grunts say a Horde tailor should only use Horde cloth. What you think?" } },
      choices = {
        { text = "Good cloth is good cloth. Buy what works.", next = "BACK", reply = "Dat be what I say! A seam don't know who grew de silk.", fx = { align = { honor = -1 } } },
        { text = "The grunts are right. Buy from your own.", next = "BACK", reply = "Hm, maybe, an' maybe I try it, if Mulgore ever learn to grow silk.", fx = { align = { honor = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    mage = {
      lines = { { id = "ma_default", text = "Ya, mon, feel dis. <He holds out a black sleeve; it is cold, and the light around it seems thinner.> De weave drink a little light, and give it back to whoever wear it when dey cast. Help de camp, and it be yours." } },
      choices = { { text = "Impressive work. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    insult = {
      lines = { { id = "in_default", text = "Who say dat? Some orc wid a sackcloth shirt? Trolls been weavin' since before orcs come through de Dark Portal, mon, and you go tell him Jim'bek said so." } },
      choices = { { text = "I'll pass it on. Something else.", next = "BACK" } },
    },
  },
  topics = {
    tailoring = { { id = "tp_tailoring", text = "Small holes, den no holes. Dat be de whole art, mon." } },
    _none = { { id = "tp_none", text = "Dat I don't know, mon, but I know your hem be crooked." } },
  },
}

-- Okamache: tauren kodo handler; keeps the camp's pack kodo.
P:NPC {
  key = "okamache", id = TODO_NPC("Okamache"), name = "Okamache", title = "Kodo Handler", gender = "male",
  role = "vendor", tier = "service",
  communities = { "crossroads" }, temper = { "calm" }, values = { "kind" },
  notices = { "race", "class" },
  impression = {
    first = "He talks to the kodo more gently than he talks to you, and you don't mind.",
    third = "{name} met Okamache, the tauren who handles the pack kodo of the Durotar Supply and Logistics camp.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Walk freely, friend. The kodo remember kindness, and they remember you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Walk slowly near the kodo. They remember rudeness." },
    { id = "g_default", text = "Walk slowly near the kodo, friend. They are tired, and they remember rudeness." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back. The herd is well, and I hope you are too." },
  },
  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "{g:Brother|Sister} of the plains. You will understand why I don't let the orcs shout at my kodo." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "I see a beast at your side, so you know a creature works best for someone it trusts." },
  },
  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "I am Okamache, and I keep the kodo that carry this camp's goods down the long roads. Every crate of steel and cloth you see here went out on a kodo's back, and came back with a kodo grumbling under it." },
      },
      again = {
        { id = "h_again", text = "Is there more you would know, friend?" },
        { id = "h_again2", text = "The kodo are resting, and so am I." },
      },
      choices = {
        { text = "Those two over there look idle.", next = "offduty" },
        { text = "Is it hard work for them?", next = "hard" },
        { text = "What do you sell?", next = "BUSINESS" },
        { text = "Do the kodo have names?", next = "names" },
        { text = "Where do the caravans run?", next = "routes" },
        { text = "Aza'bek cooks kodo, I hear.", next = "stew" },
        { text = "How did you come to keep the herd?", next = "past" },
        { text = "Could you teach me about beasts?", next = "hunter", when = { class = { "HUNTER", "DRUID" } } },
        { text = "What happens to a kodo too old to carry?", next = "w5_old" },
        { text = "Walk with the Earth Mother.", next = "END" },
      },
    },
    w5_old = {
      lines = { { id = "w5_old_l", text = "When a kodo grows too old, it knows. It stops eating with the herd, and it looks west, toward Desolace, where the old ones go to lie down among their ancestors. My people call that place the Kodo Graveyard, and every kodo finds its way there in the end." } },
      choices = {
        { text = "Do you let them go, when they look west?", next = "w5_old2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w5_old2 = {
      lines = { { id = "w5_old2_l", text = "Some keepers do. Some keep them on light work until they fall in the harness. I have done both, and I am not proud of either. Letting them go means a long walk alone. Keeping them means they never reach their ancestors." } },
      choices = {
        { text = "Let them walk to their ancestors. It is their right.", next = "BACK", reply = "Yes. I unbuckle the harness myself, and I walk the first mile with them.", fx = { align = { light = 1 } } },
        { text = "Keep them close and safe. The road west is deadly.", next = "BACK", reply = "It is. And yet they look west every evening, and I feel it in my own bones.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    offduty = {
      lines = { { id = "o_default", text = "They have earned their rest, and I will not let anyone load them until it is over. The orcs grumble that a kodo standing still is a waste, but a kodo worked to death carries nothing at all." } },
      choices = {
        { text = "Good. A beast that's rested serves longer.", next = "BACK", reply = "You understand. The Earth Mother made them patient, not endless.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "The Horde needs those loads moved now, though.", next = "BACK", reply = "The Horde always needs something now. The kodo will move it tomorrow, and the day after that, because I let them rest today.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hard = {
      lines = { { id = "h2_default", text = "The road is hot and the Barrens has thieves, quilboar and centaur both, who would rather take a load than carry one. A kodo does not fear them, but it does not like them, and I like them even less." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    names = {
      lines = { { id = "na_default", text = "Every one. The old bull is Thunderhoof, the grey cow is Mother Dust, and the young one who bit the orc is Patience, which I named her before she showed me otherwise. A creature that has a name is harder to work to death." } },
      choices = { { text = "Patience bit an orc?", next = "names_bite" }, { text = "I had something else on my mind.", next = "BACK" } },
    },
    names_bite = {
      lines = { { id = "nb_default", text = "He tried to load her while she was eating. She bit him gently, for a kodo, and he lived, and he has never tried it again, so I count it as a lesson well taught." } },
      choices = { { text = "A good teacher. Something else.", next = "BACK" } },
    },
    routes = {
      lines = { { id = "ro_default", text = "North to Orgrimmar through the pass, south to Camp Taurajo, and west sometimes to the Stonetalon road. The southern road is the hardest, because the centaur ride along it and the Kolkar think every caravan is a gift from their spirits." } },
      choices = {
        { text = "The kodo deserve respect for their work.", next = "BACK", reply = "They do. They carry the Horde.", fx = { align = { light = 1 } } },
        { text = "Kodo are just beasts of burden.", next = "BACK", reply = "Then they will remember that.", fx = { align = { light = -1 } } },
        { text = "Do you lose many kodo to raiders?", next = "routes_raid" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    routes_raid = {
      lines = { { id = "rr_default", text = "Three this season, and I sang for each of them. The grunts say we should ride out and burn the centaur camps so the roads are clear, and the elders at Taurajo say the centaur would only come back angrier." } },
      choices = {
        { text = "Which do you believe?", next = "routes_stance" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    routes_stance = {
      big = true,
      lines = { { id = "rs_default", text = "Kodo handlers believe in strong legs and short roads, and so do I. But tell me what you think, since you walk those roads too." } },
      choices = {
        { text = "Guard the caravans, but leave the centaur camps be.", next = "BACK", reply = "The patient road, then. The elders would like you.", fx = { align = { light = 1 } } },
        { text = "Burn them out. The roads must be safe.", next = "BACK", reply = "The grunts would like you, then. I hope the Earth Mother agrees with you, for all our sakes.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    stew = {
      lines = { { id = "st_default", text = "She says the kodo in her pot died of old age, and I let her say it, because she is kind and the orcs must eat. I do not eat it, and I do not watch her cook it." } },
      choices = { { text = "That's generous of you. Something else.", next = "BACK" } },
    },
    past = {
      lines = { { id = "pa_default", text = "My family were herders in Mulgore before the Horde came, and when Cairne made the alliance, the orcs needed beasts that could carry. I came east with the first caravan and never quite found the road home." } },
      choices = { { text = "Do you miss Mulgore?", next = "BACK", reply = "Every morning. But the kodo are here, and where the kodo are, I am needed." } },
    },
    hunter = {
      lines = {
        { id = "hu_default", text = "Then here is what a kodo taught me: never stand behind it, never shout at it, and never lie to it, for it knows. A beast that trusts you will walk through fire for you, and a beast that fears you will leave you in it." },
        { id = "hu_druid", when = { class = "DRUID" }, text = "You walk in their shapes, so you already know more than I can teach. Still, a kodo is not a bear; it thinks slowly, and it remembers forever." },
      },
      choices = { { text = "Thank you, Okamache.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    kodo = { { id = "tp_kodo", text = "Patient, strong and long of memory. Treat them as you would an elder." } },
    centaur = { { id = "tp_centaur", text = "The Kolkar raid the southern road. They take loads, and sometimes they take kodo." } },
    _none = { { id = "tp_none", text = "I do not know, friend. Ask the kodo; they hear more than you'd think." } },
  },
}

-- Pawani: tauren leatherworker; practical, warm.
P:NPC {
  key = "pawani", id = TODO_NPC("Pawani"), name = "Pawani", title = "Leatherworker", gender = "female",
  role = "vendor", tier = "service",
  communities = { "crossroads" }, temper = { "calm" }, values = { "honest" },
  notices = { "craft", "class" },
  impression = {
    first = "Her hands never stop working the hide, even while she looks you in the eye.",
    third = "{name} met Pawani, the tauren leatherworker at the Durotar Supply and Logistics camp outside the Crossroads.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "May the eternal sun shine upon you, friend. Come, the racks are steady today." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Walk wide of the drying racks. They lean." },
    { id = "g_default", text = "May the eternal sun shine upon you. Mind the drying racks; they lean." },
    { id = "g_back", when = { metBefore = true }, text = "You've come back, and your boots still hold. Good, I hoped they would." },
  },
  notice = {
    { id = "n_lw", cat = "craft", when = { profession = { "Leatherworking", "Skinning" } },
      text = "You skin cleanly, I can tell by the hides on your pack. Not many outsiders bother to honour the beast that way." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "You walk the Earth Mother's ways, so you must forgive the racks, then; I take only what the hunters bring me, and I waste none of it." },
  },
  start = "hello",
  nodes = {
    x4_oka = {
      lines = {
        { id = "x4_oka_1", text = "Okamache is the kodo master here, and he loves his beasts more than his drivers, which the drivers know and do not mind. He walks the Gold Road more than any tauren I know, and he has worn through four pairs of my boots this year alone." },
      },
      choices = {
        { text = "Is he a good master?", next = "x4_oka2" },
        { text = "He must know every mile of the road.", next = "BACK", reply = "Every mile and every waterhole, and his kodo know them as well as he does." },
        { text = "I'll look for him by the pens. Something else.", next = "BACK" },
      },
    },
    x4_oka2 = {
      lines = {
        { id = "x4_oka2_1", text = "He is, because the kodo trust him, and a kodo does not trust easily. When one of his beasts went lame last season, he walked beside it the whole way to Taurajo so it would not be alone, and his drivers carried the packs themselves." },
      },
      choices = {
        { text = "That's a good master.", next = "BACK", reply = "We tauren live that way. The kodo carry us, and so we carry them when they cannot." },
        { text = "His drivers must have grumbled.", next = "BACK", reply = "They did. They also stopped mending their own boots for a month." },
      },
    },
    x4_mine = {
      lines = {
        { id = "x4_mine_1", text = "Let me see. These have walked a long way, and the left heel is worn more than the right, which tells me you favour one side when you fight. The stitching is good, but someone mended this seam with the wrong thread." },
      },
      choices = {
        { text = "Can you fix them?", next = "x4_mine2" },
        { text = "I'm a leatherworker. I stitched that seam myself.", when = { profession = "Leatherworking" }, next = "x4_mine2" },
        { text = "They'll do for now. Something else.", next = "BACK" },
      },
    },
    x4_mine2 = {
      lines = {
        { id = "x4_mine2_1", text = "Not today, little one, because these boots have a few more miles in them yet. Bring them to me when the sole splits, and I will make them new for you, and tell the leather where you have taken it." },
      },
      choices = {
        { text = "I'll bring them when they split.", next = "BACK", reply = "Good. Walk with the Earth Mother until then." },
        { text = "You talk to the leather too?", next = "BACK", reply = "Every good leatherworker does. Krulmoo at Taurajo talks to his louder than I do." },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "I am Pawani, and I work the hides the hunters bring into this camp, so that the Horde's scouts have something to wear besides dust. My best patterns I keep for those who have helped the camp; the rest of my work I share with anyone." },
      },
      again = {
        { id = "h_again", text = "My hands can scrape this hide while my ears listen, so say what you like." },
        { id = "h_again2", text = "This hide won't mind waiting, so go ahead." },
      },
      choices = {
        { text = "Whose hides do you work?", next = "hides" },
        { text = "Aza'bek says you won't eat her kodo stew.", next = "stew" },
        { text = "Show me your patterns.", next = "BUSINESS" },
        { text = "What do you make for the scouts?", next = "scouts" },
        { text = "Where did you learn the craft?", next = "learn" },
        { text = "Those racks really do lean.", next = "racks" },
        { text = "I skin what I hunt, too.", next = "skinner", when = { profession = { "Skinning", "Leatherworking" } } },
        { text = "Are you from Thunder Bluff?", next = "home", when = { race = "Tauren" } },
        { text = "The kodo drivers must wear out their boots quickly.", next = "w5_boots" },
        { text = "Who is Okamache, whose drivers wear out your boots?", next = "x4_oka" },
        { text = "What do you think of my boots?", next = "x4_mine" },
        { text = "Earth Mother keep you.", next = "END" },
      },
    },
    w5_boots = {
      lines = { { id = "w5_boots_l", text = "Every week. Okamache's drivers walk beside the kodo from here to Taurajo and back, and the Gold Road eats soles faster than I can stitch them. I have started resoling with lion hide, which is tough enough to last a moon if they do not wade the oases." } },
      choices = {
        { text = "Do they wade the oases?", next = "w5_boots2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w5_boots2 = {
      lines = { { id = "w5_boots2_l", text = "Naturally they do, because they are thirsty and the water is there. Then the leather swells and splits and they come to me looking sorry. I scold them, I mend them, and next week they wade the oasis again." } },
      choices = {
        { text = "You scold them like a mother.", next = "BACK", reply = "Someone must. Their mothers are in Mulgore and Durotar, and the oases are right here." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hides = {
      lines = { { id = "hi_default", text = "Zhevra, thunder lizard and plainstrider, mostly, and the odd raptor when the hunters are brave. Every hide was a life, so I say a word for each before the blade goes in, and I make sure none of it is wasted." } },
      choices = {
        { text = "That's the right way to treat the hunt.", next = "BACK", reply = "I was never taught another. I am glad you see it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A hide is a hide. The beast doesn't care anymore.", next = "BACK", reply = "The beast doesn't. I do, and the hide is better for it. Careless hands make careless leather.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    stew = {
      lines = { { id = "s_default", text = "She speaks the truth. The kodo have carried my people since the first tauren walked the plains, and I cannot eat one, even an old one. Aza'bek keeps a pot of greens for me, and I make her aprons, and that is a fair trade between friends." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    scouts = {
      lines = { { id = "sc_default", text = "Soft boots that don't creak, vests that don't shine, and gloves thin enough to feel a bowstring. A scout who is heard is a scout who doesn't come back, and I would rather lose sleep stitching than lose a scout." } },
      choices = {
        { text = "Leather should honor the beast.", next = "BACK", reply = "It should. The Earth Mother watches.", fx = { align = { light = 1 } } },
        { text = "Leather is just hide. Sell it.", next = "BACK", reply = "Sell it as hide, and it will not last.", fx = { align = { light = -1 } } },
        { text = "Do they come back to thank you?", next = "scouts_back" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    scouts_back = {
      lines = { { id = "sb_default", text = "Some do. Others I know only by the boots that come back without them, which the grunts bring me to mend for the next scout. I mend them, and I say the first wearer's name while I do it." } },
      choices = {
        { text = "Is it right, to send the young out to die?", next = "scouts_stance" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    scouts_stance = {
      big = true,
      lines = { { id = "ss_default", text = "That is a question I ask the Earth Mother often. The Horde says the scouts keep us all alive, and my heart says they are children. What does yours say?" } },
      choices = {
        { text = "They chose to serve. Honour that choice.", next = "BACK", reply = "Yes, and I will honour it with good boots. Thank you.", fx = { align = { honor = 1 } } },
        { text = "No cause is worth spending children on.", next = "BACK", reply = "My heart agrees with you, and my hands keep stitching anyway. Such is the world now.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    learn = {
      lines = { { id = "le_default", text = "From my grandmother, at Bloodhoof Village, who could tell a good hide from a bad one blind. She said the leather remembers the beast, so you must treat it as you would want to be remembered." } },
      choices = { { text = "Wise words. Something else.", next = "BACK" } },
    },
    racks = {
      lines = { { id = "ra_default", text = "They do. Gor'mak promised me iron pegs a season ago, and I have stopped asking, because an orc who is asked twice becomes an orc who forgets on purpose." } },
      choices = { { text = "I'll remind him for you.", next = "BACK", reply = "That would be kind, though he may growl at you. He growls at everyone.", fx = { affinity = 1 } } },
    },
    skinner = {
      lines = { { id = "sk_default", text = "Belly first, and no rushing. I can see from your hides that you do it well. Bring me your best, and I will show you what it becomes." } },
      choices = { { text = "I will. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    home = {
      lines = { { id = "ho_default", text = "From Bloodhoof, at the foot of the mesas. The Bluff is lovely, but I get dizzy on the lifts, and I prefer to work where my hooves are on the grass, even dry grass like this." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  },
  topics = {
    hunt = { { id = "tp_hunt", text = "Take only what you need, use all of what you take, and say a word for the beast." } },
    _none = { { id = "tp_none", text = "That I cannot answer, traveller. Ask the wind; it travels farther than I do." } },
  },
}

-- Off-Duty Pack Kodo: a pair of resting kodo. Short.
P:NPC {
  key = "offduty_pack_kodo", id = TODO_NPC("Off-Duty Pack Kodo"), name = "Off-Duty Pack Kodo",
  role = "creature", tier = "service",
  communities = { "crossroads" },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "The kodo rumbles happily and leans its great head against your shoulder." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "The kodo snorts and turns its broad back on you." },
    { id = "g_default", text = "The kodo chews slowly and regards you with deep, unbothered patience." },
  },
  start = "hello",
  nodes = {
    x4_breathe = {
      lines = {
        { id = "x4_breathe_1", text = "The kodo's side rises and falls under your shoulder like a slow tide, and somewhere deep inside it a low rumble starts and stops and starts again. It might be digestion, or it might be a kodo's idea of a song." },
      },
      choices = {
        { text = "Hum along with the rumble.", next = "x4_breathe2" },
        { text = "Stay very still and keep listening.", next = "x4_breathe2" },
        { text = "Step back before you fall asleep.", next = "BACK" },
      },
    },
    x4_breathe2 = {
      lines = {
        { id = "x4_breathe2_1", text = "The rumble deepens, and the kodo's great head lowers until its chin rests on the dust. For a long moment you can feel nothing but the warmth of it and hear nothing but that sound, and the Crossroads seems very far away." },
      },
      choices = {
        { text = "Thank you, old one.", next = "BACK", reply = "The kodo's ear twitches once, which you decide means you are welcome.", fx = { affinity = 1 } },
        { text = "Rest well. I'll leave you to it.", next = "BACK", reply = "The kodo does not stir as you go. It may already be asleep." },
      },
    },
    x4_harness = {
      lines = {
        { id = "x4_harness_1", text = "The harness is heavy leather, cracked at the buckles and darkened with years of sweat. One strap has been mended so many times that it is more stitches than hide, and a little tag of bone hangs from it, carved with a tauren mark you cannot read." },
      },
      choices = {
        { text = "Run a finger over the carved bone tag.", next = "x4_harness2" },
        { text = "Check the worn strap more closely.", next = "x4_harness2" },
        { text = "Set the harness back down.", next = "BACK" },
      },
    },
    x4_harness2 = {
      lines = {
        { id = "x4_harness2_1", text = "The kodo lifts its head at once and watches you, and when you set the harness down carefully, it lowers its head again and huffs. Whatever the mark means, the kodo seems to know it, and to care that you treated it gently." },
      },
      choices = {
        { text = "I'll tell Pawani the strap needs mending.", next = "BACK", reply = "The kodo lets out a sigh that sounds very much like agreement.", fx = { trait = { kind = 1 } } },
        { text = "It's only a harness.", next = "BACK", reply = "The kodo turns its back to you, slowly and with great dignity." },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "The kodo lets out a long, rumbling sigh and shifts its weight off one sore foot. There are pale marks on its back where the pack straps sit, and it clearly has no plans to wear them today." },
      },
      again = {
        { id = "h_again", text = "The kodo blinks slowly, as though waiting to see what else you might do." },
        { id = "h_again2", text = "The kodo shifts its bulk and goes back to chewing, one ear turned your way." },
      },
      choices = {
        { text = "You deserve a good rest, old kodo.", next = "BACK", reply = "The kodo lets out a long, contented sigh.", fx = { align = { light = 1 } } },
        { text = "Get up and work, lazy kodo.", next = "BACK", reply = "The kodo stamps once and pointedly ignores you.", fx = { align = { light = -1 } } },
        { text = "Scratch it behind the horn.", next = "scratch" },
        { text = "Look at the sore foot it's favouring.", next = "foot" },
        { text = "Offer it a handful of the dry grass by the fence.", next = "grass" },
        { text = "Check the pale marks on its back.", next = "w5_marks" },
        { text = "Sit down in the shade beside it for a while.", next = "w5_shade" },
        { text = "Lean against the kodo and listen to it breathe.", next = "x4_breathe" },
        { text = "Look over the pack harness lying beside it.", next = "x4_harness" },
        { text = "Leave it to its rest.", next = "END" },
      },
    },
    w5_marks = {
      lines = { { id = "w5_marks_l", text = "The marks are old strap-sores, healed over and hardened, with a fresh raw patch near the shoulder where the pack must have rubbed on the last run. The kodo flinches a little when your hand gets close, then holds still." } },
      choices = {
        { text = "Rub a little salve into the raw patch.", next = "w5_marks2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w5_marks2 = {
      lines = { { id = "w5_marks2_l", text = "The kodo lets out a sigh that you feel through your boots, and its great head swings around to look at you. After a moment it leans its whole weight against your shoulder, carefully, as if it knows exactly how heavy it is." } },
      choices = {
        { text = "Easy, old one. You've earned your day off.", next = "BACK", reply = "The kodo blinks once, slowly, and does not move away." },
        { text = "I'll tell Okamache about that shoulder.", next = "BACK", reply = "The kodo's ear flicks at the name, and it rumbles low in its chest, which you choose to take as thanks." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w5_shade = {
      lines = { { id = "w5_shade_l", text = "You settle in the narrow strip of shade along the kodo's flank. It shifts to make the shade wider, which may or may not be an accident. The Gold Road stretches away, empty and shimmering, and for a while neither of you has anywhere to be." } },
      choices = {
        { text = "Tell the kodo about the road you've walked.", next = "w5_shade2" },
        { text = "Hum one of the old herd songs.", next = "BACK", when = { race = "Tauren" }, reply = "The kodo's ears go forward and it lows softly, long and deep, as if it remembers the tune from somewhere before the harness." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w5_shade2 = {
      lines = { { id = "w5_shade2_l", text = "The kodo listens to the whole of it, or at least chews steadily the entire time, which in a kodo amounts to the same thing. When you finish, it lets out a long breath through its nose that ruffles the dust between your boots." } },
      choices = {
        { text = "That's the best audience I've had in the Barrens.", next = "BACK", reply = "The kodo blinks at you, unbothered and approving." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    scratch = {
      lines = { { id = "s_default", text = "The kodo leans its enormous head into your hand until you nearly fall over, then rumbles contentedly. Across the camp, Okamache looks up, sees what you're doing and nods." } },
      choices = { { text = "Good kodo.", next = "END", fx = { affinity = 1 } } },
    },
    foot = {
      lines = { { id = "ft_default", text = "The kodo lets you lift the edge of one great foot. A thorn the length of your finger has worked its way between the thick pads, the kind that grows along the quilboar trails to the south, and the skin around it is hot." } },
      choices = {
        { text = "Pull the thorn out, carefully.", next = "foot2" },
        { text = "Set the foot down and leave it be.", next = "BACK" },
      },
    },
    foot2 = {
      lines = { { id = "ft2_default", text = "The thorn comes free with a wet sound, and the kodo groans like an old door, then lowers its head and blows a gust of warm breath into your face. Somewhere nearby, a tauren drover laughs and calls out that the beast has been sulking about that foot for three days." } },
      choices = {
        { text = "Pat its flank and step back.", next = "BACK", reply = "The kodo gives you a long, approving look." },
        { text = "Leave it to its rest now.", next = "END" },
      },
    },
    grass = {
      lines = { { id = "gs_default", text = "The kodo considers the grass for a long moment, sniffs it, and then eats it out of your palm with great dignity and a great deal of spit. It seems to expect more, and its eyes drift meaningfully toward the feed sacks stacked by the caravan wagons." } },
      choices = {
        { text = "Fetch it a little feed from the sacks.", next = "grass2" },
        { text = "No more. You'll get fat, kodo.", next = "grass2" },
        { text = "Wipe your hand and step away.", next = "BACK" },
      },
    },
    grass2 = {
      lines = { { id = "gs2_default", text = "Before you can do anything at all, the kodo has made up its own mind, ambled two steps to the nearest sack and put its nose inside it. Okamache shouts from across the camp, and the kodo pretends very hard not to hear him." } },
      choices = {
        { text = "That's between you and Okamache, kodo.", next = "BACK", reply = "The kodo chews on, entirely unbothered." },
        { text = "Slip away before Okamache blames you.", next = "END" },
      },
    },
  },
  topics = {
    _none = { { id = "tp_none", text = "The kodo blinks at you, chews, and says nothing at all." } },
  },
}

-- Auctioneer Quickcoin (Crossroads): Booty Bay auctioneer, guarded by Bruisers; also at Three Corners.
P:NPC {
  key = "quickcoin_xroads", id = TODO_NPC("Auctioneer Quickcoin"), name = "Auctioneer Quickcoin", gender = "male",
  role = "vendor", tier = "service",
  communities = { "crossroads" }, temper = { "greedy" }, values = { "clever" },
  notices = { "race" },
  impression = {
    first = "He talks fast enough that you check your coin purse afterward.",
    third = "{name} met Auctioneer Quickcoin, the goblin who runs auctions at the Durotar Supply and Logistics camp and at Three Corners in Redridge.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Friend! For you, the house takes a little less. Don't tell nobody." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Buyin' or sellin'? The house takes its cut." },
    { id = "g_default", text = "Buyin' or sellin', friend? Either way the house takes a little, and the house is me." },
    { id = "g_back", when = { metBefore = true }, text = "My favourite customer, or my fourth favourite, which is still very good, pal." },
  },
  notice = {
    { id = "n_goblin", cat = "race", when = { race = "Goblin" },
      text = "A fellow merchant! Don't even think about undercuttin' me, sweetheart, I know all the tricks because I invented half of 'em." },
  },
  start = "hello",
  nodes = {
    x4_strange = {
      lines = {
        { id = "x4_strange_1", text = "A jar of kodo dung, pal, labelled 'ancestral', with a very serious tauren standing behind it insistin' it was sacred. I listed it, because a goblin lists anything with a deposit, and it sold in an hour to a gnome alchemist who paid in cash." },
      },
      choices = {
        { text = "What did the gnome want with it?", next = "x4_strange2" },
        { text = "Sacred dung. Only in the Barrens.", next = "BACK", reply = "Only in the Barrens, pal, and only to a gnome. I don't judge a sale, I just take my cut." },
        { text = "I'll keep my dung to myself. Something else.", next = "BACK" },
      },
    },
    x4_strange2 = {
      lines = {
        { id = "x4_strange2_1", text = "I didn't ask and he didn't say, pal, which is the foundation of every good transaction. The tauren used the money to buy a kodo calf, so as far as I'm concerned, the whole thing came full circle." },
      },
      choices = {
        { text = "Everyone went home happy, then.", next = "BACK", reply = "Everyone except the kodo, and nobody asked the kodo." },
        { text = "That's a terrible story.", next = "BACK", reply = "It's a profitable story, which is better." },
      },
    },
    x4_track = {
      lines = {
        { id = "x4_track_1", text = "Up here, pal, and in a ledger the Cartel audits twice a season, so if I forget, the auditors don't. A goblin with a bad memory don't stay an auctioneer long, and a goblin with a good one don't stay poor." },
      },
      choices = {
        { text = "What happens if the books don't balance?", next = "x4_track2" },
        { text = "You must remember every face, too.", next = "BACK", reply = "Every face and every price, pal. Forgetting is bad for business." },
        { text = "I'll leave you to your numbers. Something else.", next = "BACK" },
      },
    },
    x4_track2 = {
      lines = {
        { id = "x4_track2_1", text = "Then a fella in a nice suit comes up from Booty Bay and asks me very politely where the money went, and I tell him, very quickly. So what about you, pal, you a buyer or a seller?" },
      },
      choices = {
        { text = "A seller. I've got goods to move.", next = "BACK", reply = "Now we're talkin'! List early, price low, and let the bidding do the work.", fx = { trait = { charming = 1 } } },
        { text = "A buyer, when the price is right.", next = "BACK", reply = "The price is always right, pal. That's the beauty of it.", fx = { trait = { cautious = 1 } } },
        { text = "Neither. I just like watching you sweat.", next = "BACK", reply = "Ha! Pal, I don't sweat. I perspire, professionally.", fx = { trait = { witty = 1 } } },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "Quickcoin, auctioneer, Booty Bay licensed and bonded, and the two big fellas behind me are Bruisers, so let's all keep it friendly. I run the bids here for the Horde and up at Three Corners in Redridge for the other lot, and coin's the same color in both places." },
      },
      again = {
        { id = "h_again", text = "Time is money, pal, and you're spendin' mine." },
        { id = "h_again2", text = "I'm listenin' and countin' at the same time, so fire away." },
      },
      choices = {
        { text = "You sell to the Alliance too?", next = "both" },
        { text = "What brought you out here, of all places?", next = "why" },
        { text = "Let's see the auctions.", next = "BUSINESS" },
        { text = "Tell me about the Bruisers.", next = "bruisers" },
        { text = "What sells best out here?", next = "sells" },
        { text = "How'd you end up an auctioneer?", next = "start" },
        { text = "You must be skimming off the top.", next = "skim" },
        { text = "Any tips for a fellow goblin?", next = "goblin", when = { race = "Goblin" } },
        { text = "What's the biggest bid you've ever seen?", next = "w5_bid" },
        { text = "What's the strangest thing anyone ever listed with you?", next = "x4_strange" },
        { text = "How do you keep track of every bid?", next = "x4_track" },
        { text = "Not today.", next = "END" },
      },
    },
    w5_bid = {
      lines = { { id = "w5_bid_l", text = "Arcanite bar, pal, three summers back. An orc and a tauren went at it for an hour like two kodo butting heads, and the tauren won by one silver. One silver! I took my cut and bought a new hat. This hat, actually." } },
      choices = {
        { text = "Was there ever a bid you wouldn't take?", next = "w5_bid2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w5_bid2 = {
      lines = { { id = "w5_bid2_l", text = "Once. Fella put up a ring with a name still engraved on it, and blood still in the setting. The Cartel says goods are goods. I said this good was gonna bring trouble back to my counter, and I sent him and his ring down the road." } },
      choices = {
        { text = "You did right. Stolen goods stain the whole house.", next = "BACK", reply = "Stain's bad for business, that's my thinking. Morals are just good accounting.", fx = { align = { honor = 1 } } },
        { text = "Goods are goods. Somebody else took that cut.", next = "BACK", reply = "Somebody did. I hear he's got a lovely hat now too. Still glad it ain't me.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    both = {
      lines = { { id = "b_default", text = "Sure I do, the Cartel's neutral, and neutral means everybody's money spends. The Bruisers make sure nobody settles their war on my counter, and the fee's the same no matter what color your tabard is." } },
      choices = {
        { text = "Profiting from both sides of a war is low, goblin.", next = "BACK", reply = "Low? It's a business model, pal, and it keeps the swords sharp on both sides. Nobody's complainin' when they win the bid.", fx = { align = { honor = 1 } } },
        { text = "Smart. Gold doesn't care who carried it.", next = "BACK", reply = "Now you're talkin' my language, friend! I'd hire you, if I paid anybody.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Supply and Logistics moves a mountain of goods through here, friend, and goods that move need prices. Everybody's comin' up from Ratchet and down from Orgrimmar anyway. I'm just standin' where the money walks past." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    bruisers = {
      lines = { { id = "br_default", text = "Steamwheedle's finest, pal, and they don't take sides, they take wages. Any fella starts a fight at my counter gets introduced to the ground real quick, and no, I can't tell you their names, it's in their contracts." } },
      choices = { { text = "Good to know. Something else.", next = "BACK" } },
    },
    sells = {
      lines = { { id = "se_default", text = "Linen, wool, copper bars, anything a fella can make bandages or daggers out of, because everybody out here's either bleedin' or about to. Hides from the Barrens go for a fortune up in Orgrimmar, so I'm the middleman, and the middle's where the money sits." } },
      choices = {
        { text = "The auction house keeps the trade moving.", next = "BACK", reply = "Business, friend, pure and simple. Moves my coin too.", fx = { align = { order = 1 } } },
        { text = "Auctioneers are just thieves with a counter.", next = "BACK", reply = "The house takes a little more from you, then.", fx = { align = { order = -1 } } },
        { text = "So you buy low here, sell high there?", next = "sells_deal" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    sells_deal = {
      lines = { { id = "sd_default", text = "Whoa, whoa, I don't buy nothin', pal, I just take a little cut off every bid. If some fella in Orgrimmar pays double for a hide, that's his choice and my commission, and everybody goes home happy, mostly." } },
      choices = {
        { text = "Mostly? Who doesn't go home happy?", next = "sells_unhappy" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    sells_unhappy = {
      lines = { { id = "su_default", text = "The fella who got outbid by a penny, every time. Last week a tauren and an orc both wanted the same mace, and they bid it up to six times what it's worth. I nearly wept with joy, and the Bruisers had to escort 'em both out." } },
      choices = { { text = "A profitable afternoon. Something else.", next = "BACK" } },
    },
    start = {
      lines = { { id = "st_default", text = "I started sweepin' floors at the Booty Bay auction house, kid, and I learned that the fella with the gavel never goes hungry. One day the old auctioneer got eaten by a crocolisk, very sad, very tragic, and I happened to be holdin' the gavel." } },
      choices = { { text = "Lucky you. Something else.", next = "BACK" } },
    },
    skim = {
      big = true,
      lines = { { id = "sk_default", text = "Skimmin'? Sweetheart, it's called a deposit fee, and it's printed right there on the sign in very small letters. You got a problem with how I run my business?" } },
      choices = {
        { text = "A fee is a fee. That's fair trade.", next = "BACK", reply = "See, a reasonable customer! I like you, and I'll remember your face, for business purposes.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Small print is just lying slowly.", next = "BACK", reply = "Lying slowly, ha! That's good, pal, I'm stealin' that for my next sales pitch.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    goblin = {
      lines = { { id = "go_default", text = "Sure, kid, free advice from Quickcoin, which is a rare and valuable thing: never bid on your own goods, never trust a gnome with a ledger, and always count the change twice. That's three tips, and the third one's worth about forty silver." } },
      choices = { { text = "I'll remember. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    steamwheedle = { { id = "tp_sw", text = "The Cartel? Neutral ground, bonded clerks, and enough bruisers to keep both true. That's where my cut comes from." } },
    auction = { { id = "tp_auction", text = "Put it up, set a price, and let the market do the cryin'." } },
    _none = { { id = "tp_none", text = "Doesn't ring a bell. Put a price tag on it and I'll learn fast, though." } },
  },
}

-- Steamwheedle Courier (Crossroads): Cartel mail-runner for the camp; also at Three Corners.
P:NPC {
  key = "sw_courier_xroads", id = TODO_NPC("Steamwheedle Courier"), name = "Steamwheedle Courier", gender = "male",
  role = "worker", tier = "service",
  communities = { "crossroads" }, temper = { "harried" }, values = { "diligent" },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Hey, pal! Your mail's right on top, sorted and everything." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Mail's in, mail's out. Sign here. Thanks." },
    { id = "g_default", text = "Mail's in, mail's out, sign here, no, there, the other there, thanks, pal." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, it's you! Got somethin' to send, or are ya just makin' me nervous?" },
  },
  start = "hello",
  nodes = {
    cm_home = {
      lines = {
        { id = "cm_home_l", narr = "He freezes halfway through sorting a sack, then grins sheepishly.", text = "Me? Yeah, actually, every week, from my ma in Booty Bay, and it's always the same three things: eat more, stand up straight, and when am I gettin' a real job. She thinks carryin' mail is a hobby, pal, and I've given up tryin' to explain the Cartel to her." },
      },
      choices = {
        { text = "What do you write back to her?", next = "cm_ho_write" },
        { text = "Have you been home to see her lately?", next = "cm_ho_visit" },
        { text = "The job comes first. She'll understand.", next = "cm_ho_job", fx = { align = { order = 1 } } },
        { text = "Family first. Go and see her, whatever the boss says.", next = "cm_ho_family", fx = { align = { order = -1 } } },
        { text = "Let's get back to business.", next = "BACK" },
      },
    },
    cm_ho_write = {
      lines = { { id = "cm_ho_write_l", text = "I tell her the Barrens is lovely this time of year, which it isn't, and that I'm practically runnin' the Crossroads office, which I'm not. Last letter, I said I'd been made Senior Courier. There's no such thing as a Senior Courier, pal, so if she ever visits, I'm a dead goblin." } },
      choices = {
        { text = "Your secret's safe. Senior Courier suits you.", next = "BACK", reply = "Thanks, pal. I'm gonna start signin' my letters that way.", fx = { affinity = 1 } },
        { text = "Can we talk about something else?", next = "BACK" },
      },
    },
    cm_ho_visit = {
      lines = { { id = "cm_ho_visit_l", text = "Not in two years. Zeppelin to Grom'gol, then down through Stranglethorn on foot, and that's most of a week each way, and the boss counts my days off on one finger. I send her a little coin instead, and she sends back socks, and somehow the socks always fit." } },
      choices = {
        { text = "Socks that fit are a mother's magic.", next = "BACK", reply = "Must be, pal, 'cause I never once told her my size.", fx = { affinity = 1 } },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    cm_ho_job = {
      lines = { { id = "cm_ho_job_l", text = "Yeah, that's what I keep tellin' myself, and the Cartel tells me too, every payday. She understands, mostly, 'cause she raised a goblin after all. I just wish the letters didn't always end with 'come home soon, sweetie.'" } },
      choices = {
        { text = "Then write her a longer letter this week.", next = "BACK", reply = "Good idea, pal, and I won't even charge myself postage.", fx = { affinity = 1 } },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    cm_ho_family = {
      lines = { { id = "cm_ho_family_l", text = "Whoa, easy, you'll get me fired just sayin' that near the mail sack. But yeah, you're right, she ain't gettin' any younger, and neither am I. Maybe after the rush I'll ask the boss for a week, real polite, with a lawyer standin' behind me." } },
      choices = {
        { text = "Bring her something nice from the Barrens.", next = "BACK", reply = "Like what, pal, a bag of dust? Actually, she'd probably frame it.", fx = { affinity = 1 } },
        { text = "Something else, then.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "Steamwheedle Courier, and I carry the camp's letters and parcels for a reasonable fee, which is to say a fee. Your post goes out to anybody's mailbox, and if a parcel blows up on the way, that's covered in the small print, so read the small print." },
      },
      again = {
        { id = "h_again", text = "I got a bag full of somebody's socks to deliver, so make it snappy." },
      },
      choices = {
        { text = "Does anyone ever send you mail?", next = "cm_home" },
        { text = "Does the mail ever blow up?", next = "boom" },
        { text = "I'll send something.", next = "BUSINESS" },
        { text = "Where does the mail actually go?", next = "routes" },
        { text = "You look exhausted.", next = "tired" },
        { text = "What's the strangest thing you've delivered?", next = "strange" },
        { text = "Do you read the letters?", next = "read" },
        { text = "Who's this boss of yours?", next = "boss" },
        { text = "Which way's the most dangerous run?", next = "danger" },
        { text = "Have you ever lost a letter?", next = "w5_lost" },
        { text = "Never mind.", next = "END" },
      },
    },
    w5_lost = {
      lines = { { id = "w5_lost_l", text = "Lost? Never. Misplaced, twice. Delivered to the wrong orc, once, and that was the most interesting week of my career. But there's one I've still got in the bag, three months now, for a grunt at Mor'shan who isn't at Mor'shan any more." } },
      choices = {
        { text = "You still haven't sent it back?", next = "w5_lost2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w5_lost2 = {
      lines = { { id = "w5_lost2_l", text = "It's from his mother. It says she's proud of him. And yes, I read it, all right? I read it. Send it back and she'll know. Keep carrying it, and maybe he turns up, and maybe she never has to find out he didn't." } },
      choices = {
        { text = "Send it back. She deserves to know the truth.", next = "BACK", reply = "I know. I know she does. I'll do it on the next run. Probably.", fx = { align = { honor = 1 } } },
        { text = "Keep carrying it. Some news is better late.", next = "BACK", reply = "Yeah. That's what I keep tellin' myself, every time it gets a little heavier.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    boom = {
      lines = { { id = "b_default", text = "Only the gnome stuff, mostly, and one time a crate of somebody's fireworks that my cousin was sittin' on. He's fine, his eyebrows came back, and the sender got billed for the eyebrows." } },
      choices = {
        { text = "Then charge them extra. Danger costs.", next = "BACK", reply = "Hazard surcharge, now that's a smart idea, friend! I'll pitch it to the boss and take the credit.", fx = { align = { order = -1 } } },
        { text = "The rules are the rules. Deliver it like any parcel.", next = "BACK", reply = "Rules are rules, sure, and the Cartel pays my wages. Fine, fine, but I'm holdin' it at arm's length.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    routes = {
      lines = { { id = "ro_default", text = "Up to Orgrimmar by kodo, then by zeppelin to the Undercity or Grom'gol, and from there, who knows, it's somebody else's problem. I get it as far as the next fella, and the next fella gets it as far as his next fella, and somehow it all arrives." } },
      choices = { { text = "Somehow? Something else.", next = "BACK" } },
    },
    tired = {
      lines = { { id = "ti_default", text = "I am, buddy, because the boss says time is money and he means my time and his money. Three runs a day to the Crossroads and back, and I swear the kodo walk slower when I'm in a hurry." } },
      choices = {
        { text = "The mail keeps the Horde connected.", next = "BACK", reply = "Connected, and well fed on gossip, pal. Even the letters about socks count.", fx = { align = { order = 1 } } },
        { text = "The mail's too slow to be useful.", next = "BACK", reply = "Then walk it yourself, pal.", fx = { align = { order = -1 } } },
        { text = "You should ask for better pay.", next = "tired_stance" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    tired_stance = {
      big = true,
      lines = { { id = "ts_default", text = "Ask the boss? Ha! Last fella who asked got transferred to the Tanaris office, and nobody's heard from him since, which is either a promotion or a sand-burial. What would you do, really?" } },
      choices = {
        { text = "Do the job and keep your head down.", next = "BACK", reply = "Yeah, yeah, that's the smart play. Keep the head down, keep the head attached.", fx = { align = { order = 1 } } },
        { text = "Get the other couriers together and demand it.", next = "BACK", reply = "Whoa, that's dangerous talk, pal, real dangerous. I like it, but I never heard it.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    strange = {
      lines = { { id = "st_default", text = "A live scorpid in a box marked 'cheese', addressed to an orc in Razor Hill. I found out at the Crossroads when the box started clicking, and I delivered it anyway, because a delivery's a delivery." } },
      choices = { { text = "Very professional. Something else.", next = "BACK" } },
    },
    read = {
      lines = { { id = "re_default", text = "Me? Never, pal, it's against the Cartel code and I'd lose my license. I mean, sometimes the envelope's thin and the sun's behind it, and you can't help seein' a word or two, but that's just physics." } },
      choices = { { text = "Of course. Physics. Something else.", next = "BACK" } },
    },
    boss = {
      lines = { { id = "bo_default", text = "The postmaster down in Ratchet, pal, a goblin with a pocket watch for a heart. He's got a chart on the wall with every run timed to the minute, and if I'm late he docks me, and if I'm early he asks why I didn't take another sack." } },
      choices = {
        { text = "Ever thought of working for yourself?", next = "boss2" },
        { text = "Sounds like every goblin boss. Why not work for yourself?", next = "boss2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    boss2 = {
      lines = { { id = "bo2_default", text = "'Cause the Cartel's got the license, buddy, and a goblin who carries mail without one gets a visit from the bruisers. So I carry, I save, and one day I'll buy my own route, someplace quiet, like Thousand Needles. Don't laugh, I said quiet, not safe." } },
      choices = { { text = "I won't laugh. Something else.", next = "BACK" } },
    },
    danger = {
      lines = { { id = "dn_default", text = "The north road, past the Forgotten Pools, 'cause the Kolkar love a mail cart, they think it's full of gold. It's full of letters to grandmothers, pal, but you try explainin' that to a centaur with a spear." } },
      choices = {
        { text = "How do you get through?", next = "danger2" },
        { text = "I could ride with you sometime.", next = "BACK", reply = "Sure, buddy, the more the merrier out there. Bandits like a lonely goblin better than a crowd." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    danger2 = {
      lines = { { id = "dn2_default", text = "I wait at the Crossroads gate till a patrol goes out and then I ride behind 'em real close, like a very small, very scared extra grunt. The grunts call me their lucky charm, which is nice, 'cause nobody's ever called me lucky before." } },
      choices = {
        { text = "I'm a warrior. Ride behind me, and you'll be safe.", next = "BACK", reply = "Pal, you just made my whole week. I'll hold you to that, and I'll bill the Cartel for the comfort.", when = { class = "WARRIOR" } },
        { text = "Can we turn to something else, then?", next = "BACK" },
      },
    },
  },
  topics = {
    mail = { { id = "tp_mail", text = "It gets there. Don't ask how; it's a trade secret, and also I don't know." } },
    _none = { { id = "tp_none", text = "No idea, pal, I just carry the bags. Ask the auctioneer, he knows everything with a price on it." } },
  },
}

-- Fizzlefuse: goblin "Opportunist Engineer" at the Durotar Supply and Logistics camp outside the Crossroads (Forever).
-- Sells engineering parts, flux and ammunition. (His Season of Discovery spell at New Avalon is not used.)
P:NPC {
  key = "bar_fizzlefuse", id = TODO_NPC("Fizzlefuse"), name = "Fizzlefuse", title = "Opportunist Engineer", gender = "male",
  role = "vendor", tier = "service",
  temper = { "brash", "eager" }, values = { "practical", "greedy" },
  notices = { "craft" },
  impression = {
    first = "A goblin with singed eyebrows and a toolbelt that clanks every time he gestures, which is constantly.",
    third = "{name} met Fizzlefuse, a goblin engineer selling parts and ammunition at the supply camp outside the Crossroads.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Yo, friend! I got the stuff that HAS been tested, just for you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Yo. Tubes, powder, shells. Most of it hasn't exploded yet." },
    { id = "g_default", text = "Yo, what do you need? Tubes, powder, shells, flux, I got it all, and most of it hasn't even blown up yet." },
    { id = "g_back", when = { metBefore = true }, text = "Hey, a repeat customer! I love repeat customers, pal, because they've already learned not to haggle." },
  },
  notice = {
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "Whoa, whoa, you're an engineer? Then you know what a bronze framework's worth out here, and you know I'm practically giving 'em away." },
  },
  start = "hello",
  nodes = {
    fv_invent = {
      lines = {
        { id = "fv_invent_l", narr = "He yanks a canvas sheet off a lumpy shape, and something underneath it twitches.", text = "Am I ever, pal! Feast your eyes on the Fizzlefuse Kodo-Guard Mark Three: a clockwork kodo head on a pole that bellows, flashes and spits sparks at anything that sneaks up on a caravan. Hyenas hate it, raptors hate it, and the real kodo hate it most of all, which is a design problem I'm still workin' on." },
      },
      choices = {
        { text = "What happened to Marks One and Two?", next = "fv_in_marks" },
        { text = "Have you actually tested it on a caravan?", next = "fv_in_test" },
        { text = "Test it properly before you sell a single one.", next = "fv_in_safe", fx = { align = { honor = 1 } } },
        { text = "Sell it now. Let the buyers find the flaws.", next = "fv_in_sell", fx = { align = { honor = -1 } } },
        { text = "Let's talk about something less explosive.", next = "BACK" },
      },
    },
    fv_in_marks = {
      lines = { { id = "fv_in_marks_l", text = "Mark One caught fire, which, fair enough, early days. Mark Two worked perfectly, right up until a plainstrider fell in love with it and followed the caravan all the way to Ratchet. The drivers still send me letters about that bird, pal, and not one of 'em is friendly." } },
      choices = {
        { text = "A plainstrider in love? That's almost sweet.", next = "BACK", reply = "Sweet for the bird, pal, but the drivers didn't see it that way.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    fv_in_test = {
      lines = { { id = "fv_in_test_l", text = "Once, on a supply cart behind the camp. It scared off two hyenas, a vulture and the cart driver, and the driver hasn't come back yet. I'm countin' that as three successes and one unexpected feature." } },
      choices = {
        { text = "Bold of you to call that a success.", next = "BACK", reply = "Every engineer's an optimist, pal, or he'd be a farmer.", fx = { affinity = 1 } },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    fv_in_safe = {
      lines = { { id = "fv_in_safe_l", text = "Ugh, you sound like my old teacher Nixxrax. Fine, fine, I'll run it on a few more carts before I hang a price tag on it, but every day I spend testin' is a day some other goblin could be stealin' my idea. That's the real danger out here, buddy, not the sparks." } },
      choices = {
        { text = "Better late and safe than early and on fire.", next = "BACK", reply = "That's goin' on a sign above my workbench, pal, if the sign doesn't burn.", fx = { affinity = 1 } },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    fv_in_sell = {
      lines = { { id = "fv_in_sell_l", text = "Now that's the spirit of goblin engineering! Ship it, sell it, and fix it in the Mark Four. Every customer who complains is just a tester who paid me for the privilege, and that's the best kind of tester there is." } },
      choices = {
        { text = "Just don't put my name on the warranty.", next = "BACK", reply = "Warranty? Pal, I've never even heard the word.", fx = { affinity = 1 } },
        { text = "Something else, Fizzlefuse.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Fizzlefuse, opportunist engineer, and the opportunity right now is the Barrens, buddy, because every grunt on this road needs bullets and every tinkerer needs parts. I set up next to the supply camp so the Crossroads crowd could find me, and the margins have been beautiful." },
        { id = "h_hunter", when = { class = "HUNTER" }, text = "Hey, a hunter! I've been waiting for you, pal, because I've got thorium shells and searing arrows, and nobody out here sells 'em cheaper, or at least nobody I've met yet." },
      },
      again = {
        { id = "h_again", text = "Talk's free, friend, but my stock ain't." },
        { id = "h_again2", text = "Anything more? Clock's ticking, and that clock cost me twelve silver." },
      },
      choices = {
        { text = "Working on any new inventions?", next = "fv_invent" },
        { text = "Engineering takes guts and brains.", next = "BACK", reply = "Ha! You get it, pal.", fx = { align = { honor = 1 } } },
        { text = "Goblin engineering is a disaster waiting to happen.", next = "BACK", reply = "Then stand back, pal.", fx = { align = { honor = -1 } } },
        { text = "Why set up out here, of all places?", next = "why" },
        { text = "Do you sell to the Alliance too?", next = "both" },
        { text = "You look like something blew up near you recently.", next = "eyebrows" },
        { text = "What's the most dangerous thing you sell?", next = "danger" },
        { text = "Who taught you engineering?", next = "teacher" },
        { text = "How's business with the centaur raiding?", next = "raids" },
        { text = "Got anything a warrior could use?", next = "warrior", when = { class = { "WARRIOR", "ROGUE" } } },
        { text = "Gnomish or goblin engineering, which is better?", next = "schools", when = { profession = "Engineering" } },
        { text = "Who's your competition out here?", next = "w5_rivals" },
        { text = "I'll take a look at your goods later.", next = "END" },
      },
    },
    w5_rivals = {
      lines = { { id = "w5_rivals_l", text = "Nobody out here, pal, that's the beauty of it. The real competition's down in Ratchet: Gagsprocket, who won't sell to anybody he don't like, and Liv Rizzlefix, who'll sell to anybody but charges like she's doing 'em a favour. Me, I'm the convenience option." } },
      choices = {
        { text = "Do they know you're undercutting them?", next = "w5_rivals2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w5_rivals2 = {
      lines = { { id = "w5_rivals2_l", text = "Gagsprocket sent me a note. It said \"enjoy the dust.\" Liv sent me a crate of powder at cost, which I'm still trying to figure out the angle on. Either she's being nice, which is suspicious, or the crate's gonna blow, which is also suspicious." } },
      choices = {
        { text = "Open it very slowly, from a long way off.", next = "BACK", reply = "Way ahead of ya, pal. I got a very long stick." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "The Crossroads is the middle of everything, chum! Things in the middle get shot at, things that get shot at need ammunition, and here's me with a cart full of it. The Horde pays on time, mostly, and the camp keeps raiders off my crates." } },
      choices = { { text = "Sounds like a sound investment. Something else.", next = "BACK" } },
    },
    both = {
      lines = { { id = "b_default", text = "Listen, listen, I'm a goblin of Booty Bay, and a bullet doesn't care who fires it, so neither do I. Out here, though, the customers are all green or grey or horned, and I'm not about to walk to Northwatch to drum up trade." } },
      choices = {
        { text = "Selling to both sides is just good business.", next = "BACK", reply = "See, you get it! Neutrality's the most profitable position on any map, pal.", fx = { align = { order = -1 } } },
        { text = "A man should know which side he stands on.", next = "BACK", reply = "I stand on the side with the money, pal, and today that's yours, so let's not spoil it.", fx = { align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    eyebrows = {
      lines = { { id = "e_default", text = "Ha! That was a coarse blasting powder batch with a little too much enthusiasm in it, and the eyebrows'll grow back, mostly. My cousin lost both of his and a hat, so I'm calling it a good day." } },
      choices = { { text = "I'll buy my powder somewhere safer. Something else.", next = "BACK" } },
    },
    danger = {
      lines = { { id = "da_default", text = "Honestly? The coarse blasting powder, because it doesn't need much of an excuse. I keep it in a box at the back, away from the fire, away from the kodo, and very much away from my cousin." } },
      choices = {
        { text = "What happened with your cousin?", next = "danger_cousin" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    danger_cousin = {
      lines = { { id = "dc_default", text = "He tried to make a self-lighting campfire, pal, and it worked, sort of, if you count lighting the whole camp. He's in Ratchet now selling insurance, which I think is a very healthy career change." } },
      choices = { { text = "Very healthy. Something else.", next = "BACK" } },
    },
    teacher = {
      lines = { { id = "te_default", text = "Booty Bay, a fella named Nixxrax, who taught me two rules: measure twice and duck once. I'm terrible at the first one, but I'm the best ducker in the Barrens, chum." } },
      choices = { { text = "That's a skill. Something else.", next = "BACK" } },
    },
    raids = {
      lines = { { id = "ra_default", text = "Raids are good for business, pal, I'm not gonna lie to ya. Every time the Kolkar hit a caravan, I sell twice the shells, and the supply camp pays me to fix whatever gets blown up." } },
      choices = {
        { text = "You profit from other people's misery.", next = "raids_stance" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    raids_stance = {
      big = true,
      lines = { { id = "rs_default", text = "Hey, hey, I don't cause the misery, I just supply the solution. You think a goblin should feel bad about that?" } },
      choices = {
        { text = "Yes. Someone ought to give a discount when people die.", next = "BACK", reply = "A discount? Ugh, fine, I'll think about it, but I'm not promising anything, pal.", fx = { align = { honor = 1 } } },
        { text = "No. Business is business.", next = "BACK", reply = "See? A customer who understands economics! You'll go far, pal.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    warrior = {
      lines = { { id = "wa_default", text = "Sure! Throwing knives? No, knives aren't my line, but I've got a scope for that crossbow, and a dynamite stick for when somebody won't stop chasing you." } },
      choices = { { text = "Dynamite sounds useful. Something else.", next = "BACK" } },
    },
    schools = {
      lines = { { id = "sc_default", text = "Goblin, obviously, because when a goblin gadget fails, at least it fails big and you learn something. A gnome gadget fails small and quiet and then explains to you why it was your fault." } },
      choices = { { text = "I'll take that under advisement. Something else.", next = "BACK" } },
    },
  },
  topics = {
    engineering = { { id = "tp_eng", text = "Measure twice, duck once. That's the whole trade, pal." } },
    _none = { { id = "tp_none", text = "No idea, pal, but if you find out and it's worth money, I'll buy the information." } },
  },
}
