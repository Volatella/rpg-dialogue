-- Feralas: Feathermoon Stronghold on Sardor Isle (Alliance) and Camp Mojache (Horde). Voice: bibles/feralas.md
local P = RPGDialogueAPI:Pack("rpgd.feralas")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "shandris", id = TODO_NPC("Shandris Feathermoon"), name = "Shandris Feathermoon",
  bible = "bibles/feralas.md", role = "soldier", tier = "major",
  prejudice = { { class = "WARLOCK", amount = 15, why = "the Legion's tools; her family died in the War of the Ancients" }, { class = "MAGE", amount = 8, why = "the Highborne's arcane hunger brought the Legion" } },
  communities = { "feathermoon" }, temper = { "intent" }, values = { "loyal", "dutiful", "brave" },
  likesTone = "blunt",
  notices = { "class", "race", "lock_armor", "lock_taint" },

  impression = {
    first = "Her loyalty to the High Priestess runs deeper than duty.",
    third = "{name} met Shandris Feathermoon, General of the Sentinels, who holds Feathermoon Stronghold for the High Priestess.",
  },

  greetings = {
    { id = "g_hu_prej", when = { race = "Human" }, priority = 5,
      text = "A human, at Feathermoon. You're far from Theramore, which I'll count in your favour." },
    { id = "g_hu_soft", when = { race = "Human", npcFlagBefore = "shandris_human_soft" }, priority = 10,
      text = "Ishnu-alah. You've earned your place at Feathermoon, human, and the Sentinels know it." },
    { id = "g_pj_lock", when = { prejudiced = true, class = "WARLOCK" }, text = "Warlock. The sisters on the dock have orders to let you pass, and they will, but every bow on Feathermoon will know where you're standing until you leave it." },
    { id = "g_pj_mage", when = { prejudiced = true, class = "MAGE" }, text = "So a mage comes to my gate. The Highborne who ruled my people were mages too, and they spoke as softly as you will, right up until the sky burned." },
    { id = "g_pj_over", when = { prejudiced = "overcome" }, text = "I've watched you closely since you first came, and I meant to keep watching until you gave me a reason. You never gave me one, and the High Priestess would tell me to say so aloud." },
    { id = "g_isle", text = "Ishnu-alah, and welcome to Sardor Isle. Keep your bow strung and your eyes on the water; that's all I ask of anyone here." },
    { id = "g_back", when = { metBefore = true }, text = "You've come back across the water, good. Now report." },
    { id = "g_scout", when = { origin = "nightelf_sentinel_scout" }, text = "A scout off Ashenvale's borders, this far south. You left the Sentinels' paths to watch the rest of the world, I'm told, and I don't approve, but a scout's eyes are a scout's eyes, so report as if you'd never left." },
    { id = "g_away", when = { away = 14 }, text = "You've been gone from the isle {away}, and the naga have tested our shores more than once in that time. Report, and then rest, because I'll need you sharp." },
    { id = "g_away_long", when = { away = 60 }, text = "You've been away {away}, and I had begun to count you among those the forest kept, as Feralas keeps so many. I'm glad to be wrong, and the High Priestess will be glad to hear it." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown considerably since you last stood on this isle, and I can see it in how you carry your weapon. I have harder errands than the ones I gave you before, if you want them." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "Word on the isle is that one of my people caught you in a lie, and Sentinels share such things quickly. Speak truly to me, or don't speak at all." },
    { id = "g_word_threat", when = { word = "intimidated" }, text = "I hear you frightened one of the Feathermoon folk, and I won't have our own people cowed on our own island. Turn that temper on the Gordunni instead." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = { "HUNTER", "WARRIOR" } },
      text = "You carry yourself like someone who's held a line. Feralas will test that, and so will I." },
    { id = "n_kaldorei", cat = "race", when = { race = "NightElf" },
      text = "{g:Brother|Sister} of the kaldorei, the Sentinels can always use another. Think on it." },
    { id = "n_lock_armor", cat = "lock_armor", when = { class = "WARLOCK", aura = { 687, 696, 706, 1086, 11733, 11734, 11735 } },
      text = "You wear demon hide like a cloak, and I have seen it worn on the flesh of satyrs in Eldre'Thalas, grown into their own skin. Keep it fastened while you stand in my stronghold, because my Sentinels shoot at that shape on sight." },
    { id = "n_lock_taint", cat = "lock_taint", when = { class = "WARLOCK", taint = { min = 30 } },
      text = "There is fel in your blood, warlock, more than your craft needs, and I can see it in the colour of your eyes. That is how the Highborne began, and you know how they ended, so I will not tell you again." },
  },

  start = "hello",
  nodes = {
    -- Humans (human patch): torn view of humans; Persuade softener sets shandris_human_soft.
    hu_view = {
      lines = {
        { id = "huv_default", key = true,
          text = "I fought beside them on Hyjal's slopes, and Proudmoore's soldiers held their line when many would have broken. I respect that, but I've also watched her settlers cut the Dustwallow for timber and build on land my people never offered, and I've stopped calling it a misunderstanding." },
        { id = "huv_human", when = { race = "Human" },
          text = "I fought beside your people at Hyjal, and Proudmoore's soldiers held well. But her settlers cut the Dustwallow and built on land we never offered." },
      },
      choices = {
        { text = "Have you spoken to Proudmoore about it?", next = "hu_view2" },
        { text = "Respect and resentment, both at once, General?", next = "sa_both" },
        { text = "I had something else on my mind, General.", next = "BACK" },
      },
    },
    sa_both = {
      lines = {
        { id = "sa_both_a", text = "Both, and I see no contradiction in it. A sentinel can honour a brave soldier and still bar the road to her settlers, and I have done each of those in the same week." },
      },
      choices = { { text = "I understand, General.", next = "BACK" } },
    },
    hu_view2 = {
      big = true,
      lines = {
        { id = "huv2_default",
          text = "I've sent word, and she replies with courtesy and does not move her walls. Humans are brave and they are many and they grow faster than any forest, and I fear that in a few hundred years they will cover Kalimdor as they covered Lordaeron, and call it the Alliance." },
      },
      choices = {
        { text = "Kaldorei land must be defended, even from allies.", next = "BACK",
          reply = "Yes, and I'll do it gently while I can and less gently when I must.",
          fx = { align = { order = 1 }, opinion = { humans = "distrust" } } },
        { text = "Theramore is a refuge, not a conquest. Give them room.", next = "BACK",
          reply = "A refuge with walls and harbours, but I hear you. I'll try to remember what they fled from.",
          fx = { align = { order = -1 }, opinion = { humans = "respect" } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hu_x = {
      lines = {
        { id = "hux_default", key = true,
          text = "Not an invader, not yet, but a guest who has never asked to stay. Proudmoore's people came fleeing a war, and I don't grudge them shelter, but they cut, and build, and multiply, and they have never once asked whose land it was." },
      },
      choices = {
        { text = "Let me carry your words to Theramore myself.", tag = "Persuade", next = "hu_x_soft",
          check = { pass = { any = { { disposition = { min = 55 } }, { class = { "WARRIOR", "PALADIN", "HUNTER" } } } } },
          fail = { next = "hu_x_fail", fx = { affinity = -1 } } },
        { text = "Kalimdor's big enough for everyone, General.", next = "BACK",
          reply = "It is today. My people have seen many todays, and they do not last.", fx = { affinity = -1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hu_x_soft = {
      lines = {
        { id = "huxs_default", key = true, fx = { npcFlag = { set = { "shandris_human_soft" } } },
          text = "You'd carry them? Then tell Proudmoore the Sentinels remember Hyjal, and that we'd rather keep remembering it as friends. That's as gentle as I can make it, and you'll tell her I said so." },
      },
      choices = {
        { text = "I'll tell her exactly that, General.", next = "BACK", fx = { affinity = 2 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hu_x_fail = {
      lines = {
        { id = "huxf_default", text = "Kind of you, but Theramore doesn't listen to messengers, it listens to armies. Come back when you've a voice they'd hear." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
        { text = "Farewell, General.", next = "END" },
      },
    },
    pj_shandris = {
      lines = { { id = "pj_shandris_default", text = "I judge it by what it did. I was a girl when the Highborne opened the way for the Legion, and I lost my family in the burning that followed, so forgive me if I don't wait to learn which kind of {class} you are." } },
      choices = {
        { text = "What happened to your family, General?", next = "pj_shandris2" },
        { text = "I answer to the Alliance's law, General, like any Sentinel.", next = "BACK", reply = "Answer well, and I will see it, and in time perhaps I will stop watching your hands.", fx = { align = { order = 1 } } },
        { text = "I answer to no one for my craft, least of all you.", next = "BACK", reply = "On my island, you will answer to me. I would rather we never had to test that.", fx = { align = { order = -1 } } },
        { text = "I'll give you no reason to draw, General.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    pj_shandris2 = {
      lines = { { id = "pj_shandris2_default", text = "Demons came through the trees at night, and my mother hid me under an overturned cart and went out to meet them. The High Priestess found me there days later, and I haven't lowered my bow near the Legion's tools since." } },
      choices = {
        { text = "I'm sorry for your mother. I'll keep my distance from your sisters.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    op_tyrande = {
      lines = {
        { id = "opt_q", text = "Strangers who come to Feathermoon have usually heard of her, and most of them have opinions they keep behind their teeth. I would rather hear yours aloud. What do you think of Tyrande Whisperwind?" },
        { id = "opt_q_h", when = { faction = "Horde" }, text = "You serve the Horde, and the High Priestess has sent Sentinels against your kind in Ashenvale. So tell me what the Horde says of her, since I doubt I'll hear it from anyone else." },
      },
      choices = {
        { text = "She's a true leader. Elune speaks through her.", next = "op_tyrande_r1", fx = { affinity = 2, align = { light = 1 }, opinion = { tyrande = "admire" } } },
        { text = "She's cold, and her Sentinels shoot first and ask later.", next = "op_tyrande_r2", fx = { affinity = -2, align = { light = -1 }, opinion = { tyrande = "distrust" } } },
        { text = "She's a priestess leading a war. That's hard to do well.", next = "op_tyrande_r3", fx = { trait = { curious = 1 }, opinion = { tyrande = "mixed" } } },
        { text = "The High Priestess is the reason we still stand. I'd follow her anywhere.", next = "op_tyrande_r4", fx = { affinity = 3, opinion = { tyrande = "loyal" } }, when = { race = "NightElf" } },
        { text = "She defends her forests. I can respect an enemy who does that.", next = "op_tyrande_r5", fx = { affinity = 1, opinion = { tyrande = "respect" } }, when = { faction = "Horde" } },
        { text = "I'd sooner not speak of her, General.", next = "BACK" },
      },
    },
    op_tyrande_r1 = {
      lines = {
        { id = "op_tyrande_r1", text = "She is, and it is good to hear an outsider say it plainly. Remember it when you see her in the Temple of the Moon." },
      },
      choices = {
        { text = "Can we turn to something else, General?", next = "BACK" },
      },
    },
    op_tyrande_r2 = {
      lines = {
        { id = "op_tyrande_r2", text = "Cold? She held our people together through the War of the Ancients and the Third War both. Be glad you have never needed to know how." },
      },
      choices = {
        { text = "I had something else on my mind, General.", next = "BACK" },
      },
    },
    op_tyrande_r3 = {
      lines = {
        { id = "op_tyrande_r3", text = "She does it anyway, because Malfurion sleeps and someone must. I will not pretend that costs her nothing." },
      },
      choices = {
        { text = "Can we turn to something else, General?", next = "BACK" },
      },
    },
    op_tyrande_r4 = {
      lines = {
        { id = "op_tyrande_r4", text = "Then we share a vow, kaldorei, and you are welcome at my side whenever the naga come up out of the water." },
      },
      choices = {
        { text = "Let me take this another way, General.", next = "BACK" },
      },
    },
    op_tyrande_r5 = {
      lines = {
        { id = "op_tyrande_r5", text = "That is more grace than I expected from the Horde. I will not return it in Ashenvale, but I will remember it here." },
      },
      choices = {
        { text = "Let me take this another way, General.", next = "BACK" },
      },
    },
    xpt_shandris = {
      big = true,
      lines = { { id = "xpt_shandris_default", text = "We trust them a little more, which is all anyone should ask of a Sentinel. The humans fought beside us at Hyjal, and I honor that, but this forest was ours for ten thousand years before any of them crossed the sea." } },
      choices = {
        { text = "Trust has to be earned, General. That's only fair.", next = "BACK", reply = "It is. I have lost too many sisters to trust that came quickly, and I will not lose more on Sardor Isle.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "We bled at Hyjal too. Your caution insults your allies.", next = "BACK", reply = "Perhaps it does, and I will carry that. Were you there when the Highborne opened the gates for the Legion? I was, and they were our allies too.", fx = { align = { order = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "The Sentinels trust those who keep their word. The naga twist the waters around Sardor Isle, and if your spirits can tell me where they gather, you'll have more than my trust." } },
      choices = {
        { text = "I'll scout the naga for you, General.", next = "BACK", reply = "Then Elune guide your spirits. Bring me the place, and my archers will see to the rest.", fx = { align = { order = 1 } } },
        { text = "The spirits aren't scouts. I'll go where they guide me.", next = "BACK", reply = "Then go where they guide you, and if it happens to be toward the naga, I will not complain.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    sky_sh = {
      big = true,
      lines = {
        { id = "ssh_default", text = "A long way from home, and very close to it at once. Eldre'Thalas stands in the hills east of here, and the ogres call it Dire Maul now; what lives in its deepest halls I wouldn't wish on any child of the city." },
        { id = "ssh_order", when = { all = { { race = "Skyborne" }, { faction = "Alliance" } } },
          text = "The High Order went to the Kirin Tor, I hear, looking for the magic your forebears carried out. I'll say it plainly, sky-child: my Sentinels will watch you closely until they understand what you came for." },
      },
      choices = {
        { text = "Watch, then. I've nothing to hide.", next = "BACK", reply = "Nothing to fear from my archers, in that case. They watch everyone who steps off the boat, and they will watch you the same.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Everyone has something to hide, General.", next = "BACK", reply = "Which is exactly why I watch. Few admit it to my face, and I find I like you a little better for it.", fx = { align = { honor = -1 } } },
        { text = "Something must still live in the deepest halls.", next = "sky_sh2" },
      },
    },
    sky_sh2 = {
      lines = {
        { id = "ssh2_default", text = "The Highborne who stayed, or what's left of them, and whatever power they've been drinking for ten thousand years. Your people left before it got that bad, and I'd count that in their favour, if anyone asks me." },
      },
      choices = { { text = "I have another question for you, General.", next = "BACK", fx = { trait = { curious = 1 } } } },
    },
    druid_sh = {
      lines = {
        { id = "dsh_default", text = "Eyes on the coast that don't need a boat. The naga come up out of the sea where my scouts can't follow, and a druid who can swim among them and come back to tell me what {g:he|she} saw is worth a dozen archers on the wall." },
      },
      choices = {
        { text = "I'll scout the waters for you.", next = "BACK", fx = { affinity = 2, standing = { feathermoon = 1 } } },
        { text = "I serve the Circle, not the Sentinels.", next = "BACK", fx = { affinity = -1 } },
      },
    },
    rogue_sh = {
      lines = {
        { id = "rsh_default", text = "Everyone works where my archers can't see them, eventually, so make yourself useful while you're out of sight. The ogres in the Feral Scar keep their chiefs well hidden, and a rogue who learns where would spare my Sentinels many arrows." },
        { id = "rsh_watch", when = { origin = "nightelf_watcher_trained" },
          text = "Watcher-trained, by the look of you. Maiev's people and mine don't always agree, but I've never once known one of you to waste an arrow's worth of effort, so go find me those chiefs." },
      },
      choices = {
        { text = "I'll find the chiefs, and I'll deal with them myself.", next = "BACK", reply = "Then deal with them quietly, and my archers will see their camps fall into confusion by morning.", fx = { align = { honor = -1 }, affinity = 1 } },
        { text = "I'll find them and report back. Your archers can finish it.", next = "BACK", reply = "That is the wiser choice, and I will see your report reaches every archer before the next raid.", fx = { align = { honor = 1 } } },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "You call upon the same powers that broke the world and turned our own kin into the satyrs that haunt Eldre'Thalas. I will judge you by your deeds while you are here, but I will not forget what you are, and neither will my Sentinels." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "You call upon the same powers that broke the world and made our kin into the satyrs of Eldre'Thalas, and you bring a piece of them into my camp. I will judge you by your deeds while you are here, but my Sentinels have their hands on their bows, so keep it at heel, and I will not forget what it is." },
      },
      choices = {
        { text = "I master what I've bound. It doesn't master me.", next = "BACK", reply = "So said the Highborne before they knelt, and I watched them kneel, so forgive me if I wait to see.", fx = { align = { light = -1 } } },
        { text = "I understand your caution. I'll earn your trust.", next = "BACK", reply = "Then earn it slowly. I miss very little on this island, and I will notice.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Then let us speak of other things.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "I distrust what magic does to those who love it too much, and I watched the Highborne love it far too much. The High Priestess has made peace with your people's mages for the sake of the Alliance, and I keep that peace, though I keep my eyes open as I do." } },
      choices = {
        { text = "Magic is a tool. It's the wielder who matters.", next = "BACK", reply = "You may be right, but the wielder is always certain, until the day he is not, and that is what I fear.", fx = { align = { order = -1 } } },
        { text = "Your caution is wise. Magic needs a firm hand.", next = "BACK", reply = "It does. I have known very few mages who believed that, and most of them are buried under Eldre'Thalas.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Watch the Hatecrest where my archers cannot, and tell me what they plan before they plan it. The naga strike from the water without warning, and a quiet blade among them would save Sentinel lives." } },
      choices = {
        { text = "I'll fight for Feathermoon, and gladly.", next = "BACK", reply = "Welcome, then. My Sentinels will be glad of a blade they cannot see coming.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll go where the pay is best, General.", next = "BACK", reply = "Then go to the mainland, where the pay is better and the naga are worse, and see how long it lasts.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "The mainland shore, where the naga come up out of the surf at night, and the camps near the Twin Colossals where the ogres gather. My Sentinels strike and withdraw, but there are times I need someone who will plant their feet and not move." } },
      choices = {
        { text = "I'll hold, and I won't retreat while your Sentinels need me.", next = "BACK", reply = "Hold, and you will stand where my Sentinels stand, and I will see that they remember your name.", fx = { align = { honor = 1 } } },
        { text = "I'll hold while it serves. I'm no use to anyone dead.", next = "BACK", reply = "That is honest, and I will not hold it against you. My Sentinels never had that choice at Hyjal, and I still remember their names.", fx = { align = { honor = -1 } } },
        { text = "Let me ask something else, General.", next = "BACK" },
      },
    },
    xcl_dm = {
      big = true,
      lines = {
        { id = "xcl_dm_default", text = "Less crowded, perhaps, but a city that old is never empty. The Highborne raised it in Azshara's day, and it outlived the Sundering when so much else drowned, and since then the satyrs have nested in its gardens and the ogres in its courts." },
      },
      choices = {
        { text = "Seal it, General, and leave its magic to rot.", next = "BACK", reply = "I have thought the same many times, and if I had the strength, I would seal it with my own hands.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "There's knowledge in those halls, and it's worth the risk.", next = "BACK", reply = "There may be, and I cannot stop you, but I have watched what that knowledge did to the ones who held it first.", fx = { align = { light = -1 } } },
        { text = "Do any Highborne still live inside, General?", next = "xcl_dm2" },
      },
    },
    xcl_dm2 = {
      lines = { { id = "xcl_dm2_default", text = "The ogres whisper that someone in the western halls still lights lamps at night, and my Sentinels have seen lights there that no ogre would bother with. If any of the old Highborne survive, they have hidden from Elune's people for ten thousand years, and I do not think they will be glad to be found." } },
      choices = {
        { text = "Then let them stay hidden, for now.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_hu_prej", when = { race = "Human", ["not"] = { npcFlagBefore = "shandris_human_soft" } },
          text = "I am Shandris Feathermoon. Your people fought well at Hyjal, and they have been building on my people's land ever since, so forgive me if I don't smile." },
        { id = "h_hu_soft", when = { race = "Human", npcFlagBefore = "shandris_human_soft" },
          text = "Welcome back. I've written to Theramore again, more gently this time, because of what you told me." },
        { id = "h_pt_shandris", tags = { "news" }, when = { party = { race = "NightElf" }, faction = "Alliance" },
          text = "You ride with one of my people, I see. I trust {companion} has told you that the forests of Feralas do not forgive carelessness, and that the Sentinels expect better than that from their friends." },
        { id = "h_cl_dm", tags = { "news" }, when = { cleared = "Dire Maul", faction = "Alliance" }, text = "My scouts say you went into the ruins of Eldre'Thalas, the place the ogres call Dire Maul, and came back out of its depths. Few of my Sentinels have walked those halls and lived, and I find I must look at you more carefully now." },
        { id = "h_default", key = true,
          text = "Shandris Feathermoon, General of the Sentinels. This stronghold watches over Feralas for the High Priestess. The naga stir along the coast, and the ogres in the hills; we watch them both." },
        { id = "h_tyrande", when = { heardLine = "tyrande.h_default" },
          text = "You've stood before the High Priestess, so you know why I serve as I do. She found me when I had no one, and I've never left her side since." },
        { id = "h_night", when = { timeOfDay = "night" }, text = "Elune's light on the water. The naga hate it, and that's reason enough for me to love it." },
        { id = "h_warm", when = { disposition = { min = 75 } },
          text = "You're back, and the sisters will be glad of it; so am I, though I'll deny it if Latronicus asks." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "You carry the stench of the Legion, and every Sentinel on this isle can smell it. You stand on Feathermoon by the grace of the Alliance, and by nothing else." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage of the Alliance. Our people remember too well what arcane hunger did to this world, so I will watch your spells as closely as I watch the naga." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "You walk like a Sentinel on the hunt, which I'll take as a compliment to whoever trained you. The naga on the coast are sly, and I have use for anyone who can match them." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin of the Silver Hand on Feathermoon. Pratt McGrubben once wore that tabard, and he tells me your order stands its ground, which is the only praise I give." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Hatecrest", min = 30 } }, text = "My Sentinels report fewer Hatecrest on the shore at night, and they tell me it was you who thinned them. Elune favors those who do the work, and so do I." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A dwarf shaman at Feathermoon. The High Priestess teaches that all things answer to Elune in time, and I am curious what you believe answers you." },
        { id = "h_dd_shalzaru", tags = { "news" }, when = { questDone = TODO_QUEST("Against Lord Shalzaru") }, text = "Latronicus tells me Lord Shalzaru is dead in his hole at Isle of Dread, and that you were the blade that did it. The Hatecrest will choose another royal soon enough, but they'll think twice before they look toward this isle again." },
      },
      again = { { id = "h_again", text = "Report, or ask; either is useful, and the Sentinels have little use for idle words." }, { id = "h_again2", text = "Is there more, or shall I return to the watch?" } },
      choices = {
        { text = "What troubles Feralas?", next = "troubles" },
        { text = "The stronghold carries your name.", next = "name" },
        { text = "You seem devoted to the High Priestess.", next = "tyrande" },
        { text = "Who keeps the watch when you sleep?", next = "watch" },
        { text = "Test my aim, General.", next = "archery", when = { class = { "HUNTER", "WARRIOR" } } },
        { text = "I'd stand with the Sentinels.", next = "sentinels", when = { race = "NightElf" } },
        { text = "A human paladin sells leather here. Odd company for Sentinels.", next = "pratt", when = { race = { "Human", "Dwarf", "Gnome" } } },
        { text = "Elune and the Light. Are they so different?", next = "priest_elune", when = { class = "PRIEST" } },
        { text = "My people came from Eldre'Thalas, General.", next = "sky_sh", when = { race = "Skyborne" } },
        { text = "The Circle sent me. What does Feathermoon need from a druid?", next = "druid_sh", when = { class = "DRUID" } },
        { text = "I work best where your archers can't see me.", next = "rogue_sh", when = { class = "ROGUE" } },
        { text = "I've done nothing to earn your contempt, General.", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "You seem wary of anyone who studies magic, General.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "What would you have a rogue do here, General?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "What ground would you have me hold, General?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do the Sentinels trust a shaman, General?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "I've been through Dire Maul, General. Eldre'Thalas is less crowded now.", next = "xcl_dm", when = { cleared = "Dire Maul", faction = "Alliance" } },
        { text = "Do the Sentinels trust outsiders who travel with your people, General?", next = "xpt_shandris", when = { party = { race = "NightElf" }, faction = "Alliance" } },
        { text = "You judge my craft before you've seen what I do with it.", next = "pj_shandris", when = { prejudiced = true } },
        { text = "I grew up on this isle, General. You may not remember me.", next = "xorig_fmoon", when = { origin = "nightelf_feathermoon_raised" } },
        { text = "They say you are the finest archer of our people.", next = "hnt_finest", when = { class = "HUNTER" } },
        { text = "What do you teach a hunter that the trainers don't?", next = "hnt_teach", when = { class = "HUNTER", minLevel = 40 } },
        { text = "You were at Hyjal, General. What do you remember?", next = "kal_hyjal", when = { race = "NightElf" } },
        { text = "Shen'dralar Highborne still live in Dire Maul. Should we treat with them?", next = "kal_shendralar", when = { race = "NightElf", minLevel = 50 } },
        { text = "Since Nordrassil, we age. Does it frighten you?", next = "kal_age", when = { race = "NightElf", disposition = { min = 60 } } },
        { text = "What do you make of humans, General?", next = "hu_view" },
        { text = "You seem to see Theramore as an invader, General.", next = "hu_x", when = { race = "Human", ["not"] = { npcFlagBefore = "shandris_human_soft" } } },
        { text = "Elune guide your arrows.", next = "END", fx = { affinity = 1, standing = { feathermoon = 1 } } },
      },
    },
    xorig_fmoon = {
      lines = {
        { id = "xfm_default", text = "I remember every child raised on Feathermoon, because there have never been so many that I could forget one. You used to sit on the pier and count the boats in from Auberdine, and you scolded the sailors when they came in late. What brings you home?" },
      },
      choices = {
        { text = "I wanted to see that the isle still holds.", next = "BACK", fx = { affinity = 1, standing = { feathermoon = 1 } } },
        { text = "The world felt too small without the sea around it.", next = "BACK" },
        { text = "Let me take this another way, General.", next = "BACK" },
      },
    },
    troubles = {
      big = true,
      lines = {
        { id = "t_default", text = "The Hatecrest naga hold the ruins of Solarsal, and there are more of them each month. A hive of insects has appeared that has no business being in Feralas, and I've sent word to Gracina Spiritmight in Darnassus. And there are ogres, always ogres." },
      },
      choices = {
        { text = "The naga first.", next = "troubles_naga" },
        { text = "Tell me about the hive.", next = "troubles_hive" },
        { text = "Send me where I'm needed.", next = "BACK", fx = { affinity = 2, trait = { brave = 1 }, standing = { feathermoon = 1 } } },
      },
    },
    troubles_naga = {
      lines = { { id = "tn_default", text = "They crawl out of the sea into the old ruins and call them theirs. Solarsal was ours long before the water rose. I don't intend to let them keep it." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    troubles_hive = {
      lines = { { id = "th_default", text = "Insects the size of sabercats, building where nothing like them has built before. Gracina will know what they are. I'd rather she didn't have to." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { trait = { curious = 1 } } } },
    },
    name = {
      lines = { { id = "n_default", text = "The sisters named it. I didn't argue; it's hard to argue with an entire island's worth of Sentinels. I'd have called it something less vain." } },
      choices = {
        { text = "Like what?", next = "name_like" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    name_like = {
      lines = { { id = "nl_default", text = "The Watch, or the Rock, or anything that sounds like it does its job and doesn't need thanking." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 1 } } },
    },
    tyrande = {
      big = true,
      lines = { { id = "ty_default", text = "She found me alone, a child with no one left, and she took me in. Everything I am, she began. Everything I do, I do so she never has to regret it." } },
      choices = {
        { text = "What do others make of the High Priestess?", next = "op_tyrande" },
        { text = "She must be proud of you.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "That's a heavy debt to carry.", next = "tyrande_debt" },
      },
    },
    tyrande_debt = {
      lines = { { id = "td_default", text = "It isn't a debt, because debts get paid off. This is a vow, and vows don't end." } },
      choices = {
        { text = "A vow like that deserves respect.", next = "BACK", reply = "Thank you, and I will carry it, because the High Priestess has never once asked me to set it down.", fx = { align = { honor = 1 } } },
        { text = "Even vows can be broken when they stop making sense.", next = "BACK", reply = "Perhaps they can, but I have never found a reason, and ten thousand years is a long time to look.", fx = { align = { honor = -1 } } },
        { text = "You'd rather be at her side in Darnassus.", tag = "Persuade", next = "tyrande_far",
          check = { pass = { any = { { disposition = { min = 65 } }, { heardLine = "tyrande.h_default" }, { trait = "brave" } } } },
          fail = { next = "tyrande_no", fx = { affinity = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    watch = {
      lines = { { id = "w_default", key = true, text = "Latronicus Moonspear, my second. He sleeps less than I do and complains about it more. The island has never once been unwatched." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    archery = {
      lines = { { id = "a_default", text = "That post, past the dock, and the knot in the middle of it. One arrow, and don't hurry; I can tell when someone hurries." } },
      choices = {
        { text = "I take my time and loose.", next = "archery_hit", fx = { trait = { cautious = 1 } } },
        { text = "I loose at once.", next = "archery_miss", fx = { trait = { brave = 1 } } },
      },
    },
    archery_hit = {
      lines = { { id = "ah_default", text = "Good. Not perfect, but good. You'd be welcome on the night watch, if you ever tire of wandering." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { affinity = 2, standing = { feathermoon = 1 } } } },
    },
    archery_miss = {
      lines = { { id = "am_default", text = "Fast and wide, and Feralas forgives neither. Try again next time you're here, and slower." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    sentinels = {
      lines = { { id = "s_default", text = "Then come back when you're ready to stand a night watch in the rain with a cold bowstring. A fight's over in minutes, and a watch lasts till dawn." } },
      choices = {
        { text = "I'll be ready, General.", next = "BACK", reply = "Then come back, and I will give you the hardest post on the wall. That is how we judge readiness here.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "Standing watch isn't for me. I'll stick to the fighting.", next = "BACK", reply = "Then fight well. But the naga have never once attacked in daylight, so you may find your fighting happens on someone else's watch.", fx = { align = { order = -1 } } },
      },
    },
    pratt = {
      lines = { { id = "p_default", text = "He mends our leather better than any of us can, and he's never once asked to be thanked. On this island, that makes him kaldorei enough." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    priest_elune = {
      lines = { { id = "pe_default", text = "My priestesses would say yes, and argue for a week. I've seen both close the same wound on the same Sentinel. I don't argue with what works." } },
      choices = {
        { text = "Nor do I, General.", next = "BACK", reply = "Then we agree on more than I expected. I will not argue with you either.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Prayer doesn't close wounds. Skill does.", next = "BACK", reply = "Perhaps, but I have seen the priestesses close wounds no skill could reach, so I will keep both close.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    tyrande_far = {
      lines = {
        { id = "tf_default", text = "Every night. She carries our people alone while Malfurion sleeps, and the Temple is full of priestesses who would never tell her she looks tired, so I write my reports long and send them fast, because I know she reads them at moonrise." },
        { id = "tf_heard", when = { heardLine = "tyrande.h_default" },
          text = "You've stood before her, so you've seen it. She carries our people alone and nobody in that Temple would dare tell her to rest, so I write long reports and send them fast, because she reads them at moonrise and it's the only way I can be there." },
      },
      choices = {
        { text = "She knows you're keeping your vow.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    tyrande_no = {
      lines = {
        { id = "tno_default", text = "Where I'd rather be doesn't matter; she sent me here, and here is where I'm needed. Ask me about the naga." },
        { id = "tno_kin", when = { race = "NightElf" },
          text = "A Sentinel doesn't choose her post, {g:brother|sister}, and you know it as well as I do. Ask me about the naga." },
      },
      choices = {
        { text = "As you say, General.", next = "BACK" },
      },
    },
    hnt_finest = {
      big = true,
      lines = { { id = "hfi_d", text = "They say a great many things in Darnassus, and most of them are said by people who have never stood a watch. I have had ten thousand years to practise, which is not talent, only time, and I would trade every arrow I ever loosed straight for the ones I loosed too late." } },
      choices = {
        { text = "Too late? At Hyjal?", next = "kal_hyjal" },
        { text = "Humility suits the best archer alive.", next = "BACK", reply = "It is not humility, it is arithmetic. But I will take the compliment, since you mean it kindly.", fx = { affinity = 1 } },
        { text = "Ten thousand years of practice is still mastery.", next = "hnt_finest2" },
      },
    },
    hnt_finest2 = {
      lines = { { id = "hfi2_d", text = "Then here is what ten thousand years taught me, hunter. Loose at the one who gives the orders, never at the one who shouts loudest, because they are rarely the same, and the battle ends a great deal faster when the right one falls." } },
      choices = {
        { text = "Strike the head and the body follows. I'll remember.", next = "BACK", reply = "Good, and do not take pleasure in it, for that is how the Legion fights.", fx = { align = { honor = -1 }, trait = { cautious = 1 } } },
        { text = "I'd rather face the loud ones openly, General.", next = "BACK", reply = "A short and honourable career, then, and I will mourn you properly.", fx = { align = { honor = 1 }, trait = { brave = 1 } } },
      },
    },
    hnt_teach = {
      lines = { { id = "hte_d", text = "Patience in the rain, which no trainer can give you. In Feralas the canopy is so thick that you hear your quarry long before you see it, so close your eyes on the next hunt, count the steps of whatever walks below you, and loose only when you could have drawn it with your eyes shut." } },
      choices = {
        { text = "And my companion, General?", next = "hnt_teach2" },
        { text = "Eyes shut. I'll try it. Something else.", next = "BACK", fx = { trait = { cautious = 1 } } },
      },
    },
    hnt_teach2 = {
      lines = { { id = "hte2_d", text = "Let it hunt the way it was born to hunt, and follow it, not the other way round. The Sentinels' sabers find the naga on the shore before any of my scouts do, and the scouts who learned to read their saber's ears are the ones who come home." } },
      choices = { { text = "Read its ears. Thank you, General.", next = "BACK", fx = { affinity = 1 } } },
    },
    kal_hyjal = {
      big = true,
      lines = { { id = "khy_d", text = "I remember the humans and the orcs falling back up the mountain to us, and Tyrande's archers on the slopes loosing until our fingers bled. I remember the wisps rising, and the World Tree giving everything, and after Archimonde fell I sat down in the ashes for the first time in a year and could not stand." } },
      choices = {
        { text = "We owe the humans and orcs for that day.", next = "BACK", reply = "We owe the humans, and I will say so in any court. The orcs paid a debt that day, and I will not call it a gift.", fx = { align = { honor = 1 } } },
        { text = "We won that war ourselves. The outsiders only slowed him.", next = "BACK", reply = "Spoken with a Sentinel's pride, and it is not entirely wrong. Do not say it in front of Jaina Proudmoore, though.", fx = { align = { honor = -1 } } },
        { text = "Thank you for telling me. Something else.", next = "BACK" },
      },
    },
    kal_shendralar = {
      big = true,
      lines = { { id = "ksh_d", text = "The Shen'dralar hid in Eldre'Thalas behind their wards for ten thousand years, feeding something they will not name, and now that the ogres have broken in, they smile at adventurers and offer them old books. I have no quarrel with a book, but I remember what the last Highborne who smiled at us did with their learning." } },
      choices = {
        { text = "They have suffered too. They deserve a chance.", next = "BACK", reply = "Perhaps, and the High Priestess may agree with you one day. Until then, I will keep my bow strung when their emissaries come to Feathermoon.", fx = { align = { light = 1 } } },
        { text = "Highborne cannot be trusted. Not now, not ever.", next = "BACK", reply = "That is the lesson my family paid for with their lives, so I will not argue it.", fx = { align = { light = -1 } } },
        { text = "What do they feed in Eldre'Thalas?", next = "kal_shendralar2" },
      },
    },
    kal_shendralar2 = {
      lines = { { id = "ksh2_d", text = "Power, from a demon they bound long ago, so my scouts tell me, and the ogres who broke in have found it too. Whatever it is, it keeps the Prince and his scholars alive, and anything that keeps a Highborne alive for ten thousand years is not a thing I want loosed in Feralas." } },
      choices = { { text = "Then someone should go down there. Something else.", next = "BACK", fx = { learn = { "dire_maul" } } } },
    },
    kal_age = {
      lines = { { id = "kag_d", text = "Frighten me? No, but it changes the arithmetic. I had all the time in the world to watch over Tyrande, and now I do not, so every watch I stand matters more, and I find I like the weight of it more than I expected." } },
      choices = { { text = "Every watch matters more. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "The Sentinels don't serve for praise, but I won't pretend it's unwelcome after a long watch. I'll pass it on to the sisters on the wall, who have earned it more than I have." },
        { id = "s2", text = "That's well said, and I thank you for it. The High Priestess taught me to accept an honest word plainly, so I do." },
      },
      fail = {
        { id = "f1", text = "I've commanded Sentinels for longer than you would believe, and I know when I'm being softened. If you want something of Feathermoon, ask me straight." },
        { id = "f2", text = "Save the fine words for Darnassus, where they have time for them. Out here I measure people by what they do when the naga come ashore." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "You've a bold mouth, and you kept your feet while you used it. I've made officers out of less, so I'll take it as spirit and not as insolence." },
        { id = "s2", text = "Ha. My own recruits used to try me like that, and the ones who did it best are captains now. Bring that nerve to the Gordunni, and we'll get along." },
      },
      fail = {
        { id = "f1", text = "I am General of the Sentinels, and you're standing in my stronghold. Speak to me like that once more, and you'll finish this conversation from the dock." },
        { id = "f2", text = "I've no time for sparring with words while there are naga on my shore. Mind your tongue, or find another island." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "I've faced worse than you and didn't step back, but I know a dangerous thing when I see one. You have my attention, and I give that only to what I take seriously." },
        { id = "s2", text = "There's weight behind that, and I'd be a poor general if I ignored it. I won't yield my post to anyone, but I'll hear you out, and carefully." },
      },
      fail = {
        { id = "f1", text = "I was a child when the Legion burned Kalimdor, and nothing has frightened me as much since. You're a long way short of that, and every bow on this isle is strung." },
        { id = "f2", text = "Threaten me again on Sardor Isle and my sisters will settle it before I've raised a hand. Stand down, and I'll forget that you tried." },
      },
    },
  },

  topics = {
    _gated = {
      { id = "gt1", text = "That isn't something I discuss with those I haven't measured yet. Serve the stronghold well, and ask me again." },
      { id = "gt2", text = "No. A Sentinel tells a stranger what they need to know and nothing beyond it, and you're still a stranger to me." },
    },
    knows = {
      { id = "tp_knows", text = "My scouts cover every road and shore in Feralas, and each reports to me by moonrise. Ask what you need." },
      { id = "tp_knows_warm", when = { disposition = { min = 70 } },
        text = "You've earned a straight answer from the Sentinels, so ask me anything. I'll tell you what I'd tell my own second." },
    },
    background = { { id = "tp_ba", text = "The High Priestess raised me and the Sentinels taught me, and Feralas is where I keep the promise I made to both.", next = "tyrande" } },
    advice = { { id = "tp_ad", text = "Keep the water at your back only if you can see what's in it. Here, you can't." } },
    cenarion_circle = { { id = "tp_circle", text = "The druids heal the land, and we keep it whole long enough for them to finish. They do not thank us for it, and we do not ask them to." } },
    tyrande = { { id = "tp_tyrande", text = "I have served Tyrande since the first war against the Legion, when she was a young priestess and I was an orphan she took in. There is nothing she could ask of me that I would refuse." } },
    elune = { { id = "tp_elune", text = "Elune watches over the Sentinels on the darkest nights, and Feralas has a great many dark nights. I do not ask her for victory, only for clear eyes." } },
    dire_maul = { { id = "tp_dire_maul", text = "The Highborne of Eldre'Thalas hid behind their wards for ten thousand years, and now the ogres crawl through their halls. Whatever is still alive in the deep library, I do not trust it." } },
    green_dragons = { { id = "tp_green_dragons", text = "The green dragons guard a portal into the Dream in the wilds of Feralas, and lately they guard it with too much fury. Something troubles Ysera's children, and they do not say what.", fx = { learn = { "emerald_dream" } } } },
    highborne = { { id = "tp_highborne", text = "The Highborne nearly ended the world once, and some of their descendants still think it was a misunderstanding. I keep my bow strung when they talk." } },
    malfurion = { { id = "tp_malfurion", text = "Malfurion sleeps in the Dream, and the druids tell us he will wake when he is needed. I have heard them say it a long time now." } },
    thrall = {
      { id = "tp_thrall", text = "The orc warchief cut a peace with the humans, and his warriors still fell trees in Ashenvale and call it trade. I will judge him by what his axes do, not what his heralds say." },
      { id = "tp_thrall2", when = { faction = "Horde" }, text = "Your warchief speaks of honor, and Warsong Gulch still bleeds. Tell him the Sentinels keep a count, if you see him." },
    },
    nordrassil = { { id = "tp_nordrassil", text = "Nordrassil gave its blessing to stop Archimonde, and it has never been whole since. That is why we have Teldrassil, and why some of us worry about Teldrassil." } },
    sentinels = { { id = "tp_sentinels", text = "The Sentinels guarded Kalimdor while our men slept in the Dream, and we are still guarding it. Feathermoon is the far edge of that watch, and it is a cold, wet edge." } },
    satyrs = { { id = "tp_satyrs", text = "The satyrs were our own people once, before they sold themselves to the Legion. When I put an arrow in one, I am finishing a quarrel ten thousand years old." } },
    _none = { { id = "tp_none", text = "That's not a matter for the Sentinels. Ask in Darnassus, where the priestesses have centuries to spare for such questions." } },
    grievance = {
      { id = "gv_1", text = "You have given my Sentinels reason to watch you, and I do not like the reasons. That is my grievance." },
      { id = "gv_prej", when = { grudge = "prejudice", class = "WARLOCK" }, text = "You bargain with the same powers that burned my family in the War of the Ancients. I will not pretend I can forget that." },
      { id = "gv_mage", when = { grudge = "prejudice", class = "MAGE" }, text = "The Highborne's hunger for magic brought the Legion upon us once. You walk the same road, and you walk it carelessly." },
      { id = "gv_enemy", when = { grudge = "enemy" }, text = "You wear the Horde's colours on Feathermoon's shore. My archers have been told to let you pass, and they find that difficult." },
    },
    amends = {
      { id = "am_1", text = "Serve the Sentinels well, and say little while you do it. That is how anyone earns my trust." },
      { id = "am_enemy", when = { grudge = "enemy" }, text = "Keep your people away from our forests, and keep your axes away from our trees. Then we may speak again." },
    },
    spite = {
      { id = "sp_1", text = "Danger follows you, and it falls on whoever stands near you. I will not stand near you." },
      { id = "sp_prej", when = { grudge = { worst = "prejudice" } }, text = "I think the Legion would welcome you warmly, and I would rather not live to see it." },
    },
    regard = {
      { id = "rg_1", text = "You report what you saw and not what you wished you'd seen, and you do it on time. I'd make you a Sentinel if you were the right sort, and I'm half tempted anyway." },
      { id = "rg_earned", when = { fondness = "earned" }, text = "You've held the line for Feathermoon when my scouts were stretched too thin to hold it themselves. I don't forget that, {name}, and neither will they." },
      { id = "rg_tone", when = { fondness = "tone" }, text = "You speak plainly and you don't waste my scouts' time with pleasantries. That's the fastest road into my good graces, and you found it." },
      { id = "rg_order", when = { fondness = "alignment", alignment = { axis = "order", min = 30 } }, text = "You understand duty, {class}, the kind that holds when nobody is watching and nobody will thank you. I learned it at the High Priestess's side, and I see it in you." },
    },
    confide = {
      { id = "cf_1", text = "I was an orphan in the war against the Legion, and Tyrande took me in because I wouldn't stop following her. I've been following her ever since, and I've never once regretted it." },
      { id = "cf_2", text = "Feathermoon is the farthest post the Sentinels hold, and Darnassus forgets about us for whole seasons at a time. I don't complain, but I do keep a list." },
    },
    trust = {
      { id = "tr_1", text = "Trust any Sentinel who wears Feathermoon's colours, because I chose every one of them myself. Trust the hippogryph masters too; their birds know this coast better than any map." },
      { id = "tr_2", text = "Trust the green dragons to guard their portal and nothing more. They aren't our allies, only on the same side for now, and that isn't the same thing." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the Gordunni along the road to Dire Maul, because they've started ambushing travellers in pairs. An ogre alone is stupid, but two together have learned to be patient." },
      { id = "wo_2", text = "Stay clear of the harpy cliffs in the north after dark. They nest above the old ruins there, and they drop on anything that walks alone." },
    },
    worries = {
      { id = "wy_1", text = "The Highborne in Dire Maul draw on something chained in their ruins, and every year they draw harder. If what they hold ever breaks loose, Feathermoon is the closest post, and we are not enough." },
      { id = "wy_2", text = "The High Priestess carries our whole people on her shoulders while Malfurion sleeps. I worry about her more than any ogre, and from here I can't do a thing about it." },
    },
    hopes = {
      { id = "hp_1", text = "I hope to see the Highborne of Dire Maul answer for what their pride cost us ten thousand years ago. Some of my family died for it, and I'd like to be there when it ends." },
      { id = "hp_2", text = "I hope to hand Feathermoon over one day to a commander who never has to fight for it. That would mean I'd done my work properly." },
    },
    favor = {
      { id = "fv_1", text = "When you're next in Darnassus, tell the High Priestess that Feathermoon holds and Shandris is well. She'll pretend she wasn't worried." },
      { id = "fv_2", text = "If you go into Dire Maul, count the Highborne you see and bring me the number. My scouts can't get inside, and I'd rather know than guess." },
    },
    friendship = {
      { id = "fr_1", text = "I do. A commander keeps most people at a distance for good reason, but I've let you closer than most, and I don't regret it." },
      { id = "fr_earned", when = { fondness = { best = "earned" } }, text = "You've fought beside my Sentinels and come back to report like one of them. That makes you a friend of Feathermoon, and a friend of mine." },
      { id = "fr_al", when = { fondness = "alignment" }, text = "We hold to the same duty, you and I, and I can't think of firmer ground for a friendship than that." },
    },
    never_told = {
      { id = "nt_1", text = "I don't remember my mother's face, {name}. I remember the fire and I remember Tyrande's hand, and I've let everyone assume I remember more." },
      { id = "nt_2", text = "Some nights I take a hippogryph out over the sea alone and fly until I can't see the island. I come back every time, but I've never told anyone how much I'd like not to." },
    },
  },
  blurts = {
    { id = "bl_1", text = "What remains of the Highborne still lives in Dire Maul, under a prince called Tortheldrin. They draw their power from something chained in the ruins, and the High Priestess has not yet decided what to do about them." },
    { id = "bl_2", text = "The Grimtotem have built a compound in the south of Feralas, and they answer to no tauren chief I know of. Rok Orhan's people would not thank me for telling you that." },
  },
  confides = {
    { id = "cnf_1", text = "The ogres of Dire Maul never go near the eastern gardens, because they're afraid of whatever grows there, so a careful scout can watch the whole ruin from that side." },
    { id = "cnf_2", text = "The Grimtotem compound in the south keeps its lookouts on the low ground, and you can see their whole camp from the ridge above without being seen." },
    { id = "cnf_3", text = "The green dragons at the Dream Bough attack anyone who comes near, whatever their banner, so go around that grove and never through it." },
  },
}

P:NPC {
  key = "pratt", id = TODO_NPC("Pratt McGrubben"), name = "Pratt McGrubben",
  bible = "bibles/feralas.md", role = "vendor", tier = "quest",
  communities = { "feathermoon" }, temper = { "genial" }, values = { "kind", "practical" },
  notices = { "craft", "class", "lock_shadow" },

  impression = {
    first = "He calls himself mostly retired from paladin work and busy with leather.",
    third = "{name} met Pratt McGrubben, a genial semi-retired paladin who works leather at Feathermoon Stronghold.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Well met, and welcome back! The kind word's still free, friend, and today I've two of them for you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Leather and repairs I'll do, but I'm afraid I'm short of kind words today." },
    { id = "g_shop", text = "Well met! Leather, repairs, or a kind word? The kind word's free, but mind the mould on the straps; it grows overnight in this damp." },
  },

  notice = {
    { id = "n_leather", cat = "craft", when = { profession = "Leatherworking" },
      text = "A leatherworker! Then I've a pattern or two you'll want to earn. Bring me proof of good work and we'll see." },
    { id = "n_paladin", cat = "class", when = { class = "PALADIN" },
      text = "A paladin, out here! I swung a hammer for the Light longer than I care to count, and now I swing a needle. The Light doesn't seem to mind." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The Light flinched when you came in, friend, like a hand pulled from a hot stove, and I felt it as plain as you'd feel a draught. I'm not judging, mind, I'm only telling you, because nobody ever told the warlocks I fought." },
  },

  start = "hello",
  nodes = {
    op_silver_hand = {
      lines = {
        { id = "opsh_q", text = "The Silver Hand was a fine order, once, before Lordaeron went the way it did and the Scarlets took half our banners. People still ask me what I think of it now, so let me ask you the same: what do you make of the Silver Hand?" },
      },
      choices = {
        { text = "The finest order Lordaeron ever raised. It'll rise again.", next = "op_silver_hand_r1", fx = { affinity = 2, align = { order = 1 }, opinion = { silver_hand = "admire" } } },
        { text = "It failed Lordaeron when it mattered. The Crusade is its child.", next = "op_silver_hand_r2", fx = { affinity = -1, align = { order = -1 }, opinion = { silver_hand = "failed" } } },
        { text = "The order doesn't matter. The paladins who still keep faith do.", next = "op_silver_hand_r3", fx = { trait = { kind = 1 }, opinion = { the_light = "faith" } } },
        { text = "I carry the Hand's oath still, Pratt.", next = "op_silver_hand_r4", fx = { affinity = 3, opinion = { silver_hand = "loyal" } }, when = { class = "PALADIN", faction = "Alliance" } },
        { text = "I don't know enough of it to say, Pratt.", next = "BACK" },
      },
    },
    op_silver_hand_r1 = {
      lines = {
        { id = "op_silver_hand_r1", text = "I'd like to think so, and I'd like to be there when it does, if my knees agree. Thank you for saying it." },
      },
      choices = {
        { text = "Let me take this another way, Pratt.", next = "BACK" },
      },
    },
    op_silver_hand_r2 = {
      lines = {
        { id = "op_silver_hand_r2", text = "That stings, friend, and it stings because there's truth in it. The Crusade grew out of our grief, and we never pulled the weeds in time." },
      },
      choices = {
        { text = "I have another question for you, Pratt.", next = "BACK" },
      },
    },
    op_silver_hand_r3 = {
      lines = {
        { id = "op_silver_hand_r3", text = "Now that's the sort of thing Uther used to say, more or less. You'd have liked him, I think, and he'd have liked you." },
      },
      choices = {
        { text = "I'd like to talk about something else, Pratt.", next = "BACK" },
      },
    },
    op_silver_hand_r4 = {
      lines = {
        { id = "op_silver_hand_r4", text = "Then the Hand isn't gone, is it? Mind your knees and keep your boots mended, and I'll call that a fine career." },
      },
      choices = {
        { text = "Let me ask you about something else, Pratt.", next = "BACK" },
      },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Not wrong, only new. The Light and the spirits both ask you to look after more than yourself, and if you do that, I won't argue with how." } },
      choices = {
        { text = "I'll look after more than myself, Pratt.", next = "BACK", reply = "Good. Then the Light won't mind, and neither will the spirits, and I'll sleep easier knowing someone out there is watching the other fellow's back.", fx = { align = { light = 1 } } },
        { text = "I look after myself first. The spirits understand.", next = "BACK", reply = "They might, friend, but I've never yet met a spirit or a Light that didn't ask a little more of us.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Every day out here, friend, or you'll find a buckle gone green and a strap snapped the moment an ogre swings at you. I lost a good shield that way in my paladin days, and now I pass it on with the needle, which hurts a good deal less." } },
      choices = {
        { text = "Caring for your kit is a warrior's first duty.", next = "BACK", reply = "That's the first lesson I teach anyone who walks into my shop, and you've saved me the speech.", fx = { align = { honor = 1 } } },
        { text = "I'd sooner buy new than fuss over old straps.", next = "BACK", reply = "Back here often, friend, because new straps snap just as fast as old ones out here.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "Not the beasts so much as what's been done to them. Some of the cats the Sentinels bring back came out of the Grimtotem's cages half-starved, and a hide like that tears in my hands." } },
      choices = {
        { text = "Take only what you need, and thank the beast for it.", next = "BACK", reply = "That's how I was taught, and how I teach, and the hides seem to hold better for it.", fx = { align = { light = 1 } } },
        { text = "A hide is a hide, whatever became of the beast.", next = "BACK", reply = "It's not, friend, and you'd know it if you felt one tear in your hands like those cats' hides do.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hunter_pr = {
      lines = {
        { id = "hpr_default", text = "Plenty, if you skin it clean and don't hack it about. The yetis in the Feral Scar make the warmest hides in Kalimdor, though I'd want your companion to keep the claws off the good bits." },
      },
      choices = {
        { text = "I take only what I'll use.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "It worries me, which is different, and it troubles the Sentinels far more. I've seen what that sort of power does to a soul over time, and I'll patch your leathers just the same, but I'll say a quiet word to the Light for you while I do it." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "It worries me, which is different, and it troubles the Sentinels far more, especially with your demon standing at my bench. I've seen what fel does to a soul over time, and I'll patch your leathers just the same, though I'll say a quiet word to the Light for you, and maybe one against it." },
      },
      choices = {
        { text = "Pray all you like. I don't need it.", next = "BACK", reply = "Then I'll pray quietly, and you won't hear it, and we'll both be happier for the arrangement.", fx = { align = { light = -1 } } },
        { text = "I'll take any prayers you have to spare.", next = "BACK", reply = "Gladly, friend, every morning, and I'll throw in a quick one for your leathers too.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "I patched a few in the war, when SI:7 lads came through our camps needing their kit mended in a hurry. They never said where they'd been, and I never asked, and I got rather good at sewing quiet." } },
      choices = {
        { text = "SI:7 did the dirty work that kept us safe.", next = "BACK", reply = "They did, and they paid for it in ways nobody saw, so I sewed their kit as quietly as they wore it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Spies and cutthroats, the lot of them.", next = "BACK", reply = "Some were, I won't deny it, but the ones I mended bled for the kingdom same as any knight.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else, Pratt.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Every morning, friend, when the rain stops long enough for the sun to come through the trees. I don't swing a hammer for it anymore, but I stitch for it, after a fashion, because a Sentinel in good leathers comes home more often than one without." } },
      choices = {
        { text = "That's still service. The Light doesn't care what tool you use.", next = "BACK", reply = "Thank you, friend, that's how I've come to see it too, and it makes the needle feel lighter.", fx = { align = { light = 1 } } },
        { text = "A paladin should fight. Stitching is a retreat, Pratt.", next = "BACK", reply = "Maybe it is, but my knees told me I'd fought enough, and the Light didn't argue with them.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Their ancestors were Highborne once, or fought against them, and the ruins of Eldre'Thalas stand in the hills across the water to remind them. Shandris doesn't forget a thing like that, and I can't say I'd want her to." } },
      choices = {
        { text = "I'll show them a mage can be trusted, in time.", next = "BACK", reply = "Good, and they'll notice, slow as they are to say so, because Shandris misses nothing.", fx = { align = { order = 1 } } },
        { text = "Their old grudges are their own. I won't apologise for my craft.", next = "BACK", reply = "That's your right, friend, but you'll find the Sentinels slow to forget, and slower to forgive.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Pratt McGrubben, mostly retired from paladin work and fully employed in leather. I patch whatever the Sentinels bring back torn." },
        { id = "h_quality", tags = { "news" }, when = { any = { { questActive = TODO_QUEST("The Mark of Quality") }, { questActive = TODO_QUEST("Improved Quality") } } },
          text = "Show me the hides, and I'll show you how to make something a Sentinel would be proud to wear. Quality takes patience, and I've got plenty of that now." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "A druid of the Circle! Good, because too many of the hides the Sentinels bring me were torn by things I'd like a druid to explain." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "There's sulphur on you, friend. I've hung up my hammer, but a man doesn't stop being a paladin all at once, and I'll admit my hand still twitches for it." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "Now there's a rogue's coat, and it's had a rough time of it, by the look of those seams. Oil those seams before you go near the naga, because creaky leather gets more of your lot killed than bad luck does." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" },
          text = "Now there's a soldier's harness! Come here and let me see those straps, because the rain in Feralas rots good leather faster than any Gordunni club ever broke it." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest of the Light! I've not had a proper talk about the Light since I hung up my tabard, and you'll forgive an old man for being glad of it." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "Robes on Feathermoon, eh? The Sentinels will watch you closely, friend, so don't take it to heart, because they watched me for a full year and I only sell leather." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A dwarf shaman! I carried the Light for many a year, and I never once thought I'd see the day Ironforge took up totems." },
        { id = "h_dd_scales", tags = { "news" }, when = { questDone = TODO_QUEST("Against the Hatecrest") }, text = "Latronicus sent me down a sack of Hatecrest scales, and he said you were the one who pried them off. They're the toughest hide I've worked since I put down the hammer, so thank you kindly, friend." },
      },
      again = { { id = "h_again", text = "Anything else, friend? I'll keep stitching while you think." } },
      choices = {
        { text = "Do the beasts of Feralas trouble a leatherworker, Pratt?", next = "druid_q", when = { class = "DRUID" } },
        { text = "Show me your goods.", next = "BUSINESS" },
        { text = "What made you retire?", next = "retire" },
        { text = "I didn't expect a human among the Sentinels.", next = "human" },
        { text = "Teach me something about leather.", next = "leather", when = { profession = "Leatherworking" } },
        { text = "Does the Light answer a leatherworker?", next = "light", when = { class = "PALADIN" } },
        { text = "I skin what I hunt. Any use to you?", next = "hunter_pr", when = { class = "HUNTER" } },
        { text = "Something about me seems to bother you, Pratt.", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "You know a lot about rogues' leathers, Pratt.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Does a warrior's armor really need that much tending, Pratt?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "You must still feel the Light, Pratt, even without your tabard.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Why do the Sentinels distrust mages so, Pratt?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Does a dwarf shaman seem wrong to an old paladin?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "What can you make from naga scales, Pratt?", next = "dd_scales", when = { questDone = TODO_QUEST("Against the Hatecrest") } },
        { text = "Just browsing.", next = "END" },
      },
    },
    dd_scales = {
      lines = {
        { id = "dd_scales_1", text = "Bracers, mostly, and a vest if I can stretch them, though they fight the needle like the naga fought you. I used to wear plate blessed by the Light, and now I stitch scales off creatures that used to be night elves, which is a strange road for an old paladin to walk." },
      },
      choices = {
        { text = "Armor is armor. Where it came from doesn't matter.", next = "BACK", reply = "That's a soldier's answer, and I gave it myself once. It keeps a Sentinel alive, and I suppose that's blessing enough.", fx = { align = { light = -1 } } },
        { text = "They were elves once. That should give us pause.", next = "BACK", reply = "It gives me pause every time I cut a piece, friend. The Light taught me that, even if it didn't teach me to stop.", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else, Pratt.", next = "BACK" },
      },
    },
    retire = {
      lines = { { id = "r_default", text = "Only mostly retired, friend. The Light still answers when I call; I just call less often, so don't let the needle fool you." } },
      choices = {
        { text = "Something must have made you stop.", next = "retire_why" },
        { text = "Ha! I'll remember that.", next = "BACK", fx = { affinity = 2 } },
      },
    },
    retire_why = {
      lines = { { id = "rw_default", text = "Knees, mostly, and a feeling that there were enough young paladins and not enough people who could fix their boots." } },
      choices = {
        { text = "What do you think of the Silver Hand now?", next = "op_silver_hand" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    human = {
      lines = { { id = "h2_default", text = "They tolerated me, then they trusted me, and now they argue with me about stitching. That's as close to family as the kaldorei get with a human." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    leather = {
      lines = { { id = "l_default", text = "Stretch it wet, cut it dry, and never rush the edge, because everything that tears starts tearing at the edge." } },
      choices = { { text = "Thank you.", next = "BACK", fx = { affinity = 2 } } },
    },
    light = {
      lines = { { id = "li_default", text = "Every morning. It doesn't care what you're holding, hammer or needle; it cares what you do with it." } },
      choices = {
        { text = "Then I'll try to do right with mine.", next = "BACK", reply = "That's all any of us can do, friend, and the Light seems content with that, most mornings.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "I've no use for the Light, morning or night.", next = "BACK", reply = "Then I'll not push it on you, friend, but it'll still be there if you change your mind.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "I've patched a lot of leather and heard a lot of stories while doing it. Ask, and I'll tell you what I know." },
    },
    background = { { id = "tp_ba", text = "Paladin, then leatherworker, then the only human on an island full of Sentinels. Every step of it came with a smaller hammer, and I can't say I miss the big one.", next = "human" } },
    advice = { { id = "tp_ad", text = "Oil your straps. A buckle that snaps in a fight has killed more of us than any ogre." } },
    holy_light = { { id = "tp_holy_light", text = "I served the Light with a hammer for a good many years before I served leather with a knife. The Light doesn't mind the change, I think, as long as the work is honest." } },
    silver_hand = { { id = "tp_silver_hand", text = "I was never a great name in the Order, just a fellow who held the line when he was told. The Silver Hand broke after Uther fell, and I came west to do something quieter." } },
    scourge = { { id = "tp_scourge", text = "I saw what the plague did to Lordaeron, and I went west so I'd never have to see it again. Some days the smell of a tannery brings it back anyway." } },
    booty_bay = { { id = "tp_booty_bay", text = "I bought my first good skinning knife in Booty Bay from a goblin who swore it was dwarven steel. It wasn't, but it's lasted twenty years, so I can't complain." } },
    dire_maul = { { id = "tp_dire_maul", text = "The ogres have the run of Dire Maul now, and they've hung their banners over elven arches. I'd not go in there without a priest and a good deal of luck." } },
    _none = { { id = "tp_none", text = "Couldn't tell you, friend. Ask the General; she knows everything on this island." } },
  },
}

P:NPC {
  key = "shyria", id = TODO_NPC("Innkeeper Shyria"), name = "Innkeeper Shyria",
  bible = "bibles/feralas.md", role = "innkeeper", tier = "service",
  communities = { "feathermoon" }, temper = { "gentle" }, values = { "kind", "generous" },
  notices = { "weary", "lock_stones" },

  impression = {
    first = "Her gentle way makes the island feel safer than it is.",
    third = "{name} met Innkeeper Shyria, who shelters the Sentinels of Feathermoon Stronghold beneath her roof.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "There you are, friend. Your bed is warm, and the Sentinels speak kindly of you. Rest a while." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You may rest, as the Sentinels do. Keep to yourself, and keep it quiet." },
    { id = "o_sh_failed", when = { gossip = { topic = "silver_hand", stance = "failed" } }, text = "Pratt's been quiet at his bench since you two talked, and he's usually such a chatterbox. Whatever you said about the old order, it stayed with him." },
    { id = "o_tyr_distrust", when = { gossip = { topic = "tyrande", stance = "distrust" } }, text = "The General has been sharp with everyone since you spoke, and I'm told it was about the High Priestess. Sit down and have some tea, and let's not mention it again." },
    { id = "g_inn", text = "Come in from the rain. Feralas is always wet; at least here it's warm and wet, and the roof only leaks over the table nobody sits at." },
    { id = "g_home", when = { homeInn = { "Feathermoon Stronghold" } }, text = "You've returned to the island, Elune be thanked. Your bed is ready, and the tea is fresh." },
    { id = "g_away", when = { away = 14 }, text = "Oh, you've been away {away}, and here you are dripping on my floor as though you never left. Sit by the fire, and I'll put the kettle on." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "One of the Sentinels came in tonight smiling, and she said it was something you'd told her. That's rare enough on this island that I made her a second cup." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Someone on the isle came in tonight quite cross after speaking with you, and drank her tea far too quickly. I hope it was a misunderstanding, because the island is small." },
  },

  notice = {
    { id = "n_weary", cat = "weary", place = "before", when = { resSick = true },
      text = "You've come back from somewhere grey and far away. Sit; the Sentinels can spare you for an evening." },
    { id = "n_lock_stones", cat = "lock_stones", when = { carrying = { 5512, 19004, 19005, 5511, 19006, 19007, 5509, 19008, 19009, 5510, 19010, 19011, 9421, 19012, 19013 } },
      text = "Is that a healthstone in your pack? The Sentinels won't touch one, because of whose craft made it, but I keep bandages behind the bar for anyone who comes back from Eldre'Thalas, and I'll not ask which you use." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Our elders remember the night the Well of Eternity fell, and how the elements raged. They'll learn you mean no harm. Until then, the tea is hot." } },
      choices = {
        { text = "I'll show them I mean no harm.", next = "BACK", reply = "Then the tea will be ready whenever you come, and the elders will soften in time.", fx = { align = { honor = 1 } } },
        { text = "Let them stare. I owe them no explanations.", next = "BACK", reply = "You owe them nothing, but a kind word costs little, and they have long memories.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Too much, and the Gordunni do most of it, though the naga on the coast take their share. The Sentinels bring them in at every hour, and I keep the kettle hot, because a warm cup steadies a hand that's held a shield all night." } },
      choices = {
        { text = "Rest is part of the fight. Your kindness keeps us standing.", next = "BACK", reply = "Thank you. I will keep the kettle on; I have never yet seen a Sentinel come in from the rain and refuse a cup.", fx = { align = { light = 1 } } },
        { text = "A soldier shouldn't need comfort. Hardship makes us stronger.", next = "BACK", reply = "Perhaps, but even the hardest Sentinel takes a cup from me before her watch, and none of them are weak.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Every night, and they lie by the fire in a great warm heap while their riders sleep upstairs. I think the cats guard the stronghold as well as the Sentinels do, though I'd never say so where the General could hear." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Every night, and they lie by the fire in a great warm heap while their riders sleep upstairs. Your {pet} is welcome to join them, if it doesn't mind sharing, and I suspect it's had a wetter day than you have." },
      },
      choices = {
        { text = "A loyal beast has earned its place by the fire.", next = "BACK", reply = "The cats know it, and they would tell you so if they could speak.", fx = { align = { light = 1 } } },
        { text = "Beasts belong outside. A stronghold isn't a kennel.", next = "BACK", reply = "Go and tell the cats, then. I would not like to be the one doing the telling.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "Restful enough, until the naga come up out of the water at night. The Sentinels say the old ruins along the coast draw them, and nothing we do keeps them away for long." } },
      choices = {
        { text = "The Sentinels should drive them back into the sea.", next = "BACK", reply = "They try, every night, and every morning they come back with fewer arrows and more wounds.", fx = { align = { honor = 1 } } },
        { text = "Better to watch the isle than waste lives on ruins.", next = "BACK", reply = "That is what I tell the young ones, though they rarely listen to an innkeeper.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Of course, for the kettle at least. My sisters are wary of your kind, and they have their reasons, but I've never met a mage who couldn't be trusted with a cup of tea, and the Sentinels go through it by the barrel." } },
      choices = {
        { text = "Kindness should come first, whatever someone's craft.", next = "BACK", reply = "I have always thought so, and I am glad to hear a guest say it, because my sisters do not always agree.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Your sisters are right to be wary.", next = "BACK", reply = "I do not blame them, but I still keep a cup ready for you.", fx = { align = { light = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "No harm done, though some of the Sentinels jump at shadows after their watch, and I'd hate for you to catch an arrow in my inn. They've seen naga come out of the water without a sound, and they don't take kindly to surprises." } },
      choices = {
        { text = "I'll announce myself. Your guests deserve their rest.", next = "BACK", reply = "Thank you, that is very kind. One of the archers put an arrow through my door frame last spring when a gnome came in quietly, and I would rather not need another door.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Being unheard keeps me alive. I won't change.", next = "BACK", reply = "Then please keep away from the archers' quarters, because I would rather not clean blood off my floor.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else, then.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "The coral blades, some say, or the salt, or something darker that the Hatecrest sorceresses lay on them. Our priestesses of Elune tend them well, but there are only so many hands on this island, and the rain makes every fever worse." } },
      choices = {
        { text = "Your priestesses should lead. I'll follow their ways here.", next = "BACK", reply = "Thank you, they will be grateful, and so will I, because they have been working without rest.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Wounds don't care whose prayer closes them. I'll do it my way.", next = "BACK", reply = "Then do it gently, please, because the Sentinels are wary of strangers, even strangers who heal.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Some do and some don't, and the ones who don't remember the Third War too well. Your people and mine bled together at Hyjal, though, and most here will meet you halfway if you fight beside them on the coast." } },
      choices = {
        { text = "I'll follow Shandris's orders while I'm on her island.", next = "BACK", reply = "Thank you, and you will find the Sentinels warmer to you for it, slowly but surely.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I answer to the Light, not to Sentinel captains.", next = "BACK", reply = "Then answer to the Light, but please do it quietly, because Shandris does not like surprises.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Not one of them, and I don't blame them. Some of them are old enough to remember the satyrs being made, and they've spent ten thousand years killing what came of it, so a thing like yours in the common room asks more of them than you know." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Not one of them, and I see three already reaching for their bows since your servant came in. Some of them are old enough to remember the satyrs being made, and they've spent ten thousand years killing what came of it, so a demon in the common room asks more of them than you know." },
      },
      choices = {
        { text = "Then my companion stays on the dock. They deserve their rest.", next = "BACK", reply = "Thank you, and they will thank you too, in their own way, which is by not shooting you.", fx = { align = { order = 1 } } },
        { text = "Ten thousand years is long enough to learn some tolerance.", next = "BACK", reply = "Perhaps it is, but not for them, and I would not ask them to learn it in my common room.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Innkeeper Shyria. The Sentinels sleep in shifts, and every shift passes through my door. You're welcome among them." },
        { id = "h_jonespyre", when = { questActive = TODO_QUEST("Jonespyre's Request") },
          text = "Quintis Jonespyre has a request, so go and hear him out; he'll explain." },
        { id = "h_shift", when = { metBefore = true }, text = "The night shift came in soaked and laughing, because some ogre fell in the sea chasing them. Elune forgive me, I laughed too." },
        { id = "h_night", when = { timeOfDay = "night" }, text = "The Sentinels change watch at this hour. Listen: no words, only the bows being passed, because they've done it so long they don't need words." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "Welcome, druid. The Sentinels rest easier with one of the Cenarion Circle under this roof, though I suspect you'd rather sleep under the trees." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "Oh, you've the look of a spellcaster! If you'd warm the kettle for me, I'd thank you, because the rain gets into the firewood and the Sentinels come in wet and cold at every hour." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "You came in so quietly I nearly poured tea on you, friend. Sit down by the fire and dry off, and do make a little more noise next time." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" },
          text = "A priest of the Light, here at Feathermoon? You're welcome at my hearth, and if you've healing to spare, some of the Sentinels came in from the coast last night with naga wounds that won't close cleanly." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "The Light's own armour, so far from the Eastern Kingdoms! The Sentinels will want to see you swing that hammer before they trust it, but my kettle trusts everyone." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" },
          text = "You're wet through and weary, like every soldier who comes off the boat. Sit by the fire and let the rain run off you for a while." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" },
          text = "Oh, you've brought a companion! Bring it in out of the rain, please; the Sentinels' cats sleep by my hearth all the time." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "I won't turn anyone from my hearth in this rain, but whatever's waiting at your heel stays on the dock. The Sentinels won't sleep with it in the house." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A dwarf shaman! The Sentinels will stare, I'm afraid, but they'll share the fire with you, and so will I." },
        { id = "h_dd_raschal", tags = { "news" }, when = { questDone = TODO_QUEST("The Missing Courier") }, text = "Ginro came down for a cup last night and didn't drink it, and he told me you found what was left of Raschal's boat. The Sentinels have been quieter at the tables since, the way people are when they've lost one of their own." },
        { id = "h_dd_drown", when = { deathCause = "drowning" }, text = "You've drowned at least once, I'd say, by the way you eye the channel. Half the stronghold has swallowed too much of that water crossing from the mainland, so take the boat next time, and leave the swimming to the naga." },
      },
      again = { { id = "h_again", text = "Sit a while longer if you like. The kettle's on, and the moon won't be up for an hour yet." } },
      choices = {
        { text = "The Sentinels deserve a warm bed between watches.", next = "BACK", reply = "They do. I see to it, every shift.", fx = { align = { order = 1 } } },
        { text = "The Sentinels should toughen up and sleep in the field.", next = "BACK", reply = "They sleep in the field enough. Here, they rest. As will you, quietly.", fx = { align = { order = -1 } } },
        { text = "Is the isle a restful place, Shyria?", next = "druid_q", when = { class = "DRUID" } },
        { text = "I'd like a room.", next = "BUSINESS" },
        { text = "The Sentinels here seem to have plenty to talk about.", next = "talk" },
        { text = "Is the rain ever going to stop?", next = "rain" },
        { text = "You'd let a mage near your hearth?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Sorry, Shyria. Old habits.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "The naga wounds seem slow to heal.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "I'd guess the Sentinels don't welcome outsiders easily.", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do many warriors come back from the mainland hurt?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Do the Sentinels really bring their cats inside, Shyria?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Will the Sentinels really not sleep with my companion near, Shyria?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Do the Sentinels always stare at a dwarf shaman like this?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Ginro took Raschal's loss hard, didn't he?", next = "dd_raschal", when = { questDone = TODO_QUEST("The Missing Courier") } },
        { text = "Thank you.", next = "END" },
      },
    },
    dd_raschal = {
      lines = {
        { id = "dd_raschal_1", text = "Harder than he lets anyone see. Raschal ate at that table by the window every evening and teased me about the rain, and Ginro sent him out with the parcel himself. Now Ginro sits in Raschal's seat and reads the dispatches twice, as if one of them might bring him back." },
      },
      choices = {
        { text = "It wasn't his fault. The coast is dangerous.", next = "BACK", reply = "I've told him so, and so has the General, but grief doesn't listen to Sentinels any more than to innkeepers. Perhaps he'll hear it from you.", fx = { align = { light = 1 } } },
        { text = "He'll want whoever did it found and punished.", next = "BACK", reply = "He does, and he's said as much to Quintis. Feathermoon doesn't forget its dead, and the gnolls of the south may learn that the hard way.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind, Shyria.", next = "BACK" },
      },
    },
    talk = {
      lines = { { id = "t_default", text = "Naga, ogres, and whose turn it is to sweep. The last one causes the most arguments." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    rain = {
      lines = { { id = "r_default", text = "Once, for an afternoon, long ago, and the whole island came out to look at the sky. Then it started again, and we all felt better." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "The Sentinels talk on their way to sleep, and I hear it all as I bank the fire. Ask, and I'll share what I've heard." },
    },
    background = { { id = "tp_ba", text = "I've kept this inn as long as the Sentinels have kept this island. Neither of us has thought of leaving." } },
    advice = { { id = "tp_ad", text = "Dry your bowstring before you sleep. The damp here warps everything but a Sentinel's patience." } },
    elune = { { id = "tp_elune", text = "I light a candle to Elune for every Sentinel who goes out into the rain, and blow it out when she comes home. Some candles burn down on their own." } },
    tyrande = { { id = "tp_tyrande", text = "The High Priestess sent General Feathermoon to us, and the island has felt safer ever since. I have never met Lady Tyrande, but I have met her trust." } },
    dire_maul = { { id = "tp_dire_maul", text = "The Sentinels come back from Dire Maul with stories they tell only after the second cup. I keep the second cup ready." } },
    teldrassil = { { id = "tp_teldrassil", text = "I left Teldrassil for this island, where the rain never stops and the naga sing at night. I would not trade it back, but I miss the quiet branches sometimes." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "A traveler told me of a faire that moves from land to land with fortune-tellers and strange beasts. It has never come to Feathermoon, which is a shame, because we could all use a little foolishness." } },
    _none = { { id = "tp_none", text = "I keep the inn, and the General keeps the rest. Elune keeps the things neither of us can." } },
  },
}

-- Camp Mojache: the tauren camp in eastern Feralas.
P:NPC {
  key = "rokorhan", id = TODO_NPC("Rok Orhan"), name = "Rok Orhan",
  bible = "bibles/feralas.md", role = "soldier", tier = "major",
  communities = { "mojache" }, temper = { "fierce" }, values = { "loyal", "stern" },
  likesTone = "blunt", race = "Orc",
  prejudice = { class = "WARLOCK", amount = 10, why = "Fights the Gordunni and their fel-touched casters; sees the same rot in every warlock." },
  notices = { "class", "kit", "lock_shards", "lock_steed" },

  impression = {
    first = "Her one answer for most problems in Feralas is killing ogres.",
    third = "{name} met Rok Orhan, who leads the Horde's fight against the Gordunni ogres from Camp Mojache.",
  },

  greetings = {
    { id = "g_camp", text = "You want to help the Horde in Feralas? Good, then kill ogres; that's how. Bring back their ears and not their smell, if you can manage it." },
    { id = "g_away", when = { away = 14 }, text = "You've been gone {away}, and the ogres didn't stop breeding while you were away, so get your blade ready. Lok'tar, and back to work." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You hit harder than you did when I last saw you, and I can tell that just by looking. Good, then the Gordunni will learn to fear you, and I can send you deeper north." },
    { id = "g_word_threat", when = { word = "intimidated" }, text = "I hear you made one of the camp folk back down, and I'll allow it, once. Save that for the ogres, because they deserve it and our own people don't." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The camp says you've done good work for Mojache, and I listen when the camp agrees on something. Keep killing ogres, and they'll keep saying it." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "You smell like the Gordunni casters I've been killing all season. Stay on the far side of the fire." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "Thrall lets your kind serve, so serve, and leave the talking to those I trust." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You've killed more Gordunni casters than you've copied, so I'll say this once: you've done well. I'm still watching." },
  },

  notice = {
    { id = "n_scourge", cat = "class", when = { race = "Scourge", class = "WARRIOR" },
      text = "A dead warrior. The ogres won't know whether to hit you or run from you, and neither do I, so let's both aim at the ogres." },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "A warrior, good. The Gordunni are big and stupid, so hit them where it hurts, and that's everywhere if you hit hard enough." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Ogre clubs do that. Get mended and go back; they don't stop, so we don't either." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 15 } },
      text = "You carry a lot of shards, warlock, and I hope a few of them came off Gordunni shamans. Every ogre caster you put in a stone is one less that kills my warriors, so fill your bag." },
    { id = "n_lock_steed", cat = "lock_steed", when = { class = "WARLOCK", aura = { 5784, 23161 } },
      text = "That demon horse left burning hoofprints through Camp Mojache, and the kodos have been stamping ever since. Ride it at the ogres, not through my camp." },
  },

  start = "hello",
  nodes = {
    op_warchief = {
      lines = {
        { id = "opw_q", text = "Thrall sent me here to keep the Horde's road open, and I'll keep it open till I drop. But I hear a lot of grumbling on the road about him lately, so tell me true: what do you think of the Warchief?" },
      },
      choices = {
        { text = "Thrall's the best thing that ever happened to the Horde.", next = "op_warchief_r1", fx = { affinity = 2, align = { honor = 1 }, opinion = { warchief = "trust" } } },
        { text = "He's too soft on the humans. The Horde needs a harder hand.", next = "op_warchief_r2", fx = { affinity = -1, align = { honor = -1 }, trait = { stern = 1 }, opinion = { warchief = "soft" } } },
        { text = "He freed the orcs from the camps. That's a debt I'll never forget.", next = "op_warchief_r3", fx = { affinity = 3, opinion = { warchief = "admire" } }, when = { race = "Orc" } },
        { text = "He's a fair foe, for what that's worth from the Alliance.", next = "op_warchief_r4", fx = { opinion = { warchief = "respect" } }, when = { faction = "Alliance" } },
        { text = "I'd rather not judge the Warchief, Rok.", next = "BACK" },
      },
    },
    op_warchief_r1 = {
      lines = {
        { id = "op_warchief_r1", text = "Ha! Now that's a proper answer. Go tell it to the ogres, they need to hear it most." },
      },
      choices = {
        { text = "Can we turn to something else, Rok?", next = "BACK" },
      },
    },
    op_warchief_r2 = {
      lines = {
        { id = "op_warchief_r2", text = "Soft? I've seen him put a hammer through things you couldn't lift. He keeps the peace because he's strong enough to choose it, and you'd do well to learn the difference." },
      },
      choices = {
        { text = "Let's speak of something else, Rok.", next = "BACK" },
      },
    },
    op_warchief_r3 = {
      lines = {
        { id = "op_warchief_r3", text = "Nor I, friend, because every orc remembers those walls, whether they stood inside them or only heard the stories. Lok'tar!" },
      },
      choices = {
        { text = "Let me ask you about something else, Rok.", next = "BACK" },
      },
    },
    op_warchief_r4 = {
      lines = {
        { id = "op_warchief_r4", text = "It's worth something. Don't tell the braves I said so, but I'll take fair over friendly any day." },
      },
      choices = {
        { text = "I have another question for you, Rok.", next = "BACK" },
      },
    },
    xpt_rokorhan = {
      big = true,
      lines = { { id = "xpt_rokorhan_default", text = "Then take it to them properly, as a band and not as five heroes chasing their own glory. I've seen good fighters die in Dire Maul because each of them wanted to be the one who killed the chief." } },
      choices = {
        { text = "The band comes first. Glory is shared or it's nothing.", next = "BACK", reply = "Good. A band that moves as one comes home. I lost three braves at Dire Maul's gate to a grunt who wanted his name sung, and I won't lose more.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Every warrior earns their own glory. That's the Horde way.", next = "BACK", reply = "Then earn it, but if you earn it alone, you may find you have no one to tell about it.", fx = { align = { honor = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "If it hits hard, it helps. The Gordunni are many and foul, and I don't care whose god you swing for as long as you swing at them. Someday this land will heal, but not while the ogres hold the north." } },
      choices = {
        { text = "The Light will help this land heal once the ogres fall.", next = "BACK", reply = "Maybe it will, and I'll not argue, but it'll need the ogres dead first, and that's where I come in.", fx = { align = { light = 1 } } },
        { text = "The Light breaks skulls. That's all I need from it.", next = "BACK", reply = "Good. Then swing hard at the big ones' knees, and let the priests worry about the rest.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "In the caves and the old ruins to the north, where their shamans work foul magic with orbs and scrolls. Find their tracks, follow them to the shamans, and I will send the warriors in after you." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "In the caves and the old ruins to the north, where their shamans work foul magic. Follow their tracks, and let {pet} take the first bite, because the ogres fear a beast's teeth more than an orc's axe." },
      },
      choices = {
        { text = "I'll find them, but the kill should be face to face.", next = "BACK", reply = "Face to face, then, and I'll put my best warriors behind you when you find them.", fx = { align = { honor = 1 } } },
        { text = "An ambush kills just as dead. I'll strike from cover.", next = "BACK", reply = "Strike from cover, then, and I'll not ask you to explain it, as long as the shamans fall.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "Not much, I admit, but a forest full of angry beasts is harder to march through. Break enough Gordunni and the woods will quiet down, and then you can tend them however you like." } },
      choices = {
        { text = "Then break them. The forest needs them gone.", next = "BACK", reply = "I mean to, and I'll send for you when we march north again.", fx = { align = { honor = 1 } } },
        { text = "The woods need healing, not just more killing.", next = "BACK", reply = "Maybe so, but healing starts when the wound stops opening, and the Gordunni are the wound.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    shaman_ro = {
      lines = {
        { id = "sro_default", text = "Wrongly or rightly, all I know is that the elements answer them and the braves burn. You're the first shaman who's come out to Mojache in a moon; if you can turn their fire back on them, I'll owe you a drink." },
        { id = "sro_thrall", when = { origin = "orc_thrall_shaman" },
          text = "Thrall taught you himself? Then you know what it looks like when the elements are forced instead of asked. That's every Gordunni mage you'll meet." },
      },
      choices = {
        { text = "The elements will be freed from them.", next = "BACK", reply = "The shaman this camp has been waiting for, at last. The braves will thank you for it.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "I'll burn them with their own fire.", next = "BACK", reply = "Good. Let them taste what they've been throwing at us, and I'll watch from the front.", fx = { align = { light = -1 }, trait = { brave = 1 } } },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "The ogres have always had their warlocks and shamans, and their spells killed more of my warriors than their clubs did. If you mean to turn your power against them, I'll be glad of it, but I'll be watching where else you turn it." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "The ogres have always had their warlocks and shamans, and their spells killed more of my warriors than their clubs did. If you and that creature mean to turn your power against them, I'll be glad of it, but I'll be watching where else you turn it, and where it turns its eyes." },
      },
      choices = {
        { text = "I'll burn the Gordunni for the Horde.", next = "BACK", reply = "Good. The Horde will remember it, and so will I, and so will the Gordunni, the few who live.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll use what I wield as I see fit, orc.", next = "BACK", reply = "Then I'll be watching, and you'll find my eyes are sharper than an ogre's.", fx = { align = { honor = -1 } } },
        { text = "Enough of that. Let's talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "I would have you strike them however breaks them fastest. The Gordunni don't fight with honor, so I won't ask you to, but I'd want the job done cleanly and the camp told who did it." } },
      choices = {
        { text = "A sleeping ogre is still an enemy.", next = "BACK", reply = "That's right, and they're easier to kill that way, so go and kill them while they snore.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Even ogres deserve a fair fight.", next = "BACK", reply = "They don't give one, but if you want to offer it, I won't stop you, as long as they still die.", fx = { align = { honor = 1 } } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Badly enough. The Gordunni mages throw fire, and the brutes follow it in with clubs as big as a kodo's leg, and we've buried four this season. Belgrom sent me here to win, not to count graves, so I need healers who'll stand at the front line, not hide behind it." } },
      choices = {
        { text = "I'll stand at the front with them. That's where healing matters.", next = "BACK", reply = "Good. That's where the braves need you, and that's where I'll make sure you're guarded.", fx = { align = { honor = 1 } } },
        { text = "A dead healer helps no one. I'll stay back where it's safe.", next = "BACK", reply = "Then stay back, but stay close enough to reach the ones who fall, because they fall fast.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xcl_dm = {
      big = true,
      lines = {
        { id = "xcl_dm_default", text = "Then the Gordunni lost the only ogre they were ever afraid of, and an ogre with nobody to fear makes stupid choices. Belgrom sent me here to break them, and you've done a piece of it in one night, so I'll be telling him your name." },
      },
      choices = {
        { text = "The Gordok fought hard for their king. I'll grant them that.", next = "BACK", reply = "They did, I'll give them that, and I respect any warrior who dies for his chief, even an ogre.", fx = { align = { honor = 1 } } },
        { text = "They're ogres. They deserve whatever comes next.", next = "BACK", reply = "You've given them a start, so let's finish what you began.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Who rules the Gordok now?", next = "xcl_dm2" },
      },
    },
    xcl_dm2 = {
      lines = { { id = "xcl_dm2_default", text = "I've heard their custom says whoever kills the king takes his place, so the ogres in there may be calling you their king right now. If that's so, I'd laugh myself sick, and then I'd ask you to order them all off a cliff." } },
      choices = {
        { text = "Ogres can keep their crowns, Rok Orhan.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_pt_rokorhan", tags = { "news" }, when = { party = { size = 4 }, faction = "Horde" },
          text = "A full war band, here at Camp Mojache. Good, because the Gordunni don't fear one orc, but they learn to fear five." },
        { id = "h_cl_dm", tags = { "news" }, when = { killed = { name = "King Gordok" }, faction = "Horde" }, text = "They say you went into the ruins the Gordok call home and pulled down their king. Good, because every Gordunni in these hills looks at that ruin like it's a throne, and now it's an empty chair." },
        { id = "h_default", key = true,
          text = "Rok Orhan. Belgrom Rockmaul sent me to break the Gordunni ogres of Feralas, and they're many, and foul, and nearly broken." },
        { id = "h_eldre_resolved", tags = { "news" }, when = { thread = { id = "eldre_thalas", state = "resolved" }, faction = "Horde" },
          text = "The Gordunni are still arguing over who gets Gordok's chair, and I hope they argue all year. Keep your eyes on the hills, and on the island too, because the elves haven't stopped watching us." },
        { id = "h_threat", tags = { "news" }, when = { any = { { questActive = TODO_QUEST("A Threat in Feralas") }, { questActive = TODO_QUEST("The Ogres of Feralas") } } },
          text = "The Gordunni hold the hills north of camp, so thin them. Every ogre you drop is one fewer club at our gate." },
        { id = "h_belgrom", when = { questActive = TODO_QUEST("A Threat in Feralas") },
          text = "So Belgrom sent you, and that means your nerve is already proven. Let me tell you how things stand, and then you can decide if you're up to it." },
        { id = "h_ceremony", when = { questActive = TODO_QUEST("Dark Ceremony") },
          text = "Their shamans are holding some dark ritual out in the hills. Stop it before it finishes, or we'll all find out what it was for." },
        { id = "h_scroll", when = { any = { { questActive = TODO_QUEST("The Gordunni Scroll") }, { questActive = TODO_QUEST("The Gordunni Orb") } } },
          text = "The ogres are carrying scrolls and orbs, so bring them here. I want to know what an ogre's doing with writing." },
        { id = "h_proven", tags = { "news" }, when = { questRecent = { TODO_QUEST("The Ogres of Feralas"), days = 3 } },
          text = "You came back, and the Gordunni outpost is quieter for it. In time the land will heal, as long as we don't give up on it." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID" }, text = "A tauren druid, good! The Gordunni burn the old trees for their cookfires out west, and I'd like to see what a bear does to an ogre." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" },
          text = "Thrall lets your kind serve the Horde, and so I let you stand in my camp. But the Gordunni have their own dark casters, and you smell like them, so you'll understand if I don't care for it." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "I've no love for your craft, and I won't pretend I do. Say your piece, and then go and kill some ogres." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You've bled for Mojache, and I don't forget it. Speak." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" },
          text = "You walk soft for one of the Horde. Good, because the Gordunni sleep in shifts, and a blade that comes in the dark is worth ten that come at noon." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" },
          text = "You know how to follow a trail. Good, because the Gordunni hide in their caves and ruins, and I need someone who can track them to their doors." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "You've a healer's hands, priest. Good, because ogre clubs break bones my healers can't set, and I'm tired of sending braves home to Thunder Bluff on a litter." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Gordunni", min = 40 } }, text = "The Gordunni are counting their dead, and a good share of them are yours. Belgrom will hear of it, and so will every ogre in the Lower Wilds." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin. Can the Light break ogres? Because that's the only question I've got for anyone in Feralas." },
        { id = "h_dd_horns", tags = { "news" }, when = { questDone = TODO_QUEST("A Grim Discovery") }, text = "Krueg says you brought him a pile of Grimtotem horns big enough to make Belgrom smile, and Belgrom doesn't smile. Good work, and keep your back to a tree when you're in those hills." },
      },
      again = {
        { id = "h_again", text = "Ogres don't wait for talk, and an orc who talks too long forgets to swing." },
        { id = "h_again2", text = "Deeds speak louder than words in the Horde, and the ogres don't speak at all. Ask, then go hit something." },
      },
      choices = {
        { text = "What about the night elves at Feathermoon?", next = "ro_feather" },
        { text = "Do you care what the ogres do to the forest?", next = "druid_q", when = { class = "DRUID" } },
        { text = "Who are the Gordunni?", next = "gordunni" },
        { text = "Why did Belgrom send you?", next = "belgrom" },
        { text = "What are the ogres up to?", next = "ceremony" },
        { text = "I didn't expect an orc in a tauren camp.", next = "camp" },
        { text = "Warrior to warrior: how do you fight an ogre?", next = "warrior", when = { class = "WARRIOR" } },
        { text = "This is my people's camp.", next = "tauren", when = { race = "Tauren" } },
        { text = "I could read that orb for you.", next = "mage", when = { class = { "MAGE", "WARLOCK" }, any = { { questActive = TODO_QUEST("The Gordunni Scroll") }, { questActive = TODO_QUEST("The Gordunni Orb") } } } },
        { text = "My people once lived in these hills.", next = "skyborne", when = { race = "Skyborne" } },
        { text = "The ogres' shamans call on the elements wrongly.", next = "shaman_ro", when = { class = "SHAMAN" } },
        { text = "The Gordunni dabble in the dark too? I'd like to see how deep.", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "You'd have me strike the ogres in their sleep?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Where do the Gordunni hide, Rok Orhan?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "The Gordunni seem to be hurting your braves badly, Rok Orhan.", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Would the Light help you break the Gordunni, Rok Orhan?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "King Gordok is dead, Rok Orhan. I killed him in Dire Maul.", next = "xcl_dm", when = { killed = { name = "King Gordok" }, faction = "Horde" } },
        { text = "We'll take the fight to the Gordunni, Rok Orhan.", next = "xpt_rokorhan", when = { party = { size = 4 }, faction = "Horde" } },
        { text = "I'll fight.", next = "END", fx = { affinity = 2, trait = { brave = 1 }, standing = { mojache = 1 } } },
      },
    },

    ro_feather = {
      lines = {
        { id = "rof_default", narr = "He spits into the dirt and looks west, toward the sea.", text = "Shandris Feathermoon and her Sentinels, on their island fort off the coast. They watch us, we watch them. Some days their huntresses ride the same roads as my grunts, both of us chasing Gordunni, and nobody draws steel. Other days, somebody does." },
      },
      choices = {
        { text = "Have you ever met Shandris?", next = "ro_fe_met" },
        { text = "Is there no making peace with them out here?", next = "ro_fe_peace" },
        { text = "Strike first. Elves only respect strength.", next = "ro_fe_strike", fx = { align = { honor = -1 } } },
        { text = "Leave them be while the ogres are the real threat.", next = "ro_fe_leave", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ro_fe_met = {
      lines = {
        { id = "rofm_default", text = "Across a battlefield, once, both of us standing over the same dead ogre mage. She looked at me like I was something stuck to her boot. I looked at her the same way. Then we both went home. Best conversation I ever had with an elf." },
      },
      choices = {
        { text = "That's practically a treaty.", next = "BACK", reply = "Ha! Don't let the Warchief hear you say it. He'd make me write it down.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ro_fe_peace = {
      lines = {
        { id = "rofp_default", text = "Peace with the Sentinels? Tell that to the grunts they killed in Ashenvale. Tell it to the Warsong. Out here we have an understanding. That's as close to peace as orcs and elves are going to get in my lifetime." },
      },
      choices = {
        { text = "An understanding's something.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ro_fe_strike = {
      lines = {
        { id = "rofs_default", narr = "He grins, showing his tusks.", text = "My grunts would cheer you. But I've lost enough of them to the Gordunni, and those Sentinels can put an arrow through a fly at a hundred paces. I'll strike when the Warchief says strike, not before." },
      },
      choices = {
        { text = "Fair enough.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ro_fe_leave = {
      lines = {
        { id = "rofl_default", text = "That's how I see it. An enemy who leaves you alone is better than an ally who stabs you in the back, and the ogres would kill us both if they could. Let the elves keep their island." },
      },
      choices = {
        { text = "Wise words, Rok.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    gordunni = {
      lines = {
        { id = "go_default", text = "The strongest fighting force in Feralas, and they grow every season. Their outpost sits up the river to the north, and they'll push past it into everything we hold if we let them." },
      },
      choices = {
        { text = "They're just ogres.", next = "gordunni_mages", fx = { trait = { brave = 1 } } },
        { text = "What have they done to the land?", next = "gordunni_scar" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    gordunni_mages = {
      lines = {
        { id = "gm_default", text = "So I thought, until I met their ogre-magi, and their shamans, and their warlocks. Ogres with spells are ogres with ideas, and I don't like ogres with ideas." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    gordunni_scar = {
      lines = {
        { id = "gs_default", text = "Look around and you'll see it; their very presence scars this place. In the High Wilderness to the southwest they camp in old night elf ruins, among withered trees and fouled ground, and nothing grows where they've been." },
      },
      choices = {
        { text = "The land here might heal in time.", next = "gordunni_heal" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    gordunni_heal = {
      lines = {
        { id = "gh_default", text = "In time, if we push them back and keep them back. I'm a warrior, not a druid, but I know that a wound closes once you stop opening it." },
      },
      choices = {
        { text = "Then I'll help keep that wound closed.", next = "BACK", reply = "You're welcome here, and I'll see your name told at the fire tonight.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Better to burn the Gordunni out than wait for anything to heal.", next = "BACK", reply = "Burn them out, then, and I'll light the first torch myself, but the healing will still come after.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    belgrom = {
      lines = {
        { id = "b_default", text = "Ask Belgrom Rockmaul in Orgrimmar. He knows I'll still be hitting ogres when the rest have gone home, so he sends the bold ones to me." },
      },
      choices = {
        { text = "Do you ever stop?", next = "belgrom_rest" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    belgrom_rest = {
      lines = {
        { id = "br_default", text = "When the Gordunni do. Until then I sleep with my axe and eat standing up, and Innkeeper Greul scolds me for both." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },

    ceremony = {
      lines = {
        { id = "c_default", text = "Somebody found a filthy scroll at their outpost, plans for a meeting or a rite of some kind, run by their mage-lords, who carry strange orbs as well. Whatever they're calling up, I want it stopped before it comes." },
      },
      choices = {
        { text = "And the orbs they carry?", next = "ceremony_orb" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ceremony_orb = {
      lines = {
        { id = "co_default", text = "A mage-lord's orb holds real power, and I know my enemy well, but I can't tell you what it does. There's a mage in Orgrimmar, Uthel'nay, in the Darkbriar Lodge, who can." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    camp = {
      lines = {
        { id = "ca_default", text = "The tauren of Mojache are the reason the ogres haven't taken all of Feralas already. Their braves guard travelers on the roads, and I guard the braves from whatever's too big for them." },
      },
      choices = {
        { text = "Do they mind an orc giving orders?", next = "camp_orders" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    camp_orders = {
      lines = {
        { id = "cor_default", text = "I don't give them orders; I give ogres orders, mostly to fall down. The tauren decide their own business, and they've been kind to a loud orc who forgets to wipe her boots." },
      },
      choices = {
        { text = "What do the braves think of the Warchief?", next = "op_warchief" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    warrior = {
      lines = {
        { id = "wa_default", text = "Low and fast. An ogre swings high and slow, so get under the club and take its knees, and it can't reach you once it's down." },
      },
      choices = { { text = "Knees first. Understood.", next = "BACK", fx = { affinity = 2, trait = { brave = 1 } } } },
    },
    tauren = {
      lines = {
        { id = "t_default", text = "Yours, and I'm a guest in it, so don't think I forget. Your people have held this ground against the Gordunni longer than I've been here, and I fight beside them because they've earned it." },
      },
      choices = { { text = "Then fight on, guest.", next = "BACK", fx = { affinity = 2, standing = { mojache = 1 } } } },
    },
    mage = {
      lines = {
        { id = "m_default", text = "Maybe you could, but it's dangerous, and a master should look at it far from my camp. Bring the orbs to me and let Uthel'nay take the risk; that's what Orgrimmar feeds him for." },
      },
      choices = { { text = "Better Uthel'nay's eyebrows than mine.", next = "BACK", fx = { affinity = 1, trait = { cautious = 1 } } } },
    },
    skyborne = {
      lines = {
        { id = "sk_default", text = "You've come back to find ogres squatting in every ruin from here to the coast. I can't give you your hills back today, but I can give you something to hit while you wait." },
      },
      choices = { { text = "That'll do.", next = "BACK", fx = { affinity = 2, trait = { brave = 1 } } } },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "Ha! You've got a good eye, and I'll not argue with it. Say it louder so the camp can hear, and then go kill an ogre to prove you meant it." },
        { id = "s2", text = "Good words, and I'll take them. A warrior doesn't hear many out here, between the rain and the Gordunni, so I'm glad you spent some on me." },
      },
      fail = {
        { id = "f1", text = "I didn't come to Feralas to be sweet-talked, and the ogres won't die of it. Keep your breath for swinging your weapon." },
        { id = "f2", text = "Pah, you sound like a goblin selling me a wagon. If you think well of me, show it with Gordunni ears and not with talk." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Hah! Now that's how an orc likes to be spoken to, straight in the teeth. You've got a spine, and I've got ogres that need it." },
        { id = "s2", text = "You'd say that to my face, with my axe this close? Good, I like you, and I don't like many. Lok'tar!" },
      },
      fail = {
        { id = "f1", text = "Watch your mouth. I've split ogre skulls for less than that, and you're a lot smaller than an ogre." },
        { id = "f2", text = "You've got a loud tongue for somebody who hasn't bled for this camp yet. Earn the right to talk to me that way, or keep quiet." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "Hrm. You've got the look of somebody who means it, and I've seen enough fights to know when not to start one. All right, you've made me listen." },
        { id = "s2", text = "I'm not afraid of you, but I'm no fool, and I'd rather have you swinging beside me than at me. Say what you want, and I'll hear it." },
      },
      fail = {
        { id = "f1", text = "You think you're frightening? I fight things twice my height before breakfast, and some of them have two heads to shout with. Stand down." },
        { id = "f2", text = "Try that again in my camp and I'll put you on your back in front of everyone. Save it for the Gordunni, because it won't work on me." },
      },
    },
  },

  topics = {
    _gated = {
      { id = "gt1", text = "I don't talk about that with somebody who hasn't proved a thing to me. Kill some ogres for the camp, and then ask." },
      { id = "gt2", text = "No. That's for warriors I trust, and I don't trust you yet." },
    },
    knows = {
      { id = "tp_knows", text = "I know these ogres and this land better than I'd like. Ask, and be brief." },
    },
    grimtotem = { { id = "tp_grimtotem", text = "The Grimtotem are tauren trouble. The tauren here watch for them, and I watch for ogres." } },
    background = { { id = "tp_ba", text = "A warrior of the Horde, sent from Orgrimmar to break ogres. There's no more to it, and I like it that way.", next = "belgrom" } },
    advice = { { id = "tp_ad", text = "Never fight a Gordunni on a slope where it's above you. Ogres fall downhill, and they don't much care who's underneath when they do." } },
    thrall = { { id = "tp_thrall", text = "Thrall led us out of the camps, and every orc in Camp Mojache would die for him. I would die for him twice and complain about the first time." } },
    cairne = { { id = "tp_cairne", text = "The tauren of Mojache follow Cairne, and Cairne follows the Warchief, and that is why we share a camp. The old bull is wiser than me, so I let him do the thinking." } },
    dire_maul = { { id = "tp_dire_maul", text = "The Gordunni ogres crawl out of Dire Maul like rats from a burning barn. Kill enough of them and the ruin will empty, that is my plan." } },
    centaur = { { id = "tp_centaur", text = "I fought the Kolkar in the Barrens before I came to Feralas, and they are cowards with fast legs. The ogres are at least brave enough to stand still." } },
    tyrande = { { id = "tp_tyrande", text = "The night elves' priestess sends archers to shoot our scouts in Ashenvale and calls it defense. Let her come to Feralas and see what defense looks like." } },
    sylvanas = { { id = "tp_sylvanas", text = "The dead ones in Lordaeron are allies because the Warchief says so. I would not let one cook for me." } },
    _none = { { id = "tp_none", text = "I don't know, but if it's an ogre, I'll learn, and it'll learn what an orc's axe feels like." } },
    grievance = {
      { id = "gv_1", text = "You've not killed a single ogre for me, and you talk like you've killed a hundred. That's my problem." },
      { id = "gv_enemy", when = { grudge = "enemy" }, text = "You're Alliance, standing in Camp Mojache. My braves have buried friends on that elf boat's account, and they'd sooner bury you." },
      { id = "gv_prej", when = { grudge = "prejudice", class = "WARLOCK" }, text = "The Gordunni's casters stink of the same fel you carry, warlock. Every time I look at you, I smell them." },
    },
    amends = {
      { id = "am_1", text = "Go north to the Gordunni and bring me their heads. Then come and talk to me." },
      { id = "am_enemy", when = { grudge = "enemy" }, text = "You can't, not here. Go back to your elves on the island and leave this camp to people who belong in it." },
    },
    spite = {
      { id = "sp_1", text = "An ogre with a club would send you running, and I don't waste my words on cowards." },
      { id = "sp_enemy", when = { grudge = "enemy" }, text = "I think the night elves sent you to count my braves. Count them, then, and tell them we're more than enough." },
    },
    regard = {
      { id = "rg_1", text = "You fight hard and you don't talk much while you do it. That's the best thing I can say about anyone, and I'm saying it about you." },
      { id = "rg_earned", when = { fondness = "earned" }, text = "You've broken enough Gordunni skulls to earn a place at my fire, {name}. Sit there whenever you like." },
      { id = "rg_tone", when = { fondness = "tone" }, text = "You talk straight and you don't waste my time. Most visitors to Mojache take an hour to ask for directions." },
      { id = "rg_honor", when = { fondness = "alignment", alignment = { axis = "honor", min = 30 } }, text = "You fight with honour, {class}, face to face and blade to blade. The Warchief would be proud of you, and so am I, which is rarer." },
    },
    confide = {
      { id = "cf_1", text = "I asked Orgrimmar for a post in Ashenvale, where the real war is, and they sent me to break ogres. I complained for a month, and then I found I liked the ogres better than the orders." },
      { id = "cf_2", text = "The tauren of Mojache are better neighbours than I deserve. I shout at them and they bring me food anyway, and I've never worked out why." },
    },
    trust = {
      { id = "tr_1", text = "Trust the tauren of Mojache, all of them; they're slow to speak but they never lie. Trust my braves to fight, and trust me to tell you when you're being a fool." },
      { id = "tr_2", text = "Don't trust anybody in Grimtotem colours, whatever they tell you about Cairne. And don't trust a quiet ogre, because it's only waiting for its friends." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the slopes near Dire Maul, because the Gordunni roll rocks down on anyone who walks the road below. They think it's funny, and it is, if you're the ogre." },
      { id = "wo_2", text = "Keep clear of the Woodpaw gnolls in the south. They're weak alone, but they hunt in packs, and they'll steal your boots while you sleep." },
    },
    worries = {
      { id = "wy_1", text = "Every ogre I kill, two more crawl out of Dire Maul, and I've only so many braves. I worry I'll run out of warriors before that ruin runs out of ogres." },
      { id = "wy_2", text = "The Grimtotem in the south grow bolder every season, and Thunder Bluff won't hear a word against a tauren clan. I worry my braves will pay for that silence before the elders do." },
    },
    hopes = {
      { id = "hp_1", text = "I hope to see the Gordunni king dead and his whole ruin empty. Then I'll go to Ashenvale and fight a real war, if the Warchief will have me." },
      { id = "hp_2", text = "I hope to grow old enough to tell young grunts about the camps and have them not believe me. That's the best thing I can wish for my people." },
    },
    favor = {
      { id = "fv_1", text = "If you go into Dire Maul, come back and tell my braves what you saw in there. A story from someone who's been inside will do them more good than any speech of mine." },
      { id = "fv_2", text = "If you're going to Orgrimmar, tell anyone at the Warchief's hall who'll listen that Mojache holds. He won't need to hear it, but I want him to." },
    },
    friendship = {
      { id = "fr_1", text = "I do. I don't have many friends who aren't orcs or tauren, and I don't have many friends at all, so you're in rare company." },
      { id = "fr_earned", when = { fondness = { best = "earned" } }, text = "You've bled for Mojache and never once complained about it. That makes you blood to me, whatever your mother was." },
    },
    never_told = {
      { id = "nt_1", text = "In the camps I let a human guard beat me for something my brother did, and I never told him. He died at Hyjal thinking he'd got away with it, and I've never known whether I'm proud of that or angry." },
      { id = "nt_2", text = "I'm afraid of the sea, {name}. I'll fight any ogre in Feralas, but I won't stand on the shore at night, and my braves think it's because I'm watching the coast." },
    },
  },
  blurts = {
    { id = "bl_1", text = "The Gordunni in Dire Maul answer to a king called Gordok. Kill him, and the ogres there will bow to whoever did it, the fools." },
    { id = "bl_2", text = "The Grimtotem in the south of Feralas don't answer to Cairne, and I know it. Thunder Bluff doesn't want to hear about it, so I keep my braves away from their compound." },
  },
  confides = {
    { id = "cnf_1", text = "The Gordunni in the northern camps change their guards at midday, when the sun is hottest and they're laziest, so that's the time to hit them." },
    { id = "cnf_2", text = "The tauren of Mojache keep a spring north of the camp that the ogres have never found, and its water runs clean when the rivers run brown." },
    { id = "cnf_3", text = "The Grimtotem send their hunters north along the coast road at dawn, so stay off that road then unless you want a fight with tauren." },
  },
}

P:NPC {
  key = "orwin", id = TODO_NPC("Orwin Gizzmick"), name = "Orwin Gizzmick",
  bible = "bibles/feralas.md", role = "questgiver", tier = "quest",
  communities = { "mojache" }, temper = { "eager" }, values = { "curious", "ambitious" },
  notices = { "craft" },

  impression = {
    first = "He keeps a sack of rocks that might be a fortune.",
    third = "{name} met Orwin Gizzmick, a goblin at Camp Mojache who wants to know what the Gordunni cobalt is worth.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "My friend, you're back! Did you bring rocks? Please say you brought rocks, because I have buyers waiting." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Rocks or nothing, my friend, because I've no time for empty hands today." },
    { id = "g_ore", text = "You look like somebody who can carry rocks, my friend: valuable rocks, mysterious rocks, rocks I can sell to a dwarf for twice what they're worth!" },
    { id = "g_away", when = { away = 14 }, text = "You've been gone {away}, my friend! Did you bring rocks? A friend who comes back after that long usually brings rocks, or at least I like to think so, and I've already set the price." },
    { id = "g_word_deceived", when = { word = "deceived" }, text = "Word is you talked somebody in camp into believin' something they shouldn't have, and I have to say I'm impressed! Never on me, of course, because I'm a goblin, and we invented that trick and we hold the patent." },
    { id = "g_word_persuaded", when = { word = "persuaded" }, text = "Word is you talked someone round to your view, and I'd love to know how, my friend, because I've been trying to sell this camp on my ore for months and nobody's bought a single stone." },
  },

  notice = {
    { id = "n_miner", cat = "craft", when = { profession = { "Mining", "Engineering" } },
      text = "You know your ore! Have you ever seen Gordunni cobalt? Nobody has, my friend, well, except the ogres, and that's the problem with the supply chain." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Everybody is, my friend, but you're more interesting than most, because nobody understands you yet. The ogres guard an ore nobody understands either, and I'd like to study both of you, though I'll settle for sellin' the ore." } },
      choices = {
        { text = "Study the ore properly, Orwin, and share what you learn.", next = "BACK", reply = "Ah, a scholar after my own heart, my friend, and I'll share what I learn, at a very reasonable rate.", fx = { align = { honor = 1 } } },
        { text = "Sell it first, Orwin. Study it after.", next = "BACK", reply = "Now that's the goblin way, my friend, and I'll study the receipts very carefully afterwards.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Nobody knows, which is exactly what makes it special, and exactly why I want to be the first to sell it. The Gordunni dig it out with their big hands and do somethin' odd with it, and I'd dearly love a sample a warrior pried out of their grip, my friend." } },
      choices = {
        { text = "I'll fight the ogres for the Horde, not for your profit.", next = "BACK", reply = "Fair enough, my friend, the Horde's profit and mine just happen to line up very nicely this season.", fx = { align = { honor = 1 } } },
        { text = "If there's coin in it, I'll break the ogres for you.", next = "BACK", reply = "Now you're speakin' my language, my friend, and I'll make sure you get a cut of the first sale.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Look at me, my friend. I'm a goblin. Goblins who follow ogre trails end up as ogre suppers, which is bad for business and worse for the goblin. You hunters can step around a sleeping ogre without waking it, and that's a talent I'd happily rent by the hour." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Goblins who follow ogre trails end up as ogre suppers, my friend. You hunters can step around a sleeping ogre, though, and {pet} looks like it could sniff out cobalt in an ogre camp, if cobalt smells of anything." },
      },
      choices = {
        { text = "I hunt for Camp Mojache first. Your ore comes second.", next = "BACK", reply = "That's very loyal of you, my friend, and if you happen to pass any cobalt on the way, I'll be waiting.", fx = { align = { order = 1 } } },
        { text = "I'll go wherever the coin's best, Horde or not.", next = "BACK", reply = "Now there's a hunter with sense, my friend, and I'll see you're paid in coin that spends anywhere.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    rogue_or = {
      lines = {
        { id = "ror_default", text = "Now you're talkin' my language, my friend! Quiet is good, because quiet means nobody else hears about the cobalt before I've set a price on it. Bring me enough and I won't ask whose cart it fell off." },
      },
      choices = {
        { text = "I'll steal it. Ogres don't need it.", next = "BACK", reply = "Exactly what I was thinkin', my friend, and I'll have the scales ready when you get back.", fx = { align = { honor = -1 }, affinity = 2 } },
        { text = "I'll fight for it openly, goblin.", next = "BACK", reply = "Openly, eh? Brave and noisy, my friend, but bring back the ore and I'll not care how you got it.", fx = { align = { honor = 1 } } },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "It hums, pal! Ogres don't guard anything unless it hums. Orgrimmar wants to know if it's useful, I want to know if it's sellable, and you might be the one who can tell us both." } },
      choices = {
        { text = "Some things shouldn't be sold, Orwin.", next = "BACK", reply = "Shouldn't is a strong word, my friend, and I've never let a strong word stand between me and a good margin.", fx = { align = { order = 1 } } },
        { text = "Sell it. Let the buyers worry about the risk.", next = "BACK", reply = "My thinking exactly, my friend, and I'll write that on the receipt, in very small print.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Steal is a strong word for taking somethin' from an ogre who'd crack your skull for looking at it. I'd call it collection on behalf of the Horde, my friend, with a small handling fee left over for a goblin's curiosity." } },
      choices = {
        { text = "I'll do it for the Horde, not your purse.", next = "BACK", reply = "For the Horde, then, my friend, and the Horde's purse and mine will both be grateful.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll do it for whoever pays the most.", next = "BACK", reply = "A true professional, my friend, and I'll match any offer you get, plus a little extra for loyalty.", fx = { align = { honor = -1 } } },
        { text = "Never mind the cobalt.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "If it does, it hasn't said so, and I've been listening very carefully, my friend. The ogres tear whole hillsides open for that cobalt, though, and leave the rest to wash into the streams, and even I can see that's no way to treat a place, or a resource." } },
      choices = {
        { text = "Then take only what you need, and leave the hills whole.", next = "BACK", reply = "Fair enough, my friend, and I'll try, though I'll admit whole hills are very hard to leave alone.", fx = { align = { light = 1 } } },
        { text = "The ogres started it. Take everything you can carry.", next = "BACK", reply = "That's the spirit, my friend! I'll bring a bigger cart next time, and a cousin to push it, and I'll only charge him half the usual rate for the privilege.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Orwin Gizzmick, here on Orgrimmar's business and a bit of my own, my friend, mostly my own. The ogres guard an ore up north nobody understands, and I'd like to understand it, and then sell it." },
        { id = "h_cobalt", tags = { "news" }, when = { questActive = TODO_QUEST("Gordunni Cobalt") },
          text = "Gordunni cobalt, from their compound, my friend. They guard it jealously, which is how you know it's worth something, and worth something is my favourite kind of rock." },
        { id = "h_cobalt_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Gordunni Cobalt"), days = 3 } },
          text = "Twelve samples, all glowin', all mine! Somewhere out there is a buyer who'll pay a pretty penny for these, my friend, and I mean to find them before the glow wears off." },
        { id = "h_rocks", when = { metBefore = true }, text = "I've got a sack of rocks under my bed that might be worth a fortune, or might be rocks, my friend. Science is mostly waiting to find out, and business is mostly pretending you already know." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Totems, eh? Do the earth spirits know anything about the ore the ogres guard up north? Because the rocks under my bed won't tell me, my friend, and I've asked nicely and offered a cut." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Holy robes, and here I thought this camp was all braves and drums! Do your gods care about ore, I wonder? I've a sample that could use a blessing, my friend, or at least an appraisal." },
        { id = "h_hlock", when = { class = "WARLOCK", race = { "Orc", "Scourge" } }, text = "I won't ask where your power comes from, my friend, if you don't ask where my samples come from. That's what we in the trade call a mutual understanding." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" },
          text = "You can feel magic, right? Tell me what you feel off this lump of cobalt, would you, my friend? The Gordunni guard it like their mothers' bones, and I'd like to know why before I price it." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" },
          text = "You've got light fingers, I can tell! You know, my friend, the Gordunni keep their best cobalt in the deepest parts of their camps, and I'd pay very well for a sample that didn't come with an ogre attached." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" },
          text = "That's a big axe! Perfect, my friend, the ogres up north are sitting on a cave full of ore, and somebody's going to have to ask them politely, by which I mean with an axe." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" },
          text = "You've got tracker's boots on! You'll have seen the ogre trails through the woods, then, my friend, and I'd bet my best sample you could follow them straight to my ore." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "Oh, one of the Circle. Now, I know what you're going to say about digging, my friend, so let me get in first: the ogres dug it up before me, and I'm only taking it off their hands, as a public service." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin! Oh, now there's a curiosity, my friend, and you know how I feel about curiosities, which is that they're worth somethin' to somebody." },
      },
      again = {
        { id = "h_again", text = "More questions? Ask fast, my friend; time is money, and so is cobalt." },
      },
      choices = {
        { text = "What's this ore the ogres guard?", next = "cobalt" },
        { text = "You must have a buyer in mind for it.", next = "sell" },
        { text = "Feralas is a long way to come, Orwin.", next = "why" },
        { text = "I mine. What should I know about it?", next = "miner", when = { profession = "Mining" } },
        { text = "This is tauren land, goblin.", next = "tauren", when = { race = "Tauren" } },
        { text = "I could lift some cobalt off the ogres quietly.", next = "rogue_or", when = { class = "ROGUE" } },
        { text = "Should we really be digging up the ogres' ore, Orwin?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "The ogres' ore must be something special.", next = "xhcast", when = { class = { "PRIEST", "WARLOCK" }, race = { "Orc", "Troll", "Scourge" } } },
        { text = "What makes you think the cobalt is magical?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "You want me to steal from the ogres?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "What's so special about the ore the ogres guard, Orwin?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "You'd rather not follow the ogre trails yourself, Orwin?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Does the earth not mind your digging, Orwin?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Am I worth something to somebody, Orwin?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I'll get you some.", next = "END", fx = { affinity = 1 } },
      },
    },

    cobalt = {
      lines = {
        { id = "c_default", text = "Gordunni cobalt, I call it, some kind of mineral the Gordunni dig up near their outpost, my friend, and it glows blue, which is never nothing in my experience. The trouble is they don't leave it lying around; they bury it again, like misers." },
      },
      choices = {
        { text = "What would ogres want with burying it?", next = "cobalt_bury" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    cobalt_bury = {
      lines = {
        { id = "cb_default", text = "To keep it away from folks like me, obviously, which only proves it's valuable. I'll lend you my shovel, my friend, deposit waived, so look for the blue glow at the outpost north of here and start diggin'." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    sell = {
      lines = {
        { id = "s_default", text = "Whoever pays, my friend, whoever pays! I'll take it along on my travels, and somewhere between here and the sea there's always somebody with more gold than sense." },
      },
      choices = {
        { text = "And if it's worthless?", next = "sell_worthless" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    sell_worthless = {
      lines = {
        { id = "sw_default", text = "Then it's worthless blue rocks that glow, which is still a very good story to sell with them, my friend. A goblin never carries anything he can't sell one way or another." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },

    why = {
      lines = {
        { id = "w_default", text = "I just got here, my friend, and I heard the ogres have interesting minerals in their hills, so here I am. Feralas is wet, and loud, and everything wants to bite me, but nobody else is diggin', and that's my favourite kind of market." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },

    miner = {
      lines = {
        { id = "mi_default", text = "That a rock that glows and a rock that's buried are two different kinds of valuable, and one that does both is a treasure, my friend. Bring me cobalt, and keep a piece for yourself, because I won't count too carefully, and that's a rare thing for a goblin to say." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { affinity = 2 } } },
    },
    tauren = {
      lines = {
        { id = "t_default", text = "And very fine land it is, with very generous hosts, and I'm only digging in the ogres' corner of it! Nobody here's going to miss a few rocks from the Gordunni, my friend, and the Gordunni can file a complaint." },
      },
      choices = { { text = "See that nobody does.", next = "BACK", fx = { trait = { stern = 1 } } } },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "That's exactly what I'm trying to find out, my friend, and the ogres aren't telling. It's heavy and it's blue, and I've a hunch it would take an enchantment better than iron, so somebody in Orgrimmar is going to want a cartload of it at a fat price." } },
      choices = {
        { text = "Sell it first. The study can wait.", next = "BACK", reply = "Now you're thinkin' like a goblin, my friend, and I'll study the profits very carefully afterwards.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Study it properly before you sell a single stone.", next = "BACK", reply = "Properly, properly, my friend, I'll study it so properly the price will double while I wait.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Digging, studying and then selling, in that order, my friend, and the ogres haven't the faintest idea what they're sitting on. If the earth spirits object, they're welcome to tell me themselves, and I'll gladly take notes and offer terms." } },
      choices = {
        { text = "Ask the earth's leave first, Orwin. It's only courteous.", next = "BACK", reply = "If they answer, my friend, I'll ask nicely, and if they don't, I'll take it as a yes.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "If the ogres can't use it, somebody should profit.", next = "BACK", reply = "Exactly, my friend, and I'll make sure that somebody is me, with a little something for you.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "I keep my ears open for anything that might be worth money, my friend, which is nearly everything. Ask!" },
    },
    background = { { id = "tp_ba", text = "A goblin with a shovel, a sack and a nose for things that glow, my friend. That's the whole of the story, and the rest is profit." } },
    advice = { { id = "tp_ad", text = "Always dig where somebody else has been guarding, my friend, because nobody guards dirt." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay is where a goblin goes to make his fortune and where my fortune went to make somebody else's, pal. I'll be back there with a sack of rocks someday and they'll be sorry." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's got the best auction house this side of Undermine, and the worst water, and both are expensive. If my rocks are worth what I think, I'll sell them there." } },
    steamwheedle = { { id = "tp_steamwheedle", text = "The Cartel keeps the peace in the ports, and the peace is very good for business, which is the only reason anybody keeps it. I'm a loyal member, on my mother's ledger." } },
    dire_maul = { { id = "tp_dire_maul", text = "Dire Maul's crammed full of old elf trinkets, and the ogres sitting on them don't know a relic from a rock. That's either a business opportunity or a funeral, depending who goes in." } },
    ratchet = { { id = "tp_ratchet", text = "Ratchet's a good port with a bad smell, and the bad smell's the Venture Company's lumber yards. I don't buy from those guys, they don't share." } },
    _none = { { id = "tp_none", text = "If it's not a rock, my friend, it's not my business, and if it is, it's for sale." } },
  },
}

P:NPC {
  key = "greul", id = TODO_NPC("Innkeeper Greul"), name = "Innkeeper Greul",
  bible = "bibles/feralas.md", role = "innkeeper", tier = "service",
  communities = { "mojache" }, temper = { "warm" }, values = { "generous" },
  notices = { "weary", "lock_pact" },

  impression = {
    first = "Her fire feels like the safest spot in Feralas.",
    third = "{name} met Innkeeper Greul, the hospitable tauren who keeps the fire at Camp Mojache.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "There's my favourite traveller. Sit by the fire; I've a bowl set aside just for you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Sit if you want. Eat if you pay. Don't start trouble in my camp." },
    { id = "o_war_soft", when = { gossip = { topic = "warchief", stance = "soft" } }, text = "Rok's been stomping around the camp since you told her the Warchief's gone soft. Sit by my fire a while, and give her time to cool off." },
    { id = "g_inn", text = "Come in, come in! Feralas is wide and wet and full of teeth, but in here it's just warm, and the only thing that bites is the pepper in the stew." },
    { id = "g_home", when = { homeInn = { "Camp Mojache" } }, text = "Welcome home to Mojache. The hides are dry, the kettle's on, and the Earth Mother kept the rain off the cookfire for once." },
    { id = "g_away", when = { away = 14 }, text = "Look who's come back after {away}! Shake off the rain and sit down, because the stew's been waiting nearly as long as I have." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "One of the braves came in grinning tonight and said it was because of you, and I've never seen that one grin before. Whatever you told him, you have my thanks." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The whole camp's been talking about how you helped Mojache, and they've been talking about it loudly, over my stew. Sit down, because they'll want to hear it from you." },
  },

  notice = {
    { id = "n_weary", cat = "weary", place = "before", when = { resSick = true },
      text = "You look worn thin as old hide. Sit; nothing in Feralas can reach you for an hour." },
    { id = "n_lock_pact", cat = "lock_pact", when = { aura = { 6307, 7804, 7805, 11766, 11767 } },
      text = "You're running warm, friend, warmer than the fire behind me, and I think that is the imp's pact in your blood. Sit away from the hearth and drink some water, because I would like my guests to stay where I put them." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "They're tauren, so they mind quietly and then they get over it. The Light warms you the way a fire warms the rest of us, and I think they understand that better than they'd say." } },
      choices = {
        { text = "The Light is a warmth to share, Greul.", next = "BACK", reply = "I think the braves are beginning to feel it, little one, even if they will not say so.", fx = { align = { light = 1 } } },
        { text = "I don't need their understanding, only room by the fire.", next = "BACK", reply = "There is always room by the fire, little one, and the understanding usually comes with the stew.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Many, and some who come back carrying others, and I feed them all the same. The Gordunni hit hard, and the braves of Mojache hit harder, but even the toughest of them goes quiet when the stew is hot." } },
      choices = {
        { text = "There's no shame in grieving after a battle.", next = "BACK", reply = "No shame at all, and I am glad you know it, because many of the young ones do not.", fx = { align = { light = 1 } } },
        { text = "A warrior should keep his grief to himself.", next = "BACK", reply = "Some do, and some cannot, and I feed them all, because grief eats less when the belly is full.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Stories, mostly, of yetis in the caves and great bears in the hills, and meat when the hunt is good. They sit here and argue over whose beast is bravest until the fire burns low, and I let them, because it's better than hearing about the ogres." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Stories, mostly, of yetis in the caves and great bears in the hills, and whose beast is bravest. Your {pet} is the bravest I've seen tonight, I think, and you may tell the others I said so, because they'll argue with me and I enjoy it." },
      },
      choices = {
        { text = "A hunt's only worth telling if it's told true.", next = "BACK", reply = "True, little one, though I have never heard a hunt told true by this fire, and I would miss the stretching.", fx = { align = { honor = 1 } } },
        { text = "A good story's worth a little stretching.", next = "BACK", reply = "The braves agree, so they stretch until the bear is the size of a kodo.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "The Twin Colossals, mostly, and the giants who walk the shore beneath them. Some of the old braves say the giants are older than the ogres and only angry because something woke them." } },
      choices = {
        { text = "Then the giants should be left in peace.", next = "BACK", reply = "That is my thought too, and the elders agree, though the young braves itch to try their spears.", fx = { align = { light = 1 } } },
        { text = "Old or not, they're a danger to the camp.", next = "BACK", reply = "They may be, but they have not come to the camp yet, and I hope they never do.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "You'd have more friends in this camp than any warchief, little one! Still, I think the Earth Mother means for us to get wet now and then, and a warm fire and a bowl of stew are their own kind of magic." } },
      choices = {
        { text = "The Earth Mother gives us the rain for a reason.", next = "BACK", reply = "She does, little one, and I think the forest would agree, though the braves complain about their boots.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "No one should suffer rain that magic can stop.", next = "BACK", reply = "Try, little one, and I will make you an extra bowl if you succeed.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else, then?", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "You'll forgive me for keeping a bucket of water nearby while you're here, won't you? I'll feed anyone of the Horde who comes to Mojache, but I'd like my roof to stay where it is." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Then you'll forgive me for fetching a bucket of water while your demon is standing this close to my thatch, won't you? I'll feed anyone of the Horde who comes to Mojache, and I'll even feed you, but I'd like my roof to stay where it is, so keep it outside." },
      },
      choices = {
        { text = "I'll keep my little one in line. You have my word.", next = "BACK", reply = "Thank you, little one, and I will keep the bucket nearby anyway, out of habit.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A little chaos is in its nature. And in mine.", next = "BACK", reply = "Then I will keep two buckets, and I will hope its nature is satisfied by the fire in the pit.", fx = { align = { order = -1 } } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Innkeeper Greul. Braves, hunters, traders, all of them pass my fire, and while Mojache keeps travelers safe, I keep them fed." },
        { id = "h_rain", when = { metBefore = true }, text = "Rain again; it always rains in Feralas. The ogres hate it, and that's the only thing I like about it." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "A druid of the Earth Mother at my fire! Sit, because the braves say you hear things in Feralas the rest of us miss, and I like a good story with my stew." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman by my fire! Sit down, because the rain in Feralas never stops, and your kind are usually the ones who brought it." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest at my fire! Sit and eat, and if the braves come in torn up from the ogre hills tonight, I'll know where to send them." },
        { id = "h_hrogue", when = { class = "ROGUE", race = { "Orc", "Troll", "Scourge" } }, text = "You came in out of the rain without a drip on the floor, which is a trick I'd like to learn. Sit down and warm yourself, and keep your hands on your own bowl." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" },
          text = "Wet robes again! Sit by my fire and dry those robes, because Feralas rains every day, and I've yet to see a spell that keeps the wet out of a traveler's boots." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" },
          text = "You're welcome at my fire, as every traveler is. But tell that little companion of yours not to play with the flames, because the last imp that came through set my roof thatch smoldering." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" },
          text = "Soaked through and still gripping that weapon! Set it down by the fire, friend; nobody here will steal it." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" },
          text = "Come in from the rain, and bring your beast close to the fire, for the wet gets into fur worse than it gets into skin." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "Come in, come in, out of the rain. A Forsaken who carries the Light is as welcome by my fire as anyone, though the braves may need a moment." },
        { id = "h_dd_horns", tags = { "news" }, when = { questDone = TODO_QUEST("A Grim Discovery") }, text = "Krueg came through here with a sack of Grimtotem horns over his shoulder and your name in his mouth, loud enough for the whole camp to hear. Some of the braves cheered, and some of the elders went very quiet." },
        { id = "h_dd_deaths", when = { deaths = { min = 10 } }, text = "You have the tired look of someone who has walked back from the spirit healer more than once. Sit by my fire and dry off, because the rain in Feralas doesn't care how many times you've died." },
      },
      again = { { id = "h_again", text = "Something more? Sit a while longer; the rain isn't going anywhere, and the Earth Mother means it to grow the grass." } },
      choices = {
        { text = "Every brave deserves a fire and a full bowl.", next = "BACK", reply = "That's my creed. Mojache keeps them safe, and I keep them fed.", fx = { align = { light = 1 } } },
        { text = "Braves should hunt their own food, not wait to be fed.", next = "BACK", reply = "They do hunt. Then they come here, and they eat. As will you.", fx = { align = { light = -1 } } },
        { text = "What do the braves whisper about, Greul?", next = "druid_q", when = { class = "DRUID" } },
        { text = "Tell me about Mojache.", next = "camp" },
        { text = "That orc by the gate is a loud one.", next = "rok" },
        { text = "Do you miss Mulgore?", next = "mulgore", when = { race = "Tauren" } },
        { text = "Does the rain in Feralas ever stop, Greul?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "What dangers do travelers bring you word of?", next = "xhcast", when = { class = "PRIEST", race = { "Orc", "Troll", "Scourge" } } },
        { text = "Someone's been asking strange questions at your fire, I'd guess.", next = "xhrogue", when = { class = "ROGUE", race = { "Orc", "Troll", "Scourge" } } },
        { text = "Magic could keep the rain away, Greul.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Some companions are hard to control, Greul. Mine likes fire.", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Do you see many warriors come back from the ogre lands, Greul?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "What do the hunters of Mojache bring to your fire, Greul?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Do the braves mind a Forsaken paladin, Greul?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Why did the elders go quiet about the horns, Greul?", next = "dd_horns", when = { questDone = TODO_QUEST("A Grim Discovery") } },
        { text = "Just a rest, thank you.", next = "END" },
      },
    },
    dd_horns = {
      lines = {
        { id = "dd_horns_1", text = "Whatever tribe they came from, friend, those horns grew on tauren heads. The Grimtotem are a shame on our people, and they would kill every orc in this camp if they could. But some of our elders remember sharing fires with them, before the tribes split." },
      },
      choices = {
        { text = "The Grimtotem chose their side. The bounty is fair.", next = "BACK", reply = "Krueg would agree with you, and so would most of the braves. I only ask you not to wave the horns around near the elders' fire.", fx = { align = { honor = -1 } } },
        { text = "Trophies from kin are a hard thing. I understand.", next = "BACK", reply = "Thank you for that; it's more than Krueg ever said. The orcs are good allies, but they don't always see what we see.", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else, Greul.", next = "BACK" },
      },
    },
    camp = {
      lines = {
        { id = "c_default", text = "We sit above Wildwind Lake, where the stream runs through the middle of camp, and our hides are the thickest you'll find in Kalimdor. Our braves walk the roads so travelers reach us in one piece." },
      },
      choices = {
        { text = "Your braves seem to be guarding against something.", next = "camp_braves" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    camp_braves = {
      lines = {
        { id = "cb_default", text = "Ogres from the north, gnolls from the west, and whatever's hungry in between. Feralas has more teeth than it has trees, and it has a great many trees." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    rok = {
      lines = {
        { id = "r_default", text = "Rok Orhan, and she's loud because the ogres are loud, I think. She eats standing up and sleeps with her axe, and she won't take a seat at my fire no matter how often I offer." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    mulgore = {
      lines = {
        { id = "m_default", text = "The open grass, yes, and the sky with nothing in it. But the Earth Mother is under this wet ground too, so I put my hand on it in the morning, and she's still there." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 1 } } },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Ogres from the west, gnolls in the southern woods, and the old elf ruins at Dire Maul, which the braves won't go near after dark. A spellcaster might find work in any of them, but I'd rather you came back to eat my stew afterward." } },
      choices = {
        { text = "I'll clear the road so your travellers come home.", next = "BACK", reply = "Thank you, little one, and I will keep a bowl warm for you when you come back.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll go where the treasure is. Dire Maul sounds promising.", next = "BACK", reply = "Then go carefully, and come back to tell me what you found, because the braves will want the story.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhrogue = {
      big = true,
      lines = { { id = "xhrogue_default", text = "Travelers ask strange questions all the time, and it's half of why I like the job. Lately a few goblins have been asking about Dire Maul's old treasures, and I told them the ruins aren't for selling." } },
      choices = {
        { text = "Good. Some places should stay untouched.", next = "BACK", reply = "They should, and I hope the goblins take the hint.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The goblins have the right idea, if you ask me.", next = "BACK", reply = "Perhaps, but I have heard what lives in those halls, and I do not think it wants to be sold.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Not that I've seen, and the elders say the forest drinks so deeply because it's older than almost anything else in Kalimdor. The braves complain about wet boots, and I tell them to take it up with the water spirits, and then I send them to you." } },
      choices = {
        { text = "The rain feeds the forest. We should be grateful for it.", next = "BACK", reply = "We should, and I am, though my boots are not as grateful as I am.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The forest could stand to dry out. I'm sick of mud.", next = "BACK", reply = "So are the braves, little one, but the forest is older than all of us, and it likes its mud.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "Everyone who passes my fire leaves a little news behind. Ask, and I'll share what I've gathered." },
    },
    background = { { id = "tp_ba", text = "I keep the fire at Mojache. Every tauren camp needs one, and this one is mine." } },
    advice = { { id = "tp_ad", text = "Rub your hides with fat before you go into the rain. The braves laugh at it, and then they borrow my pot." } },
    thrall = { { id = "tp_thrall", text = "The Warchief stopped at an inn I worked once, before Mojache, and ate his stew like any grunt. That's the kind of chief worth following." } },
    cairne = { { id = "tp_cairne", text = "My people follow Cairne, and we're quiet and slow to anger, though the braves here eat more than any orc I've ever fed. I like that in a guest." } },
    dire_maul = { { id = "tp_dire_maul", text = "The hunters who go up toward Dire Maul come back with their armor dented and their stories bigger. I feed them either way." } },
    grimtotem = { { id = "tp_grimtotem", text = "The Grimtotem are tauren who've decided they hate everyone, and they sit up in the hills hating us. The Mojache tauren won't speak of them at supper." } },
    booty_bay = { { id = "tp_booty_bay", text = "Goblin traders come up the coast from Booty Bay and sell me spices at three times the price. Then they eat here and complain about my prices." } },
    _none = { { id = "tp_none", text = "I keep the fire, and Rok Orhan keeps the ogres away, so ask her. She'll answer the way an orc does, short and to the point, and then she'll go hit something." } },
  },
}
