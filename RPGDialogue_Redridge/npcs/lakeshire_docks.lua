-- The Lakeshire docks: Arantir (a night elf rogue of Ravenholdt hunting the Horns of Nez'ra), Hilary
-- (the little girl whose necklace fell in the lake, and her cat Effsee) and Zem Leeward (who fishes,
-- and catches nothing). Voice: bibles/lakeshire_docks.md
local P = RPGDialogueAPI:Pack("rpgd.redridge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Arantir
---------------------------------------------------------------------------
P:NPC {
  key = "arantir", id = TODO_NPC("Arantir"), name = "Arantir",
  bible = "bibles/lakeshire_docks.md", role = "questgiver", tier = "quest",
  communities = { "lakeshire" }, temper = { "cold", "patient" }, values = { "loyal", "cunning" },
  notices = { "class", "race" },

  impression = {
    first = "He has crossed oceans hunting the Horns of Nez'ra.",
    third = "{name} met Arantir, the night elf of Ravenholdt who hunts the stolen Horns of Nez'ra among the Blackrock orcs of Redridge.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, friend, and speak freely, for Lucius speaks well of you, and so now do I. Have you news of the horns?" },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Stand where I can see you, and speak low. I have not yet decided what you are, and the water carries more than voices." },
    { id = "g_default", text = "Stand where I can see you, and speak low. Lakeshire carries voices across the water." },
    { id = "g_back", when = { ["not"] = { questDone = TODO_QUEST("Horns of Nez'ra") }, metBefore = true }, text = "You return. Either you have news of the horns, or you've grown curious, and curiosity is a fine quality in our trade." },
    { id = "g_horns", when = { questActive = TODO_QUEST("Horns of Nez'ra") }, text = "Every Blackrock orc you cross, {name}. One of them carries the horns, and they don't know what they have." },
    { id = "g_rogue", when = { class = "ROGUE" }, text = "Ah, one of ours, or one who might be. Lucius speaks well of you, which he rarely does of anyone." },
  },

  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You walk soft on the planks, like someone who's been taught. Good, because the docks creak, and creaking gets people killed." },
    { id = "n_elf", cat = "race", when = { race = "NightElf" },
      text = "Another kaldorei, so far from the forests. Ishnu-alah, sister or brother; it's good to hear the old tongue on a human dock." },
  },

  start = "hello",
  nodes = {
    q7_baren = {
      lines = { { id = "q7_baren_l", text = "He knows, and he has decided not to know, which is the most useful thing a dockmaster can decide. In return I tell Lucius which boats the murloc poachers have been slipping their nets under, and Baren finds the information on his desk by morning." } },
      choices = {
        { text = "So you're helping the town after all.", next = "q7_baren2" },
        { text = "A quiet arrangement. Something else.", next = "BACK" },
      },
    },
    q7_baren2 = {
      lines = { { id = "q7_baren2_l", text = "I am helping myself. A dock with fewer thieves on it is a dock where my own watching goes unnoticed, and the murlocs make a great deal of noise. If the fishermen eat better for it, I have no objection." } },
      choices = {
        { text = "Call it what you like. It's still a kindness.", next = "BACK", reply = "Call it that where nobody can hear you, if you must." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_still = {
      lines = { { id = "q7_still_l", text = "The Sentinels teach the young to stand among the trees until the trees forget them, and Ravenholdt taught me to do the same among people. A man who moves is a man someone looks at; a man who does not is a post." } },
      choices = {
        { text = "How long can you stand like that?", next = "q7_still2" },
        { text = "A useful talent. Something else.", next = "BACK" },
      },
    },
    q7_still2 = {
      lines = { { id = "q7_still2_l", text = "From dusk until the fishing boats go out, if the horns are worth it. Last week a Blackrock scout stood beside me for a quarter of an hour, counting the boats, and never knew I was there. Could you do as much?" } },
      choices = {
        { text = "I've done it in the shadows of Stormwind.", next = "BACK", when = { class = "ROGUE" }, reply = "Good. Come and stand a night with me when you tire of locks." },
        { text = "Elune gave us the stillness. I could.", next = "BACK", when = { race = "NightElf" }, reply = "She did, sister or brother, and most of our kin have forgotten how to use it." },
        { text = "Not for a quarter of an hour, no.", next = "BACK", reply = "Few can. That is why so few last in my trade." },
      },
    },
    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Horns of Nez'ra") } }, key = true,
          text = "I am Arantir. Many years ago, the Horns of Nez'ra were stolen from Ravenholdt Manor, and across continents and oceans I have searched for them. Now I learn that these insignificant beasts, the Blackrock, have had them all along." },
        { id = "h_horns_done", when = { questDone = TODO_QUEST("Horns of Nez'ra") },
          text = "To deny Ravenholdt the artifact would be to deny one's own existence, and you did not deny us. You may yet walk among the assassins of Ravenholdt, {name}, and that is no small thing to say." },
        { id = "h_notrogue", when = { class = { "WARRIOR", "PALADIN", "PRIEST", "MAGE", "WARLOCK", "HUNTER", "DRUID" } },
          text = "You're not of my trade, so I'll say little. I'm waiting on the Blackrock to give up something they stole, and I'm a patient man." },
      },
      again = {
        { id = "h_again", text = "Something more? Keep it brief." },
        { id = "h_again2", text = "The orcs aren't going anywhere tonight." },
      },
      choices = {
        { text = "What are the Horns of Nez'ra?", next = "horns" },
        { text = "What is Ravenholdt?", next = "ravenholdt" },
        { text = "What brings a night elf to Lakeshire?", next = "elf" },
        { text = "Can I help recover the horns?", next = "help", when = { ["not"] = { questDone = TODO_QUEST("Horns of Nez'ra") }, class = "ROGUE" } },
        { text = "You and Lucius know each other?", next = "lucius" },
        { text = "What do you make of Lakeshire's defences?", next = "e3_lakeshire" },
        { text = "Does Dockmaster Baren know you watch his docks at night?", next = "q7_baren" },
        { text = "You stand on these planks like a statue.", next = "q7_still" },
        { text = "I'll leave you to your watching.", next = "END" },
      },
    },

    horns = {
      lines = { { id = "ho_default", text = "The horns of a demon prince, Nez'ra, taken from his skull long ago and kept in Ravenholdt's vaults. They're worth nothing to an orc but a trinket, and something else entirely to us, though I won't say why to a stranger." } },
      choices = {
        { text = "A demon prince?", next = "ho_demon", fx = { learn = { "burning_legion" } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ho_demon = {
      lines = { { id = "hod_default", text = "Dead, if you're worried, and has been for longer than Lakeshire has stood. His horns are a trophy, and a trophy stolen from Ravenholdt is an insult that the Manor does not forget." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    ravenholdt = {
      lines = {
        { id = "ra_default", text = "A manor in the hills of Alterac, where those of my trade gather under no flag. If you don't already know of it, then you were never meant to, and I've said too much." },
        { id = "ra_rogue", when = { class = "ROGUE" }, text = "A manor in the hills of Alterac, where the best of our trade gather under no flag. Serve it well, and one day you'll find the way there yourself." },
      },
      choices = {
        { text = "Under no flag? Not even the Alliance?", next = "ra_flag" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ra_flag = {
      big = true,
      lines = { { id = "raf_default", text = "Not even the Alliance. Kings come and go, but a guild that answers to none of them outlasts them all, and the Manor has seen many crowns fall." } },
      choices = {
        { text = "A guild without a king is just a gang of killers.", next = "BACK", reply = "Call us what you like; the Manor has heard worse from kings who later hired it. A gang scatters when its leader dies, and Ravenholdt has outlived every one of them.", fx = { align = { order = 1 } } },
        { text = "Better free than bound to some throne.", next = "BACK", reply = "You understand more than most who stand on these docks. A throne is a fine thing to sit on and a poor thing to be chained to.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    elf = {
      lines = { { id = "el_default", text = "The horns, and nothing else. I've been many places in my search, and none of them were forests, which is a strange life for a kaldorei. In my youth in Darkshore, I never thought I'd end up on a human dock watching orcs." } },
      choices = {
        { text = "What were you like, in Darkshore?", next = "el_youth" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    el_youth = {
      lines = { { id = "ely_default", text = "Young and tired, mostly, until I found a thistle growing by the shore that made a tea to put fire back in my limbs. I've drunk it ever since, on every shore I've searched." } },
      choices = {
        { text = "Thistle tea?", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    help = {
      lines = { { id = "he_default", text = "Slay every Blackrock orc you cross until the horns turn up. They don't know what they're carrying, so it could be any of them, which is a fine excuse to kill all of them." } },
      choices = {
        { text = "That's a lot of orcs.", next = "he_more" },
        { text = "I'll find them.", next = "BACK", fx = { trait = { brave = 1 } } },
      },
    },
    he_more = {
      lines = { { id = "hem_default", text = "You'll get very good at it, and Lakeshire will thank you for every one. The Manor rewards those who serve it, and it remembers names." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "blackrock" } } } },
    },

    lucius = {
      lines = { { id = "lu_default", text = "Lucius teaches the young ones to open locks, and he keeps an eye on the docks for me. He's a dwarf with poor manners and good instincts, and I'd trust him with my back sooner than most." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    e3_lakeshire = {
      lines = {
        { id = "e3_lakeshire_l0", text = "I make a habit of finding the weak place in any wall, and Lakeshire's walls are mostly weak places. The bridge is half built, the watch is half the size it needs to be, and the Blackrock scouts come down the north ridge on the same paths every third night." },
        { id = "e3_lakeshire_l1", when = { class = "ROGUE" }, text = "You'll have marked it yourself, coming in: the half-built bridge, the thin watch, and the north ridge path the Blackrock scouts use every third night. A rogue sees a town's back door first, and this one is wide open." },
      },
      choices = {
        { text = "Have you told Marshal Marris about the paths?", next = "e3_lakeshire2" },
        { text = "A town's walls are its people, not its stones.", next = "BACK" },
      },
    },
    e3_lakeshire2 = {
      lines = {
        { id = "e3_lakeshire2_l0", text = "Through Lucius, who tells the Marshal things in a way the Marshal can believe. A night elf in a dark cloak telling a human soldier where his enemies walk is not always heard kindly, however true it may be." },
      },
      choices = {
        { text = "Lucius is a useful friend. Something else.", next = "BACK" },
        { text = "The Marshal should listen, whoever speaks.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The horns, the orcs who have them, and little else I'd share." } },
    background = { { id = "tp_bg", text = "A kaldorei of Ravenholdt. That is all you need." } },
    advice = { { id = "tp_ad", text = "Never stand in the moonlight on a dock, because the water shows your shape to anyone watching." } },
    blackrock = { { id = "tp_br", text = "Thieves who don't know what they stole. That makes them easier to rob back." } },
    _none = { { id = "tp_none", text = "Not a clue, and if I had one, I wouldn't say." } },
  },
}

---------------------------------------------------------------------------
-- Hilary
---------------------------------------------------------------------------
P:NPC {
  key = "hilary", id = TODO_NPC("Hilary"), name = "Hilary",
  bible = "bibles/lakeshire_docks.md", role = "child", tier = "quest",
  communities = { "lakeshire" }, temper = { "tearful", "sweet" }, values = { "family" },
  notices = { "pet", "race" },

  impression = {
    first = "She dropped her father's necklace in the lake and dreads telling him.",
    third = "{name} met Hilary, a little girl in Lakeshire who lost her necklace in Lake Everstill.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hi! I'm still wearing it, see? I'm never ever taking it off, and I tell everybody you found it for me." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. Hi. Shawn says you're a hero, but I don't think you are, so I'm going to go play over there instead." },
    { id = "g_default", when = { ["not"] = { questDone = TODO_QUEST("Hilary's Necklace") } }, text = "I think my necklace fell in the lake. My daddy got it for me, and he's gonna be mad now." },
    { id = "g_back", when = { metBefore = true }, text = "Hi again! Did you see any monsters in the lake? Shawn says there's lots." },
    { id = "g_done", when = { questDone = TODO_QUEST("Hilary's Necklace") }, text = "I'm wearing it, see? I'm never taking it off again, not even for baths, which Mama says is not allowed." },
  },

  notice = {
    { id = "n_x1", cat = "pet", when = { pet = { family = "Cat" } },
      text = "Effsee, look, look! That's the biggest cat in the whole world, and it didn't even hiss at you. Does it catch fish too?" },
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Is that your {pet}? Can I pet it? Effsee doesn't like other animals, but I do, I like all of them." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "You're small like me! Are you a grown-up? You talk like a grown-up, but you're small like me." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "visit_first", key = true, priority = 34, when = { metBefore = false,
          ["not"] = { any = { { questReady = TODO_QUEST("Hilary's Necklace") }, { questDone = TODO_QUEST("Hilary's Necklace") } } } },
          text = "I'm Hilary. Have you seen a necklace in the lake? I've been looking from here, but all I can see is my own face." },
        { id = "visit_curious", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Hilary's Necklace"), npcFlagBefore = "hilary_intro_curious", ["not"] = { npcFlag = "hilary_report" } },
          text = "There it is! It shines just like it did when it fell in the lake." },
        { id = "visit_kind", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Hilary's Necklace"), npcFlagBefore = "hilary_intro_kind", ["not"] = { npcFlag = "hilary_report" } },
          text = "Look, Effsee! It's our helper from the shore. Is that my necklace?" },
        { id = "visit_ready", priority = 25, when = { questReady = TODO_QUEST("Hilary's Necklace"), ["not"] = { npcFlag = "hilary_report" } },
          text = "You've got something shiny in your hand. Is it my necklace?" },
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Hilary's Necklace") } }, key = true,
          text = "I'm Hilary, and this is Effsee, she's my cat. We were fishing with Shawn all day, and my necklace fell in the lake, and now it's gone." },
        { id = "h_active", when = { metBefore = true, questActive = TODO_QUEST("Hilary's Necklace"), ["not"] = { questReady = TODO_QUEST("Hilary's Necklace") } },
          text = "Shawn asked you to find it? He's so nice. Daddy says there are monsters in the lake, so did you beat up any monsters yet?" },
        { id = "h_done", when = { questDone = TODO_QUEST("Hilary's Necklace") },
          text = "Thank you for finding my necklace! You're the best! Effsee says thank you too, I know how to speak kitty, and that's what she said." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "You have such a big beard! Is it heavy? Can you hide things in it? Shawn says dwarves keep their lunch in their beards." },
      },
      again = {
        { id = "h_again", text = "Effsee is listening too, she's very smart." },
        { id = "h_again2", text = "Do you want to know more stuff? I know lots of stuff." },
      },
      choices = {
        { text = "Where were you when you lost it?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "hilary.visit_first", ["not"] = { npcFlag = "hilary_intro" } },
          reply = "I was fishing with Shawn. It fell in the water and I saw it shine once before it sank.",
          fx = { trait = { curious = 1 }, npcFlag = { set = { "hilary_intro", "hilary_intro_curious" } } } },
        { text = "Would you like me to look while you stay here with your cat?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "hilary.visit_first", ["not"] = { npcFlag = "hilary_intro" } },
          reply = "Yes, please. Effsee's afraid of the water, so I'll have to hold her. I'm a little afraid too.",
          fx = { trait = { kind = 1 }, npcFlag = { set = { "hilary_intro", "hilary_intro_kind" } } } },
        { text = "It's yours, Hilary. Would you like help with the clasp?", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Hilary's Necklace"), ["not"] = { npcFlag = "hilary_report" } },
          reply = "Yes, please! I'll hold my hair up. Pull on it a little when you're done so we know it'll stay.",
          fx = { trait = { kind = 1 }, npcFlag = "hilary_report" } },
        { text = "I found it. You might want to tie a fishing line to it.", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Hilary's Necklace"), ["not"] = { npcFlag = "hilary_report" } },
          reply = "Then if it falls in again I can reel it back up! Shawn's got some line I could borrow.",
          fx = { trait = { witty = 1 }, npcFlag = "hilary_report" } },
        { text = "Where did you lose it?", next = "lost", when = { ["not"] = { questDone = TODO_QUEST("Hilary's Necklace") } } },
        { text = "Tell me about Effsee.", next = "effsee" },
        { text = "Will your daddy really be mad?", next = "daddy", when = { ["not"] = { questDone = TODO_QUEST("Hilary's Necklace") } } },
        { text = "What's it like, living in Lakeshire?", next = "lakeshire" },
        { text = "The Light looks after lost things, Hilary.", next = "lightlost", when = { ["not"] = { questDone = TODO_QUEST("Hilary's Necklace") }, class = { "PRIEST", "PALADIN" } } },
        { text = "Where I come from, we'd build something to fetch it.", next = "build", when = { ["not"] = { questDone = TODO_QUEST("Hilary's Necklace") }, race = { "Dwarf", "Gnome" } } },
        { text = "Have you told your father about the necklace?", next = "told", when = { questDone = TODO_QUEST("Hilary's Necklace") } },
        { text = "I have to go now, Hilary.", next = "END" },
      },
    },

    lost = {
      lines = { { id = "lo_default", text = "Right here, off the dock, I think. We looked all around and it's not anywhere, so Shawn says it fell in the lake, and we're not allowed to swim because Mama says there are mean things underwater." } },
      choices = {
        { text = "I'll look in the lake for you.", next = "lo_look" },
        { text = "What sort of mean things?", next = "lo_mean" },
      },
    },
    lo_look = {
      lines = { { id = "lol_default", text = "Really? You're not scared of the mean things? You must be really brave, braver than Shawn even, and he's the bravest boy I know." } },
      choices = { { text = "I'll be careful.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } } },
    },
    lo_mean = {
      lines = { { id = "lom_default", text = "Murlocs! They go mrglglgl and they have big eyes and they steal fish. Shawn says they steal kids too, but I think he's making that up to scare me." } },
      choices = {
        { text = "He's making it up.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    effsee = {
      lines = { { id = "ef_default", text = "Effsee is the best cat in Lakeshire, and she catches mice, and one time she caught a fish bigger than her. She talks to me, but only I can understand her, because I know how to speak kitty." } },
      choices = {
        { text = "What is she saying now?", next = "ef_say" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ef_say = {
      lines = {
        { id = "efs_default", text = "She says you smell like the road, and she wants to know if you have any fish. She always wants to know if people have fish." },
        { id = "efs_pet", when = { pet = { type = "Beast" } }, text = "She says she doesn't like your {pet} and she's going to sit on the roof until it leaves. She's a little rude sometimes." },
      },
      choices = { { text = "Tell her I'm sorry.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } } },
    },

    daddy = {
      big = true,
      lines = { { id = "da_default", text = "He said it was very special and I had to be careful, and I wasn't careful. Mama says I should tell him the truth, but Shawn says I could just not say anything and maybe he won't notice." } },
      choices = {
        { text = "Tell him the truth. It's only a necklace; he'll forgive you.", next = "da_more", fx = { align = { honor = 1 } }, reply = "Mama said that too, but he'll be so sad, because it isn't just any necklace." },
        { text = "Don't say anything. It's only a necklace, and we'll find it first.", next = "da_more", fx = { align = { honor = -1 } }, reply = "Shawn said that too, but I don't like keeping secrets from Daddy, not about this necklace." },
        { text = "What makes it special?", next = "da_more" },
      },
    },
    da_more = {
      lines = { { id = "dam_default", text = "He got it for me when he went to Stormwind with the soldiers, and he said every time I wear it, he'll know I'm thinking of him. He's at the guard tower a lot, so I wear it every day." } },
      choices = {
        { text = "Then we'll find it.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    lakeshire = {
      lines = { { id = "la_default", text = "It's nice, except for the orcs and the gnolls and the bridge being broken, and the murlocs. But we have the lake, and the fish, and Mr. Solomon gives me a sweet if I don't run in the town hall." } },
      choices = {
        { text = "Do you run in the town hall?", next = "la_run" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    la_run = {
      lines = { { id = "lar_default", text = "Only sometimes, when nobody's looking. Don't tell Mr. Solomon, please, I really like the sweets." } },
      choices = { { text = "I won't tell.", next = "BACK", fx = { affinity = 1, trait = { discreet = 1 } } } },
    },
    lightlost = {
      lines = {
        { id = "lightlost_1", text = "Does it? The priest said that at the big Cathedral in Stormwind, when Mama took me. I said a prayer for my necklace already, but only a small one, because I didn't know if necklaces counted." },
      },
      choices = {
        { text = "They count. Small prayers are heard too.", next = "lightlost2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    lightlost2 = {
      lines = {
        { id = "lightlost2_1", text = "Then I'll say a bigger one tonight, and one for Effsee, and one for you, so the mean things in the lake don't get you. That's three, and I've never said three before." },
      },
      choices = {
        { text = "Thank you, Hilary. Something else.", next = "BACK" },
      },
    },
    build = {
      lines = {
        { id = "build_1", text = "Like a fishing rod with a hand on the end? Shawn tried to make one out of a stick and a hook, and he caught his own sleeve and fell in up to his knees. Could you really build one?" },
      },
      choices = {
        { text = "Maybe I'll just go and look instead.", next = "BACK" },
      },
    },
    told = {
      lines = {
        { id = "told_1", text = "I did! I told him everything, even the part where I wasn't careful, and he wasn't cross at all. He said the necklace mattered less than me telling the truth, and then he said don't do it again." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Cats, and fish, and where all the good hiding places are in Lakeshire." } },
    background = { { id = "tp_bg", text = "I'm six and a half and I live in Lakeshire with Mama and Daddy and Effsee." } },
    advice = { { id = "tp_ad", text = "Don't swim in the lake. Mama says there are mean things." } },
    _none = { { id = "tp_none", text = "I don't know that. Effsee doesn't know it either, she says." } },
  },
}

---------------------------------------------------------------------------
-- Zem Leeward
---------------------------------------------------------------------------
P:NPC {
  key = "zem_leeward", id = TODO_NPC("Zem Leeward"), name = "Zem Leeward",
  bible = "bibles/lakeshire_docks.md", role = "citizen", tier = "service",
  communities = { "lakeshire" }, temper = { "lazy", "hopeful" }, values = { "leisure" },
  notices = { "craft" },

  impression = {
    first = "He has been sure the fish are about to bite for years.",
    third = "{name} met Zem Leeward, who fishes off a Lakeshire dock with endless patience and very little success.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you! Pull up a bit of dock and sit; you're the only one who doesn't tell me to get a proper job." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Shh, and go and fish somewhere else, would you? You scare off the fish and the company both." },
    { id = "g_default", text = "Here fishy fishy... come to papa. Oh, hello there, keep your voice down, you'll scare 'em off." },
    { id = "g_back", when = { metBefore = true }, text = "Nothing biting yet. It'll pick up any minute now, you'll see." },
  },

  notice = {
    { id = "n_fish", cat = "craft", when = { profession = "Fishing" },
      text = "A fellow angler! What bait are you using? Don't tell me if it's working, I don't think I could bear it." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Zem Leeward, and I fish this dock every day the weather allows, and most days it doesn't. Nothing biting yet, but they're down there, I can feel 'em." },
        { id = "h_fisher", when = { profession = "Fishing" },
          text = "You fish too, I can tell by the way you looked at the water. Pull up a crate, friend, and let's both catch nothing together." },
      },
      again = {
        { id = "h_again", text = "Keep your voice soft, now; the fish are listening." },
        { id = "h_again2", text = "Fish aren't listening anyway, so talk freely." },
      },
      choices = {
        { text = "Have you ever caught anything?", next = "caught" },
        { text = "Fishing, with orcs across the lake?", next = "why" },
        { text = "What bait are you using?", next = "bait" },
        { text = "Does all that hammering on the bridge bother the fish?", next = "bridge" },
        { text = "Try a lure from Vernon Hale. It works for me.", next = "lure", when = { profession = "Fishing" } },
        { text = "In Darnassus we fish by moonlight. Have you tried?", next = "moon", when = { race = "NightElf" } },
        { text = "Tell me about the one that got away.", next = "e3_trout" },
        { text = "Good luck, Zem.", next = "END" },
      },
    },

    caught = {
      lines = { { id = "ca_default", text = "Once, three summers back, a trout as long as my arm. I had it on the dock for a moment, and then it flopped back in, and nobody believes me, but it happened." } },
      choices = {
        { text = "I believe you.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Sounds like a fish story to me.", next = "BACK", fx = { trait = { skeptical = 1 } } },
      },
    },

    why = {
      big = true,
      lines = { { id = "wh_default", text = "Somebody's got to keep the fish honest. The lake doesn't care about orcs or gnolls or broken bridges, and it's quiet out there. The marshal says every man should be on the wall." } },
      choices = {
        { text = "The marshal's right. Lakeshire needs every man, with murlocs this close.", next = "wh_more", fx = { align = { order = 1 } }, reply = "The marshal can say what he likes, but I'm no use on a wall, and the murlocs and I have come to an understanding." },
        { text = "A man's time is his own. Fish on, murlocs or not.", next = "wh_more", fx = { align = { order = -1 } }, reply = "That's my thinking exactly, and the murlocs seem to share it." },
        { text = "Do the murlocs bother you?", next = "wh_more" },
      },
    },
    wh_more = {
      lines = { { id = "whm_default", text = "The murlocs take more fish than I do, which isn't hard, and they glare at me from the reeds. I glare back, and so far we've agreed to leave each other alone." } },
      choices = {
        { text = "You've got a truce with murlocs?", next = "wh_truce" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    wh_truce = {
      lines = { { id = "wht_default", text = "Well, I don't go in the reeds and they don't come up the dock, and that's as good a treaty as anything the Magistrate's ever signed. One of them left a fish head on my crate once, and I've chosen to take it as a friendly gesture." } },
      choices = {
        { text = "Or a warning.", next = "wh_warning" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    wh_warning = {
      lines = { { id = "whw_default", text = "Don't say that, friend, I've got to sit here all afternoon! The guards say the murlocs up the shore have been raiding the fishing camps, but these ones by the dock are the polite sort, I'm almost certain." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "murlocs" } } } },
    },

    bait = {
      lines = { { id = "ba_default", text = "Worms from Alma Jainrose's garden, bread from the inn, and once a bit of Chef Breanna's goulash, which the fish wouldn't touch, and I can't say I blame them. I've tried everything but luck, and Lakeshire's short on that this year." } },
      choices = {
        { text = "Have you tried fishing somewhere else?", next = "ba_else" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ba_else = {
      lines = { { id = "bae_default", text = "Out on the lake, once, in Dockmaster Baren's rowboat, until an orc arrow went past my ear from the far shore. Now I keep to this dock, where the worst that can happen is nothing at all, which is what usually happens." } },
      choices = {
        { text = "Someone should drive the orcs off that shore.", next = "ba_orcs" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ba_orcs = {
      lines = { { id = "bao_default", text = "Somebody should, and the Marshal keeps saying somebody will, and I keep fishing till they do. It's not that I'm afraid, you understand, it's only that a man has to have priorities." } },
      choices = {
        { text = "Your neighbors are fighting. Pick up a spear, Zem.", next = "BACK", fx = { align = { honor = 1 } },
          reply = "Oh, don't you start too. My mother says the same, and she's eighty." },
        { text = "Leave war to soldiers. Someone has to catch supper.", next = "BACK", fx = { align = { honor = -1 } },
          reply = "Exactly! You're the first sensible person I've met all week." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    bridge = {
      lines = { { id = "br_default", text = "Bothers them and me both, and I've told Foreman Oslow so, and he told me where I could put my rod. They've been fixing that bridge since before I can remember, and the fish have learned to swim upstream whenever a hammer drops." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "lakeshire_bridge" } } } },
    },

    lure = {
      lines = { { id = "lu_default", text = "A lure! From Vernon Hale? I've walked past his stall a hundred times thinking a lure is cheating, but if it's good enough for a proper angler like you, perhaps it's good enough for old Zem." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { affinity = 1 } } },
    },

    moon = {
      lines = { { id = "mo_default", text = "By moonlight? I tried fishing after dark once and Guard Parker sent me home for my own good. Besides, if they won't bite in daylight, I can't think why they'd do me any favours at night." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    e3_trout = {
      lines = {
        { id = "e3_trout_l0", text = "Silver all down the side with a spot by the gill like a thumbprint, and it looked at me, friend, it looked right at me, before it went over the edge of the dock. I've seen that thumbprint twice since, in the shallows by the reeds, and I swear it's laughing." },
      },
      choices = {
        { text = "Then it's still out there, waiting for you.", next = "e3_trout2" },
        { text = "Every fisherman has that fish.", next = "BACK" },
      },
    },
    e3_trout2 = {
      lines = {
        { id = "e3_trout2_l0", text = "It keeps me coming down here, every morning, when the Marshal says I ought to be carrying planks. One day that thumbprint's going to get hungry at the wrong moment, and then all of Lakeshire will hear about it." },
      },
      choices = {
        { text = "I hope I'm there to see it. Something else.", next = "BACK" },
        { text = "Carry a plank or two in between.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Fish, mostly, and where they aren't." } },
    background = { { id = "tp_bg", text = "Born in Lakeshire and fished the lake ever since, and there's not much else to tell." } },
    advice = { { id = "tp_ad", text = "Patience, then more patience, and then go home and try again tomorrow." } },
    murlocs = { { id = "tp_murlocs", text = "These ones by the dock are the polite sort. I'm almost certain of it." } },
    lakeshire_bridge = { { id = "tp_bridge", text = "Always being mended, always scaring the fish. Ask Foreman Oslow, if you want shouting." } },
    _none = { { id = "tp_none", text = "If it doesn't swim, I wouldn't know it." } },
  },
}
