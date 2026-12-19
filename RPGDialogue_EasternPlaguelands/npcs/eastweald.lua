-- The Eastweald beyond the chapel: Tirion's cottage by the river, and the Marris Stead. Voice: bibles/easternplaguelands.md
local P = RPGDialogueAPI:Pack("rpgd.easternplaguelands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "tirion", id = TODO_NPC("Tirion Fordring"), name = "Tirion Fordring",
  bible = "bibles/easternplaguelands.md", role = "noble", tier = "major",
  communities = { "eastweald" }, temper = { "weary" }, values = { "honorable", "loyal", "kind" },
  likesTone = "polite", private = { "silver_hand" },
  notices = { "race", "class", "lock_shadow", "lock_steed" },

  impression = {
    first = "He carries his losses quietly, and his kindness hasn't soured.",
    third = "{name} met Tirion Fordring, the exiled paladin who lives by a quiet stream in the Eastweald with his old horse Mirador.",
  },

  greetings = {
    { id = "g_river", text = "A visitor, out here? Mind Mirador; he's old, and he doesn't like strangers. Neither did I, once, but I've had time to change." },
    { id = "g_back", when = { metBefore = true }, text = "Back by the river? Sit with me; the fish don't bite, but the water's still pleasant to watch." },
    { id = "g_xsquire", when = { origin = "human_paladin_squire" }, text = "You carry yourself like a squire of the Silver Hand, though you can't have been very old when it broke. Sit a while, and let an old man hear that someone still keeps the oaths." },
    { id = "g_away", when = { away = { min = 14, max = 59 } }, text = "It's been {away}, and the river hasn't changed a bit, nor have I. Sit a while, if you've the time." },
    { id = "g_away_long", when = { away = 60 }, text = "I'd begun to wonder if the Plaguelands had taken you, after {away} away. I'm glad they didn't, and glad you remembered an old man by the river." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown strong since we last talked, I can see it in how you stand. Use it gently, as well as bravely." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Even out here by the river I hear things, and I hear you've done good work for folk who needed it. The Light sees that, whatever any order says." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Word reached me that someone left a talk with you angry. I've done that myself, and it took me years to mend, so don't let it wait." },
  },

  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "An orc. I knew one, long ago, a good one, and defending him cost me everything I had. I'd do it again." },
    { id = "n_paladin", cat = "class", when = { class = "PALADIN" },
      text = "A paladin. I was one, before they took it from me. Tell me the order still teaches mercy, and lie, if you must." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The Light stirs in me when you come near, uneasy, like an old hound that smells a storm coming. I've learned not to judge a soul by that alone, but I'll admit it makes me want to pray." },
    { id = "n_lock_steed", cat = "lock_steed", when = { class = "WARLOCK", aura = { 5784, 23161 } },
      text = "That's a fine-looking horse, if a horse can be called fine with its hooves on fire. I'd be careful riding it near the Crusade's patrols, because they'll see the flames from Hearthglen and call it proof of everything they preach." },
  },

  start = "hello",
  nodes = {
    op_orcs = {
      big = true,
      lines = {
        { id = "opor_default", text = "I gave up my lands and my name for one orc's life, and I'd do it again tomorrow. But you've walked more of this world than I have lately, so tell me what you make of the orcs, now that they've a land of their own." },
      },
      choices = {
        { text = "They're people, as you said. Honour isn't only ours.", next = "op_orcs_r1", fx = { affinity = 1, align = { honor = 1 }, opinion = { orcs = "respect" } } },
        { text = "They burned Lordaeron once. I won't forget that, Tirion.", next = "op_orcs_r2", fx = { affinity = -1, align = { honor = -1 }, opinion = { orcs = "distrust" } } },
        { text = "Thrall freed us. We are not the Horde that burned your lands.", next = "op_orcs_r3", fx = { affinity = 2, opinion = { orcs = "kin", warchief = "admire" } }, when = { race = "Orc" } },
        { text = "My family fought them in the Second War. I'm still learning.", next = "op_orcs_r4", fx = { trait = { kind = 1 }, opinion = { orcs = "mixed" } }, when = { race = "Human" } },
        { text = "I don't know what I think of them, Tirion.", next = "BACK" },
      },
    },
    op_orcs_r1 = {
      lines = { { id = "opor_r1", text = "Then I lost my lands for something true, and that's a comfort to an old man by a cold river. Eitrigg would have liked you, I think." } },
      choices = { { text = "Let's speak of something else, Tirion.", next = "BACK" } },
    },
    op_orcs_r2 = {
      lines = { { id = "opor_r2", text = "Nor should you, and I don't ask you to. I only ask that you judge the one in front of you, and not his father's crimes." } },
      choices = { { text = "I had something else on my mind, Tirion.", next = "BACK" } },
    },
    op_orcs_r3 = {
      lines = { { id = "opor_r3", text = "I believe you, and I'm glad to hear it from an orc's own mouth. Tell your Warchief there's an old paladin in the Plaguelands who wishes him well." } },
      choices = { { text = "Let's speak of something else, Tirion.", next = "BACK" } },
    },
    op_orcs_r4 = {
      lines = { { id = "opor_r4", text = "So was I, once, and it took a single orc's honour to teach me. Go slowly with it, and don't let anyone tell you the lesson's a betrayal." } },
      choices = { { text = "I'd like to talk about something else, Tirion.", next = "BACK" } },
    },
    xpt_pala = {
      big = true,
      lines = { { id = "xpt_pala_default", text = "I'd tell them the oath is to people and not to orders, because I broke an order to save an orc's life and the Light never left me for it. Lordaeron called me a traitor, but the Light judged differently, and it's the Light your friend should listen to." } },
      choices = {
        { text = "The oath is to the Light, even against one's king.", next = "BACK", reply = "To the Light, yes, and I paid for believing it. I'd pay again, though my family might not thank me for saying so.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "An oath to the crown must be kept, or nothing holds.", next = "BACK", reply = "Then something must hold, I agree, but I've seen what holding to a crown did to Lordaeron. Keep your oath, and keep your eyes open too.", fx = { align = { order = 1 } } },
        { text = "Do you regret saving the orc?", next = "xpt_pala2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xpt_pala2 = {
      lines = { { id = "xpt_pala2_default", text = "Not for a single day, though I've regretted much else, my wife and my son most of all. Eitrigg was an old soldier tired of killing, and he saved my life before I saved his, and some debts are worth an exile." } },
      choices = {
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Once I'd have said the Light was the only true path, and then an orc showed me more honour than my own order did, and it cost me everything. I judge a soul by its deeds, and if the spirits lead you against the Scourge, then we walk the same road, whatever we call the one who lit it." } },
      choices = {
        { text = "The Light and the spirits both guard this world, Tirion.", next = "BACK", reply = "I've come to believe that, though it took an orc to teach me. Walk well, shaman.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Faith is only a weapon, Tirion. Use whichever one cuts.", next = "BACK", reply = "A weapon cuts both ways, friend, and faith used that way cuts the one holding it soonest. I'd be more careful with it.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else, Tirion.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Only fish these days, and those reluctantly, since the river runs grey and they taste of it. I hunted the hills round Hearthglen when I was young, and there were stags there with antlers like oak branches, before all this." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "So that's {pet}. Keep it close by the river, {class}, because the plagued things in the Eastweald have learned to hunt in packs, and they're fond of a lone beast at the water's edge." },
      },
      choices = {
        { text = "The land will heal one day, and I'll hunt clean woods again.", next = "BACK", reply = "I hope you do, and I hope I'm still here to see it. My son and I hunted these woods once, before everything; bring me a stag's tale when they're clean again.", fx = { align = { light = 1 } } },
        { text = "These woods are lost, Tirion. Better to burn them and move on.", next = "BACK", reply = "Burned, perhaps, but not forgotten. I've seen fireweed come up through the ash at Darrowshire, and nobody planted it there.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else, Tirion.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "I have to believe so, or there is little point in an old man fishing here. The Light can cleanse a soul, but the land wants something slower, and I think it wants us to stop fighting over it first." } },
      choices = {
        { text = "It will heal with patience and mercy.", next = "BACK", reply = "I'd hoped you'd say so. They're slow, I'll grant you, and I've watched a good many young knights lose patience with both.", fx = { align = { light = 1 } } },
        { text = "It heals when every plague-thing is burned.", next = "BACK", reply = "Burning clears, but it doesn't heal. I fear we'll need both, and the second will take longer.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "I do. He was an old warrior hiding from his own Horde, and he saved my life, and when my own people would have killed him for it, I couldn't stand by. They took my lands and my name, and they told my son I was a traitor, and I'd choose the same again, though I'd give much for Taelan to understand." } },
      choices = {
        { text = "You chose rightly, Tirion. Honour knows no colours.", next = "BACK", reply = "Better men than you have told me otherwise, some of them under oath, and I still believe you're right. It is good to hear it said.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Your own people came first. You should have remembered that.", next = "BACK", reply = "My own people came to kill a man who saved my life. I remembered them very well, friend.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else, Tirion.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_souls", when = { questDone = TODO_QUEST("The Restless Souls") },
          text = "I hear Egan's little device has set some of Stratholme's lost ones free, and that you carried it into the city. My people lived and died in those streets, so you have my thanks, quietly given." },
        { id = "o_scmercy", tags = { "news" }, when = { opinion = { topic = "scarlet_crusade", stance = "mercy" } }, text = "I'm told you'd rather reason with the Crusade than break it. My son wears their colours in Hearthglen, so I hope with all my heart that you're right." },
        { id = "h_pt_pala", tags = { "news" }, when = { party = { class = "PALADIN" } },
          text = "You travel with {companion}, and they carry themselves like one of the Silver Hand, though I'd guess they never knew Uther. I was one of the first to take that oath, and I've been out here long enough to wonder whether the order still remembers my name." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A dwarf who walks with the spirits, here by my river. I fought beside many dwarves in the Second War, {class}, stout friends every one, though none of them ever spoke to the wind the way you seem to." },
        { id = "h_druidcl", when = { class = "DRUID" },
          text = "You've the green of the wild about you, druid. I've watched this river run grey with plague for a long while now, and I would dearly like to hear from someone who knows whether it will ever run clean." },
        { id = "h_default", key = true,
          text = "Tirion Fordring, once a knight of the Silver Hand and lord of Hearthglen, and now an old man by a river, with a horse and a fishing line. It's a quieter life, though I didn't choose it, and it keeps me far from my son." },
        { id = "h_food", tags = { "news" }, when = { any = { { questActive = TODO_QUEST("Demon Dogs") }, { questActive = TODO_QUEST("Blood Tinged Skies") }, { questActive = TODO_QUEST("Carrion Grubbage") } } },
          text = "The plague is in everything here: the beasts, the birds, the meat. Thin out the sick ones and bring me what's still clean; an old man has to eat." },
        { id = "h_redemption", when = { questActive = TODO_QUEST("Redemption") },
          text = "You've earned the story, then. Sit, and I'll tell you about my son." },
        { id = "h_memories", when = { any = { { questActive = TODO_QUEST("Of Forgotten Memories") }, { questActive = TODO_QUEST("Of Lost Honor") }, { questActive = TODO_QUEST("Of Love and Family") } } },
          text = "Pieces of a life I lost: a hammer, an honor, a painting. Bring them to me, and I'll find the courage to use them." },
        { id = "h_missing", once = true, when = { heardLine = "pool:spirithealer.z_plague" },
          text = "So the healer told you about the missing. Every soul the Scourge lifts from the ground is one the healer never sees, so the Dawn burns what the plague leaves behind, and grieves while it does." },
        { id = "h_myranda", when = { questActive = TODO_QUEST("Find Myranda") },
          text = "Myranda can help you walk among the Crusade unseen. I don't trust her, but I don't need to; I only need her to be good at what she does." },
        { id = "h_warm", when = { disposition = { min = 70 } },
          text = "You keep coming back to an old man's riverbank, and I've stopped pretending I don't look forward to it. Sit, and tell me the world hasn't forgotten what mercy is." },
        { id = "h_lockcl", when = { class = "WARLOCK" },
          text = "I can feel what you carry, friend, cold as a cellar draught, and once I'd have drawn steel at the sight of you. I've learned to wait and see what a person does before I judge what they are." },
        { id = "h_magecl", when = { class = "MAGE" },
          text = "You carry yourself like one of Dalaran's. I knew a few of the Kirin Tor in better days, {class}, when Dalaran's towers were the brightest thing in Lordaeron, and I miss the sight more than I'd have guessed." },
        { id = "h_roguecl", when = { class = "ROGUE" },
          text = "You came down the bank so quietly the fish never noticed, {class}, and neither did I until just now. That's a rare gift, and I hope you use it kindly." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "Look at that. Mirador doesn't startle at you, {class}, which tells me you've a quiet way with beasts, and I've always trusted people the animals trust." },
        { id = "h_shamancl", when = { class = "SHAMAN", faction = "Horde" }, text = "A shaman of the Horde, here by my river. Sit, if you like; an orc once taught me more about honour than my own order ever did, and I've never been sorry I listened." },
      },
      again = { { id = "h_again", text = "Sit a while longer; the fish aren't biting anyway." } },
      choices = {
        { text = "Can these lands heal, Tirion?", next = "druid_q", when = { class = "DRUID" } },
        { text = "You don't look like a man who chose this life.", next = "story" },
        { text = "Tell me about your son.", next = "son" },
        { text = "The fish don't seem to be biting.", next = "fish" },
        { text = "That's a fine old horse.", next = "mirador" },
        { text = "Does the Light still hear you?", next = "paladin", when = { class = { "PALADIN", "PRIEST" } } },
        { text = "So an orc saved your life.", next = "eitrigg", when = { race = { "Orc", "Human", "Dwarf" }, heardLine = "tirion.s_default" } },
        { text = "Would you show mercy to the dead, Tirion?", next = "x_forsaken", when = { race = "Scourge" } },
        { text = "What turns a soldier into a zealot?", next = "x_warrior", when = { class = "WARRIOR" } },
        { text = "And what do you feel in me, Tirion?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Do you blame Dalaran for not stopping the plague?", next = "xmage", when = { class = "MAGE" } },
        { text = "Does a paladin think less of someone who works unseen?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "I'd guess you still hunt these woods, Tirion.", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Do you remember an orc named Eitrigg, Tirion?", next = "xhsham", when = { class = "SHAMAN", faction = "Horde" } },
        { text = "Does a paladin of the old Hand trust a shaman, Tirion?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "My companion is a paladin. What would you tell them?", next = "xpt_pala", when = { party = { class = "PALADIN" } } },
        { text = "I'll help you, Tirion.", next = "END", reply = "Then I'm glad of you. The Light, or whatever's left of it in me, will walk with you.", fx = { affinity = 2, align = { light = 1, honor = 1 } } },
        { text = "You chose an orc over your own people, and I can't respect that.", next = "END", reply = "We disagree, then, and I've had worse said to me by my own son. Go in peace nonetheless.", fx = { affinity = -1, align = { light = -1 } } },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "I was a paladin, and I'm not sure what I am now, but Hearthglen taught me that the ones doing right in the open aren't always the ones doing right. I showed an orc named Eitrigg mercy where no one could see it, and it cost me everything, and it was still worth it." } },
      choices = {
        { text = "Quiet mercy is still mercy.", next = "BACK", reply = "Sometimes it's the only kind that survives out here. Go carefully, and don't let anyone tell you a quiet kindness doesn't count.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Mercy got you exiled. I'll stick to the knife.", next = "BACK", reply = "Exile's a quiet thing, and I've had years by this river to think. The knife has its uses, I won't deny it, but I've never once caught a fish with it.", fx = { align = { light = -1 } } },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "I blame no single city, for Lordaeron fell because too many of us looked away at once, my own order among them. Kel'Thuzad came out of Dalaran, true, but so did the mages who fought the Scourge while the rest of us were still arguing." } },
      choices = {
        { text = "Everyone shares the blame. That's the honest answer.", next = "BACK", reply = "It took me years by this river to come to it. Every one of us who watched Lordaeron sicken and told ourselves it was someone else's duty carries a share.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Some carry more blame than others, Tirion.", next = "BACK", reply = "Some do, and I'll not argue. But I'd rather look at my own share first.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Someone who chose a dangerous road and is still walking it, which takes nerve, I'll grant. Turn that power on the Scourge and the Crusade will call you damned, but I'll be fishing here, and I'll think better of you than they do." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Someone who chose a dangerous road and is still walking it, with the proof of it standing right beside you. I won't pretend I'm easy with your demon so near my line, and the Crusade would call you damned for it, but I'll be fishing here, and I'll think better of you than they do." },
      },
      choices = {
        { text = "I'll use it only against the dead. You have my word.", next = "BACK", reply = "Thank you. That's all I'd ask of any soul who walks this road.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "My power isn't for your approval, old man.", next = "BACK", reply = "It isn't, and I'd not want it to be. I only hope you aim it well.", fx = { align = { light = -1 } } },
        { text = "Let me take this another way, Tirion.", next = "BACK" },
      },
    },
    story = {
      big = true,
      lines = {
        { id = "s_default", key = true, text = "There was an orc, Eitrigg, living alone in the hills near Hearthglen, and he saved my life. When my people came to kill him, I stood between them, and for that they stripped me of my order and my lands and named me traitor. My wife told my son I'd died. Perhaps that was a kindness." },
      },
      choices = {
        { text = "You don't seem to regret it.", next = "regret" },
        { text = "That's a cruel reward for mercy.", next = "BACK", reply = "Cruel, but the Light doesn't keep score the way men do. Most mornings I've made my peace with it, and the river helps with the rest.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Hearthglen's people were only protecting their own.", next = "BACK", reply = "They thought they were, and that's what makes it so sad. Some of the men who came for Eitrigg had eaten at my table, and they were sure they were doing right.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "Do you still think the orcs were worth it?", next = "op_orcs" },
      },
    },
    regret = {
      lines = {
        { id = "r_default", text = "Not for a moment. I regret what it cost my family, but I'd never regret what I did. A paladin who only protects his own kind isn't a paladin; he's a sword with a prayer painted on it." },
      },
      choices = {
        { text = "I'll remember that, Tirion.", next = "BACK", reply = "Do, and when you're tempted to forget it, think of an old man fishing by a grey river with his horse for company.", fx = { affinity = 3, align = { light = 2, honor = 1 }, trait = { kind = 1 } } },
        { text = "Your family paid for that mercy, and I'd call that too high a price.", next = "BACK", reply = "Perhaps it was, and I'll answer for that to them, not to you. I'd still do it again.", fx = { align = { light = -2 } } },
      },
    },
    son = {
      lines = { { id = "so_default", text = "Taelan was a boy when I lost him, and he's a man now, wearing the Crusade's red. He thinks his father died a traitor. I think of him every morning, and I fish, and I don't go to Hearthglen." } },
      choices = {
        { text = "You should go to him.", next = "son_go" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    son_go = {
      lines = { { id = "sg_default", text = "Perhaps, when I've found the courage to be his father again, instead of a story his mother told. Ask me another day." } },
      choices = {
        { text = "What are you afraid he'll say?", tag = "Persuade", next = "son_fear",
          check = { pass = { any = { { disposition = { min = 65 } }, { class = { "PRIEST", "PALADIN" } }, { trait = "kind" } } } },
          fail = { next = "son_shut", fx = { affinity = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK", fx = { trait = { kind = 1 } } },
      },
    },
    fish = {
      lines = { { id = "f_default", text = "Rarely, because the river's sick, like everything here. I don't fish for the fish; I fish because a man has to sit still somewhere, or he goes to Hearthglen and does something foolish." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    mirador = {
      lines = { { id = "m_default", text = "Mirador, the last thing I kept. He's older than he looks and wiser than I am; he knew to leave Hearthglen before I did." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    paladin = {
      big = true,
      lines = { { id = "p_default", text = "They took my right to call on it, but they couldn't take the habit of listening. Some mornings I think I hear it, and some mornings I'm only an old man by a river." } },
      choices = {
        { text = "It hears you. I'm sure of it.", next = "BACK", reply = "Some mornings I'm sure of it too, usually when the mist lifts off the water early. Those are good mornings.", fx = { affinity = 3, align = { light = 2 } } },
        { text = "The Light let them strip you, so I'd stop listening for it.", next = "BACK", reply = "Perhaps I should, but I've listened my whole life, and I don't know how to stop.", fx = { affinity = -1, align = { light = -2 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    eitrigg = {
      lines = { { id = "e_default", text = "He did. Old, tired of war, and living on his own, he pulled me out of a fight I'd have lost, and asked nothing for it. I've known few men, of any kind, better." } },
      choices = {
        { text = "Where is he now?", next = "eitrigg_now" },
        { text = "I'd like to talk about something else.", next = "BACK", fx = { opinion = { peace = "for" } } },
      },
    },
    eitrigg_now = {
      lines = { { id = "en_default", text = "With his own people, in Orgrimmar, I'm told. I hope they treat him better than mine treated me, and I suspect they do." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { opinion = { peace = "for" } } } },
    },
    son_fear = {
      big = true,
      lines = {
        { id = "sf_default", text = "That he'll be right. He was raised to believe his father betrayed Lordaeron for an orc, and if I ride into Hearthglen and he looks at me the way the Crusade taught him to, I'll have lost him twice." },
        { id = "sf_priest", when = { class = "PRIEST" },
          text = "You've earned the truth, so I'll say it plainly: I'm not afraid of his sword, I'm afraid of his face. A dead father is a story he can live with, and a living traitor is one he'd have to answer for." },
      },
      choices = {
        { text = "He might surprise you.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Then let him decide that, not you.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    son_shut = {
      lines = {
        { id = "ss_default", text = "That's between me and the river, friend, and the river doesn't ask. Forgive an old man for keeping a few things back." },
      },
      choices = {
        { text = "Of course. Forgive me for asking.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    x_forsaken = {
      lines = {
        { id = "xf_default", text = "I defended an orc when my own people called him a monster, and I've had a long time by this river to wonder where mercy ought to end. You came here to talk with an old man instead of raising a hand to him, so I'll judge you by that, as I'd judge anyone." },
        { id = "xf_knight", when = { origin = "forsaken_risen_knight" }, text = "You were a knight once, before the plague; I can see it in the way you stand, even now. I may well have known your name, and I'm sorry that I can't recall it." },
        { id = "xf_paladin", when = { race = "Scourge", class = "PALADIN" }, text = "The Light answers you, and you a dead {g:man|woman}. I'd have called that impossible once, but I've been wrong about a great many things, so tell me, child: does it burn?" },
      },
      choices = {
        { text = "It burns. I carry it anyway.", next = "BACK", when = { class = "PALADIN" }, fx = { affinity = 3, trait = { brave = 1 } } },
        { text = "Mercy is all the dead have left, Tirion.", next = "BACK", reply = "Light grant you find some of it on your road. I've tried to keep some by this river.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "I don't need anyone's mercy, old man.", next = "BACK", reply = "No, perhaps not, but you'll have it all the same. I've never found a way to keep it from anyone, and I stopped trying long ago.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_warrior = {
      lines = {
        { id = "xw_default", text = "Fear, mostly, and a commander who tells you that your fear is righteous. I watched good men of Hearthglen's garrison follow that voice into the Crusade, and I couldn't call them back, because by then they'd stopped listening to anything that sounded like doubt." },
      },
      choices = {
        { text = "A soldier follows orders. The blame is the commander's.", next = "BACK", reply = "The commander carries most of it, but not all. I watched good men learn that too late.", fx = { affinity = -1, align = { order = 1 } } },
        { text = "Every soldier answers for what their own hands do.", next = "BACK", reply = "I've had to answer for mine. It's the only way I know to stay honest.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "It's been a long while since anyone had a good word for Tirion Fordring, and longer since I believed one. You're kind, and I thank you for it." },
        { id = "s2", text = "You make an old fisherman sound like more than he is, though I'll not deny it's pleasant to hear. Sit a while; I think Mirador likes you better already." },
      },
      fail = {
        { id = "f1", text = "You needn't flatter me, friend, for I've no title left to hand out favours with. I sat at court long enough to learn what honeyed words are worth." },
        { id = "f2", text = "That's kindly meant, perhaps, but I've lived alone too long to be turned by it. Speak honestly with me, and you'll find it gets you further." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! You're right to laugh, for I've caught nothing in this river but an old boot and a cold. It does me good to be teased, and nobody has dared in years." },
        { id = "s2", text = "You've spirit, and you don't bow to a grey beard merely because it's grey. I was much the same at your age, and my commanders despaired of me." },
      },
      fail = {
        { id = "f1", text = "I've been called a traitor by the whole of Lordaeron, so you'll find little left in me to wound. Still, I'd thought you above trying." },
        { id = "f2", text = "Mock an old man if it pleases you, but it's a poor use of the breath the Light gave you. I'll be here by the water when you've something worthier to say." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "There's iron in you, and I felt it even sitting here by the water. I've no quarrel with you, so put it away, and I'll tell you what I can." },
        { id = "s2", text = "Easy, friend. I've seen that look on men before a battle, and I've sense enough to respect it." },
      },
      fail = {
        { id = "f1", text = "I stood alone against my own order rather than break my word, and I lost everything for it. There's nothing left that you could threaten me with." },
        { id = "f2", text = "You'd bully a hermit by a river, and I'm sorry to see it. Put your hand down; I may be old, but I was a knight of the Silver Hand, and I remember how it's done." },
      },
    },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "There's a good heart in you, friend, and you've kept it in a land that's done its best to take it from you. That's worth more than any title I ever held." },
      { id = "rg_earned", when = { fondness = "earned" }, text = "You've sat by this river with an old exile and helped him when nobody else would. I don't forget kindness, because I've had so little of it these last years." },
      { id = "rg_orc", when = { race = "Orc" }, text = "You remind me of Eitrigg a little, in the way you carry yourself. He was the best friend I ever made, and it cost me everything, and I'd make him again." },
      { id = "rg_al_light", when = { alignment = { axis = "light", min = 30 } }, text = "The Light is in you, and you carry it gently, the way Uther meant it to be carried. I'd almost forgotten what that looks like." },
      { id = "rg_al_cunning", when = { alignment = { axis = "honor", max = -30 } }, text = "You bend your word when it suits you, and I've seen where that road leads. Still, you've been kind to me, so I'll hope you find your way back to plain dealing." },
    },
    confide = {
      { id = "cf_1", text = "The fish in this river never bite, and I've stopped minding. I don't come here to catch anything, only to sit somewhere the plague hasn't quite reached." },
      { id = "cf_2", text = "I still have my old tabard of the Silver Hand, folded in a chest in the cottage. I take it out sometimes and put it away again, and I couldn't tell you why." },
    },
    trust = {
      { id = "tr_1", text = "Trust the Argent Dawn at the chapel, who fight the Scourge without asking who you were. They've a few old knights among them who still remember what the Hand was meant to be." },
      { id = "tr_2", text = "Trust anyone who shows mercy when it would be easier not to. That's the only test I've ever found that doesn't lie." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the Crusade's riders from Hearthglen and Tyr's Hand, who'd hang me if they found me and you for knowing me. Don't speak my name where they can hear." },
      { id = "wo_2", text = "Watch the plague in the water and the grain, friend. It's in everything here, and it doesn't always kill you quickly." },
      { id = "wo_3", text = "Watch your own heart most of all. I've seen good men turn hard in this land, and they never noticed the moment it happened." },
    },
    worries = {
      { id = "wy_1", text = "My son, every night. Taelan serves the Crusade at Hearthglen, and I fear what Isillien has taught him to believe about mercy, and about me." },
      { id = "wy_2", text = "I worry that I'll die out here by this river and my son will never know I still love him. That frightens me more than anything the Scourge could do." },
    },
    hopes = {
      { id = "hp_1", text = "Just once more, I'd like to see Taelan look at me without hatred. I'd give whatever the Light has left me for that." },
      { id = "hp_2", text = "I hope that one day orcs and men will sit by a river like this one and fish together without anyone being hanged for it. Eitrigg and I did it once, and it was the best day of my life." },
    },
    favor = {
      { id = "fv_1", text = "Show mercy to someone who doesn't deserve it, and see what comes of it. I can't promise it'll go well, but it's what the Light asks." },
      { id = "fv_2", text = "If you ever pass through Hearthglen, look at my son for me and tell me how he seems. I don't ask you to speak to him, only to look." },
    },
    friendship = {
      { id = "fr_1", text = "I count you a friend, and I've not had many since the trial. You've brought an old man more comfort than you know." },
      { id = "fr_earned", when = { fondness = { best = "earned" } }, text = "After everything you've done for me? You're the truest friend I've had since Eitrigg, and I don't say that lightly, for he was the truest friend I ever had." },
      { id = "fr_al_light", when = { alignment = { axis = "light", min = 30 } }, text = "We walk the same Light, you and I, and you carry it with mercy. That makes you my friend, and more than that, my {g:brother|sister} in the faith." },
    },
    never_told = {
      { id = "nt_1", text = "On the day of my trial, I looked for Taelan in the crowd, and he wasn't there. I've told myself ever since that his mother kept him home, but I've never known for certain." },
      { id = "nt_2", text = "When they stripped me of the Light, I felt it go, like a candle blown out in a cold room. It came back, slowly, out here by the river, but I've never told anyone it was gone at all." },
    },
    knows = {
      { id = "tp_knows", text = "I've been out of the world a long while, but an old knight remembers more than he lets on. Ask me about any of these and I'll tell you what I can." },
      { id = "tp_knows_warm", when = { disposition = { min = 70 } }, text = "You've sat by this river with me often enough to ask me anything. These I can speak to, and I'll speak plainly, for it's the only way I still know how." },
    },
    background = { { id = "tp_ba", text = "A lord, a paladin, a traitor and a fisherman. Each of them was true for a while, and only the last one has ever caught anything.", next = "story" } },
    advice = { { id = "tp_ad", text = "Do the right thing, and pay what it costs without complaining. That's the whole of the Light, as far as I can tell." } },
    scarlet_crusade = { { id = "tp_scarlet", text = "Many of the finest people I knew joined them, to save Lordaeron, and now they burn what's left of it. My son is among them. I try not to think about that, and fail." } },
    argent_dawn = { { id = "tp_dawn", text = "Good people at the chapel, and they'd have me, I think. I'm not ready, but one day." } },
    holy_light = {
      { id = "tp_holy_light", text = "The Light isn't a banner to march under or a fire to burn your enemies with. It's a quiet thing that asks you to do right, even when right costs you everything." },
      { id = "tp_holy_light2", when = { class = "PALADIN" }, text = "You carry the Light, so I'll tell you what Uther told me once: it doesn't make you righteous, it only asks you to be. Remember that when the Crusade tells you otherwise." },
    },
    silver_hand = { { id = "tp_silver_hand", text = "Once a knight of the Silver Hand, I lost my title for defending an orc who saved my life. I'd do it again, and I've had a long time to think it over." } },
    internment = { { id = "tp_internment", text = "I saw the camps after the Second War, and the orcs in them were broken things, not monsters. One of them saved my life, and the order stripped me of my lands for saying so." } },
    thrall = {
      { id = "tp_thrall", text = "The young warchief freed his people from the camps, and I'm told he's kept them out of war with the kingdoms since. That's more than I'd have expected, and less than I'd hope." },
      { id = "tp_thrall2", when = { faction = "Horde" }, text = "Your Warchief is an honorable man, by every account I've heard. Tell him an old knight in the Plaguelands said so." },
    },
    arthas = { { id = "tp_arthas", text = "I saw the prince at court when he was a boy, and he seemed a good-hearted lad then. I don't know what happened to it, and I've stopped trying to guess." } },
    stratholme = { { id = "tp_stratholme", text = "Stratholme was a great city of Lordaeron, and Arthas put its people to the sword before the plague could take them. Uther left him over it, and I'd have left him too." } },
    lordaeron = { { id = "tp_lordaeron", text = "Lordaeron was my home, and it fell from within as much as from without. I fish by this river now, because it's the last place in the kingdom that still looks the way I remember." } },
    kelthuzad = { { id = "tp_kelthuzad", text = "Kel'Thuzad's necropolis hangs over the east like a storm that never breaks. The Dawn keeps watch on it, and I keep watch on the Dawn, from a distance." } },
    _none = { { id = "tp_none", text = "I've been out of the world a long while, friend. Ask the chapel." } },
    _gated = {
      { id = "gt1", text = "That's an old wound, and I don't open it for someone I hardly know. Sit by the river a few times more, and perhaps I'll tell you." },
      { id = "gt2", text = "I'd rather not speak of that just yet. Forgive an old man his silences, for they've been his only company for years." },
    },
    grievance = {
      { id = "gv_1", text = "I don't hold grudges easily, friend, but you've given me cause to be careful. I'd rather be careful than bitter." },
      { id = "gv_val", when = { grudge = "values" }, text = "I've seen men turn their backs on the innocent for an easy road, and it cost me my lands to stand against it. You remind me of them." },
      { id = "gv_wr", when = { grudge = { worst = "wronged" } }, text = "You spoke harshly to an old man who'd done you no harm. The Light asks me to forgive that, and I'm still working on it." },
    },
    amends = {
      { id = "am_1", text = "Show a little mercy to someone who doesn't expect it. That's the whole of the Light, as far as I've ever understood it." },
      { id = "am_val", when = { grudge = "values" }, text = "Keep an oath when it costs you something. Do that once, and I'll think differently of you." },
    },
    spite = {
      { id = "sp_1", text = "Your heart's gone hard, friend, and the Plaguelands have plenty of those already. I hope you find a softer one." },
      { id = "sp_val", when = { grudge = { worst = "values" } }, text = "I think you'd have stood with the lords at my trial and said nothing. Most men did." },
    },
  },
  confides = {
    { id = "cnf_1", text = "The Crusade at Hearthglen changes its riders on the north road at dusk, and for a little while nobody is watching the path down to the river." },
    { id = "cnf_2", text = "The old bridge over the Thondroril is rotten through in the middle, so cross at the ford below it instead." },
    { id = "cnf_3", text = "There's an old Silver Hand shrine hidden in the hills above the Thondroril, and the Scourge have never found it." },
  },
  blurts = {
    { id = "bl_1", text = "My son Taelan commands at Hearthglen under the Crusade's banner. Grand Inquisitor Isillien keeps him close, and I fear what that man has taught him to believe." },
    { id = "bl_2", text = "The orc I was disgraced for, Eitrigg, still lives, and he serves in Orgrimmar now. The Crusade would hang me twice over if they knew I still think of him as a friend." },
  },
}

P:NPC {
  key = "nathanos", id = TODO_NPC("Nathanos Blightcaller"), name = "Nathanos Blightcaller",
  bible = "bibles/easternplaguelands.md", role = "soldier", tier = "major",
  communities = { "marris_stead" }, temper = { "cold" }, values = { "loyal", "proud" },
  likesTone = "blunt", private = { "lordaeron" },
  prejudice = { race = "Troll", amount = 10, why = "A ranger lord of Quel'Thalas who fought the Amani; he sees all trolls the same." },
  notices = { "race", "class", "lock_shards", "lock_armor" },

  impression = {
    first = "He measured me as a tool and found me barely adequate.",
    third = "{name} met Nathanos Blightcaller, the cold Forsaken ranger who serves as the Banshee Queen's champion at Marris Stead.",
  },

  greetings = {
    { id = "g_prej1", when = { prejudiced = true }, text = "A troll on my land. I spent my life with the rangers of Quel'Thalas, holding the Amani off the forests, and now the Banshee Queen tells me trolls are allies, so I'll obey her, and nothing more." },
    { id = "g_prej2", when = { prejudiced = true }, text = "The Darkspear send me another hunter. Keep your hexes and your bones off my fences, troll, and we will get along well enough." },
    { id = "g_prej_over", when = { prejudiced = "overcome" }, text = "The troll returns. You've done the Queen's work here without complaint, and I find I have no complaint of my own left to make." },
    { id = "g_stead", text = "You stand on my land. It was my family's before the plague, and now it serves the Banshee Queen, as do I." },
    { id = "g_xremember", when = { origin = "forsaken_scourge_remembered" }, text = "You remember serving the Scourge, and I remember dying to it. Keep your memory sharp, as I keep mine, because the Banshee Queen is better served by the dead who never forget." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "So you carry a bow. I was the finest ranger in Lordaeron, once; the elves trained me, and hated that I was good at it. You may prove useful." },
    { id = "n_undead", cat = "race", when = { race = "Scourge" },
      text = "One of the Queen's own. Then you know the debt we owe her, so repay it here." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 10 } },
      text = "Your bag is heavy with souls, {class}. Good. Every one of them that came out of a Scourge husk is one the Lich King cannot raise again." },
    { id = "n_lock_armor", cat = "lock_armor", when = { class = "WARLOCK", aura = { 687, 696, 706, 1086, 11733, 11734, 11735 } },
      text = "You wrap yourself in demon hide like a cloak. The Dark Lady wears nothing she did not take herself, and neither do I, so be sure you took that, and that it isn't wearing you." },
  },

  start = "hello",
  nodes = {
    prej = {
      lines = { { id = "prej_default", text = "I knew no other trolls while I lived. The Amani came out of Zul'Aman every season to burn and to take heads, and I learned to kill them before I learned to read, so forgive me if I am slow to tell your tusks from theirs." } },
      choices = {
        { text = "The Darkspear fought for the Horde, not the Amani.", next = "BACK", reply = "They did, and I have heard it said before. I am slow to believe it, but I am listening.", fx = { align = { order = 1 } } },
        { text = "Old hatreds sharpen a ranger. Keep yours.", next = "BACK", reply = "I mean to. I fought the Amani on the borders of Quel'Thalas for most of my life, and dying did nothing to soften that.", fx = { align = { order = -1 } } },
        { text = "I'll be slow too, then. Watch me work.", next = "prej_ok", fx = { affinity = 1 } },
        { text = "Did the Banshee Queen fight the Amani as well?", next = "prej_why" },
        { text = "Let me ask you about something else, Blightcaller.", next = "BACK" },
      },
    },
    prej_why = {
      lines = { { id = "prejwhy_default", text = "She led us against them, and she was magnificent, and she never spoke of them afterward as anything but enemies. That she now calls trolls allies tells me the world has changed, and I am still deciding whether I have." } },
      choices = {
        { text = "She changed. You could follow her in that too.", next = "BACK", reply = "Perhaps I shall, in time. She has been right before when I was certain she was wrong, and she has never once let me forget it.", fx = { align = { light = 1 } } },
        { text = "Some things shouldn't change, even for her.", next = "BACK", reply = "Some things, yes. But I've followed her this far, and I suspect I'll follow her further.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else, Blightcaller.", next = "BACK" },
      },
    },
    prej_ok = {
      lines = { { id = "prejok_default", text = "Then work, and I will watch. That is more than I have offered any troll before you." } },
      choices = {
        { text = "Let me take this another way, Blightcaller.", next = "BACK" },
      },
    },
    op_sylvanas = {
      big = true,
      lines = {
        { id = "opsy_default", text = "Death didn't change who gives the orders. She was my Ranger-General in life, and she is still. You've walked into her city or heard of it, so tell me what you make of my queen." },
      },
      choices = {
        { text = "Sylvanas has earned her crown. I'd serve her too.", next = "op_sylvanas_r1", fx = { affinity = 1, align = { order = 1 }, opinion = { sylvanas = "admire" } } },
        { text = "She's using the Horde, and everyone knows it.", next = "op_sylvanas_r2", fx = { affinity = -2, align = { order = -1 }, opinion = { sylvanas = "distrust" } } },
        { text = "She freed me. That's the only truth I need.", next = "op_sylvanas_r3", fx = { affinity = 2, opinion = { sylvanas = "loyal" } }, when = { race = "Scourge" } },
        { text = "Your loyalty is your own affair, Blightcaller.", next = "BACK" },
      },
    },
    op_sylvanas_r1 = {
      lines = { { id = "opsy_r1", text = "Better sense than most of the living. Serve her well, and you'll find she remembers it longer than any king." } },
      choices = { { text = "I'd like to talk about something else, Blightcaller.", next = "BACK" } },
    },
    op_sylvanas_r2 = {
      lines = { { id = "opsy_r2", text = "Everyone knows it, do they? Then everyone can bring their complaints to Marris Stead, and I'll be waiting for them with my bow strung." } },
      choices = { { text = "I have another question for you, Blightcaller.", next = "BACK" } },
    },
    op_sylvanas_r3 = {
      lines = { { id = "opsy_r3", text = "Good. Hold on to that when the living look at you sideways, because she freed every one of us, and they never will." } },
      choices = { { text = "Let me take this another way, Blightcaller.", next = "BACK" } },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Kill what I point you at, and leave the prayers for after. The Scarlets at Tyr's Hand call on the same Light you do, and the Banshee Queen wants them dead, so I'll be watching to see whether your hand shakes when you meet them." } },
      choices = {
        { text = "My hand won't shake. The Dark Lady's enemies are mine.", next = "BACK", reply = "Good. Then show me at Tyr's Hand, where the Crusade's priests are thickest.", fx = { align = { order = 1 } } },
        { text = "I'll judge the Scarlets myself, not on your word.", next = "BACK", reply = "Judge them, then, and quickly, before they judge you. The Dark Lady does not wait for priests to make up their minds.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Advance, and keep advancing, through the Scarlet camps and the plaguebats alike, without waiting on orders from the Undercity. The Scourge has all the patience in the world, so the only way to beat it is to be faster." } },
      choices = {
        { text = "Then I'll press forward and give them no rest.", next = "BACK", reply = "Good. The Scourge never rests, so neither shall we; rest is for those who have already won.", fx = { align = { order = -1 } } },
        { text = "Without orders an army's only a mob. I'll wait for the plan.", next = "BACK", reply = "Wait, and the Scourge will eat the plan and the army both. Suit yourself.", fx = { align = { order = 1 } } },
        { text = "Let me take this another way, Blightcaller.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "It troubles me that the Scourge made it and the Dark Lady did not. What the land does after we have won is your concern, druid, not mine." } },
      choices = {
        { text = "The land must be healed, whoever wins.", next = "BACK", reply = "Heal it, then, when we've won. I will not stop you, so long as you don't plant flowers where I need clear sight lines.", fx = { align = { light = 1 } } },
        { text = "Win first. The trees can wait.", next = "BACK", reply = "A sensible druid. The trees have waited this long, and they will be easier to see past while they are dead.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "I trust the ones who've stopped pretending the dead can be saved, and who mend a ranger's arm so he can draw a bow again. Out here a healer who stays back from the line is just another mouth, so if you mean to serve the Queen at Marris Stead, stand where the plaguebats can reach you." } },
      choices = {
        { text = "I'll stand at the line, Blightcaller, where I'm needed.", next = "BACK", reply = "Good. Then you're worth more than your mouth, which is rare among the living.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll stand where I please. Healers don't take orders.", next = "BACK", reply = "Then stand there, and I'll find another healer who will stand where I say. There are always more healers.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else, Blightcaller?", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "The land? Perhaps, given a hundred years and a great many fires. But I hunted these woods when I was living, and I'll tell you plainly that I don't care if a single tree grows here again, so long as nothing that killed me walks here either." } },
      choices = {
        { text = "The land needs healing, Blightcaller, as much as it needs vengeance.", next = "BACK", reply = "Heal it if you can, shaman. I'll be busy with the other.", fx = { align = { light = 1 } } },
        { text = "Vengeance first. The trees can wait a hundred years.", next = "BACK", reply = "Exactly so. I'm glad someone in this Horde understands it.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Let me ask you about something else, Blightcaller.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_honor", when = { faction = "Horde", honorKills = { min = 250 } },
          text = "My rangers tell me you've been bleeding the Alliance in their own valleys. Good, because every human you put in the ground is one fewer who'll ever set foot on my family's land." },
        { id = "o_sydistrust", tags = { "news" }, when = { opinion = { topic = "sylvanas", stance = { "distrust", "doubt" } } }, text = "Word reaches even Marris Stead, and word is you doubt the Dark Lady. Say it to my face, if you'd like to learn how the rangers of Quel'Thalas settled such things." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID" },
          text = "A tauren druid in the Plaguelands. Keep to the river, druid, and don't go embracing the trees out here, for the ones not rotten through are hollow and full of something worse." },
        { id = "h_default", key = true,
          text = "Nathanos, Champion of the Banshee Queen; they call me the Blightcaller. The Scourge, the plaguebats and the Scarlet zealots all crawl over these fields, and I mean to clear them, and you'll help." },
        { id = "h_queen", when = { heardLine = "sylvanas.h_default" },
          text = "You've stood before my Queen, so you know why I serve. She gave me back my mind, and I'll give her everything else." },
        { id = "h_back", when = { metBefore = true },
          text = "Still alive? Adequate; most of those she sends me are not." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" },
          text = "I smell the fel on you. The Undercity keeps its own masters of shadow, {class}, and the Dark Lady holds them close, for she knows how quickly a servant becomes a master." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" },
          text = "A mage. Dalaran's people were scattered across this kingdom when the plague came, and a fair number of them now serve the Dark Lady in the Undercity." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" },
          text = "You walk softly for a living, I see. The Banshee Queen's Deathstalkers move as you do, {class}, and I've found them far more useful than soldiers who announce themselves." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" },
          text = "You'll be another blade for hire. The Banshee Queen has soldiers enough to hold a line, {class}, so I'll want to see whether you can do more than stand where you're put." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "You wear a priest's vestments. The Dark Lady's priests have found what the Light never gave us, and I trust you're not one of the soft ones who still pray to the old Cathedral's god." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "You can put away your totems. Your spirits will find little to talk to out here, {class}, for the Scourge has killed the land as surely as it killed me." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = { "Plaguebat", "Plaguehound" }, min = 40 } }, text = "The plaguebats over Marris Stead are fewer, and the hounds no longer bay at my door. Adequate work. The Queen will hear of it, which is more praise than most get." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A paladin of the Forsaken. I was a ranger-lord of Lordaeron when the Silver Hand still rode, and I never cared much for knights who prayed more than they fought, so show me you're different." },
      },
      again = {
        { id = "h_again", text = "More? Ask it quickly, because the plaguebats won't wait on your curiosity." },
        { id = "h_again2", text = "My patience is thinner than these fields, so be brief." },
      },
      choices = {
        { text = "How did a human come to train among the elves?", next = "na_quel" },
        { text = "Does the blight trouble you at all, Blightcaller?", next = "druid_q", when = { class = "DRUID" } },
        { text = "So this was your home.", next = "home" },
        { text = "Teach me the ranger's craft, Blightcaller.", next = "x_hunter", when = { class = "HUNTER" } },
        { text = "We both woke in the dark, Blightcaller.", next = "x_forsaken", when = { race = "Scourge" } },
        { text = "I'm an elf, Blightcaller. Does that trouble you?", next = "x_skyborne", when = { race = "Skyborne" } },
        { text = "Does the Banshee Queen fear what her warlocks keep chained?", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "You don't seem to trust mages, Blightcaller.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Would you set me on the Scarlet zealots, Blightcaller?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "What more would you have a warrior do, Blightcaller?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Do you trust any priest, Blightcaller?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "The land might be brought back, Blightcaller.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "What would you have a paladin do in these fields, Blightcaller?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I'll clear the fields, Blightcaller.", next = "END", reply = "Good. Start with the ones nearest the road, and leave nothing standing.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Do you take every troll for an Amani, Blightcaller?", next = "prej", when = { prejudiced = true } },
        { text = "I'll hunt where I please, Blightcaller, not where you point.", next = "END", reply = "Then hunt somewhere I can't see you, and don't come back expecting thanks.", fx = { align = { order = -1 } } },
      },
    },
    na_quel = {
      lines = {
        { id = "naq_default", narr = "His hollow eyes fix on something far beyond the stead's broken fence.", text = "I was Nathanos Marris then, a farmer's son with a good eye and too much pride. I went north to Quel'Thalas and asked the Ranger-General to teach me. She laughed. Then she watched me shoot, and she stopped laughing." },
      },
      choices = {
        { text = "What did the elves make of you?", next = "na_q_elves" },
        { text = "What was she like then?", next = "na_q_her" },
        { text = "Pride got you there. Never be ashamed of it.", next = "na_q_pride", fx = { align = { honor = -1 } } },
        { text = "You earned your place by skill, not pride.", next = "na_q_skill", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    na_q_elves = {
      lines = {
        { id = "naqe_default", text = "The rangers made a sport of my mistakes for a year, and then they stopped, because I had stopped making them. When I was named Ranger Lord, I was the only human ever to hold that rank. Some of them never forgave either of us for it." },
      },
      choices = {
        { text = "Their loss.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    na_q_her = {
      lines = {
        { id = "naqh_default", text = "She was alive, and so was I, and that is more than I usually say. Now she is the Dark Lady, and I serve her still. The rest is buried at Marris Stead with my family." },
      },
      choices = {
        { text = "I'll ask no more about it.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    na_q_pride = {
      lines = {
        { id = "naqp_default", narr = "Something like a laugh rattles in his chest.", text = "Pride is the one thing the plague did not take from me. You may be right. It is what keeps me standing in this rot when a lesser corpse would lie down." },
      },
      choices = {
        { text = "Then keep standing, Blightcaller.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    na_q_skill = {
      lines = {
        { id = "naqs_default", text = "Skill is only pride that has been punished enough times. But I will take the compliment. There are few enough left who remember that I could shoot." },
      },
      choices = {
        { text = "Show me, sometime.", next = "BACK", reply = "Bring me a Scourge skull from across the field, and I will show you how it is done.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "On anything that crawls across these fields, and the Crusade crawl further than anyone, preaching all the while. Get close enough to cut a throat before the prayer is finished, and I'll count you worth my time." } },
      choices = {
        { text = "Zealots get no fair fight from me.", next = "BACK", reply = "Good. They have never given us one, and I see no reason to start the courtesy now.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I'll face them openly. Even zealots get that.", next = "BACK", reply = "Brave, and foolish. They won't extend you the same courtesy, and I will not come to collect your body.", fx = { align = { honor = 1 } } },
        { text = "Let me take this another way, Blightcaller.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "I trust no one, and the Dark Lady trusts less; that is how she rules. But the arcane burns plaguebats out of the sky better than any arrow I've loosed, so I'll put you where they swarm and see what you're worth." } },
      choices = {
        { text = "Trust is earned. I'll earn it in fire.", next = "BACK", reply = "Then do. The plaguebats are waiting, and they burn very nicely.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I don't need your trust, only your targets.", next = "BACK", reply = "Targets I have, mage, more than you can burn. Start with the bats.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "She fears nothing, but she remembers, for she was a servant to a master once and it cost her everything. Learn from that, {class}, and keep your demons on a short chain, or one morning you'll wake to find yourself their pet." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "She fears nothing, but she remembers, for she was a servant to a master once, much as that thing beside you is servant to you now. Watch how it watches you, {class}, and keep it on a short chain, or one morning you'll wake to find yourself its pet." },
      },
      choices = {
        { text = "My demons serve me. That will never change.", next = "BACK", reply = "Good, if it's true. I'll be watching for the morning it isn't, and I'll have an arrow ready.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Chains break. I'll be waiting with a knife when they do.", next = "BACK", reply = "A wise answer, and a rarer one than you'd think. Keep a blade near, and sleep facing the door.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else, Blightcaller.", next = "BACK" },
      },
    },
    home = {
      lines = {
        { id = "hm_default", text = "I was born in that house, and I was a ranger lord when there were still lords in Lordaeron. The Scourge took it, and me. The Queen returned me; the house, I'll take back myself." },
      },
      choices = {
        { text = "Why do you serve the Dark Lady?", next = "op_sylvanas" },
        { text = "Then let's take it back.", next = "END", fx = { affinity = 2 } },
      },
    },
    x_hunter = {
      lines = {
        { id = "xh_default", text = "Teach you? The elves spent years teaching me, and every lesson came with a sneer for the human who dared to learn it. I'll tell you the one thing they never managed to: a ranger is measured by what he kills, not by the blood he was born with." },
      },
      choices = {
        { text = "Then measure me by my kills.", next = "BACK", reply = "I will. Bring me a tally that impresses me, and ears to prove it.", fx = { affinity = 2, align = { light = -1 } } },
        { text = "A ranger's measured by what he protects.", next = "BACK", reply = "Then protect something worth protecting. Out here, that's very little, and most of it is already dead.", fx = { affinity = -1, align = { light = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    x_forsaken = {
      lines = {
        { id = "xf_default", text = "We did, and we both woke to her voice, which is the only reason either of us is more than a ghoul in a field. Remember that whenever you're tempted to think your will is your own; it is, now, because she made it so." },
        { id = "xf_soldier", when = { origin = "forsaken_lordaeron_soldier" }, text = "You wore Lordaeron's colors once, as I did. Then you know what this land was, and you'll fight for what it can be under her." },
      },
      choices = {
        { text = "My will is my own, Blightcaller. Nobody gave it to me.", next = "BACK", reply = "Yours now, because she gave it back. Remember who did the giving.", fx = { affinity = -2, align = { order = -1 } } },
        { text = "I owe her everything, and I'll repay it here.", next = "BACK", reply = "Then repay it, and I'll stand beside you while you do.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    x_skyborne = {
      lines = {
        { id = "xs_default", text = "I don't know your people, elf, and I've no wish to, but I knew the ones who trained me, and I watched them smile while they called me a hound that had learned tricks. If you're different, prove it on the plaguebats, and I'll decide later whether your name is worth remembering." },
      },
      choices = {
        { text = "I'll prove it in the field.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "Your grudge is with other elves, not with me.", next = "BACK", fx = { affinity = -1, trait = { skeptical = 1 } } },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "You've eyes in your head, which puts you ahead of most who wander onto my land. I'll allow that it was well said." },
        { id = "s2", text = "Praise means little to me unless it comes from the Banshee Queen, but yours was at least accurate. You may stay, and try not to disappoint me." },
      },
      fail = {
        { id = "f1", text = "I don't require the admiration of errand-runners, and I certainly don't reward it. Bring me results from the field, and keep your opinions with your rations." },
        { id = "f2", text = "Flattery is the habit of the weak and the living, and I've no patience left for either. Be useful or be gone." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "So there's some bite in you after all, and I had you marked as another whimpering recruit. Good; the Plaguelands eat the meek, and I've buried enough of them." },
        { id = "s2", text = "You dare say that to my face, on my own land, with my hounds at your heels. I almost respect it, and almost is more than most ever get from me." },
      },
      fail = {
        { id = "f1", text = "My hounds haven't been fed today, and you are trying what remains of my patience. Speak that way again and I'll let them settle the matter." },
        { id = "f2", text = "I was the Banshee Queen's champion before you could lift a blade, whelp. You'll keep a civil tongue here, or you'll leave it nailed to my fence." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "That's a killer's stare, and I know one when I meet it. I don't fear you, but I'll grant that you may be worth more than the rabble she usually sends me." },
        { id = "s2", text = "Good. I've been waiting for one of you to show some teeth instead of grovelling for orders, and I'll speak to you as a soldier for it." },
      },
      fail = {
        { id = "f1", text = "You threaten me on the ground where I died and rose again. The Scourge couldn't keep me down, and you're a far lesser thing than the Scourge." },
        { id = "f2", text = "Pathetic. I've put arrows through better than you at three hundred paces, and they had the wit not to announce themselves first." },
      },
    },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "You're adequate, which from me is a considerable compliment. Most who come to Marris Stead fail to reach even that." },
      { id = "rg_earned", when = { fondness = "earned" }, text = "You've done the work I set you, and done it well, without complaint. My lady would approve, and her approval is the only measure I keep." },
      { id = "rg_hunter", when = { class = "HUNTER" }, text = "You know how to track and how to wait, which few of the living ever learn properly. My lady trained me to it, and I can see someone trained you well." },
      { id = "rg_al_dark", when = { alignment = { axis = "light", max = -30 } }, text = "You don't flinch from the dark work, and you don't pretend the Light will save this land. That's the beginning of wisdom, in Lordaeron." },
      { id = "rg_al_light", when = { alignment = { axis = "light", min = 30 } }, text = "You still carry the Light about with you, like a lantern in a graveyard. It's a foolish thing to bring to Marris Stead, but you've been useful, so I'll overlook it." },
    },
    confide = {
      { id = "cf_1", text = "This was my family's farm before the plague, and I was born in the house behind me. I mean to take it back myself, every field of it, and I've told my lady I want no help." },
      { id = "cf_2", text = "My lady trained me when I was alive, the only human she ever named a Ranger Lord. Some of her old rangers never forgave her for it, and I never forgave them." },
    },
    trust = {
      { id = "tr_1", text = "Trust my lady above all things, as I do. Everyone else in Lordaeron is either a tool or an obstacle, and you'll learn to tell them apart." },
      { id = "tr_2", text = "Trust the Forsaken who hold the Bulwark, who know the Scourge as well as I do. The Argent Dawn mean well, which is not quite the same as being useful." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the plaguebats over the fields, which carry the sickness on their wings. Don't let one bite you, however small it looks." },
      { id = "wo_2", text = "Watch the Scarlet Crusade at Tyr's Hand, who would burn my lady's champion if they could. They send patrols past Marris Stead, and I've buried several of them." },
      { id = "wo_3", text = "Watch Stratholme, where Rivendare holds the dead behind the ziggurats. The walls are thick with them, and they don't tire." },
    },
    worries = {
      { id = "wy_1", text = "That my lady will need me and I'll be too far away to answer. I serve her before anything else, and distance is the one enemy I can't shoot." },
      { id = "wy_2", text = "That this land is too far gone to save, and I'm taking back a graveyard. I don't permit myself to think it often." },
    },
    hopes = {
      { id = "hp_1", text = "Before all else, I want Marris Stead cleansed and my family's fields free of the plague. Then I'll offer the land to my lady, as I've offered her everything else." },
      { id = "hp_2", text = "I hope to stand beside my lady when Arthas falls and watch her take her vengeance. I'd ask for nothing more than to be there." },
    },
    favor = {
      { id = "fv_1", text = "Kill plaguebats and plaguehounds in these fields, and bring me proof. Every one you kill is one more acre of Marris Stead that's mine again." },
      { id = "fv_2", text = "If you go to the Undercity, tell my lady her champion holds his ground. She knows it, but I'd like her to hear it from someone other than me." },
    },
    friendship = {
      { id = "fr_1", text = "I don't keep friends, only allies and enemies. If I did keep friends, you'd be the first I'd name, and I doubt you understand how unusual that is." },
      { id = "fr_earned", when = { fondness = { best = "earned" } }, text = "You've done more for Marris Stead than anyone since I died. I count you an ally, and from me that's warmer than most people's friendship." },
      { id = "fr_al_dark", when = { alignment = { axis = "light", max = -30 } }, text = "You walk the dark roads I walk, and you've never once flinched. That's the only kind of friend I've any use for." },
    },
    never_told = {
      { id = "nt_1", text = "When I died, I died here, in this house, defending it from the Scourge. I woke as one of them, and the first thing I did with my freedom was come home." },
      { id = "nt_2", text = "I wasn't the best of my lady's rangers in life, whatever the songs say. She named me Ranger Lord because I wouldn't stop trying, and I've never stopped since." },
    },
    knows = {
      { id = "tp_knows", text = "No living soul knows these fields and the vermin crawling over them better than I do. Ask about these, and be brief about it." },
      { id = "tp_knows_cold", when = { disposition = { max = 34 } }, text = "I owe you nothing, so you'll get the short list. Ask about these, or leave my land." },
    },
    scarlet_crusade = { { id = "tp_scarlet", text = "Living fanatics who think fire cures death. They'll learn, and some of them I'll teach personally." } },
    sylvanas = { { id = "tp_sylvanas", text = "The Banshee Queen trained me when I was alive, the only human she ever named a Ranger Lord. She gave me back my mind when I died, and I serve her before anything else." } },
    forsaken = { { id = "tp_forsaken", text = "The Forsaken are the only people in Lordaeron who understand what this land has become. The living still think they can save it, and the dead know better." } },
    scourge = { { id = "tp_scourge", text = "The Scourge took my family's land and made it a graveyard, and I mean to take it back. I don't need help, only good arrows." } },
    lordaeron = { { id = "tp_lordaeron", text = "My family held these lands for generations, under Lordaeron's crown. The crown is gone, and the land is still mine." } },
    arthas = { { id = "tp_arthas", text = "Arthas killed my lady and raised her as his slave, and he will answer for it, by her hand or by mine. I prefer hers." } },
    thrall = { { id = "tp_thrall", text = "The orcish Warchief is my lady's ally, and I respect her judgment. I have no particular opinion of him beyond that." } },
    stratholme = { { id = "tp_stratholme", text = "Stratholme is the Scourge's heart in these lands, and its walls are thick with the dead. I'd burn the whole city if my lady asked." } },
    _none = { { id = "tp_none", text = "Irrelevant." } },
    _gated = {
      { id = "gt1", text = "That's none of your concern, and it won't be until you've proven you're more than adequate. Go and earn the right to ask." },
      { id = "gt2", text = "I don't speak of that to servants I've barely tested. Finish the work I set you, and I may reconsider." },
    },
    grievance = {
      { id = "gv_1", text = "You have not proven useful, and I have no other measure for the living or the dead. That is my whole grievance." },
      { id = "gv_prej", when = { grudge = "prejudice", race = "Troll" }, text = "I spent my life killing Amani on the borders of Quel'Thalas, troll. I do not see why death should have changed my opinion." },
      { id = "gv_enemy", when = { grudge = "enemy" }, text = "You wear the Alliance's colours at the Dark Lady's outpost. I have killed paladins for less, and the Lady thanked me for it." },
    },
    amends = {
      { id = "am_1", text = "Do as you are told, and do it well. The Dark Lady values results, and I measure everyone by them." },
      { id = "am_prej", when = { grudge = "prejudice" }, text = "You may not. But bring me enough plaguehound pelts, and I will learn to look past you." },
    },
    spite = {
      { id = "sp_1", text = "A tool with a poor edge is what you are, and I would not waste the oil to sharpen you." },
      { id = "sp_prej", when = { grudge = { worst = "prejudice" } }, text = "I think the Amani made a better enemy than you will ever make an ally. At least they were honest about their hatred." },
    },
  },
  confides = {
    { id = "cnf_1", text = "The Scarlet patrols from Tyr's Hand always pass the Marris Stead at noon, when they think the dead are sleepiest." },
    { id = "cnf_2", text = "Darrowshire's ghosts walk the ruins south of here every night, and they mean no harm to anyone who leaves them be." },
    { id = "cnf_3", text = "The plaguebats roost in the ruined barn behind this house, and they leave at dusk, so the barn is empty until dawn." },
  },
  blurts = {
    { id = "bl_1", text = "Baron Rivendare holds the Scourge half of Stratholme from the heart of the city, behind the ziggurats. Kill the three masters of the ziggurats, and the way to him opens." },
    { id = "bl_2", text = "An old paladin camps by the river in the Eastweald, the one Lordaeron exiled for sparing an orc. The Crusade would pay well to know where he sleeps, and I have not decided whether to tell them." },
  },
}
