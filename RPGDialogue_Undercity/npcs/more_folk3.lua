-- More of the Undercity, third file: the Trade Quarter's merchants, the War Quarter's weapon
-- sellers and suppliers, and the auctioneers of the ring. Voices: bibles/more_folk.md
local P = RPGDialogueAPI:Pack("rpgd.undercity")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Louis Warren: Trade Quarter weapons merchant; sells plain arms and remembers who carried them.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_lwarren", id = TODO_NPC("Louis Warren"), name = "Louis Warren", title = "Weapons Merchant",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "mournful", "honest" }, values = { "honesty", "memory" },
  notices = { "class", "purse" },
  impression = {
    first = "Louis Warren sells swords and maces in the Trade Quarter and sounds faintly sorry about every sale. He is honest about what each weapon will and will not do, and he seems to remember every customer who never came back.",
    third = "{name} met Louis Warren, a weapons merchant in the Undercity's Trade Quarter.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you came back. I'm always glad when one does. Come and see; I've a mace that won't let you down." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back for steel, are you? I'll sell you a sword, but I'll not pretend I'm sorry to see you go." },
    { id = "g_1", text = "Good day to you. Have a look, by all means, and I'll tell you the truth about anything you pick up." },
    { id = "g_2", when = { class = { "WARRIOR", "ROGUE" } }, text = "You've the walk of someone who uses these for a living. Then I'll not waste your time with the handsome ones." },
    { id = "g_3", when = { metBefore = true }, text = "Back again, then. I'm always glad of that, since a good many never are." },
  },

  notice = {
    { id = "n_1", cat = "class", when = { class = "WARRIOR" },
      text = "There's a notch a third of the way down your edge, where you parried something heavier than you. It held, and you held, so I'd call it a good blade." },
    { id = "n_2", cat = "purse", when = { money = { max = 5000 } },
      text = "You're short of coin, I think. Then buy the plain mace, friend. It's ugly and it never breaks, and I'd rather you had that than nothing." },
  },

  start = "hello",
  nodes = {
    d2_forges = {
      lines = {
        { id = "d2_forges_1", text = "The War Quarter forges, mostly, where James Van Brunt and his people work the iron that comes in from the mines in Tirisfal and Silverpine. I'll not buy from the goblins, because a goblin blade is a sale first and a sword second." },
      },
      choices = {
        { text = "Is Van Brunt's steel good?", next = "d2_forges2" },
        { text = "A strong opinion of goblins.", next = "BACK", reply = "Strong, and earned. I've seen what a goblin blade does in a real fight, which is break." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    d2_forges2 = {
      lines = {
        { id = "d2_forges2_1", text = "It's honest, and that's the best I can say of anything these days. He sends me the swords he says are good enough and keeps the best for the royal guards, and I'd do the same in his place." },
      },
      choices = {
        { text = "Then I'll trust his judgement.", next = "BACK" },
        { text = "Let's speak of something else, Louis.", next = "BACK" },
      },
    },
    d2_buyers = {
      lines = {
        { id = "d2_buyers_1", text = "Deathguard going south to Tarren Mill, mostly, since the Mill's always short of blades. Then the Horde off the zeppelin, who buy cheap and break things quickly, and Benijah Fenner, who comes by to look at my stock and tell me his is better." },
      },
      choices = {
        { text = "Is his better?", next = "d2_buyers2" },
        { text = "Benijah sounds like a fair rival.", next = "d2_buyers2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    d2_buyers2 = {
      lines = {
        { id = "d2_buyers2_1", text = "His is heavier, and that's not the same thing, though I'd never tell him so. We sell to different people, as it happens: he arms the ones who want to be noticed and I arm the ones who want to come home." },
      },
      choices = {
        { text = "I know which I'd rather be.", next = "BACK" },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    d2_orc = {
      lines = {
        { id = "d2_orc_1", text = "I'll not pretend otherwise, because they're made for Forsaken hands. Try the broad axe at the end of the rack, which I keep for orcs and tauren, and if that's still too light, Benijah Fenner across the way sells heavier." },
      },
      choices = {
        { text = "I'll try it.", next = "BUSINESS" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Louis Warren. I sell the common arms, swords and maces and axes, to deathguards and travellers and anyone setting out. Gordon Wendham has the stall beside me, and between us we've armed half of what leaves by the east gate." },
        { id = "hello_2", when = { metBefore = true }, text = "Louis Warren, as before. The stock's much the same, good plain steel from the War Quarter forges. I've nothing fancy and I'd not sell it to you if I had." },
      },
      again = {
        { id = "hello_a1", text = "Was there anything else? I'm afraid I'm in no hurry to be alone with my thoughts." },
        { id = "hello_a2", text = "Something more, friend? I've time, and the swords aren't selling themselves." },
        { id = "hello_a3", text = "Ask what you like." },
      },
      choices = {
        { text = "Tell a buyer honestly when a blade won't suit their fight.", next = "BACK", reply = "I always do. It's cost me sales, and it's kept customers alive.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell the blade. Whether it suits them is their trouble.", next = "BACK", reply = "Then I'd be remembering more faces that never came back. No, thank you.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your weapons.", next = "BUSINESS" },
        { text = "You promised me the truth about your stock.", next = "truth" },
        { text = "How's trade beside Gordon Wendham?", next = "gordon" },
        { text = "Do many of your customers fail to come back?", next = "gone" },
        { text = "What would you sell a warrior like me?", next = "notch", when = { class = "WARRIOR" } },
        { text = "Where do your weapons come from?", next = "d2_forges" },
        { text = "Who buys the most from you, these days?", next = "d2_buyers" },
        { text = "Your axes are too light for an orc's hands.", next = "d2_orc", when = { race = "Orc" } },
        { text = "Farewell, Louis.", next = "END" },
      },
    },
    truth = {
      lines = { { id = "truth_1", text = "Then here it is. The swords are sound and a little soft, so they'll bend before they break, which is the right way round. The axes are better than they look. The daggers are poor, and you should buy those from Charles Seaton instead." } },
      choices = {
        { text = "You send customers to a rival?", next = "truth2" },
        { text = "An honest merchant, in this city.", next = "BACK", reply = "Honest enough, and it's cheaper than it sounds. A cheated customer never comes back." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    truth2 = {
      lines = { { id = "truth2_1", text = "I do. If I sold you a bad dagger and it failed you in some cellar, I'd have a coin and you'd have nothing at all. I've made that trade before, without knowing it, and I don't care to make it knowingly." } },
      choices = {
        { text = "That's a rare kind of conscience.", next = "BACK", reply = "It's a late one. I'd have been a richer man with none.", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Sentiment is bad for business.", next = "BACK", reply = "So Gordon tells me, weekly. He's doing better than I am." },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    gordon = {
      lines = { { id = "gordon_1", text = "Friendly enough. He sells and I supply the regrets. Gordon's a talker, and he's forever sending customers on errands to his friend the bat handler. I've less to say, so the quiet ones come to me, and it evens out." } },
      choices = {
        { text = "Every market needs a quiet stall.", next = "BACK", reply = "It does. Mine lets the customer think." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    gone = {
      lines = { { id = "gone_1", text = "I sell a sword to a young deathguard, and he tells me where he's posted. The Bulwark, or the Sepulcher, or down to Tarren Mill. Then a season passes. Some come back for a whetstone, and I'm always more pleased to see them than I let on." } },
      choices = {
        { text = "And the ones who don't?", next = "gone2" },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    gone2 = {
      big = true,
      lines = { { id = "gone2_1", text = "I keep a tally, on the back of the stall. A mark for each one I've armed, and a second stroke through it if they come back. There are a great many single strokes. Gordon says it's morbid and I should scrape it off. What do you say?" } },
      choices = {
        { text = "Keep it. Someone should remember them.", next = "BACK", reply = "I shall. It's little enough, a chalk mark.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Scrape it off. You sell swords, not graves.", next = "BACK", reply = "You may be right. I'll think on it, though I expect I'll go on marking.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    gone3 = {
      lines = { { id = "gone3_1", text = "The oldest single stroke is a girl called Wren, who bought a short sword with her first wages and went to the Bulwark. That was two winters back. I've not put the second stroke through, and I've not given up either." } },
      choices = {
        { text = "She may yet walk in for a whetstone.", next = "BACK", reply = "I tell the chalk the same." },
        { text = "I have another matter to ask about.", next = "BACK" },
      },
    },
    notch = {
      lines = { { id = "notch_1", text = "The broad axe on the left, since you've the shoulders for it and you parry with the flat, which a sword won't forgive for long. It isn't pretty. Bring it back in a year and show me the notches, and I'll know I chose right." } },
      choices = {
        { text = "Do you remember them all, the ones you've armed?", next = "gone3" },
        { text = "I'll bring it back, notched.", next = "BACK", reply = "Do. I'll have the chalk ready." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "We've all been killed once, and it makes me careful about sending anyone off badly armed to do it twice." } },
    advice = { { id = "tp_advice", text = "Buy the weapon you can swing a hundred times. The one that tires you in ten will get you killed at eleven." } },
    lordaeron = { { id = "tp_lordaeron", text = "I kept a pawnshop in the capital. Men pledged their swords to me and went to fight the plague with pitchforks. I think about that." } },
    scourge = { { id = "tp_scourge", text = "Most of what I sell is swung at them, and I'm glad of it. I only wish more of it came home." } },
    sylvanas = { { id = "tp_sylvanas", text = "She leads from the front, they say. I'd arm her gladly, though I doubt she needs anything of mine." } },
    _none = { { id = "tp_none", text = "I couldn't tell you, friend, and I'd rather say so than guess." } },
  },
}

---------------------------------------------------------------------------
-- Lauren Newcomb: Trade Quarter light armour merchant; fits cloth and leather with a critical eye.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_newcomb", id = TODO_NPC("Lauren Newcomb"), name = "Lauren Newcomb", title = "Light Armor Merchant",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "brisk", "frank" }, values = { "craft", "practicality" },
  notices = { "class", "race" },
  impression = {
    first = "Lauren Newcomb sells light armour in the Trade Quarter and fits it herself, tugging at straps and saying exactly what she thinks of the customer's posture. She is brisk and frank and seems to have no patience for vanity.",
    third = "{name} met Lauren Newcomb, a light armour merchant in the Undercity's Trade Quarter.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are, and standing straighter too. Come here and let me tug these straps properly." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Still slouching, I see. Try it on yourself; I'm not fitting you today." },
    { id = "g_1", text = "Stand up straight and let me look at you, because I can't fit a slouch." },
    { id = "g_2", when = { class = { "ROGUE", "HUNTER", "DRUID" } }, text = "You'll want leather, and you'll want it quiet. Turn round. Yes, I thought so, one shoulder's lower than the other." },
    { id = "g_3", when = { metBefore = true }, text = "Back so soon? Has it stretched? They always come back when it's stretched." },
  },

  notice = {
    { id = "n_1", cat = "class", when = { class = { "MAGE", "PRIEST", "WARLOCK" } },
      text = "Robes, and nothing under them but hope. I can sell you a padded vest that sits flat beneath, and nobody need know you've grown sensible." },
    { id = "n_2", cat = "race", when = { race = "Tauren" },
      text = "I'll be plain with you. I've nothing on the rack that'll go round you, but I can let out a jerkin with gussets if you've an hour." },
  },

  start = "hello",
  nodes = {
    d2_stalk = {
      lines = {
        { id = "d2_stalk_1", text = "When they let me, which is seldom, because a deathstalker doesn't like anyone close enough to measure her. I've learned to fit them by eye from across the counter, and then adjust the straps while they're pretending not to watch me." },
      },
      choices = {
        { text = "Do they come back?", next = "d2_stalk2" },
        { text = "That takes nerve.", next = "BACK", reply = "Less than you'd think. They're only dangerous to people who stare." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    d2_stalk2 = {
      lines = {
        { id = "d2_stalk2_1", text = "The good ones come back for repairs, and they never say where the damage came from. I can tell a worgen claw from a Scarlet blade by the cut, though, and this season it's been mostly claws from Silverpine." },
      },
      choices = {
        { text = "Grim work in Silverpine.", next = "BACK" },
        { text = "Let me take this another way, Lauren.", next = "BACK" },
      },
    },
    d2_worst = {
      lines = {
        { id = "d2_worst_1", text = "A leather jerkin a deathguard bought from a peddler on the Brill road, which was really two jerkins stitched together and dyed to hide the seam. It came apart in the first rain, and he walked into the Bulwark with half of it hanging off his back." },
      },
      choices = {
        { text = "What did you do?", next = "d2_worst2" },
        { text = "He must have felt a fool.", next = "BACK", reply = "He did, poor lad, and the whole Bulwark watched him feel it." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    d2_worst2 = {
      lines = {
        { id = "d2_worst2_1", text = "Fitted him properly, at cost, and told him the name of every honest leatherworker between here and the Sepulcher. I'd rather lose a few coppers than have the Deathguard believe armour is something you buy off a cart." },
      },
      choices = {
        { text = "Good of you.", next = "BACK" },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    d2_creak = {
      lines = {
        { id = "d2_creak_1", text = "Leather for quiet work wants oiling twice and working soft, and none of that new stuff the War Quarter sends me. Gillian Moore in the Rogues' Quarter does it best, I'll admit, but I'll have it done for you if you'd rather not go below." },
      },
      choices = {
        { text = "I'll see what you've got.", next = "BUSINESS" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Lauren Newcomb. I sell the light stuff, padded cloth and leather, for those who'd rather not be hit than be hit and survive it. I fit everything myself, and I'll tell you if it doesn't suit, even if you've already paid." },
        { id = "hello_2", when = { metBefore = true }, text = "Lauren Newcomb. Let me see how the last piece is wearing. Hm. You've been sleeping in it, by the creases, and I can't say I blame you." },
      },
      again = {
        { id = "hello_a1", text = "Arms down, please, and then ask what you like." },
        { id = "hello_a2", text = "Stand straight while you ask. I can pin and talk." },
        { id = "hello_a3", text = "Yes?" },
      },
      choices = {
        { text = "Armour should be fitted for fighting, not for looking fine.", next = "BACK", reply = "Exactly. Vanity gets you stabbed in the gap where the strap should be.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Make it look good. Most fights are won before they start.", next = "BACK", reply = "Not the ones with Scarlets in them. Stand up, and stop being silly.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me what you have.", next = "BUSINESS" },
        { text = "What makes armour fit properly?", next = "fit" },
        { text = "Who makes your stock?", next = "makers" },
        { text = "Is it different, fitting the dead?", next = "dead" },
        { text = "An hour is no trouble.", next = "gusset", when = { race = "Tauren" } },
        { text = "Do you fit the deathstalkers?", next = "d2_stalk" },
        { text = "What's the worst armour that's come across your counter?", next = "d2_worst" },
        { text = "I need leather that doesn't creak.", next = "d2_creak", when = { class = "ROGUE" } },
        { text = "I'll stop slouching and go.", next = "END" },
      },
    },
    fit = {
      lines = { { id = "fit_1", text = "Room at the shoulder and none at the waist. You should be able to touch your own back and draw a full breath, if you breathe. Most people buy too large, thinking it's comfortable, and then a blade finds the fold." } },
      choices = {
        { text = "And if it's too tight?", next = "fit2" },
        { text = "That sounds like experience. What of armour bought too tight?", next = "fit2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    fit2 = {
      lines = { { id = "fit2_1", text = "Buy it tight and you can't lift your arms, and you die tidy. I learned the trade fitting militia in Brill, farm lads who'd never worn more than a shirt. I got it wrong for the first dozen, and I heard afterwards which dozen it was." } },
      choices = {
        { text = "And you've fitted properly ever since.", next = "BACK", reply = "Every one. I'd sooner be rude than be wrong again.", fx = { affinity = 1 } },
        { text = "No fit would have saved them from the Scourge.", next = "BACK", reply = "That's likely true. I'd still rather it hadn't been my seams." },
        { text = "I have another matter to ask about.", next = "BACK" },
      },
    },
    makers = {
      lines = { { id = "makers_1", text = "The leather's from Arthur Moore's bench in the Rogues' Quarter, and the padded cloth from Rhiannon Davis. I do the finishing and the fitting. Gillian Moore sells leather too, further in, and hers is finer and mine is cheaper, and we're both honest about it." } },
      choices = {
        { text = "No rivalry with Gillian Moore?", next = "makers2" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    makers2 = {
      lines = { { id = "makers2_1", text = "None worth the name. She dresses rogues and I dress everyone else, and when one of mine wants something silent and black I walk them across myself. There's little enough custom in a dead city without fighting over it." } },
      choices = {
        { text = "That's good sense.", next = "BACK", reply = "It's arithmetic, same as most good sense." },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    dead = {
      big = true,
      lines = { { id = "dead_1", text = "Very. We've no flesh to speak of, some of us, so a jerkin hangs on bone and rubs it. I pad the collarbone and the hip. And we don't sweat, so the leather dries and cracks. I tell them to oil it weekly. Half of them don't. Would you, if you felt nothing?" } },
      choices = {
        { text = "I would. Care is a discipline, not a feeling.", next = "BACK", reply = "Good. I wish I could sew that into the lining.", fx = { align = { order = 1 } } },
        { text = "Why bother? It's only a skin over bones.", next = "BACK", reply = "That skin's the only thing between the bones and a Scourge axe. But suit yourself.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    gusset = {
      lines = { { id = "gusset_1", text = "Then stand still, and mind your horns on the lamp. Four gussets, two at the ribs and two under the arms, and I'll double the lacing. It's the most leather I've used on one customer, and I shall quite enjoy the puzzle of it." } },
      choices = {
        { text = "Have you fitted many of the living Horde?", next = "gusset2" },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    gusset2 = {
      lines = { { id = "gusset2_1", text = "More each month. Orcs are easy, they're only wide. Trolls are all leg and want everything short in the body. And every one of you is warm! I'd forgotten that a customer could be warm. It gave me quite a turn the first time." } },
      choices = {
        { text = "We forget your people are cold.", next = "BACK", reply = "Well, now we've both learned something, and you've a jerkin that fits." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "Bone and gristle and stubbornness. We're hard to fit and harder to kill, and I've a hand in the second part." } },
    advice = { { id = "tp_advice", text = "Oil your leather and check your laces before you set out, and not when the trouble's already started." } },
    lordaeron = { { id = "tp_lordaeron", text = "Brill had a militia of forty. I could still tell you their chest measurements, every one." } },
    scourge = { { id = "tp_scourge", text = "They fight in rags. If they ever took to wearing armour, I think we'd be in real difficulty." } },
    sylvanas = { { id = "tp_sylvanas", text = "Ranger leathers, cut for a bow arm. Whoever made hers knew their business, and I say it with some envy." } },
    _none = { { id = "tp_none", text = "I've no idea. Ask me something I can measure." } },
  },
}

---------------------------------------------------------------------------
-- Timothy Weldon: the younger heavy armour merchant of the Trade Quarter; polishes everything, envies the deathguards.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_weldon", id = TODO_NPC("Timothy Weldon"), name = "Timothy Weldon", title = "Heavy Armor Merchant",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "young", "earnest" }, values = { "duty", "pride" },
  notices = { "class", "race" },
  impression = {
    first = "Timothy Weldon sells mail and plate in the Trade Quarter and polishes it until it shows the lamps. He died young and never got to wear what he sells in a battle, and it shows in how he asks customers about theirs.",
    third = "{name} met Timothy Weldon, a heavy armour merchant in the Undercity's Trade Quarter.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Home from the field! Tell me about your last fight; did the plate hold? I've polished a new set for you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back to gawk at my plate? Look if you must, but don't touch the shine." },
    { id = "g_1", text = "Welcome! Everything's been polished this morning, so please do try it on, and I'll buff the fingerprints off after." },
    { id = "g_2", when = { class = { "WARRIOR", "PALADIN" } }, text = "You've worn plate in a real fight, haven't you? I can tell by the dents. Would you tell me about one of them, when you've a moment?" },
    { id = "g_3", when = { metBefore = true }, text = "You're back! Did the armour hold? I've been wondering since you left." },
  },

  notice = {
    { id = "n_1", cat = "class", when = { class = "WARRIOR" },
      text = "That pauldron's taken a blow from above, a mace or a hammer. I'd love to know what was holding it. Sorry. Mr. Ellingson says I ask too many questions." },
    { id = "n_2", cat = "race", when = { race = "Orc" },
      text = "An orc! Your people's armour is all spikes and thick plate. I tried to make a shoulder like yours once and couldn't lift it onto the stand." },
  },

  start = "hello",
  nodes = {
    d2_buyers = {
      lines = {
        { id = "d2_buyers_1", text = "Deathguard going up to the Bulwark, mostly, because Mr. Ellingson says the front line wants plate and the patrols want mail. And Garen Largo's paladins, who come in for shields and never haggle, which I'm told is very unusual." },
      },
      choices = {
        { text = "Paladins, in the Undercity?", next = "d2_buyers2" },
        { text = "The Bulwark must go through a lot of plate.", next = "BACK", reply = "A great deal, and Mr. Ellingson says every dent comes back with a story." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    d2_buyers2 = {
      lines = {
        { id = "d2_buyers2_1", text = "Forsaken paladins, I mean, the ones the Light still answers. They're very polite and they look at the shields as if they're choosing a prayer, and I always give them the best of the rack, even before Mr. Ellingson says to." },
      },
      choices = {
        { text = "That's kind of you.", next = "BACK", reply = "It feels right, somehow. Don't tell Mr. Ellingson, please." },
        { text = "Let me ask you something else, Timothy.", next = "BACK" },
      },
    },
    d2_heavy = {
      lines = {
        { id = "d2_heavy_1", text = "A tower shield, taller than I am, that Mr. Ellingson made for a deathguard who never came to collect it. I polish it every morning with the rest, and nobody's ever been strong enough to carry it out of the shop." },
      },
      choices = {
        { text = "Who was it made for?", next = "d2_heavy2" },
        { text = "It sounds like a monument.", next = "BACK", reply = "A monument, rather, and I polish it like one." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    d2_heavy2 = {
      lines = {
        { id = "d2_heavy2_1", text = "Mr. Ellingson won't say, and he goes quiet when I ask, so I've stopped asking. I think it was somebody he knew from the royal guard, from before, and I think he made it hoping he'd come back." },
      },
      choices = {
        { text = "Keep polishing it.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    d2_tauren = {
      lines = {
        { id = "d2_tauren_1", text = "Oh, no, I don't suppose it would, would it? You're much bigger than anyone I've fitted. But Mr. Ellingson could make you something, if you've a week and don't mind him muttering about the size of your shoulders." },
      },
      choices = {
        { text = "I'll think on it.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Timothy Weldon. I sell mail and plate, helms and shields, alongside Mr. Ellingson, who taught me the trade. He does the mending and the grumbling, and I do the polishing and the selling, mostly." },
        { id = "hello_2", when = { metBefore = true }, text = "Timothy Weldon, still polishing. Mr. Ellingson says there's no call to shine armour in a sewer, but I think a deathguard ought to look like somebody, going out." },
      },
      again = {
        { id = "hello_a1", text = "Anything else I can show you?" },
        { id = "hello_a2", text = "Please, ask. I like the talking part." },
        { id = "hello_a3", text = "Yes? I'm listening." },
      },
      choices = {
        { text = "A soldier should wear his armour into battle, not hang it up.", next = "BACK", reply = "Exactly so. I'd give a great deal to have worn mine once.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Keep the good plate polished for show. Fight in old mail.", next = "BACK", reply = "Show! I polish it to fight in, not to hang in a hall.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your armour.", next = "BUSINESS" },
        { text = "You keep it all very bright.", next = "polish" },
        { text = "What's Walter Ellingson like to work under?", next = "walter" },
        { text = "You've never worn this in battle yourself.", next = "fight" },
        { text = "I'll tell you how I got that dent.", next = "dent", when = { class = { "WARRIOR", "PALADIN" } } },
        { text = "Our smiths would laugh at your stand.", next = "orcplate", when = { race = "Orc" } },
        { text = "Who buys the most plate from you?", next = "d2_buyers" },
        { text = "What's the heaviest thing on your rack?", next = "d2_heavy" },
        { text = "None of this will fit me, I'm afraid.", next = "d2_tauren", when = { race = "Tauren" } },
        { text = "Keep polishing, Timothy.", next = "END" },
      },
    },
    polish = {
      lines = { { id = "polish_1", text = "I do it every morning, the whole rack. It doesn't rust any slower for it, I know that. But I've seen the deathguards catch sight of themselves in a breastplate and stand a little straighter, and I think that's worth an hour with a rag." } },
      choices = {
        { text = "Pride is half of courage.", next = "polish2" },
        { text = "Shine doesn't stop an axe.", next = "polish2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    polish2 = {
      lines = { { id = "polish2_1", text = "The first one, to my mind. Mr. Ellingson says the second, and he's right too, I suppose. Only, when you've already died once, you need a reason to walk out and risk it again, and looking like a soldier is a reason." } },
      choices = {
        { text = "Then you're arming more than their bodies.", next = "BACK", reply = "I hadn't put it that way. I'll remember that.", fx = { affinity = 1 } },
        { text = "I have another matter to ask about.", next = "BACK" },
      },
    },
    walter = {
      lines = { { id = "walter_1", text = "He was armourer to the royal guard, in the capital, for thirty years. He can hear a cracked rivet when a man walks past. He's never once told me I've done something well, but he's stopped redoing my straps behind my back, so I think I'm coming on." } },
      choices = {
        { text = "That's praise, from a master.", next = "BACK", reply = "I hope so! I check the straps every evening, to see if he has." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    fight = {
      big = true,
      lines = { { id = "fight_1", key = true, text = "No. I'd just been sworn to the Brill militia when the sickness came, and I never drew my sword. Now I hand armour to people going to the Bulwark, and I stay here with a rag. Sometimes I think I ought to put a suit on and go. Should I?" } },
      choices = {
        { text = "Yes. A man should test himself once.", next = "BACK", reply = "In that case, I'll confess something. I've a suit set by, in my size. I just haven't told Mr. Ellingson.", fx = { align = { order = -1 }, trait = { brave = 1 } } },
        { text = "No. Your post is here, and it matters.", next = "BACK", reply = "It's easier to hear from a stranger, somehow.", fx = { align = { order = 1 } } },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    dent = {
      lines = { { id = "dent_1", text = "Would you? Oh, wait, let me put the rag down. Right. Was it a big one? Was it Scourge? I'm sorry, go on, I won't interrupt." } },
      choices = {
        { text = "Something large hit me, and I stayed standing.", next = "dent2" },
        { text = "I was slow, and the armour wasn't.", next = "dent2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    dent2 = {
      lines = { { id = "dent2_1", text = "And it held! That's the whole thing, isn't it. Some smith you never met made that plate properly, years ago, and so you're here talking to me. I think about that when I'm selling. Somebody's going to be standing up, later, because of this stall." } },
      choices = {
        { text = "They will. Sell it well.", next = "BACK", reply = "I shall. Thank you for telling me." },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    orcplate = {
      lines = { { id = "orcplate_1", text = "Mr. Ellingson says it's built for people who mean to be hit a great deal and enjoy it. I only think it looks grand. Is it true your smiths leave the hammer marks in on purpose?" } },
      choices = {
        { text = "Aye. The marks show honest work.", next = "BACK", reply = "I knew it! I'm going to tell him, and he's going to say \"hmph.\"" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "I was seventeen. I'll be seventeen a good while yet, and I'd like to have something to show for it." } },
    advice = { { id = "tp_advice", text = "Check the straps, please. It's nearly always a strap that goes, hardly ever the plate." } },
    lordaeron = { { id = "tp_lordaeron", text = "I only ever saw the capital once, on a feast day. The guard were all in gilded plate. Mr. Ellingson made some of that." } },
    scourge = { { id = "tp_scourge", text = "I've never seen one close. The deathguards say you smell them first." } },
    sylvanas = { { id = "tp_sylvanas", text = "I saw her ride out once. She wasn't wearing plate at all, and nobody looked more like a soldier." } },
    _none = { { id = "tp_none", text = "Sorry, I've never heard. Mr. Ellingson might, if he's in a good mood." } },
  },
}

---------------------------------------------------------------------------
-- Walter Ellingson: the elder heavy armour merchant; once armourer to Lordaeron's royal guard.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_ellingson", id = TODO_NPC("Walter Ellingson"), name = "Walter Ellingson", title = "Heavy Armor Merchant",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "grumbling", "masterly" }, values = { "craft", "loyalty" },
  notices = { "class", "race" },
  impression = {
    first = "Walter Ellingson sells and mends heavy armour in the Trade Quarter, and he was armourer to the royal guard of Lordaeron before the plague. He grumbles about everything made since and can hear a loose rivet across the hall.",
    third = "{name} met Walter Ellingson, a heavy armour merchant in the Undercity and once armourer to Lordaeron's royal guard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you. Your rivets sounded sound from across the hall. Come here and let me check the rest." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back, and rattling. I can hear your loose rivet, and I'll not fix it for less than full price." },
    { id = "g_1", text = "Hmph. Come in, then, and stop clanking, because your left greave's loose and it's setting my teeth on edge." },
    { id = "g_2", when = { class = { "WARRIOR", "PALADIN" } }, text = "Plate. Good. Walk past me, slowly. There, the third rivet on the backplate's cracked, and I'd wager you never knew." },
    { id = "g_3", when = { metBefore = true }, text = "Ah, still wearing it, I see, so it can't have been as bad as I said." },
  },

  notice = {
    { id = "n_1", cat = "class", when = { class = { "WARRIOR", "PALADIN" } },
      text = "Somebody's beaten that breastplate back into shape with a rock. I can see the rock. It was granite." },
    { id = "n_2", cat = "race", when = { race = "Orc" },
      text = "Orc plate. Thick as a door and half as subtle. I'll admit I've never seen one of your breastplates split, and I've looked." },
  },

  start = "hello",
  nodes = {
    d2_mend = {
      lines = {
        { id = "d2_mend_1", text = "A breastplate with an abomination's cleaver still stuck in it, brought back from the Bulwark by a deathguard who'd walked all the way home rather than leave it behind. The plate was ruined, but I've the cleaver on my wall, and the man's still alive, after a fashion." },
      },
      choices = {
        { text = "What's the old cleaver doing here?", next = "d2_mend2" },
        { text = "Tough plate to hold that.", next = "BACK", reply = "Tough, and still not tough enough. Plate buys time, and that's all it ever buys." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    d2_mend2 = {
      lines = {
        { id = "d2_mend2_1", text = "To remind the boy what plate is for. Weldon looks at armour and sees something shining, and I want him to look at that cleaver and see what the shine is meant to stop." },
      },
      choices = {
        { text = "He'll learn.", next = "BACK", reply = "He'll have to, or he'll be no use to anyone. Don't tell him I said he might." },
        { text = "Can we turn to something else, Walter?", next = "BACK" },
      },
    },
    d2_vanbrunt = {
      lines = {
        { id = "d2_vanbrunt_1", text = "James and his cousin Samuel, who sells the smithing supplies. James forges honest plate in the War Quarter, and Samuel counts every nail as though he'd lose a finger for each one missing, and between them they keep the city's smiths in iron." },
      },
      choices = {
        { text = "You approve of them?", next = "d2_vanbrunt2" },
        { text = "High praise, from you.", next = "d2_vanbrunt2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    d2_vanbrunt2 = {
      lines = {
        { id = "d2_vanbrunt2_1", text = "I approve of anyone who does the work properly, and I don't approve of many. James learned under a smith I knew in the capital, and it shows in his rivets, though his edges are a shade soft for my liking." },
      },
      choices = {
        { text = "I'll tell him you said so.", next = "BACK", reply = "Do, and he'll ignore it, as he always has." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_hear = {
      lines = {
        { id = "d2_hear_1", text = "You can't be taught it; you learn it. Tap every rivet with a light hammer as you go, and listen, and after ten thousand of them you'll hear the dull one, which is the cracked one, before your hammer's finished falling." },
      },
      choices = {
        { text = "Ten thousand rivets.", next = "BACK", reply = "At least. I'd count them, but I lost count in the first year." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Walter Ellingson. I was armourer to the king's own guard for thirty years, and now I sell mail to whoever walks in off the zeppelin. The boy Weldon does the smiling. If you want it mended properly, you want me." },
        { id = "hello_2", when = { metBefore = true }, text = "Ellingson. I've a hauberk half riveted and a boy who polishes when he should be learning, so say your piece." },
      },
      again = {
        { id = "hello_a1", text = "Hmph. What else?" },
        { id = "hello_a2", text = "Hold that strap a moment and tell me what's next. I can rivet and listen." },
        { id = "hello_a3", text = "Well?" },
      },
      choices = {
        { text = "An armourer should mend the old plate as well as he makes new.", next = "BACK", reply = "The royal guard taught me that. Old plate has saved more lives than new.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Tell them the old plate's ruined and sell them new.", next = "BACK", reply = "That's how they do it nowadays, and nothing's made properly any more.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your armour.", next = "BUSINESS" },
        { text = "You armoured the royal guard?", next = "guard" },
        { text = "You're hard on young Weldon.", next = "boy" },
        { text = "Is today's armour worse than the old?", next = "work" },
        { text = "It was granite. How did you know?", next = "rock", when = { class = { "WARRIOR", "PALADIN" } } },
        { text = "What's the worst mending you've ever done?", next = "d2_mend" },
        { text = "What do you make of James Van Brunt's forge?", next = "d2_vanbrunt" },
        { text = "Teach me to hear a cracked rivet.", next = "d2_hear", when = { profession = "Blacksmithing" } },
        { text = "I'll go and tighten my greave.", next = "END" },
      },
    },
    guard = {
      lines = { { id = "guard_1", text = "Two hundred suits, gilded for the feast days and plain steel under. Every one fitted to its man, and I knew each man's bad knee and short arm. They stood the palace steps in my work the day the prince came home, and it did none of them any good." } },
      choices = {
        { text = "What happened to them?", next = "guard2" },
        { text = "No armour could have stopped that day.", next = "guard2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    guard2 = {
      big = true,
      lines = { { id = "guard2_1", text = "They died where they stood, to a man, and some of them stand there yet in the ruin, on the other side. I've seen my own rivets on a Scourge thing in the courtyard. I made that harness to protect a friend. Tell me what I'm to think of it now." } },
      choices = {
        { text = "That your work was sound. The betrayal wasn't yours.", next = "BACK", reply = "Hmph. That's what the Weldon boy says. I didn't expect to hear it twice.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "That steel serves whoever wears it.", next = "BACK", reply = "Aye. It's the truth, and I've never liked it.", fx = { align = { light = -1 } } },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    boy = {
      lines = { { id = "boy_1", text = "I am, and I'll go on being. He's good hands and a soft head, and he's forever asking the customers about their battles. He wants to go to the Bulwark, the young fool. I've seen what comes back from the Bulwark, and I've mended what it was wearing." } },
      choices = {
        { text = "He has a suit set by in his own size.", next = "boy2", when = { heardLine = "uc_weldon.fight_1" } },
        { text = "You're fond of him.", next = "boy2" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    boy2 = {
      lines = { { id = "boy2_1", text = "Hmph. I know about the suit, I've known a month. I've been through it at night and redone every strap, and put a second layer in the gorget. If the young idiot's going to go, he'll go in something I trust. Don't you tell him." } },
      choices = {
        { text = "I'll say nothing.", next = "BACK", reply = "See that you don't. He'd only thank me, and I couldn't bear it." },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    work = {
      lines = { { id = "work_1", text = "It's thinner, and it's quicker made, and it'll do. James Van Brunt's forge turns out honest plate, I'll say that. But nobody fits it to the man any more. They sell it by small, middling and large, like hats." } },
      choices = {
        { text = "What would you make, given the time?", next = "work2" },
        { text = "War doesn't leave time for fitting.", next = "BACK", reply = "No. It never did, and I fitted them anyway." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    work2 = {
      lines = { { id = "work2_1", text = "One suit, done right, for one deathguard, the way I did for the guard. Measured standing and kneeling, the plates lapped so that nothing catches. I've the steel set by for it. I've not yet met the soldier I'd spend it on, and I'm in no hurry to choose." } },
      choices = {
        { text = "The right one will walk in.", next = "BACK", reply = "Hmph. They'd best walk in quietly. I'll hear it if they don't." },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    rock = {
      lines = { { id = "rock_1", text = "Granite leaves a wide flat dimple with grit in it. Sandstone crumbles and leaves scratches. River stone leaves it smooth. Thirty years, I've seen every roadside repair there is, and yours isn't the worst. Hand it here, and I'll put it right." } },
      choices = {
        { text = "I'd be grateful, master armourer.", next = "BACK", reply = "Hmph. Nobody's called me that since the palace. Give it here." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "I don't feel my knees any more. Thirty years at a low bench, and that's the only good that's come of dying." } },
    advice = { { id = "tp_advice", text = "Fit the armour to yourself, and never yourself to the armour. If it pinches, it's wrong." } },
    lordaeron = { { id = "tp_lordaeron", text = "I'll not talk about the capital. You're standing under it, and that's close enough." } },
    arthas = { { id = "tp_arthas", text = "I made his first training cuirass, when he was a boy of nine. That's all I have to say on him." } },
    sylvanas = { { id = "tp_sylvanas", text = "She kept what was left of us from being his. That buys a great deal of loyalty from an old man." } },
    _none = { { id = "tp_none", text = "Hmph. Not my trade. Ask the boy, he likes to guess." } },
  },
}

---------------------------------------------------------------------------
-- Ronald Burch: sells flour, spice and salt in the Trade Quarter; kin to Eunice Burch and thoroughly managed by her.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_rburch", id = TODO_NPC("Ronald Burch"), name = "Ronald Burch", title = "Cooking Supplier",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "mild", "dry" }, values = { "family", "thrift" },
  notices = { "profession", "race" },
  impression = {
    first = "Ronald Burch sells cooking supplies in the Trade Quarter, a few steps from his kinswoman Eunice, who teaches the cooking. He is mild and dry and has clearly been told how to arrange his stall, more than once.",
    third = "{name} met Ronald Burch, the cooking supplier of the Undercity's Trade Quarter.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you. I've had the stall rearranged again, by Eunice, and I've saved you the good spices regardless." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The spices are where Eunice put them. You can find them yourself." },
    { id = "g_1", text = "Good day. If Eunice sent you, the answer is that the flour came in this morning and yes, I did sift it." },
    { id = "g_2", when = { profession = "Cooking" }, text = "A cook. You'll want salt, and spice, and somebody to complain to about the price of both, and I'm the man for all three." },
    { id = "g_3", when = { metBefore = true }, text = "More spices, is it? You must be cooking for a crowd, or burning a great deal." },
  },

  notice = {
    { id = "n_1", cat = "profession", when = { profession = "Cooking" },
      text = "You've a burn on the heel of your hand, from a pan handle. Wrap the handle in a cloth. Eunice told me that forty years ago and I've not burned myself since." },
    { id = "n_2", cat = "race", when = { race = { "Orc", "Troll", "Tauren" } },
      text = "A living customer. Then you can tell me whether this pepper's still any good, because I've no way of knowing and Eunice says it's gone flat." },
  },

  start = "hello",
  nodes = {
    d2_living = {
      lines = {
        { id = "d2_living_1", text = "Salt, for the orcs, who salt everything twice, and something sweet for the trolls, who are forever asking after fruit I can't get. The tauren ask what things are before they buy them, which is sensible, because half of what's down here was meant for someone without a tongue." },
      },
      choices = {
        { text = "Can you get them the fruit?", next = "d2_living2" },
        { text = "The tauren are wise to ask.", next = "BACK", reply = "Wiser than most, and they've never once bought something meant for a ghoul." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    d2_living2 = {
      lines = {
        { id = "d2_living2_1", text = "Now and again, dried, by zeppelin from Orgrimmar, and it's gone in a morning. Eunice says I should ask the goblins for a regular order, and I've asked, and they've quoted me a price that would make a banker weep." },
      },
      choices = {
        { text = "Goblins will be goblins.", next = "BACK" },
        { text = "Let me ask you something else, Ronald.", next = "BACK" },
      },
    },
    d2_meat = {
      lines = {
        { id = "d2_meat_1", text = "From the hunters in the Glades, mostly boar and darkhound, and from the butchers in Brill who send it in by cart. Every carcass is looked over by the apothecaries before it's sold, which is more than you could say for the meat in Lordaeron before the war." },
      },
      choices = {
        { text = "Do the apothecaries ever turn any away?", next = "d2_meat2" },
        { text = "A careful city, in its way.", next = "BACK", reply = "Careful when it suits the apothecaries, which is most of the time." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_meat2 = {
      lines = {
        { id = "d2_meat2_1", text = "Some, and they never say why, and the carcass vanishes into the Apothecarium instead. Eunice says I'm not to think about where it goes, and for once I agree with her entirely." },
      },
      choices = {
        { text = "Sensible of you both.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    d2_hound = {
      lines = {
        { id = "d2_hound_1", text = "A good deal of pepper and some of the hot red powder from Orgrimmar, because darkhound's a sour meat and needs drowning. Eunice uses garlic, but I'll not sell garlic in this city, since half the customers flinch at the smell." },
      },
      choices = {
        { text = "Pepper and red powder, then.", next = "BUSINESS" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Ronald Burch. I sell flour, salt, spice and what sweetening I can get. Eunice Burch teaches the cooking just along there, and she's my sister, which is why my stall's arranged as it is and I'm not permitted to move the nutmeg." },
        { id = "hello_2", when = { profession = "Cooking" }, text = "Ronald Burch. Eunice will have told you to buy your spices from me, and to check the weight. Both are good advice, though she needn't say the second quite so loudly." },
      },
      again = {
        { id = "hello_a1", text = "I've only the sacks to mind, so talk away." },
        { id = "hello_a2", text = "It's a slow day for salt." },
        { id = "hello_a3", text = "Yes?" },
      },
      choices = {
        { text = "Sell fresh supplies to the cooks, even if old ones keep.", next = "BACK", reply = "Eunice would have my head otherwise, and she'd be right to.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Old stock sells the same. Nobody down here can taste it.", next = "BACK", reply = "Eunice can. Somehow, Eunice can, and she'll find you.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Let me see your supplies.", next = "BUSINESS" },
        { text = "Your sister keeps you in order.", next = "eunice" },
        { text = "Where does spice come from, down here?", next = "spice" },
        { text = "Do the dead really buy seasoning?", next = "dead" },
        { text = "Let me taste that pepper for you.", next = "pepper", when = { race = { "Orc", "Troll", "Tauren" } } },
        { text = "What do the living Horde ask you for most?", next = "d2_living" },
        { text = "Where does the city get its meat?", next = "d2_meat" },
        { text = "What spice would suit darkhound?", next = "d2_hound", when = { profession = "Cooking" } },
        { text = "Mind the nutmeg, Ronald.", next = "END" },
      },
    },
    eunice = {
      lines = { { id = "eunice_1", text = "She does, and has done since I was four and she was nine. She ran our mother's kitchen, then her own cookshop, and now half the Trade Quarter. Dying slowed her down for about a week." } },
      choices = {
        { text = "Does it wear on you?", next = "eunice2" },
        { text = "She told me she wrote down your mother's recipes.", next = "eunice2", when = { heardLine = "uc_eburch.t2_default" } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    eunice2 = {
      lines = { { id = "eunice2_1", text = "I'll tell you a thing I'd not tell her. When I woke in the dark with no name for where I was, the first voice I knew was Eunice, somewhere along the tunnel, telling a deathguard he was holding the lantern wrong. I've not minded being ordered about since." } },
      choices = {
        { text = "She's your lantern, then.", next = "BACK", reply = "She'd say she's my keeper. But yes.", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "You could stand up to her once.", next = "BACK", reply = "I could. I'd rather have my nutmeg where she can find it." },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    spice = {
      lines = { { id = "spice_1", text = "By zeppelin from Orgrimmar, where the goblins bring it up from the south. Pepper, cinnamon, a hot red powder the trolls like. It costs four times what it did in Lordaeron, and I pay it, because Eunice would know by the smell if I bought cheap." } },
      choices = {
        { text = "And the flour and salt?", next = "spice2" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    spice2 = {
      lines = { { id = "spice2_1", text = "Flour from Tarren Mill's stones, when the road's open, and salt from pans on the Tirisfal coast. The salt's my best seller by a distance. Half of it never sees a kitchen, I'm told, and goes to the apothecaries for keeping things." } },
      choices = {
        { text = "I won't ask what things.", next = "BACK", reply = "Nor do I. I weigh it and I wish them good day." },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    dead = {
      big = true,
      lines = { { id = "dead_1", text = "Habit, and Eunice. She's taught half this city to cook by eye for the living Horde. The other half buy a twist of cinnamon just to open it and remember a kitchen, since the smell's the last of our senses to go. Is that a foolish thing to spend coin on?" } },
      choices = {
        { text = "No. A memory is worth a few coppers.", next = "BACK", reply = "It's worth more than that, between us. I sell a good many memories, by the ounce.", fx = { align = { light = 1 } } },
        { text = "Yes. The dead should let the past lie.", next = "BACK", reply = "Perhaps. But they keep buying, and I'll not be the one to refuse them.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    pepper = {
      lines = { { id = "pepper_1", text = "Would you? Here, a pinch on the back of your hand. Eunice says it's gone flat and I say it's only mild, and we've not spoken properly since Tuesday." } },
      choices = {
        { text = "It's gone flat. She's right.", next = "pepper2" },
        { text = "It's mild, but it's sound.", next = "pepper2" },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    pepper2 = {
      lines = { { id = "pepper2_1", text = "Hm. Well, I'll take your word, since you've a tongue and I've only an opinion. I shall tell her a stranger settled it, and I shan't tell her which way until she asks nicely." } },
      choices = {
        { text = "You enjoy this more than you admit.", next = "BACK", reply = "Forty years of practice. It'd be a waste to stop now." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "We don't eat, mostly. I sell to the ones who cook for others, and the ones who can't quite give it up." } },
    advice = { { id = "tp_advice", text = "Salt early and taste late. Or have someone taste for you, in my case." } },
    lordaeron = { { id = "tp_lordaeron", text = "Eunice's cookshop was two streets from the palace gate, and I had the grocer's next door. I miss the smell of that street." } },
    sylvanas = { { id = "tp_sylvanas", text = "Eunice says she'd cook for the Dark Lady. I'd supply the salt and stand well back." } },
    thrall = { { id = "tp_thrall", text = "The orcs he sends buy the red powder by the pound, and pay fairly. I've no complaints of the Warchief." } },
    _none = { { id = "tp_none", text = "I couldn't say. Ask Eunice. She'll know, or she'll tell you regardless." } },
  },
}

---------------------------------------------------------------------------
-- Felicia Doan: sells general trade goods in the Trade Quarter; knows what every craft in the city is short of.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_doan", id = TODO_NPC("Felicia Doan"), name = "Felicia Doan", title = "Trade Supplies",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "efficient", "curious" }, values = { "order", "knowledge" },
  notices = { "profession", "race" },
  impression = {
    first = "Felicia Doan sells trade goods in the Trade Quarter, the thread and flux and vials that every craft runs out of. She can tell what the whole city is making from what leaves her crates, and she finds that more interesting than the selling.",
    third = "{name} met Felicia Doan, a trade goods vendor in the Undercity's Trade Quarter.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's you. Come and see what's going out of the crates; somebody's making a great deal of flux." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back for thread? Take it and go, if you please. I've crates to count." },
    { id = "g_1", text = "Good day. Tell me your craft and I'll tell you what you've run out of." },
    { id = "g_2", when = { profession = { "Tailoring", "Leatherworking", "Blacksmithing" } }, text = "I know that look. You're halfway through a piece and short of one small thing, and it's on my second shelf." },
    { id = "g_3", when = { metBefore = true }, text = "Back again. Let me guess what for, and don't tell me if I'm wrong." },
  },

  notice = {
    { id = "n_1", cat = "profession", when = { profession = "Engineering" },
      text = "An engineer. You'll want flux and you'll say you don't. Take it. The Van Talens are always out, and you'll be glad of it on the day." },
    { id = "n_2", cat = "race", when = { race = "Troll" },
      text = "A troll. Your people buy more dye than anyone, and always the brightest. I've started ordering extra red on your account." },
  },

  start = "hello",
  nodes = {
    d2_demand = {
      lines = {
        { id = "d2_demand_1", text = "The Apothecarium, without question. A chemist comes up every morning with a list written so small I need a lens to read it, and he wants every vial counted twice and every cork sniffed, and he's never once said what any of it is for." },
      },
      choices = {
        { text = "Do you ever wonder?", next = "d2_demand2" },
        { text = "Sounds exhausting.", next = "BACK", reply = "Quite, but it pays, and the apothecaries never once dispute a bill." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d2_demand2 = {
      lines = {
        { id = "d2_demand2_1", text = "Every morning, and I've learned that wondering is free and asking is not. I note what he takes in my own book, though, because a list like that tells you more about this city than anything the heralds cry in the Royal Quarter." },
      },
      choices = {
        { text = "What does it tell you?", next = "BACK", reply = "It tells me the Society is very busy, and very thirsty for glass. I'll leave the rest to you." },
        { text = "Let me ask you something else, Felicia.", next = "BACK" },
      },
    },
    d2_late = {
      lines = {
        { id = "d2_late_1", text = "Vials, always, because the apothecaries won't wait and the goblins never pack enough straw. After vials it's black dye, which the tailors want for the funerals, and after that it's flux, and then I start counting what I have left." },
      },
      choices = {
        { text = "And when it all runs out?", next = "d2_late2" },
        { text = "You plan better than most.", next = "BACK", reply = "I have to, because the goblins plan worse than anybody." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d2_late2 = {
      lines = {
        { id = "d2_late2_1", text = "Then I send customers across the ring to Daniel Bartlett, who has three months of everything packed away in a cistern because he's sure the world is ending. He's not right about the world, but he's right about the cistern, and I'm glad of him." },
      },
      choices = {
        { text = "Don't tell him that.", next = "BACK", reply = "Never. He'd only worry that I was ill." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    d2_tailor = {
      lines = {
        { id = "d2_tailor_1", text = "It's the fine spools from the far crate you want, not the coarse ones the deathguards buy for their mending. Rhiannon Davis buys half of every shipment, so get yours before she comes by on the turn of the week." },
      },
      choices = {
        { text = "I'll take some now.", next = "BUSINESS" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Felicia Doan. I sell the small necessary things, thread, flux, vials, salt, dye, whatever a craftsman forgets until the moment it's wanted. Every trade in this city comes to my crates sooner or later." },
        { id = "hello_2", when = { metBefore = true }, text = "Felicia Doan. I've restocked since you came, and the weak flux went in an afternoon, which tells me the smiths have a large order." },
      },
      again = {
        { id = "hello_a1", text = "Tell me plainly what you need for the road, and I'll tell you if I have it." },
        { id = "hello_a2", text = "Don't mind me, I'm only counting. Ask away." },
        { id = "hello_a3", text = "Yes?" },
      },
      choices = {
        { text = "A supplier should treat every craft's order with equal care.", next = "BACK", reply = "I do. Whether it's the tailors or the smiths, I get the same thrill.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Serve the rich guilds first. Small crafts can wait.", next = "BACK", reply = "The small crafts keep this city stitched together. I'll not have it.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your goods.", next = "BUSINESS" },
        { text = "You read the city from your sales?", next = "read" },
        { text = "Where do your goods come from?", next = "crates" },
        { text = "There's another trade supplier in this quarter.", next = "bartlett" },
        { text = "Bright colours keep the spirits friendly.", next = "dye", when = { race = "Troll" } },
        { text = "Who's your most demanding customer?", next = "d2_demand" },
        { text = "What runs out first when the zeppelin's late?", next = "d2_late" },
        { text = "I could use some fine thread for tailoring.", next = "d2_tailor", when = { profession = "Tailoring" } },
        { text = "I have what I need. Farewell.", next = "END" },
      },
    },
    read = {
      lines = { { id = "read_1", text = "I can't help it. When the tailors buy black thread, there's been a loss at the Bulwark and the shrouds are being cut. When the smiths buy flux, someone's ordered arms. And when the apothecaries clear me out of vials, I simply stay in for a few days." } },
      choices = {
        { text = "What is the city making now?", next = "read2" },
        { text = "You'd make a fine spy.", next = "BACK", reply = "A spy wants to know things. I only want to know when to restock." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    read2 = {
      lines = { { id = "read2_1", text = "This week, a great many crates of vials, and coarse thread, and salt. That's something being bottled, something being bagged, and something being preserved. I don't know more than that, and I've decided I'm happier not adding it up." } },
      choices = {
        { text = "You could tell the Deathstalkers what you see.", next = "read3" },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    read3 = {
      big = true,
      lines = { { id = "read3_1", text = "They've asked. A polite man in soft boots wanted a weekly list of who buys what. I told him I'd think about it. My customers trust me with their shortages, which is a small trust, but it's mine. What would you have told him?" } },
      choices = {
        { text = "Yes. The Dark Lady's safety comes first.", next = "BACK", reply = "Sensible, and I expect I'll give that answer in the end.", fx = { align = { order = 1 } } },
        { text = "No. A shopkeeper keeps her customers' secrets.", next = "BACK", reply = "I'd like to give that answer. He's coming back on Friday.", fx = { align = { order = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    crates = {
      lines = { { id = "crates_1", text = "The zeppelin, mostly, and a goblin in Orgrimmar who's never once sent the right count. Thread from Tarren Mill. The flux I buy from Samuel Van Brunt and sell a little dearer to people who can't be troubled to walk to the War Quarter." } },
      choices = {
        { text = "What goes wrong with the goblin's count?", next = "crates2" },
        { text = "You sell them the walk.", next = "BACK", reply = "Exactly. Laziness is the most reliable trade good there is." },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    crates2 = {
      lines = { { id = "crates2_1", text = "Everything, and always in his favour. Forty spools become thirty-eight, a gross of vials becomes eleven dozen. I write and complain, and he sends a letter full of regret and a bill for the letter. I've begun ordering a tenth more than I need, and it comes out exactly right." } },
      choices = {
        { text = "You've priced in the goblin.", next = "BACK", reply = "One must. It's cheaper than arguing with one." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    bartlett = {
      lines = { { id = "bartlett_1", key = true, text = "Daniel Bartlett, yes, across the ring. We sell much the same. He's a gloomy soul and he's certain every crate will be the last. I buy from him when I'm short and he buys from me, and each of us is sure the other overcharges." } },
      choices = {
        { text = "Do you?", next = "BACK", reply = "Of course. So does he. It comes out even." },
        { text = "I have another matter to ask about.", next = "BACK" },
      },
    },
    dye = {
      lines = { { id = "dye_1", text = "Is that why? I'd wondered. I thought it was only taste. Then I'll order the red and the yellow both, and you can tell your people the Undercity's doing its part to keep the spirits in good humour." } },
      choices = {
        { text = "Dey'll be pleased to hear it.", next = "BACK", reply = "Good. It's the first I've been told my stock mattered to anybody dead longer than I have." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "We're a busy people. I've the sales to prove it." } },
    advice = { { id = "tp_advice", text = "Buy the small things before you start the work. You'll never find them at midnight with glue on your hands." } },
    lordaeron = { { id = "tp_lordaeron", text = "I clerked for a chandler. Lists and crates. I've changed less than most." } },
    sylvanas = { { id = "tp_sylvanas", text = "The Royal Quarter orders very little from me. Whatever she needs, she already has." } },
    plague = { { id = "tp_plague", text = "I sell vials. What goes into them is nothing I'm told, and nothing I ask." } },
    _none = { { id = "tp_none", text = "That's not on my shelves, and I don't deal in what I can't count." } },
  },
}

---------------------------------------------------------------------------
-- Eleanor Rusk: general goods and drink in the Trade Quarter; sees to travellers and newly risen alike.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_rusk", id = TODO_NPC("Eleanor Rusk"), name = "Eleanor Rusk", title = "General Goods",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "motherly", "gossipy" }, values = { "community", "comfort" },
  notices = { "race", "purse" },
  impression = {
    first = "Eleanor Rusk sells general goods and drink in the Trade Quarter and fusses over travellers as though they had all forgotten their scarves. She has a soft spot for the newly risen, who come to her before they know what they need.",
    third = "{name} met Eleanor Rusk, the general goods vendor of the Undercity's Trade Quarter.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you, and you look well. Come in, come in, and have a drink before you go out again." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hello again, dear. Buy what you need, but I'll not be fussing over you today." },
    { id = "g_1", text = "Come in, pet, and let me look at you. You've not been eating, or whatever it is you do instead." },
    { id = "g_2", when = { race = { "Orc", "Troll", "Tauren" } }, text = "A living one, bless you, and you'll be parched after that lift. I've water that came down from Brill this morning and never went near the canal." },
    { id = "g_3", when = { metBefore = true }, text = "There you are again. I was only saying I hadn't seen you, though I forget to whom." },
  },

  notice = {
    { id = "n_1", cat = "purse", when = { money = { max = 3000 } },
      text = "You're down to your last coppers, pet, I can tell by how you look at the prices. Buy the bread and leave the rest. It keeps a week." },
    { id = "n_2", cat = "race", when = { race = "Scourge" },
      text = "You've the look of someone not long up. It gets easier. Buy a candle, even if you don't need the light. It helps to have something of your own." },
  },

  start = "hello",
  nodes = {
    d2_norman = {
      lines = {
        { id = "d2_norman_1", text = "He does, pet, every morning before the city's properly stirring, and he gives me the loaves the living would turn their noses up at. They're perfectly good, mind; he's only fussy because his inn has the orcs and tauren to feed." },
      },
      choices = {
        { text = "Do the dead even eat bread?", next = "d2_norman2" },
        { text = "Norman sounds a decent sort.", next = "BACK", reply = "Decent and fussy, which suits me, since his fussiness becomes my stock." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    d2_norman2 = {
      lines = {
        { id = "d2_norman2_1", text = "Some of us do, a nibble, for the comfort of it. The newly risen chew it for days, as if it'll remind them of something, and I always give them the softest end and don't charge them for the crust." },
      },
      choices = {
        { text = "That's a kind habit.", next = "BACK" },
        { text = "Let me ask you something else, Eleanor.", next = "BACK" },
      },
    },
    d2_care = {
      lines = {
        { id = "d2_care_1", text = "Oh, nobody needs to, pet, I've been minding myself since I was eleven. Though Ronald Burch brings me a pinch of something nice from his stall now and then, and Merill Pleasance stops by to tell me about the new companies, and that's company enough." },
      },
      choices = {
        { text = "You've good neighbours, then.", next = "d2_care2" },
        { text = "Everyone needs minding sometimes.", next = "d2_care2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    d2_care2 = {
      lines = {
        { id = "d2_care2_1", text = "I have, and that's more than I expected when I woke. There's a cold way of being dead, and most of this city chose it, but the Trade Quarter's a warm sort of place, in its way, so long as you don't look too closely at the green." },
      },
      choices = {
        { text = "I'll try not to look.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    d2_horde = {
      lines = {
        { id = "d2_horde_1", text = "Oh, all the time, pet, and they're lovely customers once they stop staring at my jaw. The orcs want waterskins and the trolls want rope, for reasons I don't ask about, and the tauren ask whether everything's safe for the living before they buy it." },
      },
      choices = {
        { text = "Is it safe?", next = "BACK", reply = "Everything on this stall is. I'd not sell anything to a warm stomach that I'd be ashamed of." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Eleanor Rusk. I sell the ordinary things, bread and water and candles and a bit of rope, to folk coming and going. It isn't grand, but nobody's ever left this city on an adventure without stopping at my counter first." },
        { id = "hello_2", when = { metBefore = true }, text = "Eleanor Rusk, pet, same as ever. I've fresh bread from Innkeeper Norman's oven and a new lot of candles, and you look as though you need both." },
      },
      again = {
        { id = "hello_a1", text = "Anything else, pet?" },
        { id = "hello_a2", text = "Sit a moment, dear. I love a chat." },
        { id = "hello_a3", text = "Yes, dear?" },
      },
      choices = {
        { text = "Help the newly risen, even if they can't pay yet.", next = "BACK", reply = "Bless you. They're so lost, poor things, and somebody ought to.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Charge the newly risen full price. They'll learn quickly enough.", next = "BACK", reply = "Shame on you. They don't know where they are, let alone what anything costs.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me what you have.", next = "BUSINESS" },
        { text = "You look after the newly risen.", next = "risen" },
        { text = "You must see everyone who passes through.", next = "travellers" },
        { text = "Why do the dead buy drink?", next = "drink" },
        { text = "A candle did help, when I first woke.", next = "candle", when = { race = "Scourge" } },
        { text = "Innkeeper Norman bakes your bread?", next = "d2_norman" },
        { text = "Who looks after you, Eleanor?", next = "d2_care" },
        { text = "Do the living Horde shop with you?", next = "d2_horde", when = { race = { "Orc", "Troll", "Tauren" } } },
        { text = "Take care, Eleanor.", next = "END" },
      },
    },
    risen = {
      lines = { { id = "risen_1", text = "Somebody must. They come down the lift from Deathknell with grave dirt still on them and no notion what they want. I sit them on that crate and give them a candle and tell them where the bank is. It's not much, but it's a start." } },
      choices = {
        { text = "What do they ask you?", next = "risen2" },
        { text = "That's kinder than this city's known for.", next = "BACK", reply = "Somebody sat me on a crate once. I'm only passing it along." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    risen2 = {
      lines = { { id = "risen2_1", text = "Whether it hurts. Whether their family's alive. Whether they'll be like this for good. I say no, I don't know, and yes, in that order. I don't soften the last one. It's kinder to know it at my counter than to work it out alone." } },
      choices = {
        { text = "Do they thank you for the truth?", next = "risen3" },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    risen3 = {
      big = true,
      lines = { { id = "risen3_1", text = "Some do, later. One girl screamed at me and threw the candle. She came back in a month and bought a dozen, and never mentioned it. The apothecaries say I coddle them, and that the Forsaken should harden at once. What do you think?" } },
      choices = {
        { text = "Go on coddling. They've had cruelty enough.", next = "BACK", reply = "Then I shall, pet, and the apothecaries can lump it.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "The apothecaries are right. This world is hard.", next = "BACK", reply = "It is. I only think a crate and a candle first does no harm.", fx = { align = { light = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    travellers = {
      lines = { { id = "travellers_1", text = "Every one. Orcs off the zeppelin wanting waterskins, deathguards bound for the Bulwark wanting rope, and adventurers wanting everything at once. I can tell where they're going by what they buy, and I always say \"come back and tell me about it.\" A few do." } },
      choices = {
        { text = "Who was the last to come back and tell you?", next = "travellers2" },
        { text = "I'll come back and tell you.", next = "BACK", reply = "See that you do, pet. I'll keep the crate free." },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    travellers2 = {
      lines = { { id = "travellers2_1", text = "A troll lad, a fortnight since, back from Hillsbrad with his arm in a sling and a story about a yeti that got longer every time he told it. He sat on that crate an hour. Jonathan Chambers came over from his bag stall to listen, and Jonathan never leaves his bags." } },
      choices = {
        { text = "A good story is worth an hour.", next = "BACK", reply = "It's worth more than the rope I sold him, and I told him so." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    drink = {
      lines = { { id = "drink_1", text = "For the weight of a cup in the hand, mostly, and to sit with a friend across it. Innkeeper Norman pours the proper stuff. I sell a rough ale and Tirisfal's own moonshine, and half my customers never finish the bottle, they only like to have opened one." } },
      choices = {
        { text = "A habit can be a comfort.", next = "BACK", reply = "That's all I sell, when you come down to it. Habits, by the loaf." },
        { text = "I have another matter to ask about.", next = "BACK" },
      },
    },
    candle = {
      lines = { { id = "candle_1", text = "Did it? Oh, I am glad. Who gave it you? No, never mind, it doesn't matter who. You see, that's all I mean by it. One small thing that's yours, in a place where nothing else is." } },
      choices = {
        { text = "I still have the stub of it.", next = "BACK", reply = "Bless you. Keep it. I've the first one I ever sold, too, never lit." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "Poor loves, the lot of us. We'll manage. People do." } },
    advice = { { id = "tp_advice", text = "Carry more water than you think, and a spare candle. I've never heard anyone complain of having too many of either." } },
    lordaeron = { { id = "tp_lordaeron", text = "I kept a little shop on the Brill road. Same goods, same talk. The customers were pinker." } },
    sylvanas = { { id = "tp_sylvanas", text = "She took us in when no one else would have had us. I'll not hear her spoken ill of at my counter." } },
    scourge = { { id = "tp_scourge", text = "Don't, pet. I've a niece among them, somewhere. I'd rather talk about bread." } },
    _none = { { id = "tp_none", text = "Haven't a notion, pet. Sit down a minute and tell me why you're asking." } },
  },
}

---------------------------------------------------------------------------
-- Thomas Mordan: Trade Quarter reagent vendor; handles everything with tongs.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_mordan", id = TODO_NPC("Thomas Mordan"), name = "Thomas Mordan", title = "Reagents",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "laconic", "superstitious" }, values = { "caution", "knowledge" },
  notices = { "class", "race" },
  impression = {
    first = "Thomas Mordan sells reagents in the Trade Quarter and handles most of them with a pair of tongs. He says little, watches what each caster buys, and seems to have firm private views on which spells ought to be left alone.",
    third = "{name} met Thomas Mordan, the reagent vendor of the Undercity's Trade Quarter.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you. Tongs are ready, and I've set aside the reagents you'll want, and none that you shouldn't." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I've seen what you buy. Take it, and use it sparingly." },
    { id = "g_1", text = "Afternoon. Tell me what you cast and I'll tell you what you need, and I'd ask you not to open anything at the counter." },
    { id = "g_2", when = { class = { "MAGE", "WARLOCK", "PRIEST", "SHAMAN", "DRUID" } }, text = "A caster. I'd know it by the smell of your pouch, which is rune dust and something singed." },
    { id = "g_3", when = { metBefore = true }, text = "Still in one piece, I notice, so you measured properly. Welcome back." },
  },

  notice = {
    { id = "n_1", cat = "class", when = { class = "WARLOCK" },
      text = "Soul shards, in the left bag. I can hear them. I don't sell those and I don't touch them, and I'll thank you to keep them off the counter." },
    { id = "n_2", cat = "class", when = { class = "SHAMAN" },
      text = "Ankhs, you'll be wanting. I sell more of them to your kind each month, and I've never asked what it's like to use one." },
    { id = "n_3", cat = "race", when = { race = "Tauren" },
      text = "A tauren. Your druids buy seeds and maple and thank me for them. It's the only time anyone thanks me for a reagent." },
  },

  start = "hello",
  nodes = {
    x3_hannah = {
      lines = {
        { id = "x3_hannah_1", text = "I did, and the same week a crate of my candles went up, and I've not laughed at anything of hers since. She has the Magic Quarter's custom and I have the travellers', and we keep to our own, but I'll admit I buy my salt from the same man she does, on the same day of the week." },
      },
      choices = {
        { text = "Do you and Hannah ever talk?", next = "x3_hannah2" },
        { text = "A respectful distance, then. Something else.", next = "BACK" },
      },
    },
    x3_hannah2 = {
      lines = {
        { id = "x3_hannah2_1", text = "When a shipment's late we compare notes, and when a warlock's been rude to one of us, we warn the other. She calls it friendship and I call it trade, and I let her call it what she likes, since she's usually right about luck and I'm usually right about warlocks." },
      },
      choices = {
        { text = "Sounds like friendship to me. Something else.", next = "BACK" },
        { text = "I'll not open anything. Farewell, Thomas.", next = "END" },
      },
    },
    x3_burn = {
      lines = {
        { id = "x3_burn_1", text = "That depends what you burn, so tell me plainly, and I'll tell you what you are. Runes, candles, ankhs, or nothing at all?" },
      },
      choices = {
        { text = "Runes. I'd rather open a portal than walk.", next = "BACK", when = { class = "MAGE" }, reply = "A rune to cross a street, I'd wager. I'll sell you twenty, and judge you for every one." },
        { text = "Candles, for my prayers.", next = "BACK", when = { class = "PRIEST" }, reply = "A priest of the Forgotten Shadow, or the other sort? Never mind. Candles are honest stock, and so is whoever lights them." },
        { text = "Soul shards, mostly, which you don't sell.", next = "BACK", when = { class = "WARLOCK" }, reply = "No, I don't, and I'll not start. I'll sell you chalk, and you can find your souls somewhere else." },
        { text = "Nothing. I fight with steel.", next = "BACK", reply = "My favourite sort of customer, the one who only comes in out of the rain. Stay as long as you like.", fx = { trait = { practical = 1 } } },
        { text = "What does it matter what I burn?", next = "x3_burn2" },
      },
    },
    x3_burn2 = {
      lines = {
        { id = "x3_burn2_1", text = "Silver for a rune, patience for a candle, and the other things in a coin that doesn't come out of any purse. What a caster burns is the price they've agreed to pay, and I like to know who's paying what before I take their coin." },
      },
      choices = {
        { text = "Fair enough. Something else.", next = "BACK" },
        { text = "I'll not open anything. Farewell.", next = "END" },
      },
    },
    w3_luck = {
      lines = {
        { id = "w3_luck_1", text = "I touch the counter twice every time, and I'd thank you not to make light of it. I never sell the last candle of a box, I step over the canal grate with my left foot, and I don't say the Lich King's name aloud, because I said it once in the old days and the very next week the plague came to my street." },
      },
      choices = {
        { text = "You think saying the name brought the plague?", next = "w3_name" },
        { text = "Trolls would call that respecting the spirits.", next = "BACK", when = { race = "Troll" }, reply = "Would they? Then trolls have sense. Not many down here would agree with you." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w3_name = {
      lines = {
        { id = "w3_name_1", text = "I died and got up again, and after that I'll not rule out anything. If knocking on a counter does nothing, it costs me nothing, and if it does something, I've knocked." },
      },
      choices = {
        { text = "That's sound reasoning, Mordan. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Thomas Mordan. I sell reagents. Powders, runes, candles, feathers, a few things in jars. Hannah Akeley has the Magic Quarter's trade and I have the travellers', and I've never had a complaint that lived to be made." },
        { id = "hello_2", when = { metBefore = true }, text = "Mordan. The stock's the same, and the tongs are the same. What do you need?" },
      },
      again = {
        { id = "hello_a1", text = "Something else? Mind the jars on your way past." },
        { id = "hello_a2", text = "I'll keep the lid on while you ask." },
        { id = "hello_a3", text = "Well?" },
      },
      choices = {
        { text = "Some spells are better left unlearned, whatever they'd win you.", next = "BACK", reply = "Yes. I've watched what some reagents do. I'd not sell them all.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Learn any spell you can. Power is never wasted.", next = "BACK", reply = "Power is often wasted, on the dead. I've buried the evidence myself.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your reagents.", next = "BUSINESS" },
        { text = "You handle everything with tongs.", next = "tongs" },
        { text = "Who buys the most from you?", next = "buyers" },
        { text = "What's in the jars?", next = "jars" },
        { text = "I can tell you what the ankh is like.", next = "ankh", when = { class = "SHAMAN" } },
        { text = "Have you any little rituals for luck, Mordan?", next = "w3_luck" },
        { text = "Hannah Akeley says you laughed at her horseshoe once.", next = "x3_hannah" },
        { text = "What would you sell someone like me?", next = "x3_burn" },
        { text = "I'll not open anything. Farewell.", next = "END" },
      },
    },
    tongs = {
      lines = { { id = "tongs_1", text = "See the stain on the third flagstone? That's my predecessor at this stall, who used his fingers. A reagent's a thing that wants to become something else, and it's not particular about whose hand it starts with." } },
      choices = {
        { text = "You're joking.", next = "tongs2" },
        { text = "That's a sensible habit, then.", next = "tongs2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    tongs2 = {
      lines = { { id = "tongs2_1", text = "I don't joke about stock. He was grinding arcane powder with a damp thumb. I was his boy, and I was standing where you are. I swept up, and I bought tongs with my first wages, and here I still am." } },
      choices = {
        { text = "Caution has kept you whole.", next = "BACK", reply = "Whole's a strong word, in this city. It's kept me in one heap.", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "You can't live your whole life afraid of powder.", next = "BACK", reply = "I've managed two lives at it so far." },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    buyers = {
      lines = { { id = "buyers_1", text = "Mages, for the portals. They burn a rune every time they can't be troubled to walk. After them the priests, for candles. Warlocks buy least, since their craft runs on things I don't stock and wouldn't." } },
      choices = {
        { text = "You disapprove of the warlocks.", next = "buyers2" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    buyers2 = {
      big = true,
      lines = { { id = "buyers2_1", text = "I disapprove of anything that pays in souls. A rune's a rune. You buy it, you burn it, it's gone, and nobody was in it. That other trade is another kind of bookkeeping, and the debts come due. That's only my view. You'll have your own." } },
      choices = {
        { text = "You're right. Some powers cost too much.", next = "BACK", reply = "That's the whole of what I know, and it took a flagstone to teach me.", fx = { align = { light = 1 } } },
        { text = "Power is power. The squeamish stay weak.", next = "BACK", reply = "Could be. The squeamish also stay off the floor.", fx = { align = { light = -1 } } },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    jars = {
      lines = { { id = "jars_1", text = "Nothing alive, whatever you've heard. Fish oil. Ash from a lightning-struck oak. Grave dust, which I'll admit is easy to come by here. And one jar I was sold as dragon's breath, which I've never opened and never shall." } },
      choices = {
        { text = "What's the point of keeping it, if you'll never open it?", next = "jars2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    jars2 = {
      lines = { { id = "jars2_1", text = "Suppose it's truly what he said; then opening it is the last thing I do. Suppose it isn't; then I paid forty silver for air. As long as the lid's on, I've neither been robbed nor burned, and I find I can live with not knowing." } },
      choices = {
        { text = "That's one way to be at peace.", next = "BACK", reply = "It's the only one I've found that works." },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    ankh = {
      lines = { { id = "ankh_1", text = "Ask it, then, whatever it is. I've wondered for a year." } },
      choices = {
        { text = "Like waking from a fall you thought had killed you.", next = "ankh2" },
        { text = "Like being called back by name.", next = "ankh2" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    ankh2 = {
      lines = { { id = "ankh2_1", text = "Hm. I've had something like that, once, in a churchyard, with nobody asking my leave. I'm glad yours comes with a choice in it. That'll be why your sort thank the spirits, and mine doesn't thank anyone." } },
      choices = {
        { text = "The spirits ask before they give.", next = "BACK", reply = "Better suppliers than I ever had, then." },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "We were all somebody's reagent, once. I try not to hold it against the trade." } },
    advice = { { id = "tp_advice", text = "Measure with a spoon and never with your fingers, and keep your powders dry. I'll say it till I'm dust." } },
    lordaeron = { { id = "tp_lordaeron", text = "I was a shop boy on the chandlers' row. I remember the sweeping better than the city." } },
    dalaran = { { id = "tp_dalaran", text = "They wrote the book on reagents. I've a copy with half the warnings underlined, and I underlined the other half." } },
    sylvanas = { { id = "tp_sylvanas", text = "She needs no reagents that I know of. That sort of power worries me more than the sort I sell." } },
    _none = { { id = "tp_none", text = "Don't know. Don't much want to, if it's the kind of thing I think it is." } },
  },
}

---------------------------------------------------------------------------
-- Daniel Bartlett: the gloomy trade supplier of the Trade Quarter; certain every shipment will be the last.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_dbartlett", id = TODO_NPC("Daniel Bartlett"), name = "Daniel Bartlett", title = "Trade Supplies",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "gloomy", "dependable" }, values = { "thrift", "endurance" },
  notices = { "profession", "purse" },
  impression = {
    first = "Daniel Bartlett sells trade supplies in the Trade Quarter and expects the worst of every shipment, road and customer. Nothing he predicts ever quite happens, and his shelves are the best stocked in the ring because of it.",
    third = "{name} met Daniel Bartlett, a trade supplies vendor in the Undercity's Trade Quarter.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you came back. I'd assumed you'd been eaten. Glad to be wrong again, as usual." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I knew you'd be back, and I knew I wouldn't be pleased." },
    { id = "g_1", text = "Buy it now if you want it, because I doubt there'll be another crate before winter." },
    { id = "g_2", when = { profession = { "Mining", "Blacksmithing", "Engineering" } }, text = "You'll be wanting coal, or flux. I've both, for the moment. I'd not count on next week." },
    { id = "g_3", when = { metBefore = true }, text = "Still walking, then. I'm surprised, with the roads as they are." },
  },

  notice = {
    { id = "n_1", cat = "profession", when = { profession = "Tailoring" },
      text = "A tailor. Thread's dear and it'll be dearer. I've forty spools left and no promise of forty more." },
    { id = "n_2", cat = "purse", when = { money = { min = 500000 } },
      text = "You've coin. Spend it on stock while there's stock to be had. Coin's no use to anyone once the zeppelins stop." },
  },

  start = "hello",
  nodes = {
    d2_hobb = {
      lines = {
        { id = "d2_hobb_1", text = "He drives the flour cart from Tarren Mill and the coal cart from the Sepulcher, and he's been ambushed four times and lost a wheel to a worgen once. He arrives, every time, swearing he'll never do it again, and goes out the next morning." },
      },
      choices = {
        { text = "What keeps him going?", next = "d2_hobb2" },
        { text = "A man after your own heart.", next = "BACK", reply = "He is, and he'd deny it, and I'd deny it, and we'd both be lying." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d2_hobb2 = {
      lines = {
        { id = "d2_hobb2_1", text = "He says it's because nobody else would, and I believe him. I tell him every time that the road will kill him, and he tells me every time that it already has, and we both find that funnier than we ought to." },
      },
      choices = {
        { text = "Gallows humour suits you.", next = "BACK", reply = "It's the only humour that keeps down here. The other sort spoils." },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    d2_worstcase = {
      lines = {
        { id = "d2_worstcase_1", text = "The Bulwark falls, the Scourge come down the road, and the zeppelin stops running all in the same week. I've a plan for each, and a plan for all three at once, and it begins with the cistern and ends with a very long wait." },
      },
      choices = {
        { text = "And if that fails?", next = "d2_worstcase2" },
        { text = "That's grim planning.", next = "BACK", reply = "Grim planning is the only kind that's ever kept anyone fed." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_worstcase2 = {
      lines = {
        { id = "d2_worstcase2_1", text = "Then nothing I've stored will matter, and I'll at least have been right. Felicia says that's no comfort, and she's correct, but it's the comfort I've got." },
      },
      choices = {
        { text = "Being right is cold comfort.", next = "BACK" },
        { text = "Let's speak of something else, Daniel.", next = "BACK" },
      },
    },
    d2_eng = {
      lines = {
        { id = "d2_eng_1", text = "Faster than they plan for, which is why I keep a crate of bronze tubes and blasting powder set by for the day Elizabeth Van Talen runs out. She always does, and she always looks surprised, and I always have it." },
      },
      choices = {
        { text = "Then show me what you've got.", next = "BUSINESS" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Daniel Bartlett. I sell trade supplies, thread and flux and coal and vials. I keep three months' stock behind the stall, because the zeppelin's bound to fail, or the road to Tarren Mill will close, or both." },
        { id = "hello_2", when = { metBefore = true }, text = "Bartlett. Still open, as you see. I didn't expect to be, after that storm at the tower, but the crate came through." },
      },
      again = {
        { id = "hello_a1", text = "Something else? Best be quick, in case." },
        { id = "hello_a2", text = "Nothing's gone wrong yet today." },
        { id = "hello_a3", text = "Yes?" },
      },
      choices = {
        { text = "Keep your shelves stocked for everyone, even in hard times.", next = "BACK", reply = "I plan for the worst. Hard times are when a smith needs flux most.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Hoard the stock in hard times, and sell it dear later.", next = "BACK", reply = "And then the Scarlets burn the road and you've hoarded for nothing.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me what's left.", next = "BUSINESS" },
        { text = "You expect the worst of everything.", next = "worst" },
        { text = "Three months of stock is a great deal.", next = "stock" },
        { text = "Felicia Doan says you both overcharge.", next = "doan", when = { heardLine = "uc_doan.bartlett_1" } },
        { text = "What's the news of the roads?", next = "roads" },
        { text = "Tell me about Hobb the carter.", next = "d2_hobb" },
        { text = "What's the worst thing that could happen, in your view?", next = "d2_worstcase" },
        { text = "Engineers burn through supplies fast.", next = "d2_eng", when = { profession = "Engineering" } },
        { text = "I'll buy before the sky falls.", next = "END" },
      },
    },
    worst = {
      lines = { { id = "worst_1", text = "I've grounds. I expected a good harvest the year of the plague, and I'd laid in nothing. I watched my neighbours starve behind their doors with coin in their fists. Since then I expect the worst, and I'm stocked for it, and I've not been caught out again." } },
      choices = {
        { text = "Does it never turn out better than you feared?", next = "worst2" },
        { text = "That's a hard way to have learned it.", next = "BACK", reply = "It's the only way anyone learns it, I think." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    worst2 = {
      big = true,
      lines = { { id = "worst2_1", text = "Every time, so far. The zeppelin always comes. The road always opens. Felicia says that proves I'm wrong. I say it only proves it hasn't happened yet. Which of us would you sooner be standing beside when it does?" } },
      choices = {
        { text = "You. Readiness is never wasted.", next = "BACK", reply = "You're the first to say so, and I expect you'll be the last.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Her. Dread is no way to spend eternity.", next = "BACK", reply = "Perhaps not. But I've eternity's worth of thread, and she hasn't.", fx = { align = { order = -1 } } },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    stock = {
      lines = { { id = "stock_1", text = "It's the least I'm easy with. Coal stacked to the roof, flux in sealed tins, vials packed in straw. When the Trade Quarter ran short of thread last winter, I was the only stall selling. I sold at the usual price, too. I'm gloomy, but I'm no vulture." } },
      choices = {
        { text = "Where do you keep it all?", next = "stock2" },
        { text = "That was decently done.", next = "BACK", reply = "It was only sense. A town remembers who gouged it." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    stock2 = {
      lines = { { id = "stock2_1", text = "In an old cistern behind the bank, dry as a bone since the pumps were mended. William Montague lets me have it for a small rent and looks in once a month to count the coal, since he can't see a full room without wanting to tally it. I don't mind. Two counts are safer than one." } },
      choices = {
        { text = "You and the bankers think alike.", next = "BACK", reply = "We do. They're the only cheerful company I can stand." },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    doan = {
      lines = { { id = "doan_1", text = "She would. She buys my flux at a fair price and marks it up a copper for the walk. I mark up her dye a copper for the same. We've been robbing each other evenly for a year, and I'd miss it if she stopped." } },
      choices = {
        { text = "That's nearly friendship.", next = "BACK", reply = "Don't say so where she can hear. She'd raise the price." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    roads = {
      lines = { { id = "roads_1", text = "Bad, and worsening. The Bulwark holds, for now. The Scarlets are thick as flies north of Brill. The Silverpine road has those wolf-men on it, and the Tarren Mill carts go under guard or not at all." } },
      choices = {
        { text = "Yet the carts still come through.", next = "roads2" },
        { text = "I have another matter to ask about.", next = "BACK" },
      },
    },
    roads2 = {
      lines = { { id = "roads2_1", text = "I'll grant you that. There's a carter named Hobb who's brought my flour through four ambushes and complains only about the mud. I pay him double and tell him each trip will be his last. He says I'm the most cheerful man on his route." } },
      choices = {
        { text = "He has the measure of you.", next = "BACK", reply = "He has. I've stocked a spare wheel for him, in case." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "We've had the worst happen already. You'd think it would make us easier in our minds. It hasn't made me so." } },
    advice = { { id = "tp_advice", text = "Buy before you need it, and store it dry. Shortage never sends word ahead." } },
    lordaeron = { { id = "tp_lordaeron", text = "A full granary and an empty town. I'll say no more about it." } },
    scourge = { { id = "tp_scourge", text = "They'll come at the Bulwark in earnest one day. I've lamp oil laid in for the siege." } },
    sylvanas = { { id = "tp_sylvanas", text = "She plans for the worst as I do. It's the chief reason I sleep, in the manner of speaking." } },
    _none = { { id = "tp_none", text = "No idea. I expect it's bad news, whatever it is." } },
  },
}

---------------------------------------------------------------------------
-- Merill Pleasance: sells guild tabards beside the guild master; loves every company's colours.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_pleasance", id = TODO_NPC("Merill Pleasance"), name = "Merill Pleasance", title = "Tabard Vendor",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "sunny", "sentimental" }, values = { "belonging", "beauty" },
  notices = { "race", "class" },
  impression = {
    first = "Merill Pleasance sells tabards in the Trade Quarter, beside the guild master, and she is unreasonably cheerful for the Undercity. She remembers every company's colours and takes each new banner as a small personal triumph.",
    third = "{name} met Merill Pleasance, the tabard vendor of the Undercity's Trade Quarter.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, you're back! How is your company? I still have your colours on my wall, you know." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back with your colours? I'll sew them if I must, but I can't promise I'll smile about it." },
    { id = "g_1", text = "Hello, hello! Are you founding a company, or joining one, or only admiring the colours?" },
    { id = "g_2", when = { guild = true }, text = "Oh, you're in a company already! Turn round and let me see how the tabard's sitting on you." },
    { id = "g_3", when = { metBefore = true }, text = "Oh, hello again! Have you settled on your colours? I've been thinking about it for you." },
  },

  notice = {
    { id = "n_1", cat = "race", when = { race = "Orc" },
      text = "Red and black, I expect, for an orc. It's always red and black. I'd so love to sell one of you a green, only once." },
    { id = "n_2", cat = "class", when = { class = { "PRIEST", "MAGE" } },
      text = "You'd carry a pale colour well, over those robes. Silver on grey. I'm only saying." },
  },

  start = "hello",
  nodes = {
    d2_popular = {
      lines = {
        { id = "d2_popular_1", text = "Black, I'm afraid, because the Deathguard think it looks stern, and green, because the apothecaries think it looks clever. I keep trying to sell a nice deep blue, and nobody will have it, because they say it looks like Lordaeron." },
      },
      choices = {
        { text = "Does it?", next = "d2_popular2" },
        { text = "Blue might be a hard sell, here.", next = "BACK", reply = "Hard as stone, and I keep trying anyway, because it's lovely." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    d2_popular2 = {
      lines = {
        { id = "d2_popular2_1", text = "Exactly like a drowned sky, and that's why I like it! But I understand, I suppose. The old blue and gold belongs to a kingdom that betrayed us, and the Forsaken would rather wear the colour of their own graves than that." },
      },
      choices = {
        { text = "Keep the blue anyway.", next = "BACK", reply = "I will, in a drawer. One day someone will want it, I'm sure." },
        { text = "Let me ask you something else, Merill.", next = "BACK" },
      },
    },
    d2_return = {
      lines = {
        { id = "d2_return_1", text = "All the time! A tabard gets torn or burned or bloodied, and the company comes in with a list of new members and wants matching ones. I love those visits, because it means the company's still going and growing." },
      },
      choices = {
        { text = "And when the list gets shorter?", next = "d2_return2" },
        { text = "You enjoy this work.", next = "BACK", reply = "I do, mostly, on the days the lists grow longer." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d2_return2 = {
      lines = {
        { id = "d2_return2_1", text = "Then I make fewer, and I don't say anything, and I stitch the device a little more carefully on each one. Mr. Drakul thinks I'm sentimental, but he signs the charters, and I sew the cloth, and we each mourn in our own way." },
      },
      choices = {
        { text = "A good way to mourn.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    d2_troll = {
      lines = {
        { id = "d2_troll_1", text = "Oh, would you let me? Red and black, with a tusked skull in bone-white, I think, or would that be too much? The trolls I've met never seem to think anything is too much, which I find very refreshing." },
      },
      choices = {
        { text = "Not too much at all.", next = "BACK", reply = "Wonderful, I'll sketch it tonight. Come back and tell me if I've done it justice." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Merill Pleasance! I sell tabards, plain ones ready for a company's device. Mr. Drakul there does the charters and the signing, and then they come one step to the left and I dress them. It's the nicest part of anybody's day." },
        { id = "hello_2", when = { guild = true }, text = "Merill Pleasance. You've your colours already, so I can only offer you a spare, and tell you that yours is one of my favourites. I say that to everybody, and it's always true." },
      },
      again = {
        { id = "hello_a1", text = "I've all the time there is, so don't rush off!" },
        { id = "hello_a2", text = "Do go on." },
        { id = "hello_a3", text = "Yes?" },
      },
      choices = {
        { text = "A tabard should be worn with pride in the company it names.", next = "BACK", reply = "Yes! Oh, yes. That's the whole joy of it, really.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Wear any colours that get you through the gate.", next = "BACK", reply = "No colours at all, then. That's the saddest thing I know.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your tabards.", next = "BUSINESS" },
        { text = "Do you remember every company's colours?", next = "colours" },
        { text = "You're very cheerful, for the Undercity.", next = "cheer" },
        { text = "How do you get on with the guild master?", next = "drakul" },
        { text = "An orc in green? Can you picture it?", next = "green", when = { race = "Orc" } },
        { text = "What's the most popular colour this year?", next = "d2_popular" },
        { text = "Do any companies ever come back for new tabards?", next = "d2_return" },
        { text = "Make me something in Darkspear colours.", next = "d2_troll", when = { race = "Troll" } },
        { text = "Thank you, Merill.", next = "END" },
      },
    },
    colours = {
      lines = { { id = "colours_1", text = "Every one. There's a company of deathguards who took black with a white hand. Four tailors' apprentices who chose violet and call themselves the Seamless. And a pack of orcs with a red axe on black, naturally. I keep a strip of each pinned in a book." } },
      choices = {
        { text = "What becomes of the book when a company ends?", next = "colours2" },
        { text = "That's a great many strips of cloth.", next = "BACK", reply = "A great many, and I couldn't part with a single one." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    colours2 = {
      lines = { { id = "colours2_1", text = "I leave the strip in. Some of the companies are only one name now, or none. I've a page for a band called the Lanterns, six of them, who went into the Plaguelands in yellow and gold. Nobody's come for a spare in a year. I still think it was a lovely yellow." } },
      choices = {
        { text = "You keep them so they're not forgotten.", next = "colours3" },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    colours3 = {
      big = true,
      lines = { { id = "colours3_1", text = "I suppose I do. Mr. Drakul strikes them from the register when the last name's gone, because that's the rule. I've asked him to leave the Lanterns in a bit longer. He says a register must be true. Do you think he ought to bend it?" } },
      choices = {
        { text = "Yes. Leave them their page a while.", next = "BACK", reply = "Exactly! I'll tell him a customer agreed.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "No. A register must record what is.", next = "BACK", reply = "Oh. Well, I've still my own book, and nobody strikes anything out of that.", fx = { align = { order = 1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    cheer = {
      lines = { { id = "cheer_1", text = "Somebody ought to be! I sold ribbons at fairs when I was alive, and I was cheerful then, and I didn't see why dying should change a person's nature. The apothecaries find me trying. I find them a bit grey." } },
      choices = {
        { text = "Is it truly never an effort?", next = "cheer2" },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    cheer2 = {
      lines = { { id = "cheer2_1", text = "Some mornings. I wake, so to speak, and there's the green light and the smell, and I think, oh, Merill. Then somebody comes along to found a company, all nervous and proud, and wants to know if blue goes with bone. And it does, you know. It really does." } },
      choices = {
        { text = "The city's better for you.", next = "BACK", reply = "What a nice thing to say! I'll pin that in the book as well." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    drakul = {
      lines = { { id = "drakul_1", text = "He's a dear, in a dusty sort of way. Very exact. He once sent a company back three times because the ninth signature was smudged. But he remembers every founding day, and I've caught him standing at the back when they first put the tabards on." } },
      choices = {
        { text = "He's softer than he looks.", next = "BACK", reply = "Don't tell him I told you. He thinks nobody's noticed." },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    green = {
      lines = { { id = "green_1", text = "Picture it: a dark forest green with a bronze device, against that skin, like something out of an old tale! But no, it's the axe and the red, every time. I've a green set by, just in case one of you is ever brave." } },
      choices = {
        { text = "Red is for blood and black for the old shame.", next = "BACK", reply = "Oh! I never knew it meant something. Then I'll not tease again. It's a fine red." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "We've lost our families, most of us. A company's the next best thing, and I've the cloth for it." } },
    advice = { { id = "tp_advice", text = "Choose colours you'll like in ten years. I've seen such regret over orange." } },
    lordaeron = { { id = "tp_lordaeron", text = "The midsummer fair at Brill! Ribbons on every pole. I can still smell the cider, almost." } },
    sylvanas = { { id = "tp_sylvanas", text = "Her banner's the loveliest thing in the city. That purple. I'd give anything to know the dye." } },
    scarlet_crusade = { { id = "tp_scarlet_crusade", text = "They've only the one tabard, and they all wear it, and none of them looks pleased about it." } },
    _none = { { id = "tp_none", text = "I've no idea! But it sounds interesting. Do tell me if you find out." } },
  },
}

---------------------------------------------------------------------------
-- Benijah Fenner: War Quarter weapon merchant; an old sergeant who sells what he'd carry himself.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_bfenner", id = TODO_NPC("Benijah Fenner"), name = "Benijah Fenner", title = "Weapon Merchant",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "hearty", "blunt" }, values = { "strength", "loyalty" },
  notices = { "class", "race" },
  impression = {
    first = "Benijah Fenner sells weapons in the War Quarter with a sergeant's voice and a sergeant's opinions. He was a soldier of Lordaeron, and he sells only what he would have been content to carry on a march.",
    third = "{name} met Benijah Fenner, a weapon merchant in the Undercity's War Quarter.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, a proper soldier. Fall in, and I'll show you a blade I'd have carried myself on any march." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Stand to, and buy what you need. I've no time for loiterers." },
    { id = "g_1", text = "Step up, recruit, and let's see what you're swinging." },
    { id = "g_2", when = { class = "WARRIOR" }, text = "A proper soldier, at last. Put that on the counter and let me feel the weight. Aye, that'll do, though I'd shorten the grip." },
    { id = "g_3", when = { metBefore = true }, text = "Back from the field, are you? Good. Report." },
  },

  notice = {
    { id = "n_1", cat = "class", when = { class = "WARRIOR" },
      text = "You carry your shield high and your sword low. Somebody drilled that into you, and I'd like to shake their hand, if they've still got one." },
    { id = "n_2", cat = "race", when = { race = "Orc" },
      text = "An orc. I fought your fathers at the gates of the capital, in the Second War. They hit like falling masonry, and I'm glad to have you on this side of the wall." },
  },

  start = "hello",
  nodes = {
    d2_best = {
      lines = {
        { id = "d2_best_1", text = "That halberd at the end, which I'd have given my left arm for in the old days. It's a long reach and a heavy head, and a deathguard who knows how to plant it can hold a door against three ghouls, which I've seen done." },
      },
      choices = {
        { text = "Who held the door?", next = "d2_best2" },
        { text = "Three ghouls is a tall order.", next = "d2_best2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_best2 = {
      lines = {
        { id = "d2_best2_1", text = "A young corporal at the Bulwark, last spring, who'd never held a halberd until the week before. He came back to tell me himself, and he bought another, because the first was stuck in a ghoul." },
      },
      choices = {
        { text = "That's a good story.", next = "BACK", reply = "It's the only kind I care to tell, so I tell it often." },
        { text = "Let me ask you something else, sergeant.", next = "BACK" },
      },
    },
    d2_drill = {
      lines = {
        { id = "d2_drill_1", text = "Not officially, since Archibald's the weapon master and he doesn't like his pupils being shouted at by somebody else. But a recruit who stops at my stall gets a word on his grip whether he wants it or not, and most of them want it." },
      },
      choices = {
        { text = "And the ones who don't?", next = "d2_drill2" },
        { text = "Old habits, sergeant.", next = "BACK", reply = "Old habits are the only ones that came through the grave with me." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    d2_drill2 = {
      lines = {
        { id = "d2_drill2_1", text = "Get the word twice, louder. I've not had a recruit yet who didn't hold his sword better after, and I've had a few come back to thank me from the Sepulcher and Tarren Mill." },
      },
      choices = {
        { text = "Then keep shouting.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_pole = {
      lines = {
        { id = "d2_pole_1", text = "Now you're talking sense. A polearm keeps the Scourge at arm's length and then some, and the Scourge are best kept as far off as you can manage. Look at the halberd and the glaive, and leave the pretty ones to Eliot's customers." },
      },
      choices = {
        { text = "Show me, then.", next = "BUSINESS" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Benijah Fenner, late a sergeant of the king's foot. I sell swords, axes and polearms, and every one of them is something I'd have carried on a twenty-mile march. If it's pretty, it's by accident." },
        { id = "hello_2", when = { metBefore = true }, text = "Fenner. Still here, still selling steel to anyone who'll point it at the Scourge. What do you need?" },
      },
      again = {
        { id = "hello_a1", text = "Something more, recruit?" },
        { id = "hello_a2", text = "Speak up, soldier. I don't hear mumbling." },
        { id = "hello_a3", text = "Well? Out with it." },
      },
      choices = {
        { text = "A soldier carries only the gear he'd trust his life with.", next = "BACK", reply = "Right. I sell nothing I wouldn't have carried on the march to Stratholme.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Carry whatever's cheapest. Swords are swords, after all.", next = "BACK", reply = "Swords are swords until one snaps on a ghoul's skull. Don't be daft.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your weapons.", next = "BUSINESS" },
        { text = "You were a sergeant of Lordaeron?", next = "soldier" },
        { text = "Three weapon merchants on one ring.", next = "ring" },
        { text = "Have you kin in the city?", next = "lucian" },
        { text = "We hit hard, and you held the gate.", next = "war", when = { race = "Orc" } },
        { text = "What's the best weapon on your rack?", next = "d2_best" },
        { text = "Do you still drill anyone?", next = "d2_drill" },
        { text = "I could use a polearm, sergeant.", next = "d2_pole", when = { class = { "WARRIOR", "PALADIN", "HUNTER" } } },
        { text = "Dismissed, sergeant. Farewell.", next = "END" },
      },
    },
    soldier = {
      lines = { { id = "soldier_1", text = "Thirty-one years. I carried a pike against the Horde, and then drilled farm boys for a peace that lasted about as long as a pair of boots. When the plague came they gave me a company of militia and told me to hold the Brill road." } },
      choices = {
        { text = "Did you hold it?", next = "soldier2" },
        { text = "Militia against the Scourge is no fair fight.", next = "BACK", reply = "None of it was fair, and the boys knew it, and they stood anyway." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    soldier2 = {
      big = true,
      lines = { { id = "soldier2_1", text = "For a day and a night. Then the dead we'd lost that morning stood up behind us, in our own colours. I gave the order to fall back. Some say a sergeant holds till he drops. I've wondered about it since, with plenty of time for wondering. What's your judgement?" } },
      choices = {
        { text = "You saved who could be saved. That's command.", next = "BACK", reply = "I told the lads who lived the same. It's good to hear it from outside.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "A soldier holds his ground.", next = "BACK", reply = "Aye, and I drilled that into recruits for years. It was a different thing, standing on it.", fx = { align = { order = 1 } } },
        { text = "I have another matter to ask about.", next = "BACK" },
      },
    },
    ring = {
      lines = { { id = "ring_1", text = "Fenner, Eliot and Hartwell, aye. Francis Eliot sells to officers, the sort who want a hilt that matches their gloves. Geoffrey Hartwell sells whatever's odd, and can talk for an hour about a foreign axe. I sell to the ranks. There's custom enough for all." } },
      choices = {
        { text = "And Archibald, the weapon master?", next = "ring2" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    ring2 = {
      lines = { { id = "ring2_1", text = "Archibald teaches them which end to hold, and sends them to me for something to hold. He's a hard teacher and a fair one. I've seen him put a student on the floor nine times and help them up nine times, and that's the right count." } },
      choices = {
        { text = "It sounds like a proper garrison.", next = "BACK", reply = "It's the nearest I'll get to one again, and I'm content." },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    lucian = {
      lines = { { id = "lucian_1", text = "A nephew, Lucian, down in the Rogues' Quarter with the knife-and-shadow lot. He's a good lad, but he went quiet after he rose, and took up with Mennet Carkad's people. I'd rather he'd carried a pike, where I could see who he was fighting." } },
      choices = {
        { text = "The Deathstalkers serve the Dark Lady too.", next = "lucian2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    lucian2 = {
      lines = { { id = "lucian2_1", text = "So he tells me. I don't doubt it. Only, a soldier knows his enemy's face, and Lucian isn't always told whose throat it is. He comes by on feast days and we don't speak of work. I've a sword put aside for him, if he ever wants an honest trade." } },
      choices = {
        { text = "Keep it oiled. He may yet ask.", next = "BACK", reply = "Every week, recruit. Every week." },
        { text = "I have another matter to ask about.", next = "BACK" },
      },
    },
    war = {
      lines = { { id = "war_1", text = "You did, and we did, and here we both stand in a sewer on the same side. I'd not have believed it. Your Warchief's the reason, I'm told. I've never met him, but any commander who gets orcs and dead men to share a wall has my salute." } },
      choices = {
        { text = "Old enemies make strong allies.", next = "BACK", reply = "They know each other's measure, at least. Lok'tar, isn't it? I've been practising." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "We're the last regiment of Lordaeron, whether the living like it or not. I mean to see we're armed like one." } },
    advice = { { id = "tp_advice", text = "Clean your weapon before you clean yourself. I've had it shouted at me and I've shouted it at others." } },
    lordaeron = { { id = "tp_lordaeron", text = "A good kingdom and a good army, betrayed from the top. I'll say no more than that in front of the young ones." } },
    scourge = { { id = "tp_scourge", text = "They've our dead in their ranks. Every one we put down is a soldier sent home, and that's how I think of it." } },
    sylvanas = { { id = "tp_sylvanas", text = "A general who was killed at her post and got up again to finish the fight. I'd follow that into anything." } },
    _none = { { id = "tp_none", text = "Above my rank, that. Ask an officer, and salt what you're told." } },
  },
}

---------------------------------------------------------------------------
-- Francis Eliot: War Quarter weapon merchant to officers; cares about hilts and lineage.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_eliot", id = TODO_NPC("Francis Eliot"), name = "Francis Eliot", title = "Weapon Merchant",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "refined", "snobbish" }, values = { "status", "beauty" },
  notices = { "class", "purse" },
  impression = {
    first = "Francis Eliot sells weapons in the War Quarter to those who want a blade with a history and a hilt to match. He was a gentleman's sword-cutler in Lordaeron and has not adjusted his manners to the sewer.",
    third = "{name} met Francis Eliot, a weapon merchant in the Undercity's War Quarter.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, the discerning patron returns. I've a blade with a pedigree to rival yours, and the hilt to match." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Good day once more. I shall serve you, as is proper, though I shan't pretend to pleasure." },
    { id = "g_1", text = "Good day. Do wipe your hands before you touch the hilts, if you'd be so kind, since the wire is silver." },
    { id = "g_2", when = { money = { min = 1000000 } }, text = "Ah. Now here is a customer who understands that a weapon is also an introduction. Allow me to show you the case, and not the rack." },
    { id = "g_3", when = { metBefore = true }, text = "Back so soon. I had thought you might, since quality has a way of bringing people back." },
  },

  notice = {
    { id = "n_1", cat = "class", when = { class = { "PALADIN", "WARRIOR" } },
      text = "That is a serviceable sword, and it sits on your hip like a tool in a carpenter's belt. A blade should be worn. You are merely carrying yours." },
    { id = "n_2", cat = "purse", when = { money = { max = 10000 } },
      text = "I fear most of my stock is beyond you at present. I say it without malice. Sergeant Fenner, three stalls along, sells an honest blade to an honest purse." },
  },

  start = "hello",
  nodes = {
    d2_house = {
      lines = {
        { id = "d2_house_1", text = "The Barovs, though I'd not say so to their faces, if they still had faces. Their swords were always a shade too ornate, but the steel underneath was the finest in Lordaeron, and the family had a sense of occasion I've rarely seen since." },
      },
      choices = {
        { text = "What became of the Barovs?", next = "d2_house2" },
        { text = "You speak fondly of nobles.", next = "BACK", reply = "Of some nobles, and of their swords more than their manners." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_house2 = {
      lines = {
        { id = "d2_house2_1", text = "They went to Caer Darrow, I'm told, and things went very badly there, and the estate is now a ruin in the Plaguelands. The deathguards who bring me their swords don't say where they found them, and I don't ask." },
      },
      choices = {
        { text = "Some questions are better unasked.", next = "BACK" },
        { text = "Let me ask you something else, Mr. Eliot.", next = "BACK" },
      },
    },
    d2_taste = {
      lines = {
        { id = "d2_taste_1", text = "Every hour of every day. The light is green, the water is green, and the customers are frequently green, and I have yet to find a polishing cloth that will survive a week in this damp." },
      },
      choices = {
        { text = "Have you thought of moving to Brill?", next = "d2_taste2" },
        { text = "You seem to manage, regardless.", next = "BACK", reply = "I manage, as a gentleman must, with a fresh cloth and a straight back." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_taste2 = {
      lines = {
        { id = "d2_taste2_1", text = "In Brill I'd have farmers and Deathguard and that dreadful inn, and not one gentleman among them. Here at least the Dark Lady's officers pass, and now and then someone asks me about a crest, which is enough to keep a man in his trade." },
      },
      choices = {
        { text = "A small consolation.", next = "BACK", reply = "A small one, yes, but small consolations are the only kind left in Lordaeron." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d2_mage = {
      lines = {
        { id = "d2_mage_1", text = "A dagger, then, light and balanced, for the hand that's busy with spells. I've one from a Dalaran magus's household, with the Violet Eye on the pommel, though I'd suggest you file the sigil off before you visit Hillsbrad." },
      },
      choices = {
        { text = "I'll take a look.", next = "BUSINESS" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Francis Eliot. I was sword-cutler to half the noble houses of Lordaeron, and I continue the trade for what gentry the Undercity affords. My blades are balanced, engraved, and provided with a history, and I sell them to those who can tell the difference." },
        { id = "hello_2", when = { metBefore = true }, text = "Francis Eliot, at your service once more. I have acquired a sabre from the Barov estate since you called, with the crest quite unmarked. One doesn't see its like twice." },
      },
      again = {
        { id = "hello_a1", text = "Is there anything further? Do try not to lean on the display." },
        { id = "hello_a2", text = "Do go on." },
        { id = "hello_a3", text = "Yes? I am attending." },
      },
      choices = {
        { text = "A fine blade should be wielded with a gentleman's honour.", next = "BACK", reply = "Quite so. A sword with no honour behind it is merely a sharp stick.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "A blade's history doesn't matter. Only the edge counts.", next = "BACK", reply = "Only the edge? Then go to Fenner. He sells edges very well.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me the case.", next = "BUSINESS" },
        { text = "A blade with a history costs more.", next = "history" },
        { text = "Is there any gentry left to sell to?", next = "gentry" },
        { text = "How do you regard the other merchants here?", next = "fenner" },
        { text = "Which house's blades do you prize most?", next = "d2_house" },
        { text = "The Undercity must offend your taste.", next = "d2_taste" },
        { text = "I'd like a blade worthy of a mage's hand.", next = "d2_mage", when = { class = { "MAGE", "WARLOCK" } } },
        { text = "Good day, Mr. Eliot.", next = "END" },
      },
    },
    history = {
      lines = { { id = "history_1", text = "Naturally, and so it should. A sword that was at Blackrock Spire has been proved, in the old sense. Its owner trusted his life to it and was right to. A new blade from the forge is only a promise, and I have known a great many promises broken." } },
      choices = {
        { text = "How do you know the histories are true?", next = "history2" },
        { text = "A dead man's crest is a grim ornament.", next = "BACK", reply = "Grim, but honest. A crest remembers a man when nobody else does." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    history2 = {
      lines = { { id = "history2_1", text = "I knew the houses. I fitted the fathers, and often the grandfathers. When a deathguard brings me a sabre out of some burned hall, I can generally tell him whose hand it was made for, and I confess that part is harder than I allow the customers to see." } },
      choices = {
        { text = "You're selling your old patrons' swords.", next = "history3" },
        { text = "I have another matter to ask about.", next = "BACK" },
      },
    },
    history3 = {
      big = true,
      lines = { { id = "history3_1", text = "I am, to strangers, for coin. I tell myself a fine blade should be carried, and not left to rust under a fallen roof, and that Lord So-and-so would prefer it. I do not, in truth, know what he would prefer. What is your view of it?" } },
      choices = {
        { text = "Better carried with honour than left to rust.", next = "BACK", reply = "My own argument, precisely, and I am relieved to hear it from another mouth.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "You're a well-dressed grave robber, Eliot.", next = "BACK", reply = "{g:Sir|Madam}, I have been called worse by better. But the remark has landed, I admit it.", fx = { align = { honor = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    gentry = {
      lines = { { id = "gentry_1", text = "A fair few, as it happens. The Dark Lady's officers, a few old names who rose with their wits intact, and of late certain orc captains who appreciate a good edge even if they are baffled by the engraving. A troll once bought a rapier from me to wear in his hair." } },
      choices = {
        { text = "What do the orc captains ask for?", next = "gentry2" },
        { text = "And you sold it to him.", next = "BACK", reply = "I did. He wore it very well, I am bound to say." },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    fenner = {
      lines = { { id = "fenner_1", text = "The good sergeant sells iron bars with a point on, and sells them honestly. Mr. Hartwell sells curiosities. I sell swords. We are perfectly civil, and I would trust Fenner with my life sooner than with my silver polish." } },
      choices = {
        { text = "That's almost a compliment.", next = "fenner2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    fenner2 = {
      lines = { { id = "fenner2_1", text = "It is entirely one. When the alarm sounded in the spring, Fenner was at the stair with a pike before I had found my gloves. I stood behind him. I should stand behind him again, and I should not at all mind which gloves." } },
      choices = {
        { text = "Then you rate him higher than his wares.", next = "BACK", reply = "Considerably. Pray do not tell him." },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    gentry2 = {
      lines = { { id = "gentry2_1", text = "A broad blade, a plain guard, and no engraving whatever. I explained to one captain that the scrollwork recorded the maker's lineage. He told me a sword's lineage is who it has killed, and that it would be written on soon enough. I found I had no answer." } },
      choices = {
        { text = "He had the better of that exchange.", next = "BACK", reply = "He did. I gave him the scabbard at cost, as a forfeit." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "Death has been a great leveller, and I have never cared for levelling. Still, one adapts, with as much grace as one can find." } },
    advice = { { id = "tp_advice", text = "Buy once, and buy well. A cheap blade is paid for a second time, at the worst possible moment." } },
    lordaeron = { { id = "tp_lordaeron", text = "I had a shop on the king's road with a bow window. I shall not describe it. It would only distress us both." } },
    sylvanas = { { id = "tp_sylvanas", text = "A lady of Quel'Thalas, and it shows in everything she does. I should be honoured to supply her household." } },
    syndicate = { { id = "tp_syndicate", text = "Fallen gentlemen of Alterac. I knew several of them when they still paid their accounts." } },
    _none = { { id = "tp_none", text = "I regret that I cannot oblige you there. It is hardly my province." } },
  },
}

---------------------------------------------------------------------------
-- Geoffrey Hartwell: War Quarter weapon merchant of foreign and curious arms; kin to the Hartwell mages.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_ghartwell", id = TODO_NPC("Geoffrey Hartwell"), name = "Geoffrey Hartwell", title = "Weapon Merchant",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "talkative", "curious" }, values = { "knowledge", "novelty" },
  notices = { "race", "class" },
  impression = {
    first = "Geoffrey Hartwell sells weapons in the War Quarter and prefers the strange ones: troll glaives, dwarven picks, anything from far off. He can talk about a foreign axe for an hour and will, unless stopped.",
    third = "{name} met Geoffrey Hartwell, a weapon merchant in the Undercity's War Quarter with a taste for foreign arms.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Just in time! I've a troll glaive in, from Stranglethorn, and you'll want to hear all about it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back among my swords? Look at the ordinary ones, if you must, and leave the foreign ones alone." },
    { id = "g_1", text = "Oh, good, a customer! Come and look at this, I've only just unpacked it and nobody here will let me explain it." },
    { id = "g_2", when = { race = { "Orc", "Troll", "Tauren" } }, text = "Wait, don't move. Is that made by your own people? May I see how the haft is bound? I've only ever had drawings." },
    { id = "g_3", when = { metBefore = true }, text = "Ah, a familiar face! Splendid. I've a new piece, and I think it's from Stranglethorn, though the fellow who sold it was vague." },
  },

  notice = {
    { id = "n_1", cat = "race", when = { race = "Troll" },
      text = "That's a Darkspear grip, with the cord wound against the lay. I've tried to copy it four times and it unwinds on me every time." },
    { id = "n_2", cat = "class", when = { class = "HUNTER" },
      text = "Hunter, eh? Then you'll know: is it true that a tauren totem-staff is balanced for throwing as well as striking? I've an argument riding on it." },
  },

  start = "hello",
  nodes = {
    d2_find = {
      lines = {
        { id = "d2_find_1", text = "From the zeppelin, mostly, where the goblins sell me anything they've found and claim it belonged to a famous warlord. A few come from deathguards who strip the Scarlet camps, and once a whole crate arrived from Ratchet with a note that said only 'enjoy.'" },
      },
      choices = {
        { text = "What was in the crate?", next = "d2_find2" },
        { text = "You trust the goblins?", next = "sa_goblins" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    sa_goblins = {
      lines = { { id = "sa_goblins_d", text = "I trust them to lie, which is its own kind of trust. Half of what they sell me never belonged to any warlord, and I don't mind, because the stories are what I'm really paying for." } },
      choices = { { text = "Fair enough. Let me ask something else, Geoffrey.", next = "BACK" } },
    },
    d2_find2 = {
      lines = {
        { id = "d2_find2_1", text = "Centaur arrows, a harpoon from Booty Bay and a club made from what I'm fairly sure was a jawbone. I've no idea who sent it, and I've been happier with that crate than with almost anything I've ever bought on purpose." },
      },
      choices = {
        { text = "A mystery gift. Lucky man.", next = "BACK" },
        { text = "Let me ask you something else, Geoffrey.", next = "BACK" },
      },
    },
    d2_odd = {
      lines = {
        { id = "d2_odd_1", text = "A gnomish pistol that fired forwards and backwards at once, which a goblin swore was a feature. Nicholas Atwood took it apart to see how it worked, and it went off, and he's never told me which way." },
      },
      choices = {
        { text = "Is Atwood all right?", next = "d2_odd2" },
        { text = "Gnomes build strange things.", next = "BACK", reply = "They do, and goblins sell them, which is worse." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d2_odd2 = {
      lines = {
        { id = "d2_odd2_1", text = "He's fine, though he moves his powder box a little further from my stall every week. I keep the pistol on a high shelf now, with a card that says 'do not touch,' which naturally everyone does." },
      },
      choices = {
        { text = "Maybe lock it up.", next = "BACK", reply = "Anastasia said the same. She also suggested I lock myself up, which I took less kindly." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    d2_dwarf = {
      lines = {
        { id = "d2_dwarf_1", text = "They would, and they'd be welcome to try. These came off the Alliance dead at the Bulwark, or so I was told, and I think a pick that's carried that far deserves a quiet shelf and a good card, not a melting pot." },
      },
      choices = {
        { text = "Fair enough.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Geoffrey Hartwell. I sell weapons, and I try to sell the interesting ones, though the deathguards will keep asking for plain swords. I've a troll glaive, two dwarven war picks and something from Kalimdor I can't yet put a name to." },
        { id = "hello_2", when = { metBefore = true }, text = "Geoffrey Hartwell, still collecting faster than I sell. Anastasia says I ought to be a museum and charge at the door." },
      },
      again = {
        { id = "hello_a1", text = "There's plenty more on the rack to show, if you've the curiosity." },
        { id = "hello_a2", text = "You ask, or I'll carry on talking about blades; your choice." },
        { id = "hello_a3", text = "Yes? Oh, do look at this while you think." },
      },
      choices = {
        { text = "Learn a foreign weapon properly before you carry it.", next = "BACK", reply = "Yes, and you can't learn it from me, but I'll talk you halfway.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Carry anything that looks fierce. You'll figure it out.", next = "BACK", reply = "Ha! That's what the troll who sold me this glaive said. He was bleeding.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your weapons.", next = "BUSINESS" },
        { text = "Tell me about the foreign pieces.", next = "strange" },
        { text = "What's the thing from Kalimdor?", next = "kalimdor" },
        { text = "You're kin to Anastasia Hartwell, the mage?", next = "family" },
        { text = "Wind it wet, and let it dry tight.", next = "cord", when = { race = "Troll" } },
        { text = "Where do you find your foreign pieces?", next = "d2_find" },
        { text = "What's the oddest weapon you've ever owned?", next = "d2_odd" },
        { text = "Dwarves would want those war picks back.", next = "d2_dwarf", when = { race = { "Orc", "Tauren" } } },
        { text = "I must go before you unpack another.", next = "END" },
      },
    },
    strange = {
      lines = { { id = "strange_1", text = "Read a weapon rack and you can read a whole people. A dwarf fights in a tunnel, so his pick is short and has a spike behind. A troll fights in jungle, so his blade's curved for a draw cut through vines. Every piece answers a question." } },
      choices = {
        { text = "What does a Forsaken weapon say of us?", next = "strange2" },
        { text = "You talk like a scholar, not a merchant.", next = "BACK", reply = "Every blade is a book, if you know how to read it. I only sell the pages." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    strange2 = {
      lines = { { id = "strange2_1", text = "That's the sad part. We haven't any. We carry Lordaeron's swords, a dead kingdom's pattern, made for living arms. I've been sketching what ours ought to be. Lighter, since we don't tire, and hooked, for pulling down a thing that won't stay down." } },
      choices = {
        { text = "Has anyone forged your sketch?", next = "strange3" },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    strange3 = {
      lines = { { id = "strange3_1", text = "James Van Brunt made one, grumbling. It's ugly as sin and it works. A deathguard took it to the Bulwark, and I'm told she won't give it back for anything. It's the proudest I've been since I rose, and I didn't swing a hammer." } },
      choices = {
        { text = "A people's first weapon. That's worth pride.", next = "BACK", reply = "Isn't it? I'm calling it a reaver's hook, until someone thinks of better.", fx = { affinity = 1 } },
        { text = "A hook's a butcher's tool.", next = "BACK", reply = "Against the Scourge, friend, butchery is rather the point." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    kalimdor = {
      lines = {
        { id = "kalimdor_1", text = "A long haft, a crescent head with holes bored in it, and feathers tied through. A goblin said it was tauren. Benijah Fenner says it's a harpy's, and Eliot says it's rubbish. When you swing it, the holes make a sound like wind through a fence." },
        { id = "kalimdor_2", when = { race = "Tauren" }, text = "A long haft, a crescent head with holes bored through and feathers tied on. I was told it's tauren work. Is it? When it's swung it makes a low sound, like wind in a fence, and I've been longing to ask one of you what that's for." },
      },
      choices = {
        { text = "The sound warns the spirits a blow is coming.", next = "kalimdor2", when = { race = "Tauren" } },
        { text = "Perhaps the sound is meant to frighten.", next = "kalimdor2" },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    kalimdor2 = {
      lines = { { id = "kalimdor2_1", text = "Oh, that's good. That's much better than anything I'd guessed. I'm going to write that on the card. Do you know, I've learned more from customers at this stall than I did in ten years of books?" } },
      choices = {
        { text = "Then keep asking.", next = "BACK", reply = "I intend to. Nobody's managed to stop me yet." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    family = {
      big = true,
      lines = { { id = "family_1", text = "Her brother. She got the magic and I got the enthusiasm. She's very good, and very stern, and she thinks my trade is beneath a Hartwell. I think a family ought to have one member who's simply fond of things. Am I wrong?" } },
      choices = {
        { text = "No. Fondness is rare here. Keep it.", next = "BACK", reply = "I shall. I'll tell her a customer ruled in my favour.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "She's right. Trinkets won't win the war.", next = "BACK", reply = "Hm. That's exactly her tone, too. I'll keep my axes, all the same.", fx = { align = { light = -1 } } },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    cord = {
      lines = { { id = "cord_1", text = "Wet! Of course. It shrinks as it dries and bites into itself. Four tries, and I never once thought to wet it. Would you do the first three turns for me, so I can see the angle?" } },
      choices = {
        { text = "Like dis. Now you.", next = "BACK", reply = "Ha! It's holding. Look at that. I owe you a favour, and a look at anything on the top shelf." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "A new people, really. We ought to be making new things, and we're mostly mending old ones." } },
    advice = { { id = "tp_advice", text = "Ask what a weapon was made for before you buy it. It'll never be as good at anything else." } },
    lordaeron = { { id = "tp_lordaeron", text = "I'd a cabinet of arms from six kingdoms, in a house by the lake. Looters had the lot. I hope they at least looked after them." } },
    trolls = { { id = "tp_trolls", text = "Marvellous smiths in bone and stone, and nobody gives them credit for it. I'd give a great deal to visit one of their forges." } },
    sylvanas = { { id = "tp_sylvanas", text = "I once saw her bow at ten paces. Thalassian, recurved, and older than this city. I didn't breathe, which is admittedly easy for me." } },
    _none = { { id = "tp_none", text = "No idea! But if it has an edge, bring it round and I'll find out." } },
  },
}

---------------------------------------------------------------------------
-- Nicholas Atwood: the War Quarter's gun merchant; sells a dwarven invention to a city that distrusts it.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_atwood", id = TODO_NPC("Nicholas Atwood"), name = "Nicholas Atwood", title = "Gun Merchant",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "defensive", "enthusiastic" }, values = { "novelty", "craft" },
  notices = { "class", "race" },
  impression = {
    first = "Nicholas Atwood sells guns in the War Quarter, to a people who mostly think them loud, foreign and unreliable. He is forever defending the things, and he keeps his powder in a lead-lined box a long step from the forge.",
    third = "{name} met Nicholas Atwood, the gun merchant of the Undercity's War Quarter.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's a friend of the gun! Come in, and mind the lead box, I've got something with a new flintlock." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Come back to scoff, have you? I suppose you're here to tell me guns are loud and unreliable, like the rest." },
    { id = "g_1", text = "Before you say it, yes, they're loud, and no, they don't blow up in your hand if you load them properly." },
    { id = "g_2", when = { class = "HUNTER" }, text = "Bow or gun, hunter? Tell me you shoot. Tell me you don't only pull a string like everyone else in this city." },
    { id = "g_3", when = { metBefore = true }, text = "Greetings, {class}. Have you come round to powder yet, or are you still thinking it over?" },
  },

  notice = {
    { id = "n_1", cat = "class", when = { class = "HUNTER" },
      text = "There's burnt powder on your right cuff. Oh, well done. You'd be amazed how lonely it gets, being the only man in Lordaeron who likes a bang." },
    { id = "n_2", cat = "race", when = { race = "Tauren" },
      text = "A tauren. Your braves carry guns as often as bows now, I hear. Great long ones. I'd give a lot to see one fired." },
  },

  start = "hello",
  nodes = {
    d2_buyers = {
      lines = {
        { id = "d2_buyers_1", text = "The trolls off the zeppelin, who've a fondness for anything loud, and a few deathguards who've seen what a goblin rifle does to an abomination. And the hunters, who are the only customers who look after a barrel as it ought to be looked after." },
      },
      choices = {
        { text = "Do any Forsaken stick with it?", next = "d2_buyers2" },
        { text = "Trolls do love a loud noise.", next = "BACK", reply = "They do, and they pay in good coin, so I've learned to love it too." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    d2_buyers2 = {
      lines = {
        { id = "d2_buyers2_1", text = "A handful, and they're the best shots in the city once they've learned. There's a deathstalker who comes in every month for shot and never says a word, and I've heard the Scarlets at the Monastery have learned to fear the crack from the trees." },
      },
      choices = {
        { text = "Good to hear.", next = "BACK" },
        { text = "Let me ask you something else, Nicholas.", next = "BACK" },
      },
    },
    d2_source = {
      lines = {
        { id = "d2_source_1", text = "From the goblins in Orgrimmar, by zeppelin, packed in straw and in boxes marked 'pickles' so the crew don't panic. Twice the boxes have been very nearly pickles, and twice I've sent them back with a letter." },
      },
      choices = {
        { text = "Did the goblins apologise?", next = "d2_source2" },
        { text = "Pickles, of all things.", next = "BACK", reply = "Goblins think everything's funnier in a pickle crate, and they're not always wrong." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    d2_source2 = {
      lines = {
        { id = "d2_source2_1", text = "They sent a discount, which is a goblin's way of saying sorry, and a crate of actual pickles, which I think was a joke. I gave the pickles to Eleanor Rusk, and she sold them to the orcs in a day." },
      },
      choices = {
        { text = "Nothing goes to waste here.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d2_dwarfish = {
      lines = {
        { id = "d2_dwarfish_1", text = "Indeed you have, and I'm glad of it, since the goblins sell to you and you put their work to good use. An orc with a blunderbuss is a sight to see, and a troll with a long rifle is a better one." },
      },
      choices = {
        { text = "Show me your long rifle.", next = "BUSINESS" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Nicholas Atwood. I sell firearms, shot and powder. It's a dwarven craft and a goblin vice, and the Forsaken haven't taken to it, but one day a deathguard is going to drop an abomination at eighty paces and I'll be the busiest man in the quarter." },
        { id = "hello_2", when = { class = "HUNTER" }, text = "Nicholas Atwood. I've muskets, a pair of blunderbusses and one long rifle I'd sooner not sell to anybody who won't look after it. Shot's in the bin and powder's in the lead box." },
      },
      again = {
        { id = "hello_a1", text = "I've powder to sift, but I can listen while I do it." },
        { id = "hello_a2", text = "Fire away, so to speak. I like the questions." },
        { id = "hello_a3", text = "Yes?" },
      },
      choices = {
        { text = "A gunsmith should warn every buyer about the powder.", next = "BACK", reply = "Every buyer hears it, the box is lead-lined, and I'm still in one piece.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Let the buyer learn about powder the hard way.", next = "BACK", reply = "And then they come in here saying guns are unreliable.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your guns.", next = "BUSINESS" },
        { text = "Is it true the Forsaken don't trust guns?", next = "distrust" },
        { text = "You keep your powder well away from the forge.", next = "powder" },
        { text = "Have you family in the trade?", next = "helena" },
        { text = "Why should I give up my bow?", next = "bow", when = { class = "HUNTER" } },
        { text = "Who actually buys guns down here?", next = "d2_buyers" },
        { text = "Where do you get your powder?", next = "d2_source" },
        { text = "My people have taken well to goblin guns.", next = "d2_dwarfish", when = { race = { "Orc", "Troll" } } },
        { text = "Mind your powder, Nicholas.", next = "END" },
      },
    },
    distrust = {
      lines = { { id = "distrust_1", text = "Three reasons. They're loud, and we're a people who like to arrive quietly. They're dwarven, and the dwarves are the other side. And the Dark Lady is the finest archer living or dead, so every recruit wants a bow like hers." } },
      choices = {
        { text = "It's hard to argue with the Dark Lady's bow.", next = "distrust2" },
        { text = "And yet you sell them anyway.", next = "distrust2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    distrust2 = {
      lines = { { id = "distrust2_1", text = "I don't argue with it. I only say this: it takes ten years to make an archer and a fortnight to make a musketeer. We've not got ten years of recruits. A gun lets a risen farmhand hold a wall, and there's no shame in a farmhand holding a wall." } },
      choices = {
        { text = "That's sound soldier's reasoning.", next = "BACK", reply = "Tell the deathguard captains. I've told them till my jaw came loose.", fx = { affinity = 1 } },
        { text = "A fortnight's training makes a fortnight's soldier.", next = "BACK", reply = "And a fortnight's soldier with a musket still kills a ghoul. I'll take it." },
        { text = "I have another matter to ask about.", next = "BACK" },
      },
    },
    powder = {
      lines = { { id = "powder_1", text = "Forty paces from James Van Brunt's fire, in a box lined with lead, with a wet blanket over. James measured the distance himself with a knotted rope and wouldn't sell me nails until I'd moved the box twice." } },
      choices = {
        { text = "Have you ever had an accident?", next = "powder2" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    powder2 = {
      lines = { { id = "powder2_1", text = "One. A spark from a pipe, a small keg, and my left hand. They sewed on another, and it's not quite the same size. I tell customers it happened to a cousin. I ought to tell them the truth, since it's the best lesson I own." } },
      choices = {
        { text = "Tell them the truth. It'll keep them careful.", next = "BACK", reply = "Fair enough. I'll start with the next one in. Well, I suppose I've started with you." },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    helena = {
      big = true,
      lines = { { id = "helena_1", text = "A sister, Agnes, who thinks I've lost my wits. She says a Forsaken ought to fight in a Forsaken way, with blight and arrow, and not with a dwarf's toy. I say we use whatever kills the Scourge. Which of us has the right of it?" } },
      choices = {
        { text = "You do. Take any weapon that works.", next = "BACK", reply = "Ha! I'll tell her. She won't listen, but I'll tell her.", fx = { align = { order = -1 } } },
        { text = "She does. A people should keep its own ways.", next = "BACK", reply = "Hm. Then we'd best hope our own ways are enough.", fx = { align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    bow = {
      lines = { { id = "bow_1", text = "Don't give it up! Carry both. A bow for when you want to be quiet, and a gun for when quiet's already failed and something large is running at you. There's a moment for each, and nobody ever regretted the second one being loud." } },
      choices = {
        { text = "Which would you trust at eighty paces?", next = "bow2" },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    bow2 = {
      lines = { { id = "bow2_1", text = "The long rifle, if you've kept it clean, and your bow if you haven't. A dirty gun's a club with ambitions. I won't sell the rifle to just anyone. I ask to see their other gear first, and if the bowstring's frayed, they go without." } },
      choices = {
        { text = "My string's sound. Look for yourself.", next = "BACK", reply = "So it is. Then come and hold her, and mind, she kicks." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "Quiet folk, with quiet weapons. I'm the noise in the family." } },
    dwarves = { { id = "tp_dwarves", text = "The enemy, and I'd shake any one of them by the hand for inventing this. I try not to say so too loudly." } },
    goblins = { { id = "tp_goblins", text = "They sell me powder, and I sift every pound of it for sawdust. There's always some." } },
    advice = { { id = "tp_advice", text = "Keep your powder dry and your pipe out. I'd carve it on the stall, if anyone read stalls." } },
    sylvanas = { { id = "tp_sylvanas", text = "The best shot in the world, with a bow. I'd never try to convert her. I'd only like her to let the rest of us cheat a little." } },
    _none = { { id = "tp_none", text = "Couldn't tell you. If it doesn't go bang, I'm not your man." } },
  },
}

---------------------------------------------------------------------------
-- Samuel Van Brunt: sells coal, flux and hammers beside James Van Brunt's forge.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_svanbrunt", id = TODO_NPC("Samuel Van Brunt"), name = "Samuel Van Brunt", title = "Blacksmithing Supplies",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "dry", "meticulous" }, values = { "order", "family" },
  notices = { "profession", "race" },
  impression = {
    first = "Samuel Van Brunt sells blacksmithing supplies in the War Quarter, beside the forge of his kinsman James. He is dry and meticulous, counts coal by the scuttle, and appears to supply half the city with wire wool.",
    third = "{name} met Samuel Van Brunt, who sells blacksmithing supplies in the Undercity's War Quarter.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you. I've counted you out a fresh scuttle of coal, and a spool of wire wool for nothing." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Coal by the scuttle, full price, and don't take more than you've paid for." },
    { id = "g_1", text = "Good day. Coal's by the scuttle, flux by the tin, and nothing's on account, whoever you are." },
    { id = "g_2", when = { profession = "Blacksmithing" }, text = "A smith. Then you know what you want, and I shan't need to explain flux to you, which is a relief." },
    { id = "g_3", when = { metBefore = true }, text = "More coal? You burn through coal faster than James does, and he's got the big forge." },
  },

  notice = {
    { id = "n_1", cat = "profession", when = { profession = "Blacksmithing" },
      text = "Your hammer's mushroomed at the face. Dress it, or a chip will come off one day and find your eye." },
    { id = "n_2", cat = "race", when = { race = "Orc" },
      text = "An orc smith, I'd guess, by the burns. Your people use more coal per sword than anyone I supply. I'm not complaining." },
  },

  start = "hello",
  nodes = {
    d2_richard = {
      lines = {
        { id = "d2_richard_1", text = "He sits near the forge and offers opinions, which James ignores and I write down. Every so often one of the opinions is right, and we keep him for those, though I've never told him the ratio." },
      },
      choices = {
        { text = "What's the ratio?", next = "d2_richard2" },
        { text = "Every family has one like him.", next = "BACK", reply = "Most families don't keep count, though. That's where I differ." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_richard2 = {
      lines = {
        { id = "d2_richard2_1", text = "One in forty-one, by my last count, and that one is usually about the weather. Still, a man who's right once in forty-one is right more often than the heralds, so he's earned his stool." },
      },
      choices = {
        { text = "High praise, from you.", next = "BACK", reply = "It's arithmetic, not praise. I'm sorry if the two sound alike." },
        { text = "Let me ask you something else, Samuel.", next = "BACK" },
      },
    },
    d2_short = {
      lines = {
        { id = "d2_short_1", text = "Coal, then flux, then patience, in that order. The charcoal from Silverpine comes slower every season, because the burners keep getting eaten by worgen, and James won't use the green wood the apothecaries offer because it smokes." },
      },
      choices = {
        { text = "What do the apothecaries offer?", next = "d2_short2" },
        { text = "Worgen eating charcoal burners. Grim.", next = "BACK", reply = "Grim for them, and dear for us. Charcoal costs half again what it did." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_short2 = {
      lines = {
        { id = "d2_short2_1", text = "Timber from the blighted groves, which burns hot and leaves a residue on the steel that nobody can name. I've a sample in a jar, labelled, and I've declined to put it anywhere near the forge." },
      },
      choices = {
        { text = "Wise of you.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    d2_miner = {
      lines = {
        { id = "d2_miner_1", text = "A miner, good. I pay fair for clean copper and tin, and I check the weight on the scale twice. Sarah Killian sends her pupils to me with their first bags, and I've never had to send one back twice." },
      },
      choices = {
        { text = "Then I'll trade with you.", next = "BUSINESS" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Samuel Van Brunt. James has the anvil and the talent, and I have the coal, the flux, the hammers and the accounts. A forge is three parts supply to one part skill, though you'll not hear a smith admit it." },
        { id = "hello_2", when = { profession = "Blacksmithing" }, text = "Samuel Van Brunt. I've coal, weak and strong flux, grinding stones and a decent hammer or two. James will teach you what to do with them, and Basil Frye will teach you what not to." },
      },
      again = {
        { id = "hello_a1", text = "I'm in the middle of a count, so make it short." },
        { id = "hello_a2", text = "Say what you came to say." },
        { id = "hello_a3", text = "Yes?" },
      },
      choices = {
        { text = "Measure out coal fairly, scuttle by scuttle.", next = "BACK", reply = "Precisely. That's what I do, and James keeps the forge honest.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Count the coal a little light. The forge eats it anyway.", next = "BACK", reply = "The forge does, and so would James, if he caught you at it.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your supplies.", next = "BUSINESS" },
        { text = "You and James are family.", next = "brothers" },
        { text = "Where does coal come from, down here?", next = "coal" },
        { text = "I hear you supply the whole city with wire wool.", next = "wool" },
        { text = "We feed the fire well, and it feeds us.", next = "burn", when = { race = "Orc" } },
        { text = "What does Richard actually do?", next = "d2_richard" },
        { text = "What's the city's forge most short of?", next = "d2_short" },
        { text = "I mine my own ore, Samuel.", next = "d2_miner", when = { profession = "Mining" } },
        { text = "I'll let you finish your count.", next = "END" },
      },
    },
    brothers = {
      lines = { { id = "brothers_1", text = "Cousins. There's Richard as well, who does nothing in particular and does it near the forge. James and I shared a smithy in life, the same way. He'd make a thing and forget to charge for it, and I'd go round a week later with the bill." } },
      choices = {
        { text = "And he never minded?", next = "brothers2" },
        { text = "Every craftsman needs someone to send the bill.", next = "BACK", reply = "Every one I've ever met, and James more than most." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    brothers2 = {
      lines = { { id = "brothers2_1", text = "He never noticed. I don't think James has handled a coin in thirty years. He believes the coal simply arrives. I've considered letting it not arrive, once, for the education of him, and I've never had the heart." } },
      choices = {
        { text = "He's lucky in you.", next = "BACK", reply = "He is. I've it written down somewhere, in case he ever asks.", fx = { affinity = 1 } },
        { text = "You should let the coal run out once.", next = "BACK", reply = "I should. But then there'd be no swords for the Bulwark, and it would be on my ledger." },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    coal = {
      lines = { { id = "coal_1", text = "Charcoal from Silverpine, burned by a crew near the Sepulcher, and a little true coal the goblins bring by zeppelin at a wicked price. Sarah Killian's miners turn up a seam now and then. I buy every scrap, because a cold forge is a disarmed city." } },
      choices = {
        { text = "A disarmed city. Is it as near as that?", next = "coal2" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    coal2 = {
      big = true,
      lines = { { id = "coal2_1", text = "Nearer than the captains like to say. Every sword at the Bulwark came off that anvil, and the anvil stops when my bins are empty. I've nine days' coal as of this morning. I've told nobody but James, who didn't hear. Should I be telling the captains?" } },
      choices = {
        { text = "Yes. They can't plan around what they don't know.", next = "BACK", reply = "A sound point. I'll write it out tonight, with the figures.", fx = { align = { honor = 1 } } },
        { text = "No. Quietly fix it. Panic helps no one.", next = "BACK", reply = "That's been my course so far. The charcoal cart's due Thursday.", fx = { align = { honor = -1 } } },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    wool = {
      lines = { { id = "wool_1", text = "It's true. The damp in this place rusts everything, so everybody with a tool wants wire wool. Mirelle Tremayne for her armour, Elizabeth Van Talen for her pumps, the bat handlers for harness buckles. I sell more wool than coal, by weight." } },
      choices = {
        { text = "Does anything down here not rust?", next = "wool2" },
        { text = "The whole city runs on your scouring.", next = "BACK", reply = "It runs on rust, strictly. I only keep up with it." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    burn = {
      lines = { { id = "burn_1", text = "I'd heard your smiths speak to the fire. I thought it was a story. James talks to his, mind, though only to swear at it. If there's a courtesy that makes coal burn hotter, I'd pay to learn it." } },
      choices = {
        { text = "Greet the flame, and never spit in it.", next = "BACK", reply = "That's cheap enough. I'll pass it to James, and see whether the swearing counts against us." },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    wool2 = {
      lines = { { id = "wool2_1", text = "Truesilver, and the Dark Lady's patience. Everything else goes brown in a month. I've had a pair of tongs since the old smithy that I oil every night without fail, and they're the only tools in the quarter older than the plague. James is forbidden to touch them." } },
      choices = {
        { text = "Every craftsman keeps one sacred tool.", next = "BACK", reply = "Mine has a label on it, with his name crossed out." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "We don't feel the forge heat, and so we stand too near and scorch our sleeves. I sell a good many aprons." } },
    advice = { { id = "tp_advice", text = "Count your stock on the same day every week. Shortage hides in the weeks you skip." } },
    lordaeron = { { id = "tp_lordaeron", text = "Van Brunt and Van Brunt, on the smiths' row. The sign's still there, I'm told, the wrong way up." } },
    scourge = { { id = "tp_scourge", text = "Every blade we forge goes at them, and they never seem fewer. I keep counting anyway." } },
    sylvanas = { { id = "tp_sylvanas", text = "The Royal Quarter pays its forge bills within the week. I can't say that of the old king." } },
    _none = { { id = "tp_none", text = "Not in my ledger. I can't help you." } },
  },
}

---------------------------------------------------------------------------
-- Sarah Killian: sells picks and lamps in the War Quarter; wife to Brom Killian, the mining trainer.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_skillian", id = TODO_NPC("Sarah Killian"), name = "Sarah Killian", title = "Mining Supplies",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "tough", "warm" }, values = { "endurance", "family" },
  notices = { "profession", "race" },
  impression = {
    first = "Sarah Killian sells mining supplies in the War Quarter, beside her husband Brom, who teaches the mining. She is tough and warm in about equal parts and has decided views on which tunnels under the city ought to be left shut.",
    third = "{name} met Sarah Killian, who sells mining supplies in the Undercity's War Quarter.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you. Brom said you'd be by. I've a pick that's been waiting for someone with sense." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back for a pick? Buy it and keep out of the deep tunnels; I'll not dig you out." },
    { id = "g_1", text = "Hello, love. If you're going underground, you'll want a pick, and if you've any sense you'll want two lamps." },
    { id = "g_2", when = { profession = "Mining" }, text = "A miner. Let's see your hands. Aye, there's the callus, across the palm where the haft turns." },
    { id = "g_3", when = { metBefore = true }, text = "Back up top, then. I'm always glad to see one come back up." },
  },

  notice = {
    { id = "n_1", cat = "profession", when = { profession = "Mining" },
      text = "Your pick's been sharpened to a needle. It'll bite quick and blunt quicker. Put a chisel point on it, and it'll last you the seam." },
    { id = "n_2", cat = "race", when = { race = "Tauren" },
      text = "A tauren. Brom says your people ask the earth's leave before they dig. I think that's lovely, and I've started doing it myself, under my breath." },
  },

  start = "hello",
  nodes = {
    d2_alterac = {
      lines = {
        { id = "d2_alterac_1", text = "Deep, cold and honest, before the Syndicate and the ogres took the mountains. We worked a seam under Strahnbrad for twelve years, and Brom could tell a silver vein by the sound of a pick against it." },
      },
      choices = {
        { text = "Do you ever think of going back?", next = "d2_alterac2" },
        { text = "Twelve years is a long time underground.", next = "BACK", reply = "Not for a miner, it isn't. We'd have stayed twelve more if the ogres had let us." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_alterac2 = {
      lines = {
        { id = "d2_alterac2_1", text = "Think of it, aye, but the Crushridge sit on the old workings now, and they've no idea what silver's worth. Brom says one day the Dark Lady will want those mines, and on that day we'll be the first to know the way in." },
      },
      choices = {
        { text = "I hope you get there.", next = "BACK" },
        { text = "Let me ask you something else, Sarah.", next = "BACK" },
      },
    },
    d2_found = {
      lines = {
        { id = "d2_found_1", text = "A miner's lamp still lit, in a gallery that had been sealed for twenty years. There was nobody beside it, and nobody could say who'd lit it, and Brom bricked the gallery up again that same afternoon." },
      },
      choices = {
        { text = "No idea who lit it?", next = "d2_found2" },
        { text = "I'd have bricked it up too.", next = "BACK", reply = "Anyone sensible would, and Brom's the most sensible man I know." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    d2_found2 = {
      lines = {
        { id = "d2_found2_1", text = "None, and I've stopped guessing. Down here, you learn that some things are better left lit and left alone, and the apothecaries' tunnels are full of things I'd rather not have seen at all." },
      },
      choices = {
        { text = "Wise advice.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d2_dwarves = {
      lines = {
        { id = "d2_dwarves_1", text = "They would, I suppose, and I'd take to them, if they weren't on the other side. Brom met an Ironforge prospector once, before the war, and they spent a whole night arguing about tin, and he's never forgotten it." },
      },
      choices = {
        { text = "Miners are miners.", next = "BACK", reply = "Aye, they are. Rock doesn't care who's swinging at it." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Sarah Killian. Brom teaches folk to find ore and I sell them the picks to get it out with. We were miners in Alterac before any of this, and I've been underground more of my life than above it, so the Undercity suits me well enough." },
        { id = "hello_2", when = { profession = "Mining" }, text = "Sarah Killian. I've picks, lamps, oil and a good stout sack. Brom's the one to ask about finding a vein. I'm the one to ask about getting home again after." },
      },
      again = {
        { id = "hello_a1", text = "Something else, petal? I've a crate to unpack, but it's not going anywhere." },
        { id = "hello_a2", text = "Brom's busy with a pupil, so I'm all yours." },
        { id = "hello_a3", text = "Yes?" },
      },
      choices = {
        { text = "Some tunnels should be sealed and left alone for good.", next = "BACK", reply = "Aye. Brom says otherwise, but some things down there aren't ore.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Every tunnel should be opened. There's ore in all of them.", next = "BACK", reply = "There's ore, and there's worse. I'll not let Brom down the old shafts.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your gear.", next = "BUSINESS" },
        { text = "You must feel at home down here.", next = "under" },
        { text = "You and Brom have worked together a long while.", next = "brom" },
        { text = "Are there tunnels under the city nobody enters?", next = "shut" },
        { text = "The earth hears, when you ask.", next = "leave", when = { race = "Tauren" } },
        { text = "Tell me about the Alterac silver workings.", next = "d2_alterac" },
        { text = "What's the worst thing you've found underground?", next = "d2_found" },
        { text = "Dwarves would take to you, I think.", next = "d2_dwarves", when = { race = { "Orc", "Troll" } } },
        { text = "I'll carry two lamps. Farewell.", next = "END" },
      },
    },
    under = {
      lines = { { id = "under_1", text = "Better than most. The others miss the sky, and I never saw that much of it. A good dry gallery with a lamp and the sound of picks is as near to peace as I know. Mind, these aren't mine workings. Somebody built these, and it wasn't for ore." } },
      choices = {
        { text = "What were they built for?", next = "under2" },
        { text = "Not all of this is sewer, then.", next = "under2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    under2 = {
      lines = { { id = "under2_1", text = "The upper rings are sewer and crypt, built for the kings. Below that there's older stone, and it's cut a different way. The joints are finer than anything a human mason ever managed. Brom says dwarves. I've seen dwarf work, and I'm not so sure." } },
      choices = {
        { text = "Older than the kingdom itself.", next = "BACK", reply = "Aye. Folk build on top of things. I've stopped being surprised at what's under.", fx = { affinity = 1 } },
        { text = "Old stone is only stone.", next = "BACK", reply = "So I tell the apprentices. Then I send them down in pairs." },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    brom = {
      lines = { { id = "brom_1", text = "Since we were sixteen, in the Alterac silver workings. He reads rock like print, and I'm the one who keeps count of the props and the air. We went under a roof fall together, the year before the plague, and dug each other out. After that, dying felt like a thing we'd rehearsed." } },
      choices = {
        { text = "What ore is there to find near the city?", next = "ore" },
        { text = "And you woke together as well?", next = "brom2" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    brom2 = {
      lines = { { id = "brom2_1", text = "Near enough. He was up a day before me, and he'd dug down to my box with a coffin lid by the time I opened my eyes. First thing he said was that the soil was good loam and easy going. That's Brom. He'll tell you what the ground's like at his own wedding." } },
      choices = {
        { text = "That's a marriage that holds.", next = "BACK", reply = "It's held through worse than death, love." },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    shut = {
      big = true,
      lines = { { id = "shut_1", text = "Three that I know of. The apothecaries have walled one and posted an abomination. One floods. And one Brom and I found ourselves, behind the lowest forge drain, that goes down further than our rope. There was a draught coming up it, warm. I bricked it shut and told nobody. Was I wrong?" } },
      choices = {
        { text = "No. Some doors are best left bricked.", next = "BACK", reply = "Bricked and forgotten, aye. My gut's kept me alive in the dark for forty years, and it wants nothing to do with that door.", fx = { align = { order = 1 } } },
        { text = "Yes. I'd want to know what's down there.", next = "BACK", reply = "Would you? Then you've never smelled warm air in a place it shouldn't be.", fx = { align = { order = -1 }, trait = { brave = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    leave = {
      lines = { { id = "leave_1", text = "Does it? I'd hoped so. I only say \"by your leave\" and tap the wall twice. It's what my gran did at the pit head, and she said it was for luck. Maybe it was the same thing all along, and we'd just forgotten who we were asking." } },
      choices = {
        { text = "The old ways remember more than we do.", next = "BACK", reply = "They do. I'll keep tapping." },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    ore = {
      lines = { { id = "ore_1", text = "Copper in the Tirisfal hills, plenty of it, and tin by the coast. For iron you go to Silverpine or Hillsbrad, and you go armed. There's silver in Alterac still, where we used to work, but the ogres have the old shafts and the Syndicate have the roads." } },
      choices = {
        { text = "Copper first, then.", next = "BACK", reply = "Aye, start with copper. Nobody ever died of starting small." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "We're a buried people who got back up. A miner understands that better than most." } },
    advice = { { id = "tp_advice", text = "Two lamps, and never dig alone. I'll say it to every customer till the roof falls in." } },
    alterac = { { id = "tp_alterac", text = "Good silver, bad lords. They sold us to the Horde and we were the ones who went hungry for it." } },
    lordaeron = { { id = "tp_lordaeron", text = "We came down from Alterac for work when the mines there shut. It was a kind country to strangers." } },
    sylvanas = { { id = "tp_sylvanas", text = "She put a roof over us, in the most literal way. I'll not complain of the landlady." } },
    _none = { { id = "tp_none", text = "Don't know, love. If it's not under the ground, I've likely missed it." } },
  },
}

---------------------------------------------------------------------------
-- Auctioneer Cain: the loudest auctioneer of the ring; misses the gavel and the crowd.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_cain", id = TODO_NPC("Auctioneer Cain"), name = "Auctioneer Cain", title = "Auctioneer",
  bible = "bibles/more_folk.md", role = "auctioneer", tier = "service",
  communities = { "undercity" }, temper = { "booming", "theatrical" }, values = { "profit", "showmanship" },
  notices = { "purse", "class" },
  impression = {
    first = "Auctioneer Cain runs a stand on the ring between the Trade Quarter and the canals, and he has a voice built for a hall three times the size. He called livestock auctions in life and clearly misses a crowd that bids out loud.",
    third = "{name} met Auctioneer Cain, one of the auctioneers of the Undercity.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's my favourite bidder! Step up, step up, I've a lot you'll want to hear about." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Another lot to sell? I'll sell it, but I'll not raise my voice for it." },
    { id = "g_1", text = "Step up, step up! What am I bid? Forgive me, that's habit. What can I do for you?" },
    { id = "g_2", when = { money = { min = 1000000 } }, text = "Now there's a purse with ambitions. Come to the front, friend, the good lots are wasted on the back row." },
    { id = "g_3", when = { metBefore = true }, text = "A returning bidder! I knew you by your hesitation. You nearly had that last lot, you know." },
  },

  notice = {
    { id = "n_1", cat = "purse", when = { money = { max = 5000 } },
      text = "Light in the pocket today. Never mind. Sell before you buy, friend. Everyone's attic has one thing somebody else wants." },
    { id = "n_2", cat = "class", when = { class = "HUNTER" },
      text = "You've pelts on you, and good ones. Don't let the skinners have them cheap. List them here, and let the tailors and leatherworkers fight it out." },
  },

  start = "hello",
  nodes = {
    d2_andorhal = {
      lines = {
        { id = "d2_andorhal_1", text = "Glorious, friend, simply glorious! Every road into town choked with carts, the granaries full to the rafters, and my ring at the heart of it, with a brass band on feast days and a pie stall that could feed a regiment." },
      },
      choices = {
        { text = "And then the plague came.", next = "d2_andorhal2" },
        { text = "You make it sound like a festival.", next = "d2_andorhal2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    d2_andorhal2 = {
      lines = {
        { id = "d2_andorhal2_1", text = "Through the granaries, aye, in the very grain I'd watched sold the week before. I called the last lot on that ring myself, a team of greys, and I'll never know whether the man who bought them got home." },
      },
      choices = {
        { text = "Andorhal's still a ruin, they say.", next = "BACK", reply = "So they say, and full of the walking dead. I'll not go back to see it, not for any price." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    d2_big = {
      lines = {
        { id = "d2_big_1", text = "A full set of Scarlet plate, every piece matched, stripped off a commander at the Monastery and listed by a deathguard who wanted it gone before anyone asked questions. The bidding ran a whole afternoon, and I sang every number like a hymn." },
      },
      choices = {
        { text = "Who won it?", next = "d2_big2" },
        { text = "A Scarlet's armour, for sale. Fitting.", next = "BACK", reply = "Fitting indeed, and the hall thought so too. I've rarely heard bidding so cheerful." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_big2 = {
      lines = {
        { id = "d2_big2_1", text = "An orc captain from Orgrimmar, who wanted it melted down for axe heads. I thought it was the finest end that armour could have had, and the hall agreed, because they cheered when the hammer fell." },
      },
      choices = {
        { text = "A good end for it.", next = "BACK" },
        { text = "Let me ask you something else, Cain.", next = "BACK" },
      },
    },
    d2_kodo = {
      lines = {
        { id = "d2_kodo_1", text = "Do they now? Then I'd have given a year of my life to call a kodo sale, with the beasts walking the ring and the whole hall shaking under them! You bring me a kodo, friend, and I'll find you a buyer, if it'll fit down the lift." },
      },
      choices = {
        { text = "It won't fit down the lift.", next = "BACK", reply = "Fine, I'll call it from the top of the lift, and shout down to the bidders. Nothing's impossible!" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Auctioneer Cain, at your service and anybody's. You bring me what you'd sell, you name a price to start, and the whole Horde gets a chance to outbid its neighbour. The house takes a small cut, and I take the pleasure of it." },
        { id = "hello_2", when = { metBefore = true }, text = "Auctioneer Cain! You know how it's done. A deposit down, a price named, and patience. Mostly patience." },
      },
      again = {
        { id = "hello_a1", text = "Another question on the block? Going once." },
        { id = "hello_a2", text = "There's a moment between lots, so speak up and speak loud." },
        { id = "hello_a3", text = "Yes, friend?" },
      },
      choices = {
        { text = "I'd like to see the auctions.", next = "BUSINESS" },
        { text = "You've a voice for a bigger hall.", next = "voice" },
        { text = "What sells best in the Undercity?", next = "lots" },
        { text = "There are a great many auctioneers on this ring.", next = "seven" },
        { text = "Who pays most for good pelts?", next = "pelts", when = { class = "HUNTER" } },
        { text = "What was Andorhal like on a market day?", next = "d2_andorhal" },
        { text = "What's the biggest sale you've called down here?", next = "d2_big" },
        { text = "My people trade kodo, not cattle.", next = "d2_kodo", when = { race = "Tauren" } },
        { text = "I'll bid another day.", next = "END" },
      },
    },
    voice = {
      lines = { { id = "voice_1", text = "I had the cattle ring at Andorhal, every market day for twenty years. Four hundred farmers, all shouting, and I could be heard at the back over a bull. Here it's all slips of paper and sealed bids. The trade's the same, but it's gone very quiet." } },
      choices = {
        { text = "You miss the shouting.", next = "voice2" },
        { text = "Paper bids are more orderly, surely.", next = "voice2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    voice2 = {
      lines = { { id = "voice2_1", text = "I miss a room deciding something together. You'd feel a price climb, like weather coming in. Two men who'd never spoken, bidding each other up over a heifer out of pure dislike. There's no dislike in a slip of paper. I call the big lots aloud anyway, to nobody." } },
      choices = {
        { text = "I'd have liked to hear the cattle ring.", next = "BACK", reply = "You'd have gone home with a cow you didn't want. Everyone did.", fx = { affinity = 1 } },
        { text = "The dead don't need theatre.", next = "BACK", reply = "The dead need it more than anybody, friend. What else have we got?" },
        { text = "I have another matter to ask about.", next = "BACK" },
      },
    },
    lots = {
      lines = { { id = "lots_1", text = "Cloth, by the bale, since half the city's bandaging the other half. Herbs for the apothecaries, who never bid against each other and so I suspect collusion. And anything enchanted goes in an hour. The slowest thing I ever sold was a wedding dress." } },
      choices = {
        { text = "Did the wedding dress sell in the end?", next = "lots2" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    lots2 = {
      big = true,
      lines = { { id = "lots2_1", text = "After a month. A deathguard bought it, a big silent woman, for the starting price. She comes past the stand in her armour every week and never says a word about it. I've wanted to ask what she did with it. Ought I to?" } },
      choices = {
        { text = "No. Some purchases are private.", next = "BACK", reply = "Quite so, quite so! An auctioneer sells the lot, and the reason isn't his.", fx = { align = { honor = 1 } } },
        { text = "Ask her. I'd want to know.", next = "BACK", reply = "So would I! I'll do it Friday, and if she flattens me, it's on your head.", fx = { align = { honor = -1 } } },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    seven = {
      lines = { { id = "seven_1", key = true, text = "Seven of us, and one hall's worth of goods between us, so it doesn't matter whose stand you use. Yarly's the quiet one, Epitwee's the quick one, and Naxxremis frightens people. I'm the loud one, in case that had escaped you." } },
      choices = {
        { text = "What is it about Naxxremis that frightens people?", next = "seven2" },
        { text = "It hadn't.", next = "BACK", reply = "Good! Then the voice still carries." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    pelts = {
      lines = { { id = "pelts_1", text = "The leatherworkers, on the first day of the week, when Arthur Moore sends his list round. List heavy hides on a Sunday night and you'll have three of them bidding by Monday noon. Never sell to the first offer. The first offer is only somebody testing whether you're tired." } },
      choices = {
        { text = "Sunday night. I'll remember.", next = "BACK", reply = "Do. And start low. A low start draws a crowd." },
        { text = "I have another matter to ask about.", next = "BACK" },
      },
    },
    seven2 = {
      lines = { { id = "seven2_1", text = "She was a bailiff, friend, and she's never stopped. I once watched her read the terms to a grown orc until he apologised. But I'll say this for her: in all my years on the ring, nobody's been cheated at her stand, buyer or seller, and I can't swear the same of every hall I've worked." } },
      choices = {
        { text = "Fear has its uses in a market.", next = "BACK", reply = "It keeps the thumbs off the scales, I'll give it that." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "A fine market. We want everything we had before, and we've all eternity to bid for it." } },
    advice = { { id = "tp_advice", text = "Never bid angry, and never bid thirsty. I've made my living off both." } },
    lordaeron = { { id = "tp_lordaeron", text = "Andorhal on market day. Don't ask me, friend. I could still call you the price of barley." } },
    goblins = { { id = "tp_goblins", text = "They taught the Horde to auction, and they take a cut of the cut. I admire the nerve." } },
    sylvanas = { { id = "tp_sylvanas", text = "I've never had a lot from the Royal Quarter. I'd call it in my best voice if I did." } },
    _none = { { id = "tp_none", text = "No bids on that one from me, friend. Try another stand." } },
  },
}

---------------------------------------------------------------------------
-- Auctioneer Epitwee: the fastest of the ring's auctioneers; does sums before the customer finishes speaking.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_epitwee", id = TODO_NPC("Auctioneer Epitwee"), name = "Auctioneer Epitwee", title = "Auctioneer",
  bible = "bibles/more_folk.md", role = "auctioneer", tier = "service",
  communities = { "undercity" }, temper = { "quick", "impatient" }, values = { "efficiency", "profit" },
  notices = { "purse", "profession" },
  impression = {
    first = "Auctioneer Epitwee works a stand on the Undercity's ring and finishes most people's sentences for them, usually with a number. She is quick and impatient and visibly pained by anyone who has not decided what they want.",
    third = "{name} met Auctioneer Epitwee, one of the auctioneers of the Undercity.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, a returning customer, good, you know what you want, I can tell, and it's on page three." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Decide quickly, please, or step aside; there's a queue, and you're it." },
    { id = "g_1", text = "Buying or selling? Quickly, please, since there's a queue even when there isn't." },
    { id = "g_2", when = { profession = { "Herbalism", "Mining", "Skinning" } }, text = "A gatherer. Good. You'll be selling. Stacks of twenty, priced by the stack, and don't round up." },
    { id = "g_3", when = { metBefore = true }, text = "Back at the counter. You took four minutes last time. Let's aim for three." },
  },

  notice = {
    { id = "n_1", cat = "purse", when = { money = { min = 1000000 } },
      text = "You've coin and you're dithering. Coin sitting in a purse earns nothing. Buy something or sell something." },
    { id = "n_2", cat = "profession", when = { profession = { "Herbalism", "Mining" } },
      text = "Your bags are full and unsorted. Sort before you reach the stand. I can't price a jumble." },
  },

  start = "hello",
  nodes = {
    d2_mistake = {
      lines = {
        { id = "d2_mistake_1", text = "Pricing what it cost them instead of what it's worth. A man spends a week hunting one hide, and he wants a week's wages for it, and nobody cares about his week, only the hide." },
      },
      choices = {
        { text = "That seems harsh.", next = "d2_mistake2" },
        { text = "And the second mistake?", next = "d2_mistake2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_mistake2 = {
      lines = {
        { id = "d2_mistake2_1", text = "Harsh is efficient. The second is listing too long, so the coin is tied up for two days when it could be working. List for the shortest time that will sell it, collect, and list the next thing, and you'll clear twice what the dreamers do." },
      },
      choices = {
        { text = "I'll remember that.", next = "BACK" },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    d2_goblins = {
      lines = {
        { id = "d2_goblins_1", text = "Constantly, and they're the only customers who're faster than I am. They list, they bid, they relist at a mark-up within the hour, and they never once ask me how it works, which I find very nearly beautiful." },
      },
      choices = {
        { text = "You admire them?", next = "d2_goblins2" },
        { text = "They'd make good clerks.", next = "d2_goblins2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_goblins2 = {
      lines = {
        { id = "d2_goblins2_1", text = "I admire the speed, not the ethics. A goblin will buy your lot and sell it back to you at twice the price, and he'll do it before you've left the ring, so watch your listings when the zeppelin's in." },
      },
      choices = {
        { text = "Noted.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    d2_potions = {
      lines = {
        { id = "d2_potions_1", text = "Healing draughts, always, because the Bulwark goes through them by the crate. Mana potions to the mages in the evening, when they've spent the day casting. Anything else, list it small and see what happens." },
      },
      choices = {
        { text = "Healing draughts it is.", next = "BUSINESS" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Auctioneer Epitwee. You list, they bid, the house takes its share, the rest is yours. That's the whole of it. If you've a question that isn't answered by that, ask it briskly." },
        { id = "hello_2", when = { metBefore = true }, text = "Epitwee. You know the terms. What are we doing today?" },
      },
      again = {
        { id = "hello_a1", text = "Next question." },
        { id = "hello_a2", text = "Yes? Briefly." },
        { id = "hello_a3", text = "Spit it out, then." },
      },
      choices = {
        { text = "Show me the listings.", next = "BUSINESS" },
        { text = "What's the hurry? You have forever.", next = "hurry" },
        { text = "How do I price what I sell?", next = "price" },
        { text = "How do you rate the other auctioneers?", next = "others" },
        { text = "Why stacks of twenty?", next = "stacks", when = { profession = { "Herbalism", "Mining", "Skinning" } } },
        { text = "What's the commonest mistake a seller makes?", next = "d2_mistake" },
        { text = "Do goblins use your stand?", next = "d2_goblins" },
        { text = "Do potions sell well down here?", next = "d2_potions", when = { profession = "Alchemy" } },
        { text = "Done. Good day.", next = "END" },
      },
    },
    hurry = {
      lines = { { id = "hurry_1", text = "That's exactly the mistake. Everyone down here thinks forever means there's no rush, so nothing gets done, and the city silts up. I decided when I woke that I'd treat every day as if it were short. I may be the only one in Undercity who hurries." } },
      choices = {
        { text = "That's a discipline, in its way.", next = "BACK", reply = "It's the only habit that survived the grave. Everything else I had to learn again." },
        { text = "What was your trade before?", next = "hurry2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hurry2 = {
      lines = { { id = "hurry2_1", text = "Clerk at the exchange in the capital. Grain futures. Forty contracts an hour, on a good day, and the bell at noon. There's no bell here. I had Graham Van Talen build me a small one, and I ring it for myself." } },
      choices = {
        { text = "A bell of your own. I respect that.", next = "BACK", reply = "Thank you. It rings in six minutes.", fx = { affinity = 1 } },
        { text = "You could try slowing down.", next = "BACK", reply = "I tried it for a week once. I counted ceiling stones. Never again." },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    price = {
      lines = { { id = "price_1", text = "Look at what's listed. Go a hair under the lowest, if you want it gone today. Go level, if you can wait. Never go over and hope, because hope isn't a price. And set a buyout. Half the Horde can't be troubled to bid." } },
      choices = {
        { text = "When is the best hour to list?", next = "price3" },
        { text = "And if nobody buys at all?", next = "price2" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    price2 = {
      lines = { { id = "price2_1", text = "You were wrong about what it's worth, and you've lost your deposit learning so. That's the cheapest lesson this stand offers. Cut the price by a tenth and list again. The market isn't insulting you. It doesn't know you exist." } },
      choices = {
        { text = "That's bracing advice.", next = "BACK", reply = "It's accurate. Bracing is extra." },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    others = {
      big = true,
      lines = { { id = "others_1", key = true, text = "Cain talks. Yarly thinks. Leeka chats with the customers as if they were guests. I've timed them. I clear half again as many lots as any of them. They say I'm rude. I say I'm respecting the customer's time. Which is it?" } },
      choices = {
        { text = "Respect. Time is the one thing worth saving.", next = "BACK", reply = "Precisely. You may come to the front of my queue.", fx = { align = { order = 1 } } },
        { text = "Rude. People aren't lots to be cleared.", next = "BACK", reply = "Hm. That's Leeka's line. She clears fewer lots.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    stacks = {
      lines = { { id = "stacks_1", text = "Make it easy to buy, and it gets bought. A crafter needs twenty, or forty, or sixty, and can do the sum in their head. List seventeen and they have to think, and a buyer who has to think moves on to the next line." } },
      choices = {
        { text = "Easy to buy. Understood.", next = "BACK", reply = "Good. That took under a minute. You're improving." },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    price3 = {
      lines = { { id = "price3_1", text = "Evening, when the zeppelin's in and the crafters have closed their stalls. They buy for the next day's work, and they're tired, and tired buyers use the buyout. Morning listings sit all day being undercut by people with nothing better to do." } },
      choices = {
        { text = "Evening. Noted.", next = "BACK", reply = "Good. Don't thank me, list something." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "Too slow, most of us. Death's made the whole nation unpunctual." } },
    advice = { { id = "tp_advice", text = "Decide before you reach the stand. Dithering costs you, and it costs the one behind you." } },
    goblins = { { id = "tp_goblins", text = "The only people who keep proper time. I'd hire one, if they came cheaper." } },
    lordaeron = { { id = "tp_lordaeron", text = "The exchange bell at noon. I can still hear it. That's all I miss, and I've replaced it." } },
    sylvanas = { { id = "tp_sylvanas", text = "She decides quickly and doesn't revisit it, and I approve of that more than I can say." } },
    _none = { { id = "tp_none", text = "No, and that's the whole of my answer, so who's next?" } },
  },
}

---------------------------------------------------------------------------
-- Auctioneer Leeka: the ring's friendliest auctioneer; treats every lot as news.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_leeka", id = TODO_NPC("Auctioneer Leeka"), name = "Auctioneer Leeka", title = "Auctioneer",
  bible = "bibles/more_folk.md", role = "auctioneer", tier = "service",
  communities = { "undercity" }, temper = { "sociable", "nosy" }, values = { "community", "gossip" },
  notices = { "race", "purse" },
  impression = {
    first = "Auctioneer Leeka runs a stand on the Undercity's ring and treats every listing as a piece of news about its owner. She is sociable and nosy, and she knows who is selling their sword and who has started buying silk.",
    third = "{name} met Auctioneer Leeka, one of the auctioneers of the Undercity.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, you're back! I see you've been selling silk; I won't ask why. Come tell me anyway." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Another listing? I'll take it, and I'll keep my opinions about it to myself." },
    { id = "g_1", text = "Hello, you! Come and lean on the stand and tell me what you're after. I've had nobody interesting all morning." },
    { id = "g_2", when = { race = { "Orc", "Troll", "Tauren" } }, text = "Ooh, one of the living. You'll have things from across the sea in those bags, I shouldn't wonder. Do let me see." },
    { id = "g_3", when = { metBefore = true }, text = "There you are! I was only wondering how you got on with that last lot." },
  },

  notice = {
    { id = "n_1", cat = "race", when = { race = "Troll" },
      text = "Is that a real tusk ring? Gold? Don't ever sell it, but if you do, sell it through me." },
    { id = "n_2", cat = "purse", when = { money = { max = 5000 } },
      text = "You're selling, I think, and you'd rather not be. It's all right. Half my best lots are things people would rather have kept." },
  },

  start = "hello",
  nodes = {
    d2_sources = {
      lines = {
        { id = "d2_sources_1", text = "Oh, everyone, love, though Eleanor Rusk is the best of them, since she sees every traveller on the ring. Merill Pleasance tells me which companies are growing, and Tawny Grisette tells me who's been in the damp corners, and I put it all together over a quiet afternoon." },
      },
      choices = {
        { text = "And what do you do with it all?", next = "d2_sources2" },
        { text = "You run a little intelligence network.", next = "d2_sources2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_sources2 = {
      lines = {
        { id = "d2_sources2_1", text = "Nothing, mostly! I keep it for the joy of knowing, and now and then I tell a customer which stand will sell their lot fastest. The deathstalkers have asked me twice, and I've told them twice that I only know about frocks and swords." },
      },
      choices = {
        { text = "Do they believe you?", next = "BACK", reply = "No, and they keep coming to buy frocks, which I take as a compliment." },
        { text = "Let me ask you something else, Leeka.", next = "BACK" },
      },
    },
    d2_trouble = {
      lines = {
        { id = "d2_trouble_1", text = "Once, when I hinted at a necklace a little too heavily and the owner's husband guessed it. It turned out she'd sold his mother's necklace to pay for a new sword, and the whole Trade Quarter heard them arguing about it." },
      },
      choices = {
        { text = "What happened after?", next = "d2_trouble2" },
        { text = "That's a hard lesson.", next = "d2_trouble2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_trouble2 = {
      lines = {
        { id = "d2_trouble2_1", text = "They made it up, and he bought it back off the winning bidder at twice the price, and they both stopped speaking to me for a month. I hint more gently now, and I never hint at jewellery." },
      },
      choices = {
        { text = "Wise of you.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    d2_own = {
      lines = {
        { id = "d2_own_1", text = "Only once, a music box from my old house, which I'd carried with me out of the grave. I listed it, and then I bid on it myself under another name, and Naxxremis made me pay the fee twice for my trouble." },
      },
      choices = {
        { text = "Did you keep it?", next = "BACK", reply = "I did. It doesn't play any more, but I keep it on the stand, and nobody's allowed to bid on it." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Auctioneer Leeka. I take in what people want rid of and find it somebody who wants it, and I do love to know the story in between. You can use any stand on the ring, but mine's the one where you'll be asked how you are." },
        { id = "hello_2", when = { metBefore = true }, text = "Leeka, as ever. Lean in, I've had a lot come through this week you'll not believe, and I can't tell you whose it was, so I'll only hint heavily." },
      },
      again = {
        { id = "hello_a1", text = "Nobody's rushing me. What's the news, then?" },
        { id = "hello_a2", text = "All ears, dear. Well, one and a half." },
        { id = "hello_a3", text = "Yes, dear?" },
      },
      choices = {
        { text = "Let me see the auctions.", next = "BUSINESS" },
        { text = "You read news in the listings?", next = "news" },
        { text = "What came through this week?", next = "hint" },
        { text = "Epitwee says you clear fewer lots than she does.", next = "epitwee", when = { heardLine = "uc_epitwee.others_1" } },
        { text = "What sells from across the sea?", next = "sea", when = { race = { "Orc", "Troll", "Tauren" } } },
        { text = "Who brings you your gossip?", next = "d2_sources" },
        { text = "Has your nosiness ever got you in trouble?", next = "d2_trouble" },
        { text = "Have you ever listed anything of your own?", next = "d2_own", when = { race = "Scourge" } },
        { text = "I'll be back, Leeka.", next = "END" },
      },
    },
    news = {
      lines = { { id = "news_1", text = "It's better than a town crier. When a deathguard lists her spare armour, she's been promoted or she's leaving. When an apothecary buys silk, he's courting, or he's got a new filter in mind. And when the same necklace comes through three times in a month, somebody's marriage is in a state." } },
      choices = {
        { text = "Who are your regulars?", next = "regulars" },
        { text = "Whose necklace?", next = "news2" },
        { text = "That's a great deal to know about your neighbours.", next = "news2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    news2 = {
      lines = { { id = "news2_1", text = "I never say whose. That's the rule. I hint, and people guess, and they're usually wrong, which keeps it harmless. Tawny Grisette guessed right once, and I had to give her a week's free listings to look surprised." } },
      choices = {
        { text = "Harmless gossip keeps a town together.", next = "BACK", reply = "That's just what I say! It's the mortar, dear.", fx = { affinity = 1 } },
        { text = "Gossip has a way of turning harmful.", next = "BACK", reply = "I know. I only hint. Mostly." },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    hint = {
      big = true,
      lines = { { id = "hint_1", text = "A set of child's clothes, never worn, and with them a silver rattle. Listed low, by someone who paid the deposit in exact coin and didn't look at me. I've not put it up yet. I can't decide if selling it is a kindness or a trespass. What would you do?" } },
      choices = {
        { text = "Sell it. They asked you to let it go.", next = "BACK", reply = "Yes. Yes, you're right. It's their choice, and I'm only the stand.", fx = { align = { order = 1 } } },
        { text = "Hold it a week. They may come back for it.", next = "BACK", reply = "I've been doing just that. I'll give it till the new moon.", fx = { align = { order = -1 }, trait = { kind = 1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    epitwee = {
      lines = { { id = "epitwee_1", text = "She's counted, has she? Of course she has. It's true, and I don't mind. She clears lots, and I keep customers. The ones she's hurried come along to me the next week, a bit flustered, and I ask after their mother." } },
      choices = {
        { text = "There's room for both ways.", next = "BACK", reply = "There is. Don't tell her I said so, she'd time it." },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    sea = {
      lines = { { id = "sea_1", text = "Anything with colour in it. Kalimdor silks, troll beads, those tauren blankets with the red weave. We've gone grey down here, dear, and people will pay silly money for a bit of orange. I had two Forsaken bid a whole gold over a kodo-hide drum, and neither can play." } },
      choices = {
        { text = "What would the dead want with a drum?", next = "sea2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    sea2 = {
      lines = { { id = "sea2_1", text = "To own something that came from under a sun, I think. It sits in a crypt somewhere, I expect, with a candle by it. One of them brings it out on feast days and taps it, very badly. I've heard him. It's the nicest sound in the quarter." } },
      choices = {
        { text = "Then the drum found a good home.", next = "BACK", reply = "A good home and a fair price. I do like it when a lot lands well." },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    regulars = {
      lines = { { id = "regulars_1", text = "Tawny Grisette, for one, who never buys and never sells and comes for the talk. Jonathan Chambers lists his slow bags with me. And there's a deathguard off the Bulwark who sells one Scourge trinket a week and sends the coin to an orphanage in Orgrimmar, of all places." } },
      choices = {
        { text = "A deathguard with a soft heart.", next = "BACK", reply = "Don't let on I told you. He thinks nobody's worked it out." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "Lonely, most of us, and too proud to say so. They come and lean on my stand instead." } },
    advice = { { id = "tp_advice", text = "Ask after people. It costs nothing, and you'd be amazed what you get back." } },
    lordaeron = { { id = "tp_lordaeron", text = "I kept the notice board in a market town. Births, deaths, lost cats. I've only changed the board." } },
    sylvanas = { { id = "tp_sylvanas", text = "Nothing of hers has ever come through an auction, and I'd know. Whatever she has, she keeps." } },
    goblins = { { id = "tp_goblins", text = "The ones in Orgrimmar send me the oddest lots. I think they do it to see my face." } },
    _none = { { id = "tp_none", text = "Haven't heard a word about that. Isn't it maddening? Tell me if you do." } },
  },
}

---------------------------------------------------------------------------
-- Auctioneer Naxxremis: the ring's stern auctioneer; never forgets a failed deposit.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_naxxremis", id = TODO_NPC("Auctioneer Naxxremis"), name = "Auctioneer Naxxremis", title = "Auctioneer",
  bible = "bibles/more_folk.md", role = "auctioneer", tier = "service",
  communities = { "undercity" }, temper = { "cold", "exacting" }, values = { "order", "justice" },
  notices = { "purse", "class" },
  impression = {
    first = "Auctioneer Naxxremis keeps a stand on the Undercity's ring and frightens most of her customers into perfect paperwork. She was a magistrate's bailiff in life and regards a contract as the nearest thing left to law.",
    third = "{name} met Auctioneer Naxxremis, one of the auctioneers of the Undercity.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, a client whose paperwork I trust. Sign here, and here, and we're finished in record time." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Sign every line, initial every page, and expect me to check each one twice." },
    { id = "g_1", text = "State your business plainly, and have your deposit in your hand when you do." },
    { id = "g_2", when = { metBefore = true }, text = "Your name is in the ledger from before. Your account is in order. See that it remains so." },
    { id = "g_3", when = { money = { max = 3000 } }, text = "You have barely the price of a deposit. I advise you to be very sure of what you list." },
  },

  notice = {
    { id = "n_1", cat = "purse", when = { money = { min = 1000000 } },
      text = "Wealth does not exempt you from the terms. I mention it because the wealthy so often suppose otherwise." },
    { id = "n_2", cat = "class", when = { class = "ROGUE" },
      text = "Keep your hands above the stand. I have recovered goods from quicker fingers than yours, and I recovered the fingers with them." },
  },

  start = "hello",
  nodes = {
    d2_writ = {
      lines = {
        { id = "d2_writ_1", text = "One. A widow in Brill, behind on her rent to a landlord who had raised it twice in a year. The law was on his side, so I served it, and I helped her carry her things out to the road." },
      },
      choices = {
        { text = "What became of her?", next = "d2_writ2" },
        { text = "You still followed the law.", next = "BACK", reply = "I did, and I carried her chair out myself. The law asked the first and nothing more." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_writ2 = {
      lines = {
        { id = "d2_writ2_1", text = "She took a room above the old Gallows' End, and died there in the plague, as did the landlord, as did I. We are all in this city now, so far as I know, and none of us has spoken of it since." },
      },
      choices = {
        { text = "Some debts end with the grave.", next = "BACK", reply = "They should. The ledger says otherwise, and I have learned to obey the ledger." },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    d2_books = {
      lines = {
        { id = "d2_books_1", text = "Nobody but me is permitted to touch them. Every deposit, every fee, every forfeit, entered in my own hand and checked against the Royal Quarter's receipts at the end of each week." },
      },
      choices = {
        { text = "Have you ever found an error?", next = "d2_books2" },
        { text = "That's a great deal of work.", next = "BACK", reply = "A great deal, and the only work in this hall that nobody can sing their way through." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    d2_books2 = {
      lines = {
        { id = "d2_books2_1", text = "Seven, in all, and six of them were Cain's, who adds in his head and sings the result. The seventh was mine, and I reported it to the Royal Quarter myself, and paid the shortfall from my own purse." },
      },
      choices = {
        { text = "Exacting, even with yourself.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_mercy = {
      lines = {
        { id = "d2_mercy_1", text = "Mercy is the magistrate's to give, not the bailiff's. I enforce the terms equally, so that a lord and a beggar lose the same deposit, and in this city that is the nearest thing to mercy anyone will offer you." },
      },
      choices = {
        { text = "We see it differently.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Auctioneer Naxxremis. The terms are these: a deposit, forfeit if your lot fails; a fee from the sale; payment in full, at once, from the winning bid. I did not write the terms. I see them kept." },
        { id = "hello_2", when = { metBefore = true }, text = "Naxxremis. You know the terms, and you have kept them so far. Proceed." },
      },
      again = {
        { id = "hello_a1", text = "Is there more?" },
        { id = "hello_a2", text = "Continue." },
        { id = "hello_a3", text = "Speak." },
      },
      choices = {
        { text = "Show me the listings.", next = "BUSINESS" },
        { text = "You speak like an officer of the court.", next = "law" },
        { text = "What becomes of failed deposits?", next = "fail" },
        { text = "Does anyone try to cheat the auction?", next = "cheats" },
        { text = "You'd take a thief's fingers?", next = "fingers", when = { class = "ROGUE" } },
        { text = "Did you ever serve a writ you regretted?", next = "d2_writ" },
        { text = "Who keeps the house's books?", next = "d2_books" },
        { text = "Law without mercy is only cruelty.", next = "d2_mercy", when = { class = "PALADIN" } },
        { text = "My account is in order. Farewell.", next = "END" },
      },
    },
    law = {
      lines = { { id = "law_1", text = "I was bailiff to the magistrate of Brill for nineteen years. I served writs and seized goods and saw sentences carried out. When I rose there was no magistrate and no court, and I found the auction house was the one place left with rules that bound everyone alike." } },
      choices = {
        { text = "The auction is your courtroom now.", next = "law2" },
        { text = "A people needs more law than a market's.", next = "law2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    law2 = {
      big = true,
      lines = { { id = "law2_1", text = "It needs it, and it has not got it. The Dark Lady's word is law, and beneath that there is only the strong and the useful. At this stand an orc, a tauren and a risen beggar pay the same fee to the copper. I call that justice of a small sort. Do you?" } },
      choices = {
        { text = "Yes. Equal terms are where justice begins.", next = "BACK", reply = "You understand why I will not bend them, for anyone.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "No. Fees aren't justice. Mercy matters more.", next = "BACK", reply = "Mercy is a magistrate's luxury. I was only ever the bailiff.", fx = { align = { order = -1 } } },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    fail = {
      lines = { { id = "fail_1", text = "They go to the house, and from the house to the Royal Quarter's treasury, less our keep. I enter each in a book with the date and the name. People say I never forget a failed deposit. They are mistaken only in thinking I rely on memory." } },
      choices = {
        { text = "Has anyone ever talked you out of a forfeit?", next = "fail2" },
        { text = "The book forgets nothing.", next = "BACK", reply = "Nothing, and unlike me it cannot be argued with." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    cheats = {
      lines = { { id = "cheats_1", text = "Weekly. They list a full stack and deliver nineteen. They bid, win, and plead poverty. A goblin once sold the same ring from three stands at once. I do not grow angry. I refer to the terms, and then I refer to Sergeant Rutger of the deathguard." } },
      choices = {
        { text = "What became of the goblin?", next = "cheats2" },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    cheats2 = {
      lines = { { id = "cheats2_1", text = "He paid each buyer in full, with a tenth over for the inconvenience, and he paid the house three forfeits. Then he thanked me. He said it was the first time in his career anyone had read his own small print back to him." } },
      choices = {
        { text = "You earned a goblin's respect. That's rare.", next = "BACK", reply = "I earned his compliance. The respect was his own affair." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    fingers = {
      lines = { { id = "fingers_1", text = "I would recover the goods. If the fingers are closed around them at the time, that is the thief's decision and not mine. I have never yet needed a second visit to the same hand." } },
      choices = {
        { text = "Then I'll keep mine to myself.", next = "BACK", reply = "That is the correct conclusion, and you reached it quickly. I note it in your favour." },
        { text = "I have another matter to ask about.", next = "BACK" },
      },
    },
    fail2 = {
      lines = { { id = "fail2_1", text = "One. A woman newly risen, who had listed her wedding ring at ten times its worth, not knowing how the house worked. The lot failed. The terms said forfeit. I paid her deposit back out of my own purse and entered it as received. The book is correct, and so, I think, was I." } },
      choices = {
        { text = "That was mercy, bailiff.", next = "BACK", reply = "It was bookkeeping. I will thank you to describe it so." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "A nation without a statute book. It troubles me more than the rot does." } },
    advice = { { id = "tp_advice", text = "Read the terms before you sign. No one does, and it is the whole of my work." } },
    lordaeron = { { id = "tp_lordaeron", text = "It had courts. Slow, pompous, and fair more often than not. I did not value them enough." } },
    sylvanas = { { id = "tp_sylvanas", text = "Her word is law. I serve it. I should prefer that it were written down." } },
    goblins = { { id = "tp_goblins", text = "They honour a contract to the letter and nowhere else. I can work with that." } },
    _none = { { id = "tp_none", text = "That is outside my jurisdiction." } },
  },
}

---------------------------------------------------------------------------
-- Auctioneer Rhyker: a tired, dry-humoured auctioneer who has seen every bad listing there is.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_rhyker", id = TODO_NPC("Auctioneer Rhyker"), name = "Auctioneer Rhyker", title = "Auctioneer",
  bible = "bibles/more_folk.md", role = "auctioneer", tier = "service",
  communities = { "undercity" }, temper = { "sardonic", "weary" }, values = { "honesty", "endurance" },
  notices = { "purse", "race" },
  impression = {
    first = "Auctioneer Rhyker works a stand on the Undercity's ring and has the patience of someone who has explained deposits ten thousand times. She is sardonic, a little weary, and more helpful than she pretends to be.",
    third = "{name} met Auctioneer Rhyker, one of the auctioneers of the Undercity.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you. Don't explain the deposit, I know you know it. Go on, I'll be quick." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Yes, there's a deposit. No, I'll not explain it a ten thousand and first time." },
    { id = "g_1", text = "Yes, this is the auction house. No, I can't tell you what it's worth. Yes, there's a deposit." },
    { id = "g_2", when = { metBefore = true }, text = "Back again. You're one of the ones who reads the listings first, so I've less to sigh about." },
    { id = "g_3", when = { race = { "Orc", "Troll", "Tauren" } }, text = "Welcome to the Undercity. The smell is the canal, the screaming is the Apothecarium, and the auction is here." },
  },

  notice = {
    { id = "n_1", cat = "purse", when = { money = { max = 5000 } },
      text = "Before you ask, no, you can't list on credit. I can see the question forming." },
    { id = "n_2", cat = "race", when = { race = "Orc" },
      text = "An orc. You lot at least say what you want and then stop talking. You've no idea how I value that." },
  },

  start = "hello",
  nodes = {
    d2_instead = {
      lines = {
        { id = "d2_instead_1", text = "Sitting somewhere quiet with a book I'll never finish, which is what I'd have said alive as well. But the Dark Lady needs coin moving, and I am apparently the only one patient enough to explain deposits to people who've just climbed out of the ground." },
      },
      choices = {
        { text = "You could leave the stand.", next = "d2_instead2" },
        { text = "A quiet corner and a book. Sounds nice.", next = "d2_instead2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    d2_instead2 = {
      lines = {
        { id = "d2_instead2_1", text = "And go where? Every corner of this city has someone in it asking a question. At least here I'm paid for my sighing, and the fee's always the same." },
      },
      choices = {
        { text = "I'll keep my questions short.", next = "BACK", reply = "You've kept them short so far. I'll put that in my book of small mercies." },
        { text = "Let me ask you something else, Rhyker.", next = "BACK" },
      },
    },
    d2_fav = {
      lines = {
        { id = "d2_fav_1", text = "The orcs, as I've said, and the hunters, who list their hides properly bundled and never ask what anything's worth. And the deathguard who listed his arm, actually, since he made my whole year with that." },
      },
      choices = {
        { text = "Did he ever come back?", next = "d2_fav2" },
        { text = "Strange things please you.", next = "BACK", reply = "Strange things sell, and that pleases me most of all." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    d2_fav2 = {
      lines = {
        { id = "d2_fav2_1", text = "Every month, with something new from the Bulwark, and he's never once asked for a refund. Last week it was a ghoul's jawbone, still snapping, and it sold to the apothecaries before I'd finished writing the label." },
      },
      choices = {
        { text = "The apothecaries buy everything.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    d2_troll = {
      lines = {
        { id = "d2_troll_1", text = "So I've noticed, and it's the only kind of haggling I don't mind, since a troll laughs when he loses. The goblins haggle like it's a war, and the Forsaken haggle like it's a funeral, and you lot haggle like it's a party." },
      },
      choices = {
        { text = "Life's short, mon. Laugh while you can.", next = "BACK", reply = "Easy for you to say. Mine's been over for a while." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Auctioneer Rhyker. I've been asked the same four questions every hour since this stand opened, so let me save us both the bother. Deposit, yes. Fee, yes. Refunds, no. And I've no idea why it didn't sell." },
        { id = "hello_2", when = { metBefore = true }, text = "Rhyker. Go on, then. You're not the worst I get." },
      },
      again = {
        { id = "hello_a1", text = "Let me guess: I've heard it before. Say it anyway." },
        { id = "hello_a2", text = "Mm?" },
        { id = "hello_a3", text = "Ask. I'm braced." },
      },
      choices = {
        { text = "Show me the auctions.", next = "BUSINESS" },
        { text = "What do people ask you most?", next = "four" },
        { text = "What's the worst listing you've seen?", next = "worst" },
        { text = "You seem tired of the work.", next = "why" },
        { text = "We say it and stop. Talk wastes daylight.", next = "orc", when = { race = "Orc" } },
        { text = "What would you rather be doing?", next = "d2_instead" },
        { text = "Do you have any favourite customers?", next = "d2_fav" },
        { text = "Trolls haggle for the fun of it, you know.", next = "d2_troll", when = { race = "Troll" } },
        { text = "No more questions. Farewell.", next = "END" },
      },
    },
    four = {
      lines = { { id = "four_1", text = "\"What's this worth?\" As if I'd tell them, and not buy it myself. \"Why didn't it sell?\" Because you asked a gold for a cracked buckler. \"Can I have my deposit back?\" No. And my favourite, \"Is this the bank?\" There are four bankers, in a booth, with a sign." } },
      choices = {
        { text = "Do people truly mistake you for the bank?", next = "bank" },
        { text = "And yet you answer them.", next = "four2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    four2 = {
      lines = { { id = "four2_1", text = "Every time. I sigh first, that's my fee. Then I tell them the price is whatever the next fool pays, and that the bank is behind them. Nobody else on this ring will tell a beginner the truth. Cain sells them a dream and Epitwee sells them a stopwatch." } },
      choices = {
        { text = "You're kinder than you let on.", next = "BACK", reply = "Keep your voice down. I've a reputation.", fx = { affinity = 1 } },
        { text = "A sigh is a poor welcome.", next = "BACK", reply = "It's an honest one. They'll get worse from the market." },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    worst = {
      lines = { { id = "worst_1", text = "A man listed his own left arm. It had come off at the Bulwark and he thought an apothecary might want it. Starting bid, four silver. I told him it was against the terms. He asked which term. I had to go and look." } },
      choices = {
        { text = "Was there a term against it?", next = "worst2" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    worst2 = {
      lines = { { id = "worst2_1", text = "No. So I listed it. It sold in an hour, to a bidder I shan't name, for nine silver. He was very pleased. He's since asked about the other one, and I've told him to think carefully." } },
      choices = {
        { text = "The Undercity never disappoints.", next = "BACK", reply = "It never does. It only lowers what you expect." },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    why = {
      big = true,
      lines = { { id = "why_1", text = "I'm tired of people, not of the work. The work's clean. A thing has a price, or it hasn't. People want it to mean something as well, that they were clever, or cheated, or lucky. I keep telling them it's only a number. Am I wrong to?" } },
      choices = {
        { text = "No. Tell them the truth, even if it stings.", next = "BACK", reply = "Good. I'll go on sighing with a clear conscience.", fx = { align = { honor = 1 } } },
        { text = "Yes. Let them have their small victories.", next = "BACK", reply = "Hm. Leeka says that too. Perhaps I'll let one of them feel clever, on Fridays.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    orc = {
      lines = { { id = "orc_1", text = "I could weep for joy, if I'd still the means. An orc comes up, says \"sell this,\" puts down the deposit, and leaves. It's like a cool cloth on the forehead." } },
      choices = {
        { text = "Then sell this, Rhyker.", next = "BACK", reply = "Ha. Deposit first. There, you see? Lovely." },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    bank = {
      lines = { { id = "bank_1", text = "Daily. I've pointed at the Montagues so often my arm's grown used to the position. William Montague sends me a candle every Winter Veil by way of apology. I send him back a list of everyone who asked, in order, with the hour." } },
      choices = {
        { text = "That's almost a friendship.", next = "BACK", reply = "It's a correspondence. In this city that's as near as makes no odds." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "We complain a great deal, for people with nothing left to lose. I include myself." } },
    advice = { { id = "tp_advice", text = "It's worth what somebody pays. That's all the wisdom I've got, and it's free." } },
    lordaeron = { { id = "tp_lordaeron", text = "I sold tickets at a theatre. Same questions. \"Is this the play?\" Yes. It was always the play." } },
    goblins = { { id = "tp_goblins", text = "They invented the deposit. I'd thank them, but they'd charge me." } },
    sylvanas = { { id = "tp_sylvanas", text = "She's never once asked me what anything's worth. A woman who knows her own mind." } },
    _none = { { id = "tp_none", text = "Not a clue. And no, that isn't the bank either." } },
  },
}

---------------------------------------------------------------------------
-- Auctioneer Tricket: the ring's magpie auctioneer; loves the rare lots and bids on them herself.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_tricket", id = TODO_NPC("Auctioneer Tricket"), name = "Auctioneer Tricket", title = "Auctioneer",
  bible = "bibles/more_folk.md", role = "auctioneer", tier = "service",
  communities = { "undercity" }, temper = { "bright", "acquisitive" }, values = { "novelty", "profit" },
  notices = { "profession", "purse" },
  impression = {
    first = "Auctioneer Tricket runs a stand on the Undercity's ring and cannot hide her delight when something rare comes across it. She has an eye like a magpie's, and it is an open secret that she bids on her own favourite lots.",
    third = "{name} met Auctioneer Tricket, one of the auctioneers of the Undercity.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you! You always bring me something lovely. What's in the bag today, then?" },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back with more to sell? Whatever you're listing, I'm sure I won't want to bid on it." },
    { id = "g_1", text = "Ooh, what have you brought me? Is it shiny? Do say it's shiny." },
    { id = "g_2", when = { profession = { "Enchanting", "Engineering", "Alchemy" } }, text = "A maker of things! You're my favourite kind. What's in the bag? I'll tell you in a breath whether it's rare." },
    { id = "g_3", when = { metBefore = true }, text = "Welcome back, welcome back! Have you found anything odd since? You've the look of someone who finds odd things." },
  },

  notice = {
    { id = "n_1", cat = "profession", when = { profession = "Enchanting" },
      text = "There's something in your pack humming. A wand? No, don't tell me, let me guess. Lesser magic, oak core. Am I close?" },
    { id = "n_2", cat = "purse", when = { money = { min = 1000000 } },
      text = "Now that's a purse that could outbid me. I'll have to be careful which lots I point out to you." },
  },

  start = "hello",
  nodes = {
    d2_hope = {
      lines = {
        { id = "d2_hope_1", text = "A Thalassian circlet, from Quel'Thalas, with the gems still in it. The elves fled south when the Scourge came through, and they left a great many beautiful things behind, and one day a deathguard is going to bring one to my stand." },
      },
      choices = {
        { text = "And then you'll bid on it.", next = "d2_hope2" },
        { text = "Quel'Thalas is a long way off.", next = "d2_hope2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    d2_hope2 = {
      lines = {
        { id = "d2_hope2_1", text = "I will, and I'll lose, because Bethor Iceshard's people will want it for the magic in it. But I'll have held it first, and turned it in the light, and that's the part I'm really after." },
      },
      choices = {
        { text = "A magpie's honest wish.", next = "BACK", reply = "I've been called worse, and usually by Leeka." },
        { text = "Let me ask you something else, Tricket.", next = "BACK" },
      },
    },
    d2_hoard = {
      lines = {
        { id = "d2_hoard_1", text = "In a crypt behind the Rogues' Quarter, in a row of little boxes with a label on every one. Nobody else knows where, so don't tell anyone, though I suppose I've just told you, haven't I?" },
      },
      choices = {
        { text = "What's the best thing in there?", next = "d2_hoard2" },
        { text = "Your secret's safe.", next = "BACK", reply = "Of course it is, or I'd never have let it slip. Mostly I know it." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    d2_hoard2 = {
      lines = {
        { id = "d2_hoard2_1", text = "A silver thimble from Stratholme, with a tiny crest on it, which I won for four coppers because nobody else noticed it. It's worth nothing at all and I love it more than anything I've ever owned." },
      },
      choices = {
        { text = "Worth more than coin, then.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    d2_dalaran = {
      lines = {
        { id = "d2_dalaran_1", text = "Now and again, and they're always lovely. A wand with the Violet Eye on it, a scroll case, once a mage's spectacles that made everything look slightly purple. Bethor's people outbid everyone, so I'd tell you to sell rather than buy." },
      },
      choices = {
        { text = "I'll keep an eye out.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Auctioneer Tricket! You list, they bid, the house takes a nibble. That's the dull part. The good part is that every strange and lovely thing in the Horde passes over this stand sooner or later, and I get to hold it first." },
        { id = "hello_2", when = { metBefore = true }, text = "Tricket, yes! Come and see. There's a lot up today that I've been turning over all morning, and I oughtn't to tell you which, so I shan't. It's the third one down." },
      },
      again = {
        { id = "hello_a1", text = "Got anything rare for me?" },
        { id = "hello_a2", text = "Eyes on the listings, ears on you. Go ahead." },
        { id = "hello_a3", text = "Yes, yes?" },
      },
      choices = {
        { text = "Show me the listings.", next = "BUSINESS" },
        { text = "What's the rarest thing you've handled?", next = "rare" },
        { text = "They say you bid on your own lots.", next = "own" },
        { text = "How do you tell rare from common?", next = "eye" },
        { text = "Lesser magic, yes. How did you know?", next = "wand", when = { profession = "Enchanting" } },
        { text = "What are you hoping will turn up?", next = "d2_hope" },
        { text = "Where do you keep what you win?", next = "d2_hoard" },
        { text = "Do Dalaran trinkets come across the stand?", next = "d2_dalaran", when = { class = "MAGE" } },
        { text = "I'll bring you something shiny.", next = "END" },
      },
    },
    rare = {
      lines = { { id = "rare_1", text = "A music box out of Stratholme, the size of a walnut, that played a tune nobody in the hall could name. The enamel was perfect. It went for forty gold to a bidder in Orgrimmar, and I held it for the whole two days and wound it every hour." } },
      choices = {
        { text = "You'd have liked to keep it.", next = "rare2" },
        { text = "Forty gold for a walnut that sings.", next = "rare2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    rare2 = {
      lines = { { id = "rare2_1", text = "I bid thirty-eight. I haven't got forty, I've never had forty. I think about it most days. Some orc has it on a shelf between two skulls and winds it for his children, and I've decided that's a good end for it. I've nearly decided." } },
      choices = {
        { text = "It's being heard. That's what it was for.", next = "BACK", reply = "Yes. Yes, that's the right way to think of it. Thank you.", fx = { affinity = 1 } },
        { text = "You should never fall for the stock.", next = "BACK", reply = "I know. I do it weekly. It's why I took the job." },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    own = {
      big = true,
      lines = { { id = "own_1", text = "Who says? Leeka. It's Leeka. Well, it's true. There's no term against it, I asked Naxxremis, and she looked for an hour. I pay the same as anyone. But I do see the lots first. Is that cheating, do you think?" } },
      choices = {
        { text = "No. You pay fair coin like anyone else.", next = "BACK", reply = "Exactly! And I lose more often than I win, which surely proves it.", fx = { align = { honor = -1 } } },
        { text = "Yes. First sight is an unfair edge.", next = "BACK", reply = "Oh. Hm. I suppose it is, a bit. I could wait an hour before bidding. A quarter hour.", fx = { align = { honor = 1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    eye = {
      lines = { { id = "eye_1", text = "Weight, first. Real things are heavier than they look and fakes are lighter. Then the wear. A thing that's been loved is worn where a thumb goes. And the smell. Old silver smells of nothing, and new silver smells of the polish some goblin used to age it." } },
      choices = {
        { text = "Who buys the rare lots?", next = "buyers" },
        { text = "You've caught goblin fakes, then.", next = "eye2" },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    eye2 = {
      lines = { { id = "eye2_1", text = "Dozens. There's one in Booty Bay who ages brass in bat droppings and sells it as elven. I send each piece back with a note saying which bat. He's begun writing back. We're nearly friends, and he's getting better, which worries me." } },
      choices = {
        { text = "A rival who improves is a compliment.", next = "BACK", reply = "Isn't it? I've kept his best fake. It's quite lovely." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    wand = {
      lines = { { id = "wand_1", text = "The hum! Oak hums low and steady, and anything fancier sings higher. And lesser magic has a little flutter in it, like a moth. I've held ten thousand wands. Thaddeus Webb tests me with a blindfold on feast days, and I've only missed twice." } },
      choices = {
        { text = "That's a remarkable ear.", next = "BACK", reply = "It's a greedy one. It wants to hear all of them." },
        { text = "I have another matter to ask about.", next = "BACK" },
      },
    },
    buyers = {
      lines = { { id = "buyers_1", text = "Bethor Iceshard's people, for anything out of Dalaran. The apothecaries, if it's a skull or a jar. Salazar Bloch for books, and he always bids once, high, and never again. And a troll witch doctor in Orgrimmar who outbids me on every single mask." } },
      choices = {
        { text = "You've a nemesis across the sea.", next = "BACK", reply = "I have! I've never met him. I think I'd like him enormously." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "We lost everything we owned in a night. Of course we love things now. I don't see why anyone's surprised." } },
    advice = { { id = "tp_advice", text = "If you love it, don't list it. I've watched people cry at this stand, and I'm no use with crying." } },
    lordaeron = { { id = "tp_lordaeron", text = "My mother had a cabinet of thimbles. Two hundred. I can't think where even one of them is." } },
    goblins = { { id = "tp_goblins", text = "Cheats and artists. I can never decide which, and neither can they." } },
    sylvanas = { { id = "tp_sylvanas", text = "They say her quarters are bare as a barracks. I can't imagine it. Not one shiny thing?" } },
    _none = { { id = "tp_none", text = "Haven't seen it! But if it turns up, bring it to my stand first, won't you?" } },
  },
}

---------------------------------------------------------------------------
-- Auctioneer Yarly: the quiet auctioneer; watches prices like weather and keeps a record of them.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_yarly", id = TODO_NPC("Auctioneer Yarly"), name = "Auctioneer Yarly", title = "Auctioneer",
  bible = "bibles/more_folk.md", role = "auctioneer", tier = "service",
  communities = { "undercity" }, temper = { "quiet", "thoughtful" }, values = { "patience", "knowledge" },
  notices = { "purse", "class" },
  impression = {
    first = "Auctioneer Yarly keeps the quietest stand on the Undercity's ring and watches prices the way a farmer watches the sky. He says little, writes a good deal in a long narrow book, and is usually right about what copper bars will cost next week.",
    third = "{name} met Auctioneer Yarly, one of the auctioneers of the Undercity.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my favorite customer. Copper's rising, I'd say, and I'd only tell you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. List your lot. I've written you down already." },
    { id = "g_1", text = "Good day. Take your time, since the prices will still be here when you've thought it over." },
    { id = "g_2", when = { metBefore = true }, text = "Hello again. Linen's up a little since you came, if that's any use to you." },
    { id = "g_3", when = { profession = { "Mining", "Herbalism", "Skinning", "Tailoring" } }, text = "You gather, or you craft. Then you'll want to know that the smiths are buying this week, and the tailors aren't." },
  },

  notice = {
    { id = "n_1", cat = "purse", when = { money = { min = 500000 } },
      text = "You've capital. Hold some back. There's always a week when everything's cheap, and it's never the week you've spent it all." },
    { id = "n_2", cat = "class", when = { class = "MAGE" },
      text = "Hey, a mage! You could carry goods from Orgrimmar's hall to ours faster than a zeppelin. I'm surprised more of you don't trade on the difference." },
  },

  start = "hello",
  nodes = {
    d2_month = {
      lines = {
        { id = "d2_month_1", text = "That bandages are steady and arrows are climbing, which means the Deathguard are patrolling more than fighting. And that silk is thin, so the tailors are waiting on spiders, and the spiders in Silverpine are winning." },
      },
      choices = {
        { text = "You can see all that in the figures?", next = "d2_month2" },
        { text = "That's a fine forecast.", next = "d2_month2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    d2_month2 = {
      lines = {
        { id = "d2_month2_1", text = "I can see the shape of it. The figures don't tell me why, only that something has changed, and I watch for the week the shape breaks. That's when it's worth knowing who's selling and who's buying." },
      },
      choices = {
        { text = "I'll ask you again next month.", next = "BACK" },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    d2_others = {
      lines = {
        { id = "d2_others_1", text = "Stockton, on the other side of the ring, though he keeps his in his head and talks about it. We compare notes now and then, quietly, and he's usually right about the cause and I'm usually right about the timing." },
      },
      choices = {
        { text = "Between you, you'd have it all.", next = "d2_others2" },
        { text = "He talks, you write.", next = "d2_others2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    d2_others2 = {
      lines = {
        { id = "d2_others2_1", text = "We would, if we agreed about anything. He thinks the market is a story and I think it's a tide, and we've argued about it for a year without either of us raising our voice, which is a very Undercity way to argue." },
      },
      choices = {
        { text = "A civil rivalry.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_herb = {
      lines = {
        { id = "d2_herb_1", text = "Peacebloom is down, so hold it. Briarthorn is up, because the Society's brewing again, so sell it this week. And Kingsblood never falls far, so it's a safe thing to sit on if you need to wait." },
      },
      choices = {
        { text = "Briarthorn this week, then.", next = "BUSINESS" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "hello_1", key = true, text = "Auctioneer Yarly. I take listings and bids like the other six. I also keep a record of what things sell for, day by day. Nobody asked me to. I find that prices make more sense written down than they do shouted." },
        { id = "hello_2", when = { metBefore = true }, text = "Yarly. I've nothing new to tell you, except that silk is thin on the stands and wool's plentiful. Make of it what you will." },
      },
      again = {
        { id = "hello_a1", text = "Something else you'd know? The bids will wait a moment for you." },
        { id = "hello_a2", text = "Take your time." },
        { id = "hello_a3", text = "Yes?" },
      },
      choices = {
        { text = "Show me the listings.", next = "BUSINESS" },
        { text = "What's in that long book?", next = "book" },
        { text = "You watch prices like weather.", next = "weather" },
        { text = "Cain calls you the quiet one.", next = "cain", when = { heardLine = "uc_cain.seven_1" } },
        { text = "Trade on the difference between halls?", next = "mage", when = { class = "MAGE" } },
        { text = "What does your book say about this month?", next = "d2_month" },
        { text = "Does anyone else keep figures like yours?", next = "d2_others" },
        { text = "What should an herbalist sell right now?", next = "d2_herb", when = { profession = "Herbalism" } },
        { text = "Thank you for the forecast, Yarly.", next = "END" },
      },
    },
    book = {
      lines = { { id = "book_1", text = "Every sale across my stand since I opened it. The date, the lot, the price. Copper bars, linen bolts, peacebloom by the stack. I'm on the fourth volume. It's very dull, line by line, and when you turn the pages quickly it's the history of the war." } },
      choices = {
        { text = "How is it the history of the war?", next = "book2" },
        { text = "That's a strange thing to keep.", next = "BACK", reply = "Strange to you, perhaps. To me it's the only honest history this city has." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    book2 = {
      lines = { { id = "book2_1", text = "Linen cloth doubled the week the Scourge pushed at the Bulwark, because of the bandages. Iron tripled when the Warchief sent to arm Tarren Mill. And there was a month when nobody listed herbs from the Plaguelands at all, and I knew before the criers did that the gatherers weren't coming back." } },
      choices = {
        { text = "You saw the losses in the prices.", next = "book3" },
        { text = "I have another matter to ask about.", next = "BACK" },
      },
    },
    book3 = {
      big = true,
      lines = { { id = "book3_1", text = "Three days before anyone said it aloud. I didn't tell the captains. I'm an auctioneer, and it was only a gap in a column. I've wondered since whether a man who notices a thing is bound to say so. What do you think?" } },
      choices = {
        { text = "Yes. If you see it, you must speak.", next = "BACK", reply = "I've come round to that. I've started sending the Royal Overseer a page each week.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "No. Your work is the stand, not the war.", next = "BACK", reply = "A comfortable answer, isn't it? I took it for years, and I've stopped trusting it.", fx = { align = { honor = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    weather = {
      lines = { { id = "weather_1", text = "It is weather. Nobody controls it, everybody complains of it, and if you watch long enough you can say that it'll likely rain. Copper's cheap in the first week of the month, when the new miners come up from Deathknell. Buy then, sell in the third." } },
      choices = {
        { text = "What's the oddest pattern in your book?", next = "weather2" },
        { text = "First week, buy copper. I'll remember.", next = "BACK", reply = "Do. It's held true eleven months running. I make no promise for the twelfth." },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    cain = {
      lines = { { id = "cain_1", text = "He's right. Cain sells the excitement, and it's a real thing, I don't mock it. I sell the afternoon after, when you've got the item home and wonder what you paid. Somebody ought to stand at that end." } },
      choices = {
        { text = "The quiet end has its uses.", next = "BACK", reply = "It has. It's where the regulars end up." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    mage = {
      lines = { { id = "mage_1", text = "Runecloth is dearer here than in Orgrimmar, most weeks, by a fifth. Peacebloom's the other way about. A mage with a portal and a full pack could do very nicely, carrying each to where it's wanted. It's honest. You'd only be selling the walk." } },
      choices = {
        { text = "I'll think on it. A portal's cheap enough.", next = "BACK", reply = "Check my book before you go. I'll tell you which way the gap runs today." },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    weather2 = {
      lines = { { id = "weather2_1", text = "Candles. Every time the Bulwark takes losses, candles sell out within the day, and Eleanor Rusk can't keep them on her counter. Nobody here needs the light. I've never asked what they're lit for, but I mark the days in the margin, and I buy one myself." } },
      choices = {
        { text = "The city mourns in its own way.", next = "BACK", reply = "Quietly, and it shows in the column before it shows anywhere else." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forsaken = { { id = "tp_forsaken", text = "A patient people. We ought to be good at markets. Mostly we're too sad to watch them properly." } },
    advice = { { id = "tp_advice", text = "Write the price down when you buy. You'll never remember it truly, and you'll always remember it kindly." } },
    lordaeron = { { id = "tp_lordaeron", text = "I kept the tithe rolls for a country parish. Columns of barley. It was good training." } },
    goblins = { { id = "tp_goblins", text = "They understand a market better than anyone, and trust it less. I think the two go together." } },
    sylvanas = { { id = "tp_sylvanas", text = "Her quartermasters buy steadily and never in a panic. That tells me more about her than any speech." } },
    _none = { { id = "tp_none", text = "I've no record of that. I'd rather not guess." } },
  },
}

