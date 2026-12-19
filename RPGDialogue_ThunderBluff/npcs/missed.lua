-- Thunder Bluff, the lower rise: the other two bankers, the auctioneers, the guild lodge, the
-- shopkeepers around the lifts, and the hands at Karn's Smithy. Voices: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.thunderbluff")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Auctioneer Stampi: auctioneer on the lower rise, the lively one.
---------------------------------------------------------------------------
P:NPC {
  key = "auctioneer_stampi", id = TODO_NPC("Auctioneer Stampi"), name = "Auctioneer Stampi", gender = "male",
  bible = "bibles/missed.md", role = "vendor", tier = "service",
  communities = { "thunder_bluff" }, temper = { "cheerful", "eager" }, values = { "trade", "community" },
  notices = { "craft" },
  impression = {
    first = "Auctioneer Stampi is younger than his partner Gullem and a good deal louder, and he takes a child's delight in every strange thing that crosses the auction floor. He has a habit of stamping one hoof when a bid goes up.",
    third = "{name} met Auctioneer Stampi, the livelier of Thunder Bluff's auctioneers.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Come in, come in, friend! For you, the best things on the board, and I'll point them out!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Come in, {class}. Things are on the board. Read them yourself." },
    { id = "g_hi", text = "Come in, come in, {class}! There are things on the floor today that I have never seen before, and I have been here since sunrise." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, a familiar face! Have you brought anything from far away, or have you come to carry something off?" },
  },
  notice = {
    { id = "n_craft", cat = "craft", when = { profession = "Engineering" },
      text = "You smell of oil and black powder, friend, so you must be an engineer. Please tell me you have something that whirrs to sell." },
  },
  start = "hello",
  nodes = {
    x7_price = {
      lines = { { id = "x7_price_l", text = "I don't, friend, that's the beauty of it! I set a starting bid I would not be ashamed of and let the crowd tell me what it is worth, and the crowd is always cleverer than I am, though they are not always kinder." } },
      choices = {
        { text = "And when the crowd won't bid at all?", next = "x7_price2" },
        { text = "I'd have priced that brass bird higher.", next = "BACK", reply = "You should have bid, friend, for the crowd did not agree with you. The crowd is always cleverer than I am, though not always richer." },
        { text = "Let me ask you about something else, Stampi.", next = "BACK" },
      },
    },
    x7_price2 = {
      lines = {
        { id = "x7_price2_l", text = "Then I take it to Gullem, and he sells it in a week for half of what I hoped, and says nothing about it for the rest of the season. That silence is the most expensive lesson on the Lower Rise." },
      },
      choices = {
        { text = "Patience is worth more than shouting, then.", next = "BACK", reply = "Don't tell Gullem you said that! He would be unbearable." },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    x7_regular = {
      lines = {
        { id = "x7_regular_l", text = "There is an old Forsaken apothecary from the Pools of Vision who buys every glass thing I call, cracked or not. And there is a Bloodhoof grandmother who buys every musical thing, drums and flutes and once a goblin's whistle, and gives them all away to the calves." },
        { id = "x7_regular_e", when = { profession = "Engineering" }, text = "Engineers, mostly, like you, who buy the goblin junk for the parts inside. And there is a Bloodhoof grandmother who buys every musical thing, drums and flutes and once a goblin's whistle, and gives them all away to the calves." },
      },
      choices = {
        { text = "The grandmother sounds like a treasure.", next = "BACK", reply = "She is. She says a calf with a whistle is a calf who can be found when it wanders, which is wiser than anything I have ever said at the block." },
        { text = "What does the apothecary do with the glass?", next = "x7_regular2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_regular2 = {
      lines = { { id = "x7_regular2_l", text = "I never ask the apothecary, and he never tells. The grandmother I have asked, and she says a calf with a whistle is a calf who can be found when it wanders, which is wiser than anything I have ever said at the block." } },
      choices = {
        { text = "That's the best reason to buy anything.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else, Stampi.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Stampi, and I take the lots Gullem has no patience for, which is anything that glows, ticks or came off a ship. He says I shout too much, but nobody has ever missed a bid of mine." },
      },
      again = { { id = "h_again_x", text = "The bids can wait a moment! What is it?" },
        { id = "h_again", text = "Quickly, friend, before something interesting comes in!" },
        { id = "h_again2", text = "Yes, {class}? I am listening with one ear, I promise." },
      },
      choices = {
        { text = "Show me the lots.", next = "BUSINESS" },
        { text = "What's the strangest thing you've sold?", next = "strange" },
        { text = "You and Gullem seem an odd pair.", next = "gullem" },
        { text = "How did you become an auctioneer?", next = "x_how" },
        { text = "A city of hunters shouldn't need a market.", next = "x_st" },
        { text = "I'm a goblin, and I know a good deal.", next = "x_gb", when = { race = "Goblin" } },
        { text = "Do Forsaken trade with you?", next = "x_fs", when = { race = "Scourge" } },
        { text = "What would you most like to see come across the floor?", next = "w5_wish" },
        { text = "How do you price a thing nobody has seen before?", next = "x7_price" },
        { text = "Some of your buyers must come back again and again.", next = "x7_regular" },
        { text = "Good trading, Stampi.", next = "END" },
      },
    },
    w5_wish = {
      lines = { { id = "w5_wish_l", text = "Something from far, far away. A gnome's clockwork bird that sings. A pearl from the depths off Ratchet. A sword from the old wars that a dwarf brought home and his grandson does not want. I would shout so loud for that, they would hear me in Bloodhoof!" } },
      choices = {
        { text = "Gullem would hate the shouting, I think.", next = "w5_wish2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w5_wish2 = {
      lines = { { id = "w5_wish2_l", text = "Gullem would sigh, and then he would sell it quietly to the highest bidder while I was still shouting. That is why we are partners. I bring the crowd and he brings the sense. Between us, nobody misses a bid, and nobody leaves without a story." } },
      choices = {
        { text = "Noise and sense. That's a fine partnership.", next = "BACK", reply = "It is! Though I am the one people remember, of course." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    strange = {
      lines = { { id = "st_default", text = "A goblin once brought up a brass bird that walked by itself and laid a little brass egg every hundred steps. Three hunters bid against each other for it, and I do not think any of them knew what they wanted it for." } },
      choices = {
        { text = "Who won it?", next = "won" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    won = {
      lines = { { id = "w_default", text = "A troll from Sen'jin, who said his loa would find it funny. I hope they did, because it walked straight off the edge of the rise the next morning, and we were finding eggs at the bottom for a month." } },
      choices = { { text = "A fitting end. Something else.", next = "BACK" } },
    },
    gullem = {
      lines = { { id = "gu_default", text = "He is the slow river and I am the rain, or so my mother puts it. He taught me that a price called too quickly cheats the seller, and I have nearly learned it." } },
      choices = { { text = "Nearly is something. Something else.", next = "BACK" } },
    },
    x_how = {
      lines = {
        { id = "xh1", text = "I traded kodo leather at the Bloodhoof market as a calf, and I shouted louder than anyone. Gullem heard me from across the village and said a voice like that belonged under a roof with a counter." },
      },
      choices = {
        { text = "And you agreed?", next = "x_how2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_how2 = {
      lines = {
        { id = "xh2", text = "Not at first, for I wanted to hunt with the Thunderhorn. But the Earth Mother gives each of us one gift, and mine was shouting over a crowd. Better to use it here than scare the plainstriders." },
      },
      choices = {
        { text = "Do you still hunt?", next = "x_how3" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    x_how3 = {
      lines = {
        { id = "xh3", text = "When the house is closed and the moon is full, I take my spear to the Red Rocks. I catch nothing, mostly, because I cannot stop talking to the game, but the walk is good for me." },
      },
      choices = {
        { text = "A good walk is worth it. Something else.", next = "BACK" },
      },
    },
    x_st = {
      lines = {
        { id = "xs1", text = "So the old ones said when the city was new, and then they found they liked Orgrimmar's iron and Undercity's cloth. A herd that only grazes one field grows thin, my friend." },
      },
      choices = {
        { text = "Trade makes the tribes strong. You're right.", next = "BACK", reply = "Ha! Sold, to you, friend. Gullem will be pleased.", fx = { align = { order = -1 } } },
        { text = "The old ways fed us long before markets.", next = "BACK", reply = "Long before, and I honour them for it, though I still like the auctions.", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    x_gb = {
      lines = {
        { id = "xg1", text = "You know how to bid, and I know how to watch you bid. Gullem says to count our coins twice after a goblin leaves, but I say a good haggle is worth a short purse." },
      },
      choices = {
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    x_fs = {
      lines = {
        { id = "xf1", text = "Now and then, and they always bring strange things, little bottles and old books from Lordaeron. Gullem won't touch them, so I take them, and I wash my hooves after." },
      },
      choices = {
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
  },
  topics = {
    earth_mother = { { id = "tp_em", text = "The Earth Mother gave me a big voice, and I use it for bidding. I hope she finds that funny." } },
    background = { { id = "tp_bg", text = "I was born just after the long walk ended, and the Bloodhoof market was the first shop I ever saw, so perhaps that is why I like them so much." } },
    _none = { { id = "tp_none", text = "I have never seen one come across the floor, {class}, though I would dearly like to." } },
  },
}
