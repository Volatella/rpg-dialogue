-- Winterspring folk an earlier pass missed. Everlook: Blixxrak and Nixxrak the armour merchants, Xizzer
-- Fizzbolt, Gogo and Jack Sterling. Starfall Village: Lyranne Feathersong and Syurana. The snows: Chal
-- Fairwind, Sar Browneye, Rilan Howard, and the imp Vi'el in Darkwhisper Gorge. Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.winterspring")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Gogo: a goblin woman in Everlook.
P:NPC {
  key = "gogo", id = TODO_NPC("Gogo"), name = "Gogo", gender = "female",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "everlook" }, temper = { "cheerful", "smooth" }, values = { "friendly", "cunning" },
  notices = { "purse" },
  impression = {
    first = "Gogo is a goblin who idles about Everlook in a coat too fine for the weather and knows everybody's business in town. She laughed at most of what I said, and I am not sure all of it was meant to be funny.",
    third = "{name} met Gogo, a goblin woman with an ear for gossip in Everlook.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Well, hello there, sweetheart! Come here and get warm. I've been waiting for you!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Well, hello. You look half frozen. Go and warm yourself somewhere else, sweetheart." },
    { id = "g_default", text = "Well, hello there, sweetheart! You look half frozen and all the way lost, and I just love a new face in town." },
    { id = "g_back", when = { metBefore = true }, text = "Look who's back! I was just tellin' somebody about you, and don't worry, it was mostly nice." },
  },
  notice = {
    { id = "n_goblin", cat = "race", when = { race = "Goblin" },
      text = "Oh, one of us, and not from around here! Sit down, hon, and tell me what they're wearin' in the south these days." },
  },
  start = "hello",
  nodes = {
    x8_jack = {
      lines = {
        { id = "x8_jack_1", text = "Jack? Oh, hon, he's a sweetheart, and the worst card player in Winterspring. He lost his boots to a Bruiser last month and played the next three hands barefoot to win them back, and he did, which shows what a man can do when his toes are cold." },
      },
      choices = {
        { text = "Is he ever going home?", next = "x8_jack2" },
        { text = "A man playing cards for his boots. Everlook's finest.", next = "BACK", reply = "Everlook's finest, hon, and he'll tell you so himself." },
        { text = "Leave Jack to his cards. Something else, Gogo.", next = "BACK" },
      },
    },
    x8_jack2 = {
      lines = {
        { id = "x8_jack2_1", text = "Not while his sister's letters keep coming, hon, because every one of them says \"I told you so,\" and a man can't go home to that. He'll stay till she stops writing, or till he wins something worth bringing back, whichever's first." },
      },
      choices = {
        { text = "I hope he wins.", next = "BACK", reply = "Me too, hon. He tips well when he does." },
      },
    },
    x8_me = {
      lines = {
        { id = "x8_me_1", text = "Oh, you, sugar? Let's see. You came in through the north gate, you looked at Vizzie's prices and winced, and you've been chatting to half the town, which makes you either very friendly or very nosy. Which is it?" },
        { id = "x8_me_2", when = { race = "Goblin" }, text = "Oh, you, sugar? One of us, come up from the south, and you looked at Vizzie's prices like you were working out her margin, which I respect. You've been chatting to half the town, so tell me, friendly or nosy?" },
      },
      choices = {
        { text = "Friendly, of course.", next = "BACK", reply = "Oh, hon, that's what the nosy ones always say. I like you anyway.", fx = { trait = { witty = 1 } } },
        { text = "Nosy. Same as you.", next = "BACK", reply = "Ha! At last, an honest one. We'll get along beautifully.", fx = { affinity = 1 } },
        { text = "Who's been talking about me?", next = "x8_me2" },
      },
    },
    x8_me2 = {
      lines = {
        { id = "x8_me2_1", text = "Everybody, sugar, because there's nothing else to do in the snow. Don't worry, it's all good so far, mostly, and if it ever turns bad, come and see me first, and I'll tell you who started it, for a small consideration." },
      },
      choices = {
        { text = "I'll keep that in mind.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "I'm Gogo, and I don't sell a thing, which makes me the only honest goblin in Everlook. I keep folks company, I hear what's goin' on, and I pass it along to whoever asks nice." } },
      again = {
        { id = "h_again", text = "I got all day, sweetheart." },
        { id = "h_again2", text = "Ooh, go on, ask me another." },
      },
      choices = {
        { text = "So what's going on in Everlook?", next = "news" },
        { text = "How do you make a living, then?", next = "living" },
        { text = "You have an admirer, I hear.", next = "kezzig" },
        { text = "What's the biggest secret in Everlook?", next = "ysecret" },
        { text = "Who do you like best in town?", next = "ylike" },
        { text = "Do the Horde and Alliance get along here?", next = "yboth" },
        { text = "Got any gossip for a fellow goblin?", next = "ygob", when = { race = "Goblin" } },
        { text = "That coat's far too fine for this weather.", next = "w9_coat" },
        { text = "What do you make of Jack Sterling?", next = "x8_jack" },
        { text = "What's the gossip about me, then?", next = "x8_me" },
        { text = "Keep warm, Gogo.", next = "END" },
      },
    },

    w9_coat = {
      lines = { { id = "w9_coat_d", text = "Isn't it gorgeous? A gift from a generous friend, hon, a trader from Booty Bay who thought it would make me fall in love with him. It didn't, but it made me fall in love with the coat, so everybody won a little." } },
      choices = {
        { text = "He must have been disappointed.", next = "w9_coat2" },
        { text = "You took a gift and broke his heart?", next = "w9_coat2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    w9_coat2 = {
      lines = { { id = "w9_coat2_d", text = "He was for a week, and then he met a lovely lady fishmonger in Ratchet, so I like to think I did him a favour. In Everlook, sweetheart, nobody keeps a broken heart for long, because it's too cold to carry anything you don't need." } },
      choices = {
        { text = "Very practical of you.", next = "BACK", reply = "That's me, hon, warm and practical. Mostly warm." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    news = {
      lines = { { id = "n_default", text = "The furbolgs on the road have gone mean, the yetis are worse, and Vizzie at the inn has raised her prices and blames the furbolgs. Oh, and somebody's been scarin' the daylights out of folks with a clockwork yeti, which is the best thing to happen here all winter." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    living = {
      lines = { { id = "l_default", text = "Friends, hon, I got a lot of generous friends. A girl who's good company never pays for her own dinner in a town where everybody else is countin' coppers and starin' at the snow." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    kezzig = {
      lines = { { id = "k_default", text = "You mean Kezzig Klackwhistle, and he's just a friend who likes to stop and chat. He's meant to be courtin' Lunnix at the mining shop, so if he spends a little long over here, well, I ain't the one who ought to be watchin' the clock." } },
      choices = {
        { text = "Lunnix won't like that.", next = "lunnix" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    lunnix = {
      lines = { { id = "lx_default", text = "Lunnix has a pickaxe and a temper, and I'm fond of my head where it is. So let's say you never saw him here and I never said a word, and everybody in Everlook stays friends." } },
      choices = { { text = "I saw nothing. Something else.", next = "BACK" } },
    },
    ysecret = {
      lines = {
        { id = "yysecret_d", text = "If I told you, it wouldn't be a secret, would it, sugar? I'll give you a little one for free. Somebody in town's been selling Timbermaw beads to the Deadwood furbolgs. Guess who." },
      },
      choices = {
        { text = "Tell the Timbermaw. They deserve to know.", next = "BACK", reply = "Oh, you're a do-gooder! Fine, but don't tell them you heard it from me.", fx = { align = { honor = 1 } } },
        { text = "Keep it quiet. That's how you stay alive here.", next = "BACK", reply = "Now you sound like a local. I knew there was a goblin in you somewhere.", fx = { align = { honor = -1 } } },
      },
    },
    ylike = {
      lines = {
        { id = "yylike_d", text = "Lunnix, because she's honest, and Kezzig, because he's not. You need both kinds in a town, or it gets dull. Honest folk keep you warm, and liars keep you sharp." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yboth = {
      lines = {
        { id = "yyboth_d", text = "Inside the walls, sure, because the bruisers'll put you in the snow if you start trouble. Outside, everyone's on their own. I've seen an orc and a night elf drink together in the inn and then try to kill each other at dawn." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ygob = {
      lines = {
        { id = "yygob_v0", when = { race = "Goblin" }, text = "For you, cousin, a discount. Rumour is the Cartel's sending an auditor up here, and half the shopkeepers in Everlook are sweating ice." },
        { id = "yygob_d", text = "Sugar, I've got gossip about everyone from here to Gadgetzan. For you, a discount. Rumour is the Cartel's sending someone to audit Everlook, and half the shopkeepers are sweating ice." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    lunnix = { { id = "ytp_lunnix", text = "Lunnix sells mining gear and doesn't gossip. I think it's a waste of a good counter." } },
    everlook = { { id = "ytp_everlook", text = "Everlook's the warmest cold town in the world. Lots of gossip, lots of fur." } },
    timbermaw = { { id = "ytp_timbermaw", text = "The Timbermaw furbolgs are friendly, if you're friendly first. I've never tried." } },
    background = { { id = "tp_bg", text = "I came up to Everlook with a friend and stayed for the company. The weather sure wasn't the draw." } },
    _none = { { id = "tp_none", text = "Ooh, that one I ain't heard yet. Come back in a day or two, hon, I'll know by then." } },
  },
}

-- Jack Sterling: a human in Everlook.
P:NPC {
  key = "jack_sterling", id = TODO_NPC("Jack Sterling"), name = "Jack Sterling", gender = "male",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "everlook" }, temper = { "jovial", "wry" }, values = { "friendly", "practical" },
  notices = { "drink" },
  impression = {
    first = "Jack Sterling is a human who has settled into Everlook as though it were a seaside tavern with the wrong weather. He seems to be waiting out the winter, which in Winterspring is a long wait.",
    third = "{name} met Jack Sterling, a human passing a very long winter in Everlook.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Pull up to the fire, friend. I've saved you a good spot, and a story or two." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Pull up to the fire, {class}, if you must. Nobody's in a hurry here, least of all to talk to you." },
    { id = "g_default", text = "Pull up to the fire, {class}. Nobody in Everlook is in a hurry, since there's nowhere to hurry to that isn't under snow." },
    { id = "g_back", when = { metBefore = true }, text = "Still in Winterspring, are you? It gets hold of a person, though I couldn't tell you why." },
  },
  notice = {
    { id = "n_drunk", cat = "drink", when = { drunk = true },
      text = "You've found the cure for the cold, I see. Go easy on it, friend, because the snow outside is a hard bed for anyone who can't find the door." },
    { id = "n_human", cat = "race", when = { race = "Human" },
      text = "Another human, this far north of anywhere! Tell me you've news from the Eastern Kingdoms, and I'll forgive you if it's old." },
  },
  start = "hello",
  nodes = {
    x8_timber = {
      lines = {
        { id = "x8_timber_1", text = "Honey, mostly, and furs, and a kind of root they swear cures chills, which it doesn't, though it does make you forget you're cold. They come in through the west gate a few at a time, very polite, and they always count their coins twice, which the goblins can't stand." },
      },
      choices = {
        { text = "Do you trade with them?", next = "x8_timber2" },
        { text = "Polite furbolgs counting coins. Everlook has it all.", next = "BACK", reply = "It does, hon, and the furbolgs are the best-mannered of the lot." },
        { text = "I'll see them myself. Something else, Jack.", next = "BACK" },
      },
    },
    x8_timber2 = {
      lines = {
        { id = "x8_timber2_1", text = "Now and then, for the honey, which is the best thing I've eaten since Lakeshire. One of them told me the Winterfall used to be their cousins, and he looked so sad saying it that I bought twice the honey I needed, just to give him something to do." },
      },
      choices = {
        { text = "That was decent of you.", next = "BACK", reply = "Don't tell anyone. I've a reputation for being useless to keep up." },
      },
    },
    x8_news = {
      lines = {
        { id = "x8_news_1", text = "Would I! Anything, friend, anything at all. The last news I had was a letter from my sister that was mostly about how foolish I am, so anything else would be a holiday." },
        { id = "x8_news_2", when = { race = "Human" }, text = "Would I! You're a human, so you'll have been home more recently than me. Anything at all, friend, because the last news I had was my sister telling me how foolish I am." },
      },
      choices = {
        { text = "Stormwind's still standing, and the harbour's busy.", next = "BACK", reply = "Good, good. Then the world hasn't ended while I wasn't looking.", fx = { affinity = 1 } },
        { text = "Redridge is still fighting the Blackrock orcs.", next = "BACK", reply = "Then my sister's in the thick of it, and she'll be furious. I almost pity the orcs.", fx = { trait = { witty = 1 } } },
        { text = "I haven't been back in a long while either.", next = "x8_news2" },
      },
    },
    x8_news2 = {
      lines = {
        { id = "x8_news2_1", text = "Then we're two exiles in the snow, friend, and we might as well have a drink about it. I'll buy, which you should take as a great compliment, because I haven't bought anyone a drink since the cards turned against me." },
      },
      choices = {
        { text = "I'll take you up on that.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "Jack Sterling. I came to Everlook on a goblin's promise that there was money to be made up here, and there is, only it all seems to be made by goblins." } },
      again = {
        { id = "h_again", text = "Pull your chair in closer, friend, the draught comes right under that door." },
        { id = "h_again2", text = "The fire's not going anywhere, and neither am I." },
      },
      choices = {
        { text = "What money did the goblin promise?", next = "money" },
        { text = "Have you thought of going home?", next = "home" },
        { text = "What's Everlook like to live in?", next = "town" },
        { text = "Who was the goblin who promised you money?", next = "ygob" },
        { text = "Do you have family back home?", next = "yfam" },
        { text = "What do you do with your days?", next = "ydays" },
        { text = "A fellow human so far north. Where are you from?", next = "yfrom", when = { race = "Human" } },
        { text = "What do the bruisers play at cards?", next = "w9_cards" },
        { text = "What do the Timbermaw traders bring to Everlook?", next = "x8_timber" },
        { text = "Want news from the Eastern Kingdoms?", next = "x8_news" },
        { text = "Stay warm, Jack.", next = "END" },
      },
    },

    w9_cards = {
      lines = { { id = "w9_cards_d", text = "A goblin game called Seven Crowns, which has rules that change depending on who's winning, and who's winning is always a goblin. I lose a few silver every night, and I tell myself it's the price of company, which it is." } },
      choices = {
        { text = "Do they cheat?", next = "w9_cards2" },
        { text = "Why keep playing?", next = "w9_cards2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    w9_cards2 = {
      lines = { { id = "w9_cards2_d", text = "Openly, and they call it \"house rules,\" which I've come to admire. Every so often they let me win a hand, so I'll keep coming back, and I know exactly what they're doing, and I come back anyway, because Lakeshire never had company this good." } },
      choices = {
        { text = "At least you know the game.", next = "BACK", reply = "Aye, and that's half the fun of losing it." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    money = {
      lines = { { id = "m_default", text = "Furs, thorium and rare herbs, all lying about for anyone with a strong back. What he left out was that the furs are still on the bears, the thorium is under the yetis, and the herbs grow where the furbolgs have gone mad." } },
      choices = {
        { text = "So you never made your fortune.", next = "fortune" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    fortune = {
      lines = { { id = "f_default", text = "I made enough to pay Vizzie for the room, and I've counted that a victory. A man learns his measure in a place like this, and mine turned out to be a warm chair and a modest tab." } },
      choices = { { text = "There are worse measures. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    home = {
      lines = { { id = "ho_default", text = "It's a long road back through Felwood, and I liked that forest even less than I like the snow. I tell myself I'll go in the spring, though nobody here has been able to tell me when that is." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    town = {
      lines = { { id = "t_default", text = "It's the only place I've lived where an orc, a dwarf and a dead man will stand in the same queue for stew without a word said. The goblins' bruisers see to the peace, and the cold sees to the rest, since nobody wants to be thrown out into it." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    ygob = {
      lines = {
        { id = "yygob_d", text = "A fellow in Booty Bay called Grizzle, who said Everlook was the next Gadgetzan and I'd be in on the ground floor. The ground floor turned out to be snow, and Grizzle turned out to be gone." },
      },
      choices = {
        { text = "Find him and make him pay.", next = "BACK", reply = "I'd like to. But I'd have to get warm first.", fx = { align = { order = -1 } } },
        { text = "Let it go. You chose to believe him.", next = "BACK", reply = "True enough. I was a fool, and a cold one.", fx = { align = { order = 1 } } },
      },
    },
    yfam = {
      lines = {
        { id = "yyfam_d", text = "A sister in Lakeshire who writes me letters full of disapproval. She was right, of course. She usually is, which is the most annoying thing about her." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ydays = {
      lines = {
        { id = "yydays_d", text = "I drink, I play cards with the bruisers, and I watch the Timbermaw traders come down from the hills. Some days I help Lunnix count furs, and she pays me in soup." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yfrom = {
      lines = {
        { id = "yyfrom_d", text = "Lakeshire, in Redridge, where the worst cold is a wet spring. If you're headed back south, tell the Lakeshire inn I said hello, and that I'm still alive, more or less." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    everlook = { { id = "ytp_everlook", text = "Everlook's a goblin town with a goblin's prices. The ale is good, at least." } },
    lakeshire = { { id = "ytp_lakeshire", text = "Lakeshire's a pretty town on a lake. I'd give my boots to be there now." } },
    booty_bay = { { id = "ytp_booty_bay", text = "Booty Bay's where I made my first mistake. It's a good place for mistakes." } },
    background = { { id = "tp_bg", text = "I'm a southerner who came north after easy money, and found it wasn't easy and wasn't much." } },
    _none = { { id = "tp_none", text = "You've got me there. Ask one of the goblins; they'll know, and they'll charge you." } },
  },
}

-- Chal Fairwind: Wintersaber Trainers, the small camp in north-eastern Winterspring near Umbranse's house.
P:NPC {
  key = "chal_fairwind", id = TODO_NPC("Chal Fairwind"), name = "Chal Fairwind", gender = "female",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "winterspring_wilds" }, temper = { "calm", "watchful" }, values = { "nature", "patient" },
  notices = { "pet" },
  impression = {
    first = "Chal Fairwind of the Wintersaber Trainers keeps a small camp in the hills north-east of Everlook, close by the Spiritspeaker's house. She watches the snow for sabers and says very little about why she is posted so far from Frostsaber Rock.",
    third = "{name} met Chal Fairwind of the Wintersaber Trainers, camped in the north-eastern hills of Winterspring.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, friend. Tread as you like. The frostsaber on the ridge seems to like you too." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Tread quietly, {class}. The frostsaber on the ridge is watching, and so am I." },
    { id = "g_default", text = "Tread quietly, {class}. There is a frostsaber on the ridge above us, and she has not yet decided what she thinks of you." },
    { id = "g_back", when = { metBefore = true }, text = "You return, and the sabers did not trouble you on the way. That speaks well of you." },
  },
  notice = {
    { id = "n_pet", cat = "pet", when = { class = "HUNTER", pet = true },
      text = "{pet} walks at your heel without a leash, and watches where you watch. That is a true bond, hunter, and the trainers would respect it." },
    { id = "n_horde", cat = "race", when = { faction = "Horde" },
      text = "The Horde has no friends among the Wintersaber Trainers. I will not raise a hand while you keep yours from the cats, but do not linger." },
  },
  start = "hello",
  nodes = {
    x8_hunt = {
      lines = {
        { id = "x8_hunt_1", text = "Deer when they can find them, and the young chimaera when they cannot, which is a dangerous hunt even for a saber. The mothers teach the cubs on the hares first, and I have spent whole mornings lying in the snow watching a cub fail at a hare, and fail again, and then succeed." },
        { id = "x8_hunt_2", when = { class = "HUNTER" }, text = "Deer, and young chimaera when deer are scarce, which is dangerous even for a saber. You would like to watch the mothers teach their cubs on hares, hunter: failure after failure in the snow, and then one clean leap." },
      },
      choices = {
        { text = "Do the mothers ever lose cubs on a hunt?", next = "x8_hunt2" },
        { text = "Watching a cub learn to hunt. That sounds worth the cold.", next = "BACK", reply = "It is, and it gives back far more than the cold takes." },
        { text = "Leave the sabers to their hunting. Something else.", next = "BACK" },
      },
    },
    x8_hunt2 = {
      lines = {
        { id = "x8_hunt2_1", text = "Sometimes, to chimaera, and once to a poacher's snare, which I found and burned. A mother saber will mourn a cub for days, pacing where it fell, and I have learned not to come near her then, for grief makes even a gentle cat dangerous." },
      },
      choices = {
        { text = "Grief does that to all of us.", next = "BACK" },
      },
    },
    x8_neigh = {
      lines = {
        { id = "x8_neigh_1", text = "Sar Browneye and the dead one, Rilan Howard, yes. Rivern believes they are spies, and perhaps the dead one is, for he writes everything down. The tauren I do not fear, for she watches the sabers as I do, with respect, and she has never once raised a weapon toward them." },
        { id = "x8_neigh_2", when = { faction = "Horde" }, text = "Your Sar Browneye and the dead one, Rilan Howard. Rivern believes they are spies, and the dead one may be, for he writes everything. The tauren I do not fear, for she watches the sabers with respect and has never raised a weapon toward them." },
      },
      choices = {
        { text = "And the Forsaken?", next = "x8_neigh2" },
        { text = "A tauren who respects the sabers. That's rare.", next = "BACK", reply = "Rare, and welcome. The sabers know it too." },
      },
    },
    x8_neigh2 = {
      lines = {
        { id = "x8_neigh2_1", text = "The sabers will not go near him, and I trust the sabers. But I have watched him stand very still in the snow when a mother passes with her cubs, as if he were remembering something, and I do not know what to make of that." },
      },
      choices = {
        { text = "Maybe he remembers what it was to be alive.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "I am Chal Fairwind, of the Wintersaber Trainers. Rivern Frostwind keeps the Rock, where the sabers are raised, and I keep this side of the hills, where the wild ones come down to hunt." } },
      again = {
        { id = "h_again", text = "What more? Speak low, and the saber on the ridge may let us finish." },
        { id = "h_again2", text = "Softly, and I will answer." },
      },
      choices = {
        { text = "What do you watch for out here?", next = "watch" },
        { text = "Could you teach me to ride a frostsaber?", next = "ride" },
        { text = "A human lives in the house nearby.", next = "umbranse" },
        { text = "How did you end up posted so far from the Rock?", next = "yfar" },
        { text = "Have you lost a saber to the wild?", next = "ylost" },
        { text = "What do you think of Everlook's goblins?", next = "ygob" },
        { text = "A daughter of Teldrassil, so far from home?", next = "yhome", when = { race = "NightElf" } },
        { text = "How do you tell one saber from another?", next = "w9_tell" },
        { text = "What do the frostsabers hunt out here?", next = "x8_hunt" },
        { text = "A tauren and a Forsaken camp near your saber ground.", next = "x8_neigh" },
        { text = "Elune watch your camp.", next = "END" },
      },
    },

    w9_tell = {
      lines = { { id = "w9_tell_d", text = "By the rings on the tail, mostly, for no two frostsabers carry the same, and by the way they walk. An old female puts her feet where the snow is hardest, while a young male bounds as if the whole world were there to admire him." } },
      choices = {
        { text = "Do you name them?", next = "w9_tell2" },
        { text = "Young males sound like young soldiers.", next = "BACK", reply = "They are, and they learn the same way, by falling through thin ice." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    w9_tell2 = {
      lines = { { id = "w9_tell2_d", text = "Rivern names the ones raised at the Rock, and I keep a different list, of the wild ones, written in my own hand. They do not need names, but I do, for it is easier to grieve a cat when you know what to call her." } },
      choices = {
        { text = "That's a gentle way to keep watch.", next = "BACK", reply = "It is the only way I know. Elune made them; I only count them." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    watch = {
      lines = { { id = "w_default", text = "Which cats range where, which mothers have cubs, and who is taking pelts that are not theirs to take. The goblins' trappers know that we count, and most of them have learned to hunt bear instead." } },
      choices = {
        { text = "And those who haven't learned?", next = "poachers" },
        { text = "May I ask you something else?", next = "BACK" },
      },
    },
    poachers = {
      lines = { { id = "p_default", text = "The sabers usually teach them before I must. A frostsaber remembers a scent for years, and I have never yet had to bury a poacher that the cats did not find first." } },
      choices = { { text = "May I ask you something else?", next = "BACK" } },
    },
    ride = {
      lines = { { id = "r_default", text = "That is not mine to grant. Go to Rivern Frostwind at Frostsaber Rock, north of here, and expect to labour a long while for the sabers before one of them will carry you." } },
      choices = { { text = "I'll seek Rivern out. Another question.", next = "BACK" } },
    },
    umbranse = {
      lines = { { id = "u_default", text = "Umbranse, who says he speaks with the dead. He keeps to his house and I keep to my fire, and the sabers give his door a wide berth, which tells me there is something to his claim." } },
      choices = { { text = "May I ask you something else?", next = "BACK" } },
    },
    yfar = {
      lines = {
        { id = "yyfar_d", text = "Rivern says it is because I see well in snow-glare. I think it is because I argued with him about the young sabers, and he wanted me somewhere I could argue with the wind instead." },
      },
      choices = {
        { text = "What did you argue about?", next = "yargue" },
        { text = "May I ask you something else?", next = "BACK" },
      },
    },
    yargue = {
      lines = {
        { id = "yyargue_d", text = "Whether the cubs should be taken from the wild at all. Rivern says the Trainers keep the bloodlines strong. I say a saber raised on a rope forgets what snow is for. We are both a little right." },
      },
      choices = {
        { text = "The Trainers' way keeps the sabers safe. It's right.", next = "BACK", reply = "Perhaps. Rivern would be glad to hear it, and gladder that I did.", fx = { align = { order = 1 } } },
        { text = "Leave the cubs wild. The snow is their home.", next = "BACK", reply = "So I said. It is why I am out here, and not at the Rock.", fx = { align = { order = -1 } } },
      },
    },
    ylost = {
      lines = {
        { id = "yylost_d", text = "One, a young female called Ashmane, who heard the wild pack calling and followed them over the ridge. I did not stop her. I watch for her still, and twice I have seen tracks that might be hers." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ygob = {
      lines = {
        { id = "yygob_d", text = "They sell us rope and feed and pay in coin for every pelt the poachers bring, which I hate. Yet without Everlook the Trainers would have no supply road at all. Elune keeps strange company for us." },
      },
      choices = {
        { text = "May I ask you something else?", next = "BACK" },
      },
    },
    yhome = {
      lines = {
        { id = "yyhome_v0", when = { race = "NightElf" }, text = "I left before Teldrassil was finished, {g:brother|sister}, and have not been back. The snow suits me. Here the stars are close enough to touch, as they were in the old forests." },
        { id = "yyhome_d", text = "I left Darnassus before the tree was finished, and I have not been back. The snow suits me better than the new city. Here the stars are close enough to touch." },
      },
      choices = {
        { text = "Let me ask you another question.", next = "BACK" },
      },
    },
  },
  topics = {
    wintersaber_trainers = { { id = "ytp_wintersaber_trainers", text = "The Wintersaber Trainers raise the frostsabers on Frostsaber Rock. It is a slow, cold, honourable work." } },
    everlook = { { id = "ytp_everlook", text = "Everlook is loud and smells of oil. I go there only when I must." } },
    background = { { id = "tp_bg", text = "I have walked with the frostsabers since before these hills had a goblin town in them." } },
    _none = { { id = "tp_none", text = "The snow has not told me, and little else speaks out here." } },
  },
}

-- Sar Browneye: a tauren in northern Winterspring.
P:NPC {
  key = "sar_browneye", id = TODO_NPC("Sar Browneye"), name = "Sar Browneye", gender = "female",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "winterspring_wilds" }, temper = { "calm", "gentle" }, values = { "nature", "patient" },
  notices = { "race" },
  impression = {
    first = "Sar Browneye is a tauren who has made a camp in the northern snows of Winterspring, a long way from any grass. She watches the frostsabers hunt with a hunter's respect and has not once been heard to complain of the cold.",
    third = "{name} met Sar Browneye, a tauren hunter camped in northern Winterspring.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "The winds bring you back, friend. Sit by the fire. It's warmer now that you're here." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "The winds bring you north, {class}. Sit if you need to. I'll not stop you." },
    { id = "g_default", text = "The winds bring you a long way north, {class}. Sit by the fire, for the Earth Mother sleeps very deeply under this snow and gives little warmth." },
    { id = "g_back", when = { metBefore = true }, text = "The snow has not kept you away. It is good to see a face I know." },
  },
  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A child of the plains, here in the white country! Tell me that the grass still stands tall around Thunder Bluff, for I have begun to forget its colour." },
    { id = "n_alliance", cat = "race", when = { faction = "Alliance" },
      text = "I have no quarrel with you, and the night elves on the Rock have left my fire alone. Let us both keep that peace." },
  },
  start = "hello",
  nodes = {
    x8_warm = {
      lines = {
        { id = "x8_warm_1", text = "With a thick hide and a thicker coat, little one, and a fire that I feed with dried moss and the dung of the elk, which burns hot and smells of home. For food, I fish through the ice and eat roots that Rilan digs for me, since he does not need them." },
      },
      choices = {
        { text = "Rilan digs roots for you?", next = "x8_warm2" },
        { text = "A tauren fishing through ice. I'd like to see that.", next = "BACK", reply = "Come at dawn, little one, and bring patience, for the fish are slow up here." },
        { text = "Stay warm, Sar. Let me ask something else.", next = "BACK" },
      },
    },
    x8_warm2 = {
      lines = {
        { id = "x8_warm2_1", text = "He says it gives his hands something to do, and that the frozen ground is no harder to dig than a grave. I said that was a grim thing to say, and he said it was the only joke he knew, and I have laughed at it every day since to be kind." },
      },
      choices = {
        { text = "That's a good friend.", next = "BACK", reply = "He is, though he would not say so, and I would not make him." },
      },
    },
    x8_miss = {
      lines = {
        { id = "x8_miss_1", text = "Everyone who walks in the white country misses somewhere green, little one. I can see it in how you look at the snow, as if waiting for it to melt. Tell me, where is your green place?" },
        { id = "x8_miss_2", when = { race = "Tauren" }, text = "You miss Mulgore, as I do, child of the plains; I can see it in how you look at the snow. But tell me, where in Mulgore? Which green place do you carry?" },
      },
      choices = {
        { text = "The plains below Thunder Bluff, where the grass is gold.", next = "BACK", reply = "Then we carry the same place, and it is warmer for having two of us.", fx = { affinity = 1 } },
        { text = "Somewhere far south. I'd rather not say.", next = "BACK", reply = "Then keep it close. A place held in silence stays greener.", fx = { trait = { discreet = 1 } } },
        { text = "I don't have one anymore.", next = "x8_miss2" },
      },
    },
    x8_miss2 = {
      lines = {
        { id = "x8_miss2_1", text = "Then let the white country be your green place for now, little one, until you find another. The Earth Mother made the snow as well as the grass, and she does not mind which one you love." },
      },
      choices = {
        { text = "I'll try to love it, then.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "I am Sar Browneye, of Thunder Bluff. I came north to see the great white cats that the night elves ride, because a hunter should know every beast the Earth Mother made, even the ones she hid in the snow." } },
      again = {
        { id = "h_again", text = "The fire has stories enough for us both, little one." },
        { id = "h_again2", text = "Sit a while. The fire is patient, and so am I." },
      },
      choices = {
        { text = "What have you learned of the frostsabers?", next = "sabers" },
        { text = "This is hard country for a tauren.", next = "hard" },
        { text = "Who is the Forsaken who shares your camp?", next = "rilan" },
        { text = "Do you miss Mulgore?", next = "ymiss" },
        { text = "Have you hunted a frostsaber?", next = "yhunt" },
        { text = "What do you think of the night elves?", next = "yelves" },
        { text = "A tauren hunter should see this. Show me.", next = "yshow", when = { class = "HUNTER" } },
        { text = "What do the Wintersaber trainers think of you?", next = "w9_train" },
        { text = "How do you keep yourself warm and fed out here?", next = "x8_warm" },
        { text = "What place do I miss, do you think?", next = "x8_miss" },
        { text = "Walk with the Earth Mother.", next = "END" },
      },
    },

    w9_train = {
      lines = { { id = "w9_train_d", text = "Chal Fairwind thinks I am harmless, which is true, and Rivern Frostwind thinks I am a spy, which is not. A tauren who watches the sabers so closely must be planning something, he says, and I tell him I plan only to sit very still." } },
      choices = {
        { text = "Rivern thinks you're a spy?", next = "w9_train2" },
        { text = "Chal seems more sensible.", next = "BACK", reply = "Chal is kind, and Rivern is careful. Both are sensible, in their way." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    w9_train2 = {
      lines = { { id = "w9_train2_d", text = "I travel with a Forsaken, little one, and the kaldorei have learned not to trust the Horde's curiosity. I do not blame him. The plains taught me that a herd must be wary of every stranger, even the gentle ones." } },
      choices = {
        { text = "I hope he learns to trust you.", next = "BACK", reply = "Perhaps in a few winters. Tauren are patient, and so are the snows." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    sabers = {
      lines = { { id = "s_default", text = "They hunt as the plainstriders run, without wasting a step, and a mother will go hungry for days before her cubs do. I had thought to take a pelt home, and I find now that I would rather take the story." } },
      choices = {
        { text = "The night elves ride them. Could a tauren?", next = "ride" },
        { text = "Tell me something else.", next = "BACK" },
      },
    },
    ride = {
      lines = { { id = "r_default", text = "No cat ever born could carry one of us far, and the elves would not allow the trying. They have earned the sabers' trust over more years than my tribe can count, and I will not take by cunning what they gained by patience." } },
      choices = { { text = "Tell me something else.", next = "BACK" } },
    },
    hard = {
      lines = { { id = "h_default2", text = "Hard, and I miss the smell of rain on warm earth more than I can say. But the ancestors walked through worse than snow to find Mulgore, and I am only visiting." } },
      choices = { { text = "Tell me something else.", next = "BACK" } },
    },
    rilan = {
      lines = { { id = "ri_default", text = "Rilan Howard, of the Undercity. He does not feel the cold and I do not understand his purpose here, but he keeps the fire through the night while I sleep, and that is enough for travelling companions." } },
      choices = { { text = "Tell me something else.", next = "BACK" } },
    },
    ymiss = {
      lines = {
        { id = "yymiss_d", text = "Every morning, when I wake and there is no grass. But the Earth Mother made the snow too, and she asked me to see it. A hunter who only knows one land is a poor hunter." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yhunt = {
      lines = {
        { id = "yyhunt_d", text = "No, and I will not. They are the night elves' sacred beasts, and I respect that, though the elves would gladly shoot me for watching. A hunter can learn more by watching than by killing." },
      },
      choices = {
        { text = "Respect their sacred beasts. Watching is enough.", next = "BACK", reply = "Yes. The Earth Mother smiles on that.", fx = { align = { light = 1 } } },
        { text = "A hunter should hunt. The beasts don't belong to anyone.", next = "BACK", reply = "Perhaps, but I would rather be welcome in these hills than right.", fx = { align = { light = -1 } } },
      },
    },
    yelves = {
      lines = {
        { id = "yyelves_d", text = "They are proud and fierce, and they love their land as we love ours. If they were not at war with the Horde, I think we would be friends. Perhaps we will be, one day." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yshow = {
      lines = {
        { id = "yyshow_v0", when = { race = "Tauren" }, text = "Then watch the ridge at dawn, child of the herds. The sabers come down to drink, and they move like falling snow. Only watch, and the Earth Mother will teach you." },
        { id = "yyshow_d", text = "Then watch the ridge at dawn. The sabers come down to drink at the hot springs, and they move like snow falling. Do not make a sound, and do not hunt. Only watch." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    thunder_bluff = { { id = "ytp_thunder_bluff", text = "Thunder Bluff is home. I will go back when I have learned what the snow has to teach." } },
    rilan = { { id = "ytp_rilan", text = "The Forsaken is a strange friend. He does not breathe, and he does not complain, and that is restful." } },
    background = { { id = "tp_bg", text = "I am a hunter of Thunder Bluff, come to look upon beasts the plains never showed me." } },
    _none = { { id = "tp_none", text = "The wind has carried me no word of that. Perhaps they know in Everlook." } },
  },
}

-- Rilan Howard: a Forsaken in northern Winterspring.
P:NPC {
  key = "rilan_howard", id = TODO_NPC("Rilan Howard"), name = "Rilan Howard", gender = "male",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "winterspring_wilds" }, temper = { "dry", "cold" }, values = { "curious", "practical" },
  notices = { "race" },
  impression = {
    first = "Rilan Howard is a Forsaken standing in the northern snows of Winterspring with frost on his shoulders that he has not troubled to brush off. He says the cold preserves him nicely, and he watches the night elves' saber ground with a clerk's attention.",
    third = "{name} met Rilan Howard, a Forsaken keeping watch in northern Winterspring.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "You're shivering. Here, take my coat. Don't look so surprised, I don't do this for many." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You're shivering. Good. Maybe the cold will teach you something." },
    { id = "g_default", text = "You're shivering, {class}. I'd offer sympathy, but I gave up feeling the cold some years ago, along with most other things." },
    { id = "g_back", when = { metBefore = true }, text = "Back in the snow. You living do enjoy testing how much you can endure." },
  },
  notice = {
    { id = "n_forsaken", cat = "race", when = { race = "Scourge" },
      text = "One of ours, this far from the Undercity. You'll have noticed that nothing rots up here, which makes it the healthiest climate either of us is likely to find." },
    { id = "n_nelf", cat = "race", when = { race = "NightElf" },
      text = "A night elf. You may tell your saber-keepers that I am only looking, and that I've no use at all for a cat." },
  },
  start = "hello",
  nodes = {
    x8_saber = {
      lines = {
        { id = "x8_saber_1", text = "Precisely what I am: that is what they see. They are the only creatures in Winterspring that look at me and know it. A frostsaber's eyes are very honest, and what they say is \"dead meat that walks.\" I find it unpleasant to be correctly identified." },
        { id = "x8_saber_2", when = { race = "Scourge" }, text = "You'll know the feeling, I expect: they look at us and know precisely what we are. A frostsaber's eyes are very honest, and what they say is \"dead meat that walks,\" and it is unpleasant to be correctly identified." },
      },
      choices = {
        { text = "Have they ever attacked you?", next = "x8_saber2" },
        { text = "Honesty is rare. Even in a cat.", next = "BACK", reply = "Rarer in kings than in cats, in my experience." },
        { text = "Leave the cats to Chal. Something else, Rilan.", next = "BACK" },
      },
    },
    x8_saber2 = {
      lines = {
        { id = "x8_saber2_1", text = "Never, which is the strangest part. They circle me and sniff and then walk away, as if I were not worth the trouble of killing. I have been rejected by kings and by my own wife, but never before by a cat, and it stings a little." },
      },
      choices = {
        { text = "Perhaps they're being kind.", next = "BACK", reply = "Kindness from a predator. I shall add it to the report, under \"inexplicable.\"" },
      },
    },
    x8_town = {
      lines = {
        { id = "x8_town_1", text = "Once a month, for ink and paper, and the goblins sell to me without a flicker, because coin is coin and they have dealt with stranger customers. The bruisers watch me, and the barmaid makes the sign of the Light, and I buy my ink and walk back out into the clean cold." },
      },
      choices = {
        { text = "The goblins don't mind you?", next = "x8_town2" },
        { text = "A dead clerk buying ink. That must cause a stir.", next = "x8_town2" },
      },
    },
    x8_town2 = {
      lines = {
        { id = "x8_town2_1", text = "Goblins mind nothing that pays, which is the most restful thing about them. I find Everlook almost charming, in the way that a well-run ledger is charming: everything is accounted for, and nothing is forgiven." },
      },
      choices = {
        { text = "A ledger town. That suits it.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "Rilan Howard, late of Lordaeron and lately of the Undercity. I was sent to see what the night elves are about on that rock of theirs, and I have discovered that they are raising large cats, which I could have reported from a warmer distance." } },
      again = {
        { id = "h_again", text = "Was there more? I've nothing but time and ice." },
        { id = "h_again2", text = "Questions break up the watching, so I welcome them." },
      },
      choices = {
        { text = "Who sent you?", next = "sent" },
        { text = "The cold doesn't trouble you at all?", next = "cold" },
        { text = "You travel with a tauren.", next = "sar" },
        { text = "What do you think of the night elves?", next = "yelves" },
        { text = "Do you remember your life before?", next = "ybefore" },
        { text = "Is it lonely, being Forsaken?", next = "ylonely" },
        { text = "I'm Forsaken too. How do you bear it?", next = "ybear", when = { race = "Scourge" } },
        { text = "What do you write in your reports?", next = "w9_report" },
        { text = "The frostsabers frighten you?", next = "x8_saber" },
        { text = "Do you ever go into Everlook?", next = "x8_town" },
        { text = "I'll leave you to the snow.", next = "END" },
      },
    },

    w9_report = {
      lines = { { id = "w9_report_d", text = "Numbers, mostly: how many Sentinels at Starfall, how many sabers at the Rock, how often the patrols pass. Then a line or two about the weather, because whoever reads them in the Undercity has not felt weather in years and seems to enjoy it." } },
      choices = {
        { text = "Is that spying?", next = "w9_report2" },
        { text = "Who reads them?", next = "w9_report2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    w9_report2 = {
      lines = { { id = "w9_report2_d", text = "It's counting, and the Dark Lady likes to know what's counted. I have no idea who reads them, and I prefer it that way, since in the Undercity the less you know about your superiors, the longer you remain unpleasantly intact." } },
      choices = {
        { text = "Sound advice for the living too.", next = "BACK", reply = "It's the only advice the dead give freely." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    sent = {
      lines = { { id = "s_default", text = "Someone in the Undercity who wished to know how the Alliance comes by its mounts, and whether the method might be borrowed. I shall tell them it requires several years of kindness, and I expect that to end the inquiry." } },
      choices = {
        { text = "The Forsaken can't manage kindness?", next = "kindness" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    kindness = {
      lines = { { id = "k_default", text = "We can imitate it for an afternoon, as a rule. A frostsaber takes one sniff of a dead man and remembers urgent business elsewhere, and I find I can't fault the animal's judgment." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    cold = {
      lines = { { id = "c_default", text = "It stiffens the joints a little in the mornings, and that is all. I'll confess there's a certain peace in a country where everything is as cold as I am." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    sar = {
      lines = { { id = "sa_default", text = "Sar Browneye, who came for the cats and stays for reasons she calls reverence. She talks to the mountain and it doesn't answer, and she seems entirely content with the arrangement, which I envy more than I'd tell her." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    yelves = {
      lines = {
        { id = "yyelves_d", text = "They are very old, very proud, and very fond of cats. They also hate me on sight, which is efficient of them. I admire their patience, if not their manners." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ybefore = {
      lines = {
        { id = "yybefore_d", text = "A clerk in Lordaeron's treasury, with a wife and a little garden. I remember the smell of ink and roses. I don't remember their faces, which is perhaps a mercy the Dark Lady arranged." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ylonely = {
      lines = {
        { id = "yylonely_d", text = "The tauren keeps me company, and she does not flinch, which is more than most living do. Some of my kind would say I've grown soft. Others would say I've remembered something worth keeping." },
      },
      choices = {
        { text = "Friendship is worth keeping, even dead.", next = "BACK", reply = "Yes, I suspect so, though I'd never say it in the Undercity.", fx = { align = { light = 1 } } },
        { text = "The Forsaken stand alone. Trust nobody.", next = "BACK", reply = "That is the Dark Lady's teaching. It is also very cold advice.", fx = { align = { light = -1 } } },
      },
    },
    ybear = {
      lines = {
        { id = "yybear_v0", when = { race = "Scourge" }, text = "By keeping busy, and by not thinking about the before too often. You'll know that trick already, I suspect. The cold helps." },
        { id = "yybear_d", text = "By keeping busy, and by not thinking about the before too often. The cold helps. It numbs what little there is left to numb." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    undercity = { { id = "ytp_undercity", text = "The Undercity is warm and damp and full of plotting. I prefer the snow." } },
    frostsabers = { { id = "ytp_frostsabers", text = "Great white cats. They frighten me, and I am already dead." } },
    background = { { id = "tp_bg", text = "I kept accounts in Lordaeron before the plague. Now I keep them for the Undercity, on rather stranger subjects." } },
    _none = { { id = "tp_none", text = "I haven't been asked to look into that, and I don't volunteer." } },
  },
}

-- Vi'el: imp, Exotic Reagent Merchant, at the bottom of Darkwhisper Gorge.
P:NPC {
  key = "viel", id = TODO_NPC("Vi'el"), name = "Vi'el", title = "Exotic Reagent Merchant", gender = "male",
  bible = "bibles/missed.md", role = "vendor", tier = "service",
  communities = { "winterspring_wilds" }, temper = { "sharp", "chatty" }, values = { "greedy", "cunning" },
  notices = { "warlock" },
  impression = {
    first = "At the bottom of Darkwhisper Gorge, past the demons, an imp called Vi'el keeps a shop of reagents I had never seen before. He was astonished that I had got in, and recovered quickly enough to try to sell me something.",
    third = "{name} met Vi'el, an imp who sells exotic reagents at the bottom of Darkwhisper Gorge in Winterspring.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Oh, it's you! The big fellow lets you in now, I see. Good. Come, look at what I've got!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "What?! How did you get past the big fellow again? Never mind. What do you want?" },
    { id = "g_default", text = "What?! How did you get past the big fellow at the door? Oh, never mind, business has been dreadful, so come in and tell me which of your infernal needs I can meet." },
    { id = "g_back", when = { metBefore = true }, text = "{name}, back so soon! Yes, I know your name, I'm a demon, it's what we do, and I know your true one as well, so I'd buy something expensive." },
  },
  notice = {
    { id = "n_warlock", cat = "warlock", when = { class = "WARLOCK" },
      text = "A warlock! Don't get ideas, I'm already spoken for, and my master's contract has very ugly penalty clauses for anyone who tries to poach the help." },
  },
  start = "hello",
  nodes = {
    x8_pay = {
      lines = {
        { id = "x8_pay_1", text = "Gold, preferably, though I'll take a favour from the right sort of warlock and a secret from the wrong sort. I once took a whole wheel of cheese, which I regret, because it went off in a week and the felhound upstairs has been following me ever since." },
        { id = "x8_pay_2", when = { class = "MAGE" }, text = "Gold, preferably, and from a mage I'd take a well-made enchantment, because nobody down here can make one. I once took a wheel of cheese, which I regret, because it went off in a week and the felhound upstairs still follows me." },
      },
      choices = {
        { text = "What does a secret buy?", next = "x8_pay2" },
        { text = "An imp who takes cheese. You're not very demonic.", next = "BACK", reply = "I'm demonic enough, friend. I'm just hungry as well." },
        { text = "Keep your prices. I'll ask something else.", next = "BACK" },
      },
    },
    x8_pay2 = {
      lines = {
        { id = "x8_pay2_1", text = "Depends on the secret, friend. A good one buys a jar of something rare; a great one buys the jar and a warning about which of the demons upstairs is in a mood. I sell the warnings cheap, because a dead customer doesn't come back." },
      },
      choices = {
        { text = "A practical imp.", next = "BACK", reply = "The most practical in the gorge, and the only one who's still in business." },
      },
    },
    x8_light = {
      lines = {
        { id = "x8_light_1", text = "Once, when my master summoned me up to the top of the gorge for an errand, and I hated every minute of it. Too bright, too clean, and full of birds that looked at me as if I were lunch. I came back down and lay in my favourite corner for a week." },
      },
      choices = {
        { text = "You don't miss the sun at all?", next = "x8_light2" },
        { text = "An imp who's afraid of birds. That's a new one.", next = "BACK", reply = "Not afraid, friend. Offended. There's a difference." },
      },
    },
    x8_light2 = {
      lines = {
        { id = "x8_light2_1", text = "Miss it? Friend, I'm from the Twisting Nether, where the closest thing to sunlight is a burning soul. The gorge is dark and foul and quiet, and I find it charming, and I'd thank you not to tell the warlocks I said so." },
      },
      choices = {
        { text = "Your secret's safe.", next = "BACK", reply = "Excellent. That'll be one secret, paid in full." },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "Vi'el, exotic reagents, sole proprietor and, I regret to say, sole employee. I've got rods, runes and things in jars that would make your alchemist faint, and I can't stop myself buying whatever you put on the counter either, which is a curse I'd thank you not to abuse." } },
      again = {
        { id = "h_again", text = "Well? Buy, sell or ask, but do one of them!" },
        { id = "h_again2", text = "Yes, yes, what now?" },
      },
      choices = {
        { text = "An imp, keeping shop down here?", next = "why" },
        { text = "Who is your master?", next = "master" },
        { text = "Can you repair my armour?", next = "repair" },
        { text = "What would it cost to bind you instead?", next = "bind", when = { class = "WARLOCK" } },
        { text = "What's the strangest thing you sell?", next = "yodd" },
        { text = "Do the demons above trouble you?", next = "ydemons" },
        { text = "Would you leave if you could?", next = "yleave" },
        { text = "A warlock could use an imp like you.", next = "ylock", when = { class = "WARLOCK" } },
        { text = "Who's the big fellow at the door?", next = "w9_door" },
        { text = "What do you take as payment, down here?", next = "x8_pay" },
        { text = "Do you ever see daylight?", next = "x8_light" },
        { text = "I'll be going.", next = "END" },
      },
    },

    w9_door = {
      lines = {
        { id = "w9_door_d", text = "Him? He's a doorman, more or less, the Legion's idea of security, which means he's very large and very dim and he hits anything that isn't on fire. I told him you were a delivery, and he believed me, which tells you everything about the Legion's standards." },
        { id = "w9_door_v1", when = { class = "WARLOCK" }, text = "You'd know his kind, warlock: very large, very dim and very fond of hitting things that aren't on fire. I told him you were a delivery, and he believed me, which says more about the Legion's hiring than I'd like." },
      },
      choices = {
        { text = "You lied to a demon for me?", next = "w9_door2" },
        { text = "Why does a guard let you keep shop?", next = "w9_door2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    w9_door2 = {
      lines = { { id = "w9_door2_d", text = "Lying to demons is the only sport down here, and I'm the champion. He lets me stay because I keep the gorge stocked with things the Legion's servants need, and because I'm too small to be worth the effort of stepping on." } },
      choices = {
        { text = "Small and clever, then.", next = "BACK", reply = "Finally, someone who appreciates my finer qualities!" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Nobody robs a shop with a doomguard on the path! The stock keeps better near the gorge's own foulness, too. The drawback, which nobody thought of, is that nobody shops at one either." } },
      choices = {
        { text = "Who are your customers, then?", next = "customers" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    customers = {
      lines = { { id = "c_default", text = "Warlocks who want something they oughtn't to have, and the odd lunatic who fought his way down for the sport of it. You're the second kind, I'd guess, and I mean that as a compliment to your purse." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    master = {
      lines = { { id = "m_default", text = "My warlock, and that's as much of a name as you're getting. Cause trouble in here and I'll call for him, and then we'll both be sorry, because he's in a foul mood whenever he's interrupted." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    repair = {
      lines = { { id = "r_default", text = "Do I look like I own a hammer? Everlook's a mile or so north, and the goblins there will bang out your dents, so buy something from me first and then go and bother them." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    bind = {
      lines = { { id = "b_default", text = "Ooh, a new posting? It has been dull down here, and I shouldn't say that. No, no, forget I spoke, because the price would be a slice of your life, you'd never pay it, and my master reads my thoughts on alternate days." } },
      choices = { { text = "Keep your post, imp. Something else.", next = "BACK" } },
    },
    yodd = {
      lines = {
        { id = "yyodd_d", text = "A jar with a felhound's eyeball in it that still blinks when you say its name. I haven't sold it yet, mostly because nobody knows its name, and I'm not telling." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ydemons = {
      lines = {
        { id = "yydemons_d", text = "They trouble everyone. They're the Legion's leftovers, the ones who didn't get the message that the war is over. I keep the door locked and sell them nothing. Well, almost nothing." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yleave = {
      lines = {
        { id = "yyleave_d", text = "Leave? And go where, a warlock's pocket? At least down here I'm my own master, mostly. Some imps dream of freedom, and some dream of a big master to serve. I dream of profit." },
      },
      choices = {
        { text = "Freedom is worth more than any master.", next = "BACK", reply = "Pfft. Says someone who's never been summoned by the ears.", fx = { align = { order = -1 } } },
        { text = "Every imp needs a master. You're no different.", next = "BACK", reply = "Oh, charming. Remind me to raise your prices.", fx = { align = { order = 1 } } },
      },
    },
    ylock = {
      lines = {
        { id = "yylock_v0", when = { class = "WARLOCK" }, text = "Oh, no, no, you put that soul shard away. I've got a shop to run. Summon your own imp, warlock, for this one is self-employed." },
        { id = "yylock_d", text = "Oh, no, no, no, you put that soul shard away right now. I've got a shop to run. If you want an imp, summon your own. I'm self-employed." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    darkwhisper_gorge = { { id = "ytp_darkwhisper_gorge", text = "Darkwhisper Gorge is full of demons, ice and bad memories. Excellent location for a shop, really." } },
    burning_legion = { { id = "ytp_burning_legion", text = "The Legion lost. I didn't. That's all you need to know." } },
    background = { { id = "tp_bg", text = "Summoned, bound and put behind a counter. I've had worse masters, and far worse hours." } },
    _none = { { id = "tp_none", text = "I might know, and I might sell it to you, but not at the price you're thinking of." } },
  },
}
