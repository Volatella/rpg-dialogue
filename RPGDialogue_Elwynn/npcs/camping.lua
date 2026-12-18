-- Sam Sarsaparilla: the adventurer camped on the road by Goldshire (Forever's camping). Voice: bibles/camping.md
local P = RPGDialogueAPI:Pack("rpgd.elwynn")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "sam", id = TODO_NPC("Sam Sarsaparilla"), name = "Sam Sarsaparilla",
  bible = "bibles/camping.md", role = "questgiver", tier = "quest",
  communities = { "goldshire" }, temper = { "cheerful" }, values = { "friendly", "curious" },
  notices = { "craft", "lock_stones" },
  impression = {
    first = "His adventuring is mostly a long walk and a campfire.",
    third = "{name} shared a fire with Sam Sarsaparilla, a cheerful wanderer who swears the sitting is the best part of any journey.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Hello again, friend! The kettle's on and there's a log with your name on it, near enough." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. The fire's for friends, and I'm not sure which you are today." },
    { id = "g_fire", text = "Well, hello there! Pull up a log; the fire's going and the kettle's nearly there." },
    { id = "g_back", when = { metBefore = true }, text = "There's my favorite passer-by! The fire's still warm, so sit." },
  },

  notice = {
    { id = "n_cook", cat = "craft", when = { profession = "Cooking" },
      text = "You cook? Then you're halfway to a camp already, because everything starts with a fire." },
    { id = "n_leather", cat = "craft", when = { profession = "Leatherworking" },
      text = "A leatherworker! You'll want to learn to pitch a tent. Rest by a fire with a tent beside it and you'll feel like a new person." },
    { id = "n_lock_stone", cat = "lock_stones", when = { carrying = { 5512, 19004, 19005, 5511, 19006, 19007, 5509, 19008, 19009, 5510, 19010, 19011, 9421, 19012, 19013 } },
      text = "That green stone in your pack is glowing like a pot about to boil over. If a warlock gave it to you, mind you don't drop it in anybody's stew, because I once watched a fellow try, and the stew never forgave him." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Mostly it is, and I've no shame in it. The wind and I have walked a long way together, so perhaps your spirits and I are old friends already." } },
      choices = {
        { text = "A good rest earns a good road tomorrow, Sam.", next = "BACK", reply = "That's exactly what I tell myself every morning, and it's lovely to hear somebody agree. Pull up a log, there's tea in the kettle.", fx = { align = { honor = 1 } } },
        { text = "Real adventurers don't sit by fires all day, Sam.", next = "BACK", reply = "Maybe not, but the real ones are mostly dead or limping, and I'm neither. I'll keep my fire, thanks.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I would, as long as nothing crawled into my stew. A fellow at the Lion's Pride says folk who keep company like yours are all wicked, but you've only been polite to me, and I judge a person by how they share a fire." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I would, as long as your demon didn't sit too near my stew, because it's already made the fire burn funny just by standing there. A fellow at the Lion's Pride says warlocks are all wicked, but you've only been polite to me, and I judge a person by how they share a fire." },
      },
      choices = {
        { text = "Then I'll share it gladly, and nothing will crawl into your stew.", next = "BACK", reply = "That's all I ask of any guest, and you're welcome here. Sit, and tell me about your travels.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Your friend has a point, Sam. You trust strangers too easily.", next = "BACK", reply = "Perhaps he does, but he's never shared his stew with me either. I'll take my chances with you.", fx = { align = { light = -1 } } },
        { text = "Let me take this another way, Sam.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Once, by Stone Cairn Lake, and I woke with a wolf sniffing my boots, so I've kept a fire ever since. I expect your people never needed one, but a man needs his comforts, and the wolf did leave eventually, with one of my socks." } },
      choices = {
        { text = "A good camp has rules: a fire, a watch and a cleared ring.", next = "BACK", reply = "Proper camping rules, now there's somebody after my own heart! I've always cleared a ring, mind, ever since that wolf.", fx = { align = { order = 1 } } },
        { text = "Rules are for towns. Out here I sleep wherever I stop.", next = "BACK", reply = "That's how I lost my sock, friend, so you'll forgive me if I don't follow your example. Mind your boots.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Not a bit of it. They come up the road dented and bleeding and say they'll rest after the next wolf, and then there's always a next wolf. Sit by a fire properly once and you'll fight twice as well tomorrow." } },
      choices = {
        { text = "You're right. I'll sit, and I'll fight better for it.", next = "BACK", reply = "That's the spirit, and you'll see I'm right by morning. Have some tea, it's still warm.", fx = { align = { order = 1 } } },
        { text = "Rest is for when the work's done, and it never is.", next = "BACK", reply = "Then it's never time to rest, and you'll fall over on the road some day. I'll keep a spot by the fire for when you do.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "I've nothing worth stealing but a kettle and a bedroll, and the Defias have better targets on the Westbrook road than me. Besides, anyone who'll sit by my fire and listen to my stories has paid for whatever they take." } },
      choices = {
        { text = "Your kettle's safe with me, Sam. I'd never rob a host.", next = "BACK", reply = "That's good to hear, and I'll keep the tea on, then. You can have the cup without the chip in it.", fx = { align = { honor = 1 } } },
        { text = "A sleeping camper's an easy mark. You should be more careful.", next = "BACK", reply = "You're probably right, and I'll sleep a little lighter tonight. Still, I'd sooner trust folk than lie awake worrying.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "I'd better not, because a fire you've worked for is half the point of camping, though I won't deny I've wished for a spell when the wood's wet. Light it once with magic and I'd never learn to do it properly." } },
      choices = {
        { text = "You're right. The proper way is worth learning first.", next = "BACK", reply = "That's how I feel about it too, and my fires have gotten better every year. One day I'll light one on the first try.", fx = { align = { order = 1 } } },
        { text = "Magic does it faster. Take the easy road, Sam.", next = "BACK", reply = "Easy road, says you, and then I'd never learn to strike a flint. I'll stick with my soggy matches, thanks.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Mostly, though Marshal McBride says there are strangers on the road in red bandanas, and I've started sleeping with my kettle where I can reach it. I'm not much of a fighter, I'll admit, but nobody's ever robbed a man who offered them tea first." } },
      choices = {
        { text = "Then I'll keep watch tonight, so you can rest.", next = "BACK", reply = "You'd do that for a stranger? Then I'll make you the best cup of tea you've ever had.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A man who can't defend himself shouldn't sleep on the road.", next = "BACK", reply = "Maybe not, but I like the road too much to give it up. I'll take my kettle and my chances.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else, Sam.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin by my fire! That's the safest I've felt all week, so sit down and take your boots off, if plate has boots." },
        { id = "h_default", key = true,
          text = "Sam Sarsaparilla, adventurer, or trying to be. Mostly I walk a long way and then sit by a fire, which is the best part." },
        { id = "h_adventurer", tags = { "news" }, when = { questActive = TODO_QUEST("The Adventurer") },
          text = "Marshal McBride sent you to check on me? Ha! Can't blame him, with strangers on the road and all, so sit down and I'll show you how harmless I am." },
        { id = "h_outdoors", when = { questActive = TODO_QUEST("The Great Outdoors") },
          text = "Sit by the fire a while. No, longer than that. You'll feel it when you've properly rested." },
        { id = "h_far", when = { minLevel = 25 },
          text = "Look at the boots on you. Those have been somewhere. Sit down and tell me where; I've only got as far as this log." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "You came up on my fire so quiet I nearly put the kettle over your boots. Sit down anyway; a body that sneaks still needs tea." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "Oh, are you a mage? Could you light my fire for me some evening? I've been at it with flint for an hour some nights, and it's undignified." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "You look done in, warrior! Sit down before you fall down; whoever you fought today, they'll still be there tomorrow, and the fire's warm now." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "A night elf, sleeping rough like me by the look of you! Pull up a log, because a fire's always better with somebody who's walked further than I have." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "Is that little thing with you warm-blooded? I've always wondered whether creatures like that enjoy a fire or just like setting things on one." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Another wanderer, a shaman, walking the roads like me. Sit by the fire. Do your spirits like a good long rest as much as I do?" },
      },
      again = {
        { id = "h_again", text = "There's tea, if you're staying a while, and talk to go with it." },
        { id = "h_again2", text = "The kettle won't boil any faster for you leaving, so you may as well ask." },
      },
      choices = {
        { text = "Odd to camp with an inn right there.", next = "why" },
        { text = "How does a camp work?", next = "camp" },
        { text = "You look like you're headed somewhere far.", next = "road" },
        { text = "The Marshal sent me to check on you.", next = "marshal", when = { questActive = TODO_QUEST("The Adventurer") } },
        { text = "Let me bless the fire.", next = "priest", when = { class = "PRIEST" } },
        { text = "I've slept rough from here to the jungle.", next = "far", when = { minLevel = 25 } },
        { text = "A hunter sleeps rough with a beast for a pillow.", next = "hunter", when = { class = "HUNTER" } },
        { text = "Anyone could sneak up on you out here.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Shall I light your fire with magic, Sam?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Do you think warriors rest enough, Sam?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Is it safe, camping out here alone, Sam?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do you ever sleep under the trees without a fire?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "I doubt you'd share your fire if you knew what I study, Sam.", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Adventuring seems to be mostly walking and sitting, Sam.", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Enjoy the fire.", next = "END" },
      },
    },

    why = {
      lines = { { id = "w_default", text = "Inns are lovely, but they're for stopping, and a camp's for going on. Besides, anyone walking past can share your fire, which is how you meet people worth knowing." } },
      choices = {
        { text = "Who shares your fire?", next = "why_share" },
        { text = "Teach me.", next = "camp", fx = { affinity = 2, learn = { "camping" } } },
      },
    },
    why_share = {
      lines = {
        { id = "ws_default", text = "Anyone! Last night it was a dwarf with a fishing rod, and before him a gnome who asked whether the fire was running properly, and each of them left the camp a little better." },
      },
      choices = {
        { text = "That sounds nice.", next = "BACK", fx = { affinity = 1 } },
        { text = "Or they ate your food.", next = "BACK", fx = { trait = { skeptical = 1 } } },
      },
    },

    camp = {
      lines = {
        { id = "c_default", text = "Start with a campfire, which any cook can learn to build. Then every trade adds something around it, and everyone who sits down gets the good of it." },
      },
      choices = {
        { text = "What can my trade add?", next = "camp_trade" },
        { text = "And then?", next = "camp_rest" },
      },
    },
    camp_trade = {
      lines = {
        { id = "ct_default", key = true, text = "Ask the trainers in Goldshire. Michelle Belle at the inn knows kits, Lee Brown knows fish, and Helene and Adele out by the lake know hides." },
        { id = "ct_lw", key = true, when = { profession = "Leatherworking" },
          text = "A tent, you lucky thing. Adele Fielder by the lake will show you. Rest beside a tent and you wake up feeling twice as clever." },
        { id = "ct_fish", key = true, when = { profession = "Fishing" },
          text = "A fish bowl, and don't laugh, because a happy camp's a strong camp. Lee Brown on the lake pier will teach you." },
        { id = "ct_aid", key = true, when = { profession = "First Aid" },
          text = "A first aid kit. Michelle Belle upstairs at the inn will show you. Somebody always needs one by the second night." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { learn = { "camping" } } } },
    },
    camp_rest = {
      lines = {
        { id = "cr_default", text = "Sit, properly sit. A few minutes by the fire and you'll feel it settle in you: rested, sharper and ready for the road." },
      },
      choices = {
        { text = "Couldn't you camp in town?", next = "camp_town" },
        { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "camping" } } },
      },
    },
    camp_town = {
      lines = {
        { id = "cw_default", text = "Folk in town don't care for campfires in the square, and I can't say I blame them after the time I set a haystack alight. Out here nobody minds but the wolves, and the wolves don't vote." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },

    road = {
      lines = {
        { id = "r_default", text = "Wherever the road goes, Westfall next maybe, or Redridge, where I hear the lake's lovely, if you don't mind gnolls." },
      },
      choices = {
        { text = "That's a long road to walk alone.", next = "road_alone" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    road_alone = {
      lines = {
        { id = "ra_default", text = "Never alone at a campfire; that's the whole trick of it. You light it, and people come." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 1 } } },
    },

    marshal = {
      lines = {
        { id = "m_default", text = "And here I am, checking back! Tell Marshal McBride I'm harmless, and he's welcome at the fire any evening he likes." },
      },
      choices = { { text = "I'll tell him.", next = "BUSINESS", fx = { affinity = 1 } } },
    },
    priest = {
      lines = {
        { id = "p_default", text = "Bless away! A fire that's been prayed over feels warmer, and if that's only in my head, I don't mind." },
      },
      choices = {
        { text = "Light keep this fire, and all who sit by it.", next = "BACK", reply = "That's lovely, thank you. I'll sit a little closer to it tonight.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Fire keeps us warm, and prayers have nothing to do with it.", next = "BACK", reply = "Probably not, but it's a nice thought, isn't it? I'll keep it in my head, where it's warmest.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    far = {
      lines = {
        { id = "f_default", text = "You should be teaching me! Sit down and tell me the strangest thing you ever cooked over a fire, and I'll tell you mine after." },
      },
      choices = {
        { text = "Raptor, once, and I don't recommend it.", next = "BACK", fx = { affinity = 2, trait = { witty = 1 } } },
        { text = "I don't talk about it.", next = "BACK", fx = { trait = { stern = 1 } } },
      },
    },
    hunter = {
      lines = {
        { id = "hunter_l", text = "Now that's the life! Warm on one side, and nobody sneaks up on you in the night, unless they're bigger than the beast. Does it snore, though? Everyone asks me about snoring." },
        { id = "hunter_pet", when = { pet = { type = "Beast" } },
          text = "And there's the pillow, right there! Does {pet} snore? Everyone asks me about snoring, and I've never had an answer for a beast." },
      },
      choices = {
        { text = "Like a dwarf after a feast.", next = "hunter2", fx = { trait = { witty = 1 } } },
        { text = "Never. It's always listening.", next = "hunter2", fx = { trait = { cautious = 1 } } },
      },
    },
    hunter2 = {
      lines = { { id = "hunter2_l", text = "I'll put that in my next letter to Marshal McBride; he thinks camping's a hobby for fools. Pull up a log, if you like, and bring the pillow." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You're good company on a cold night, friend, and that's the best thing anyone can be on the road." },
    },
    grievance = {
      { id = "dp_gv", text = "You've soured the camp, friend, and camps are meant to be cheerful. Lighten up." },
    },
    background = { { id = "tp_bg", text = "I've not much of a story yet, which is why I'm out here, so ask me again in a year." } },
    advice = { { id = "tp_ad", text = "Sit down more. Everybody who's in a hurry ends up at the spirit healer." } },
    camping = {
      { id = "tp_camping", text = "A campfire first; any cook can learn it. Then a tent if you work leather, a fish bowl if you fish. The more trades at a fire, the better the rest." },
      { id = "tp_camping2", text = "Sit down and I'll walk you through it.", next = "camp" },
    },
    _none = { { id = "tp_none", text = "No idea! I've only just got here, so ask in Goldshire." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Faire camps up by Goldshire some months, and I learned more about sleeping outdoors from their wagon folk than from any book. They pitch a whole town in one afternoon and pack it up before breakfast!" } },
    booty_bay = { { id = "tp_booty_bay", text = "One day I want to walk all the way to Booty Bay and camp every night of the road. Everyone says the jungle will eat me, which only makes me want to go more." } },
    everlook = { { id = "tp_everlook", text = "I've heard the goblins in Everlook sell you a seat by the fire by the hour. I'd like to see somebody try that at my campfire, because I'd invite them to sit down for free." } },
  },
}
