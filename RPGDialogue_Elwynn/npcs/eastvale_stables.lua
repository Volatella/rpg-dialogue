-- The Eastvale stables: Katie Hunter, horse breeder, and Randal Hunter, riding trainer.
-- A human's first horse, at level 40. Voice: bibles/eastvale_stables.md
local P = RPGDialogueAPI:Pack("rpgd.elwynn")
local TODO_NPC = P.TODO_NPC

P:NPC {
  key = "katie_hunter", id = TODO_NPC("Katie Hunter"), name = "Katie Hunter", title = "Horse Breeder",
  bible = "bibles/eastvale_stables.md", role = "vendor", tier = "service",
  communities = { "eastvale" }, temper = { "brisk" }, values = { "proud", "careful" },
  notices = { "mount", "race", "lock_steed" },
  impression = {
    first = "She'll talk horses with anyone, but she sells them with great care.",
    third = "{name} met Katie Hunter, the Eastvale horse breeder whose mares belong to Stormwind and whose trust must be earned.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back! Come and see the new foals; they're shy, but they'll take to you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Mind the gate and be quick. I'll sell you a horse if I must, but I'll not enjoy it." },
    { id = "g_default", text = "Mind the gate. They're gentle, but they're not stupid, and they know an open gate." },
    { id = "g_ready", when = { any = { { race = "Human" }, { reputation = { faction = "Stormwind", min = "exalted" } } }, minLevel = 40 }, text = "Come to choose a horse, have you? Take your time." },
  },

  notice = {
    { id = "n_mounted", cat = "mount", when = { mounted = true },
      text = "Off that, please, before my mares get ideas, and let me see its hooves while you're at it; it's a habit." },
    { id = "n_other", cat = "race", when = { ["not"] = { any = { { race = "Human" }, { reputation = { faction = "Stormwind", min = "exalted" } } } } },
      text = "I'll talk horses with anyone. Selling them is another matter; Stormwind keeps these for its own." },
    { id = "n_lock_steed", cat = "lock_steed", when = { aura = { 5784, 23161 } },
      text = "Whatever you rode in on has my mares screaming in their stalls, and it's left burnt hoofprints all the way up the lane. A horse with fire for feet isn't a horse, friend, and I'll not have it near my breeding stock." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "They take to calm folk, and you're calm enough. I sell my horses with care, and I like them to go to someone who listens to them, spirits or not." } },
      choices = {
        { text = "A horse seller should tell you every fault the beast has.", next = "BACK", reply = "Every one, down to the mare who won't cross water. A rider deserves to know.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Dye the grey hairs and sell the old ones as young.", next = "BACK", reply = "A horse's teeth tell the truth even when the seller won't. Not in my stable.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Then I'll keep them calm and treat them well, Katie.", next = "BACK", reply = "That's all I ask of anyone who leaves with one of mine. Come and meet the mares when you're ready.", fx = { align = { order = 1 } } },
        { text = "A horse is a horse. Sell to whoever pays.", next = "BACK", reply = "Not my horses, friend, and not from my paddock. I'll choose who they go to, thank you.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Some do, and those I don't sell to mages, because a horse that's frightened of its rider is a danger to everyone on the road. The steady ones are worth more, and they've earned it, so don't haggle." } },
      choices = {
        { text = "I'll take a steady one and treat it well.", next = "BACK", reply = "Good, and I've one in mind that'll suit you. She's slept through a thunderstorm.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A horse should get used to its rider, not the reverse.", next = "BACK", reply = "That's how riders get thrown, and horses get blamed for it. I'll pick the horse, and you'll learn to be steady.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Katie?", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Before they know it themselves, because a horse that leaves its oats or stands with its head low is telling you as plainly as any man could. Randal, who teaches the riding, says I talk to them more than I talk to him, and he isn't wrong." } },
      choices = {
        { text = "A beast cared for daily repays it. That's the right way.", next = "BACK", reply = "Randal will tell you I spoil them, but look at their coats.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Horses are stock, Katie. Grieve less and sell more, I'd say.", next = "BACK", reply = "I'll sell, but I'll not grieve less, and you'll not change my mind on it. Off with you.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Nerve, mostly, and years of training it not to bolt when steel rings. A warhorse will stand still while the world shouts at it, and most riders can't manage that when a goose honks." } },
      choices = {
        { text = "Then I'll be as steady as the horse is.", next = "BACK", reply = "That's the right answer, and the horse will know it before you do. We'll find you a steady one.", fx = { align = { order = 1 } } },
        { text = "Any horse will do, if the rider swings hard enough.", next = "BACK", reply = "Swing hard on a skittish horse and you'll be on your back before the swing lands. I'll find you a steady one anyway.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "They fear what smells like a wolf or a cat, and most of your pets do. I've had a whole stable kick its doors because a hunter walked a lynx past the paddock, so I'd ask you to go round the long way." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "They fear what smells like a wolf or a cat, and most of your pets do. Your {pet} looks calm enough, but the mares won't believe that, so keep it by the gate, please." },
      },
      choices = {
        { text = "I'll keep my beast away from your stable.", next = "BACK", reply = "Thank you kindly. The mares have long memories where lynxes are concerned.", fx = { align = { honor = 1 } } },
        { text = "Your horses will have to get used to it.", next = "BACK", reply = "They won't, and my fences will pay for it. Go round the long way, please, or don't come at all.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "The Defias tried last spring, and they got as far as the fence before old Bramble, my lead mare, kicked one of them into the trough. Stormwind horses fetch a high price on the Westfall road, so I can see why they tried, but I don't forgive it." } },
      choices = {
        { text = "Anyone who'd steal a horse deserves the trough. Bramble did right.", next = "BACK", reply = "Bramble did, and I gave her an extra apple for it. She'll not let anyone near the fence now.", fx = { align = { honor = 1 } } },
        { text = "A horse thief's only doing what Stormwind's tax men do.", next = "BACK", reply = "There might be something in that, but my horses don't pay taxes. Bramble would kick a tax man too, mind.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "They fear it more than they fear wolves, and a frightened horse is a horse that kicks its stall to splinters. You could try one of the riding horses in time, if you'd leave that creature outside the gate." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "They fear it more than they fear wolves, and you can hear them now, kicking at the boards since your demon came through the gate. You could try one of the riding horses in time, but not today, and not with that thing stood in my yard." },
      },
      choices = {
        { text = "Your mare comes first. I'll leave my companion at the gate.", next = "BACK", reply = "Thank you, that's more than most of your sort would do. In time, we'll see about a riding horse.", fx = { align = { light = 1 } } },
        { text = "A horse that can't stand my company isn't worth riding.", next = "BACK", reply = "Not on mine, you won't, and that's an end of it. They're worth more than that.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "One or two a year, and I sit up with each one, because a horse that dies in your hands is something you don't forget. The Brothers at the Abbey say it's foolish to grieve for a beast, but the Brothers have never pulled a foal at midnight." } },
      choices = {
        { text = "Grief for a living thing is never foolish, Katie.", next = "BACK", reply = "Thank you, and I'll tell the Brothers a priest said so. They'll pretend not to hear.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The Brothers are right. Save your grief for people.", next = "BACK", reply = "Maybe they are, but I've sat up with both, and the grief's no smaller for the fur. I'll keep my tears as they are.", fx = { align = { light = -1 } } },
        { text = "Let me take this another way, Katie.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Fewer than they used to, since the Silver Hand broke and the knights stopped coming south for mounts. I keep the old warhorse line going anyway, because one day someone will want a horse that doesn't flinch at a charge, and I'd like to be ready." } },
      choices = {
        { text = "Keep the old line, Katie. Some things are worth keeping faith with.", next = "BACK", reply = "I will, and gladly, for as long as I've breath. Someone will come for them one day.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "The old knights are gone. Breed for the market instead.", next = "BACK", reply = "The market doesn't need a horse that stands its ground, not yet. I'll keep the line anyway, and we'll see who's right.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "You pray, don't you? Would you say a blessing over the mare in foal? I'm not superstitious, but I'm not taking chances either." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin, is it? The old knights rode horses bred in Elwynn, and some of their great-grandchildren are in my stalls this minute." },
        { id = "h_default", key = true, text = "I'm Katie Hunter, and I breed the horses Stormwind rides, bred for years, cared for daily and worth every coin. Randal, over there, teaches you to stay on them." },
        { id = "h_young", when = { race = "Human", maxLevel = 39 }, text = "You'll want a horse soon, love, but you'll need Randal's lessons first, and he won't teach anyone who's still green, so come back seasoned." },
        { id = "h_trusted", when = { ["not"] = { race = "Human" }, reputation = { faction = "Stormwind", min = "exalted" } },
          text = "Stormwind trusts you completely, I hear, and so do I. Come and meet them." },
        { id = "h_other", when = { ["not"] = { any = { { race = "Human" }, { reputation = { faction = "Stormwind", min = "exalted" } } } } }, text = "These are Stormwind's horses. Earn the kingdom's full trust and we'll do business; until then, you're welcome to pat one." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "I count every horse in this stable twice a night, so you know, and I know each by the sound of its hooves." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "Keep your creature downwind of the stalls, please, because I've a mare in foal and she won't settle if she smells it." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "You'd sit a warhorse well, warrior! Stormwind's cavalry rode my mother's horses into the last war, and they came home with warriors on their backs, those that came home." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Easy, hunter. My horses don't love your beasts, love, but they'll learn manners if you keep your distance." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "A night elf! I've heard your people ride great cats instead of horses, so I'll keep you from the foals until they've had a sniff of you." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "Spell-caster, then. You'll be wanting a horse that doesn't bolt at a flash of fire, and I've a few of those, if you've the coin." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman by my gate. Mind it's latched behind you. The horses are watching you more closely than I am, and they don't trust strangers either." },
      },
      again = { { id = "h_again", text = "They'll want feeding soon, so talk while I fill the buckets." } },
      choices = {
        { text = "Show me the horses.", next = "BUSINESS", when = { any = { { race = "Human" }, { reputation = { faction = "Stormwind", min = "exalted" } } }, minLevel = 40 } },
        { text = "How do I choose?", next = "choose" },
        { text = "Only for Stormwind's people?", next = "only" },
        { text = "I'd wager you name every one of them.", next = "names" },
        { text = "Someone must have tried to steal your horses before.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Would your horses fear what follows me about?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "What makes a warhorse different from a farm horse?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Your horses don't seem to like my pet.", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Do you lose many foals, Katie?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Do your horses still go to the paladins, Katie?", next = "xapala", when = { class = "PALADIN" } },
        { text = "You must know when one of your horses is sick.", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Your horses would take fright at magic, I expect.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Do horses take to shamans, Katie?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good day.", next = "END" },
      },
    },
    choose = {
      lines = { { id = "c_default", text = "Not by the colour, but by how it stands when you walk up. A horse that turns to look at you is a horse that'll look after you." } },
      choices = {
        { text = "And if it turns away?", next = "choose_away" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    choose_away = {
      lines = { { id = "ca_default", text = "Then it's no fool either, and you've some work ahead. Bring apples and patience, but mostly apples." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } } },
    },
    only = {
      lines = { { id = "o_default", text = "We didn't breed them for a cavalry charge, and that's what good horses become in the wrong hands. I'm not saying you're the wrong hands, only that you'll need to prove you're the right ones." } },
      choices = { { text = "That's fair.", next = "BACK", fx = { affinity = 1 } } },
    },
    names = {
      lines = { { id = "n_default", text = "Every one, and then I give them to you and you rename them something silly. It's all right, because they don't listen to names anyway; they listen to hands." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I've been around horses since before I could walk properly, and they're still teaching me." } },
    advice = { { id = "tp_ad", text = "Walk the last mile, because a horse that's cooled down is a horse that's ready tomorrow." } },
    trade = { { id = "tp_tr", text = "I sell horses, and the bridles to call them, Stormwind's best for Stormwind's own." } },
    _none = { { id = "tp_none", text = "I couldn't tell you that, love, but ask me about horses and I'll talk all day." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Faire people always want to borrow a horse for their parade, and they bring it back with ribbons in its mane. The horses come home vain for a week afterwards." } },
    lordaeron = { { id = "tp_lordaeron", text = "Lordaeron's horse fairs were the finest in the world before the plague, and every breeder in the north is gone now. It makes my stock worth more and my heart a little heavier." } },
    dark_riders = { { id = "tp_dark_riders", text = "I've heard of black horses running through Duskwood with riders nobody sees the faces of. Whoever's breeding those beasts, they don't treat them kindly, and I'd tell them so." } },
  },
}

P:NPC {
  key = "randal_hunter", id = TODO_NPC("Randal Hunter"), name = "Randal Hunter", title = "Riding Trainer",
  bible = "bibles/eastvale_stables.md", role = "trainer", tier = "service",
  communities = { "eastvale" }, temper = { "patient", "dry" }, values = { "careful", "practical" },
  notices = { "class", "mount", "lock_shadow" },
  impression = {
    first = "He told me to keep my heels down, though I stood afoot.",
    third = "{name} met Randal Hunter, the Eastvale riding trainer who can't stop teaching even when nobody is in the saddle.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back. Your heels were down last time, which puts you ahead of most of the Guard." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll teach you to ride, since that's my post. Liking you isn't part of the lesson." },
    { id = "g_default", text = "Heels down, back straight. Oh, you're not on a horse; it's habit." },
    { id = "g_ready", when = { any = { { race = "Human" }, { reputation = { faction = "Stormwind", min = "exalted" } } }, minLevel = 40 }, text = "Ready for a saddle? You look ready, and most people look ready, so let's find out." },
  },

  notice = {
    { id = "n_paladin", cat = "class", when = { class = "PALADIN", minLevel = 40 },
      text = "I'll tell you plainly, paladin. Your order calls its own warhorse, I'm told, but learn on one of ours anyway, because even a holy horse can throw you." },
    { id = "n_warlock", cat = "class", when = { class = "WARLOCK", minLevel = 40 },
      text = "I've heard what your sort ride once they've gone far enough down that road, so don't bring it near the stables; the mares would never forgive me." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "Every horse in the paddock turned its head when you came round the fence, the way they do when a storm's coming over the hills. You've got weather on you, friend, the dark sort, and they smell it long before I see it." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Anyone can learn with patience. Your spirits might calm the horse, but your heels still need to be down, and that doesn't change." } },
      choices = {
        { text = "A good rider earns the horse's trust slowly.", next = "BACK", reply = "Slowly, and every day. A horse forgets nothing, kind or otherwise.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "A sharp spur teaches a horse faster than kindness.", next = "BACK", reply = "Faster, yes, and it teaches him to throw you at the first chance he gets.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Patience and proper form, Randal. I'll learn it right.", next = "BACK", reply = "That's a good start, and the horse will thank you for it. Heels down, back straight, and we'll begin.", fx = { align = { order = 1 } } },
        { text = "My spirits will keep me on. I'll skip the drills.", next = "BACK", reply = "On the ground by the first fence, spirits or not. Come back when you want to learn.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "I can teach you to ride well, which is quieter than riding badly, but a horse is a horse and it'll whinny when it pleases. If you need to slip away from someone, get off, tie it somewhere dry and walk, and come back for it after." } },
      choices = {
        { text = "Sound advice. The horse comes first.", next = "BACK", reply = "Always, and you'll get on fine with my horses. Come for your first lesson when you're ready.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Or I'll leave it behind if I'm being chased.", next = "BACK", reply = "And walk home, I suppose, and I'll be the one who has to fetch it. Tie it up, at least.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else, Randal?", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Simple, friend: a cat tires, and a horse is bred not to. You'll want your strength for whatever's waiting at the end of the road. Though I'd pay good coin to see a horse's face when you change in front of it." } },
      choices = {
        { text = "Then I'll learn the saddle properly. Your way has its reasons.", next = "BACK", reply = "That's sense, and I'll teach you gladly. Still, I'd love to see you try it the other way once.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "I'll run as I please. The road doesn't care how I travel.", next = "BACK", reply = "It doesn't, but your legs might, and the horse won't mind carrying you. Think on it.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Stormwind's knights do, but they train for years, and the horse trains longer. Most warriors ride to the fight and get down for it, and that's no shame; it's sense." } },
      choices = {
        { text = "I'll ride to the fight and stand for it.", next = "BACK", reply = "That's how most do it, and there's no shame in it. You'll do well enough.", fx = { align = { order = 1 } } },
        { text = "I'd rather learn to fight from the saddle.", next = "BACK", reply = "Years, it'll take, and a good horse, and a lot of bruises. I'll start you on the first.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "It will, in time, if the beast doesn't snap at its heels. I've seen hunters ride all the way to Westfall with a cat padding beside them, and the horse never blinked once it knew the cat was a friend." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "It will, in time, if the beast doesn't snap at its heels. Walk your {pet} past the paddock a few times, and once the horses learn its smell, they'll stop fretting." },
      },
      choices = {
        { text = "I'll take the time to teach them both.", next = "BACK", reply = "That's how it's done, and you'll have a happy horse and beast both. Patience pays.", fx = { align = { order = 1 } } },
        { text = "The horse can learn on the road, like I did.", next = "BACK", reply = "It'll learn to throw you on the road, more like. Take the time here first.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Every mage I've taught tries to think in the saddle, and a horse won't sit still while you think. Learn to ride first and work your spells second, and you'll get further than the ones who try it backwards." } },
      choices = {
        { text = "First things first. I'll learn to ride properly.", next = "BACK", reply = "First things first, and you'll get there quicker. Come for a lesson when you're ready.", fx = { align = { order = 1 } } },
        { text = "I'll ride however I like and think while I'm doing it.", next = "BACK", reply = "Think yourself right off the horse, more like. I'll be here to help you back on.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I'd teach anyone who pays and listens, and I'd sooner you learned on my horses than learned on something you'd called up out of the dark. A horse forgives a bad rider, and I'm told your other mounts don't." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I'd teach anyone who pays and listens, though I'd sooner your servant waited by the fence, because every horse in the paddock has its ears pinned back. A horse forgives a bad rider, and I'm told your other mounts don't." },
      },
      choices = {
        { text = "I'd rather ride an honest horse than anything out of the dark.", next = "BACK", reply = "Good, and an honest horse will serve you better than anything that bites. Come for a lesson.", fx = { align = { light = 1 } } },
        { text = "My other mounts never tire. Your horses can't say that.", next = "BACK", reply = "Maybe not, but they don't bite either, and they don't need feeding with souls. I'll keep my horses.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "You sit deeper, because you've more weight and less fear, and the horse feels both. The old Silver Hand knights rode as though they were part of the beast, and I'll admit I've not seen many since who could." } },
      choices = {
        { text = "The old knights set the standard. I'll ride to it.", next = "BACK", reply = "That's a fine thing to aim for, and I'll help you get there. Sit deep, and don't fear the horse.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "The old order is gone. I'll ride my own way.", next = "BACK", reply = "Your own way's fine, if it keeps you on. I'll teach you the old one anyway, in case you change your mind.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else, Randal.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "You've the build for the heavy horses, paladin. You'll ride the heavy horses, I expect, and you'll find them stubborn, because they were bred to stand still in a charge." },
        { id = "h_default", key = true, text = "I'm Randal Hunter. Katie breeds the horses and I teach people to stay on them, and it's taken us years to get that arrangement right." },
        { id = "h_outsider", when = { ["not"] = { any = { { race = "Human" }, { reputation = { faction = "Stormwind", min = "exalted" } } } }, minLevel = 40 },
          text = "I teach horses, and Stormwind's people. Your own folk will have their own mounts and their own teachers; I'd go to them." },
        { id = "h_young", when = { maxLevel = 39 }, text = "Patience. Riding's for people who've been on the road long enough to be careful, so come back when you've more seasons behind you." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "Mage, are you? Your kind always want to ride at first and then decide halfway to Stormwind that walking was faster." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "I'll teach you to ride if you want it, though I hear your sort end up on something else, with fire where its hooves should be." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "You fight on foot, warrior? You'll ride well, I think, because your sort already know how to stay upright while something tries to throw you." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Ah, you've a beast with you. You'll want to ride with your beast trotting alongside, I suppose, and that takes a calm horse and a calmer rider." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "They tell me you're a druid, and the first night elf to come to my yard. I don't suppose you need lessons, if you can turn into something with four legs yourself." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "I'll be honest with you, rogue. You'll want to learn to ride quietly, I expect, and I'll tell you now there's no such thing on a horse." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Heels down! Oh, you're not mounted; you're a shaman, then. Do your spirits ride, or do they just float alongside?" },
      },
      again = { { id = "h_again", text = "More questions? Good, because questions now are cheaper than falls later." } },
      choices = {
        { text = "Teach me to ride.", next = "BUSINESS", when = { any = { { race = "Human" }, { reputation = { faction = "Stormwind", min = "exalted" } } }, minLevel = 40 } },
        { text = "The riding must be the hardest part.", next = "hardest" },
        { text = "You make people wait a long while before they ride.", next = "wait" },
        { text = "Can a priest ride like a knight?", next = "priest", when = { class = "PRIEST" } },
        { text = "Do mages really give up on riding?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "I doubt you'd put someone like me on one of your horses.", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Can a warrior fight from the saddle, Randal?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Will a horse ride beside a hunter's beast?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "I'd guess paladins ride differently from other folk, Randal.", next = "xapala", when = { class = "PALADIN" } },
        { text = "Why should I ride a horse when I can run as a cat?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Can you teach me to ride quietly anyway, Randal?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "A shaman will never ride like a cavalryman, Randal.", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good day.", next = "END" },
      },
    },
    hardest = {
      lines = { { id = "hd_default", text = "Not the riding, the stopping. Everyone wants to go fast, and nobody practises stopping until there's a wall." } },
      choices = {
        { text = "How do you practise stopping?", next = "hardest_stop" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hardest_stop = {
      lines = { { id = "hs_default", text = "With a wall that's further away than you think, then a bit nearer, and then, once, by surprise. That's the lesson." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
    wait = {
      lines = { { id = "w_default", text = "A horse doubles how fast you get into trouble. I'd like you to have practised getting out of it on foot first." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { affinity = 1 } } },
    },
    priest = {
      lines = { { id = "p_default", text = "Better, usually. Knights ride to arrive, but priests ride to arrive in one piece, with something left to heal the knights." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { affinity = 2 } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I fell off a lot when I was young, and now I teach so other people fall off less." } },
    advice = { { id = "tp_ad", text = "Look where you want to go, not at the thing you want to miss. Horses follow your eyes." } },
    trade = { { id = "tp_tr", text = "Riding lessons, or one lesson, really; the rest you learn by falling." } },
    _none = { { id = "tp_none", text = "Not my field, I'm afraid. Ask me about saddles." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Faire has a fellow who rides standing up on two horses at once, and every pupil I teach wants to try it. I tell them to learn sitting down first." } },
    wildhammer = { { id = "tp_wildhammer", text = "The Wildhammer ride gryphons with hardly a strap between them and the sky, and I'd trade my best mare for one lesson. Horses are hard enough, mind." } },
    second_war = { { id = "tp_second_war", text = "My father rode with the knights in the Second War and came home with one good leg. He still taught me to ride better than anyone I've met since." } },
  },
}
