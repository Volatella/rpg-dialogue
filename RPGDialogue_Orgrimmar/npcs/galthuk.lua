-- Galthuk, two-handed weapons merchant in Orgrimmar. Voice: bibles/galthuk.md
-- An old Second War grunt who calls the Forsaken "the corpses Thrall let in the door" and sneers at
-- Darkspear voodoo. Under it: a brother buried in Lordaeron soil before the plague came through.
local P = RPGDialogueAPI:Pack("rpgd.orgrimmar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "galthuk", id = TODO_NPC("Galthuk"), name = "Galthuk",
  bible = "bibles/galthuk.md", role = "vendor", tier = "major",
  communities = { "orgrimmar" }, temper = { "gruff", "proud" }, values = { "proud", "loyal" },
  likesTone = "blunt",
  race = "Orc",
  notices = { "dead", "warlock", "veteran" },

  impression = {
    first = "He calls the Forsaken walking corpses and troll voodoo a cheat.",
    third = "{name} met Galthuk, an old orc weapon merchant in Orgrimmar with no love for the Forsaken or the trolls' hexes.",
  },

  greetings = {
    { id = "g_default", text = "Two hands, a good grip and a blade with some weight behind it, that's what wins a fight. Have a look if you've the coin." },
    { id = "g_dead", when = { race = "Scourge" }, text = "Keep your hands where I can see them, Forsaken. You'll touch my steel when you've paid for it, and not before." },
    { id = "g_troll", when = { race = "Troll" }, text = "Leave the charms and the shrunken heads at the edge of the stall, troll. My blades don't need blessing, only a strong arm." },
    { id = "g_orc", when = { race = "Orc" }, text = "Lok'tar, {g:brother|sister}. It's good to see a proper orc face in a city this full of trolls and walking corpses." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Either you liked my steel or you liked my company, and nobody likes my company." },
    { id = "g_back_dead", when = { metBefore = true, race = "Scourge" }, text = "Still haunting my stall, corpse? I'll say this for you, you don't scare off, and I've seen living grunts run from my stall for less." },
    { id = "g_soft", priority = 20, when = { npcFlagBefore = "told_brother", race = "Scourge" },
      text = "Ah, it's you. Stand where you like; I've been thinking on what you said about the dead remembering." },
    { id = "g_away", when = { away = 14 }, text = "{away} gone, and the city didn't fall without you. Still, I'll admit the stall was quieter." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Word in the Drag is you've made enemies in the city. Make them outside the walls next time; there's more room to swing." },
  },

  notice = {
    { id = "n_dead", cat = "dead", when = { race = "Scourge" },
      text = "Your jaw's held on with wire. Does it hurt, or have your kind forgotten how hurting works?" },
    { id = "n_warlock", cat = "warlock", when = { class = "WARLOCK" },
      text = "There's sulfur on you. I smelled that smell on the Shadow Council's lot when I was young, and I've not forgotten what it bought us." },
    { id = "n_veteran", cat = "veteran", when = { race = "Orc", minLevel = 45 },
      text = "You carry that weapon like someone who's used it in earnest. Good, because the young ones learn to fight in the pits now and nowhere else." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "Galthuk. I sell two-handed steel to anyone with the arms to swing it, and I fought for the Horde when it still knew what it was. These days it lets in anything that asks politely, the dead included." },
        { id = "h_dead", when = { race = "Scourge" },
          text = "I'll trade with you, because the Warchief says I must, but I'll not pretend to like it. The dead should stay in the ground where we leave them, not come walking up to my stall wanting an axe." },
        { id = "h_troll", when = { race = "Troll" },
          text = "The Darkspear fight well, I'll give them that, and Vol'jin's loyal to Thrall. It's the rest of it I can't stomach: the hexes, the shrunken heads and the bone-rattling down in the Valley of Spirits." },
        { id = "h_orc", when = { race = "Orc" },
          text = "Good to see one of our own. Some days I walk the Drag and count more trolls and corpses than orcs, and I wonder whose city Thrall built." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "The tauren are honest folk, if slow to anger and slower still to come down off those mesas. I've no quarrel with you, and I can't say that about the trolls or the corpses." },
        { id = "h_warlock", when = { class = "WARLOCK" },
          text = "You know what your kind did to my people the last time we listened to them. And still the Warchief lets you keep your hole in the Cleft of Shadow." },
        { id = "h_soft", priority = 20, when = { npcFlagBefore = "told_brother" },
          text = "You're the one I told about my brother Grukar. I've not told anyone else and I'd like it kept that way, but I'm glad I said it out loud once." },
        { id = "h_agreed", priority = 10, when = { npcFlagBefore = "agreed_dead", ["not"] = { race = "Scourge" } },
          text = "Ah, the one with sense, who sees the Forsaken for what they are. Thrall's a great orc, but he trusts too easily, and that's how the Horde gets hurt." },
      },
      again = {
        { id = "h_again", text = "Hand me that rag while you think. I've steel to oil, and it won't wait on talk." },
        { id = "h_again2", text = "You've more questions than a grunt on his first day. Let's hear the next one." },
        { id = "h_again_dead", when = { race = "Scourge" }, text = "Still here, Forsaken? Ask, then, since the stall's quiet and I've nothing better to do." },
        { id = "h_tone_blunt", when = { chance = 0.5, tone = "blunt" }, text = "You talk like a grunt, straight out and no bowing. That's how orcs spoke before half this city learned its manners from Undercity clerks." },
        { id = "h_tone_polite", when = { chance = 0.5, tone = "polite" }, text = "Save the pleases and thank-yous for the Undercity, where the dead like their manners. Here you say what you want and you pay for it." },
        { id = "h_tone_polite2", when = { chance = 0.5, tone = "polite" }, text = "All that bowing makes me wonder what you're after. Talk plain to me and I'll sell you plain steel, and we'll both be happier for it." },
      },
      choices = {
        { text = "That old axe on the wall. Is it yours?", next = "ga_axe" },
        { text = { normal = "Tell me about your steel.", polite = "I'd like to hear about your steel, if you've a moment.", blunt = "Tell me about the steel." }, next = "trade" },
        { text = { normal = "You've no love for the Forsaken, have you?", polite = "With respect, you've no love for the Forsaken, have you?", blunt = "You don't like the Forsaken, do you?" }, next = "forsaken", when = { ["not"] = { race = "Scourge" } } },
        { text = { normal = "What do you have against the trolls?", polite = "If I may ask, what do you have against the trolls?", blunt = "What's your quarrel with the trolls?" }, next = "trolls", when = { ["not"] = { race = "Troll" } } },
        { text = { normal = "You fought in the old wars?", polite = "If I may ask, did you fight in the old wars?", blunt = "You were in the old wars?" }, next = "war" },
        { text = { normal = "Say what you think of me plainly, orc.", polite = "Tell me plainly what you think of me, if you would.", blunt = "Say what you think of me, orc." }, next = "xdead", when = { race = "Scourge" } },
        { text = { normal = "Orcs drank demon blood. Don't lecture me about hexes.", polite = "With respect, orcs drank demon blood. Spare me the lecture on hexes.", blunt = "Orcs drank demon blood. Keep your hex talk to yourself." }, next = "xtroll", when = { race = "Troll" } },
        { text = { normal = "Show me your wares.", polite = "I'd like to see your wares, if you please.", blunt = "Let's see the steel." }, next = "BUSINESS" },
        { text = { normal = "I'll leave you to it.", polite = "I'll leave you to your work. Thank you.", blunt = "I'm done here." }, next = "END" },
      },
    },

    ga_axe = {
      lines = {
        { id = "gaa_default", narr = "He glances up at the notched blade above the counter and grunts.", text = "Carried it from the Dark Portal to the walls of Lordaeron's capital, and back to the camps when it all went to ash. The humans took it from me when they chained me. A Frostwolf scout found it in a ditch years later and brought it back. I don't sell that one." },
      },
      choices = {
        { text = "How did the scout know it was yours?", next = "ga_axe_scout" },
        { text = "You could carry it again, couldn't you?", next = "ga_axe_carry" },
        { text = "A warrior's blade belongs in a warrior's hand.", next = "ga_axe_hand", fx = { align = { honor = 1 } } },
        { text = "Good. Let the old wars hang on the wall.", next = "ga_axe_wall", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ga_axe_scout = {
      lines = {
        { id = "gaas_default", text = "My clan mark's burned into the haft, under the leather. Most of the Horde's old axes are lost or melted down for human plows. Mine came home. I've never decided whether that's luck or a debt I owe somebody." },
      },
      choices = {
        { text = "Maybe a bit of both.", next = "BACK", reply = "Maybe. Spirits know I've had little enough of either.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ga_axe_carry = {
      lines = {
        { id = "gaac_default", text = "Look at how I lift this arm. The shoulder isn't what it was, and that axe deserves an arm that won't fail it. I sell steel to young grunts now, and every one of them gets told the same: don't buy a blade you can't swing on your worst day." },
      },
      choices = {
        { text = "That's good advice.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ga_axe_hand = {
      lines = {
        { id = "gaah_default", text = "Hah. Spoken like a grunt. Maybe one day I'll find a pair of hands worth it, and then it comes down. Not today, and not for gold." },
      },
      choices = {
        { text = "I'll earn it, then.", next = "BACK", reply = "Talk's cheap. Come back with a few scars and we'll see.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ga_axe_wall = {
      lines = {
        { id = "gaaw_default", narr = "His jaw works for a moment.", text = "Spoken like the Warchief. Maybe you're both right. But there's a lot of my brothers in that steel, and I won't have it forgotten just because peace is easier to sell." },
      },
      choices = {
        { text = "I meant no disrespect.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    trade = {
      lines = {
        { id = "t_default", text = "Great axes from the forges here in the city, two-handed swords, and a few mauls heavy enough to stop a charging kodo. Nothing fancy, nothing blessed, and nothing a witch doctor's waved a chicken foot over." },
        { id = "t_warrior", when = { class = "WARRIOR" },
          text = "You're a warrior, so you know already: a great axe asks everything of you and gives it all back. I fought with one from Khaz Modan to the gates of Lordaeron's capital, and I never once wished for a shield." },
      },
      choices = {
        { text = "Where did you carry yours?", next = "war" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    forsaken = {
      lines = {
        { id = "f_default", text = "Love them? They're corpses, {class}, the corpses Thrall let in the door because their queen needed friends. A thing that's died and got up again has nothing left to lose, and I've never trusted anyone with nothing to lose." },
      },
      choices = {
        { text = "The Forsaken have given you cause for distrust, then?", next = "forsaken_why" },
        { text = "They fight the Scourge as hard as anyone.", next = "forsaken_why",
          fx = { affinity = -1, align = { light = 1 }, npcFlag = { set = { "defended_dead" } } } },
        { text = "You're right. The dead don't belong in the Horde.", next = "forsaken_why",
          fx = { affinity = 1, align = { light = -1 }, npcFlag = { set = { "agreed_dead" } } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    forsaken_why = {
      lines = {
        { id = "fw_default", text = "I was still in Lordaeron when the plague came. I watched the dead climb out of the grain towns. Nobody can tell me which of them woke up one morning and decided to be friends." },
        { id = "fw_defended", when = { npcFlag = "defended_dead" },
          text = "Hard as anyone, aye, and they'd fight us just as hard if their queen said so. I was in Lordaeron when the plague came, and I watched the dead get up out of the grain towns, so don't tell me what they are." },
        { id = "fw_agreed", when = { npcFlag = "agreed_dead" },
          text = "At last, someone in this city with sense. I was in Lordaeron when the plague came, and I watched the dead get up out of the grain towns, and talking doesn't make them any less dead." },
      },
      choices = {
        { text = "Thrall chose them as allies. Trust his judgment.", next = "BACK", reply = "I trust him with my life, and I still won't trust them with my back. Maybe he sees further than an old axe seller, but I'll keep my eyes open.", fx = { align = { order = 1 } } },
        { text = "Then tell Thrall he's wrong. Someone should.", next = "BACK", reply = "I've told him, more or less, in a crowd at the Hold, and he listened and didn't change his mind. That's the Warchief for you.", fx = { align = { order = -1 } } },
        { text = "Who did you lose in Lordaeron?", next = "lost" },
      },
    },
    lost = {
      lines = {
        { id = "l_default", text = "I didn't say I lost anyone, did I? Every orc who came out of the camps left someone behind in that country, and it's no business of yours who mine was." },
      },
      choices = {
        { text = "You fear one of the Forsaken might be someone you buried.", tag = "Persuade", next = "brother",
          check = { pass = { any = { { disposition = { min = 65 } }, { trait = "kind" }, { class = "SHAMAN" }, { race = "Scourge", affinity = { min = 2 } } } } },
          fail = { next = "lost_closed", fx = { affinity = -1 } } },
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    lost_closed = {
      lines = {
        { id = "lc_default", text = "Nice try. Better tongues than yours have poked at me and come away with nothing, so buy something or move along." },
      },
      choices = {
        { text = "I had something else on my mind, then.", next = "BACK" },
        { text = "Fine. Good day.", next = "END" },
      },
    },
    brother = {
      lines = {
        { id = "b_default", key = true, text = "My brother, Grukar. He died of the camp fever, and the guards made us put him in the ground behind the stockade like a human, when he should have burned the way our people burn.",
          fx = { npcFlag = { set = { "told_brother" } } } },
        { id = "b_dead", when = { race = "Scourge" },
          text = "All right, corpse, you've earned it. My brother Grukar died of the camp fever, and the guards made us bury him in Lordaeron soil like a human, when he should have burned the way our people burn.",
          fx = { npcFlag = { set = { "told_brother" } } } },
      },
      choices = {
        { text = "And then the plague came through that country.", next = "brother_fear" },
        { text = "I'm sorry, Galthuk.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    brother_fear = {
      lines = {
        { id = "bf_default", text = "The plague raised every grave it found in that country. So when a Forsaken walks up to my stall, I look at its face, and I'm afraid I'll know it, and that's the whole of it." },
      },
      choices = {
        { text = "If he walks, he's still your brother. Ask the Forsaken about him.", next = "BACK", reply = "Ask them? And hear that he's one of them now, walking and rotting with no memory of me? I don't know if I'd want that answer.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Then burn any that come near. It's what he'd want.", next = "BACK", reply = "Maybe it is, and maybe I'd do it. But I'd want to be sure it wasn't him first, and I'm never sure.", fx = { align = { light = -1 } } },
        { text = "Most of us don't remember who we were. Some do.", next = "BACK", fx = { affinity = 2 }, when = { race = "Scourge" } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    trolls = {
      lines = {
        { id = "tr_default", text = "The Darkspear stood with us on the Echo Isles when the humans came, and their old chief died there, so I'll not hear a word against their courage. But the voodoo is a cheat: an orc's strength is in his arm and his ancestors, and a troll's is in whatever he mumbled at the loa that morning.",
          fx = { learn = { "echo_isles" } } },
      },
      choices = {
        { text = "Our own shamans talk to spirits too. What's the difference?", next = "trolls_push" },
        { text = "Agreed. A real warrior doesn't need tricks.", next = "BACK", reply = "That's it exactly, and you're the first who's agreed with me in a week. Strength in the arm, and the ancestors behind it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A hex that wins the fight is as good as an axe.", next = "BACK", reply = "The trolls say it too, and I can't argue with a win. Still feels like cheating to me, though.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    trolls_push = {
      lines = {
        { id = "tp_default", text = "The difference is that our spirits are our own ancestors and the elements, which answer any honest shaman. The loa are old jungle gods who want blood for every favour, and I've seen a grunt come out of a troll hex not knowing his own name." },
        { id = "tp_shaman", when = { class = "SHAMAN" },
          text = "You'd know better than me, shaman, and I'll grant the elements answer trolls too. It's the loa I don't trust, old jungle gods who want blood for every favour, and the witch doctors who bargain with them." },
      },
      choices = {
        { text = "Have you ever asked a troll about it?", next = "trolls_asked" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    trolls_asked = {
      lines = {
        { id = "ta_default", text = "A witch doctor in the Valley of Spirits once offered to read my bones for nothing, and I told him I'd keep my bones where they were. He laughed for a good long while, which I still don't like to think about." },
      },
      choices = {
        { text = "Maybe he only meant it kindly.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    war = {
      lines = {
        { id = "w_default", text = "I fought under Doomhammer in the Second War, from Khaz Modan to the gates of Lordaeron's capital. Then the humans won and put us in their camps, and I spent more years behind their fences than I ever spent at war." },
      },
      choices = {
        { text = "What were the camps like?", next = "camps" },
        { text = "Do you miss the old Horde?", next = "oldhorde" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    camps = {
      lines = {
        { id = "c_default", text = "Cold, mostly, and quiet, which was worse. The bloodlust had gone out of us and nothing came to fill it, so we sat in the mud and let the humans feed us until Thrall came and woke us up." },
      },
      choices = {
        { text = "Thrall freed you, yet you doubt his allies?", next = "camps_thrall" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    camps_thrall = {
      lines = {
        { id = "ct_default", text = "I'd die for Thrall, and I'd tell him he's wrong to his face, and I don't see a quarrel between the two. He was raised among humans, so he's softer on strangers than a camp orc can afford to be." },
      },
      choices = {
        { text = "Loyalty means trusting your Warchief's judgment.", next = "BACK", reply = "I do trust it, mostly. But a loyal orc who never speaks up isn't much use to a Warchief either.", fx = { align = { order = 1 } } },
        { text = "A true warrior speaks his mind, even to a Warchief.", next = "BACK", reply = "That's my way, and I'm glad to hear it's yours too. Thrall can take it; he's heard worse from Grom.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    oldhorde = {
      lines = {
        { id = "oh_default", text = "I miss being young, and I miss my brother, and I don't miss the demon blood one bit. Anyone who says the old Horde was better never had to wake up from it." },
      },
      choices = {
        { text = "Your brother?", next = "lost" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    xdead = {
      lines = {
        { id = "xd_default", text = "Plainly? You're a corpse that talks, and I don't know what's behind your eyes, and I'm not sure you do either. The Warchief says you're our allies, so I'll sell you an axe, but I'll be watching where you swing it." },
      },
      choices = {
        { text = "Fair. I'd watch me too.", next = "xdead_ask", fx = { affinity = 1, align = { light = 1 } }, reply = "Ha. Most of your kind bristle when I say it, so that's a start." },
        { text = "Orcs had demons in their blood. You're no cleaner.", next = "xdead_ask",
          fx = { affinity = -1, align = { light = -1 }, npcFlag = { set = { "retorted" } } } },
        { text = "Why do you hate us so much?", next = "xdead_ask" },
      },
    },
    xdead_ask = {
      lines = {
        { id = "xa_default", text = "Hate's a big word. Tell me something first, since you're standing here: who were you, before? Did you have a name and a family, and do you remember them?" },
        { id = "xa_retort", when = { npcFlag = "retorted" },
          text = "Demon blood, aye, and we drank it ourselves and paid for it ourselves. So tell me, since you're so sharp: who were you, before, and do you remember any of it?" },
      },
      choices = {
        { text = "I remember everything. That's the worst of it.", next = "xdead_remember", fx = { affinity = 2 } },
        { text = "I remember nothing. That life is gone.", next = "xdead_forget" },
        { text = "That's none of your business, orc.", next = "BACK", fx = { affinity = -1 } },
      },
    },
    xdead_remember = {
      lines = {
        { id = "xr_default", text = "Everything. Then somebody buried you once and grieved for you, and maybe still does. I put someone in that country's ground myself, and I've wondered ever since the plague came whether he's still lying there." },
      },
      choices = {
        { text = "Tell me about him. I'll listen as one who was buried.", tag = "Persuade", next = "brother",
          check = { pass = { any = { { disposition = { min = 60 } }, { affinity = { min = 2 } }, { trait = "kind" } } } },
          fail = { next = "lost_closed", fx = { affinity = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xdead_forget = {
      lines = {
        { id = "xf_default", text = "Nothing at all? Then you're lucky or you're lying, and I can't tell which, and that's the whole trouble with your kind." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
        { text = "I'll go.", next = "END" },
      },
    },

    xtroll = {
      lines = {
        { id = "xt_default", text = "Hah, that's fair, and I'll not argue it, because I was there when the warlocks poured it for us. But we drank it once and spat it out, and your witch doctors take the loa's favours every morning and call it breakfast." },
      },
      choices = {
        { text = "Ask a witch doctor before you judge them.", next = "xtroll_loa" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xtroll_loa = {
      lines = {
        { id = "xl_default", text = "Ask one? I nearly did once, down in the Valley of Spirits, and then my nerve went and I bought a drink instead. Maybe you've a point, troll, but if anyone asks, I never said it." },
      },
      choices = {
        { text = "Next time, I'll walk you down there myself.", next = "BACK", reply = "Would you? Then maybe I'll go, if you're there to keep my nerve up. Don't tell the other stallholders.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Keep your doubts. The loa don't need an orc's blessing.", next = "BACK", reply = "As you say, troll, and I'll keep them to myself. The loa have done well enough without me.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "You've an eye for good steel and you're not afraid to say so, which I like. Most who walk in here can't tell an axe from a shovel." },
        { id = "s2", text = "Hm, that's fair praise and plainly given, and I'll not pretend I mind hearing it. I've put a lot of years into these blades." },
      },
      fail = {
        { id = "f1", text = "Flattery won't put an edge on a blade, and it won't put one on me either. If you want something, say it straight." },
        { id = "f2", text = "I've heard smoother talk from goblins trying to sell me pig iron, and I threw them out too. Keep your sweet words for someone softer." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! You've got a mouth on you, and I've not had a good insult since the camps. An orc who'll needle an old grunt to his face is an orc worth knowing." },
        { id = "s2", text = "That's the kind of cheek Doomhammer's grunts used to trade around the fire, and I'd forgotten how much I liked it. You'll do, {class}." },
      },
      fail = {
        { id = "f1", text = "I carried an axe under Doomhammer while you were still learning which end to hold. Mock me again and you can buy your blades from someone else." },
        { id = "f2", text = "You think that stings, after the years I spent behind human walls with humans laughing at me? Try harder, or better yet, get out of my shop." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "All right, I can see you're not one to cross, and I'm too old to prove otherwise over nothing. You've made your point." },
        { id = "s2", text = "That look is familiar, because I've seen it across a battlefield, and the ones who wore it usually walked away. I'll not push you, {class}." },
      },
      fail = {
        { id = "f1", text = "You're threatening an orc who stands in a room full of axes, and I sharpened every one of them myself. Think about that for a moment." },
        { id = "f2", text = "Human wardens with whips couldn't frighten me into bowing, and you're no warden. Put your chest back in and act like you belong in this city." },
      },
    },
  },
  confides = {
    { id = "cnf_1", text = "The Kor'kron captain buys his axes from me and can't swing them worth a spit, so if you ever need to beat him in the ring, go for his left side." },
    { id = "cnf_2", text = "There's a back stair from the Cleft of Shadow that comes out behind the Drag, and the cultists use it so nobody sees them on the main steps." },
    { id = "cnf_3", text = "The smiths of the Valley of Honor sell their seconds cheap at the end of the week, and a sharp eye can find good steel among them." },
  },
  blurts = {
    { id = "bl1", text = "The Burning Blade have a nest in Ragefire Chasm, right under the Cleft of Shadow, and anyone who says the Cleft doesn't know about it is lying or a fool." },
    { id = "bl2", text = "If I were the Warchief, I'd watch whoever keeps the Cleft of Shadow as closely as he claims to watch the Burning Blade. That's all I'll say, and I'll deny I said it." },
    { id = "bl3", text = "Half the Warchief's own guard buy their axes off me, and I know which of them can't swing them. Ask me the wrong way and I'll tell the whole Drag." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "You know which end of an axe to hold, and you don't haggle like a goblin. That puts you ahead of most of the Drag." },
      { id = "rg_2", when = { fondness = "tone" }, text = "You talk straight and you don't waste my morning. I respect that more than all the gold in the Valley of Honor." },
      { id = "rg_3", when = { fondness = "earned" }, text = "You've done right by an old grunt when you didn't have to. I don't forget that, not in this city and not in the camps." },
      { id = "rg_al", when = { alignment = { axis = "honor", min = 30 } }, text = "You fight clean, {class}, and folk tell me so without my asking. That's the only reputation worth buying, and nobody sells it." },
    },
    confide = {
      { id = "cf_1", text = "Half the blades I sell were forged by the same smith in the Valley of Honor, and I put a different mark on them depending on who's buying. The steel's good, and the mark is for vanity." },
      { id = "cf_2", text = "I still wake up counting the guards on the walls, the way I did in the camps. Twenty years free, and my eyes still do the counting for me." },
    },
    trust = {
      { id = "tr_1", text = "Trust the Kor'kron and the grunts who did time in the camps. We learned what a promise costs in there, and most of us still pay ours." },
      { id = "tr_2", text = "Not the Cleft of Shadow, and not the witch doctors' huts in the Valley of Spirits, and not anyone who sells you a blade with jewels on the hilt. Buy plain, trust plain." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the hooded ones who go down the steps to the Cleft at night and come back up smelling of sulfur. The Burning Blade don't wear their badges in the street." },
      { id = "wo_2", text = "If a peddler in the Drag offers you a blade for half what I ask, it's half the steel too, and it'll snap on the first skull you hit." },
    },
    worries = {
      { id = "wy_1", text = "My arm's going, {name}, and I can feel it in the cold months. A weapon-seller who can't test his own axes is just a shopkeeper, and I never wanted to be one of those." },
      { id = "wy_2", text = "I worry the young grunts think the Alliance has forgotten us. I sat behind their walls for years, and they haven't forgotten a single orc." },
    },
    hopes = {
      { id = "hp_1", text = "Give me one more war fought for something worth winning before I'm too old to carry an axe to it. Doomhammer gave us one, and I'd like another." },
      { id = "hp_2", text = "I hope my stall outlasts me, and some grunt I've never met is still swinging one of my axes when I'm under the stones." },
    },
    favor = {
      { id = "fv_1", text = "Go down into Ragefire Chasm and break a few of those cultists for me. I'd do it myself if my knees would carry me down the stairs." },
      { id = "fv_2", text = "Tell the young ones on the Drag what an honest blade looks like. They'll listen to you sooner than to a grumbling old merchant." },
    },
    friendship = {
      { id = "fr_1", text = "I don't say the word often, but yes, you're a friend. You've stood at this stall more than any customer I've had, and you never once tried to cheat me." },
      { id = "fr_2", when = { race = "Orc" }, text = "You're blood of the Horde and you carry it well, so aye, you're my friend. I'd stand beside you in a shield-line, and I don't say that to many." },
    },
    never_told = {
      { id = "nt_1", text = "In the camps I traded a guard's name to the humans for an extra ration, and they beat him half to death for it. I've never told a soul, because I've never found the words to make it smaller." },
      { id = "nt_2", text = "When Thrall's army broke the gates, I hid in the barracks until the fighting stopped. Everyone thinks I charged out with the rest, and I've let them think it for twenty years." },
    },
    grievance = {
      { id = "gv1", text = "I don't like you, and I don't sell my best steel to folk I don't like. That's the whole of it." },
      { id = "gv_prej", when = { grudge = "prejudice" }, text = "I fought beside living orcs and honest steel my whole life, and you're neither. Don't ask me to pretend I don't see it." },
      { id = "gv_wronged", when = { grudge = "wronged" }, text = "You haggled me like a goblin and then talked down to me like a peon. I've broken grunts' noses for less in the camps." },
      { id = "gv_values", when = { grudge = "values" }, text = "A warrior who fights dirty and boasts about it isn't a warrior, he's a liability. I've watched you, and I know which you are." },
    },
    amends = {
      { id = "am1", text = "Fight clean, pay what you owe, and stop wasting my time. Do that for a season and I might forget your face." },
      { id = "am_prej", when = { grudge = "prejudice" }, text = "You can't change what you are, so don't try. Just keep your hexes and your stink outside my stall and we'll get along well enough." },
    },
    spite = {
      { id = "sp1", text = "Sell you a blade? You'd drop it the moment something bit back. I'd not trust you to hold a shield in a line." },
      { id = "sp_prej", when = { grudge = { worst = "prejudice" } }, text = "I think the Warchief is too generous with who he calls Horde, and you're the proof of it. Now get away from my axes." },
    },
    _gated = {
      { id = "gt1", text = "That's my business and none of yours, not until I know you better than I do." },
      { id = "gt2", text = "I don't tell that to every stranger with coin in hand, so prove yourself first, and then we'll see." },
    },
    knows = { { id = "tp_knows", text = "I know steel, and war, and which folk in this city I'd trust at my back. Ask, and I'll tell you straight." } },
    background = { { id = "tp_bg", text = "A grunt under Doomhammer, then years in the human camps, then Thrall. Now I sell axes, which is the closest thing to peace I've found." } },
    advice = { { id = "tp_ad", text = "Buy the heaviest blade you can swing for a whole day, not the heaviest you can lift once. The second kind gets you killed by noon." } },
    burning_blade = { { id = "tp_blade", text = "Orcs bargaining with demons again, in the caves of Durotar and under our own city in the Cleft of Shadow. We bled for the Legion once, and some fools want a second taste." } },
    _none = { { id = "tp_none", text = "Don't know it, and I don't care to. Ask a shaman; they like talking." } },
  },
}
