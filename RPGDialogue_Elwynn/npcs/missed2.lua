-- Elwynn folk a roster scan found missing, part two: Eastvale Logging Camp (Eldrin the tailor and the
-- camp's children Eric, Jay, Kevin, Kyle and Solomon), Morley Eberlein in the Tower of Azora, and the
-- three merchants in Westbrook Garrison's store room (Quartermaster Hicks, Quartermaster Hudson,
-- Veldan Lightfoot). Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.elwynn")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Eric: an Eastvale child who watches the loggers and wants an axe of his own.
P:NPC {
  key = "eric_eastvale", id = TODO_NPC("Eric"), name = "Eric", gender = "male",
  bible = "bibles/missed.md", role = "child", tier = "service", communities = { "eastvale" },
  temper = { "eager" }, values = { "strong" }, notices = { "kit" },
  impression = {
    first = "Eric hangs about the Eastvale Logging Camp with a stick over his shoulder like a woodsman's axe. He knows which tree every logger is cutting and how long it ought to take.",
    third = "{name} met Eric, a boy at the Eastvale Logging Camp who means to be a logger.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's you! I told everyone you'd come back and fight the wolves, and they didn't believe me!" },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Go away. I don't like you, and I'm going to get my own axe so I don't need you." },
    { id = "g_default", text = "Hello! Are you here to help with the wolves? Everybody who comes with a sword is here about the wolves." },
    { id = "g_back", when = { metBefore = true }, text = "You came back! Did you get any wolves? How many?" },
  },
  notice = {
    { id = "n_axe", cat = "kit", when = { class = { "WARRIOR", "SHAMAN" } },
      text = "Is that a real axe? The loggers won't let me hold theirs, not even the little one for kindling." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm Eric. I'm going to be a logger when I'm big, and I already know how to tell which way a tree's going to fall, mostly." } },
      again = {
        { id = "h_again", text = "I know loads about the camp, so ask me anything!" },
        { id = "h_again2", text = "One more! I like this game." },
      },
      choices = {
        { text = "How do you tell which way it falls?", next = "fall" },
        { text = "Tell me about the wolves.", next = "wolves" },
        { text = "Who else plays around the camp?", next = "others" },
        { text = "Who in the camp is your family?", next = "yfamily" },
        { text = "What's the biggest tree ever cut here?", next = "ybig" },
        { text = "I'm a dwarf. We know about axes.", next = "ydwarf", when = { race = "Dwarf" } },
        { text = "Show me how the loggers cut the notch.", next = "e3_notch" },
        { text = "Does the supply wagon come regularly?", next = "q7_wagon" },
        { text = "Test me, then. Which way does a tree fall?", next = "q7_quiz" },
        { text = "Keep clear of the saws, Eric.", next = "END" },
      },
    },
    fall = {
      lines = { { id = "f_default", text = "You look where the heavy branches are, and where they cut the notch, and then you stand on the other side. I only got it wrong once, and Supervisor Raelen shouted so loud the horses jumped." } },
      choices = {
        { text = "What did the Supervisor say?", next = "raelen" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    raelen = {
      lines = { { id = "r_default", text = "That I'm to stay behind the woodpile till I'm taller than it. I measure myself against it every morning, and I've only got about two logs to go." } },
      choices = { { text = "Two logs isn't long. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    wolves = {
      lines = { { id = "w_default", text = "They come right up to the edge of the cutting now, the big grey ones, and the bears as well. The men won't go out to the far trees without a guard, so there's less chopping to watch, and it's boring." } },
      choices = { { text = "I'll see what I can do. Something else.", next = "BACK" } },
    },
    others = {
      lines = { { id = "o_default", text = "There's Jay, who's my friend, and Solomon, who's older and thinks he's in charge of us. Kevin and Kyle have to stay in the house, so we shout to them through the window." } },
      choices = { { text = "A good crew. Something else.", next = "BACK" } },
    },
    yfamily = {
      lines = { { id = "yf_default", text = "My dad's a feller, the best one in the camp, and he can put a tree down so straight you could lay a ruler on it. Mum cooks for all the loggers, so I eat with forty men every night, and they all tell me off for the same things." } },
      choices = {
        { text = "Is your father worried about the wolves?", next = "ywolfdad" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ywolfdad = {
      narr = "He scuffs a wood chip with his boot and doesn't look up.",
      lines = { { id = "ywd_default", text = "He won't say, but he sharpens his axe twice now, once for trees and once for something else. Some of the men want to burn back the woods so the wolves have nowhere to hide. Dad says the forest was here first. Who's right?" } },
      choices = {
        { text = "Burn it back. The camp must be safe.", next = "BACK", reply = "You sound just like Mister Fenwick. He's very loud about it.", fx = { align = { light = -1 } } },
        { text = "Your dad. Don't burn the forest.", next = "BACK", reply = "I'll tell him you said so. He'll like that.", fx = { align = { light = 1 } } },
      },
    },
    ybig = {
      lines = { { id = "yb_default", text = "An oak so old it had a hollow you could stand up in, and when it came down the whole camp shook and the birds went up all at once. They sent it to Stormwind for the cathedral roof, the Supervisor said, so a bit of Eastvale is holding up the Light." } },
      choices = {
        { text = "That's a proud thing for a camp.", next = "yproud" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yproud = {
      lines = { { id = "yp_default", text = "It is! When I'm grown I'm going to cut one even bigger, and they'll put it in the King's own keep, and I'll go and knock on it and say, that one's mine." } },
      choices = { { text = "I believe you will. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    ydwarf = {
      lines = {
        { id = "ydw_default", text = "Dwarves use axes for fighting, though, don't they, not trees? Dad says a fighting axe is the wrong shape for felling, too thin in the bit, but I'd still like to hold one, just for a moment." },
        { id = "ydw_warrior", when = { class = "WARRIOR" }, text = "And you're a warrior too! Dad says a fighting axe is the wrong shape for felling, too thin in the bit, but I'd still like to hold yours, just for a moment, with both hands." },
      },
      choices = { { text = "Maybe when you're older. Something else.", next = "BACK" } },
    },
    e3_notch = {
      lines = {
        { id = "e3_notch_l0", text = "You cut a wedge out on the side you want it to fall, low down, like a big bite, and then you cut from the other side a bit higher, and the tree leans into the bite. Dad lets me hold the end of the rope sometimes, but I have to let go the moment he shouts." },
      },
      choices = {
        { text = "What happens if the rope man doesn't let go?", next = "e3_notch2" },
        { text = "That's proper woodcraft, Eric.", next = "BACK" },
      },
    },
    e3_notch2 = {
      lines = {
        { id = "e3_notch2_l0", text = "He goes up with the rope, Dad says, and then he comes down very fast, and then he's Old Wendel with fewer fingers. So I always let go first, even before Dad shouts, and he says that's the right instinct." },
      },
      choices = {
        { text = "It is. Something else.", next = "BACK" },
        { text = "Your father's a good teacher.", next = "BACK" },
      },
    },
    q7_wagon = {
      lines = {
        { id = "q7_wagon_l0", text = "Ormin Pelford brings it from the trading post, with new saws and axe heads and a sack of salt for the cook. Last week he came in late and wet to the knees and said he'd been cleaning the axe in the river, and the men all looked at each other." },
      },
      choices = {
        { text = "What do the men think happened?", next = "q7_wagon2" },
        { text = "Cleaning axes in rivers is a fine habit.", next = "BACK", reply = "Ormin did it every day, and nobody believed it helped, but they were nice about it." },
      },
    },
    q7_wagon2 = {
      lines = {
        { id = "q7_wagon2_l0", text = "Dad says it's none of our business, and that Ormin's never once been short on a count, which is worth more than dry boots. The saws are from Smith Argus in Goldshire, and Dad says a Goldshire saw cuts truer than anything from the city." },
      },
      choices = {
        { text = "Your dad sounds a fair man.", next = "BACK" },
        { text = "Argus makes good saws, then. Something else?", next = "BACK" },
      },
    },
    q7_quiz = {
      lines = {
        { id = "q7_quiz_l0", text = "All right! The notch is on the river side, and the heavy branches are on the river side too. Which way does it fall?" },
      },
      choices = {
        { text = "Toward the river, into the notch.", next = "q7_quiz2", fx = { trait = { curious = 1 } }, reply = "Right! You'd make a logger, nearly." },
        { text = "Away from the notch.", next = "q7_quiz2", reply = "No! That's what everybody says, and then they get flattened." },
        { text = "Toward the heavy branches, whatever the notch says.", next = "q7_quiz2", when = { race = "Dwarf" }, reply = "That's a dwarf answer, Dad says, and it's half right, which is the dangerous half." },
      },
    },
    q7_quiz2 = {
      lines = {
        { id = "q7_quiz2_l0", text = "The notch and the branches have to agree, or the tree does what it likes, and a tree that does what it likes kills people. That's why Dad looks at every tree for ages before he cuts, and the other men laugh, and he's never been hurt." },
      },
      choices = {
        { text = "Your father's a careful man.", next = "BACK" },
        { text = "I'll leave the trees to him. Ask me something, Eric?", next = "BACK" },
      },
    },
  },
  topics = {
    raelen = { { id = "yt_raelen", text = "Supervisor Raelen shouts a lot, but she knows the name of every tree in the cutting." } },
    wolves = { { id = "yt_wolves", text = "The grey wolves come right up to the woodpile now. The men carry axes even to the privy." } },
    background = { { id = "tp_bg", text = "I live at the logging camp. It's the best place, because there's always something falling over." } },
    _none = { { id = "tp_none", text = "Couldn't say. Is it to do with trees? I only really know trees." } },
  },
}

-- Jay: an Eastvale child who would rather be at the stables than the woodpile.
P:NPC {
  key = "jay_eastvale", id = TODO_NPC("Jay"), name = "Jay", gender = "male",
  bible = "bibles/missed.md", role = "child", tier = "service", communities = { "eastvale" },
  temper = { "gentle" }, values = { "kind" }, notices = { "mount" },
  impression = {
    first = "Jay drifts from the woodpile to the stable fence at the Eastvale Logging Camp whenever nobody is watching him. He knows the horses by name and spoke of them more warmly than of most people.",
    third = "{name} met Jay, a boy at the Eastvale Logging Camp who loves the stable horses.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back! I found a horseshoe by the stables, and I'll show you, but it's a secret." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Go away. The horses don't like you, and I don't either." },
    { id = "g_default", text = "Hello. Did you come on a horse? I didn't hear one, and I always listen for them." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again. The chestnut mare had her shoes done since you were here, and she didn't like it one bit." },
  },
  notice = {
    { id = "n_mounted", cat = "mount", when = { mounted = true },
      text = "Oh, you've brought one! May I stroke his nose? I'll go slowly, so he knows I'm coming." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm Jay. Eric likes watching the trees come down, but I'd sooner be over at the Hunters' stables, because the horses don't shout and they remember you." } },
      again = {
        { id = "h_again", text = "Was there anything else? I don't mind." },
        { id = "h_again2", text = "You can ask me about the horses, if you like." },
      },
      choices = {
        { text = "Which horse is your favourite?", next = "favourite" },
        { text = "Do the Hunters let you help?", next = "help" },
        { text = "You're a quiet one for a logging camp.", next = "quiet" },
        { text = "Do you ever ride the horses?", next = "yride" },
        { text = "What worries you about the camp?", next = "yworry" },
        { text = "I'm a hunter. My pet's a beast too.", next = "ypet", when = { class = "HUNTER" } },
        { text = "You found a horseshoe by the stables?", next = "e3_horseshoe" },
        { text = "Who comes to buy the horses?", next = "q7_buy" },
        { text = "Will you ask me something about horses?", next = "q7_horse" },
        { text = "Goodbye, Jay.", next = "END" },
      },
    },
    favourite = {
      lines = { { id = "f_default", text = "The chestnut mare, because she puts her whole head over the fence when she sees me. Katie says she does that to everybody with an apple, but I haven't always got an apple, and she still does it." } },
      choices = {
        { text = "Then she likes you for yourself.", next = "herself" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    herself = {
      lines = { { id = "hs_default", text = "She's the best one, isn't she? I'm going to buy her when I'm grown, if nobody else has, and I count the people who come to look at her and hope they all choose the pinto." } },
      choices = { { text = "I'll choose the pinto, then. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    help = {
      lines = { { id = "hp_default", text = "Randal lets me carry the water and fill the hay nets, as long as I stay out from behind them. He says a horse can't see what's behind it, so that's where it kicks, and I've never forgotten." } },
      choices = { { text = "Good sense. Something else.", next = "BACK" } },
    },
    quiet = {
      lines = { { id = "q_default", text = "It's loud enough here without me adding to it, with the saws and Supervisor Raelen and Eric. If you're quiet the animals come nearer, and I saw a fawn at the edge of the trees once, before the wolves got so many." } },
      choices = { { text = "That's worth being quiet for. Something else.", next = "BACK" } },
    },
    yride = {
      lines = { { id = "yr_default", text = "Only once, round the paddock on the old grey, with Randal holding the rope. I sat up so straight he said I looked like a knight, and I didn't fall off, though I wanted to when she trotted." } },
      choices = {
        { text = "Would you like to be a knight?", next = "yknight" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yknight = {
      lines = { { id = "yk_default", text = "No, I don't think so, because knights ride horses into fighting, and the horses don't get asked. I'd rather be the one who looks after them afterwards, and brushes the mud out, and tells them they were brave." } },
      choices = { { text = "That's a kind ambition. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    yworry = {
      narr = "He glances toward the stable fence, where a horse stamps restlessly.",
      lines = { { id = "ywo_default", text = "That the wolves will get one of the horses one night. Katie says if they do, the guards will go out and kill every wolf in the woods, mothers and cubs and all. Is that right, do you think, or just angry?" } },
      choices = {
        { text = "Protect the horses. The wolves must go.", next = "yworry2", reply = "I suppose so. I just wish they'd stay in the hills.", fx = { align = { light = -1 } } },
        { text = "Just angry. Take only the ones that hunt.", next = "yworry2", reply = "I'd do the same, if I was a guard.", fx = { align = { light = 1 } } },
      },
    },
    yworry2 = {
      lines = { { id = "yw2_default", text = "Randal says the wolves are only hungry, because the logging pushed the deer back into the hills. So it's sort of our fault, but we still need the wood, and that's a knot I can't untie." } },
      choices = { { text = "Grown-ups can't untie it either. Something else.", next = "BACK" } },
    },
    ypet = {
      lines = {
        { id = "yp_default", text = "Oh, look at {pet}! May I say hello? I'll hold my hand flat, the way Randal taught me, so {pet} can smell me first and decide." },
        { id = "yp_tauren", when = { race = "NightElf" }, text = "Oh, look at {pet}! Do the elves really talk to their animals? I'll hold my hand flat the way Randal taught me, so {pet} can smell me first and decide." },
      },
      choices = { { text = "{pet} likes you. Something else.", next = "BACK", reply = "I knew it! Animals always know.", fx = { affinity = 1 } } },
    },
    e3_horseshoe = {
      lines = {
        { id = "e3_horseshoe_l0", text = "It's an old one, rusty, with only three nails left in it, and Katie says it came off the grey before I was born. I hung it over my bed points up so the luck doesn't fall out, and the chestnut mare sniffed it when I showed her, so she remembers." },
      },
      choices = {
        { text = "Points up keeps the luck in, they say.", next = "e3_horseshoe2" },
        { text = "That's a fine treasure, Jay.", next = "BACK" },
      },
    },
    e3_horseshoe2 = {
      lines = {
        { id = "e3_horseshoe2_l0", text = "Randal said so too. Eric says luck's only for people who can't tell which way a tree falls, but I think the wolves have stayed away from my side of the camp, so it might be working." },
      },
      choices = {
        { text = "Keep it up there. Something else.", next = "BACK" },
        { text = "Luck won't stop wolves, Jay.", next = "BACK" },
      },
    },
    q7_buy = {
      lines = {
        { id = "q7_buy_l0", text = "Knights and rich adventurers, mostly, with great heavy purses, and Katie won't sell to just anybody, only to Stormwind folk or friends the kingdom trusts. She looks at them for a long while first, the way the horses look at me." },
      },
      choices = {
        { text = "Has anybody chosen the pinto yet?", next = "q7_buy2" },
        { text = "Katie's careful with her horses. Good.", next = "BACK" },
      },
    },
    q7_buy2 = {
      lines = {
        { id = "q7_buy2_l0", text = "Last month, a knight with so much gold he had to carry it in two bags, and he chose the pinto, and I was so happy I gave her an extra brushing to say goodbye. The chestnut mare's still here, so I've a while yet to save up." },
      },
      choices = {
        { text = "Keep saving, Jay.", next = "BACK" },
        { text = "The chestnut's waiting for you. Something else?", next = "BACK" },
      },
    },
    q7_horse = {
      lines = {
        { id = "q7_horse_l0", text = "All right. Have you got a horse of your own, or do you walk everywhere like us?" },
      },
      choices = {
        { text = "I ride a horse of my own.", next = "q7_horse2", when = { minLevel = 40 }, reply = "You do? What's her name? No, don't tell me, I'll guess it by looking at you." },
        { text = "I walk, mostly, or take the gryphons.", next = "q7_horse2", reply = "Gryphons don't count, they're too proud to be brushed." },
        { text = "I've a cat instead, a big one.", next = "q7_horse2", when = { race = "NightElf" }, reply = "A saber? Do sabers like being brushed? I bet they purr." },
      },
    },
    q7_horse2 = {
      lines = {
        { id = "q7_horse2_l0", text = "Whatever you ride, talk to it every day, even if it's only nonsense, because Randal says a horse that's talked to trusts you on the road when things go bad. I talk to the chestnut about everything, and she's never told anybody." },
      },
      choices = {
        { text = "She keeps your secrets well.", next = "BACK" },
        { text = "I'll talk to my mount more. One more thing, Jay?", next = "BACK" },
      },
    },
  },
  topics = {
    katie = { { id = "yt_katie", text = "Katie Hunter talks to every traveller who comes through, and she always knows the gossip from Goldshire first." } },
    horses = { { id = "yt_horses", text = "The chestnut mare, the old grey and the pinto. The pinto bites, but only people she doesn't like." } },
    background = { { id = "tp_bg", text = "I live at the camp, and I go to the stables every day I'm let." } },
    _none = { { id = "tp_none", text = "I don't know about that, sorry. Katie Hunter might, since she talks to all the travellers." } },
  },
}

-- Kevin: one of two boys kept indoors at Eastvale; restless, and the plotter of the pair.
P:NPC {
  key = "kevin_eastvale", id = TODO_NPC("Kevin"), name = "Kevin", gender = "male",
  bible = "bibles/missed.md", role = "child", tier = "service", communities = { "eastvale" },
  temper = { "restless" }, values = { "daring" }, notices = { "kit" },
  impression = {
    first = "Kevin paces the floor of a house at the Eastvale Logging Camp like a small prisoner planning his escape. He is kept in because of the wolves, and he has worked out several ways around that.",
    third = "{name} met Kevin, a restless boy kept indoors at the Eastvale Logging Camp.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back! Come here, I've got a plan for sneaking out, and you're in it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's you. Mum says I'm not to talk to you, and for once I'll do as she says." },
    { id = "g_default", text = "Did you come in from outside? What's it like out there today? We aren't allowed." },
    { id = "g_back", when = { metBefore = true }, text = "It's you! Are the wolves gone yet? Please say the wolves are gone." },
  },
  notice = {
    { id = "n_rogue", cat = "kit", when = { class = "ROGUE" },
      text = "You walk ever so quietly. Could you show me how, for getting past doors and things?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm Kevin, and that's Kyle. We have to stay in the house till the wolves stop coming up to the camp, and it's been days and days, and I've counted every board in this floor." } },
      again = {
        { id = "h_again", text = "I've got all day, and so has Kyle. Ask away." },
        { id = "h_again2", text = "Something, anything, please; it's so dull in here." },
      },
      choices = {
        { text = "How many boards are there?", next = "boards" },
        { text = "Have you tried to slip out?", next = "slip" },
        { text = "The wolves are real enough, Kevin.", next = "real" },
        { text = "What will you do when you're let out?", next = "yout" },
        { text = "Where are your parents now?", next = "yparents" },
        { text = "I could teach you to hide in shadows.", next = "yshadow", when = { class = "ROGUE" } },
        { text = "What's the squeaky board for in your plan?", next = "e3_squeak" },
        { text = "What's Kyle like as a cousin?", next = "q7_kyle" },
        { text = "Ask me anything about wolves.", next = "q7_wolf" },
        { text = "Hold fast in there, Kevin.", next = "END" },
      },
    },
    boards = {
      lines = { { id = "b_default", text = "A hundred and twelve downstairs, and the fourth one from the door squeaks. Kyle says it's a hundred and thirteen, but he counted the doorstep, and a doorstep isn't a board." } },
      choices = { { text = "I side with you on doorsteps. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    slip = {
      lines = { { id = "s_default", text = "Twice by the door and once by the window, and I got as far as the woodpile the second time. Eric saw me and waved, which gave it all away, so now I've a new plan that doesn't have Eric in it." } },
      choices = {
        { text = "What's the new plan?", next = "plan" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    plan = {
      lines = { { id = "p_default", text = "I can't tell you all of it, but it's got a blanket and the squeaky board in it, and Kyle has to cough at the right time. He keeps coughing too early, so we're still practising." } },
      choices = { { text = "Practice makes perfect. Something else.", next = "BACK" } },
    },
    real = {
      lines = { { id = "r_default", text = "I know they are, because I heard them last night, right up by the horses. I'm not scared, I only want to see one from a long way off, with somebody big standing next to me." } },
      choices = { { text = "That's the right way to see one. Something else.", next = "BACK" } },
    },
    yout = {
      lines = { { id = "yo_default", text = "Run all the way to the river and back without stopping, and then climb the woodpile, and then go and look at the sawmill blade, which I'm not allowed near. Then I'll probably come back in for supper, if I'm honest." } },
      choices = {
        { text = "Who keeps you away from the blade?", next = "yblade" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yblade = {
      lines = { { id = "ybl_default", text = "Old Wendel, that's why. It took two fingers off him years ago, before I was born. He shows them to us, or the gap where they were, and Kyle goes white every single time, which is half the fun." } },
      choices = { { text = "Listen to Old Wendel. Something else.", next = "BACK" } },
    },
    yparents = {
      narr = "He sits down on the squeaky board, which squeaks.",
      lines = { { id = "ypa_default", text = "Father's out at the far cutting with the guards, and Mother sews sacks for the mill. They come in at dark and lock the door and talk in low voices, and once I heard Mother say we should go to Stormwind, where there are walls." } },
      choices = {
        { text = "Would you like to go?", next = "ygo" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ygo = {
      lines = { { id = "yg_default", text = "No! Stormwind's all stone and nobody would know us. Father says you don't leave your home for a few wolves. Mother says you leave it for your children. What would you do?" } },
      choices = {
        { text = "Stay and hold your home.", next = "BACK", reply = "Father says so too! I'm on his side.", fx = { align = { order = 1 } } },
        { text = "Go somewhere safe. Homes can be rebuilt.", next = "BACK", reply = "I suppose Mother is right sometimes. Don't tell Father.", fx = { align = { order = -1 } } },
      },
    },
    yshadow = {
      lines = {
        { id = "ysh_default", text = "Would you really? Then I'd go past the window and Kyle wouldn't even see me, and that would show him. Only you'd better not, actually, because Mother would know it was you and she'd give you such a look." },
        { id = "ysh_halfling", when = { race = "Gnome" }, text = "Would you really? You're small enough to hide anywhere! Only better not, because Mother would know it was you and she'd give you such a look, the kind that goes right through walls." },
      },
      choices = { { text = "Another day, then. Something else.", next = "BACK" } },
    },
    e3_squeak = {
      lines = {
        { id = "e3_squeak_l0", text = "It's the alarm, but backwards, because if Mother hears it she'll think it's Kyle going to the privy, and Kyle has to cough so she's sure. Then I go out the window while she's not listening, and the blanket's so I don't scrape my knees on the sill." },
      },
      choices = {
        { text = "And where would you go, once you're out?", next = "e3_squeak2" },
        { text = "Your mother's cleverer than you think.", next = "BACK" },
      },
    },
    e3_squeak2 = {
      lines = {
        { id = "e3_squeak2_l0", text = "Only to the woodpile, honest, and only for a minute, to see a wolf from far away, so I can tell Eric and Jay I've seen one. Then I'd come straight back, before anybody knew, and nobody would be any the worse." },
      },
      choices = {
        { text = "Wolves don't keep to minutes. Something else.", next = "BACK" },
        { text = "Stay inside, Kevin. I mean it.", next = "BACK" },
      },
    },
    q7_kyle = {
      lines = {
        { id = "q7_kyle_l0", text = "He's all right, only he's useless at coughing, because he coughs too early every single time. I think he's just bad at it, and I'm going to teach him properly when I've time." },
      },
      choices = {
        { text = "Maybe Kyle has his reasons.", next = "q7_kyle2" },
        { text = "Coughing on cue is harder than it looks.", next = "BACK" },
      },
    },
    q7_kyle2 = {
      lines = {
        { id = "q7_kyle2_l0", text = "Kyle doesn't have reasons, he has worries, Mother says. At night when the wolves howl he comes and sits on the end of my bed and pretends he's checking the window, and I let him, because I'm braver." },
      },
      choices = {
        { text = "That's kind of you, Kevin.", next = "BACK" },
        { text = "Brave cousins look after worried ones. Something else?", next = "BACK" },
      },
    },
    q7_wolf = {
      lines = {
        { id = "q7_wolf_l0", text = "Have you seen one close? Really close? How big is it, and does it smell, and do its eyes shine?" },
      },
      choices = {
        { text = "Big as a pony, and its eyes shine.", next = "q7_wolf2", fx = { trait = { brave = 1 } }, reply = "As big as a pony! I'm telling Eric, and he'll make it two ponies." },
        { text = "Close enough, and I'd rather not again.", next = "q7_wolf2", fx = { trait = { cautious = 1 } }, reply = "But you're all right, so it wasn't that bad, was it?" },
        { text = "{pet} is a wolf, near enough.", next = "q7_wolf2", when = { class = "HUNTER" }, reply = "{pet} is? Then I've seen one up close after all, and I'm not even scared!" },
      },
    },
    q7_wolf2 = {
      lines = {
        { id = "q7_wolf2_l0", text = "I'm going to draw one on the wall by my bed, from what you said, so I don't have to sneak out to see. Mother might not like it on the wall, but it's better than me on the woodpile, so she'll probably say yes." },
      },
      choices = {
        { text = "That's a much better plan.", next = "BACK" },
        { text = "Draw it big. Something else, Kevin?", next = "BACK" },
      },
    },
  },
  topics = {
    kyle = { { id = "yt_kyle", text = "Kyle's my cousin. He's careful about everything, which is useful, but he never ever wants to have any fun." } },
    wolves = { { id = "yt_wolves", text = "I've heard them howling at night by the horses. I want to see one, just once, from very far away." } },
    background = { { id = "tp_bg", text = "I live here at the camp, in this house, and lately only in this house." } },
    _none = { { id = "tp_none", text = "No idea. I haven't been outside in ages, so I don't know anything new." } },
  },
}

-- Kyle: the other boy kept indoors at Eastvale; the careful one, who has made his peace with it.
P:NPC {
  key = "kyle_eastvale", id = TODO_NPC("Kyle"), name = "Kyle", gender = "male",
  bible = "bibles/missed.md", role = "child", tier = "service", communities = { "eastvale" },
  temper = { "careful" }, values = { "sensible" }, notices = { "wonder" },
  impression = {
    first = "Kyle walks the same slow circuit of a house at the Eastvale Logging Camp and seems to have made a game of it. He is the careful one of the two boys shut in there, and keeps an eye on the other.",
    third = "{name} met Kyle, a careful boy kept indoors at the Eastvale Logging Camp.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hi! I've been practising being brave about staying inside, like you're brave outside." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You're mean, and I'm telling, and you still have to wipe your feet." },
    { id = "g_default", text = "Hello. Wipe your feet, please, because we get the blame for the mud whoever brings it in." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again. Kevin's still here, in case you wondered, and so that's one more day I've managed." },
  },
  notice = {
    { id = "n_healer", cat = "wonder", when = { class = { "PRIEST", "PALADIN" } },
      text = "Are you one of the ones who can mend people with the Light? One of the loggers got bitten, and a brother came from the abbey and did that." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm Kyle. I walk round and round the house, since there's nowhere else to walk, and I make sure Kevin doesn't climb out of anything while I'm at it." } },
      again = {
        { id = "h_again", text = "Did you want to know something else? I'll keep walking, if you don't mind." },
        { id = "h_again2", text = "I'll keep walking my circle while you ask; it's eleven times round the table to a mile, I've worked it out." },
      },
      choices = {
        { text = "Don't you mind being shut in?", next = "mind" },
        { text = "Kevin tells me there's a plan.", next = "plan" },
        { text = "What do you see from the window?", next = "window" },
        { text = "What do you want to be one day?", next = "ybe" },
        { text = "How did Kevin come to live with you?", next = "ycousin" },
        { text = "I'm a healer. Do you need anything?", next = "yheal", when = { class = { "PRIEST", "PALADIN", "DRUID", "SHAMAN" } } },
        { text = "What words did the brother say when he mended the logger?", next = "e3_words" },
        { text = "What does Marshal Haggard do on his porch?", next = "q7_hag" },
        { text = "Do you think the Light is real, Kyle?", next = "q7_light" },
        { text = "Look after him, Kyle.", next = "END" },
      },
    },
    mind = {
      lines = { { id = "m_default", text = "A bit, but I'd mind being eaten more. I saw what a wolf did to one of the cart horses' legs, and after that I thought the house was a very good house." } },
      choices = { { text = "Sensible lad. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    plan = {
      lines = { { id = "p_default", text = "There's always a plan, and my part is to cough. I cough too early on purpose, every time, and he hasn't worked that out yet." } },
      choices = {
        { text = "That's rather clever of you.", next = "clever" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    clever = {
      lines = { { id = "c_default", text = "Please don't tell him, because he'd only think of a plan without coughing in it. When the wolves are gone I'll cough at the right time and he can have his adventure, as far as the woodpile." } },
      choices = { { text = "Not a word. Something else.", next = "BACK" } },
    },
    window = {
      lines = { { id = "w_default", text = "The sawmill and the stable fence, and Marshal Haggard's porch if you lean. Eric and Jay come and shout up what's happening, and Jay tells it properly but Eric makes every wolf twice as big." } },
      choices = { { text = "Trust Jay's count, then. Something else.", next = "BACK" } },
    },
    ybe = {
      lines = { { id = "yb_default", text = "A brother at Northshire Abbey, like the one who came and mended the logger. He didn't shout or hurry, he just put his hands on the bite and spoke very quietly, and it closed. I want to be that kind of person." } },
      choices = {
        { text = "The abbey would welcome you.", next = "yabbey" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yabbey = {
      lines = { { id = "yab_default", text = "Father says the Light is for people with patience, and I've got lots, from minding Kevin. I've been practising the quiet voice on him, but it only makes him suspicious." } },
      choices = { { text = "Keep practising. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    ycousin = {
      narr = "He stops walking his circuit and looks at the floor.",
      lines = { { id = "yc_default", text = "His mother is my aunt, and they lived on a farm near the Brackwell pumpkin patch till the Defias burned the barn. They came here with only one cart. Kevin doesn't remember much, and nobody tells him, and I'm not sure if I should." } },
      choices = {
        { text = "Tell him. He deserves the truth.", next = "ycousin2", reply = "Maybe when he's older. When he stops climbing things.", fx = { align = { honor = 1 } } },
        { text = "Let him be. Some truths can wait.", next = "ycousin2", reply = "All right. I'll keep it, then, like a grown-up would.", fx = { align = { honor = -1 } } },
      },
    },
    ycousin2 = {
      lines = { { id = "yc2_default", text = "Either way, I watch him close as a hawk. He's already lost one house, and I don't want him to lose anything else, even if it's only his fingers to the sawmill blade." } },
      choices = { { text = "He's lucky to have you. Something else.", next = "BACK" } },
    },
    yheal = {
      lines = {
        { id = "yh_default", text = "No, thank you, I'm well, only bored. But could you tell me the quiet words the brother used, the ones that close a wound? I'd only use them on Kevin, and only when he's really hurt himself." },
        { id = "yh_dwarf", when = { race = "Dwarf" }, text = "No thank you, I'm well. Do dwarves pray to the Light too? I thought you only prayed to stone, but the brother says the Light goes everywhere, even under mountains." },
      },
      choices = { { text = "They're learned at the abbey. Something else.", next = "BACK" } },
    },
    e3_words = {
      lines = {
        { id = "e3_words_l0", text = "Something very soft, about the Light holding what's broken till it can hold itself, and his hand went warm and the logger stopped shouting. I've been saying it to Kevin when he scrapes his knee, and nothing happens, but he does stop shouting, so maybe it's half working." },
        { id = "e3_words_l1", when = { class = { "PRIEST", "PALADIN" } }, text = "Something soft, about the Light holding what's broken until it can hold itself, which you'd know better than me. I say it to Kevin when he scrapes his knee, and nothing glows, but he does stop shouting, so maybe it's half working." },
      },
      choices = {
        { text = "Comfort is half of any healing.", next = "e3_words2" },
        { text = "Keep practising, Kyle.", next = "BACK" },
      },
    },
    e3_words2 = {
      lines = {
        { id = "e3_words2_l0", text = "A kind word's the first bandage, Mother says. I'm going to ask the brother next time if I can come to Northshire and learn the rest, and I'll take Kevin, because he'll need somebody to cough for him." },
      },
      choices = {
        { text = "That's very wise. Something else.", next = "BACK" },
        { text = "Kevin will manage without you, surely.", next = "BACK" },
      },
    },
    q7_hag = {
      lines = {
        { id = "q7_hag_l0", text = "He sits with a crossbow across his knees and a pipe he never lights, watching the tree line. At dusk he walks round every house and knocks twice on each door, and I worked out that's him counting us." },
      },
      choices = {
        { text = "Does he ever knock differently?", next = "q7_hag2" },
        { text = "A quiet way to keep a camp safe.", next = "BACK" },
      },
    },
    q7_hag2 = {
      lines = {
        { id = "q7_hag2_l0", text = "Once he knocked only once, and Mother went white, but it was only that he'd hurt his hand on the latch. Now I knock back twice from inside, so he knows we're all here, and he's started waiting for it." },
      },
      choices = {
        { text = "That's a good signal.", next = "BACK" },
        { text = "Two knocks for safe. I'll remember. Something else?", next = "BACK" },
      },
    },
    q7_light = {
      lines = {
        { id = "q7_light_l0", text = "Maybe, but I've only seen it once, on the logger's arm. Do you think it's real?" },
      },
      choices = {
        { text = "I carry it in my hands, Kyle.", next = "q7_light2", when = { class = { "PRIEST", "PALADIN" } }, fx = { trait = { pious = 1 } }, reply = "You do? Then I wasn't imagining it, and Kevin owes me an apology." },
        { text = "I believe it is.", next = "q7_light2", fx = { trait = { pious = 1 } }, reply = "Mother thinks so too, and she's mostly right about things." },
        { text = "I'm not sure, honestly.", next = "q7_light2", fx = { trait = { skeptical = 1 } }, reply = "That's all right, I wasn't sure either until I saw it." },
        { text = "My people trust Elune and the moon.", next = "q7_light2", when = { race = "NightElf" }, reply = "Is the moon like the Light? I'll ask the brother, he knows everything." },
      },
    },
    q7_light2 = {
      lines = {
        { id = "q7_light2_l0", text = "The brother said the Light's quieter than people think, and that it mostly looks like someone staying when they could leave. I've been thinking about that, because it sounds a lot like minding Kevin." },
      },
      choices = {
        { text = "It sounds exactly like minding Kevin.", next = "BACK" },
        { text = "The brother was wise. Ask me something else?", next = "BACK" },
      },
    },
  },
  topics = {
    abbey = { { id = "yt_abbey", text = "Northshire Abbey is where the brothers learn the Light. One day I'm going to walk there and ask to join." } },
    haggard = { { id = "yt_haggard", text = "Marshal Haggard lives in the house with the porch. He says we're the best-behaved prisoners he's ever had." } },
    background = { { id = "tp_bg", text = "I live at the logging camp, and for now I live indoors. It isn't so bad once you've got a route." } },
    _none = { { id = "tp_none", text = "I don't know that. You'd do better to ask a grown-up outside." } },
  },
}

-- Solomon: the eldest of the Eastvale children, self-appointed watchman of the camp.
P:NPC {
  key = "solomon_eastvale", id = TODO_NPC("Solomon"), name = "Solomon", gender = "male",
  bible = "bibles/missed.md", role = "child", tier = "service", communities = { "eastvale" },
  temper = { "solemn" }, values = { "dutiful" }, notices = { "soldier" },
  impression = {
    first = "Solomon stands about the Eastvale Logging Camp with his arms folded, as near to Marshal Haggard's manner as a boy can get. He considers himself responsible for the younger ones, and for me too while I was in sight.",
    third = "{name} met Solomon, the eldest of the children at the Eastvale Logging Camp.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back. I've been keeping watch, and I've a secret about the camp I'll only tell you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You're not welcome in my camp, and I'm telling Marshal Haggard." },
    { id = "g_default", text = "Good day. If you've business in the camp, Marshal Haggard's house is the one with the porch, and I can show you." },
    { id = "g_back", when = { metBefore = true }, text = "Thought you'd turn up again. Nothing's got past me since you left, if you were wondering." },
  },
  notice = {
    { id = "n_guard", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You're a proper fighter. Guard Thomas says a watchman's first duty is to notice things, and I noticed you from the bridge road." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm Solomon, and I keep watch here. Nobody asked me to, but the guards are stretched thin and my sister's one of the little ones, so I mind the whole lot of them." } },
      again = {
        { id = "h_again", text = "Is there anything else? I'm on watch, but I can spare a moment." },
        { id = "h_again2", text = "Go on, I can hear you and watch the tree line both." },
      },
      choices = {
        { text = "What does your watch cover?", next = "watch" },
        { text = "Who are the little ones?", next = "little" },
        { text = "You sound like the Marshal.", next = "marshal" },
        { text = "Why did no one ask you to watch?", next = "ywhy" },
        { text = "Have you ever been beyond Eastvale?", next = "ybeyond" },
        { text = "I serve in the Alliance's army.", next = "yarmy", when = { class = { "WARRIOR", "PALADIN" } } },
        { text = "What do you think of Marshal Haggard?", next = "e3_haggard" },
        { text = "What's out at the far cutting?", next = "q7_far" },
        { text = "Would you like advice on your watch?", next = "q7_post" },
        { text = "Carry on, watchman.", next = "END" },
      },
    },
    watch = {
      lines = { { id = "w_default", text = "From the sawmill to the stable fence, and the road as far as I can see it. If a wolf comes out of the trees I'm to shout for a guard and not do anything brave, and I've promised that." } },
      choices = {
        { text = "Have you had to shout yet?", next = "shout" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    shout = {
      lines = { { id = "s_default", text = "Once, at dusk, when a grey one came for the horses. The guard was there before I'd finished shouting, and afterwards Marshal Haggard nodded at me, which he doesn't do for anybody." } },
      choices = { { text = "You earned that nod. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    little = {
      lines = { { id = "l_default", text = "Eric and Jay, who never stay where they're put, and Kevin and Kyle, who are shut in the house and oughtn't to get out. Kevin tries most days, so I check the window on every round." } },
      choices = { { text = "They're in good hands. Something else.", next = "BACK" } },
    },
    marshal = {
      lines = { { id = "m_default", text = "Do I? I've been practising. I'm going to join the Stormwind guard as soon as they'll have me, and I'd like to be posted here, since I already know where everything is." } },
      choices = { { text = "They'd be wise to take you. Something else.", next = "BACK" } },
    },
    ywhy = {
      lines = { { id = "ywy_default", text = "Three men and a dog, that's all the camp's left with, since the guards are needed at the far cutting where the wolves are thickest. I asked the Marshal if I could help, and he said I could look, so I look, very hard." } },
      choices = {
        { text = "Is three men really enough?", next = "yenough" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yenough = {
      narr = "He shifts his grip on the stick he's been carrying like a spear.",
      lines = { { id = "yen_default", text = "No, and everybody knows it. Stormwind sends its soldiers to the borders, and Elwynn gets whatever's left. Some say the King's regent should bring them home, and some say the borders matter more. I don't know which is right." } },
      choices = {
        { text = "The kingdom's borders must come first.", next = "BACK", reply = "I suppose that's why I'm out here with a stick.", fx = { align = { order = 1 } } },
        { text = "Protect the people at home first.", next = "BACK", reply = "The loggers say so, every night, loudly.", fx = { align = { order = -1 } } },
      },
    },
    ybeyond = {
      lines = { { id = "ybe_default", text = "As far as the Redridge border once, with my father, to sell a load of planks at Three Corners. The hills there are red as rust, and the guards said the orcs come right down to the lake now. I'd like to see Lakeshire, one day." } },
      choices = {
        { text = "What would you do there?", next = "ylake" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ylake = {
      lines = { { id = "yla_default", text = "Join the watch on the bridge, maybe, because Redridge needs guards worse than we do. But I'd never go while the little ones are still small enough to get out of windows, so it'll keep." } },
      choices = { { text = "A good watchman thinks like that. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    yarmy = {
      lines = {
        { id = "yar_default", text = "You've done the thing I want to do! Is it true the drill sergeants in Stormwind make you march the whole length of the canals in full mail? I've been carrying the woodpile logs to practise." },
        { id = "yar_dwarf", when = { race = "Dwarf" }, text = "A dwarf soldier! Is it true Ironforge's guards drill in the Great Forge, in all that heat? I've been carrying logs from the woodpile to practise, but that sounds worse." },
      },
      choices = { { text = "Keep carrying logs. Something else.", next = "BACK" } },
    },
    e3_haggard = {
      lines = {
        { id = "e3_haggard_l0", text = "He's the best man in the camp, and he doesn't waste words, which is why I practise not wasting mine. He told me once that a watchman's job is to see first and speak second, and I've written it on the wall above my bed." },
      },
      choices = {
        { text = "Has he ever noticed your watch?", next = "e3_haggard2" },
        { text = "Good advice for any guard.", next = "BACK" },
      },
    },
    e3_haggard2 = {
      lines = {
        { id = "e3_haggard2_l0", text = "Once, last month, he came out of his porch and stood beside me for a whole hour without saying anything. When he left, he nodded, and I don't think I've ever been so proud of anything." },
      },
      choices = {
        { text = "You've earned that nod. Something else.", next = "BACK" },
        { text = "Don't let it go to your head.", next = "BACK" },
      },
    },
    q7_far = {
      lines = {
        { id = "q7_far_l0", text = "The best oaks in Eastvale, and the wolf dens, because the cutting's opened the woods right up to their hill. My father's out there, and he says the wolves watch the men work like they're waiting their turn." },
      },
      choices = {
        { text = "Couldn't they stop cutting there?", next = "q7_far2" },
        { text = "Wolves waiting their turn. That's grim.", next = "BACK" },
      },
    },
    q7_far2 = {
      lines = {
        { id = "q7_far2_l0", text = "Marshal Haggard wants the far cutting stopped till spring, and Supervisor Raelen says Stormwind won't wait for spring. So the men go out with three guards, and I stand here and count them out and count them back." },
      },
      choices = {
        { text = "Keep counting them back.", next = "BACK" },
        { text = "Stormwind asks a great deal. Something else, Solomon?", next = "BACK" },
      },
    },
    q7_post = {
      lines = {
        { id = "q7_post_l0", text = "Advice? From a real one? Yes, please, and tell me honestly what I'm doing wrong." },
      },
      choices = {
        { text = "Stand with the sun behind you.", next = "q7_post2", reply = "So anything coming sees the sun and not me! I'll move this afternoon." },
        { text = "Get a horn and stop shouting.", next = "q7_post2", fx = { trait = { practical = 1 } }, reply = "A horn! The cook's got an old one for calling supper. I'll ask her." },
        { text = "Watch the birds. They'll warn you first.", next = "q7_post2", when = { class = "HUNTER" }, reply = "The birds? I never thought of the birds, and they're right there." },
      },
    },
    q7_post2 = {
      lines = {
        { id = "q7_post2_l0", text = "I'll do it, and I'll tell Marshal Haggard it was a soldier's advice, so he doesn't think I made it up. See first and speak second, he says, but I think it's all right to speak first when you're asking." },
      },
      choices = {
        { text = "It is, Solomon.", next = "BACK" },
        { text = "You'll make a fine guard. Something else?", next = "BACK" },
      },
    },
  },
  topics = {
    thomas = { { id = "yt_thomas", text = "Guard Thomas on the east bridge taught me what a watch is for. You notice, and then you tell." } },
    wolves = { { id = "yt_wolves", text = "The grey wolves hunt in threes near the cutting. I've marked where they come out on a bit of bark." } },
    background = { { id = "tp_bg", text = "I've lived at the logging camp all my life. I'm the eldest of us, so I look out for the rest." } },
    _none = { { id = "tp_none", text = "I can't say. You should ask the Marshal, and I can take you to him." } },
  },
}

-- Morley Eberlein: clothier on the fourth floor of the Tower of Azora.
P:NPC {
  key = "morley_eberlein", id = TODO_NPC("Morley Eberlein"), name = "Morley Eberlein", title = "Clothier", gender = "male",
  bible = "bibles/missed.md", role = "vendor", tier = "service", communities = {},
  temper = { "fussy", "proud" }, values = { "craft", "appearances" }, notices = { "kit" },
  impression = {
    first = "Morley Eberlein keeps a clothier's shop four floors up the Tower of Azora, among mages who notice nothing and gnomes who singe everything. He dresses Theocritus and takes it as a personal wound when the old mage spills something.",
    third = "{name} met Morley Eberlein, the clothier in the Tower of Azora.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my favourite customer, and wearing something tolerable at last! Do come in; I've a bolt I think suits you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ah, my dusty customer returns. Buy what you need, and please don't touch the grey bolt on your way out." },
    { id = "g_default", text = "You've climbed four flights for a clothier, so you must be in earnest. Do come in, and don't touch the grey bolt." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, you've returned, and wearing the same thing, I see. We must talk about that." },
  },
  notice = {
    { id = "n_cloth", cat = "kit", when = { class = { "MAGE", "PRIEST", "WARLOCK" } },
      text = "Now, here's someone who lives in cloth and ought to know better. That hem has been dragged through three counties." },
    { id = "n_plate", cat = "kit", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You clank, friend, and I sell nothing that clanks. Mind the mannequin on your way round." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "Morley Eberlein, clothier to the Tower of Azora. I keep Theocritus and his household decently covered, which is harder than guarding the place, because a robe has more enemies here than the tower does." } },
      again = {
        { id = "h_again", text = "Was there something further? I've a cuff to finish." },
        { id = "h_again2", text = "Do go on. I can pin and listen." },
      },
      choices = {
        { text = "Fine cloth should be priced by its quality, not its customer.", next = "BACK", reply = "Quite so. I charge the Archmage's servants the same as anyone, even when they spill tea on it.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Charge the rich ones more; they'll think it's better.", next = "BACK", reply = "They often do think that, which is rather sad. I'd still rather not take advantage of it.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What enemies does a robe have here?", next = "enemies" },
        { text = "What's it like dressing Theocritus?", next = "theo" },
        { text = "What do you sell?", next = "sell" },
        { text = "He called my robes dreadful.", next = "dreadful", when = { class = "MAGE" } },
        { text = "Where did you learn your trade?", next = "ylearn" },
        { text = "What's the grey bolt you warned me off?", next = "ygrey" },
        { text = "What's the worst thing Theocritus has spilled?", next = "e3_spill" },
        { text = "Do you dress the gnome who feeds the wards?", next = "q7_serv" },
        { text = "You're eyeing my clothes, Master Eberlein.", next = "q7_made" },
        { text = "Good day, Master Eberlein.", next = "END" },
      },
    },
    enemies = {
      lines = { { id = "e_default", text = "Ink, candle wax, whatever the gnomes are brewing downstairs, and sparks from experiments nobody admits to. I've mended a burn the exact shape of a gnome's hand, and I've never had a satisfactory account of it." } },
      choices = {
        { text = "The gnomes don't own up?", next = "gnomes" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    gnomes = {
      lines = { { id = "gn_default", text = "They apologise at great length and with diagrams, and then they do it again. I'm fond of them, you understand, but I have begun cutting their sleeves an inch short, purely to keep the cloth out of the flames." } },
      choices = { { text = "A tailor's revenge. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    theo = {
      lines = { { id = "t_default", text = "He stands still for a fitting about as well as a cat, and he has opinions about everyone's dress but his own. Still, he keeps a clothier in his tower when most mages keep only dust, and I shan't hear a word against him." } },
      choices = { { text = "Loyal to a fault. Something else.", next = "BACK" } },
    },
    sell = {
      lines = { { id = "s_default", text = "Knitted goods, plain and sound: tunics, trousers, gloves, belts and sandals, such as an apprentice can afford and a master needn't be ashamed of. The finer work I keep for the household, since they ruin it faster than I can make it." } },
      choices = { { text = "Sound and plain suits me. Something else.", next = "BACK" } },
    },
    dreadful = {
      lines = { { id = "d_default", text = "He was being kind, I fear. The cut is passable, but that colour was a mistake before it faded, and no robe should be asked to survive what yours has plainly survived." } },
      choices = { { text = "It has been a hard season. Something else.", next = "BACK" } },
    },
    ylearn = {
      lines = { { id = "yle_default", text = "In the Mage Quarter of Stormwind, under a tailor who dressed half the Kirin Tor's visitors before the war. He used to say a mage judges a robe by its pockets and a noble by its buttons, and he was right on both counts." } },
      choices = {
        { text = "Tell me what took you from the city to a tower.", next = "yleave" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    yleave = {
      lines = { { id = "ylv_default", text = "A steady wage and silence, which the city offered neither of. Some of my old guild think it a waste, a master clothier hemming robes in the woods. I think honest quiet work beats flattering lords. What say you?" } },
      choices = {
        { text = "Quiet honest work. You chose well.", next = "BACK", reply = "I'll tell my guild a stranger approves.", fx = { align = { honor = 1 } } },
        { text = "A master should go where the money is.", next = "BACK", reply = "My old master said that, and he died rich and miserable.", fx = { align = { honor = -1 } } },
      },
    },
    ygrey = {
      narr = "He glances at the grey bolt as though it might hear him.",
      lines = {
        { id = "yg_default", text = "Cloth Theocritus brought back from somewhere he won't name, and it doesn't take dye, doesn't take a needle, and is faintly cold to the touch. He wants it made into a cloak. I've been putting it off for four months and counting." },
        { id = "yg_mage", when = { class = "MAGE" }, text = "Cloth the archmage brought from somewhere he won't name. It's cold to the touch and refuses every needle, and you'll feel the hum off it from there, I expect. He wants a cloak of it. I've stalled four months." },
      },
      choices = { { text = "Wise to be wary. Something else.", next = "BACK" } },
    },
    e3_spill = {
      lines = {
        { id = "e3_spill_l0", text = "A flask of something luminous, down the front of a robe of midnight mageweave that took me a fortnight to make. It glowed in the dark for a month afterwards, and he wore it anyway, because he said it saved him a candle." },
      },
      choices = {
        { text = "Could you get it out?", next = "e3_spill2" },
        { text = "A glowing archmage. How practical.", next = "BACK" },
      },
    },
    e3_spill2 = {
      lines = {
        { id = "e3_spill2_l0", text = "Nothing would shift it, not lye, not lemon, not a gnome's solvent that took the colour off my thumb. I've accepted it, after a fashion, and I now line all his robes in a darker cloth so the next disaster has somewhere to hide." },
      },
      choices = {
        { text = "Wise planning. Something else.", next = "BACK" },
        { text = "Perhaps he should wear an apron.", next = "BACK" },
      },
    },
    q7_serv = {
      lines = {
        { id = "q7_serv_l0", text = "The little one who counts the stairs? He keeps asking me to count them for him, and I tell him I count stitches, not steps. He's the only gnome in this tower whose sleeves I don't cut short, because he has never once set them alight." },
      },
      choices = {
        { text = "What does he wear?", next = "q7_serv2" },
        { text = "A gnome with unsinged sleeves is a rare thing.", next = "BACK" },
      },
    },
    q7_serv2 = {
      lines = {
        { id = "q7_serv2_l0", text = "The same brown robe every day, because it was the last thing he bought before Gnomeregan fell, and I've patched it eleven times. I've offered to make him a new one, and he won't hear of it, and I find I respect that more than I'd like." },
      },
      choices = {
        { text = "Some cloth is worth keeping.", next = "BACK" },
        { text = "Patch it a twelfth time, then. Something else?", next = "BACK" },
      },
    },
    q7_made = {
      lines = {
        { id = "q7_made_l0", text = "I am. Tell me, when did you last wear anything made for you, rather than something you took off a bandit?" },
      },
      choices = {
        { text = "Never. Everything I own was found.", next = "q7_made2", fx = { trait = { witty = 1 } }, reply = "I can tell, and I say that with great sympathy." },
        { text = "My mother made this, long ago.", next = "q7_made2", fx = { trait = { kind = 1 } }, reply = "Your mother's work? I'll not say a word against it, though the seams are begging me to." },
        { text = "I made it myself, thank you.", next = "q7_made2", when = { profession = "Tailoring" }, reply = "Did you? The cuffs are good; the shoulders we'll not discuss." },
      },
    },
    q7_made2 = {
      lines = {
        { id = "q7_made2_l0", text = "A garment made for you learns your shoulders and keeps your shape, and one taken off a stranger keeps his. It's why so many adventurers walk as though they're borrowing someone else's back." },
      },
      choices = {
        { text = "I'll think about that.", next = "BACK" },
        { text = "Borrowing someone's back. I'll ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    theocritus = { { id = "yt_theo", text = "The archmage stands for a fitting like a cat stands for a bath, and pays like a lord. I forgive the first for the second." } },
    tailoring = { { id = "yt_tail", text = "A good seam is invisible, and a bad one is all anyone sees. That's the whole of tailoring, really." } },
    background = { { id = "tp_bg", text = "Clothes are my trade, and the tower's by appointment. I came up these stairs years ago and have seldom seen cause to go down them." } },
    _none = { { id = "tp_none", text = "I measure and I cut, friend, and beyond that I know little. Ask Theocritus, on the days he's answering questions." } },
  },
}
