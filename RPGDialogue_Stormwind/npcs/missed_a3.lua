-- Stormwind folk the roster scan found missing (part 3 of 3): two more Langstons and the cooking
-- supplier at the Pig and Whistle, a girl chasing her doll, the trade supplier at Everyday
-- Merchandise, a field marshal in the Valley of Heroes, a boy on a long walk with his mother, the
-- owner of Just Maces, a young mage by the Wizard's Sanctum, and the fisherman by the city gate.
-- Voice: bibles/missed_a.md
local P = RPGDialogueAPI:Pack("rpgd.stormwind")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- David Langston: one of the family who run the Pig and Whistle, Old Town.
P:NPC {
  key = "david_langston", id = TODO_NPC("David Langston"), name = "David Langston", gender = "male",
  bible = "bibles/missed_a.md", role = "citizen", tier = "service",
  communities = { "stormwind" }, temper = { "easygoing", "sociable" }, values = { "family", "the tavern" },
  notices = { "drink", "soldier" },
  impression = {
    first = "David Langston belongs to the family that runs the Pig and Whistle, and he seems to do his share by keeping the regulars company. He knows every soldier in Old Town by his drink.",
    third = "{name} met David Langston, of the family that keeps the Pig and Whistle Tavern.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's one of our regulars! Find a bench and I'll tell Elly you're in, so she brings your usual." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. You can drink here same as anyone, friend, but keep your temper in your mug." },
    { id = "g_default", text = "Welcome to the Pig and Whistle! Find a seat where you can, and Elly will be round before you've warmed it." },
    { id = "g_back", when = { metBefore = true }, text = "Back with us again! That's how it starts, friend, and then you're a regular." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "Evening! You've come at the loud hour, so you'll have to speak up." },
  },
  notice = {
    { id = "n_soldier", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You'll fit in here, {class}. Half the barracks drinks under this roof, and the other half is on duty and wishing it could." },
    { id = "n_drunk", cat = "drink", when = { drunk = true },
      text = "You're well along already, I see. Sit near the door, there's a good soul, in case the floor starts to move." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "David Langston, and yes, I'm one of those Langstons. Reese keeps the bar, Elly carries the trays, Jenn runs the errands about town, and I make sure nobody drinks alone who doesn't want to." },
      },
      again = {
        { id = "h_again", text = "Elly's busy and the mugs are full, so now's the time to ask." },
        { id = "h_again2", text = "I've nowhere to be but here, friend. What is it?" },
      },
      choices = {
        { text = "That sounds like the easiest job in the family.", next = "easy" },
        { text = "Who drinks at the Pig and Whistle?", next = "who" },
        { text = "How long has the tavern stood here?", next = "long" },
        { text = "What's the hardest thing about the family trade?", next = "x_hard" },
        { text = "Soldiers drink too much and talk too freely.", next = "x_stance" },
        { text = "Do dwarves drink you dry in here?", next = "x_dwarf", when = { race = "Dwarf" } },
        { text = "You must know every barrel in that cellar by name.", next = "e3_ale" },
        { text = "Is Dashel Stonefist as hard as folk say?", next = "q7_dash" },
        { text = "Your regulars must be sick of the same old stories.", next = "q7_tale" },
        { text = "I'll find a seat, David.", next = "END" },
      },
    },
    easy = {
      lines = { { id = "e_default", text = "Elly says the same, and rather more sharply. You try listening to the same war story forty nights running and laughing in the right place every time, and then tell me it isn't work." } },
      choices = {
        { text = "Whose story is that?", next = "story" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "s_default", text = "Old Aedis Brom's, usually, with Christoph Faral beside him correcting the details. The two of them walk in from the canals every day, and I'd honestly miss them if they stopped." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    who = {
      lines = { { id = "w_default", text = "Soldiers from the barracks, dockhands, and the odd quiet fellow from the building across the square that nobody asks about. We serve them all the same, and Dashel Stonefist sees to anyone who forgets his manners." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    long = {
      lines = { { id = "l_default", text = "Since Old Town was put back together after the war, and it was one of the first doors to open. Folk needed walls and they needed bread, but my family reckoned they needed a place to sit together just as badly." } },
      choices = { { text = "Your family reckoned right. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    x_hard = {
      lines = {
        { id = "x_hard_l0", text = "The nights the regulars don't come in, because in Old Town that means something happened on the roads. We keep their tankards on the hooks until we're sure, and sometimes we're sure for a long time before we take them down." },
      },
      choices = {
        { text = "How many tankards are on the hooks now?", next = "x_hard2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    x_hard2 = {
      lines = {
        { id = "x_hard2_l0", text = "Eleven, and three of those are from Redridge since the spring. Reese won't let anyone touch them, and I don't blame him." },
      },
      choices = {
        { text = "Who were they?", next = "x_hard3" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_hard3 = {
      lines = {
        { id = "x_hard3_l0", text = "Lads from the Lakeshire garrison, mostly, who used to argue about whose turn it was to pay. If you're ever headed that way, tell Magistrate Solomon the Pig and Whistle remembers them." },
      },
      choices = {
        { text = "I will. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "They do talk, and half of what they say is about where they're posted, which I suppose ought to worry somebody. Reese says a tavern that repeats nothing is a tavern that stays open." },
      },
      choices = {
        { text = "A tavern should keep its secrets.", next = "BACK", reply = "That's Reese's rule, and we keep to it.", fx = { align = { order = -1 } } },
        { text = "Loose talk should go to the guard, for the kingdom's sake.", next = "BACK", reply = "Maybe, but then nobody would drink here, and I'd be out of a job.", fx = { align = { order = 1 } } },
      },
    },
    x_dwarf = {
      lines = {
        { id = "x_dwarf_l0", text = "Only on the nights Aedis is buying, and he buys more than he can afford. We put a mark against his name and quietly wipe it off at year's end." },
      },
      choices = {
        { text = "That's decent of you. Something else.", next = "BACK" },
      },
    },
    e3_ale = {
      lines = {
        { id = "e3_ale_l0", text = "I know them better than I know some of my cousins, friend. The dark ale comes up from Ironforge on the carts, the pale from a brewer out past Goldshire, and the cheap stuff we don't talk about comes from wherever Reese can get it this week." },
        { id = "e3_ale_l1", when = { race = "Dwarf" }, text = "You'll want the Ironforge stout, and don't let anyone pour you the Goldshire pale and call it ale. Reese keeps a cask of the proper dark stuff behind the bar for your people, and he'll know if I've told you." },
      },
      choices = {
        { text = "Where does the cheap stuff come from, honestly?", next = "e3_ale2" },
        { text = "The Goldshire pale sounds good enough for me.", next = "BACK" },
      },
    },
    e3_ale2 = {
      lines = {
        { id = "e3_ale2_l0", text = "Honestly? Some weeks it's a fellow from the docks who won't say which ship it fell off. Reese pays fair and asks nothing, and Dashel stands near enough that nobody's tempted to come back and argue the price." },
      },
      choices = {
        { text = "I'll stick to the dark, then. Something else.", next = "BACK" },
        { text = "Every tavern has its secrets, I suppose.", next = "BACK" },
      },
    },
    q7_dash = {
      lines = {
        { id = "q7_dash_l0", text = "Harder, and he'll tell you so himself before you've finished asking. He works the docks by day and stands near our door most nights, and Reese stands him his ale, which works out cheaper than new chairs." },
      },
      choices = {
        { text = "Has anybody ever put him down?", next = "q7_dash2" },
        { text = "I'd sooner buy him a drink than find out.", next = "BACK" },
      },
    },
    q7_dash2 = {
      lines = {
        { id = "q7_dash2_l0", text = "Not under this roof, though plenty have tried after their fourth mug. He's been short-tempered this season, mind, and he meets fellows at the side door who neither drink nor smile, so I pour and keep my eyes on the mugs." },
      },
      choices = {
        { text = "Men who don't drink in a tavern are here for something.", next = "BACK" },
        { text = "Wise of you. Let's leave Dashel to his friends.", next = "BACK" },
      },
    },
    q7_tale = {
      lines = {
        { id = "q7_tale_l0", text = "Sick to the teeth, friend, which is why I collect new ones off anyone who'll sit still. You've the look of somebody who's been out past the walls, so tell me: what's the best thing you've seen out there?" },
      },
      choices = {
        { text = "Westfall's farms burning, and the Defias laughing.", next = "q7_tale2", reply = "That's not the best thing, friend, that's the worst, though I'll grant it's a story." },
        { text = "Sunrise over Lake Everstill, from the Lakeshire bridge.", next = "q7_tale2", fx = { trait = { kind = 1 } }, reply = "Now that's one I can tell to a soldier who's homesick." },
        { text = "A gnoll the size of an ox, and I put him down.", next = "q7_tale2", when = { minLevel = 10 }, fx = { trait = { brave = 1 } }, reply = "An ox, was it? By Tuesday it'll be a horse, and you'll have done it with one hand." },
        { text = "Nothing worth telling yet, I'm afraid.", next = "q7_tale2" },
      },
    },
    q7_tale2 = {
      lines = {
        { id = "q7_tale2_l0", text = "I'll make it better than you did by the time I tell it, which is the only fee I charge. The trouble is the soldiers want stories where we win and the dockhands want stories where the nobles lose, and I can never please both tables at once." },
      },
      choices = {
        { text = "Tell them the truth, win or lose. They've earned it.", next = "BACK", fx = { align = { honor = 1 } }, reply = "The truth's a hard sell at closing time, but I'll try it on a quiet night." },
        { text = "Give each table what it wants. It's a tavern, not a court.", next = "BACK", fx = { align = { honor = -1 } }, reply = "That's the Langston way, and the tips agree with you." },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I was raised between these tables, and I learned my numbers counting mugs. I can't picture living anywhere that doesn't smell of ale and woodsmoke." } },
    _none = { { id = "tp_none", text = "I don't know, friend, but sit here long enough and somebody will come in who does." } },
  },
}

-- Donna: a girl chasing William through the city for her doll.
P:NPC {
  key = "donna_stormwind", id = TODO_NPC("Donna"), name = "Donna", gender = "female",
  bible = "bibles/missed_a.md", role = "child", tier = "service",
  communities = { "stormwind" }, temper = { "furious", "determined" }, values = { "fairness", "her doll" },
  notices = { "soldier" },
  impression = {
    first = "Donna runs the streets of Stormwind after a boy named William, who has her doll and a good head start. She is out of breath and not remotely out of temper.",
    third = "{name} met Donna, a girl chasing William through Stormwind for her doll.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's you! Help me catch William this time, please, because you're faster than me." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's you. You didn't help me last time, so don't bother now." },
    { id = "g_default", text = "Did you see a boy run past? He's got my doll, and I'm going to get it back!" },
    { id = "g_back", when = { metBefore = true }, text = "I still haven't caught him! He went round the Cathedral twice, and I'm all puffed out, but I'm not giving up." },
  },
  notice = {
    { id = "n_guardlike", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You look like a guard, sort of. Can you arrest somebody for taking a doll, because you should." },
  },
  start = "hello",
  nodes = {
    ybrothers = {
      lines = {
        { id = "ydonnastormwind1", text = "Tom works at the blacksmith's in the Trade District, Ned's a page at the keep, and Robbie wants to be a guard like Dad was. They never let me play their games, so I learned to run faster than all of them." },
        { id = "ydonnastormwind2", when = { race = "Dwarf" }, text = "Tom says the dwarf smiths are the best in the city. Is that true? He wants to go to Ironforge one day." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ylive = {
      lines = {
        { id = "ydonnastormwind3", text = "In Old Town, next to the barracks, where my dad used to be a guard before he got hurt in the war. He mends harnesses now, and he says I'm the fastest of all his children, and he's right." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yfriends = {
      lines = {
        { id = "ydonnastormwind4", text = "Friends? With William? He pulls my hair and steals my things. Mum says that's what boys do when they like you, but I think that's silly. Should I be friends with him?" },
      },
      choices = {
        { text = "Give him a chance. Kindness makes friends.", next = "BACK", reply = "Fine. But only if he gives Betsy back first, and carries her properly.", fx = { align = { light = 1 } } },
        { text = "Don't trust him. He took what's yours.", next = "BACK", reply = "I knew it! I'm not being friends with a thief.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I'm Donna, and William took my doll Betsy right out of my hands and ran off laughing. I've chased him past the Cathedral and round the whole Trade District, and I'm not stopping." },
      },
      again = {
        { id = "h_again", text = "What? Hurry up, he's getting away!" },
        { id = "h_again2", text = "Quick, quick, I've got to run after William!" },
      },
      choices = {
        { text = "What made him take your doll?", next = "why" },
        { text = "What will you do when you catch him?", next = "catch" },
        { text = "Tell me about Betsy.", next = "betsy" },
        { text = "Who taught you to run so fast?", next = "x_fast" },
        { text = "Maybe you should let William play with Betsy.", next = "x_stance" },
        { text = "Who are your three big brothers?", next = "ybrothers" },
        { text = "Where do you live?", next = "ylive" },
        { text = "What if William just wants to be friends?", next = "yfriends" },
        { text = "Which way does William usually run?", next = "e3_route" },
        { text = "Have you asked the guards to help you?", next = "q7_guard" },
        { text = "I lost something precious once, too.", next = "q7_lost" },
        { text = "Run, Donna, he went that way.", next = "END" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "He's horrible, that's why! I said boys can't play with her, and he said he didn't want to anyway, and then he took her, so that shows what a fibber he is." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    catch = {
      lines = { { id = "c_default", text = "I'm going to get Betsy back, and then I'm going to tell his mum, and then I'm going to tell my mum. He'll be sorry for a whole week, at least." } },
      choices = {
        { text = "And if he says he's sorry?", next = "sorry" },
        { text = "That sounds fair to me. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    sorry = {
      lines = { { id = "s_default", text = "Then I'll only tell one mum. Well, maybe I won't tell any, if he carries Betsy all the way home and says sorry to her as well." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    betsy = {
      lines = { { id = "b_default", text = "She's got yellow wool hair and a blue dress my gran sewed, and one of her eyes is a button because the first one fell off. She doesn't like being run with, it makes her dizzy." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    x_fast = {
      lines = {
        { id = "x_fast_l0", text = "Nobody, I just do it, because I've got three big brothers and they never wait. William thinks he's fast, but he's got to stop for breath at every fountain." },
      },
      choices = {
        { text = "Then you'll catch him soon. Something else.", next = "BACK" },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "Let him? He'd hold her upside down and call her a soldier! Only he did ask nicely, once, before he grabbed." },
      },
      choices = {
        { text = "Sharing would be the kind thing to do.", next = "BACK", reply = "Maybe, if he says sorry first, and properly.", fx = { align = { light = 1 } } },
        { text = "She's yours. Don't let anyone take what's yours.", next = "BACK", reply = "That's right, and I'm going to get her back right now!", fx = { align = { light = -1 } } },
      },
    },
    e3_route = {
      lines = {
        { id = "e3_route_l0", text = "Down past the fountain in the Trade District, then round behind the Gilded Rose, because he thinks I don't know about the alley there. I do know, I just can't fit through the fence as quick as he can." },
      },
      choices = {
        { text = "So go round the other way and wait for him.", next = "e3_route2" },
        { text = "Maybe the guards could cut him off.", next = "BACK" },
      },
    },
    e3_route2 = {
      lines = {
        { id = "e3_route2_l0", text = "Oh! Then he'd come out of the alley and I'd be standing right there, and he'd get such a fright he'd drop Betsy. That's the cleverest thing anyone's said all day, and I've asked a lot of people." },
      },
      choices = {
        { text = "Go on, then, before he changes his route.", next = "BACK" },
      },
    },
    q7_guard = {
      lines = {
        { id = "q7_guard_l0", text = "I asked three of them, and one laughed, one said he was on duty, and one gave me a sweet and told me to run along, which I was doing anyway. Mum says the guards have the Defias to worry about, but I don't see why they can't worry about William for one minute." },
      },
      choices = {
        { text = "The Defias are bigger trouble than William, Donna.", next = "q7_guard2" },
        { text = "A sweet's not much use when you want justice.", next = "BACK" },
      },
    },
    q7_guard2 = {
      lines = {
        { id = "q7_guard2_l0", text = "Probably, but the Defias didn't take my doll, did they? Robbie says when he's a guard he'll lock up anybody who takes things off little girls, and I'm going to make him say it again in front of Mum so he can't wriggle out of it." },
      },
      choices = {
        { text = "Robbie sounds like he'll make a fine guard.", next = "BACK" },
        { text = "I'll keep an eye out for William as I go.", next = "BACK" },
      },
    },
    q7_lost = {
      lines = {
        { id = "q7_lost_l0", text = "Did you get it back? Tell me you did, because if you didn't then I don't want to hear the end of it." },
      },
      choices = {
        { text = "I did. I never stopped looking until it turned up.", next = "q7_lost2", fx = { trait = { brave = 1 } }, reply = "I knew it! That's exactly what I'm doing, so it'll work for me too." },
        { text = "No, but I learned to let it go.", next = "q7_lost2", fx = { trait = { patient = 1 } }, reply = "Well, I'm not letting go of Betsy, so don't even say it." },
        { text = "I took it back while nobody was looking.", next = "q7_lost2", when = { class = "ROGUE" }, fx = { trait = { witty = 1 } }, reply = "Ooh, that's sneaky, and I'm not supposed to like sneaky, but I do." },
      },
    },
    q7_lost2 = {
      lines = {
        { id = "q7_lost2_l0", text = "Mum says the way to keep a thing is never to let it out of your hands, but I only put Betsy down for one second to do up my shoe. Next time I'll tie my shoes before I leave the house, and then nobody will ever get the chance again." },
      },
      choices = {
        { text = "That's a very sensible plan, Donna.", next = "BACK" },
        { text = "Shoes first, then William. Off you go.", next = "BACK" },
      },
    },
  },
  topics = {
    william = { { id = "ydonnastormwind5", text = "He took Betsy. He's horrible, mostly." } },
    betsy = { { id = "ydonnastormwind6", text = "My doll, with a button eye and a blue dress my gran sewed." } },
    background = { { id = "tp_bg", text = "I live in Stormwind, and I know all the short cuts. William knows them too, and that's the trouble." } },
    _none = { { id = "tp_none", text = "I don't know, and I haven't got time! Have you seen William or not?" } },
  },
}

-- Field Marshal Stonebridge: under an arch in the Valley of Heroes, near General Marcus Jonathan.
P:NPC {
  key = "field_marshal_stonebridge", id = TODO_NPC("Field Marshal Stonebridge"), name = "Field Marshal Stonebridge", gender = "female",
  bible = "bibles/missed_a.md", role = "soldier", tier = "service",
  communities = { "stormwind" }, temper = { "stern", "direct" }, values = { "duty", "the kingdom" },
  notices = { "soldier" },
  impression = {
    first = "Field Marshal Stonebridge keeps a post beneath an arch in the Valley of Heroes, a short walk from General Marcus Jonathan, and receives reports from the northern front. She weighs a visitor in one look and wastes no words afterwards.",
    third = "{name} met Field Marshal Stonebridge, who takes reports on the Blackrock front in the Valley of Heroes.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, {class}. Good; I've a dispatch from Redridge I'd sooner discuss with someone I trust." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Make your report brief, {class}; I've no time to spare on you." },
    { id = "g_default", text = "State your business, {class}. I've dispatches waiting, and they rarely carry good news." },
    { id = "g_back", when = { metBefore = true }, text = "You again. If you've something to report, report it." },
  },
  notice = {
    { id = "n_soldier", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You stand like someone who's held a line. Good, because I've little time for those who haven't." },
    { id = "n_veteran", cat = "soldier", when = { minLevel = 50 },
      text = "You've seen hard country, by your gear. Then you know more of what lies north of Redridge than most of the court does." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I am Field Marshal Stonebridge. The General holds the gate and I watch the north, where the Blackrock orcs sit on their mountain and send raiders down into Redridge." },
      },
      again = {
        { id = "h_again", text = "If there's more, {class}, put it plainly; the next rider is due within the hour." },
        { id = "h_again2", text = "The north keeps me busy, so make your question count." },
      },
      choices = {
        { text = "An officer who breaks her word to her men deserves no command.", next = "BACK", reply = "Agreed. My soldiers march into Redridge on my word, and nothing else.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Promise the men relief and send none; they fight harder for hope.", next = "BACK", reply = "They fight harder once, and then they never believe you again, {class}.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "How bad is it in the north?", next = "north" },
        { text = "Why is a field marshal posted at the city gate?", next = "gate" },
        { text = "I've fought the Blackrock orcs myself.", next = "fought", when = { minLevel = 20 } },
        { text = "What happened at Stonewatch Keep?", next = "x_keep" },
        { text = "The nobles should fund the army before their own houses.", next = "x_stance" },
        { text = "Paladin of the Silver Hand, Marshal. Use me where you need me.", next = "x_pal", when = { class = "PALADIN" } },
        { text = "Who carries your dispatches down from Redridge?", next = "e3_riders" },
        { text = "How do you and General Jonathan divide the work?", next = "q7_gen" },
        { text = "You've the look of someone sizing up recruits.", next = "q7_rec" },
        { text = "I'll take no more of your time, Marshal.", next = "END" },
      },
    },
    north = {
      lines = { { id = "n_default", text = "Lakeshire is holding with a garrison half the size it needs, and Stonewatch Keep has already fallen to them. Beyond that lie the Burning Steppes and Blackrock Mountain itself, and nobody I've sent that far has brought back a comforting report.", fx = { learn = { "blackrock" } } } },
      choices = {
        { text = "Surely the crown could spare more troops?", next = "troops" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    troops = {
      lines = { { id = "t_default", text = "Would that I could. The House of Nobles counts every soldier twice before it releases one, and Westfall and Duskwood are asking for the same men. I command what I'm given, and for the rest I rely on volunteers such as yourself." } },
      choices = { { text = "Then you'll have my sword. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    gate = {
      lines = { { id = "g_default2", text = "A report that has passed through three antechambers is no longer a report, only an opinion. The riders come in through this gate, and here I'll hear them before any courtier softens the words." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    fought = {
      lines = { { id = "f_default", text = "Then tell me plainly what you saw, whether they were disciplined or a rabble. I ask every fighter who comes down from Redridge, and most of them tell me the orcs fight like an army with someone clever behind it." } },
      choices = {
        { text = "They were disciplined, and well led.", next = "BACK", reply = "As I feared. Thank you for an honest account, {class}." },
        { text = "Fierce, but no better than raiders.", next = "BACK", reply = "Perhaps where you stood. I hope you're right, and I'll not plan on it." },
      },
    },
    x_keep = {
      lines = {
        { id = "x_keep_l0", text = "The Blackrock came down from the mountains in force and took it while the garrison was half its strength. The survivors fell back to Lakeshire, and now the orcs look down on the town from the walls we built." },
      },
      choices = {
        { text = "Can it be retaken?", next = "x_keep2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_keep2 = {
      lines = {
        { id = "x_keep2_l0", text = "With three companies and good siege engines, in a season. I have neither, so I send what reports I can to Lakeshire and ask adventurers to thin the orcs from the hills." },
      },
      choices = {
        { text = "Who leads the orcs there?", next = "x_keep3" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    x_keep3 = {
      lines = {
        { id = "x_keep3_l0", text = "A warlord named Gath'Ilzogg, and an orc called Tharil'zun who takes his orders and enjoys them. Both have prices on their heads at Lakeshire, and I would pay them myself if the treasury didn't." },
      },
      choices = {
        { text = "Then I'll go and collect. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "That sentiment is welcome in barracks and unwelcome in the House of Nobles. I serve the crown, and I will not speak against its council in a public square." },
      },
      choices = {
        { text = "The nobles are starving the army. Someone must say it.", next = "BACK", reply = "Someone may. Not an officer in uniform, at a city gate.", fx = { align = { order = -1 } } },
        { text = "The council governs. A soldier makes do with what she's given.", next = "BACK", reply = "That is the oath I swore, and I keep it, even when it costs us.", fx = { align = { order = 1 } } },
      },
    },
    x_pal = {
      lines = {
        { id = "x_pal_l0", text = "Then go to Redridge, and go to Lakeshire's church first, because their people need to see the Light standing with them. Morale is worth a company of footmen there." },
      },
      choices = {
        { text = "I'll go. Something else.", next = "BACK" },
      },
    },
    e3_riders = {
      lines = {
        { id = "e3_riders_l0", text = "Couriers from the Lakeshire garrison, riding through Elwynn by the Eastvale road, and fewer of them every month. Two have gone missing near the Three Corners this season, and I would very much like to know whether it was gnolls or something worse." },
      },
      choices = {
        { text = "Gnolls don't take dispatches. Someone wanted to read them.", next = "e3_riders2" },
        { text = "I'll keep my eyes open on that road.", next = "BACK" },
      },
    },
    e3_riders2 = {
      lines = {
        { id = "e3_riders2_l0", text = "That is the thought that keeps me at this post past midnight, {class}. Orcs don't read our cipher, but the Defias have a fondness for knowing where the army is, and they have friends inside these walls." },
      },
      choices = {
        { text = "Then the cipher needs changing, Marshal.", next = "BACK" },
        { text = "Understood. I'll say nothing of it.", next = "BACK" },
      },
    },
    q7_gen = {
      lines = {
        { id = "q7_gen_l0", text = "He has the city's defence and this gate, and I have the reports from beyond it, which suits us both. Marcus has held walls longer than some of my captains have been alive, though he would sooner die than say anything warm about it." },
      },
      choices = {
        { text = "Does he trust your reports?", next = "q7_gen2" },
        { text = "Two soldiers who don't flatter each other. Good.", next = "BACK" },
      },
    },
    q7_gen2 = {
      lines = {
        { id = "q7_gen2_l0", text = "He trusts nothing he hasn't seen, which is why we work well together. I send him a summary at dusk and he sends back the questions I should have asked, and lately they are all about Westfall, where the People's Militia at Sentinel Hill is doing work his own men ought to be doing." },
      },
      choices = {
        { text = "Then someone should send men to Sentinel Hill.", next = "BACK" },
        { text = "I've heard of Gryan Stoutmantle's militia. Tell me something else.", next = "BACK", fx = { learn = { "people_militia" } } },
      },
    },
    q7_rec = {
      lines = {
        { id = "q7_rec_l0", text = "I weigh everyone, {class}; it's a habit of the post. Since you've come to my arch, tell me plainly: why do you fight for Stormwind?" },
      },
      choices = {
        { text = "For the King, wherever he is.", next = "q7_rec2", fx = { trait = { stern = 1 } }, reply = "Many say it, and fewer mean it. You sound as though you do." },
        { text = "For the farmers, not the lords.", next = "q7_rec2", fx = { trait = { kind = 1 } }, reply = "The farmers would thank you, if the lords let them keep enough to buy you a drink." },
        { text = "For the coin, if I'm honest.", next = "q7_rec2", fx = { trait = { greedy = 1 } }, reply = "Coin buys a sword for a season. I've hired worse reasons." },
        { text = "I'm not of Stormwind, but the Alliance needs it standing.", next = "q7_rec2", when = { race = { "Dwarf", "Gnome", "NightElf" } }, reply = "You understand it better than half the House of Nobles does." },
      },
    },
    q7_rec2 = {
      lines = {
        { id = "q7_rec2_l0", text = "Honest answers are the only kind I can use. Whatever brings you, Magistrate Solomon in Lakeshire will take anyone who can hold a line, and Sentinel Hill will feed you if you'll stand a night on its wall." },
      },
      choices = {
        { text = "I'll think on where I'm needed most.", next = "BACK" },
        { text = "Redridge first, then. I've another question.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I earned this rank in the field, and I've no intention of keeping it from behind a desk. That is all you need know of me." } },
    blackrock = { { id = "tp_blackrock", text = "The Blackrock clan never surrendered after the Second War. They hold the Spire, and they are patient." } },
    advice = { { id = "tp_advice_x", text = "Know the ground before the enemy does, and never fight uphill against an orc if you can avoid it." } },
    _none = { { id = "tp_none", text = "That is not my command, and I'll not speculate. Ask at the Keep." } },
  },
}

-- Gil: a boy on a very long walk through Stormwind with his mother Karlee Chaddis and sister Paige.
P:NPC {
  key = "gil_chaddis", id = TODO_NPC("Gil"), name = "Gil", gender = "male",
  bible = "bibles/missed_a.md", role = "child", tier = "service",
  communities = { "stormwind" }, temper = { "impatient", "fanciful" }, values = { "getting there" },
  notices = { "magic" },
  impression = {
    first = "Gil follows his mother and sister across Stormwind, asking whether they have arrived yet at every corner. He believes the rabbit at Ancient Curios used to be a wizard, and he will not be argued out of it.",
    third = "{name} met Gil, a boy on a long walk to the Mage Quarter with his mother and sister.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's you! Are we nearly there? You always know where things are." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. I'm not asking you if we're there yet, because you won't know." },
    { id = "g_default", text = "Are we there yet? Oh, you're not my mum. Do you know if we're there yet?" },
    { id = "g_back", when = { metBefore = true }, text = "It's you! We're still walking, we've been walking forever." },
  },
  notice = {
    { id = "n_mage", cat = "magic", when = { class = "MAGE" },
      text = "Are you a wizard? Be careful with your spells, or you'll end up like Fizzles!" },
    { id = "n_gnome", cat = "magic", when = { race = "Gnome" },
      text = "You're the same size as me! Do your legs get tired on long walks too?" },
  },
  start = "hello",
  nodes = {
    ymum = {
      lines = {
        { id = "ygilchaddis1", text = "She's called Karlee, and she buys powders and herbs for her work. She makes medicines for the neighbours, and they pay her in eggs and bread, and sometimes coppers. She walks really fast because she's always busy." },
        { id = "ygilchaddis2", when = { class = "PRIEST" }, text = "Mum says priests can heal people without powders. Is that true? It would save her a lot of walking." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ybig = {
      lines = {
        { id = "ygilchaddis3", text = "A wizard, so I can turn back into a person if somebody turns me into a rabbit. And I'd turn Paige into a frog, but only for a little while, and only if she was being bossy." },
      },
      choices = {
        { text = "That's a big responsibility, Gil.", next = "yresp" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yresp = {
      lines = {
        { id = "ygilchaddis4", text = "Mum says that too. She says magic isn't for playing, and wizards who play get turned into rabbits. I think magic should be fun, though, or why would anyone learn it?" },
      },
      choices = {
        { text = "Magic needs care and discipline. Your mum is right.", next = "BACK", reply = "Oh. Then I'll be careful. Mostly.", fx = { align = { order = 1 } } },
        { text = "Magic should be a joy. Learn it your way.", next = "BACK", reply = "Yes! I'm going to tell Paige you said so.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I'm Gil, and that's my mum and my sister Paige, and we're going to a shop in the Mage Quarter that's miles and miles away. Mum says it's just round the corner, but she said that three corners ago." },
      },
      again = {
        { id = "h_again", text = "Is it far, what you're going to ask?" },
        { id = "h_again2", text = "You can ask me something while we walk." },
      },
      choices = {
        { text = "Where are you all going?", next = "where" },
        { text = "Who is Fizzles?", next = "fizzles" },
        { text = "Your sister doesn't seem to mind the walk.", next = "paige" },
        { text = "Could a wizard really be turned into a rabbit?", next = "x_rabbit" },
        { text = "You should listen to your mum, Gil.", next = "x_stance" },
        { text = "What's your mum like?", next = "ymum" },
        { text = "What do you want to be when you're big?", next = "ybig" },
        { text = "I could tell you about the Mage Quarter.", next = "BACK", when = { class = "MAGE" }, reply = "Really? Is there a door that goes nowhere? Paige says there isn't, but I heard one." },
        { text = "How many corners have you walked past today, Gil?", next = "e3_count" },
        { text = "What's the best thing you've seen on your walk?", next = "q7_best" },
        { text = "I'm an adventurer, you know.", next = "q7_adv" },
        { text = "Not far now, Gil.", next = "END" },
      },
    },
    where = {
      lines = { { id = "w_default", text = "To Ancient Curios, where Mum buys her powders and things from the lady with the jars. It smells funny in there, but there's a bunny, so I don't mind once we've got there." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    fizzles = {
      lines = { { id = "f_default", text = "He's the bunny at the shop, but he wasn't always a bunny. He was a great wizard, the greatest one, and then a spell went wrong with a big bang, and now he's got ears." } },
      choices = {
        { text = "Who told you that?", next = "fizzles2" },
        { text = "Then he's lucky to have a friend. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    fizzles2 = {
      lines = { { id = "f2_default", text = "Nobody told me, I worked it out, because he looks at the spell books like he's reading them. Paige says rabbits look at everything like that, but she doesn't know about wizards." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    paige = {
      lines = { { id = "p_default", text = "That's because she gets to look in the dress shops on the way, and I don't get anything. When I'm big I'm going to live right next door to wherever I'm going." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    x_rabbit = {
      lines = {
        { id = "x_rabbit_l0", text = "Yes, because I heard a man at the shop say there's a spell that turns people into sheep, and a rabbit's nearly a sheep only smaller. So it's true, and Paige believes me, and Mum just smiles." },
      },
      choices = {
        { text = "You've thought it through. Something else.", next = "BACK" },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "I do listen, only she says we're nearly there every time, and we never are. Is that a fib if a grown-up says it?" },
      },
      choices = {
        { text = "Grown-ups say that to help. It's not a fib.", next = "BACK", reply = "Oh. Then I'll stop asking, nearly.", fx = { align = { honor = -1 } } },
        { text = "A fib's a fib, even from a grown-up.", next = "BACK", reply = "I knew it! Mum, the {class} says you fibbed!", fx = { align = { honor = 1 } } },
      },
    },
    e3_count = {
      lines = {
        { id = "e3_count_l0", text = "Forty-one, because I've been counting, and Paige says it's only twenty but she started late. There was a corner by the canal with a man fishing, and he didn't catch anything the whole time we walked past." },
      },
      choices = {
        { text = "A fisherman who catches nothing is a very patient man.", next = "e3_count2" },
        { text = "Forty-one is a lot of corners.", next = "BACK" },
      },
    },
    e3_count2 = {
      lines = {
        { id = "e3_count2_l0", text = "I don't know his name, but he had a hat with a hook in it, and he said the fish in the canal are all too clever to bite. Mum said he's been saying that for years, so I think the fish must be winning." },
      },
      choices = {
        { text = "They usually are. Keep walking, Gil.", next = "BACK" },
      },
    },
    q7_best = {
      lines = {
        { id = "q7_best_l0", text = "The griffons, because one flew right over the canal and Paige screamed and I didn't, not even a little bit. The dwarf who looks after them said I could pat one when I'm taller, so I've been standing up very straight all day." },
      },
      choices = {
        { text = "Griffons bite, you know.", next = "q7_best2" },
        { text = "Standing straight's a fine start, Gil.", next = "BACK" },
      },
    },
    q7_best2 = {
      lines = {
        { id = "q7_best2_l0", text = "They don't bite friends, the dwarf said, only orcs and people who forget to bring them fish. I'm going to bring a whole fish next time, and Mum says that's lovely but not in my pockets." },
      },
      choices = {
        { text = "Keep the fish out of your pockets, then.", next = "BACK" },
        { text = "Bring two fish, to be safe.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    q7_adv = {
      lines = {
        { id = "q7_adv_l0", text = "A real one? Have you ever fought a dragon, or a kobold, or anything at all with teeth?" },
      },
      choices = {
        { text = "A kobold or two, out by the Elwynn mines.", next = "q7_adv2", reply = "Kobolds! Paige says they smell like old candles, and now I know she was only guessing." },
        { text = "A dragon, once, and I'd rather not again.", next = "q7_adv2", when = { minLevel = 30 }, fx = { trait = { brave = 1 } }, reply = "A dragon! Mum, did you hear? This one fought a dragon and didn't even die!" },
        { text = "Mostly I fight sore feet, Gil, same as you.", next = "q7_adv2", fx = { trait = { witty = 1 } }, reply = "You're a very brave adventurer, because my feet are the worst." },
      },
    },
    q7_adv2 = {
      lines = {
        { id = "q7_adv2_l0", text = "Paige says adventurers are just people who haven't got proper jobs, but I think she's jealous. I'm going to tell everyone at home I met one, and I'll make your sword bigger when I tell it." },
      },
      choices = {
        { text = "Make it twice as big, then.", next = "BACK" },
        { text = "Your sister may be half right, you know.", next = "BACK" },
      },
    },
  },
  topics = {
    fizzles = { { id = "ygilchaddis5", text = "A rabbit, but really a wizard. I worked it out myself." } },
    paige = { { id = "ygilchaddis6", text = "My sister. She likes the dress shops, and she's bossy." } },
    background = { { id = "tp_bg", text = "I'm Gil, and I live in Stormwind, a long way from everything. That's my mum, Karlee, and she walks really fast." } },
    _none = { { id = "tp_none", text = "I don't know. Is it on the way to the Mage Quarter?" } },
  },
}

-- Janey Anship: a young mage who sits with Lisan Pierce and Suzanne at the foot of the Wizard's Sanctum.
P:NPC {
  key = "janey_anship", id = TODO_NPC("Janey Anship"), name = "Janey Anship", gender = "female",
  bible = "bibles/missed_a.md", role = "citizen", tier = "service",
  communities = { "stormwind" }, temper = { "bright", "ambitious" }, values = { "magic", "friends" },
  notices = { "magic" },
  impression = {
    first = "Janey Anship sits on the grass below the Wizard's Sanctum with her friends Lisan and Suzanne, arguing over a spell the three of them mean to invent. None of them agrees yet on what it should do.",
    third = "{name} met Janey Anship, a young mage who studies with her friends below the Wizard's Sanctum.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you again! Come and take my side, because I've decided it's a spell today." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's you. We're quite busy arguing, actually, so perhaps another time." },
    { id = "g_default", text = "Oh, hello! You haven't come to tell us to keep our voices down, have you?" },
    { id = "g_back", when = { metBefore = true }, text = "Hello again! We're no nearer to agreeing, if that's what you've come to ask." },
  },
  notice = {
    { id = "n_mage", cat = "magic", when = { class = "MAGE" },
      text = "You're a mage, a proper one who's been out in the world! Settle something for us, would you, because Lisan won't listen to me." },
    { id = "n_lock", cat = "magic", when = { class = "WARLOCK" },
      text = "Is that what I think it is, at your side? Suzanne, don't stare. We aren't supposed to ask about that sort of magic, though I'd dearly like to." },
  },
  start = "hello",
  nodes = {
    jn_home = {
      lines = {
        { id = "jnh_default", narr = "She pulls up a blade of grass and winds it round her finger.", text = "My mother keeps a candle shop in the Trade District, and she's terribly proud, though she tells everyone I'm training to be a court mage, which I'm not. My father would rather I'd stayed home and learned the wicks, because he says a candle never set fire to anyone's eyebrows. That isn't even true, since he's singed his own twice." },
      },
      choices = {
        { text = "Court mage? Is that what your mother calls it?", next = "jn_ho_court" },
        { text = "Do you ever help in the shop?", next = "jn_ho_shop" },
        { text = "Your parents' wishes should count for something.", next = "jn_ho_duty", fx = { align = { order = 1 } } },
        { text = "Your gift is yours. Follow it wherever it leads.", next = "jn_ho_free", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    jn_ho_court = {
      lines = { { id = "jnhc_default", text = "Oh, Mother. It sounds grand at the market, and the woman in the next street has a son in the city guard, and Mother can't bear to be outdone. I've told her that court mages mostly copy out letters for nobles, but she only ever hears the word court." } },
      choices = {
        { text = "Copying letters for nobles sounds dull.", next = "BACK", reply = "It's dreadfully dull, and I'd still say yes if they asked, which is the worst part.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    jn_ho_shop = {
      lines = { { id = "jnhs_default", text = "Every year before the Feast of Winter Veil, when the whole city wants candles at once. Last winter I lit the wicks with a spell and did forty at a stroke, and then the forty-first turned out to be the curtain." } },
      choices = {
        { text = "Was anyone hurt?", next = "BACK", reply = "Only the curtain, and my pride, and a little of Father's moustache.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    jn_ho_duty = {
      lines = { { id = "jnhd_default", text = "Father says that, almost word for word, and I do listen to him, truly. I send home a little of my stipend every month and I still help with the Winter Veil candles, and I hope that counts for something." } },
      choices = {
        { text = "It counts for a great deal.", next = "BACK", reply = "Thank you. I'll tell him a stranger said so, and he'll pretend not to be pleased." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    jn_ho_free = {
      lines = { { id = "jnhf_default", text = "Oh, I like you. Most people only say that quietly, in case somebody's mother hears. I'm going to be the first in our family to make something nobody's made before, and then they'll have to put it in the shop window." } },
      choices = {
        { text = "I'd buy a candle from that window.", next = "BACK", reply = "The first one's yours for free, then, and I'll light it myself, very carefully.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I'm Janey, and these are Lisan Pierce and Suzanne, and we're going to make something no one at the Sanctum has made before. We haven't settled whether it's a spell or a potion, which is rather holding things up." },
      },
      again = {
        { id = "h_again", text = "Mercy, a quiet minute. I'm glad of the rest from arguing." },
        { id = "h_again2", text = "Something else? Ask." },
      },
      choices = {
        { text = "What do you want it to do?", next = "what" },
        { text = "Does your family mind you studying magic?", next = "jn_home" },
        { text = "Do your teachers know about this?", next = "teachers" },
        { text = "I'd start with something small that works.", next = "advice", when = { class = { "MAGE", "WARLOCK", "PRIEST", "DRUID", "SHAMAN" } } },
        { text = "What would you name the spell?", next = "x_name" },
        { text = "Some magic shouldn't be invented at all.", next = "x_stance" },
        { text = "I'm a mage. Want some advice from outside the Sanctum?", next = "x_mage", when = { class = "MAGE" } },
        { text = "Have you looked for this spell in the Sanctum's library?", next = "e3_library" },
        { text = "Good luck with it, Janey.", next = "END" },
      },
    },
    what = {
      lines = { { id = "w_default", text = "I say it should let you breathe under water, because think of the canals and the harbor and everything nobody's looked at down there. Lisan wants it to make a person taller, and Suzanne wants whatever we'll get into the least trouble for." } },
      choices = {
        { text = "Alchemists already brew a water-breathing draught.", next = "known", when = { profession = "Alchemy" } },
        { text = "Lisan wants to be taller? Whatever for?", next = "taller" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    known = {
      lines = { { id = "k_default", text = "They do? Oh, bother, somebody's always got there first. Still, if we knew how theirs was made, we might make one that lasts longer, and that would still count as new." } },
      choices = { { text = "That's how most discoveries go. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    taller = {
      lines = { { id = "t_default", text = "She says it's for reaching the high shelves in the library. I think it's because a certain apprentice in the upper tower is very tall, but you didn't hear that from me." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    teachers = {
      lines = { { id = "te_default", text = "They know we sit here and talk, and they think that's all it is. We walk the canals and the Trade District when we need to think, and nobody has asked us yet what we're thinking about." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    advice = {
      lines = { { id = "a_default", text = "Suzanne says the same, and she'll be unbearable now that someone who's actually cast in the field agrees with her. You're probably both right, though I did so want it to be grand." } },
      choices = { { text = "Grand can come second. Something else.", next = "BACK" } },
    },
    x_name = {
      lines = {
        { id = "x_name_l0", text = "Anship's Aquatic Something, because I thought of it first, only Lisan says she thought of it first and Suzanne says names come last. We spent a whole afternoon on the name and nothing else." },
      },
      choices = {
        { text = "Who did think of it first?", next = "x_name2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    x_name2 = {
      lines = {
        { id = "x_name2_l0", text = "Suzanne, actually, but she doesn't want her name on it, which makes it worse somehow. She says she'd rather people used it than knew who made it." },
      },
      choices = {
        { text = "That's generous of her.", next = "x_name3" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    x_name3 = {
      lines = {
        { id = "x_name3_l0", text = "Too generous, and I'm going to put her name on it anyway, in big letters, and she'll have to live with it. Don't tell her." },
      },
      choices = {
        { text = "Your secret's safe. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "Our teachers say that about all sorts of things, and then they go and invent them anyway. Dalaran taught a whole generation that caution is how you keep your eyebrows." },
      },
      choices = {
        { text = "Curiosity is how magic moves forward. Keep at it.", next = "BACK", reply = "Tell Lisan that! I keep saying it and she won't listen.", fx = { align = { order = -1 } } },
        { text = "Listen to your teachers. Rules exist for good reasons.", next = "BACK", reply = "Lisan would like you, and I'll grant she's usually right.", fx = { align = { order = 1 } } },
      },
    },
    x_mage = {
      lines = {
        { id = "x_mage_l0", text = "Yes, please, but say it to all three of us, or they'll say I made it up. Is it about water? It had better be about water." },
      },
      choices = {
        { text = "Start with frost. Ice is water you can hold. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    e3_library = {
      lines = {
        { id = "e3_library_l0", text = "Twice, but the books on water are all on the top shelf, which is why Lisan wanted the taller spell in the first place. What I did find was a very old treatise from Dalaran about breathing in fog, and it was mostly diagrams of frogs." },
        { id = "e3_library_l1", when = { class = "MAGE" }, text = "You'd know the place better than us, I expect, being properly trained. Is there a section on water we haven't been told about, or is it all frogs?" },
      },
      choices = {
        { text = "Frogs breathe through their skin. Perhaps that's the point.", next = "e3_library2" },
        { text = "The magi keep the good books under lock, I'd guess.", next = "BACK" },
      },
    },
    e3_library2 = {
      lines = {
        { id = "e3_library2_l0", text = "Oh! Through the skin, so it isn't about the lungs at all. Suzanne is going to be insufferable, because she said almost exactly that last week and I told her it was silly." },
      },
      choices = {
        { text = "Tell her she was right. Something else.", next = "BACK" },
        { text = "Then don't tell her where you heard it.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I'm a student at the Sanctum, in my third year. I'm quite good at frost and quite bad at being patient." } },
    _none = { { id = "tp_none", text = "I don't know, but I could look it up. Well, I could ask Suzanne to look it up, since she's the one who likes the library." } },
  },
}
