-- Menethil Harbor and the Wetlands roads, the folk a roster scan found missing (part 2): the Deepwater
-- Tavern's regulars, the Halloran children, the keep's hands, and the road east. Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.wetlands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Jesse Halloran: the tanner's son, who climbs the wind tower.
P:NPC {
  key = "wl_jesse_halloran", id = TODO_NPC("Jesse Halloran"), name = "Jesse Halloran", gender = "male",
  bible = "bibles/missed.md", role = "child", tier = "service",
  communities = { "menethil" }, temper = { "bold", "cheerful" }, values = { "brave" },
  notices = { "class" },
  impression = {
    first = "Jesse Halloran is the tanner's boy, and he was looking up at the wind tower in a way his mother would not have liked. He plays hide and seek with his sister Regina, and he says he always wins.",
    third = "{name} met Jesse Halloran, the tanner's son, who climbs things in Menethil Harbor.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hello again! You kept my secret, so I'll tell you a new hiding spot, but only if you promise not to climb it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Go away, or Regina will find me because of you." },
    { id = "g_default", text = "Shh, I'm hiding! Well, I'm about to be hiding, so don't tell Regina which way I went." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again! You didn't tell my mum about the tower, did you?" },
  },
  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You look like you're good at hiding. I bet you could get to the very top of the tower and nobody would ever see you." },
  },
  start = "hello",
  nodes = {
    x6_tannery = {
      lines = {
        { id = "x6_tannery_l0", text = "Sometimes, when I'm caught, and I have to stir the salt vats with a big paddle that's taller than me. It smells awful, worse than a croc's breath, and Dad laughs and says I'll get used to it, but I never do." },
      },
      choices = {
        { text = "You'll make a fine tanner someday.", next = "BACK", reply = "Maybe, but I'd rather be a sailor and smell of rope and tar, like proper sailors." },
        { text = "Is that why you hide in the tower?", next = "x6_tannery2" },
      },
    },
    x6_tannery2 = {
      lines = {
        { id = "x6_tannery2_l0", text = "Maybe a bit! Up the tower it smells of sea and nothing else. Dad says the smell is how you know the leather's good, but I'd rather be a sailor and smell of rope and tar, like proper sailors." },
      },
      choices = {
        { text = "Rope and tar is a fine smell.", next = "BACK" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    x6_climb = {
      lines = {
        { id = "x6_climb_l0", text = "No you couldn't! The third rung's loose and the fifth one's slippery and there's a bit near the top where you have to lean right out. Can you really climb things, or are you just saying it?" },
      },
      choices = {
        { text = "I climbed cliffs to get here.", next = "x6_climb2", fx = { trait = { brave = 1 } } },
        { text = "Honestly, I'd rather keep my feet on the ground.", next = "x6_climb3", fx = { trait = { honest = 1 } } },
      },
    },
    x6_climb2 = {
      lines = {
        { id = "x6_climb2_l0", text = "Cliffs! That's even better than towers. Don't tell Mum I said that, though, or Regina, because she'll tell Mum anyway, she always does." },
      },
      choices = {
        { text = "I won't tell. Mind the loose rung.", next = "BACK" },
      },
    },
    x6_climb3 = {
      lines = {
        { id = "x6_climb3_l0", text = "That's allowed, for grown-ups. You're grown, so you can be sensible and nobody calls you a scaredy for it. I'll climb it for you, and you can watch." },
      },
      choices = {
        { text = "No, thank you, Jesse. Stay on the ground.", next = "BACK", reply = "Aw. You sound just like Mum." },
      },
    },
    w8_hid = {
      lines = { { id = "w8_hid_a", text = "Gimlok, because he's so small he can fit behind the flour sacks in his dad's shop, but he always sneezes. And the cat at the Deepwater Tavern, which hides in the rafters and drops on people, and I'm going to learn how it does that." } },
      choices = {
        { text = "Please don't drop on people from the rafters.", next = "w8_hid2" },
        { text = "A cat's a good teacher for hiding.", next = "w8_hid2" },
        { text = "Let me ask you about something else, Jesse.", next = "BACK" },
      },
    },
    w8_hid2 = {
      lines = { { id = "w8_hid2_a", text = "Only on Regina, and only a little, because she squeals and it's funny. Don't tell Mum I said rafters, though, because then she'll start looking up as well as everywhere else, and I'll have nowhere left." } },
      choices = {
        { text = "Your secret's safe with me.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "I'm Jesse, and my dad's the tanner, and I've got the best hiding spot in the whole harbor. It's up the wind tower, and Regina can't find me there because she's too scared to climb it." } },
      again = {
        { id = "h_again", text = "Hurry, she's nearly done counting!" },
        { id = "h_again2", text = "Quick, before my mam looks out!" },
      },
      choices = {
        { text = "Doesn't your mother mind you climbing?", next = "mum" },
        { text = "Isn't it frightening up there?", next = "scared" },
        { text = "What will you be when you're grown?", next = "grown" },
        { text = "What's the best thing you've seen from up there?", next = "ybest" },
        { text = "Do you and Regina ever get along?", next = "yregina" },
        { text = "What do you think of the dwarves here?", next = "ydwarves" },
        { text = "Who else in the harbor is good at hiding?", next = "w8_hid" },
        { text = "Do you ever help your dad at the tannery?", next = "x6_tannery" },
        { text = "I could climb that wind tower easily.", next = "x6_climb" },
        { text = "Good luck hiding, Jesse.", next = "END" },
      },
    },
    mum = {
      lines = { { id = "m_default", text = "She minds a lot, and she says it isn't safe, but she only knows when Regina tells on me. I told Regina she'd better not tattle, and she tattled anyway." } },
      choices = {
        { text = "Your mother might be right about the tower.", next = "right" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    right = {
      lines = { { id = "r_default", text = "Grown-ups always say that. I only slipped the one time, and I landed fine, and my knee stopped bleeding before supper." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    scared = {
      lines = { { id = "s_default", text = "No! Well, a bit when the wind blows and the whole thing wobbles, but you can see the ships from up there, all the way out past the lighthouse." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    grown = {
      lines = { { id = "g_default2", text = "A sailor, up in the crow's nest, because that's the highest place there is. Dad wants me to be a tanner like him, but tanning smells awful and you never get to climb anything." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
  
    ybest = {
      lines = {
        { id = "yjesseh_ybest_d", text = "A great big ship with black sails, far out past the lighthouse, going north. Dad said it was a pirate, or maybe a ghost ship. Nobody else saw it, and Regina says I made it up." },
      },
      choices = {
        { text = "Did you make it up?", next = "ymade" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ymade = {
      lines = {
        { id = "yjesseh_ymade_d", text = "No! Well, maybe it wasn't black. But it was big, and it was real. Dad says a sailor must always tell the truth about what he sees, even if nobody believes him. Mum says a sailor must never climb a wobbly tower." },
      },
      choices = {
        { text = "Tell the truth about what you saw, always.", next = "BACK", reply = "I will! And when I'm a sailor, I'll find that ship and prove it.", fx = { align = { honor = 1 } } },
        { text = "Your mum's right. Stay off the tower.", next = "BACK", reply = "Aw. Maybe. But I'll still look at the ships from the docks, at least.", fx = { align = { honor = -1 } } },
      },
    },
    yregina = {
      lines = {
        { id = "yjesseh_yregina_d", text = "Sometimes, when she's not tattling. She brings me bread when I'm in trouble and can't come to supper. Don't tell her I said that, she'll be insufferable." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ydwarves = {
      lines = {
        { id = "yjesseh_ydwarves_d", text = "Gimlok's my best friend, even though he's small. And the mountaineers let me hold a rifle once, unloaded. Dwarves are fun, except they never climb anything." },
        { id = "yjesseh_ydwarves_v0", when = { race = "Dwarf" }, text = "Gimlok's my best friend, and the mountaineers let me hold a rifle once! You're a dwarf, so maybe you can tell me why dwarves never climb anything." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    wind_tower = { { id = "yjesseh_tp_wind_tower", text = "The wind tower is the best hiding spot in the harbor. Don't tell Regina." } },
    ships = { { id = "yjesseh_tp_ships", text = "I'll sail on the Maiden's Virtue one day, all the way to Theramore and back." } },

    background = { { id = "tp_bg", text = "I'm Jesse Halloran. My dad makes leather and my sister tells on me." } },
    _none = { { id = "tp_none", text = "I don't know about that. Ask my dad, he's over by the smelly barrels." } },
  },
}

-- Regina Halloran: the tanner's daughter, who tells on her brother.
P:NPC {
  key = "wl_regina_halloran", id = TODO_NPC("Regina Halloran"), name = "Regina Halloran", gender = "female",
  bible = "bibles/missed.md", role = "child", tier = "service",
  communities = { "menethil" }, temper = { "prim", "earnest" }, values = { "honest", "family" },
  notices = { "class" },
  impression = {
    first = "Regina Halloran is the tanner's daughter, and she was hunting for her brother Jesse with the grim patience of someone who knows exactly where he is. She believes firmly in rules, especially the ones Jesse breaks.",
    third = "{name} met Regina Halloran, the tanner's daughter in Menethil Harbor.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hello again! You're the only grown-up who's ever helped me look, so you can help again if you like." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. I don't need your help finding him, thank you very much." },
    { id = "g_default", text = "Excuse me, have you seen my brother? He's supposed to be hiding, but he's not supposed to be hiding up high." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again. He's gone up the tower again, I just know it." },
  },
  notice = {
    { id = "n_guard", cat = "class", when = { class = { "PALADIN", "WARRIOR" } },
      text = "You look like a guard. Could you tell Jesse the tower's against the rules? He doesn't listen to me." },
  },
  start = "hello",
  nodes = {
    x6_where = {
      lines = {
        { id = "x6_where_l0", text = "Of course he is, he's always there. I'm counting to five hundred first, so he thinks I've looked everywhere else, and then I'm going to stand at the bottom and say his name in Mum's voice, and he'll come down so fast he'll forget the loose rung." },
      },
      choices = {
        { text = "That's devious, Regina.", next = "x6_where2" },
        { text = "Five hundred is a lot of counting.", next = "x6_where2" },
      },
    },
    x6_where2 = {
      lines = {
        { id = "x6_where2_l0", text = "It's not devious, it's a plan, and plans are sensible. Brother Glorin says the Light likes people who think before they act, and I think a lot, so the Light must like me very much." },
      },
      choices = {
        { text = "I'm sure it does. Something else?", next = "BACK" },
        { text = "Go easy on him on the rungs.", next = "BACK", reply = "I always do. I'm not cruel, I'm just right." },
      },
    },
    x6_rules = {
      narr = "She looks you up and down very seriously, the way her mother does at the market.",
      lines = {
        { id = "x6_rules_l0", text = "I don't know yet. Do you?" },
      },
      choices = {
        { text = "Always. Rules keep people safe.", next = "x6_rules2", fx = { trait = { honest = 1 } } },
        { text = "Not always. Sometimes rules are wrong.", next = "x6_rules3", fx = { trait = { independent = 1 } } },
      },
    },
    x6_rules2 = {
      lines = {
        { id = "x6_rules2_l0", text = "Good! Then you can tell Jesse that, because he won't listen to me, but he might listen to a grown-up with a sword. Tell him in a scary voice, please." },
      },
      choices = {
        { text = "I'll try my scary voice.", next = "BACK" },
      },
    },
    x6_rules3 = {
      lines = {
        { id = "x6_rules3_l0", text = "Maybe so. I'll think about it, though, because Brother Glorin said once that rules are for helping people, so a rule that hurts people might be a bad one." },
      },
      choices = {
        { text = "That's wise, for anyone your age or mine.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    w8_frd = {
      lines = { { id = "w8_frd_a", text = "Brother Glorin at the chapel, because he lets me help light the candles and he never says I'm too little. He says even a small light counts for a great deal in a dark place, and I think he means me." } },
      choices = {
        { text = "He's right. You do count for a lot.", next = "w8_frd2" },
        { text = "A priest is an odd best friend for a girl.", next = "w8_frd2" },
        { text = "I'd like to talk about something else, Regina.", next = "BACK" },
      },
    },
    w8_frd2 = {
      lines = { { id = "w8_frd2_a", text = "It's not odd, it's sensible, and that's what I am. Jesse's friends are all boys who climb things, and mine are people who know where the bandages are, so we both have the right sort, really." } },
      choices = {
        { text = "That does sound sensible.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "I'm Regina Halloran, and I'm playing hide and seek with Jesse, except he cheats. Mum said not to climb the wind tower any more, and he climbs it every single time." } },
      again = {
        { id = "h_again", text = "Yes? I'm still looking for him." },
        { id = "h_again2", text = "Quickly, or Jesse will have moved again." },
      },
      choices = {
        { text = "Are you going to tell your mother?", next = "tell" },
        { text = "Won't you climb up after him?", next = "climb" },
        { text = "Do you like living in the harbor?", next = "harbor" },
        { text = "What do you want to be when you're grown?", next = "ygrown" },
        { text = "Do you ever break the rules?", next = "ybreak" },
        { text = "What's it like being the tanner's daughter?", next = "ytanner" },
        { text = "Who's your best friend in Menethil?", next = "w8_frd" },
        { text = "Is Jesse really up the wind tower right now?", next = "x6_where" },
        { text = "Do you think I follow the rules?", next = "x6_rules" },
        { text = "I hope you find him, Regina.", next = "END" },
      },
    },
    tell = {
      lines = { { id = "t_default", text = "I have to, because it's the truth and because he might fall. He calls it tattling, but it isn't tattling if it's dangerous, and Mum says so too." } },
      choices = {
        { text = "He won't thank you for it.", next = "thank" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    thank = {
      lines = { { id = "th_default", text = "He never does. But he fell off it once and went all quiet and white, and I didn't like that at all, so I'd rather he was cross with me." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    climb = {
      lines = { { id = "c_default", text = "It wobbles! And it's not allowed. I'm not scared, I'm just sensible, and that's a different thing." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    harbor = {
      lines = { { id = "ha_default", text = "I like the ships, and I like Gimlok from the shop even though he's very small and smells of crabs. I don't like the tannery smell, but Dad says it's the smell of supper being paid for." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  
    ygrown = {
      lines = {
        { id = "yregina_ygrown_d", text = "A priest at the chapel, maybe, or a healer at the keep. Somebody who knows how to fix people when they fall off towers. Jesse says that's boring. I say it's useful." },
        { id = "yregina_ygrown_v0", when = { class = "PRIEST" }, text = "You're a priest, like me! Somebody who knows how to fix people when they fall off things. Jesse says it's boring. Do you think it's boring?" },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ybreak = {
      lines = {
        { id = "yregina_ybreak_d", text = "Once. I took a honey cake from the inn without asking, because Jesse dared me. I felt so bad that I went back the next day and paid with my own copper. Innkeeper Helbrek laughed and gave me another one." },
      },
      choices = {
        { text = "Was that the right thing to do?", next = "yright" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    yright = {
      lines = {
        { id = "yregina_yright_d", text = "Yes. Jesse says I was silly, because nobody saw. But I saw, and that's the same thing, isn't it? Mum says rules are for keeping people safe. Jesse says rules are for being broken." },
      },
      choices = {
        { text = "Rules matter, even when nobody's watching.", next = "BACK", reply = "Yes! I'll tell Jesse a grown-up agreed with me.", fx = { align = { order = 1 } } },
        { text = "Sometimes rules are meant to be broken.", next = "BACK", reply = "Don't tell Jesse you said that. He'll never stop climbing.", fx = { align = { order = -1 } } },
      },
    },
    ytanner = {
      lines = {
        { id = "yregina_ytanner_d", text = "Smelly. Everything smells of hides, even my bread. But Dad makes the best leather in Menethil, and he says I have good hands for the work. I don't want to be a tanner, though." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    jesse = { { id = "yregina_tp_jesse", text = "Jesse's up the wind tower again, I just know it." } },
    gimlok = { { id = "yregina_tp_gimlok", text = "Gimlok's small and smells of crabs, but he's nice. Don't tell him I said so." } },

    background = { { id = "tp_bg", text = "I'm Regina. My dad is James Halloran the tanner, and my mum is Andrea." } },
    _none = { { id = "tp_none", text = "I don't know. You should ask a grown-up, that's what I'd do." } },
  },
}

-- Thomas Booker: a labourer about Menethil Keep.
P:NPC {
  key = "wl_thomas_booker", id = TODO_NPC("Thomas Booker"), name = "Thomas Booker", gender = "male",
  bible = "bibles/missed.md", role = "worker", tier = "service",
  communities = { "menethil" }, temper = { "cheerful", "cheeky" }, values = { "hardworking" },
  notices = { "class", "race" },
  impression = {
    first = "Thomas Booker hauls and digs and carries for Menethil Keep, and he does it with a grin and a running commentary. He has a friendly feud going with the dwarf Tarrel Rockweaver that seems to involve a good deal of thrown dirt.",
    third = "{name} met Thomas Booker, a labourer at Menethil Keep.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hello again! I'd shake your hand, but mine's covered in muck, so we'll call it shaken and leave it there." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, you. Mind your step, and mind my shovel, and we'll get along well enough." },
    { id = "g_default", text = "Morning! Mind where you step, because I've only just shovelled that and I'd hate to do it twice." },
    { id = "g_back", when = { metBefore = true }, text = "Back at the docks! Come to lend a hand, or only to watch a man work?" },
  },
  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "You're not a friend of Tarrel Rockweaver's, are you? Only if you are, I never threw anything, and it was an accident." },
    { id = "n_strong", cat = "class", when = { class = "WARRIOR" },
      text = "Now there's a pair of shoulders! You could carry a crate under each arm, and I've got the crates if you're bored." },
  },
  start = "hello",
  nodes = {
    x6_complain = {
      lines = {
        { id = "x6_complain_l0", text = "Mud, mostly, and then me for not moving the mud fast enough. Captain Stoutfist walks the wall every morning and finds a new crack, and by noon I'm down at the bottom with a barrow and a pick and a fine view of the dwarves pointing at me." },
      },
      choices = {
        { text = "Is Stoutfist hard to work for?", next = "x6_complain2" },
        { text = "Someone has to fix the cracks.", next = "BACK", reply = "Someone does, and in this damp it's me, every week of the year." },
      },
    },
    x6_complain2 = {
      lines = {
        { id = "x6_complain2_l0", text = "Hard but fair, and he pays on the day, which is more than I can say for some in Stormwind. He knows every stone in that wall, and he knows I do too, so we argue about them like old friends." },
      },
      choices = {
        { text = "A fair captain is worth the mud.", next = "BACK" },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    x6_deepwater = {
      lines = {
        { id = "x6_deepwater_l0", text = "Warm and loud, and the floor slopes a little more every year, so the dice all roll toward the hearth. Helbrek puts Stuart Fleming's fish in a stew that'll put hair on your chest, and he keeps a corner bed for me at half price because I fixed his cellar steps." },
      },
      choices = {
        { text = "Is the stew any good?", next = "x6_deepwater2" },
        { text = "Dice in the hearth, stew on the fire. Is the stew any good?", next = "x6_deepwater2", fx = { trait = { witty = 1 } } },
      },
    },
    x6_deepwater2 = {
      lines = {
        { id = "x6_deepwater2_l0", text = "It's hot, and in Menethil that's better than good. Murphy West claims it's the same stew Helbrek's been adding to for three years without once emptying the pot, and I've decided I don't want to know if he's right." },
      },
      choices = {
        { text = "Better not ask, then.", next = "BACK" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    w8_hv = {
      lines = { { id = "w8_hv_a", text = "A cannon, off a ship that ran aground below the keep, and it took me, two dwarves and a very unhappy mule a whole afternoon. The dwarves argued about the angle the entire time, and the mule and I just got on with it." } },
      choices = {
        { text = "Where did the cannon end up?", next = "w8_hv2" },
        { text = "Sounds like the mule did most of the work.", next = "BACK", reply = "The mule did the pulling, but I did the swearing, and that's the harder job." },
        { text = "A dwarf's angle is always the right one.", next = "w8_hv2_g", when = { race = "Dwarf" } },
        { text = "Let's speak of something else, Thomas.", next = "BACK" },
      },
    },
    w8_hv2 = {
      lines = {
        { id = "w8_hv2_a", text = "On the keep wall, pointing at the bay, and it's never once been fired, because nobody's sure it won't blow up. Captain Stoutfist calls it a deterrent, and I call it the heaviest thing I ever carried for nothing." },
      },
      choices = {
        { text = "A deterrent's still useful.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w8_hv2_g = {
      lines = {
        { id = "w8_hv2_dw", when = { race = "Dwarf" }, text = "That's what they said too, both of them, about two different angles! It's on the keep wall now and it's never been fired, so we'll never know which of them was right, and that suits me fine." },
      },
      choices = {
        { text = "A deterrent's still useful.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "Thomas Booker, and I'm the fellow who does the lifting around here. If it's heavy and it needs to be somewhere else, the keep sends for me, and then complains about how long it took." } },
      again = {
        { id = "h_again", text = "I can talk and shovel, so ask." },
        { id = "h_again2", text = "I'm due a rest anyway, so talk." },
      },
      choices = {
        { text = "What keeps you so busy?", next = "busy" },
        { text = "What's this about Tarrel Rockweaver?", next = "tarrel" },
        { text = "You seem cheerful for a man with a shovel.", next = "cheer" },
        { text = "How did you end up in Menethil?", next = "yhow" },
        { text = "Who's Murphy West?", next = "ymurphy" },
        { text = "What happens if the wall gives?", next = "ywall" },
        { text = "What's the heaviest thing you've ever shifted?", next = "w8_hv" },
        { text = "What does the keep complain about most?", next = "x6_complain" },
        { text = "What's life like at the Deepwater Tavern?", next = "x6_deepwater" },
        { text = "I'll let you work.", next = "END" },
      },
    },
    busy = {
      lines = { { id = "b_default", text = "Everything in this town sinks, that's what. The ground's half water, so the road wants filling, the wall wants shoring and the ditch wants digging out again, and by the time I've done all three the first one's gone soft." } },
      choices = {
        { text = "Sounds like work that never ends.", next = "ends" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ends = {
      lines = { { id = "e_default", text = "It doesn't, and I'll never want for work as long as it rains. Murphy West in the cellar thinks he's the clever one for staying dry, but nobody ever paid a man extra for sitting on a barrel." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    tarrel = {
      lines = { { id = "t_default", text = "He told me I dig like a human, and he meant it as an insult. So now and then a bit of dirt goes his way off the end of my shovel, and he pretends not to notice, and we both enjoy ourselves." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    cheer = {
      lines = { { id = "c_default", text = "Why wouldn't I be? I've steady pay, a dry bed at the Deepwater, and a wall between me and the orcs that I helped shore up myself. Plenty in the north can't say as much." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
  
    yhow = {
      lines = {
        { id = "ythomas_yhow_d", text = "Came up from Stormwind as a lad, looking for work after the Second War. Menethil needed strong backs and didn't ask questions, and I've been shoveling ever since. My mother thinks I'm a sergeant. I've never told her otherwise." },
      },
      choices = {
        { text = "Why not tell her?", next = "ytell" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ytell = {
      lines = {
        { id = "ythomas_ytell_d", text = "In a way I do guard the harbour, don't I? She tells her neighbours her boy does, and she's proud, and it costs me nothing. Some would say a lie to your mother is still a lie. Others say kindness has room for a few." },
      },
      choices = {
        { text = "Tell her the truth. She'd be proud anyway.", next = "BACK", reply = "Maybe. I'll write her this winter, and see what comes out.", fx = { align = { honor = 1 } } },
        { text = "Let her be proud. It harms no one.", next = "BACK", reply = "That's my thinking. A shovel holds up a wall as well as a sword.", fx = { align = { honor = -1 } } },
      },
    },
    ymurphy = {
      lines = {
        { id = "ythomas_ymurphy_d", text = "Murphy West keeps the cellar stores dry and talks about it like he's a general. He and Tarrel and I play cards on Fridays. Murphy cheats, Tarrel complains, and I win anyway." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ywall = {
      lines = {
        { id = "ythomas_ywall_d", text = "Then the marsh comes in, and the orcs come after it. I shore that wall up every spring and every autumn, and I check it every night before bed. It hasn't given yet." },
        { id = "ythomas_ywall_v0", when = { race = "Dwarf" }, text = "Then the marsh comes in and the orcs after. Your Tarrel says a dwarf would've built it right the first time. He's probably right, but don't tell him." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    tarrel = { { id = "ythomas_tp_tarrel", text = "Tarrel Rockweaver says I dig like a human. I say he digs like a dwarf who's never seen a bog." } },
    deepwater = { { id = "ythomas_tp_deepwater", text = "The Deepwater Tavern's warm, dry, and Helbrek pours a fair pint." } },

    background = { { id = "tp_bg", text = "I labour for the keep. I dig, I haul, and I get blamed when it rains." } },
    _none = { { id = "tp_none", text = "No idea, friend. I only know what's at the end of a shovel." } },
  },
}

-- Mountaineer Thar: guards the tunnel road at Dun Algaz, between the Wetlands and Loch Modan.
P:NPC {
  key = "wl_mountaineer_thar", id = TODO_NPC("Mountaineer Thar"), name = "Mountaineer Thar", gender = "male",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "wetlands" }, temper = { "brisk", "watchful" }, values = { "dutiful" },
  notices = { "race", "soldier" },
  impression = {
    first = "Mountaineer Thar stands guard where the Dun Algaz road climbs out of the Wetlands toward Loch Modan. He looks every traveller over once, quickly, and then goes back to watching the hills.",
    third = "{name} met Mountaineer Thar, who guards the road at Dun Algaz.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye again, an' welcome. Ye've walked this pass often enough by now that I'll no' even ask ye tae halt." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Halt, an' let me look at ye properly this time." },
    { id = "g_default", text = "Hold a moment, {class}. Right, ye'll do, so go on through an' keep tae the road." },
    { id = "g_back", when = { metBefore = true }, text = "Ye again. The pass is open, so dinnae dawdle in it." },
  },
  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "Well met, {g:brother|sister}. If ye're bound for Thelsamar, tell them the pass still holds." },
    { id = "n_soldier", cat = "soldier", when = { class = { "WARRIOR", "HUNTER" } },
      text = "Ye look handy in a fight. There are orcs in these tunnels who could use the lesson, if ye've time." },
  },
  start = "hello",
  nodes = {
    x6_other = {
      lines = {
        { id = "x6_other_l0", text = "Algaz Station, on the Loch Modan side, wi' Captain Rockgar an' Hammerfall on the gate. We trade news through the carters, an' Hammerfall sends me a line in his ledger hand every week tae say who's gone through toward me, so I know who tae expect." },
      },
      choices = {
        { text = "And if someone doesn't arrive?", next = "x6_other2" },
        { text = "A ledger that runs both ends of a tunnel. Thorough.", next = "BACK", reply = "It has tae be, for the tunnel's long an' dark. A name in both books means a dwarf got through." },
      },
    },
    x6_other2 = {
      lines = {
        { id = "x6_other2_l0", text = "Then I send word back that they didnae, an' Brokk walks the tunnel lookin', an' most times he finds them sat in a side passage wi' a twisted ankle. The other times, we both write the name in the second book." },
      },
      choices = {
        { text = "I hope my name stays out of that book.", next = "BACK", reply = "So do I, friend. Keep tae the main way." },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    x6_look = {
      lines = {
        { id = "x6_look_l0", text = "Hands first, for a Dragonmaw spy can wear a cloak but he cannae hide orc knuckles. Then the skin, for a Dark Iron's got a grey tae him like cold ash, an' then the eyes, for a man who's lyin' to ye about where he's goin' looks at where he's goin'." },
      },
      choices = {
        { text = "And what did you see in me?", next = "x6_look2" },
        { text = "Ash-grey skin and orc knuckles. Hard to miss.", next = "BACK", reply = "Ye'd think so, but a Dark Iron in a hood looks like any dwarf in the rain. So I ask." },
      },
    },
    x6_look2 = {
      lines = {
        { id = "x6_look2_l0", text = "A traveller who's done some fightin' an' means tae do more, an' who looked at me an' no' at the road when I spoke. That's all I need, so on ye go wi' my blessin'." },
        { id = "x6_look2_l1", when = { race = "Dwarf" }, text = "A Bronzebeard wi' honest knuckles an' nae ash in yer face, an' who looked me in the eye. I'd let ye through wi'out the question, but the question's the job, so ye'll forgive me." },
      },
      choices = {
        { text = "Thank you, Mountaineer. Something else first.", next = "BACK" },
      },
    },
    w8_mine = {
      lines = { { id = "w8_mine_a", text = "The quiet o' the deep seams, an' the smell o' stone that's never seen daylight, an' a pick that does what ye ask of it. Here it's fog an' orcs an' rain down the back o' the neck, an' a rifle that wants cleanin' every hour." } },
      choices = {
        { text = "Will you go back to the mines one day?", next = "w8_mine2" },
        { text = "Guarding the pass matters more than ore.", next = "w8_mine2" },
        { text = "I mine too. The copper in Loch Modan is good.", next = "w8_mine2_g", when = { profession = "Mining" } },
        { text = "I had something else on my mind, Thar.", next = "BACK" },
      },
    },
    w8_mine2 = {
      lines = {
        { id = "w8_mine2_a", text = "When the Dragonmaw are gone from these hills, aye, an' no' a day before. A dwarf can dig anywhere, but there's only one road tae Loch Modan, an' somebody has tae stand in it." },
      },
      choices = {
        { text = "I'll swing one for you.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w8_mine2_g = {
      lines = {
        { id = "w8_mine2_mn", when = { profession = "Mining" }, text = "Good, an' better the deeper ye go, though the troggs have the deepest seams now, curse them. Swing a pick for me when ye're there, {g:lad|lass}, an' I'll stand here an' keep the road open for ye." },
      },
      choices = {
        { text = "I'll swing one for you.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "Mountaineer Thar, o' the Ironforge guard. This pass is the only road between the Wetlands an' Loch Modan, an' I'm here tae see it stays a dwarven road." } },
      again = {
        { id = "h_again", text = "Aye? Be quick, I'm on watch." },
        { id = "h_again2", text = "Out wi' it before the fog comes down again." },
      },
      choices = {
        { text = "Every traveller in the pass should be checked, without exception.", next = "BACK", reply = "Aye, for the Dragonmaw would like nothin' better than a gate where naebody looks.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "A guard should let travellers pass on trust, not questions.", next = "BACK", reply = "Trust is how ye lose a pass, friend, an' the Dragonmaw would dearly love tae take this one.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "What threatens the pass?", next = "threat" },
        { text = "What's the road like on the other side?", next = "loch" },
        { text = "And down into the Wetlands?", next = "wet" },
        { text = "How long have you held this post?", next = "ylong" },
        { text = "What's the worst you've faced here?", next = "yworst" },
        { text = "What do you think of Menethil?", next = "ymen" },
        { text = "What do you miss about mining in Loch Modan?", next = "w8_mine" },
        { text = "Who holds the other end of the tunnel?", next = "x6_other" },
        { text = "You look travellers over quickly. What for?", next = "x6_look" },
        { text = "Keep your watch, mountaineer.", next = "END" },
      },
    },
    threat = {
      lines = { { id = "t_default", text = "Dragonmaw orcs, in the side tunnels an' on the slopes above. They've a camp in the hills an' they'd love tae cut Menethil off from Ironforge, so we hold the towers an' shoot whatever shows its head.", fx = { learn = { "dragonmaw" } } } },
      choices = {
        { text = "Can you hold it?", next = "hold" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hold = {
      lines = { { id = "ho_default", text = "We've held it this long, an' we'll hold it longer. A dwarf wi' a rifle an' a wall tae lean on is worth five orcs in the open, an' I've the wall." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    loch = {
      lines = { { id = "l_default", text = "Up through the tunnels an' out above the loch, then down tae Thelsamar, where there's a bed an' a proper mug. It's a long climb, but it's dry, which is more than I can say for where ye're standin'." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    wet = {
      lines = { { id = "w_default", text = "Bog an' reeds all the way tae the sea. Stay on the road till ye reach Menethil, for the raptors hunt in the long grass an' they're quicker than they look." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
  
    ylong = {
      lines = {
        { id = "ymounta_ylong_d", text = "Four years, since the Dragonmaw first came back intae the hills. Before that, I was a miner in Loch Modan, an' I'd never held a rifle. Now I cannae remember what it was like nae tae have one." },
        { id = "ymounta_ylong_v0", when = { race = "Dwarf" }, text = "Four years, since the Dragonmaw came back. Ye'll know how it goes, {g:lad|lass}: a miner one season, a mountaineer the next, an' never quite a miner again." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yworst = {
      lines = {
        { id = "ymounta_yworst_d", text = "A night when the fog was so thick ye couldnae see yer own hand, an' the Dragonmaw came through the side tunnels. We fought blind for an hour. In the mornin', I found I'd shot one o' our own, a lad from Thelsamar. He lived, but he lost the arm." },
      },
      choices = {
        { text = "Do you blame yourself?", next = "yblame" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    yblame = {
      lines = {
        { id = "ymounta_yblame_d", text = "Every day. The captain says it was the fog, an' the orcs, an' no fault o' mine. The lad's mother says otherwise, an' she's no' wrong. Some say a soldier must carry his mistakes. Others say he must set them down tae keep fightin'." },
      },
      choices = {
        { text = "Carry it. It makes you careful.", next = "BACK", reply = "Aye. It does that. I've no' fired blind since.", fx = { align = { honor = 1 } } },
        { text = "Set it down. The fog was to blame.", next = "BACK", reply = "Maybe. I'll try. It's heavier than any rifle, mind.", fx = { align = { honor = -1 } } },
      },
    },
    ymen = {
      lines = {
        { id = "ymounta_ymen_d", text = "Wet, sinkin', an' full o' humans who think dwarves can swim. The keep's sturdy, an' Captain Stoutfist's a proper dwarf, so it'll hold." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    thelsamar = { { id = "ymounta_tp_thelsamar", text = "Thelsamar's a fine wee town wi' a proper inn. Tell 'em Thar sent ye." } },
    fog = { { id = "ymounta_tp_fog", text = "The fog rolls in off the marsh at night. When it does, keep yer back tae the wall." } },

    background = { { id = "tp_bg", text = "My post is the Dun Algaz pass, an' I hold it for Ironforge." } },
    dragonmaw = { { id = "tp_dm", text = "Orcs in the hills an' the tunnels. Keep tae the road an' ye'll likely nae meet them." } },
    _none = { { id = "tp_none", text = "Nae my post, nae my business. Ask in Menethil or Thelsamar." } },
  },
}

-- Roggo Harlbarrow: rifleman with Longbraid's company outside Dun Modr.
P:NPC {
  key = "wl_roggo_harlbarrow", id = TODO_NPC("Roggo Harlbarrow"), name = "Roggo Harlbarrow", gender = "male",
  bible = "bibles/missed.md", role = "questgiver", tier = "quest",
  communities = { "thandol_span" }, temper = { "grim", "fierce" }, values = { "loyal", "dutiful" },
  notices = { "race", "class" },
  impression = {
    first = "Roggo Harlbarrow is a rifleman with Longbraid's company outside Dun Modr, and he is still angry that he could not get word to Ironforge when the Dark Irons took the Thandol Span. He cleans his rifle as if the next shot were owed to somebody.",
    third = "{name} met Roggo Harlbarrow, a rifleman of Longbraid's company at Dun Modr.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Still breathin', an' I'm glad of it! Keep yer head down, friend, but come close; ye're the best company on this road." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Keep yer head down. I'll speak wi' ye if I must, but I've a rifle tae clean an' more trust in it than in ye." },
    { id = "g_default", text = "Keep yer head down, {class}. The Dark Irons hold the town ahead, an' they've sharp eyes on that wall." },
    { id = "g_back", when = { metBefore = true }, text = "Still breathin', I see. That's better than many who've walked up this road." },
    { id = "g_quest", when = { questActive = TODO_QUEST("Spark of Freedom") }, text = "Is that fire spirit loose yet? I'll rest easier when the Dark Irons have one less slave tae burn us with." },
  },
  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A {g:kinsman|kinswoman} from the mountain! Then ye'll feel it as I do, seein' Dark Iron filth sittin' in a dwarven town." },
    { id = "n_shaman", cat = "class", when = { class = { "MAGE", "SHAMAN" } },
      text = "Ye've a way wi' the elements, have ye? Then ye'll like what the Dark Irons do tae fire spirits even less than I do." },
  },
  start = "hello",
  nodes = {
    x6_rifle = {
      lines = {
        { id = "x6_rifle_l0", text = "Aye, wi' his lock on it, an' it fires flatter than any gun I've carried. There's a sort o' justice in killin' Dark Irons wi' their own steel, an' I'll admit I grin every time I pull the trigger." },
      },
      choices = {
        { text = "Doesn't it feel strange, using their weapon?", next = "x6_rifle2" },
        { text = "Their own steel turned on them. Fitting.", next = "BACK", reply = "Fittin', aye, an' it shoots straighter than the dwarf who forged it ever did." },
      },
    },
    x6_rifle2 = {
      lines = {
        { id = "x6_rifle2_l0", text = "The first time, aye, for the stock's carved wi' a fire rune I filed off the next day. Now it's just a rifle, an' a good one, an' it's mine. My old long-barrel's wrapped in oilcloth in the tent, waitin' for the day I carry it back over the Span." },
      },
      choices = {
        { text = "That day will come.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    x6_word = {
      lines = {
        { id = "x6_word_l0", text = "That we held, an' we're still holdin', an' every dwarf who died on that bridge died wi' his face tae the enemy. An' then I'd tell them tae send powder an' rifles an' a hundred more like us, an' quick, before the Dark Irons finish what they started." },
      },
      choices = {
        { text = "I'll carry that word myself, if I go to Ironforge.", next = "x6_word2", fx = { trait = { kind = 1 } } },
        { text = "Ironforge must already know what happened.", next = "x6_word2" },
      },
    },
    x6_word2 = {
      lines = {
        { id = "x6_word2_l0", text = "Maybe they do, by now, for Menethil sends ships. But hearin' it in a captain's report isnae the same as hearin' it from a dwarf who was there, an' I'd like somebody in the High Seat tae hear it plain." },
      },
      choices = {
        { text = "Then they'll hear it plain.", next = "BACK" },
        { text = "I'll leave you to your watch, Roggo. One more thing.", next = "BACK" },
      },
    },
    w8_nrv = {
      lines = { { id = "w8_nrv_a", text = "I count the Dark Irons I can see on the wall, every hour, an' I write the number on a stone. When it goes down, I'm glad, an' when it goes up, I clean my rifle, an' either way my hands have somethin' tae do." } },
      choices = {
        { text = "What's the count today?", next = "w8_nrv2" },
        { text = "That's no way to live.", next = "w8_nrv2" },
        { text = "I have another question for you, Roggo.", next = "BACK" },
      },
    },
    w8_nrv2 = {
      lines = { { id = "w8_nrv2_a", text = "Fourteen on the wall at dawn, an' eleven now, so somebody's been busy or they've gone tae their supper. It's nae way tae live, ye're right, but it's how a rifleman lives till Longbraid says we go back in." } },
      choices = {
        { text = "May the count keep falling.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    gt_rifle = {
      lines = { { id = "gt_rifle_l", text = "A Bronzebeard long-barrel, an' she's older than some o' the lads I served wi'. Keep yer powder dry in this swamp, hunter, for damp powder's killed more dwarves than any Dark Iron." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    gt_kin = {
      lines = { { id = "gt_kin_l", text = "Aye, a good many, an' I carved their names on a stone below the Span when the Dark Irons werenae lookin'. When ye're back in Ironforge, raise a mug for them, for I cannae go home yet." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Roggo Harlbarrow, rifleman. I was on the Span when the Dark Irons came, an' I tried tae get word tae our forces an' couldnae, an' good dwarves died waitin' for help that never knew tae come." },
        { id = "h_done", when = { questDone = TODO_QUEST("Spark of Freedom") }, text = "Ye set that fire spirit loose, an' I saw the glow of it from here. The Dark Irons will feel the lack of it, an' I thank ye for that." },
      },
      again = {
        { id = "h_again", text = "Keep yer voice low, {class}." },
        { id = "h_again2", text = "Aye, go on, but keep below the line o' the rocks while ye talk." },
      },
      choices = {
        { text = "What happened at the Thandol Span?", next = "span" },
        { text = "Was there no way to send word?", next = "word" },
        { text = "What are the Dark Irons doing in Dun Modr?", next = "darkiron" },
        { text = "What are the Dark Irons up to in Dun Modr, Roggo?", next = "spirit" },
        { text = "I'm a hunter too. What rifle do you carry?", next = "gt_rifle", when = { class = "HUNTER" } },
        { text = "Did any of my kin from the mountain fall here?", next = "gt_kin", when = { race = "Dwarf" } },
        { text = "How do you keep your nerve out here?", next = "w8_nrv" },
        { text = "Ashlan says you're shooting a Dark Iron rifle now.", next = "x6_rifle" },
        { text = "What would you tell Ironforge, if word could reach them?", next = "x6_word" },
        { text = "Shoot straight, Roggo.", next = "END" },
      },
    },
    span = {
      lines = { { id = "s_default", text = "They hit us from below an' behind, wi' powder charges laid under the bridge an' sappers on the stone. We were set tae watch the road, an' nobody was watchin' the cliffs.", fx = { learn = { "thandol_span", "dark_iron" } } } },
      choices = {
        { text = "And the company fell back here?", next = "fellback" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    fellback = {
      lines = { { id = "f_default", text = "What was left of it, aye. Longbraid pulled us south tae Dun Modr an' then out of Dun Modr, an' now we sit in the reeds lookin' at our own walls wi' the enemy's fires behind them." } },
      choices = {
        { text = "How does Longbraid bear it?", next = "longbraid" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    longbraid = {
      lines = { { id = "lb_default", text = "They call him the Grim, an' he's earned it. He's nae smiled since the Span, but he's kept us fed an' fightin', an' I'd follow him back through that gate tomorrow." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    word = {
      lines = { { id = "w_default", text = "The road north was cut the moment the bridge was mined, an' the road south is three days o' bog wi' orcs in it. By the time a runner could have reached Ironforge, there was naught left tae save but ourselves." } },
      choices = {
        { text = "That isn't your fault.", next = "BACK", reply = "So Rhag tells me, an' Longbraid too. I'll believe it the day we take the town back.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    darkiron = {
      lines = { { id = "d_default", text = "Diggin' in, an' makin' ready tae finish the Span for good. They're sorcerers as much as soldiers, the Dark Irons, an' they drag fire up out o' the deep places an' chain it tae their will.", fx = { learn = { "dark_iron" } } } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    spirit = {
      lines = {
        { id = "sp_default", text = "They've a fire elemental bound in the town, a captive, an' they mean tae turn it on us or on the bridge. I'd sooner see the thing free an' gone than leave it in their hands, for a slave that burns is still a slave." },
        { id = "sp_done", when = { questDone = TODO_QUEST("Spark of Freedom") }, text = "It went off across the marsh like a fallin' star, an' good riddance tae its chains. I never thought I'd cheer for a ball o' fire." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I carry a rifle in Longbraid's company. We lost the Span, an' we mean tae have it back." } },
    thandol_span = { { id = "tp_ts", text = "The great bridge north o' here. The Dark Irons mined it, an' my friends were on it." } },
    dark_iron = { { id = "tp_di", text = "Traitors tae every other dwarf since the War o' the Three Hammers. They hold Dun Modr now." } },
    _none = { { id = "tp_none", text = "I dinnae ken, {class}. Ask Longbraid, if he'll talk." } },
  },
}

-- Terl Arakor: stands by his wagon on the road through Sundown Marsh.
P:NPC {
  key = "wl_terl_arakor", id = TODO_NPC("Terl Arakor"), name = "Terl Arakor", gender = "male",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "wetlands" }, temper = { "excitable", "possessive" }, values = { "curious", "self" },
  notices = { "class", "race" },
  impression = {
    first = "Terl Arakor stands beside a wagon on the road through Sundown Marsh and is very clear that it is his wagon. He has been all over the Wetlands and has a rumour about every dangerous beast in it.",
    third = "{name} met Terl Arakor, who guards his wagon on the Sundown Marsh road and trades in rumours.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you again! I've a few new bits on the wagon, and you're the only one I'd let take a proper look." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Stand well back from the wagon, and I mean well back." },
    { id = "g_default", text = "That's close enough, friend! This is my wagon, and I'm only saying so because people keep looking at it." },
    { id = "g_back", when = { metBefore = true }, text = "Still hanging about? You can stand there, but the wagon is still mine." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Do I see a bow? Then you'll want to hear what I've seen out in the marsh, because some of it would look very fine on a wall." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "You're not with the Explorers' League, are you? Because whatever they say, I never took anything from Whelgar's dig that wasn't already lying about." },
  },
  start = "hello",
  nodes = {
    w8_slp = {
      lines = { { id = "w8_slp_a", text = "Under the wagon, with one hand on the wheel, so if anybody tries to take it, I'll know. I've slept that way from Dun Algaz to Menethil and back a dozen times, and nobody's managed it yet, though a gnoll licked my boot once." } },
      choices = {
        { text = "A gnoll licked your boot?", next = "w8_slp2" },
        { text = "You'd be safer at the inn.", next = "BACK", reply = "The inn costs money and I'd have to leave the wagon in the yard, where anybody could look at it. No, thank you." },
        { text = "I had something else on my mind, Terl.", next = "BACK" },
      },
    },
    w8_slp2 = {
      lines = { { id = "w8_slp2_a", text = "It did, and then it wandered off, and I think it was looking for food and decided I wasn't any. The inn costs money and I'd have to leave the wagon in the yard, where anybody could look at it, so no thank you." } },
      choices = {
        { text = "Nobody wants your wagon, Terl.", next = "BACK", reply = "You keep saying that, and I keep not believing you, and that's how I've still got it." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "Terl Arakor. I travel the Wetlands with my wagon, picking up this and that, and I see a good deal more than the folk who stay behind Menethil's walls. If you want to know what's out there, I'm your man." } },
      again = {
        { id = "h_again", text = "I've seen most of this marsh from the wagon seat. What do you want to hear about?" },
        { id = "h_again2", text = "Lean on the wagon if you like, and ask what you need." },
      },
      choices = {
        { text = "What have you seen at Whelgar's Excavation?", next = "whelgar" },
        { text = "What are the orcs up to?", next = "orcs" },
        { text = "Any strange beasts in the marsh?", next = "beasts" },
        { text = "Nobody wants your wagon, Terl.", next = "wagon" },
        { text = "What do you trade from the wagon?", next = "ta_trade" },
        { text = "Where's the most dangerous place you've taken it?", next = "ta_danger" },
        { text = "Where do you sleep when you're on the road?", next = "w8_slp" },
        { text = "Safe travels.", next = "END" },
      },
    },
    ta_trade = {
      lines = {
        { id = "ta_trade_1", text = "Whatever folk will part with and whatever other folk will pay for, which is the whole of trade, if you think about it. Crocolisk skins to the harbor, salt fish to the dig, and now and then a curiosity that nobody can name." },
      },
      choices = {
        { text = "What sort of curiosity?", next = "ta_curio" },
        { text = "You sound like a goblin.", next = "BACK", reply = "I'll take that as a compliment, for they're rich." },
      },
    },
    ta_curio = {
      lines = {
        { id = "ta_curio_1", text = "A carved stone from Ironbeard's Tomb, a gnoll's necklace of murloc fins, and once a scale from Grim Batol as big as a shield. I sold that last one to a scholar from the Explorers' League, and he went white when he saw it." },
      },
      choices = {
        { text = "A scale from Grim Batol? That's worrying.", next = "ta_scale" },
        { text = "I'd pay for the gnoll's necklace.", next = "BACK" },
      },
    },
    ta_scale = {
      lines = {
        { id = "ta_scale_1", text = "The scholar went quiet when he saw it, and he wouldn't tell me why. I'd not go near that mountain for all the gold in Ironforge, for the dwarves say it's cursed, and the things that fly over it at dusk are no birds I know." },
      },
      choices = {
        { text = "I'll stay well clear of Grim Batol.", next = "BACK", fx = { learn = { "grim_batol" } } },
        { text = "Let's speak of something else, Terl.", next = "BACK" },
      },
    },
    ta_danger = {
      lines = {
        { id = "ta_danger_1", text = "The road up to Dun Modr, before the Dark Irons took it, and I'd not go now if you paid me. After that, the old road to the Algaz Gate, for the Dragonmaw watch it from the ridges and they don't care whose wagon it is." },
      },
      choices = {
        { text = "You've had trouble with the Dragonmaw?", next = "ta_orcs2" },
        { text = "I'm Horde. The Dragonmaw aren't my kin.", next = "BACK", reply = "I believe you, but a wagon driver learns to be wary of anyone with tusks. No offence meant.", when = { faction = "Horde" } },
      },
    },
    ta_orcs2 = {
      lines = {
        { id = "ta_orcs2_1", text = "They took a wheel off the wagon once, just to show they could, and laughed while I walked to Menethil for another. I've learned to go by night and keep quiet, and I've not lost a wheel since." },
      },
      choices = {
        { text = "By night and quiet. Wise.", next = "BACK" },
        { text = "I'll take back that wheel for you.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    whelgar = {
      lines = { { id = "w_default", text = "I was up there attempting to, well, rescue a few relics from among the raptor bones, purely for safekeeping. The raptors have overrun the whole dig, and there's a big clever one the dwarves call Sarltooth who seems to run the pack.", fx = { learn = { "explorers_league" } } } },
      choices = {
        { text = "Rescue relics, or steal them?", next = "steal" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    steal = {
      lines = { { id = "s_default", text = "That's a hard word for it! The dwarves ran off and left them, and a thing left lying in a swamp belongs to whoever is brave enough to pick it up, which so far has not been me." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    orcs = {
      lines = { { id = "o_default", text = "The Dragonmaw are pushing out of the Angerfang Encampment in the east, and they've been raiding caravans on the road. I take the western track now, because my wagon would burn as well as anyone's.", fx = { learn = { "dragonmaw" } } } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    beasts = {
      lines = { { id = "b_default", text = "On my way down from Dun Algaz I watched a Mosshide gnoll wade into a lake after one of those great threshadons, with a spear. If you've never seen a dog try to fish for something ten times its size, friend, you have missed a treat." } },
      choices = {
        { text = "Who won?", next = "won" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    won = {
      lines = { { id = "wo_default", text = "The threshadon, by a wide margin, and it hardly seemed to notice it was in a fight. They also say a raptor matriarch nests deep in Raptor Ridge, but I've no plans to go and count her eggs." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    wagon = {
      lines = { { id = "wa_default", text = "That's exactly what someone who wanted it would say. It's mine, I paid for it, and everything I own in the world is under that canvas, so I'll thank you to admire it from there." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I've a wagon and no fixed home. I pick things up, I hear things, and I keep moving." } },
    dragonmaw = { { id = "tp_dm", text = "Orcs at Angerfang, east of here. They've been hitting the caravans." } },
    explorers_league = { { id = "tp_el", text = "The dwarves who dig things up. They left a lot behind at Whelgar's when the raptors came." } },
    _none = { { id = "tp_none", text = "I haven't heard a thing about that, and I hear most things. It's not about my wagon, is it?" } },
  },
}

-- Sylessa Duskwhisper (Forever, id 270844): a Kaldorei traveller on the Menethil docks, waiting on the
-- Auberdine boat and making what peace she can with a human harbor. Had no entry, so she was speaking
-- the human citizen pool (and its line about laughing at night elves).
P:NPC {
  key = "wl_sylessa_duskwhisper", id = 270844, name = "Sylessa Duskwhisper", gender = "female",
  race = "NightElf", role = "citizen", tier = "service",
  communities = { "menethil", "kaldorei" }, temper = { "reserved", "wry" }, values = { "patient", "curious" },
  notices = { "race" },
  impression = {
    first = "Sylessa Duskwhisper is a Kaldorei woman waiting on the Menethil docks for the Auberdine boat. She watches the humans the way a hunter watches a herd: with patience, and a little more fondness than she lets show.",
    third = "{name} met Sylessa Duskwhisper, a night elf waiting for the Auberdine boat in Menethil Harbor.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ishnu-alah. You return, and the tide is kinder for it, though the boat is still late." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. I would sooner wait for the boat in silence, if you will allow it." },
    { id = "g_default", text = "Ishnu-alah. You are not one of the sailors, so I will assume you have not come to tell me the boat is late again." },
    { id = "g_nelf", when = { race = "NightElf" }, priority = 5,
      text = "Ishnu-alah, {g:brother|sister}. It is good to see a face that will still be young when this harbor's grandchildren are old. Are you bound for home, or away from it?" },
    { id = "g_back", when = { metBefore = true }, text = "Ishnu-alah, traveler. The boat has still not come, so the tide and I are keeping each other company." },
  },
  notice = {
    { id = "n_rc_human", cat = "race", when = { race = "Human" },
      text = "Your people built all of this in a few lifetimes, and half of it is already sinking. I find that both admirable and a little sad." },
    { id = "n_rc_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf, and not complaining about the damp. You must be new to the Wetlands." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I came east to see the human kingdoms with my own eyes, rather than trust the stories the Sentinels bring home. Now I am going back, and I find I have more questions than I left with." },
        { id = "h_nelf", when = { race = "NightElf" },
          text = "I came east to see the human kingdoms with my own eyes, {g:brother|sister}. The sailors laugh at us behind their hands, but they laugh at the dwarves too, and at each other most of all." },
      },
      again = { { id = "h_again", text = "The tide will not turn any faster for my silence." } },
      choices = {
        { text = "What did you make of the human lands?", next = "humans" },
        { text = "How do the people here treat you?", next = "treat" },
        { text = "Is something calling you home now?", next = "home" },
        { text = "What will you do in Darkshore?", next = "yplan" },
        { text = "Did anything here surprise you?", next = "ysurprise" },
        { text = "What do you make of the dwarves?", next = "ydwarves" },
        { text = "What will you tell the Sentinels when you return?", next = "sd_report" },
        { text = "Have you met the other kaldorei in the harbor?", next = "sd_kin" },
        { text = "Safe crossing, Sylessa.", next = "END" },
      },
    },
    sd_report = {
      lines = {
        { id = "sd_report_1", text = "I will tell them the humans are fewer than the stories say and stronger than they look. Their kingdoms are scarred by the war, but they rebuild their walls with a stubbornness I have only seen in the oldest trees." },
      },
      choices = {
        { text = "Will the Sentinels believe you?", next = "sd_believe" },
        { text = "Humans are stubborn, it's true.", next = "BACK", when = { race = "Human" }, reply = "You say it as if it were a fault, but I meant it kindly." },
      },
    },
    sd_believe = {
      lines = {
        { id = "sd_believe_1", text = "Some will, and some will say I have been too long among them. The Sentinels guard Ashenvale against the orcs, and it is hard for them to think kindly of any people they did not grow beside." },
      },
      choices = {
        { text = "Ashenvale is troubled by the orcs?", next = "sd_ash" },
        { text = "Distrust is slow to fade.", next = "BACK" },
      },
    },
    sd_ash = {
      lines = {
        { id = "sd_ash_1", text = "The Warsong clan cuts the forest's edge for their war machines, and the Sentinels bleed to stop them. That is the trouble I return to, and I would bring home a little hope from these lands if I can find any." },
      },
      choices = {
        { text = "I hope you find some here.", next = "BACK", fx = { affinity = 1 } },
        { text = "The orcs must be stopped. Something else.", next = "BACK" },
      },
    },
    sd_kin = {
      lines = {
        { id = "sd_kin_1", text = "Telurinon and Dewin, yes, and they have made their homes here more fully than I could. Dewin speaks of the marsh as if it were Ashenvale, and Telurinon has grown patient with the dwarves, which is a gift I lack." },
      },
      choices = {
        { text = "You don't care for the dwarves?", next = "sd_dwarves2" },
        { text = "I'm a dwarf. We're not so bad.", next = "sd_dwarves2", when = { race = "Dwarf" } },
      },
    },
    sd_dwarves2 = {
      lines = {
        { id = "sd_dwarves2_1", text = "I care for them well enough, but they are loud and quick and they cut stone with no apology. Still, one of them carried my pack up from the dock without a word and would not take a coin for it, so I am learning." },
      },
      choices = {
        { text = "That sounds like a dwarf.", next = "BACK" },
        { text = "Learning is the first step. Something else.", next = "BACK" },
      },
    },
    humans = {
      lines = { { id = "hu_default", text = "They are loud, they are quick, and they forget everything within a generation. Yet they stood against the Burning Legion at Hyjal beside us, and I have not forgotten that, even if they have." } },
      choices = {
        { text = "Our peoples should stand closer together.", next = "BACK",
          reply = "I would like that. Some of the elders would sooner see the boats burned, but the elders were wrong about the Highborne too, once.", fx = { align = { order = 1 } } },
        { text = "The Kaldorei owe them nothing. Let them sink.", next = "BACK",
          reply = "Harsh words, but you are not the first to say them on this dock. I hope you meet a human worth changing your mind for.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    treat = {
      lines = { { id = "t_default", text = "Well enough. The innkeeper overcharges me, the children follow me to see if I glow in the dark, and the guards call me 'miss' as though I might break. It is not unkind, only very young." } },
      choices = {
        { text = "They should show you more respect.", next = "BACK",
          reply = "Respect is earned slowly, and humans have so little time to spend on it. I would rather have their curiosity than their fear.", fx = { align = { honor = 1 } } },
        { text = "Laugh along with them. It costs you nothing.", next = "BACK",
          reply = "Perhaps you are right. I let a little girl pull my ear yesterday, and her mother nearly fainted, and I confess I enjoyed it.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    home = {
      lines = { { id = "ho_default", text = "Word reached me that the trees in Darkshore are sickening, and that something walks the shore at night that should not. I am no Sentinel, but I can carry water and keep watch." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
  
    yplan = {
      lines = {
        { id = "ysyless_yplan_d", text = "Walk the shore near Auberdine, and look at the trees myself. My brother is a Sentinel there, and he writes that something is wrong with the forest. He does not frighten easily, and his letter frightened me." },
      },
      choices = {
        { text = "Should the Sentinels handle it?", next = "ysentinels" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ysentinels = {
      lines = {
        { id = "ysyless_ysentinels_d", text = "They will, if they can. But they are spread thin, and the Arch Druid has eyes only for Teldrassil. Some say we should trust our leaders. Others say a forest calls to anyone who loves it." },
      },
      choices = {
        { text = "Trust the Sentinels. They know the land.", next = "BACK", reply = "Perhaps you are right. I will offer my help, but I will not go alone.", fx = { align = { order = 1 } } },
        { text = "Go. A forest needs everyone who loves it.", next = "BACK", reply = "Ishnu-alah. I needed to hear that, I think.", fx = { align = { order = -1 } } },
      },
    },
    ysurprise = {
      lines = {
        { id = "ysyless_ysurprise_d", text = "The children. Human children are so quick, so loud, so sure of everything. A boy named Jesse asked me if I was a thousand years old. I told him I was younger than his great-grandmother's house, and he was disappointed." },
        { id = "ysyless_ysurprise_v0", when = { race = "Human" }, text = "Your children, especially. A boy asked me if I was a thousand years old, and when I said I was not, he seemed most disappointed in me." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ydwarves = {
      lines = {
        { id = "ysyless_ydwarves_d", text = "They drink more than I thought possible and sing louder than I thought wise. A dwarf at the inn offered to teach me a song about a goat. I declined, and he sang it anyway, three times." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    darkshore = { { id = "ysyless_tp_darkshore", text = "Darkshore is my home. The trees there are old and wise, and something is troubling them." } },
    auberdine = { { id = "ysyless_tp_auberdine", text = "Auberdine is a quiet village on the shore. My brother keeps watch there." } },

    background = { { id = "tp_bg", text = "I am Sylessa of Darnassus. I have walked the human roads for a season, and now I am waiting for a boat like everyone else." } },
    auberdine = { { id = "tp_aub", text = "Auberdine is the nearest thing my people have to a harbor. It is quieter than this one, and the gulls are better mannered." } },
    _none = { { id = "tp_none", text = "I have not been here long enough to know that. Ask a sailor; they will tell you something, even if it is not true." } },
  },
}
