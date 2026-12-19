-- Valormok: a bare Horde camp against the northern mountains, a dozen warriors short. Voice: bibles/azshara.md
local P = RPGDialogueAPI:Pack("rpgd.azshara")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "agtor", id = TODO_NPC("Ag'tor Bloodfist"), name = "Ag'tor Bloodfist",
  bible = "bibles/azshara.md", role = "soldier", tier = "quest",
  communities = { "valormok" }, temper = { "steady", "proud" }, values = { "loyal", "brave" },
  prejudice = { class = "WARLOCK", amount = 12, why = "Loyal Horde officer whose father died in the camps still sick for the demon's blood." },
  notices = { "race", "class", "lock_shadow" },

  impression = {
    first = "He believes the Horde will win here because someone has to.",
    third = "{name} met Ag'tor Bloodfist, who holds Valormok after Magus Rimtori's betrayal cost it a dozen warriors.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back in Ashenvale, and I'll admit you've been useful. I still don't trust easily, but I'm glad of your hands here." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hm. I'll use your hands, but I'll not trust them, so say your piece and stand where I can see you." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "Thrall broke the demon's hold on us, and you went looking for it again. I'll use your hands here, but I'll never trust them." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "My father died in the camps still sick for the blood Gul'dan's warlocks fed us. Don't stand so close." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You've fought for Valormok like any grunt, and your demon has kept its claws for the elves. I'll call you Horde, and don't expect more than that." },
    { id = "g_default", when = { ["not"] = { questDone = TODO_QUEST("Betrayed") } }, text = "Lok'tar. Valormok can use another blade, and you've not come a moment too soon, for we have dead to avenge." },
    { id = "g_back", when = { metBefore = true }, text = "Lok'tar, friend. The camp's still standing, more or less." },
    { id = "g_avenged", when = { questDone = TODO_QUEST("Betrayed") }, text = "There's the one who brought me the elf's head! Sit by my fire whenever you like." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, friend, and Valormok's still standing, though the satyrs ran off with two tents and the cook's best pot. Come and sit by the fire." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown a good deal since I first saw you, and I can see it in your stance. The Horde will win here, and you're part of why I believe it." },
    { id = "g_word_threat", when = { word = "intimidated" }, text = "Word in camp is you put the fear into somebody here, and I'll not have my own grunts cowed, so save that look for the elves on the cliffs." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The camp's been talking about how you helped Valormok, and after the dead we've buried, I am glad to hear it." },
  },

  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "An orc of Durotar, out in this elf-haunted forest. Good; I'm tired of explaining the Horde to people who aren't in it." },
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "The spirits here are angry and old, and they don't like us much. Maybe they'll like you better." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The air goes cold and thick around you, warlock, like the air in the old camps before the Horde was freed. Thrall says your kind can serve without that taint, so I'll watch you and hope he's right." },
  },

  start = "hello",
  nodes = {
    op_ashenvale = {
      lines = {
        { id = "opa_default", text = "The Warsong cut the forest in Ashenvale because Orgrimmar needs timber, and the Sentinels bleed us for every tree. My grunts argue it every night by the fire, so you may as well join them. Is it worth it?" },
      },
      choices = {
        { text = "We're cutting their forest. They have every right to fight.", next = "op_ash_wrong", fx = { align = { honor = 1 }, opinion = { ashenvale = "wrong" } } },
        { text = "The Horde needs that wood. The elves can learn to share.", next = "op_ash_need", fx = { affinity = 1, align = { honor = -1 }, opinion = { ashenvale = "necessary", warsong = "admire" } } },
        { text = "The Earth Mother weeps for every tree that falls.", next = "op_ash_wrong", fx = { opinion = { ashenvale = "wrong" } }, when = { race = "Tauren" } },
        { text = "I'll fight where the Warchief sends me.", next = "BACK", fx = { trait = { stern = 1 } } },
      },
    },
    op_ash_wrong = {
      lines = {
        { id = "opaw_default", text = "Maybe they do, and maybe I'd fight too if someone came for my trees. But Orgrimmar's walls need timber, and I'm a soldier, so I'll leave the right of it to wiser heads than mine." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    op_ash_need = {
      lines = {
        { id = "opan_default", text = "The Warsong say the same, and they say it with axes. I won't argue with you, but I've noticed that the elves never seem to run short of arrows." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Maybe, maybe not, for the elf's magic killed them fast. But I'll take you now, and the Horde will win here because someone has to, and if that someone glows a little, so be it." } },
      choices = {
        { text = "I'll fight for Valormok. The Horde will hold here.", next = "BACK", reply = "Good. Then you're one of us now, glowing or not, and Valormok will hold. Lok'tar.", fx = { align = { order = 1 } } },
        { text = "Your commander's bargain killed them. I won't die for it.", next = "BACK", reply = "Belgrom's bargain, not mine, but I'll not argue that it killed them. Fight for the living, then, if not for him.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "If anyone can, it's your kind, because they leave no tracks a grunt would see, but they leave them all the same. Find where they camp past the northern bluffs, and I'll have my answer for the dead of Valormok." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "And send {pet} ahead of you through the trees. The elves' mages set traps, and better a sniffing nose than another warrior." },
      },
      choices = {
        { text = "I'll find them and bring you the truth along with their heads.", next = "BACK", reply = "Good. Truth and heads, both, and I'll know what to do with each.", fx = { align = { honor = 1 } } },
        { text = "I'll find them and finish them before they ever see me.", next = "BACK", reply = "Then do it quick and clean, hunter, and tell me how many. I want to know the price they paid.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Ag'tor?", next = "BACK" },
      },
    },
    warrior_ag = {
      lines = {
        { id = "wag_default", text = "Answer for them, then, and do it properly. They died in a ruin, betrayed and outnumbered, without a chance to see who killed them; whatever you do in their name, make sure the elf sees your face." },
        { id = "wag_grunt", when = { origin = "orc_razor_hill_grunt" },
          text = "Razor Hill, eh? Many of the warriors buried here learned their trade on that same parade ground. They'd want one of their own doing this, so I'll not argue." },
      },
      choices = {
        { text = "She'll see me coming. On my honour.", next = "BACK", reply = "Good. That's how the Horde answers for its dead, and they'll hear it in the ancestors' halls.", fx = { align = { honor = 1 }, standing = { valormok = 1 } } },
        { text = "She betrayed them. She gets no warning.", next = "BACK", reply = "I'll not stop you, but I'll not sing about it either. The dead deserved a fair fight, and so does she.", fx = { align = { honor = -1 } } },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "We guarded her expedition into the ruins, on Belgrom's orders, and when she found what she wanted, she turned her magic on us. Twelve warriors, cut down by spells they never saw coming, and I cut their names into that post myself." } },
      choices = {
        { text = "Their deaths will be avenged. I swear it.", next = "BACK", reply = "Good. Twelve warriors, and twelve debts, and I'll count every one paid.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "They should have watched her more closely.", next = "BACK", reply = "Maybe they should have, and I've told myself the same a hundred nights. But they trusted orders, and that's no crime.", fx = { affinity = -1, align = { honor = -1 } } },
        { text = "I'm sorry for your loss.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "The Horde paid for demon power once, and I never want us paying that price again. But Thrall lets your kind serve, and I follow Thrall, so you'll fight beside us and I'll judge you by what you do here." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I think the Horde paid for demon power once, and I never want us paying that price again, and the sight of {pet} at your side reminds me what we paid with. But Thrall lets your kind serve, and I follow Thrall, so you'll fight beside us, and I'll judge you by what you and your creature do here." },
      },
      choices = {
        { text = "Judge me by my deeds, then. I'll fight with honor.", next = "BACK", reply = "By your deeds, then, and gladly, if they're honest. The Horde has room for that.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Power is power. The Horde needs every weapon.", next = "BACK", reply = "The Shadow Council said that too, and look where it got us. I'll watch you all the same.", fx = { align = { honor = -1 } } },
        { text = "Can't argue with that.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Magus Rimtori's people, I think, watching to see whether any of us are still standing. Find their scouts and deal with them, and I'll sleep a little easier at night." } },
      choices = {
        { text = "I'll hunt their scouts. Valormok deserves peace.", next = "BACK", reply = "Good. My grunts will sleep easier, and so will I.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll do it, but on my own terms.", next = "BACK", reply = "On your terms, then, so long as they end with dead scouts. That's all I ask.", fx = { align = { order = -1 } } },
        { text = "I'll see what I can find.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "They'd want their axes and a war song, but they'd take a priest's words too, if that's all we have. Belgrom sent them out here on a fool's bargain, and the least the Horde owes them is to remember their names." } },
      choices = {
        { text = "Then I'll speak over them, and the Horde will remember.", next = "BACK", reply = "Good. They'll hear it, and so will the Horde. That's the least we owe them.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Words won't fix Belgrom's mistake. Vengeance might.", next = "BACK", reply = "Maybe it will, priest, and I'll not stop you. But speak over them first.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Maybe, if you can heal faster than the elves can kill. I lost most of my warriors to that mage's betrayal, and the ones left need mending more than they need speeches, so if your Earth Mother has any gifts to spare, spend them on my wounded." } },
      choices = {
        { text = "I'll tend your wounded. That comes before any vengeance.", next = "BACK", reply = "Good. My grunts will be grateful, even if they're too proud to say it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Mending is slow. Better to hunt down the elves who did this.", next = "BACK", reply = "Slow, and I'll not pretend otherwise. But the living need you more than the dead need vengeance.", fx = { align = { light = -1 } } },
        { text = "Let me take this another way, Ag'tor.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_tablets", when = { questDone = TODO_QUEST("Stealing Knowledge") },
          text = "Jediga tells me you've been fetching Highborne tablets for her trade with the human wizard. I don't like it, but the camp needs the coin, so I'll look the other way and thank you for it." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" },
          text = "Just the tracker I need, because the elves have scouts in those woods who hide better than any orc, and I need someone who can find their trail." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" },
          text = "A mage of the Horde. The last mage who came to Valormok was an elf, and she killed my warriors, so keep your hands where I can see them." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "Gul'dan's warlocks poured the demon's blood down our throats, and you carry their craft. Say your business, and keep it short." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You've bled for Valormok, so I'll hear you. Don't push it." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" },
          text = "I know that smell, and I don't love your kind, but you're Horde and we need hands, so I won't turn you away, not with elves in the woods and naga on the shore." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" },
          text = "You move quiet. Good, because the elves have scouts in the woods, and I need someone who can find them before they find us." },
        { id = "h_default", key = true, when = { ["not"] = { questDone = TODO_QUEST("Betrayed") } },
          text = "I am Ag'tor Bloodfist, and this is Valormok, or what's left of it. Belgrom Rockmaul sent us out here to guard an elf mage's expedition, and she repaid us by killing nearly every warrior in this camp, so there is blood owed, and orcs do not forget a blood debt." },
        { id = "h_letter", when = { questActive = TODO_QUEST("Betrayed") },
          text = "So Belgrom finally sent someone who isn't one of his own grunts. The elf's workers are on the bluffs of the northern cliffs, and her camp is somewhere past them; we'll start there." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Betrayed"), days = 7 } },
          text = "The spirits of our dead can rest now, and Belgrom can stop pacing his hall. You did that, {name}, and Valormok won't forget it." },
        { id = "h_after", when = { questDone = TODO_QUEST("Betrayed") },
          text = "I am Ag'tor Bloodfist, and this is Valormok. The elf who betrayed us is dead and our blood debt is paid, so now we hold this camp for the living, against the naga and whatever else crawls out of Azshara." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Good, a priest, because I've buried a dozen warriors since that elf mage turned on us, and they went into the ground without a proper word said over them." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID", faction = "Horde" }, text = "A druid of the Earth Mother, out here at Valormok? You'll find this forest sick, tauren, and the elves who live in it are sicker." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin, at Valormok. We buried nearly every warrior in this camp, and I'd have given my own axe for someone with healing hands that night." },
      },
      again = {
        { id = "h_again", text = "I've had nothing but the wind and the graves of my warriors to talk to for weeks." },
        { id = "h_again2", text = "We've time, until the satyr come again." },
      },
      choices = {
        { text = "What happened to your warriors?", next = "betrayal" },
        { text = "How did an elf win Belgrom's trust?", next = "belgrom" },
        { text = "I'm surprised Valormok holds out at all.", next = "camp" },
        { text = "The spirits of your dead deserve rites.", next = "rites", when = { class = { "SHAMAN", "PRIEST" } } },
        { text = "I'm a warrior. Let me answer for your dead.", next = "warrior_ag", when = { ["not"] = { questDone = TODO_QUEST("Betrayed") }, class = "WARRIOR" } },
        { text = "Who was this elf mage who turned on you?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Do you think my kind shames the Horde?", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Someone's scouting Valormok.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Would your fallen want a priest's words, Ag'tor?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Can a hunter find the elves who betrayed you?", next = "xhuntcl", when = { ["not"] = { questDone = TODO_QUEST("Betrayed") }, class = "HUNTER", faction = "Horde" } },
        { text = "Can a druid help this camp hold out?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Could I have saved your warriors, Ag'tor?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Lok'tar, Ag'tor.", next = "END", fx = { affinity = 1, standing = { valormok = 1 } } },
      },
    },

    betrayal = {
      big = true,
      lines = {
        { id = "b_default", fx = { learn = { "rimtori" } },
          text = "Magus Rimtori promised Belgrom treasure and power from the old elven ruins if we kept her people safe while they dug. Once her diggers had what they needed, she turned her spells on the warriors guarding her, and this camp went from a dozen strong to what you see." },
      },
      choices = {
        { text = "Did any of them escape?", next = "betrayal_ran" },
        { text = "She must be somewhere close by.", next = "betrayal_where" },
        { text = "They'll be avenged. I swear it.", next = "BACK", reply = "Good. That's the oath I wanted to hear, and the dead will hear it too.", fx = { affinity = 2, align = { honor = 1 }, standing = { valormok = 1 } } },
        { text = "Vengeance won't bring them back. Cut your losses.", next = "BACK", reply = "Easy for you to say, with no dead of your own here. I'll not cut the losses of twelve warriors.", fx = { affinity = -1, align = { honor = -1 } } },
      },
    },
    betrayal_ran = {
      lines = { { id = "br_default", text = "None that came back to me. After the ambush I threw every warrior I had left at her camp, and not one came home; some are dead, I'm sure, and some simply ran, and I don't know which I'd rather believe." } },
      choices = {
        { text = "Not every warrior is a hero.", next = "betrayal_names" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    betrayal_names = {
      lines = { { id = "bn_default", text = "No, but every one of them was mine. I cut the twelve names into the post by my tent, the cowards with the rest, because I'll judge them when I'm dead and not before." } },
      choices = {
        { text = "That's a fair way to remember them.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    betrayal_where = {
      lines = { { id = "bw_default", text = "In her base camp on the northern cliffs, with her guards and her circle of floating crystals, digging up whatever the old elves left. She has a book there she won't let out of her sight, and I'd like very much to take it from her." } },
      choices = { { text = "Then that's where I'll start.", next = "BACK", fx = { trait = { brave = 1 } } } },
    },

    belgrom = {
      lines = { { id = "be_default", text = "She told him what he wanted to hear, and told it well. He's a great warrior and a poor judge of elves, and too many orcs have died for that already. But he still commands us, and honour says we make the best of it." } },
      choices = {
        { text = "You're more loyal than he deserves.", next = "belgrom_loyal" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    belgrom_loyal = {
      lines = { { id = "bl_default", text = "Maybe. But if his gamble had paid off, the whole Horde would have gained by it, and I'd have called him wise. A plan isn't foolish until it fails, {class}, and this one failed very loudly." } },
      choices = {
        { text = "Loyalty to a fool is still loyalty.", next = "BACK", reply = "Still loyalty, {class}, and I'll carry it as long as the Warchief does. Fools still have orcs who follow them.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A leader who wastes lives deserves none.", next = "BACK", reply = "Maybe, but that's for Thrall to say, not me. I'll keep my axe pointed at the elves.", fx = { align = { order = -1 } } },
      },
    },

    camp = {
      lines = { { id = "c_default", fx = { learn = { "satyrs" } },
        text = "Badly, and stubbornly. The satyr of Haldarr are just south of us, the elves' Sentinels watch from their point to the southwest, and the mountains behind us are full of furbolgs who'd sooner kill us than trade." } },
      choices = {
        { text = "Is the war with the elves worth what it costs?", next = "op_ashenvale" },
        { text = "Has anyone thought of pulling back to Orgrimmar?", next = "camp_why" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    camp_why = {
      lines = { { id = "cw_default", text = "Leave now, and the dead died for nothing. This forest hasn't given us our finest hours, but we're young and our blood's hot, and we'll have a victory out of it yet." } },
      choices = {
        { text = "Then I'll stand with you.", next = "BACK", fx = { affinity = 2, trait = { brave = 1 }, standing = { valormok = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    rites = {
      lines = { { id = "ri_default", text = "We've had no one to give them. If you'd say the words over the post where their names are cut, I'd count it a kindness, {class}." } },
      choices = {
        { text = "I'll do it before I leave.", next = "BACK", fx = { affinity = 3, standing = { valormok = 2 } },
          journal = { first = "At Valormok I said the rites over the post where Ag'tor cut the names of his twelve dead warriors.",
                      third = "{name} spoke the rites for Valormok's twelve dead warriors at Ag'tor Bloodfist's post." } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I know this forest and the enemies in it, and not much else. Ask." } },
    background = { { id = "tp_bg", text = "An orc of Durotar, sent to guard an elf and left to bury what she left behind. My brother Haggrum came with me; he's the only one of us who still smiles." } },
    advice = { { id = "tp_ad", text = "Don't trust anyone who promises you treasure in old ruins. I learned that from someone else's mistake, and it cost me twelve warriors anyway." } },
    rimtori = { { id = "tp_rimtori", text = "The elf who betrayed us. Ask me again when her head's on a spike, and I'll be more cheerful about it.", next = "betrayal" } },
    satyrs = { { id = "tp_satyr", text = "The Haldarr are south of us and never sleep. We kill them, they come back, and so it goes." } },
    sentinels = { { id = "tp_sent", text = "They watch us from their point, and we watch them. Nobody's spilt blood over it yet, and I'd like to keep it that way." } },
    thrall = { { id = "tp_thrall", text = "The Warchief sent us to Azshara to cut wood for Orgrimmar, and our commander made a bargain that cost a dozen warriors. Thrall would not have made it, and I will tell him so." } },
    tyrande = { { id = "tp_tyrande", text = "The night elf priestess thinks every tree in Kalimdor belongs to her. We need wood, and she needs to learn to share." } },
    queen_azshara = { { id = "tp_queen_azshara", text = "The elves named this land for a queen who brought demons into the world. And they say orcs are the dangerous ones." } },
    burning_legion = { { id = "tp_burning_legion", text = "The orcs learned from the Legion what it means to be slaves. We will not be slaves again, not to demons, not to elves, not to anyone." } },
    sylvanas = { { id = "tp_sylvanas", text = "The Banshee Queen sends her dead to the Horde's councils, and Thrall says they are allies. I say I will believe it when they bleed for us." } },
    _none = { { id = "tp_none", text = "That's not for me to know. Ask Jediga; she's the one who thinks about things, and I'm the one who swings the axe." } },
  },
}

P:NPC {
  key = "jediga", id = TODO_NPC("Jediga"), name = "Jediga",
  bible = "bibles/azshara.md", role = "questgiver", tier = "quest",
  communities = { "valormok" }, temper = { "sharp", "proud" }, values = { "greedy", "proud" },
  notices = { "race", "drink", "lock_shards" },

  impression = {
    first = "She trusts nobody, and the Archmage least of all.",
    third = "{name} met Jediga, who turned her exile at Valormok into a trade in stolen Highborne tablets.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Alive, and back again, and I'm glad of both. Sit, and tell me if you've brought anything worth trading." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Empty-handed again, I'd guess. Unless you've brought ale, or something I can sell, I've no time to talk, so be quick." },
    { id = "g_default", text = "Another face from Orgrimmar. Tell me you brought ale, because the last cask came by wind rider and arrived mostly as foam." },
    { id = "g_back", when = { metBefore = true }, text = "You're back, and alive, and I've a use for both of those things." },
    { id = "g_done", when = { questDone = TODO_QUEST("Stealing Knowledge") }, text = "My favourite partner in crime. How's the tablet trade treating you?" },
    { id = "g_away", when = { away = 14 }, text = "It's been {away}, and nobody brought me ale in all that time, so I'm hoping you did." },
    { id = "g_word_deceived", when = { word = "deceived" }, text = "Word is you sold somebody in camp a story and they bought every word, which is the first thing I've heard about you that I'd pay for, though you'd do well not to try it on me." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "Word on the dock is someone caught you lying, and the whole point is not getting caught, partner, because sloppy work makes the rest of us look bad." },
  },

  notice = {
    { id = "n_drunk", cat = "drink", when = { drunk = true },
      text = "You smell of a tavern, and I envy you so much I could spit. Where did you find a drink in this forest?" },
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "One of ours, and from the city, I'd wager. Tell me the ale in the Drag is still cold." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 5 } },
      text = "Those soul shards in your bag hum the same note as the tablets the Highborne marked for binding. I sell those for double, and I'm starting to understand why the elves locked them away." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "They'd make a study of you and then a weapon, which is what they did with everything. I'd make a profit, which is more honest, and I suspect you'd prefer me, though you'd never say so." } },
      choices = {
        { text = "Profit's no excuse for selling dangerous relics.", next = "BACK", reply = "Excuse? It's a living, and a better one than Belgrom gave me. You'd buy from me anyway, I'd wager.", fx = { align = { honor = 1 } } },
        { text = "Profit's honest enough. Sell them all.", next = "BACK", reply = "There's someone with sense, and I'll give you first look. Profit's the only honest thing in this cursed place.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Plenty, because the naga sit on the tablets and the naga don't sell, so takin' 'em is the only way anybody's buyin' 'em. You hit things, I sell things, and the Archmage pays for whatever we bring him, so everyone ends up happy except the naga." } },
      choices = {
        { text = "I fight for the Horde's honour, not for your profit.", next = "BACK", reply = "Honour doesn't buy grog, and grog's forbidden here anyway. Still, I'll take whatever you bring.", fx = { align = { honor = 1 } } },
        { text = "Then let's talk about my cut, partner.", next = "BACK", reply = "Now we're talking, partner. Ten percent, and you carry the heavy ones.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind, Jediga.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Nothing useful, which is what bothers me, because they guard them like treasure and can't read a word. A hunter who can slip past their patrols could bring the tablets out and leave the naga none the wiser until it was too late." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Nothing useful, which is what bothers me, because they guard them like treasure and can't read a word. And keep {pet} out of the water by the ruins, because the naga eat anything that swims, and I can't sell a tablet with teeth marks in it." },
      },
      choices = {
        { text = "I'll take them openly. I'm no thief, Jediga.", next = "BACK", reply = "Openly, {g:he|she} says, against naga, as if they'd let you. Fine, but bring them back in one piece.", fx = { align = { honor = 1 } } },
        { text = "Then I'll slip in, take them, and never be seen.", next = "BACK", reply = "Now that's a hunter I can work with. I'll have the coin ready.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    mage_jd = {
      lines = {
        { id = "mjd_default", text = "An orc mage, out here with the tablets? Somebody in Orgrimmar's going to have kittens about that. Read all you like, but you'll pay what Magatha Grimtotem's agents pay, because your curiosity is worth more to me than your loyalty." },
        { id = "mjd_camp", when = { origin = "orc_camp_primer" },
          text = "Learned your letters from a primer in the internment camps, I'd bet; plenty of us did. Look where it's got you, reading dead elves' homework in a ruined forest, same as me." },
      },
      choices = {
        { text = "Knowledge shouldn't be sold.", next = "BACK", reply = "You've never been paid for it, then. Read for free, if you like, and I'll sell what you don't.", fx = { align = { order = 1 }, affinity = -1 } },
        { text = "Fair price. Everything's for sale.", next = "BACK", reply = "There's a mage with sense. Pay up, and read all you like.", fx = { align = { order = -1 }, affinity = 2 } },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "If they mind, they've not said so to me, and I've been digging a good while. The Highborne were demon-lovers who brought ruin on their own city, so I don't lose sleep over their ghosts. Ag'tor would tell you to leave it be, but Ag'tor isn't the one buying his way back to Orgrimmar." } },
      choices = {
        { text = "Dig away. The Horde needs coin more than ghosts need tablets.", next = "BACK", reply = "That's what I've been telling Orgrimmar. The Horde needs coin, and the dead don't spend it.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "The dead deserve better, even Highborne dead.", next = "BACK", reply = "Even demon-loving Highborne? You've a soft heart for a shaman. I'll keep digging.", fx = { align = { honor = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Anyone who wants to study them or sell them on, and I'm not particular about which. Xylem would buy them in a heartbeat, but I'd rather sell to a goblin than to that pompous fool." } },
      choices = {
        { text = "Sell to the highest bidder. That's smart business.", next = "BACK", reply = "There's someone who understands business. Highest bidder, every time.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Those tablets should go to the Horde, not goblins.", next = "BACK", reply = "The Horde's not buying, partner, so the goblins are. Tell Orgrimmar to raise its offer.", fx = { align = { order = 1 } } },
        { text = "Good luck with your sales.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "A few, and they make my skin crawl, but they sell for more than the plain ones. The Highborne dabbled in everything, and some of what they wrote down would make even a warlock think twice." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "A few, and they make my skin crawl, which is what your demon is doing to me now, standing over my crates like it can read them. The Highborne dabbled in everything, and some of what they wrote would make even a warlock think twice, so keep it away from the tablets." },
      },
      choices = {
        { text = "I'll pass. Some knowledge is too dangerous.", next = "BACK", reply = "Wise, and you'll sleep better for it. I'll sell them to someone less careful.", fx = { align = { light = 1 } } },
        { text = "I'll take the dark ones. Knowledge is power.", next = "BACK", reply = "Knowledge is power, and power is coin, and coin is what I'm here for. I'll set aside the dark ones.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Show me what you have.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "I am, and getting there will take enough tablets sold to enough fools, and an orc in Orgrimmar whose memory is shorter than his temper. I said no to the wrong orc, and I've had a long time to regret what it cost me, though never once the no." } },
      choices = {
        { text = "Standing by your no is worth something.", next = "BACK", reply = "To me it is, and thank you for saying so. Pride's all Belgrom couldn't take.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "You should've said yes. Pride's a poor trade.", next = "BACK", reply = "Maybe, but I'd rather be exiled than kneel to him. Some trades aren't worth the coin.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Everything grows too big and too quiet, like it's holding its breath. I've watched beasts walk into those ruins and come out wrong, and I've no wish to be one of them, so I trade and I wait, and I let braver folk than me ask the trees what's the matter." } },
      choices = {
        { text = "Someone has to go in there and face it. I will.", next = "BACK", reply = "Brave, and probably mad, and I'll not stop you. Bring me anything you find, if you come back.", fx = { align = { honor = 1 } } },
        { text = "Waiting is wise. No coin is worth being changed by that place.", next = "BACK", reply = "There, someone with sense at last. I'll keep my distance and my coin.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Never mind the forest.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_betrayed", when = { questDone = TODO_QUEST("Betrayed") },
          text = "You killed the elf who made fools of us, and the whole camp's talking about it. I told the commander not to trust her magic, and nobody listened, so I'll take some quiet satisfaction from your work." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" },
          text = "Let me guess, warrior, you're here for glory, which is very noble and doesn't pay, so let's talk business instead." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" },
          text = "You'll know the Ruins of Eldarath, then, because there's game around them, and naga, and somewhere in all that, my tablets." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Totems and feathers, and I can already hear the lecture about respecting dead elves. Save it, because the tablets don't mind where they end up." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" },
          text = "Finally, someone who understands business. I've got tablets to sell and buyers to find, and I could use someone who knows how to move goods quietly." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" },
          text = "You'll be wanting the darker tablets, I expect, by the look of you, the ones with the demon scribbles on them. They cost extra." },
        { id = "h_default", key = true,
          text = "Jediga, and I'm not out here for glory or honour, before you ask, which makes me a poor sort of orc by Orgrimmar's reckoning. One orc's wounded pride put me in this forest, and I mean to make enough coin out of my exile to buy my way home, with some help from the Archmage on his cliff." },
        { id = "h_tablets", when = { questActive = TODO_QUEST("Stealing Knowledge") },
          text = "Four tablets in the Ruins of Eldarath, each named for a Highborne wizard, and each one worth a tidy sum to the right buyer. Get them all and you get a cut; that's how partners work." },
        { id = "h_xylem", when = { questActive = TODO_QUEST("Delivery to Archmage Xylem") },
          text = "You're taking the last one to the Archmage. Be careful up there; he's human, but he doesn't act like any human I've met, and I've met plenty." },
        { id = "h_paid", when = { questDone = TODO_QUEST("Xylem's Payment to Jediga") },
          text = "He paid, every coin, and didn't even try to turn you into a toad. I don't know whether to be relieved or suspicious, so I'm being both." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Holy robes, out here? Don't bother praying for my soul, because it's busy making enough gold to get me out of this forest." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "A druid of the Cenarion Circle, all the way from Thunder Bluff? Then you'll understand better than these orcs why I keep my distance from that forest, because it doesn't feel right to me either." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin, and before you ask, no, I'm not selling anything blessed. Highborne tablets, yes, and they'd make your Light itch." },
      },
      again = {
        { id = "h_again", text = "Talk fast; I've accounts to keep." },
        { id = "h_again2", text = "You're better company than Ag'tor, at least." },
      },
      choices = {
        { text = "Do the spirits here mind you digging up the Highborne ruins?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Whose pride sent you here?", next = "exile" },
        { text = "Someone must buy those Highborne tablets.", next = "buyers" },
        { text = "What do you make of the Archmage?", next = "xylem" },
        { text = "You must have plans for when you get back to Orgrimmar.", next = "home" },
        { text = "You and me both, I could use a drink.", next = "drink", when = { drunk = true } },
        { text = "I'm an orc mage. These tablets interest me.", next = "mage_jd", when = { race = "Orc", class = "MAGE" } },
        { text = "Who buys Highborne tablets out here?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Are there darker tablets among the Highborne ruins?", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "You seem eager to get home, Jediga.", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Is there business here for a warrior, Jediga?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "What do the naga do with the tablets, Jediga?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "The forest here looks wrong to me.", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "What would the Highborne make of a Forsaken paladin, Jediga?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Good luck, Jediga.", next = "END" },
      },
    },

    exile = {
      big = true,
      lines = {
        { id = "e_default", text = "Belgrom Rockmaul's. He made me an offer I didn't want, and I turned him down in front of a crowd in the Valley of Honor. A week later I was posted to the edge of the world to guard his precious elf, and he called it a promotion." },
      },
      choices = {
        { text = "That's an abuse of his rank.", next = "exile_rank" },
        { text = "You did the right thing.", next = "BACK", reply = "Most days I believe it, and I'd do it again. But the edge of the world gets cold at night.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "Swallowing your pride would've been smarter.", next = "BACK", reply = "Smarter, maybe, but I'd not have been able to look at myself. I'll take the exile.", fx = { affinity = -2, align = { honor = -1 } } },
      },
    },
    exile_rank = {
      lines = { { id = "er_default", text = "Everyone knows it, and nobody says it. I'll say it, though, to anyone who'll listen, and the next time he tries it with someone, I hope she has fewer manners than I did." } },
      choices = {
        { text = "I'll remember his name.", next = "BACK", fx = { affinity = 1, opinion = { belgrom = "contempt" } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    buyers = {
      lines = { { id = "bu_default", fx = { learn = { "highborne" } },
        text = "Plenty of people: an apothecary in the Undercity, the old crone of the Grimtotem in Thunder Bluff, a troll alchemist in Orgrimmar, and the Archmage on his cliff. Each one wanted a tablet, and none of them asked where it came from." } },
      choices = {
        { text = "Isn't selling to Magatha a risk?", next = "buyers_magatha" },
        { text = "This is just grave-robbing.", next = "buyers_rob" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    buyers_magatha = {
      lines = { { id = "bm_default", text = "Everything's a risk out here. The crone pays well and asks nothing, and I don't care what she does with a stone tablet any more than she cares what I do with her gold." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
    buyers_rob = {
      lines = { { id = "br_default", text = "The Highborne have been dead ten thousand years, and the naga are robbing the graves anyway. I'd sooner the Horde got the coin than a fish with a trident." } },
      choices = {
        { text = "Fair point. Profit is profit.", next = "BACK", reply = "Profit is profit, and you understand it. The Horde gets the coin, and the fish gets nothing.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Some things shouldn't be for sale.", next = "BACK", reply = "Maybe not, but they're for sale anyway, and better we sell them than the naga. You'll see it my way eventually.", fx = { affinity = -1, align = { honor = 1 } } },
      },
    },

    xylem = {
      lines = { { id = "x_default", fx = { learn = { "xylem" } },
        text = "He came down to this camp himself to ask for a tablet, then said his bodyguard would see to the rest. He reeks of power, and I didn't dare ask him what he wanted with it, which isn't like me at all." } },
      choices = {
        { text = "He seemed harmless to me.", next = "xylem_harmless" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xylem_harmless = {
      lines = { { id = "xh_default", text = "Harmless people don't live alone on cliffs with no stairs. He paid, I'll grant him that, but I'll keep counting my fingers after every handshake, just the same." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { trait = { skeptical = 1 } } } },
    },

    home = {
      lines = { { id = "ho_default", text = "Drink, first of all, something cold and brewed by someone who knows how. Then I'd take my tablet money and open a stall in the Drag, and Belgrom could walk past it every morning and choke." } },
      choices = {
        { text = "I'll buy the first round.", next = "BACK", fx = { affinity = 2, trait = { witty = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    drink = {
      lines = { { id = "dr_default", text = "Don't tease me, friend. Kurll sells milk and fruit juice here, as if we were children, and I've been dreaming about a mug of grog for a month." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Ears open, always; it's the only entertainment in Valormok. Here's what I've heard." } },
    background = { { id = "tp_bg", text = "A warrior of Orgrimmar who said no to the wrong orc. Now I sell old stones to strangers.", next = "exile" } },
    advice = { { id = "tp_ad", text = "Get paid before you deliver, unless the buyer's a mage on a cliff. Then pray." } },
    xylem = { { id = "tp_xylem", text = "Dangerous, polite and very rich. I don't know which of those worries me most.", next = "xylem" } },
    highborne = { { id = "tp_hb", text = "Dead wizards with expensive handwriting. Their tablets are my ticket home." } },
    rimtori = { { id = "tp_rimtori", text = "She fooled Belgrom, which isn't hard, and killed our warriors, which is unforgivable. Ag'tor wants her head, and he's welcome to it." } },
    dalaran = { { id = "tp_dalaran", text = "Dalaran pays the best price for Highborne tablets, if you can get through their gates, and you can't. So I sell to whoever can, and they sell to Dalaran." } },
    kirin_tor = { { id = "tp_kirin_tor", text = "The Kirin Tor would give their eyes for what's buried in these ruins, and they'd give their pride before they'd buy it from an orc. So I sell through a goblin." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay is where you take things you don't want questions about, and they take a fifth for not asking. I've paid that fifth more times than I'll admit." } },
    thrall = { { id = "tp_thrall", text = "The Warchief doesn't know I'm here, and I'd like to keep it that way. The orc who sent me does, and he'd like me to stay here forever." } },
    queen_azshara = { { id = "tp_queen_azshara", text = "The tablets I sell are covered in praise of Azshara, and the elves hate them, which makes them more valuable. Nothing sells like a dead queen." } },
    _none = { { id = "tp_none", text = "No idea, and unless there's coin in it, no interest either." } },
  },
}

P:NPC {
  key = "kroum", id = TODO_NPC("Kroum"), name = "Kroum",
  bible = "bibles/azshara.md", role = "flightmaster", tier = "service",
  communities = { "valormok" }, temper = { "steady" }, values = { "dutiful" },
  notices = { "race", "lock_steed" },

  impression = {
    first = "His beasts hate the salt wind, and I think he does too.",
    third = "{name} met Kroum, the wind rider master at Valormok.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Good timing! Fed and rested, the lot of them, and none bit me today. That must be your luck rubbing off." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Need a wind rider? Pay and go. And if one bites you, I won't be sorry." },
    { id = "g_default", text = "Need a wind rider? They're fed and rested, and only one of them bit me this morning." },
    { id = "g_back", when = { metBefore = true }, text = "Back for a ride? The beasts know your smell now." },
    { id = "g_away", when = { away = 14 }, text = "It's been {away}, but the beasts still know your smell, which I'd take as a warning about your bathing." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Somebody in camp has been cursing your name, and I don't care why, but keep it away from my beasts, because they bite angry people." },
  },

  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren. The wind riders are calmer with your kind; something about the smell of the plains." },
    { id = "n_lock_steed", cat = "lock_steed", when = { class = "WARLOCK", aura = { 5784, 23161 } },
      text = "Get that burning horse away from my roost before it spooks every rider I have. My beasts already hate the salt wind, and I won't have them hating the fire as well." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "They'll carry you, the same way they carry everything else they hate. Beasts and orcs are alike in that, and the dead, I think, have learned it too." } },
      choices = {
        { text = "Duty means carrying what you hate. I know it well.", next = "BACK", reply = "You do, I can see it. We'll carry each other, then.", fx = { align = { order = 1 } } },
        { text = "I carry nothing I don't choose to.", next = "BACK", reply = "Lucky you. My beasts don't get to choose.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "They hate the sea, the salt, the naga, and the elves on the cliffs. I don't blame them; I hate most of it too, and Valormok is no place for beasts that were born to fly over the Barrens. Warm them, and they'll fly you anywhere, so long as it's away from here." } },
      choices = {
        { text = "I'll warm them. Your riders deserve better than salt and wind.", next = "BACK", reply = "Good. They'll be glad of it, even if they don't say so. Thank you.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "They're beasts. They'll fly wherever they're told.", next = "BACK", reply = "They will, but they'll hate it, and so will I. Fly with someone else if you want to talk like that.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "No. My riders carry warriors to the fight and bring them home, and that's all, because a wind rider that fights the naga doesn't come back. You do the fighting, and I'll be here when you're done." } },
      choices = {
        { text = "Somebody has to mind the wyverns, and you're good at it.", next = "BACK", reply = "I am, and I'll keep at it. Thank you for saying so, warrior.", fx = { align = { order = 1 } } },
        { text = "A beast that won't fight is a beast wasted.", next = "BACK", reply = "A dead beast is a beast wasted. Mine carry; you fight. That's the arrangement.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "They mind the salt wind, the naga and the noise from Ag'tor's camp, but a quiet beast doesn't bother them. If yours starts barking, though, they'll bite it, and then you'll be walking home." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "They mind the salt wind, the naga and the noise from Ag'tor's camp, but a quiet beast doesn't bother them. {pet} can stay by the perch while you wait. The riders won't mind it, if it doesn't mind them." },
      },
      choices = {
        { text = "A trained beast stays calm. That's the whole of the art.", next = "BACK", reply = "Good. Then your beast and mine will get along.", fx = { align = { order = 1 } } },
        { text = "My beast barks when it wants. That's its right.", next = "BACK", reply = "Then it'll get bitten, and you'll walk. That's my beasts' right.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Couldn't say, shaman, but it troubles the beasts. The wind comes off the bay full of salt and storm, and they shake their heads at it as if it stings. Talk to it if you like, and I'll keep the harness oiled." } },
      choices = {
        { text = "I'll ask the wind's leave before I fly.", next = "BACK", reply = "Good, shaman. They'll fly smoother if the wind's in a good mood.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I fly where I please. The wind can follow.", next = "BACK", reply = "The wind's in a temper, and my beasts will feel it. Don't blame me.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "They hate them, and so do I. Keep it unsummoned near the roost and we'll have no trouble, but if one of my beasts gets spooked, you'll walk back to Orgrimmar." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "They hate them, and so do I, and you can hear them screaming at yours from here. Send it away before you come near the roost, because if one of my beasts gets spooked badly enough to break a wing, you'll walk back to Orgrimmar and carry its feed besides." },
      },
      choices = {
        { text = "Fair. The beasts come first.", next = "BACK", reply = "Good. Glad we understand each other.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "What's mine stays with me.", next = "BACK", reply = "And you'll walk back to Orgrimmar. Your choice.", fx = { affinity = -1, align = { order = -1 } } },
        { text = "I'll keep it away.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "When Ag'tor asks, I do, but I keep my beasts high and fast. The elves have archers, and a wind rider is a big target, so I'm careful about who I carry." } },
      choices = {
        { text = "Your caution keeps them alive.", next = "BACK", reply = "Kept every one of them alive this season. Thank you.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Risks are part of war.", next = "BACK", reply = "My beasts' risks, though, not yours. I'll decide.", fx = { align = { order = -1 } } },
        { text = "I'll keep quiet, then.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "The salt gets in their feathers and the naga shriek from the bay all night, and a wind rider wants open plains, not a cursed coast. I don't blame them; I'd sooner be in Durotar myself, but the Horde needs a perch here." } },
      choices = {
        { text = "The Horde needs the perch. That's reason enough.", next = "BACK", reply = "It is. I'll keep them here as long as the Horde needs.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Then fly them somewhere better. Nobody's watching.", next = "BACK", reply = "Somebody's always watching, priest, and I've given my word. They'll stay.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Well enough, but they won't fly low over the old elf ruins, no matter how hard I push them. Something down there frightens them, and I've learned to trust a wind rider's nose more than my own eyes, so we go high, and we go fast." } },
      choices = {
        { text = "Trust the beasts. They know danger better than we do.", next = "BACK", reply = "With my life, and twice now they've refused to fly into weather that would have killed us both.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Beasts should be trained past their fear. Push them harder.", next = "BACK", reply = "You can try, druid, and they'll throw you off. Some fear is worth listening to.", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else, Kroum.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_fall", when = { deathCause = "falling" },
          text = "I heard you fell off a cliff and broke yourself. A wind rider would have caught you, but you didn't ask, so don't come complaining to me." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" },
          text = "Mage. You can keep my riders warm with a little fire, if you'd do it quickly. They hate the salt wind, and so do I." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" },
          text = "Warrior. Good. You won't complain about the wind, I hope, because everyone else does." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" },
          text = "Hunter. Your beast is quiet, and the riders like that." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Shaman. The beasts like you better than they like me, so maybe you'll calm them before you fly." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" },
          text = "I smell brimstone. Keep whatever you carry away from the wind riders." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" },
          text = "Rogue. You're quiet, which I like, because the wind riders hate noise almost as much as I do." },
        { id = "h_default", key = true,
          text = "Kroum, wind rider master, and an orc who'd rather be on a battlefield than a perch. I can send you home to Orgrimmar or Thunder Bluff, to the Crossroads, to Splintertree in Ashenvale, to Bloodvenom Post in Felwood, or north to Everlook in the snow." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "You keep the Light out here in the salt wind, priest. My riders hate it and so do I, so if you've a prayer for it, say it quickly and climb on." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "Druid, my wind riders won't need to carry you far, I'd think, but they'll carry you all the same, and they don't mind the smell of the wild on you." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin. My beasts hate the salt wind, and now they've a dead one in shining armor to hate as well." },
      },
      again = { { id = "h_again", text = "The wind riders are restless, and so am I. Say what you need, or climb on." } },
      choices = {
        { text = "Wind riders deserve good care and good handlers.", next = "BACK", reply = "They do. Most riders think they're just beasts with wings. You know better.", fx = { align = { light = 1 } } },
        { text = "A wind rider's a mount. Feed it and fly it.", next = "BACK", reply = "And it'll throw you off at the first chance. Pay and get on.", fx = { align = { light = -1 } } },
        { text = "Does the salt wind off the coast trouble the spirits too?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "The wind riders can't like it here.", next = "beasts" },
        { text = "Is it safe to fly over the coast?", next = "coast" },
        { text = "Show me where I can fly.", next = "BUSINESS" },
        { text = "Do your wind riders fear what I carry?", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Do you ever fly scouts over the elf camps?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "What do your riders have against Azshara, Kroum?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Do your wind riders ever fly into the fighting, Kroum?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Your wind riders don't seem to mind my beast, Kroum.", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Do your wind riders fly well over Azshara?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Your riders seem to hate this place, Kroum.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Will your wind riders carry me, Kroum?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "What did you do before Valormok?", next = "w_before" },
        { text = "Not today.", next = "END" },
      },
    },
    beasts = {
      lines = { { id = "b_default", text = "They hate the salt wind off the bay, and they hate the smell of the satyr camp even more. But they'll fly anywhere I tell them, and they never once ask why, unlike grunts." } },
      choices = {
        { text = "Good beasts.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    coast = {
      lines = { { id = "c_default", text = "Over the cliffs, yes. Over the bay, no: the storms come up out of nothing, and the elves' Sentinels shoot at anything with leathery wings, so we fly west and keep our heads down." } },
      choices = { { text = "West it is.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
    w_before = {
      lines = {
        { id = "w_before_default", text = "Flew the wind riders out of the Crossroads, over the Barrens, where the air is dry and hot and the beasts love it. Then Ag'tor asked for a master here, and nobody else would come, so I came, and my riders have hated me for it ever since." },
      },
      choices = {
        { text = "Do you hate it too?", next = "w_before2" },
        { text = "Do you ever wish you were back in the Barrens?", next = "w_before2" },
      },
    },
    w_before2 = {
      lines = {
        { id = "w_before2_default", text = "Every day, but I'd never leave. The grunts here need a way out when the naga come, and I'll not have a wyvern drop a wounded grunt for want of a proper feeding. I'll go back to the Barrens when Ag'tor sends a better master, and he won't, because there isn't one." },
        { id = "w_before2_w1", when = { race = "Orc" }, text = "You'll know what duty is, then. It's doing the job nobody wants, in the place nobody likes, because somebody has to." },
      },
      choices = {
        { text = "Duty is its own honour.", next = "BACK", fx = { align = { honor = 1 } }, reply = "It is. Doesn't make the salt taste any better." },
        { text = "You should ask for a transfer.", next = "BACK", fx = { align = { honor = -1 } }, reply = "And leave the grunts with a worse master? No." },
        { text = "I have another question for you, Kroum.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I fly wind riders for the Horde. Ag'tor gives the orders; I just make sure they get delivered." } },
    advice = { { id = "tp_ad", text = "Don't feed the wind riders the satyr's meat. Trust me on that." } },
    thrall = { { id = "tp_thrall", text = "The Warchief rides a wolf, not a wind rider. That is his only mistake." } },
    booty_bay = { { id = "tp_booty_bay", text = "The wind riders would rather fly to Booty Bay than here, and I would rather they flew there too. The salt there is warmer." } },
    tyrande = { { id = "tp_tyrande", text = "The elves shoot at my beasts from the trees. I would like a word with whoever gives the order." } },
    _none = { { id = "tp_none", text = "Ask Ag'tor. I just fly, and I leave the thinking to the chieftains." } },
  },
}
