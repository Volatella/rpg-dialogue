-- The Crossroads' traders and keepers not written elsewhere: Nargal Deatheye's weapons, Jahan
-- Hawkwing's leathers, Wrahk's cloth, Moorane Hearthgrain's bread, Reggifuz's stables (in Ratchet), Halga
-- Bloodeye, and Lizzarik, the goblin who sells blades off the road between here and Ratchet.
-- Voices: bibles/nargal.md, bibles/jahan.md, bibles/wrahk.md, bibles/moorane.md,
-- bibles/reggifuz.md, bibles/halga.md, bibles/lizzarik.md
local P = RPGDialogueAPI:Pack("rpgd.barrens")
local TODO_NPC = P.TODO_NPC

---------------------------------------------------------------------------
-- Nargal Deatheye: the Crossroads' weaponsmith. Sells what the caravans bring and judges
-- every buyer by their grip.
---------------------------------------------------------------------------
P:NPC {
  key = "nargal", id = TODO_NPC("Nargal Deatheye"), name = "Nargal Deatheye", title = "Weaponsmith",
  bible = "bibles/nargal.md", role = "vendor", tier = "service",
  communities = { "crossroads" }, temper = { "gruff" }, values = { "proud", "practical" },
  notices = { "kit", "class" },
  impression = {
    first = "He judges how you hold a blade before he names a price.",
    third = "{name} met Nargal Deatheye, the Crossroads' weaponsmith.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "You. Good. Pick this one up; I saved it for you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Pick it up. Feel the weight. Don't wave it." },
    { id = "g_default", text = "Looking for steel? Pick it up, feel the weight, and don't wave it near my face." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Either you broke what I sold you, or you liked it enough to want another." },
  },
  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "That weapon's been through a few fights it didn't win. I can't mend it, but I can sell you one that'll win the next." },
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "A rogue. You'll want the daggers on the left, and you'll want to keep your hands where I can see them while you choose." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Nargal Deatheye. I sell blades, axes and maces to anyone at the Crossroads who can pay, and I tell them which ones will get them killed, which is a service nobody thanks me for." },
        { id = "h_warrior", when = { class = "WARRIOR" }, text = "A warrior. Good, you'll know a real axe from a pretty one, which saves us both time." },
      },
      again = { { id = "h_again", text = "Out with it, then. I've customers, and an orc's time is worth steel." }, { id = "h_again2", text = "Keep your fingers off the edges, and I'll answer what I can." } },
      choices = {
        { text = "A good weapon honors its wielder.", next = "BACK", reply = "It does, and a poor wielder shames a good weapon. Hold it like you mean it.", fx = { align = { honor = 1 } } },
        { text = "Any weapon kills.", next = "BACK", reply = "Then use a rock.", fx = { align = { honor = -1 } } },
        { text = "Show me your weapons.", next = "BUSINESS" },
        { text = "Where do your weapons come from?", next = "source" },
        { text = "Which of these would get me killed?", next = "killed" },
        { text = "Go on, then, judge my grip.", next = "grip" },
        { text = "Who buys the most steel from you?", next = "buyers" },
        { text = "The centaur must keep you in business.", next = "kolkar" },
        { text = "Would you sell to anyone with coin?", next = "anyone" },
        { text = "My hands stay where you can see them, orc.", next = "rogue", when = { class = "ROGUE" } },
        { text = "I'll look elsewhere.", next = "END" },
      },
    },
    source = {
      lines = { { id = "s_default", text = "Orgrimmar's forges, mostly, carried down by kodo caravan, and some from Ratchet when the goblins have something worth buying. The goblins' steel is good, but they charge for the shipping as if they'd carried it on their backs." } },
      choices = {
        { text = "Goblin steel's worth the price if it holds.", next = "BACK", reply = "If it holds, aye, and most of it does, though I've snapped a goblin axe on a quilboar's skull before now. Test the edge before you pay, whatever the label says.", fx = { align = { order = -1 } } },
        { text = "Horde steel from Horde forges. That's how it should be.", next = "BACK", reply = "That's how it should be, and someday it will be, when Orgrimmar's forges can feed every post from here to Taurajo. Until then I buy where the steel is.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    killed = {
      lines = { { id = "k_default", text = "That sword with the gold on the hilt, for a start, because the gold's the only thing holding the blade on. Buy plain, buy heavy, and buy something you can swing all day without your arm giving out." } },
      choices = {
        { text = "Then why do you sell it?", next = "why" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "The Barrens sorts out the rest, friend. Someone always wants it, and better a fool buys it from me than buys worse in Ratchet. I warn them, and they buy it anyway." } },
      choices = {
        { text = "Fools make their own choices.", next = "BACK" },
        { text = "I'll take a look at your stock.", next = "BUSINESS" },
      },
    },
    grip = {
      lines = {
        { id = "gr_default", text = "Pick up the plain axe on the end, the one with no gold on it, and hold it the way you'd hold it with a centaur coming at you. Don't think about it, because thinking is what gets the grip wrong." },
        { id = "gr_caster", when = { class = { "MAGE", "PRIEST", "WARLOCK" } }, text = "You're holding that like a broom, {class}, which tells me you've never needed a blade and hope you never will. Pick up the dagger instead, and hold it the way you'd hold a pen you meant to stab someone with." },
        { id = "gr_tauren", when = { race = "Tauren" }, text = "Your hands could swallow that haft whole, tauren, so take the big mace from the back instead. I keep it for your people, because no orc here can swing it all day." },
      },
      choices = {
        { text = "Well? What does my grip tell you?", next = "grip_verdict" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    grip_verdict = {
      lines = {
        { id = "gv_default", text = "It tells me you squeeze too hard, like you're afraid the weapon will run off without you. A tight grip tires the arm in a dozen swings, and a tired arm is how grunts die in the Barrens." },
        { id = "gv_warrior", when = { class = "WARRIOR" }, text = "It tells me someone drilled you properly once, and you've gotten lazy since. Your thumb's creeping round the wrong side of the haft, which is fine until the day it isn't." },
      },
      choices = {
        { text = "Then show me how to hold it properly.", next = "grip_teach" },
        { text = "My grip has kept me alive so far.", next = "BACK", fx = { trait = { proud = 1 } } },
      },
    },
    grip_teach = {
      lines = { { id = "gt_default", text = "Loose in the fingers, firm in the palm, and let the weight of the head do the work your arm wants to do. The trainers in Orgrimmar will tell you the same, and they'll charge you more for it, so remember you heard it here first." } },
      choices = {
        { text = "That's good advice, Nargal. Thank you.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    buyers = {
      lines = { { id = "bu_default", text = "Grunts bound for Far Watch Post, mostly, because Kargal Battlescar wants every one of them armed before they reach his cliffs. Hunters come next, and then the odd fool who's heard there's treasure in the Wailing Caverns and wants something shiny to die holding." } },
      choices = {
        { text = "Anyone in particular stand out?", next = "buyers_mankrik" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    buyers_mankrik = {
      lines = { { id = "bm_default", text = "Mankrik bought the heaviest axe I had, after the quilboar took his wife on the road, and he didn't haggle, which is how I knew it was bad. He's been out at the south gate with it ever since, waiting for someone to bring him news." } },
      choices = {
        { text = "I'll keep an eye out for her on the plains.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    kolkar = {
      lines = { { id = "ko_default", fx = { learn = { "centaur" } }, text = "The Kolkar keep me in business and in bad temper both. They come off the plains at a gallop with long spears, and the grunts who buy short swords from me learn about reach the hard way." } },
      choices = {
        { text = "So what do you sell against a spear?", next = "kolkar_spears" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    kolkar_spears = {
      lines = { { id = "ks_default", text = "A shield and an axe, so you can turn the point and cut the shaft, or a polearm of your own if you've the arms for it. I buy their spearheads off the grunts afterward, too, because centaur bronze is poor stuff but it melts down well enough." } },
      choices = {
        { text = "Who pays for dead centaur, then?", next = "kolkar_regthar" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    kolkar_regthar = {
      lines = { { id = "kr_default", text = "Regthar Deathgate, out west by the Stonetalon road, and he wants proof of every kill. Go and see him if you've a blade and a strong stomach, because he means to break the Kolkar khans one at a time." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    anyone = {
      lines = { { id = "an_default", text = "Anyone in Horde colors, and goblins, because their coin is good and they're too clever to stab the merchant. Never a human, though, and never one of those Theramore soldiers from Northwatch, not if they paid me in gold bars." } },
      choices = {
        { text = "Good. Horde steel stays in Horde hands.", next = "BACK", fx = { align = { honor = 1 } } },
        { text = "Human gold spends as well as orc gold.", next = "BACK", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    rogue = {
      lines = { { id = "ro_default", text = "Good, and keep them there, because the last rogue in my stall walked off with a dagger nobody had paid for. I found him in Boorand's inn that night, and he paid twice for it, once in coin and once in teeth." } },
      choices = {
        { text = "Fair. I'd have done the same.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    _none = { { id = "tp_none", text = "Don't know, grunt. If it's not sharp, I don't keep track of it." } },
    background = { { id = "tp_bg", text = "I sharpened blades in the camps for guards who'd have used them on us, and I swore I'd sell my own one day. Now I do, and nobody tells me what to forge." } },
    advice = { { id = "tp_ad", text = "Buy plain, buy heavy, and never trust a weapon that looks better than it feels, grunt." } },
    centaur = { { id = "tp_centaur", next = "kolkar", text = "The Kolkar ride with spears longer than you are tall, and they only respect what can reach them." }, { id = "tp_centaur2", text = "Centaur bronze is soft, and centaur tempers are not. Bring a shield." } },
  },
}

---------------------------------------------------------------------------
-- Jahan Hawkwing: a tauren who sells leather armor at the Crossroads.
---------------------------------------------------------------------------
P:NPC {
  key = "jahan", id = TODO_NPC("Jahan Hawkwing"), name = "Jahan Hawkwing", title = "Leather Armor Merchant",
  bible = "bibles/jahan.md", role = "vendor", tier = "service",
  communities = { "crossroads" }, temper = { "calm" }, values = { "practical", "kind" },
  notices = { "craft", "race" },
  impression = {
    first = "He reads a customer's boots the way a hunter reads tracks.",
    third = "{name} met Jahan Hawkwing, the tauren leather merchant of the Crossroads.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Welcome, friend. Leather breathes, and so do you, easier now." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Leather breathes. Buy, please." },
    { id = "g_default", text = "Welcome, friend. Leather breathes in this heat, which is more than you can say for plate, and the kodo who gave it walked these same plains." },
    { id = "g_back", when = { metBefore = true }, text = "You've walked a long way since I last saw those boots, friend. Come, stand in the shade, and let the dust settle before we talk." },
    { id = "g_hunter", when = { class = "HUNTER" }, text = "A hunter. Come in, and tell me what you've taken this season, and how much of it you used." },
  },
  notice = {
    { id = "n_skin", cat = "craft", when = { profession = { "Skinning", "Leatherworking" } },
      text = "You work hides yourself, I can tell by the stains. Feel the stitching on these, and tell me true, tanner to tanner, if you've done better." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Mulgore leather fits a tauren better than anything the orcs make. I've a few pieces cut for our shoulders, if you want them." },
  },
  start = "hello",
  nodes = {
    jw_first = {
      lines = {
        { id = "jw_first_l", narr = "He sets down his awl and smiles slowly.", text = "I do, as every tauren does. In Mulgore a young brave goes out alone at dawn to bring back a single beast, and the tribe will not call him grown until he returns with it. I carried a spear taller than I was, and I came back with a plainstrider and a cut on my chin that my mother never let me forget." },
      },
      choices = {
        { text = "What became of that plainstrider?", next = "jw_fi_strider" },
        { text = "Who taught you to hunt?", next = "jw_fi_teacher" },
        { text = "The rite should be hard. That's what gives it meaning.", next = "jw_fi_hard", fx = { align = { honor = 1 } } },
        { text = "Sending children out alone is a needless risk.", next = "jw_fi_soft", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    jw_fi_strider = {
      lines = { { id = "jw_fi_strider_l", text = "My mother tanned its hide, and I wore the bracers until my wrists grew too big for them. The feathers went on my father's totem, and the meat fed our whole lodge for a night, which felt like the greatest feast in Mulgore. I still keep one of those bracers, hanging there behind the counter." } },
      choices = {
        { text = "Keep it there. It's a fine reminder.", next = "BACK", reply = "It is. Every customer who asks about it hears the story, and you are no exception, friend.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    jw_fi_teacher = {
      lines = { { id = "jw_fi_teacher_l", text = "My father, a Hawkwing before me, who could track a zhevra across bare stone. He taught me to wait more than he taught me to throw, because a patient hunter needs only one spear. I was not a patient calf, and he told me so often." } },
      choices = {
        { text = "Patience is a hard lesson for the young.", next = "BACK", reply = "And harder still for the old, who think they have already learned it.", fx = { affinity = 1 } },
        { text = "There's something else I'd ask you.", next = "BACK" },
      },
    },
    jw_fi_hard = {
      lines = { { id = "jw_fi_hard_l", text = "Yes. The Earth Mother does not make the plains easy, and a brave who has never been afraid on them has not truly walked them. I was afraid that morning, and I am glad of it now, because fear taught me to listen." } },
      choices = {
        { text = "Fear is a good teacher, if you listen.", next = "BACK", reply = "Spoken like one who has listened. Walk well, friend.", fx = { affinity = 1 } },
        { text = "I'd like to change the subject.", next = "BACK" },
      },
    },
    jw_fi_soft = {
      lines = { { id = "jw_fi_soft_l", text = "Some of the younger tauren say the same, and since the Horde came I hear it more. But the braves never go out unwatched, whatever they believe; an elder always follows at a distance. We simply never tell them until they return." } },
      choices = {
        { text = "So the elders watch in secret. That's kind.", next = "BACK", reply = "It is the oldest kindness we have. Only don't tell the calves.", fx = { affinity = 1 } },
        { text = "Let's talk about something else, Jahan.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Jahan Hawkwing. I sell leather armor cut from the beasts of the Barrens and Mulgore, and every piece was hunted with respect, so wear it with respect." },
      },
      again = {
        { id = "h_again", text = "There is no hurry under An'she's sky, friend. What is on your mind?" },
        { id = "h_again2", text = "Whatever you wish to know, I will tell you if I can." },
        { id = "h_again3", text = "Take your time. The leather isn't going anywhere, and neither am I." },
      },
      choices = {
        { text = "Do you remember your own first hunt?", next = "jw_first" },
        { text = "Leather suits the Barrens better than plate.", next = "BACK", reply = "In this heat? Aye. A grunt in plate cooks before the centaur ever reach him.", fx = { align = { order = 1 } } },
        { text = "Plate beats leather every time.", next = "BACK", reply = "Then sweat in plate.", fx = { align = { order = -1 } } },
        { text = "Let me see your armor.", next = "BUSINESS" },
        { text = "What beasts does your leather come from?", next = "beasts" },
        { text = "What do you mean, hunted with respect?", next = "respect" },
        { text = "You keep staring at my boots.", next = "boots" },
        { text = "What do you make of Nargal next door?", next = "nargal" },
        { text = "I've hides to sell, if you're buying.", next = "hunter_hides", when = { class = "HUNTER" } },
        { text = "I've worn a beast's shape myself.", next = "druid", when = { class = "DRUID" } },
        { text = "Farewell.", next = "END" },
      },
    },
    beasts = {
      lines = { { id = "b_default", text = "Kodo and plainstrider mostly, with zhevra for the light pieces. Zhevra hide is tough and thin, which is why the hunters here chase them, and why the zhevra kick so hard when they're caught." } },
      choices = {
        { text = "You look like you've hunted them yourself.", next = "hunt" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hunt = {
      lines = { { id = "hu_default", text = "I did, when I was young and quick. Now I buy from the hunters who come through, and I don't buy from the ones who leave carcasses rotting in the grass." } },
      choices = {
        { text = "Waste dishonors the hunt.", next = "BACK", reply = "It does, and you'd be surprised how many young hunters have never been taught it. The Earth Mother gives us the beast, and we owe her every part of it back.", fx = { align = { light = 1 } } },
        { text = "A dead beast doesn't care what happens to it.", next = "BACK", reply = "The beast may not care, but the land does, and so do I. Bring me your hides when you've learned that, and we'll talk about leather then.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    respect = {
      lines = { { id = "r_default", text = "The hunter thanks the beast's spirit, and uses all of it, and takes no more than the herd can spare. It's the Earth Mother's way, and the orcs are learning it, slowly." } },
      choices = {
        { text = "I'll remember that.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    boots = {
      lines = {
        { id = "bo_default", text = "Look down. Yours have walked through red dust and over stone, and the left heel's worn more than the right, so you favour that side when you're tired. Boots tell the truth when people don't." },
        { id = "bo_low", when = { maxLevel = 12 }, text = "Boots tell the truth when people don't, and yours are barely scuffed. You haven't walked far yet, friend. The Barrens will see to that soon enough." },
        { id = "bo_high", when = { minLevel = 25 }, text = "Boots tell the truth, and yours have been mended more times than they've been cleaned. You've walked further than most who stop at my stall, and I'd guess you ran a fair bit of it." },
      },
      choices = {
        { text = "What else can you read in them?", next = "boots_ask" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    boots_ask = {
      lines = { { id = "ba_default", text = "Only where they've been, and never why, and that part I'd have to ask you. So tell me, friend, what brings you walking across the Barrens?" } },
      choices = {
        { text = "Duty. Someone has to keep these roads safe.", next = "bk_duty", fx = { trait = { brave = 1 } } },
        { text = "Gold, mostly. There's good work out here.", next = "bk_gold", fx = { trait = { greedy = 1 } } },
        { text = "I want to see the whole land.", next = "bk_see", fx = { affinity = 1, trait = { curious = 1 } } },
      },
    },
    bk_duty = {
      lines = { { id = "bkd_default", text = "Your boots and your heart walk the same trail, and that is a good thing to see. Walk carefully, and remember that the land you keep safe was here long before the roads were." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    bk_gold = {
      lines = { { id = "bkg_default", text = "An honest answer, at least, and the Barrens has gold enough for those who earn it. Only don't take more from the land than you need, because it remembers." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    bk_see = {
      lines = { { id = "bks_default", text = "The right reason, and the right boots for it, if you mend them. My father once walked from Mulgore to the Thousand Needles just to see the mesas, and he called it the best walk of his life." } },
      choices = { { text = "I have another question for you, Jahan.", next = "BACK" } },
    },
    nargal = {
      lines = { { id = "na_default", text = "Nargal judges a buyer by the grip, and I judge by the boots, and between us we don't miss much. He's a hard one, and he sells weapons to fools on purpose, but he has never once sold a bad blade as a good one." } },
      choices = {
        { text = "Do you two ever disagree?", next = "nargal_disagree" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    nargal_disagree = {
      lines = { { id = "nd_default", text = "Every time a hunter brings me a hide with three arrows' worth of holes in it. Nargal says it shows the hunter is keen, and I say it shows the hunter can't shoot, and we sit with that until the sun goes down." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    hunter_hides = {
      big = true,
      lines = { { id = "hh_default", text = "Perhaps, friend, but first tell me what you left behind on the plain. I buy from hunters who take the meat and the sinew as well as the hide, and I've turned away finer leather than mine from those who don't." } },
      choices = {
        { text = "Every part gets used. Nothing's left to rot.", next = "BACK", reply = "Every part. That's how my father taught me to hunt, and I'm glad to see it. Show me what you've brought, friend, and we'll speak as hunters do.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I take the hide and move on. Scavengers eat too.", next = "BACK", reply = "The vultures thank you, I'm sure, but I won't. Come back when you've learned to honor the whole beast, and I'll look at your hides then.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    druid = {
      lines = { { id = "dr_default", text = "A druid would know better than any of us that a beast is not a coat to be taken off and hung up. The druids I've met wear leather gladly, though, so I think the Earth Mother allows it, so long as we remember who wore it first." } },
      choices = {
        { text = "We remember them, and that's what matters.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    _none = { { id = "tp_none", text = "That's not something I know about. Leather I know, and boots, and the people standing in them." } },
  },
}

---------------------------------------------------------------------------
-- Wrahk: sells tailoring supplies at the Crossroads.
---------------------------------------------------------------------------
P:NPC {
  key = "wrahk", id = TODO_NPC("Wrahk"), name = "Wrahk", title = "Tailoring Supplies",
  bible = "bibles/wrahk.md", role = "vendor", tier = "service",
  communities = { "crossroads" }, temper = { "fussy" }, values = { "practical" },
  notices = { "craft", "kit" },
  impression = {
    first = "The dust gets into everything, and the counter gets brushed between sentences.",
    third = "{name} met Wrahk, who sells tailoring supplies at the Crossroads.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, friend. You may touch the cloth; your hands are always clean." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Wipe your hands before you touch the cloth." },
    { id = "g_default", text = "Wipe your hands before you touch the cloth, please. The dust in this place gets into everything." },
    { id = "g_back", when = { metBefore = true }, text = "You again. Stand there, on the mat, where the dust can't follow you in." },
    { id = "g_robe", when = { class = { "MAGE", "PRIEST", "WARLOCK" } }, text = "A robe-wearer! Let me see the hem before you say anything, because I can always tell how a caster's been treating their clothes." },
  },
  notice = {
    { id = "n_tailor", cat = "craft", when = { profession = "Tailoring" },
      text = "A tailor! Finally, someone who'll understand why I keep the good thread under the counter." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Your clothes are falling off you in pieces. I can't mend them, but I could sell you enough thread to do it yourself." },
  },
  start = "hello",
  nodes = {
    wt_tabard = {
      lines = {
        { id = "wt_tabard_l", narr = "The counter gets a sharp brush before the answer comes.", text = "Mend them? I practically live inside them. Every grunt on that wall comes to me with a tabard torn, scorched or stained with something I refuse to name, and the Horde's red fades to pink in this sun unless somebody re-dyes it. A guard in a pink tabard frightens nobody, believe me." },
      },
      choices = {
        { text = "What's the worst tabard anyone has brought you?", next = "wt_ta_worst" },
        { text = "Who pays for all that mending?", next = "wt_ta_pay" },
        { text = "A soldier should keep his uniform proper.", next = "wt_ta_proper", fx = { align = { order = 1 } } },
        { text = "Nobody cares what a grunt wears in a fight.", next = "wt_ta_fight", fx = { align = { order = -1 } } },
        { text = "Let's turn to something else.", next = "BACK" },
      },
    },
    wt_ta_worst = {
      lines = { { id = "wt_ta_worst_l", text = "One came back from the Kolkar with three spear holes in it and half a centaur's dinner down the front. The grunt inside it was fine, which I'll admit is the important part, but I scrubbed that cloth for two days and it still smells of burnt zhevra." } },
      choices = {
        { text = "You saved it, though. That's dedication.", next = "BACK", reply = "Of course I saved it. I don't throw away good wool.", fx = { affinity = 1 } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    wt_ta_pay = {
      lines = { { id = "wt_ta_pay_l", text = "The quartermaster, in theory, and in practice the grunts themselves, in coin or in favours. One of them fetched water for me for a week to pay for a sleeve. I'd rather have had the coin, but I'll say this for him, the water was very clean." } },
      choices = {
        { text = "Clean water's worth more than coin out here.", next = "BACK", reply = "Out here almost everything is worth more than coin, except the dust.", fx = { affinity = 1 } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    wt_ta_proper = {
      lines = { { id = "wt_ta_proper_l", text = "Thank you! A guard in a clean tabard tells every raider on the road that the Crossroads is watched by people who care. A guard in a rag tells them the opposite, and they notice, whatever the grunts like to think." } },
      choices = {
        { text = "Then keep stitching. The wall needs you.", next = "BACK", reply = "It does, though nobody on that wall will ever admit it.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    wt_ta_fight = {
      lines = { { id = "wt_ta_fight_l", text = "Every grunt says so, right up until a messenger from Orgrimmar rides in and they all come running to me for a clean one. Nobody cares what they wear in a fight, perhaps, but everyone cares what they wear in front of the Warchief's people." } },
      choices = {
        { text = "Fair point. Vanity wins out in the end.", next = "BACK", reply = "It always does, and it pays for my thread.", fx = { affinity = 1 } },
        { text = "Can we speak of other things?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Wrahk, and yes, I sell thread, dye and bolts of cloth here, of all places. The Crossroads gets plenty of tailors passing through, because everyone's clothes come apart on the road." },
      },
      again = {
        { id = "h_again", text = "Say your piece quickly, before the wind picks up." },
        { id = "h_again2", text = "I'm listening, though I'll be brushing while I do it." },
        { id = "h_again3", text = "Mind your sleeve on the dye pots, and tell me what you need." },
      },
      choices = {
        { text = "Do you mend the Crossroads guards' tabards?", next = "wt_tabard" },
        { text = "Clean cloth makes fine clothing.", next = "BACK", reply = "It does! Finally, someone listens.", fx = { align = { order = 1 } } },
        { text = "A little dust never hurt cloth.", next = "BACK", reply = "It does! Wipe your hands.", fx = { align = { order = -1 } } },
        { text = "Show me your supplies.", next = "BUSINESS" },
        { text = "Why sell cloth out here?", next = "why" },
        { text = "Those dyes didn't come from anywhere in the Barrens.", next = "dye" },
        { text = "You keep glaring at the bakery.", next = "flour" },
        { text = "Why are you staring at my hem?", next = "hem" },
        { text = "Show me the good thread under the counter.", next = "good_thread", when = { profession = "Tailoring" } },
        { text = "How do I keep a robe clean out here?", next = "robe", when = { class = { "MAGE", "PRIEST", "WARLOCK" } } },
        { text = "Kil'hala says orcs dress like they lost a fight with a tent.", next = "w5_kilhala" },
        { text = "Good day.", next = "END" },
      },
    },
    w5_kilhala = {
      lines = { { id = "w5_kilhala_l", text = "He would say that, the old pin-cushion. Half his students buy their thread from me, and then he tells them my dye runs. It doesn't run. It only fades, and in this sun everything fades." } },
      choices = {
        { text = "Do you agree with him about orcs, though?", next = "w5_kilhala2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w5_kilhala2 = {
      lines = { { id = "w5_kilhala2_l", text = "Grudgingly. A grunt will wear the same tunic until it walks off his back on its own. But they dress for the road, and the road out here is mostly dust and centaur arrows, so maybe the grunts have the right of it and Kil'hala and I are the fools." } },
      choices = {
        { text = "Clothes ought to show pride, even out here.", next = "BACK", reply = "Say that to Kil'hala and he'll give you a discount. Say it to me and I'll sell you a brush.", fx = { align = { honor = 1 } } },
        { text = "Out here, a tunic only needs to keep the sun off.", next = "BACK", reply = "Spoken like a grunt. I'll still charge you for the thread when it tears.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Ever seen what the dust does to a shirt? It eats cloth faster than moths do. Nobody else would sew out here, and every soldier at the Crossroads needs a new shirt sooner or later, so business never slows." } },
      choices = {
        { text = "Does the dust ever stop?", next = "dust" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    dust = {
      lines = { { id = "d_default", text = "Not since I arrived, and I've been here three summers. The tauren say the Barrens was green once, and some days I'd give my best bolt of silk to see it." } },
      choices = {
        { text = "Maybe it will be green again.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    dye = {
      lines = { { id = "dy_default", text = "Orgrimmar for the reds, the tauren of Mulgore for the earth colors, and goblins in Ratchet for anything bright, at goblin prices. I'd rather pay the goblins than go without blue." } },
      choices = {
        { text = "Fair trade with goblins is still fair trade.", next = "BACK", reply = "It is, and the goblins know it too, which is why they keep coming back. I'd rather have honest prices from a greedy goblin than no blue at all.", fx = { align = { order = -1 } } },
        { text = "The Horde should make its own dyes.", next = "BACK", reply = "It should, and one day it will, when someone finds blue in Durotar's red dirt. Until then, the goblins have the indigo, and I have to swallow my pride.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    flour = {
      lines = { { id = "fl_default", text = "Moorane's bakery sits upwind of my stall, and every morning a fine white cloud of flour comes drifting over my black wool. Flour, dust and kodo hair, that's the Crossroads for you, and only one of them ever apologizes." } },
      choices = {
        { text = "Have you told her?", next = "flour_told" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    flour_told = {
      lines = { { id = "ft_default", text = "Told her? I marched over there with a ruined bolt in my hands, and she gave me a warm loaf and called me little one. How is anyone supposed to stay angry at that?" } },
      choices = {
        { text = "Then eat the bread and forgive her.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hem = {
      lines = { { id = "he_default", text = "Forgive me, I've been staring at that hem since you walked in, and I can't help it. Who stitched it, if you don't mind my asking? And you'd better not say a goblin." } },
      choices = {
        { text = "I stitched it myself.", next = "he_self", fx = { trait = { independent = 1 } } },
        { text = "I bought it. I've never sewn a stitch in my life.", next = "he_bought", fx = { trait = { practical = 1 } } },
        { text = "It came off a quilboar, actually.", next = "he_quil", fx = { affinity = -1, trait = { witty = 1 } } },
      },
    },
    he_self = {
      lines = {
        { id = "hs_default", text = "Patient hands and a crooked eye, which is better than the other way around. Take the stitches smaller and pull them tighter, and the dust won't get into the seam." },
        { id = "hs_tailor", when = { profession = "Tailoring" }, text = "Then you're a tailor who's been too busy to look after your own clothes, which is the oldest sin in our trade. Fix it tonight, before anyone else notices." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    he_bought = {
      lines = { { id = "hb_default", text = "Then whoever sold it to you owes you an apology, and a better needle. Bring it here when it splits, and I'll sell you the thread to do it properly." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    he_quil = {
      lines = { { id = "hq_default", text = "Off a quilboar, and you've worn it into a cloth shop, which explains the smell and most of the dust. Stand a little further from the silk, please." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    good_thread = {
      lines = { { id = "gt_default", text = "Fine, but only because you'll appreciate it, and only to look. That's silk thread from Ratchet, dyed blue, and it cost more than this stall, so I keep it wrapped in three cloths where the Barrens can't get at it." } },
      choices = {
        { text = "That's beautiful thread.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    robe = {
      lines = { { id = "ro_default", text = "You don't, not truly, but you can shake it out every evening, brush it every morning and never sit on the ground. The orcs laugh at me for brushing my sleeves, and the orcs smell of kodo, so I know whose laugh I trust." } },
      choices = {
        { text = "I'll brush it every morning, then.", next = "BACK", fx = { affinity = 1, trait = { patient = 1 } } },
        { text = "A little dust never hurt anyone.", next = "BACK", fx = { affinity = -1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    _none = { { id = "tp_none", text = "Don't know, and I've no time to find out. These hems won't stitch themselves, and the dust certainly won't brush itself off them." } },
  },
}

---------------------------------------------------------------------------
-- Moorane Hearthgrain: a tauren baker feeding the Crossroads garrison.
---------------------------------------------------------------------------
P:NPC {
  key = "moorane", id = TODO_NPC("Moorane Hearthgrain"), name = "Moorane Hearthgrain", title = "Baker",
  bible = "bibles/moorane.md", role = "vendor", tier = "service",
  communities = { "crossroads" }, temper = { "warm" }, values = { "kind", "generous" },
  notices = { "hunger", "race" },
  impression = {
    first = "She speaks of her Mulgore sourdough as if it were family.",
    third = "{name} met Moorane Hearthgrain, the tauren baker of the Crossroads.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Come in, little one! The bread's just out, and I saved the warmest loaf." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Come in out of the sun. Bread, for a price." },
    { id = "g_default", text = "Come in out of the sun, little one. The bread's just out, baked from Mulgore grain the Earth Mother grew, and it smells better than anything else in the Barrens." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, little one? Good, because you still look too thin to me, and we'll see about that." },
    { id = "g_undead", when = { race = "Scourge" }, text = "Come in out of the sun, little one, though I suppose the sun doesn't trouble you much any more." },
  },
  notice = {
    { id = "n_hungry", cat = "hunger", when = { hp = { max = 0.5 } },
      text = "You look half-starved and half-beaten, and bread won't fix the second, but it'll certainly help the first." },
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "Another orc who thinks bread is what you eat when there's no meat. Try a slice before you decide, and you'll come back." },
  },
  start = "hello",
  nodes = {
    mh_coin = {
      lines = {
        { id = "mh_coin_l", narr = "She laughs softly and dusts the flour from her hands.", text = "Then the traveller eats anyway, little one, and pays me when the road is kinder. The Earth Mother didn't grow the wheat for coin, and I won't let a hungry child walk past my oven. Mind you, the grunts have learned this, and some of them have been short of coin for three weeks running." },
      },
      choices = {
        { text = "Who owes you the most, then?", next = "mh_co_owes" },
        { text = "Doesn't giving bread away hurt your trade?", next = "mh_co_trade" },
        { text = "Anyone hungry should be fed, coin or no coin.", next = "mh_co_feed", fx = { align = { light = 1 } } },
        { text = "Those grunts are cheating you. Make them pay.", next = "mh_co_pay", fx = { align = { light = -1 } } },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    mh_co_owes = {
      lines = { { id = "mh_co_owes_l", text = "A grunt named Torvak, who eats two loaves every morning and promises me the coin after payday. Payday has come and gone four times now, but he carries my flour sacks in from the caravans without being asked, so I think we're even, though he doesn't know it." } },
      choices = {
        { text = "Don't tell him. He'll keep carrying the sacks.", next = "BACK", reply = "I wasn't going to, little one. Let him think he's in my debt.", fx = { affinity = 1 } },
        { text = "Can we talk about something else?", next = "BACK" },
      },
    },
    mh_co_trade = {
      lines = { { id = "mh_co_trade_l", text = "A little, I suppose, but bread is cheap to make and kindness is cheap to give, and both come back to you. The caravans hear about a baker who feeds the hungry, and they bring their grain to me first, before the orc cooks can bid for it." } },
      choices = {
        { text = "So generosity is good business after all.", next = "BACK", reply = "It is good everything, little one. Business is only part of it.", fx = { affinity = 1 } },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    mh_co_feed = {
      lines = { { id = "mh_co_feed_l", text = "Yes, little one, that is what my grandmother taught me in Mulgore, and her grandmother taught her. A full belly makes a gentle heart, and the Barrens has few enough of those." } },
      choices = {
        { text = "Your grandmother sounds very wise.", next = "BACK", reply = "She was, and she baked better than I ever will.", fx = { affinity = 1 } },
        { text = "I'd like to turn to another subject.", next = "BACK" },
      },
    },
    mh_co_pay = {
      lines = { { id = "mh_co_pay_l", text = "Make them pay with what, their spears? Those young ones stand on the wall all night so that I can bake in peace, and if a loaf is all I can give back, then a loaf is what they'll have." } },
      choices = {
        { text = "I suppose that's a fair trade, really.", next = "BACK", reply = "It's the fairest trade in the Crossroads, little one.", fx = { affinity = 1 } },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Moorane Hearthgrain, and I bake for the Crossroads, which means a great many hungry grunts and very little grain. Back home the wheat stands taller than a calf; here I make do. Buy a loaf, and eat it while it's warm." },
        { id = "h_tauren", when = { race = "Tauren" }, text = "A child of Mulgore! Come and tell me whether this crust tastes like home, because I've been arguing with this oven since the spring rains." },
      },
      again = {
        { id = "h_again", text = "Anything else, little one? The oven is patient, and so am I." },
        { id = "h_again2", text = "Talk while I knead, little one, for the dough doesn't mind listening." },
        { id = "h_again3", text = "Something more? Don't let the bread go cold while you think." },
      },
      choices = {
        { text = "What happens when a traveller can't pay for bread?", next = "mh_coin" },
        { text = "Mulgore grain makes the best bread.", next = "BACK", reply = "It does! The Earth Mother blesses it.", fx = { align = { light = 1 } } },
        { text = "Bread is bread, wherever it comes from.", next = "BACK", reply = "It is not. Pay, please.", fx = { align = { light = -1 } } },
        { text = "I'll buy some bread.", next = "BUSINESS" },
        { text = "Where do you get grain out here?", next = "grain" },
        { text = "I'd guess the orcs aren't used to tauren bread.", next = "orcs" },
        { text = "What makes your bread different?", next = "starter" },
        { text = "You fuss over everyone, don't you?", next = "fuss" },
        { text = "I don't really need to eat any more.", next = "undead", when = { race = "Scourge" } },
        { text = "I cook too. Any advice for a fellow cook?", next = "cook", when = { profession = "Cooking" } },
        { text = "Who gets the first loaf when the bread comes out?", next = "w5_first" },
        { text = "Earthmother keep you.", next = "END" },
      },
    },
    w5_first = {
      lines = { { id = "w5_first_l", text = "The tower watch, little one, every morning. The grunts up on Thork's towers have been staring at the Kolkar all night, and nobody should face the sunrise on an empty stomach. Travellers get the second batch, and they grumble about it." } },
      choices = {
        { text = "Does Thork pay for the watch's bread?", next = "w5_first2" },
        { text = "Grunts won't share bread with a dead stranger. Will you?", next = "BACK", when = { race = "Scourge" }, reply = "Of course I will. You may not need it, but you can carry it to someone who does." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w5_first2 = {
      lines = { { id = "w5_first2_l", text = "The Horde pays in grain when the caravans come through, and in thanks when they don't. Most weeks it's thanks. I've learned to make good bread out of thanks, but it doesn't rise as well." } },
      choices = {
        { text = "The watch keeps us all alive. Feed them first.", next = "BACK", reply = "I tell the travellers the same, and they eat their grumbling with the second batch.", fx = { align = { order = 1 } } },
        { text = "A paying traveller should eat before a soldier.", next = "BACK", reply = "Then the soldier falls asleep on the tower, and the paying traveller wakes up with a centaur in his bedroll.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    grain = {
      lines = { { id = "gr_default", text = "From Mulgore, by kodo caravan, and the caravans get raided more than I'd like. The Kolkar and the quilboar take it, and I'm left making smaller loaves and listening to grunts complain." } },
      choices = {
        { text = "The raiders should be punished for it.", next = "raid" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    raid = {
      lines = { { id = "r_default", text = "Sergra Darkthorn sends soldiers after them, and they come back with the grain more often than not. I'd rather the Kolkar learned to farm, but I don't think they're interested." } },
      choices = {
        { text = "Give them seed instead of swords, and see.", next = "BACK", reply = "You have a tauren's heart, and I'd try it gladly if the Kolkar would sit still long enough. The Earth Mother gives seed to anyone, but not everyone wants to plant it.", fx = { align = { light = 1 } } },
        { text = "Raiders understand swords better than seed.", next = "BACK", reply = "Perhaps they do, and Sergra's soldiers would agree with you. I only bake the bread, so I'll leave the swords to those who carry them.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    orcs = {
      lines = { { id = "o_default", text = "They complain, and then they come back every morning. Thork eats two loaves a day and tells everyone it's terrible, which I take as the highest compliment an orc can give." } },
      choices = {
        { text = "That sounds like Thork.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    starter = {
      lines = { { id = "st_default", text = "The mother, little one, a crock of sourdough I carried down from Bloodhoof Village, and every loaf in the Crossroads starts with a spoonful of her. She's older than many of the grunts in this garrison, and better behaved too." } },
      choices = {
        { text = "You talk about it like it's alive.", next = "starter_alive" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    starter_alive = {
      lines = { { id = "sa_default", text = "She is alive, and she's hungry, so I feed her every morning before I feed anyone else. A grunt knocked her off the shelf once, and the whole Crossroads ate flatbread for three days while I coaxed her back, and they still won't let him forget it." } },
      choices = { { text = "I'd like to talk about something else, Moorane.", next = "BACK" } },
    },
    fuss = {
      lines = { { id = "fu_default", text = "Of course I do, somebody has to, and the soldiers here think a strip of dried kodo and a swallow of grog counts as supper. Now look at me, little one, and tell me when you last sat down to a proper meal." } },
      choices = {
        { text = "This morning, truthfully, and I eat well.", next = "fu_well", fx = { affinity = 1, trait = { honest = 1 } } },
        { text = "I can't remember, to tell the truth.", next = "fu_forgot", fx = { affinity = 2 } },
        { text = "Meat and grog is a proper meal.", next = "fu_grog", fx = { trait = { stubborn = 1 } } },
      },
    },
    fu_well = {
      lines = { { id = "fw_default", text = "Good, then I'll only worry about you a little, which is the least I can manage for anyone. Buy a loaf for the road all the same, and don't let it go stale at the bottom of your pack." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    fu_forgot = {
      lines = { { id = "ff_default", text = "You can't remember! Earth Mother's mercy, sit down this instant, and don't get up again until you've eaten something with a crust on it, because I've chased bigger warriors than you back to a bench." } },
      choices = { { text = "Yes, Moorane.", next = "BACK" } },
    },
    fu_grog = {
      lines = { { id = "fg_default", text = "Thork says so too, and Thork eats two of my loaves a day while he's saying it. You'll come round, little one, they all do, and it only takes one cold night on the road." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    undead = {
      lines = { { id = "un_default", text = "Oh, oh dear, I didn't think, and here I am pushing bread at you like a fool. Well, stand by the oven anyway, little one, because warmth does anyone good, and you can tell me whether you remember what fresh bread smelled like." } },
      choices = {
        { text = "I remember. It smelled like home.", next = "BACK", fx = { affinity = 2 } },
        { text = "I don't remember, and I don't miss it.", next = "BACK", fx = { trait = { stern = 1 } } },
      },
    },
    cook = {
      lines = { { id = "co_default", text = "Don't hurry the dough, and don't trust an orc who says he likes it burnt, because he's only being polite to the cook. And salt it more than you think, little one, because everyone out here sweats." } },
      choices = {
        { text = "I'll remember that, Moorane.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    _none = { { id = "tp_none", text = "I don't know about that, little one, but I know a good loaf, and you look like you need one more than you need an answer." } },
  },
}

---------------------------------------------------------------------------
-- Reggifuz: the goblin stable master of Ratchet, outside the Broken Keel Tavern (wowwiki archive).
---------------------------------------------------------------------------
P:NPC {
  key = "reggifuz", id = TODO_NPC("Reggifuz"), name = "Reggifuz", title = "Stable Master",
  bible = "bibles/reggifuz.md", role = "stablemaster", tier = "service",
  communities = { "ratchet" }, temper = { "pushy" }, values = { "greedy", "practical" },
  notices = { "pet", "class" },
  impression = {
    first = "He never stops selling, even while he's shoveling.",
    third = "{name} met Reggifuz, the goblin who runs the Ratchet stables outside the Broken Keel.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Pal! For you, boarding's half price. Don't tell nobody." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Got a beast? Board it or sell it. Pay first." },
    { id = "g_default", text = "Pal! Got a beast that needs boardin', or a beast that needs sellin'? I do one of those and I'm open to discussin' the other." },
  },
  notice = {
    { id = "n_pet", cat = "pet", when = { class = "HUNTER", pet = { type = "Beast" } },
      text = "Whoa, whoa, look at your {pet}, now there's a beast with a good return on investment. Feed costs extra for the big ones, but I'll write it down on account." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter! My favorite kind of customer, because you always come back, and you always bring somethin' with teeth." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Reggifuz, stable master, at your service and on the clock. I keep your beasts fed, watered and not eaten by the other beasts, which is harder than it sounds and worth every copper of the fee." },
      },
      again = { { id = "h_again", text = "Time's money, buddy, and I'm losin' both, so what'll it be?" } },
      choices = {
        { text = "A stable master should care for the beasts.", next = "BACK", reply = "I do, pal! Mostly.", fx = { align = { light = 1 } } },
        { text = "A stable's just a business.", next = "BACK", reply = "You get it, pal. Pay first.", fx = { align = { light = -1 } } },
        { text = "I need the stable.", next = "BUSINESS" },
        { text = "Why does a goblin run a Horde stable?", next = "why", when = { faction = "Horde" } },
        { text = "What's the hardest beast you've boarded?", next = "hardest" },
        { text = "Will you take good care of my {pet}?", next = "care", when = { class = "HUNTER", pet = { type = "Beast" } } },
        { text = "What does it cost to keep a beast out here?", next = "costs" },
        { text = "Do you know Sikwa, at the Crossroads stable?", next = "sikwa" },
        { text = "What happens if I never come back for my pet?", next = "unclaimed", when = { class = "HUNTER" } },
        { text = "Goblins and kodo. I never thought I'd see it.", next = "kodo", when = { race = "Tauren" } },
        { text = "The Kolkar must look at your pens and see dinner.", next = "w5_raid" },
        { text = "Later.", next = "END" },
      },
    },
    w5_raid = {
      lines = { { id = "w5_raid_l", text = "Dinner, mounts, ransom, you name it, pal. They hit the pens twice last season, and the second time they got a raptor that belonged to a very large orc who has not stopped mentioning it." } },
      choices = {
        { text = "How do you keep them off now?", next = "w5_raid2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w5_raid2 = {
      lines = { { id = "w5_raid2_l", text = "Lanterns, a bell, and a cousin of mine who sleeps in the hay with a blunderbuss. When the bell goes, I've got a choice: open the gates so the beasts can run, or bar the gates and hope the walls hold. Neither one's covered by the boarding fee." } },
      choices = {
        { text = "Open the gates. A beast deserves a chance to run.", next = "BACK", reply = "Sure, and then I spend a week chasing kodo across the Barrens. Sentiment's expensive.", fx = { align = { light = 1 } } },
        { text = "Bar the gates. You were paid to keep them penned.", next = "BACK", reply = "Yeah, the contract says so, and I do it. Doesn't mean I sleep well.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Think of it like a ledger, pal. The Horde's got beasts, I've got a shovel and a ledger, and that's a natural partnership. The Steamwheedle Cartel don't care who I work for, long as the books balance at the end of the month." } },
      choices = {
        { text = "A neutral trader is a useful thing.", next = "BACK", reply = "Useful? Pal, I'm indispensable, and the Cartel prints that right on my contract. Your beast don't care whose side I'm on, so long as the hay's fresh.", fx = { align = { order = -1 } } },
        { text = "Pick a side, goblin.", next = "BACK", reply = "Pick a side? I did, friend, the side that pays on time, and right now that's you. Cartel rules, pal, so don't take it personal.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hardest = {
      lines = { { id = "h2_default", text = "A raptor some hunter dragged up from the south, and I'm still payin' for the stable door. It ate two buckets of feed, one kodo saddle and most of my cousin's eyebrows, and he says he'll invoice me for the eyebrows." } },
      choices = {
        { text = "Will he really invoice you?", next = "cousin" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    care = {
      lines = { { id = "cr_default", text = "Pal, your {pet} gets the premium package: fresh water, a dry stall, and nobody pokes it with a stick unless it pokes first. That's in the contract, and I never break a contract I wrote myself." } },
      choices = {
        { text = "Then it's in good hands.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    cousin = {
      lines = { { id = "c_default", text = "Already did, with interest, and I'm disputin' the interest on principle. Family's family, but a ledger's a ledger, and you don't let either one walk all over ya." } },
      choices = {
        { text = "Good luck with the dispute.", next = "BACK" },
        { text = "I'll stable my beast now.", next = "BUSINESS" },
      },
    },
    costs = {
      lines = { { id = "co_default", text = "Whoa, you want the breakdown? A kodo eats forty pounds of grass a day, a lion eats meat the caravans charge me full price for, and a raptor eats whatever's nearest, which is why raptors pay the hazard rate. Then there's water, which out here costs more than ale, and straw, which costs more than water." } },
      choices = {
        { text = "Grass is free. It's everywhere out there.", next = "costs_grass" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    costs_grass = {
      lines = { { id = "cg_default", text = "Free to grow, pal, not free to cut, haul and stack in a place where the Kolkar can't steal it, and that's labor, and labor's overhead. Nothin' in the Barrens is free, except the dust, and I'd charge for that if I could find anybody buyin'." } },
      choices = {
        { text = "Who takes a cut of all this?", next = "costs_cartel" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    costs_cartel = {
      lines = { { id = "cc_default", fx = { learn = { "steamwheedle" } }, text = "The Steamwheedle Cartel, same as every goblin on this side of the sea, so ten percent of every fee goes to Gazlowe's office and on to the trade princes. It buys me the Cartel's name on the door, and that name's why nobody burns the place down." } },
      choices = {
        { text = "A protection racket, then, with paperwork.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    sikwa = {
      lines = { { id = "si_default", text = "Sikwa keeps the Crossroads stable and I keep Ratchet's, and we trade beasts and gossip up and down the road. She'd never say mine's the better stable, but she sends me her overflow. She looks at a lion and sees a friend, and I look at a lion and see a feed bill, and we're both right." } },
      choices = {
        { text = "You two don't get along, I take it.", next = "sikwa_fence" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    sikwa_fence = {
      lines = { { id = "sf_default", text = "Oh, we get along fine, right up until she tells me that when the centaur hit her walls, she opens every stall and lets the beasts run loose. Three fences, pal, I'd have lost three fences doin' that, and she calls it good husbandry." } },
      choices = {
        { text = "Some things matter more than fences.", next = "BACK", fx = { align = { order = -1 } } },
        { text = "Sikwa should follow the rules like everyone else.", next = "BACK", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    unclaimed = {
      lines = { { id = "un_default", text = "Ninety days on account, then, and on the ninety-first, pal, the account comes due and somebody else gets a very well-fed {pet}. It's all in the contract, small print, bottom of the page, under the kodo stain." } },
      choices = {
        { text = "A companion isn't stock to be sold off.", next = "BACK", fx = { align = { honor = 1 } } },
        { text = "Fair terms. Unpaid board is unpaid board.", next = "BACK", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    kodo = {
      lines = { { id = "kd_default", text = "Hey, the kodo don't mind, buddy, as long as the grass shows up on time, and your people pay in good hides when they're short on silver. I take Mulgore leather at a fair rate, and by fair I mean my rate, but it's fair for a goblin." } },
      choices = {
        { text = "The kodo deserve better than a ledger.", next = "BACK", fx = { affinity = -1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    _none = { { id = "tp_none", text = "Never heard of it, pal, and if I can't sell it or stable it, I'm not interested." } },
    background = { { id = "tp_bg", text = "I shoveled for the Ratchet caravans until I figured out the guy holding the ledger never touches the shovel. Now I hold the ledger, pal, and also the shovel, because labor's expensive." } },
    advice = { { id = "tp_ad", text = "Read the contract before you sign it, pal, and especially the part under the kodo stain." } },
    steamwheedle = { { id = "tp_steam", next = "costs_cartel", text = "The Cartel's my boss, my insurance and my landlord all at once, pal, and it costs about what that sounds like." }, { id = "tp_steam2", text = "Neutral and profitable, that's the Cartel, and I'm both, on a good day." } },
  },
}

---------------------------------------------------------------------------
-- Halga Bloodeye: an orc trader at the Crossroads.
---------------------------------------------------------------------------
P:NPC {
  key = "halga", id = TODO_NPC("Halga Bloodeye"), name = "Halga Bloodeye",
  bible = "bibles/halga.md", role = "vendor", tier = "service",
  communities = { "crossroads" }, temper = { "blunt" }, values = { "proud", "practical" },
  notices = { "gender", "kit" },
  impression = {
    first = "She treats a haggle like a duel.",
    third = "{name} met Halga Bloodeye, a sharp-tongued orc trader at the Crossroads.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "You. Come right up, friend; no browsing for you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Browsers to the left. Buyers to the right." },
    { id = "g_default", text = "Buying or browsing? Browsers stand to the left, and buyers come right up." },
    { id = "g_back", when = { metBefore = true }, text = "Back again? Good, our last haggle was too easy, and I've been sharpening my prices since." },
    { id = "g_warrior", when = { class = "WARRIOR" }, text = "A warrior. You'll know a fair fight when you see one, so come and haggle like you mean it." },
  },
  notice = {
    { id = "n_woman", cat = "gender", when = { gender = "female", faction = "Horde" },
      text = "Another woman of the Horde on the road. Good, there are more of us out here every season, and Sergra likes to see it." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Your gear's in a sorry state. Whatever you've been fighting, you've been losing a little each time." },
  },
  start = "hello",
  nodes = {
    hc_raid = {
      lines = {
        { id = "hc_raid_l", narr = "Her bloodshot eye narrows.", text = "Twice this season, both times on the road up from Ratchet. The Kolkar took the salt and left the water skins, which tells you they're fools, because out here water is worth more than salt. Worse, I lost a good driver's nerve, and that's harder to replace than salt." },
      },
      choices = {
        { text = "What happened to your driver?", next = "hc_ra_driver" },
        { text = "Why not hire guards for the road?", next = "hc_ra_guards" },
        { text = "Let the Kolkar keep the salt. Nobody died.", next = "hc_ra_spare", fx = { align = { light = 1 } } },
        { text = "Hunt the raiders down and make an example of them.", next = "hc_ra_hunt", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hc_ra_driver = {
      lines = { { id = "hc_ra_driver_l", text = "A young troll named Jin'tak, who's driven for me since the Crossroads had one wall. He ran when the centaur came and left the cart behind, and now he's too ashamed to show his face at my stall. I've told him a living driver is worth more than a cart, but he won't hear it from me." } },
      choices = {
        { text = "I'll tell him you said so.", next = "BACK", reply = "Do. He might hear it from a stranger.", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hc_ra_guards = {
      lines = { { id = "hc_ra_guards_l", text = "Guards cost coin, and Sergra's grunts are busy holding the walls. I could hire mercenaries, but out here a mercenary is just a raider who's been paid first. I'd sooner gamble on the road than pay someone to rob me politely." } },
      choices = {
        { text = "That's a hard choice.", next = "BACK", reply = "It's the Barrens. Every choice is hard, and most of them are thirsty." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hc_ra_spare = {
      lines = { { id = "hc_ra_spare_l", text = "Nobody died, that's true, and I tell myself the same every night. Salt can be bought again. But a raider who wins once comes back, and I'm not sure mercy ever fed anyone at the Crossroads." } },
      choices = {
        { text = "Mercy kept your driver alive.", next = "BACK", reply = "It did. I'll remember that when I'm counting the losses.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hc_ra_hunt = {
      lines = { { id = "hc_ra_hunt_l", narr = "She snorts.", text = "You sound like half the grunts on the wall. Sergra sends patrols, the Kolkar scatter, and they come back the moment the patrol turns round. I'll sell you arrows for the hunt, though, at a fair price." } },
      choices = {
        { text = "A fair price, you say.", next = "BACK", reply = "Fair. I'm always fair. Ask anyone at the Crossroads." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Halga Bloodeye. I trade at the Crossroads because this is where the roads meet, and where the roads meet, there's always someone who needs something they didn't pack." },
      },
      again = {
        { id = "h_again", text = "Anything else? Make it worth my while, {class}." },
        { id = "h_again2", text = "I've been shouting prices since dawn, so you'll have to talk louder than that." },
        { id = "h_again3", text = "Well? A bargain doesn't wait, and neither do I." },
      },
      choices = {
        { text = "A fair trader is worth finding.", next = "BACK", reply = "You found one. Buy.", fx = { align = { honor = 1 } } },
        { text = "Every trader at the Crossroads cheats.", next = "BACK", reply = "Not me. Browsers to the left.", fx = { align = { honor = -1 } } },
        { text = "Show me your wares.", next = "BUSINESS" },
        { text = "Do the centaur ever raid your supply carts?", next = "hc_raid" },
        { text = "What do you think of Sergra Darkthorn?", next = "sergra" },
        { text = "There must be a story behind your name.", next = "name" },
        { text = "Do you ever lose a haggle?", next = "haggle" },
        { text = "What about the goblin selling blades on the road?", next = "lizzarik" },
        { text = "Goblins drive harder bargains than orcs.", next = "goblin", when = { race = "Goblin" } },
        { text = "I'd rather fight you than haggle with you.", next = "warrior", when = { class = "WARRIOR" } },
        { text = "What do travellers forget to pack most often?", next = "w5_forgot" },
        { text = "Not today.", next = "END" },
      },
    },
    w5_forgot = {
      lines = { { id = "w5_forgot_l", text = "Water skins, first and always. Then bandages, then a second pair of boots. The Barrens eats boots, {class}. I've sold the same pair of boots to a man three times because he kept losing them to the Stagnant Oasis." } },
      choices = {
        { text = "Do you ever give it away to the desperate?", next = "w5_forgot2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w5_forgot2 = {
      lines = { { id = "w5_forgot2_l", text = "Once a week someone staggers in with a cracked tongue and no coin, and I have to decide. Give it away and every beggar in the Barrens hears of it. Charge them, and I may be the last face they see." } },
      choices = {
        { text = "A dying traveller gets water free. No haggle.", next = "BACK", reply = "Ha. You'd be broke inside a month, and you'd be the most loved trader in the Barrens.", fx = { align = { light = 1 } } },
        { text = "Charity at a trading post is just bad business.", next = "BACK", reply = "It is. I tell myself that every time, and then I hand over the water anyway.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    sergra = {
      lines = { { id = "s_default", text = "Best commander this outpost could have, and the only one who'd have kept it standing through the first Kolkar summer. Some of the grunts grumble that a woman commands them, and the ones with sense shut up and follow her." } },
      choices = {
        { text = "Did anyone else want her post?", next = "kargal" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    kargal = {
      lines = { { id = "k_default", text = "Kargal Battlescar did, and that old boar sulks in his watchtower up north because the Warchief favored her. He's a fine soldier, I'll grant him that, but he's never forgiven her for being better at it." } },
      choices = {
        { text = "Command should go to whoever earns it.", next = "BACK", reply = "Sergra earned it, and that's exactly what galls him. He'd rather lose to an older orc than a better one, and the whole post knows it.", fx = { align = { honor = 1 } } },
        { text = "Seniority should count for something.", next = "BACK", reply = "Count for something, aye, but not for everything. Kargal's old enough to know a war isn't won by whoever's been waiting longest.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    name = {
      lines = { { id = "n_default", text = "It's from a burst vessel in my eye, from the time I carried a crate up the Crossroads tower on my own, because the peons were too slow. It never cleared up, and now nobody tries to haggle me down." } },
      choices = {
        { text = "It suits you.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    haggle = {
      lines = { { id = "ha_default", text = "Not since the eye, and not often before it. A haggle is a fight with copper instead of axes, and the one who blinks first pays full price, so I made sure I'd never blink again." } },
      choices = {
        { text = "Try me, then.", next = "haggle_try" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    haggle_try = {
      lines = { { id = "ht_default", text = "Ha! It's only practice, mind, so keep your hand off your purse. Here's a waterskin, good leather, and I say it's worth a silver, so what do you offer me, and look me in the eye when you say it?" } },
      choices = {
        { text = "A silver. Your price, fair and square.", next = "hg_full", fx = { affinity = -1, trait = { honest = 1 } } },
        { text = "Twenty copper, and you'll thank me for it.", next = "hg_low", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "Nothing. I'll come back when you're desperate.", next = "hg_walk", fx = { affinity = 1, trait = { patient = 1 } } },
      },
    },
    hg_full = {
      lines = { { id = "hf_default", text = "Full price, without a fight? Bah, you've no blood in you, and I'd take your silver and think less of you for the rest of the day. Next time, insult me a little, because that's half the fun." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    hg_low = {
      lines = { { id = "hl_default", text = "Twenty copper! You've got a nerve, and I like a nerve, though if this were a real sale I'd have thrown you out by the ear. We'd have met at sixty, mind, and we'd both have told the story differently." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    hg_walk = {
      lines = { { id = "hw_default", text = "Desperate, me? I'll be here when the Crossroads is dust and you're bones, but walking away is the one move I can't answer, so somebody's taught you something." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    lizzarik = {
      big = true,
      lines = { { id = "li_default", text = "Lizzarik, with his cart and his two hired lumps? He sets up on the road, out of sight of the tower, and sells the same caravan steel as Nargal without paying a copper to keep the walls up, so every blade he sells is a blade the Crossroads levy never sees." } },
      choices = {
        { text = "Then he should pay what the rest of you pay.", next = "BACK", reply = "I've been saying so since the day he rolled up. Every coin he skims off this road is a coin out of Sergra's walls, and someday a Kolkar arrow will remind him.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The road's free. Let the better trader win.", next = "BACK", reply = "Free, is it? Then let him sleep on it too, the next time the centaur come at night. He sells cheap because we pay for the walls he hides behind.", fx = { affinity = -1, align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    goblin = {
      lines = { { id = "go_default", text = "Harder? Goblins drive longer bargains, and they talk until you agree just to make them stop. An orc tells you the price once, and if you don't like it, you can carry your own crate up the tower." } },
      choices = {
        { text = "Then haggle with me, and we'll see.", next = "haggle_try" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    warrior = {
      lines = { { id = "wa_default", text = "Haggle with me and you'd lose twice, once with your axe and once with your purse, because I've done both and I'm still standing. Save your strength for the Kolkar, warrior, and leave the haggling to those with the stomach for it." } },
      choices = {
        { text = "Some other day, then, Halga.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    sergra = { { id = "tp_sergra", text = "Sergra Darkthorn is the best war leader in the Barrens, and you can tell Kargal Battlescar I said so.", next = "sergra" } },
    _none = { { id = "tp_none", text = "No idea. Ask me about prices, and I'll answer loud enough for the whole Crossroads to hear." } },
  },
}

---------------------------------------------------------------------------
-- Lizzarik: a goblin weapons dealer who sells off the road between Ratchet and the
-- Crossroads, with hired muscle to keep his stock his own.
---------------------------------------------------------------------------
P:NPC {
  key = "lizzarik", id = TODO_NPC("Lizzarik"), name = "Lizzarik", title = "Weapon Dealer",
  bible = "bibles/lizzarik.md", role = "vendor", tier = "service",
  temper = { "pushy", "sly" }, values = { "greedy", "cunning" },
  notices = { "purse", "class" },
  impression = {
    first = "He'd rather die than pay rent to a wall.",
    third = "{name} met Lizzarik, a goblin weapons dealer working the Barrens roads.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Friend, friend! For you, the finest weapons at friendly prices!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Step up. Finest weapons. Pay first." },
    { id = "g_default", text = "Friend, friend, step right up! The finest weapons in the Barrens, sold right here on the road, no tower climbing and no Crossroads markup." },
    { id = "g_back", when = { metBefore = true }, text = "Hey, it's my repeat customer! Repeat customers get my warmest smile, which is the same smile, pal, but I mean it more." },
    { id = "g_green", when = { maxLevel = 15 }, text = "Whoa, kid, you look fresh off the road. Starter rack's on the left, and nothin' on it'll cut you worse than it cuts the quilboar." },
  },
  notice = {
    { id = "n_rich", cat = "purse", when = { money = { min = 500000 } },
      text = "Listen, listen, I can hear your purse from here, pal, and it's singin' my song. Let's find you somethin' with a little more shine on the blade." },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "A warrior! Sparks and sprockets, I've got an axe here with your name on it, metaphorically speakin', because engravin' costs extra." },
  },
  start = "hello",
  nodes = {
    le_engrave = {
      lines = {
        { id = "le_engrave_l", narr = "He rubs his hands together so fast they nearly squeak.", text = "Custom orders, pal? Now you're talkin' my language, which is the language of the surcharge. Names, runes, little skulls, a portrait of your mother, I've got a fella in Ratchet who'll carve anything on anything, and I take a modest cut for the delivery. Modest by goblin standards, which is to say not very." },
      },
      choices = {
        { text = "What's the strangest engraving you've ever sold?", next = "le_en_odd" },
        { text = "Does a name make a blade any better?", next = "le_en_better" },
        { text = "A blade should earn its name in battle.", next = "le_en_earn", fx = { align = { honor = 1 } } },
        { text = "If I'm paying, I'll name it whatever I please.", next = "le_en_buy", fx = { align = { honor = -1 } } },
        { text = "Let's get back to the other stuff.", next = "BACK" },
      },
    },
    le_en_odd = {
      lines = { { id = "le_en_odd_l", text = "An orc wanted 'Gutripper' on his axe, and my fella in Ratchet spelled it wrong, so now there's an orc out there swingin' 'Gutnipper' at the centaur. He came back to complain, and I told him the mistake was a rare collector's feature and charged him for the appraisal." } },
      choices = {
        { text = "You charged him more? That's impressive.", next = "BACK", reply = "Impressive's my middle name, pal, and my last name's Paid In Full.", fx = { affinity = 1 } },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    le_en_better = {
      lines = { { id = "le_en_better_l", text = "Between you and me, pal, no, not one bit, because steel's steel. But a fella who's named his sword fights like he's got somethin' to live up to, and a fella who fights like that comes back alive to buy another one. So yes, in the way that matters to my ledger." } },
      choices = {
        { text = "So you're really selling confidence.", next = "BACK", reply = "Confidence, pal, is the one product that never runs out of stock.", fx = { affinity = 1 } },
        { text = "Can we talk about something else?", next = "BACK" },
      },
    },
    le_en_earn = {
      lines = { { id = "le_en_earn_l", text = "Ha! You sound like the old orc veterans, and they're good customers, so I won't argue. Tell you what: you go earn the name, you come back, and I'll engrave it at the hero's rate, which is the regular rate with a smile." } },
      choices = {
        { text = "Deal. I'll bring you a name worth carving.", next = "BACK", reply = "Now we're talkin', pal. Heroes always come back to pay.", fx = { affinity = 1 } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    le_en_buy = {
      lines = { { id = "le_en_buy_l", text = "Now that's a customer after my own heart! Coin talks and the blade listens, that's what I always say. You want 'Destroyer of Worlds' on a copper dagger, pal, then you get it on a copper dagger, and I won't even laugh until you've gone." } },
      choices = {
        { text = "I'll take that as a compliment, I think.", next = "BACK", reply = "Take it however you like, pal, so long as you take it to the counter.", fx = { affinity = 1 } },
        { text = "Something else, Lizzarik.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Lizzarik, weapons and armaments, by appointment or on the road. I go where the customers go and charge for the convenience, and my two friends here make sure the convenience is mine." },
        { id = "h_goblin", when = { race = "Goblin" }, text = "Hey, a fellow goblin out on the road! You know the drill, pal: you don't undercut my cart, I don't undercut yours, and we both smile at the orcs." },
      },
      again = {
        { id = "h_again", text = "My boys are gettin' restless, chum, and restless costs extra, so let's keep it movin'." },
        { id = "h_again2", text = "Talk while you browse, chum, because it's the same price either way." },
        { id = "h_again3", text = "Still here? Good, standin' near the cart is free, for now." },
      },
      choices = {
        { text = "Do you take custom orders, or engrave names on blades?", next = "le_engrave" },
        { text = "A good weapon is worth the price.", next = "BACK", reply = "Ha! Words to warm a peddler's heart, friend. Coin's even warmer.", fx = { align = { honor = 1 } } },
        { text = "Your weapons are overpriced junk.", next = "BACK", reply = "Jorb, show this one the road.", fx = { align = { honor = -1 } } },
        { text = "Show me what you've got.", next = "BUSINESS" },
        { text = "Who are your two friends?", next = "guards" },
        { text = "The road must be dangerous for a merchant.", next = "road" },
        { text = "Why not sell at the Crossroads like everyone else?", next = "rivals" },
        { text = "What's stopping me from just taking a blade?", next = "rogue", when = { class = "ROGUE" } },
        { text = "Who do you work for, the Cartel or yourself?", next = "cartel", when = { race = "Goblin" } },
        { text = "Where do all these blades come from, Lizzarik?", next = "w5_source" },
        { text = "Not interested.", next = "END" },
      },
    },
    w5_source = {
      lines = { { id = "w5_source_l", text = "Here and there, chum. Some from the smiths in Ratchet, some from a fellow in Orgrimmar who owes me, and some, well, the Barrens is full of battlefields, and battlefields are full of blades nobody's using any more." } },
      choices = {
        { text = "You're selling dead men's swords?", next = "w5_source2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w5_source2 = {
      lines = { { id = "w5_source2_l", text = "I'm selling good steel at a fair markup, pal. The fellow who owned it isn't complaining, and his widow, if he had one, isn't walking out to Northwatch to pick it up. Somebody's gotta keep the iron moving." } },
      choices = {
        { text = "The dead's steel should go back to their kin.", next = "BACK", reply = "And who pays for the trip, you? Didn't think so. Still, I'll keep it in mind.", fx = { align = { honor = 1 } } },
        { text = "The dead don't need swords. Fair enough.", next = "BACK", reply = "Now you're thinking like a merchant. My boys like you already.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    guards = {
      lines = { { id = "g2_default", text = "Bodyguards, hired by the month, with a bonus for every raider they scare off and a penalty clause for every crate they drop. They're cheaper than a caravan and cheaper than an army, and they don't ask for days off." } },
      choices = {
        { text = "They look like they've never had to fight.", next = "fight" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    fight = {
      lines = { { id = "f_default", text = "Once, against Kolkar, and they did fine, though one of 'em lost a tooth and billed me for it. I paid, because a bodyguard with a grudge is the worst kind of liability, and now I call him Discount, which he hates even more than the Kolkar." } },
      choices = {
        { text = "Pay your people well. It's only fair.", next = "BACK", reply = "And I do, pal, right down to the dental plan, which I invented on the spot. Happy muscle stands closer to the cart, and that's good business.", fx = { align = { honor = 1 } } },
        { text = "I'd have docked his wages for losing the tooth.", next = "BACK", reply = "Ha! I thought about it, believe me, but have you seen the size of him? Some savings cost more than they're worth, friend.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    road = {
      lines = { { id = "r_default", text = "Sure it is, and that's exactly why my prices are a bargain for what you're gettin'. Every raider on the road is a cost line, and every cost line gets passed along with a smile, on my mother's ledger." } },
      choices = {
        { text = "So where's safe, then?", next = "road_ask" },
        { text = "Then I'll see what you've got.", next = "BUSINESS" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    road_ask = {
      lines = { { id = "ra_default", text = "Depends where you're goin', pal, and I price advice by the mile. So which is it, Ratchet, somewhere with more teeth, or are you the quiet type?" } },
      choices = {
        { text = "Ratchet, to catch the boat.", next = "ra_ratchet", fx = { trait = { cautious = 1 } } },
        { text = "Wherever the fighting is.", next = "ra_fight", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "That's my business, not yours.", next = "ra_private", fx = { trait = { discreet = 1 } } },
      },
    },
    ra_ratchet = {
      lines = { { id = "rr_default", text = "Ratchet's a fine town, full of honest goblins, by which I mean goblins who only rob you inside a shop. Keep to the road and buy a blade before you go, because the pirates down on the coast don't accept apologies." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    ra_fight = {
      lines = { { id = "rf_default", text = "Now that's a customer after my own heart, because the fightin' kind always comes back for a second blade. Head south past the Crossroads if you want trouble, and the Kolkar and the quilboar have plenty to share." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    ra_private = {
      lines = { { id = "rp_default", text = "Ha! Now that's a businessman's answer, and I respect it, I really do. Just remember whose cart you passed when you get wherever you're goin' and find out what they charge there." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    rivals = {
      lines = { { id = "rv_default", text = "And pay for a roof, a wall, a guard tower and the Crossroads levy on top of the steel, like Nargal and that loud one, Halga? I sell blades off the same caravans, and the only overhead I carry is two bodyguards and a wheel that squeaks." } },
      choices = {
        { text = "Doesn't the Crossroads keep the road safe for you?", next = "rivals_safe" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    rivals_safe = {
      big = true,
      lines = { { id = "rs_default", text = "Sure, and I tip my hat to every grunt I pass, which is my contribution to the war effort. But a levy's a levy, pal, and I never paid for anything I could get by standin' a little further down the road." } },
      choices = {
        { text = "If the Horde guards the road, you should pay your share.", next = "BACK", reply = "My share? Pal, I tip the hat and I don't cause trouble, which is more than the Kolkar can say. You want me payin' levies, you'll have to catch me standin' still first.", fx = { affinity = -1, align = { order = 1 } } },
        { text = "Smart. No sense paying for walls you don't sleep behind.", next = "BACK", reply = "Exactly, friend, and I'd hire you for my accounts department if I had one. Walls are for folks who plan on stayin' put.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    rogue = {
      big = true,
      lines = { { id = "ro_default", text = "Two reasons, pal, and they're both standin' right behind you. Besides, I've already priced the theft into everybody else's blades, so if you rob me, you're really robbin' the next customer, and that's on your conscience." } },
      choices = {
        { text = "I'd never steal from an honest trader.", next = "BACK", reply = "Honest? Pal, I'm touched, really, and I'll write that on the sign. You've got a good face for business, so come back when you need a blade.", fx = { align = { honor = 1 } } },
        { text = "Your boys look slow. I'm not.", next = "BACK", reply = "Slow, maybe, but they hit like falling crates, and I'm not the one who has to outrun 'em. Try it if you like, pal, and I'll sell the story to the next customer.", fx = { affinity = -1, align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    cartel = {
      lines = { { id = "ca_default", text = "Myself, mostly, with a Steamwheedle stamp on the paperwork so the Ratchet boys don't ask questions. The Cartel takes its cut, I take mine, and the customer takes whatever's left, which is usually a very nice axe." } },
      choices = {
        { text = "Sounds like a good arrangement.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    _none = { { id = "tp_none", text = "Don't know it, can't sell it, so I'm not interested, chum. Ask me about blades, though, and I'll talk till the cart wheel falls off." } },
  },
}
