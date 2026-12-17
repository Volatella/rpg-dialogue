-- Darkshire's gryphon master and weaponsmith. Voice: bibles/darkshire_trades.md
local P = RPGDialogueAPI:Pack("rpgd.duskwood")
local TODO_NPC = P.TODO_NPC

-- Felicia Maline: Darkshire's gryphon master.
P:NPC {
  key = "felicia_maline", id = TODO_NPC("Felicia Maline"), name = "Felicia Maline", title = "Gryphon Master",
  bible = "bibles/darkshire_trades.md", role = "flightmaster", tier = "service",
  communities = { "darkshire" }, temper = { "steady" }, values = { "duty", "courage" },
  impression = {
    first = "Her gryphons hate Duskwood's dark nearly as much as the townsfolk do.",
    third = "{name} met Felicia Maline, Darkshire's gryphon master.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again, and the birds know your step by now. They settle when you're near, which is more than they do for most." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "The gryphons don't like you, and I've learned to trust their judgement. Pay your fare and climb on." },
    { id = "g_default", text = "Flying out? I don't blame you. The birds are always glad to leave, too." },
    { id = "g_back", when = { metBefore = true }, text = "Back in Duskwood? You're braver than most, or you've a short memory." },
  },
  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "They do, and so do I, most nights. Your wind spirits might steady them in flight." } },
      choices = {
        { text = "Then keep them steady, Felicia. They need you.", next = "BACK", reply = "I'll do my best, though some nights it's me who needs steadying more than them. Thank you for the kind word.", fx = { align = { order = 1 } } },
        { text = "Gryphons should be brave. Train them harder.", next = "BACK", reply = "You can't train the fear out of a bird that sees wolves under its roost every night. Kindness works better, though it's slower.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Somewhere over Stranglethorn they'd throw it, and you with it, and I'd have to explain that to the flight master in Booty Bay. Gryphons smell things the rest of us can't, and the smell on your sort sets them screaming in the roost all night." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Look at them. They're halfway to throwing it over Stranglethorn now, and you with it, just from seeing it on the roost steps. They smell things the rest of us can't. Take your demon down the hill before they start screaming, or nobody in Darkshire sleeps tonight." },
      },
      choices = {
        { text = "Then it walks. Your birds know best.", next = "BACK", reply = "Thank you, truly, and the birds will thank you by not screaming. There's a decent road east, if you keep to it.", fx = { align = { order = 1 } } },
        { text = "Your birds will learn to carry what I tell them.", next = "BACK", reply = "They'll learn to drop you over Stranglethorn, more like. You're welcome to try, but I won't be cleaning up afterward.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, Felicia.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "They mind the cold that comes off some of you, and they mind it when a rider starts casting halfway to Lakeshire, which one of your lot did last year. Sit still, keep your hands in your lap, and they'll carry you anywhere the Alliance has a roost." },
      },
      choices = {
        { text = "I'll sit still and keep my hands in my lap.", next = "BACK", reply = "Good, and they'll carry you smooth as a summer breeze. I wish more of your lot listened.", fx = { align = { order = 1 } } },
        { text = "If the bird balks, I'll make my own way.", next = "BACK", reply = "Suit yourself, though the road through Duskwood is longer and darker than the sky. The roost will be here if you change your mind.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else, Felicia.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Now and then, and I don't ask, because a flight's paid for in coin and not in answers. But the gryphons know when a rider's nervous, and the nervous ones always seem to be heading somewhere Commander Ebonlocke would want to hear about." },
      },
      choices = {
        { text = "Then perhaps the Commander should hear about them.", next = "BACK", reply = "Maybe she should, and maybe I'll mention it next time she's by. I just keep the birds; she keeps the town.", fx = { align = { order = 1 } } },
        { text = "Best you keep not asking, Felicia.", next = "BACK", reply = "I'll keep not asking, then, as long as nobody gives me a reason to. The birds might tell me anyway.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else, Felicia.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Only as far as the next roost, and that's as close to the fight as I'll send them. A gryphon's a mount, not a war beast, and these birds have seen enough of Duskwood's dark already." } },
      choices = {
        { text = "Then I'll walk to the fight and spare your birds.", next = "BACK", reply = "That's kind of you, and the birds would thank you if they could. Most riders don't think of them at all.", fx = { align = { honor = 1 } } },
        { text = "A mount's a mount. It should carry me where I need.", next = "BACK", reply = "Carry you, yes, into a fight, no. If you want a war beast, find one somewhere else.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Felicia?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Two good, steady flyers lost to bolting this year. Wolves howl from every side at once, and in this dark a gryphon can't tell where the danger's coming from." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Wolves howl from every side at once, and in this dark a gryphon can't tell where the danger's coming from. Your {pet} has my birds watching it too, {class}, so keep it on the far side of the roost." },
      },
      choices = {
        { text = "I'll hunt the wolves near the roost so the birds can rest.", next = "BACK", reply = "Would you? Then I'll sleep through a night for once, and so will they. Thank you.", fx = { align = { honor = 1 } } },
        { text = "Your birds will toughen up. Mine did.", next = "BACK", reply = "Maybe yours did, but mine are hill birds, and this wood isn't natural. Patience, not toughness.", fx = { align = { honor = -1 } } },
        { text = "Let me take this another way, Felicia.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Now and then, wrapped and strapped, to families in Stormwind who'd rather bury their own. The birds go quiet on those flights, even the noisy ones, and I've never had to tell them why." } },
      choices = {
        { text = "That's a kindness, Felicia. The dead deserve to go home.", next = "BACK", reply = "It is, and the families write back sometimes, which is more than Stormwind does. Thank you for understanding.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Bury them here. The living need those birds more.", next = "BACK", reply = "That's practical, I suppose, and a few families would agree with you. But I'll not refuse a mother her son.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, Felicia.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Faster, yes, but Stormwind reads gryphon post just as slowly as the ordinary sort. Lord Ebonlocke has me fly his petitions north twice a week, and the birds come back with nothing but fewer feathers." } },
      choices = {
        { text = "Keep sending them. Stormwind must answer in time.", next = "BACK", reply = "I will, as long as Lord Ebonlocke asks. The birds don't mind the flight, only the empty return.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Stop asking Stormwind. Darkshire must save itself.", next = "BACK", reply = "Maybe it must, though I don't know what with. I'll keep flying the letters, all the same.", fx = { align = { order = -1 } } },
        { text = "Let me take this another way, Felicia.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "They're hill birds, bred under open sky, and this forest keeps the sun out from dawn to dusk, so they never properly wake up. They sleep badly too, because the wolves howl right under the roost." } },
      choices = {
        { text = "Keep them on their schedule. They'll adjust in time.", next = "BACK", reply = "Maybe, but they've had three years and they're still sleepy. Patience has its limits, even for a gryphon.", fx = { align = { order = 1 } } },
        { text = "Fly them out to the open hills each week for the sun.", next = "BACK", reply = "That's a lovely thought, and I'd do it if I had the hours. Maybe in the spring, when the roads are quieter.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dd_fall_felicia", when = { deathCause = "falling" },
          text = "You fell from somewhere high, didn't you? I can always tell the ones who look down from my platform a moment too long, so take a gryphon next time and let the bird do the worrying." },

        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest. Say something soothing near the roosts, would you? The gryphons have heard nothing but wolves for weeks." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin! The gryphons don't mind armour, but they do mind a rider who shouts, so keep your battle cries for the ground." },
        { id = "h_default", text = "Felicia Maline. I keep the gryphons of Darkshire, which mostly means keeping them calm when the wolves howl at night." },
        { id = "h_cond", when = { class = "HUNTER" }, text = "A hunter, and with a beast at your side! Keep it close at night, friend; the worgen like nothing better than a stray pet." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior. The gryphons will carry you, but don't go waving that blade near them, because they're nervous enough with the wolves howling." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter, and you'll know how a frightened animal behaves, so you'll understand why my gryphons are so jumpy tonight." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid! My gryphons have perked up at you, which is more than they've done for anything since the last full moon." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "Quiet steps, those. The gryphons don't like being snuck up on, so whistle when you come near the roosts." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "A mage. You'll fly like everyone else here, I hope, because the birds hate it when riders just appear beside them." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "There's a smell on you my gryphons won't like. I'll fly you, but whatever travels with you walks, and the birds will thank me for it." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman. My gryphons hate Duskwood's dark nearly as much as the townsfolk do. Do your wind spirits calm them?" },
      },
      again = {
        { id = "h_again", text = "Anything else? The birds want their supper." },
        { id = "h_again2", text = "It's quiet in here for once, so ask away." },
      },
      choices = {
        { text = "I need a flight.", next = "BUSINESS" },
        { text = "Why do the gryphons hate the wood?", next = "a" },
        { text = "Who flies out of Darkshire?", next = "b" },
        { text = "Do your gryphons ever carry warriors to the fight, Felicia?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Why do the wolves frighten the gryphons, Felicia?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Do your gryphons ever carry the dead home, Felicia?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Your gryphons could carry word to Stormwind faster than letters.", next = "xapala", when = { class = "PALADIN" } },
        { text = "Why do your gryphons hate Duskwood's dark so much?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "I'd guess some fly out of Darkshire who'd rather not be seen.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Your gryphons don't look keen on mages.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Why won't your gryphons carry what travels with me, Felicia?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Your gryphons seem to fear the dark, Felicia.", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Thank you, Felicia.", next = "END" },
      },
    },
    a = {
      lines = { { id = "a_default", text = "Only Darkshire's lamps bring them down. A gryphon that can't see the ground is a frightened gryphon, and nothing sees through that canopy, so they fly high over Duskwood until the lamps are under them." } },
      choices = {
        { text = "You must have lost a gryphon or two.", next = "a2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    a2 = {
      lines = { { id = "a2_default", text = "One, last winter, that came down near Raven Hill and never came back up. The Night Watch wouldn't go and look for it, and I can't say I blame them." } },
      choices = {
        { text = "Someone should have gone. Every life matters, even a beast's.", next = "BACK", reply = "I thought so too, and I went myself, though not far. I found feathers and nothing else.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "The Watch was right. You don't risk men for a bird.", next = "BACK", reply = "I know it, and I told myself the same. It still doesn't sit right with me.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b = {
      lines = { { id = "b_default", text = "Couriers for the Night Watch, mostly, and the odd merchant who's had enough. Hardly anyone flies in, except adventurers like you." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I came from Stormwind to keep the birds, and the town kept me." } },
    _none = { { id = "tp_none", text = "I wouldn't know about that. I know the sky, not the ground." } },
    wildhammer = { { id = "tp_wildhammer", text = "My gryphons came from Aerie Peak, raised by the Wildhammer, and they still won't eat until I've sung to them like a dwarf. My singing's dreadful, but they're polite about it." } },
    dark_riders = { { id = "tp_dark_riders", text = "From the air you can see them some nights, black horses on the road to Deadwind, and the gryphons won't fly over them. Neither will I." } },
    raven_hill = { { id = "tp_raven_hill", text = "I route every flight well north of Raven Hill, because the birds hate the smell. They can smell that cemetery from a mile up, and so can I when the wind's wrong." } },
  },
}

-- Gavin Gnarltree: Darkshire's weaponsmith; kin of Clarise Gnarltree.
P:NPC {
  key = "gavin", id = TODO_NPC("Gavin Gnarltree"), name = "Gavin Gnarltree", title = "Weaponsmith",
  bible = "bibles/darkshire_trades.md", role = "vendor", tier = "service",
  communities = { "darkshire" }, temper = { "grim" }, values = { "craft", "practical" },
  impression = {
    first = "He admits no sword is enough against what lives in the wood.",
    third = "{name} met Gavin Gnarltree, Darkshire's grim weaponsmith.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Still alive, and you came back to tell me so. Come in; there's nobody in Darkshire whose blade I'd rather keep sharp." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Steel's on the rack. Buy it or don't, and spare me the talk while you decide." },
    { id = "g_default", text = "Steel, sharpened. You'll want it in this wood." },
    { id = "g_back", when = { metBefore = true }, text = "Still alive? Then the blade's done its job, or you've done yours." },
  },
  notice = {
    { id = "n_lock_taint", cat = "lock_taint", when = { class = "WARLOCK", taint = { min = 30 } },
      text = "You've a green tinge to you, and I've seen that on one man before, and he walked up Raven Hill and came down as Morbent Fel. I'll sell you a blade, but I'll be watching which way you point it." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Nothing I sell, I'm sorry to say, though a shaman's lightning might keep the dead at bay a little longer." } },
      choices = {
        { text = "A blade should be sold for what it is, not what it promises.", next = "BACK", reply = "That's why I tell every buyer no sword is enough for these woods. They buy one anyway, but at least they know.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Tell them the blade's blessed; frightened folk pay more.", next = "BACK", reply = "Frightened folk who trust a lie end up in Tranquil Gardens. I'll not have their ghosts blaming my forge.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Then I'll fight with honest steel and lightning both.", next = "BACK", reply = "Both? You'll last longer than most, and I'll sell you the steel to do it with. The lightning's your business.", fx = { align = { honor = 1 } } },
        { text = "If nothing's ever enough, there's no point bothering.", next = "BACK", reply = "Then don't bother, and see how long you last. I'll keep selling to the ones who do.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I'll sell to anyone fighting what's in that wood, and I'll not ask who taught you your tricks. But if I hear you've been up at Raven Hill doing what Morbent Fel did, I'll come looking for you myself, and I'll bring the axe." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I'll sell to anyone fighting what's in that wood, and I'll not ask who taught you your tricks or where you found the thing standing behind you. But if I hear you've been up at Raven Hill doing what Morbent Fel did, I'll come looking for you myself, and I'll bring the axe for the pair of you." },
      },
      choices = {
        { text = "Fair. If I ever go that far, come and find me.", next = "BACK", reply = "That's an honest answer, and I'll hold you to it. Buy what you need, and keep your hands clean.", fx = { align = { light = 1 } } },
        { text = "Morbent Fel had power, Gavin. Don't pretend otherwise.", next = "BACK", reply = "Aye, he did, and look what it bought him: a hill full of dead and the whole Watch after his head. Power's no excuse.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else, Gavin.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "A short blade, always, because spells run out and a worgen doesn't wait for you to catch your breath. I sold a dagger to a mage from Stormwind last autumn, and he laughed at me, and he came back a month later and bought a second one without saying a word." },
      },
      choices = {
        { text = "Then I'll buy the dagger, Gavin, and learn to use it.", next = "BACK", reply = "The first mage who listened the first time! Keep it close, and keep it sharp.", fx = { align = { order = 1 } } },
        { text = "If my spells run out, a dagger won't save me.", next = "BACK", reply = "It might, if you stop laughing long enough to draw it. The one from Stormwind learned that.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else, Gavin.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "They'll bite, if you put them in the right place, which is under the arm or behind the knee, and not in the back like your lot always want to. A worgen's back is all muscle and fur, and the last man who tried it is buried up by the cemetery road." },
      },
      choices = {
        { text = "Then I'll face it and go for the knee.", next = "BACK", reply = "Face first, knee first, and you'll come back, which is more than the last one did.", fx = { align = { honor = 1 } } },
        { text = "The back has always served me, Gavin.", next = "BACK", reply = "It has, I'm sure, against men. Worgen are another matter, and I'll say a word at your grave.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else, Gavin.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "An axe, every time, because a ghoul doesn't stop for a cut but it stops for a missing limb. Swords are prettier, and most of the Watch carry them, but I'd rather be ugly and alive." } },
      choices = {
        { text = "An axe, then. Practical over pretty, every time.", next = "BACK", reply = "That's the spirit, and the axe will thank you. Ugly and alive, that's Duskwood's creed.", fx = { align = { order = 1 } } },
        { text = "I'll keep my sword. Skill wins more than weight.", next = "BACK", reply = "Skill wins, sometimes, until the ghoul keeps coming. Keep it sharp, at least.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else, Gavin?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Skinning knives, belt knives and a few good long knives for the close work, because a bow's no use at arm's length. In this wood, you'll be at arm's length more often than you'd like." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "That {pet} is a good blade in its own right, {class}, and better than half of what I've got in stock." },
      },
      choices = {
        { text = "One good knife, well kept. That's all a hunter needs.", next = "BACK", reply = "That's a hunter talking, and one who's been at arm's length before. I'll pick you a good one.", fx = { align = { order = 1 } } },
        { text = "I'll take three. You never know which one you'll lose.", next = "BACK", reply = "Three, and you'll still lose one, I'd wager. Wise choice, all the same.", fx = { align = { order = -1 } } },
        { text = "I have another question for you, Gavin.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "The careful ones do, for sharpening, and the rest I hear about when Commander Ebonlocke reads out the names. I've stopped asking myself which blade each of them carried." } },
      choices = {
        { text = "I'll pray for the ones who don't come back.", next = "BACK", reply = "That's kind, priest, and Light knows they need it. I'll keep sharpening for the living.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Good blades can't save careless fighters, Gavin.", next = "BACK", reply = "No, they can't, and that's what keeps me up at night. A good blade is only half of it.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, Gavin.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Something blunt and heavy, because a blade slips between old bones and the dead don't bleed. A good mace caves them in, and I'd put one in every watcher's hand if Stormwind ever paid for the iron." } },
      choices = {
        { text = "Arm the Watch first. I'll make do with what I carry.", next = "BACK", reply = "That's generous, and the Watch will need every mace I can make. I'll remember you said it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Sell me your best one. My work matters more.", next = "BACK", reply = "Your work, eh? I'll sell you one, but don't come telling me you're worth more than a watcher.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else, Gavin.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Claws against claws is a fair fight, and a fair fight against a worgen is one you'll lose, because they don't tire. A good axe ends it before it gets fair, and that's the only edge I sell." } },
      choices = {
        { text = "Then I'll fight fair, with my own claws, and win.", next = "BACK", reply = "You might, being what you are, and I hope you do. I'll keep the axe ready just in case.", fx = { align = { honor = 1 } } },
        { text = "Fair is for tourney grounds. I'll take every edge.", next = "BACK", reply = "Now that's Duskwood thinking, and I'll sell you every edge I've got. Fair dies young out here.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dd_stalvan_gavin", when = { killed = { name = "Stalvan" } },
          text = "They say Stalvan Mistmantle's finally dead, and that the blade that did it wasn't one I sold, which wounds my pride a little. Next time you go after a legend, friend, come and see me first." },

        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest. I've nothing for you but a knife to cut bread, though out here a knife's never the worst idea." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin. You'll want a mace, then, for the dead, and I've a few with weight enough to break a skeleton's spine." },
        { id = "h_default", text = "Gavin Gnarltree. I make weapons for Darkshire, and in Darkshire nobody buys a blade for show." },
        { id = "h_cond", when = { class = "WARRIOR" }, text = "A warrior, good! Commander Ebonlocke could use a dozen more of you, and I could use the custom." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior. Good, because I sell blades to people who'll use them, and you look like you've used plenty." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter. You'll want a good knife for skinning and a better one for the worg that's skinning you, and I've both." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid. You'll fight with claws and teeth, I suppose, and the worgen have both, yet they still lose to a good axe." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "A knife-fighter, by the way you walk. I've daggers, and they're good ones, but nobody stabs a worgen from behind twice." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "A mage. I've a staff or two for your sort, though most of the ones I sell end up holding old men upright on the walk to market." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "Keep that thing at your heel back from my anvil. I don't forge for its kind, so if it wants a blade, it'll have to find its own." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman. Swords and axes, and none of them enough against what's in the wood. Your lightning might help." },
      },
      again = {
        { id = "h_again", text = "Something more?" },
        { id = "h_again2", text = "I'm only grinding an edge." },
      },
      choices = {
        { text = "Show me your weapons.", next = "BUSINESS" },
        { text = "What works against the worgen?", next = "a" },
        { text = "Is the Gnarltree at the forge your kin?", next = "b" },
        { text = "What blade would you carry into Duskwood, Gavin?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Do you sell hunting knives, Gavin?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "I wonder how many who buy your blades come back, Gavin.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "What weapon do you trust against the dead, Gavin?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Claws against claws seems fairer. Why should I want a blade?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Do your daggers bite through worgen hide, Gavin?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "I'd have thought a blade was little use to a mage, Gavin.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Would you sell your steel to someone the Watch eyes sideways, Gavin?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "I doubt any steel is enough against this wood's horrors, Gavin.", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good day.", next = "END" },
      },
    },
    a = {
      lines = { { id = "a_default", text = "Folk will tell you silver, but folk tell you all sorts. What works is a heavy blade, a steady arm and a friend at your back, and I can only sell you the first of those." } },
      choices = {
        { text = "And against the walking dead?", next = "a2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    a2 = {
      lines = { { id = "a2_default", text = "Something blunt, because bones don't bleed. Some say the Light does better than any mace, but I've never sold a prayer and I won't start now." } },
      choices = {
        { text = "Faith is the better weapon. Steel only finishes the job.", next = "BACK", reply = "Maybe it is, and I'll not argue with a priest. But I'll still sell the steel to finish the job.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Steel is what keeps this town alive, not prayers.", next = "BACK", reply = "It is, and it always has been, though the priests won't say so. I'll keep the forge hot.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b = {
      lines = { { id = "b_default", text = "We're Gnarltrees, and that's enough said. She sells to the town and I sell to the Watch, and we both sell more than we'd like." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I've worked this forge since before the wood went dark, and I'll work it after, if the town lasts." } },
    _none = { { id = "tp_none", text = "Don't know, and in Duskwood it's healthier not to wonder." } },
    raven_hill = { { id = "tp_raven_hill", text = "Blunt weapons for Raven Hill and sharp ones for the worgen, and don't mix them up. I've told that to every adventurer who's come through, and half of them listen." } },
    scourge = { { id = "tp_scourge", text = "If the Scourge ever comes south, they'll find Darkshire's smiths have been ready for years. That's the only good thing I can say about living here." } },
    dark_riders = { { id = "tp_dark_riders", text = "Nobody's ever brought me a Dark Rider's sword to look at, and I hope nobody does. Whatever forged those, it wasn't a smith." } },
  },
}
