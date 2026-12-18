-- Rog'mar: the Horde's great hall in the Riverglades, at war with the Twilight's Hammer in Krol'dok.
-- Voice: bibles/riverglades.md ("Horde side (1.10.0)")
local P = RPGDialogueAPI:Pack("rpgd.riverglades")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "rg_kromrosh", id = TODO_NPC("Krom'rosh"), name = "Krom'rosh",
  bible = "bibles/riverglades.md", role = "questgiver", tier = "major",
  communities = { "rogmar" }, temper = { "proud", "steady" }, values = { "brave", "stern", "loyal" },
  race = "Orc", likesTone = "blunt", private = { "internment" },
  prejudice = { class = "WARLOCK", amount = 14, why = "Remembers Gul'dan's warlocks and the blood-curse; the Hammer's orcs grew from the same poison." },
  notices = { "class", "race", "kit" },

  impression = {
    first = "He talks about the Twilight's Hammer the way smiths talk about rust.",
    third = "{name} met Krom'rosh at Rog'mar, an orc who is sending the Horde's best into Krol'dok Stronghold and wants its master dead.",
  },

  greetings = {
    { id = "g_prejlock1", when = { prejudiced = true }, text = "Gul'dan's warlocks sold my people to the demons, and the Horde is still paying for it. Speak, and keep that thing on its chain." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "The orcs who went to the Hammer in these glades started where you stand now. Do not expect my trust, only my orders." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You have bled against the Hammer, and I have seen it. The Warchief says we judge by deeds, and yours are good, so I will try to forget the rest." },
    { id = "g_default", text = "Speak quickly. Krol'dok does not rest, so neither does the Horde." },
    { id = "g_back", when = { metBefore = true }, text = "You came back from the glades on your own feet, and this season that counts for something." },
    { id = "g_hero", when = { townStanding = { town = "rogmar", min = 55 } }, text = "Make way for this one; Rog'mar owes them blood and remembers it." },
    { id = "g_distrust", when = { townStanding = { town = "rogmar", max = -20 } }, text = "You again. Say what you want, and say it from over there." },
    { id = "g_away", when = { away = 14 }, text = "You have been gone {away}, and Krol'dok did not rest while you were away, so neither did we." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You are stronger than when you first came to Rog'mar, and I can use that strength at Krol'dok, where the ogres will feel the difference before you do." },
    { id = "g_word_threat", when = { word = "intimidated" }, text = "I hear you made someone in Rog'mar back down, and I would rather you saved that for the Twilight's Hammer, because they are the ones who have earned fear." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Rog'mar speaks well of you at more than one fire, and Rog'mar does not speak well of many." },
  },

  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "Lok'tar, {g:brother|sister}. Some orcs came to these glades with the Hammer twenty years ago and never left its shadow, so it is good to see one who stands in the right camp." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Your armor is in pieces. Take it to Kreza before you go anywhere near the caves, or the ogres will finish what the cultists started." },
  },

  react = {
    { id = "r_ghostwolf", on = "form", when = { form = "ghostwolf" }, text = "Walk on two legs in my hall, shaman. The wolf can wait outside with the others." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Krom'rosh. Rog'mar sent its best into Krol'dok, and the caves sent back very few of them, so I am done sending scouts and ready to send killers. Their blood is owed, and I mean to collect it." },
        { id = "h_mugg_before", when = { questBefore = TODO_QUEST("Eye of Mugg") },
          text = "The cultists have a foothold in those caves far deeper than we feared, and they are feeding our allies to their altars. I want someone who can walk in and walk back out." },
        { id = "h_mugg_active", when = { questActive = TODO_QUEST("Eye of Mugg") },
          text = "You know your task. Their leader sits somewhere in the dark at Krol'dok, and I want proof in my hand that he sits there no longer." },
        { id = "h_mugg_recent", tags = { "news" }, key = true, when = { questRecent = { TODO_QUEST("Eye of Mugg"), days = 3 } },
          text = "I have hung Mugg's eye where every cultist scout will see it from the ridge. Let them carry that sight back to whoever is left in those caves." },
        { id = "h_hero", when = { townStanding = { town = "rogmar", min = 55 } },
          text = "The grunts say your name at the fires, and I let them. A name is worth more to them than another sack of meal." },
        { id = "h_young", when = { band = { "Greenhorn", "Blooded" } },
          text = "You are young for the Riverglades. The ogres at Krol'dok won't care, and the cultists will be pleased, so learn quickly." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "Thunder Bluff sends one of its own this far east? Good, because the Hammer poisons the land as well as the people, and I'm told your kind takes that badly." },
        { id = "h_troll", when = { race = "Troll" },
          text = "Another Darkspear. Tan'jani, our headhunter, will want to talk spears with you, so let him, then come to me for real work." },
        { id = "h_forsaken", when = { race = "Scourge" },
          text = "The Forsaken, here. The Hammer worships death and darkness too, so you'll forgive the grunts if they watch you closely until you have killed a few cultists in front of them." },
        { id = "h_warcl", when = { class = "WARRIOR" }, text = "You carry a warrior's weapon. Good, because Krol'dok is full of ogres who think they are hard to kill, and I want someone who will prove them wrong." },
        { id = "h_huntcl", when = { class = "HUNTER" }, text = "You keep a beast, hunter. Neza Bloodsnout, our huntress, will want to size you up, so stand still for it, because I trust Neza's measure more than my own." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "You came up quiet. One human assassin broke the old Horde's siege of Farholde that way, twenty years ago, so I don't laugh at knives in the dark." },
        { id = "h_hpriest", when = { class = "PRIEST" }, text = "You pray, priest. The cultists pray too, and their prayers bleed, so show me what yours can do." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "You command fire, mage. The cultists hold a human tower in Sunnyglade and do things with it at night, and I would like it burned by someone who understands what burns." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "I know your kind. Gul'dan's warlocks poured demon blood down our throats and called it strength, and the Twilight's Hammer grew from that same poison. Say what you want, and say it quickly." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "Back among us, warlock. You fight the Hammer like an orc of the true Horde, and I have stopped looking for the demon in your eyes. Speak." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "I smell the old sickness on you. The Horde has made use of your kind before, and paid for it, so keep that demon on a short chain in my hall." },
        { id = "h_shamcl", when = { class = "SHAMAN" }, text = "A shaman. The spirits along this river are angry, and I would know whether they are angry at the Hammer or at us." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "You walk with Cenarius, druid. The glades round Sunnyglade are sick with the Hammer's work, and I'm told your kind feels that like a wound." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Twilight", min = 40 } },
          text = "The scouts on the ridge say the Twilight camps are thinning, and the bodies have your marks on them. Keep at it, and Krol'dok will have to come out to us." },
        -- Opinion pass: word from elsewhere in Rog'mar.
        { id = "h_o_soft", once = true, when = { gossip = { topic = "warchief", stance = { "soft", "weak" } } },
          text = "I hear you think the Warchief has gone soft. You'll find agreement among the young grunts here, and none from me, so choose your fire carefully tonight." },
        { id = "h_o_common", once = true, when = { opinion = { topic = "horde", stance = "common_cause" } }, priority = 5,
          text = "My scouts say you told the riders at Farholde that the Horde and Farholde fight the same enemy. It is true, and it is not wise to say it in their keep, but it is true." },
      },
      again = {
        { id = "h_again", text = "Ask, and then go and sharpen something." },
        { id = "h_again2", text = "Deeds matter more to me than words, so keep them few." },
        { id = "h_again3", when = { timeOfDay = "night" }, text = "Ask. The cultists chant at night, so I don't sleep much anyway." },
      },
      choices = {
        { text = "What waits in Krol'dok?", next = "kroldok" },
        { text = "What brings the Horde to the Riverglades?", next = "why" },
        { text = "Are there humans in these glades too?", next = "farholde" },
        { text = "There must be others worth seeing in Rog'mar.", next = "rogmar" },
        { text = "Mugg is dead. What now?", next = "after_mugg", when = { questDone = TODO_QUEST("Eye of Mugg") } },
        { text = "Some of those orcs in the caves were Horde once.", next = "xorc", when = { race = "Orc" } },
        { text = "Krol'dok has ogres who think they can't die.", next = "xwarrior", when = { class = "WARRIOR" } },
        { text = "Who broke the old Horde's siege of Farholde, Krom'rosh?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "You don't seem to want my sort in your hall, Krom'rosh.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Are the spirits angry at us too?", next = "xshaman", when = { class = "SHAMAN" } },
        { text = "The Hammer seems to be poisoning the land.", next = "xland", when = { any = { { class = "DRUID" }, { race = "Tauren" } } } },
        { text = "Put me to work, Krom'rosh.", next = "BUSINESS", fx = { affinity = 1, standing = { rogmar = 1 } } },
        { text = "Lok'tar.", next = "END" },
      },
    },

    kroldok = {
      big = true,
      lines = {
        { id = "kd_default", text = "Caves along the northwest mountains, full of ogres and the cultists who own them. Of the few of ours who got inside, most are dead, and the rest came back talking about altars.",
          fx = { learn = { "krol_dok", "twilights_hammer" } } },
      },
      choices = {
        { text = "Someone must lead them.", next = "kd_mugg" },
        { text = "What happens on those altars?", next = "kd_altars" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    kd_mugg = {
      lines = {
        { id = "km_default", text = "An ogre called Mugg, an overlord, who sits at the bottom of it all. Kill the ogre at the bottom and the rest of the heap starts arguing, which is how ogres were always beaten." },
        { id = "km_done", when = { questDone = TODO_QUEST("Eye of Mugg") },
          text = "Mugg is dead, by your hand, and the heap is arguing already. The scouts hear them shouting at each other through the rock." },
      },
      choices = {
        { text = "And the cultists who aren't ogres?", next = "kd_cult" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    kd_cult = {
      lines = {
        { id = "kc_default", text = "Robed fools, mostly, and a Dark Iron dwarf who works a forge for them out in the hills. Half the plate on those ogres may be his work, so if you see him, put him down." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    kd_altars = {
      big = true,
      lines = {
        { id = "ka_default", text = "They take our allies alive, and they don't bring them back. I won't tell you what the scouts found, because you'll see it yourself soon enough, and then you'll understand why I want them all dead." },
      },
      choices = {
        { text = "Then they all die. No prisoners.", next = "BACK", reply = "No prisoners, then, and no mercy. The scouts would say the same, if they could still speak of it.", fx = { align = { light = -1 }, affinity = 1 } },
        { text = "Free the captives first. Vengeance can wait an hour.", next = "BACK", reply = "You have a cool head, and the captives will thank you for it. Free them, and then we will settle the rest.", fx = { align = { light = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    why = {
      lines = {
        { id = "wh_default", text = "Better we meet the Twilight's Hammer in these glades than at the gates of Orgrimmar. Wherever it grows, it grows toward us sooner or later, and it is growing here." },
      },
      choices = {
        { text = "How long has the Hammer been here?", next = "why_old" },
        { text = "Does the Horde have any allies out here?", next = "bolderok" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    why_old = {
      lines = {
        { id = "wo_default", text = "Since the Second War. Ogres and orcs of the old Horde fled here from some ruin in the southern seas after Gul'dan fell, dug into an ogre mound, and the Hammer has been rotting these glades ever since." },
      },
      choices = {
        { text = "They say Cho'gall came with them.", next = "why_chogall" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    why_chogall = {
      big = true,
      lines = {
        { id = "wc_default", text = "They say a great many things in the dark. If the two-headed one were alive and here, I think the caves would be louder, but I keep my axe sharp in case I'm wrong." },
      },
      choices = {
        { text = "Rumors are for peons. Fight what you can see.", next = "BACK", reply = "Good. A grunt who jumps at shadows is no use to me, and the caves are full of them.", fx = { align = { order = 1 } } },
        { text = "I'd rather chase a rumor than be caught by one.", next = "BACK", reply = "There is sense in that, and I will not mock it. Go and find out, but come back alive.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    farholde = {
      big = true,
      lines = {
        { id = "fa_default", text = "The Brotherhood of the Horse, on their island. The old Horde burned Sunnyglade and laid siege to them, and they remember it every time they see a green face, which I understand, but I have no time for their grudge while the Hammer grows.",
          fx = { learn = { "brotherhood_horse", "siege_of_farholde" } } },
        { id = "fa_alliance", when = { faction = "Alliance" },
          text = "You're one of theirs, or near enough. Then tell the Knight Commander this: we kill the same cultists, and I don't need his thanks, only his riders out of my way." },
      },
      choices = {
        { text = "The old Horde did burn their homes.", next = "fa_guilt" },
        { text = "We could fight the Hammer together.", next = "fa_together" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    fa_guilt = {
      big = true,
      lines = {
        { id = "fg_default", text = "It did, with demon blood in its veins and warlocks at its ear. The Warchief broke those chains, and we do not answer for what the old Horde did in them, but I won't call it nothing either." },
      },
      choices = {
        { text = "They have a right to their anger.", next = "BACK", reply = "I will not deny it. But a right to anger is not a right to our heads.", fx = { align = { honor = 1 } } },
        { text = "That was their war. This one is ours.", next = "BACK", reply = "You never wore the chains. Perhaps that is a good thing.", fx = { align = { honor = -1 }, affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    fa_together = {
      lines = {
        { id = "ft_default", text = "Together? Their sentries would put an arrow in you before you got the word out. We fight the same enemy from opposite banks of the river, and for now that will have to do." },
      },
      choices = {
        { text = "Does the Warchief know what you face here?", next = "rm_chief" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    -- Opinion pass: Krom'rosh asks what the player makes of Thrall's peace.
    rm_chief = {
      big = true,
      lines = { { id = "rc_default", text = "The Warchief has bigger wars than this one, and Rog'mar asks him for nothing. But the grunts who come down from Orgrimmar say he has gone soft on the humans, and I would know if it's true. You have stood closer to him than I have. Has he?" } },
      choices = {
        { text = "No. Thrall keeps the Horde alive, and that takes strength.", next = "rm_chief_trust", fx = { opinion = { warchief = "trust" }, align = { honor = 1 } } },
        { text = "Yes. He'd make peace with Farholde if they asked nicely.", next = "rm_chief_soft", fx = { opinion = { warchief = "soft" }, align = { honor = -1 } } },
        { text = "Soft or not, the Hammer is your enemy here.", next = "rm_chief_hammer", fx = { opinion = { twilights_hammer = "strike" }, trait = { practical = 1 } } },
        { text = "Cairne trusts him, and so do I.", next = "rm_chief_trust", when = { race = "Tauren" }, fx = { opinion = { warchief = "trust", cairne = "admire" } } },
        { text = "That's not for me to say.", next = "BACK" },
      },
    },
    rm_chief_trust = {
      lines = { { id = "rct_default", text = "Good. I followed him out of the camps, and I would not like to think I followed a weak orc. Lok'tar; tell the grumblers in Orgrimmar that Rog'mar stands behind him." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    rm_chief_soft = {
      lines = { { id = "rcs_default", text = "Hm. Then he and the Knight Commander of Farholde would make a strange pair at the same fire. I have heard the same from younger grunts, and I tell them what I'll tell you: the Warchief broke the camps, so the word soft does not fit him." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    rm_chief_hammer = {
      lines = { { id = "rch_default", text = "That is a soldier's answer, and I respect it. Orgrimmar can argue about humans; here the cultists are burning the glades, and they are the only enemy I have time for." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    bolderok = {
      lines = {
        { id = "bo_default", text = "They do. The Bolder'ok ogres turned on the Hammer's prophets and were thrown out for it, so now they stand with us, and an ogre with a grudge is a fine thing to have on your side." },
      },
      choices = {
        { text = "I'm not sure ogres can be trusted.", next = "bo_trust" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    bo_trust = {
      big = true,
      lines = {
        { id = "bt_default", text = "They hate the cult more than they love their dinner, and with ogres that's saying something. The Hammer drags them up to its altars when it can catch them, and that's reason enough to finish Krol'dok." },
      },
      choices = {
        { text = "A shared enemy makes a good ally.", next = "BACK", reply = "For now. When the cult is gone, we will see what the ogres love more.", fx = { align = { order = -1 } } },
        { text = "Trust is earned in battle, not in grudges.", next = "BACK", reply = "Then let them earn it beside you in the caves. I will watch how they fight.", fx = { align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    rogmar = {
      lines = {
        { id = "rm_default", text = "Kreza keeps the forge hot, and Neza Bloodsnout hunts the glades and judges anyone who walks in. The troll Tan'jani teaches the young ones to throw spears, mostly at humans." },
      },
      choices = {
        { text = "Who should I see first?", next = "rm_first" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    rm_first = {
      lines = {
        { id = "rf_default", text = "Neza, because if Neza thinks little of you, nobody here will think more. After that, Kreza, because your armor is a disgrace." },
        { id = "rf_kit", when = { durability = { min = 0.6 } },
          text = "Neza, because if Neza thinks little of you, nobody here will think more. Your armor at least has the right number of pieces, and Neza notices such things." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    after_mugg = {
      big = true,
      lines = {
        { id = "am_default", text = "Now the caves fight among themselves, and we take the hills one by one while they do. The Hammer will send another to sit in Mugg's place, but it will take them a long time to find one who frightens the ogres as much." },
      },
      choices = {
        { text = "Then we strike again before they find one.", next = "BACK", reply = "Good. Hit them while they argue, and they will never stop arguing.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Hold the hills and make them come to us.", next = "BACK", reply = "Patience, then. The hills are ours, and the caves will have to climb to reach them.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    xorc = {
      big = true,
      lines = {
        { id = "xo_default", text = "They were, if any of them still live down there. They came east with the Hammer after the Second War and stayed in its shadow while the Warchief freed the rest of us, so they chose their masters, and I will treat them as I treat their masters." },
      },
      choices = {
        { text = "Any who lay down their arms should be brought home.", next = "BACK", reply = "They should, and I would welcome them. Every orc we bring back is one the Hammer loses.", fx = { align = { light = 1 } } },
        { text = "They chose the Hammer. Let them die with it.", next = "BACK", reply = "That is the harder road, and maybe the truer one. I will not stop you.", fx = { align = { light = -1 }, affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwarrior = {
      big = true,
      lines = {
        { id = "xw_default", text = "They think a lot of things, being ogres, and most of them are wrong. Go in with a shield and a good healer, and don't let the big ones pin you against the rock." },
      },
      choices = {
        { text = "I'll go in first and come out last.", next = "BACK", reply = "Last one out and first one we sing about. Go well.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "I'll let the ogres tire themselves out first.", next = "BACK", reply = "Clever, and patient, and very much unlike an orc. It may even work.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xr_default", text = "A human woman, the story goes, who walked into the old Horde's camp at night and killed every chieftain in it. The siege broke the next morning, and nobody has seen her since, so I'd like to know where she learned it." },
      },
      choices = {
        { text = "A blade in the night ends wars fastest.", next = "BACK", reply = "Fastest, yes, and the old Horde learned it the hard way. I do not have to like it.", fx = { align = { honor = -1 } } },
        { text = "Killing chieftains in their sleep isn't a warrior's way.", next = "BACK", reply = "No, it is not, and that is why the story still stings. But it worked, and that is what frightens me.", fx = { align = { honor = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xl_default", text = "I trust you as far as I can throw that demon of yours. The Horde drank from that cup once and lost its soul in it, so be useful and be careful, and I will judge you by the first and watch you for the second." },
      },
      choices = {
        { text = "The demon serves me. Never the other way around.", next = "BACK", reply = "Good. Keep it that way, and I will keep my eyes on you both.", fx = { align = { order = 1 } } },
        { text = "Power is power. I'll use whatever works.", next = "BACK", reply = "Then use it far from my camp. The Horde lost its soul to that cup once, and I will not watch it drink again.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xshaman = {
      big = true,
      lines = {
        { id = "xs_default", text = "That is what I am asking you. The old Horde burned this land, and the Hammer has been poisoning it since, and I don't know whether the spirits can tell us apart." },
      },
      choices = {
        { text = "Then we'll show them, by healing what we can.", next = "BACK", reply = "Good. Healing is slower than burning, but it lasts. The spirits will notice.", fx = { align = { light = 1 } } },
        { text = "The spirits will know us by the cultists we kill.", next = "BACK", reply = "They will, and they will remember who poisoned the land too. Kill the cult, and let the spirits judge.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xland = {
      lines = {
        { id = "xd_default", text = "Sunnyglade's fields are black, and the water near the Twilight's Shroud smells of their rituals. Whatever the cultists pour on the ground, nothing grows there after." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "Hm. Rog'mar hears few good words, because those who would speak them are mostly dead in the caves. I accept yours on behalf of my fighters." },
        { id = "s2", text = "You speak well of this camp, and you speak as one who has looked at it properly. I will remember that, {class}." },
      },
      fail = {
        { id = "f1", text = "The warlocks of the old Horde had honeyed tongues as well, and we followed them into ruin. Keep your praise, and bring me dead cultists." },
        { id = "f2", text = "I do not need to be told my worth by one who has not yet set foot in Krol'dok. Go into the caves and come back alive, and then your words will weigh something." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! You bare your teeth at me in my own hall, and that is the first thing anyone has done today that made me laugh. Lok'tar, you have the heart for these glades." },
        { id = "s2", text = "Good, you have a spine. Too many come to Rog'mar with soft voices and lowered eyes, and the ogres eat that kind first." },
      },
      fail = {
        { id = "f1", text = "I have counted the dead I sent into those caves, every one of them, and you make sport of me? Watch your tongue, or I will send you in next, and alone." },
        { id = "f2", text = "I have been cursed by dying cultists who meant every word, and I slept well after. Your insults are not worth my anger." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "Hold. I know the look of a killer who is finished talking, and I will not lose fighters to a brawl while Krol'dok still stands. Say what you came for." },
        { id = "s2", text = "There is a storm in you, and I have seen what such storms do in a crowded hall. I will listen, but turn that fury on the Hammer when we are done." },
      },
      fail = {
        { id = "f1", text = "I have stood before ogres with cultists chanting behind them, and I am still here and they are not. Lower your voice in my hall." },
        { id = "f2", text = "You threaten me, with all of Rog'mar's blades around you? You are brave or you are foolish, and either way I am not moved." },
      },
    },
  },
  blurts = {
    { id = "bl1", text = "Their leader sits deep in Krol'dok, beyond the ogres, and the cultists bring him prisoners for his altar every few nights. The ogres only guard the door." },
    { id = "bl2", text = "The Brotherhood on their island are fewer than they pretend. I have counted their riders from the ridge, and they could not hold that keep against a real assault." },
    { id = "bl3", text = "Someone in Krol'dok wants the human tower at Sunnyglade, and the cultists dig toward it every night. I do not know why, and that is why I want their master dead." },
  },
  confides = {
    { id = "cnf_1", text = "The Hammer's master keeps the ogre enforcers at the cave mouth and his true believers deep inside. Cut through the ogres fast, because the cultists behind them run to warn him." },
    { id = "cnf_2", text = "Kreza keeps a rack of the Hammer's gear taken from the dead, and some of it still fits. A cultist's robe has opened more doors in Krol'dok than any axe." },
    { id = "cnf_3", text = "The Brotherhood watches the river crossings by day and not by night, because their riders are too few for both. If you must cross unseen, cross in the dark." },
  },
  topics = {
    grievance = {
      { id = "gv1", text = "You are not someone I would send into Krol'dok, and that is the worst thing I say of anyone in Rog'mar. Ask me again when that has changed." },
      { id = "gv_prej", when = { grudge = "prejudice" }, text = "Gul'dan's warlocks sold my people to the demons, and the Hammer's orcs grew from the same poison. You carry it on your hands, and I smell it." },
      { id = "gv_values", when = { grudge = "values" }, text = "You fight for yourself and call it serving the Horde. The camps taught me what that kind of orc is worth when the blades come out." },
      { id = "gv_enemy", when = { grudge = "enemy" }, text = "You wear the Alliance's colours in a Horde camp, and I fought your kind for too many years to forget it now." },
    },
    amends = {
      { id = "am1", text = "Bring me cultist blood from Krol'dok, and plenty of it. Deeds are the only words I trust." },
      { id = "am_prej", when = { grudge = "prejudice" }, text = "Turn that thing on the Hammer and keep it turned there. When I see that, I may stop watching your hands." },
    },
    spite = {
      { id = "sp1", text = "The caves would eat you before you reached the first ogre, and I would not waste a grunt to fetch your body." },
      { id = "sp_prej", when = { grudge = { worst = "prejudice" } }, text = "I think you would have knelt to Gul'dan gladly, and that you are only one bad bargain away from the Hammer. Now get out of my sight." },
    },
    knows = { { id = "tp_knows", text = "I know the caves, the cult and the glades between us and them. Ask about those, and don't waste my time on the rest." } },
    background = { { id = "tp_bg", text = "I fought in the Warchief's wars and buried enough friends for two lifetimes. Now I bury cultists instead, which I prefer." } },
    advice = { { id = "tp_ad", text = "Never fight an ogre in a narrow place, and never trust anyone in a dark robe; the old Horde learned that one from Gul'dan's warlocks, and paid for it in blood." } },
    krol_dok = { { id = "tp_kd", text = "A nest of ogres and cultists in the northwest caves, and the reason Rog'mar exists. When it falls, I will sleep." } },
    twilights_hammer = { { id = "tp_th", text = "Madmen who worship the end of the world and want to hurry it along. They take prisoners for their altars, and I take no prisoners at all." } },
    brotherhood_horse = { { id = "tp_bh", text = "Stubborn humans on an island, and brave enough, I'll give them that. They kill cultists too, so I let them be." } },
    siege_of_farholde = { { id = "tp_sf", text = "The old Horde's war, not ours. They say a human assassin killed the chieftains in one night, and the warband ran without them." } },
    sunnyglade = { { id = "tp_sg", text = "Ruins full of cultists, with a human tower still standing in the middle. Someone in Krol'dok wants that tower, and I want to know why." } },
    thrall = {
      { id = "tp_thrall", text = "The Warchief freed us from the camps and gave us a land of our own, and I owe him my life many times over. I hold the Riverglades in his name, and I'll hold them until he tells me otherwise." },
      { id = "tp_thrall2", when = { faction = "Horde" }, text = "You serve the Warchief, so serve him here. The cult is his enemy as much as ours, and Rog'mar is his blade in these glades." },
    },
    internment = { { id = "tp_internment", text = "I spent years in the human camps after the old war, and I came out of them hungry for something to fight. The cult gives me that, and I'm grateful." } },
    second_war = { { id = "tp_second_war", text = "I fought in the old war under Doomhammer, and I lost friends in these very glades. Now I fight a different enemy here, and I like this one better." } },
    blackrock = { { id = "tp_blackrock", text = "The Blackrock clan was strong once, and some of them still wander the mountains, serving whoever pays. Some of them serve the cult, and those I kill gladly." } },
    cairne = { { id = "tp_cairne", text = "Cairne Bloodhoof is the wisest of the Warchief's allies, and his warriors are strong. I'd welcome a tauren or two in Rog'mar." } },
    sylvanas = { { id = "tp_sylvanas", text = "The Banshee Queen is the Warchief's ally, not mine. I'll fight beside her people, but I'll watch them while I do it." } },
    bolvar = { { id = "tp_bolvar", text = "The human Regent holds Stormwind and sends nothing here, which suits me fine. The fewer humans in these glades, the fewer I have to watch." } },
    _gated = {
      { id = "gt1", text = "That is not for your ears yet. Shed blood for Rog'mar first, and then ask me." },
      { id = "gt2", text = "I do not speak of such things with those who have not earned it, so ask about the caves or the cult instead." },
    },
    _none = { { id = "tp_none", text = "That's no concern of mine. Ask Neza, who listens to everything." } },
    regard = {
      { id = "rg_1", text = "You are a warrior who finishes what you begin, and in Rog'mar that is the only praise worth having. I would send you into Krol'dok at my side." },
      { id = "rg_2", text = "You spend your strength on the enemy and not on boasting. I have known chieftains who could not manage that, and I respect you more than some of them." },
      { id = "rg_honor", when = { alignment = { axis = "honor", min = 30 } }, text = "You fight with honor, the way the Warchief teaches, the way we forgot under the demons. When I see that in a young one, the camps feel very far behind me." },
      { id = "rg_orc", when = { race = "Orc" }, text = "You are of my blood, and you carry it well. Our people have known too much shame, and you are no part of it." },
    },
    confide = {
      { id = "cf_1", text = "I still wake some nights with the camp walls around me, and I have to walk out to the ridge before I believe I am free. No grunt in Rog'mar knows that." },
      { id = "cf_2", text = "I give the orders here because someone must, not because the Warchief named me to it. Every day I wait for him to send a better orc, and every day I hope he does not." },
    },
    trust = {
      { id = "tr_1", text = "Neza, who judges every newcomer for me and has never yet judged wrong. Tan'jani too, though those two will argue spears and arrows until the sun goes out." },
      { id = "tr_2", text = "Clugfist's ogres at Bolder'ok, for they bled the Hammer to leave it and have nowhere else to go. Do not trust the goblins at the port with more than your coin." },
    },
    watchout = {
      { id = "wo_1", text = "The Hammer takes prisoners for its altars, and it takes the wounded first. If you fall in Krol'dok, make sure you fall where your friends can drag you out." },
      { id = "wo_2", text = "The riders of Farholde do not trust us, and some of them would put a lance through an orc and call it an accident. Keep to our side of the river when you can." },
    },
    worries = {
      { id = "wy_1", text = "That the Hammer finds what it digs for under Sunnyglade before we reach their master. A cult with a purpose is worse than a cult with an altar." },
      { id = "wy_2", text = "That the young grunts who never saw the camps think peace is the natural way of things. It is not; it was bought with blood, and it can be lost the same way." },
    },
    hopes = {
      { id = "hp_1", text = "To see Krol'dok burn and its master's head on a spear above our gate. After that I would like a quiet hill in Durotar and a son to teach." },
      { id = "hp_2", text = "That one day our children hear the word camp and think only of a fire with friends around it." },
    },
    favor = {
      { id = "fv_1", text = "Bring me word of anything the cult carries out of Sunnyglade, even a rumour of it. I would rather know a little than nothing." },
      { id = "fv_2", text = "Go with Neza on the next hunt to the southern pools. Neza will never ask for help, and one day will need it." },
    },
    friendship = {
      { id = "fr_1", text = "You are my friend, {name}, and among orcs that is not a word we waste. Lok'tar." },
      { id = "fr_2", text = "I have fought beside you, and that makes you blood to me. If you fall, Rog'mar will sing your name, and I will lead the song." },
      { id = "fr_al", when = { fondness = "alignment" }, text = "We hold to the same honor, you and I, and friendships built on that do not break when the blades come out." },
    },
    never_told = {
      { id = "nt_1", text = "In the old war I followed a warlock's orders without question, and I watched him do things I will not name. I said nothing, and I have hated that silence for half my life." },
      { id = "nt_2", text = "I was afraid in the camps, so afraid that the fight nearly went out of me for good. The Warchief gave it back, and I have never told him what he gave me." },
    },
  },
}

P:NPC {
  key = "rg_neza", id = TODO_NPC("Neza Bloodsnout"), name = "Neza Bloodsnout",
  bible = "bibles/riverglades.md", role = "questgiver", tier = "quest",
  communities = { "rogmar" }, temper = { "sharp", "steady" }, values = { "stern" },
  notices = { "class", "pet" },

  impression = {
    first = "She weighed me like a carcass and said I would do.",
    third = "{name} met Neza Bloodsnout, a hunter at Rog'mar who measures every newcomer and is rarely wrong.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again, and still in one piece, so I was right about you. Sit, if you like." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Stand still a moment. I want to see if you've changed since you last annoyed me." },
    { id = "g_default", text = "Stand still a moment, so I can see what you are." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, and still in one piece, so I estimated you correctly." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "You're a hunter, and your beast stands well. I'll judge you by how it eats and sleeps, because a pet always tells the truth about its master." },
    { id = "n_pet", cat = "pet", when = { pet = { named = true } },
      text = "That's {pet}, is it? A good name, and a better animal, from the look of its feet." },
  },

  start = "hello",
  nodes = {
    x8_track = {
      lines = {
        { id = "x8_track_1", text = "Everything, if you read them slowly. Boar and coyote at the water, gnoll feet in twos and threes along the ridges, and lately the heavy boots of the Hammer's cultists, walking in step as if they were soldiers, which they are not." },
        { id = "x8_track_2", when = { class = "HUNTER" }, text = "Everything, as you know, hunter. Boar and coyote at the water, gnoll feet along the ridges, and lately the heavy boots of the Hammer's cultists, walking in step. Your beast can smell them before you see them, so let it lead." },
      },
      choices = {
        { text = "What does walking in step tell you?", next = "x8_track2" },
        { text = "Cultists who march like soldiers. That's new.", next = "x8_track2" },
        { text = "I'll leave the tracks to you. Something else.", next = "BACK" },
      },
    },
    x8_track2 = {
      lines = {
        { id = "x8_track2_1", text = "That someone is drilling them, and drilling takes a leader who means to fight a war, not just raid a camp. I've told Krom'rosh, and he grunted, which means he heard me and doesn't want the grunts to know yet." },
      },
      choices = {
        { text = "Then we'd best hunt that leader first.", next = "BACK", reply = "Good. That's the kind of thinking that keeps a camp alive." },
      },
    },
    x8_camp = {
      lines = {
        { id = "x8_camp_1", text = "Krom'rosh says a camp that runs from every wall it sees will end up camping in the sea. The river is here and the game is here, and the humans came for the same reasons. I agree with him, though I'd rather the walls were farther off." },
      },
      choices = {
        { text = "Doesn't that risk a war with Farholde?", next = "x8_camp2" },
        { text = "Holding ground against walls is the orc way.", next = "BACK", reply = "It is, and Krom'rosh is more orc than most." },
      },
    },
    x8_camp2 = {
      lines = {
        { id = "x8_camp2_1", text = "It risks one every day, and so far neither side wants it badly enough, not with the Hammer in the hills between us. When the cult is gone, perhaps we fight, and perhaps we don't, and I'll worry about that when the cult is gone." },
      },
      choices = {
        { text = "One enemy at a time, then.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_dd_fletch", when = { questDone = TODO_QUEST("Fetch 'n' Fletch") },
          text = "Tan'jani tells me you stole the humans' timber for his spears. He's been strutting about the camp ever since, so I hope you're ready to do something useful for an orc next." },
        { id = "h_default", key = true,
          text = "I am Neza Bloodsnout, and I hunt the glades for Rog'mar. Arrows feed us, poisons defend us, and I decide which one you're good for." },
        { id = "h_feathers", when = { questActive = TODO_QUEST("Feathers for Fletching") },
          text = "Feathers first, because an arrow that flies crooked is just a stick with ideas. Bring me good ones." },
        { id = "h_poison", when = { questActive = TODO_QUEST("Poison Tips") },
          text = "The venom comes from the vipers by the pools to the south, remember, and don't get bitten collecting it, because I won't come and carry you home." },
        { id = "h_poison_done", tags = { "news" }, key = true, when = { questRecent = { TODO_QUEST("Poison Tips"), days = 3 } },
          text = "That venom would drop a kodo in minutes and a human much faster. I'm pleased with you, which doesn't happen often, so enjoy it." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "A tauren, so you've hunted kodo on the plains. Then you'll know that a beast this size wants patience more than arrows." },
        { id = "h_troll", when = { race = "Troll" },
          text = "Another troll. If Tan'jani, our spear-thrower, sent you to prove spears are better than arrows, you can tell him I said no." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "You smell of poison. Show me yours sometime and I'll show you mine, and we'll see whose kills quicker." },
        { id = "h_warcl", when = { class = "WARRIOR" }, text = "You carry a warrior's blade. You'll want to stand in front and hit things, and I'll want to stand behind you and shoot them, so we'll get along." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "Keep that little horned thing of yours away from my traps; the last one sprang three of them and laughed the whole time." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "You wear fur sometimes, druid. If you go about on four legs out there, wear something bright, or I'll mistake you for supper." },
      },
      again = {
        { id = "h_again", text = "The light's good, so make use of it." },
        { id = "h_again2", text = "I'm listening, but keep your voice down; game hears further than you'd think." },
      },
      choices = {
        { text = "What do you hunt out here?", next = "hunt" },
        { text = "Arrows seem to do the job well enough without poison.", next = "poison" },
        { text = "What did you make of me when you sized me up?", next = "measure" },
        { text = "Do you ever hunt with spears?", next = "tanjani" },
        { text = "How does my beast measure up?", next = "xpet", when = { class = "HUNTER" } },
        { text = "My poisons kill faster than yours.", next = "xrogue", when = { class = "ROGUE" } },
        { text = "What do you make of the humans at Farholde?", next = "w9_humans" },
        { text = "What do the tracks around Rog'mar tell you?", next = "x8_track" },
        { text = "Rog'mar camps so close to the humans. Isn't that risky?", next = "x8_camp" },
        { text = "Good hunting.", next = "END" },
      },
    },

    w9_humans = {
      lines = {
        { id = "w9_humans_d", text = "They ride well, and they shoot badly, and they build walls faster than I'd like. Their scouts come into the glades in pairs, and they never look up, which is how I've kept them from finding the camp." },
        { id = "w9_humans_v1", when = { faction = "Alliance" }, text = "Your people at Farholde ride well, I'll give them that, and they shoot badly, and they never look up when they walk the glades. I'd not say that to your face if the camp were in danger, so take it as a compliment." },
      },
      choices = {
        { text = "You've never fought them?", next = "w9_humans2" },
        { text = "Never looking up is a fatal habit.", next = "BACK", reply = "It is, and one day the Hammer will teach it to them before I do." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    w9_humans2 = {
      lines = { { id = "w9_humans2_d", text = "Once, when two of their riders followed a boar too far, and we ran them off with arrows into the ground ahead of their horses. I could have killed them, and Krom'rosh asked me why I didn't, and I told him a dead scout brings a living army." } },
      choices = {
        { text = "Wise restraint.", next = "BACK", reply = "It's not restraint. It's counting the cost, which orcs often forget to do." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hunt = {
      lines = {
        { id = "hu_default", text = "Boar, mostly, for the pot, and coyotes when they come too close to the camp. The crocolisks in the river are better left alone unless you want a pair of boots and have a spare leg to pay for them." },
      },
      choices = {
        { text = "And the gnolls?", next = "hunt_gnolls" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hunt_gnolls = {
      lines = {
        { id = "hg_default", text = "Gnolls aren't game, they're vermin with spears, and they steal from every camp in the glades, ours, the humans' and the goblins' alike. I don't eat them, but I don't let them live either." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    poison = {
      big = true,
      lines = {
        { id = "po_default", text = "Poison ruins the meat, so I never use it on anything I mean to eat. On something I only need dead, like a cultist or an ogre twice my size, I don't care what it does to the taste." },
      },
      choices = {
        { text = "Poison is a coward's weapon.", next = "BACK", reply = "A coward's weapon kills cultists just as dead. I'll keep my poison, and you keep your opinion.", fx = { align = { honor = 1 } } },
        { text = "Dead is dead. The method doesn't matter.", next = "BACK", reply = "Exactly. The meat matters to me, and the cultist does not.", fx = { align = { honor = -1 }, affinity = 1 } },
        { text = "Where do you get it?", next = "poison_where" },
      },
    },
    poison_where = {
      lines = {
        { id = "pw_default", text = "You brew it, if you're patient, or you take it from the snake, if you're brave. The vipers by the southern pools have the strongest I've found, and I send the brave ones to fetch it." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    measure = {
      lines = {
        { id = "me_default", text = "That you'd go where you were told and come back, and few grunts manage both. Krom'rosh trusts my measure, so I take it seriously, and so should you." },
        { id = "me_done", when = { questDone = TODO_QUEST("Poison Tips") },
          text = "That you'd fetch venom from a live snake and come back without a bite, and you did. I'm seldom wrong, but it's always nice to be right." },
      },
      choices = {
        { text = "And if you'd measured me wrong?", next = "measure_wrong" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    measure_wrong = {
      lines = {
        { id = "mw_default", text = "Then the vipers would have told me so, and I'd have sent someone else. The glades are honest that way, and people rarely are." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    tanjani = {
      big = true,
      lines = {
        { id = "tj_default", text = "A spear is fine if you can get close, and Tan'jani always gets close, and that's where his scars come from. Me, I drop a thing from a hundred paces and walk over to it afterward." },
      },
      choices = {
        { text = "Getting close takes more nerve.", next = "BACK", reply = "More nerve and more scars, yes, and Tan'jani has both. I prefer to keep my skin.", fx = { align = { order = -1 } } },
        { text = "Distance is sense. Only fools bleed for nothing.", next = "BACK", reply = "A hunter's answer. Tell Tan'jani, and watch him sulk.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xpet = {
      lines = {
        { id = "xp_default", text = "Its coat is clean and it watches your hands, not mine, so you feed it well and it trusts you. That's most of hunting, and the rest is aim, which I'll judge later." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xr_default", text = "Perhaps, on a man, but mine will stop a kodo's heart, and yours were brewed for alleys. Bring me something from the glades that kills quicker, and I'll owe you an apology." },
      },
      choices = {
        { text = "Then I'll prove it on a cultist.", next = "BACK", reply = "Do that, and I'll admit you're right. Bring me the cultist, not the story.", fx = { align = { honor = -1 } } },
        { text = "Fair. A hunter knows the wild better.", next = "BACK", reply = "Good. Come out past the ridge at dusk, and I'll show you a cat track worth following.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I've hunted since I could hold a bow, and I've never once gone hungry, which is all the history I need." } },
    advice = { { id = "tp_ad", text = "Learn which way the wind blows before you learn anything else. Most beasts will smell you long before they see you." } },
    krol_dok = { { id = "tp_kd", text = "I don't hunt in caves. Krom'rosh sends others for that, and fewer of them come back than I'd like." } },
    thrall = { { id = "tp_thrall", text = "The Warchief is a hunter at heart, whatever else he is, and he knows how to wait for the right moment. I respect that more than all his speeches." } },
    the_elements = { { id = "tp_the_elements", text = "The spirits of the wind tell a hunter where the beasts are, if she listens. I listen, and I never go hungry." } },
    cairne = { { id = "tp_cairne", text = "The tauren hunt like we do, with patience and respect. Cairne's people could teach most orcs a thing or two." } },
    _none = { { id = "tp_none", text = "I don't track that. Ask Krom'rosh, or ask the wind." } },
  },
}

P:NPC {
  key = "rg_tanjani", id = TODO_NPC("Tan'jani"), name = "Tan'jani",
  bible = "bibles/riverglades.md", role = "questgiver", tier = "quest",
  communities = { "rogmar" }, temper = { "sly" }, values = { "witty" },
  notices = { "class", "race" },

  impression = {
    first = "He laughs at nearly everything, spears especially.",
    third = "{name} met Tan'jani, a cheerful troll headhunter at Rog'mar who makes his spears from the humans' own woodpiles.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ey, {g:boss-mon|boss-lady}, ya back! Come sit with ol' Tan'jani, mon, and tell me all ya been up to." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it be you again. Ol' Tan'jani be busy, mon, so you make it quick and keep ya hands where I see dem." },
    { id = "g_default", text = "'Ey, {g:boss-mon|boss-lady}, ya come to see ol' Tan'jani?" },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Ya still got all ya fingers, I see." },
  },

  notice = {
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "Ahh, a Darkspear! Now dat's a face from home, mon, and I bet ya throw a spear like ya mean it." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Bow and arrow, eh? Neza been at ya already, I see, but don't ya worry, I'll show ya de better way." },
  },

  start = "hello",
  nodes = {
    x8_loa = {
      lines = {
        { id = "x8_loa_1", text = "Every time, mon, quiet, so de grunts don't laugh. I ask de spirits to make my arm true and de target slow, and if dey listen, I leave a bit of meat by de fire for dem dat night. If dey don't listen, well, I miss, and den I eat all de meat myself." },
        { id = "x8_loa_2", when = { race = "Troll" }, text = "Every time, cousin, same as you, I bet. I ask de spirits to make my arm true and de target slow, and if dey listen I leave some meat by de fire. Bwonsamdi gets nothin', though, 'cause I ain't plannin' to visit him soon." },
      },
      choices = {
        { text = "Which loa do you ask?", next = "x8_loa2" },
        { text = "Feeding the spirits sounds like a fair trade.", next = "BACK", reply = "Fair as any trade, mon, an' de spirits never haggle." },
        { text = "Keep the loa happy. I'll ask about something else.", next = "BACK" },
      },
    },
    x8_loa2 = {
      lines = {
        { id = "x8_loa2_1", text = "Whatever spirit be listenin', mon, out here so far from home. De big loa be busy wit' de big trolls, so I talk to de little ones of de river and de trees, and dey seem happy enough to get some attention from a headhunter." },
      },
      choices = {
        { text = "Little spirits for a long way from home.", next = "BACK", reply = "Ya, mon, and dey be friendlier dan de big ones too." },
      },
    },
    x8_kreza = {
      lines = {
        { id = "x8_kreza_1", text = "She makes 'em, mon, and she complains de whole time dat my spears come back bent. I tell her dey come back bent 'cause dey hit somethin', and dat be de point, and she tells me a spear dat hits somethin' properly don't bend." },
      },
      choices = {
        { text = "Is she right?", next = "x8_kreza2" },
        { text = "Sounds like the two of you enjoy arguing.", next = "BACK", reply = "We do, mon, an' de spears be better for it." },
      },
    },
    x8_kreza2 = {
      lines = {
        { id = "x8_kreza2_1", text = "She be right, mon, but don't tell her I said so. Kreza looks at a spearhead like it be a riddle somebody left for her, and she makes de best points in de camp, so I let her win de argument every other time." },
      },
      choices = {
        { text = "Every other time is generous of you.", next = "BACK", reply = "Heh, she don't know dat, mon, so keep it quiet." },
      },
    },

    hello = {
      lines = {
        { id = "h_dd_poison", when = { questDone = TODO_QUEST("Poison Tips") },
          text = "Neza been braggin' about de venom ya brought her from de southern pools, mon. She put it on her arrows, and now she be sayin' she don't need my spears, so dis be your fault." },
        { id = "h_default", key = true,
          text = "Tan'jani, headhunter. Orcs be good at hittin' humans with axes, but when ya want to stick 'em before dey see ya comin', dat's when ya call on me, and I make my spears from de humans' own wood." },
        { id = "h_fletch", when = { questActive = TODO_QUEST("Fetch 'n' Fletch") },
          text = "Ya got dat wood yet? It be stacked at the human loggin' camp to the west, mon." },
        { id = "h_fletch_done", tags = { "news" }, key = true, when = { questRecent = { TODO_QUEST("Fetch 'n' Fletch"), days = 3 } },
          text = "Dese spears be nice and sharp, mon. Dey gonna stick good, and de humans gonna wonder where all dey firewood went." },
        { id = "h_orc", when = { race = "Orc" },
          text = "An orc, come to learn from de troll? Heh, Krom'rosh never come to learn nothin', so ya already smarter dan him." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "Big one! Ya don't need a spear, mon, ya need a door to fit through." },
        { id = "h_forsaken", when = { race = "Scourge" },
          text = "A dead one walkin'. I seen de headhunters' juju make worse den you, so don't ya worry, Tan'jani don't scare easy." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "Sneaky! Ya walk like a headhunter already, mon, so all ya need is a spear." },
        { id = "h_shamcl", when = { class = "SHAMAN" }, text = "Ya be talkin' to spirits, eh? Ask de spirits to make my spears fly straight, and I give ya de first one." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "Ya got de look of a magic-slinger! Ya could set my spears on fire, mon, and den I really be stickin' 'em good." },
      },
      again = {
        { id = "h_again", text = "Quick, mon, de spears be gettin' lonely without Tan'jani." },
        { id = "h_again2", text = "Tan'jani be listenin', mon." },
      },
      choices = {
        { text = "What's a headhunter?", next = "headhunter" },
        { text = "Why steal the humans' wood?", next = "wood" },
        { text = "Neza says arrows beat spears.", next = "neza" },
        { text = "What comes after the spears?", next = "after", when = { questDone = TODO_QUEST("Fetch 'n' Fletch") } },
        { text = "You must miss the Echo Isles.", next = "xhome", when = { race = "Troll" } },
        { text = "Those loggers aren't soldiers, Tan'jani.", next = "xloggers", when = { faction = "Alliance" } },
        { text = "What's the best spear you ever threw?", next = "w9_best" },
        { text = "Do you say a word to the loa before you throw?", next = "x8_loa" },
        { text = "Does Kreza make your spearheads?", next = "x8_kreza" },
        { text = "Later, Tan'jani.", next = "END" },
      },
    },

    w9_best = {
      lines = { { id = "w9_best_d", text = "A long one of black ash, mon, back on de Echo Isles, and I threw it clean through a coconut, a parrot's nest and my uncle's hat, all in one go. My uncle didn't speak to me for a week, but he kept de hat, with de hole in it, and he wore it proud." } },
      choices = {
        { text = "Was the parrot all right?", next = "w9_best2" },
        { text = "That sounds like a tall tale.", next = "w9_best2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    w9_best2 = {
      lines = { { id = "w9_best2_d", text = "De parrot be fine, mon, and he never come back to dat tree, so he learned somethin' too. Maybe it be a tall tale, but every headhunter got one, and dat be mine, and I tell it better every year." } },
      choices = {
        { text = "Keep telling it.", next = "BACK", reply = "Heh, I will, mon, and next year de hat gonna have two holes." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    headhunter = {
      lines = {
        { id = "hh_default", text = "Dat's a troll who throws spears for a livin', mon, and hits what he throws at. Back home we hunt in de jungle, and here we hunt in de glades, and de only difference is de glades got more cultists." },
      },
      choices = {
        { text = "Who taught you?", next = "hh_taught" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hh_taught = {
      lines = {
        { id = "ht_default", text = "My uncle, who threw better dan anybody on de islands and was proud of it, so proud he made me practice till my arm fall off. I see it in ya eyes too, mon; ya wanna learn to stick 'em." },
      },
      choices = {
        { text = "Teach me, then.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    wood = {
      big = true,
      lines = {
        { id = "wo_default", text = "'Cause it be good wood, mon, already cut and stacked nice by de humans, and it make fine spears. Dey cut it to build walls against us, so I take it to make spears against dem, and dat seem fair to Tan'jani." },
      },
      choices = {
        { text = "Take what the enemy leaves out. Their loss.", next = "BACK", reply = "Ya, their loss and Tan'jani's gain, mon. The spears thank them.", fx = { align = { honor = -1 }, affinity = 1 } },
        { text = "Stealing from woodcutters is beneath a warrior.", next = "BACK", reply = "Beneath, ya? Tan'jani be warrior and thief both, mon, and he sleep fine.", fx = { align = { honor = 1 } } },
        { text = "The humans must notice.", next = "wood_notice" },
      },
    },
    wood_notice = {
      lines = {
        { id = "wn_default", text = "Dey notice, mon! They sing loud while they work, so I know where they are, and they post a lookout who falls asleep after lunch. It be the easiest hunt in the glades." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    neza = {
      big = true,
      lines = {
        { id = "ne_default", text = "Heh, Neza say dat 'cause Neza never hit nothin' up close. Arrows be fine for rabbits, but when ya want a thing to know who killed it, ya look it in de eye and stick it." },
      },
      choices = {
        { text = "Up close is the warrior's way.", next = "BACK", reply = "Ya, de warrior's way, mon! Neza can keep her rabbits.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Neza's right. Kill from far and stay alive.", next = "BACK", reply = "Hah, Neza pay you to say dat, mon? Tan'jani not believe it.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    after = {
      lines = {
        { id = "af_default", text = "Now you got spears, so now you learn to stick 'em, mon. Come back when you ready, and bring that look in your eyes." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    xhome = {
      lines = {
        { id = "xh_default", text = "Every day, mon. De Echo Isles got sea and sun and good fish, and dis place got river and fog and cultists, but de Warchief say go east, so Tan'jani go east." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { affinity = 1 } } },
    },
    xloggers = {
      big = true,
      lines = {
        { id = "xl_default", text = "No, mon, dey just choppin' wood, and I just takin' it. Nobody get stuck who don't come runnin' at me with an axe, and ya can tell dem dat from Tan'jani." },
      },
      choices = {
        { text = "Leave them be, or I'll stop you myself.", next = "BACK", reply = "Stop Tan'jani? Ha, you can try, mon, but de loggers be very slow.", fx = { align = { light = 1 }, affinity = -1 } },
        { text = "Take the wood, then. Just leave the loggers.", next = "BACK", reply = "Ya, that be the plan, mon. Tan'jani never touch a logger who stay put.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Darkspear, born on de islands, throwin' spears since before I could walk proper. Dat's all ya need to know, mon." } },
    advice = { { id = "tp_ad", text = "Aim for de middle, mon. The head be a fine target, but the middle be bigger." } },
    brotherhood_horse = { { id = "tp_bh", text = "Humans on horses! A horse be a big target, mon, so dey not as scary as dey think." } },
    voljin = { { id = "tp_voljin", text = "Vol'jin be da leader of da Darkspear, and he be a smart one, mon. He keep us alive when nobody else would." } },
    darkspear = { { id = "tp_darkspear", text = "Da Darkspear be proud, and we stand with da Horde because da Warchief saved us. I be throwin' spears for him until I die, and maybe after." } },
    thrall = { { id = "tp_thrall", text = "Thrall be da Warchief, and he be good to da trolls. Dat's all I need to know, mon." } },
    echo_isles = { { id = "tp_echo_isles", text = "Da Echo Isles be our home, mon, and one day we take dem back. Until den, I throw spears here." } },
    _none = { { id = "tp_none", text = "Don't know, don't care, mon. Ask Krom'rosh, he like answerin' questions." } },
  },
}

P:NPC {
  key = "rg_kreza", id = TODO_NPC("Kreza Darkthorn"), name = "Kreza Darkthorn",
  bible = "bibles/riverglades.md", role = "questgiver", tier = "quest",
  communities = { "rogmar" }, temper = { "steady" }, values = { "stern" },
  notices = { "kit", "class" },

  impression = {
    first = "A puzzle interests Kreza far more than any person does.",
    third = "{name} met Kreza Darkthorn, who keeps the forge at Rog'mar and can make a key from almost anything.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You're back, and the fire's still hot. Come stand by it; I don't offer that to many." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back at the forge? I've iron on the fire and no patience to spare, so out with it." },
    { id = "g_default", text = "Mind the sparks. What do you need?" },
    { id = "g_back", when = { metBefore = true }, text = "Back, are you? The fire's still hot, so talk." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Look at that armor. Whatever hit you didn't like you much, so put it on the bench and let me see what's left." },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "You're a fighter, so you'll be back here every week with dented plate. I'll start heating the iron now." },
  },

  start = "hello",
  nodes = {
    x8_tan = {
      lines = {
        { id = "x8_tan_1", text = "He says that to my face when he wants something sharpened before supper. His spears come back bent because he throws them at rocks for practice, which is foolish, but his arm is good, so I keep making them and he keeps bending them." },
      },
      choices = {
        { text = "Would sturdier spears not serve him better?", next = "x8_tan2" },
        { text = "A good arm deserves a good point.", next = "BACK", reply = "It does, and Neza's arm gets the best points I make, bent or not." },
        { text = "Leave the troll to his rocks. Ask you something else.", next = "BACK" },
      },
    },
    x8_tan2 = {
      lines = {
        { id = "x8_tan2_1", text = "Sturdier is heavier, and heavier flies short, and short is what Neza would call a stick with ideas. There's a balance in it, and finding the balance is the part of the work I like, so I suppose I should thank him for bending them." },
      },
      choices = {
        { text = "Thank him, then. He'd be insufferable.", next = "BACK", reply = "He would. I'll keep quiet and keep forging." },
      },
    },
    x8_cult = {
      lines = {
        { id = "x8_cult_1", text = "One dagger, taken off a cultist the grunts brought down near the river. The blade's ordinary, but the hilt is wrapped in a wire that's warm to the touch even when the forge is cold, and I've no idea what metal it is, which annoys me more than anything has in years." },
        { id = "x8_cult_2", when = { profession = "Blacksmithing" }, text = "One dagger, off a cultist by the river, and you'll want to see this as a smith: the hilt is wrapped in a wire that's warm even when the forge is cold. I can't name the metal, and that annoys me more than anything has in years." },
      },
      choices = {
        { text = "Could it be some kind of enchantment?", next = "x8_cult2" },
        { text = "A puzzle you can't solve. That must sting.", next = "BACK", reply = "It does. A smith who can't name a metal sleeps badly." },
      },
    },
    x8_cult2 = {
      lines = {
        { id = "x8_cult2_1", text = "Maybe, though I'm no shaman to say so. I've buried it in a box of sand at the back of the forge until someone who knows more comes through, because whatever's in that wire, I don't want it near the grunts' blades." },
      },
      choices = {
        { text = "Keep it buried. Some things shouldn't be studied.", next = "BACK", reply = "That's not my way, but in this case I'll grant it.", fx = { align = { light = 1 } } },
        { text = "Study it. Knowing the enemy's craft is power.", next = "BACK", reply = "My thinking too. Bring me any more you find.", fx = { align = { light = -1 } } },
      },
    },

    -- Deeds pass: Mugg's death, heard from Krom'rosh.
    dd_mugg = {
      lines = { { id = "dm_default", text = "The same as before, I'd wager. Ogres don't forge well; somebody in those caves does it for them, and that smells of the Twilight. With Mugg gone the cult has lost its biggest fist, but it still has its smiths, and the smiths are what I'd go after." } },
      choices = {
        { text = "Then I'll find this smith.", next = "BACK", reply = "Good. Bring me their hammer when you do, because I want to know whose work I've been fighting." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_mugg", when = { questDone = TODO_QUEST("Eye of Mugg") },
          text = "Krom'rosh hasn't stopped telling the grunts about the ogre's eye you brought back from Krol'dok. With Mugg dead, his ogres will be fighting over his armor, and I'd like a look at whatever they leave behind." },
        { id = "h_default", key = true,
          text = "Kreza Darkthorn. I keep this forge burning for Rog'mar, so if it's bent, broken or needs a better edge, it comes to me." },
        { id = "h_mould", when = { questActive = TODO_QUEST("Krol'dok Moulding") },
          text = "What's that you've got? A mould for a key, and from Krol'dok, by the look of it, so it must be important to somebody." },
        { id = "h_key", when = { questActive = TODO_QUEST("Key Ingredients") },
          text = "Thick leather and iron bars, remember, and as many as I asked for. I'll keep the coals hot until you're back." },
        { id = "h_key_done", tags = { "news" }, key = true, when = { questRecent = { TODO_QUEST("Key Ingredients"), days = 3 } },
          text = "The key held its shape, and that mould was worse than it looked. Mind you don't lose it in some ogre's cookpot." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "A tauren. Your people work hide better than anyone, so if you've thick leather to spare, I won't say no." },
        { id = "h_orc", when = { race = "Orc" },
          text = "An orc who looks after an axe, I hope. I've seen grunts here who'd hand me a blade more rust than steel." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "A mage. If you're thinking of warming my forge with a spell, don't; I've had a mage melt a good anvil before." },
        { id = "h_shamcl", when = { class = "SHAMAN" }, text = "A shaman. Fire is the forge's spirit, they say, so ask it to burn even today, and I'll thank you." },
      },
      again = {
        { id = "h_again", text = "The iron's cooling while we talk." },
        { id = "h_again2", text = "Talk while I work; my hands don't need my ears." },
      },
      choices = {
        { text = "Mugg's dead. Who's arming his ogres now?", next = "dd_mugg", when = { questDone = TODO_QUEST("Eye of Mugg") } },
        { text = "What can you make from that mould?", next = "mould",
          when = { any = { { questActive = TODO_QUEST("Krol'dok Moulding") }, { questActive = TODO_QUEST("Key Ingredients") }, { questDone = TODO_QUEST("Key Ingredients") } } } },
        { text = "Somebody's making armor for those ogres.", next = "forgemaster" },
        { text = "Working a forge out here can't be easy.", next = "forge" },
        { text = "Will this key really open Krol'dok?", next = "key_after", when = { questDone = TODO_QUEST("Key Ingredients") } },
        { text = "I've worked a forge myself.", next = "xsmith", when = { profession = { name = "Blacksmithing", min = 1 } } },
        { text = "What's the worst blade a grunt's ever handed you?", next = "w9_worst" },
        { text = "Tan'jani says your spearheads are the best in the camp.", next = "x8_tan" },
        { text = "Have you studied any of the cultists' weapons?", next = "x8_cult" },
        { text = "Keep the fire hot, Kreza.", next = "END" },
      },
    },

    w9_worst = {
      lines = { { id = "w9_worst_d", text = "An axe that had been used as a shovel, a tent peg and, by the smell, a cooking spit, all in one season. The grunt wanted it sharpened by morning, and I told him I could sharpen it or I could bury it, and he'd have to choose." } },
      choices = {
        { text = "Which did he choose?", next = "w9_worst2" },
        { text = "Grunts have to make do out here.", next = "BACK", reply = "Making do is one thing. Making a cooking spit of an axe is another." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    w9_worst2 = {
      lines = { { id = "w9_worst2_d", text = "He chose sharpen, and I did it, and it held for a week, which is about what that iron deserved. Then he came back and asked for a new one, and now he cleans it every night, because I watch him, and he knows it." } },
      choices = {
        { text = "Lesson learned.", next = "BACK", reply = "For him, yes. There's always another grunt." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    mould = {
      lines = {
        { id = "mo_default", text = "A key, if the mould holds, though it's crude and worn and was never made with care. Ogres pour metal the way they do everything, which is all at once and too much of it." },
      },
      choices = {
        { text = "What do you need for it?", next = "mould_need" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    mould_need = {
      lines = {
        { id = "mn_default", text = "Thick leather for the binding and a good deal of iron, since I'd rather make it twice too strong than snap it in the lock. Bring it to me, and I'll have the coals ready." },
      },
      choices = {
        { text = "We could just break the door.", next = "mould_break" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    mould_break = {
      big = true,
      lines = {
        { id = "mb_default", text = "You could try, and the whole stronghold would hear you knocking. A key lets you in quiet, and quiet is how you come back out again." },
      },
      choices = {
        { text = "Quiet is smart. We'll use the key.", next = "BACK", reply = "Good. Quiet keeps you alive, and the key keeps the door from screaming.", fx = { align = { honor = -1 }, affinity = 1 } },
        { text = "Let them hear us coming. Fear is a weapon too.", next = "BACK", reply = "Fear is a weapon, yes, but so is a locked door. Make your choice, and don't blame me after.", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    forgemaster = {
      lines = {
        { id = "fm_default", text = "A Dark Iron dwarf works a forge for the cultists out in the hills, and I've seen his work on dead ogres. It's good, I'll grant him that, and I'd like to see him melted down with it." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "twilights_hammer" } } } },
    },
    forge = {
      lines = {
        { id = "fo_default", text = "Iron comes in by cart when it comes, so I make do with what the grunts drag back from the field. Half of what's on that rack used to belong to the Hammer, and it fights better for us than it ever did for them." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    key_after = {
      lines = {
        { id = "ka_default", text = "It'll open the lock the mould was made for, and nothing else. Where that lock is in those caves, you'll have to find out yourself." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    xsmith = {
      big = true,
      lines = {
        { id = "xs_default", text = "You know iron doesn't lie. Make it in a hurry and it breaks in a hurry, and that's true of a lot more than iron." },
      },
      choices = {
        { text = "Good work takes time. No shortcuts.", next = "BACK", reply = "A blade that outlives you, that's what. Come back in three days, and not one sooner.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "In war, fast and good enough wins.", next = "BACK", reply = "Fast and good enough breaks at the wrong moment, every time. I'll not make it for you.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I've kept forges burning for the Horde since before Orgrimmar had walls. This one's smaller, and wetter, but it'll do." } },
    advice = { { id = "tp_ad", text = "Oil your blade after every fight in the glades. The damp here eats steel faster than ogres do." } },
    krol_dok = { { id = "tp_kd", text = "Ogre work, all of it, crude but heavy. If you're going in, take a shield, because nothing they make is subtle." } },
    thrall = { { id = "tp_thrall", text = "The Warchief built Orgrimmar out of the desert, and I forged steel for its walls. He's a good leader, and he pays his smiths on time." } },
    blackrock = { { id = "tp_blackrock", text = "The Blackrock smiths were the best in the old Horde, and I learned from one of them. He was a brute, but he knew his steel." } },
    dark_iron = { { id = "tp_dark_iron", text = "The Dark Irons forge with fire from the mountain's heart, and their steel is better than mine. I'd give a lot to see one of their forges, from a safe distance." } },
    second_war = { { id = "tp_second_war", text = "I kept forges burning in the old war, and I've kept them burning since. Steel doesn't care whose war it is." } },
    _none = { { id = "tp_none", text = "If I can't hammer it, I don't know it. Ask somebody else." } },
  },
}
