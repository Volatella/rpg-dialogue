-- Darnassus, folk the roster scan found missing (3 of 3): the Cenarion Enclave, the Temple and its
-- gardens, the Warrior's Terrace, and those who walk the city's paths. Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.darnassus")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Alaindia: wandering reagent vendor (Temple of the Moon, the Temple Gardens).
P:NPC {
  key = "dar_alaindia", id = TODO_NPC("Alaindia"), name = "Alaindia", title = "Reagents", gender = "female",
  bible = "bibles/missed.md", role = "vendor", tier = "service",
  communities = { "darnassus" }, temper = { "serene", "wandering" }, values = { "devotion", "service" },
  notices = { "class" },
  impression = {
    first = "Alaindia carries her reagents in a satchel and walks the paths between the Temple of the Moon and its gardens. She never keeps a stall, on the grounds that those who need her are seldom standing still either.",
    third = "{name} met Alaindia, who wanders the Temple Gardens of Darnassus selling reagents.",
  },
  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Elune-adore, friend. You found me easily this time. I am glad." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You have found me. Tell me what you need, and go." },
    { id = "g_default", text = "Elune-adore, {class}. You have found me, which is the difficult part, so tell me what you need." },
    { id = "g_back", when = { metBefore = true }, text = "We meet again, and on a different path. What have you run short of this time?" },
    { id = "g_night", when = { timeOfDay = "night" }, text = "Ishnu-alah. The gardens are at their best under the moon, and I am glad you have come to see them so." },
  },
  notice = {
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "You are bound for the Temple, I think, or have just come from it. I keep what a priest needs nearest the top of my bag." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "A druid would look for Cyroen in the Enclave, as a rule. But I have seeds and thorns as well, if I am the nearer of the two." },
  },
  start = "hello",
  nodes = {
    x5_path = {
      lines = {
        { id = "x5_path_default", text = "From the Temple steps along the lake to the gardens, then past the moonwell and up to the bridges, and back again before dawn. The novices know my round and wait for me where the path bends, because they forget their candles every night without fail." },
      },
      choices = {
        { text = "Doesn't the walking tire you?", next = "x5_path2" },
        { text = "A good round. I'll look for you on it.", next = "BACK" },
      },
    },
    x5_path2 = {
      lines = {
        { id = "x5_path2_default", text = "It tires my legs and rests my heart, and that seems a fair trade. The priestesses who stand at the moonwell all night are more tired than I am, and they never complain, so I do not either." },
      },
      choices = {
        { text = "Walking as prayer. I understand that.", next = "BACK", reply = "Ah, good. The Temple will be a kind place to you.", fx = { align = { light = 1 } } },
        { text = "I'd sooner pray sitting down.", next = "BACK", reply = "Many do, and Elune hears them too. My feet are only my own way.", fx = { align = { light = -1 } } },
        { text = "Let me ask after something else.", next = "BACK" },
      },
    },
    x5_seed = {
      lines = {
        { id = "x5_seed_default", text = "It goes into the druids' oldest gift, the calling back of a fallen friend before the spirit has gone too far. The seed is from the maples of the old forest, and the druid plants it in their own heart for a moment, as I understand it, though no druid has ever explained it to me in words I could repeat." },
        { id = "x5_seed_c1", when = {class = "DRUID"}, text = "You will know it better than I, since you have carried the seed yourself. I only sell it, and I keep it dry, which is the one thing I know for certain it needs." },
      },
      choices = {
        { text = "Where do you find the old maples?", next = "x5_seed2" },
      },
    },
    x5_seed2 = {
      lines = {
        { id = "x5_seed2_default", text = "There are a few still growing in Ashenvale near Raynewood Retreat, and the druids there gather the seed each autumn and send it up the coast to me. They write that the Warsong axes come closer to the grove every year, which frightens me more than I can say." },
      },
      choices = {
        { text = "Then I'll keep the Warsong from that grove.", next = "BACK" },
        { text = "I'll ask the druids at Raynewood when I pass.", next = "BACK" },
        { text = "I'd like to talk about something else, before you walk on.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Alaindia. I sell the small things that prayers and spells consume, and I walk while I do it, because a priestess who finds herself short of a candle should not have to cross the whole city for one." } },
      again = { { id = "h_again_x", text = "I am still walking, but I am listening." },
        { id = "h_again", text = "Something more, before the path takes me on?" },
        { id = "h_again2", text = "Yes? Walk with me a little, if you like." },
      },
      choices = {
        { text = "Reagents should be gathered with care.", next = "BACK", reply = "They should. Elune watches.", fx = { align = { light = 1 } } },
        { text = "Reagents are just powders.", next = "BACK", reply = "Then use them carelessly, and see.", fx = { align = { light = -1 } } },
        { text = "Show me your reagents.", next = "BUSINESS" },
        { text = "How did you come to be always walking?", next = "walk" },
        { text = "Tell me about the Temple Gardens.", next = "gardens" },
        { text = "Who buys from you most?", next = "x_buy" },
        { text = "Priestesses shouldn't have to sell anything.", next = "x_st" },
        { text = "I've come to pray at the Temple.", next = "x_pr", when = { class = "PRIEST" } },
        { text = "Do mages buy from you?", next = "x_mg", when = { class = "MAGE" } },
        { text = "What do you carry in the satchel?", next = "w_satchel" },
        { text = "Which path do you walk each night?", next = "x5_path" },
        { text = "What is maple seed used for, exactly?", next = "x5_seed" },
        { text = "Goddess go with you.", next = "END" },
      },
    },
    walk = {
      lines = { { id = "w_default", text = "I served in the Temple once, and I found that I prayed best with my feet moving. The High Priestess was kind enough to say that Elune hears a walking prayer as well as a kneeling one, so I walk still, and I have made myself useful along the way." } },
      choices = {
        { text = "What do you pray for?", next = "pray" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    pray = {
      lines = { { id = "p_default", text = "For the tree to grow well, and for the young ones who leave it to come home. I say the second prayer more often of late, because so many more of them are leaving than once did." } },
      choices = { { text = "May they all come home. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    gardens = {
      lines = { { id = "gardens_default", text = "They lie around the Temple of the Moon like a held breath. Voloren sells fishing lines by the water and Talaelar sells what is caught, and otherwise there is little but the lake and the light on it, which is how the Sisters wish it to be." } },
      choices = { { text = "A peaceful place. Something else.", next = "BACK" } },
    },
    x_buy = {
      lines = {
        { id = "xb1", text = "The priestesses of the Temple, mostly, and the novices who forget their candles. Then the druids from the Enclave, who swear they need nothing and come to me before every long journey." },
      },
      choices = {
        { text = "What do the druids buy?", next = "x_buy2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    x_buy2 = {
      lines = {
        { id = "xb2", text = "Wild thornroot for their blessings of the wild, and maple seed for the spell that calls a fallen friend back. They are proud about it, but Elune does not mind them needing a little help." },
      },
      choices = {
        { text = "Have you been to Moonglade yourself?", next = "x_buy3" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    x_buy3 = {
      lines = {
        { id = "xb3", text = "Once, long ago, with my mother. Nighthaven is quiet in a way even this city is not, and I remember thinking the moon looked closer there. You should go, if the druids will show you the path." },
      },
      choices = {
        { text = "Perhaps I will. Something else.", next = "BACK" },
      },
    },
    x_st = {
      lines = {
        { id = "xs1", text = "I have heard that said by kinder hearts than yours, and by harder ones. But the Temple asks no coin for prayer, only for candles and incense, and I have carried them up these steps since the first stone was laid." },
      },
      choices = {
        { text = "The goddess's servants should be provided for, not paid.", next = "BACK", reply = "A gentle thought, {name}. Darnassus is not yet so rich as that.", fx = { align = { order = 1 } } },
        { text = "Honest trade is no shame, even for a priestess.", next = "BACK", reply = "So I tell myself on the long walk home each evening.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    x_pr = {
      lines = {
        { id = "xp1", text = "Candles, in that case, and go in quietly. The high priestess is often at the moonwell in the evening, and the Sisters do not like to be hurried while she is there." },
      },
      choices = {
        { text = "I'll go gently. Something else.", next = "BACK" },
      },
    },
    x_mg = {
      lines = {
        { id = "xm1", text = "Now and then, and they look at the Temple as if it might bite them. I sell them their powders without a word, because Elune turns no one from her light, whatever they did at the Well long ago." },
      },
      choices = {
        { text = "That is generous. Something else.", next = "BACK" },
      },
    },
    w_satchel = {
      lines = {
        { id = "w_satchel_default", text = "Candles of beeswax and moon-lily, a pouch of maple seed, wild thornroot for the druids who stray this far, and a little flask of lake water for anyone who faints on the steps. You would be surprised how often that happens." },
      },
      choices = {
        { text = "Who faints on the Temple steps?", next = "w_satchel2" },
        { text = "That's a heavy satchel to walk with.", next = "BACK", reply = "Heavier at dawn than at dusk, which is how I know the day went well. Every candle sold is one less to carry." },
      },
    },
    w_satchel2 = {
      lines = {
        { id = "w_satchel2_default", text = "Pilgrims, mostly, who have come a long way to see the Temple and forgot to eat for the excitement of it. A dwarf went over like a felled oak last week, and it took three novices and Priestess Alathea to stand him up again." },
        { id = "w_satchel2_w1", when = { race = "Dwarf" }, text = "No offence meant to your people; he was very gracious about it once he could see straight, and he bought two candles to thank us." },
      },
      choices = {
        { text = "Eat before you climb. I'll remember.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Can we turn to something else, Alaindia?", next = "BACK" },
      },
    },
  },
  topics = {
    elune = { { id = "tp_elune", text = "Elune watches over the walkers and the wanderers. I would know, since I am both of them." } },
    background = { { id = "tp_bg", text = "I was a novice of the Temple, long ago. Now I carry a satchel around it, and I am content." } },
    sisterhood_of_elune = { { id = "tp_sis", text = "I serve the Sisters still, in my fashion. I keep them in candles, which is no small thing on a moonless night." } },
    _none = { { id = "tp_none", text = "I do not know, {class}. Ask at the Temple, where the Sisters know a great deal more than I do." } },
  },
}

-- Corand: a quiet tracker who keeps to the Cenarion Enclave.
P:NPC {
  key = "dar_corand", id = TODO_NPC("Corand"), name = "Corand", gender = "male",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "darnassus" }, temper = { "quiet", "watchful" }, values = { "patience", "nature" },
  notices = { "class" },
  impression = {
    first = "Corand keeps to the Cenarion Enclave and looks at the ground more than at the people who walk on it. He can say who passed an hour ago, and which of them was limping.",
    third = "{name} met Corand, a quiet tracker in the Cenarion Enclave.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ishnu-alah, friend. Your stride is even today. The road has been kind." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You favour your foot. I notice. That is all." },
    { id = "g_default", text = "Ishnu-alah. You favour your left foot a little, so I would guess at a long road and a poor boot." },
    { id = "g_back", when = { metBefore = true }, text = "I knew your step before you spoke. Welcome back to the Enclave." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter reads the ground as I do, or ought to. Tell me, what crossed this path before you, and how long ago?" },
  },
  start = "hello",
  nodes = {
    x5_read = {
      lines = {
        { id = "x5_read_default", text = "You stepped off the bridge lightly and then planted your heel hard, as if you had remembered you were in a hurry. You favour your right foot a little, so either you were hurt not long ago or your right boot is new." },
      },
      choices = {
        { text = "You're right. I was hurt in the woods.", next = "x5_read2" },
        { text = "Wrong. I just walk that way.", next = "x5_read2" },
      },
    },
    x5_read2 = {
      lines = {
        { id = "x5_read2_default", text = "Then I've learned something either way, since a good tracker is wrong often and admits it. Rest the leg, or buy boots that fit, and I'll not mistake you again." },
      },
      choices = {
        { text = "Impressive. Let me ask something else.", next = "BACK", fx = { affinity = 1 } },
        { text = "That's guessing dressed up as skill.", next = "BACK" },
      },
    },
    x5_cats = {
      lines = {
        { id = "x5_cats_default", text = "Every spring, as a game. One of the young druids takes cat form and crosses the Enclave by a route she chooses, and I must say by noon where she went in and where she came out." },
      },
      choices = {
        { text = "And do you ever get it right?", next = "x5_cats2" },
      },
    },
    x5_cats2 = {
      lines = {
        { id = "x5_cats2_default", text = "Three springs in four, and the fourth year she cheated by climbing the bark of a moonwell tree, which leaves no print at all. I told Mathrengyl that it should not count, and he laughed at me for most of an afternoon." },
      },
      choices = {
        { text = "It should count. Cleverness is fair.", next = "BACK", reply = "Mathrengyl said the same, which is why he laughed." },
        { text = "You were robbed. I'd have said so too.", next = "BACK" },
        { text = "Tell me something else, Corand.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "My name is Corand. I track, which means only that I pay attention to what everybody else steps over, and the Enclave is a good place to practise, since so many who pass through it have four feet for half the day." } },
      again = { { id = "h_again_x", text = "I am still watching the ground. Ask away." },
        { id = "h_again", text = "I'm in no hurry, so take your time." },
        { id = "h_again2", text = "Yes? I am listening, and looking." },
      },
      choices = {
        { text = "A tracker sees what others miss.", next = "BACK", reply = "We do, because we look for what was there before we came. Most people look only for what they hoped to find.", fx = { align = { order = 1 } } },
        { text = "Tracking is just guessing.", next = "BACK", reply = "Then guess where I'll walk next.", fx = { align = { order = -1 } } },
        { text = "What can you tell from a track?", next = "track" },
        { text = "Do you hunt, then?", next = "hunt" },
        { text = "Who taught you to track?", next = "x_who" },
        { text = "Trackers should hunt the orcs, not watch the Enclave.", next = "x_st" },
        { text = "My pet leaves tracks too. What do they say?", next = "x_hu", when = { class = "HUNTER" } },
        { text = "You'd hate following my paws.", next = "x_dr", when = { class = "DRUID" } },
        { text = "Whose tracks pass here most often?", next = "w_tracks" },
        { text = "Read my tracks, then. What do they say?", next = "x5_read" },
        { text = "Do the druids of the claw ever test you?", next = "x5_cats" },
        { text = "I'll leave you to your watching.", next = "END" },
      },
    },
    track = {
      lines = { { id = "t_default", text = "I can tell the weight, the haste and the mood, if the ground is soft. A frightened creature digs in its toes, a hunting one sets each foot down as though it were made of glass, and a druid in bear shape forgets and walks like someone with somewhere to be." } },
      choices = {
        { text = "What is the strangest track you've found here?", next = "strange" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    strange = {
      lines = { { id = "s_default", text = "Gnome prints, the first time I saw them, because I took them for a child's and could not understand why a child was carrying so much iron. I have learned better since, and the gnome in question has forgiven me." } },
      choices = { { text = "An easy mistake. Something else.", next = "BACK" } },
    },
    hunt = {
      lines = {
        { id = "hu_hunter", when = { class = "HUNTER" }, text = "Seldom, these days. I find the creature and then I leave it be, which you may think is half a hunt, but I have had my fill of the other half." },
        { id = "hu_default", text = "I did once. Now I follow a trail to its end, look at what made it, and go home, and I find that I am as satisfied as I ever was with a kill." },
      },
      choices = { { text = "There's a peace in that. Something else.", next = "BACK" } },
    },
    x_who = {
      lines = {
        { id = "xw1", text = "An old Sentinel who scouted Ashenvale before the orcs ever came. She would set a feather on a trail and make me find it again by morning, and if I failed she said nothing at all, which was worse." },
      },
      choices = {
        { text = "Is she still in Ashenvale?", next = "x_who2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    x_who2 = {
      lines = {
        { id = "xw2", text = "She fell near the Warsong camps, two winters past. They found her by her own trail, which she would have thought fitting, because she always said a good tracker leaves one clear path for her friends." },
      },
      choices = {
        { text = "And the orcs who killed her?", next = "x_who3" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    x_who3 = {
      lines = {
        { id = "xw3", text = "They are still cutting trees, I expect. I do not hunt them for her sake, because she would call that a waste of good eyes. I watch here instead, and I teach anyone who asks." },
      },
      choices = {
        { text = "She'd be proud of that. Something else.", next = "BACK" },
      },
    },
    x_st = {
      lines = {
        { id = "xs1", text = "You are not wrong that Ashenvale needs eyes. But the Enclave is where the druids sleep and where the wounded come, and I have a knack for noticing the stranger who walks in quietly." },
      },
      choices = {
        { text = "Then guard the Enclave. Vengeance helps no one.", next = "BACK", reply = "That is what she taught me, and I am glad someone agrees.", fx = { align = { honor = 1 } } },
        { text = "Every orc you could track is another living axe.", next = "BACK", reply = "Perhaps. I will think on that longer than you might like.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    x_hu = {
      lines = {
        { id = "xh1", text = "That your companion trusts you, mostly. The prints run close to yours and never stray, except once by the lake, where something with a fish smell drew it off for a moment." },
      },
      choices = {
        { text = "That sounds right. Something else.", next = "BACK" },
      },
    },
    x_dr = {
      lines = {
        { id = "xd1", text = "I would, and the Enclave druids know it, so they change shape on stone where I cannot follow them. A cat's print that suddenly becomes an elf's is a very poor joke to play on a tracker." },
      },
      choices = {
        { text = "I'll try to be kinder. Something else.", next = "BACK" },
      },
    },
    w_tracks = {
      lines = {
        { id = "w_tracks_default", text = "The druids of the claw, who come and go as cats and bears, and whose prints are always a little too neat for wild beasts. After them, Sentinels in soft boots, and then the outlanders, who walk on their heels and stop to stare at everything." },
        { id = "w_tracks_w1", when = { class = "DRUID" }, text = "Yours among them, I expect. The druids think I cannot tell their cat-prints from a true saber's, and I let them go on thinking it." },
      },
      choices = {
        { text = "How do you tell a druid's print from a beast's?", next = "w_tracks2" },
        { text = "I'll try walking on my toes.", next = "BACK", reply = "Please do not. Outlanders on their toes look like herons, and the Sentinels laugh themselves sick." },
      },
    },
    w_tracks2 = {
      lines = {
        { id = "w_tracks2_default", text = "A beast steps where the ground is good, and a druid steps where she intends to go. The difference is small, but once you see it you cannot stop seeing it, and lately I have noticed fewer druid prints going out to the Ban'ethil side of the tree than there used to be." },
      },
      choices = {
        { text = "Why would they avoid it?", next = "BACK" },
        { text = "I'd like to talk about something else, Corand.", next = "BACK" },
      },
    },
  },
  topics = {
    cenarion_circle = { { id = "tp_cc", text = "The Circle's druids walk soft, but they still walk. I have learned all their steps by now." } },
    background = { { id = "tp_bg", text = "I track, and I keep to the Enclave. There is not much else to tell about me." } },
    _none = { { id = "tp_none", text = "That has left no trail that I can follow, friend." } },
  },
}

-- Crildor: walks slowly between the Cenarion Enclave and the Temple Gardens, and sits by the lake.
P:NPC {
  key = "dar_crildor", id = TODO_NPC("Crildor"), name = "Crildor", gender = "male",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "darnassus" }, temper = { "gentle", "content" }, values = { "peace", "fellowship" },
  notices = { "weary" },
  impression = {
    first = "Crildor walks slowly between the Cenarion Enclave and the Temple Gardens and stops to sit by the lake whenever it pleases him. He has the air of someone with nowhere he would rather be.",
    third = "{name} met Crildor, who walks the quiet paths of Darnassus and rests beside the lake.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Well met, friend. Sit with me; we'll not hurry together." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Well met. I never hurry, but you might." },
    { id = "g_default", text = "Well met, friend. There is no need to hurry on my account, since I never do." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, it is you again. Sit a while, if the road will let you." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "Elune-adore. The moon is on the water tonight, and I was only just thinking that somebody ought to share it." },
  },
  notice = {
    { id = "n_weary", cat = "weary", when = { minLevel = 40 },
      text = "You have travelled a long way, and I can see it in how you stand. The lake is a good place to set all of that down for a moment." },
  },
  start = "hello",
  nodes = {
    x5_tree = {
      lines = {
        { id = "x5_tree_default", text = "It seems so to me, though I am no druid to feel it in the roots. The leaves are green and the birds nest where they always have, and the only change I have seen is that the druids walk faster than they used to, and look at the bark more." },
      },
      choices = {
        { text = "What would the druids want with the bark?", next = "x5_tree2" },
        { text = "If the birds are content, so am I.", next = "BACK" },
      },
    },
    x5_tree2 = {
      lines = {
        { id = "x5_tree2_default", text = "I asked one, and he told me it was nothing to trouble an old walker. That is usually the answer when it is something, but I have lived long enough to know that most worries pass, and I let him keep his." },
      },
      choices = {
        { text = "Some worries shouldn't be left to pass.", next = "BACK", reply = "Perhaps you're right, and perhaps you'll ask him yourself. I'll keep walking.", fx = { align = { order = -1 } } },
        { text = "You're wise not to pry.", next = "BACK", reply = "Prying never made a tree grow faster, friend.", fx = { align = { order = 1 } } },
        { text = "Let's speak of gentler things.", next = "BACK" },
      },
    },
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "A heron took a fish from the shallows near the bridges, and a novice dropped her candles in the water trying to watch it, and a hippogryph from the Enclave landed so close to me that I could have touched it. It was a full afternoon." },
      },
      choices = {
        { text = "A full afternoon? That sounds like nothing happened.", next = "x5_ask2" },
        { text = "It sounds like a fine afternoon.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Everything happened, friend, only slowly. I have spent nights in the war when everything happened at once, and I promise you this pace is better." },
      },
      choices = {
        { text = "I'll try sitting by the lake myself.", next = "BACK" },
        { text = "I'll take your word for it. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Crildor. I walk from the Enclave to the gardens and back again, and when my legs have had enough I sit by the water and watch people go past, which is a finer occupation than it sounds." } },
      again = { { id = "h_again_x", text = "Sit a while if you like, and ask." },
        { id = "h_again", text = "Shall we talk of something else?" },
        { id = "h_again2", text = "Rest a moment, friend. I have the time." },
      },
      choices = {
        { text = "There is wisdom in never hurrying.", next = "BACK", reply = "There is. Few understand.", fx = { align = { light = 1 } } },
        { text = "Hurrying gets things done.", next = "BACK", reply = "And misses everything along the way.", fx = { align = { light = -1 } } },
        { text = "What do you see, watching people?", next = "see" },
        { text = "Do you never tire of the same path?", next = "path" },
        { text = "Why the lake, of all places?", next = "x_lake" },
        { text = "You seem very content. Most here are anxious.", next = "x_st" },
        { text = "I've walked a long way from Stormwind.", next = "x_hm", when = { race = "Human" } },
        { text = "Teldrassil is home to me too.", next = "x_ne", when = { race = "NightElf" } },
        { text = "Who else walks your path with you?", next = "w_others" },
        { text = "You walk this tree every day. Is it well?", next = "x5_tree" },
        { text = "Tell me what you saw, sitting by the lake today.", next = "x5_ask" },
        { text = "Rest well, Crildor.", next = "END" },
      },
    },
    see = {
      lines = { { id = "s_default", text = "I see travellers from everywhere, all of them in a great hurry and most of them kind underneath it. They come in small companies, strangers who met on a road and decided to look after one another, and I never grow tired of seeing that." } },
      choices = {
        { text = "You think well of strangers.", next = "strangers" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    strangers = {
      lines = { { id = "st_default", text = "I have found that it is usually warranted, friend. Most people will share a fire and a tale if you only ask them, and those who gather others around them leave more behind than they ever know." } },
      choices = { { text = "I'll remember that at my next fire. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    path = {
      lines = { { id = "p_default", text = "It is never the same path twice. The light changes, the faces change, and now and then a druid forgets himself and goes by as a cat, and I would be sorry to have missed any of it by wanting to be elsewhere." } },
      choices = { { text = "A good way to see it. Something else.", next = "BACK" } },
    },
    x_lake = {
      lines = {
        { id = "xl1", text = "Nothing else in this city ever stays still; everything is forever being tended, pruned or argued over. This does. I like to watch the moon on it and think of nothing at all." },
      },
      choices = {
        { text = "Do you ever think of the old forests?", next = "x_lake2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    x_lake2 = {
      lines = {
        { id = "xl2", text = "Of Hyjal, yes, and the long years before the tree. I was there when the Burning Legion came again, and I saw what the World Tree gave of itself for us. Now I prefer still water." },
      },
      choices = {
        { text = "You fought at Hyjal?", next = "x_lake3" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    x_lake3 = {
      lines = {
        { id = "xl3", text = "I carried water and bound wounds, which is fighting of a sort. I will not tell it as a song, because it was not one, but I will say the orcs and humans stood with us, and I have not forgotten." },
      },
      choices = {
        { text = "I'm glad you haven't. Something else.", next = "BACK" },
      },
    },
    x_st = {
      lines = {
        { id = "xs1", text = "Anxious? Some are, about the new tree and the Archdruid's choices and the war in Ashenvale. I have seen too much to fret over every season, though I do not ask others to share my ease." },
      },
      choices = {
        { text = "Fretting changes nothing. Your peace is wise.", next = "BACK", reply = "Kind of you, though the young ones call it laziness.", fx = { align = { order = -1 } } },
        { text = "Someone must worry, or nothing is ever mended.", next = "BACK", reply = "True enough. Let them worry, and I will sit and listen to them.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    x_hm = {
      lines = {
        { id = "xh1", text = "You have walked further than most of my people would, and I honour it. Sit down for a moment, because the walkways here are kind to elven legs and cruel to everyone else's." },
      },
      choices = {
        { text = "Thank you, I will. Something else.", next = "BACK" },
      },
    },
    x_ne = {
      lines = {
        { id = "xn1", text = "Ah, young yet. Give it a few centuries and you will learn to love the slow paths. The young always hurry about Darnassus as though the tree might fall, and it will not, whatever the old ones whisper." },
      },
      choices = {
        { text = "I'll try to slow down. Something else.", next = "BACK" },
      },
    },
    w_others = {
      lines = {
        { id = "w_others_default", text = "An old priestess who walks it in the other direction, every evening, and has done since the city was grown. We have never spoken, and we nod at the bridge, and I think it is the most dependable friendship I have." },
      },
      choices = {
        { text = "You've never thought to speak to her?", next = "w_others2" },
        { text = "That's an odd sort of friendship.", next = "BACK", reply = "Odd, perhaps, but it has lasted longer than most friendships in this city. A nod each evening asks nothing and never fails." },
      },
    },
    w_others2 = {
      lines = {
        { id = "w_others2_default", text = "Why spoil it? I'd rather not find out that she walks for some sad reason. If she stopped coming, I should miss her terribly, and I would ask the Temple her name. Until then, the nod is enough for both of us." },
      },
      choices = {
        { text = "Some things are better unspoken.", next = "BACK", fx = { align = { order = 1 } }, reply = "I am old enough to know it. The young always want to know everything." },
        { text = "You should talk to her tomorrow.", next = "BACK", fx = { align = { order = -1 } }, reply = "Perhaps I shall. Or perhaps I shall think about it for another century." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    teldrassil = { { id = "tp_tel", text = "It is a fine tree. Whether it is a blessed one, I leave to wiser heads than mine." } },
    background = { { id = "tp_bg", text = "I walk, and I sit by the lake, and I am glad of the company that passes." } },
    _none = { { id = "tp_none", text = "I could not tell you, friend. Sit down a moment anyway, for it may come to one of us." } },
  },
}

-- Faelyssa: nimble-fingered, keeps to the Cenarion Enclave near the rogue trainers.
P:NPC {
  key = "dar_faelyssa", id = TODO_NPC("Faelyssa"), name = "Faelyssa", gender = "female",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "darnassus" }, temper = { "sly", "amused" }, values = { "cleverness", "patience" },
  notices = { "class" },
  impression = {
    first = "Faelyssa idles in the Cenarion Enclave turning a bent sliver of metal over and over in her fingers. She looked at the clasp on my pack for one moment longer than was polite.",
    third = "{name} met Faelyssa, a clever-fingered night elf in the Cenarion Enclave.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Well met, friend. I'd never touch your lock. Not yours." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "That's a sturdy lock. I'd keep it locked." },
    { id = "g_default", text = "Well met. That is a sturdy lock on your pack, and I mean that only as a compliment." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome, and I see you have changed the clasp, which is wise of you if a little hurtful." },
  },
  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You carry picks in your left sleeve, where a careful person would. I would move them an inch higher, because they clink when you bow." },
  },
  start = "hello",
  nodes = {
    x5_ledger = {
      lines = {
        { id = "x5_ledger_default", text = "What its owner fears. A heavy lock on a light box means the owner fears for something small and precious, and a cheap lock on a great chest means the owner fears nothing, or wants you to think so." },
      },
      choices = {
        { text = "And what do the locks of Darnassus say?", next = "x5_ledger2" },
      },
    },
    x5_ledger2 = {
      lines = {
        { id = "x5_ledger2_default", text = "That we fear very little from one another and a great deal from strangers. Every new lock I have seen in this city was bought since the Alliance came, and most of them were fitted by people who will not say why." },
      },
      choices = {
        { text = "Then strangers should earn your trust.", next = "BACK", reply = "They should, and some do. You might, if you stop glaring at my hands.", fx = { align = { order = 1 } } },
        { text = "Fear of strangers is the real danger here.", next = "BACK", reply = "Now that is an interesting thing to hear from a stranger. I don't disagree.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    x5_my = {
      lines = {
        { id = "x5_my_default", text = "I did, and I apologise, though only a little. It is a dwarven clasp with a sliding catch, and I have only seen two of them, and the other belonged to a dwarf in Auberdine who would not let me near it." },
      },
      choices = {
        { text = "You could have just asked to see it.", next = "x5_my2" },
        { text = "Keep your fingers away from it.", next = "BACK", reply = "I will. Looking costs nothing, and I do so like looking." },
      },
    },
    x5_my2 = {
      lines = {
        { id = "x5_my2_default", text = "Most people refuse, and so I have stopped asking, which I see now was rude of me. If you ever wish to know how it works, I will show you how to open it without the key, so that you know how a thief would." },
      },
      choices = {
        { text = "That might be worth knowing someday.", next = "BACK", reply = "Then come back when you have a quiet hour." },
        { text = "I'll pass, thank you. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Faelyssa. I have no stall and no students, only an interest in the things people fasten shut and what they believe that fastening is worth." } },
      again = { { id = "h_again_x", text = "Keep your pack closed, and I'll hear you out." },
        { id = "h_again", text = "Something else? I am not going anywhere." },
        { id = "h_again2", text = "Try me, and I may even answer." },
      },
      choices = {
        { text = "A clever mind is a gift.", next = "BACK", reply = "It is. You have one too.", fx = { align = { honor = 1 } } },
        { text = "Thieves should be thrown out of Darnassus.", next = "BACK", reply = "Then who would keep your lock honest?", fx = { align = { honor = -1 } } },
        { text = "You pick locks.", next = "locks" },
        { text = "What keeps you in the Enclave?", next = "enclave" },
        { text = "Who taught you locks?", next = "x_who" },
        { text = "Locks protect honest people.", next = "x_st" },
        { text = "Show me a trick of the trade.", next = "x_ro", when = { class = "ROGUE" } },
        { text = "Gnomish locks must vex you.", next = "x_gn", when = { race = "Gnome" } },
        { text = "What's the hardest lock in Darnassus?", next = "w_hard" },
        { text = "What do you learn from a lock you open?", next = "x5_ledger" },
        { text = "You looked at my pack's clasp a long time.", next = "x5_my" },
        { text = "I'll keep a hand on my pack.", next = "END" },
      },
    },
    locks = {
      lines = {
        { id = "l_rogue", when = { class = "ROGUE" }, text = "I open them, which is a politer word, and you know as well as I do that the whole of the art is patience. Practise on your own strongbox until your fingers know the pins without your eyes." },
        { id = "l_default", text = "I open them, which is a politer word. A lock is a small riddle that somebody was certain nobody could answer, and I have always found that kind of certainty hard to leave alone." },
      },
      choices = {
        { text = "And what do you take, once it's open?", next = "take" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    take = {
      lines = { { id = "t_default", text = "Nothing at all, which disappoints everybody who asks. I close it again and go away knowing something that its owner does not, and I find that worth more to me than whatever was in the box." } },
      choices = { { text = "A strange sort of honesty. Something else.", next = "BACK" } },
    },
    enclave = {
      lines = { { id = "e_default", text = "I have friends in the hollow below, where Syurna and Anishar teach. They do not ask me what I am doing, and I do not ask them, and so it is the most restful company in Darnassus." } },
      choices = { { text = "I can believe it. Something else.", next = "BACK" } },
    },
    x_who = {
      lines = {
        { id = "xw1", text = "A human sailor in Auberdine, who owed me money and paid it in lessons instead. He said every lock in Stormwind was made by the same three families, and I believed him for a year." },
      },
      choices = {
        { text = "Were they?", next = "x_who2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    x_who2 = {
      lines = {
        { id = "xw2", text = "No, but Stormwind locks are lazy, and the sailor was right about that much. Darnassus has almost none, which is why I am bored, and dwarven locks are honest work, which is why I respect them." },
      },
      choices = {
        { text = "And the sailor?", next = "x_who3" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    x_who3 = {
      lines = {
        { id = "xw3", text = "He sailed for Menethil Harbor and never came back to Darkshore. I like to think he picked a lock in some harbour tavern and found something better than me behind it." },
      },
      choices = {
        { text = "A sad story. Something else.", next = "BACK" },
      },
    },
    x_st = {
      lines = {
        { id = "xs1", text = "They protect people who think they are honest, which is not the same thing. A lock tells a thief exactly where the good things are. Do you truly believe it keeps anything safe?" },
      },
      choices = {
        { text = "Doors keep honest folk honest. That is enough.", next = "BACK", reply = "We will never agree, and I like you a little better for it.", fx = { align = { order = 1 } } },
        { text = "Locks only keep out the timid. You're right.", next = "BACK", reply = "At last, someone who understands why I stay bored.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    x_ro = {
      lines = {
        { id = "xr1", text = "Never force a pin you can coax. Breathe out before you turn, and listen for the second click, because the first one is always a lie. And never practise on a Sentinel's footlocker." },
      },
      choices = {
        { text = "I'll keep that in mind. Something else.", next = "BACK" },
      },
    },
    x_gn = {
      lines = {
        { id = "xg1", text = "They delight me, which is worse. One I bought in Ironforge sang a little tune when I opened it and then sprayed me with soot. I kept it, because I have never been so fairly beaten." },
      },
      choices = {
        { text = "That sounds like us. Something else.", next = "BACK" },
      },
    },
    w_hard = {
      lines = {
        { id = "w_hard_default", text = "The one on Golothas's ledger chest at the auction house, and no, I have not opened it, only admired it from across the room. It was made in Ironforge, to his own design, and it has three tumblers that only turn in the dark." },
      },
      choices = {
        { text = "How do you know that, then?", next = "w_hard2" },
        { text = "You admire it a little too much.", next = "BACK", reply = "Admiring is free, and I am careful to keep it that way. Golothas sleeps soundly, and I intend that he should go on doing so." },
      },
    },
    w_hard2 = {
      lines = {
        { id = "w_hard2_default", text = "I asked the dwarf who made it, over a drink. He was so pleased that someone appreciated his work that he drew it for me on a napkin, and I still have the napkin. Golothas would be mortified, and I keep meaning to tell him." },
        { id = "w_hard2_w1", when = { class = "ROGUE" }, text = "You know our trade, so you understand that admiring a lock and opening it are entirely different pleasures. I prefer the first, mostly." },
      },
      choices = {
        { text = "You should tell Golothas.", next = "BACK", fx = { trait = { honest = 1 } } },
        { text = "Some secrets are worth keeping.", next = "BACK" },
      },
    },
  },
  topics = {
    highborne = { { id = "tp_hb", text = "The Highborne kept the finest locks in Zin-Azshari, or so the old ones say. Much good they did them in the end." } },
    background = { { id = "tp_bg", text = "I open things that are shut. I do it for the pleasure of it, and for nothing else." } },
    _none = { { id = "tp_none", text = "That is one door I have not opened. Try somebody else." } },
  },
}

-- Fyrenna: food & drink on the Warrior's Terrace.
P:NPC {
  key = "dar_fyrenna", id = TODO_NPC("Fyrenna"), name = "Fyrenna", title = "Food & Drink", gender = "female",
  bible = "bibles/missed.md", role = "vendor", tier = "service",
  communities = { "darnassus" }, temper = { "warm", "no-nonsense" }, values = { "care", "duty" },
  notices = { "class", "race" },
  impression = {
    first = "Fyrenna sells food and drink on the Warrior's Terrace and feeds the Sentinels whether or not they remember to ask. She has the manner of someone used to being obeyed about meals.",
    third = "{name} met Fyrenna, who sells food and drink on the Warrior's Terrace.",
  },
  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "There you are! I saved you a real meal. Sit and eat it all." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Have you eaten? Then pay and eat elsewhere." },
    { id = "g_default", text = "Well met, {class}. Have you eaten today? I mean a real meal, and not whatever you chewed on the road." },
    { id = "g_back", when = { metBefore = true }, text = "Look at you, thinner than when you left. Sit down, and I will find you something." },
  },
  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "You have been at the training ground, by the sweat on you. Drink some water before you ask me for anything stronger." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf! I shall tell you before you ask that I have moonberry juice and spring water, and that the ale you want is down in Rut'theran, if it is anywhere." },
  },
  start = "hello",
  nodes = {
    x5_aerith = {
      lines = {
        { id = "x5_aerith_default", text = "I am, and I worry for them, because they come to this terrace sure they will never be hurt and leave for Ashenvale still believing it. I watch them go down to the boats with a loaf in each hand and I pray they come back to eat a third." },
      },
      choices = {
        { text = "Do most of them come back?", next = "x5_aerith2" },
      },
    },
    x5_aerith2 = {
      lines = {
        { id = "x5_aerith2_default", text = "Most, yes, but not all, and I keep their bowls on a shelf behind my stall. Sildanair knows what the shelf is for and never asks me to clear it." },
      },
      choices = {
        { text = "That's a kind thing to do.", next = "BACK", reply = "It's the only thing I can do, so I do it well." },
        { text = "I'll try to come back and eat a third loaf.", next = "BACK" },
        { text = "Let's talk about something lighter.", next = "BACK" },
      },
    },
    x5_cook = {
      lines = {
        { id = "x5_cook_default", text = "I cook it all myself, before the warriors wake, in the ovens under the terrace where the bark is thick enough that a fire does no harm. The druids inspected the ovens three times before they let me light them, and they still come down and sniff about once a season." },
      },
      choices = {
        { text = "Fire in Darnassus? They allow that?", next = "x5_cook2" },
      },
    },
    x5_cook2 = {
      lines = {
        { id = "x5_cook2_default", text = "A small, careful one, deep in the wood, and only because a Sentinel cannot fight on cold porridge. I have never let a spark escape in all my years, and I mean to keep it that way." },
      },
      choices = {
        { text = "A warrior needs a hot meal. The druids are right to allow it.", next = "BACK", reply = "So I tell them every time they sniff.", fx = { align = { order = -1 } } },
        { text = "I'd keep fire out of the tree altogether.", next = "BACK", reply = "And feed my warriors cold food? They would thank you very little.", fx = { align = { order = 1 } } },
        { text = "Good to know. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Fyrenna. The warriors train here from moonrise until they drop, and I see to it that they drop onto a full stomach, because nobody ever swung a blade well on an empty one." } },
      again = { { id = "h_again_x", text = "Eat something first, and then we'll talk." },
        { id = "h_again", text = "Talk while you eat; I'll not have you leaving hungry." },
        { id = "h_again2", text = "Tell me while I ladle, if you like. My hands work best when somebody is talking." },
      },
      choices = {
        { text = "A real meal keeps a warrior strong.", next = "BACK", reply = "No sword ever won a fight on an empty belly. Eat the bread, and then go and be brave.", fx = { align = { order = 1 } } },
        { text = "Road rations are enough for anyone.", next = "BACK", reply = "Then chew them elsewhere.", fx = { align = { order = -1 } } },
        { text = "Show me what you have.", next = "BUSINESS" },
        { text = "Do the Sentinels forget to eat?", next = "forget" },
        { text = "What do night elves eat before a fight?", next = "eat" },
        { text = "Where does the food come from?", next = "x_food" },
        { text = "Warriors should learn to go hungry.", next = "x_st" },
        { text = "You'll like a warrior with a good appetite.", next = "x_wa", when = { class = "WARRIOR" } },
        { text = "Do you have anything for a dwarf?", next = "x_dw", when = { race = "Dwarf" } },
        { text = "Which warrior eats the most?", next = "w_eater" },
        { text = "You seem fond of the young Sentinels.", next = "x5_aerith" },
        { text = "Who cooks all this for you?", next = "x5_cook" },
        { text = "My thanks, Fyrenna.", next = "END" },
      },
    },
    forget = {
      lines = { { id = "f_default", text = "They forget constantly, because they are proud of how little they need. A Sentinel will stand a watch from dusk to dawn on a handful of berries and call that discipline, and I call it foolishness and send bread up to the walkways." } },
      choices = {
        { text = "Do they thank you for it?", next = "thank" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    thank = {
      lines = { { id = "t_default", text = "Sildanair nods to me, which from her is a speech. The young ones thank me properly, though they wait until their captains are not looking." } },
      choices = { { text = "A nod is something. Something else.", next = "BACK" } },
    },
    eat = {
      lines = { { id = "e_default", text = "They eat lightly, and they eat early. Bread, fruit and a little cheese will do, and nothing heavy, since you cannot fight from the trees with a roast boar sitting in you. Afterwards is another matter, and I keep the good things for then." } },
      choices = { { text = "I'll save my appetite. Something else.", next = "BACK" } },
    },
    x_food = {
      lines = {
        { id = "xf1", text = "Most of it from Dolanaar and the glades below the tree, where the farmers keep moonberries and nightsaber milk. The fish come from Rut'theran, and the bread I bake myself, because nobody else here bakes it properly." },
      },
      choices = {
        { text = "Who taught you to bake?", next = "x_food2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    x_food2 = {
      lines = {
        { id = "xf2", text = "My grandmother, who fed the Sentinels at Astranaar before Darnassus was so much as a seed. She said a warrior fights with her stomach first and her glaive second, and nobody has ever proved her wrong." },
      },
      choices = {
        { text = "Is she still at Astranaar?", next = "x_food3" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_food3 = {
      lines = {
        { id = "xf3", text = "She is, and she writes to me that the orcs have made the bread taste of smoke. I send her flour every season, and she sends back the names of the Sentinels who ate it, so I know they were fed." },
      },
      choices = {
        { text = "That is a kind thing to do. Something else.", next = "BACK" },
      },
    },
    x_st = {
      lines = {
        { id = "xs1", text = "Hungry warriors make mistakes, and a mistake in Ashenvale is a funeral at the Temple. I have heard this nonsense before from captains who never had to carry a fallen Sentinel home." },
      },
      choices = {
        { text = "You're right. Feed them well and bring them home.", next = "BACK", reply = "At last, someone with sense. Take a moonberry tart for that.", fx = { align = { light = 1 } } },
        { text = "Hardship makes better soldiers than tarts do.", next = "BACK", reply = "Go and tell my grandmother that, and see what happens to you.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    x_wa = {
      lines = {
        { id = "xw1", text = "Oh, I can tell you have trained hard by how you are eyeing my bread. Eat before you spar, not after, and drink twice as much water as you think you need." },
      },
      choices = {
        { text = "I'll take that advice. Something else.", next = "BACK" },
      },
    },
    x_dw = {
      lines = {
        { id = "xd1", text = "I keep a little dark bread for the dwarves of the Wildhammer who visit, though they always look disappointed there is no ale. I do not sell ale, and Elune knows they have asked." },
      },
      choices = {
        { text = "A pity, but I understand. Something else.", next = "BACK" },
      },
    },
    w_eater = {
      lines = {
        { id = "w_eater_default", text = "A young Sentinel named Aerith, who trains with Sildanair from moonrise and comes to my stall three times a night as if she had never seen bread before. Sildanair says she will be either the best of her year or the most expensive." },
      },
      choices = {
        { text = "Which do you think?", next = "w_eater2" },
        { text = "She sounds like a good customer.", next = "BACK", reply = "The best, and the hungriest. I bake an extra tray on the nights she trains." },
      },
    },
    w_eater2 = {
      lines = {
        { id = "w_eater2_default", text = "Both, and I would not have it otherwise. I have fed a great many young ones on this terrace, and the hungry ones are the ones who come back from Ashenvale, more often than not. Those who pick at their plates are the ones I worry about." },
        { id = "w_eater2_w1", when = { class = "WARRIOR" }, text = "You are a warrior, so eat while you can, and take a loaf with you when you go. I will not ask twice." },
      },
      choices = {
        { text = "I'll take the loaf.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let me ask you about something else, Fyrenna.", next = "BACK" },
      },
    },
  },
  topics = {
    elune = { { id = "tp_elune", text = "I thank Elune for every good harvest, and I let the priestesses thank her for the rest." } },
    background = { { id = "tp_bg", text = "I have fed warriors for longer than I care to count. They are no better at feeding themselves than they ever were." } },
    sentinels = { { id = "tp_sen", text = "They are our shield, and half of them are hungry. I do what I can about the second part." } },
    _none = { { id = "tp_none", text = "I do not know about that. Eat something, and then go and ask Sildanair." } },
  },
}

-- Huntress Ravenoak: mounted patrol on the walkways of Darnassus. Brisk.
P:NPC {
  key = "dar_huntress_ravenoak", id = TODO_NPC("Huntress Ravenoak"), name = "Huntress Ravenoak", gender = "female",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "darnassus" }, temper = { "brisk", "stern" }, values = { "dutiful", "vigilant" },
  notices = { "class" },
  impression = {
    first = "Huntress Ravenoak rides the walkways of Darnassus on patrol and does not slow her nightsaber for conversation. She answers a question in the time it takes the cat to draw two breaths.",
    third = "{name} met Huntress Ravenoak on patrol in Darnassus.",
  },
  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Ah, you. Ride beside me, friend; I'll answer what I can." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Keep to the side. Ask while I ride." },
    { id = "g_default", text = "Keep to the side of the walkway, {class}. If you have something to ask, ask it while I ride." },
    { id = "g_back", when = { metBefore = true }, text = "Stopping me on my round again? Be brief, for I have the rest of it still to make." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "Elune-adore. The night watch is the true watch, so say what you need and let me keep it." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Keep your beast close while you are in the city, hunter. My saber does not care for strangers, and I will not have a quarrel on the walkway." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "Huntress Ravenoak, of the Sentinels. I ride the walkways of the city from the Warrior's Terrace to the Temple and back, and Huntress Skymane rides them the other way." } },
      again = { { id = "h_again_x", text = "Be quick. The walkway is long." },
        { id = "h_again", text = "Anything more? Quickly, now." },
        { id = "h_again2", text = "I am still riding, so keep pace." },
      },
      choices = {
        { text = "The patrol keeps Darnassus safe.", next = "BACK", reply = "Day and night, and gladly. We ride until the forest is quiet.", fx = { align = { order = 1 } } },
        { text = "Darnassus doesn't need patrols.", next = "BACK", reply = "You have never seen the furbolgs, then.", fx = { align = { order = -1 } } },
        { text = "What do you watch for, inside the city?", next = "watch" },
        { text = "Darnassus seems peaceful enough.", next = "peace" },
        { text = "Your saber trusts you completely. How?", next = "hunt_saber", when = { class = "HUNTER" } },
        { text = "How did you earn your saber?", next = "x_earn" },
        { text = "The city should welcome outsiders more warmly.", next = "x_st" },
        { text = "I'm kaldorei. Could I ride with the Sentinels?", next = "x_ne", when = { race = "NightElf" } },
        { text = "Do you trust the Alliance in your city?", next = "x_hm", when = { race = "Human" } },
        { text = "Has anything ever happened on your round?", next = "w_round" },
        { text = "Ride on, Huntress.", next = "END" },
      },
    },
    watch = {
      lines = { { id = "w_default", text = "I watch for anyone who walks as if they did not wish to be seen. This city stands in the crown of a tree and has few doors, and the Horde has more than once sent those who believed that made it easy to enter." } },
      choices = {
        { text = "And what became of them?", next = "became" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    became = {
      lines = { { id = "b_default", text = "They learned how quickly a nightsaber covers a walkway, and those who lived carried the lesson home with them. I would rather be feared for a patrol than mourned for a lapse." } },
      choices = { { text = "Understood. Something else.", next = "BACK" } },
    },
    peace = {
      lines = { { id = "p_default", text = "It is peaceful because somebody rides this round every hour of the day and the night. Enjoy it, {class}, and do not mistake it for something that happens without being kept." } },
      choices = { { text = "Then I thank you for keeping it. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    hunt_saber = {
      lines = {
        { id = "hsb_default", text = "I raised her from a cub, and she has never once gone hungry while I ate. That is the whole of it, hunter, and you know it already if your own companion is worth anything." },
      },
      choices = { { text = "Fed first, always. Something else.", next = "BACK" } },
    },
    x_earn = {
      lines = {
        { id = "xe1", text = "By raising her from a cub in Ashenvale and feeding her before myself through one hard winter. A Sentinel's saber is not given, it is grown, and she remembers every meal I went without." },
      },
      choices = {
        { text = "What do you call her?", next = "x_earn2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    x_earn2 = {
      lines = {
        { id = "xe2", text = "I call her nothing aloud, because she knows when I mean her. The other Sentinels think it strange, but names are for the ones who cannot hear what you mean without them." },
      },
      choices = {
        { text = "Will she stay with you always?", next = "x_earn3" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_earn3 = {
      lines = {
        { id = "xe3", text = "Until one of us falls, and I have promised her it will not be her first. That is the only promise I have made since I took my oath to the High Priestess, and I mean to keep both." },
      },
      choices = {
        { text = "Then may you both last long. Something else.", next = "BACK" },
      },
    },
    x_st = {
      lines = {
        { id = "xs1", text = "Warmly? We let them through our gates and into our temple, which is more than the elders would have done a century ago. Some of them still drop axes on our walkways." },
      },
      choices = {
        { text = "Then teach them, and they'll learn your ways.", next = "BACK", reply = "Perhaps, though not quickly. Some of them never stop chopping things.", fx = { align = { order = -1 } } },
        { text = "Caution keeps a city safe. You're right to hold back.", next = "BACK", reply = "Yes. Watching costs nothing, and trust can cost everything.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    x_ne = {
      lines = {
        { id = "xn1", text = "Then go to the Warrior's Terrace and ask for a captain, and be ready to walk for years before you ride. Most who ask never finish the walking, but the ones who do never regret it." },
      },
      choices = {
        { text = "I'll think on it. Something else.", next = "BACK" },
      },
    },
    x_hm = {
      lines = {
        { id = "xh1", text = "I trust Stormwind's word, because the High Priestess does. I trust Stormwind's soldiers when I have watched them a season, and not an hour before. That is not unkindness, only patrol." },
      },
      choices = {
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    w_round = {
      lines = {
        { id = "w_round_default", text = "Once, in my first year, a satyr came over the wall from the lower boughs, wearing a stolen Sentinel's cloak. He nearly reached the Temple before my saber smelled him, and she knew before I did." },
      },
      choices = {
        { text = "How did he get so far?", next = "w_round2" },
        { text = "Your cat has a good nose.", next = "BACK", reply = "The best on the watch, and she knows it. She expects a fish for every intruder, and she has earned more than one." },
      },
    },
    w_round2 = {
      lines = {
        { id = "w_round2_default", text = "Cloak, not walk; that was the guards' mistake. Since then I look at how people move, not what they wear, and you will forgive me for looking at you that way now. You walk like someone who has been in a fight recently." },
        { id = "w_round2_w1", when = { class = "ROGUE" }, text = "And you walk like someone trying not to look as if you have, which is worse. I will remember your face, rogue." },
      },
      choices = {
        { text = "I've earned my scars honestly.", next = "BACK", fx = { trait = { brave = 1 } } },
        { text = "Let me take this another way, Huntress.", next = "BACK" },
      },
    },
  },
  topics = {
    tyrande = { { id = "tp_ty", text = "I took my oath at the High Priestess's own hands. I do not speak of her lightly, and neither should you." } },
    background = { { id = "tp_bg", text = "I am a huntress of the Sentinels, and this patrol is my post. That is all you need to know of me." } },
    sentinels = { { id = "tp_sen", text = "We guard what remains to our people. We do it mounted, and we do not sleep on watch." } },
    _none = { { id = "tp_none", text = "That is no matter for the patrol. Ask at the Warrior's Terrace." } },
  },
}

-- Huntress Skymane: the other mounted patrol; a shade warmer than Ravenoak.
P:NPC {
  key = "dar_huntress_skymane", id = TODO_NPC("Huntress Skymane"), name = "Huntress Skymane", gender = "female",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "darnassus" }, temper = { "brisk", "proud" }, values = { "dutiful", "loyal" },
  notices = { "race" },
  impression = {
    first = "Huntress Skymane patrols the walkways of Darnassus on a great nightsaber, and one of her hands is always in its ruff. She is brisk with people, and noticeably gentler with the cat.",
    third = "{name} met Huntress Skymane on her patrol of Darnassus.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ishnu-alah, friend. Walk with us; the patrol is glad of you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Walk beside us if you must speak. We do not stop." },
    { id = "g_default", text = "Ishnu-alah, {class}. Walk beside us if you must speak, for the patrol does not stop." },
    { id = "g_back", when = { metBefore = true }, text = "I know your face. Say what you need while the saber is in a patient mood." },
  },
  notice = {
    { id = "n_outlander", cat = "race", when = { race = { "Human", "Dwarf", "Gnome" } },
      text = "You are a guest of Darnassus, and you will be treated as one. Stay on the walkways, and do not carry open flame beneath the boughs." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I am Huntress Skymane, of the Sentinels. Ravenoak and I ride the city's paths in turn, so that no stretch of walkway goes long without eyes upon it." } },
      again = { { id = "h_again_x", text = "She's listening too, so mind your manners." },
        { id = "h_again", text = "Something more? Say it plainly, for my saber grows restless when I stand still." },
        { id = "h_again2", text = "Is there more, {class}? The trees are listening, and so am I." },
      },
      choices = {
        { text = "The Sentinels guard Teldrassil well.", next = "BACK", reply = "We try, and my saber tries harder than I do.", fx = { align = { order = 1 } } },
        { text = "The Sentinels should guard Ashenvale instead.", next = "BACK", reply = "We guard both. Walk on.", fx = { align = { order = -1 } } },
        { text = "That is a fine nightsaber.", next = "saber" },
        { text = "What is Huntress Ravenoak like?", next = "ravenoak" },
        { text = "Do Sentinel sabers and hunters' cats ever quarrel?", next = "hunt_quarrel", when = { class = "HUNTER" } },
        { text = "Where did you find your saber?", next = "x_find" },
        { text = "Beasts are only tools for war.", next = "x_st" },
        { text = "Could you teach me to ride a saber?", next = "x_ne", when = { race = "NightElf" } },
        { text = "My people ride rams.", next = "x_dw", when = { race = "Dwarf" } },
        { text = "Do you ever ride beyond the city?", next = "w_beyond" },
        { text = "Safe patrol, Huntress.", next = "END" },
      },
    },
    saber = {
      lines = {
        { id = "s_hunter", when = { class = "HUNTER" }, text = "She is, and you have an eye for it, hunter. I raised her from a cub, and she has carried me through things that I would not have ridden into on any other back." },
        { id = "s_default", text = "She is the finest in the city, though every huntress will tell you the same of her own. I raised her from a cub, and we have not been parted for a day since." },
      },
      choices = {
        { text = "May I come closer?", next = "closer" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    closer = {
      lines = { { id = "c_default", text = "You may come a little nearer, but keep your hands at your sides. She will bear a stranger near her so long as I am calm, and I am calm so long as nobody reaches for her ears." } },
      choices = { { text = "Hands at my sides, then. Something else.", next = "BACK" } },
    },
    ravenoak = {
      lines = { { id = "r_default", text = "She is sterner than I am, and the better rider, though I will deny having said it. We have shared this round for many years, and I have never once found her post empty when I reached it." } },
      choices = { { text = "High praise among Sentinels. Something else.", next = "BACK" } },
    },
    hunt_quarrel = {
      lines = {
        { id = "hqr_default", text = "Only over who gets the sunny stretch of walkway, and the Sentinel cats always win, because they were here first and they know it. Keep yours close on the paths, and nobody needs to lose any fur." },
      },
      choices = { { text = "I'll keep mine close.", next = "BACK" } },
    },
    x_find = {
      lines = {
        { id = "xf1", text = "She found me, truly. I was a novice in the Moonglade groves, and she followed me home three nights running until the druids said it would be rude to send her away." },
      },
      choices = {
        { text = "What made her choose you, do you think?", next = "x_find2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    x_find2 = {
      lines = {
        { id = "xf2", text = "I shared my bread with her the first night, which the druids say was foolish and kind in equal parts. Cats remember kindness longer than any priestess remembers a sermon." },
      },
      choices = {
        { text = "And now she patrols with you.", next = "x_find3" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_find3 = {
      lines = {
        { id = "xf3", text = "She patrols, and I am carried. The Sentinels joke that she holds the rank and I hold the reins, and some days they are right. She saw a thief in the gardens last winter before I did." },
      },
      choices = {
        { text = "She's a fine Sentinel. Something else.", next = "BACK" },
      },
    },
    x_st = {
      lines = {
        { id = "xs1", text = "Tools? You have never sat up through a fever with a cat who would not leave your side. Tell me, would you say that to Ravenoak, or only to me?" },
      },
      choices = {
        { text = "Forgive me. They're comrades, not tools.", next = "BACK", reply = "Better. She heard you, and I think she forgives you.", fx = { align = { light = 1 } } },
        { text = "I'd say it to anyone. War has no room for sentiment.", next = "BACK", reply = "I hope you never fight beside a nightsaber, for its sake.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    x_ne = {
      lines = {
        { id = "xn1", text = "Not on her, she would not have it. Go to Jartsam, who trains riders and the sabers that will bear them. He is kinder than he looks, though not by much." },
      },
      choices = {
        { text = "I'll find him. Something else.", next = "BACK" },
      },
    },
    x_dw = {
      lines = {
        { id = "xd1", text = "Rams! I saw one in Auberdine, and she growled at it for a full hour. It did not seem to care, and I liked it for that, though it smelled like a stable full of beer." },
      },
      choices = {
        { text = "That's about right. Something else.", next = "BACK" },
      },
    },
    w_beyond = {
      lines = {
        { id = "w_beyond_default", text = "Down to Rut'theran, now and then, when the boats bring word from Darkshore and the captains want a rider to carry it up quickly. My saber hates the portal; she goes stiff as a carved cat and sulks for an hour afterward." },
      },
      choices = {
        { text = "What has she got against the portal?", next = "w_beyond2" },
        { text = "Even sabers have their fears.", next = "BACK", reply = "Even sabers, and mine more than most. She will face a bear without blinking and sulk for a week over a portal." },
      },
    },
    w_beyond2 = {
      lines = {
        { id = "w_beyond2_default", text = "My guess is that she does not like arriving somewhere without having walked there. Neither do I, in truth, but the Sentinels do not ask whether I like it. On the docks she cheers up at once, because the fishermen give her the scraps, and she pretends it is a reward for bravery." },
        { id = "w_beyond2_w1", when = { class = "HUNTER" }, text = "Your companion must have opinions about the portal too. Mine and yours could sulk together on the far side." },
      },
      choices = {
        { text = "Fish is a fine reward.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I have another question for you, Huntress.", next = "BACK" },
      },
    },
  },
  topics = {
    tyrande = { { id = "tp_ty", text = "The High Priestess rode a white saber into the War of the Ancients, they say. Every Sentinel's cat descends from that story." } },
    background = { { id = "tp_bg", text = "I am a huntress of the Sentinels, and I ride the walkways of Darnassus with my saber." } },
    sentinels = { { id = "tp_sen", text = "We are the watch of the kaldorei, by day and by night. I am proud to ride among them." } },
    _none = { { id = "tp_none", text = "I cannot help you with that, and I cannot stop to try. Ask a Sentinel who is standing still." } },
  },
}

-- Jareth Wildwoods: a young night elf of the city, restless for the forests beyond it.
P:NPC {
  key = "dar_jareth_wildwoods", id = TODO_NPC("Jareth Wildwoods"), name = "Jareth Wildwoods", gender = "male",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "darnassus" }, temper = { "restless", "friendly" }, values = { "freedom", "curiosity" },
  notices = { "class" },
  impression = {
    first = "Jareth Wildwoods is young as night elves go, and he looks past the edge of the city more often than at it. He questions every traveller about the road they came by.",
    third = "{name} met Jareth Wildwoods, a restless young night elf in Darnassus.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Well met, friend! Tell me everything about the forest below!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Well met. Rut'theran, was it? Never mind." },
    { id = "g_default", text = "Well met! You have come up from Rut'theran, have you not? Tell me, how did the forest look from the shore?" },
    { id = "g_back", when = { metBefore = true }, text = "Ah, the traveller returns! Where have you been since, and was it somewhere with a great many trees?" },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "You are a hunter, and you have been out in the wilds, for I can smell pine on your cloak. I envy you more than I can politely say." },
  },
  start = "hello",
  nodes = {
    x5_train = {
      lines = {
        { id = "x5_train_default", text = "The bow, on the Warrior's Terrace, though I am not the best of my year by any count. I can hit the mark from fifty paces if nobody is watching, and from thirty if somebody is." },
      },
      choices = {
        { text = "Nerves are normal. They pass with practice.", next = "x5_train2" },
        { text = "Thirty paces is close enough for an orc.", next = "BACK" },
      },
    },
    x5_train2 = {
      lines = {
        { id = "x5_train2_default", text = "That is what the instructor says, and she has been saying it for three years now. I think she means it kindly, but I also think she will not send me to Ashenvale until it passes." },
      },
      choices = {
        { text = "She's right not to send you yet.", next = "BACK" },
        { text = "You'll get there. Talk of something else?", next = "BACK" },
      },
    },
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Truly? Then what is the strangest thing you have seen on the road since you left this tree, or came to it? Do not tell me something sensible." },
      },
      choices = {
        { text = "A gnome flying a machine over the Wetlands.", next = "x5_ask2" },
        { text = "A dwarf who drank a whole keg alone.", next = "x5_ask2" },
        { text = "Darkshore's dead trees. They still haunt me.", next = "x5_ask2", when = { race = "NightElf" } },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "I shall remember that until I die, which may be a very long time, so thank you for it. You see, this is why I must go, because nobody on this tree has ever told me anything like it." },
      },
      choices = {
        { text = "The world is worth seeing. Go when you're ready.", next = "BACK", reply = "I will, and I'll remember you said so.", fx = { align = { order = -1 } } },
        { text = "Stories are safer than the road itself.", next = "BACK", reply = "Safer, yes, and much smaller. But I'll listen to you a while longer.", fx = { align = { order = 1 } } },
        { text = "Let me ask you something else now.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Jareth Wildwoods, and I know what you are thinking, which is that the name suits somebody who lives in a forest and not in a city. I think so as well, and I remind my family of it often." } },
      again = { { id = "h_again_x", text = "You've seen more of the world than I have, so tell me more." },
        { id = "h_again", text = "Can I ask you something else? I mean, is there something else you want to ask me?" },
        { id = "h_again2", text = "Stay a while, I like talking with travellers." },
      },
      choices = {
        { text = "Exploring the world is a fine calling.", next = "BACK", reply = "It is! I'd go myself, if I could.", fx = { align = { light = 1 } } },
        { text = "Darnassus is all anyone needs.", next = "BACK", reply = "You haven't left it much, have you?", fx = { align = { light = -1 } } },
        { text = "Then what keeps you from leaving for the forest?", next = "leave" },
        { text = "Darnassus is in a tree. Isn't that enough?", next = "tree" },
        { text = "Who keeps you here?", next = "x_who" },
        { text = "The young should obey their elders.", next = "x_st" },
        { text = "I came here through Ashenvale.", next = "x_ash", when = { race = "NightElf" } },
        { text = "What would you see in Stormwind?", next = "x_sw", when = { race = "Human" } },
        { text = "What will you do first, when you leave?", next = "w_first" },
        { text = "What training are you finishing?", next = "x5_train" },
        { text = "Ask me anything about the road. I'll answer.", next = "x5_ask" },
        { text = "Good luck to you, Jareth.", next = "END" },
      },
    },
    leave = {
      lines = { { id = "l_default", text = "I mean to, as soon as I have finished my training. My mother says Ashenvale is no place for somebody who has never drawn a bow in anger, and she is right, which I find the most annoying thing about her." } },
      choices = {
        { text = "Listen to her. Ashenvale is at war.", next = "war" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    war = {
      lines = { { id = "w_default", text = "I know it, truly, and I know that the Warsong are no tale to frighten children with. But those are our forests they are cutting, and I do not think I can sit in the branches for ever while somebody else defends them.", fx = { learn = { "warsong" } } } },
      choices = { { text = "Then train hard first. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    tree = {
      lines = {
        { id = "t_ne", when = { race = "NightElf" }, text = "You must feel it too, surely. It is one tree, however great it is, and one may walk every bough of it in a few days. A forest has no end that you can reach by supper." },
        { id = "t_default", text = "It is one tree, friend, however great it is. I have walked every bough of it, and a forest is something else, because you can walk in one for a year and still not know it." },
      },
      choices = { { text = "I see the difference. Something else.", next = "BACK" } },
    },
    x_who = {
      lines = {
        { id = "xw1", text = "My mother, who serves at the Temple, and who has already lost a brother at the Silverwing outpost in Ashenvale. She says I may go when I am older, which for a night elf could mean anything at all." },
      },
      choices = {
        { text = "What would you do in Ashenvale?", next = "x_who2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_who2 = {
      lines = {
        { id = "xw2", text = "Join the Silverwing Sentinels, or the druids at Astranaar, or anything that does not involve sweeping the Temple steps. I would like to see the Warsong orcs with my own eyes, though Mother says I would only see them once." },
      },
      choices = {
        { text = "She's not wrong. They're fierce.", next = "x_who3" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    x_who3 = {
      lines = {
        { id = "xw3", text = "So everyone tells me, and so I keep asking travellers like you. If enough of you say it, perhaps I will believe it, and perhaps then she will let me go, knowing I believe it." },
      },
      choices = {
        { text = "I hope she does. Something else.", next = "BACK" },
      },
    },
    x_st = {
      lines = {
        { id = "xs1", text = "You sound like every priestess on the Temple steps. Is it really so wrong for me to want to choose my own road?" },
      },
      choices = {
        { text = "Your elders have lived longer. Listen to them.", next = "BACK", reply = "I have been listening for two hundred years, and I am still here.", fx = { align = { order = 1 } } },
        { text = "Your life is yours. Choose your road.", next = "BACK", reply = "Best thing anyone has said to me all season, that.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    x_ash = {
      lines = {
        { id = "xa1", text = "Then tell me, is the forest still green near Astranaar? The Sentinels only ever tell me that it is holding, which I have learned is what they say when it is not." },
      },
      choices = {
        { text = "It's holding. Mostly. Something else.", next = "BACK" },
      },
    },
    x_sw = {
      lines = {
        { id = "xs2", text = "The harbour, and the great cathedral with all its bells, and the men who build walls of stone just to feel safe. I would like to know if they feel safe inside them, or only tired." },
      },
      choices = {
        { text = "Both, I think. Something else.", next = "BACK" },
      },
    },
    w_first = {
      lines = {
        { id = "w_first_default", text = "Walk to Auberdine and take the first ship anywhere, I think, and not ask where it is going until we are out of sight of the tree. My mother would faint. My uncle would have laughed and come with me." },
      },
      choices = {
        { text = "What happened to your uncle?", next = "w_first2" },
        { text = "That sounds reckless.", next = "BACK", reply = "Reckless, yes, and I have thought it through a hundred times. Someone in this family has to see the world." },
      },
    },
    w_first2 = {
      lines = {
        { id = "w_first2_default", text = "He fell at Astranaar, holding the bridge when the Warsong pushed, and my mother has never forgiven the forest for it. I think that is why she wants me here. I understand it, truly, and I still cannot stay in a tree my whole life." },
        { id = "w_first2_w1", when = { race = "NightElf" }, text = "You left, didn't you? You are kaldorei and you are out in the world. How did you tell your family?" },
      },
      choices = {
        { text = "Go, but come back to her.", next = "BACK", fx = { align = { order = -1 } }, reply = "I mean to, I promise. I shall bring her something from every port." },
        { text = "Stay. She's lost enough already.", next = "BACK", fx = { align = { order = 1 } }, reply = "You sound like her. Perhaps you are both right, and I am only young." },
        { text = "That's for you to decide.", next = "BACK" },
      },
    },
  },
  topics = {
    sentinels = { { id = "tp_sen", text = "The Silverwing Sentinels hold Ashenvale. I would give a great deal to stand with them, and Mother would give more to stop me." } },
    background = { { id = "tp_bg", text = "I was raised in Darnassus, and I would like to see something that is not Darnassus." } },
    warsong = { { id = "tp_ws", text = "The orcs in Ashenvale. I have never seen one, and I think about them more than I should." } },
    _none = { { id = "tp_none", text = "I have not heard of that, but then I have never been anywhere. Will you tell me about it?" } },
  },
}

-- Sarin Starlight: a finely dressed night elf of the city who keeps an eye on the stars.
P:NPC {
  key = "dar_sarin_starlight", id = TODO_NPC("Sarin Starlight"), name = "Sarin Starlight", gender = "male",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "darnassus" }, temper = { "courtly", "dreamy" }, values = { "tradition", "wonder" },
  notices = { "race" },
  impression = {
    first = "Sarin Starlight wears a silvered breastplate over a fine robe, as if he had dressed for a council and a battle on the same evening. He looks up through the leaves a great deal, and speaks of the stars as of old acquaintances.",
    third = "{name} met Sarin Starlight, a courtly night elf of Darnassus.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ishnu-alah, friend. Count the stars with me; you see more than most." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Ishnu-alah. I am counting. Please, do not interrupt." },
    { id = "g_default", text = "Ishnu-alah, traveller. You find me counting what I can see of the sky, which through these leaves is never quite enough." },
    { id = "g_back", when = { metBefore = true }, text = "We meet again beneath the same stars, though they have turned a little since." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "Elune-adore. It is a clear night above the boughs, and I am glad of someone to share it with." },
  },
  notice = {
    { id = "n_human", cat = "race", when = { race = "Human" },
      text = "You are human, and I am told that your people name the stars differently than we do. I should like to hear one of your names for them, if you know any." },
  },
  start = "hello",
  nodes = {
    x5_family = {
      lines = {
        { id = "x5_family_default", text = "My mother keeps the house near the Temple, and my sister rides with the Sentinels at Silverwing Grove in Ashenvale. They both think my sky-watching quaint, and they are both too kind to say so to my face." },
      },
      choices = {
        { text = "Does your sister write to you?", next = "x5_family2" },
        { text = "Quaint or not, someone should watch the sky.", next = "BACK" },
      },
    },
    x5_family2 = {
      lines = {
        { id = "x5_family2_default", text = "Every month, and I read her letters for the weather in them. When she writes that the nights at Silverwing are clear and still, I sleep, and when she writes nothing of the sky at all, I know the orcs have been close." },
      },
      choices = {
        { text = "That's a clever way to read her letters.", next = "BACK" },
        { text = "Let me ask after something else.", next = "BACK" },
      },
    },
    x5_night = {
      lines = {
        { id = "x5_night_default", text = "Come to the edge of the bridge after moonrise and look past the third bough, where the leaves part. You will see the White Lady, and below her, a little to the south, a band of faint stars my people called the Sentinels' Road." },
      },
      choices = {
        { text = "How did it come to be called the Sentinels' Road?", next = "x5_night2" },
      },
    },
    x5_night2 = {
      lines = {
        { id = "x5_night2_default", text = "Find it over the eastern boughs, and you are facing Ashenvale. In the old days a scout lost in the forest could find her way home by it. Few remember the name now, but I think it is a good one to keep." },
      },
      choices = {
        { text = "Old names are worth saving.", next = "BACK", reply = "I have always thought so, though the young find it dull.", fx = { align = { order = 1 } } },
        { text = "Better to give the stars new names.", next = "BACK", reply = "Perhaps the young will, in time, and I'll not stop them. But I'll keep mine.", fx = { align = { order = -1 } } },
        { text = "I'll look tonight. Something else?", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Sarin, of the Starlight family. I keep the old habit of watching the heavens, which my people did long before we had a tree to stand in, and I dress for the occasion, as you see." } },
      again = { { id = "h_again_x", text = "The sky is still there. Ask what you will." },
        { id = "h_again", text = "Is there something more on your mind?" },
        { id = "h_again2", text = "Please, continue. The stars are patient." },
      },
      choices = {
        { text = "The stars are Elune's gift to us.", next = "BACK", reply = "She set every one of them where it would be needed. I have spent a long life learning why.", fx = { align = { light = 1 } } },
        { text = "Stars are just lights in the sky.", next = "BACK", reply = "Then they will not shine for you.", fx = { align = { light = -1 } } },
        { text = "Armor over a robe? That's an odd pairing.", next = "armor" },
        { text = "What do the stars tell you?", next = "stars" },
        { text = "Who taught you to read the stars?", next = "x_who" },
        { text = "Omens are for the timid. A warrior makes his own fate.", next = "x_st" },
        { text = "Do the stars speak of Elune?", next = "x_pr", when = { class = "PRIEST" } },
        { text = "Mages chart the stars too.", next = "x_mg", when = { class = "MAGE" } },
        { text = "Which star do you watch most closely?", next = "w_star" },
        { text = "What became of the rest of your family?", next = "x5_family" },
        { text = "Show me where to look tonight.", next = "x5_night" },
        { text = "Clear skies, Sarin.", next = "END" },
      },
    },
    armor = {
      lines = { { id = "a_default", text = "The robe is for what I should prefer to be doing, and the breastplate is for what the times require. I wore neither for ten thousand years of peace, and I have worn both since the Legion returned, so that I am ready for whichever is wanted." } },
      choices = { { text = "A sign of the age. Something else.", next = "BACK" } },
    },
    stars = {
      lines = { { id = "s_default", text = "They tell me very little that I can use, and a great deal that I am glad to know. They are Elune's own lamps, and I find it steadies me to see that they are still where I left them." } },
      choices = {
        { text = "Have they ever not been?", next = "changed" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    changed = {
      lines = {
        { id = "c_ne", when = { race = "NightElf" }, text = "You know the tale as I do. When the Legion first came, the sky itself burned green, and those of us who saw it have looked up every night since to be sure." },
        { id = "c_default", text = "Once, they were not. When the Burning Legion first came to this world, long before your people's histories begin, the sky burned green, and I have looked up every night since to be sure that it has not happened again." },
      },
      choices = { { text = "May it never. Something else.", next = "BACK" } },
    },
    x_who = {
      lines = {
        { id = "xw1", text = "My father, and his mother before him, who watched the sky from the towers of Suramar before the Sundering. We are an old family, and we have kept the habit, if not the towers." },
      },
      choices = {
        { text = "Suramar was a Highborne city.", next = "x_who2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    x_who2 = {
      lines = {
        { id = "xw2", text = "Highborne in its towers, but not in every house. My family lived in it without being Highborne, which was a quiet distinction in those days and a great one afterwards. We watched the stars and not the Well, and that is why we are still here." },
      },
      choices = {
        { text = "Do you ever regret what was lost?", next = "x_who3" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_who3 = {
      lines = {
        { id = "xw3", text = "I regret the towers and the libraries, and I do not regret the Queen. The druids taught us to live without the Well's magic, and I keep only this armor to remind me that knowledge must be guarded." },
      },
      choices = {
        { text = "A wise balance. Something else.", next = "BACK" },
      },
    },
    x_st = {
      lines = {
        { id = "xs1", text = "Many young ones say so, and many of them fell on the slopes of Hyjal. The stars do not command, but they do warn, and only a fool refuses to listen to a warning." },
      },
      choices = {
        { text = "Heed the warnings. Wisdom is not timidity.", next = "BACK", reply = "Ah, you have looked up at least once. Good.", fx = { align = { order = 1 } } },
        { text = "I'd rather trust my own blade than any star.", next = "BACK", reply = "Then may your blade be sharper than your patience.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    x_pr = {
      lines = {
        { id = "xp1", text = "The moon is hers, and the stars are her lanterns, or so the Sisterhood teaches. I only note when they move, and leave the priestesses to say why." },
      },
      choices = {
        { text = "A gentle answer. Something else.", next = "BACK" },
      },
    },
    x_mg = {
      lines = {
        { id = "xm1", text = "Now and then, though they chart them for power and we chart them for warning. I do not judge a mage for that, but I watch them closely, as my family watched Suramar's towers long ago." },
      },
      choices = {
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    w_star = {
      lines = {
        { id = "w_star_default", text = "A small red one, low in the east, that my grandmother called the Watcher's Ember. It burned brighter in the years before the Legion first came, and it has begun, very slowly, to brighten again." },
      },
      choices = {
        { text = "What does that mean?", next = "w_star2" },
        { text = "Perhaps it's only a star.", next = "w_star2" },
      },
    },
    w_star2 = {
      lines = {
        { id = "w_star2_default", text = "Perhaps nothing, and that is my prayer every night. But my grandmother wrote down the old brightening, and I have her pages, and the two match closely enough that I sleep in my breastplate more often than I used to." },
        { id = "w_star2_w1", when = { class = "MAGE" }, text = "You chart the stars for power, as I said; perhaps your people have watched it too. If you ever hear of a mage in Stormwind who keeps such a record, I would very much like to compare it." },
      },
      choices = {
        { text = "Better watchful than surprised.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "I have another question for you, Sarin.", next = "BACK" },
      },
    },
  },
  topics = {
    highborne = { { id = "tp_hb", text = "My family lived beside the Highborne in Suramar. We watched the sky, and they watched the Well, and only one of us was wise." } },
    background = { { id = "tp_bg", text = "I am of the Starlight family, and I watch the sky. There are worse ways to spend an age." } },
    _none = { { id = "tp_none", text = "I am afraid that is not written anywhere I can read, traveller, above or below." } },
  },
}

-- Sentinel Dalia Sunblade: at the Temple of the Moon; gives Eyes of the Sentinels.
P:NPC {
  key = "dar_dalia_sunblade", id = TODO_NPC("Sentinel Dalia Sunblade"), name = "Sentinel Dalia Sunblade", gender = "female",
  bible = "bibles/missed.md", role = "questgiver", tier = "quest",
  communities = { "darnassus" }, temper = { "disciplined", "direct" }, values = { "duty", "vigilance" },
  notices = { "class", "race" },
  impression = {
    first = "Sentinel Dalia Sunblade stands her post at the Temple of the Moon, straight as a glaive. She looks at a traveller as a quartermaster looks at a new blade, wondering what use might be made of it.",
    third = "{name} met Sentinel Dalia Sunblade at the Temple of the Moon.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ishnu-alah, {class}. You return to the Temple steps, and I find that I am glad to see you; the city speaks well of you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. Stand before the Temple and state your business plainly, because I have not forgotten how you stood here last." },
    { id = "g_rep1", when = { rep = { faction = "Darnassus", min = "Honored" } }, text = "The city trusts you, so I need not watch your hands. I find that I am glad of it." },
    { id = "g_default", text = "Ishnu-alah, {class}. You stand before the Temple of the Moon, so state your business, and state it truthfully." },
    { id = "g_back", when = { metBefore = true }, text = "You have returned. Tell me what you have seen since we last spoke." },
    { id = "g_active", when = { questActive = TODO_QUEST("Eyes of the Sentinels") }, text = "You carry my charge, {class}. Have you a report for me, or do you need the task set out again?" },
    { id = "g_done", when = { questDone = TODO_QUEST("Eyes of the Sentinels") }, text = "Elune-adore. The Sentinels remember those who have served as their eyes, and you are welcome at this post." },
  },
  notice = {
    { id = "n_ne", cat = "race", when = { race = "NightElf" },
      text = "You are kaldorei, and of an age to serve. The Sentinels have need of every one of us, whether or not you wear the armor." },
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You pass unseen when you choose to, and that is a rarer gift than a strong arm. I could find a use for it." },
  },
  start = "hello",
  nodes = {
    x5_hurt = {
      lines = {
        { id = "x5_hurt_default", text = "You have a good eye. A Warsong axe found my shoulder at Astranaar, and the priestesses mended it as well as they could, but I cannot raise a glaive above my head for long. So I guard a door instead of a bridge, and I do it as well as I did the other." },
      },
      choices = {
        { text = "Does it shame you, guarding a door?", next = "x5_hurt2" },
        { text = "A door to the Temple matters as much as any bridge.", next = "BACK" },
      },
    },
    x5_hurt2 = {
      lines = {
        { id = "x5_hurt2_default", text = "It did, for the first year. Then I saw how many pilgrims come up these steps grieving, and how many need someone to tell them the High Priestess will see them, and I stopped thinking of it as a lesser post." },
      },
      choices = {
        { text = "Honest work, whatever the post.", next = "BACK", reply = "So my captain told me, and I did not believe her until I had stood here a while." },
        { text = "I'll speak of something else.", next = "BACK" },
      },
    },
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Word of the Blackwood furbolgs in Darkshore, if you have any. They were friends to Auberdine not long ago, and the reports that reach me now say they attack anyone on the road, which makes no sense to me." },
        { id = "x5_ask_c1", when = {questDone = TODO_QUEST("Eyes of the Sentinels")}, text = "You have brought me true reports before, so I will tell you plainly what I need next: anything at all about the Blackwood furbolgs of Darkshore." },
      },
      choices = {
        { text = "They've gone mad. Something has poisoned them.", next = "x5_ask2" },
        { text = "I haven't been to Darkshore yet.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Then go, or go again, and look at what they eat and drink, because a whole tribe does not turn savage overnight without a cause. The Sentinels at Auberdine will tell you more, if you say Dalia sent you." },
      },
      choices = {
        { text = "Furbolgs were our allies. They deserve our help.", next = "BACK", reply = "They were, and some of them may yet be saved. Thank you for seeing it.", fx = { align = { light = 1 } } },
        { text = "A mad tribe is a danger. Put them down.", next = "BACK", reply = "If it comes to that, it will, but I'll not give the order before I know why.", fx = { align = { light = -1 } } },
        { text = "I'll look into it. Anything else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_done", when = { questDone = TODO_QUEST("Eyes of the Sentinels") }, text = "You have served as our eyes once already, and served well. The watch does not end, and I will always hear what you have seen on your travels." },
        { id = "h_default", text = "I am Sentinel Dalia Sunblade. I guard this Temple, and I gather word for those who command us, because the Sentinels cannot defend what they cannot see." },
      },
      again = {
        { id = "h_again", text = "What more would you ask, {class}?" },
        { id = "h_again2", text = "My post allows for a few words more." },
        { id = "h_again3", when = { questActive = TODO_QUEST("Eyes of the Sentinels") }, text = "Go on, and then be about the task." },
      },
      choices = {
        { text = "What do the Sentinels need to see?", next = "eyes" },
        { text = "Why do you guard the Temple?", next = "temple" },
        { text = "The Sentinels seem stretched thin.", next = "thin" },
        { text = "I am kaldorei. How may I serve?", next = "serve", when = { race = "NightElf" } },
        { text = "What does a Sentinel gather word about?", next = "ne_word", when = { race = "NightElf" } },
        { text = "How did you come to this post?", next = "w_post" },
        { text = "You stand like someone carrying an old wound.", next = "x5_hurt" },
        { text = "What news would be most useful to you now?", next = "x5_ask" },
        { text = "Elune keep your watch.", next = "END" },
      },
    },
    eyes = {
      lines = { { id = "e_default", text = "We need to see everything beyond the reach of our own patrols. Our lands are wide and our numbers are not what they once were, so that a Sentinel on a border post knows her own stretch of forest and nothing of the next valley." } },
      choices = {
        { text = "And travellers can fill the gaps?", next = "gaps" },
        { text = "What have your own eyes missed?", next = "missed" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    gaps = {
      lines = { { id = "gaps_default", text = "They can, if they are willing to look and to report honestly. An adventurer crosses three territories in the time that a patrol holds one, and what you notice in passing may be the warning that some outpost has waited a season to hear.", fx = { learn = { "sentinels" } } } },
      choices = {
        { text = "What makes a report worth hearing?", next = "report" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    report = {
      lines = { { id = "r_default", text = "Tell me what you saw, and not what you suppose. Give me numbers, a place and the direction of travel, and leave the guessing to those of us who must answer for it." } },
      choices = { { text = "Plain and exact, then. Something else.", next = "BACK" } },
    },
    missed = {
      lines = { { id = "m_default", text = "We have missed too much. The furbolgs of these woods turned on us before we understood that anything ailed them, and the Warsong had cut deep into Ashenvale before word of their full numbers reached Darnassus.", fx = { learn = { "warsong" } } } },
      choices = { { text = "Late word is costly. Something else.", next = "BACK" } },
    },
    temple = {
      lines = { { id = "t_default", text = "I guard it because it is the heart of our people, and because the High Priestess stands within it. Tyrande Whisperwind led the Sentinels through ten thousand years of watching, and I count it the highest honour to hold the door behind which she serves." } },
      choices = {
        { text = "Has the Temple ever been threatened?", next = "threat" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    threat = {
      lines = { { id = "th_default", text = "It has not been, in my time at this post, and I intend for it to remain so. I would rather stand ten thousand quiet watches than a single eventful one." } },
      choices = { { text = "May they all be quiet. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    thin = {
      lines = { { id = "tn_default", text = "We are, and I will not insult you by pretending otherwise. We lost many on Hyjal, our druids are only lately woken from the Dream, and our borders now run from Darkshore to the edge of the Barrens." } },
      choices = { { text = "The Alliance stands with you. Something else.", next = "BACK", reply = "So we are told, and so I have begun to see. It is strange to us, after so long alone, but it is not unwelcome." } },
    },
    serve = {
      lines = { { id = "s_default", text = "You may serve by going out and by coming back. See the lands that we hold and the lands that we are losing, and bring what you learn to a Sentinel, for there has been too little of that among our young." } },
      choices = { { text = "I will be your eyes. Something else.", next = "BACK" } },
    },
    ne_word = {
      lines = {
        { id = "nwd_default", text = "Warsong movements in Ashenvale, satyrs in Felwood, the naga on the Darkshore coast who still wear Highborne faces under their scales. The High Priestess wants to know everything that moves near our borders, and I would rather she learn it from me than from a funeral." },
      },
      choices = { { text = "Then I'll bring you word when I have it.", next = "BACK", fx = { affinity = 1, learn = { "queen_azshara" } } } },
    },
    w_post = {
      lines = {
        { id = "w_post_default", text = "I asked for it, after Ashenvale. I stood on the line at Astranaar for two centuries, and I came back with a glaive arm that will not lift above the shoulder, and the High Priestess gave me the Temple door rather than a pension." },
      },
      choices = {
        { text = "Do you miss the front?", next = "w_post2" },
        { text = "A Temple door is no small charge.", next = "BACK", reply = "No, and I keep it as I kept the line. The High Priestess does not hand out small charges." },
      },
    },
    w_post2 = {
      lines = {
        { id = "w_post2_default", text = "Every day, and I would be a fool to go back. A Sentinel who cannot lift her glaive gets the women beside her killed. Here I can still watch, and still hear what the travellers have seen, and send it where it needs to go." },
        { id = "w_post2_w1", when = { class = "WARRIOR" }, text = "You fight in the line yourself, so I will say it plainly: know when your arm has gone, and do not wait for someone else to tell you." },
      },
      choices = {
        { text = "Knowing your limits takes courage.", next = "BACK", fx = { align = { order = 1 } }, reply = "More than I had at first. The High Priestess lent me some." },
        { text = "I'd rather fall fighting.", next = "BACK", fx = { align = { order = -1 } }, reply = "So did I, once. The women I would have taken with me did not agree." },
        { text = "I have another question for you, Sentinel.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I am a Sentinel of the Sunblade family, and my post is the Temple of the Moon. I ask for no other." } },
    sentinels = { { id = "tp_sen", text = "We are the watch of our people, and we see only as far as our eyes reach. That is why I ask travellers to look for us." } },
    warsong = { { id = "tp_ws", text = "They fell our forests in Ashenvale. I would know their numbers better than I do." } },
    _none = { { id = "tp_none", text = "I have no word of that, {class}. If you learn something, bring it to me." } },
  },
}

-- Darnassian Protector: the treants who walk the Cenarion Enclave. Not Sentinels; servants of the
-- forest who answer to the druids. Slow, patient, speaks of seasons and roots. Without this entry the
-- name match ("protector$") put them on the Sentinel guard tree.
P:NPC {
  key = "dar_protector", id = TODO_NPC("Darnassian Protector"), name = "Darnassian Protector", title = "Treant",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "darnassus" }, temper = { "patient", "slow" }, values = { "growth", "the forest" },
  notices = { "class", "race" },
  impression = {
    first = "A treant of the Enclave, who takes a long while to answer and seems to think that is quite fast.",
    third = "{name} spoke with a Darnassian Protector, one of the treants who walk the Cenarion Enclave.",
  },
  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Hroom. The small one returns. Hello, little sapling. Hello, friend." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hroom. A small one. Walking too quickly. Hmm." },
    { id = "g_hello", text = "Hroom. A small one, walking very quickly. Hello, little sapling, hello." },
    { id = "g_back", when = { metBefore = true }, text = "Hmmm, you again. You have grown a little, I think, though it is hard to tell with your kind. You grow so fast, and so short." },
  },
  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "Hmmm. You smell of moss and moonlight, druid. The Enclave is glad of you, and so are my roots." },
    { id = "n_warlock", cat = "class", when = { class = "WARLOCK" },
      text = "Hrrrm. There is fel on you, little one. My roots draw back from it, and roots are rarely wrong." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "Hroom. You carry an axe, dwarf. I will not ask what you use it for, and you will not use it here. No, not here." },
  },
  react = { { id = "r_stealth", on = "stealth", text = "Hmmm. Hiding among the trees, little one? I am the trees." } },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Hroom. Hmmm. I am a protector of this grove, as my kind have been since the forests were young. The druids of the Enclave tend Teldrassil, and I tend the druids. Speak slowly, little one, slowly, and I will listen." },
        { id = "h_night", when = { timeOfDay = "night" },
          text = "Hmmm. The moon is high, and the sap runs quiet in the branches. It is a good hour for talking, if you do not hurry it. Few things are made better by hurrying." },
      },
      again = {
        { id = "a_more", text = "Hmmm, something more? Take your time, little one. I have a great deal of it, more than I know what to do with." },
      },
      choices = {
        { text = "The groves must be protected.", next = "BACK", reply = "Hroom. Yes. They must.", fx = { align = { order = 1 } } },
        { text = "Treants are too slow to protect anything.", next = "BACK", reply = "Hroom. Slow, yes. Strong, also.", fx = { align = { order = -1 } } },
        { text = "What are you, exactly?", next = "what" },
        { text = "Who do you answer to?", next = "master" },
        { text = "How does Teldrassil fare?", next = "tree" },
        { text = "Are you a Sentinel too?", next = "sentinel" },
        { text = "What do you guard against, in a city of elves?", next = "dp_against" },
        { text = "Do you remember the forest before the tree?", next = "dp_before" },
        { text = "Do you ever leave this grove?", next = "w_leave" },
        { text = "I'll leave you to your grove.", next = "END" },
      },
    },
    dp_against = {
      lines = {
        { id = "dp_against_1", text = "Hmmm, against haste, mostly, little one, and against those who would break a branch to save a few steps. Fire too, though no one has brought fire into the Enclave in my keeping, and I mean to keep it so." },
      },
      choices = {
        { text = "Haste is an enemy?", next = "dp_haste" },
        { text = "I'd never bring fire here.", next = "BACK", reply = "Hmmm, good. Then we shall be friends, slowly." },
      },
    },
    dp_haste = {
      lines = {
        { id = "dp_haste_1", text = "Hmmm, yes, for haste breaks more than any axe. The young elves run across the moss and crush the seedlings, and the outlanders run faster still, and I must stand very still and very large in their way." },
      },
      choices = {
        { text = "Standing still as a defence. That's very treant.", next = "dp_still" },
        { text = "I'll walk more slowly here.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    dp_still = {
      lines = {
        { id = "dp_still_1", text = "Hmmm, it is the only defence I know, and it has served me well. Even the Arch Druid walks around me, though he is often in a hurry these days, and I do not know why." },
      },
      choices = {
        { text = "Fandral Staghelm is in a hurry?", next = "BACK", reply = "Hmmm, he is always in a hurry, little one, for a druid." },
        { text = "Let me ask you about something else, old one.", next = "BACK" },
      },
    },
    dp_before = {
      lines = {
        { id = "dp_before_1", text = "Hmmm, no, for I was only a sapling when the druids raised this great tree, and I remember only the sea and the roots. But the older ancients remember Nordrassil, and they say this tree is younger and more restless." },
      },
      choices = {
        { text = "Restless? In what way?", next = "dp_rest" },
        { text = "I'm a druid. I feel it too.", next = "dp_rest", when = { class = "DRUID" } },
      },
    },
    dp_rest = {
      lines = {
        { id = "dp_rest_1", text = "Hmmm, its roots do not sleep as deeply as they should, and there are creatures in the lower boughs that I do not like. The Gnarlpine furbolgs were gentle once, and now they are not, and I do not know why." },
      },
      choices = {
        { text = "The Gnarlpine have gone mad?", next = "BACK", fx = { learn = { "furbolgs" } } },
        { text = "A restless tree. That's worrying. Something else.", next = "BACK" },
      },
    },
    what = {
      lines = { { id = "wh_default", text = "Hroom. A treant, little one. The druids call us up from the old wood and ask us to keep watch, and we do, season after season, for as long as the wood needs us. Some say we are children of Cenarius. I only know that I woke here, slowly, and that this grove is mine to guard." } },
      choices = {
        { text = "That sounds like a lonely life.", next = "lonely" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    lonely = {
      lines = { { id = "lo_default", text = "Lonely? Hmmm, no. There are the birds, and the druids, and the roots of every tree around us, talking softly underground. It is only that your kind talk very fast, and leave very soon." } },
      choices = {
        { text = "Then I'll stay and talk a while longer.", next = "BACK", reply = "Hmmm. Kind of you, little one. Few saplings do.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Some of us have places to be.", next = "BACK", reply = "Hroom. Yes, you always do. The trees will still be here when you come back.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    master = {
      lines = { { id = "ma_default", text = "Hmmm. To the Cenarion Circle, and to the Archdruid who leads it from this Enclave. Fandral Staghelm planted Teldrassil himself, and he asks a great deal of her. I do not always understand his hurry, but it is not a tree's place to question the gardener." } },
      choices = {
        { text = "Perhaps it should be. Gardeners make mistakes.", next = "BACK", reply = "Hrrrm. You say a thing I have thought for many seasons, and not said. Speak it softly here.", fx = { align = { order = -1 } } },
        { text = "He made a whole World Tree. Trust him.", next = "BACK", reply = "Hmmm, yes. Trust, and patience. Those are a tree's virtues, after all.", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    tree = {
      lines = { { id = "tr_default", text = "Hmmm. She is young, and she grew too fast, and some of her roots ache. There is a sickness in the lower woods that the druids do not like to name. I feel it most at night, like a cold wind that does not move the leaves." } },
      choices = {
        { text = "Something should be done about it.", next = "BACK", reply = "Hroom. Then you are a sapling with good roots. Tell the druids what you see in the lower woods.", fx = { align = { order = 1 } } },
        { text = "Trees get sick. She'll heal on her own.", next = "BACK", reply = "Hmmm. Perhaps, little one, perhaps. But I am a tree, and I am worried.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    sentinel = {
      lines = { { id = "se_default", text = "Hroom, no. Hmmm. The Sentinels are the daughters of the Temple, with their glaives and their great cats. I have no glaive. If something harms this grove, I simply stand on it, and that tends to be enough." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK" } },
    },
    w_leave = {
      lines = {
        { id = "w_leave_default", text = "Hroom. Hmmm, rarely, little one. Once a season I walk the outer ring of the Enclave, very slowly, and the druids clear the path ahead of me. It takes most of a day, and I enjoy every step of it." },
      },
      choices = {
        { text = "What do you look for on that walk?", next = "w_leave2" },
        { text = "A whole day for one ring?", next = "sa_day" },
      },
    },
    w_leave2 = {
      lines = {
        { id = "w_leave2_default", text = "Hmmm, for the roots, little one, for where they lie quiet and where they twitch. Near the Ban'ethil side they twitch, as though something below were dreaming badly. I tell the druids, and they nod, and I walk on, slowly, slowly." },
        { id = "w_leave2_w1", when = { class = "DRUID" }, text = "Hroom, you are of the Circle, little one. Perhaps you can listen to the roots near Ban'ethil yourself, and tell me if I am only an old tree imagining things." },
      },
      choices = {
        { text = "I'll listen for you.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let me take this another way, protector.", next = "BACK" },
      },
    },
    sa_day = {
      lines = { { id = "sa_day_d", text = "Hroom. A day is a very short thing, little one, when you have stood as long as I have. The druids think me slow, and they hurry ahead, and I let them. A tree in a hurry is only firewood that has not been told yet." } },
      choices = { { text = "I'll walk slower around you, then.", next = "BACK" } },
    },
  },
  topics = {
    cenarius = { { id = "tp_cen", text = "Hmmm. The Lord of the Forest. I have never seen him, but every leaf in this grove knows his name." } },
    fandral = { { id = "tp_fan", text = "Hroom. The Archdruid. He walks quickly, for one so old, and he is always looking up at the branches, never down at the roots." } },
    _none = { { id = "tp_none", text = "Hmmm. I do not know that, little one. Ask a druid; they read books, and I read only rain." } },
  },
}
