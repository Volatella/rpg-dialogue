-- Abigail Sawyer, bowyer at the Sepulcher. Voice: bibles/sawyer.md
-- Makes bows from Silverpine's own trees and judges every customer by their draw.
local P = RPGDialogueAPI:Pack("rpgd.silverpine")
local TODO_NPC = P.TODO_NPC

P:NPC {
  key = "abigail_sawyer", id = TODO_NPC("Abigail Sawyer"), name = "Abigail Sawyer", title = "Bowyer",
  bible = "bibles/sawyer.md", role = "vendor", tier = "service",
  communities = { "sepulcher" }, temper = { "brisk" }, values = { "craft", "practical" },
  notices = { "class", "race" },
  impression = {
    first = "She checks a customer's arms before she checks their purse.",
    third = "{name} met Abigail Sawyer, the Sepulcher's bowyer.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again, and holding that bow just the way I showed you. Come and try the new draw I've been stringing." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I'll string your bow and take your coin, but keep your hands well away from my drying rack." },
    { id = "g_shop", text = "Bows, strings and arrows, all made here, and all made properly. Mind the drying rack behind you." },
    { id = "g_back", when = { metBefore = true }, text = "Back again? Let me see how you've been holding that bow, because I can always tell." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "Your shoulders have filled out since you were last here, so you'll want a heavier draw, and I happen to have one." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter, at last, and not another warrior who wants a bow to hang on the wall. Come and feel the difference between my stock and the rubbish you've been using." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A troll! Your people have the longest arms I've ever fitted a bow to, and I've never once had a troll complain that the draw was too heavy." },
  },

  start = "hello",
  nodes = {
    ap_teach = {
      lines = {
        { id = "apt_default", narr = "She glances at a half-finished stave leaning against the rack.", text = "One, a deathguard named Corwin who came to me after a gnoll took two fingers off his left hand. He can't draw a bow any longer, but he can still tiller one, and he has more patience than I ever did. The trouble is that he wants to teach the next one himself, and I'm not sure he's ready." },
      },
      choices = {
        { text = "What does a bowyer's apprentice learn first?", next = "ap_te_first" },
        { text = "How does a man with eight fingers learn tillering?", next = "ap_te_hands" },
        { text = "Keep the craft close. A master chooses who learns it.", next = "ap_te_close", fx = { align = { order = 1 } } },
        { text = "Let him teach anyone willing. The Sepulcher needs bows.", next = "ap_te_open", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ap_te_first = {
      lines = {
        { id = "apte_first", text = "To split a stave along the grain and not across it, which takes most people a month and a dozen good billets of yew. My father made me watch for a whole winter before he let me hold the froe, and I thought him cruel. I've never ruined a stave since." },
      },
      choices = {
        { text = "A winter of watching seems a long apprenticeship.", next = "BACK", reply = "Long, and worth every cold morning. I've told Corwin so, and he only laughed at me.", fx = { affinity = 1 } },
        { text = "I'd like to turn to something else.", next = "BACK" },
      },
    },
    ap_te_hands = {
      lines = {
        { id = "apte_hands", text = "Slowly, and by finding out that tillering is more about the eye than the hands. He sets the stave on the tree, pulls it a few inches with a cord, and stares at the curve until I want to throw something at him. His limbs come out more even than mine, which I'll deny if you repeat it." },
      },
      choices = {
        { text = "Your secret is safe with me, Abigail.", next = "BACK", reply = "Good. He's insufferable enough already.", fx = { affinity = 1 } },
        { text = "Can we speak of something else?", next = "BACK" },
      },
    },
    ap_te_close = {
      lines = {
        { id = "apte_close", narr = "She nods once, sharply.", text = "That's how my father kept it, and his father before him, and nobody in Lordaeron ever bought a Sawyer bow that broke. A craft handed to anyone who asks gets handed on badly, and a bad bow kills its archer. I'll choose who Corwin teaches, at least until I trust his eye." },
      },
      choices = {
        { text = "A careful master makes careful bows.", next = "BACK" },
        { text = "Let me ask about another matter.", next = "BACK" },
      },
    },
    ap_te_open = {
      lines = {
        { id = "apte_open", text = "You sound like Corwin, and you may both be right, which irritates me. Half the deathguards on the Ambermill road are shooting with bows they found in dead men's houses, and any bow of ours would be better than those. Perhaps I'll let him take one pupil, if he makes them split staves for a month first." },
      },
      choices = {
        { text = "A month of splitting staves seems fair.", next = "BACK", reply = "It's more than fair. It's how I learned, and look how well I turned out." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w3_rack = {
      lines = {
        { id = "w3_rack_1", text = "Staves from the lakeside yews, and they'll stay there till midsummer, because a stave that's hurried will twist on you in a year. The deathguards keep asking when they'll be ready, and I keep telling them when the wood says so." },
      },
      choices = {
        { text = "How do you know when the wood says so?", next = "w3_wood" },
        { text = "Midsummer's a long wait.", next = "BACK", reply = "Long, and worth it. A bow made in a hurry fails in a hurry, usually when a worgen is halfway up the bank." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w3_wood = {
      lines = {
        { id = "w3_wood_1", text = "By the weight, and by the colour of the heartwood at the end, and by a little tap with a knuckle. My father could tell by smell, but I never learned that, and now I can't smell anything at all, so I tap." },
      },
      choices = {
        { text = "Tapping seems to work. Something else.", next = "BACK" },
      },
    },
    d2_guns = {
      lines = {
        { id = "d2_guns_1", text = "A gun tells the whole forest where you are, and a deathstalker's trade is that nobody knows where she is. Faerleia's people creep into Pyrewood at night. One shot and every worgen in the village would come down on them." },
      },
      choices = {
        { text = "And in an open fight?", next = "d2_guns2" },
        { text = "Quiet kills, quiet folk. Makes sense.", next = "BACK", reply = "It does, until the fight turns open. Then I'd want a goblin rifle, if I lived long enough to reload it." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    d2_guns2 = {
      lines = {
        { id = "d2_guns2_1", text = "In an open fight, the gun, and I'll say so to anyone who asks. A goblin rifle will knock a worgen down where my best bow only annoys it, but you have to be alive long enough to reload, and that's the trouble." },
      },
      choices = {
        { text = "Honest of you, for a bowyer.", next = "BACK", reply = "I'd rather lose a sale than lose a customer, and the dead ones don't come back to complain." },
        { text = "I have another question for you, then.", next = "BACK" },
      },
    },
    d2_buyers = {
      lines = {
        { id = "d2_buyers_1", text = "The Deathguard on the Ambermill road, who shoot at the Dalaran wizards from behind the trees, and the odd hunter passing south toward Hillsbrad. The orcs who come through buy the heaviest draw I have and break it inside a week." },
      },
      choices = {
        { text = "Break it how?", next = "d2_buyers2" },
        { text = "Orcs aren't gentle with anything.", next = "BACK", reply = "Not with bows, at least. They draw past the point I tell them to stop, every one of them, so now I make their staves thicker than any sensible bow ought to be." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    d2_buyers2 = {
      lines = {
        { id = "d2_buyers2_1", text = "By drawing past the point I told them to stop, every one of them, as though the bow were being rude to them. I've started making their staves thicker than any sensible bow ought to be, and they've started bringing them back less often." },
      },
      choices = {
        { text = "Clever of you.", next = "BACK" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    d2_tauren = {
      lines = {
        { id = "d2_tauren_1", text = "Not too big, only bigger than anything this forest grows straight. I'd need a yew from the lake shore that's been left alone for a hundred years, and the gnolls have cut most of those for their fires." },
      },
      choices = {
        { text = "Then I'll keep my own bow for now.", next = "BACK" },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Abigail Sawyer, bowyer to the Sepulcher. The deathstalkers need something that kills quietly at a distance, and a bow is quieter than any gun the goblins ever sold." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "A hunter, and not a moment too soon, because I've a rack of good bows going to waste on deathguards who hold them like brooms. Tell me what you're hunting, and I'll tell you what you need." },
        { id = "h_warrior", when = { class = { "WARRIOR", "ROGUE" } },
          text = "You'll want something to throw at the worgen before they reach you, I expect, and I'd say that's wise. Even a fighter should be able to put an arrow in a wolf's eye." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "A tauren, and with arms like that, I'd have to make you a bow from a whole tree. I'm not complaining, mind, because it's a challenge, and I miss those." },
      },
      again = {
        { id = "h_again", text = "Talk while the glue dries." },
        { id = "h_again2", text = "I can talk and string a bow at once." },
      },
      choices = {
        { text = "A bowyer should tell a buyer when a draw is too heavy.", next = "BACK", reply = "I always do, even when it costs me the sale. A torn shoulder never made anyone a better shot.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell them the heavy bow anyway. Their shoulder is their problem.", next = "BACK", reply = "And then their arrow flies wide and the worgen have them, which makes it my problem too.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Have you ever taken on an apprentice?", next = "ap_teach" },
        { text = "Where does your wood come from?", next = "wood" },
        { text = "Can the dead still draw a bow?", next = "draw" },
        { text = "What should I use against the worgen?", next = "worgen", when = { class = "HUNTER" } },
        { text = "Show me what you've got.", next = "BUSINESS" },
        { text = "You'd choose a bow over a goblin gun?", next = "d2_guns" },
        { text = "Who do you sell to, besides deathstalkers?", next = "d2_buyers" },
        { text = "My arms are too big for your bows, aren't they?", next = "d2_tauren", when = { race = "Tauren" } },
        { text = "What's curing on the drying rack?", next = "w3_rack" },
        { text = "Good day, Abigail.", next = "END" },
      },
    },

    wood = {
      lines = {
        { id = "wo_default", text = "From this forest, mostly, from the old yews along the lake shore and the ash trees past the Dead Fields. Silverpine grows good wood, slow and tight, and it's the one thing here that hasn't tried to kill me." },
      },
      choices = {
        { text = "Who fetches it for you?", next = "wood_fetch" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    wood_fetch = {
      big = true,
      lines = {
        { id = "wf_default", text = "Whoever owes me a favour, and a lot of deathguards owe me favours. The gnolls in the south like to hide in the same groves I want, though, so every staves-run turns into a skirmish, and I've lost more good wood to blood than to rot." },
      },
      choices = {
        { text = "Then I'll keep the gnolls off your groves.", next = "BACK", reply = "Would you? The deathguards will be jealous, and I'll have yew enough for a month of bows.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Cut where the gnolls aren't. It's not worth the blood.", next = "BACK", reply = "Sensible, if a little timid. The good yew grows where the gnolls are, but I'll make do.", fx = { align = { order = -1 }, trait = { cautious = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    draw = {
      lines = {
        { id = "dr_default", text = "We can, but our arms aren't what they were, and some of us have fewer fingers than we'd like. I make the Forsaken bows a little lighter in the draw, and a little longer to make up for it, and nobody's complained yet." },
        { id = "dr_scourge", when = { race = "Scourge" }, text = "You'd know as well as I do, since you've the same arms I have. I make our bows a little lighter in the draw and a little longer to make up for it, so you'll not tear what's left of your shoulder." },
      },
      choices = {
        { text = "Did you make bows before you died?", next = "draw_before" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    draw_before = {
      lines = {
        { id = "db_default", text = "I strung them, for my father, who made them, and I was never allowed to touch the knife. He'd be appalled at some of my joints, I expect, but he isn't here, and I am, so the Sepulcher gets my way of doing it." },
      },
      choices = {
        { text = "Your way seems to work well enough.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    worgen = {
      big = true,
      lines = {
        { id = "wg_default", text = "Something heavy, with broad heads on the arrows, because a worgen will take a narrow arrow in the shoulder and keep coming. Hit it twice before it closes, and then let your beast do the rest." },
        { id = "wg_pet", when = { pet = { type = "Beast" } }, text = "Something heavy, with broad heads, because a worgen will shrug off a narrow arrow and keep coming. Put two in it before it closes, and then let {pet} have it, which I suspect {pet} would enjoy." },
      },
      choices = {
        { text = "A clean kill from range is the right way.", next = "BACK", reply = "The only way I'd trust against a worgen. Get close and you'll learn why.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Whatever brings it down. I'll poison the heads too.", next = "BACK", reply = "Poison and broadheads together, yes, Patrice will be delighted. Just don't nick your own fingers.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    advice = { { id = "tp_ad", text = "Unstring your bow at night, because this forest is damp and a strung bow takes a set. Nobody listens to that one, and then they come back to me complaining." } },
    _none = { { id = "tp_none", text = "Couldn't tell you. If it isn't wood or string, it's someone else's business." } },
  },
}
