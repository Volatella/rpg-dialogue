-- Abercrombie, the hermit of Raven Hill. Voice: bibles/abercrombie.md
-- Canon secret: he is building Stitches. He is kind, grateful, slightly too interested in
-- your health, and never says what the supplies are for until the note is read.
local P = RPGDialogueAPI:Pack("rpgd.duskwood")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "abercrombie", id = TODO_NPC("Abercrombie"), name = "Abercrombie",
  bible = "bibles/abercrombie.md", role = "questgiver", tier = "quest",
  communities = { "raven_hill" }, temper = { "steady" }, values = { "kind", "curious" },
  notices = { "body", "craft" },

  impression = {
    first = "Something about his hut makes my skin crawl.",
    third = "{name} visited Abercrombie, an old hermit near Raven Hill who lives alone and talks fondly of his late wife.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "My dearest, most understanding friend! Come in, come in, and see how the work has grown since your last visit." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, you. I'm rather busy with my... project. Perhaps another time, when you're more understanding." },
    { id = "g_op_necro", when = { opinion = { topic = "necromancy", stance = "tempting" } }, text = "Ah, my understanding friend! Do come in. The work has come along wonderfully since we talked, and I'd so like a second opinion." },
    { id = "g_hermit", text = "A visitor, how lovely! I don't get many, dear, not living ones." },
    { id = "g_supplies", when = { questActive = TODO_QUEST("Supplies from Darkshire") }, text = "Back from Darkshire already, dear? No, of course not; everyone's so slow these days, though I'm not, not anymore." },
    { id = "g_after", when = { questDone = TODO_QUEST("Translation to Ello") }, text = "Oh, hello again, dear. It's been a busy week, and a busy week for everyone, I hear." },
  },

  notice = {
    { id = "n_big", cat = "body", when = { class = "WARRIOR" },
      text = "My, what a frame you have, such good broad shoulders! I do admire a well-made body, professionally speaking, since I was an alchemist." },
    { id = "n_alchemy", cat = "craft", when = { profession = "Alchemy" },
      text = "A fellow alchemist! Oh, we must talk sometime about preservation; it's a small hobby of mine, though it's getting bigger." },
    { id = "n_hurt", cat = "body", when = { durability = { max = 0.25 } },
      text = "You're in pieces, dear, so do be careful out there. It would be such a waste." },
  },

  start = "hello",
  nodes = {
    op_dead = {
      lines = {
        { id = "op_dead_a", text = "Would they, dear? The priests in Darkshire say so, and they say it very firmly, with their hands folded. But I've always thought that love is a sort of craft, and a craftsman doesn't stop just because the work is difficult. What do you think?" },
      },
      choices = {
        { text = "The dead should rest. Holding on only hurts the living.", next = "op_dead_1", fx = { opinion = { undeath = "abomination", necromancy = "forbid" }, align = { light = 1 }, affinity = -2 } },
        { text = "If I could bring someone back, I would. Hang the priests.", next = "op_dead_2", fx = { opinion = { necromancy = "tempting", undeath = "acceptable" }, align = { light = -1 }, affinity = 3 } },
        { text = "Love doesn't end, but the body does. Let her go.", next = "op_dead_3", fx = { opinion = { necromancy = "forbid" }, trait = { kind = 1 } } },
        { text = "The Light forbids what you're hinting at. It's a sin.", next = "op_dead_4", when = { class = "PRIEST" }, fx = { opinion = { necromancy = "forbid", the_light = "faith" }, affinity = -2 } },
        { text = "That's between you and the Light, I think.", next = "BACK" },
      },
    },
    op_dead_1 = {
      lines = { { id = "op_dead_r1", text = "Oh. Yes, I suppose that's what they'd say at the Cathedral. Never mind, dear, never mind; it was only an old man's fancy." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    op_dead_2 = {
      lines = { { id = "op_dead_r2", text = "Would you? Would you really? Oh, how lovely to meet someone who understands. Come back soon, dear, and I may have something to show you." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    op_dead_3 = {
      lines = { { id = "op_dead_r3", text = "Let her go. Everyone says it so easily, as if she were a sparrow. You're kind to say it gently, dear, but I'm afraid I'm too old to learn new tricks." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    op_dead_4 = {
      lines = { { id = "op_dead_r4", text = "A sin! Such a heavy word for a little hobby, dear. You priests do so love your heavy words, and you never stay for supper." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Oh, all the time, friend, all the time. The dead are never very far in Duskwood, are they? I find them quite good company, really, once you get used to the smell." } },
      choices = {
        { text = "The dead deserve rest, Abercrombie, not company. Let them go.", next = "BACK", reply = "Let them go? But where would they go, friend, in a wood like this? No, no, I think they're much happier staying near the people who remember them.", fx = { align = { light = 1 } } },
        { text = "Every man finds comfort where he can. I won't judge you.", next = "BACK", reply = "That's very generous of you, very generous indeed, and you'd be surprised how few people say it. Do mind your health out there, you look a little pale.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Trouble me? Oh no, dear, they're quiet company, mostly, though the ghouls do get underfoot. A strong pair of arms like yours could clear a few from the cemetery, and I'd be ever so grateful for the ribs." } },
      choices = {
        { text = "I'll put the dead back in their graves where they belong.", next = "BACK", reply = "Oh, splendid, splendid, though do leave the bodies in one piece if you can manage it. The Watch gets so upset about the mess.", fx = { align = { light = 1 } } },
        { text = "I'll cut them down, and I'll not ask what you want with the bones.", next = "BACK", reply = "Oh, it's just a hobby of mine, nothing to worry over, dear. You're very understanding for a fighting sort, you really are.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, Abercrombie.", next = "BACK" },
      },
    },
    xrogue = {
      lines = { { id = "xro_default", text = "Locked? Oh, those, they're my late wife's things, and I can't bear to see them, so I keep them shut. You won't need to open them, my friend; there's nothing inside but old dresses and memories." } },
      choices = {
        { text = "Of course. I won't pry into a man's grief.", next = "BACK", reply = "You're very kind, you truly are. Not many people understand grief anymore, not since the wolves took everyone who did.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Then you won't mind if I look later.", next = "BACK", reply = "Later? Oh, but there's nothing to see, and I'd be ever so upset, dear. Let's just have some tea instead, shall we?", fx = { align = { honor = -1 } } },
        { text = "Tell me about your wife.", next = "wife" },
      },
    },
    xmage = {
      lines = { { id = "xma_default", text = "Is there? I do a bit of alchemy to pass the long nights, and a man forgets how his own house smells after a while. You mages and your noses, you're worse than the Night Watch." } },
      choices = {
        { text = "Alchemy has rules. I'll trust you follow them.", next = "BACK", reply = "Oh, I follow all the rules, every one, and a few I've made up besides. You needn't worry about old Abercrombie.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Brew what you like. It's no business of mine.", next = "BACK", reply = "Exactly what I always say, exactly. A man's kitchen is his own, and I keep mine very tidy, mostly.", fx = { align = { order = -1 } } },
        { text = "What sort of alchemy?", next = "alchemy" },
      },
    },
    druid_talk = {
      lines = { { id = "dt_default", text = "Are they? I hadn't noticed, truly. An old man needs firewood, and dead wood burns so very nicely. You mustn't go poking about in my garden, though; I've such delicate things growing back there." } },
      choices = {
        { text = "Thank you. Let me ask something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Protecting? Oh, how kind, dear, but nothing up here troubles me, and I trouble nothing back. Do save that hammer for the rude things at the mound, because they took my crate and they've no manners at all." } },
      choices = {
        { text = "Then I'll leave you in peace. It isn't my place to pry.", next = "BACK", reply = "That's very decent of you, very decent. Most visitors poke about the shack as if I'd hidden something in it, which of course I haven't.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll look through those crates of yours before I go.", next = "BACK", reply = "Oh, must you? There's only sawdust and old thread, and I'd hate for you to get it on that lovely armor. Do take some tea first.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you, Abercrombie.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_druidx", when = { class = "DRUID" },
          text = "Oh, a creature of the woods, is it? You'll find little left alive in mine, I'm afraid. Do come in." },
        { id = "h_default", text = "I'm Abercrombie, and I keep to myself up here. My wife and I lived in Raven Hill once, and I stay close to her now, because it's what she'd want." },
        { id = "h_hermit", when = { questActive = TODO_QUEST("The Hermit") },
          text = "Someone sent you to check on me? How thoughtful! I'm perfectly well, dear, and I'm working on something that's coming along nicely." },
        { id = "h_thread", when = { questActive = TODO_QUEST("Deliver the Thread") },
          text = "You've brought the thread, and strong thread too! You can't have too much strong thread, because things come apart otherwise." },
        { id = "h_juice", when = { questActive = TODO_QUEST("Zombie Juice") },
          text = "Smitts brews that zombie juice for me as a little pick-me-up. Don't drink it yourself, mind, because it's not for the living." },
        { id = "h_effigy", when = { questActive = TODO_QUEST("Ghoulish Effigy") },
          text = "I need ghoul ribs, dear, and not the cracked ones, because I need them whole. Big ones, if you can manage it." },
        { id = "h_ogre", when = { questActive = TODO_QUEST("Ogre Thieves") },
          text = "My crate! Those brutes from the mound chased me off and took it, with all my tools and herbs inside, and the herbs are quite irreplaceable." },
        { id = "h_note", key = true, tags = { "news" }, when = { questActive = TODO_QUEST("Note to the Mayor") },
          text = "Take this to the mayor for me, would you? It's only a note, but I'd rather not watch you read it." },
        { id = "h_eliza", when = { questActive = TODO_QUEST("Bride of the Embalmer") },
          text = "Eliza's resting, so don't go near the graves. She doesn't like visitors, and she's, well, particular about her diet." },
        { id = "h_skyborne", when = { race = "Skyborne" },
          text = "My, so slender! Your people are built for the wind, aren't they, with such light bones? Wonderful, professionally speaking." },
        { id = "h_priest", when = { class = "PRIEST" },
          text = "Oh, you're a priest, how nice! You'll say a word for an old man's wife, won't you? From here is fine, dear; from here is best, really." },
        { id = "h_paladin", when = { class = "PALADIN" },
          text = "Oh my, all that shine! Do stand a little further off, dear, because my eyes aren't what they were, and nor is anything else of me." },
        { id = "h_warcl", when = { class = "WARRIOR" }, text = "Oh, a warrior, dear! Such a sturdy build, and all of it still attached, which you can't say for most folk round Raven Hill, not anymore." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Oh, a dwarf who talks to spirits! How lovely. My wife would have liked you. She's just in the next room, resting, so we'll keep our voices down." },
      },
      again = {
        { id = "h_again", text = "More questions? How lovely, since nobody asks me anything anymore." },
        { id = "h_again2", text = "Stay a while, dear. I've time, a great deal of time." },
      },
      choices = {
        { text = "The trees around your shack are dead, and not from age.", next = "druid_talk", when = { class = "DRUID" } },
        { text = "You look busy with some work of your own.", next = "work" },
        { text = "Tell me about your wife.", next = "wife" },
        { text = "Don't the dead bother you, up here?", next = "dead" },
        { text = "Darkshire's a long walk from here.", next = "town" },
        { text = "Let me say the rites at her grave.", next = "priest", when = { class = "PRIEST" } },
        { text = "I know necromancy when I smell it.", next = "warlock", when = { class = "WARLOCK" } },
        { text = "What do you preserve, exactly?", next = "alchemy", when = { profession = "Alchemy" } },
        { text = "My pet won't come near your hut.", next = "hunter", when = { class = "HUNTER", pet = { type = "Beast" } } },
        { text = "You've a lot of locked crates for a lonely old man.", next = "xrogue", when = { class = "ROGUE" } },
        { text = "There's a strange smell of preservatives here, Abercrombie.", next = "xmage", when = { class = "MAGE" } },
        { text = "Do the dead around Raven Hill trouble you, old man?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "You live alone among the graves. You need protecting, old man.", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do you ever feel the spirits near your hut, Abercrombie?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Goodbye, Abercrombie.", next = "END" },
      },
    },

    work = {
      lines = {
        { id = "w_default", text = "It's a surprise for Darkshire. They've been so unkind about my hobbies, and I want to show them what I can make." },
        { id = "w_after", when = { questDone = TODO_QUEST("Translation to Ello") },
          text = "Nothing at all, dear, nothing. A garden, perhaps, or something else that stays where it's put." },
      },
      choices = {
        { text = "I'm sure they'll love it.", next = "BACK", fx = { affinity = 1 } },
        { text = "Something about this feels wrong.", next = "wrong", fx = { trait = { skeptical = 1 } } },
        { text = "There's thread strung all over this place.", next = "work_thread" },
      },
    },
    wrong = {
      lines = { { id = "wr_default", text = "Wrong? No, dear, only unfinished, and people always confuse the two." } },
      choices = {
        { text = "Unfinished how?", next = "wrong_more" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    wrong_more = {
      big = true,
      lines = {
        { id = "wm_default", text = "A few more parts and a good tight stitch, and then it will be perfectly itself. Oh, I've said too much, but I always say too much to kind faces." },
      },
      choices = {
        { text = "Then say a little more.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "I'll leave you to it.", next = "BACK", fx = { trait = { cautious = 1 } } },
      },
    },
    work_thread = {
      lines = {
        { id = "wt_default", text = "It's for the doors and windows, dear, strung across to keep unwanted spirits out. One can't be too careful, living beside a cemetery." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    wife = {
      big = true,
      lines = {
        { id = "wf_default", text = "Eliza was kind and clever and beautiful, and then she was gone. I couldn't bear it, so I didn't, and let's leave it there." },
      },
      choices = {
        { text = "I'm sorry for your loss.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "What do you mean, you didn't?", next = "didnt", fx = { trait = { curious = 1 } } },
      },
    },
    didnt = {
      lines = { { id = "d_default", text = "I didn't bear the grief, dear, that's all I meant. I'm a hermit, and we're allowed to be strange about such things." } },
      choices = {
        { text = "Some would say grief should end at the grave.", next = "op_dead" },
        { text = "Strange how?", next = "didnt_strange" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    didnt_strange = {
      lines = {
        { id = "ds_default", text = "I keep her close, very close, just behind the shack. She was always particular about visitors, and she's grown more so." },
      },
      choices = {
        { text = "Behind the shack?", next = "BACK", fx = { trait = { curious = 1 }, learn = { "embalmer" } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    dead = {
      lines = {
        { id = "de_default", text = "Oh, they come knocking, and a pack of bone chewers pounded on my walls only yesterday, which was very rude of them. I'm making a scarecrow for them, a ghoulish one." },
      },
      choices = {
        { text = "A scarecrow, out of what?", next = "dead_effigy" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    dead_effigy = {
      lines = {
        { id = "dd_default", text = "Ghoul ribs, dear, because like calls to like, and then like goes away. That's the theory, at least, and I'm terribly fond of the theory." },
      },
      choices = {
        { text = "That's ingenious.", next = "BACK", fx = { affinity = 1 } },
        { text = "That's disgusting.", next = "BACK", fx = { affinity = -1 } },
      },
    },

    town = {
      lines = {
        { id = "to_default", text = "It's a long road, and I'm not getting any younger. Besides, Darkshire has been unkind about my hobbies, with all its whispers and its looks." },
      },
      choices = {
        { text = "Darkshire's folk seem to talk about you.", next = "town_unkind" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    town_unkind = {
      lines = {
        { id = "tu_default", text = "Oh, everyone, a little, but never mind that. The mayor and I are old friends, you know, and I'm writing him a note that will clear everything up." },
      },
      choices = {
        { text = "The mayor's your friend?", next = "BACK", fx = { trait = { skeptical = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    priest = {
      lines = {
        { id = "pr_default", text = "Oh, how kind, but no. She's sleeping, and she doesn't care for visitors, so pray from here, or better yet, pray for me, since I'm the one still up and about." },
      },
      choices = {
        { text = "Why can't I see her grave?", next = "priest_grave" },
        { text = "Then I'll pray for you both.", next = "BACK", reply = "Both of us? Oh, she'd like that, I think, though she never was one for prayers. Thank you, dear, you're very kind.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Then I'll save my prayers for someone who wants them.", next = "BACK", reply = "Well, that's fair, and I hardly blame you, though she might have liked one. Do pray for yourself, then, you look a bit peaky.", fx = { align = { light = -1 } } },
      },
    },
    priest_grave = {
      lines = {
        { id = "pg_default", text = "You'd only be disappointed, dear, and I did ask you nicely. It's a very plain grave. All the effort went elsewhere." },
      },
      choices = {
        { text = "The dead should be left to rest.", next = "BACK", reply = "Rest is exactly what she's getting, dear, a very long and peaceful rest. I'd never disturb her, never, I promise you.", fx = { affinity = -1, align = { light = 1 }, trait = { pious = 1 } } },
        { text = "The dead don't much care how they're kept.", next = "BACK", reply = "No, they don't, do they? I've always thought so, though people do get so touchy about it. You and I would get along, I think.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK", fx = { trait = { cautious = 1 } } },
      },
    },

    warlock = {
      lines = {
        { id = "wl_default", text = "Necromancy? Dear me, such a big word for a little hobby. You'll keep it between us, won't you, one dabbler to another?" },
      },
      choices = {
        { text = "Your secret's safe.", next = "BACK", reply = "Oh, splendid, I knew you'd understand. We dabblers must stick together, mustn't we, since nobody else will have us.", fx = { affinity = 2, align = { light = -1 } } },
        { text = "The Night Watch will hear of it.", next = "BACK", reply = "The Watch? Oh, you wouldn't do that to a lonely old man, would you? Besides, they've so much else to worry about just now.", fx = { affinity = -3, align = { order = 1 } } },
      },
    },
    alchemy = {
      lines = {
        { id = "al_default", text = "Everything, given time: flowers, fruit, even feelings. The trick is the heart, because you must keep the heart going... oh, I'm rambling again." },
      },
      choices = {
        { text = "Keep the heart going?", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hunter = {
      lines = { { id = "hu_default", text = "Ah, they never do, animals; it's the smell of my preserving, I expect, all that salt and vinegar. My dear wife's cat wouldn't come in either, and she used to say it was the most sensible creature on Raven Hill." } },
      choices = {
        { text = "Animals know things we don't.", next = "BACK", fx = { trait = { skeptical = 1 } } },
        { text = "What are you preserving?", next = "work" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You're the only one who truly understands, my friend. Everyone else runs away screaming, but you stay and listen." },
    },
    grievance = {
      { id = "dp_gv", text = "You've been unkind about my work, and I don't take kindly to that. I've made friends out of less." },
    },
    knows = {
      { id = "tp_knows", text = "Oh, an old hermit hears all sorts out here, you know, with only the crows for company. Ask me about any of this, and I'll put the kettle on." },
    },
    background = { { id = "tp_bg", text = "I'm just an old alchemist who outlived his wife, though 'outlived' is rather a strong word." } },
    advice = { { id = "tp_ad", text = "Keep your strength up and your stitches tight, dear, because things come apart otherwise." } },
    night_watch = { { id = "tp_watch", text = "Brave souls, the Watch, but so very fragile." } },
    worgen = { { id = "tp_worgen", text = "They don't bother me, dear, since I'm not much of a meal anymore." } },
    stalvan = { { id = "tp_stalvan", text = "Old Mistmantle? He was before my time up here, which is a shame, because I'd have liked to meet him." } },
    morbent_fel = { { id = "tp_morbent", text = "The fellow on the hill? Crude work, all bones and no heart, and I'd never let anything of mine go out looking like that." } },
    embalmer = { { id = "tp_embalmer", text = "It's a silly story they tell children in Darkshire, and I've always thought the ending was unkind." } },
    _none = { { id = "tp_none", text = "Oh, I wouldn't know about that, dear. I'm out of touch up here, pleasantly out of touch." } },
    raven_hill = { { id = "tp_raven_hill", text = "Raven Hill was a lovely little village once, dear, with a church and a well and my Eliza's garden. It's quieter now, and the cemetery's grown, as cemeteries do." } },
    scourge = { { id = "tp_scourge", text = "They say in Lordaeron the dead get up and walk about at somebody else's bidding, which seems terribly rude to them, dear. Here, at least, our dead only get up for love." } },
    holy_light = { { id = "tp_holy_light", text = "Eliza used to take me to the chapel every week to hear about the Light, and I'd sit at the back counting herbs in my head. I miss those mornings more than I can say." } },
    dark_riders = { { id = "tp_dark_riders", text = "Those riders come through the hills on black horses some nights, dear, and I draw the curtains and keep very still. They've never knocked, and I pray they never will." } },
  },
}
