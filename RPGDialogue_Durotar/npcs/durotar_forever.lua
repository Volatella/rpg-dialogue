-- Durotar's Forever-only people: the Den's junior skinning and mining trainers, the Valley of
-- Trials' profession guide and herbalist, Pa'zula the Sen'jin enchanter, Pal'juh the shadow
-- hunter trainee lost in Kolkar Crag, Slizzy Kreeg of Rocktusk Farm and Turroc of the Razor Hill
-- barracks. Voices: bibles/durotar_forever.md
local P = RPGDialogueAPI:Pack("rpgd.durotar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- The Den and the Valley of Trials
---------------------------------------------------------------------------

-- Kagil: junior skinning trainer at the Den.
P:NPC {
  key = "kagil", id = TODO_NPC("Kagil"), name = "Kagil", title = "Junior Skinning Trainer",
  bible = "bibles/durotar_forever.md", role = "trainer", tier = "service",
  communities = { "valley_of_trials" }, temper = { "gruff" }, values = { "practical", "craft" },
  notices = { "craft", "pet" },
  impression = {
    first = "He talks about boars and scorpids as if they owe him leather.",
    third = "{name} met Kagil, the junior skinning trainer at the Den in the Valley of Trials.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Look who's back, and with a cleaner knife than last time. Sit down; I'll show you a cut I don't teach the peons." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Got a knife? Good. Use it somewhere else unless you're paying." },
    { id = "g_default", text = "Got a knife? Then you've got half of what you need, and I'll teach you the other half." },
    { id = "g_skin", when = { profession = "Skinning" }, text = "Blood on your sleeves, I see. Show me your hands, and tell me you haven't been sawing at hides like a peon." },
    { id = "g_back", when = { metBefore = true }, text = "Back for more hides? The boars are still out there, and they're still wearing good leather." },
  },
  notice = {
    { id = "n_skin", cat = "craft", when = { profession = { name = "Skinning", min = 50 } },
      text = "Your cuts are getting cleaner, I can see it on your gear. You don't learn that from me, you learn it from a hundred boars, and you've done your hundred." },
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Keep that {pet} of yours away from my drying racks, hunter. I've lost three good hides to a hungry wolf already this season." },
  },
  start = "hello",
  nodes = {
    w2scraps = {
      lines = { { id = "w2sc_default", text = "Nothing gets wasted at the Den if I can help it. The bones go to the cook for the recruits' broth, the tusks go to a troll in Sen'jin who carves charms from them, and the fat gets rendered for lamp oil and boot grease." } },
      choices = {
        { text = "Who taught you to waste nothing?", next = "w2scraps2" },
        { text = "Why go to so much trouble over one boar?", next = "w2scraps2" },
        { text = "Let me ask you about something else, Kagil.", next = "BACK" },
      },
    },
    w2scraps2 = {
      lines = {
        { id = "w2sc2_skin", when = { profession = "Skinning" }, text = "Hunger, mostly, the same teacher every orc my age had. You've a knife on your belt, so take it from me: a beast you only half use is a beast you killed for half a reason, and the land notices." },
        { id = "w2sc2_default", text = "Hunger, the same teacher every orc my age had. A beast you only half use is a beast you killed for half a reason, and I don't care to do that twice." },
      },
      choices = { { text = "A good rule to live by.", next = "BACK" }, { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    kg_racks = {
      lines = { { id = "kg_racks_l", text = "Full, and every one of them has to be turned twice a day or it cracks in this heat. Durotar's sun will cure a hide faster than any tanning pit, but it will ruin one just as quickly if you forget it." } },
      choices = {
        { text = "Who takes the hides once they're dry?", next = "kg_racks2" },
        { text = "So the sun does half your work.", next = "BACK", reply = "Half the work and none of the blame, the way the sun likes it. I still have to turn them." },
        { text = "I have another question for you, Kagil.", next = "BACK" },
      },
    },
    kg_racks2 = {
      lines = { { id = "kg_racks2_l", text = "Huklah buys most of them to cut into jerkins and boots for the recruits, and whatever is left over goes up the road to Cutac in Razor Hill. Between the two of them, a mottled boar ends up walking out of this valley on somebody's feet." } },
      choices = {
        { text = "Then I'll bring my scraps to Huklah first.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    kg_gornek = {
      lines = { { id = "kg_gornek_l", text = "Gornek doesn't care what I do so long as the recruits come back from the boars with all their fingers. He's watched a lot of young ones pass through the Den, and he says the ones who learn a trade tend to live longer than the ones who only learn to shout." } },
      choices = {
        { text = "Do many recruits lose fingers, then?", next = "kg_gornek2" },
        { text = "He sounds like a hard master.", next = "BACK", reply = "He is, because the valley is. The recruits who listen to him live long enough to curse him." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    kg_gornek2 = {
      lines = { { id = "kg_gornek2_l", text = "Not to my knives, but the scorpids take a few, and so do the Vile Familiars up in the coven cave. Gornek is hard because the valley is hard, and he'd rather send a recruit to Razor Hill bruised than bury one at the foot of the cliffs." } },
      choices = {
        { text = "A hard teacher is a kind one, in the end.", next = "BACK", reply = "The old ones say it so, and I've come round to it myself. Soft lessons don't keep anyone alive out here.", fx = { align = { order = 1 } } },
        { text = "Recruits learn more from their own mistakes than his rules.", next = "BACK", reply = "And some never get to make a second one. Still, I'll not pretend I listened to my own elders much.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    kg_pet = {
      lines = { { id = "kg_pet_l", text = "Then teach it to bring the kill down clean, hunter, because a wolf that worries a boar for a quarter hour leaves me nothing but holes. A throat bite is best, and a beast that's been chased to death has a stiff hide and sour meat." } },
      choices = {
        { text = "I'll train it to finish quickly.", next = "BACK" },
        { text = "I had something else on my mind, Kagil.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "I'm Kagil. I teach the young ones how to take leather off a beast without ruining it, which is harder than killing the beast in the first place. Do you want to learn, or do you need a knife?" },
        { id = "h_tauren", when = { race = "Tauren" }, text = "A tauren at the Den. Your people thank the beast before they skin it, I hear, and I won't stop you, so long as you thank it quickly and keep your knife moving." },
        { id = "h_skin", when = { profession = "Skinning" }, text = "Already skinning, are you? Good. Let me see your knife, then, and we'll talk about what you're doing wrong." },
      },
      again = {
        { id = "h_again", text = "I've a hide in my lap and nothing better to do, so ask whatever you like." },
        { id = "h_again2", text = "I'm still listening, though the leather in my hands isn't." },
      },
      choices = {
        { text = "What's worth skinning around here?", next = "beasts" },
        { text = "Why bother with skinning at all?", next = "why" },
        { text = "Who else teaches a trade at the Den?", next = "den" },
        { text = "I'm ready to learn, Kagil. Teach me.", next = "BUSINESS" },
        { text = "Your racks are full of hides drying in the sun.", next = "kg_racks" },
        { text = "What does Gornek make of a skinner at the Den?", next = "kg_gornek" },
        { text = "My pet does half the hunting for me.", next = "kg_pet", when = { class = "HUNTER" } },
        { text = "What do you do with the parts you can't use?", next = "w2scraps" },
        { text = "Another time, Kagil.", next = "END" },
      },
    },
    beasts = {
      lines = {
        { id = "b_default", text = "The mottled boars on the valley floor give you your first scraps, and the scorpids up the slopes give you scales, if you can stand the smell. Raptors and kodos come later, out in the Barrens, when your knife and your nerve have grown." },
      },
      choices = {
        { text = "The boars should be culled carefully, not slaughtered.", next = "BACK", reply = "Aye. Kill them all now and there's no leather next season.", fx = { align = { order = 1 } } },
        { text = "Kill every boar in the valley. There's always more.", next = "BACK", reply = "There won't be, if every recruit thinks like you.", fx = { align = { order = -1 } } },
        { text = "Scorpids? Is there even leather on those?", next = "scorpids" },
        { text = "Let me ask you about something else, Kagil.", next = "BACK" },
      },
    },
    scorpids = {
      lines = {
        { id = "sc_default", text = "No leather, but the plates come off whole if you're patient, and leatherworkers pay for them. Mind the tail, though, because it can still sting a careless hand after the beast is dead." },
      },
      choices = {
        { text = "Waste nothing. Every part of the kill has a use.", next = "BACK", reply = "Now there's the skinner's creed, and I'm glad to hear it from a beginner. Take the plates and the meat, and the beast is honored.", fx = { align = { order = 1 } } },
        { text = "Take what sells and leave the rest for the vultures.", next = "BACK", reply = "The vultures will thank you, but the leatherworkers won't. Take a little more next time, and you'll earn a little more.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    why = {
      lines = {
        { id = "w_default", text = "Look around you. The Horde wears leather, carries leather and sleeps under leather, and none of it grows on trees. Every hide you take is one more grunt who doesn't freeze at night out on the Barrens." },
      },
      choices = {
        { text = "And it sells, I'd imagine.", next = "sells" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    sells = {
      lines = {
        { id = "se_default", text = "It sells well enough, and the traders at Razor Hill will buy whatever you can't use. Go out with an empty pack and come back with a full one, and you'll have more coin than most recruits ever see in the valley." },
      },
      choices = {
        { text = "Good, then I'll learn it the hard way.", next = "BUSINESS" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    den = {
      lines = {
        { id = "d_default", text = "Norzsh teaches mining just over there, if you'd rather hit rocks than skin things, and Zor'la keeps her herbs further up the valley. If you can't decide, Thedda will talk your ear off about every trade there is." },
      },
      choices = {
        { text = "You don't sound fond of Thedda.", next = "thedda" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    thedda = {
      lines = {
        { id = "td_default", text = "She means well, and she knows where every trainer in Durotar stands. I just think a recruit learns more by gutting a boar than by hearing about it, and that's all I'll say on it." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
        { text = "I'll be on my way.", next = "END" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I've skinned beasts since I was old enough to hold a knife, in the camps and then here. The Warchief needs leather, so I teach." } },
    advice = { { id = "tp_ad", text = "Cut along the belly, never across it. And kill the beast all the way before you start." } },
    _none = { { id = "tp_none", text = "Hides are my business, and that isn't a hide. Ask somebody with less blood on their hands." } },
  },
}

-- Norzsh: junior mining trainer at the Den.
P:NPC {
  key = "norzsh", id = TODO_NPC("Norzsh"), name = "Norzsh", title = "Junior Mining Trainer",
  bible = "bibles/durotar_forever.md", role = "trainer", tier = "service",
  communities = { "valley_of_trials" }, temper = { "gruff" }, values = { "strong", "practical" },
  notices = { "craft", "class" },
  impression = {
    first = "Behind the scowl, he cares about the copper in Durotar's hills.",
    third = "{name} met Norzsh, the junior mining trainer at the Den in the Valley of Trials.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "You. Good arms, I remember. Pick up the pick and I'll show you a better swing." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You think you've got the arms? Doubt it. Pay and learn." },
    { id = "g_default", text = "You think you've got the arms for a pick? We'll see about that." },
    { id = "g_mine", when = { profession = "Mining" }, text = "There's rock dust in your hair, so you've been working. Good, keep at it." },
    { id = "g_back", when = { metBefore = true }, text = "Pick in hand? The hills haven't moved, recruit, and neither has the copper in them." },
  },
  notice = {
    { id = "n_mine", cat = "craft", when = { profession = { name = "Mining", min = 50 } },
      text = "You've been at it properly, I can tell by your shoulders. Most recruits quit after their third blister, and you clearly didn't." },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "A warrior's arms and a warrior's patience, or I hope so. A pick wants the same swing as an axe, only you hit the same spot a hundred times." },
  },
  start = "hello",
  nodes = {
    w2find = {
      lines = { { id = "w2fd_default", text = "A lump of copper the size of my fist, pure as a coin, shaped like a wolf's head if you squint. I found it in the first week the Den was built, and I've kept it on the shelf behind my bench ever since." } },
      choices = {
        { text = "You never sold it?", next = "w2find2" },
        { text = "A wolf's head? You must squint hard.", next = "BACK", reply = "Squint all you like, recruit. I saw the wolf the day I dug it out, and I still see it." },
        { text = "Let's speak of something else, Norzsh.", next = "BACK" },
      },
    },
    w2find2 = {
      lines = {
        { id = "w2fd2_miner", when = { profession = "Mining" }, text = "Never. You swing a pick, recruit, so you'll find your own one day, the piece that comes out of the rock like it was waiting for you. Keep it, whatever it's worth, because the next one might take you thirty years." },
        { id = "w2fd2_default", text = "Never. Every recruit who says I should melt it down gets a season of extra digging, and so far I've not had to say it twice." },
      },
      choices = { { text = "I'll keep my eyes open.", next = "BACK" }, { text = "Let me ask you about something else.", next = "BACK" } },
    },
    nz_dawn = {
      lines = { { id = "nz_dawn_l", text = "Since before dawn, recruit, because the rock is cooler then and so am I. By noon the cliff walls of this valley are hot enough to cook on, and a miner who works through the heat doesn't work long." } },
      choices = {
        { text = "What do you do when the sun is up?", next = "nz_dawn2" },
        { text = "I had something else on my mind, Norzsh.", next = "BACK" },
      },
    },
    nz_dawn2 = {
      lines = { { id = "nz_dawn2_l", text = "I sit in the shade of the Den, sharpen picks and sell them to recruits who think they can mine at midday. Kagil laughs at me for it, but his hides don't fall on him if he gets dizzy." } },
      choices = {
        { text = "Then I'll mine at dawn and skin at noon.", next = "nz_dawn3" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    nz_dawn3 = {
      lines = { { id = "nz_dawn3_l", text = "Ha! That's the first sensible plan I've heard from a recruit all season. Do that until Razor Hill, and then go and find Krunn at the forge there, because he'll teach you what I can't." } },
      choices = {
        { text = "Krunn at Razor Hill. I'll find him.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    nz_buried = {
      lines = { { id = "nz_buried_l", text = "Not here, not yet, and I mean to keep it so. But I dug in the camps for the humans, and I saw a gallery come down on six orcs because the guard wanted the seam finished before supper." } },
      choices = {
        { text = "Those days are over now.", next = "nz_buried2" },
        { text = "You never speak of the camps, I'd guess.", next = "nz_buried2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    nz_buried2 = {
      lines = { { id = "nz_buried2_l", text = "Over, aye, thanks to the Warchief, and I don't talk about them much. I only tell the recruits that story so they understand why I shout when they ignore the groaning of the stone." } },
      choices = {
        { text = "The humans should pay for every one of those orcs.", next = "BACK", reply = "Plenty of orcs would agree with you. I'd rather the young ones build something than spend their lives collecting debts.", fx = { align = { honor = -1 } } },
        { text = "Better to honor them by mining safely.", next = "BACK", reply = "That's my way of it, and I'm glad someone else sees it. Six names, recruit, and none of them would want a seventh.", fx = { align = { honor = 1 } } },
        { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "internment" } } },
      },
    },
    nz_notorc = {
      lines = { { id = "nz_notorc_l", text = "So I see, and I don't care what you are, so long as you listen to the stone. The rock in Durotar doesn't know who's swinging at it, and it falls on everyone the same." } },
      choices = {
        { text = "That's fair enough.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "I'm Norzsh. I teach mining, and I sell picks to the ones too green to have their own. You think you've got what it takes to break rock all day?" },
        { id = "h_forsaken", when = { race = "Scourge" }, text = "A Forsaken with a pick. Your arms won't tire, I suppose, but I've seen your kind's bones, and I'd swing carefully if I were you." },
      },
      again = {
        { id = "h_again", text = "I've rocks waiting, and they don't split themselves. Make it quick." },
        { id = "h_again2", text = "Better hammers than your questions have deafened me, recruit, so try me." },
      },
      choices = {
        { text = "Where's the ore in Durotar?", next = "ore" },
        { text = "What makes a good miner?", next = "good" },
        { text = "What's the ore for?", next = "uses" },
        { text = "Train me.", next = "BUSINESS" },
        { text = "You look like you've been swinging that pick since dawn.", next = "nz_dawn" },
        { text = "Has anyone ever been buried in these hills?", next = "nz_buried" },
        { text = "I'm no orc, but I can swing a pick.", next = "nz_notorc", when = { race = { "Troll", "Tauren", "Scourge" } } },
        { text = "What's the best find you've had in these hills?", next = "w2find" },
        { text = "Not today.", next = "END" },
      },
    },
    ore = {
      lines = {
        { id = "o_default", text = "Copper, mostly, in veins along the cliff walls of the valley and out across the red rock toward Razor Hill. Look for green streaks in the stone, and look up too, because the best veins sit right where a harpy can drop on you." },
      },
      choices = {
        { text = "Mining builds the Horde, one ore at a time.", next = "BACK", reply = "It does. Orgrimmar's walls came from rocks like these.", fx = { align = { order = 1 } } },
        { text = "Mining's work for peons, not warriors.", next = "BACK", reply = "Go swing an axe and leave the ore to me.", fx = { align = { order = -1 } } },
        { text = "Anything better than copper nearby?", next = "better" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    better = {
      lines = {
        { id = "bt_default", text = "Tin comes out in the Barrens, and silver if you're lucky, but you'll want more skill and a stronger arm before you go looking. Mine the copper until your hands stop shaking, and then we'll talk." },
      },
      choices = {
        { text = "My hands don't shake.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    good = {
      lines = {
        { id = "g_good", text = "Patience and a strong back, and the sense to stop swinging when the rock above you starts to groan. Plenty of brave orcs have died under stone that they didn't bother to listen to." },
      },
      choices = {
        { text = "Strength matters most. Swing hard and the rock gives.", next = "BACK", reply = "Swing hard, and the rock gives, and sometimes the roof gives too. Listen first, young one, or you'll learn it the hard way.", fx = { align = { order = -1 } } },
        { text = "Patience matters most. Read the stone before you strike.", next = "BACK", reply = "That's the miner's wisdom, and it'll keep you breathing. The stone tells you everything, if you're quiet enough to hear.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    uses = {
      lines = {
        { id = "u_default", text = "Blades, armor, rivets and nails, all of which Orgrimmar eats faster than we can dig. Every bar you smelt ends up on a grunt's chest or in a grunt's hand, and that's a better use than most things in this world." },
      },
      choices = {
        { text = "So I should learn blacksmithing too?", next = "smith" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    smith = {
      lines = {
        { id = "sm_default", text = "If you want to make the blades yourself, yes, and I sell the hammer for it here. Otherwise sell your ore to someone who does, because a miner with no forge still eats." },
      },
      choices = {
        { text = "Then let's see your wares.", next = "BUSINESS" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I broke rock for the Horde before I taught it, and I'll break more when the young ones stop needing me." } },
    advice = { { id = "tp_ad", text = "Listen to the stone above you. When it talks, you leave." } },
    _none = { { id = "tp_none", text = "If it isn't in a rock, I don't know it. Ask somebody else." } },
  },
}

-- Thedda: the Valley of Trials' profession guide.
P:NPC {
  key = "thedda", id = TODO_NPC("Thedda"), name = "Thedda",
  bible = "bibles/durotar_forever.md", role = "citizen", tier = "service",
  communities = { "valley_of_trials" }, temper = { "warm" }, values = { "helpful", "practical" },
  notices = { "craft", "greenness" },
  impression = {
    first = "She knows where every trainer in Durotar keeps their bench.",
    third = "{name} met Thedda, who helps the recruits of the Valley of Trials choose their professions.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Hello, {name}, my friend! I've been thinking about which trade would suit you best. Shall I tell you?" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hello. If you want to know about a trade, ask, and I'll answer." },
    { id = "g_default", text = "Hello, {name}! Have you thought about taking up a trade? I can tell you about any of them." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome, friend! Still deciding? That's no shame, because a trade is a long road and you should pick the right one." },
    { id = "g_two", when = { any = { { profession = "Mining" }, { profession = "Skinning" }, { profession = "Herbalism" } } }, text = "You've started gathering, I see, and good for you. Do you know what you'll make with it yet?" },
  },
  notice = {
    { id = "n_green", cat = "greenness", when = { maxLevel = 4 },
      text = "You're fresh off the cart, aren't you? Don't let the trainers frighten you, because they were all as green as you once." },
  },
  start = "hello",
  nodes = {
    th_everyone = {
      lines = { { id = "th_everyone_l", text = "Most of them, because every recruit who steps off Kaltunk's list ends up asking me something sooner or later. Gornek sends the lost ones to me, and I send them on to the trainers, and some of them even come back to thank me." } },
      choices = {
        { text = "Who in the valley should I meet first?", next = "th_everyone2" },
        { text = "That sounds like a busy life.", next = "BACK", reply = "Busy enough, and I wouldn't trade it. A recruit who asks is a recruit who doesn't wander into the coven cave." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    th_everyone2 = {
      lines = { { id = "th_everyone2_l", text = "Gornek, if you haven't, and then Galgar by the cactus patch, because he'll give you a recipe for cactus apples and you'll learn cooking without spending a copper. After that, Zureetha's always looking for someone to deal with the scorpids." } },
      choices = {
        { text = "Cactus apples first, then.", next = "th_everyone3" },
        { text = "Can we turn to something else, Thedda?", next = "BACK" },
      },
    },
    th_everyone3 = {
      lines = { { id = "th_everyone3_l", text = "The thorns bite, so don't eat them raw, whatever the peons tell you. Foreman Thazz'ril's lazy peons eat them raw, and look at how much work they get done." } },
      choices = {
        { text = "I'll take that as a warning.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    th_second = {
      lines = { { id = "th_second_l", text = "Cooking, fishing and first aid, and you can learn all three without giving up anything. Every recruit should learn to bind a wound, because the Den can only patch so many of you before the supplies run out." } },
      choices = {
        { text = "Who teaches first aid around here?", next = "th_second2" },
        { text = "Who teaches first aid? And isn't fishing a waste in a desert?", next = "th_second2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    th_second2 = {
      lines = { { id = "th_second2_l", text = "Rawrk in Razor Hill teaches first aid, and he'll grumble at you while he does it. As for fishing, Durotar's coast is longer than you'd think, and the Darkspear at Sen'jin haven't gone hungry once since they came ashore." } },
      choices = {
        { text = "Rawrk and the coast. Good to know.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    th_dead = {
      lines = { { id = "th_dead_l", text = "Every trade is for the dead as well as the living, I'd think, though I've never asked one of you before. Your people brew a great deal of alchemy in the Undercity, I hear, so perhaps that would sit well with you." } },
      choices = {
        { text = "Perhaps. I'll think on it.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "Hello, {name}! I'm Thedda, and I help recruits choose a trade. If it feels like a lot to take in, that's all right, because you can always come back here, or find the trainers in Orgrimmar later." },
        { id = "h_troll", when = { race = "Troll" }, text = "Hello there! The Darkspear brought their herb lore with them from the islands, so Zor'la might suit you, but I'll tell you about all of them before you choose." },
      },
      again = {
        { id = "h_again", text = "There's no question too small for me, so don't be shy about the next one." },
        { id = "h_again2", text = "I'd rather you asked about the trades than wasted coin learning the wrong one." },
      },
      choices = {
        { text = "What are professions, exactly?", next = "what" },
        { text = "How many can I learn?", next = "how_many" },
        { text = "Who teaches here in the valley?", next = "who" },
        { text = "Which trade would you choose?", next = "choose" },
        { text = "Mark the way to a trainer for me.", next = "BUSINESS" },
        { text = "You seem to know everyone in the valley.", next = "th_everyone" },
        { text = "What about the secondary trades?", next = "th_second" },
        { text = "I'm a Forsaken. Is there a trade for the dead?", next = "th_dead", when = { race = "Scourge" } },
        { text = "Thank you, Thedda.", next = "END" },
      },
    },
    what = {
      lines = {
        { id = "w_default", text = "They're the skills of making, gathering and getting by: forging a blade, sewing a bag, cooking a meal for the road. Learn a recipe once and you can make it again whenever you have the materials, which saves you coin on the road." },
      },
      choices = {
        { text = "Learning a trade makes the Horde stronger.", next = "BACK", reply = "Stronger with every hand! Every crafter is a gift to Durotar.", fx = { align = { order = 1 } } },
        { text = "A warrior doesn't need a trade.", next = "BACK", reply = "Then a warrior will buy everything at twice the price.", fx = { align = { order = -1 } } },
        { text = "And what's the difference between them?", next = "how_many" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    how_many = {
      lines = {
        { id = "hm_default", text = "There are primary trades and secondary ones. You can hold only two primary trades at a time, and if you abandon one you lose what you learned, but cooking, fishing and first aid you can learn all together." },
      },
      choices = {
        { text = "Only two professions? Couldn't I learn more?", next = "why_two" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    why_two = {
      lines = {
        { id = "wt_default", text = "Nobody has three lives, {class}, and a craft takes your whole one if you let it. A gatherer and a crafter make a good pair, like mining with blacksmithing, or herbs with alchemy; one feeds the other." },
      },
      choices = {
        { text = "Pick what pays. Coin keeps a warrior alive.", next = "BACK", reply = "Coin's a fair reason, and I won't argue with it. Just make sure it's a craft you can stand to do every day.", fx = { align = { honor = -1 } } },
        { text = "Pick what serves the Horde best, and coin follows.", next = "BACK", reply = "A fine way to choose, and the Horde will be glad of it. Find the trainer for whatever you pick, and work hard enough that they remember your name.", fx = { align = { honor = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    who = {
      lines = {
        { id = "wh_default", text = "Kagil teaches skinning and Norzsh teaches mining, both down at the Den, and Zor'la keeps her herbs here in the valley. The rest you'll find at Razor Hill and in Orgrimmar, and I can mark any of them on your map." },
      },
      choices = {
        { text = "Are they good teachers?", next = "teachers" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    teachers = {
      lines = {
        { id = "te_default", text = "Kagil is gruff and Norzsh is gruffer, but they know their work. Zor'la speaks softly and takes her time, and she'll tell you which leaf heals and which one kills, which is worth knowing whatever trade you take." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
        { text = "I'll go and see them.", next = "END" },
      },
    },
    choose = {
      lines = {
        { id = "c_default", text = "Me? I'd sew, because a good bag is the first thing every recruit wants and the last thing anyone thinks to make. But you should choose for yourself, and think about whether you'd rather be out in the hills or at a bench." },
        { id = "c_warrior", when = { class = "WARRIOR" }, text = "For a warrior, I'd say mining and blacksmithing, because you'll always need a better blade and you might as well make it yourself. But it's your road, so choose what you'll enjoy." },
      },
      choices = {
        { text = "Out in the hills, I think.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I've tried a little of most trades, and I'm best at none of them, which makes me a very good guide." } },
    advice = { { id = "tp_ad", text = "Pick a gathering trade and a making trade that feed each other. Your purse will thank you." } },
    _none = { { id = "tp_none", text = "Sorry, friend, I only know about trades. Ask one of the grunts at the Den, they might know." } },
  },
}

-- Zor'la: junior herbalism trainer in the Valley of Trials, Darkspear.
P:NPC {
  key = "zorla", id = TODO_NPC("Zor'la"), name = "Zor'la", title = "Junior Herbalism Trainer",
  bible = "bibles/durotar_forever.md", role = "trainer", tier = "service",
  communities = { "valley_of_trials" }, temper = { "calm" }, values = { "patient", "wise" },
  notices = { "craft", "race" },
  impression = {
    first = "She misses the Echo Isles and says Durotar's herbs grow angry.",
    third = "{name} met Zor'la, the Darkspear junior herbalism trainer in the Valley of Trials.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, my friend, come and see. A new flower grew by de rocks, just for you, mon." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Ah. A face. See what grows, if you must, mon, but don't you be tramplin' it." },
    { id = "g_default", text = "Ah, a new face. Come, mon, and see what grows in this red dirt." },
    { id = "g_herb", when = { profession = "Herbalism" }, text = "You smell of peacebloom, mon, so you been out pickin' already. Good." },
    { id = "g_back", when = { metBefore = true }, text = "You come back, ya. The herbs, they don't move, but you do, and dat be how you learn them." },
  },
  notice = {
    { id = "n_herb", cat = "craft", when = { profession = { name = "Herbalism", min = 50 } },
      text = "Your fingers are stained green right to the knuckle, mon. Somebody been out pickin' every morning, and Zor'la can see it." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear child! Tell me true, mon, do you remember the islands, or did you grow up on these red rocks?" },
  },
  start = "hello",
  nodes = {
    w2angry = {
      lines = { { id = "w2ag_default", text = "Earthroot, mon, every time. On de isles it grew fat an' sweet in de wet ground, but here it twists down through de red rock lookin' for water, an' it comes up bitter an' tough an' twice as strong for de healin'." } },
      choices = {
        { text = "So the angry ones heal better?", next = "w2angry2" },
        { text = "Plants don't get angry.", next = "w2angry2" },
        { text = "I have another question for you, Zor'la.", next = "BACK" },
      },
    },
    w2angry2 = {
      lines = {
        { id = "w2ag2_herb", when = { profession = "Herbalism" }, text = "Dey do, mon, an' you seen it yourself, I think. Dig gentle round de root an' it comes up whole; yank it an' it snaps an' you get nothin'. Same as orcs, Zor'la say, but don't tell dem." },
        { id = "w2ag2_default", text = "Dey do, mon, an' dey heal better for it. Dig gentle round de root an' it comes up whole; yank it an' it snaps. Same as orcs, Zor'la say, but don't tell dem." },
      },
      choices = { { text = "Your secret's safe.", next = "BACK" }, { text = "Let me take this in another direction.", next = "BACK" } },
    },
    zl_valley = {
      lines = { { id = "zl_valley_l", text = "Both, mon, and the valley needs both. The orcs are good at fighting and bad at picking, and the trolls are the other way round, so when they come to me together, I put them to work side by side and see who learns faster." } },
      choices = {
        { text = "And who usually learns faster?", next = "zl_valley2" },
        { text = "The orcs could learn patience from your people.", next = "zl_valley2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    zl_valley2 = {
      lines = { { id = "zl_valley2_l", text = "The trolls pick faster, but the orcs remember better, because they had to learn everything new after the camps. Gornek told me that, and I think he was right, mon, a people who lost everything don't waste a lesson." } },
      choices = {
        { text = "The Horde is stronger when we learn from each other.", next = "BACK", reply = "Dat be true, mon. Thrall brought us here for dat, I think, and not only for the fighting.", fx = { align = { order = 1 } } },
        { text = "Every people should keep their own ways.", next = "BACK", reply = "Some ways, yes, mon. But a leaf don't care who picks it, and I teach it the same to everyone.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    zl_coven = {
      lines = { { id = "zl_coven_l", text = "Nothing good, mon. The Burning Blade keep their imps in that cave to the north, and the ground near the mouth has gone bitter, so even the peacebloom grows grey and sick there." } },
      choices = {
        { text = "The demons poison the soil itself?", next = "zl_coven2" },
        { text = "I've seen the imps. They're vile little things.", next = "zl_coven2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    zl_coven2 = {
      lines = { { id = "zl_coven2_l", text = "Whatever they touch, it sickens, slow but sure. Zureetha sends recruits in to clear the Vile Familiars, and I tell every one of them, mon, don't pick anything on the way out, no matter how pretty it looks." } },
      choices = {
        { text = "I won't touch a leaf near that cave.", next = "BACK", fx = { learn = { "burning_blade" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    zl_shaman = {
      lines = { { id = "zl_shaman_l", text = "You know the earth here is angry, mon, and tired too, from all the fighting the orcs did before they came. Go gentle with it, and it'll give you more herbs than it gives the others." } },
      choices = {
        { text = "I'll go gently, Zor'la.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "I am Zor'la, and I teach the herbs. Durotar is hard ground, mon, but things still grow here if you know where to look, and I can show you." },
        { id = "h_druid", when = { class = "DRUID" }, text = "A druid comes to learn herbs from a troll? You already speak to the green things, mon, so maybe you teach me something while I teach you." },
        { id = "h_shaman", when = { class = "SHAMAN" }, text = "A shaman, good. The earth spirits and the roots, they speak the same tongue, so you'll pick this up quick." },
      },
      again = {
        { id = "h_again", text = "Zor'la got another answer for you, mon. De peacebloom be listenin' too, so be nice." },
        { id = "h_again2", text = "De herbs not be goin' anywhere, mon, so take your time." },
      },
      choices = {
        { text = "What grows in Durotar?", next = "herbs" },
        { text = "Do you miss the Echo Isles?", next = "isles" },
        { text = "What are herbs good for?", next = "uses" },
        { text = "Teach me herbalism.", next = "BUSINESS" },
        { text = "You speak with orcs and trolls alike here.", next = "zl_valley" },
        { text = "What grows in the Burning Blade's cave?", next = "zl_coven" },
        { text = "I walk with the earth spirits too.", next = "zl_shaman", when = { class = "SHAMAN" } },
        { text = "Which herb grows angriest in Durotar?", next = "w2angry" },
        { text = "Another time, Zor'la.", next = "END" },
      },
    },
    herbs = {
      lines = {
        { id = "he_default", text = "Peacebloom and silverleaf, mostly, low by the rocks where the shade lasts longest, and earthroot too if you dig a little. They grow small and tough here, mon, because the sun is angry and the soil is thirsty." },
      },
      choices = {
        { text = "Every herb should be gathered with thanks.", next = "BACK", reply = "Dat be de way, mon. De earth gives, we thank.", fx = { align = { light = 1 } } },
        { text = "Herbs are weeds. Pull them and sell them.", next = "BACK", reply = "Den de earth stop giving, mon.", fx = { align = { light = -1 } } },
        { text = "How do I find them?", next = "find" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    find = {
      lines = {
        { id = "fi_default", text = "Walk slow and look down, mon, which most young orcs never do because they're too busy looking for something to fight. Silverleaf shines when the light hits it, and peacebloom be the white one the boars keep stepping on." },
      },
      choices = {
        { text = "Then I'll walk slowly.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    isles = {
      lines = {
        { id = "is_default", text = "Every day, mon. The isles were green, with fruit hanging off every branch and herbs you could pick from the beach, and now the witch doctor Zalazane sits there with his hexed slaves and we stand on the shore and watch.",
          fx = { learn = { "echo_isles" } } },
      },
      choices = {
        { text = "The Darkspear should take the isles back by force.", next = "isles_take", fx = { align = { order = -1 } } },
        { text = "Vol'jin's wise to wait. The Horde needs Sen'jin strong.", next = "isles_take", reply = "Plenty of de young ones say we should cross now, spears and all, and they be tired of waitin'.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    isles_take = {
      lines = {
        { id = "it_default", text = "Maybe so, mon, and maybe one day. Vol'jin knows the hour better than Zor'la does, and until then I grow what I can here and teach the young ones to do the same." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    uses = {
      lines = {
        { id = "u_default", text = "Potions, poultices, an' medicine for the grunts who come back with arrows in them. An alchemist will pay for every leaf you pick, and a healer will bless you for it, so either way you don't go hungry, ya?" },
      },
      choices = {
        { text = "And the ones that kill?", next = "poison" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    poison = {
      lines = {
        { id = "po_default", text = "There are some, mon, and I teach those too, so nobody puts the wrong leaf in their stew. What a rogue does with them afterward is between the rogue and the loa." },
        { id = "po_rogue", when = { class = "ROGUE" }, text = "You ask like a rogue asks, mon, and I see your hands. I teach you which leaf is which, and what you do with it is between you and the loa." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
        { text = "I'll keep that in mind.", next = "END" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I picked herbs on the Echo Isles before Zalazane took them. Now I pick dem here, and they be smaller." } },
    advice = { { id = "tp_ad", text = "Walk slow and look down, mon. The ground tells you more than the sky." } },
    _none = { { id = "tp_none", text = "That's not a leaf or a root, mon, so Zor'la don't know it. Ask the grunts." } },
  },
}

---------------------------------------------------------------------------
-- Sen'jin Village and Kolkar Crag
---------------------------------------------------------------------------

-- Pa'zula: journeyman enchanter of Sen'jin Village; A Pain in the Neck.
P:NPC {
  key = "pazula", id = TODO_NPC("Pa'zula"), name = "Pa'zula", title = "Journeyman Enchanter",
  bible = "bibles/durotar_forever.md", role = "questgiver", tier = "quest",
  communities = { "senjin" }, temper = { "sharp" }, values = { "proud", "loyal" },
  notices = { "craft", "arcane", "race" },
  impression = {
    first = "She grieves for every troll still in the Echo Isles.",
    third = "{name} met Pa'zula, the Darkspear enchanter of Sen'jin Village who unpicks Zalazane's binding spells.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back to Sen'jin, mon! For once my eyes be looking at you and not de Echo Isles, and dat be a fine thing." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Dis one come back. I be busy with my work, mon, so say what you want and leave me to it." },
    { id = "g_default", text = "Welcome to Sen'jin, {class}. Forgive me if I look past you, mon, because my eyes always drift to the Echo Isles across the water." },
    { id = "g_active", when = { questActive = TODO_QUEST("A Pain in the Neck") }, text = "Do you have the residue yet, mon? I need three, and don't you dare put one of those pendants round your neck while you're about it." },
    { id = "g_ready", when = { questReady = TODO_QUEST("A Pain in the Neck") }, text = "I can see the glow on you from here, mon. Bring it over, quick, before it fades." },
    { id = "g_done", when = { questDone = TODO_QUEST("A Pain in the Neck") }, text = "Ah, the one who freed three spirits for me. Come, sit, the fire is warm." },
    { id = "g_away", when = { away = 14, questDone = TODO_QUEST("A Pain in the Neck") }, text = "Gone {away}, and Zalazane made more pendants while you were gone. He never stop, dat one." },
  },
  notice = {
    { id = "n_ench", cat = "craft", when = { profession = "Enchanting" },
      text = "I can feel the dust on your fingers from here, mon. Somebody's been breaking down magic, and that means you can help me." },
    { id = "n_mage", cat = "arcane", when = { class = { "MAGE", "WARLOCK" } },
      text = "You carry magic like a cloak, mon, so you know what it is to bind a thing. Zalazane binds minds, and I mean to see him unbound." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear, good. Then you know the isles, or your mother did, and you know what Zalazane took from us." },
  },
  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "I am Pa'zula. I teach enchanting to them that want it, and I break Zalazane's magic for them that can't. The Echo Isles are just across the water, mon, and every troll on them wears his chain." },
        { id = "h_before", when = { questBefore = TODO_QUEST("A Pain in the Neck"), profession = "Enchanting" },
          text = "You're an enchanter, mon, and I need one. Zalazane's slaves wear pendants wrapped in binding spells, and I want them stripped and brought back to me." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("A Pain in the Neck") },
          text = "The hexed trolls on the isles wear the pendants, so you'll have to take them from the dead. Strip the magic off with your craft and bring me the residue, mon, three in all." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("A Pain in the Neck"), days = 3 } },
          text = "It's a shame about the trolls who wore them, mon, and I won't pretty it up. But with the binding gone, their spirits can rest, and that's more than Zalazane ever gave them." },
        { id = "h_done", when = { questDone = TODO_QUEST("A Pain in the Neck") },
          text = "I've been studying the residue you brought, mon. Zalazane's hexes are clever, but they're not so clever as he thinks, and that gives me hope." },
      },
      again = {
        { id = "h_again", text = "Quick now, mon, I got spells coolin' on de bench." },
        { id = "h_again2", text = "I be listenin', mon, though my eyes keep goin' back to de isles out dere." },
        { id = "h_again3", when = { questDone = TODO_QUEST("A Pain in the Neck") }, text = "Ask what you like, mon. You earned a little of my time." },
      },
      choices = {
        { text = "Who is Zalazane?", next = "zalazane" },
        { text = "What do the pendants do?", next = "pendants" },
        { text = "Your eyes keep going to the Echo Isles. Do you miss them?", next = "isles" },
        { text = "Tell me about enchanting.", next = "craft" },
        { text = "I'm a Darkspear too. Those are my people over there.", next = "xtroll", when = { race = "Troll" } },
        { text = "I bind magic too. Show me how his works.", next = "xmagic", when = { class = { "MAGE", "WARLOCK", "PRIEST" } } },
        { text = "What do you need done?", next = "BUSINESS" },
        { text = "Good luck, Pa'zula.", next = "END" },
      },
    },
    zalazane = {
      lines = {
        { id = "z_default", text = "He was one of our witch doctors, mon, a clever one, and then he went mad with power. When Vol'jin led us to the mainland, Zalazane stayed and took the isles for himself, and he hexed every troll he could catch into serving him.",
          fx = { learn = { "echo_isles" } } },
      },
      choices = {
        { text = "What made the Darkspear leave the isles?", next = "leave" },
        { text = "Can he be stopped?", next = "stop" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    leave = {
      lines = {
        { id = "le_default", text = "Zalazane, he wait until our backs be turned, mon. Thrall's Horde give us a home and a place among them, and Vol'jin owed them for saving us from the humans and the sea witch, so we came to Durotar to build it with them, and that be when he see his chance." },
      },
      choices = {
        { text = "Then Thrall owes you help taking them back.", next = "owe" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    owe = {
      big = true,
      lines = {
        { id = "ow_default", text = "Maybe he does, mon, and maybe the day comes. Vol'jin says we wait until we're strong, and the young ones say we're strong enough now. Which do you think is right?" },
      },
      choices = {
        { text = "Vol'jin is right. Strike once, and strike when you'll win.", next = "BACK", reply = "That be Vol'jin's wisdom, mon, and I think he's right. I've waited years to see the isles free, and I can wait a little longer.", fx = { align = { order = 1 } } },
        { text = "The young ones are right. Every day you wait, more are hexed.", next = "BACK", reply = "That be the young ones talkin', and maybe they're right. Every day I see more hexed faces on the isles, and it burn me.", fx = { align = { order = -1 } } },
        { text = "That isn't my choice to make.", next = "BACK" },
      },
    },
    stop = {
      lines = {
        { id = "st_default", text = "Everything can be stopped, mon, even a witch doctor. For now I take his magic apart a pendant at a time and learn how it was put together, so that when the day comes, our shamans know how to undo him." },
      },
      choices = {
        { text = "That's slow work.", next = "slow" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    slow = {
      lines = {
        { id = "sl_default", text = "Slow and sure, mon. A raptor runs at its prey and gets a spear in the throat, while a tiger waits in the grass, and I mean to be the tiger." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    pendants = {
      lines = {
        { id = "pe_default", text = "He hang dem round his slaves' necks, wrapped up in binding spells, and they hold the mind in place like a rope holds a goat. Take one off a living troll and he fights you anyway, because the hex is in him by then, so the pendants only come off the dead." },
      },
      choices = {
        { text = "So I have to kill your own people?", next = "kill" },
        { text = "What happens if I wear one?", next = "wear" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    kill = {
      big = true,
      lines = {
        { id = "k_default", text = "They're not my people now, mon, not while he holds them. They'll kill you without a thought, and the only mercy left to give them is to cut the binding after, so the spirit goes free instead of serving him in death too." },
      },
      choices = {
        { text = "Then I'll give them that mercy, and quickly.", next = "BACK", reply = "Dat be a kindness, mon, from me and from dem. Cut the binding quick, and their spirits go home to the loa.", fx = { align = { light = 1 } } },
        { text = "A hexed troll is an enemy. Mercy doesn't come into it.", next = "BACK", reply = "An enemy now, ya, but they were family once. Do what you must, but I'll grieve them anyway, mon.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    wear = {
      lines = {
        { id = "we_default", text = "Do that and you'll be wading back across to the isles to stand guard for Zalazane, mon, and I'll have to send somebody else to take it off your corpse. So don't." },
      },
      choices = {
        { text = "Understood.", next = "BACK" },
      },
    },
    isles = {
      lines = {
        { id = "i_default", text = "Every morning I can see them from here, mon, and I lived there all my life before Sen'jin. My body is on the mainland but the rest of me still sits on that beach waiting to go home." },
      },
      choices = {
        { text = "What was it like there?", next = "isles_like" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    isles_like = {
      lines = {
        { id = "il_default", text = "Warm and green, with the sea on every side and fish jumping into your hands if you stood still. Not like dis red dust, mon, where even the scorpids look thirsty." },
      },
      choices = {
        { text = "You'll see it again.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    craft = {
      lines = {
        { id = "c_default", text = "Enchanting is taking magic out of a thing and putting it into another, mon. You break down a cloak or a pendant into dust and essence, and then you bind that into a blade or a bracer, and it holds there." },
        { id = "c_ench", when = { profession = "Enchanting" }, text = "You know the start of it already, mon, the breaking down. The real art is in the binding, and binding is the same thing Zalazane does, only he binds minds and we bind steel." },
      },
      choices = {
        { text = "That sounds a lot like Zalazane's magic.", next = "same" },
        { text = "Train me.", next = "BUSINESS" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    same = {
      big = true,
      lines = {
        { id = "sa_default", text = "It is like it, mon, and I'll not hide it. The difference is what you bind and whether it wants to be bound, and a sword never asked to be free." },
      },
      choices = {
        { text = "Then power is only as good as who holds it.", next = "BACK", reply = "That be the whole lesson, mon, and you learned it fast. Zalazane hold it wrong, and now we all pay.", fx = { align = { light = 1 } } },
        { text = "Power is power. Learn his tricks and use them.", next = "BACK", reply = "Careful, mon, because that be how Zalazane started. Learn his tricks if you must, but don't learn his heart.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xtroll = {
      lines = {
        { id = "xt_default", text = "I know it, mon, and I'm sorry you have to see them this way. Maybe you'll find somebody you knew out there wearing his pendant, so if you do, cut it quick and say their name, so the spirit hears it going." },
      },
      choices = {
        { text = "I'll say their names.", next = "BACK", fx = { affinity = 2 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmagic = {
      lines = {
        { id = "xm_default", text = "His binding is old voodoo laid over the loa's names, mon, wrapped tight around the pendant like a vine. You can't burn it off without burning the mind with it, so we wait until the mind has gone and then unwrap it, slow." },
      },
      choices = {
        { text = "Crude, but effective.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I lived on the Echo Isles until Zalazane, and I've worked magic since I was small. Now I be unpickin' his." } },
    advice = { { id = "tp_ad", text = "Never wear what you take off the dead, mon. Not on the isles, anyway." } },
    echo_isles = { { id = "tp_echo", text = "The Echo Isles are our home, mon, and Zalazane's now, until we take them back. Every troll on those beaches wears his chain." } },
    _none = { { id = "tp_none", text = "Dat one be over my head, mon. Ask Master Gadrin, he knows more than me about most things." } },
  },
}

-- Pal'juh: shadow hunter trainee stranded in Kolkar Crag; Lost in the Shadows (escort).
P:NPC {
  key = "paljuh", id = TODO_NPC("Pal'juh"), name = "Pal'juh", title = "Shadow Hunter Trainee",
  bible = "bibles/durotar_forever.md", role = "questgiver", tier = "quest",
  temper = { "proud" }, values = { "brave", "ambitious" },
  notices = { "class", "race" },
  impression = {
    first = "She is brave, quick and too proud to admit she was frightened.",
    third = "{name} met Pal'juh, a young Darkspear shadow hunter trainee stranded among the centaur of Kolkar Crag.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You be back, mon! I be careful dis time, I promise, and I be glad you came, because I trust you more dan Master Vornal." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back to stare at Pal'juh, eh? I not be needin' rescue dis time, mon, so don't look at me like dat." },
    { id = "g_default", text = "Psst! Down here, mon, and keep your head low before the centaur see you." },
    { id = "g_active", when = { questActive = TODO_QUEST("Lost in the Shadows") }, text = "We best hurry before more of them show up, mon." },
    { id = "g_done", when = { questDone = TODO_QUEST("Lost in the Shadows") }, text = "Yes, I'm back in the crag, and yes, Master Vornal shouted. I'm being careful this time, mon, I swear it." },
  },
  notice = {
    { id = "n_shaman", cat = "class", when = { class = { "SHAMAN", "PRIEST" } },
      text = "You carry the spirits with you, mon, I can feel it. Mine ran dry in here, so now I be hidin' behind a rock like a frog." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear! Thank the loa, mon, because an orc would never let me forget this." },
  },
  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Lost in the Shadows") } }, key = true, text = "I am Pal'juh, and I'm going to be a shadow hunter, mon, though I'm not much of one today. I came to scout the crag on my own and my magic ran out at the wrong time, so I've been hiding here ever since." },
        { id = "h_done", when = { questDone = TODO_QUEST("Lost in the Shadows") }, text = "You got me out once, mon, and I came back in, I know. But I'm watching where the centaur sleep this time, so the next one Vornal sends in isn't walking in blind." },
      },
      again = {
        { id = "h_again", text = "Quick, mon, ask what you need. They patrol every little while." },
        { id = "h_again2", text = "Still here? Keep your voice down, mon." },
      },
      choices = {
        { text = "What are you doing in here alone?", next = "alone" },
        { text = "What did you see in the crag?", next = "scout" },
        { text = "Who's your teacher?", next = "vornal" },
        { text = "What's a shadow hunter, anyway?", next = "shadow" },
        { text = "I'm a shadow-touched one myself. Want a lesson?", next = "xpriest", when = { class = { "PRIEST", "WARLOCK" } } },
        { text = "What did Vornal say when you got back?", next = "after", when = { questDone = TODO_QUEST("Lost in the Shadows") } },
        { text = "Let's get you out of here.", next = "BUSINESS", when = { ["not"] = { questDone = TODO_QUEST("Lost in the Shadows") } } },
        { text = "Stay hidden. I'll be back.", next = "END" },
      },
    },
    alone = {
      lines = {
        { id = "a_default", text = "Proving something, mon, if I'm honest. The other trainees go out in threes and come back with nothing, and I thought one quiet troll could see more than three loud ones." },
      },
      choices = {
        { text = "And were you right?", next = "right" },
        { text = "That was foolish.", next = "foolish" },
      },
    },
    right = {
      lines = {
        { id = "r_default", text = "Half right, mon. I saw plenty, and then my magic gave out and I couldn't hide myself any more, so now I'm a quiet troll stuck behind a rock with a head full of things to report." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    foolish = {
      big = true,
      lines = {
        { id = "f_default", text = "Maybe it was, mon. But Pal'juh never been good at waitin', and if everybody waits for a war party, the centaur ride on the valley while we're still counting spears." },
      },
      choices = {
        { text = "You were brave. The Horde needs that.", next = "BACK", reply = "Brave, ya, and stupid too, but the Horde can use both. Thanks for coming after me, mon.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Courage without discipline gets scouts killed.", next = "BACK", reply = "Ya, I know, I know, and my master will say the same. Next time I wait for the war party, mon, maybe.", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    scout = {
      lines = {
        { id = "s_default", text = "Kolkar, mon, more than I thought, and they're gathering. Their warlord Kolkanis wants to ride on the Valley of Trials and Sen'jin and Razor Hill, and some of the young ones even talk about Orgrimmar's gates." },
        { id = "s_lar", when = { questDone = TODO_QUEST("Thwarting Kolkar Aggression") }, text = "Kolkar, mon, though fewer since somebody went through their camps for Lar Prowltusk. Their warlord Kolkanis still wants Durotar's towns, so they're angry as well as fewer." },
      },
      choices = {
        { text = "Orgrimmar? Centaur can't take Orgrimmar.", next = "orgrimmar" },
        { text = "Who is Kolkanis?", next = "kolkanis" },
        { text = "Who knows about this?", next = "knows" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    orgrimmar = {
      lines = {
        { id = "o_default", text = "No, mon, and they know it too. But they don't need to take it, only to burn the farms and catch the recruits outside the walls, and that would hurt the Horde plenty." },
      },
      choices = {
        { text = "Then we strike them first.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    kolkanis = {
      lines = {
        { id = "ko_default", text = "Their warlord in the crag, mon, big and loud, with a voice like a falling rock. The others do what he says because he hits harder than any of them, and I watched him beat one of his own for being slow." },
      },
      choices = {
        { text = "How do we get past him?", next = "route" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    route = {
      lines = {
        { id = "ro_default", text = "We don't go past him, mon, we go round. The way I came in is narrow and quiet, and if they spot us there we run, and we don't stop until I can see the village." },
        { id = "ro_active", when = { questActive = TODO_QUEST("Lost in the Shadows") }, text = "Same as I said, mon, the narrow way and then we run. Take a moment when I say so, and not before." },
      },
      choices = {
        { text = "Lead the way.", next = "BUSINESS" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    after = {
      lines = {
        { id = "af_default", text = "That I got myself in trouble again, mon, and that I should learn my lesson about going alone. Then he thanked you, and then he told me again that I act like a raptor and not a tiger, in front of everybody." },
      },
      choices = {
        { text = "And have you learned your lesson?", next = "lesson" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    lesson = {
      lines = {
        { id = "le_default", text = "Some of it, mon. I came back here, didn't I, but this time I told Master Vornal first, and I brought three times the magic I need. That's practically a tiger." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    knows = {
      lines = {
        { id = "k_default", text = "Lar Prowltusk at Sen'jin watches the Kolkar, mon, and Master Vornal will hear everything from me as soon as I'm out. If I get out, that is, which is where you come in." },
      },
      choices = {
        { text = "I'll get you out.", next = "BUSINESS" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    vornal = {
      lines = {
        { id = "v_default", text = "Master Vornal in Sen'jin, mon. He's patient and he's careful and he says I act more like a raptor than a tiger, which he doesn't mean kindly." },
      },
      choices = {
        { text = "What does he mean by that?", next = "raptor" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    raptor = {
      lines = {
        { id = "ra_default", text = "A raptor sees its prey and runs straight at it, screaming, mon, and a tiger waits in the grass until the moment is right. I keep telling him I'll learn to wait, and then I see something interesting and off I go." },
      },
      choices = {
        { text = "A raptor eats too, you know.", next = "rap_end", fx = { affinity = 1 } },
        { text = "He's right. I'll learn to wait.", next = "rap_end" },
      },
    },
    rap_end = {
      big = true,
      lines = {
        { id = "re_default", text = "Ha! Tell him that, mon, and see what he says. Which would you be, if you had to choose, the raptor or the tiger?" },
      },
      choices = {
        { text = "The tiger. Patience wins hunts.", next = "BACK", reply = "The tiger, eh? You'd make a fine shadow hunter, mon. Sit still in the brush a whole night and tell me after if you still like the tiger.", fx = { align = { honor = -1 } } },
        { text = "The raptor. Charge in and meet the enemy head on.", next = "BACK", reply = "The raptor, eh? Ha! You and me both, mon, and look where it got me.", fx = { align = { honor = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    shadow = {
      lines = {
        { id = "sh_default", text = "The Darkspear's own hunters and healers, mon, walking with the loa and the shadow both. We hunt what threatens the tribe, and we curse it, and we heal our own after, if the spirits are willing." },
      },
      choices = {
        { text = "Curse it? Is that what ran out?", next = "magic" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    magic = {
      lines = {
        { id = "m_default", text = "Curses and all the rest ran out, mon. A trainee only has so much, and I spent mine on a curse to weaken one big centaur and a shadow word to make another one regret chasing me, and then I had nothing left to hide with." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
        { text = "Rest, then. We'll go when you're ready.", next = "BUSINESS" },
      },
    },
    xpriest = {
      lines = {
        { id = "xp_default", text = "A lesson from you, mon? Maybe, when I'm not crouching in a centaur camp. The shadow is a sharp knife, and I'd like to hear how somebody else holds it." },
      },
      choices = {
        { text = "Use it carefully. Shadow takes as much as it gives.", next = "BACK", reply = "Dat be the truth, mon, and I'll remember it. The shadow be hungry, and I don't want to feed it too much.", fx = { align = { light = 1 } } },
        { text = "Use it without fear. Fear is what makes it bite.", next = "BACK", reply = "Without fear? That be a brave way to hold it, mon. I'll think on it, when I'm not hidin' from centaur.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I'm Darkspear, born on the islands and training under Master Vornal in Sen'jin. That's all, mon, and I'd like it to stay that way, without the word 'dead' at the end." } },
    advice = { { id = "tp_ad", text = "Don't scout alone, mon. I'll learn it eventually, but you should learn it from me first." } },
    _none = { { id = "tp_none", text = "Ask me about that when we're out of the crag, mon, not before." } },
  },
}

---------------------------------------------------------------------------
-- Rocktusk Farm
---------------------------------------------------------------------------

-- Slizzy Kreeg: orc at Rocktusk Farm raising Morok'ra, a beast left for dead.
P:NPC {
  key = "slizzy", id = TODO_NPC("Slizzy Kreeg"), name = "Slizzy Kreeg",
  bible = "bibles/durotar_forever.md", role = "citizen", tier = "service",
  temper = { "fierce" }, values = { "strong", "loyal" },
  notices = { "pet", "mount" },
  impression = {
    first = "She is gentle with her half-dead beast and hard with everyone else.",
    third = "{name} met Slizzy Kreeg of Rocktusk Farm, who is nursing a beast called Morok'ra back to health to ride into battle.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "You. The little beast likes you, so you can come closer." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Watch your step. Stay away from the beast." },
    { id = "g_default", text = "Watch your step. This little beast has been through enough." },
    { id = "g_back", when = { metBefore = true }, text = "Hiya, pal! Morok'ra's eating now, so mind your fingers." },
  },
  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Keep your {pet} back a pace. Morok'ra doesn't know yet who's a friend, and it ought to learn that slowly." },
    { id = "n_mount", cat = "mount", when = { mounted = true },
      text = "Get down off that beast before Morok'ra sees it, or it'll try to fight it, and it isn't ready." },
  },
  start = "hello",
  nodes = {
    w2ride = {
      lines = { { id = "w2rd_default", text = "Kolkar Crag. The centaur think the ridge is theirs, and I want them to see us come over it, the two of us that everyone said should have been left in the scrub to die." } },
      choices = {
        { text = "Is that wise, just the two of you?", next = "w2ride2" },
        { text = "Revenge makes a poor saddle.", next = "w2ride2" },
        { text = "I had something else on my mind, Slizzy.", next = "BACK" },
      },
    },
    w2ride2 = {
      lines = {
        { id = "w2rd2_hunter", when = { class = "HUNTER" }, text = "Not wise, no. But you've a beast that follows you, so you'll know there's a day when it stops being a pet and starts being half of you. I want that day to happen on a battlefield, not in a pen." },
        { id = "w2rd2_default", text = "Not wise, no. But there's a day when a beast stops being a pet and becomes half of you, and I want that day to happen on a battlefield and not in a pen at Rocktusk Farm." },
      },
      choices = { { text = "Then may that day come.", next = "BACK" }, { text = "Let me ask you about something else.", next = "BACK" } },
    },
    sk_boars = {
      lines = { { id = "sk_boars_l", text = "They don't, because Morok'ra is too weak to frighten anything yet, and they know it. The farmers keep the sows penned away from him all the same, because a beast that's starved once never forgets the taste of hunger." } },
      choices = {
        { text = "What do you feed him, then?", next = "sk_boars2" },
        { text = "The farmers put up with you well enough.", next = "BACK", reply = "They do, because I keep watch over their pens at night, and a watchman is worth his keep." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    sk_boars2 = {
      lines = { { id = "sk_boars2_l", text = "Scraps from the butchering, which the farm gives me in exchange for keeping watch at night. Orgrimmar eats a lot of pork, and the farm feeds most of it, so there's always enough left over for one hungry beast." } },
      choices = {
        { text = "A fair trade for a night's watch.", next = "sk_boars3" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    sk_boars3 = {
      lines = { { id = "sk_boars3_l", text = "More than fair; I'd watch for nothing if I had to. Once Morok'ra can fight, the farm gets two guards for the price of one, and I've told them so." } },
      choices = {
        { text = "Then they've got a bargain.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    sk_scorpids = {
      lines = { { id = "sk_scorpids_l", text = "The venomtails, and they're bolder this season than I've ever seen them. They come for the feed and stay for anyone careless, and Rhinag got stung not long ago and nearly died of it." } },
      choices = {
        { text = "Is Rhinag all right now?", next = "sk_scorpids2" },
        { text = "Morok'ra could hunt them one day.", next = "sk_scorpids2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    sk_scorpids2 = {
      lines = { { id = "sk_scorpids2_l", text = "Rhinag pulled through, thanks to Kor'ghan's antidote and a fast pair of legs. And yes, I'll set Morok'ra on the scorpids first when he's ready, because there's no better training than an enemy that can sting back." } },
      choices = {
        { text = "He'll earn his name on them.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "I'm Slizzy Kreeg. This is Morok'ra, and it was left for dead, but it'll start its training soon. Once it's broken and battle-hardened, we'll ride into battle as one, and our enemies will learn to fear us both." },
        { id = "h_hunter", when = { class = "HUNTER" }, text = "You'll know not to loom over a frightened beast, hunter. This is Morok'ra, and once it's strong we'll ride to war together." },
      },
      again = {
        { id = "h_again", text = "Morok'ra needs feeding, so keep it short." },
        { id = "h_again2", text = "Speak low, and I'll tell you what I can." },
      },
      choices = {
        { text = "What happened to it?", next = "found" },
        { text = "How do you train a beast for war?", next = "train" },
        { text = "What is Rocktusk Farm?", next = "farm" },
        { text = "I tame beasts myself. Any advice?", next = "xhunter", when = { class = "HUNTER" } },
        { text = "The farm's boars don't seem to fear Morok'ra.", next = "sk_boars" },
        { text = "Scorpids come up out of the rocks round here, I hear.", next = "sk_scorpids" },
        { text = "Where will you ride first, once Morok'ra is ready?", next = "w2ride" },
        { text = "Good luck with it.", next = "END" },
      },
    },
    found = {
      lines = {
        { id = "f_default", text = "I found it in the scrub off the western road, torn up and too weak to stand, with whatever did it long gone. Most would have finished it, but I saw it bite at me with half its blood on the ground, and I knew it was worth keeping." },
      },
      choices = {
        { text = "An injured creature deserves care.", next = "BACK", reply = "Sure, sure. Nobody's paying me for it, so don't go telling folk I'm soft.", fx = { align = { light = 1 } } },
        { text = "An injured beast should be put down.", next = "BACK", reply = "Not this one. Get away from it.", fx = { align = { light = -1 } } },
        { text = "You should have ended its pain.", next = "mercy" },
        { text = "It's lucky you found it.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    mercy = {
      big = true,
      lines = {
        { id = "me_default", text = "Ended it? It still had fight in it. That's the only thing that counts, in a beast or in an orc." },
      },
      choices = {
        { text = "Anything that still fights deserves a chance.", next = "BACK", reply = "I said so, and Morok'ra proves it every day. Look at him now, still fighting.", fx = { align = { light = 1 } } },
        { text = "A crippled beast is a burden. Mercy is quicker.", next = "BACK", reply = "Quicker, sure, and I'd have lost the best beast I ever had. Morok'ra limps, but he still bites harder than anything in my pens.", fx = { align = { light = -1 } } },
      },
    },
    train = {
      lines = {
        { id = "t_default", text = "First you keep it alive, and then you feed it from your own hand until it knows your smell. After that comes the breaking, which is slow and hard on both of you, and then the fighting, where it learns not to run from steel." },
      },
      choices = {
        { text = "Breaking it? That sounds cruel to me.", next = "break" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ["break"] = {
      big = true,
      lines = {
        { id = "br_default", text = "It's not cruel, it's honest. A war beast that won't take orders gets its rider killed, and then itself, so I break its fear and keep its fury." },
      },
      choices = {
        { text = "Discipline makes it strong. You're doing right by it.", next = "BACK", reply = "It's slow, but it's right, and the beast knows it. Give it a month and it'll come to my whistle like a grunt to the dinner horn.", fx = { align = { order = 1 } } },
        { text = "Keep some of its wildness. That's where its courage lives.", next = "BACK", reply = "I'll keep it, don't worry, because a beast with no wildness is just a pet. The courage stays.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    farm = {
      lines = {
        { id = "fa_default", text = "It raises boars, mostly, just down the road from Orgrimmar's gates, close enough to the city's guards to make the farmers feel safe. It feeds the city and gives me a quiet corner to work, and the swine don't mind Morok'ra so long as it's tied." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhunter = {
      lines = {
        { id = "xh_default", text = "Yours follows you because it chose to, I'd guess, and mine will follow me because it has to, at first. Feed it yourself and never let anyone else, that's all I know, and it seems to be enough." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Got the saddle and no mount, see? Morok'ra will fix that." } },
    advice = { { id = "tp_ad", text = "Don't turn your back on anything with teeth, even when it's yours." } },
    _none = { { id = "tp_none", text = "No idea, and I don't much care. I've a beast to feed." } },
  },
}

---------------------------------------------------------------------------
-- Razor Hill
---------------------------------------------------------------------------

-- Turroc: Razor Hill Barracks; For Honor (the fallen of Tiragarde Keep).
P:NPC {
  key = "turroc", id = TODO_NPC("Turroc"), name = "Turroc",
  bible = "bibles/durotar_forever.md", role = "questgiver", tier = "quest",
  communities = { "razor_hill" }, temper = { "grim" }, values = { "honor", "loyal" },
  notices = { "class", "soldier" },
  impression = {
    first = "He wants his fallen warriors' weapons brought home from Tiragarde Keep.",
    third = "{name} met Turroc of the Razor Hill barracks, who honors the Horde warriors who fell at Tiragarde Keep.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "{name}, welcome back. The wall stands because of you, and I'll not forget it while I live." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Speak plainly and quickly. I've little patience left, {class}, and none at all for those who've wasted it." },
    { id = "g_default", text = "Speak plainly, {class}. I've no patience left for anything else." },
    { id = "g_active", when = { questActive = TODO_QUEST("For Honor") }, text = "Have you done what I asked? The bow, the axe and the shield, and not one of them left in human hands." },
    { id = "g_done", when = { questDone = TODO_QUEST("For Honor") }, text = "Look at the wall, {name}. Those warriors will always be remembered, and you made sure of it." },
    { id = "g_away", when = { away = 14, questDone = TODO_QUEST("For Honor") }, text = "Nothing's moved in {away}. The weapons are still on the wall, and the grunts still touch the shield before they march." },
  },
  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "Then you'll know, warrior, what it means when a blade comes home without the hand that held it." },
    { id = "n_vet", cat = "soldier", when = { minLevel = 20 },
      text = "You've seen fighting since you left the valley, I can tell by the way you stand. Then you've lost friends too, and you know why I ask what I ask." },
  },
  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "I'm Turroc. I keep the barracks and the memory of those who don't come back to them. We lost many brave warriors when we sacked Tiragarde Keep, and the humans are still sitting on their bones." },
        { id = "h_before", when = { questBefore = TODO_QUEST("For Honor") },
          text = "The humans have reinforced the ruins around Tiragarde Keep, and our dead are still lying there where we can't reach them to honor them. Their weapons, at least, I want back, and I want them hung where every grunt can see them." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("For Honor") },
          text = "A bow, a battleaxe and a shield, all left in the ruins round the keep. Search the watchtower and the houses, and don't come back with any human's junk instead of ours." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("For Honor"), days = 3 } },
          text = "I hung them myself last night, with every grunt in the barracks watching. Nobody said anything for a long while, and then old Gorrak, our oldest grunt, said their names, all of them, and I'll not forget that." },
        { id = "h_done", when = { questDone = TODO_QUEST("For Honor") },
          text = "Their weapons hang on the barracks wall now. Every recruit who passes through Razor Hill looks at them, and I tell them who carried them, and how they fell." },
      },
      again = {
        { id = "h_again", text = "If there's more, say it plainly and say it now." },
        { id = "h_again2", text = "Nothing's pulling me away, so tell me what you need." },
      },
      choices = {
        { text = "Tell me about Tiragarde Keep.", next = "keep" },
        { text = "Who were the warriors who fell?", next = "fallen" },
        { text = "Why do the weapons matter so much?", next = "why" },
        { text = "What's it like, keeping Razor Hill's barracks?", next = "barracks" },
        { text = "I hear the spirits of the dead. Shall I speak for yours?", next = "xshaman", when = { class = "SHAMAN" } },
        { text = "I died once. Nobody hung my sword on a wall.", next = "xforsaken", when = { race = "Scourge" } },
        { text = "I'll bring their weapons home.", next = "BUSINESS", when = { ["not"] = { questDone = TODO_QUEST("For Honor") } } },
        { text = "I'll leave you to it.", next = "END" },
      },
    },
    keep = {
      lines = {
        { id = "k_default", text = "A Kul Tiran fort on the coast south of here, built by Proudmoore's men to keep a boot on Durotar's throat. We stormed it and broke it, and we paid for it in blood, and now the humans have crept back into the ruins and patched the walls." },
      },
      choices = {
        { text = "Couldn't the Horde take it back?", next = "retake" },
        { text = "Who holds it now?", next = "holds" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    retake = {
      big = true,
      lines = {
        { id = "rt_default", text = "Gar'Thok says not yet, and Gar'Thok answers to the Warchief. Thrall wants Durotar held and quiet, not a war on every shore, and I understand it even when I don't like it. What would you do?" },
      },
      choices = {
        { text = "Obey the Warchief. A quiet Durotar is a strong one.", next = "BACK", reply = "It chafes, but the Warchief knows best, and I'll trust him.", fx = { align = { order = 1 } } },
        { text = "Burn them out. Leaving them there dishonors our dead.", next = "BACK", reply = "I've had to swallow that same fire. Maybe one day Gar'Thok will say yes, and I'll be first to the shore.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    holds = {
      lines = {
        { id = "ho_default", text = "Kul Tiran marines, what's left of the admiral's fleet, too stubborn to sail home since we killed him at Theramore. They shoot from the walls and patrol the ruins, and they'd take any orc's skull for a trophy." },
      },
      choices = {
        { text = "What do you think of the admiral?", next = "admiral" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    admiral = {
      lines = {
        { id = "ad_default", text = "Proudmoore came across the sea to finish us, and his own daughter stood with the Warchief against him. He died with his sword in his hand, which is more than he meant to give us." },
      },
      choices = {
        { text = "He was an enemy, but he died bravely. I respect that.", next = "BACK", reply = "So do I, though it costs me to say it. He came to destroy us, but he died like a warrior, and that's worth something.", fx = { align = { honor = 1 } } },
        { text = "Brave or not, he got what he came for.", next = "BACK", reply = "He did, in the end, and the sea took him home. I'll not weep for him, but I won't spit on his grave either.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    fallen = {
      lines = {
        { id = "f_default", text = "Good warriors, every one, and I'd tell you all their names if we had the night for it. The bow belonged to a hunter who could put an arrow through a gull, and the axe to a big brute who sang while he fought, and the shield was carried by the one who held the gate while the rest of us got through." },
      },
      choices = {
        { text = "You were there?", next = "there" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    there = {
      lines = {
        { id = "th_default", text = "I was there. I came back, and they didn't, and the difference between us was a few steps and some luck. So I keep their memory, because it's the only debt I can still pay." },
      },
      choices = {
        { text = "Do you still dream of it?", next = "dream" },
        { text = "That's not a debt. That's honor.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    dream = {
      lines = {
        { id = "dr_default", text = "Some nights. I hear the gate breaking and the singer still singing, and then I wake up in the barracks with forty grunts snoring around me. It's not the worst way to wake." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    why = {
      lines = {
        { id = "w_default", text = "An orc who isn't remembered dies twice, my grandfather said. We can't bring the bodies home, so a weapon on the wall says that they fought, and that the Horde hasn't forgotten them." },
      },
      choices = {
        { text = "Honor the dead, and the living fight harder.", next = "BACK", reply = "Aye. I hang every weapon I can find. That axe by the door belonged to a grunt who fell on Tiragarde's walls, and nobody passes it without nodding.", fx = { align = { honor = 1 } } },
        { text = "The dead don't care. Weapons belong in living hands.", next = "BACK", reply = "Maybe the dead don't, but the living do. A grunt sees his friend's blade on my wall and knows he won't be forgotten either.", fx = { align = { honor = -1 } } },
        { text = "Where will you hang them?", next = "wall" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    wall = {
      lines = {
        { id = "wa_default", text = "On the wall above the barracks door, where every grunt passes under them twice a day. A recruit who looks up and asks whose they were has already learned the first lesson." },
        { id = "wa_done", when = { questDone = TODO_QUEST("For Honor") }, text = "Above the barracks door, where you saw them. The grunts touch the shield on the way out, for luck, though I've never told them to." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    orgnil = {
      lines = {
        { id = "og_default", text = "Orgnil Soulscar hunts the Burning Blade for Razor Hill, and he's a careful one, more careful than I'd be. These days he watches the cultists in the hills more than the humans on the coast, and he may be right to.",
          fx = { learn = { "burning_blade" } } },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    barracks = {
      lines = {
        { id = "b_default", text = "Long nights, and green grunts who think a war is a story. I feed them, I drill them, and I send them to Gar'Thok and Orgnil, and I try to send them out knowing what they're fighting for." },
      },
      choices = {
        { text = "Who is Orgnil?", next = "orgnil" },
        { text = "What are they fighting for?", next = "for" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ["for"] = {
      lines = {
        { id = "fo_default", text = "They fight for Durotar, a home of our own, after the camps and the chains. The Warchief gave us that, and every grunt who dies at Tiragarde dies keeping it." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xshaman = {
      lines = {
        { id = "xs_default", text = "You'd do that? Then go to the ruins with the weapons in your hands and tell them they're going home. I can't hear the spirits, but I'd like to think someone told them." },
      },
      choices = {
        { text = "I'll tell them.", next = "BACK", fx = { affinity = 2 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xforsaken = {
      lines = {
        { id = "xf_default", text = "Nobody did, and I'm sorry for it, though your kind is a mystery to me. The Banshee Queen fights beside the Warchief, and that's enough for me to call you kin of the Horde." },
      },
      choices = {
        { text = "Then remember me when I fall again.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I fought at Tiragarde. That's the part of my story worth telling." } },
    advice = { { id = "tp_ad", text = "Learn the names of the ones beside you. You'll want them later." } },
    _none = { { id = "tp_none", text = "Not my business. Ask Gar'Thok, or somebody who sits in a chair." } },
  },
}
