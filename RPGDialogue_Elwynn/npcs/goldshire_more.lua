-- More of Goldshire: Tomas in the Lion's Pride kitchen, Kira Songshine on the roads,
-- and two of the town's children, Bo and Matt. Voice: bibles/goldshire_more.md
local P = RPGDialogueAPI:Pack("rpgd.elwynn")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Tomas: the inn's cook and cooking trainer, in the back room near Toddrick.
-- (Forever: ends Camping 101: Cooking.)
P:NPC {
  key = "tomas", id = TODO_NPC("Tomas"), name = "Tomas", title = "Cook",
  bible = "bibles/goldshire_more.md", role = "trainer", tier = "service", communities = { "goldshire" },
  temper = { "warm" }, values = { "craft", "kind" }, notices = { "hunger", "craft", "lock_shadow" },
  impression = {
    first = "He asked whether I'd eaten before he asked my name.",
    third = "{name} met Tomas, the cook in the back of the Lion's Pride Inn, who teaches cooking to anyone who'll stand still long enough.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Good, you're back! Come and taste this; I'd value a fellow cook's opinion." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll teach you, since every cook deserves the lesson. Liking you isn't on the menu." },
    { id = "g_pot", text = "Mind the pot, it spits. Come in, if you can stand the heat." },
    { id = "g_cook", when = { profession = "Cooking" }, text = "A fellow cook! I can tell by the burns on your fingers; they never quite go away." },
  },
  notice = {
    { id = "n_hunger", cat = "hunger", when = { durability = { max = 0.3 } },
      text = "You look like a long day and no supper. There's bread on the board; nobody here counts the crusts." },
    { id = "n_craft", cat = "craft", when = { profession = "Cooking" },
      text = "Cooking's a lifelong pursuit, and I can see you've started on it. Show me your knife hand sometime and I'll tell you how far along you are." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "My dough's gone flat in the bowl since you walked in, and bread doesn't sulk for no reason. I don't blame you for your trade, but I'd thank you to stand by the door until the loaves are in." },
  },
  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I cook for everyone who's hungry, because a full belly makes for a kinder world, and I'd guess your spirits would agree." } },
      choices = {
        { text = "A cook should never serve what he wouldn't eat himself.", next = "BACK", reply = "Never! That's the first rule of my kitchen, and the last.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Old meat tastes fine with enough pepper on it.", next = "BACK", reply = "Fine until supper's over, friend. I've seen that pepper trick put a whole table abed.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "A full belly and a kind heart. That's good work, Tomas.", next = "BACK", reply = "That's all a cook's after, and it's nice to hear somebody say it. Sit down and I'll fill you a bowl.", fx = { align = { light = 1 } } },
        { text = "Charge more. Kindness doesn't pay the butcher.", next = "BACK", reply = "Every week someone tells me that, and every week I don't listen. A hungry man pays in other ways.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "It keeps you alive, I'll grant that, but it tastes of nothing at all, like eating a cloud with a crust. Real food takes time and fire and a cook who cares, and that's why the Lion's Pride is full every night and your conjured loaves aren't." } },
      choices = {
        { text = "You're right. Nothing beats a proper meal.", next = "BACK", reply = "There's a customer who knows good food! Sit, and I'll prove it with the stew.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Conjured food fills me just the same, Tomas.", next = "BACK", reply = "It fills the belly, aye, but it doesn't fill the heart. Come back when you're tired of eating clouds.", fx = { align = { order = -1 } } },
        { text = "Let me take this another way, Tomas.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Barley soup, mushroom pie and a pumpkin mash from the Brackwells' field that the regulars pretend not to like. Toddrick the butcher calls it rabbit food, but the bowls come back empty, so I don't listen to Toddrick." } },
      choices = {
        { text = "The land gives plenty without killing. Your mash proves it.", next = "BACK", reply = "I'll tell Toddrick a druid said so. He'll grumble into his cleaver.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Hunting is part of the wild too. I'll take the stew.", next = "BACK", reply = "Then the boar stew's your bowl, and it's a good one tonight. Toddrick will be pleased.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Something warm and heavy that stays put, like boar stew with a heel of Kira Songshine's bread. Don't eat the spiced chili before you fight, mind, or you'll regret it at the worst moment." } },
      choices = {
        { text = "A warm stew, then, and I'll mind the chili.", next = "BACK", reply = "Wise choice, and the chili will still be here after. Come back hungry.", fx = { align = { order = 1 } } },
        { text = "I'll eat whatever's quick and get moving.", next = "BACK", reply = "By Fargodeep you'll be hungry again and wishing you'd sat. Take a roll at least.", fx = { align = { order = -1 } } },
        { text = "Let me take this another way, Tomas.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Boar ribs, roasted slow, or a bear steak if you can get one fat enough. The Stonetusks near the Stonefield farm are the best for it, and Ma Stonefield will thank you for taking them too." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Boar ribs, roasted slow, or a bear steak if you can get one fat enough. Your {pet} will want the scraps, I suppose, so bring it by the kitchen door, not through the common room." },
      },
      choices = {
        { text = "I'll bring you what I hunt and waste none.", next = "BACK", reply = "That's how it should be, and I'll pay you fair for every rib. Ma Stonefield will be glad too.", fx = { align = { honor = 1 } } },
        { text = "I'll keep the best for myself and sell you the rest.", next = "BACK", reply = "Fair enough, but keep a rib for me, and I'll make it worth your while. The regulars will thank you.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Quiet feet, that's what I noticed. The loud ones knock over pots, while the quiet ones at least taste the stew before they steal it. Truth be told, I'd rather feed you than lose a ladle, so sit and I'll fill a bowl." } },
      choices = {
        { text = "I'll pay for the stew, Tomas, and leave your ladles be.", next = "BACK", reply = "Thank you, and the ladles thank you too. There's an extra dumpling in it for you.", fx = { align = { honor = 1 } } },
        { text = "Free stew's the best kind. I'll take the bowl and go.", next = "BACK", reply = "Take it, and leave the bowl on the step when you're done. I'll count it a fair trade.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Chanting, mostly, and once a laugh that wasn't anybody's, which put me off my bread for a week. I don't blame you for your trade, but I'd thank you to keep it on your side of the wall." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Chanting, mostly, and once a laugh that wasn't anybody's, which put me off my bread for a week. Now that I see your demon watching me through the larder door, I've a fair idea whose laugh it was, so I'd thank you to keep it on your side of the wall." },
      },
      choices = {
        { text = "Whatever laughed, I'll see it never troubles your kitchen.", next = "BACK", reply = "I'd be grateful, though I'll not ask how. My bread's been suffering for it.", fx = { align = { light = 1 } } },
        { text = "A cook should learn not to listen through walls.", next = "BACK", reply = "Easy to say when it's not your bread going stale from fright. I'll keep my ears where they are, thanks.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Sundays, when the inn's quiet, I make a pot of barley for the Westfall families camped behind the stable. Farley pretends not to notice, they pretend they were only passing, and nobody's pride gets hurt." } },
      choices = {
        { text = "That's holy work, Tomas, whatever you call it.", next = "BACK", reply = "I call it soup, and it's nobody's business but mine. Kind of you to say, all the same.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Feed them once and they'll never leave the stable.", next = "BACK", reply = "They'll leave when they've somewhere to go, and not before. Until then, they'll have barley.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else, Tomas?", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Plain bread and whatever's in the pot, and he says grace so long the steam's gone off it. I made him a proper roast once, with gravy, and he gave it to a farmer's boy at the next table and ate the bread himself." } },
      choices = {
        { text = "Wilhelm's right. A paladin should take the least.", next = "BACK", reply = "He'd agree with you, and he'd still be hungry. I've stopped making him roasts.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "He should eat the roast. A paladin needs his strength.", next = "BACK", reply = "I told him the same, and he just smiled at me. I'll keep trying with the gravy.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest in my kitchen. If you're here to bless the stew, go ahead, because it could use all the help it can get." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "One of Wilhelm's paladins! You'll eat like three men after a day of Wilhelm's drills, I know, because he sends his students down to me hungry." },
        { id = "h_default", text = "I'm Tomas, and I cook for the Lion's Pride. Toddrick cuts the meat, Dobbins pours, and I'm the one who makes it all worth eating." },
        { id = "h_camp", tags = { "news" }, when = { questActive = TODO_QUEST("Camping 101: Cooking") },
          text = "Sam Sarsaparilla sent you from the road, didn't he? Good, because a camp starts with a fire, and a fire's no use to anyone who can't cook over it." },
        { id = "h_camp_done", when = { questDone = TODO_QUEST("Camping 101: Cooking") },
          text = "How's that campfire of yours? Cook more and you'll learn to build bigger ones, and then you'll have friends wherever you sit down." },
        { id = "h_toddrick", when = { heardLine = "toddrick.h_default" },
          text = "Toddrick told you Farley does the cooking? Farley stirs a pot once a year and talks about it all winter. I let him have it." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf in my kitchen, and you'll be judging the ale before the food, I expect. Dobbins handles the ale; I'll stand by the stew." },
        { id = "h_back", when = { metBefore = true }, text = "Back again? Taste this and tell me it wants more salt. Everyone says that, and they're always right." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "You came into my kitchen without a sound, and that's the only way I'd ever let a rogue in here, so mind the knives on the board, because they're counted." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "You've come up from below, haven't you? The cellar stairs are right beside my larder, and I hear things on that side of the wall I'd rather not." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Hungry, warrior? You'll eat like three men, I expect, and I'll cook for three, and we'll both be happy." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Hunter, here's a bargain! Bring me boar and bear, and I'll make you something that'll keep you out in the cold for days." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "A night elf in my kitchen! Have you eaten? You look like someone who's been living on nuts and dew, and I've a stew on." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "Mage, I'm warning you! Don't you dare conjure bread in my kitchen, because nothing you make will ever taste like mine." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Shaman, come in! Have you eaten? Sit down, I've a stew on, and your spirits can smell it from the back room." },
      },
      again = {
        { id = "h_again", text = "Talk while I chop; the onions won't wait." },
        { id = "h_again2", text = "Hand me that spoon while you think." },
      },
      choices = {
        { text = "Teach me to cook.", next = "BUSINESS" },
        { text = "What's the first thing a new cook should learn?", next = "first" },
        { text = "Where does the meat come from?", next = "meat" },
        { text = "Sam Sarsaparilla sent me about a campfire.", next = "camp", when = { questActive = TODO_QUEST("Camping 101: Cooking") } },
        { text = "I've cooked for an abbey full of novices.", next = "abbey", when = { origin = "human_abbey_novice" } },
        { text = "Why would a rogue be welcome in your kitchen?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "What do you hear through your larder wall?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "What should a warrior eat before a long fight?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "What would you cook from what I hunt?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "I'd wager you cook for those who can't pay, Tomas.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "What does Brother Wilhelm eat, Tomas?", next = "xapala", when = { class = "PALADIN" } },
        { text = "I'd guess you cook a few things without meat, Tomas.", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "You don't think much of conjured food, Tomas.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "You seem to cook for everyone who passes through, Tomas.", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Just smelling the stew.", next = "END" },
      },
    },
    first = {
      lines = { { id = "f_default", text = "Wolf meat. It's tough and it's everywhere, and if you can make a wolf taste like supper, you can cook anything in Elwynn." } },
      choices = {
        { text = "And after wolf?", next = "first_boar" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    first_boar = {
      lines = { { id = "fb_default", text = "Boar, roasted slow, then eggs once you can find them without a hen chasing you off. After that it's practice, and practice, and a few burnt suppers." } },
      choices = {
        { text = "Burnt suppers are still suppers.", next = "BACK", fx = { trait = { witty = 1 }, affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    meat = {
      lines = { { id = "m_default", text = "From Toddrick the butcher, and he gets it from the farms and from adventurers who bring in more boar than they know what to do with. I've never turned away a fresh haunch." } },
      choices = {
        { text = "And the farms that sell to you?", next = "meat_farms" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    meat_farms = {
      big = true,
      lines = { { id = "mf_default", text = "Fewer every year. There were Westfall folk who sold me their pigs, and now some of them come through the back door asking for scraps. I give them what I can, and Farley pretends not to see." } },
      choices = {
        { text = "Then you're doing right by them.", next = "BACK", reply = "I hope so, and it's good to hear somebody say it. The scraps are better than nothing.", fx = { affinity = 1, align = { light = 1 }, learn = { "westfall" } } },
        { text = "Scraps at the back door only keep them coming.", next = "BACK", reply = "Then they'll keep coming, and they'll keep eating. I'd rather that than the alternative.", fx = { align = { light = -1 }, learn = { "westfall" } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    camp = {
      lines = { { id = "c_default", text = "Then learn your first recipes from me and you'll be able to lay a fire anywhere in the wild. It's only the basics, mind; a small fire and not much around it." } },
      choices = {
        { text = "Teach me, then.", next = "BUSINESS", fx = { learn = { "camping" } } },
        { text = "Something else first.", next = "BACK", fx = { learn = { "camping" } } },
      },
    },
    abbey = {
      lines = { { id = "a_default", text = "Porridge for forty, I'll wager, and thanked by none of them. Welcome to the trade, friend; it doesn't get more grateful, but it gets tastier." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { affinity = 2 } } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I'm the cook at the Lion's Pride. I've been in this back room so long the smoke's in my hair for good." } },
    advice = { { id = "tp_ad", text = "Eat before you fight, not after. Hungry folk make bad choices, and dead folk make none." } },
    camping = { { id = "tp_camping", text = "A fire's the heart of any camp, and any cook can build one. Everything else just sits around it.", next = "camp" } },
    lions_pride = { { id = "tp_lions", text = "Farley owns it, Melika runs it, and I feed it. Ask anyone which of us they'd miss first." } },
    _none = { { id = "tp_none", text = "I couldn't tell you. Ask me about stew and I'll talk till the pot boils dry." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "When the Faire's in Goldshire I cook for twice the room on half the sleep, and their folk eat anything that sits still long enough. I've grown fond of them for it." } },
    booty_bay = { { id = "tp_booty_bay", text = "A goblin from Booty Bay sold me a crate of jungle spices that turned out to be red dirt and pepper. I bought a second one anyway, because the pepper was good." } },
    scourge = { { id = "tp_scourge", text = "They say the plague in Lordaeron came in sacks of grain, so I bake with Elwynn wheat and nothing else. Toddrick laughs at me for it, but he eats the bread." } },
    holy_light = { { id = "tp_holy_light", text = "I say grace over every pot, because the Light knows I need the help with the stew some nights." } },
  },
}

-- Kira Songshine: the traveling baker on Elwynn's roads.
P:NPC {
  key = "kira", id = TODO_NPC("Kira Songshine"), name = "Kira Songshine", title = "Traveling Baker", gender = "female",
  bible = "bibles/goldshire_more.md", role = "vendor", tier = "service", communities = { "goldshire" },
  temper = { "cheerful" }, values = { "practical" }, notices = { "hunger", "weary", "lock_shards" },
  impression = {
    first = "She sold me a loaf before I'd quite decided to buy one.",
    third = "{name} met Kira Songshine, the baker who walks the roads around Goldshire selling bread and drink.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back! There's a warm loaf at the top of the basket, and I've been hoping you'd come along this road." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Bread's a copper a loaf, same as for anyone. Buy what you need and walk on, please." },
    { id = "g_bread", text = "Fresh bread, sweet water, and a smile thrown in! You won't find better between here and the city." },
    { id = "g_road", when = { metBefore = true }, text = "Twice in one week! Either you like my bread or you keep walking the same road I do." },
    { id = "g_flirt", when = { flirt = true, chance = 0.4, ["not"] = { npcFlag = "kira_flirt_no" } }, cooldown = "2d",
      text = "Fresh bread and a fresh face on my road, and I'll admit I'm gladder of the second. Don't tell the bread." },
    { id = "g_flirt_yes", when = { flirt = true, npcFlagBefore = "kira_flirt_yes" }, priority = 8, cooldown = "1d",
      text = "There's my favourite customer! I've been humming since I saw you coming up the road, and the bread's been none the better for it." },
    { id = "g_flirt_no", when = { npcFlagBefore = "kira_flirt_no" }, priority = 8, once = true,
      text = "Bread and water and nothing else, I promise, love. I talk too much on a long road, and you were kind about it." },
  },
  notice = {
    { id = "n_hunger", cat = "hunger", when = { durability = { max = 0.3 } },
      text = "Oh, you've been in the wars. Eat something before you go any further; a loaf weighs nothing and it'll carry you to Goldshire." },
    { id = "n_weary", cat = "weary", when = { resSick = true },
      text = "You look like you've been somewhere very cold and come back. Sit on the verge a moment, and have some water first." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 5 } },
      text = "Something in your pack is cold enough that I felt it from the road, like a basket of snow, and my bread's gone stiff in its cloth. I'll sell you a loaf, but I'll hand it over quickly." },
  },
  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I walk every road in Elwynn with my basket. I've met every sort of traveller, and you're the first shaman. Here, take a loaf." } },
      choices = {
        { text = "Fresh bread at a fair price is a kindness on a long road.", next = "BACK", reply = "That's why I walk it, friend. A hungry traveller deserves a decent loaf.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell yesterday's loaves to travellers; they won't be back.", next = "BACK", reply = "They will, though, because Elwynn's a small place, and they'd remember my face.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Thank you, Kira. Kindness on the road is a blessing.", next = "BACK", reply = "You're welcome, and I hope it keeps you warm on the road. Come find me again.", fx = { align = { light = 1 } } },
        { text = "I'll pay for the loaf. Charity's not needed.", next = "BACK", reply = "That's very proper of you, and I'll not argue with a paying customer. A copper, then.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Once, a boy near the Stonefields grabbed a roll and ran, and I shouted so loud the whole farm came out to see. I didn't chase him, because he looked hungry, and I left a loaf on the fence post the next week as well." } },
      choices = {
        { text = "That was kind, Kira. He'll remember it.", next = "BACK", reply = "I hope so, and I hope he's eating better now. The farms have hard winters.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "You'll have every boy in Elwynn robbing you now.", next = "BACK", reply = "They'd have to be quicker than that one, and most of them aren't. I'll risk it.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, Kira.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "From the farms along the Goldshire road, and I buy it off the farmers' carts myself whenever I can. It costs a copper more that way, but it's my neighbours I'm paying, and they remember it." } },
      choices = {
        { text = "Paying your neighbours fairly is worth the extra copper.", next = "BACK", reply = "That's how I see it, and it's nice to hear it from someone who knows the land. They'll remember you too.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "A copper saved is a copper. Buy wherever it's cheapest.", next = "BACK", reply = "Cheapest isn't always best, friend, and my neighbours eat because of that copper. I'll keep paying.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Oh, more than anyone, and they never think to bring any with them. I've passed warriors in the Fargodeep fields sitting on a dead kobold with nothing to eat, so I sell them two loaves and walk on." } },
      choices = {
        { text = "I'll carry bread with me from now on.", next = "BACK", reply = "That's the wisest thing a warrior's said to me all week. Two loaves, then?", fx = { align = { order = 1 } } },
        { text = "I'll find something on the road.", next = "BACK", reply = "Out there you'd find a dead kobold and nothing else, I'm afraid. Take a loaf, at least.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Two days fresh and five days for chewing, and after that it's for the ducks. Hunters out in the hills toward Westfall always want something that keeps, so I bake them a hard roll that won't crumble in a pack." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Two days fresh and five days for chewing, and after that it's for the ducks. Ooh, does your {pet} eat bread? Mine would, if I had one, and then I'd never sell another loaf." },
      },
      choices = {
        { text = "I'll pack your bread and share it on the trail.", next = "BACK", reply = "That's lovely, and it keeps better than you'd think. I'll put an extra in.", fx = { align = { honor = 1 } } },
        { text = "I'll live off the land. Bread's dead weight.", next = "BACK", reply = "Suit yourself, friend, but the land's stingy in winter. Take one for the road anyway.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Much better, because cold bread on the road to Eastvale is just bread, but warm bread is a reason to stop walking. I'd never ask for a spell outright, mind, since my mother taught me to bake by the hearth and nothing else." } },
      choices = {
        { text = "Your mother's way is the right way. Keep to the hearth.", next = "BACK", reply = "She'd be glad to hear it, and I'd hate to let her down. Warm bread or cold, it's honest bread.", fx = { align = { order = 1 } } },
        { text = "Times change, Kira. Hire a mage and sell twice as much.", next = "BACK", reply = "Times change, but my mother's recipes don't. I'll keep to the hearth, thanks.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I'm more frightened than I let on, because there are Defias in the hills and wolves by the river, and now there's whatever lives under the Lion's Pride. I keep walking because the bread won't sell itself, but I walk faster near Goldshire after dark." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I'm more frightened than I let on, because there are Defias in the hills and wolves by the river, and now there's whatever lives under the Lion's Pride. By the smell of brimstone, I'd say one of them is standing beside you this minute, so forgive me if I keep my basket on the far side." },
      },
      choices = {
        { text = "I'll walk you past the dark stretches, if you like.", next = "BACK", reply = "Would you? I'd be glad of it, though I'll not tell Farley why. Just to the edge of town.", fx = { align = { light = 1 } } },
        { text = "Fear's a good teacher. Keep walking fast.", next = "BACK", reply = "I'll keep walking fast, then, and you keep whatever follows you at home. That's fair, isn't it?", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "The novices at Northshire, mostly, because the Abbey's bread is so hard you could build a wall with it. Brother Danil says I'm stealing his trade, but he eats two buns every time I visit, so I think he's forgiven me." } },
      choices = {
        { text = "A little sweetness for the novices is a kindness, Kira.", next = "BACK", reply = "Even Brother Danil sneaks one when he thinks I'm not looking. Have a bun.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Novices should learn to live on hard bread.", next = "BACK", reply = "Danil would agree with you, right up until he's eating my buns. Hard bread builds walls, not novices.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind, Kira.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Once, near the Brackwell patch, and the one in the bandana took a loaf and paid for it, which was the strangest robbery I've ever had. He said he'd been a mason in Stormwind before they stopped paying him, and I've thought about him ever since." } },
      choices = {
        { text = "He's still a thief, Kira. The law is the law.", next = "BACK", reply = "He is, I know, and I'd not argue with you. I still think about him though.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The crown wronged him first. I can't blame him entirely.", next = "BACK", reply = "I thought the same, and I've never quite stopped. Stormwind owes a lot of people.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Oh, you poor priest! You look as though you've forgotten your own supper, like every healer I meet on this road." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin on my road! I always feel safer when there's plate in sight, even if it's only passing." },
        { id = "h_default", text = "I'm Kira Songshine, the baker, and I bring the bakery to you! North to the city gates, east toward the tower, and southwest as far as the garrison, depending on my feet." },
        { id = "h_night", when = { timeOfDay = "night" }, text = "I should be home by now, but there's always one more traveler on the road. Lucky for you it's this one." },
        { id = "h_flirt", when = { flirt = true, chance = 0.4, ["not"] = { npcFlag = "kira_flirt_no" } }, cooldown = "3d",
          text = "Well, the road's improved! I've walked from Goldshire to the city gates this morning, and you're the handsomest thing I've passed, and I passed a very fine cow." },
        { id = "h_flirt_yes", when = { flirt = true, npcFlagBefore = "kira_flirt_yes" }, priority = 6, cooldown = "1d",
          text = "You found me again! Either the road's very small or you've been looking, and I'll choose to believe you've been looking." },
        { id = "h_hogger", when = { questActive = TODO_QUEST("WANTED: \"Hogger\"") },
          text = "If you're going after Hogger, take two loaves, one for the walk there and one for the walk back, because I'm an optimist." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "Ooh, a gnome! The ones I meet always want to know how the oven works. I bake it in Goldshire, I tell them, and it works by being hot." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "Good morning, mage! I always hope one of you will warm my baskets on a cold morning, though none of you ever have." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "Oh! You gave me a fright, coming up the road with that creature, and I nearly dropped the rolls." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "You'll be hungry, warrior, because warriors always are! I've a loaf here that's still warm, if you've the coin." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter on my road! You'll have meat already, I expect, but bread goes with it, so let's talk." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "A night elf on the road! Have a sniff of this basket, because I'll wager the bread in Darnassus doesn't smell anything like it." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "Mind, rogue! You'll pay for that loaf like everybody else, mind, because I count them twice before I leave Goldshire." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman on the road! Will you have some bread? It's fresh this morning, and your spirits must be hungry too." },
      },
      again = {
        { id = "h_again", text = "Anything else, love? I've got a long way to walk before dark." },
        { id = "h_again2", text = "My feet could use the rest, so talk away." },
      },
      choices = {
        { text = "Let me see your basket.", next = "BUSINESS" },
        { text = "The road must be dangerous for a baker alone.", next = "road" },
        { text = "Who buys from you, mostly?", next = "buyers" },
        { text = "I stood a Stormwind watch once. Do the guards look after you?", next = "guards", when = { origin = "human_city_guard" } },
        { text = "Warm bread would sell better on the road, I'd think.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "You don't seem frightened on the road, Kira.", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Warriors must eat more bread than anyone.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Will your bread keep for a long hunt?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Who do you bake for, besides your customers, Kira?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Have the Defias ever stopped you on the road, Kira?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Where does your flour come from, Kira?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Does anyone ever steal from your basket on the road, Kira?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "You seem to walk every road in Elwynn, Kira.", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Does anyone ever walk the road with you, Kira?", next = "flirt", when = { flirt = true, ["not"] = { npcFlag = "kira_flirt_no" } } },
        { text = "Safe walking.", next = "END" },
      },
    },
    flirt = {
      lines = {
        { id = "fl_default", text = "Not often, love, because nobody keeps up with me past the Eastvale bend. For someone with shoulders like yours, though, I'd walk slower, and you could carry the basket." },
        { id = "fl_again", when = { npcFlagBefore = "kira_flirt_yes" }, priority = 5,
          text = "Only you, and only when you're kind enough to carry the basket. My feet have been asking after you all week, which is a strange thing for feet to do." },
      },
      choices = {
        { text = "I'd carry that basket all the way to Stormwind.", next = "flirt_yes", fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "kira_flirt_yes" }, clear = { "kira_flirt_no" } } } },
        { text = "Shoulders like these come from the forge, lass, not the road.", next = "flirt_yes", when = { race = "Dwarf" },
          reply = "A forge! No wonder you're so warm to stand next to.",
          fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "kira_flirt_yes" }, clear = { "kira_flirt_no" } } } },
        { text = "That's sweet, Kira, but I walk alone.", next = "BACK",
          reply = "Then walk safe, and wave when you pass me. A baker can't help asking; it's how we sell bread.",
          fx = { trait = { reserved = 1 }, npcFlag = { set = { "kira_flirt_no" }, clear = { "kira_flirt_yes" } } } },
        { text = "I'm spoken for, Kira.", next = "BACK",
          reply = "Oh! Well, lucky them, and I hope they feed you properly. Take a loaf home for the both of you, if you've the coin.",
          fx = { trait = { stern = 1 }, npcFlag = { set = { "kira_flirt_no" }, clear = { "kira_flirt_yes" } } } },
      },
    },
    flirt_yes = {
      lines = { { id = "fy_default", text = "Then it's settled, though I'll warn you that I talk the whole way and sing when I run out of talk. Come back whenever your road crosses mine, and I'll be glad of it, and not only for the help with the basket." } },
      choices = {
        { text = "I'll look for you on the Goldshire road.", next = "BACK",
          reply = "And I'll be the one humming, so you'll hear me before you see me." },
      },
    },
    road = {
      lines = { { id = "r_default", text = "Wolves and kobolds don't want bread, so it's mostly safe, and I keep off the southwest road past the river. Everyone knows what lives down that way." } },
      choices = {
        { text = "Hogger, you mean.", next = "road_hogger" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    road_hogger = {
      lines = {
        { id = "rh_default", text = "Don't say the name too loud out here. The Westbrook lads tell stories about him that would curdle the milk, and I've milk in this basket." },
        { id = "rh_done", when = { questDone = TODO_QUEST("WANTED: \"Hogger\"") },
          text = "Oh, it was you who killed Hogger? Then I can walk the west road without humming to keep my nerve up. I'll find something else to hum about." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "hogger" } } } },
    },
    buyers = {
      lines = { { id = "b_default", text = "Farmers too busy to bake, guards on long watches, and every young hero out of Northshire who forgot to pack supper. That last lot's my best custom." } },
      choices = {
        { text = "Guilty. I forgot mine.", next = "BUSINESS", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    guards = {
      lines = { { id = "gu_default", text = "Bless them, yes. If anyone gives me trouble I only have to shout, and a Stormwind guard comes running with his mouth still full of my bread." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I bake at dawn and walk till dusk, and my feet know every rut between Goldshire and the city gates." } },
    advice = { { id = "tp_ad", text = "Always carry more water than you think. The road's longer than it looks from the inn door." } },
    hogger = { { id = "tp_hogger", text = "I don't sell on the southwest road. That's all I'll say, and I'll say it quietly." } },
    _none = { { id = "tp_none", text = "Couldn't tell you, love. Ask me where the road goes and I'll know." } },
    heroes_vigil = { { id = "tp_heroes_vigil", text = "I pass Stone Cairn Lake every morning and nod to the stone on the island, because my nan's folk are named on it. The wizards out there have never nodded back." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "Faire week is the only week of the year I sell out before noon, because their tumblers eat my sweet rolls three at a time. I bake double and still run short." } },
    varian = { { id = "tp_varian", text = "Folk on the road whisper about the king every day, where he went and whether he'll come back. I hand them a roll and say the Light knows, because somebody ought to say something kind." } },
  },
}

-- Bo: a Goldshire boy who runs around the smithy and the pond with his friends Joshua and Mark.
P:NPC {
  key = "bo", id = TODO_NPC("Bo"), name = "Bo",
  bible = "bibles/goldshire_more.md", role = "child", tier = "service", communities = { "goldshire" },
  temper = { "eager" }, values = { "brave" }, notices = { "wonder", "kit" },
  impression = {
    first = "He asked whether my sword was real, and thought it small.",
    third = "{name} met Bo, a Goldshire boy who plays around the smithy and the pond with his friends Joshua and Mark.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hi! I've been practising being brave, just like you, and I only ran away from one goose." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You're mean, and I'm telling Joshua and Mark not to play with you." },
    { id = "g_run", text = "Can't stop, I'm it! Well, I can stop for a bit." },
    { id = "g_back", when = { metBefore = true }, text = "It's you again! Joshua didn't believe I talked to a real adventurer, so stay here while I fetch him." },
  },
  notice = {
    { id = "n_form", cat = "wonder", place = "replace", when = { form = { "bear", "cat" } },
      text = "Whoa! Are you a druid, or are you a bear that talks? Either way, can I touch your ear?" },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Your armor's all bashed in! Did you fight Hogger? Tell me you fought Hogger." },
  },
  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Yes! But not near the smithy, because Argus will shout. Can it make a big boom? Please?" } },
      choices = {
        { text = "A small spark, Bo, safe and gentle. Lightning isn't a toy.", next = "BACK", reply = "Aw, that's no fun at all! But I'll take a small one, if it sparkles.", fx = { align = { honor = 1 } } },
        { text = "Let's make it boom. Argus won't mind much.", next = "BACK", reply = "Yes! Argus will mind, but he'll shout at Mark first, he always does.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Yes! Only not here, because Argus said no animals near the forge after the time Mark brought a lamb. Could you do it behind the inn, where Farley can't see?" } },
      choices = {
        { text = "Not for show, Bo. It isn't a trick to play.", next = "BACK", reply = "Not even a little bit? Fine, but it's not fair.", fx = { align = { order = 1 } } },
        { text = "Behind the inn, then, but only if you keep it secret.", next = "BACK", reply = "I promise, I promise, cross my heart! Not even Joshua will know.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "I'm going to be a paladin, not a warrior, but a warrior's nearly as good! I practise with a stick behind the smithy, only Argus says I'm holding it like a broom, and then Mark laughs." } },
      choices = {
        { text = "Keep practising, Bo. Everyone starts with a stick.", next = "BACK", reply = "I will, every day, and I'll hold it like a sword, not a broom. Mark won't laugh then.", fx = { align = { light = 1 } } },
        { text = "Paladins are all prayer. Be a warrior instead.", next = "BACK", reply = "No, paladins are the best, they've got the Light! But maybe I'll be both.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Maybe, if I could have a bear! Joshua says you can't keep a bear in Goldshire, but there's lots of room behind the inn, and Farley wouldn't notice for ages." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Maybe, if I could have a beast like your {pet}! Does it have a name? Can it do tricks? I bet it can do tricks." },
      },
      choices = {
        { text = "A beast is a friend, Bo, not a toy.", next = "BACK", reply = "I know, I know, but a bear would be the best friend ever. Can I pat yours?", fx = { align = { light = 1 } } },
        { text = "Pat it if you like. It bites, but only a little.", next = "BACK", reply = "Only a little? Then I'll pat it really gently, and I won't tell Ma.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "I'd sneak into the Lion's Pride cellar and see what's down there, because Farley says it's just barrels but Joshua heard it growl. Then I'd sneak out again really fast and tell everyone." } },
      choices = {
        { text = "Stay out of that cellar, Bo. Some doors are shut for a reason.", next = "BACK", reply = "Joshua says that too, but I still want to know. Fine, I'll stay out, mostly.", fx = { align = { order = 1 } } },
        { text = "Find out for yourself, Bo. Grown-ups hide all sorts of things.", next = "BACK", reply = "I knew it! I'll go tonight and tell everyone tomorrow.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "The shiniest armour of anybody, that's why! And they help people and they don't get scared. Joshua says I'd have to pray every single day, and I said I would, mostly." } },
      choices = {
        { text = "Start with helping people, Bo. The armour comes later.", next = "BACK", reply = "I'll help people first, I promise, and then I'll get the shiniest armour in all of Goldshire.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Do it for the shiny armour. That's reason enough.", next = "BACK", reply = "I knew it! Shiny armour is the best reason of all.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you, Bo.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I'm Bo! Me and Joshua and Mark play by the smithy, because Argus lets us watch the sparks so long as we don't touch anything." },
        { id = "h_paladin", when = { class = "PALADIN" },
          text = "Are you a paladin? Brother Wilhelm trains them behind the smithy, and I watch through the fence. I'm going to be one when I'm big." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "You're a dwarf! Is it true dwarves are born with beards? Mark says yes, and Joshua says Mark's daft." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "Are you a rogue? Can you go invisible? Mark says rogues can go invisible, and Joshua says Mark's daft again." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Are you a warrior? You've got a real sword, a real one! Joshua says warriors never get scared, and Mark says that's daft." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Are you a hunter? Is that your animal? Can I pat it? Mark says it'll bite, but Mark's daft." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "Are you really a night elf? Joshua says your lot can turn into bears, and Mark says that's made up, so you have to show me." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Is that a real totem? Can it do lightning? Can I hold it? Is your sword real too?" },
      },
      again = {
        { id = "h_again", text = "Quick, before Mark finds me! What is it?" },
        { id = "h_again2", text = "I know loads of things! Try me with something else!" },
      },
      choices = {
        { text = "I've seen you three playing by the smithy.", next = "games" },
        { text = "You look like you'll be a soldier when you're grown.", next = "grown" },
        { text = "Want to see a real spell?", next = "mage", when = { class = { "MAGE", "WARLOCK", "PRIEST" } } },
        { text = "What would you do if you could go invisible?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "You'll make a fine warrior someday, Bo.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Would you like to be a hunter, Bo?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "What makes you want to be a paladin, Bo?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do you want to see me turn into a bear?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Do you want to see a little lightning, Bo?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "What's the best thing Argus has made while you watched?", next = "e3_sparks" },
        { text = "Off you go, then.", next = "END" },
      },
    },
    games = {
      lines = { { id = "ga_default", text = "Kobolds and guards! Mark's always the kobold, because he does the voice best, and I'm always the Marshal, because I'm fastest." } },
      choices = {
        { text = "What does Marshal Dughan think?", next = "games_dughan" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    games_dughan = {
      lines = { { id = "gd_default", text = "He said if we're going to play guards, we should guard the pond from frogs. That's not a real job, but we did it anyway." } },
      choices = { { text = "Somebody has to guard it.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } } },
    },
    grown = {
      big = true,
      lines = { { id = "gr_default", text = "I will, like the soldiers who went off and didn't say where. Ma says I'm not to, because some of them didn't come back, but she always says that." } },
      choices = {
        { text = "Your ma's right. Stay and look after Goldshire.", next = "BACK", reply = "She says that too, and I'll look after Goldshire for her. But I'll still be a soldier.", fx = { align = { order = 1 }, trait = { kind = 1 } } },
        { text = "Follow your own road when you're grown.", next = "BACK", reply = "I will! And I'll come back, and Ma will see.", fx = { align = { order = -1 }, trait = { brave = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    mage = {
      lines = { { id = "ma_default", text = "Yes! No, wait, not near the hay, Argus said there was a fire once. Do a little one, a really little one, over the pond." } },
      choices = {
        { text = "There you go, Bo, a little one.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Magic isn't a game, Bo.", next = "BACK", fx = { trait = { stern = 1 } } },
      },
    },
    e3_sparks = {
      lines = {
        { id = "e3_sparks_l0", text = "A sword for a soldier going to Redridge, with a lion on the handle, and it glowed orange in the fire like a sunset. Argus let me pump the bellows for one whole minute, and my arms nearly fell off, but I didn't stop." },
      },
      choices = {
        { text = "Do you want to be a smith, then?", next = "e3_sparks2" },
        { text = "A minute on the bellows is hard work.", next = "BACK" },
      },
    },
    e3_sparks2 = {
      lines = {
        { id = "e3_sparks2_l0", text = "Maybe, if I can't be a paladin, because a smith makes the paladins' swords, so it's nearly the same. Mark says smiths get burned, and Joshua says paladins get stabbed, so I think I'll just be brave about whichever one it is." },
      },
      choices = {
        { text = "That's a good plan, Bo. Something else.", next = "BACK" },
        { text = "Being brave is the main thing.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I live in Goldshire! I've been to the city twice, and it's very big and nobody plays outside." } },
    advice = { { id = "tp_ad", text = "Don't go near the lake by Stone Cairn. Ma says there's things in it, and Ma knows everything." } },
    hogger = { { id = "tp_hogger", text = "Mark says Hogger eats boys. I said he'd have to catch me first, but I didn't say it very loud." } },
    _none = { { id = "tp_none", text = "I dunno! Ask a grown-up. They don't know either, but they pretend better." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "Mark says the Faire's coming back, and there's a man who breathes fire and a lady who tells your fortune! I'm saving my coppers, and I've got four already." } },
    heroes_vigil = { { id = "tp_heroes_vigil", text = "There's a big stone on the island in the lake with lots of names on it, and Ma says they're people the orcs got a long time ago. I wanted to swim out and read them, but the wizards there throw fire." } },
    varian = { { id = "tp_varian", text = "The king went away and now his little boy is king, which isn't fair, because he's not much bigger than me. I'd be a good king, though, I think." } },
    scourge = { { id = "tp_scourge", text = "Mark says there are skeletons in the north that walk around and come for boys who don't eat their greens. I eat my greens now, just in case." } },
  },
}

-- Matt: a Goldshire boy who fishes badly between the Crystal Lake pier and the town pond.
P:NPC {
  key = "matt", id = TODO_NPC("Matt"), name = "Matt",
  bible = "bibles/goldshire_more.md", role = "child", tier = "service", communities = { "goldshire" },
  temper = { "grumbling" }, values = { "patient" }, notices = { "craft", "lock_breath" },
  impression = {
    first = "I didn't have the heart to tell him about his knot.",
    third = "{name} met Matt, a Goldshire boy who fishes every day and catches very little.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, you're back! I nearly caught a fish, and I'll show you exactly where it got away." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Mum says I'm not to talk to you, so go away before you scare the fish." },
    { id = "g_fish", text = "Dang it, nothing biting here either. Shh, you'll scare them, if there's any to scare." },
  },
  notice = {
    { id = "n_fisher", cat = "craft", when = { profession = "Fishing" },
      text = "You fish? Real fishing, with a proper pole? Did Lee Brown teach you? He won't teach me till I'm taller." },
    { id = "n_lock_breath", cat = "lock_breath", when = { aura = { 5697 } },
      text = "You're breathing all slow and bubbly like a fish! If you can walk about under Crystal Lake, you could just go down and tell the fish to bite, and I'd split whatever I caught with you." },
  },
  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "It's empty for now, but it won't be, though I've walked back and forth all morning. Maybe your spirits could tell me where the fish are hiding." } },
      choices = {
        { text = "Keep trying, Matt. Patience always pays off.", next = "BACK", reply = "I'll keep trying, honest. They'll bite eventually, they have to.", fx = { align = { honor = 1 } } },
        { text = "Try a different lake. These fish are hopeless.", next = "BACK", reply = "This one's the best lake, though, and I've tried all of them. I'll stay.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Not hurt them, exactly, only make them a bit less stubborn. I've walked between Crystal Lake and the pond every day this week, and I'm starting to think the fish are doing it to me on purpose." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Not curse them, exactly, only make them a bit less stubborn. Couldn't your {pet} just stand at the edge of the pond and give them a look, because it's already given me one, and I'd have jumped into a net myself." },
      },
      choices = {
        { text = "Keep your line in, Matt. You'll catch something.", next = "BACK", reply = "I will, and they'll bite, they have to. I'll catch the biggest one ever.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A little nudge wouldn't hurt anyone. I'll think on it.", next = "BACK", reply = "Really? Don't tell Lee Brown. He says cheating makes the fish angry.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else, Matt?", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Yes, please, because I've been here since breakfast and I've tried three different worms. Lee Brown says it's my knot, but I think the fish have just got it in for me." } },
      choices = {
        { text = "It's your knot, Matt. Learn to tie it properly and they'll come.", next = "BACK", reply = "Lee Brown says that too. I'll practise my knot, then.", fx = { align = { order = 1 } } },
        { text = "Forget the knot. Wade in and grab one, like a bear does.", next = "BACK", reply = "Like a bear? Ma would kill me, but it'd be worth it.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "I saw the guards fight a murloc by the bridge once, from behind a fence. It made a noise like a kettle and they didn't win straight off, and then Ma pulled me home by the ear." } },
      choices = {
        { text = "Your ma's right. Stay behind the fence.", next = "BACK", reply = "She is, she always is. I'll stay behind the fence, mostly.", fx = { align = { order = 1 } } },
        { text = "Next time, sneak a bit closer and watch properly.", next = "BACK", reply = "Really? I'll get the closest anyone's ever been, and I'll tell everyone.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Bears, sometimes, early, and Ma says not to go near when the bear's there. I think the bear's better at fishing than me, which isn't fair, since it doesn't even have a rod." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Bears, sometimes, early, and Ma says not to go near when the bear's there. Does {pet} like fish? I'll give it one when I catch one, if I ever catch one." },
      },
      choices = {
        { text = "Leave the bears be, Matt. The pond is theirs too.", next = "BACK", reply = "I'll leave them be, they're better at it than me anyway. Maybe I'll learn from them.", fx = { align = { light = 1 } } },
        { text = "If a bear comes, throw a rock and shout.", next = "BACK", reply = "Throw a rock at a bear? Ma would faint. I'll just run.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "It's the fish, because they're stupid, but Lee Brown says I splash too much when I cast. I don't believe him, but I've started casting quieter, just in case." } },
      choices = {
        { text = "Lee's right, Matt. Listen to the man who catches fish.", next = "BACK", reply = "Fine, fine, I'll listen to Lee Brown. But if I catch nothing, it's his fault.", fx = { align = { honor = 1 } } },
        { text = "Never mind Lee. Splash all you like and blame the fish.", next = "BACK", reply = "I've been doing that all along! I knew I was right.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "I would, but properly takes forever, and I've been sitting here since breakfast. Lee Brown says patience is the trick, but Lee Brown's old, so he's got more patience to spare than me." } },
      choices = {
        { text = "Patience is the trick, Matt. Lee's right about that.", next = "BACK", reply = "Lee Brown's always right about fish. It's annoying.", fx = { align = { order = 1 } } },
        { text = "Forget patience. Find a faster way to fill your basket.", next = "BACK", reply = "A faster way, like a big net? Lee Brown would have a fit.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "She does, and she won't let me past the bridge, because of the guards who went to the lake and never came back, and because of the murlocs Remy talks about. I'm not scared, honest, but I said a prayer for the guards anyway, the way Ma does, in case it helps." } },
      choices = {
        { text = "It helps, Matt. Keep saying it.", next = "BACK", reply = "I'll keep saying it, every night. Ma says it's what you do.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Prayers won't bring them back, Matt. Best not to hope.", next = "BACK", reply = "But Ma says it helps, and Ma's always right. I'll keep saying it anyway.", fx = { align = { light = -1 } } },
        { text = "I have another question for you, Matt.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "No, a fisherman, a proper one, because paladins have to get up early and pray, and fishermen only have to get up early. But if a paladin cleared out the lake, I'd catch him the biggest fish in Elwynn, I promise." } },
      choices = {
        { text = "I'll clear the lake, then. A promise to a boy matters.", next = "BACK", reply = "Really? You promise? I'll catch the biggest fish ever, and it'll be yours.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Stay by the pond, lad. The lake's not my problem.", next = "BACK", reply = "Oh, all right. I'll stay by the pond, then, and catch little ones.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Are you a priest? Can you bless my line so the fish bite? Ma says that's not what blessings are for, but I don't see why not." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Are you a paladin? Are you going to fight the murlocs? Bo says paladins aren't scared of anything, and for once he's not daft." },
        { id = "h_default", text = "I'm Matt, and I'm a fisherman. I haven't caught anything yet today, but that's because the fish in this pond are stupid and won't bite." },
        { id = "h_back", when = { metBefore = true }, text = "I caught one yesterday, a big one, only it got away, so you'll have to take my word for it." },
        { id = "h_guards", when = { questDone = TODO_QUEST("Find the Lost Guards") },
          text = "Is it true you went out to the lake where the guards went missing? Ma won't let me past the bridge now, and I think I know why." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "You're one of those sneaky types! Don't creep up on the pond, because you'll scare the fish, and they're scared enough already." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "Are you a mage? Can you make fish jump out of the water? That would be the best way to fish there is." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "You're a warrior! Could you hit the water and make the fish come up stunned? I saw a man do that once, nearly." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Is that your pet, hunter? Can your animal catch fish? Mine can't, because I haven't got one, but if I did it would." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "You're a night elf! Can you talk to fish? Because if you can, tell them I've got a worm and it's a good one." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "You look like someone who knows real tricks. You couldn't make the fish bite, could you? I'm not saying I'd want you to, but I'm not saying I wouldn't." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Are you a shaman? Do your water spirits know where the fish are? Because they aren't in Crystal Lake today." },
      },
      again = {
        { id = "h_again", text = "What? Keep your voice down, there might be one coming." },
        { id = "h_again2", text = "I'm just waiting anyway. Fishing's mostly waiting." },
      },
      choices = {
        { text = "Where's the best fishing?", next = "spot" },
        { text = "That's quite a knot on your line.", next = "line" },
        { text = "Want some tips from a real fisher?", next = "tips", when = { profession = "Fishing" } },
        { text = "Is it the fish or the fisherman that's the trouble?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "You'd rather catch them properly, I'd think.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Have you ever seen a real fight, Matt?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Do any animals come down to the pond to fish?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Does your ma worry about you out here, Matt?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "You'd make a fine paladin one day, Matt.", next = "xapala", when = { class = "PALADIN" } },
        { text = "Shall I tell you why the fish aren't biting?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Would you really want my sort of help with the fish, Matt?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Your bucket looks empty today, Matt.", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good luck, Matt.", next = "END" },
      },
    },
    spot = {
      lines = { { id = "s_default", text = "My old fishing hole, by the pier on Crystal Lake. When it's not biting there I come here, and when it's not biting here I go back. It's never biting anywhere." } },
      choices = {
        { text = "What's wrong with Stone Cairn Lake?", next = "spot_lake" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    spot_lake = {
      lines = { { id = "sl_default", text = "Fish-men! There's fish-men there, and guards went and didn't come back, everybody says so. I'm brave, but I'm not daft." } },
      choices = { { text = "Smart lad. Something else.", next = "BACK", fx = { learn = { "murlocs_east" } } } },
    },
    line = {
      lines = { { id = "l_default", text = "I tied it myself! Lee Brown says the knot's wrong, but Lee Brown catches fish all day, so what does he know about how hard it is?" } },
      choices = {
        { text = "Let me retie that knot for you.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Maybe listen to Lee Brown.", next = "BACK", fx = { trait = { stern = 1 } } },
      },
    },
    tips = {
      lines = { { id = "t_default", text = "Really? Go on, then, but don't tell Lee, because he'll say he told me first, and he probably did." } },
      choices = {
        { text = "Be patient, and fish at dawn.", next = "BACK", fx = { affinity = 1, trait = { patient = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I live in Goldshire and I'm going to be the best fisherman in Elwynn. I just haven't started being it yet." } },
    advice = { { id = "tp_ad", text = "Don't stand where your shadow's on the water. I read that somewhere, or Lee said it." } },
    murlocs_east = { { id = "tp_murlocs", text = "They stole all the good fish out of Stone Cairn, I bet. That's why I can't catch any." } },
    _none = { { id = "tp_none", text = "Dunno. Fish don't talk about that sort of thing, so I wouldn't know." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "At the Faire you can win prizes and eat sweets and see a real strongman, and Lee says I can go if I catch ten fish first. I've caught three so far." } },
    booty_bay = { { id = "tp_booty_bay", text = "When I'm the best fisherman in Elwynn I'm going to sail to Booty Bay and catch a shark. Lee says sharks catch you back, but I'll be quick." } },
    heroes_vigil = { { id = "tp_heroes_vigil", text = "The island in Stone Cairn Lake has a ring of stones with a big one in the middle, and the fish swim all round it. I'd fish there if the wizards would let me." } },
  },
}
