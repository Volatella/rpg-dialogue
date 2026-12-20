-- Razor Hill: the barracks on Durotar's crossroads. Voice: bibles/durotar.md
local P = RPGDialogueAPI:Pack("rpgd.durotar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "garthok", id = TODO_NPC("Gar'Thok"), name = "Gar'Thok",
  bible = "bibles/durotar.md", role = "soldier", tier = "major",
  communities = { "razor_hill" }, temper = { "terse" }, values = { "dutiful", "loyal" },
  race = "Orc", likesTone = "blunt",
  prejudice = { class = "WARLOCK", amount = 12, why = "Remembers the old Horde's warlocks burning the clans to the bone; he holds Razor Hill against that kind of rot." },
  notices = { "kit", "greenness", "lock_shards", "lock_armor" },
  impression = {
    first = "He holds Razor Hill as if all of Durotar depended on it.",
    third = "{name} met Gar'Thok, the terse commander of Razor Hill, who holds Durotar's crossroads for the Horde.",
  },

  greetings = {
    { id = "g_overheard", when = { overheard = "ex_garthok_orgnil" }, text = "You heard Orgnil and me. Kul Tiras or the Burning Blade, Razor Hill will need strong arms either way, so keep yours ready." },
    { id = "g_barracks", text = "Speak quickly, {class}. Razor Hill has work, and an orc proves himself with his axe, not his mouth." },
    { id = "g_back", when = { metBefore = true }, text = "Report, grunt, and keep it short." },
    { id = "g_away", when = { away = 14 }, text = "Razor Hill kept its watch without you for {away}, as the Horde always does. Now you're back, so make yourself useful." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You left here a recruit and came back looking like a warrior of the Horde. Good, because I have harder work for you now, and harder blood to spill." },
    { id = "g_word_intimidated", when = { word = "intimidated" }, text = "Word is you put the fear into somebody around here without spilling blood. Durotar respects that, and so do I." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The grunts tell me you've been doing work for Razor Hill, and doing it properly. Keep that up and you'll have a name here." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "A warlock in Razor Hill. My grunts have orders to watch you, and I'll be watching closest." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "Gul'dan's warlocks sold our people to demons once. Do your work for the Horde, but don't ask me to like you." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You've done honest work for Razor Hill, and I've counted every bit of it. I still don't trust what you carry, but I'll trust you a little." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Your gear is falling off you, so fix it. A grunt who can't hold his armor together can't hold a line." },
    { id = "n_green", cat = "greenness", when = { maxLevel = 6 },
      text = "Out of the valley and already at my door. Good, but don't think that makes you a veteran." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 20 } },
      text = "How many shards are rattling in that bag, warlock, twenty or more? Tell me they all came off the Burning Blade at Skull Rock, because I count those the way I count smuggled steel." },
    { id = "n_lock_armor", cat = "lock_armor", when = { class = "WARLOCK", aura = { 687, 696, 706, 1086, 11733, 11734, 11735 } },
      text = "You've put on the demon's skin, I see, the same dark ward the warlocks wore when they marched with the Horde in the Second War. I was a grunt then, and I learned to stand downwind of anyone wearing it." },
  },

  start = "hello",
  nodes = {
    xcl_rfc = {
      big = true,
      lines = { { id = "xcl_rfc_default", text = "Then report it properly, and I'll send it on to Orgrimmar under Razor Hill's seal. The Burning Blade we fight at Skull Rock and the cultists under the city are the same rot, and Nazgrel taught me that rot left in the cellar always reaches the roof. You've cut some of it out, and Durotar is safer tonight for it." } },
      choices = {
        { text = "I did my duty, commander. That's all a grunt needs.", next = "BACK", reply = "And you did it well, grunt, which is more than I can say for half the reports I get. The seal goes on it tonight.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I went down for the fight, commander, not the orders.", next = "BACK", reply = "An honest answer, and I'll take honest over polished any day. Next time, though, bring the orders back with the blood.", fx = { align = { order = -1 } } },
        { text = "Skull Rock might connect to the chasm.", next = "xcl_rfc2" },
      },
    },
    xcl_rfc2 = {
      lines = { { id = "xcl_rfc2_default", text = "Not by any tunnel my scouts have found, though they've looked. The cultists come and go between them by the roads like anyone else, hooded and quiet, which means someone in the city lets them pass, and I'd like to know who." } },
      choices = { { text = "I'll keep my eyes open on the road, commander.", next = "BACK" } },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "I'll take anyone's report if it's accurate. The Silver Hand guarded the camps my people were penned in, and I swore I'd never take an order from that glow again. I won't have to, since you take orders from me, and that's how it stays." } },
      choices = {
        { text = "I take your orders, commander. For the Horde.", next = "BACK", reply = "Good. It's the only answer that keeps you in my barracks. Lok'tar, paladin.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I follow the Light first, commander, then your orders.", next = "BACK", reply = "Then make sure the Light points the same way I do, because if it ever doesn't, we'll have words. Dismissed.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "At the barracks door when the patrols come back, and nowhere else, because a priest who wanders off to pray is a priest I can't use. The Kul Tirans hit hard and fast, so be there when my grunts come in, and you'll have my respect." } },
      choices = {
        { text = "I'll be at the barracks door, Commander, every time.", next = "BACK", reply = "Do that, and my respect is yours, and the grunts' too. They remember the face that stitched them up.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll heal where I'm needed, not where I'm posted.", next = "BACK", reply = "Wherever you're needed is the barracks door, priest, and I'm the one who decides that. Be there.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "On the walls at Tiragarde Keep, where the humans think stone will save them. Burn their banners and their supply carts, and leave the peasants on the road alone, because the Warchief wants Durotar held, not salted." },
      },
      choices = {
        { text = "Soldiers and supplies only. The peasants I'll leave be.", next = "BACK", reply = "The Warchief wills it, and so do I. Burn the barracks, break the cannons, and let the farmers go home and tell their lords what Razor Hill can do.", fx = { align = { honor = 1 } } },
        { text = "Fire doesn't choose sides on the road. Neither will I.", next = "BACK", reply = "Every peasant you burn, you answer for, because Thrall won't have Durotar salted. Choose your fire carefully, mage.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I'll give orders to anyone who keeps Durotar safe, but I'll watch you the way I watch the coast. The Burning Blade are crawling through the hills, so if you're really Horde, prove it on them first, and quickly." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I'll give orders to anyone who keeps Durotar safe, but I'll watch that thing at your heel the way I watch the coast. The Burning Blade are crawling through the hills, so if you're really Horde, set your {pet} on them first, and quickly." },
      },
      choices = {
        { text = "Point me at the Blade. I'll prove it there.", next = "BACK", reply = "Skull Rock, then, and don't come back until the Blade's thinner. Do that, and I'll stop watching you so closely.", fx = { align = { order = 1 } } },
        { text = "I serve the Horde my way, not by proving myself.", next = "BACK", reply = "Your way is fine, as long as I see it working. Until then, I'll keep watching.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "I trust grunts, walls and reports, and the spirits have never sent me a report. But my scouts say the earth went quiet before the last quilboar raid, so if you hear it go quiet again, you tell me first." } },
      choices = {
        { text = "I'll report what the spirits tell me, Commander, like any grunt would.", next = "BACK", reply = "Good, that's all I ask of anyone, spirit-talker or not. Tell me first, and I'll have the wall ready.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The spirits take no orders, and neither does their shaman.", next = "BACK", reply = "Hmph. I'll take whatever the shaman offers and be glad of it. Just don't let the spirits make my grunts wait.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "We take what it gives and we don't complain, because it's ours and nobody gave it to us. The Warchief named it for his father, and every orc here would bleed into that red dirt before he let it go." } },
      choices = {
        { text = "A land won by blood must be held by blood.", next = "BACK", reply = "You remember the camps, I see. Hold it, and the red dirt will hold you.", fx = { align = { honor = 1 } } },
        { text = "A land is held by tending it, not bleeding on it.", next = "BACK", reply = "Tending's for farmers, and we'll get to it once the Kul Tirans are gone. Until then, we bleed for it.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xorig_spear = {
      lines = { { id = "xsp_default", text = "One of the spears keeping the Kolkar honest on the south road. Your village and my hill hold the same coast between us, and I've never once had to send a grunt to cover a gap in your watch. What do your people need most from Razor Hill?" } },
      choices = {
        { text = "Steel, Commander. Good spearheads are hard to come by.", next = "BACK", fx = { affinity = 1 } },
        { text = "Nothing, Commander. Sen'jin holds its own.", next = "BACK", fx = { trait = { brave = 1 } } },
      },
    },
    hu_view = {
      lines = {
        { id = "hum_v_default", text = "I make them the enemy on my coast. Proudmoore's fleet came to Durotar to finish what the camps started, and the Kul Tirans he left behind still sit in Tiragarde Keep as if this were their land." },
        { id = "hum_v_undead", when = { race = "Scourge" },
          text = "You were one of them, so I'll ask you plainly: would the Kul Tirans in Tiragarde Keep shoot you on sight? Good, because they shoot my grunts on sight, and it's the only thing I'll ever have in common with them." },
      },
      choices = {
        { text = "Lady Proudmoore says her father acted alone.", next = "hu_stance" },
        { text = "I want to clear Tiragarde Keep myself.", next = "BACK", reply = "Then talk to me about the Betrayers when you're ready, and bring a shield. The Kul Tirans fight like men with nowhere left to run, which is what they are.", fx = { learn = { "theramore" } } },
        { text = "I'd like to talk about something else, Commander.", next = "BACK" },
      },
    },
    hu_stance = {
      lines = {
        { id = "hum_s_default", text = "She may be telling the truth, and the Warchief believes her. But her father's men are on my beach with her father's banner, and I'll keep killing them until she calls them home herself." },
      },
      choices = {
        { text = "The Warchief trusts her. That's enough for me, Commander.", next = "BACK", reply = "It's enough for me too, while I'm on duty. Off duty, I sharpen my axe and think about the Admiral.", fx = { align = { order = 1 }, opinion = { humans = "distrust" } } },
        { text = "A human's word means nothing. Kill them all.", next = "BACK", reply = "Kill the ones on my beach, and leave the rest to the Warchief. I don't run a war band, grunt, I run a garrison.", fx = { align = { order = -1 }, opinion = { humans = "hate" } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_alt_kin", tags = { "news" }, when = { alt = { kin = true } },
          text = "You have the look of {alt}, the {altclass} who helped drive the humans out of Tiragarde Keep. If that's your blood, then Razor Hill already knows what your family is worth." },
        { id = "h_alt_higher", tags = { "news" }, when = { alt = { higher = true } },
          text = "{alt} has gone on to fight in places I only read about in Nazgrel's reports, and I'll admit I'm proud of it. Do half as well and I'll be satisfied." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin at Razor Hill. Nazgrel taught me to judge a soldier by his reports, not his glow, so report, and we'll see what you are." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Good, a priest, because my grunts come back from Tiragarde with Kul Tiran arrows in them, and I've no use for a grunt who can't stand." },
        { id = "h_default", key = true,
          text = "Gar'Thok, commander of Razor Hill. I served under Nazgrel before this, and before that I wore chains in the camps. Now I hold Durotar's crossroads for the Warchief, and I hold them well." },
        { id = "h_cl_rfc", tags = { "news" }, when = { cleared = "Ragefire Chasm", faction = "Horde" }, text = "My runners tell me you went down into Ragefire Chasm and came back up, and that pleases me, because the Warchief's city should have nothing beneath it that doesn't answer to him." },
        { id = "h_betrayers", tags = { "news" }, when = { questActive = TODO_QUEST("Vanquish the Betrayers") },
          text = "Kul Tirans hold a keep on our coast. They call it a garrison and I call it a knife at our throat, so pull it out." },
        { id = "h_orders", when = { questActive = TODO_QUEST("The Admiral's Orders") },
          text = "Get these Kul Tiran orders to Orgrimmar, and quickly; they were taken off their own officers." },
        { id = "h_encroach", when = { questActive = TODO_QUEST("Encroachment") },
          text = "Quilboar out of the Barrens are pushing into Durotar. Push harder than they do." },
        { id = "h_wreckage", when = { questActive = TODO_QUEST("From The Wreckage....") },
          text = "There's a wreck on the coast with things worth salvaging. Get there before the sea or the Kul Tirans do." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID" }, text = "A tauren druid in Razor Hill. You're a long way from Mulgore's grass and Durotar won't feed you half so kindly, but the Horde's glad of you for all that." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "The Warchief brought your craft back to us, shaman, so I'll expect you on the line when the Kul Tirans come, and not off somewhere talking to rocks." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "A mage, posted to Razor Hill. Nazgrel never had much use for spellcasters, but I've seen what fire does to a Kul Tiran shield wall." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "I'll be plain, since that's my way. I know what you are, and the last orcs who called demons nearly burned our people down to the bone." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "I'll be blunter than usual. Gul'dan's kind cost my clan its best warriors, and you walk in wearing his stink, so state your business." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You've served this town well, and I know it. Speak, but keep it short." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Kul Tiras", min = 30 } }, text = "The Kul Tiras marines at Tiragarde Keep are short of men, my scouts tell me, and I know who to thank for it. Keep pressing them, and they'll be sailing home before winter." },
      },
      choices = {
        { text = "Durotar is harsh land for a people to settle.", next = "gt_land" },
        { text = "What do you make of humans, Commander?", next = "hu_view" },
        { text = "Where does Razor Hill need a priest most, Commander?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "The spirits could help guard Razor Hill, Commander.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "How do you endure this land, Commander?", next = "druid_q", when = { class = "DRUID" } },
        { text = "Razor Hill doesn't look like much.", next = "why" },
        { text = "Have you ever faced the night elves, Commander?", next = "hyjal" },
        { text = "Put me on the wall, commander.", next = "warrior", when = { class = "WARRIOR" } },
        { text = "I can scout Tiragarde Keep without being seen.", next = "rogue", when = { class = "ROGUE" } },
        { text = "I track well. Where do you need eyes?", next = "hunter", when = { class = "HUNTER" } },
        { text = "I see Darkspear standing your watch too.", next = "troll", when = { race = "Troll" } },
        { text = "Where could a mage be useful to Razor Hill?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Will you still give orders to someone like me, Commander?", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Will you take a Forsaken paladin's report, commander?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Ragefire Chasm is cleared, commander.", next = "xcl_rfc", when = { cleared = "Ragefire Chasm", faction = "Horde" } },
        { text = "I hold the Sen'jin gate, Commander. We share a coast.", next = "xorig_spear", when = { origin = "troll_senjin_spear" } },
        { text = "Lok'tar, commander.", next = "END", fx = { affinity = 1, standing = { razor_hill = 1 } } },
      },
      again = {
        { id = "h_again", text = "Make it a report, not a story. Deeds speak louder here." },
        { id = "h_again2", text = "The next runner from Sen'jin is due, and you have until he arrives." },
      },
    },
    gt_land = {
      lines = {
        { id = "gtl_default", narr = "He scoops up a handful of red dirt and lets it run through his fingers.", text = "Rock, scorpids, and the sea, and nobody else wanted it. The Warchief named it Durotar, for his father, and said a land this hard would keep us hard: no soft valleys to make us lazy, no rich fields to make our neighbours jealous." },
      },
      choices = {
        { text = "Was Thrall right?", next = "gt_la_right" },
        { text = "What grows here, then?", next = "gt_la_grow" },
        { text = "A people should earn their land, not take it.", next = "gt_la_earn", fx = { align = { honor = 1 } } },
        { text = "The Horde should take the greener lands by force.", next = "gt_la_take", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    gt_la_right = {
      lines = {
        { id = "gtlr_default", text = "He usually is, curse him. My grunts grumble about the heat every summer, and every summer they grow tougher. The young ones born here have never known a camp or a cage. They only know this red earth, and they love it." },
      },
      choices = {
        { text = "That's worth a lot.", next = "BACK", reply = "It's worth everything. Now get back to work.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    gt_la_grow = {
      lines = {
        { id = "gtlg_default", text = "Not much without sweat. Some grain in the valleys, cactus apples, and whatever the trolls coax out of the Echo Isles. We trade with the tauren for the rest. Hunger is a good teacher, if you survive the lessons." },
      },
      choices = {
        { text = "Hard lessons.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    gt_la_earn = {
      lines = {
        { id = "gtle_default", narr = "He grunts in approval.", text = "Aye. We took enough land that wasn't ours in the old days, and look where it got us. Pens and chains. This land we built with our own hands. Nobody will ever say we stole it." },
      },
      choices = {
        { text = "That's something to be proud of.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    gt_la_take = {
      lines = {
        { id = "gtlt_default", text = "The old Horde would have agreed with you, and we all know how that ended. The Warchief says we fight to defend, not to conquer. Until he says otherwise, Razor Hill holds what it has." },
      },
      choices = {
        { text = "Understood.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    warrior = {
      big = true,
      lines = {
        { id = "wa_default", text = "The wall has grunts enough, and what I'm short of is grunts who'll march out to Tiragarde and back without being told twice. Nazgrel taught me that a fort whose grunts never leave it is only waiting to be besieged." },
        { id = "wa_grunt", when = { origin = "orc_razor_hill_grunt" },
          text = "You already stood a watch on that wall, so you know every stone of it. Now I want you beyond it, where the Kul Tirans are." },
      },
      choices = {
        { text = "Then I'll march, and I'll hit them head on.", next = "BACK", reply = "Head on suits the Kul Tirans just fine, because they don't expect it. March, grunt, and show them Razor Hill's teeth.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "I'll march, but I'll pick my own fights out there.", next = "BACK", reply = "Pick them well, then, and come back alive to tell me about it. I've buried enough grunts who picked the wrong ones.", fx = { align = { honor = -1 } } },
        { text = "Who was Nazgrel to you?", next = "warrior_nazgrel" },
      },
    },
    hyjal = {
      lines = {
        { id = "hy_default", text = "I've stood beside them, which is rarer. I held a line at the foot of Mount Hyjal with Thrall's Horde while the demons came down the mountain, and there were Sentinels on the ridge above us, putting arrows into the same demons I was cutting." },
        { id = "hy_troll", when = { race = "Troll" },
          text = "Beside them, once, and your Darkspear were there too. We held a line at the foot of Mount Hyjal while the demons came down the mountain, with Sentinels on the ridge above us shooting the same demons we were cutting." },
      },
      choices = {
        { text = "What were they like as allies?", next = "hyjal_allies" },
        { text = "And now they kill our woodcutters.", next = "hyjal_now" },
        { text = "Can we turn to something else, Commander?", next = "BACK" },
      },
    },
    hyjal_allies = {
      lines = {
        { id = "ha_default", text = "Cold, and they didn't pretend otherwise. Their priestess kept her word to Thrall for as long as the demons lived, and when Archimonde fell she sent us out of her forest, and a truce made for one war is only good for that war." },
      },
      choices = {
        { text = "A truce kept is honor enough. They owe us nothing.", next = "BACK", reply = "Thrall sees it the same way. They kept their word, and an orc can respect that in an enemy.", fx = { align = { honor = 1 }, opinion = { night_elves = "respect" } } },
        { text = "We bled on their mountain. They owe us timber for it.", next = "BACK", reply = "Plenty of my grunts say the same, and I don't stop them. But blood sold by the barrel isn't a warrior's, it's a merchant's, so don't say it in my barracks too loudly.", fx = { align = { honor = -1 }, opinion = { night_elves = "distrust" } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hyjal_now = {
      lines = {
        { id = "hn_default", text = "I'd hang any Sentinel I caught at it. But I watched them stand against the Legion when they could have run, so nobody calls them cowards in my barracks, and that includes you." },
      },
      choices = {
        { text = "Respect them and fight them. Both can be honest.", next = "BACK", reply = "Now you sound like a grunt worth keeping. Respect the arrow and kill the archer, and come home to tell me about it.", fx = { align = { light = 1 } } },
        { text = "An enemy is an enemy. I'll spare none of them.", next = "BACK", reply = "Then spare none, but leave the boasting for the fire. I've seen what happens to grunts who think the elves are easy.", fx = { align = { light = -1 }, opinion = { night_elves = "hate" } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    warrior_nazgrel = {
      lines = { { id = "wn_default", text = "My commander, and a hard one. He made me stand watch for a week after I left my post to chase a raider, and he was right to, because the raider was bait. Don't chase bait, warrior." } },
      choices = { { text = "I won't, commander.", next = "BACK", fx = { affinity = 1 } } },
    },
    rogue = {
      lines = { { id = "ro_default", text = "Without being seen is what every scout says before the Kul Tirans hang him from their tower. Bring me a count of their sentries and the hour they change, and then I'll believe you." } },
      choices = {
        { text = "You'll have it, and no one will know I was there.", next = "BACK", reply = "I'll believe you when I see the count. Bring it, and I'll stop calling you a scout who talks.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "I'll bring the count. Maybe a few of their throats too.", next = "BACK", reply = "The count first, and the throats if you've time. Don't get greedy and get yourself hanged.", fx = { align = { order = -1 } } },
      },
    },
    hunter = {
      lines = { { id = "hu_default", text = "On the Barrens border, where the quilboar keep pushing in from the west. Track their raiding parties back to where they camp, and I'll know where to put my grunts." } },
      choices = { { text = "I'll find their camps.", next = "BACK", fx = { affinity = 2, standing = { razor_hill = 1 } } } },
    },
    troll = {
      lines = { { id = "tr_default", text = "Better than my orcs at night, which I'll deny if you repeat it. The Darkspear hold Sen'jin and I hold Razor Hill, and between us the coast stays ours." } },
      choices = { { text = "Your secret's safe, commander.", next = "BACK", fx = { affinity = 2 } } },
    },
    keep_op = {
      lines = { { id = "ko_default", text = "There's a Kul Tiran keep on my coast full of marines who never heard of any peace, and the Warchief tells me to hold Razor Hill and not march on Theramore over it. Report, {class}: if Tiragarde were yours to decide, what would you do?" } },
      choices = {
        { text = "Burn Tiragarde to the sand, and Theramore after it.", next = "ko_war", fx = { affinity = 1, align = { order = -1 }, opinion = { peace = "against", theramore = "war" } } },
        { text = "Clear the keep, but leave Theramore to Lady Proudmoore.", next = "ko_hold", fx = { affinity = 2, align = { order = 1 }, opinion = { peace = "for", tiragarde = "strike" } } },
        { text = "Hold the walls. One raid could start the whole war again.", next = "ko_wait", fx = { trait = { cautious = 1 }, opinion = { peace = "for" } } },
        { text = "The humans kept me in a camp. I'd see them all gone.", next = "ko_camps", when = { race = "Orc" }, fx = { opinion = { humans = "hate" } } },
        { text = "That's for the Warchief to say, commander.", next = "BACK" },
      },
    },
    ko_war = {
      lines = { { id = "kow_default", text = "Half my grunts say so at the fire, and it's why they're grunts and not commanders. Theramore has walls and ships and Lady Proudmoore, and Razor Hill has me." } },
      choices = { { text = "I had something else on my mind, commander.", next = "BACK" } },
    },
    ko_hold = {
      lines = { { id = "koh_default", text = "Good report. The marines at Tiragarde are Admiral Proudmoore's leftovers, not Theramore's, and I'll pull them out one at a time without the Warchief losing any sleep over it." } },
      choices = { { text = "I'd like to talk about something else, commander.", next = "BACK" } },
    },
    ko_wait = {
      lines = { { id = "kowt_default", text = "Nazgrel would have liked you. Still, a wall that never sends anyone out gets climbed sooner or later, so don't sit on it too long." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    ko_camps = {
      lines = { { id = "koc_default", text = "So would half of Razor Hill, and I don't blame them. But the Warchief was in those camps longer than any of us, and if he can keep his axe sheathed, so can you." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    why = {
      lines = { { id = "w_default", text = "Roads to Orgrimmar, to Sen'jin and to the Barrens all run through here. Hold Razor Hill and you hold Durotar, and lose it and the Horde bleeds for it." } },
      choices = {
        { text = "Then we won't lose it.", next = "BACK", reply = "No, we won't, not while I'm in command. Lok'tar, {class}.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "A good ambush on those roads would do more than any wall.", next = "BACK", reply = "An ambush would help, and I've thought about it. Bring me a plan, and I'll hear it.", fx = { align = { honor = -1 } } },
        { text = "And the Kul Tirans? Will the Warchief's peace hold here?", next = "keep_op" },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "Hm. That's well said, and I don't hear it often out here. I'll take it, and then we'll both get back to work." },
        { id = "s2", text = "Razor Hill gets little thanks from Orgrimmar and less from those passing through, so I'll remember that you gave some." },
      },
      fail = {
        { id = "f1", text = "I've reports to write and Kolkar on the border, and no time to be flattered. Say what you came to say." },
        { id = "f2", text = "Words like that belong in throne rooms and not in barracks. If you want my good opinion, bring me a quilboar's head." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha. You've nerve to talk that way in my barracks, and nerve is what I'm short of in this garrison. Keep it, because you'll need it past the gate." },
        { id = "s2", text = "That's the first thing anyone's said all day that wasn't a complaint or a report. You've a quick tongue, {class}, and I don't mind it." },
      },
      fail = {
        { id = "f1", text = "I don't have the patience for jesters. Take your wit out to the road and try it on the Razormane." },
        { id = "f2", text = "Insult me again and you'll be mucking out the wolf pens until dark. I command this post, and you'll speak like you know it." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "You've made your point, and I'm not fool enough to argue with it. I'd sooner have that temper pointed at the Kolkar than at me." },
        { id = "s2", text = "I've led grunts into worse than you, but not much worse, I'll grant. Very well, I'm listening." },
      },
      fail = {
        { id = "f1", text = "I've held this hill against quilboar, centaur and Kul Tiras marines, so one loud {class} doesn't trouble me." },
        { id = "f2", text = "Threaten an officer of the Horde again and you'll do it from the stockade. Now stand down." },
      },
    },
  },
  confides = {
    { id = "cnf_1", text = "The Kul Tiran commander at Tiragarde Keep keeps his orders locked in a chest at the top of the keep, and the stair to it is guarded by only two men at night." },
    { id = "cnf_2", text = "Skull Rock has a back entrance on the north side, half hidden by a rockfall, that the Burning Blade use when they don't want the Orgrimmar gate guards to see them." },
    { id = "cnf_3", text = "The harpies of Drygulch Ravine are weakest at noon, when the heat keeps them on their nests and off the wing." },
  },
  blurts = {
    { id = "bl1", text = "The Burning Blade have a nest in Skull Rock, right outside Orgrimmar's gate, and the guards there pretend not to see it." },
    { id = "bl2", text = "Lieutenant Benedict commands what's left of Kul Tiras at Tiragarde Keep, and he keeps his orders locked in a chest at the top of the keep." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "You do the work in front of you and don't make speeches about it, and Razor Hill could use more like that, {class}." },
      { id = "rg_2", when = { fondness = "earned" }, text = "Your name's been in my reports more than once, and always for the right reasons. I read every report, so that counts for something." },
      { id = "rg_3", when = { fondness = "town" }, text = "The grunts on the wall speak well of you, and they don't speak well of anybody. That's enough for me." },
      { id = "rg_al", when = { alignment = { axis = "order", min = 30 } }, text = "You follow orders and you finish what you're given, and that's the whole of soldiering. Too many young ones think discipline is for peons." },
    },
    confide = {
      { id = "cf_1", text = "Razor Hill has fewer grunts than it looks, because Orgrimmar keeps pulling them north for the gate and the Barrens. If Tiragarde ever marched in force, I'd hold the wall with cooks and peons." },
      { id = "cf_2", text = "I asked the Warchief for this post because nobody else wanted it. A quiet town on a hard coast suits me better than the halls of Orgrimmar ever would." },
    },
    trust = {
      { id = "tr_1", text = "Trust Orgnil Soulscar, because he says what he sees and nothing else. Trust the trolls of Sen'jin too, since they've more reason than us to hate the Kul Tirans." },
      { id = "tr_2", text = "Don't trust anyone who comes up from Skull Rock with a story about where they've been. Honest orcs have no business in those caves." },
    },
    watchout = {
      { id = "wo_1", text = "Kul Tiran scouts slip out of Tiragarde at dusk and watch the road from the brush. Walk it in daylight, or walk it armed." },
      { id = "wo_2", text = "The harpies in Drygulch Ravine dive from the cliffs without warning, and they go for the eyes. Keep your head covered and your back to the rock." },
    },
    worries = {
      { id = "wy_1", text = "I worry about the day Kul Tiras sends more ships to Tiragarde Keep. I've got enough to hold the hill, not enough to hold Durotar." },
      { id = "wy_2", text = "The Burning Blade grows in the caves like rot in a beam, and every month I find another orc missing from the farms. I don't know if they're dead or recruited, and I don't know which is worse." },
    },
    hopes = {
      { id = "hp_1", text = "My wish is to see Tiragarde Keep empty and the Kul Tiran flag cut down. Then Razor Hill can be a town instead of a garrison." },
      { id = "hp_2", text = "I'd like one year where my reports are dull, {name}. Nothing burned, nobody missing, no cultists in the caves." },
    },
    favor = {
      { id = "fv_1", text = "Thin the Kul Tirans at Tiragarde Keep, and bring me word of what's in their orders. That's worth more to me than a hundred boar hides." },
      { id = "fv_2", text = "If you see a farmer on the road out alone after dark, walk them home. I can't post a grunt at every door." },
    },
    friendship = {
      { id = "fr_1", text = "Aye, you're a friend. I don't have many, and I'd rather have a few who show up than many who talk." },
      { id = "fr_2", when = { fondness = { best = "earned" } }, text = "You stood with Razor Hill when it needed you, and I don't forget the names on that list. Yours is near the top." },
    },
    never_told = {
      { id = "nt_1", text = "My first command in the Second War was a raid on a human village, and I didn't stop my grunts when I should have. Every report I sign carefully now is for that day." },
      { id = "nt_2", text = "I think the Warchief gave me Razor Hill to keep me away from the warlocks in Orgrimmar, because he knows I'd break one if he looked at me wrong. He's probably right to." },
    },
    grievance = {
      { id = "gv1", text = "You've wasted my time, and I don't have much of it to waste." },
      { id = "gv_prejud", when = { grudge = { worst = "prejudice" } }, text = "I saw the old warlocks burn the clans to the bone. You carry the same rot, and Razor Hill will not have it." },
      { id = "gv_enemy", when = { grudge = "enemy" }, text = "You're Alliance, inside Razor Hill. Tiragarde is just across the water, and I don't need another enemy inside my walls." },
      { id = "gv_values", when = { grudge = "values" }, text = "You fight for coin, and the Horde fights for its home. That's the difference between us." },
    },
    amends = {
      { id = "am1", text = "Fight for Razor Hill. Kill the Kul Tiras dogs at Tiragarde Keep, and I'll forget the rest." },
      { id = "am_prejud", when = { grudge = "prejudice" }, text = "Throw away the demons. Until you do, keep your distance from my barracks." },
    },
    spite = {
      { id = "sp1", text = "You're soft, and Durotar kills the soft ones first." },
      { id = "sp_prejud", when = { grudge = "prejudice" }, text = "I think you'd sell the Horde back to the Legion for a little more power. Your kind always do." },
    },
    _gated = {
      { id = "gt1", text = "That's not for your ears, not until you've done more for this post than talk." },
      { id = "gt2", text = "I don't discuss that with those I can't yet vouch for. Earn it, and ask me again." },
    },
    knows = {
      { id = "tp_knows", text = "Every report from Durotar crosses my table, so I know what's happening and where. Ask, and be quick about it." },
      { id = "tp_knows_warm", when = { disposition = { min = 65 } }, text = "You've done good work for Razor Hill, so you'll get more than a short answer from me, this once." },
      { id = "tp_knows_cold", when = { disposition = { max = 34 } }, text = "Ask your question, and then get out of my barracks." },
    },
    burning_blade = { { id = "tp_blade", text = "The Burning Blade are Orgnil Soulscar's business, and he's good at it. I give him whatever he asks for." } },
    thrall = { { id = "tp_thrall", fx = { learn = { "internment" } }, text = "The Warchief freed me from the camps with his own hands, and I've followed him ever since. Razor Hill is his, and I'll hold it for him the way he held the line for us." } },
    second_war = { { id = "tp_second_war", text = "I fought as a grunt in the Second War and sat as a prisoner after it. I learned more about holding ground in the camps than I ever did on a battlefield." } },
    darkspear = { { id = "tp_darkspear", text = "The trolls of Sen'jin are good fighters and better neighbours, and they never ask me for anything they wouldn't give back. I'd trust a Darkspear at my side before half the orcs in this town." } },
    centaur = { { id = "tp_centaur", text = "The Kolkar have been pushing in from the west, and Lar Prowltusk, the Darkspear scout near Sen'jin, watches them for me. If they come over the ridge in force, Razor Hill will meet them, and they won't like the meeting." } },
    theramore = { { id = "tp_theramore", text = "The humans' fortress is across the water to the south, and Lady Proudmoore keeps her soldiers on her side of it. That's the kind of peace I can respect, as long as it lasts." } },
    forsaken = {
      { id = "tp_forsaken", when = { race = "Scourge" }, text = "One of the Dark Lady's dead, are you? The Warchief says you're Horde, and that's good enough for me, so keep your hands clean in my town." },
      { id = "tp_forsaken2", text = "The Warchief brought the dead of Lordaeron into the Horde, and some of my grunts don't like it. I tell them what I tell anyone: keep your eyes open and your mouth shut." },
    },
    _none = { { id = "tp_none", text = "Not now. Ask Orgnil, or the innkeeper, and leave me to my reports." } },
  },
}

P:NPC {
  key = "orgnil", id = TODO_NPC("Orgnil Soulscar"), name = "Orgnil Soulscar",
  prejudice = { { class = "WARLOCK", amount = 10, why = "He hunts the Burning Blade, and every warlock is a cultist he hasn't caught yet." }, { origin = "orc_blade_defector", amount = 8, why = "He believes no one truly leaves the Blade." } },
  bible = "bibles/durotar.md", role = "soldier", tier = "quest",
  communities = { "razor_hill" }, temper = { "grim" }, values = { "lawful", "protective" },
  notices = { "class", "stealth" },
  impression = {
    first = "His patience in hunting the Burning Blade frightens me a little.",
    third = "{name} met Orgnil Soulscar of Razor Hill, a grim orc who hunts the Burning Blade wherever it hides.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "So the warlock returns, and I find I have stopped watching your hands. That is as close to friendship as I come, so value it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. I'm watching you, warlock, and I've not yet decided whether I'll need to hunt you. Speak carefully." },
    { id = "g_prej", when = { prejudiced = true }, text = "A warlock in Razor Hill. I'll be honest with you, because I'm honest with everyone I might have to kill: every Burning Blade cultist I ever buried started out telling me they could control it." },
    { id = "g_prej_over", when = { prejudiced = "overcome" }, text = "I've watched you a long while now, warlock, and you've given me nothing to hunt. Few of your kind manage that, and I'll say so to anyone who asks." },
    { id = "g_watch", text = "Young orcs and trolls train here, and traders rest here, and nothing gets into Razor Hill that I don't allow. Our people drank demon blood once; I won't let the Blade pour it for us again." },
    { id = "g_zelk_resolved", when = { class = "WARLOCK", thread = { id = "lock_zelk", state = "resolved" } }, text = "The warlock who doesn't kneel. I'm still watching you, mind, but these days I find I'm watching for the Blade behind you, and not in front." },
    { id = "g_zelk_soured", when = { class = "WARLOCK", thread = { id = "lock_zelk", state = "soured" } }, text = "Zelk's admirer, in daylight at least. Say what you've come to say and be on the road before the sun goes down." },
    { id = "g_bb_resolved", when = { thread = { id = "burning_blade", state = "resolved" } }, text = "Word came down from Orgrimmar that the Warchief has heard the whole tale of the Blade from you, from the valley caves to the Cleft of Shadow. Good; I'll keep watching the hills, and he can watch the smiling ones in his own city." },
    { id = "g_back", when = { metBefore = true }, text = "You've returned. Any word from the canyons, or any blood on your blade?" },
    { id = "g_away", when = { away = 14 }, text = "The Blade hasn't rested in the {away} you've been out there, so neither have I, and my back has the knots to prove it. Tell me what you saw." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "I'm told one of your stories didn't hold up in Razor Hill. The Blade lie for a living, and I've learned to listen hardest to the ones who smile." },
    { id = "g_word_persuaded", when = { word = "persuaded" }, text = "The grunts say you talked somebody round recently, which is a useful talent. Use it on the right people and you'll make a fine hunter of cultists." },
  },

  notice = {
    { id = "n_warlock", cat = "class", when = { class = "WARLOCK" },
      text = "I'll be watching you, the way I watch every one who smells like you, so don't take it personally; take it seriously." },
    { id = "n_rogue", cat = "stealth", when = { class = "ROGUE" },
      text = "You're light on your feet, and the Blade use people like you to carry their messages. Make sure you never carry one." },
  },

  start = "hello",
  nodes = {
    dd_gazzuz = {
      lines = {
        { id = "dd_gz_default", text = "Good, though the Blade will raise another like him, because there's always some fool who thinks a demon will make him strong. Neeru Fireblade will want to hear it from you himself, so tell him in Orgrimmar." },
      },
      choices = {
        { text = "Then I'll kill the next one too, and the one after.", next = "BACK", reply = "It's the only answer they understand, and I've been giving it for years. Welcome to the hunt.", fx = { align = { order = 1 } } },
        { text = "Killing the summoners won't end it. Something feeds them.", next = "BACK", reply = "Something does, and I mean to find out what, but until I do, a dead warlock is a warlock who isn't summoning. Keep your eyes open.", fx = { align = { order = -1 } } },
        { text = "Who is Neeru Fireblade to you?", next = "dd_gazzuz2" },
      },
    },
    dd_gazzuz2 = {
      lines = {
        { id = "dd_gz2_default", text = "He's the one who says he knows the Blade from the inside, and he gives me names I can't get anywhere else. I take the names and I watch the man, because a fire that warms you can still burn your hut down." },
      },
      choices = { { text = "I'll watch him too. Something else.", next = "BACK" } },
    },
    prej_orgnil = {
      big = true,
      lines = { { id = "prej_orgnil_default", text = "Until you give me cause to move it, there it stays. The Burning Blade are cutting through Skull Rock and the Valley of Trials, and half of them were respectable warlocks in Orgrimmar a year ago. The fel has a voice, and it is very patient." } },
      choices = {
        { text = "I've heard that voice and I refuse it, every day.", next = "BACK", reply = "Stronger than most, if it's true, and I'll keep watching to be sure. Refuse it long enough, and I'll trust you.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Your fear makes you blind. Power isn't the same as the Legion.", next = "BACK", reply = "Blind? I've seen too much to be blind, warlock. Prove me wrong, and I'll apologize.", fx = { align = { light = -1 }, affinity = -1 } },
        { text = "Then keep your hand there. I'll give you nothing to use it on.", next = "prej_orgnil_calm", fx = { affinity = 1 } },
        { text = "Did you know any of them before they turned?", next = "prej_orgnil_why" },
      },
    },
    prej_orgnil_why = {
      lines = { { id = "prej_orgnil_why_default", text = "My own brother-in-arms, Zelk, a good warlock who taught at the Cleft. He went south to hunt the Blade the way I do, and he came back wearing their sigil and calling me by my old camp number. I put him down myself at Skull Rock." } },
      choices = { { text = "I see. Let me answer you, then.", next = "prej_orgnil" }, { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    zelk_end = {
      big = true,
      lines = { { id = "zelk_end_default", key = true,
        text = "Then you've heard him called a scholar, and a fool, and a friend, and every one of those was true. So answer me the one question I never got to ask him, warlock: what makes you any different from Zelk?" } },
      again = { { id = "zelk_end_again", text = "You've answered me once. I'm still turning it over, and I've not decided yet if I believe you." } },
      choices = {
        { text = "I bind demons, Orgnil. I never kneel to them.", next = "zelk_kneel",
          fx = { thread = { id = "lock_zelk", state = "resolved" }, align = { order = 1 }, affinity = 1 },
          journal = { first = "I told Orgnil Soulscar I bind demons and never kneel to them. He took his hand off his axe.", third = "{name} told Orgnil Soulscar a warlock binds demons and never kneels." } },
        { text = "Zelk was a scholar, and you killed him for it.", next = "zelk_scholar",
          fx = { thread = { id = "lock_zelk", state = "soured" }, align = { order = -1 }, affinity = -2 },
          journal = { first = "I told Orgnil Soulscar he'd killed a scholar in Zelk. He told me to stay out of Razor Hill after dark.", third = "{name} told Orgnil Soulscar he had killed a scholar in Zelk." } },
        { text = "Let me think on it first.", next = "BACK" },
      },
    },
    zelk_kneel = {
      lines = { { id = "zelk_kneel_default",
        text = "Zelk said much the same at the start, but he said it to the Blade, and you've said it to me. I'll hold you to it, warlock, and I'll take my hand off my axe for now, which is more than I've done for anyone from the Cleft in years." } },
      choices = { { text = "Hold me to it, then.", next = "BACK" }, { text = "Farewell, Orgnil.", next = "END" } },
    },
    zelk_scholar = {
      lines = { { id = "zelk_scholar_default",
        text = "A scholar who wore their sigil and called me by my camp number. You'll forgive me if I don't mourn him the way you'd like. Keep out of Razor Hill after dark, warlock, because I'll not be the one who waits to find out how much you've studied." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" }, { text = "I'll go.", next = "END" } },
    },
    prej_orgnil_calm = {
      lines = { { id = "prej_orgnil_calm_default", text = "Hm. A warlock who doesn't argue. I've not met many of those, and none of them were Burning Blade, so perhaps there's hope for you yet." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    xcl_rfc = {
      big = true,
      lines = { { id = "xcl_rfc_default", text = "Some of them are, which is more than I've managed. The Searing Blade are the Burning Blade's young, raised in the dark beneath our feet to feed a demon there. I hunt them in the hills because I can reach them there, but the ones I really want are closer, and they smile at me in the street." } },
      choices = {
        { text = "Bring proof to the Warchief, and let him judge them.", next = "BACK", reply = "I will, when I have enough to hang them. The Warchief needs proof, and I'll bring him a pile of it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Kill them where they stand, Orgnil, inside the walls or not.", next = "BACK", reply = "Inside the walls is harder, but you're not wrong. When the time comes, I'll do it myself.", fx = { align = { order = -1 } } },
        { text = "Someone must be sending the cultists their orders.", next = "xcl_rfc2" },
      },
    },
    xcl_rfc2 = {
      lines = { { id = "xcl_rfc2_default", text = "Someone with a name the Horde respects, or they'd never move so freely. I've heard the Shadow Council whispered by cultists who were dying and past caring what they said, and the Council was meant to have died with Gul'dan. If it lives, then Ragefire was only the cellar of something much bigger." } },
      choices = { { text = "Then I'll keep listening for that name.", next = "BACK" } },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "I suspect everyone; it keeps me alive. The Burning Blade wear Horde colours and serve demons, and the Silver Hand once wore holy colours and kept orcs in cages. Colours tell me nothing. Deeds do, so go and do some." } },
      choices = {
        { text = "Then judge me by my deeds. I'll give you plenty.", next = "BACK", reply = "Good, that's what I want to hear. Deeds, paladin, and the more the better.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Suspect me all you like. I'll not beg for trust.", next = "BACK", reply = "Then don't beg, and I'll keep suspecting. Deeds will move me faster than words.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Patiently, the same way I do. They hide among us and smile, so you'll mend some of them without knowing it, but sooner or later one will ask you for a prayer you won't give, and then you'll know who to send to me." } },
      choices = {
        { text = "I'll heal anyone, and send you the ones who refuse mercy.", next = "BACK", reply = "Now there's a priest who understands the work. Heal them, and send me the liars.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'll find them myself and end them, same as you.", next = "BACK", reply = "Then we're of one mind, priest. Find them, and I'll help you end them.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "In Skull Rock to the north, and in the coven above the Valley of Trials, and in the Cleft of Shadow in Orgrimmar itself, if half of what I hear is true. They call up imps and worship the old masters, so when you find them, cut them down before they can open their mouths to chant." } },
      choices = {
        { text = "They'll get a clean death, and nothing more.", next = "BACK", reply = "Clean is enough, and it's more than they deserve. Strike fast, and leave their spirits to the ancestors.", fx = { align = { honor = 1 } } },
        { text = "Let them suffer, as our people suffered under the demons.", next = "BACK", reply = "I understand that, more than you know. But don't become what you're hunting, grunt.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "You can track anything that walks, and the imps they summon leave scorched earth wherever they stop. Follow the burn marks north toward Skull Rock and you'll find their summoners, and the summoners are the ones I want." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Keep your {pet} back when the summoners start to chant. I've seen a beast go mad from fel magic, and I've no wish to put a good one down." },
      },
      choices = {
        { text = "Fel magic is filth. I'll keep my beast well clear.", next = "BACK", reply = "A beast that smells fel goes mad, and I've had to put one down myself. Keep it clear, and let your arrows do the work.", fx = { align = { light = 1 } } },
        { text = "Fel power is still power. I'd learn its secrets if I could.", next = "BACK", reply = "Fel power is how the Blade began, before they took up the medallion. I'll be watching you, hunter.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Plenty of use, because the Blade's warlocks hide behind wards and summoned imps, and fire burns through both. Go to Skull Rock and do your work, and if you find any of their scrolls, bring them to me unburned." },
      },
      choices = {
        { text = "Unburned scrolls it is. You'll have every one.", next = "BACK", reply = "The scrolls tell me who else is in the cult, so bring every one, and don't let them burn.", fx = { align = { order = 1 } } },
        { text = "I'll burn what I please. The cult deserves no archive.", next = "BACK", reply = "The cult deserves fire, but I need the names. Bring me what you can, and burn the rest.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Maybe. Wherever the cultists work their rites the ground goes sour and the spirits flee it, and Master Gadrin of Sen'jin says a shaman feels that the way a hound smells blood. Walk the canyons near Skull Rock and tell me where the earth won't speak to you." } },
      choices = {
        { text = "I'll cleanse what they've fouled, and not only kill them.", next = "BACK", reply = "Gadrin would bless you for that, and so do I. Cleanse it, and the Blade loses more than its cultists.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The land can wait until every cultist is dead.", next = "BACK", reply = "The land has waited this long, and it'll wait longer. But don't forget it once the cult is gone.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "Slower than they'd like. Where they work their demon magic the scrub dies and the scorpids go mad, and I've seen the ground around their caves gone black." } },
      choices = {
        { text = "Even cultists can be turned back to the Horde.", next = "BACK", reply = "Some, if they're caught early. I've seen it happen once, and I'll hope for more.", fx = { align = { light = 1 } } },
        { text = "Root them out, every last one of them.", next = "BACK", reply = "Every last one, and I'll lead the way myself. Skull Rock will be empty by the time we're done.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xorig_bhunt = {
      lines = { { id = "xbh_default", text = "That much is plain, because I've found their cultists with their throats cut and nobody claiming the work. Whoever taught you to move that quietly taught you well, but tell me plainly, why does someone so young spend their nights hunting the Blade?" } },
      choices = {
        { text = "They'd drag us all back to the demons.", next = "BACK", fx = { affinity = 1, trait = { stern = 1 } } },
        { text = "Somebody has to, and nobody else would.", next = "BACK", fx = { trait = { brave = 1 } } },
      },
    },
    hu_view = {
      lines = {
        { id = "hum_v_default", text = "Less than you'd think, because I've spent my years hunting worse. A human jailer kept me in a pen, but the Burning Blade wants to hand my people back to the demons, and I know which of the two I lose sleep over." },
        { id = "hum_v_orc", when = { race = "Orc" },
          text = "You're young, so the camps are a story to you, and I'd keep them that way if I could. A human jailer kept me in a pen, but the Burning Blade wants us back in the demons' chains, and that's worse." },
      },
      choices = {
        { text = "So the humans aren't the real enemy?", next = "hu_stance" },
        { text = "Some say Theramore shelters Burning Blade agents.", next = "BACK", reply = "Some say a lot of things in the Razor Hill inn. I've never found a human among the cultists, and I've looked, so bring me proof or bring me nothing.", fx = { learn = { "burning_blade" } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hu_stance = {
      lines = {
        { id = "hum_s_default", text = "They're an enemy, and a real one, but they're the kind you can see coming over a hill. The rot I hunt sits at the next fire and calls you brother, and I'd rather face a Kul Tiran shield wall than one cultist I didn't spot." },
      },
      choices = {
        { text = "Then save your hate for the demons, not the humans.", next = "BACK", reply = "I've buried enough orcs to agree. The demons made us what we were, and they'll pay for it first.", fx = { align = { light = 1 }, opinion = { humans = "mixed" } } },
        { text = "There's hate enough for both. I'll spend it freely.", next = "BACK", reply = "Hate spent freely runs out at the worst moment, {class}. Spend it on the Blade first, and keep a little for the humans if you must.", fx = { align = { light = -1 }, opinion = { humans = "hate" } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_skullrock", tags = { "news" }, when = { questDone = TODO_QUEST("Skull Rock") },
          text = "Margoz sent word that you went into Skull Rock and came back with a string of Searing Collars. That's good work, and it means fewer cultists to hunt on my roads." },
        { id = "h_dd_gazzuz", tags = { "news" }, when = { killed = { name = "Gazz'uz" } },
          text = "Gazz'uz is dead, they tell me, and I'm told it was your blade that did it. I've wanted that warlock's skull since he first set foot in Skull Rock, but I'll settle for knowing he's rotting in it." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A {g:dead man|dead woman} with the Light in {g:his|her} hands. I hunt cultists who smile and hide what they serve, so forgive me for wanting a long look at you." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "The Burning Blade fear the light more than they fear axes, priest, and the shadow they don't fear at all, so I'm curious which you carry." },
        { id = "h_default", key = true,
          text = "I'm Orgnil Soulscar. The Burning Blade crawl through Durotar like lice in a pelt, and I find them, and I end them." },
        { id = "h_report", when = { questActive = TODO_QUEST("Report to Orgnil") },
          text = "So Gadrin sent you. Good; the old witch doctor has an eye for the useful ones." },
        { id = "h_cl_rfc", tags = { "news" }, when = { cleared = "Ragefire Chasm", faction = "Horde" }, text = "You went into Ragefire Chasm, under the Warchief's own city, and cut down the Searing Blade where they nested. Those are the ones I've wanted for years, because they don't hide in the hills like the rest." },
        { id = "h_storms", tags = { "news" }, when = { questActive = TODO_QUEST("Dark Storms") },
          text = "The cultists talk of storms, and not the kind that bring rain. Find out what they mean." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "A druid, good! The Burning Blade foul everything they touch, and you'll smell their fel stink around Skull Rock long before you see them." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Every warlock in the Burning Blade had shamans for grandfathers, and they traded the elements for fel fire, so I'll be watching your hands for a while." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "Hmph, a mage. At least your fire comes from the arcane and not the Legion, which already makes you cleaner than the cultists I hunt." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "The Burning Blade run when they see an axe coming, warrior, which is the one thing about them I like." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "The Burning Blade keep imps and worse at their heels, hunter, and someone who can track a beast can track those too." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Burning Blade", min = 30 } }, text = "The Burning Blade's cultists don't creep about Skull Rock as boldly as they did, and that's your doing. Each one you put down is one less traitor whispering to the Legion." },
      },
      choices = {
        { text = "What do you make of humans, Orgnil?", next = "hu_view" },
        { text = "Gazz'uz won't be summoning anything else, Orgnil.", next = "dd_gazzuz", when = { killed = { name = "Gazz'uz" } } },
        { text = "You keep one hand on your blade around me, Soulscar.", next = "prej_orgnil", when = { prejudiced = true } },
        { text = "How should a priest fight the Burning Blade, Orgnil?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "A shaman could find the Blade by the ground they've poisoned.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "The Burning Blade's magic must be poisoning Durotar.", next = "druid_q", when = { class = "DRUID" } },
        { text = "Where do the Blade hide?", next = "hide" },
        { text = "You watch me like I'm one of them, Orgnil.", next = "warlock", when = { class = "WARLOCK" } },
        { text = "I've walked Zelk's road from the Valley to the Cleft.", next = "zelk_end",
          when = { class = "WARLOCK", thread = { id = "lock_zelk", beat = "b2_orgnil", state = "unfolding" },
                   any = { { thread = { id = "lock_zelk", beat = "b3_ganrul" } }, { thread = { id = "lock_zelk", beat = "b3_neeru" } } } } },
        { text = "I could carry false messages to the Blade for you.", next = "rogue", when = { class = "ROGUE" } },
        { text = "Would a mage be any use against the Burning Blade?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Where do the Burning Blade hide, Orgnil?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Can a hunter track a demon, Orgnil?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "You seem to suspect me, Orgnil.", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "The cultists under Orgrimmar are dead, Orgnil.", next = "xcl_rfc", when = { cleared = "Ragefire Chasm", faction = "Horde" } },
        { text = "I've hunted the Blade in the caves myself, Orgnil.", next = "xorig_bhunt", when = { origin = "orc_blade_hunter" } },
        { text = "I'll hunt them with you.", next = "END", fx = { affinity = 2, learn = { "burning_blade" } } },
      },
      again = {
        { id = "h_again", text = "Speak low. The Blade have ears even in Razor Hill." },
      },
    },
    warlock = {
      big = true,
      lines = {
        { id = "wl_default", text = "I watch you because the last warlock I trusted carried a Blade medallion under his shirt for two years. Earn my trust in the caves, where I can see what your demon does when the cultists call to it." },
        { id = "wl_troll", when = { race = "Troll" },
          text = "A troll warlock is a stranger thing than an orc one, and the Blade would love to recruit the first of your people. They'll come to you sweetly, and when they do, you'll come straight to me." },
      },
      choices = {
        { text = "Fair. Watch me, then, and judge me by what I do.", next = "BACK", reply = "Closely. Show me how short you keep that leash, and I'll judge accordingly.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "I don't answer to you, lawman.", next = "BACK", reply = "You answer to the Horde, and I'm the Horde's eyes in Razor Hill. Don't forget that.", fx = { affinity = -2, align = { order = -1 } } },
      },
    },
    rogue = {
      lines = { { id = "ro_default", text = "Hm. That's a dangerous game, and it's exactly the one I've wanted someone to play. Not yet, though, because a messenger needs to be trusted by them first, and I won't send a youngster in to be found out." } },
      choices = { { text = "When I'm ready, then.", next = "BACK", fx = { affinity = 2, trait = { cautious = 1 } } } },
    },
    hide = {
      big = true,
      lines = {
        { id = "hd_default", text = "In caves in the canyons, and under rocks like scorpids. Sometimes they hide inside the walls of cities, smiling at you, and those are the ones I'd most like to meet." },
      },
      choices = { { text = "Then I'll watch the smiling ones too.", next = "BACK", fx = { affinity = 1, trait = { skeptical = 1 }, learn = { "burning_blade" } } } },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "I hear what the Blade whisper, and what the grunts whisper about the Blade. Ask about these, and I'll tell you what I've found." },
    },
    burning_blade = { { id = "tp_blade", text = "They're orcs who chose the demons twice. Once might be forgiven, but twice, never." } },
    thrall = { { id = "tp_thrall", text = "The Warchief carries the hope of every orc who's ever been free. That's a weight the Burning Blade would love to see him stumble under, and I mean to be standing at his back when they try." } },
    burning_legion = { { id = "tp_burning_legion", text = "The demons wanted us for their weapon, and some fools still want to be one. I'll see every cultist in Durotar ash before they get their wish." } },
    dark_portal = { { id = "tp_dark_portal", text = "The Dark Portal brought us here from a dying world, and what came through with us was worse than any human army. Some of those things are still waiting, and some orcs are still listening." } },
    scourge = { { id = "tp_scourge", text = "The dead in the north are someone else's war, for now. I've enough living traitors to keep me busy, but I keep an eye on the other one." } },
    _none = { { id = "tp_none", text = "I hunt the Blade, and nothing else is my concern. Let the young ones chase the rest." } },
  },
}

P:NPC {
  key = "grosk", id = TODO_NPC("Innkeeper Grosk"), name = "Innkeeper Grosk",
  gender = "male",
  bible = "bibles/durotar.md", role = "innkeeper", tier = "service",
  communities = { "razor_hill" }, temper = { "dry" }, values = { "practical" },
  notices = { "weary", "drink", "lock_shadow" },
  impression = {
    first = "He is as dry as Durotar, but he does check the blankets.",
    third = "{name} rested at Innkeeper Grosk's inn in Razor Hill, the safest bed in a land of rocks and scorpids.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Sit and eat, friend. I saved you the warm seat by the fire." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Sit and eat. Pay first." },
    { id = "g_inn", text = "Sit and eat. Razor Hill is safe enough to sleep in, which is more than you can say for most of Durotar. Leave your boots by the door, though, because the last grunt's boots made the kodo weep." },
    { id = "g_home", when = { homeInn = { "Razor Hill" } }, text = "Your bed's where you left it, and it's scorpid-free; I checked." },
    { id = "g_away", when = { away = 14 }, text = "Back after {away}, are you? Your bed's still here, and I've shaken the scorpids out of it at least once." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Somebody came through here grumbling about you, and they drank a good deal while they did it. Whatever you said to them, keep it outside my door." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Folk say you've been doing good work around Razor Hill, and that's worth a free mug. Only the one, mind." },
    { id = "g_fl", when = { flirt = true, chance = 0.4, ["not"] = { npcFlagBefore = "grosk_fl_no" } }, text = "Sit down. You're the best thing that's come in off the rocks all day, which isn't much of a compliment in Durotar, but it's the best one I've got." },
    { id = "g_fl_yes", when = { flirt = true, chance = 0.5, npcFlagBefore = "grosk_fl_yes" }, text = "Welcome in, and I shook your blanket out twice for scorpids this time. Don't read anything into that, though you're welcome to." },
    { id = "g_fl_no", when = { flirt = true, chance = 0.3, npcFlagBefore = "grosk_fl_no" }, text = "Bed and ale and nothing else, I remember. I've kept my mouth shut about the rest, which is harder than it looks." },
  },

  notice = {
    { id = "n_weary", cat = "weary", place = "before", when = { resSick = true },
      text = "You look like the spirit healer sent you back with a list of complaints. Sit down before you fall down." },
    { id = "n_drunk", cat = "drink", when = { drunk = { min = 2 } },
      text = "That's enough for now. The grunts don't carry drunks home; they leave them for the scorpids." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The lanterns in my common room just dropped low and green, and I'll bet a barrel it's you. Sit by the hearth where the light's strongest, warlock, because I'll not have my regulars drinking in the dark." },
  },

  start = "hello",
  nodes = {
    dd_tiragarde = {
      lines = {
        { id = "dd_tir_default", text = "Like a warlord, and from what the patrols say, it's your doing. When the grunts came back from Tiragarde short of men, that whole barracks sat in silence and I couldn't sell a drop. Now they come in loud, and loud means coin." },
        { id = "dd_tir_benedict", when = { killed = { name = "Benedict" } }, text = "Benedict's head is the reason. The grunts have been loud ever since you came back from Tiragarde, and loud grunts drink, which suits me better than any medal." },
      },
      choices = {
        { text = "They built a fort on our coast. They earned every arrow.", next = "BACK", reply = "The barracks sees it that way too, and I won't argue with paying customers. Durotar was empty rock when we came, and it's ours now.", fx = { align = { light = -1 } } },
        { text = "Some of them were only sailors. I take no joy in it.", next = "BACK", reply = "Softer than the grunts, but I don't hold it against you. I've buried enough of my own to know a dead sailor leaves someone waiting too.", fx = { align = { light = 1 } } },
        { text = "Let's speak of something else, Grosk.", next = "BACK" },
      },
    },
    fl = {
      lines = { { id = "fl_default", text = "Rarely. I save it, because Durotar doesn't give a man much to smile about. Then you walk in with the red dust on your boots, and I find I've spent a whole day's ration of it on you." } },
      choices = {
        { text = "Razor Hill is safe because of good folk.", next = "BACK", reply = "It is. Gar'Thok sees to it.", fx = { align = { order = 1 } } },
        { text = "Razor Hill's only safe because nobody bothers with it.", next = "BACK", reply = "Go somewhere more exciting.", fx = { align = { order = -1 } } },
        { text = "Then I'll come by often and use them all up.", next = "fl_yes", fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "grosk_fl_yes" }, clear = { "grosk_fl_no" } } } },
        { text = "Is that an orc's idea of sweet talk?", next = "fl_sweet" },
        { text = "In the camps, nobody had time for this, Grosk.", next = "fl_camps", when = { race = "Orc" } },
        { text = "Kind of you, Grosk. Just the bed tonight, though.", next = "BACK", fx = { trait = { reserved = 1 }, npcFlag = { set = { "grosk_fl_no" }, clear = { "grosk_fl_yes" } } }, reply = "Just the bed, then. I'll put the smile back under the counter where I keep it." },
        { text = "Save it for the scorpids, Grosk.", next = "BACK", fx = { trait = { stern = 1 }, npcFlag = { set = { "grosk_fl_no", "grosk_fl_rebuff" }, clear = { "grosk_fl_yes" } } }, reply = "Ha! The scorpids never appreciated it either. Your bed's upstairs, and I checked it twice." },
      },
    },
    fl_sweet = {
      lines = { { id = "fls_default", text = "It's the only kind we've got, and it's more than most orcs manage before their third ale. You're lucky I said anything at all, since my father courted my mother by dragging a boar's head to her tent, and she married him for it." } },
      choices = {
        { text = "A boar's head? I'll settle for an ale.", next = "fl_yes", fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "grosk_fl_yes" }, clear = { "grosk_fl_no" } } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    fl_camps = {
      lines = { { id = "flc_default", text = "No, we didn't, and plenty of us walked out of those gates knowing nothing but how to fight and how to work. The Warchief gave us our freedom, so I'm spending a little of it to tell you you've a fine, fierce look about you, and I'll stop there before I make a fool of myself." } },
      choices = {
        { text = "Don't stop, Grosk. You're doing fine.", next = "fl_yes", fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "grosk_fl_yes" }, clear = { "grosk_fl_no" } } } },
        { text = "Keep your freedom for the ale, Grosk.", next = "BACK", fx = { trait = { reserved = 1 }, npcFlag = { set = { "grosk_fl_no" }, clear = { "grosk_fl_yes" } } }, reply = "Ha. The ale never complains about how I spend my evenings." },
      },
    },
    fl_yes = {
      lines = { { id = "fly_default", text = "Then sit where I can see you, and I'll pretend to be busy with the mugs. It's not a boar's head, but it's the best Razor Hill has to offer, and I'm offering it." } },
      choices = {
        { text = "I'll take it, Grosk.", next = "BACK", reply = "Good. Don't tell the grunts on the wall, or I'll never hear the end of it." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "The old ones mind. They saw that light on the Silver Hand's knights at the camps and they don't forget. The young ones only stare. Pay for your bed, keep the glow down after dark, and nobody will start anything in my inn." } },
      choices = {
        { text = "I'll keep it down. They've reason to remember.", next = "BACK", reply = "They'll thank you for it in their own way, probably with a grunt. Pay for the bed, and sleep well.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll not hide what I am for anyone's comfort.", next = "BACK", reply = "Then don't, but don't expect them to like it. I'll keep the peace, and you keep the bed.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Plenty, mostly scorpid stings and quilboar cuts they're too proud to mention. I keep a corner by the fire for the worst of them, so if you see someone shaking in it, they're yours and not mine." } },
      choices = {
        { text = "Then the corner by the fire is mine to keep.", next = "BACK", reply = "It's yours, and they'll be grateful even if they grumble. Keep it warm.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "They should ask for help. I won't chase them.", next = "BACK", reply = "Proud fools, every one of them, but they're our fools. I'll keep chasing, then.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = {
        { id = "xwarcl_default", key = true, text = "A Kul Tiran from Tiragarde Keep with a loaded musket. The Razormane quilboar come a close second, though at least I can smell them coming. Gar'Thok sends warriors against both." },
        { id = "xwarcl_default_more", once = true, when = { heardLine = "grosk.xwarcl_default" },
          text = "I'd take a dozen quilboar over one of those Kul Tiran riflemen. I've patched enough holes in the shutters to know what a musket can do." },
      },
      choices = {
        { text = "I'll take the fight to Tiragarde Keep, Grosk.", next = "BACK", reply = "Then bring back their muskets if you can. The grunts love showing them off.", fx = { align = { honor = 1 } } },
        { text = "I'll fight whoever pays best, Kul Tiran or quilboar.", next = "BACK", reply = "Whoever pays best is usually Gar'Thok, so you'll be busy. Come back hungry.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Boar ribs, mostly, and scorpid tails when they've been clever enough to cut the sting out first. The best stew I ever made came from a crocolisk out of the Southfury, and the hunter who brought it lost two fingers getting it, so I named the stew after him." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Boar ribs, mostly, and scorpid tails when they've been clever enough to cut the sting out first. Your {pet} can have the bones. Every beast that comes through my door gets the bones, and I've never had one bite the hand that throws them." },
      },
      choices = {
        { text = "I'll bring you game, Grosk. Razor Hill should eat well.", next = "BACK", reply = "Good on you, grunt, and I'll make you a fine stew for it. Razor Hill thanks you.", fx = { align = { honor = 1 } } },
        { text = "My game goes to whoever pays the most.", next = "BACK", reply = "The inn eats boar ribs again, then. Suit yourself, but my stew will miss you.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Less than the grunts do, I'll say that, because rogues pay and leave quietly and the grunts sing. If one of you picks a pocket under my roof, though, I'll toss you to the scorpids myself." },
      },
      choices = {
        { text = "Your roof's safe. I don't rob honest Horde.", next = "BACK", reply = "Good, because I'd hate to feed you to the scorpids. Rest easy, and pay at dawn.", fx = { align = { honor = 1 } } },
        { text = "If they're careless with their purse, that's their lesson.", next = "BACK", reply = "And you'll be a lesson for the scorpids. My roof, my rules, rogue.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "A steady stream, since Razor Hill is the first roof between the Valley and Orgrimmar. Most of the ones who smell of sulphur are decent enough, though I count the blankets afterward, and I keep a bucket of water by the door for the imps." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "A steady stream, since Razor Hill is the first roof between the Valley and Orgrimmar, and I'll tell you now, yours is the third demon this week to sniff at my blankets. Most warlocks are decent enough, but I count the blankets afterward, and the water bucket's by the door." },
      },
      choices = {
        { text = "Fair rules. My little friend sleeps outside.", next = "BACK", reply = "Fair indeed. You're welcome here, and so is it, as long as it's outside. Sleep well.", fx = { align = { order = 1 } } },
        { text = "What's mine goes where I go, innkeeper.", next = "BACK", reply = "The bucket stays by the door, and you'll be paying for any scorch marks. Mind it.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Only the ones in the barrel, and those I can handle. The old grunts say the fire spirits like Durotar because it's half on fire already, and on summer nights I'm inclined to believe them." } },
      choices = {
        { text = "Every hearth deserves an offering, as the old ways teach.", next = "BACK", reply = "The old grunts always pour a little for them. I'll pour one with you, if you like.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The spirits can mind themselves, and you can mind the ale.", next = "BACK", reply = "Ha! The ale's minded, don't you worry about that, and the spirits have never once paid for a drink.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "Keep your boot. There's grass down by the coast and a little green up in Thunder Ridge. Around here even the fruit grows on cactus." } },
      choices = {
        { text = "Even a hard land deserves care.", next = "BACK", reply = "The trolls try, with their little gardens by the wall. But it'll take more than kindness to grow anything in this dirt.", fx = { align = { light = 1 } } },
        { text = "Kind land makes soft people. This one suits orcs.", next = "BACK", reply = "That's the way of it, and the land suits us well enough. Nobody ever came to Durotar for the soft grass.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Trolls from Sen'jin, mostly, on their way to Orgrimmar, and the odd Forsaken with a book under one arm. They're quiet guests, which I like, but one of them froze the ale barrel to keep it cool, and I still haven't decided whether to thank him." },
      },
      choices = {
        { text = "Your inn, your rules. My spells stay outside.", next = "BACK", reply = "That's all I ask, and the grunts will thank you for it. Sit, eat, and keep the frost to yourself.", fx = { align = { order = 1 } } },
        { text = "If your ale wants freezing, I'll freeze it.", next = "BACK", reply = "Ha! Maybe I'll let you, and see if the grunts complain. They'd drink it frozen if I served it in a block.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    voice_spoon = {
      rotating = true,
      lines = {
        { id = "voice_spoon_ask", narr = "Grosk tips the handle up. There is a neat row of cuts beneath it.",
          text = "See the cuts in the wood under the spoon? Each one marks a traveler who finished my pepper stew without reaching for water. How badly do you want your name up there?" },
      },
      choices = {
        { text = "Fill it to the brim. I want a cut you can see from Orgrimmar.", next = "BACK",
          reply = "I'll bring the deep bowl, then. If you start to see your ancestors, ask them how much pepper they use.",
          fx = { affinity = 1, trait = { brave = 1 }, npcFlag = { set = { "grosk_spoon", "grosk_spoon_dare" } } } },
        { text = "You said water. I'll have a jug of milk.", next = "BACK",
          reply = "That is exactly how the first cut got there. I was young and I thought I'd remember to change the rules.",
          fx = { affinity = 1, trait = { witty = 1 }, npcFlag = { set = { "grosk_spoon", "grosk_spoon_milk" } } } },
        { text = "I like my tongue. It's got me out of worse trouble than this.", next = "BACK",
          reply = "It just did it again. I'll get you a bowl from the pot I keep for my own supper.",
          fx = { trait = { cautious = 1 }, npcFlag = { set = { "grosk_spoon", "grosk_spoon_no" } } } },
        { text = "How closely do you watch a mage's fingers during supper?", next = "BACK", when = { class = "MAGE" },
          reply = "Quite closely, since I found a lump of ice the size of my fist in the last mage's bowl.",
          fx = { affinity = 1, trait = { witty = 1 }, npcFlag = { set = { "grosk_spoon", "grosk_spoon_frost" } } } },
        { text = "[Back]", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "voice_spoon_dare", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "grosk_spoon_dare" },
          text = "There you are. Another traveler wants the bowl you asked for, and I've told him he can wait until it cools." },
        { id = "voice_spoon_milk", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "grosk_spoon_milk" },
          text = "I charge for milk now. Every time I pour a cup I think of you with great affection." },
        { id = "voice_spoon_no", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "grosk_spoon_no" },
          text = "You can have a seat in the kitchen again. I've had enough of watching grown orcs weep over supper." },
        { id = "voice_spoon_frost", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "grosk_spoon_frost" },
          text = "I've had a request for your ice trick. Would it work on a whole cask of ale?" },
        { id = "h_dd_benedict", tags = { "news" }, when = { killed = { name = "Benedict" } },
          text = "The grunts came in last night drinking to Lieutenant Benedict's death, and your name kept coming up between rounds. I can't tell if that makes you a hero or the reason my ale ran dry, but in an inn it's the same thing." },
        { id = "h_dd_tiragarde", tags = { "news" }, when = { questDone = TODO_QUEST("Vanquish the Betrayers") },
          text = "Gar'Thok ate a whole meal at my table last night without growling at anyone once. The grunts say Tiragarde Keep is short a good many Kul Tirans, and that you're the one who made it so." },
        { id = "h_alt_kin", tags = { "news" }, when = { alt = { kin = true } },
          text = "Another one with your face slept here, {alt} by name, and left the bed tidier than any grunt ever has. If that's family, I'll expect the same from you." },
        { id = "h_alt_far", tags = { "news" }, when = { alt = { notKin = true } },
          text = "A {altrace} named {alt} stopped here out of the sun not long ago and complained about the scorpids the whole night through. You look like you've got complaints of your own, so sit and have them over an ale." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead paladin. I've a bed, ale and a roof against the sun, and I don't suppose you need any of them, but the rate's the same." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest at my inn. The beds are clean, and the ale isn't holy, but it'll do." },
        { id = "h_default", key = true,
          text = "I'm Grosk, the innkeeper. I've a bed, ale and a roof against the sun, which is more than any of us had in the camps, and everything outside is rocks and scorpids." },
        { id = "h_op_war", tags = { "news" }, when = { gossip = { topic = "peace", stance = "against" } },
          text = "Gar'Thok's grunts say you'd burn Tiragarde and Theramore with it. They've been buying rounds in your name all week, so sit, you might as well drink some of them." },
        { id = "h_op_hold", tags = { "news" }, when = { gossip = { topic = "tiragarde", stance = "strike" } },
          text = "Word from the barracks is the commander liked your report about the Kul Tirans. He doesn't like anybody's reports, so you'll want to remember the day." },
        { id = "h_op_jaina", tags = { "news" }, when = { gossip = { topic = "jaina", stance = "distrust" } },
          text = "I hear you don't trust the Proudmoore woman. Neither does anyone who drinks here, but say it outside, because Gar'Thok's under orders and he hates being reminded." },
        { id = "h_burden", when = { questActive = TODO_QUEST("A Peon's Burden") },
          text = "That bundle on your back is the one Ukor sends from the valley, and it is meant for me. Hand it over, because I have been waiting on it for days." },
        { id = "h_scorpid", when = { metBefore = true }, text = "I shook a scorpid out of the blankets this morning. They weren't yours, probably, but check anyway." },
        { id = "h_night", when = { timeOfDay = "night" }, text = "Hear the grunts on the wall, singing the old songs? They sing them badly, and I wouldn't change it for anything." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID" }, text = "A tauren druid! Mind your horns on the beam, and if you're looking for anything green out there, I'm sorry to say it's all rocks and scorpids." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman, is it? If you can talk the sky into raining on Durotar you'll be the first, and I'll want to hear how you did it." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "You crept in like a scorpid under a blanket, rogue. Kaplak the rogue trainer keeps his burrow under the floor, if you were looking for it." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "I'll rent you a bed, but whatever's with you sleeps outside. The last one set fire to the straw just to see what would happen." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "You've the look of a thirsty warrior. Sit, and I'll pour something before you tell me how many quilboar you killed today." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "Leave the beast by the door if it's muddy, hunter, and bring yourself in, because the scorpids aren't going anywhere." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "A mage. You'll want a bed that isn't on fire, I suppose, so keep your spells outside." },
      },
      again = {
        { id = "voice_spoon_again", text = "Pull your elbows in a little. That tray is hot enough to leave a mark." },
        { id = "h_again", text = "Something else? Ask, then, before the next caravan comes in thirsty." },
        { id = "h_again2", text = "The ale isn't going anywhere, and neither am I." },
      },
      choices = {
        { text = "Grosk, why is there a spoon nailed to the wall?", next = "voice_spoon",
          when = { ["not"] = { npcFlag = "grosk_spoon" } } },
        { text = "I hear the commander's been eating well, Grosk.", next = "dd_tiragarde", when = { questDone = TODO_QUEST("Vanquish the Betrayers") } },
        { text = "Do travellers ever come here needing more than a bed?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "I'd guess no spirits trouble your inn, Grosk.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "I'd give my left boot for a patch of grass. Any nearby?", next = "druid_q", when = { class = "DRUID" } },
        { text = "Rogues must cause trouble at your inn.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Whose face would you least like to see in that doorway?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "What do hunters bring you to cook, Grosk?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "I'd guess few folk of my sort stop at the inn.", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Do many mages stay at your inn, Grosk?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Do the grunts here mind a Forsaken paladin, Grosk?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Are you smiling at me, Grosk? I didn't know you could.", next = "fl", when = { flirt = true, ["not"] = { npcFlagBefore = "grosk_fl_rebuff" } } },
        { text = "Just a meal, thanks.", next = "END" },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "I pour drinks for grunts; I don't keep track of things. Ask Gar'Thok, he likes knowing everything." } },
    thrall = { { id = "tp_thrall", text = "The Warchief stayed at my inn once, before he had a city, and he paid. His grunts still owe me for last winter." } },
    darkspear = { { id = "tp_darkspear", text = "The trolls drink as hard as orcs and pay for it slower, but they're never mean drunks. I'll take a troll at the bar over a Kolkar at the gate any day." } },
    centaur = { { id = "tp_centaur", text = "The Kolkar want Durotar, and I'm not sure why, since it's nothing but rock and scorpids. Maybe they want the beds." } },
    ratchet = { { id = "tp_ratchet", text = "The goblins down in Ratchet sell my ale for twice what I charge, I hear. Good for them, as long as they keep buying." } },
  },
}

-- Forever's camping: the adventurer on the road near Razor Hill.
P:NPC {
  key = "brakk", id = TODO_NPC("Brakk"), name = "Brakk",
  bible = "bibles/durotar.md", role = "questgiver", tier = "quest",
  communities = { "razor_hill" }, temper = { "easygoing" }, values = { "generous", "curious" },
  notices = { "craft", "lock_steed" },
  impression = {
    first = "Walls, he says, are for people who have stopped walking.",
    third = "{name} met Brakk, a wandering orc who camps across Durotar and keeps a journal of every fire he has ever built.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Throm-ka, friend! Sit down, and I mean it this time, because the fire's been waiting for you and so have I." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Throm-ka. Sit if you like, or go if you'd rather. The road doesn't care, and today, neither do I." },
    { id = "g_fire", text = "Throm-ka. Sit, if you're not in a hurry. If you are, sit anyway; the road will keep." },
    { id = "g_back", when = { metBefore = true }, text = "Here again, are you? Sit down; the fire remembers you." },
  },

  notice = {
    { id = "n_cook", cat = "craft", when = { profession = "Cooking" },
      text = "A cook? Then you can build a real campfire, and everything else in a camp is built around one." },
    { id = "n_lock_steed", cat = "lock_steed", when = { class = "WARLOCK", aura = { 5784, 23161 } },
      text = "That horse is scorching the scrub everywhere it steps, and it's going in my journal tonight, right beside the one who rode it. I've seen worgs, wolves and kodos, but in the camps or out of them, I never saw anyone ride a demon." },
  },

  start = "hello",
  nodes = {
    dd_kultiras = {
      lines = {
        { id = "dd_kt_default", text = "More than I like to admit. The marines march the same way the camp guards did, and they shout the same orders, so when I see their banner I'm a slave again for a breath. Then I remember the keys are gone, and that some of them fell to people like you." },
      },
      choices = {
        { text = "Every one I put down is one less hand on a key.", next = "BACK", reply = "It feels that way, though I know it isn't quite true. Still, I'll write it down that way tonight, because I'd like to sleep.", fx = { align = { honor = -1 } } },
        { text = "They aren't the camp guards, Brakk. Those men are gone.", next = "BACK", reply = "You're right, and I know it with my head, if not with my gut. Thank you for saying it plainly; I'll try to remember it.", fx = { align = { honor = 1 } } },
        { text = "I'd like to talk about something else, Brakk.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "My report would say the Light used to come to Durotar's people only on the armour of their jailers, and now it walks the roads with a {g:dead man|dead woman} who fights for the Horde. I'd write that the world turns strange, and that I don't mind it as much as I thought." } },
      choices = {
        { text = "Write that I walk with the Horde. That's true.", next = "BACK", reply = "I'll write it, and gladly. The world does turn strange, and you're proof of it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Write what you like. I'll not be your story.", next = "BACK", reply = "A footnote at most, and an interesting one at that. I'll be kind in the telling.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "The fire, mostly, and the sky when it's clear, though I'd not call it praying where a shaman could hear. My journal's full of places I was glad to wake up in, and I suppose writing them down is the nearest I get to giving thanks." } },
      choices = {
        { text = "Giving thanks counts, Brakk, whatever you call it.", next = "BACK", reply = "That's kind of you to say, and maybe it does. The fire's never complained, anyway, and it's heard a lot of thanks from me.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Thanks are for the weak. The road owes us nothing.", next = "BACK", reply = "The road owes nothing, true, but I've found it gives anyway. You'll learn that someday, I think.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "That you walked Durotar with an axe on your back and the sun on your neck like the rest of us, and that something made you stop and talk to an old wanderer. That's the start of every good page, and the end depends on what you do once you leave this camp." } },
      choices = {
        { text = "Write that I fought for the Horde, Brakk.", next = "BACK", reply = "Done, and it's a fine line for a page. The Horde will remember it, even if I'm the only one who writes it.", fx = { align = { honor = 1 } } },
        { text = "Write that I fought for myself, and won.", next = "BACK", reply = "For yourself, and won? That's a page worth writing too. The road doesn't care why you fight.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Not a copper of it, but I got a good page out of the story, and that's worth more to a wanderer than silver. Durotar teaches a man to carry less and laugh at what he loses, so I don't hold it against your trade." },
      },
      choices = {
        { text = "I'd have given it back, myself. A wanderer needs his coin.", next = "BACK", reply = "That's kind of you, and I'll write it in my book. Most I tell that story to just laugh at me.", fx = { align = { honor = 1 } } },
        { text = "The thief earned it fairly. You should have watched your belt.", next = "BACK", reply = "Fairly enough, and I've laughed about it since. That was the dearest lesson I ever bought, and I still can't say I've learned it.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Every night in Durotar, when the wind comes off the sea and my flint won't strike. But I've noticed the mages who travel by spell never see much of the land, and a camp fire you work for is one you remember." },
      },
      choices = {
        { text = "Then I'll walk the road, and learn it properly.", next = "BACK", reply = "Good, you'll be glad of it. Walk from here to Sen'jin and back, and you'll know more of Durotar than most grunts ever will.", fx = { align = { order = 1 } } },
        { text = "I'd sooner be warm than wise.", next = "BACK", reply = "Ha! Honest, and I respect that. Sit closer to the fire, then, and I'll do the wandering for both of us.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "That it's never as empty as it looks, because there's always a raptor in the scrub or a quilboar behind the rock. The orcs call it barren, but I've filled three journals with what lives here." } },
      choices = {
        { text = "Then somebody should protect it, instead of just enduring it.", next = "BACK", reply = "Somebody should, and maybe you're the one. I just write it down, and leave the protecting to braver folk.", fx = { align = { light = 1 } } },
        { text = "Whatever lives here had better learn to fight.", next = "BACK", reply = "Everything here fights, every day, and that's what makes it worth writing about. Durotar breeds fighters.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "A few, out near Skull Rock, where the Burning Blade hide in the caves and whisper to whatever answers them. The Warchief has made it plain that your sort serves the Horde or answers to it, and I write that in my journal beside every one I meet, just so I remember." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "A few, out near Skull Rock, where the Burning Blade hide in the caves and whisper to whatever answers them. I'm writing your demon into my journal as we speak, how it stands and how it watches, because the Warchief made it plain that a warlock serves the Horde or answers to it." },
      },
      choices = {
        { text = "Write that I serve the Horde, Brakk.", next = "BACK", reply = "I'll write it, and gladly. The Warchief would want to hear it from me too.", fx = { align = { order = 1 } } },
        { text = "Write what you like. What I hold is my own.", next = "BACK", reply = "Your power, then, and I'll write that too. But the Warchief reads my journals, and he'll wonder.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_kultiras", when = { killed = { name = "Kul Tiras", min = 15 } },
          text = "I hear you've been fighting the Kul Tirans down at Tiragarde. I wrote about it last night, though my hand shook a little, because the last time I saw that many human soldiers, they were the ones holding the keys." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin walking Durotar. My journal will want to hear about you, because I've never written anything like you before." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest on the road. Sit by the fire, then, and tell me what you pray to out here, because I've always wondered what holy folk say when there's nobody listening." },
        { id = "h_default", key = true,
          text = "I'm Brakk. I walk Durotar and camp wherever I stop, because I spent too many years behind human fences to stay inside walls now. My journal says more about it than I do." },
        { id = "h_journal", tags = { "news" }, when = { questActive = TODO_QUEST("The Adventurer") },
          text = "My journal! I thought the scorpids had it. Every camp I've ever made is written in there, so you have my thanks." },
        { id = "h_outdoors", when = { questActive = TODO_QUEST("The Great Outdoors") },
          text = "Rest by the fire until your bones stop arguing with you. You'll know when." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID" }, text = "A tauren druid, out walking Durotar the same as me. I write down everything I see, and I'd be glad to hear whatever you notice that I've missed." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "Ha, a rogue! I wrote about one in my journal once, though I never saw her face, only my purse leaving my belt." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "A mage on the road! You'll be warm at night, at least, and I'd trade half my journal for a fire that lit itself." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "You've the look of a warrior who'd make a good page in my journal, all scars and stories." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "Sit by my fire, then. But tell whatever's in your shadow to keep to the dark side of it." },
      },
      choices = {
        { text = "You were in the camps, Brakk. Does Tiragarde bring it back?", next = "dd_kultiras", when = { killed = { name = "Kul Tiras", min = 15 } } },
        { text = "What do you pray to on the road, Brakk?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "What have you noticed about this land, Brakk?", next = "druid_q", when = { class = "DRUID" } },
        { text = "You seem to prefer sleeping out here.", next = "why" },
        { text = "My beast and I sleep rough too.", next = "hunter", when = { class = "HUNTER" } },
        { text = "A fire like this must draw the spirits.", next = "shaman", when = { class = "SHAMAN" } },
        { text = "I'd guess you never got your purse back.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Do you ever wish you could conjure your own fire?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "What would you write about me, Brakk?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Have you met many of my sort on the road, Brakk?", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "What would your journal say about me, Brakk?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Lok'tar, Brakk.", next = "END" },
      },
      again = {
        { id = "h_again", text = "Something else? There's no hurry at a campfire; that's the whole point of one." },
      },
    },
    hunter = {
      lines = {
        { id = "hu_default", text = "You know the best watchman in any camp has four legs and a nose. Mine was a raptor once, until it decided it liked the Barrens better than me, and I can't say I blame it." },
        { id = "hu_pet", when = { pet = { type = "Beast" } },
          text = "And this must be {pet}! Come sit by the fire, both of you, because the best watchman in any camp has four legs and a nose. Mine was a raptor once, until it decided it liked the Barrens better than me." },
      },
      choices = {
        { text = "Mine stays with me. We look after each other.", next = "BACK", fx = { affinity = 2 } },
        { text = "What happened to the raptor?", next = "hunter_raptor" },
      },
    },
    hunter_raptor = {
      lines = { { id = "hr_default", text = "I wrote it down in my journal, the day it left: it stood at the edge of the firelight and looked back once, and then it went. I like to think it found a pack of its own out there past the river." } },
      choices = { { text = "I hope it did.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } } },
    },
    shaman = {
      lines = { { id = "sh_default", text = "I never trained with the shamans, but fire's an element, isn't it? Some nights it talks louder than others, and on those nights I bank it down and listen. Maybe you could tell me what it says." } },
      choices = { { text = "It says it's glad of the company.", next = "BACK", fx = { affinity = 2 } } },
    },
    why = {
      lines = { { id = "w_default", text = "Walls are for people who've stopped walking, and I had my fill of walls in the camps. Out here, any traveler can share the fire, and a camp belongs to whoever sits at it." } },
      choices = { { text = "Then show me how you make a camp.", next = "BACK", fx = { affinity = 2, learn = { "camping" } } } },
    },
  },

  topics = {
    camping = { { id = "tp_camping", text = "Fire first, and then whatever your trade adds: a tent, a rack for fish, a pot. The more hands, the better the rest." } },
    centaur = { { id = "tp_centaur", text = "The Kolkar camp in the open like I do, but they don't put out their fires, and that's how you find them. It's also how they find you, so I put mine out." } },
    quilboar = { { id = "tp_quilboar", text = "The Razormane are thick down in the Barrens, and they don't like campfires that aren't theirs. If you camp south of the river, sleep light." } },
    thrall = { { id = "tp_thrall", text = "The Warchief understands the open road, because he walked a long way before he got here. I'd guess he misses it, some nights." } },
    everlook = { { id = "tp_everlook", text = "I walked to Everlook once, in Winterspring, and I learned that walls have their uses after all. Don't tell anyone in Razor Hill." } },
    _none = { { id = "tp_none", text = "I only know the road and the fire. Ask in Razor Hill." } },
  },
}
