-- A two-person trading camp on Stonetalon's southern edge, above the Barrens (Forever only):
-- Tuu'li, a Darkspear showman who calls himself a Magnificent Mystic, and his partner Xaphod
-- Bizznox, a Booty Bay goblin who sells picks and one white kitten. Voices: bibles/traders_forever.md
local P = RPGDialogueAPI:Pack("rpgd.stonetalon")
local TODO_NPC = P.TODO_NPC

-- Tuu'li: Darkspear "Magnificent Mystic"; sells vials and ribboned wrapping paper.
P:NPC {
  key = "tuuli", id = TODO_NPC("Tuu'li"), name = "Tuu'li", title = "Magnificent Mystic",
  bible = "bibles/traders_forever.md", role = "vendor", tier = "service",
  temper = { "jolly", "sly" }, values = { "profit", "curious" },
  notices = { "class", "purse" },
  impression = {
    first = "I suspect he knows exactly how much of it is show.",
    third = "{name} met Tuu'li, a Darkspear showman who calls himself a Magnificent Mystic, trading with a goblin partner at the edge of Stonetalon.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Come close, friend! Tuu'li see good tings in your future, mon, and good prices too." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Tuu'li sees all, mon, and what he sees in you, he not like so much." },
    { id = "g_default", text = "Come close, come close! Tuu'li sees all, mon, and what he sees right now is a customer." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, the spirits said you would return, mon. Well, Xaphod said so, but the spirits agreed." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "The stars are out, mon, and the mystic is at his most magnificent. Step up!" },
  },
  notice = {
    { id = "n_mage", cat = "class", when = { class = { "MAGE", "SHAMAN", "PRIEST" } },
      text = "Ah, a real one, mon. You'll keep Tuu'li's secrets, yes? A little mystery is good for business." },
    { id = "n_rich", cat = "purse", when = { money = { min = 200000 } },
      text = "I see gold in your future, mon, and in your purse, which is more to the point. Step closer!" },
  },
  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "Tuu'li, the Magnificent Mystic, at your service! I sell vials for your potions and pretty paper for your presents, and if you ask nicely, mon, I might tell you a little of what the spirits whisper." },
        { id = "h_troll", when = { race = "Troll" }, text = "A Darkspear cousin! Don't look at me like that, mon, a troll has to eat, and the spirits don't mind a little showmanship, I asked them." },
      },
      again = {
        { id = "h_again", text = "The mystic is listening, mon." },
        { id = "h_again2", text = "Spirits are patient, and so is my purse!" },
      },
      choices = {
        { text = "Are you really a mystic?", next = "mystic" },
        { text = "Tell my fortune, then.", next = "fortune" },
        { text = "Wrapping paper? Who buys that on a mountain road?", next = "paper" },
        { text = "How did you end up with a goblin partner?", next = "xaphod" },
        { text = "Show me your wares.", next = "BUSINESS" },
        { text = "Plenty of travellers pass on this road, I'd guess.", next = "road" },
        { text = "What did the old voodoo teach you on the islands?", next = "voodoo" },
        { text = "What's the worst fortune you ever told?", next = "w5_worst" },
        { text = "Farewell, mystic.", next = "END" },
      },
    },
    w5_worst = {
      lines = { { id = "w5_worst_l", text = "Ah. A Venture Company foreman come to Tuu'li, laughin', an' ask what de spirits see for him. Tuu'li close his eyes, an' see nothin', mon. Not darkness. Nothin'. So Tuu'li tell him de spirits be shy today, an' take his coin." } },
      choices = {
        { text = "What happened to him?", next = "w5_worst2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w5_worst2 = {
      lines = { { id = "w5_worst2_l", text = "A tree fall on him de next week, mon, one of de ones his own crew been cuttin'. Xaphod say it be coincidence. Tuu'li say maybe. But since dat day, when Tuu'li see nothin', he don't take de coin. Some fortunes, you give for free." } },
      choices = {
        { text = "Some fortunes shouldn't be sold at all.", next = "BACK", reply = "Ya, mon. That be the first true thing Tuu'li learn in dis job." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    mystic = {
      lines = {
        { id = "m_default", text = "Magnificently, mon, it says so right on my title. I have a little of the old voodoo from the islands, and a big talent for telling people what they already know, and between the two I do very well." },
      },
      choices = {
        { text = "So it's a trick.", next = "trick" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    trick = {
      big = true,
      lines = {
        { id = "tr_default", text = "A trick is something that fools people, mon. Tuu'li tells people hopeful things, and they walk away happier, so who is fooled? Tell me true, do you think that's so wrong?" },
      },
      choices = {
        { text = "Comfort is worth paying for. No harm done.", next = "BACK", reply = "Dat be what Tuu'li always say, mon, and you be the first to agree out loud. Take a vial, and walk away a little happier.", fx = { align = { honor = -1 } } },
        { text = "A lie is a lie, however kindly it's told.", next = "BACK", reply = "A lie, maybe, but a kind one, and the world got plenty of the other kind already. Tuu'li will think on it, mon, between customers.", fx = { align = { honor = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    fortune = {
      lines = {
        { id = "f_default", text = "Hmm, let me see. I see a long road, mon, and danger on it, and a great many things that need killing, and at the end of it, treasure, or maybe a very large bill from a goblin. The spirits are vague on that last part." },
        { id = "f_low", when = { maxLevel = 25 }, text = "Let me see, mon. I see you growing strong, and a great many centaur and harpies regretting it. Also, you will need vials, which I happen to sell." },
      },
      choices = {
        { text = "That's every adventurer's fortune.", next = "every" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    every = {
      lines = {
        { id = "ev_default", text = "And every adventurer's fortune comes true, mon, which makes Tuu'li the most accurate mystic in Kalimdor. You see how it works?" },
      },
      choices = {
        { text = "I see.", next = "BACK" },
      },
    },
    paper = {
      lines = {
        { id = "p_default", text = "Who you got waitin' at the other end, mon? Everybody who comes up this road is going somewhere far away, and they all got somebody. A gift wrapped nice means you thought of them, even if you bought it from a troll at the side of the road." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xaphod = {
      lines = {
        { id = "x_default", text = "Ah, Xaphod! We met in Booty Bay, mon, both of us broke and both of us clever, and we decided two clever broke people could become one rich partnership. We are still working on the rich part." },
      },
      choices = {
        { text = "Do you trust him?", next = "trust" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    trust = {
      lines = {
        { id = "t_default", text = "With my life, mon, never with my money. He would say the same about me, and we both be right, so de partnership works." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    road = {
      lines = { { id = "rd_default", text = "Every kind, mon! Horde braves going up to Sun Rock, druids going up to the Peak, goblins from the Crag who pretend not to be goblins from the Crag. Everybody stops for Tuu'li, because everybody wants to hear their road has a happy ending." } },
      choices = {
        { text = "Even the Venture Company goblins?", next = "road2" },
        { text = "Night elves stop at a troll's stall?", next = "road2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    road2 = {
      lines = { { id = "rd2_default", text = "The goblins buy the most paper, mon, for presents to their bosses, and the night elves buy the most vials and pretend they didn't see the troll who sold them. Tuu'li tells them all de same fortune, and dey all leave smiling. Peace through commerce, Xaphod calls it." } },
      choices = { { text = "Peace through commerce. Something else.", next = "BACK" } },
    },
    voodoo = {
      lines = { { id = "vd_default", text = "Enough to know de loa are real, mon, and to know Tuu'li is not the one they talk to. My grandmother could hear the spirits like you hear the wind. I can hear dem like you hear somebody talkin' in the next hut, a word here and there." } },
      choices = {
        { text = "So you do hear something, sometimes?", next = "voodoo2" },
        { text = "Then your fortunes aren't all a trick.", next = "voodoo2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    voodoo2 = {
      lines = { { id = "vd2_default", text = "Sometimes, mon, and those times I don't charge. Once I told a tauren brave not to go down de Webwinder dat day, and I don't know why I said it. He listened, and de next day he came back and bought every vial I had. I still don't know why." } },
      choices = {
        { text = "I'm Darkspear. The loa hear more than you'd think.", next = "BACK", reply = "Hush, cousin, don't speak of dem so loud on a mountain. Tuu'li still got to sleep tonight.", when = { race = "Troll" } },
        { text = "Can we turn to something else, Tuu'li?", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "A Darkspear from the islands, a little voodoo, a lot of talking. That's all the story Tuu'li needs, mon." } },
    advice = { { id = "tp_ad", text = "Always carry a spare vial, mon. You never know when you'll need to put something in it." } },
    _none = { { id = "tp_none", text = "The spirits say nothing about that, mon. Ask Xaphod; he knows the price of everything." } },
  },
}

-- Xaphod Bizznox: Booty Bay goblin trader; mining supplies and a white kitten.
P:NPC {
  key = "xaphod", id = TODO_NPC("Xaphod Bizznox"), name = "Xaphod Bizznox",
  bible = "bibles/traders_forever.md", role = "vendor", tier = "service",
  temper = { "pushy" }, values = { "profit", "practical" },
  notices = { "craft", "purse" },
  impression = {
    first = "He haggles with himself when nobody else will.",
    third = "{name} met Xaphod Bizznox, a Booty Bay goblin trading picks and a white kitten at the edge of Stonetalon.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Hey, pal, my best customer! Picks, hammers, packs, and the cute one is yours at a discount!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hey, pal. Picks, hammers, packs. Full price, and the cute one's not for sale to you." },
    { id = "g_default", text = "Hey, hey, pal, step right up! Picks, hammers, packs, and one very cute kitten, and every one of 'em is a bargain." },
    { id = "g_back", when = { metBefore = true }, text = "My favorite customer! Well, top ten. Come back to buy the kitten?" },
    { id = "g_alliance", when = { faction = "Alliance" }, text = "Alliance coin spends just like Horde coin, pal, so come right on in, nobody here's checking colors." },
  },
  notice = {
    { id = "n_mine", cat = "craft", when = { profession = "Mining" },
      text = "A miner! Sparks and sprockets, pal, you're my kinda customer. How's your pick holding up? Never mind, buy a new one." },
    { id = "n_rich", cat = "purse", when = { money = { min = 300000 } },
      text = "Whoa, whoa, you're jinglin' when you walk, pal! Have you ever thought about owning a kitten? Because that's an investment." },
  },
  start = "hello",
  nodes = {
    x8_tuu = {
      lines = {
        { id = "x8_tuu_1", text = "Tuu'li's my partner, pal, the Magnificent Mystic himself, my lookout and my very own fortune-teller, though don't tell him I said \"my.\" He sells the vials and the fancy wrapping paper, waves his hands at the harpies, and every time I quote a price he looks at me like the spirits just told him something terrible." },
      },
      choices = {
        { text = "Does he disapprove of your prices?", next = "x8_tuu2" },
        { text = "A troll partner who keeps you honest. Smart buy.", next = "x8_tuu2" },
        { text = "Give Tuu'li my regards. Something else, Xaphod.", next = "BACK" },
      },
    },
    x8_tuu2 = {
      lines = {
        { id = "x8_tuu2_1", text = "He disapproves of everything, pal, and he's still here, so either he likes me or I pay him too much. Personally I think it's the pay, but my mother always said a goblin with a friend is a goblin with an asset, so I'm callin' it an investment." },
      },
      choices = {
        { text = "Your mother sounds very wise.", next = "BACK", reply = "Wise, pal, and very expensive. I'm still payin' off her advice." },
      },
    },
    x8_ore = {
      lines = {
        { id = "x8_ore_1", text = "Copper and tin on the low slopes, silver if you're lucky, and iron up past the Crag where the Venture Company's dug half the mountain out. Every miner who wanders up here finds the good seams have already been claimed by somebody with a shredder." },
        { id = "x8_ore_2", when = { profession = "Mining" }, text = "Copper and tin on the low slopes, silver if you're lucky, and iron past the Crag, pal, and you'll want to know the Venture Company's claimed the best seams with shredders. A miner like you does better on the cliffs nobody bothers to climb." },
      },
      choices = {
        { text = "So the best ore's behind Venture lines?", next = "x8_ore2" },
        { text = "Selling picks near someone else's mine. That's bold.", next = "x8_ore2" },
      },
    },
    x8_ore2 = {
      lines = {
        { id = "x8_ore2_1", text = "Behind their lines and under their boots, pal, which is why I sell picks and not ore. A pick's a pick no matter who swings it, and if somebody wants to go steal a little iron from the Venture Company, well, I'm just a humble shopkeeper." },
      },
      choices = {
        { text = "Very humble, I'm sure.", next = "BACK", reply = "The humblest, pal. Look at my prices if you don't believe me." },
      },
    },

    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "Xaphod Bizznox, Booty Bay born and bred, at your service! Me and Tuu'li set up shop right here because everybody heading in or out of Stonetalon passes this spot, pal, and every one of 'em needs somethin'." },
        { id = "h_horde", when = { faction = "Horde" }, text = "Horde, huh? Great, love the Horde, love their coin. Tuu'li's one of yours, so you're practically family, and family pays full price." },
      },
      again = {
        { id = "h_again", text = "Time's money, pal, and I'm charging." },
        { id = "h_again2", text = "I'm all ears, pal. Big ears, for listening to customers." },
      },
      choices = {
        { text = "Do many folk need a mining pick out here?", next = "picks" },
        { text = "Is that a kitten you're selling, Xaphod?", next = "kitten" },
        { text = "What's a Booty Bay goblin doing in Stonetalon?", next = "bootybay" },
        { text = "Are you with the Venture Company?", next = "venture" },
        { text = "Let's see what you've got.", next = "BUSINESS" },
        { text = "What's the best deal you ever made on this road?", next = "w5_deal" },
        { text = "Tell me about Tuu'li.", next = "x8_tuu" },
        { text = "What kind of ore do these mountains give?", next = "x8_ore" },
        { text = "Not today, Xaphod.", next = "END" },
      },
    },
    w5_deal = {
      lines = { { id = "w5_deal_l", text = "Sold a crate of mining picks to a Venture Company crew in the morning, pal, then sold a box of bandages to the druids who'd been fightin' 'em by afternoon. Same day, same spot. That's the beauty of a crossroads. Everybody's buying from the middle." } },
      choices = {
        { text = "You don't mind selling to both sides?", next = "w5_deal2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w5_deal2 = {
      lines = { { id = "w5_deal2_l", text = "Mind? Pal, I'm a Booty Bay goblin. The day I start picking sides is the day I stop eating. Tuu'li says I got no conscience. I say I got a very flexible one, and it does yoga." } },
      choices = {
        { text = "Somebody has to sell in the middle. It's honest trade.", next = "BACK", reply = "That's what I keep tellin' Tuu'li! Finally, a customer with sense.", fx = { align = { honor = 1 } } },
        { text = "Arming both sides makes you part of the killing.", next = "BACK", reply = "Hey, I sell picks and bandages, pal. The killing they bring themselves.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    picks = {
      lines = {
        { id = "p_default", text = "Picture this, pal: you're halfway up a mountain full of ore, and your pick snaps, because it was garbage all along. And who's waiting on the way down, with a brand new pick and a very reasonable markup? This guy." },
      },
      choices = {
        { text = "That's opportunistic.", next = "opportunistic" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    opportunistic = {
      big = true,
      lines = {
        { id = "op_default", text = "Opportunistic! Thanks, pal, I'll put it on the sign. Being in the right place with the right thing is the whole secret of trade, so tell me, is a fella wrong to charge for being smart?" },
      },
      choices = {
        { text = "Charge what the market bears. That's fair trade.", next = "BACK", reply = "Finally, a customer who understands economics, pal. I'm puttin' you on my mailing list, and my kitten likes you too.", fx = { align = { honor = -1 } } },
        { text = "Charge a fair price, even when you could charge more.", next = "BACK", reply = "Ooh, a moralist in Stonetalon, now I've seen everything, pal. I'll think about it, honest, right after I've counted today's take.", fx = { align = { honor = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    kitten = {
      lines = {
        { id = "k_default", text = "One white kitten, pal, just the one, so it's a limited offer. Found her in a crate of copper ore off a boat out of Booty Bay, and believe me, I asked around, but nobody wanted to pay to claim her, so now she's inventory." },
      },
      choices = {
        { text = "You're selling a stowaway kitten?", next = "stowaway" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    stowaway = {
      lines = {
        { id = "st_default", text = "I'm finding her a loving home, pal, at a price that reflects the loving. Tuu'li says she has a mystic aura, which bumps her up a bit, and she's fed and brushed and everything, so you're getting quality." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    bootybay = {
      lines = {
        { id = "b_default", text = "Making money, pal, same as anywhere. Booty Bay's crowded with goblins all selling the same stuff, so I figured I'd go where the competition isn't, and up here, the competition is a harpy." },
      },
      choices = {
        { text = "Do the harpies bother you?", next = "harpies" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    harpies = {
      lines = {
        { id = "h_harpies", text = "Only when they're buying, which is never, so yeah, they bother me. Tuu'li waves his hands and mutters, and they mostly fly away, and I don't ask whether it's real magic or they just think he's crazy." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    venture = {
      lines = {
        { id = "v_default", text = "Whoa, whoa, pal, keep your voice down! I'm Steamwheedle, honest trade, Booty Bay. The Venture Company's the bunch chopping down half of Stonetalon, and those guys give the rest of us goblins a bad name.",
          fx = { learn = { "venture_company", "steamwheedle" } } },
      },
      choices = {
        { text = "What's the difference, really?", next = "difference" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    difference = {
      lines = {
        { id = "d_default", text = "The difference, pal, is that I sell you a pick, and they'd sell you the mountain, then cut down the trees, then charge you for the stumps. Me, I'm small, honest money, and small honest money doesn't get anybody chased out of the mountains by angry elves." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Booty Bay goblin, Steamwheedle man, small business owner. Good investment, too, pal, if you're lookin'." } },
    advice = { { id = "tp_ad", text = "Never buy the first thing you see, pal. Unless it's from me, then buy it fast." } },
    venture_company = { { id = "tp_venture", text = "Bad for business, pal, bad for the trees, and bad for every honest goblin who has to answer for 'em." } },
    _none = { { id = "tp_none", text = "Don't know, pal, and if I don't know it, there's no money in it. Ask Tuu'li, he'll make somethin' up." } },
  },
}
