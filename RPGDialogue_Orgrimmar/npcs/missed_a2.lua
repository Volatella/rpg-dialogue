-- Missed Orgrimmar folk, part two: the Valley of Honor. The smiths of the Burning Anvil (Krathok Moltenfist,
-- Aturk the Anvil, Borgosh Corebender, Kelgruk Bloodaxe) and the valley's traders (Gorina, Koru, Kiro).
-- Voices: bibles/missed_a.md
local P = RPGDialogueAPI:Pack("rpgd.orgrimmar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Aturk the Anvil: grumpy armorsmith who misses the old wars.
P:NPC {
  key = "aturk", id = TODO_NPC("Aturk the Anvil"), name = "Aturk the Anvil", gender = "male",
  bible = "bibles/missed_a.md", role = "armorsmith", tier = "quest",
  communities = { "orgrimmar" }, temper = { "grumpy", "blunt" }, values = { "tradition", "loyal" },
  notices = { "craft", "class" },
  impression = {
    first = "Aturk the Anvil hammers plate in the Valley of Honor and grumbles in time with the strokes. He thinks the old days of war were better than these, he thinks the Warchief's peace is a strange thing, and he obeys the Warchief all the same.",
    third = "{name} met Aturk the Anvil, a gruff armorsmith who misses the old wars and follows Thrall regardless.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You. Hmph. Pull up a stump, then, if you must, since you are better company than most who stand in my light." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hrm, you. Say what you want and stand back, {class}, because I've no intention of stopping my hammer for you." },
    { id = "g_default", text = "Hmph. Another one come to stand in my light. Say what you want, {class}, and do not expect me to stop hammering for it." },
    { id = "g_back", when = { metBefore = true }, text = "You are back, are you? The plate is no closer to finished for your asking." },
    { id = "g_done", when = { questDone = TODO_QUEST("The Old Ways") }, text = "The armorsmith returns. Your work was not shameful, and that is as much praise as you will get out of me today." },
  },
  notice = {
    { id = "n_smith", cat = "craft", when = { profession = "Blacksmithing" },
      text = "You have a smith's forearms, at least. In my day that meant you had made armor for a war, and not buckles for a market." },
  },
  start = "hello",
  nodes = {
    w2appr = {
      lines = { { id = "w2a_default", text = "I have taken six, and not one of them lasted past the first winter. They come to me wanting to make champions' plate, and I set them to rivets for a season, and they go off to Okothos complaining that the old anvil is cracked after all." } },
      choices = {
        { text = "What would keep one at your forge?", next = "w2appr2" },
        { text = "A season of rivets would drive me off too.", next = "BACK", reply = "Then you'd be no smith of mine. The rivets are where the real ones show themselves." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2appr2 = {
      lines = {
        { id = "w2a2_smith", when = { profession = "Blacksmithing" }, text = "Patience, which you may have, since you have not walked off yet. A smith who can make a thousand rivets that all hold can make a breastplate that holds, and one who cannot, never will, however pretty his hammering." },
        { id = "w2a2_default", text = "Patience, and nothing else. A smith who can make a thousand rivets that all hold can make a breastplate that holds, and one who cannot never will, however pretty his hammering looks." },
      },
      choices = { { text = "Sound teaching, if hard.", next = "BACK" }, { text = "Let me take this in another direction.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_active", when = { questActive = TODO_QUEST("The Old Ways") }, text = "Where is the armor I asked of you? An armorsmith of the old kind would have had it stacked at my feet by now, and he would not have stopped to chat." },
        { id = "h_default", text = "They call me Aturk the Anvil, because I have been struck more times than one and I have not cracked. I make armor the way it was made when the clans marched to war, which is to say properly." },
      },
      again = {
        { id = "h_again", text = "What now? Out with it." },
        { id = "h_again2", text = "Hmph. Ask, then, since you will ask anyway." },
      },
      choices = {
        { text = "I want to prove myself as an armorsmith.", next = "BUSINESS", when = { profession = "Blacksmithing" } },
        { text = "You miss the old days.", next = "old" },
        { text = "What makes armor proper?", next = "proper" },
        { text = "Who else works these forges?", next = "forges" },
        { text = "You'd make peace with no one, then?", next = "xstance" },
        { text = "What was the hardest armor you ever made?", next = "xhardest" },
        { text = "I wear plate as an orc should.", when = { race = "Orc", class = { "WARRIOR", "PALADIN" } }, next = "xorc" },
        { text = "Do you ever take an apprentice, Aturk?", next = "w2appr" },
        { text = "I'll leave you to your grumbling.", next = "END" },
      },
    },
    old = {
      lines = { { id = "o_default", text = "Some mornings more than others, and I am not ashamed to say so. There was always a war then, and a smith knew what his work was for, because he saw it march out in the morning and come back dented at night." } },
      choices = {
        { text = "And the Warchief's peace between the clans?", next = "peace" },
        { text = "Those old days ended in the camps.", next = "camps" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    peace = {
      lines = { { id = "p_default", text = "I never thought to see Warsong and Frostwolf and Blackrock exiles share one city without a blade drawn, and I still do not understand it. But Thrall is Warchief and he broke our chains, so I hold my tongue and hammer what he asks." } },
      choices = {
        { text = "You don't hold it very well.", next = "tongue" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    tongue = {
      lines = { { id = "t_default", text = "Ha! No, I do not, and Krathok tells me so every day. An old orc is allowed to complain so long as he obeys, and I have never once failed to obey." } },
      choices = { { text = "There's another matter I'd like to raise.", next = "BACK", fx = { affinity = 1 } } },
    },
    camps = {
      lines = { { id = "c_default", text = "They did, and you need not remind me, because I sat in one with nothing to hammer for years. That is a thing the demon's blood did to us and not the war itself, though I grant you it is hard to pull the two apart.", fx = { learn = { "internment" } } } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    proper = {
      lines = {
        { id = "pr_warrior", when = { class = "WARRIOR" }, text = "You wear it, warrior, so you know already. It is plate that turns the blow you did not see coming, and it is heavy, because anything light enough to be comfortable is light enough to be cut through." },
        { id = "pr_default", text = "It is thick where the blow lands and it bends before it breaks. The young smiths chase ornament and call it craft, but ornament never stopped a dwarf's hammer." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    forges = {
      lines = { { id = "f_default", text = "Krathok judges, Okothos teaches armor, and Borgosh and Kelgruk make weapons and think that makes them the important ones. A weapon wins a fight, I tell them, but armor is why you are alive to have the next one." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    xstance = {
      lines = {
        { id = "xstance_default", text = "With nobody who has not earned it. The Warchief talks with tauren and Forsaken and even humans at Theramore, and perhaps he is wise, but I remember who burned the clans' homes." },
      },
      choices = {
        { text = "The old hatreds kept us in chains. Let them go.", next = "BACK", reply = "Hmph. You sound like the Warchief, and I cannot argue with him either.", fx = { align = { light = 1 } } },
        { text = "Never forget who wronged us. Keep the hatred sharp.", next = "BACK", reply = "Now that is an orc talking. Keep it sharp, but keep it sheathed in this city.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhardest = {
      lines = {
        { id = "xhardest_default", text = "A breastplate for a Blackrock captain before the Dark Portal, so heavy two peons carried it. He died in it anyway, at Hillsbrad, because a knight found the one strap I had made too thin." },
      },
      choices = {
        { text = "You still blame yourself.", next = "xblame" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xblame = {
      lines = {
        { id = "xblame_default", text = "I blame the strap, and I made the strap. That is why every strap I make now is too thick, and the young smiths laugh, and none of their customers have died of a strap yet." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xorc = {
      lines = {
        { id = "xorc_default", text = "Good. Then you know plate is not for hiding in. It is for walking forward while the enemy wastes his blows on you, and I will make it so for as long as these arms work." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I have made armor for three wars and sat idle through one captivity. I know which I preferred." } },
    internment = { { id = "tp_int", text = "The humans penned us like cattle, and we let them, because the fire had gone out of us. I do not like to speak of it." } },
    second_war = { { id = "tp_x_second_war", text = "I armored the Horde for the Second War, and we lost it anyway. Armor holds the blow, not the war." } },
    blackrock = { { id = "tp_x_blackrock", text = "My old clan, before the camps. I do not speak well of what it became under that fool on the mountain." } },
    _none = { { id = "tp_none", text = "Hmph. I know armor and I know complaining, and that is neither." } },
  },
}

-- Kelgruk Bloodaxe: weapon crafter beside Borgosh.
P:NPC {
  key = "kelgruk", id = TODO_NPC("Kelgruk Bloodaxe"), name = "Kelgruk Bloodaxe", gender = "male",
  bible = "bibles/missed_a.md", role = "weapon crafter", tier = "service",
  communities = { "orgrimmar" }, temper = { "steady", "dry" }, values = { "craft", "practical" },
  notices = { "craft", "class" },
  impression = {
    first = "Kelgruk Bloodaxe turns out axe-heads in the Valley of Honor, one after another, each the same as the last. Borgosh dreams aloud at the next fire, and Kelgruk listens and keeps the grunts armed in the meantime.",
    third = "{name} met Kelgruk Bloodaxe, a weapon crafter at the forges of the Valley of Honor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Throm-ka, friend. Tell me what you want made, and I'll give it my best steel." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Throm-ka, {class}. If you want a weapon made, speak up. I'll make it, but I won't enjoy it." },
    { id = "g_default", text = "Throm-ka, {class}. If you want a weapon made, speak up over the hammer." },
    { id = "g_back", when = { metBefore = true }, text = "Back at last. That makes forty axe-heads since you were last here, if you were wondering." },
  },
  notice = {
    { id = "n_smith", cat = "craft", when = { profession = "Blacksmithing" },
      text = "A fellow smith. Good, then I will not have to explain why I cannot stop in the middle of a heat." },
  },
  start = "hello",
  nodes = {
    w2broken = {
      lines = { { id = "w2bk_default", text = "It goes into the crucible with the others, and comes out as three new heads by the end of the week. I keep the hafts, though, because a haft that broke tells me where the grunt was holding it wrong, and I cut the next ones to suit." } },
      choices = {
        { text = "Do the grunts ever ask for the old axe back?", next = "w2broken2" },
        { text = "That's a thrifty way to work.", next = "BACK", reply = "Thrift is a smith's virtue. Iron does not grow on trees in Durotar." },
        { text = "Let's speak of something else, Kelgruk.", next = "BACK" },
      },
    },
    w2broken2 = {
      lines = {
        { id = "w2bk2_warrior", when = { class = "WARRIOR" }, text = "Some do, the ones who killed something they're proud of with it. You'd understand that, warrior. For them I take a sliver of the old head and fold it into the new one, and I don't charge extra, so don't tell Borgosh." },
        { id = "w2bk2_default", text = "Now and then, when they killed something they're proud of with it. For those I fold a sliver of the old head into the new one, and I don't charge extra for it, so don't tell Borgosh." },
      },
      choices = { { text = "Your secret's safe with me.", next = "BACK" }, { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    kb_same = {
      lines = { { id = "kb_same_l", text = "They should, because a grunt who loses his axe in the Barrens should be able to pick up his neighbour's and swing it the same way. Sameness is a virtue in a weapon that a hundred orcs will carry." } },
      choices = {
        { text = "So every axe is made to one pattern.", next = "kb_same2" },
        { text = "A champion wants something different.", next = "kb_same2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    kb_same2 = {
      lines = { { id = "kb_same2_l", text = "One pattern, aye, which I keep on a board beside the forge, cut from the haft of an axe that served a grunt for ten years. Borgosh makes champions' weapons, and I make soldiers' weapons, and the Horde needs far more soldiers." } },
      choices = {
        { text = "A plain axe in many hands wins more wars.", next = "BACK", reply = "I'll say so to Borgosh's face. Don't tell him I said it so plainly, though.", fx = { align = { order = 1 } } },
        { text = "One great weapon can turn a battle.", next = "BACK", reply = "Sometimes it can, if the right orc carries it. But the right orc dies too, and then you've a hundred grunts with nothing.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    kb_boy = {
      lines = { { id = "kb_boy_l", text = "An orphan from Matron Battlewail's house, sent to me to learn a trade. He works the bellows in the morning and runs off to fight imaginary humans in the afternoon, and I let him, because I did the same at his age." } },
      choices = {
        { text = "Will he make a smith?", next = "kb_boy2" },
        { text = "Battlewail sends you apprentices?", next = "kb_boy2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    kb_boy2 = {
      lines = { { id = "kb_boy2_l", text = "He might, if he learns to show up every day. The matron sends her older ones to the forges and the kennels, because she says a trade is the only inheritance she can give them, and I think she's right." } },
      choices = {
        { text = "A good thing to give a child.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_smith", when = { profession = "Blacksmithing" }, text = "Kelgruk Bloodaxe. If you have chosen the weaponsmith's road, then I have a thing or two to show you once Borgosh has had his say, and I will take less time about it." },
        { id = "h_default", text = "I am Kelgruk Bloodaxe, and I make weapons, as my name ought to tell you. Somebody has to forge the hundred plain axes the Horde needs today, and I do not mind that it is me." },
      },
      again = {
        { id = "h_again", text = "Something more? I can talk through one more heat." },
        { id = "h_again2", text = "I'll stop the hammer if you shout. What is it?" },
      },
      choices = {
        { text = "Show me what you can teach.", next = "BUSINESS", when = { profession = "Blacksmithing" } },
        { text = "A hundred plain axes sounds like dull work.", next = "plain" },
        { text = "What do you make of Borgosh's dream?", next = "borgosh" },
        { text = "How many axes do you make in a day?", next = "xcount" },
        { text = "Is a weaponsmith's work honourable?", next = "xhonor" },
        { text = "A shaman needs a weapon too. What would you give me?", when = { class = "SHAMAN" }, next = "xshaman" },
        { text = "Your axes all look the same to me.", next = "kb_same" },
        { text = "Who works the bellows for you?", next = "kb_boy" },
        { text = "What happens to an axe that comes back broken?", next = "w2broken" },
        { text = "Good forging, Kelgruk.", next = "END" },
      },
    },
    plain = {
      lines = { { id = "p_default", text = "It is honest work, and there is a difference. A grunt in the Barrens does not need a legend in his hand; he needs an axe that will not shed its head the third time it meets a quilboar's skull." } },
      choices = {
        { text = "Do you never want to make something grand?", next = "grand" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    grand = {
      lines = {
        { id = "g_warrior", when = { class = "WARRIOR" }, text = "Now and then, for a warrior who has earned it, and I enjoy those days. But you of all people know that the weapon you trust is the one that has never surprised you." },
        { id = "grand_default", text = "Now and then I do, when a champion asks and brings the metal for it. Then I go back to the plain axes, and I find I have not missed anything." },
      },
      choices = { { text = "There's another matter I'd like to raise.", next = "BACK" } },
    },
    borgosh = {
      lines = { { id = "b_default", text = "He will do it, though not soon, and I would not say so where he can hear. An orc who wants to make one perfect thing is good to have at the next fire, because his failures are still better than most smiths' best." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    xcount = {
      lines = {
        { id = "xcount_default", text = "Twelve, on a good day, if the ore is clean and the bellows boy shows up. Each goes to a grunt somewhere on the walls, and I like to think a few of them are still in use." },
      },
      choices = {
        { text = "Where does the ore come from?", next = "xore" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xore = {
      lines = {
        { id = "xore_default", text = "Gorina's miners bring it from the hills around Durotar and from the Barrens, and some comes from Ashenvale when the Warsong send it home. Good ore makes an honest axe, and bad ore makes a dead grunt." },
      },
      choices = {
        { text = "Then the miners deserve the same honour as the smiths.", next = "BACK", reply = "Say that to Borgosh, and watch him choke on his ale.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhonor = {
      lines = {
        { id = "xhonor_default", text = "Some say a smith who never swings his own axe has no honour in the fight. I say the smith fights every fight his axes go to. Which way do you see it?" },
      },
      choices = {
        { text = "Honour belongs to the one who swings the axe.", next = "BACK", reply = "Hmph. Then I will keep forging, and you can keep the honour.", fx = { align = { honor = 1 } } },
        { text = "Honour is in the work, whatever the work is.", next = "BACK", reply = "That is the truest thing anyone has said at this fire in a month.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xshaman = {
      lines = {
        { id = "xshaman_default", text = "A mace or an axe with a good haft, light enough to swing while you call the storm. Koru sells maces nearby, and his are not bad, though do not tell him I said so." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "My kin have carried axes for as long as anyone remembers. I am the first who would sooner make them than swing them." } },
    advice = { { id = "tp_x_advice", text = "Check the haft before the edge. An edge can be sharpened, but a cracked haft breaks when you need it most." } },
    _none = { { id = "tp_none", text = "I could not tell you. Krathok has an opinion on most things and the rank to voice it, so ask him." } },
  },
}

-- Gorina: mining supplies in the Valley of Honor.
P:NPC {
  key = "gorina", id = TODO_NPC("Gorina"), name = "Gorina", title = "Mining Supplies", gender = "female",
  bible = "bibles/missed_a.md", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "brisk", "plain" }, values = { "practical", "thrifty" },
  notices = { "profession", "purse" },
  impression = {
    first = "Gorina sells picks and supplies to the miners of the Valley of Honor, and she tests the weight of each pick in her own hand before it goes on the rack. She has no patience for anyone who would haggle over a tool their life might hang on.",
    third = "{name} met Gorina, who sells mining supplies in the Valley of Honor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "A pick for a friend? I've the best ones put aside. Take your pick, so to speak." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "If you want a pick, you've come to the right place. Pay first." },
    { id = "g_default", text = "If you want a pick, {class}, you have come to the right orc. If you want anything else, you have come to the wrong valley." },
    { id = "g_back", when = { metBefore = true }, text = "Back so soon? Either you found a good vein or you broke something." },
  },
  notice = {
    { id = "n_miner", cat = "profession", when = { profession = "Mining" },
      text = "There is rock dust in the seams of your gloves, miner. Makaru has trained you well enough to get dirty, at least." },
  },
  start = "hello",
  nodes = {
    x4_under = {
      lines = {
        { id = "x4_under_1", text = "Not if they want to come back up. The city sits over Ragefire Chasm, and the troggs and the Burning Blade fools down there would gladly put a pick through a miner's skull and keep the pick." },
      },
      choices = {
        { text = "Is there ore down in the chasm?", next = "x4_under2" },
        { text = "Strange place to build a capital.", next = "BACK", reply = "The Warchief chose this canyon for its walls, not its comfort. The fire below came free." },
        { text = "I'll dig elsewhere. Another matter.", next = "BACK" },
      },
    },
    x4_under2 = {
      lines = {
        { id = "x4_under2_1", text = "There is ore everywhere fire has run, and that chasm is full of fire. But no vein is worth a cultist's knife in your back, {class}, and I sell picks to the living, not the dead." },
      },
      choices = {
        { text = "A good vein is worth any risk.", next = "BACK", reply = "That is what every buried miner thought. Buy a spare pick at least.", fx = { trait = { brave = 1 } } },
        { text = "I'll leave it to the warriors to clear first.", next = "BACK", reply = "Wise. Let them bleed for it, and then you can dig.", fx = { trait = { cautious = 1 } } },
      },
    },
    x4_makaru = {
      lines = {
        { id = "x4_makaru_1", text = "He does, and he talks while he teaches, which I could never do. Makaru shows the young ones how to read a seam by its color, and then he sends them to me with their coin already in their hands." },
      },
      choices = {
        { text = "Do you two ever disagree?", next = "x4_makaru2" },
        { text = "A good partnership, then.", next = "BACK", reply = "Good enough, though we argue over picks more than an old married pair." },
        { text = "I'll go see him. Something else.", next = "BACK" },
      },
    },
    x4_makaru2 = {
      lines = {
        { id = "x4_makaru2_1", text = "Over picks, always. He tells beginners to buy a light one so their arms last the day, and I tell them a light pick breaks at the worst moment. What do you carry, {class}, a light one or a heavy one?" },
      },
      choices = {
        { text = "A heavy one. It lasts.", next = "BACK", reply = "Good. Your arms will learn, and the pick will still be there when they do." },
        { text = "A light one, and I like it.", next = "BACK", reply = "Then Makaru has won you over. Come back when it snaps." },
        { text = "I'm a miner, and I carry whatever bites deepest.", when = { profession = "Mining" }, next = "BACK", reply = "A miner's answer. Show me the head some day, and I will tell you how long it has left.", fx = { affinity = 1 } },
      },
    },
    w2venture = {
      lines = { { id = "w2v_default", text = "Not near enough for my grunts to reach them, more's the pity. They're stripping the hills in Stonetalon and the Barrens, with machines that chew through a mountain faster than ten orcs with picks, and they pay nothing to anybody for what they take." } },
      choices = {
        { text = "Are their machines any good?", next = "w2venture2" },
        { text = "The Horde should drive them out.", next = "BACK", reply = "Plenty of miners would cheer that day. Until then, I sell picks to those who go around them." },
        { text = "I'd like to talk about something else, Gorina.", next = "BACK" },
      },
    },
    w2venture2 = {
      lines = {
        { id = "w2v2_miner", when = { profession = "Mining" }, text = "Good enough to dig, bad enough to bury their own drivers, from what the miners tell me. You go out there with a pick, {class}, keep clear of the shredders, and if you find a vein they missed, it's yours by right." },
        { id = "w2v2_default", text = "Good enough to dig and bad enough to bury their own drivers, from what the miners tell me. A pick is slower, but it has never once exploded in anybody's hand." },
      },
      choices = { { text = "I'll stick with a pick, then.", next = "BACK" }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Gorina, and I sell what a miner needs to bring ore out of the ground. Makaru teaches the digging next to me, and every forge in this valley eats what the two of us send out into the hills." },
      },
      again = {
        { id = "h_again", text = "If that's all, I'll get back to the stall. The picks will not sell themselves." },
        { id = "h_again2", text = "Something more, {class}?" },
      },
      choices = {
        { text = "Let me see your supplies.", next = "BUSINESS" },
        { text = "What makes a good mining pick?", next = "pick" },
        { text = "Where does Orgrimmar's ore come from?", next = "ore" },
        { text = "Is mining honest work for an orc?", next = "xhonest" },
        { text = "You were a miner yourself?", next = "xpast" },
        { text = "I'm a miner. Any rich veins nearby?", when = { profession = "Mining" }, next = "xveins" },
        { text = "Does the Venture Company dig near Orgrimmar?", next = "w2venture" },
        { text = "Do miners dig under Orgrimmar itself?", next = "x4_under" },
        { text = "Makaru teaches the digging beside you.", next = "x4_makaru" },
        { text = "Good trading, Gorina.", next = "END" },
      },
    },
    pick = {
      lines = {
        { id = "p_miner", when = { profession = "Mining" }, text = "You know the answer already, miner, if your arms ache in the right places. The head must be heavy and the haft must have some give, because a stiff pick sends every blow back up into your shoulder." },
        { id = "p_default", text = "A good pick has a heavy head and a haft with some give in it, and a point you can dress again when it dulls. A cheap pick breaks at the bottom of a shaft, and that is a long way to climb for another." },
      },
      choices = {
        { text = "Has that happened to you?", next = "broke" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    broke = {
      lines = { { id = "b_default", text = "Once, when I was young and thought a copper saved was a copper earned. I dug the rest of that vein with the broken head held in my fist, and I have not sold a bad pick since." } },
      choices = { { text = "A hard lesson. Something else.", next = "BACK" } },
    },
    ore = {
      lines = { { id = "o_default", text = "Copper comes from Durotar's own hills, and tin and iron from the Barrens and farther off. The smiths here would burn through a mountain in a season if the miners could carry it to them, so nobody with a pick goes hungry in this city." } },
      choices = {
        { text = "The forges never stop, do they?", next = "forges" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    forges = {
      lines = { { id = "f_default", text = "Not day or night. You get used to the hammers, and then you go somewhere quiet and find you cannot sleep for the lack of them." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    xhonest = {
      lines = {
        { id = "xhonest_default", text = "The most honest there is, because the rock does not lie and does not care who your grandfather was. Some warriors look down on us, though, and they forget where their axes come from." },
      },
      choices = {
        { text = "Every orc serves the Horde with what they have.", next = "BACK", reply = "So the Warchief says, and I think he means it.", fx = { align = { order = 1 } } },
        { text = "Let them look down. You owe them nothing.", next = "BACK", reply = "Ha! I like you, {class}. I owe them a pick to the knee, maybe.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xpast = {
      lines = {
        { id = "xpast_default", text = "For twenty years, in the camps first, digging for human masters, and then for the Horde. The second kind of digging is better, though my back cannot tell the difference." },
      },
      choices = {
        { text = "You dug in the camps?", next = "xcamps" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xcamps = {
      lines = {
        { id = "xcamps_default", text = "The humans set us to quarrying when they could not think what else to do with us. I swore I would never lift a pick again when Thrall freed us, and I lasted three weeks." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xveins = {
      lines = {
        { id = "xveins_default", text = "Copper and tin in the hills around Razor Hill and in the Barrens, and Silverpine has more if you travel. Beware the kobolds in the mines, and beware the Venture Company's men more." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I mined before I sold, and I sell because my back asked me to. That is the whole of it." } },
    internment = { { id = "tp_x_internment", text = "I dug rock for human guards in the camps. Now I sell picks to free orcs, and I think that is a better trade." } },
    venture_company = { { id = "tp_x_venture_company", text = "Goblin miners who take a mountain apart and leave the bones. Do not let them see you near a good vein." } },
    _none = { { id = "tp_none", text = "I sell picks, {class}. For anything else, ask someone whose trade it is." } },
  },
}

-- Koru: maces and staves in the Valley of Honor.
P:NPC {
  key = "koru", id = TODO_NPC("Koru"), name = "Koru", title = "Mace & Staves Vendor", gender = "male",
  bible = "bibles/missed_a.md", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "gruff", "fair" }, values = { "strength", "practical" },
  notices = { "class", "kit" },
  impression = {
    first = "Koru sells maces and staves in the Valley of Honor, and he sizes up each customer's arm before he reaches for the rack. He has a warrior's respect for a mace and a puzzled tolerance for the staves, which sell just as well.",
    third = "{name} met Koru, who sells maces and staves in the Valley of Honor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, friend. Maces on the left, staves on the right, and the best of both for you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Maces left, staves right. Pick one, pay for it, and move along." },
    { id = "g_default", text = "Maces on the left and staves on the right, {class}. Pick one up before you ask the price, because the hand knows before the head does." },
    { id = "g_back", when = { metBefore = true }, text = "You return. Has the last one broken, or have you grown into something heavier?" },
  },
  notice = {
    { id = "n_caster", cat = "class", when = { class = { "MAGE", "WARLOCK", "PRIEST" } },
      text = "You will want the staves, I expect. I do not pretend to understand what your kind do with them, but I know good wood." },
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "A shaman can use either side of my shop, and that makes you my favorite kind of customer." },
  },
  start = "hello",
  nodes = {
    x4_doom = {
      lines = {
        { id = "x4_doom_1", text = "He does, and it is the Doomhammer itself, which Orgrim carried before him. Every orc who laughs at my maces stops laughing when I remind him which weapon the Warchief chose." },
      },
      choices = {
        { text = "How did Thrall come to carry it?", next = "x4_doom2" },
        { text = "That must be good for your trade.", next = "BACK", reply = "It is. Every grunt in the city wants a hammer like the Warchief's, and I sell the closest thing." },
        { text = "Let's leave the Warchief's hammer be.", next = "BACK" },
      },
    },
    x4_doom2 = {
      lines = {
        { id = "x4_doom2_1", text = "Orgrim Doomhammer fell fighting the humans beside Thrall, and he gave the hammer and the black armor to the boy with his last breath. Some say a weapon like that carries the strength of every hand that held it. Do you believe that, {class}?" },
      },
      choices = {
        { text = "I do. A weapon remembers its wielders.", next = "BACK", reply = "So did my father. Perhaps that is why he never let anyone else touch his mace.", fx = { align = { honor = 1 } } },
        { text = "No. A weapon is iron, and nothing more.", next = "BACK", reply = "A smith's answer. I half agree, but I would not say it in Grommash Hold.", fx = { align = { honor = -1 } } },
        { text = "I couldn't say.", next = "BACK" },
      },
    },
    x4_care = {
      lines = {
        { id = "x4_care_1", text = "Less than an axe needs, which is the whole point of it. Wipe the blood off before it dries, oil the haft so the leather does not rot, and check the head for cracks after every fight that rang it hard." },
      },
      choices = {
        { text = "How do I know when it's cracked?", next = "x4_care2" },
        { text = "Easier than sharpening. I like that.", next = "BACK", reply = "Easier, but not free of care. A cracked head will fail you when it counts most." },
        { text = "I'll oil it tonight. Something else.", next = "BACK" },
      },
    },
    x4_care2 = {
      lines = {
        { id = "x4_care2_1", text = "Strike it on stone and listen, because a sound head rings and a cracked one thuds. If it thuds, bring it to me before your next fight, not after, because I can fix a cracked head but I cannot fix a cracked skull." },
      },
      choices = {
        { text = "I'll listen for the ring.", next = "BACK", reply = "Good. The ring will save your life one day, and you will not even know it." },
        { text = "You make it sound simple.", next = "BACK", reply = "It is simple, and that is why so few do it." },
      },
    },
    w2staff = {
      lines = { { id = "w2s_default", text = "A length of black ironwood a troll brought me from Ashenvale, which I would not ask how she came by. I only shaped it and fitted the iron caps, and a witch doctor from Sen'jin bought it the same day for more than I make in a month of maces." } },
      choices = {
        { text = "What did she want with it?", next = "w2staff2" },
        { text = "So the staves pay better than you admit.", next = "BACK", reply = "Now and then they do. I'll say no more, or every shaman in the city will haggle." },
        { text = "Let's speak of something else, Koru.", next = "BACK" },
      },
    },
    w2staff2 = {
      lines = {
        { id = "w2s2_caster", when = { class = { "SHAMAN", "DRUID", "PRIEST", "MAGE", "WARLOCK" } }, text = "She said it would hear the loa better than any other wood, and you would know more about that than I do. To me it was only good hard timber that would also break a skull, and I respect that in a staff." },
        { id = "w2s2_default", text = "She said it would hear the loa better than any other wood. To me it was only good hard timber that would break a skull as well as any mace, and that much I can respect." },
      },
      choices = { { text = "A weapon is a weapon, then.", next = "BACK" }, { text = "Can we turn to something else?", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Koru. I sell maces for those who break bones and staves for those who break other things, and I stand behind both." },
      },
      again = {
        { id = "h_again", text = "Lift that mace while you think, {class}, and tell me if it sits right." },
        { id = "h_again2", text = "Try the weight of something while you think." },
      },
      choices = {
        { text = "Show me what you have.", next = "BUSINESS" },
        { text = "You'd take a mace over an axe?", next = "mace" },
        { text = "You don't sound sure about the staves.", next = "staves" },
        { text = "Who buys the most from you?", next = "xbuyers" },
        { text = "Do you fight yourself?", next = "xfight" },
        { text = "A paladin's mace is holy work.", when = { class = "PALADIN" }, next = "xpaladin" },
        { text = "I'm a druid. Staves suit me.", when = { class = "DRUID" }, next = "xdruid" },
        { text = "What is the finest staff you ever sold?", next = "w2staff" },
        { text = "Thrall carries a hammer, not an axe.", next = "x4_doom" },
        { text = "How should I care for a mace?", next = "x4_care" },
        { text = "Strength to you, Koru.", next = "END" },
      },
    },
    mace = {
      lines = {
        { id = "m_warrior", when = { class = "WARRIOR" }, text = "You have fought armored foes, warrior, so you know an axe skips off good plate. A mace does not care about plate, because it breaks what is underneath and leaves the armor for whoever wants it." },
        { id = "m_default", text = "An axe needs an edge, and an edge needs care. A mace needs only an arm, and it works as well on the hundredth blow as on the first." },
      },
      choices = {
        { text = "The smiths here mostly make axes.", next = "smiths" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    smiths = {
      lines = { { id = "s_default", text = "Orcs love an axe as a wolf loves meat. Kelgruk laughs at my maces, and then he sends me every customer who has dulled three of his blades on a dwarf's breastplate." } },
      choices = { { text = "I have another matter to ask about.", next = "BACK" } },
    },
    staves = {
      lines = {
        { id = "st_caster", when = { class = { "MAGE", "WARLOCK", "PRIEST", "DRUID" } }, text = "I am sure of the wood, which is seasoned and straight and will not split. What you put into it afterwards is your own affair, and I have learned not to ask." },
        { id = "st_default", text = "I am sure of the wood and less sure of the customers. The trolls buy them and the Forsaken buy them, and they nod at things in the grain that I cannot see." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xbuyers = {
      lines = {
        { id = "xbuyers_default", text = "Shamans and trolls, mostly, and the Forsaken priests who come in quiet and pay exact coin. The orc grunts want axes, and I have stopped arguing with them about it." },
      },
      choices = {
        { text = "Should a warrior choose the weapon or the clan's custom?", next = "xcustom" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xcustom = {
      lines = {
        { id = "xcustom_default", text = "My father carried a mace when every orc around him carried an axe, and the clan mocked him for it. What do you say, {class}?" },
      },
      choices = {
        { text = "Custom keeps the clan strong. Follow it.", next = "BACK", reply = "Custom? He'd have broken your shield too, if you'd mocked him with the rest.", fx = { align = { order = 1 } } },
        { text = "Choose what works. Custom is for the elders.", next = "BACK", reply = "Ha! My father would have liked you.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xfight = {
      lines = {
        { id = "xfight_default", text = "I fought at Hyjal, with a mace I made myself, and it broke three demon skulls before it broke too. I keep the head of it under the counter to remind me what good work feels like." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xpaladin = {
      lines = {
        { id = "xpaladin_default", text = "I do not know about holy, but I know a mace in the hand of someone who believes in it hits harder than one in the hand of someone who does not. Pick a heavy one." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xdruid = {
      lines = {
        { id = "xdruid_default", text = "Then take one of the long ashwood staves at the back. I am told the druids like wood that has not forgotten the tree, whatever that means, and those are the freshest I have." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I carried a mace for the Horde before I sold them. My arm is slower now, but it still knows a good one." } },
    burning_legion = { { id = "tp_x_burning_legion", text = "I fought them once at Hyjal, and a mace was the right tool. Demons have thick skulls." } },
    _none = { { id = "tp_none", text = "If it cannot be swung or leaned on, I do not sell it and I do not know it." } },
  },
}

-- Kiro: war harness maker, Kiro's Harnesses, Valley of Honor.
P:NPC {
  key = "kiro", id = TODO_NPC("Kiro"), name = "Kiro", title = "War Harness Maker", gender = "female",
  bible = "bibles/missed_a.md", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "proud", "exacting" }, values = { "craft", "tradition" },
  notices = { "class", "race" },
  impression = {
    first = "Kiro makes war harnesses in her shop in the Valley of Honor, and she pulls on every strap twice before she lets it leave. To her a harness is what an orc wears when armor would only slow the killing, and she makes them to be seen.",
    third = "{name} met Kiro, the war harness maker of the Valley of Honor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Come in, friend. You've the shoulders for my finest work, and I'll fit it properly." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Come in, {class}, and stand where I can see you. Then don't move until I'm done." },
    { id = "g_default", text = "Come in, {class}, and stand where I can see the width of your shoulders. A harness is cut to the wearer or it is worthless." },
    { id = "g_back", when = { metBefore = true }, text = "You are back. Turn around and let me see how the straps are wearing on you." },
  },
  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "An orc who has not forgotten what a chest is for. Good, because too many of our young hide behind plate like humans." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "I will need more leather for you than for any two orcs, tauren, and I do not mind the challenge at all." },
  },
  start = "hello",
  nodes = {
    x4_worst = {
      lines = {
        { id = "x4_worst_1", text = "One a wolf rider brought me with half the straps chewed through, because he had let his wolf sleep on it. He wanted his money back, and I told him to ask the wolf." },
      },
      choices = {
        { text = "Did he ever pay for the repair?", next = "x4_worst2" },
        { text = "That rider should have known better.", next = "x4_worst2" },
        { text = "I'll keep mine away from beasts. Next.", next = "BACK" },
      },
    },
    x4_worst2 = {
      lines = {
        { id = "x4_worst2_1", text = "He paid, and then he paid again a month later when the wolf did it a second time. I started rubbing the straps with bitterroot after that, which the wolves hate, and now half the riders in the city ask for it." },
      },
      choices = {
        { text = "A hunter could use that trick for their pet.", when = { class = "HUNTER" }, next = "BACK", reply = "It works on {pet} as well as on any wolf, I promise you. Ask the herbalists for bitterroot." },
        { text = "Clever. You turned a loss into trade.", next = "BACK", reply = "A harness maker learns from every chewed strap. That is the whole craft." },
        { text = "Poor wolf.", next = "BACK", reply = "The wolf is fine. It was the rider who went hungry." },
      },
    },
    x4_warsong = {
      lines = {
        { id = "x4_warsong_1", text = "They buy everything I make and ask for more, because a grunt cutting timber in that forest wants his arms free and his axe close. The night elves strike from the trees, and a warrior in heavy plate cannot turn fast enough to see them." },
      },
      choices = {
        { text = "Then a harness is a death sentence there.", next = "BACK", reply = "Not one of mine. A good harness keeps a grunt's arms free and his axe close." },
        { text = "What do the Warsong ask for most?", next = "x4_warsong2" },
        { text = "I'll hear more of Ashenvale elsewhere.", next = "BACK" },
      },
    },
    x4_warsong2 = {
      lines = {
        { id = "x4_warsong2_1", text = "Shoulder straps with an extra loop for a horn, so the camps can call each other when the Sentinels come. Some of the grunts say we have no right to that forest, and some say every tree is Horde timber now, and I make harnesses for both." },
      },
      choices = {
        { text = "The Horde needs that timber to survive.", next = "BACK", reply = "That is what Grom's people say, and they are the ones bleeding for it.", fx = { align = { order = 1 } } },
        { text = "We took that forest by force. That's no right.", next = "BACK", reply = "Maybe so, but the grunts cutting it still need straps, and I will not let them go without.", fx = { align = { order = -1 } } },
        { text = "I make no judgment on it.", next = "BACK" },
      },
    },
    w2fit = {
      lines = {
        { id = "w2f_tauren", when = { race = "Tauren" }, text = "For your people I need two hides where an orc needs one, and a buckle the size of my fist. I made one for a tauren brave last spring, and when he flexed in it, three of my best stitches went across the shop like arrows." },
        { id = "w2f_default", text = "Tauren take two hides where an orc takes one, and a troll wants every strap cut longer than seems sensible. The Forsaken are the worst, because there is so little to buckle to, and I have to pad the straps or they slide off their ribs." },
      },
      choices = {
        { text = "Which do you most enjoy fitting?", next = "w2fit2" },
        { text = "Every body is a puzzle, then.", next = "BACK", reply = "Every one, and a good harness maker never solves the same one twice." },
        { text = "Can we turn to something else, Kiro?", next = "BACK" },
      },
    },
    w2fit2 = {
      lines = { { id = "w2f2_default", text = "Orcs, and I make no apology for it, since the harness was made for our backs on the march. But a well-fitted troll is a fine sight, I will admit, and they are the only customers who ever thank me for the scars it shows off." } },
      choices = { { text = "Pride in your craft is a good thing.", next = "BACK" }, { text = "Can we turn to something else?", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Kiro, and this is Kiro's Harnesses. I make the war harness as our people wore it on the march, leather and buckle and nothing between your enemy and your scars but your own skill." },
      },
      again = {
        { id = "h_again", text = "Hold still while you talk, {class}; I am checking that buckle." },
        { id = "h_again2", text = "My hands can stitch while I listen." },
      },
      choices = {
        { text = "Show me your harnesses.", next = "BUSINESS" },
        { text = "A harness and not armor? Isn't that a risk?", next = "why" },
        { text = "The smiths outside must disagree with you.", next = "smiths" },
        { text = "How long does a harness take to make?", next = "xlong" },
        { text = "Do you make harnesses for wolves too?", next = "xwolves" },
        { text = "I'm a leatherworker. Any advice?", when = { profession = "Leatherworking" }, next = "xlw" },
        { text = "Do you fit harnesses for other races?", next = "w2fit" },
        { text = "What's the worst harness anyone ever brought back?", next = "x4_worst" },
        { text = "Does the Warsong buy harnesses for Ashenvale?", next = "x4_warsong" },
        { text = "Farewell, Kiro.", next = "END" },
      },
    },
    why = {
      lines = {
        { id = "w_warrior", when = { class = "WARRIOR" }, text = "A warrior in a harness moves as fast as his rage, and you know what that is worth. It also tells the enemy you do not expect to be hit, and half of them believe it." },
        { id = "w_default", text = "A harness carries your weapons and leaves your arms free, and it lets the enemy see what is coming for him. Our grandfathers took whole kingdoms dressed in little more." },
      },
      choices = {
        { text = "And the ones who did get hit?", next = "hit" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hit = {
      lines = { { id = "h_default2", text = "They have scars, and they come back to me for a harness that shows them off. I have never had one complain, though I admit the ones with complaints may not have come back." } },
      choices = { { text = "That's honest. Something else.", next = "BACK" } },
    },
    smiths = {
      lines = { { id = "s_default", text = "Aturk the Anvil tells me I dress warriors for their funerals, and I tell him he dresses them as kettles. We have said it so often that I think we would both miss it." } },
      choices = {
        { text = "Where does your leather come from?", next = "leather" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    leather = {
      lines = { { id = "l_default", text = "It is kodo hide from the Barrens, mostly, cured by the leatherworkers down in the Drag. It is thick and it takes a buckle well, and it does not stretch when it is soaked in sweat or in worse." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    xlong = {
      lines = {
        { id = "xlong_default", text = "Three days for a plain one and a week for a fine one, if I am not interrupted, and I am always interrupted. Every strap is cut, oiled, stitched and tested on my own back before it goes out." },
      },
      choices = {
        { text = "On your own back?", next = "xback" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xback = {
      lines = {
        { id = "xback_default", text = "If it does not fit me, I do not sell it, and if it fits me, I stretch it for the buyer. The young ones call it vanity, but I have never sold a harness that came undone in a fight." },
      },
      choices = {
        { text = "That's pride well earned.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwolves = {
      lines = {
        { id = "xwolves_default", text = "Saddles, no, that is the wolf riders' work, but I make the war straps the riders hang their axes from. A wolf does not care what his rider wears, though some riders think he does." },
      },
      choices = {
        { text = "Should a warrior care how he looks in battle?", next = "xlook" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xlook = {
      lines = {
        { id = "xlook_default", text = "My mother said the enemy should see your scars and fear them, so she wore nothing to hide them. My sister says a warrior who dresses for show dies for show. What do you think?" },
      },
      choices = {
        { text = "Let the enemy see. Fear wins half the fight.", next = "BACK", reply = "My mother would have liked you, {class}.", fx = { align = { light = -1 } } },
        { text = "Fight to protect, not to frighten.", next = "BACK", reply = "My sister would have liked you, then, though she is no fun at all.", fx = { align = { light = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xlw = {
      lines = {
        { id = "xlw_default", text = "Oil the leather before you cut it, not after, and never trust a buckle from a goblin. The rest you learn by ruining hides, and I ruined many." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "My mother made harnesses and so did hers. The pattern is older than this city and older than our time on this world." } },
    advice = { { id = "tp_x_advice", text = "Wear the harness for a day before you fight in it. Leather learns your shape if you give it time." } },
    _none = { { id = "tp_none", text = "That is nothing to do with leather or buckles, so I cannot help you." } },
  },
}
