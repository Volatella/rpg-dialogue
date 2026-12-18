-- Stonard's stable and stalls: Hekkru the stable master, Thultash's food and drink, Thultazor's reagents, Hartash's weapons, Grimnal's mail and plate and Thralosh's cloth and leather. Voice: bibles/stonard_traders.md
local P = RPGDialogueAPI:Pack("rpgd.swampofsorrows")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "thultash", id = TODO_NPC("Thultash"), name = "Thultash", title = "Food & Drink",
  bible = "bibles/stonard_traders.md", role = "vendor", tier = "service",
  communities = { "stonard" }, temper = { "jovial", "grumbling" }, values = { "practical", "generous" },
  notices = { "weary", "race" },

  impression = {
    first = "He is rather proud of being blamed for every drunk soldier.",
    third = "{name} met Thultash, who sells food and drink in Stonard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back from the swamp and hungry, I'll wager! Step up, friend, there's meat that came in fresh this morning." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I'll sell you food, since everyone has to eat, but pay first and eat it somewhere else." },
    { id = "g_default", text = "Hungry? Everyone who comes out of that swamp is hungry, so step up and I'll see you fed." },
    { id = "g_back", when = { metBefore = true }, text = "Back for more? Good, because the meat won't keep much longer in this damp." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "Late for supper, but I've a few things left that won't kill you." },
  },

  notice = {
    { id = "n_weary", cat = "weary", place = "before", when = { resSick = true },
      text = "You look like the swamp swallowed you and changed its mind. Eat something before you try that again." },
    { id = "n_dead", cat = "race", when = { race = "Scourge" },
      text = "One of the Dark Lady's people at my stall. I never know whether to offer you a meal or apologize for not having anything you'd want." },
  },

  start = "hello",
  nodes = {
    w8_wst = {
      lines = { { id = "w8_wst_a", text = "Boiled crocolisk tail, the week the caravan was late, with no salt and no onions and a sauce made of hope. The grunts ate it, because a grunt eats anything, and then three of them went to see the shaman." } },
      choices = {
        { text = "Did they recover?", next = "w8_wst2" },
        { text = "Karakul would never let that happen.", next = "BACK", reply = "Karakul's never cooked through a late caravan with no salt. The grunts still call it 'Thultash's revenge,' and don't you go repeating that to him." },
        { text = "I cook. Crocolisk wants long smoking, not boiling.", next = "w8_wst2_g", when = { profession = "Cooking" } },
        { text = "Let me take this another way, Thultash.", next = "BACK" },
      },
    },
    w8_wst2 = {
      lines = {
        { id = "w8_wst2_a", text = "They did, and they still call it 'Thultash's revenge' when they want to get under my skin. Don't you go repeating that to Karakul, because he'd put it on a sign over the great hall." },
      },
      choices = {
        { text = "Your secret's safe.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w8_wst2_g = {
      lines = {
        { id = "w8_wst2_cook", when = { profession = "Cooking" }, text = "Smoking, aye, if you've got dry wood, and in Stonard dry wood is rarer than a sober grunt. You bring me a cord of it and I'll smoke you a tail that'd shut Karakul up for a month." },
      },
      choices = {
        { text = "Your secret's safe.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    thu_kar1 = {
      lines = {
        { id = "thu_kar1_1", text = "Rivals? He cooks one pot of stew a day for the great hall and thinks he's fed the Horde, while I feed everyone else from dawn to dark. We get on well enough, so long as nobody asks either of us whose bread is better." },
      },
      choices = {
        { text = "Whose bread is better?", next = "thu_kar2" },
        { text = "Can we turn to something else, Thultash?", next = "BACK" },
      },
    },
    thu_kar2 = {
      lines = {
        { id = "thu_kar2_1", text = "Mine, obviously, though his is softer, and he'll tell you softness is the whole point of bread. I say bread in a swamp has to be hard enough to survive the damp, and we've been having that argument since the garrison's first winter." },
      },
      choices = {
        { text = "I'll try both and decide.", next = "thu_kar3" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    thu_kar3 = {
      lines = {
        { id = "thu_kar3_1", text = "Do, and don't tell either of us what you decided, because one of us will sulk for a week. I'd rather not know, if I'm honest, since I'm fairly sure it's him." },
      },
      choices = {
        { text = "Your secret's safe. Something else.", next = "BACK" },
      },
    },
    thu_store1 = {
      lines = {
        { id = "thu_store1_1", text = "Hardtack, salted crocolisk, and enough grog to keep the garrison from mutiny for a week. I didn't say where it is, and you didn't ask, which is the only way a secret store stays secret in Stonard." },
      },
      choices = {
        { text = "Has it ever saved the garrison?", next = "thu_store2" },
        { text = "I'd have done the same, quartermaster.", next = "BACK", reply = "Then you'd have saved the garrison twice, as I did, when the Grom'gol caravan was cut off for a month. Commander Ruag thanked me once, which from him is a speech." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    thu_store2 = {
      lines = {
        { id = "thu_store2_1", text = "Twice, when the caravan from Grom'gol was cut off in the jungle for a month. The grunts never knew how close they came to eating their own boots, and Commander Ruag only thanked me once, which from him is a speech." },
      },
      choices = {
        { text = "A well-kept secret, then. Something else.", next = "BACK" },
      },
    },
    dd_surplus = {
      lines = {
        { id = "dd_surplus_1",
          text = "Of course he did. Let me guess: I sell grog to children, I water the stew, and every grunt who falls off the wall at night was drunk on my barrels. He's been saying it for years, and the grunts still come to me." },
        { id = "dd_surplus_2",
          text = "Truth is, the man cooks better than I do, and I'll deny I ever said so. Tell him I said his stew's fit for a kodo, and watch his face." },
      },
      choices = {
        { text = "Food in a swamp outpost should be sold at a fair price.", next = "BACK", reply = "Exactly so! The grunts can't fight hungry, and I'll not rob them for it.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Hungry grunts will pay anything, so charge them double.", next = "BACK", reply = "And then the hungry grunts come for me with axes. I like my prices and my skull as they are.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "I'll tell him. This feud is too much fun.", next = "BACK", fx = { align = { order = -1 } } },
        { text = "You two should make peace before one of you dies.", next = "BACK", fx = { align = { order = 1 } } },
        { text = "Can we turn to something else, Thultash?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_surplus", when = { questDone = TODO_QUEST("Lack of Surplus") },
          text = "So you're the one who's been running Dar's errands down to Tok'Kar on the beach. Has that old crocolisk said anything about me lately? Don't spare my feelings; I've none left where he's concerned." },
        { id = "h_default", key = true,
          text = "Thultash, and I feed Stonard, near enough. Karakul cooks for the great hall and Tok'Kar for the beach, and I sell everything in between, the bread and the meat and the drink that keeps the grunts on the walls from going mad." },
        { id = "h_troll", when = { race = "Troll" },
          text = "A Darkspear! I've a crate of dried fish a troll once swore tasted like the Echo Isles, though I think he was being kind, or homesick." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "A tauren, and you'll want something that isn't meat, I suppose. I've bread, and I've more bread, and I'm sorry to say that's the whole list." },
      },
      again = {
        { id = "h_again", text = "Anything else, or just the food?" },
        { id = "h_again2", text = "I'm not going anywhere till the stock's sold." },
      },
      choices = {
        { text = "Tok'Kar did mention you, actually.", next = "dd_surplus", when = { questDone = TODO_QUEST("Lack of Surplus") } },
        { text = "Let me see what you've got.", next = "BUSINESS" },
        { text = "Where does all this food come from?", next = "supply" },
        { text = "Tok'Kar blames you for the drinking?", next = "drink" },
        { text = "What's good to eat out here?", next = "eats" },
        { text = "Karakul and you seem to be rivals.", next = "thu_kar1" },
        { text = "What do you keep in the hidden store?", next = "thu_store1" },
        { text = "What's the worst meal you've ever served?", next = "w8_wst" },
        { text = "Farewell, Thultash.", next = "END" },
      },
    },

    supply = {
      lines = {
        { id = "su_default", text = "Up from Grom'gol, with Commander Aggro'gosh's lot guarding the wagons, through the jungle and past Deadwind Pass, which is a road nobody enjoys. When the caravan's late, Stonard eats crocolisk, and when it's very late, Stonard eats whatever the hunters bring back and doesn't ask." },
      },
      choices = {
        { text = "What happens if the caravan never comes?", next = "supply_late" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    supply_late = {
      lines = {
        { id = "sl_default", text = "Then I start rationing, and I've done it before, and the grunts call me every name they know. I keep a store back that nobody knows about, because hungry soldiers don't hold walls, and a quartermaster who shares everything at once is a fool." },
      },
      choices = {
        { text = "A hidden store is wise. Hunger breaks discipline.", next = "BACK", reply = "That's why it stays hidden. A hungry grunt is a dangerous grunt, and a starving one's worse.", fx = { align = { honor = -1 } } },
        { text = "Tell Commander Ruag. Secrets like that cause trouble.", next = "BACK", reply = "Tell Ruag, and he'll hand it out the first bad week. No, the store stays mine until we truly need it.", fx = { align = { honor = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    drink = {
      lines = {
        { id = "dk_default", text = "Easier than blaming the swamp. I sell it and his soldiers buy it, and Katar says he needs soldiers who don't drink. Show me a soldier on that beach who wouldn't, after a week of murlocs." },
      },
      choices = {
        { text = "Should you stop selling to his soldiers?", next = "drink_stop" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    drink_stop = {
      lines = {
        { id = "ds_default", text = "I've thought about it, I'll admit, but then they'd only brew their own out of swamp water and fungus, and I've tasted what grunts brew. Better they drink mine, in measure, than go blind on theirs." },
      },
      choices = {
        { text = "Orders are orders. Stop selling to the beach patrol.", next = "BACK", reply = "Orders, aye, and I'll follow them when they come. Until then, the beach patrol drinks what I sell.", fx = { align = { order = 1 } } },
        { text = "A soldier's drink is his own business.", next = "BACK", reply = "Mostly, until he's drunk on the wall. Still, I'd rather sell him decent stuff than let him brew his own.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    eats = {
      lines = {
        { id = "lo_default", text = "Crocolisk is tough but filling, jaguar is better if you can get it, and I'd stay away from anything that came out of the Pool of Tears. The frogs, I'm told, are a delicacy among trolls, though not one of them has ever bought one from me." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
        { text = "I'll take the crocolisk, then.", next = "BUSINESS" },
      },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I cooked for a warband once, and they all came home, so I like to think the food had something to do with it." } },
    advice = { { id = "tp_ad", text = "Never go into the swamp on an empty stomach. It knows, somehow." } },
    _none = { { id = "tp_none", text = "Couldn't say, friend. Ask me what's in the pot instead." } },
  },
}

P:NPC {
  key = "thultazor", id = TODO_NPC("Thultazor"), name = "Thultazor", title = "Alchemy Supplies & Reagents",
  bible = "bibles/stonard_traders.md", role = "vendor", tier = "service",
  communities = { "stonard" }, temper = { "fussy", "precise" }, values = { "careful", "proud" },
  notices = { "class", "craft" },

  impression = {
    first = "He takes his glassware more personally than most orcs take their axes.",
    third = "{name} met Thultazor, the fussy reagent seller of Stonard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you. Everything is dry and in its place, and you are one of the few who ever notices." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Don't lean on the shelves, and don't haggle. I've no patience for either from you today." },
    { id = "g_default", text = "Don't lean on the shelves. The damp's bad enough without your elbows in it." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Everything's where you left it, and dry, which I'd like you to appreciate." },
  },

  notice = {
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "A mage. You'll want powders, and I keep mine sealed in wax against the damp, so don't complain about the price." },
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy" },
      text = "An alchemist, so you'll want vials, and you'll want them not to crack. Mine won't, whatever Rartar says about them." },
  },

  start = "hello",
  nodes = {
    w8_care = {
      lines = { { id = "w8_care_a", text = "Rogvar's students, every one of them, who come in with wet hands and leave with cracked vials and then blame my glass. Rogvar himself is the worst, but he pays for his breakages without complaint, so I forgive him a little." } },
      choices = {
        { text = "How does Rogvar break so much?", next = "w8_care2" },
        { text = "You could charge a deposit.", next = "BACK", reply = "I could, and the students would pay it in cracked vials. Rogvar's the worst of them, so I keep a low, padded shelf just for him, and he thinks it's a mark of respect." },
        { text = "I'm an alchemist. Wet hands are the enemy.", next = "w8_care2_g", when = { profession = "Alchemy" } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w8_care2 = {
      lines = {
        { id = "w8_care2_a", text = "Ever seen an excited orc find his elbows? He doesn't. I keep a separate shelf for him, low down and well padded, and he thinks it's a mark of respect." },
      },
      choices = {
        { text = "I'll mind the shelves.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w8_care2_g = {
      lines = {
        { id = "w8_care2_alc", when = { profession = "Alchemy" }, text = "Finally, someone who understands. Dry your hands on the cloth by the door before you touch anything, and I'll sell you the good glass, the kind I don't let Rogvar's students near." },
      },
      choices = {
        { text = "I'll mind the shelves.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    thz_ank1 = {
      lines = {
        { id = "thz_ank1_1", text = "For coming back, mostly, since the swamp kills shamans as easily as anyone else, and the ankh lets the spirits send them back. Haromm buys a dozen at a time for his students, and he looks at them the way a father looks at a broken toy." },
      },
      choices = {
        { text = "Haromm worries for his students.", next = "thz_ank2" },
        { text = "I'm a shaman. I've needed a few.", next = "thz_ank2", when = { class = "SHAMAN" } },
        { text = "I had something else on my mind, Thultazor.", next = "BACK" },
      },
    },
    thz_ank2 = {
      lines = {
        { id = "thz_ank2_1", text = "He does, and he never says it, which is how you know it's true. He tells them the water is patient, and then he comes to my stall and buys more ankhs than any patient teacher should need." },
      },
      choices = {
        { text = "He knows what the swamp is.", next = "thz_ank3" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    thz_ank3 = {
      lines = {
        { id = "thz_ank3_1", text = "He knows better than any of us, for he listens to the water and it tells him things. I only sell the ankhs and keep them dry, and that's as close to the spirits as I want to get." },
      },
      choices = {
        { text = "A sensible distance. Something else.", next = "BACK" },
      },
    },
    thz_st1 = {
      lines = {
        { id = "thz_st1_1", text = "Once, by a murloc, if you can believe it, who came up from the Misty Reed in the night and carried off a crate of wax candles. What a fish wants with candles I'll never know, and I'm not going to ask it." },
      },
      choices = {
        { text = "Did you get them back?", next = "thz_st2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    thz_st2 = {
      lines = {
        { id = "thz_st2_1", text = "A grunt on the beach patrol found the crate a week later, half buried in the mud, with every candle gone. Tok'Kar swore the murlocs had eaten them, and I'm still not sure he was joking." },
      },
      choices = {
        { text = "Murlocs eat stranger things. Back to other matters.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Thultazor. I sell vials for the alchemists and reagents for the spellcasters, and I keep both dry, which in this swamp is very nearly a kind of magic itself." },
        { id = "h_shaman", when = { class = "SHAMAN" },
          text = "You'll be a shaman. You'll want ankhs, I expect, and I keep them by the dozen, because shamans out here seem to need them more often than anywhere else." },
        { id = "h_priest", when = { class = "PRIEST" },
          text = "You pray by candlelight, I'd guess. I've candles that will hold their wick in this damp, if you're careful how you light them." },
      },
      again = {
        { id = "h_again", text = "Something else? Mind the shelves." },
        { id = "h_again2", text = "Keep your hands where I can see them." },
      },
      choices = {
        { text = "Honest weights matter, especially for reagents.", next = "BACK", reply = "They do. A pinch too much of the wrong powder, and someone's tent goes up in flames.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Damp reagents weigh more, so sell them wet.", next = "BACK", reply = "And sell bad potions to orcs who will come back looking for me? No, I keep them dry.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your wares.", next = "BUSINESS" },
        { text = "How do you keep anything dry out here?", next = "damp" },
        { text = "You and Rartar sell the same vials, don't you?", next = "rartar" },
        { text = "Who buys reagents in a place like this?", next = "customers" },
        { text = "What do the shamans here use all those ankhs for?", next = "thz_ank1" },
        { text = "Have you ever had a shipment stolen?", next = "thz_st1" },
        { text = "Who's the most careless customer you have?", next = "w8_care" },
        { text = "Good day.", next = "END" },
      },
    },

    damp = {
      lines = {
        { id = "da_default", text = "Wax, oilcloth, and more swearing than a grunt at drill. Powders clump and candles weep, and a crate that sits a day on the ground draws water up like a sponge, so everything I own lives on shelves and nothing I own touches the floor." },
      },
      choices = {
        { text = "Has the damp ever ruined a whole shipment?", next = "damp_lost" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    damp_lost = {
      lines = {
        { id = "dl_default", text = "Once, when the caravan was caught in the rain at Deadwind Pass and the guards stacked my crates under the meat. Thultash got his meat dry and I got a crate of grey paste, and I still haven't entirely forgiven him." },
      },
      choices = {
        { text = "It was an accident. Let it go.", next = "BACK", reply = "Let it go? Every time I smell his meat I remember my ruined reagents. But aye, I suppose I should.", fx = { align = { light = 1 } } },
        { text = "He owes you for that. Make him pay.", next = "BACK", reply = "Make him pay? Ha, I've been trying for two years. He pays me in stew and promises.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    rartar = {
      lines = {
        { id = "ra_default", text = "We sell vials, but not the same vials, whatever Rartar tells people. Mine are packed in straw and sealed, and his crack if you look at them unkindly, though I'll grant they come off the same wagon." },
      },
      choices = {
        { text = "So they're the same vials?", next = "rartar_same" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    rartar_same = {
      lines = {
        { id = "rs_default", text = "They leave Grom'gol the same, and they arrive different, because I care for mine and he doesn't. That's the whole difference between a merchant and a man with a stall, and I'd thank you not to repeat that to him." },
      },
      choices = {
        { text = "Care is worth paying for. I'll buy from you.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    customers = {
      lines = {
        { id = "cu_default", text = "Shamans buying ankhs, mages buying powder, Rogvar's students buying vials by the crate and breaking half of them, and once a warlock who wanted something I don't sell and won't name. The swamp draws spellcasters like flies, all of them on their way to the temple or the Portal." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
        { text = "I'll be one more, then.", next = "BUSINESS" },
      },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I kept a supply tent in the Barrens before this, and the Barrens are dry. I didn't know how good I had it." } },
    advice = { { id = "tp_ad", text = "Keep your reagents off the ground and your temper off the shelves." } },
    _none = { { id = "tp_none", text = "If I don't sell it, I don't know about it, and I don't sell that." } },
  },
}

P:NPC {
  key = "hartash", id = TODO_NPC("Hartash"), name = "Hartash", title = "Weapon Merchant",
  bible = "bibles/stonard_traders.md", role = "vendor", tier = "service",
  communities = { "stonard" }, temper = { "gruff", "boastful" }, values = { "proud", "practical" },
  notices = { "kit", "class" },

  impression = {
    first = "He calls the Dreadmaul ogres a fine reason for a bigger axe.",
    third = "{name} met Hartash, the weapon merchant of Stonard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again, and your blade's still bright! You listened about the oil, and I don't forget a customer who listens." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Pick what you want off the rack and go; I've steel to oil before the swamp eats it." },
    { id = "g_default", text = "Looking for steel? Everything on this rack is oiled this morning, because the swamp eats it otherwise." },
    { id = "g_war", when = { class = "WARRIOR" }, text = "You've a warrior's grip! Come and pick up the Great Axe, and tell me it doesn't feel like it belongs in your hands." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Has your blade started to rust yet? It will." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Your weapon's notched and your gear's half rotted. I can mend it, but you'll have to stand still while I do and not drip on the anvil." },
  },

  start = "hello",
  nodes = {
    ht_spoils = {
      lines = {
        { id = "htt_default", narr = "He thumbs a notched human sword on the rack and grins.", text = "When they're worth the steel, aye. Half this rack came off dead Dreadmaul and Alliance men who wandered too close from Nethergarde. A good blade doesn't care whose hand it was in yesterday; it only cares whose hand it's in today." },
      },
      choices = {
        { text = "What's the best blade you ever took in?", next = "ht_best" },
        { text = "What do you do with the ogre clubs?", next = "ht_clubs" },
        { text = "Carrying a fallen foe's weapon honours the fight.", next = "ht_honour", fx = { align = { honor = 1 } } },
        { text = "A dead man's blade is just steel. Melt it down.", next = "ht_melt", fx = { align = { honor = -1 } } },
        { text = "I've another thing to ask you.", next = "BACK" },
      },
    },
    ht_best = {
      lines = { { id = "htbest_default", text = "A dwarven axe off a Nethergarde mountaineer, heavy as sin and balanced like a dancer. I meant to sell it and couldn't, so it hangs behind the counter, and I tell people it's cursed so they won't ask. It isn't. I just like it." } },
      choices = {
        { text = "Your secret's safe. It is a fine axe.", next = "BACK", reply = "It is. Don't touch it, though.", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ht_clubs = {
      lines = { { id = "htclubs_default", text = "Burn the clubs and keep the nails. An ogre drives iron spikes through a tree branch and calls it a weapon, so I pull the spikes out and make arrowheads that sell better than the club ever would. Waste nothing, as the peons say." } },
      choices = {
        { text = "Arrowheads from ogre nails. Clever work.", next = "BACK", reply = "Clever and cheap, which is the best kind of work.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ht_honour = {
      lines = { { id = "hthonour_default", text = "Now that's a warrior talking. I always tell a buyer where the blade came from, so he knows what kind of foe he's carrying. An axe with a story hits harder, and don't let anyone tell you different." } },
      choices = {
        { text = "Then tell me the story with every sale.", next = "BACK", reply = "Every sale, and twice for the good ones.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ht_melt = {
      lines = { { id = "htmelt_default", text = "Melt it! You'd melt a good blade for the sake of a few bars? Steel remembers its forging, and a fine edge can't be poured back into a mould. Go on, then, buy a new one, and pay me twice for the privilege." } },
      choices = {
        { text = "All right, I'll take the old one after all.", next = "BACK", reply = "Good. You'll thank me after your first fight.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w8_frg = {
      lines = { { id = "w8_frg_a", text = "In the internment camps, if you'll believe it, mending the humans' tools when they weren't looking and making knives from the scraps when they were asleep. When Thrall broke the gates, I walked out with a hammer I'd made myself, and I've carried it ever since." } },
      choices = {
        { text = "Do you still have that hammer?", next = "w8_frg2" },
        { text = "That took courage.", next = "BACK", reply = "It took spite, mostly, and spite makes a fine forge-fire. That hammer hangs over my forge now, ugly and bent, and I'd not trade it for all the gold in Booty Bay." },
        { text = "I was in the camps too, smith.", next = "w8_frg2_g", when = { race = "Orc" } },
        { text = "I'd like to talk about something else, Hartash.", next = "BACK" },
      },
    },
    w8_frg2 = {
      lines = {
        { id = "w8_frg2_a", text = "It hangs over the forge, ugly and bent, and I'd not trade it for the Great Axe and all the gold in Booty Bay. Every blade on this rack was shaped by a hand that remembers being chained, and that's why I make them well." },
      },
      choices = {
        { text = "Lok'tar, Hartash.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w8_frg2_g = {
      lines = {
        { id = "w8_frg2_orc", when = { race = "Orc" }, text = "Then you know why I make them well. Take the blade you need, {g:brother|sister}, and if you ever have a hammer of your own from those days, hang it where you'll see it every morning." },
      },
      choices = {
        { text = "Lok'tar, Hartash.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    har_axe1 = {
      lines = {
        { id = "har_axe1_1", text = "A year's pay for most grunts, which is why it's still on the rack. I forged it for a Dreadmaul ogre's neck, and every warrior who walks past touches the haft and sighs, and then buys a falchion instead." },
      },
      choices = {
        { text = "Has anyone ever lifted it?", next = "har_axe2" },
        { text = "I have another question for you, Hartash.", next = "BACK" },
      },
    },
    har_axe2 = {
      lines = {
        { id = "har_axe2_1", text = "One, a tauren who came through on the way to the Blasted Lands, and she swung it once over her head and set it back down as if it were a stick. She didn't buy it either, said it was too light, and I've never got over that." },
      },
      choices = {
        { text = "Too light?", next = "har_axe3" },
        { text = "A tauren would say that.", next = "har_axe3" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    har_axe3 = {
      lines = {
        { id = "har_axe3_1", text = "Too light, and she said it kindly, which was worse. I've been meaning to forge a heavier one ever since, but I'd need twice the iron and a customer twice her size, and there's neither in Stonard." },
      },
      choices = {
        { text = "Keep the forge hot for her. Something else.", next = "BACK" },
      },
    },
    har_gri1 = {
      lines = {
        { id = "har_gri1_1", text = "We get on like an axe and a shield, which is to say we spend all day hitting each other. He tells grunts my blades are no use without his mail, and I tell them his mail is no use against my blades, and between us we sell twice as much." },
      },
      choices = {
        { text = "That's clever business.", next = "har_gri2" },
        { text = "I'd rather have the blade.", next = "har_gri2", when = { class = { "WARRIOR", "ROGUE" } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    har_gri2 = {
      lines = {
        { id = "har_gri2_1", text = "It's not clever, it's just true, and a grunt needs both if he means to come home. Grimnal and I share a pot of grog every night after the stalls close, and we've never once agreed on anything, which is why we're still friends." },
      },
      choices = {
        { text = "Long may it last. Back to other matters.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_murlocs", when = { killed = { name = "Marsh", min = 40 } },
          text = "You've been carving up the marsh murlocs on the coast, I hear. Let me see that blade, because fish slime rusts steel faster than the swamp does, and I'd hate to see good work spoiled." },
        { id = "h_default", key = true,
          text = "Hartash, and I sell weapons to anyone in Stonard who means to keep breathing. Falchions, morning stars, a Zweihander if you've the shoulders, and a Great Axe that would make a Dreadmaul think twice about coming up the road." },
        { id = "h_rogue", when = { class = "ROGUE" },
          text = "You'll be a rogue. You'll want the rondel, I suppose, which is a fine dagger for slipping between an ogre's ribs, though you'll need a long reach to find them under all that fat." },
        { id = "h_shaman", when = { class = "SHAMAN" },
          text = "A shaman. The war maul's a good weight for you, or the morning star, if you like to have a hand free for your totems." },
      },
      again = {
        { id = "h_again", text = "The rack's not getting any drier, so be quick about it." },
        { id = "h_again2", text = "Pick something up while you talk." },
      },
      choices = {
        { text = "A blade should be sold oiled, sharp and honest.", next = "BACK", reply = "Every one on my rack is, and I'll stand behind each of them.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Polish the rust off and sell it as new.", next = "BACK", reply = "The swamp will show the rust in a week, and then the grunt will show me his axe.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your weapons.", next = "BUSINESS" },
        { text = "Do you buy weapons taken off fallen enemies?", next = "ht_spoils" },
        { text = "Does the rust really get that bad?", next = "rust" },
        { text = "Who are you arming against out here?", next = "ogres" },
        { text = "Do the warrior recruits buy from you?", next = "recruits" },
        { text = "What does a Great Axe like that cost?", next = "har_axe1" },
        { text = "Grimnal sells the armour. Do you two get on?", next = "har_gri1" },
        { text = "Where did you learn to forge?", next = "w8_frg" },
        { text = "Farewell.", next = "END" },
      },
    },

    rust = {
      lines = {
        { id = "ru_default", text = "Leave a blade unoiled for a week in Stonard and you'll come back to a stick with an orange crust on it. I oil every edge on this rack each morning, and I tell every buyer to do the same, and half of them come back a month later looking ashamed." },
      },
      choices = {
        { text = "What oil do you use?", next = "rust_oil" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    rust_oil = {
      lines = {
        { id = "ro_default", text = "Crocolisk fat, rendered down, because it's the one thing this swamp has plenty of. It stinks to the sky, but nothing sticks to it, not water, not rust, and not, I'm sorry to say, the smell." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
        { text = "I'll oil mine tonight.", next = "END" },
      },
    },

    ogres = {
      lines = {
        { id = "og_default", text = "The Dreadmaul, mostly, who hold Rockard now, which was Stonard's sister town in the old Horde's day. They come up out of the Blasted Lands with clubs like tree trunks, and a little sword just makes them laugh." },
      },
      choices = {
        { text = "Should the Horde take Rockard back?", next = "ogres_rockard" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ogres_rockard = {
      lines = {
        { id = "or_default", text = "That's great-hall talk after the third drink, and Commander Ruag says we've neither the warriors nor the reason. I say I'd sell a great many axes either way, so I keep my opinion to myself and my prices fair." },
      },
      choices = {
        { text = "Rockard was ours. The Horde should take it back.", next = "BACK", reply = "Ours, aye, and the grunts say so too. Ruag's the one you'll have to convince.", fx = { align = { honor = 1 } } },
        { text = "Let the ogres keep their ruin. Stonard's enough.", next = "BACK", reply = "Enough for now, aye. But I'd sell a lot of axes if it weren't, so forgive me for hoping.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    recruits = {
      lines = {
        { id = "rc_default", text = "All of them, and they all want the biggest thing on the rack, and Malosh, their trainer, sends them back to buy something they can actually lift. I don't mind, because I sell them twice that way." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
        { text = "I'll take something I can lift.", next = "BUSINESS" },
      },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I hauled steel for the Warchief's smiths in Orgrimmar until they sent me somewhere it rusts. I think it was a joke." } },
    advice = { { id = "tp_ad", text = "Oil your blade before you sleep. The swamp doesn't sleep." } },
    _none = { { id = "tp_none", text = "Don't know, don't care. Ask me about an edge." } },
  },
}

P:NPC {
  key = "grimnal", id = TODO_NPC("Grimnal"), name = "Grimnal", title = "Mail & Plate Merchant",
  bible = "bibles/stonard_traders.md", role = "vendor", tier = "service",
  communities = { "stonard" }, temper = { "dour", "stubborn" }, values = { "proud", "dutiful" },
  notices = { "class", "kit" },

  impression = {
    first = "He has heard every joke about selling plate in a swamp.",
    third = "{name} met Grimnal, who sells mail and plate in Stonard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again, and still alive! Proper armor will do that, so come and see the platemail I've brought in." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The prices are what they are, and you can go and haggle with Thralosh if you don't like them." },
    { id = "g_default", text = "Plate and mail, brigandine and platemail, and a shield or two. Don't listen to Thralosh across the square, who sells leather." },
    { id = "g_plate", when = { class = { "WARRIOR", "PALADIN" } }, text = "Now there's someone built to wear proper armor. Come and try the platemail on." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, and still alive, which I'll put down to good armor whether or not you bought it here." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Your armor's taken a beating, and from the look of the dents, something big did it. Let me see to that before it gives out on you." },
  },

  start = "hello",
  nodes = {
    dd_deaths = {
      lines = {
        { id = "dd_deaths_1",
          text = "I think a hide jerkin keeps you dry and a breastplate keeps you breathing, and only one of those matters when an ogre gets a swing in. Speed is fine until the swamp grabs your ankle, and then it's you and whatever you're wearing." },
        { id = "dd_deaths_2",
          text = "Thralosh has buried more customers than I have, and you can ask him about that if you like. He won't tell you the number, but I will." },
      },
      choices = {
        { text = "Good plate saves lives, so it should be sold honestly.", next = "BACK", reply = "That's the truth of it. A cheat in armor kills more orcs than the Alliance does.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Tell a fool that leather's plate and he'll pay double.", next = "BACK", reply = "That's Thralosh's trade, not mine. I sell iron, and iron doesn't lie.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "You're right. I'll buy heavier armor.", next = "BACK", fx = { align = { order = 1 } } },
        { text = "Thralosh is right. Speed keeps you alive.", next = "BACK", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else, Grimnal.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_deaths", when = { deaths = { min = 10 } },
          text = "You've been carried back to the spirit healer more times than I'd like to count, and I can see why: there's not enough metal on you. Thralosh would say you're too slow, and Thralosh would be wrong." },
        { id = "h_default", key = true,
          text = "Grimnal. I sell brigandine for those who want to move and platemail for those who want to live, and a crested heater shield that's turned more ogre clubs than I can count. Thralosh will tell you plate's too heavy for the swamp, and Thralosh is wrong." },
        { id = "h_hunter", when = { class = { "HUNTER", "SHAMAN" } },
          text = "Brigandine's the thing for you, mail that bends when you do, and it'll stop a jaguar's claws if you've any sense in how you stand. Don't let Thralosh talk you into leather." },
      },
      again = {
        { id = "h_again", text = "Something else? Ask while I've the shop to myself." },
        { id = "h_again2", text = "I'll polish while you talk." },
      },
      choices = {
        { text = "You think more plate would keep me alive?", next = "dd_deaths", when = { deaths = { min = 10 } } },
        { text = "Show me your armor.", next = "BUSINESS" },
        { text = "Doesn't plate sink in this mud?", next = "sink" },
        { text = "What's the quarrel with Thralosh?", next = "thralosh" },
        { text = "Has your armor ever failed someone?", next = "failed" },
        { text = "Did you ever wear plate in the war, Grimnal?", next = "war" },
        { text = "Do you make any plate big enough for a tauren?", next = "tauren", when = { race = "Tauren" } },
        { text = "Will plate sit right on Forsaken bones?", next = "undead", when = { race = "Scourge" } },
        { text = "I fight at the front. What should I wear?", next = "warrior", when = { class = "WARRIOR" } },
        { text = "Farewell, Grimnal.", next = "END" },
      },
    },

    sink = {
      lines = {
        { id = "si_default", text = "Only if you stand about in it like a fool, and every grunt's heard the story of the one who went into the Pool of Tears in full plate. He came out again, I'll have you know, slowly, and he's alive today because the murlocs couldn't get their spears through." },
      },
      choices = {
        { text = "Slow and alive beats fast and dead.", next = "BACK", reply = "You'll live to say it again. Stand still in plate, and the swamp won't get you.", fx = { align = { order = 1 } } },
        { text = "I'd rather be quick. Armor can't dodge.", next = "BACK", reply = "Quick, until you trip in the mud. Plate doesn't dodge, but it doesn't need to.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    thralosh = {
      lines = {
        { id = "th_default", text = "He sells leather and cloth and calls it armor, and he tells every soldier that speed keeps you alive in the swamp. I tell them that speed is what you need when your armor's too thin to stand and fight, and we've been saying it across the square for years." },
      },
      choices = {
        { text = "Do you two actually dislike each other?", next = "thralosh_truth" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    thralosh_truth = {
      lines = {
        { id = "tt_default", text = "No, and don't tell him I said so, because the argument's good for business. We drink together at Karakul's once a week and argue about it there as well, and neither of us has ever lost." },
      },
      choices = {
        { text = "Your secret's safe with me.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    failed = {
      lines = {
        { id = "fa_default", text = "Armor doesn't fail, it gets beaten, and I've seen a crested shield split by a Dreadmaul club the size of a log. The grunt behind it lived, with a broken arm, and he came back and bought another one, which is all the answer I need." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
        { text = "Then I'll buy a shield.", next = "BUSINESS" },
        { text = "Dreadmaul? Where do they come from?", next = "fa_dreadmaul" },
      },
    },
    fa_dreadmaul = {
      lines = {
        { id = "fad_default", text = "Out of the Blasted Lands, past the Dark Portal, where nothing grows and the ogres grow bigger for it. They come up through the passes looking for meat, and Stonard's the nearest larder, so we keep our shields up and our walls patched." },
      },
      choices = {
        { text = "Have you been to the Blasted Lands?", next = "fa_blasted" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    fa_blasted = {
      lines = {
        { id = "fab_default", text = "Once, and I won't go again. It's red earth and dead air, and the Portal stands there cold, and you can feel the old war in the ground under your boots. The humans keep a fortress at Nethergarde to watch it, and for once I don't begrudge them the job." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "dark_portal" } } } },
    },

    war = {
      lines = {
        { id = "wa_default", text = "The Second War, in a black iron hauberk that weighed more than my wife. I marched under the Horde's banner when the Horde was a different thing, and I'll not dress that up for you, because it wasn't pretty and neither were we." },
      },
      choices = {
        { text = "What happened after the Portal fell?", next = "wa_after" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    wa_after = {
      lines = {
        { id = "waf_default", text = "Some of us hid in this swamp and some were put in the camps, and I was one of the lucky ones, if you call it luck to eat frogs for ten years. When Thrall's Horde came looking for us, we had Stonard standing and our armor polished, and we've held it since." },
      },
      choices = {
        { text = "The old Horde fought with honor, whatever they say.", next = "BACK", fx = { align = { light = -1 } },
          reply = "Some did, some didn't. I'll not pretend the demon blood had nothing to do with it." },
        { text = "Thrall's Horde is better. The old one deserved its fall.", next = "BACK", fx = { align = { light = 1 } },
          reply = "Maybe it did. I'll say this, I sleep better under Thrall's banner than I ever did under the old one." },
        { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "stonard" } } },
      },
    },

    tauren = {
      lines = {
        { id = "ta_default", text = "Big enough? I've a breastplate in the back that I forged for an ogre who never came to collect, and it'll sit on your shoulders like it was made for them. Hooves I can't help you with, though, so mind the mud." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    undead = {
      lines = {
        { id = "un_default", text = "It'll sit loose, so pad it with wool, or it'll rattle and every murloc in the Pool of Tears will hear you coming. The Forsaken who buy from me say the weight helps, since it keeps the wind from blowing them about." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },

    warrior = {
      lines = {
        { id = "wr_default", text = "Plate, a crested heater shield, and boots you've already broken in, because new boots in this swamp will cost you your feet. Stand where the mud's firm, {class}, and let them come to you." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I wore plate in the war and lived, so I sell plate now. It's a simple life." } },
    advice = { { id = "tp_ad", text = "Keep your feet moving in heavy armor, and the mud can't get a grip on you." } },
    _none = { { id = "tp_none", text = "That's not armor, so I don't know about it. Ask Thralosh, he knows about everything soft." } },
    thralosh = { { id = "tp_thralosh", text = "He sells leather and calls it armor. Best drinking companion in Stonard, though." } },
    dark_portal = { { id = "tp_portal", text = "It stands cold in the Blasted Lands, and you can feel the old war in the ground there." } },
  },
}

P:NPC {
  key = "thralosh", id = TODO_NPC("Thralosh"), name = "Thralosh", title = "Cloth & Leather Armor Merchant",
  bible = "bibles/stonard_traders.md", role = "vendor", tier = "service",
  communities = { "stonard" }, temper = { "wry", "easygoing" }, values = { "practical", "clever" },
  notices = { "class", "kit" },

  impression = {
    first = "He swears speed keeps a soldier alive, and enjoys arguing it.",
    third = "{name} met Thralosh, who sells cloth and leather armor in Stonard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again, and still nimble, I see! Come and look; Grimnal's customers never move this well." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Look, buy and go, and if you want to waste someone's time, go and waste Grimnal's." },
    { id = "g_default", text = "Light armor for a heavy swamp. Come and see something you can actually move in." },
    { id = "g_cloth", when = { class = { "MAGE", "PRIEST", "WARLOCK" } }, text = "A spellcaster! You'll want cloth, and I've cloth that won't rot on your back by the end of the week." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, and still nimble, I see. Grimnal's customers should be so lucky." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Your gear's half falling off you. That's the swamp, friend, it eats stitching, so let's see what can be done." },
  },

  start = "hello",
  nodes = {
    w8_bar = {
      lines = { { id = "w8_bar_a", text = "The sky, friend, the great wide sky with nothing in it but sun and the odd vulture. Here the sky's a grey lid on a pot, and I've not seen a proper sunset since I arrived." } },
      choices = {
        { text = "Will you go back one day?", next = "w8_bar2" },
        { text = "The swamp has its own beauty.", next = "w8_bar2" },
        { text = "I'm from Mulgore. The sky's even wider there.", next = "w8_bar2_g", when = { race = "Tauren" } },
        { text = "Let me take this another way, Thralosh.", next = "BACK" },
      },
    },
    w8_bar2 = {
      lines = {
        { id = "w8_bar2_a", text = "One day, when Grimnal finally admits leather's better than plate, which means never, so I'll probably die here. Beauty, you say? Then you've been drinking with the grunts, and I'll take that as a compliment to Thultash's grog." },
      },
      choices = {
        { text = "May you see a proper sunset soon.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w8_bar2_g = {
      lines = {
        { id = "w8_bar2_tau", when = { race = "Tauren" }, text = "So your people keep telling me, and you all get the same faraway look when you say it. Tell me about the sunsets over Thunder Bluff, and I'll pretend I'm standing in the grass instead of the mud." },
      },
      choices = {
        { text = "May you see a proper sunset soon.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_dd_drown", when = { deathCause = "drowning" },
          text = "I hear the swamp swallowed you whole! Did Grimnal sell you plate, by any chance? Iron sinks, friend, and leather floats, and I've been telling him so for years." },
        { id = "h_default", key = true,
          text = "Thralosh, and I sell cloth and leather, which is what anyone with sense wears in a swamp. Grimnal across the way will tell you plate keeps you alive, but plate also keeps you standing still while the crocolisks decide which end to start on." },
        { id = "h_rogue", when = { class = { "ROGUE", "DRUID" } },
          text = "Now here's someone who knows the value of quiet feet. Leather that doesn't creak is worth its weight in gold out here, and mine doesn't." },
      },
      again = {
        { id = "h_again", text = "I'm not in a hurry, unlike my customers. Take your time." },
        { id = "h_again2", text = "Pay no mind to whatever Grimnal's shouting, and ask." },
      },
      choices = {
        { text = "Armor should be sold for what it is, not what it's called.", next = "BACK", reply = "Exactly so, and that's why I never tell anyone leather will stop an axe. Grimnal might.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Leather, plate, who cares? Sell whatever the customer believes.", next = "BACK", reply = "You'd get on well with Grimnal, then. Go and tell him I sent you.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me what you've got.", next = "BUSINESS" },
        { text = "Why leather, in a swamp?", next = "leather" },
        { text = "Grimnal says plate keeps you alive.", next = "grimnal" },
        { text = "How did a Barrens tanner end up in a swamp?", next = "barrens" },
        { text = "Who catches all these crocolisks for you?", next = "crocs" },
        { text = "My people cure hides with smoke, not oil.", next = "tauren", when = { race = "Tauren" } },
        { text = "Does your cloth stand up to spellwork?", next = "cloth", when = { class = { "MAGE", "PRIEST", "WARLOCK" } } },
        { text = "What do you miss most about the Barrens?", next = "w8_bar" },
        { text = "Farewell.", next = "END" },
      },
    },

    leather = {
      lines = {
        { id = "le_default", text = "Leather dries. Plate rusts. A soldier who can run through the reeds lives longer than one who can't. I cure mine with crocolisk oil so the water rolls off it, and the smell fades within a month or two." },
      },
      choices = {
        { text = "A month or two?", next = "leather_smell" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    leather_smell = {
      lines = {
        { id = "ls_default", text = "Or three, but in Stonard nobody notices, because everyone smells of crocolisk anyway. Hartash oils his blades with it and Grimnal his joints, so whatever he tells you, the whole square smells the same." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
        { text = "I'll take the smell, then.", next = "BUSINESS" },
      },
    },

    grimnal = {
      lines = {
        { id = "gr_default", text = "He would, and he's been saying it for years, and he'll keep saying it until the swamp swallows his shop. Plate keeps you alive if you stand and fight, but out here half the fighting is getting away from what you can't fight." },
      },
      choices = {
        { text = "A soldier stands his ground. Running isn't fighting.", next = "BACK", reply = "He'd say the same, and so would I, some days. But a soldier who stands in this swamp sinks.", fx = { align = { honor = 1 } } },
        { text = "Living to fight tomorrow is the smarter war.", next = "BACK", reply = "Smarter, aye, and Grimnal will never admit it. Light leather and quick feet, that's the swamp way.", fx = { align = { honor = -1 } } },
        { text = "Do you two actually hate each other?", next = "grimnal_truth" },
      },
    },
    grimnal_truth = {
      lines = {
        { id = "gt_default", text = "Hate him? He's the best drinking companion in Stonard, and he's never once paid for a round, which is the only thing about him I'd truly complain of. Don't tell him I said he was the best, though, because he'll be unbearable." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
        { text = "My lips are sealed.", next = "END", fx = { affinity = 1 } },
      },
    },

    barrens = {
      lines = {
        { id = "ba_default", text = "A tanner goes where the leather's needed, and Dispatch Commander Ruag sent word that Stonard's soldiers were rotting in their boots. I miss the dry Barrens every day, but nobody at the Crossroads was ever going to die for want of a good jerkin." } },
      choices = {
        { text = "What were the Barrens like?", next = "ba_like" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ba_like = {
      lines = {
        { id = "bal_default", text = "Wide and gold and hot, with zhevra on the plains and kodo the size of a hut. The hides dried in a day there, and here they take a week and come out green, so you'll understand why I talk about it so much." } },
      choices = {
        { text = "Will you go back one day?", next = "ba_back" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ba_back = {
      lines = {
        { id = "bab_default", text = "When Stonard doesn't need me, which means never, because the swamp eats leather faster than I can sew it. Besides, if I left, Grimnal would win the argument by default, and I'll not give him that." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { learn = { "stonard" } } } },
    },

    crocs = {
      lines = {
        { id = "cr_default", text = "Ogromm's hunters, mostly, and anyone else with a spear and a death wish. The sawtooth crocolisks in the south marsh have the best hides, because they're the oldest and the meanest, and every hide I cure cost somebody a bad afternoon." } },
      choices = {
        { text = "Then pay the hunters more. They take the risk.", next = "BACK", fx = { align = { order = -1 } },
          reply = "You sound like the hunters. I pay what Ruag sets, and Ruag sets it low." },
        { text = "They hunt for the Horde, not for coin. That's enough.", next = "BACK", fx = { align = { order = 1 } },
          reply = "Tell that to Ogromm, if you like your ears where they are. Hunters eat coin, same as grunts." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    tauren = {
      lines = {
        { id = "ta_default", text = "So I've heard, and in the Barrens I'd agree with you, because smoke keeps the flies off and the hide stays soft. Here the smoke can't win against the damp, so I use oil, and I hope the Earth Mother forgives the stink." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { affinity = 1 } } },
    },

    cloth = {
      lines = {
        { id = "cl_default", text = "It won't stop a blade, but it won't catch fire from your own spells either, which is more than I can say for the last warlock's robes I sold. Keep it dry and it'll last you till you're sick of it." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I tanned hides in the Barrens before this, and the hides there were dry. Everything was dry, now that I think of it." } },
    advice = { { id = "tp_ad", text = "Wear what lets you run, and know when to run in it." } },
    grimnal = { { id = "tp_grimnal", text = "He's wrong about plate and right about ale, and he's never once paid for a round." } },
    ruag = { { id = "tp_ruag", text = "He sent for me when his soldiers' boots were rotting. He sets the hunters' pay low." } },
    _none = { { id = "tp_none", text = "Couldn't tell you. Ask me about leather, and I'll have plenty to say." } },
  },
}
