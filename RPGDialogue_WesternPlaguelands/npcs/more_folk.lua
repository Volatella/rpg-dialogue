-- More of Caer Darrow's ghosts: Artist Renfray, who painted the Fordrings; Rory the fisherman, who knows
-- he is dead; Joseph Dirte, who still hauls the Barovs' refuse; and Baker Masterson, who still bakes.
-- Most are seen only with the Spectral Essence. Voices: bibles/more_folk.md
local P = RPGDialogueAPI:Pack("rpgd.westernplaguelands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Artist Renfray: ghost painter of Caer Darrow, friend of the Fordrings, who hid "Of Love and Family".
P:NPC {
  key = "renfray", id = TODO_NPC("Artist Renfray"), name = "Artist Renfray",
  bible = "bibles/more_folk.md", role = "questgiver", tier = "quest",
  communities = { "caer_darrow" }, temper = { "gentle", "weary" }, values = { "beauty", "memory", "loyal" },
  notices = { "paladin", "lore" },

  impression = {
    first = "Remembering what the other spirits have forgotten seems to be her curse.",
    third = "{name} met Artist Renfray, the ghost of the painter who made the Fordring family's portrait at Caer Darrow.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You've come back, and I remember you. The others never remember a face, but yours is one I'm glad to keep." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've come back. I remember you, though I wish I didn't, because some memories are a burden I'd rather not carry." },
    { id = "g_default", text = "You can see me? Then you've come a long way, and through a great deal of darkness." },
    { id = "g_back", when = { metBefore = true }, text = "You've come back. The others never remember a face, but I do." },
    { id = "g_painting", when = { questActive = TODO_QUEST("Of Love and Family") }, text = "The Scarlet Bastion, behind the painting of our twin moons. Chip gently; it is my master work underneath." },
    { id = "g_paladin", when = { class = "PALADIN" }, text = "For a moment, paladin, I thought Tirion had come at last. Forgive a ghost her hopes." },
  },

  notice = {
    { id = "n_paladin", cat = "paladin", when = { class = "PALADIN" },
      text = "You carry yourself as Tirion did, before they took the Silver Hand from him. I'd have painted you in the morning light." },
    { id = "n_lore", cat = "lore", when = { questDone = TODO_QUEST("Of Love and Family") },
      text = "He has it back, doesn't he? I can feel it, somehow, the way you feel a window open in another room." },
    { id = "n_hand", cat = "lore", when = { origin = { "human_paladin_squire", "forsaken_unsworn_squire", "forsaken_risen_knight" } },
      text = "You wear the old Order's bearing, and I think you once carried a squire's lantern. I painted a great many squires, and they all stood the way you do." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I was Renfray, the artist, when this island had people on it who wanted their portraits painted. Many of the spirits here are cursed to relive their last happy memory, but I am one of the few who remembers all of it." },
        { id = "h_sent", tags = { "news" }, when = { questActive = TODO_QUEST("Of Love and Family") },
          text = "Tirion sent you? Tirion, my old friend, is that you, come to save us? No, of course not, but you've come from him, and that is nearly as good." },
        { id = "h_done", tags = { "news" }, when = { questDone = TODO_QUEST("Of Love and Family") },
          text = "You found it, and you brought it to him. Perhaps this was the thing that kept me here, and perhaps I'll be free of it soon." },
      },
      again = {
        { id = "h_again", text = "I have nothing but time, and a great deal of it is memory." },
        { id = "h_again2", text = "It's good to be asked something." },
        { id = "h_again3", text = "So few of the living come here that I've begun to ration my own stories." },
      },
      choices = {
        { text = "What happened to Caer Darrow?", next = "darrow" },
        { text = "Tell me about the Fordrings' portrait.", next = "portrait" },
        { text = "You knew Tirion Fordring?", next = "tirion" },
        { text = "Why do you remember, when the others don't?", next = "curse" },
        { text = "Tell me about the other spirits here.", next = "spirits" },
        { text = "I'd have liked to see your studio.", next = "studio" },
        { text = "I've stood in the Scarlet Bastion.", next = "bastion", when = { deed = "dungeon:Stratholme" } },
        { text = "I serve the Light, as Tirion did.", next = "light", when = { class = { "PALADIN", "PRIEST" } } },
        { text = "Rest easy, Renfray.", next = "END" },
      },
    },

    darrow = {
      lines = {
        { id = "da_default", text = "A plague came up out of Scholomance, out of the Barovs' own cellars, and ate the town alive from the inside. It wasn't the Scourge; there was no Scourge yet, only men in robes beneath the Barov house and a sickness no priest could touch." },
      },
      choices = {
        { text = "The Barovs allowed this?", next = "darrow_barov" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    darrow_barov = {
      lines = {
        { id = "db_default", text = "They sold their island to the Cult of the Damned for a promise, and the Cult kept its promise in its own way. Alexei Barov gave the order, and his children inherited the ruin." },
      },
      choices = {
        { text = "The Barovs should answer for it.", next = "darrow_answer" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    darrow_answer = {
      big = true,
      lines = {
        { id = "dn_default", text = "Some say the sons are doing just that, sending others to kill each other's servants. I'm too tired to wish them harm, but I can't find it in me to wish them well." },
      },
      choices = {
        { text = "Let them answer to justice, then.", next = "BACK", reply = "Justice. I'd almost forgotten the word. I hope it finds them, if it can find anything here.", fx = { align = { light = 1 } } },
        { text = "Let them tear each other apart. It's earned.", next = "BACK", reply = "Perhaps it is. I only wish it didn't have to happen on my island.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    portrait = {
      lines = {
        { id = "po_default", text = "The Fordrings came here on family excursions, and on their last visit, I painted them along the beach: Tirion, his wife Karandra and their boy Taelan. I called it Of Love and Family, and it was the best thing I ever made." },
      },
      choices = {
        { text = "Where is it now?", next = "portrait_where" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    portrait_where = {
      lines = {
        { id = "pw_default", text = "It hung on the wall of my workshop inside the Order's barracks in Stratholme for years. After Tirion's trial I knew I couldn't keep it visible, so I hid it under another painting, a painting of our twin moons." },
        { id = "pw_active", when = { questActive = TODO_QUEST("Of Love and Family") },
          text = "In Stratholme, deep in what is now the Scarlet Bastion, under a painting of our twin moons. Chip away at the paint until you uncover it, and may the Light guide your hand." },
      },
      choices = {
        { text = "You hid it? From whom?", next = "portrait_hide" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    portrait_hide = {
      lines = {
        { id = "ph_default", text = "They spat his name, once. Tirion was stripped of his title and sent away for sparing an orc, and I wasn't going to let them burn his family's faces for it." },
      },
      choices = {
        { text = "That was loyal of you.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    tirion = {
      lines = {
        { id = "ti_default", text = "Very well, once. He laughed more than paladins are supposed to, and he held his son as if the boy might blow away. I don't know what became of them after the trial, and I'm afraid to ask." },
      },
      choices = {
        { text = "He's alive. He lives in exile.", next = "tirion_alive" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    tirion_alive = {
      big = true,
      lines = {
        { id = "ta_default", text = "Alive! And Taelan? No, don't tell me if it's bad. I would rather keep the boy on the beach a little longer." },
      },
      choices = {
        { text = "Then I won't. Keep him there.", next = "BACK", reply = "Thank you. That's a kindness the living rarely think to give us.", fx = { align = { honor = -1 } } },
        { text = "You deserve the truth, even if it hurts.", next = "BACK", reply = "Perhaps I do. But not today. Today let me be a painter with a happy picture.", fx = { align = { honor = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    curse = {
      lines = {
        { id = "cu_default", text = "I don't know. Perhaps there's something I left undone, and the curse wants it done. Perhaps the thing you're asking about is why I haunt these ruins, and perhaps telling it shall set me free." },
      },
      choices = {
        { text = "Then I hope it does.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    spirits = {
      lines = { { id = "sp_default", text = "Masterson bakes for a town that isn't there, and Joseph hauls refuse from a house that has none. They are happy, in a fashion. Rory knows the truth as I do, and it has made him bitter, where it has only made me tired." } },
      choices = {
        { text = "Should they be told?", next = "spirits2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    spirits2 = {
      lines = { { id = "sp2_default", text = "I tried, in the first year. Masterson gave me a roll and said I was overwrought. I think the forgetting is the only mercy this island was shown, and I've decided it isn't mine to take away from them." } },
      choices = {
        { text = "That's a hard kindness to keep.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    studio = {
      lines = { { id = "su_default", text = "It was two rooms above the chandler's, with a north window over the water. I painted the Barov children there when they were small, and the magistrate, and half the fishermen, who paid me in perch. The light off Darrowmere was the best I ever worked in." } },
      choices = {
        { text = "And then you went to Stratholme.", next = "studio2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    studio2 = {
      lines = { { id = "su2_default", text = "The Order of the Silver Hand offered me a workshop in their barracks, to paint their knights for the chapter house. It was a great honour, and I took it, and I came home to Caer Darrow in the summers. It was a summer when the sickness came." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    bastion = {
      lines = { { id = "ba_default", text = "You've walked my corridor, and I envy you even that. Tell me, do the Scarlets keep the paintings on the walls, or have they burned them for vanity? I painted forty knights for that hall." } },
      choices = {
        { text = "Some still hang. They're dark with smoke.", next = "BACK", reply = "Smoke can be cleaned, by a patient hand. Thank you. I can see them a little better for knowing.", fx = { affinity = 1 } },
        { text = "I didn't stop to look at the walls.", next = "BACK", reply = "No, I don't suppose one does, in that place now. It was a foolish thing to ask." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    light = {
      lines = { { id = "li_default", text = "Then you understand why I loved to paint him. Most knights stood for me as if they were on parade. Tirion sat on a rock with his boots off and let his son climb on him, and the Light was in that more than in any armour." } },
      choices = {
        { text = "That's the Light I was taught, too.", next = "BACK", fx = { affinity = 1, trait = { pious = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    silver_hand = { { id = "tp_hand", text = "I painted them for eleven years. They were braver than they were wise, most of them, and I was fond of nearly all." } },
    scholomance = { { id = "tp_schol", text = "It was a school for the sons of gentlemen when I was a girl. I painted its headmaster once, and I wish now that I had refused the commission." } },
    _none = { { id = "tp_none", text = "I don't remember that, and I remember almost everything. It must not have mattered very much." } },
  },
}

-- Rory: ghost fisherman of Caer Darrow, who knows that the town is dead.
P:NPC {
  key = "rory_darrow", id = TODO_NPC("Rory"), name = "Rory",
  bible = "bibles/more_folk.md", role = "citizen", tier = "service",
  communities = { "caer_darrow" }, temper = { "grim", "weary" }, values = { "memory", "honest" },
  notices = { "profession" },

  impression = {
    first = "He insists something older and worse than the Scourge killed his town.",
    third = "{name} met Rory, a ghost fisherman of Caer Darrow who remembers that the town is dead.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Sit, if you like. I'll not mind your company today; the fish still won't bite, but at least you know when to keep quiet." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. I've told you I wish to be left to my line, and the dead have long memories." },
    { id = "g_default", text = "Another one who can see us. Leave me to my line, if you please." },
    { id = "g_back", when = { metBefore = true }, text = "Back at the water's edge. The fish haven't bitten since I died, in case you were wondering." },
    { id = "g_fisher", when = { profession = "Fishing" }, text = "You fish? Then you'll know the lake was good, once." },
    { id = "g_scourge", when = { race = "Scourge" }, text = "A dead one that knows it. Well, that's two of us on this shore, then." },
  },

  notice = {
    { id = "n_fish", cat = "profession", when = { profession = "Fishing" },
      text = "That's a fisher's rod. Don't bother with the lake; nothing in it is worth eating now." },
    { id = "n_deed", cat = "profession", when = { deed = "dungeon:Scholomance" },
      text = "You've the smell of that school on you, under the lake water. You've been below, haven't you, and come out again." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "They don't realise that they're dead. They're cursed to relive the last memory they had before the town was eaten alive from the inside out, most of them, anyway. Some were less fortunate." },
      },
      again = {
        { id = "h_again", text = "Still here? Then ask, and mind you don't frighten what's left of the fish." },
        { id = "h_again2", text = "Anything more?" },
        { id = "h_again3", text = "Say it, then. The line's not going anywhere." },
      },
      choices = {
        { text = "The Scourge did this?", next = "scourge" },
        { text = "How is it that you remember?", next = "remember" },
        { text = "Who were the less fortunate?", next = "unfortunate" },
        { text = "What was the fishing like, before?", next = "fishing" },
        { text = "Tell me about the day it happened.", next = "day" },
        { text = "I've been inside Scholomance.", next = "inside", when = { deed = "dungeon:Scholomance" } },
        { text = "I'm dead too, Rory. It can be borne.", next = "dead", when = { race = "Scourge" } },
        { text = "What would let you rest, Rory?", next = "w9_rest" },
        { text = "I'll leave you be.", next = "END" },
      },
    },

    w9_rest = {
      lines = { { id = "w9_rest_d", text = "Somebody making them pay for it, the ones who sold us, and the thing in that school that made us into what we are. Marduke's been building his case at the school door since before the rest of us knew we were dead, and if he ever gets his verdict, maybe I'll put the rod down." } },
      choices = {
        { text = "Marduke's case is the right way.", next = "w9_rest2" },
        { text = "Justice won't bring the town back.", next = "w9_rest2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    w9_rest2 = {
      lines = { { id = "w9_rest2_d", text = "No, it won't, and I know it better than you. But a fisherman spends his whole life waiting for a pull on the line, and I'd like to feel one more before I go, even if it's only the sound of that lich screaming." } },
      choices = {
        { text = "Then I'll go and make him scream.", next = "BACK", fx = { align = { light = -1 } }, reply = "Do that, and I'll cast one last line in your honour." },
        { text = "Let go of the hate, and rest.", next = "BACK", fx = { align = { light = 1 } }, reply = "Easy said by someone with a heart still beating in them." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    scourge = {
      lines = {
        { id = "sc_default", text = "You thought the Scourge did this? The Scourge did not yet exist, and if they had, we would at least have put up a damned fight. This was a plague out of Scholomance, and none survived." },
      },
      choices = {
        { text = "Scholomance is still full of them.", next = "scourge_school" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    scourge_school = {
      big = true,
      lines = {
        { id = "ss_default", text = "I know. I watch the boats come and go from the island, carrying new students in and nothing out. If you're going in, burn it to the ground, and I'll go with you in spirit." },
      },
      choices = {
        { text = "I'll see it cleansed, Rory.", next = "BACK", reply = "Cleansed. Aye, that'd do. Go on, then, and good luck.", fx = { align = { light = 1 } } },
        { text = "I'll take what I need from it. That's all.", next = "BACK", reply = "No better than the ones who brought it here. Leave me to my sorrows.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    remember = {
      lines = {
        { id = "re_default", text = "I don't know, and I'd give anything to forget. Masterson still bakes bread no one eats, and Joseph still hauls the Barovs' rubbish, and I'm the only one who can see that it's pointless." },
      },
      choices = {
        { text = "That's a heavy thing to carry.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    unfortunate = {
      lines = {
        { id = "un_default", text = "The ones who were taken below and made into what walks the halls of the school now. At least the rest of us got to keep our faces. Now leave me to my sorrows." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
        { text = "Goodbye, Rory.", next = "END" },
      },
    },
    fishing = {
      lines = { { id = "fi_default", text = "Perch and pike by the reeds, and eels as long as your arm off the north point. Darrowmere fed this island and half of Andorhal besides. I took a boat out every dawn for twenty years, and I never once came home empty." } },
      choices = {
        { text = "And now?", next = "fishing2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    fishing2 = {
      lines = { { id = "fi2_default", text = "Now the lake's full of things that were people, and the fish that are left have too many eyes. I cast anyway. A man who stops doing the one thing he knew how to do has nothing left to be but a ghost." } },
      choices = {
        { text = "Then keep casting.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    day = {
      lines = { { id = "dy_default", text = "There wasn't a day. That's what nobody understands. It was a fortnight of people coughing and saying it was the damp, and then one morning the baker didn't open, and by evening the bells had nobody left to ring them." } },
      choices = {
        { text = "Did no one try to leave?", next = "day2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    day2 = {
      lines = { { id = "dy2_default", text = "The ferry was held at the mainland on Lord Barov's order, to keep the sickness from spreading, they said. I think it was to keep us where we'd be useful. Old Marduke the magistrate sent word across for help all the same, and no help ever came." } },
      choices = {
        { text = "Marduke's spirit is here as well?", next = "BACK", reply = "Up by the old square. He knows what he is, like me, and he's found something to do about it. Go and ask him." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    inside = {
      lines = { { id = "in_default", text = "You've seen what they did with us. Tell me one thing, and tell it straight. The ones they took below, do any of them still know their own names?" } },
      choices = {
        { text = "No. Whatever they were is gone.", next = "BACK", reply = "Good. That's the first kind thing I've heard in years. Then there's nobody down there to be sorry for, only things to be put down.", fx = { affinity = 1, trait = { honest = 1 } } },
        { text = "I couldn't tell. I didn't stop to ask.", next = "BACK", reply = "No. I'd not have stopped either. Leave it, then." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    dead = {
      lines = { { id = "de_default", text = "Borne, aye. You've a body to bear it in, and somewhere to walk to. I've a rod and thirty yards of shore. Still, you're the first who's said it to me as one who'd know, and I'll not throw that back at you." } },
      choices = {
        { text = "Then I'll come by again.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    scholomance = { { id = "tp_schol", text = "A school, they called it. It was a kennel, and we were what they fed the dogs." } },
    scourge = { { id = "tp_scourge", text = "They came after. By the time there was a Scourge to blame, Caer Darrow was already a year in the ground." } },
    kelthuzad = { { id = "tp_kt", text = "I saw him once, on the ferry, in a fur collar. He tipped the ferryman well, and I remember thinking he had cold eyes for a generous man." } },
    _none = { { id = "tp_none", text = "Don't know. Don't care. I'm fishing." } },
  },
}

-- Joseph Dirte: ghost of Caer Darrow's refuse man, still at his shed.
P:NPC {
  key = "joseph_dirte", id = TODO_NPC("Joseph Dirte"), name = "Joseph Dirte", title = "Waste Management",
  bible = "bibles/more_folk.md", role = "worker", tier = "service",
  communities = { "caer_darrow" }, temper = { "cheerful", "touchy" }, values = { "pride", "work" },
  notices = { "kit" },

  impression = {
    first = "Cross him and he threatens you with his fists of fury.",
    third = "{name} met Joseph Dirte, the ghost of Caer Darrow's refuse man, who still minds his shed.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, the tidy one, back again! You never leave a mess for me, friend, and in this house that's a kindness." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Wipe your feet! Last time you tracked muck all over my clean floor, and I've not forgotten it, so mind the bins." },
    { id = "g_default", text = "Busy day, busy day. Mind the bins, friend." },
    { id = "g_back", when = { metBefore = true }, text = "Back again? The Barov house never stops, so neither do I." },
    { id = "g_eng", when = { profession = "Engineering" }, text = "Now there's somebody who appreciates a well-built handcart, I can see it. Have a look at those axles, friend, greased this morning." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Look at the state of your gear! I've hauled better off the Barov midden, and I should know." },
    { id = "n_dwarf", cat = "kit", when = { race = "Dwarf" },
      text = "A dwarf! Strong backs, your lot. If you ever want honest work, there's a second cart in the shed and nobody to push it." },
    { id = "n_warrior", cat = "kit", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You're a big strong sort. You could lift the far end of this bin for me, and save a specialist his back." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Joseph Dirte, and my job title is Waste Management Specialist, thank you very much. The Barov house sure does keep me busy, because there's always some sort of refuse coming out of there." },
        { id = "h_met", when = { metBefore = true }, text = "Joseph Dirte, Waste Management Specialist, and you got the title right last time, so we're friends. There's been another load out of the Barov cellars since you were by, and it's heavier than the last." },
      },
      again = {
        { id = "h_again", text = "These bins won't empty themselves, so ask." },
        { id = "h_again2", text = "Shout it, friend, I'm half deaf from the rattle of these cart wheels!" },
        { id = "h_again3", text = "I can talk and tip a bin." },
      },
      choices = {
        { text = "Refuse from the Barovs?", next = "refuse" },
        { text = "So you're the rubbish man.", next = "title" },
        { text = "Who's Brandy?", next = "brandy" },
        { text = "Where do you haul it all?", next = "haul" },
        { text = "How do you find the Barovs, as masters?", next = "barovs" },
        { text = "Do you know the others on the island?", next = "others" },
        { text = "Let me take the other end of that bin.", next = "lift", when = { class = { "WARRIOR", "PALADIN", "SHAMAN" } } },
        { text = "That handcart's seen some years.", next = "w9_cart" },
        { text = "Good luck with the bins.", next = "END" },
      },
    },

    w9_cart = {
      lines = { { id = "w9_cart_d", text = "Twelve years, friend, and three new wheels, and an axle I forged myself from an old gate hinge off the Barov stables. She's the finest cart on the island, and she carries more than any two men, so long as you oil her on the quarter day." } },
      choices = {
        { text = "Does she have a name?", next = "w9_cart2" },
        { text = "You built the axle yourself?", next = "sa_axle" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    sa_axle = {
      lines = { { id = "sa_axle_d", text = "Forged it myself over a smith's fire, friend, from that old gate hinge, and it took me three nights to get it true. It's the straightest thing I ever made, and the only thing on this island that's never once broken." } },
      choices = { { text = "Good work. Something else.", next = "BACK" } },
    },
    w9_cart2 = {
      lines = { { id = "w9_cart2_d", text = "Brandy's the only lady I name, friend, but the cart's a close second, and I call her \"Old Faithful\" when nobody's listening. Funny thing, though, she's rolled lighter lately, like there's nothing in the bins at all, and I can't for the life of me work out why." } },
      choices = {
        { text = "Perhaps you're just stronger.", next = "BACK", reply = "Ha! That's it, it must be. Good honest work, that's what does it." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    refuse = {
      lines = {
        { id = "rf_default", text = "Strange stuff lately, too: bones, and robes, and jars that smell of the grave. I don't ask, I just haul, but there's more of it every week, and none of it's from the kitchens." },
      },
      choices = {
        { text = "Joseph, the Barovs are gone. So is the town.", next = "refuse_dead" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    refuse_dead = {
      big = true,
      lines = {
        { id = "rd_default", text = "Gone? Don't be daft, I hauled their bins this morning, same as every morning. You're having a laugh at a working man, and I don't care for it." },
      },
      choices = {
        { text = "You're right. Forget I said anything.", next = "BACK", reply = "Forgotten already, friend. Now, where was I?", fx = { align = { honor = -1 } } },
        { text = "I'm not laughing. You died here, Joseph.", next = "BACK", reply = "I... no. No, I've the bins to do. I've always got the bins to do.", fx = { align = { honor = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    title = {
      lines = {
        { id = "ti_default", text = "Waste Management Specialist! Perhaps you should speak into these sound-enhancing devices attached to my FISTS OF FURY. Say it properly, and we'll get on fine." },
      },
      choices = {
        { text = "Waste Management Specialist. My apologies.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    brandy = {
      lines = {
        { id = "br_default", text = "Ah, my sweet Brandy, I miss her so! She went to the mainland to see her sister, and she's been gone ever so long. She'll be back any day now." },
      },
      choices = {
        { text = "I hope she comes back.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    haul = {
      lines = { { id = "hl_default", text = "Down to the pit on the north shore, where the wind takes the smell out over the lake. The kitchen waste I burn, and the rest I bury. Lately there's been stuff the fire won't touch, and I've had to dig the pit a good deal deeper." } },
      choices = {
        { text = "What won't burn?", next = "haul2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    haul2 = {
      lines = { { id = "hl2_default", text = "Bones that have gone a funny colour, friend, and rags that hiss when they're wet. One of the gentlemen in the dark robes told me to bury those and not to mention them. He gave me a silver, so I'm not mentioning them, except to you." } },
      choices = {
        { text = "You should stay out of those cellars.", next = "BACK", reply = "I never go further than the scullery door, friend. I'm a specialist, and I'm not a fool.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    barovs = {
      lines = { { id = "bv_default", text = "Lord Alexei pays on the quarter day and never looks at me, which is how I like a master. The young lords are another thing. Master Weldon and Master Alexi fight like cats in a sack, and I've carried out more broken crockery than a man should." } },
      choices = {
        { text = "What do they fight about?", next = "barovs2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    barovs2 = {
      lines = { { id = "bv2_default", text = "Who gets what when the old man goes. Caer Darrow, Brill, Tarren Mill and Southshore, they've the deeds to all four, and each boy wants the lot. I say there'll be nothing left worth having by the time they've done, but nobody asks the rubbish man." } },
      choices = {
        { text = "Waste Management Specialist, you mean.", next = "BACK", reply = "Hah! There, you see, you've got it. I forget it myself when I'm cross.", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    others = {
      lines = { { id = "ot_default", text = "Course I do, I collect from all of them. Masterson's bins are all crusts and no trouble. The artist's are full of rags stiff with paint. And old Marduke the magistrate puts his out so tidy that I feel I ought to knock and thank him." } },
      choices = {
        { text = "And Rory, the fisherman?", next = "others2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    others2 = {
      lines = { { id = "ot2_default", text = "Rory's got it into his head that we're all dead, if you please! Stood on the jetty and told me so to my face. I said, Rory, if I'm dead, who's been emptying your fish guts every week? He'd no answer to that." } },
      choices = {
        { text = "It's a fair question.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    lift = {
      lines = { { id = "lf_default", text = "Would you? There's a good sort. Mind, bend at the knees. Hup! There. Do you know, in all my years, not one of the gentry on this island has ever offered, and you a stranger off the ferry." } },
      choices = {
        { text = "Any working man would do the same.", next = "BACK", reply = "Any working man, aye. That's just what I'm saying.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    scholomance = { { id = "tp_schol", text = "The academy under the big house? I do their bins, and I wish I didn't. Nothing a school throws out should be that heavy." } },
    background = { { id = "tp_bg", text = "Born on the island, friend, same as my dad, who had the cart before me. He was only a rubbish man. I'm a specialist." } },
    _none = { { id = "tp_none", text = "Couldn't say, friend. I just haul what the Barovs throw out." } },
  },
}

-- Baker Masterson: ghost baker of Caer Darrow, still selling bread and drink.
P:NPC {
  key = "baker_masterson", id = TODO_NPC("Baker Masterson"), name = "Baker Masterson",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "caer_darrow" }, temper = { "warm", "cheerful" }, values = { "hospitality", "craft" },
  notices = { "hunger" },

  impression = {
    first = "He doesn't know he is dead, and it's the saddest thing here.",
    third = "{name} met Baker Masterson, the ghost baker who still sells bread at Caer Darrow.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "My best customer, back again! I saved you the roll from the middle of the tray, the warmest one." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. I'll sell you bread, since I sell to everyone, but the warm rolls are already promised." },
    { id = "g_default", text = "Fresh from the oven! Well, fresh enough, it's been a busy morning." },
    { id = "g_back", when = { metBefore = true }, text = "Back again! You must like my rolls." },
    { id = "g_cook", when = { profession = "Cooking" }, text = "Another hand for the ovens? No, I can see you're only passing, dear, but you've a cook's eye for the crust, haven't you?" },
  },

  notice = {
    { id = "n_hunger", cat = "hunger", when = { durability = { max = 0.25 } },
      text = "You look half starved, poor thing! Sit, sit, and have a roll before you go any further." },
    { id = "n_tauren", cat = "hunger", when = { race = "Tauren" },
      text = "My word, you're a big one! I've never baked for one of your folk, dear, but I'd guess you'd want the whole tray and not the roll." },
    { id = "n_scourge", cat = "hunger", when = { race = "Scourge" },
      text = "You're looking very peaky, dear, grey as a dishcloth. That'll be the fever from the big house. Have something warm and sit by the oven a while." },
  },

  start = "hello",
  nodes = {
    bm_lad = {
      lines = {
        { id = "bm_lad_l", narr = "He brightens, then glances at the empty stool by the flour bins.", text = "I do! Young Wat, a good lad from the farms across the water, though he's been poorly with this fever and hasn't come in for a while. I keep his apron on the peg so it's ready when he's well. He has the hands for dough, which you can't teach, dear, only find." },
      },
      choices = {
        { text = "What's he like at the work?", next = "bm_la_work" },
        { text = "When did you last see him?", next = "bm_la_last" },
        { text = "He's bound to you. He ought to be back at his post.", next = "bm_la_duty", fx = { align = { order = 1 } } },
        { text = "Perhaps he's found a different life. Let him go.", next = "bm_la_free", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    bm_la_work = {
      lines = { { id = "bm_la_work_l", text = "Clumsy with the peel and forever burning his thumbs, but he kneads like his grandmother did, slow and patient. Last spring he made a plaited loaf for the Barovs' table all by himself, and Lady Barov asked who had baked it. I told her the truth, and he went as red as a cherry." } },
      choices = {
        { text = "He sounds like a fine apprentice.", next = "BACK", reply = "The finest. Don't tell him I said so, dear, or it'll go to his head.", fx = { affinity = 1 } },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    bm_la_last = {
      lines = { { id = "bm_la_last_l", narr = "He frowns, as if the answer is somewhere just out of reach.", text = "It was the week the grain came in from Andorhal, I think, or perhaps the week after. He said his head ached and he'd be in early tomorrow. Tomorrow is a funny thing on this island, dear; it never quite seems to come round." } },
      choices = {
        { text = "I'm sorry, Masterson.", next = "BACK", reply = "Sorry? Whatever for? He'll be in early, he said so himself." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    bm_la_duty = {
      lines = { { id = "bm_la_duty_l", text = "In my father's day, he'd have marched round to the farm with a switch. But a lad who's poorly is poorly, and an apprentice's indenture doesn't cover fevers. He'll come back to his post when he's well, and not a day before." } },
      choices = {
        { text = "Fair enough. Duty can wait on a fever.", next = "BACK", reply = "It can, and the dough can wait on him. I'll knead for two until then." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    bm_la_free = {
      lines = { { id = "bm_la_free_l", narr = "He laughs, a little too brightly.", text = "A different life? Wat? He's wanted the ovens since he was knee-high to a flour sack. No, he'll be back, dear, and I'll have his apron ready when he is." } },
      choices = {
        { text = "Keep the apron on its peg, then.", next = "BACK", reply = "I always do. I dust it every morning before the first batch.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Masterson's the name, and bread's the game, as my father used to say. The Barovs' guests eat well, and the townsfolk eat better, so long as I'm up before the sun." },
        { id = "h_met", when = { metBefore = true }, text = "Masterson's the name, and you've had my bread before, I never forget a customer. Now, was it the seed loaf or the plain? I'll have another batch out before the ferry bell." },
      },
      again = {
        { id = "h_again", text = "The loaves are rising, dear." },
        { id = "h_again2", text = "I'm listening, dear, though I'll keep on kneading while you talk." },
        { id = "h_again3", text = "Yes, dear? Mind the peel, it's hot." },
      },
      choices = {
        { text = "A baker should never short a customer's loaf.", next = "BACK", reply = "Never! My father would have boxed my ears, and Lord Barov would have done worse.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Use a bit less flour. Nobody in Caer Darrow would notice.", next = "BACK", reply = "They would, and Mother Darrow at the well would tell the whole town by supper.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your bread.", next = "BUSINESS" },
        { text = "Do you have an apprentice to help with the ovens?", next = "bm_lad" },
        { text = "Who buys from you these days?", next = "customers" },
        { text = "You haven't noticed anything strange?", next = "strange" },
        { text = "How do you make your bread?", next = "bread" },
        { text = "Tell me about your neighbours.", next = "folk" },
        { text = "That's a fine oven for a small island.", next = "oven" },
        { text = "I bake a little myself.", next = "baker", when = { profession = "Cooking" } },
        { text = "What's for the Barovs' table tonight?", next = "w9_table" },
        { text = "Not today.", next = "END" },
      },
    },

    w9_table = {
      lines = { { id = "w9_table_d", text = "Oh, a feast, dear, the same as every night now! Lord Alexei's guests come up from the cellars after dark, the gentlemen in the black robes, and they've no appetite to speak of, but his lordship insists the table's laid properly." } },
      choices = {
        { text = "They never eat?", next = "w9_table2" },
        { text = "Gentlemen in black robes?", next = "sa_robes" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    sa_robes = {
      lines = { { id = "sa_robes_d", text = "Scholars, his lordship calls them, and they come and go by the cellar stair. They speak very softly and never look at me, dear, and I've learned not to look back at them." } },
      choices = { { text = "I see. Something else, then.", next = "BACK" } },
    },
    w9_table2 = {
      lines = { { id = "w9_table2_d", text = "Not a crumb, dear, and the loaves come back down to me untouched, every one, which is a terrible waste. I tell myself they're scholars and too busy to think of supper, and I don't let myself think about it past that." } },
      choices = {
        { text = "That sounds wise.", next = "BACK", reply = "It's what my father taught me. Bake the bread, dear, and leave the rest to the lords." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    customers = {
      lines = {
        { id = "cu_default", text = "Everyone! Well, it's been quiet this week, very quiet, and I can't think why. Maybe the Barovs have a fever going round the house again." },
      },
      choices = {
        { text = "A fever?", next = "customers_fever" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    customers_fever = {
      big = true,
      lines = {
        { id = "cf_default", text = "Some sickness or other, coming up out of the cellars, the maids say. I keep baking, because sick folk need bread more than anybody." },
      },
      choices = {
        { text = "That's kind. Keep baking.", next = "BACK", reply = "I will, dear, I always do.", fx = { align = { light = 1 } } },
        { text = "Nobody's coming, Masterson. They're all gone.", next = "BACK", reply = "Gone? Don't be silly. They'll be along once the fever's passed.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    strange = {
      lines = {
        { id = "st_default", text = "Strange? Only that the flour never seems to run out, and the oven's always warm. I'm not one to look a gift horse in the mouth, dear." },
      },
      choices = {
        { text = "No, I suppose not.", next = "BACK" },
        { text = "Let's see the bread.", next = "BUSINESS" },
      },
    },
    bread = {
      lines = { { id = "bd_default", text = "Darrowmere water and Andorhal flour, dear, and a starter my father kept going for thirty years before me. The flour comes over on the ferry every week, and the last few sacks have been lovely, so fine and so pale." } },
      choices = {
        { text = "Andorhal flour? Are you sure it's sound?", next = "bread2" },
        { text = "It sounds like honest bread.", next = "BACK", reply = "Honest as the day, dear, and made from the best grain in Lordaeron. The king's own table gets the same flour." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    bread2 = {
      lines = { { id = "bd2_default", text = "Sound? It's the best grain in Lordaeron, dear, the king's own table gets it. There was some talk off the ferry about sickness in the mills, but folk will say anything to pass a crossing, and I've a town to feed." } },
      choices = {
        { text = "Of course. Forgive me.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    folk = {
      lines = { { id = "fk_default", text = "Oh, they're good people. Joseph takes my burnt ends away with the Barovs' rubbish and never grumbles, and Rory used to bring me a perch every week for a loaf. He's gone very sour lately, has Rory, and won't say why." } },
      choices = {
        { text = "And the artist?", next = "folk2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    folk2 = {
      lines = { { id = "fk2_default", text = "Renfray! She buys the hard crusts to rub out her charcoal, would you believe, and pays full price for them. She did a little drawing of my shopfront once, and I've got it up by the till. Go and look at it, dear, it's just there." } },
      choices = {
        { text = "It's a lovely drawing.", next = "BACK", reply = "Isn't it? She's caught the smoke from the chimney and everything.", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "There's nothing on that wall, Masterson.", next = "BACK", reply = "It's right there by the till, dear. You want your eyes seeing to, as well as a good dinner." },
      },
    },
    oven = {
      lines = { { id = "ov_default", text = "Lord Barov had it built when the academy took more students, dear, because scholars eat like soldiers. It's never gone cold since. I don't even recall the last time I laid the fire, now you mention it, and yet it's always just right." } },
      choices = {
        { text = "An oven that tends itself.", next = "BACK", reply = "That's good masonry for you. They don't build them like that on the mainland." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    baker = {
      lines = { { id = "bk_default", text = "Do you! Then you'll know that the dough tells you when it's ready, and never the clock. I've had apprentices who wouldn't learn it, always peeking and poking. What's your trouble, dear, the rise or the crust?" } },
      choices = {
        { text = "The crust. It comes out pale.", next = "baker2" },
        { text = "The rise. It falls when I turn it out.", next = "baker2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    baker2 = {
      lines = { { id = "bk2_default", text = "Your oven's not hot enough when it goes in, and that's all it is. Get the stones roaring, put a pan of water on the floor of it, and don't open the door to look. Bread's like children, dear, it does best when you trust it." } },
      choices = {
        { text = "Thank you. I'll remember that.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    andorhal = { { id = "tp_and", text = "Best grain in the kingdom, dear. I'll not hear a word against Andorhal flour." } },
    scholomance = { { id = "tp_schol", text = "The academy? Hungry lads, all of them, and very pale. They don't get enough sun, studying down in those cellars." } },
    _none = { { id = "tp_none", text = "I wouldn't know, dear. Ask me about bread." } },
  },
}

---------------------------------------------------------------------------
-- Magistrate Marduke: ghost of Caer Darrow's magistrate, who remembers everything and means to unmake Ras Frostwhisper.
---------------------------------------------------------------------------
P:NPC {
  key = "marduke", id = TODO_NPC("Magistrate Marduke"), name = "Magistrate Marduke",
  bible = "bibles/more_folk.md", role = "questgiver", tier = "quest",
  communities = { "caer_darrow" }, temper = { "grave", "exact" }, values = { "justice", "dutiful" },
  notices = { "deeds", "class" },
  impression = {
    first = "Magistrate Marduke is a ghost who stands by the door of Scholomance and remembers all of what was done to his town. He has spent his death building a case against the lich who runs the school, and he means to see sentence carried out.",
    third = "{name} met the ghost of Magistrate Marduke at Caer Darrow, who planned the destruction of Ras Frostwhisper.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You have returned, and kept your word. A magistrate learns to value that above all else, and I value you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You have returned. A magistrate learns to distrust those who promise much, and I have learned to distrust you." },
    { id = "g_default", text = "Some were spared the anguish that memories provide. I was not, and so I have had time to think." },
    { id = "g_back", when = { metBefore = true }, text = "You have returned. Good. A magistrate learns to distrust those who promise and are not seen again." },
    { id = "g_keepsake", when = { questActive = TODO_QUEST("The Human, Ras Frostwhisper") }, text = "A keepsake of remembrance is a rare find, {class}. Have you been to Stromgarde?" },
    { id = "g_lich", when = { questActive = TODO_QUEST("The Lich, Ras Frostwhisper") }, text = "You carry the means to make him a man again. Then go below, and finish what this town could not." },
  },

  notice = {
    { id = "n_schol", cat = "deeds", when = { deed = "dungeon:Scholomance" },
      text = "You have been inside the school. I can see it on you, as one sees a courtroom on a man who has just been sentenced." },
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "You were properly trained, mage. The one I mean to destroy was a hedge wizard who never earned his robes, and I think that is where his resentment began." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("The Lich, Ras Frostwhisper") } }, key = true, text = "I am Marduke, magistrate of Caer Darrow, though there is no town left to hear my rulings. The Cult of the Damned made its school beneath us, and I have one case remaining on my docket, against its overseer." },
        { id = "h_before", when = { minLevel = 55, questBefore = TODO_QUEST("The Human, Ras Frostwhisper") }, text = "The lich Ras Frostwhisper cannot be killed as he is. I mean to rob him of his powers, return him to his mortal form, and then have him slain once and for all. For that I need a keepsake from his years among the living, and his home was Stromgarde." },
        { id = "h_found", when = { questDone = TODO_QUEST("The Human, Ras Frostwhisper"), questBefore = TODO_QUEST("The Lich, Ras Frostwhisper") }, text = "I had doubted that such an item could exist, and you have set it in my hand. Prepare yourself, {class}, because what I ask of you next will take you into the depths of that school." },
        { id = "h_done", when = { questDone = TODO_QUEST("The Lich, Ras Frostwhisper") }, text = "Ras Frostwhisper died a man, in the place where he chose to stop being one. The sentence is carried out, and the court of Caer Darrow thanks you, though the court is one old ghost." },
      },
      again = {
        { id = "h_again", text = "Time I have in abundance, and a great deal of evidence." },
        { id = "h_again2", text = "Put your question, and I shall answer as exactly as I am able." },
        { id = "h_again3", text = "Yes? Speak plainly, as before a bench." },
      },
      choices = {
        { text = "Who is Ras Frostwhisper?", next = "ras" },
        { text = "What is the Cult of the Damned, truly?", next = "cult" },
        { text = "How do you unmake a lich?", next = "plan" },
        { text = "What happened to your town?", next = "town" },
        { text = "I've walked Gandling's halls, Magistrate. He's worse than you'd think.", next = "walked", when = { deed = "dungeon:Scholomance" } },
        { text = "Was any of this lawful, magistrate?", next = "law", when = { class = { "PALADIN", "PRIEST" } } },
        { text = "What do you rule on, with no town left?", next = "w9_court" },
        { text = "Court is adjourned, magistrate.", next = "END" },
      },
    },

    w9_court = {
      lines = { { id = "w9_court_d", text = "The dead, {class}. Every ghost of Caer Darrow who remembers enough to bring a complaint comes to this door, and I hear it, and I write it down in a ledger that only I can read. Most of the cases are against the same three names." } },
      choices = {
        { text = "Which three names?", next = "w9_court2" },
        { text = "Do the ghosts accept your rulings?", next = "sa_rulings" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    sa_rulings = {
      lines = { { id = "sa_rulings_d", text = "Most of them do, {class}, because being heard is what they came for. A few go away angry and come back the next night to argue it again, which is very like the living, I find." } },
      choices = { { text = "Fair enough. Something else, magistrate.", next = "BACK" } },
    },
    w9_court2 = {
      lines = { { id = "w9_court2_d", text = "Alexei Barov, who sold the cellars, Ras Frostwhisper, who filled them, and Kel'Thuzad, who taught them both that it could be done. I cannot try them, of course, but a magistrate who stops recording the evidence has stopped being a magistrate." } },
      choices = {
        { text = "The record matters. Keep it.", next = "BACK", reply = "I will, for as long as I have form enough to hold a pen." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ras = {
      lines = { { id = "r_default", text = "The overseer of this school, and the one who trains its dark masters. He was a favoured pupil of Kel'Thuzad, and before that a hedge mage of Stromgarde who never had his formal training from Dalaran." } },
      choices = {
        { text = "How did such a man become a lich?", next = "ras2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ras2 = {
      lines = { { id = "r2_default", text = "When Kel'Thuzad opened the Cult, Ras was among the first to join, because he believed dark magic would give him immortality. He rose quickly, and the Lich King himself granted the wish. So you see that he was given exactly what he asked for." } },
      choices = {
        { text = "Then he'll get what he's owed, too.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    cult = {
      lines = { { id = "c_default", text = "It has grown large in scope. Nearly every city, from the capitals to the small hamlets, has Cult members hidden among its people. They wear a uniform only for ritual, and it is quite possible that you have spoken with one and never known." } },
      choices = {
        { text = "Living people, serving the Scourge?", next = "cult2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    cult2 = {
      big = true,
      lines = { { id = "c2_default", text = "Consider which is worth more to Kel'Thuzad: one undead soldier, or a zealous living follower who can work his way into a town and then loose a plague upon thousands. This was always their method, and the Scholomance is where they learn it." } },
      choices = {
        { text = "Then every town should be searched.", next = "BACK", reply = "And every neighbour suspected? That is how the Scarlet Crusade began. No. Strike the school, and the pupils have no master.", fx = { align = { order = 1 } } },
        { text = "You can't purge a town on suspicion.", next = "BACK", reply = "No, you cannot, and I would not sign such an order. That is why we strike at the source instead.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    plan = {
      lines = {
        { id = "p_default", text = "There are very few ways in which a lich can truly be destroyed, and none of them are open to you or to me. So we do not destroy the lich. We take from him what makes him one, and we kill the man who is left." },
        { id = "p_active", when = { questDone = TODO_QUEST("The Human, Ras Frostwhisper") }, text = "With the keepsake, a lifestone can be made, and with that he can be forced back into the flesh he threw away. Leonid Barthalomew at Light's Hope Chapel knows more of the working than I do, and you will need him." },
      },
      choices = {
        { text = "And the keepsake makes that possible?", next = "plan2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    plan2 = {
      lines = { { id = "p2_default", text = "The undead fear life as the living fear death. Most destroy every remnant of who they were, once turned. If Ras left even one such thing behind in Stromgarde, it is a thread still tied to his mortal self, and I intend to pull on it." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    town = {
      lines = { { id = "t_default", text = "The Barovs sold the cellars of their house to the Cult, and a sickness came up out of them before there was any Scourge to blame. None survived. Most of my people walk here still, cursed to repeat their last contented hour." } },
      choices = {
        { text = "Were you spared the forgetting somehow?", next = "town2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    town2 = {
      lines = { { id = "t2_default", text = "I do not know. Rory the fisherman remembers, and the artist, and I. Perhaps it is those of us who suspected something and did too little. I had complaints about that house on my desk for a year, and I was waiting for proof." } },
      choices = {
        { text = "You couldn't have known what it was.", next = "BACK", reply = "I could have asked sooner. It is kind of you, and I shall not accept it.", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Then this is your proof, late as it is.", next = "BACK", reply = "Just so. And a late verdict is still a verdict." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    walked = {
      lines = { { id = "w_default", text = "I do not doubt it. I have only the evidence of what came out of that door, and you have seen what remains within. Tell me one thing for the record. Do the students go to him willingly?" } },
      choices = {
        { text = "Willingly, and eagerly. They compete for it.", next = "BACK", reply = "Then they are accomplices, and I shall not mourn them. Let that be entered.", fx = { trait = { honest = 1 } } },
        { text = "Some looked afraid. I couldn't swear to more.", next = "BACK", reply = "Then some may be victims, and I am glad you said so. A court should know the difference, even at the end.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    law = {
      lines = { { id = "l_default", text = "A fair question, and I have put it to myself. I am a judge with no court, passing sentence on one who is beyond every statute Lordaeron ever wrote. I have decided that where there is no law, there may still be justice, if it is done soberly." } },
      choices = {
        { text = "The Light asks no more than that.", next = "BACK", fx = { affinity = 1, trait = { pious = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    scholomance = { { id = "tp_schol", text = "The primary source of the Cult's training. Everything that leaves it is a crime not yet committed." } },
    kelthuzad = { { id = "tp_kt", text = "He came to the Barovs as a gentleman with a proposal. I am told he was very courteous, and I have distrusted courtesy ever since." } },
    scourge = { { id = "tp_scourge", text = "They came after we were already dead. Do not let anyone tell you that the Scourge destroyed Caer Darrow. Men did it, for a fee." } },
    _none = { { id = "tp_none", text = "That is outside the matter before me, and I have only the one matter." } },
  },
}

---------------------------------------------------------------------------
-- Magnus Frostwake: dwarf ghost at Caer Darrow who still sells smithing plans and recipes from a forge long cold.
---------------------------------------------------------------------------
P:NPC {
  key = "magnus_frostwake", id = TODO_NPC("Magnus Frostwake"), name = "Magnus Frostwake",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "caer_darrow" }, temper = { "gruff", "proud" }, values = { "craft", "practical" },
  notices = { "craft", "race" },
  impression = {
    first = "Magnus Frostwake is the ghost of a dwarven smith who kept a forge on Caer Darrow and still sells his plans from it. He believes trade has merely been slow, and he blames the ferry.",
    third = "{name} met Magnus Frostwake, a dwarven ghost who still sells smithing plans at Caer Darrow.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, there ye are, {g:lad|lass}, back on the rock again! I've a set o' plans put by that I've shown no one, an' they're yours to see." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. I'll sell ye plans, since a smith must eat, but I'll nae be pourin' ye an ale while I do it." },
    { id = "g_default", text = "Aye, come in out of the wind. I've plans and recipes, good ones, and not a customer since I can't say when." },
    { id = "g_dwarf", when = { race = "Dwarf" }, text = "By my beard, a dwarf! Sit ye down, {g:lad|lass}. I've not heard a proper voice on this rock in an age." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, are ye? Good. You're the only trade I've had all week, and I've stopped counting the weeks." },
  },

  notice = {
    { id = "n_smith", cat = "craft", when = { profession = "Blacksmithing" },
      text = "Ye've a smith's hands, and ye've burned them on the same spot I did. Then ye'll know my plans are worth what I ask." },
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy" },
      text = "An alchemist, are ye? I took a few recipes in trade from the academy's own stillroom. I can't make head nor tail of them, but they're genuine." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome! Ye'll have opinions on my bellows, I've nae doubt. Go on, have a look, but put back anything ye unscrew." },
  },

  start = "hello",
  nodes = {

    mf_ferry = {
      lines = { { id = "mff_1", text = "When the boatman's sober, aye, and he rows folk across from the near shore for a copper each. I've nae seen him for a while, mind, and I've a crate of Ironforge steel waiting on some dock that I'd dearly like to hammer." } },
      choices = {
        { text = "Nobody's rowed that boat in years, Magnus.", next = "mf_ferry2" },
        { text = "Where does your iron come from?", next = "mf_iron" },
        { text = "Let's leave the boatman be.", next = "BACK" },
      },
    },
    mf_ferry2 = {
      lines = { { id = "mff2_1", text = "Years? Ach, ye've been listening to the fishermen, and they'd tell ye the lake was full of mermaids. The boatman's slow, that's all, and so is the post, and so is everything on this island since the sickness came to the big house." } },
      choices = {
        { text = "Slow. Aye, I'll grant you that.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I had something else on my mind, then.", next = "BACK" },
      },
    },
    mf_iron = {
      lines = { { id = "mfi_1", text = "It came by cart from Andorhal, along with the grain, and a fine lot it was. Then the carts stopped coming, and I've been working the same bar of iron so long I know every grain of it by name." } },
      choices = {
        { text = "I'm a miner. There's good ore in these hills still.", next = "BACK", when = { profession = "Mining" }, reply = "Is there now? Then bring me some, {g:lad|lass}, and we'll see if this forge remembers how to draw." },
        { text = "Andorhal's grain did more harm than good.", next = "BACK", reply = "So the fishwives say, and I'll nae argue with a fishwife. Ye'd lose an ear doing it." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    mf_robes = {
      lines = { { id = "mfr_1", text = "Still? Aye, they would be; they've no sense of when a welcome's worn out. They call themselves scholars, but they keep a list of every family on the island, and nae scholar I ever met needed one of those." } },
      choices = {
        { text = "Did anyone in town stand against them?", next = "mf_robes2" },
        { text = "A list like that is for a harvest of people.", next = "BACK", reply = "I see that now, an' I didnae then. Eva Sarkhoff told me plain tae stop selling iron up the hill, an' I should have listened." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    mf_robes2 = {
      lines = { { id = "mfr2_1", text = "The Sarkhoffs did, Eva and her man Lucien, who lived down by the water and studied things I'd nae understand. Eva told me plain to stop selling iron up the hill, and I should have listened to her sooner than I did." } },
      choices = {
        { text = "Then I'll go and find Eva Sarkhoff.", next = "BACK", reply = "Do. Tell her the smith sends his regards, and that he stopped, in the end." },
        { text = "You stopped. That counts for something.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Magnus Frostwake, smith. I came up from Ironforge to shoe Lord Barov's horses and stayed for the lake air, and I've a fair wee forge here, though the coals have been stubborn of late." },
        { id = "h_dwarf", when = { race = "Dwarf" }, text = "Magnus Frostwake, of Ironforge, a long time since. Tell me, {g:lad|lass}, does the Great Forge still burn? I've had nae letters, and I've begun to think the post is lost." },
      },
      again = {
        { id = "h_again", text = "Aye? What else are ye after?" },
        { id = "h_again2", text = "I've nae other custom to mind, so ask." },
        { id = "h_again3", text = "Mind the bellows, they're loud. Or they were." },
      },
      choices = {
        { text = "A smith's plans should work as well as he says they do.", next = "BACK", reply = "Aye, that's the forge's own law, an' I've never sold a plan I wouldnae hammer myself.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell flawed plans. They'll never come back here to complain.", next = "BACK", reply = "Ach, a smith's name outlives the smith, {g:lad|lass}, an' I'll nae sell mine for a few coppers.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your plans.", next = "BUSINESS" },
        { text = "What brought a dwarf to Caer Darrow?", next = "why" },
        { text = "Your forge is cold, Magnus.", next = "cold" },
        { text = "What do you make of the Barovs?", next = "barovs" },
        { text = "The Great Forge still burns. Ironforge stands.", next = "home", when = { race = "Dwarf" } },
        { text = "Where did you learn these designs?", next = "designs", when = { profession = "Blacksmithing" } },
        { text = "Is the ferry still running to the shore?", next = "mf_ferry" },
        { text = "Those robed fellows are still about under the keep.", next = "mf_robes" },
        { text = "Good trading, Magnus.", next = "END" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Coin, at first. The Barovs keep forty horses and wanted a dwarf to shoe them, for the look of the thing. Then I found the fishing was good and the ale tolerable, and a smith with steady work doesn't go looking for more." } },
      choices = {
        { text = "Do you miss the mountain?", next = "why2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    why2 = {
      lines = { { id = "w2_default", text = "Every winter, when the lake freezes and looks a wee bit like Loch Modan. I keep meaning to go back for a visit. But there's always another order, and the ferryman's been unreliable. I'll go in the spring." } },
      choices = {
        { text = "In the spring, then.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    cold = {
      lines = { { id = "c_default", text = "Cold? It's banked, that's all. I've had trouble getting it to draw, I'll grant ye. The charcoal's damp, or the wind's wrong. I'll have it roaring by supper, ye'll see." } },
      choices = {
        { text = "I'm sure you will.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "It's been cold for years. You died here.", next = "cold2" },
      },
    },
    cold2 = {
      big = true,
      lines = { { id = "c2_default", text = "Died? Dinnae talk daft. A dwarf knows when he's dead, there's a hall and ancestors and a great deal of drink. I'm standing in my own smithy with a customer. Now are ye buying, or are ye here to upset an old man?" } },
      choices = {
        { text = "Buying. Forget I spoke.", next = "BACK", reply = "Aye, well. Nae harm done. Have a look at the plans.", fx = { align = { honor = -1 } } },
        { text = "You deserve the truth, even unwelcome.", next = "BACK", reply = "Then ye've said it, and I've heard it, and I'll thank ye to leave it there. I've work to do.", fx = { align = { honor = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    barovs = {
      lines = { { id = "b_default", text = "They pay, and that's the best I'll say. The old lord's grown strange, and there are robed fellows up at the house who order odd things. Hooks, and wee saws, and manacles sized for a child. I made the first lot. I'll nae make a second." } },
      choices = {
        { text = "You refused them?", next = "BACK", reply = "I told them the iron was short. A dwarf doesn't lie, as a rule, but there's a time for a thing being short.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    home = {
      lines = { { id = "h2_default", text = "Does it! Och, that's the best word I've had in years. And King Magni, he's well? Good. Then all's as it should be under the mountain, and I can stop fretting. Ye've done an old smith a kindness, {g:lad|lass}." } },
      choices = {
        { text = "He's well. The city's as proud as ever.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    designs = {
      lines = { { id = "d_default", text = "Half from my old master in the Great Forge, and half worked out here on long nights. There's a balance to a blade that nae plan can give ye, mind. Follow the drawing, and then pick it up, and if it doesn't sit right, start again." } },
      choices = {
        { text = "Start again. That's the hard part.", next = "BACK", reply = "It's the only part. The rest is just hitting things.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    magni = { { id = "tp_magni", text = "A fine king, and a better smith than most kings. I saw him at the anvil once, when I was an apprentice." } },
    scholomance = { { id = "tp_schol", text = "The academy under the big house? Their stewards buy lamp brackets, and pay in old coin. I don't ask what they're studying." } },
    advice = { { id = "tp_ad", text = "Never quench in a hurry. A blade remembers how it was treated." } },
    background = { { id = "tp_bg", text = "Ironforge born, Caer Darrow by choice. I've shod every horse on this island, and a few of the lords." } },
    scourge = { { id = "tp_scourge", text = "Scourge? I dinnae know the word. There's been talk of sickness at the big house, but there's always talk on an island." } },
    _none = { { id = "tp_none", text = "Cannae help ye. If it's nae iron, ask the magistrate; he knows everything and enjoys none of it." } },
  },
}

---------------------------------------------------------------------------
-- Melia: child ghost of Caer Darrow, forever racing Sammy round the fountain.
---------------------------------------------------------------------------
P:NPC {
  key = "melia_darrow", id = TODO_NPC("Melia"), name = "Melia",
  bible = "bibles/more_folk.md", role = "child", tier = "service",
  communities = { "caer_darrow" }, temper = { "bossy", "bright" }, values = { "play", "fair" },
  notices = { "pet", "class", "race" },
  impression = {
    first = "Melia is the ghost of a small girl who races her friend Sammy around Caer Darrow's fountain and wins more often than he thinks is fair. She does not know anything is wrong, except that the grown-ups have gone quiet.",
    third = "{name} met Melia, the ghost of a little girl still playing by the fountain at Caer Darrow.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's you, it's you! Come and watch me beat Sammy again, because he says I can't do it with you looking, and I can." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's you. Sammy says you're no fun, and this once I think he's right." },
    { id = "g_default", text = "Ready. Set. Oh! You made me lose my count. Are you racing, or are you just standing there?" },
    { id = "g_back", when = { metBefore = true }, text = "It's you again! I've beaten Sammy two more times since you went, and he says he wasn't ready, but he was." },
    { id = "g_tall", when = { race = { "Tauren", "Orc", "NightElf" } }, text = "You're very big. You can't race, it wouldn't be fair, but you can say go." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = true },
      text = "Is that yours? Can I pat it? Sammy, look! Mother says I'm not to touch strange animals, but that one looks sensible." },
    { id = "n_priest", cat = "class", when = { class = { "PRIEST", "PALADIN" } },
      text = "You look like the priest who comes over on the ferry. He gave me a sweet once. Have you got any sweets?" },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "You look just like Mister Frostwake! He lets me work the bellows sometimes. Do you make horseshoes too?" },
  },

  start = "hello",
  nodes = {
    x3_lake = {
      lines = {
        { id = "x3_lake_1", text = "Only when Rory's there, because Mother says the lake's deep enough to swallow a cart and she's not having me swallowed. Rory lets us hold the net if we're quiet, and once he caught a fish as long as my arm, and Sammy said it looked at him." },
      },
      choices = {
        { text = "Has Rory caught anything lately?", next = "x3_lake2" },
        { text = "That sounds like a wonderful fish. What else?", next = "BACK" },
      },
    },
    x3_lake2 = {
      lines = {
        { id = "x3_lake2_1", text = "No, and he says the fish have all gone down deep where it's cold, so he just sits there now with the net on his knees. I asked if he was sad and he said fishermen aren't sad, they're patient, but he looked sad to me." },
      },
      choices = {
        { text = "Patient and sad can look the same. Let's talk of something else.", next = "BACK" },
        { text = "Maybe he's waiting for the ferry, like everyone.", next = "BACK", reply = "Everybody's waiting for the ferry! Sammy's counting the days till it comes, only he keeps losing count and starting again." },
      },
    },
    x3_stare = {
      lines = {
        { id = "x3_stare_1", text = "I'm not staring, I'm looking, and that's different. Did you come across on the ferry? Nobody's come across in ages, and the man who rows it has a beard you could hide a cat in." },
      },
      choices = {
        { text = "I came on the ferry, yes.", next = "BACK", reply = "Then it's still going! I'll tell Sammy, because he's been worried it sank, and he'll pretend he wasn't.", fx = { affinity = 1 } },
        { text = "No, I came another way. Is the ferryman nice?", next = "x3_stare2" },
        { text = "I'm a gnome. I swam across.", next = "BACK", when = { race = "Gnome" }, reply = "You never did! You're not even wet. Sammy, the little grown-up says they swam the whole lake!", fx = { trait = { witty = 1 } } },
      },
    },
    x3_stare2 = {
      lines = {
        { id = "x3_stare2_1", text = "He's grumpy in the mornings and nice after his dinner, and he lets us ride across for nothing if we sit very still. Only he went over to the other side a long time ago and hasn't come back, and Father said not to ask about it, so I'm asking you instead." },
      },
      choices = {
        { text = "I don't know, Melia. Shall we talk about something else?", next = "BACK" },
        { text = "Go and finish your race, Melia.", next = "END" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Melia. That's Sammy, and he's my best friend, but he cheats. We're racing round the fountain, best two out of three, and I'm winning." },
        { id = "h_gnome", when = { race = "Gnome" }, text = "I'm Melia. You're the same size as me! Are you a grown-up? You can race if you like, but Sammy has to say go, because I said it last time." },
      },
      again = {
        { id = "h_again", text = "What? Hurry up, we're about to go again." },
        { id = "h_again2", text = "Quick, Sammy's getting a head start, I can tell." },
        { id = "h_again3", text = "Yes? I'm listening. I'm also watching Sammy." },
      },
      choices = {
        { text = "Who's winning?", next = "winning" },
        { text = "Where are your mother and father?", next = "parents" },
        { text = "It's very quiet on the island today.", next = "quiet" },
        { text = "I'll say go for you.", next = "go" },
        { text = "I'll race you. I'm your size.", next = "race", when = { race = { "Gnome", "Dwarf" } } },
        { text = "Have a sweet, Melia.", next = "sweet", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "What do you get if you win?", next = "w9_prize" },
        { text = "Do you ever play down by the lake?", next = "x3_lake" },
        { text = "You're staring at my armour, Melia.", next = "x3_stare" },
        { text = "Go and play, Melia.", next = "END" },
      },
    },

    w9_prize = {
      lines = { { id = "w9_prize_d", text = "Sammy's ribbon! The blue one his mother tied in his hair for the harvest, and he says it's not a hair ribbon, it's a soldier's sash, but it's a ribbon. I've won it three times and he keeps winning it back while I'm not looking." } },
      choices = {
        { text = "How does he win it back?", next = "w9_prize2" },
        { text = "That's a fine prize.", next = "BACK", reply = "It is, the finest! He always wins it back, though, and I don't mind, because then we have something left to race for." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    w9_prize2 = {
      lines = { { id = "w9_prize2_d", text = "He says he finds it in the grass, which is cheating, because you're supposed to race for it. I don't mind very much, though, because if he didn't take it back we'd have nothing left to race for, and then we'd have to stop." } },
      choices = {
        { text = "Then keep racing.", next = "BACK", reply = "We will! Say go again, please, and say it properly this time." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    winning = {
      lines = { { id = "w_default", text = "Me. I've won lots of times, and Sammy's only won when I tripped on the loose stone, which doesn't count. He says I start before go. I don't. I start on the guh." } },
      choices = {
        { text = "Starting on the guh is cheating a little.", next = "winning2" },
        { text = "That sounds fair to me.", next = "winning2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    winning2 = {
      big = true,
      lines = { { id = "w2_default", text = "Well, he pushes at the corner, so it's even. Anyway, we're friends again after. We're always friends again after. Father says that's the main thing about racing, but I think the main thing is winning." } },
      choices = {
        { text = "Your father's right. Friends come first.", next = "BACK", reply = "Grown-ups always say that. I'll let Sammy win one. Maybe.", fx = { align = { honor = 1 } } },
        { text = "You're right. Win if you can.", next = "BACK", reply = "See! I'm telling Sammy a grown-up said so.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    parents = {
      lines = { { id = "p_default", text = "Father's at the big house. He works for Lord Barov, carrying things down to the cellars. Mother's got a cough and she's lying down. She said to go and play and not come in till supper, so I'm playing ever so hard." } },
      choices = {
        { text = "Has she had the cough long?", next = "parents2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    parents2 = {
      lines = { { id = "p2_default", text = "Since the day before the day before yesterday. Lots of people have got it. Baker Masterson gave me a roll to take home for her, and she said it tasted funny, but she ate it to be polite. It'll be supper soon, won't it? It's been nearly supper for ages." } },
      choices = {
        { text = "Soon, I'm sure. Keep playing.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    quiet = {
      lines = { { id = "q_default", text = "So quiet! Nobody's shouted at us to stop running. Usually the magistrate comes out and says the square isn't a racetrack. He just stands by the school door now and looks sad. I waved, and he waved back, but slowly." } },
      choices = {
        { text = "He has a lot on his mind.", next = "BACK", reply = "Grown-ups always do. I'm never going to have things on my mind. I'm going to race." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    go = {
      lines = { { id = "g2_default", text = "Will you? Say it properly, though. Ready, set, go, and don't say it sneaky like Sammy does. Sammy! Come here, the big one's going to say it!" } },
      choices = {
        { text = "Ready. Set. GO!", next = "BACK", reply = "I win! I win! Did you see? Sammy, I won and a grown-up saw!", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    race = {
      lines = { { id = "r_default", text = "All right! But no magic and no pushing, and you have to go round the fountain twice. Sammy, you say it. Not yet. Not yet! Sammy!" } },
      choices = {
        { text = "(Let her win by a nose.)", next = "BACK", reply = "I beat a grown-up! I beat a grown-up! You're quite fast, though. Best two out of three?", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I ran my best and beat you.", next = "BACK", reply = "HEY! No fair! Your legs are older. Wanna race again? I wasn't ready." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    sweet = {
      lines = { { id = "s_default", text = "Oh! Thank you. I can't taste it very much. I think I've got Mother's cough coming. But I'll save half for Sammy, because he gave me his apple on market day." } },
      choices = {
        { text = "That's a good friend to be.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    scholomance = { { id = "tp_schol", text = "That's the school. We're not allowed near it. The big boys who go there never come out to play." } },
    background = { { id = "tp_bg", text = "I'm seven and three quarters. I live in the house with the blue door, and I can run faster than anybody." } },
    advice = { { id = "tp_ad", text = "Watch the loose stone by the fountain. It gets you every time." } },
    darrowshire = { { id = "tp_darrow", text = "My cousin lives there! She's got a pony. I'm going to visit when the ferry comes." } },
    holy_light = { { id = "tp_light", text = "We say prayers on rest day. I'm supposed to keep my eyes shut, but I look at Sammy and he pulls faces." } },
    _none = { { id = "tp_none", text = "I don't know. Ask a grown-up. They never know either, but they take longer to say so." } },
  },
}

---------------------------------------------------------------------------
-- Sammy: child ghost of Caer Darrow, Melia's friend, who is sure she cheats and has started to notice things.
---------------------------------------------------------------------------
P:NPC {
  key = "sammy_darrow", id = TODO_NPC("Sammy"), name = "Sammy",
  bible = "bibles/more_folk.md", role = "child", tier = "service",
  communities = { "caer_darrow" }, temper = { "earnest", "worried" }, values = { "fair", "loyal" },
  notices = { "class", "race" },
  impression = {
    first = "Sammy is the ghost of a small boy who races Melia around the fountain at Caer Darrow and loses with great dignity. He has noticed more than she has, and he keeps running so that he will not have to think about it.",
    third = "{name} met Sammy, the ghost of a little boy playing by the fountain at Caer Darrow.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back! Now you can be the judge, because Melia won't cheat if a grown-up is watching, probably." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. You took Melia's side last time, so I'm not talking to you, except to say that." },
    { id = "g_default", text = "She cheated! Did you see? You were standing right there, you must have seen." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, hello. I still haven't won. I nearly did, and then she tripped me, by accident she says." },
    { id = "g_soldier", when = { class = { "WARRIOR", "PALADIN" } }, text = "Are you a real soldier? With a real sword? Can I hold it? Only for a second. I'll be careful." },
  },

  notice = {
    { id = "n_mage", cat = "class", when = { class = { "MAGE", "WARLOCK", "PRIEST" } },
      text = "Are you from the school? No, you're not, your robe's the wrong colour. Good. I don't like the ones from the school." },
    { id = "n_scourge", cat = "race", when = { race = "Scourge" },
      text = "You look like the men who carry things out of Lord Barov's cellar at night. But you've got nicer eyes. Are you ill as well?" },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "Are you a friend of Mister Frostwake's? He's nice. His forge used to be all orange inside. It's grey now, and he hasn't noticed." },
  },

  start = "hello",
  nodes = {
    x3_mag = {
      lines = {
        { id = "x3_mag_1", text = "He has, and that's the strangest thing of all, because he used to shout at us every single day about the square not being a racetrack. Now he just stands by the well with his book open, and the page never turns, because I've watched it." },
      },
      choices = {
        { text = "Have you tried talking to him?", next = "x3_mag2" },
        { text = "Maybe he's just tired of shouting. Something else?", next = "BACK", reply = "Maybe, but grown-ups don't get tired of shouting. They get tired of listening, Uncle says." },
      },
    },
    x3_mag2 = {
      lines = {
        { id = "x3_mag2_1", text = "Once, and he looked at me like he was trying to remember my name, and then he said \"the square is not a racetrack\" very quietly, like it was a prayer. I didn't like it, so I went back to racing, because racing's better than thinking." },
      },
      choices = {
        { text = "Racing is a good way not to think. Ask me something else.", next = "BACK" },
        { text = "You're braver than you know, Sammy.", next = "BACK", reply = "Uncle says brave is when you're scared and you do it anyway, so I suppose I'm brave quite a lot lately.", fx = { trait = { kind = 1 } } },
      },
    },
    x3_fought = {
      lines = {
        { id = "x3_fought_1", text = "Do you think so? Uncle says you have to be brave and keep your boots clean, and I'm very good at boots. Have you ever fought something real, not pretend, like a bear or a bandit or a proper knight?" },
      },
      choices = {
        { text = "Bears, bandits and worse. It's mostly mud and fear.", next = "BACK", reply = "Mud and fear? Uncle never told me about the fear, so I think he didn't want me to know.", fx = { trait = { honest = 1 } } },
        { text = "A few things. What would you fight, if you could?", next = "x3_fought2" },
        { text = "Only dragons, and I always win.", next = "BACK", reply = "You're making that up, I can tell, because your mouth went funny. That's all right, Uncle makes things up too.", fx = { trait = { witty = 1 } } },
      },
    },
    x3_fought2 = {
      lines = {
        { id = "x3_fought2_1", text = "Whatever comes off the tall thin man at the school, the cold thing, I mean. I'd stand at the door with Uncle's cannon and tell it to go back where it came from, and it would have to, because a guardsman said so." },
      },
      choices = {
        { text = "I'd stand there with you. What else is on your mind?", next = "BACK" },
        { text = "Go on, Sammy, the race is waiting.", next = "END" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Sammy. I'm racing Melia, and she always says go when she's already going. I'm not cross. I just think there should be rules." },
        { id = "h_soldier", when = { class = { "WARRIOR", "PALADIN", "HUNTER" } }, text = "I'm Sammy. When I'm big I'm going to be a guardsman like my uncle, up on the wall with the cannon. He lets me polish his helmet. He hasn't come down for his dinner in a long time, though." },
      },
      again = {
        { id = "h_again", text = "What is it? I've got to watch her or she'll start." },
        { id = "h_again2", text = "She's tying her shoe, so we've got a minute." },
        { id = "h_again3", text = "Yes? Be quick, before Melia says go without me again." },
      },
      choices = {
        { text = "Does Melia really cheat?", next = "cheat" },
        { text = "Have you noticed anything odd lately?", next = "odd" },
        { text = "Tell me about your uncle on the wall.", next = "uncle" },
        { text = "Don't you like the school?", next = "school" },
        { text = "Here. Hold the hilt, carefully.", next = "sword", when = { class = { "WARRIOR", "PALADIN" } } },
        { text = "I'm not ill, Sammy. I'm only different.", next = "ill", when = { race = "Scourge" } },
        { text = "What will you do when the race is done?", next = "w9_after" },
        { text = "Melia says the magistrate has stopped shouting at you.", next = "x3_mag" },
        { text = "You'll make a fine guardsman one day, Sammy.", next = "x3_fought" },
        { text = "Good luck in the race, Sammy.", next = "END" },
      },
    },

    w9_after = {
      lines = { { id = "w9_after_d", text = "Go home for supper, I think, only I've been thinking that for a while and I haven't been hungry once. Mum always calls from the window when the bells ring, and the bells haven't rung, so we just keep racing." } },
      choices = {
        { text = "When did the bells last ring?", next = "w9_after2" },
        { text = "Maybe she's calling and you can't hear.", next = "BACK", reply = "Maybe. Rory says I shouldn't think about it too much, and I'm trying, but it's very hard." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    w9_after2 = {
      lines = { { id = "w9_after2_d", text = "I don't remember, and that's the bit I don't like. Rory says I shouldn't think about it too much, and I'm trying, but it's very hard not to think about something once someone's told you not to." } },
      choices = {
        { text = "You're a brave lad, Sammy.", next = "BACK", reply = "Uncle says brave is when you're scared and you run anyway. I run a lot." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    cheat = {
      lines = { { id = "c_default", text = "She starts early. Every time. And when I say so, she says I pushed her at the corner, and I only pushed her once, a long time ago, and I said sorry. But she's my friend, so I keep racing." } },
      choices = {
        { text = "You could refuse to race until she's fair.", next = "BACK", reply = "But then we'd stop racing, and if we stopped there'd be nothing to do but go home, and it's quiet at home." },
        { text = "Why keep racing, if it's not fair?", next = "cheat2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    cheat2 = {
      big = true,
      lines = { { id = "c2_default", text = "Is that silly? I'd rather lose. If I won, there'd be nothing to do but go home, and it's quiet at home." } },
      choices = {
        { text = "No. Stay with your friend. That matters more.", next = "BACK", reply = "I thought so. I'll tell her I don't mind losing. She won't believe me.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "A bit. Rules matter, even between friends.", next = "BACK", reply = "I know. I'll say it to her again. She'll say guh isn't the same as go.", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    odd = {
      lines = { { id = "o_default", text = "The ferry hasn't come. And the birds have stopped. And I knocked at the baker's and he gave me a bun, and it was the same bun as yesterday, I'm nearly sure, with the same burnt bit." } },
      choices = {
        { text = "Have you told anyone?", next = "odd2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    odd2 = {
      lines = { { id = "o2_default", text = "I told Rory, the fisherman, because he listens. He went all quiet, and then he said I was a sharp lad and I should go and play as long as I could. So I am. I don't think he meant it in a nice way, but he gave me a fish hook." } },
      choices = {
        { text = "He meant it kindly, I think.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    uncle = {
      lines = { { id = "u_default", text = "He's a guardsman. He's got a cannon that can shoot right across the lake, and he's never fired it, not once, because nobody's ever attacked. He says that's the best kind of cannon. I'd fire it, if it was mine." } },
      choices = {
        { text = "He sounds like a wise man.", next = "BACK", reply = "He is. He's just a bit slow coming down for dinner. I've saved him a bun." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    school = {
      lines = { { id = "s_default", text = "The big boys go in and they don't come out to play any more. And there's a tall thin man who walks to the door at night, and the cold comes off him like when you open the ice house. I hid behind the fountain. He looked right at it." } },
      choices = {
        { text = "Stay away from that door, Sammy.", next = "BACK", reply = "I will. I do. I told Melia, and she said I made it up to get out of racing.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    sword = {
      lines = { { id = "w_default", text = "Oh! It's heavy. It's really heavy. Uncle's is lighter, I think, or maybe I was littler. When I'm a guardsman I'm going to have one just like this, and nobody's going to make Melia's mother cough any more." } },
      choices = {
        { text = "You'll be a fine guardsman.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ill = {
      lines = { { id = "i_default", text = "Different how? Like the men from the cellar? They don't talk. You talk. So you're a different kind of different. That's all right, then. Do you want to say go for us? Melia won't let me." } },
      choices = {
        { text = "Ready. Set. GO!", next = "BACK", reply = "HEY! No fair! She went on the ready! You saw that, didn't you?", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    scholomance = { { id = "tp_schol", text = "I don't like it. It used to have a bell for lessons. Now it hasn't got a bell." } },
    background = { { id = "tp_bg", text = "I'm eight. I live over the chandler's with my uncle, who's a guardsman, and I'm going to be one too." } },
    advice = { { id = "tp_ad", text = "If you're racing Melia, go on the ready. It's the only way." } },
    scourge = { { id = "tp_scourge", text = "I don't know what that is. Is it why the birds stopped?" } },
    holy_light = { { id = "tp_light", text = "The priest said the Light looks after children specially. I've been saying my prayers twice, just in case once isn't enough." } },
    _none = { { id = "tp_none", text = "I don't know that. I know about racing, and cannons, a bit." } },
  },
}
