-- Kargath's traders: Greth (stable master) and Sranda (light armor and weapons).
-- Voice: bibles/kargath_traders.md
local P = RPGDialogueAPI:Pack("rpgd.badlands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Greth, stable master
---------------------------------------------------------------------------
P:NPC {
  key = "greth", id = 10058, name = "Greth", title = "Stable Master",
  bible = "bibles/kargath_traders.md", role = "stablemaster", tier = "service",
  communities = { "kargath" }, temper = { "gruff", "steady" }, values = { "practical", "loyal" },
  notices = { "pet", "class" },

  impression = {
    first = "He measures every beast by how thirsty it looks.",
    third = "{name} met Greth, the stable master at Kargath.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back, and your beast looks well fed and watered. I like you, {class}, so bring it here to the deep trough." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back with that beast, and it looks thirsty. I'll care for it, but I won't say a kind word to you." },
    { id = "g_default", text = "Bring the beast into the shade, and let it drink before you do, because out here the beast comes first." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, and your beast's still alive, so you're doing something right." },
    { id = "g_noon", when = { timeOfDay = "day" }, text = "The sun's high, so keep the beast out of it, or you'll be carrying it home." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Your {pet}'s tongue is hanging out a mile, so let it at the trough before we say anything else." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "You'll want your beast kept cool while you're off in the canyons. I've got the shade for it." },
  },

  start = "hello",
  nodes = {
    gw_wolves = {
      lines = {
        { id = "gww_default", narr = "He nods toward a wolf with a bandaged foreleg, lying in the deepest shade.", text = "Some come back hurt, and some come back alone, carrying nobody. The Dark Irons at Angor fight with fire and black powder, and a wolf has no sense of what a bomb is until it's too late. That one came back with his rider across his back, and he wouldn't let anyone take the body off him for an hour." },
      },
      choices = {
        { text = "How do you mend a wolf burned by powder?", next = "gw_wo_mend" },
        { text = "What became of him after his rider died?", next = "gw_wo_rider" },
        { text = "Wolves have always fought beside orcs. It's their honor too.", next = "gw_wo_old", fx = { align = { order = 1 } } },
        { text = "Fire and black powder are no place for a wolf.", next = "gw_wo_spare", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else, Greth.", next = "BACK" },
      },
    },
    gw_wo_mend = {
      lines = {
        { id = "gwwm_default", text = "Grease from the cook's pot, a clean wrap, and no water on the burn for the first day, though it breaks my heart to keep it from them in this heat. The fur grows back patchy and the wolf flinches at loud noises after, but most of them live. The ones that don't have usually lost too much blood before they reach me." },
      },
      choices = {
        { text = "You save more than most would.", next = "BACK", reply = "Not enough. But more than none, aye.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    gw_wo_rider = {
      lines = {
        { id = "gwwr_default", text = "He belongs to nobody now, and he won't take another rider. The grunts call him Old Smoke, because he still smells of the powder, and he follows me around the pens as though I owe him something. Maybe I do, for I'm the one who sent him to that rider fit and strong." },
      },
      choices = {
        { text = "Then he's yours now.", next = "BACK", reply = "Aye, I suppose he is. He decided that before I did.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    gw_wo_old = {
      lines = {
        { id = "gwwo_default", narr = "He stands a little straighter.", text = "Aye, that's the Frostwolf way, and the old way of the clans before that. A wolf runs into battle beside his orc because he chooses to, and a good one would be ashamed to be left behind. I only ask that the warriors bring them back, living or dead, so I can do right by them." },
      },
      choices = {
        { text = "That's a fair thing to ask.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    gw_wo_spare = {
      lines = {
        { id = "gwws_default", text = "Maybe not, and there are days I'd keep every wolf here in the shade if I could. But the Warlord fights with what he has, and a grunt on foot against a Dark Iron with a rifle is a dead grunt. So I mend them, and I send them back, and I don't pretend to like it." },
      },
      choices = {
        { text = "Nobody should have to like it.", next = "BACK", reply = "No. Only the Dark Irons, and they like anything that burns." },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I'm Greth, and I keep the stables here at Kargath. There's not much water in the Badlands, so every drop goes to the beasts first and the grunts second, and the grunts complain about it." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "A hunter, out here in the heat, and you'll know as well as I do what this sun does to a beast. Do you want it stabled, or brought out?" },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "A tauren, and you're sweating like the rest of us, I see. Even the plains of Mulgore have more water than this place, so I'm told." },
      },
      again = {
        { id = "h_again", text = "The trough needs filling. Speak while I fill it." },
        { id = "h_again2", text = "Stay in the shade while we talk." },
      },
      choices = {
        { text = "Do the war wolves come back hurt from fighting the Dark Irons?", next = "gw_wolves" },
        { text = "I need to stable a beast.", next = "BUSINESS" },
        { text = "Where does Kargath get its water?", next = "water" },
        { text = "What's dangerous out there for a beast?", next = "wilds" },
        { text = "Do you think we should tame the wild things here?", next = "tame" },
        { text = "My beast never seems thirsty.", next = "xhunter", when = { class = "HUNTER" } },
        { text = "Which beast does best in the Badlands?", next = "gt_best" },
        { text = "Where were you before Kargath, Greth?", next = "gt_frost" },
        { text = "What do you feed the beasts out here?", next = "w9_feed" },
        { text = "I'll leave you to it.", next = "END" },
      },
    },

    w9_feed = {
      lines = {
        { id = "w9_feed_d", text = "Coyote, when the hunters bring it in, and a mash of Grawl's grain soaked in whatever water we can spare. A wolf will eat anything, a raptor will eat anything that moves, and a kodo will eat nothing at all until you've apologised for the Badlands." },
        { id = "w9_feed_v1", when = { race = "Tauren" }, text = "Coyote and mash, mostly, though you'll know a kodo eats nothing at all out here until you've talked it round. Your people's beasts sulk in this heat worse than any wolf, and I don't blame them for it." },
      },
      choices = {
        { text = "How do you apologise to a kodo?", next = "w9_feed2" },
        { text = "Who taught you to talk a kodo round?", next = "w9_feed2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    w9_feed2 = {
      lines = { { id = "w9_feed2_d", text = "Shade, cool water on the neck and a lot of patience, which I learned from a tauren who passed through and laughed at me for trying to shout one into eating. Shouting works on grunts, not on kodo, and some days I'm not sure it works on grunts." } },
      choices = {
        { text = "Wise advice from a tauren.", next = "BACK", reply = "Aye. I owe him, and I tell every kodo so." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    gt_best = {
      lines = {
        { id = "gt_best_1", text = "The raptor, for it was born for dry country and hot sun, and it drinks less than any wolf. The Darkspear ride them, and I have two in the back pen, though they bite more than they should." },
      },
      choices = {
        { text = "Raptors bite more than wolves?", next = "gt_raptor" },
        { text = "I'm a troll. Raptors are our pride.", next = "BACK", reply = "And rightly so, but a raptor only tolerates its rider. A wolf will die for you.", when = { race = "Troll" } },
      },
    },
    gt_raptor = {
      lines = {
        { id = "gt_raptor_1", text = "Much more, for a raptor does not love its rider, it only tolerates him. A wolf will die for you, but a raptor will only carry you, and in this heat, carrying is what matters." },
      },
      choices = {
        { text = "Carrying is enough.", next = "BACK" },
        { text = "Let me take this another way, Greth.", next = "BACK" },
      },
    },
    gt_frost = {
      lines = {
        { id = "gt_frost_1", text = "From the Frostwolves, long ago, where I tended the wolves in the snow of Alterac. Thrall's people sent me south when Kargath needed someone who knew beasts, and I have been sweating ever since." },
      },
      choices = {
        { text = "Do you miss Alterac?", next = "gt_miss" },
        { text = "A wolf-keeper in the desert. Strange path.", next = "BACK" },
      },
    },
    gt_miss = {
      lines = {
        { id = "gt_miss_1", text = "Every summer, when the spring runs low and the wolves pant in the shade. But the beasts here need me more than the beasts there, and a good keeper goes where he is needed." },
      },
      choices = {
        { text = "That's an honourable choice.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this another way, then.", next = "BACK" },
      },
    },

    water = {
      lines = { { id = "wa_default", text = "From a spring in the rocks behind the town, which runs slow and gets slower every summer, and from the barrels the wind riders bring up when they can spare the weight. Warlord Goretooth says we'll find more, and I say we'd better." } },
      choices = {
        { text = "What happens if the spring runs dry?", next = "water_dry" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    water_dry = {
      big = true,
      lines = { { id = "wad_default", text = "Then the beasts go first, back to Orgrimmar, because I won't watch them die of thirst for the sake of a flag. The Warlord might keep the grunts here, but he'll be keeping them without wolves." } },
      choices = {
        { text = "The beasts come first. You're right, Greth.", next = "BACK", reply = "At least someone sees sense. The Warlord will curse me for it, but he can curse me from the back of a living wolf.", fx = { align = { light = 1 } } },
        { text = "The outpost comes first. The beasts can suffer with us.", next = "BACK", reply = "Carry the grunts' packs yourself when the wolves drop, and we'll see how far you get.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    wilds = {
      lines = { { id = "wi_default", text = "Buzzards, which won't attack a healthy beast but will follow a sick one for a day, waiting. Then there are the coyotes, which hunt in packs, and the basilisks in the hills, which turn a beast to stone if it looks at them too long." } },
      choices = {
        { text = "Turn it to stone?", next = "wilds_basilisk" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    wilds_basilisk = {
      lines = { { id = "wib_default", text = "Near enough, aye, they stiffen up and won't move for an hour, and in this sun an hour is a long time. Keep your beast's eyes down, if you can, and don't let it stare back." } },
      choices = { { text = "I'll remember that. Something else.", next = "BACK", fx = { trait = { patient = 1 } } } },
    },

    tame = {
      lines = { { id = "ta_default", text = "Some say the coyotes would make good hunting beasts, if anybody had the patience, and I've seen a hunter or two try it. The buzzards, though, I'd leave to the sky, because nobody wants a pet that's always waiting for them to die." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },

    xhunter = {
      lines = { { id = "xh_default", text = "Then it's hiding it, because every beast in the Badlands is thirsty all the time. Water it before you leave, and again when you stop, and you'll have it longer." } },
      choices = { { text = "Good advice. Something else.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I tended wolves for the Frostwolves once, a long time ago, before I came south. I miss the snow, some days, but the beasts here need me more." } },
    _none = { { id = "tp_none", text = "I know beasts and water, and not much else. Ask the Warlord." } },
  },
}

---------------------------------------------------------------------------
-- Sranda, light armor and weapons
---------------------------------------------------------------------------
P:NPC {
  key = "sranda", id = TODO_NPC("Sranda"), name = "Sranda", title = "Light Armor & Weapons Merchant",
  bible = "bibles/kargath_traders.md", role = "vendor", tier = "service",
  communities = { "kargath" }, temper = { "brisk", "sharp" }, values = { "practical", "ambitious" },
  notices = { "class", "kit" },

  impression = {
    first = "She sizes up whether each customer will live to come back.",
    third = "{name} met Sranda, who sells light armor and weapons at Kargath.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Still breathing, and still buying from me. I'll let you see the blades I keep under the counter for those who live." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You came back, unfortunately. Buy what you need, and don't haggle, because my patience is thinner than my leather." },
    { id = "g_default", text = "Light armor, sharp weapons, and fair prices, so if you're here to haggle, go and haggle with the buzzards." },
    { id = "g_back", when = { metBefore = true }, text = "You came back, which means the last thing I sold you did its job. Good." },
  },

  notice = {
    { id = "n_plate", cat = "class", when = { class = { "WARRIOR", "PALADIN" } },
      text = "All that plate, in this sun. Drink twice what you think you need, and don't say nobody warned you." },
    { id = "n_lw", cat = "craft", when = { profession = "Leatherworking" },
      text = "You work leather yourself, by your hands. Then you know why I oil mine every morning out here." },
    { id = "n_rogue", cat = "class", when = { class = { "ROGUE", "HUNTER", "DRUID" } },
      text = "Leather, for you, and light, because in this heat you'll want to move. I've got just the thing." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.3 } },
      text = "That gear's falling apart, and the sun will finish it off if the Dark Irons don't. Let's see about replacing it." },
  },

  start = "hello",
  nodes = {
    sq_stock = {
      lines = {
        { id = "sq_stock_d", narr = "She drums her fingers on the counter, as if counting crates.", text = "Half of it comes in by wind rider from Orgrimmar, packed in straw and overpriced before it lands. The rest I make or mend myself, from basilisk hide and coyote leather and whatever the scouts carry back from the ridge. A good part of that comes off the dead, and I don't pretend otherwise." },
      },
      choices = {
        { text = "You work basilisk hide yourself?", next = "sq_hide" },
        { text = "What do the scouts carry back from the ridge?", next = "sq_ridge" },
        { text = "Gear from the fallen belongs to the Force's quartermaster.", next = "sq_quarter", fx = { align = { order = 1 } } },
        { text = "Whoever finds it in the dust has earned it.", next = "sq_finder", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    sq_hide = {
      lines = { { id = "sq_hide_d", text = "At night, when the heat's off and the flies have gone to sleep. Basilisk scale is too stiff for a jerkin, but it makes a fine bracer, and it turns a knife better than anything Orgrimmar sends me. I scrape it with a river stone, because a steel blade just slides off." } },
      choices = {
        { text = "I'd like a pair of those bracers someday.", next = "BACK", reply = "Then live long enough to come back for them.", fx = { affinity = 1 } },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    sq_ridge = {
      lines = { { id = "sq_ridge_d", text = "Dark Iron gear, mostly, and it's good work, I'll give the dwarves that much. I strip the runes off anything that looks cursed and sell the rest at a fair price, because a Dark Iron axe cuts a Dark Iron throat just as well as it ever cut ours." } },
      choices = {
        { text = "There's a kind of justice in that.", next = "BACK", reply = "There's profit in it, which is the kind of justice I prefer." },
        { text = "I'd rather talk of something else.", next = "BACK" },
      },
    },
    sq_quarter = {
      lines = { { id = "sq_quarter_d", text = "Straight to the Warlord, every piece, first thing. He takes what the grunts need and sells me the rest, and I sell it back to them, and everyone pretends that's an efficient way to run a war. It is, more or less, because nobody fights over a dead orc's boots." } },
      choices = {
        { text = "Order keeps the peace, even over boots.", next = "BACK", reply = "It does. Kargath has enough fights without starting them over the dead.", fx = { affinity = 1 } },
        { text = "Let me ask about something different.", next = "BACK" },
      },
    },
    sq_finder = {
      lines = { { id = "sq_finder_d", text = "You've never seen two grunts beat each other bloody over a dead orc's belt buckle, which I have, twice, in this very yard. The Warlord takes the gear first so it doesn't happen again, and I'll not argue with him, whatever I think of his prices." } },
      choices = {
        { text = "Maybe the grunts had the right of it.", next = "BACK", reply = "Maybe. Neither of them could walk for a week, so they both lost." },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    kargath = {
      lines = {
        { id = "ka_default", text = "It's an outpost, not a market, and that suits me, because every soul here needs what I sell. Grawl has the general goods, Greth has the stables, and Shul'kar has the inn, so between us nobody leaves Kargath short." },
      },
      choices = {
        { text = "A good blade sold at a fair price comes back as a customer.", next = "BACK", reply = "Exactly. The dead don't buy twice, so I sell things that keep them alive.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell junk to the doomed ones. They won't be back to complain.", next = "BACK", reply = "How practical of you. I won't do it, but I'll admit the thought is very tidy.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "And the soldiers? Do they buy?", next = "kargath_force" },
        { text = "Orgrimmar wasn't enough for you?", next = "kargath_why" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    kargath_force = {
      lines = {
        { id = "kf_default", text = "The scouts do. Razal'blade buys my soft leathers and complains I won't bargain, and Galamav wants bowstrings that don't dry out. Gargal buys nothing, because he thinks plate is a point of honour, and he sweats for it." },
      },
      choices = {
        { text = "Let me see what the scouts wear.", next = "BUSINESS" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    kargath_why = {
      lines = {
        { id = "kw_default", text = "In the Drag there were six of us selling the same jerkin and cutting each other's prices to the bone. Out here there's one of me, and a war next door. A merchant goes where she's needed, and I'm needed here." },
      },
      choices = {
        { text = "A sharp eye for an opening.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    gorge = {
      lines = {
        { id = "go_default", text = "A few every week, heading west through the pass with too much on their backs. I tell them all the same thing: the Gorge is hotter than here, the Dark Irons work slaves in the Cauldron, and nobody sells water past the gate." },
      },
      choices = {
        { text = "Do they listen?", next = "gorge_listen" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    gorge_listen = {
      lines = {
        { id = "gl_default", text = "The ones who come back do. The Thorium Brotherhood keeps a camp up at Thorium Point, I hear, and they'll trade with anyone, so there's that much comfort if you get that far." },
      },
      choices = {
        { text = "Then I'll buy light before I go.", next = "BUSINESS" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhunter = {
      lines = {
        { id = "xh_default", text = "You want horn and sinew, not plain wood, and a string you wax every night. I keep the good ones wrapped in the cellar, because a bow left on the rack here cracks within the month." },
      },
      choices = {
        { text = "Bring one up from the cellar.", next = "BUSINESS" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Sranda, and I sell light armor and weapons, the kind that won't cook you inside it when the sun's at its height. The heavy plate's for fools in the Badlands, and I've buried a few of them." },
        { id = "h_rogue", when = { class = "ROGUE" },
          text = "I can always tell a rogue, and I've got daggers and leather for you, and I won't ask what you'll be doing with them. Just pay before you vanish." },
        { id = "h_forsaken", when = { race = "Scourge" },
          text = "One of the Forsaken, and the heat doesn't bother you, I suppose, since you don't sweat. You still need armor, though, because the Dark Irons still have axes." },
      },
      again = {
        { id = "h_again", text = "Make it quick; it's hot." },
        { id = "h_again2", text = "Make it worth the shade you're standing in." },
        { id = "h_again3", text = "Get into the shade while you talk." },
      },
      choices = {
        { text = "Show me what you've got.", next = "BUSINESS" },
        { text = "Where does your stock come from, this far from anywhere?", next = "sq_stock" },
        { text = "What's the heat do to armor?", next = "heat" },
        { text = "Who buys from you?", next = "buyers" },
        { text = "Why don't you haggle?", next = "haggle" },
        { text = "I need something quiet.", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Kargath isn't much of a market.", next = "kargath" },
        { text = "You get travellers bound for the Searing Gorge.", next = "gorge" },
        { text = "I need a bow that survives this sun.", next = "xhunter", when = { class = "HUNTER" } },
        { text = "You size up every customer, don't you?", next = "w9_size" },
        { text = "I'll be going.", next = "END" },
      },
    },

    w9_size = {
      lines = { { id = "w9_size_d", text = "Can't help it, and I'm usually right. One look tells me who'll be back next week for a new blade, and who'll be a name the scouts mention once and never again, and I sell to both the same, but I don't let myself get fond of the second kind." } },
      choices = {
        { text = "Which kind am I?", next = "w9_size2" },
        { text = "That's a cold way to run a stall.", next = "BACK", reply = "Cold keeps you sane in Kargath. I've sold the same boots to three grunts, and only the third lived to wear them out." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    w9_size2 = {
      lines = { { id = "w9_size2_d", text = "You came back, so you're the first kind, for now. Cold keeps you sane in Kargath, because I've sold the same pair of boots to three grunts in a row, and only the third one lived to wear them out." } },
      choices = {
        { text = "Then I'll wear these out.", next = "BACK", reply = "Do that, and I'll sell you the next pair at the same price." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    heat = {
      lines = { { id = "he_default", text = "Cracks leather, warps the wood on a bow, and turns plate into an oven, so the grunts who wear it come back half cooked. I sell to the ones who learn that lesson early." } },
      choices = {
        { text = "How do you keep your stock from cracking?", next = "heat_stock" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    heat_stock = {
      lines = { { id = "hes_default", text = "Oil, shade and a cool cellar dug into the rock under the inn, which Shul'kar the innkeeper lets me use for a share of the profits. It's the coolest place in Kargath, and the leather likes it better than I do." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },

    buyers = {
      lines = { { id = "bu_default", text = "Scouts, mostly, and the Expeditionary Force's runners, and anyone heading into the Searing Gorge who's got sense. Now and then a Forsaken comes through from the north and buys a dagger and looks at me like I'm the strange one." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    haggle = {
      big = true,
      lines = { { id = "ha_default", text = "Haggling is a game, and I have no time for games where slow people die. My price is fair. If you don't like it, the next merchant is a day's walk in any direction. Enjoy the walk." } },
      choices = {
        { text = "A fair price for everyone. That's honest trade.", next = "BACK", reply = "You'd be surprised how few people see it that way. Buy what you need and keep your coin for the road.", fx = { align = { honor = 1 } } },
        { text = "No other merchant? Then you could charge double.", next = "BACK", reply = "I could, and then nobody would trust my prices again. A fair price is how I stay in business when the road gets dangerous.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    xrogue = {
      lines = { { id = "xr_default", text = "I've got leather that's been worked until it's soft as cloth, and a dagger with a blackened blade that won't catch the sun. Use them well, and come back alive so you can buy more." } },
      choices = { { text = "That's the plan. Something else.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I sold armor in Orgrimmar's Drag before I came out here. The prices were better there, but the customers didn't need me as much." } },
    _none = { { id = "tp_none", text = "I sell armor and weapons, not news. Ask Shul'kar at the inn." } },
  },
}
