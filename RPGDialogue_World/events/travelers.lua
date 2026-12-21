-- Visitors, escorts and other encounters shared between zones or outside the local packs.
local P = RPGDialogueAPI:Pack("rpgd.world")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Chicken — CLUCK!
P:NPC {
  key = "road_chicken", id = TODO_NPC("Chicken"), name = "Chicken",
  role = "beast", tier = "quest",
  nonverbal = true,
  impression = {
    first = "One bright eye examines your boots.",
    third = "{name} paused beside Chicken.",
  },
  greetings = {
    { id = "g_first", text = "*The chicken stops scratching and cocks its head.*" },
    { id = "g_back", when = { metBefore = true }, text = "*The little creature stirs at your approach.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*The chicken stops scratching and cocks its head. It appears to be waiting for you to say something.*" },
        { id = "h_return", when = { metBefore = true }, text = "*The hen runs to meet you with a flurry of feathers.*" },
      },
      again = { { id = "h_again", text = "*The movement subsides.*" }, { id = "h_more", text = "*All is quiet for a moment.*" } },
      choices = {
        { text = "I try a tentative cluck.", next = "detail" },
        { text = "I look for something to feed it.", next = "place" },
        { text = "I spread my arms like wings.", next = "story" },
        { text = "I cheer for the chicken.", next = "closer", when = { questActive = TODO_QUEST("CLUCK!") } },
        { text = "I move away carefully.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*The hen takes two quick steps towards you, then turns one eye upwards as though expecting a better effort.*" } },
      choices = {
        { text = "I put my heart into the next cluck.", next = "more" },
        { text = "I look again.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*A beak taps the ground impatiently. Ordinary grit appears to have lost its appeal.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "*The chicken fluffs out its own feathers and gives a very convincing demonstration.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "*For a moment the two of you seem to be in complete agreement. A passerby might wonder which of you started it.*" } },
      choices = {
        { text = "I turn my attention elsewhere.", next = "BACK" },
        { text = "I move away carefully.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "*The bird peers expectantly at your hands, ready for some Special Chicken Feed.*" } },
      choices = {
        { text = "I look again.", next = "BACK" },
        { text = "I move away carefully.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*There is no answering sound.*" } } },
}

-- Pinto
P:NPC {
  key = "road_pinto", id = TODO_NPC("Pinto"), name = "Pinto",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "The pinto's ears turn independently.",
    third = "{name} paused beside Pinto.",
  },
  greetings = {
    { id = "g_first", text = "*The horse takes a thoughtful mouthful of grass and chews while it considers you.*" },
    { id = "g_back", when = { metBefore = true }, text = "*A familiar scent draws a second look.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*The horse takes a thoughtful mouthful of grass and chews while it considers you.*" },
        { id = "h_return", when = { metBefore = true }, text = "*The horse swings its head towards your pockets, breathing softly.*" },
      },
      again = { { id = "h_again", text = "*An ear twitches.*" }, { id = "h_more", text = "*The animal waits.*" } },
      choices = {
        { text = "I hold my hand low.", next = "detail" },
        { text = "I step to one side.", next = "place" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*Warm breath passes across your palm. The soft upper lip searches for oats.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*The pinto turns to keep you in view and stamps a fly away with one hind hoof.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Only the steady sound of breathing answers you.*" } } },
}

-- Misha
P:NPC {
  key = "road_misha", id = TODO_NPC("Misha"), name = "Misha",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "One great paw covers a whole bootprint.",
    third = "{name} paused beside Misha.",
  },
  greetings = {
    { id = "g_first", text = "*Misha lifts her muzzle to catch your scent, then angles one ear towards Rexxar's step.*" },
    { id = "g_back", when = { metBefore = true }, text = "*A familiar scent draws a second look.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*Misha lifts her muzzle to catch your scent, then angles one ear towards Rexxar's step.*" },
        { id = "h_return", when = { metBefore = true }, text = "*Misha sniffs the ground where you last stood and looks up.*" },
      },
      again = { { id = "h_again", text = "*An ear twitches.*" }, { id = "h_more", text = "*The animal waits.*" } },
      choices = {
        { text = "I give Rexxar room to pass.", next = "detail" },
        { text = "I watch the undergrowth.", next = "place" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*The bear moves with him without looking round. Her shoulder stays level with the swing of his hand.*" } },
      choices = {
        { text = "I look again.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*A twig snaps well off the trail. Misha has already turned to face it.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Only the steady sound of breathing answers you.*" } } },
}

-- Tarren Mill Deathguard
P:NPC {
  key = "road_tarren_mill_deathguard", id = TODO_NPC("Tarren Mill Deathguard"), name = "Tarren Mill Deathguard",
  role = "guard", tier = "service",
  impression = {
    first = "An empty eye socket turns north.",
    third = "{name} spoke with Tarren Mill Deathguard.",
  },
  greetings = {
    { id = "g_first", text = "Keep off the road when the riders come through." },
    { id = "g_back", when = { metBefore = true }, text = "Back so soon? I lose track of the hours." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Keep off the road when the riders come through. A horse cares very little which side of the war you're on." },
        { id = "h_return", when = { metBefore = true }, narr = "An empty eye socket turns north.", text = "Back so soon? I lose track of the hours." },
      },
      again = { { id = "h_again", text = "I've time enough." }, { id = "h_more", text = "What else troubles the living?" } },
      choices = {
        { text = "Do you expect riders from Southshore?", next = "detail" },
        { text = "How long is your watch?", next = "place" },
        { text = "Could you give me directions?", next = "BUSINESS" },
        { text = "Farewell for now.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Every night. When they fail to appear I have the pleasure of reporting that I frightened them off." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Till someone relieves me. I have a nasty suspicion my replacement is still in the ground." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "Farewell for now.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I seem to have forgotten. I do hope it stays forgotten." } } },
}

-- Ravenholdt Guard — Syndicate Emblems
P:NPC {
  key = "road_ravenholdt_guard", id = TODO_NPC("Ravenholdt Guard"), name = "Ravenholdt Guard",
  title = "Assassin's League", role = "guard", tier = "quest",
  impression = {
    first = "The guard noticed you before you saw the manor.",
    third = "{name} spoke with Ravenholdt Guard.",
  },
  greetings = {
    { id = "g_first", text = "If you've come to Ravenholdt with proof of your work, keep it out of sight until we're alone." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "If you've come to Ravenholdt with proof of your work, keep it out of sight until we're alone." },
        { id = "h_return", when = { metBefore = true }, text = "A little quieter this time. Did anyone see you turn off the road?" },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "What proof do you want?", next = "detail" },
        { text = "Who can enter the manor?", next = "place" },
        { text = "How many of you guard this place?", next = "story" },
        { text = "How did you spot me in stealth?", next = "closer", when = { class = "ROGUE" } },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Syndicate emblems. Their owners are very particular about the company they keep, which makes those marks useful to us." } },
      choices = {
        { text = "Do you care how I get the emblems?", next = "more" },
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Someone who finds the door without shouting for directions has made a promising start." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Count the ones you can see. If the number comforts you, we've done our work well." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "A quiet hand can do more than a loud blade. Bring me the mark and spare me the tale." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "A bird flew up where nothing ought to have been walking. You remembered your feet and forgot the tree." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}

-- Mounted Ironforge Mountaineer
P:NPC {
  key = "road_mounted_ironforge_mountaineer", id = TODO_NPC("Mounted Ironforge Mountaineer"), name = "Mounted Ironforge Mountaineer",
  role = "guard", tier = "service",
  impression = {
    first = "The ram chews with military patience.",
    third = "{name} spoke with Mounted Ironforge Mountaineer.",
  },
  greetings = {
    { id = "g_first", text = "Walk on my side of the ram, friend." },
    { id = "g_back", when = { metBefore = true }, text = "There ye are again. How's the road treating ye?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Walk on my side of the ram, friend. He's a fine mount till he decides somebody's after his lunch." },
        { id = "h_return", when = { metBefore = true }, narr = "The ram chews with military patience.", text = "There ye are again. How's the road treating ye?" },
      },
      again = { { id = "h_again", text = "Aye, what else is on yer mind?" }, { id = "h_more", text = "Go on, then. I'm listening." } },
      choices = {
        { text = "Does he know the road?", next = "detail" },
        { text = "What's in his lunch?", next = "place" },
        { text = "Could you give me directions?", next = "BUSINESS" },
        { text = "Safe travels to you.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Better than I do in a snowstorm. I let him pick the footing and he lets me pretend I'm steering." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Oats and a handful of salt. Ye'd think it was the king's supper the way he guards it." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "Safe travels to you.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Ye've got the wrong dwarf for that one." } } },
}

-- Dun Morogh Mountaineer
P:NPC {
  key = "road_dun_morogh_mountaineer", id = TODO_NPC("Dun Morogh Mountaineer"), name = "Dun Morogh Mountaineer",
  role = "guard", tier = "service",
  impression = {
    first = "Snow has crusted along the rifle stock.",
    third = "{name} spoke with Dun Morogh Mountaineer.",
  },
  greetings = {
    { id = "g_first", text = "Keep to the beaten snow till ye know the pass." },
    { id = "g_back", when = { metBefore = true }, text = "There ye are again. How's the road treating ye?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Keep to the beaten snow till ye know the pass. There's holes beside the road deep enough to lose a ram in." },
        { id = "h_return", when = { metBefore = true }, narr = "Snow has crusted along the rifle stock.", text = "There ye are again. How's the road treating ye?" },
      },
      again = { { id = "h_again", text = "Aye, what else is on yer mind?" }, { id = "h_more", text = "Go on, then. I'm listening." } },
      choices = {
        { text = "What left those holes?", next = "detail" },
        { text = "How do you spot them?", next = "place" },
        { text = "Could you give me directions?", next = "BUSINESS" },
        { text = "Safe travels to you.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Runoff eats the snow from below. What looks like solid ground can have a stream under it." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "I tap ahead with the butt of my rifle. A hollow sound buys ye a longer walk." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "Safe travels to you.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Ye've got the wrong dwarf for that one." } } },
}

-- Monty — Deeprun Rat Roundup
P:NPC {
  key = "road_monty", id = TODO_NPC("Monty"), name = "Monty",
  title = "Rat Extermination Specialist", role = "questgiver", tier = "quest",
  impression = {
    first = "A tiny flute hangs on a very stout string.",
    third = "{name} spoke with Monty.",
  },
  greetings = {
    { id = "g_first", text = "Careful where you put your boots." },
    { id = "g_back", when = { metBefore = true }, text = "It's good to see a familiar face." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Careful where you put your boots. I've got a whole litter of rats here that know the tram timetable better than I do." },
        { id = "h_return", when = { metBefore = true }, text = "I thought I heard the flute again. Was that you or the tram brakes?" },
      },
      again = { { id = "h_again", text = "What else did you want to ask?" }, { id = "h_more", text = "Go on, I'm listening." } },
      choices = {
        { text = "What do you need me to do?", next = "detail" },
        { text = "How did they get down here?", next = "place" },
        { text = "Who's Nipsy?", next = "story" },
        { text = "How do I keep them together?", next = "closer", when = { questActive = TODO_QUEST("Deeprun Rat Roundup") } },
        { text = "I'll be going now.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Play the Rat Catcher's Flute to five Deeprun rats and lead them back here. I'll need the flute back too." } },
      choices = {
        { text = "Why a flute?", next = "more" },
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "First tram brought a sack of grain. Second tram brought the rats, and they've been riding free ever since." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "My brother keeps the other end fed. If you've a parcel for him, ride all the way to the Stormwind depot." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "I tried a whistle. Half the passengers thought the tram was leaving and I lost three hats under the wheels." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll be going now.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Walk steadily back to me once you've got all five. If I hear six sets of feet I'll assume one is yours." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll be going now.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I couldn't tell you, I'm afraid." } } },
}

-- Nipsy — Me Brother, Nipsy
P:NPC {
  key = "road_nipsy", id = TODO_NPC("Nipsy"), name = "Nipsy",
  role = "vendor", tier = "quest",
  impression = {
    first = "He closes a carton with his elbow.",
    third = "{name} spoke with Nipsy.",
  },
  greetings = {
    { id = "g_first", text = "If you've just got off the tram there's time for a bite." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back. Have you come to trade?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "If you've just got off the tram there's time for a bite. I can wrap it faster than the doors can close." },
        { id = "h_return", when = { metBefore = true }, text = "Are you hungry again? There's still a little pepper left in the bottom of the jar." },
      },
      again = { { id = "h_again", text = "Take your time looking things over." }, { id = "h_more", text = "What else can I do for you?" } },
      choices = {
        { text = "What do you sell?", next = "detail" },
        { text = "How closely do you work with Monty?", next = "place" },
        { text = "What's in the seasoning?", next = "story" },
        { text = "Where do you want Monty's carton?", next = "closer", when = { questActive = TODO_QUEST("Me Brother, Nipsy") } },
        { text = "Show me what you're serving.", next = "BUSINESS" },
        { text = "Good day to you.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "My famous Deeprun Rat Kabob. You can carry it in one hand and hold on to the rail with the other." } },
      choices = {
        { text = "Do people ask what's in it?", next = "more" },
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "He looks after supplies on the Ironforge side. I take care of the customers here in Stormwind." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Enough pepper to keep a passenger warm all the way under the water. The rest is a family secret." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "Usually halfway through the second one. I point to the name and let them finish chewing." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "Good day to you.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Keep the writing turned towards the wall. There's something about the words Mystery Meat that puts folk off their lunch." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "Good day to you.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I keep my mind on my trade." } } },
}

-- Ancient Protector
P:NPC {
  key = "road_ancient_protector", id = TODO_NPC("Ancient Protector"), name = "Ancient Protector",
  role = "guard", tier = "service",
  impression = {
    first = "A small branch bends to shade your eyes.",
    third = "{name} spoke with Ancient Protector.",
  },
  greetings = {
    { id = "g_first", text = "Rest beneath my branches for a little while." },
    { id = "g_back", when = { metBefore = true }, text = "I know your step now, friend." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Rest beneath my branches for a little while. I have room enough for one more traveller." },
        { id = "h_return", when = { metBefore = true }, narr = "A small branch bends to shade your eyes.", text = "I know your step now, friend." },
      },
      again = { { id = "h_again", text = "What else brings you here?" }, { id = "h_more", text = "I am listening." } },
      choices = {
        { text = "What do you guard?", next = "detail" },
        { text = "Can you feel me walking?", next = "place" },
        { text = "Walk in peace.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The roots beneath your feet carry water to a thousand green leaves. I guard the smallest of them." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "I felt your tread before you saw my face. You stepped over a young shoot and I am pleased." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "Walk in peace.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I would sooner keep silent than lead you astray." } } },
}

-- Sprok
P:NPC {
  key = "road_sprok", id = TODO_NPC("Sprok"), name = "Sprok",
  title = "Away Team", role = "worker", tier = "service",
  impression = {
    first = "One long ear twitches at a mechanical hum.",
    third = "{name} spoke with Sprok.",
  },
  greetings = {
    { id = "g_first", text = "Logically, friend, a machine making that much noise is either earning a fortune or about to cost one." },
    { id = "g_back", when = { metBefore = true }, text = "Back for a better price, friend?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Logically, friend, a machine making that much noise is either earning a fortune or about to cost one." },
        { id = "h_return", when = { metBefore = true }, narr = "One long ear twitches at a mechanical hum.", text = "Back for a better price, friend?" },
      },
      again = { { id = "h_again", text = "Go ahead, the first question's free." }, { id = "h_more", text = "I'm listening, pal." } },
      choices = {
        { text = "Which is it this time?", next = "detail" },
        { text = "What does the Away Team do?", next = "place" },
        { text = "Good luck with business.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I haven't seen a copper come out of Gnomeregan today. That leaves a fairly short list of possibilities." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "We go where the boss won't and report what he couldn't afford to find out in person. Very sound arrangement for the boss." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "Good luck with business.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That information would cost me more than I could charge you." } } },
}

-- Lady Palanseer
P:NPC {
  key = "road_lady_palanseer", id = TODO_NPC("Lady Palanseer"), name = "Lady Palanseer",
  title = "Armor Quartermaster", role = "vendor", tier = "service",
  impression = {
    first = "Her thumb traces the insignia before the armour.",
    third = "{name} spoke with Lady Palanseer.",
  },
  greetings = {
    { id = "g_first", text = "Let me see your rank before you try the armour." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back. Have you come to trade?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Let me see your rank before you try the armour. I prefer to disappoint a soldier before the buckles are fastened." },
        { id = "h_return", when = { metBefore = true }, narr = "Her thumb traces the insignia before the armour.", text = "Welcome back. Have you come to trade?" },
      },
      again = { { id = "h_again", text = "Take your time looking things over." }, { id = "h_more", text = "What else can I do for you?" } },
      choices = {
        { text = "What should I look for in a fit?", next = "detail" },
        { text = "Do you wear your own wares?", next = "place" },
        { text = "May I see your wares?", next = "BUSINESS" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Raise your weapon and turn your head. A gorget that blinds you to one side is a gift to the enemy." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "I have rather less flesh to protect than most of my customers. I insist on a good fit all the same." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I keep my mind on my trade." } } },
}

-- Lothos Riftwaker — Attunement to the Core
P:NPC {
  key = "road_lothos_riftwaker", id = TODO_NPC("Lothos Riftwaker"), name = "Lothos Riftwaker",
  role = "questgiver", tier = "quest",
  impression = {
    first = "A shimmer of heat divides the air behind him.",
    third = "{name} spoke with Lothos Riftwaker.",
  },
  greetings = {
    { id = "g_first", text = "You can stand a little closer." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "You can stand a little closer. It is the fire beyond the stone that ought to concern you." },
        { id = "h_return", when = { metBefore = true }, text = "Once again the air stirs at your approach. What have you learned of the Core?" },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "How do I attune myself to the Core?", next = "detail" },
        { text = "Can you take me through?", next = "place" },
        { text = "Why wait this close to the lava?", next = "story" },
        { text = "How will I know the fragment?", next = "closer", when = { questActive = TODO_QUEST("Attunement to the Core") } },
        { text = "I'd like passage to the Molten Core.", next = "BUSINESS" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Find a Core Fragment near the portal to the Molten Core deep in Blackrock Depths. Bring it here while its power lingers." } },
      choices = {
        { text = "Where exactly should I search?", next = "more" },
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Once I know the pull of the Core upon you I can guide you across. An unprepared traveller risks a very short journey." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "I need to feel the change in the heat when the passage opens. Even a moment matters." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "Reach the entrance to the Core itself and examine the rock beside it. The nearer you stand the stronger the pull." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "The heat will follow it out of the mountain. Keep it clear of anything in your pack that you value." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}

-- Malfurion Stormrage — Eranikus, Tyrant of the Dream
P:NPC {
  key = "road_malfurion_stormrage", id = TODO_NPC("Malfurion Stormrage"), name = "Malfurion Stormrage",
  role = "questgiver", tier = "quest",
  impression = {
    first = "The archdruid's outline wavers like a reflection in water.",
    third = "{name} spoke with Malfurion Stormrage.",
  },
  greetings = {
    { id = "g_first", text = "I can hold this form for only a little while." },
    { id = "g_back", when = { metBefore = true }, text = "I know your step now, friend." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I can hold this form for only a little while. Hear me concerning Eranikus and the shadow that has entered the Dream." },
        { id = "h_return", when = { metBefore = true }, text = "You have found my voice again. There is still time to speak of Eranikus." },
      },
      again = { { id = "h_again", text = "What else brings you here?" }, { id = "h_more", text = "I am listening." } },
      choices = {
        { text = "Can Eranikus be saved?", next = "detail" },
        { text = "Where should I seek help?", next = "place" },
        { text = "How do you speak to me from the Dream?", next = "story" },
        { text = "What can the Circle do?", next = "closer", when = { class = "DRUID" } },
        { text = "Walk in peace.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I believe so. Remember what he guarded before you judge what he has become." } },
      choices = {
        { text = "What would you have me remember?", next = "more" },
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Find my agent on Teldrassil, outside the walls of Darnassus. There are matters we must discuss beyond the hearing of the Nightmare." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Think of a voice calling across deep water. I must wait for a still place before I can make myself heard." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "A green dragon took up a charge in the temple to keep a greater evil bound. He bore it through long ages." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "Walk in peace.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Keep faith with our allies even when they can no longer recognise us. The Dream has need of such courage." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "Walk in peace.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I would sooner keep silent than lead you astray." } } },
}

-- Bodley — Three Kings of Flame
P:NPC {
  key = "road_bodley", id = TODO_NPC("Bodley"), name = "Bodley",
  role = "questgiver", tier = "quest",
  impression = {
    first = "A small ghost gestures towards Blackrock Spire.",
    third = "{name} spoke with Bodley.",
  },
  greetings = {
    { id = "g_first", text = "Keep that brazier steady." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Keep that brazier steady. I have enough trouble getting the right spirits to appear without someone spilling the coals." },
        { id = "h_return", when = { metBefore = true }, text = "Back already? I lose track of time in here unless I have a flame to watch." },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "Whom are you trying to reach?", next = "detail" },
        { text = "What makes the brazier special?", next = "place" },
        { text = "Why should Valthalak listen?", next = "story" },
        { text = "Which flames do you need?", next = "closer", when = { questActive = TODO_QUEST("Three Kings of Flame") } },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The old company scattered with pieces of Lord Valthalak's amulet. Some of them have gone farther than others." } },
      choices = {
        { text = "Did you take a piece too?", next = "more" },
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "A common fire will warm your hands. The flames I need will draw the attention of someone long past feeling the cold." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "He has been waiting a very long time to hear an apology. Putting the amulet back together is the hard part." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "I was there. Being dead has done remarkably little to ease my share of the blame." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Seek Incendius, Emberseer and the Duke of Cynders. Bring the hallowed brazier as well or we've nowhere to put the fire." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}

-- Enraged Felbat
P:NPC {
  key = "road_enraged_felbat", id = TODO_NPC("Enraged Felbat"), name = "Enraged Felbat",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "A torn wing snaps open.",
    third = "{name} paused beside Enraged Felbat.",
  },
  greetings = {
    { id = "g_first", text = "*The felbat wheels to face the disturbance.*" },
    { id = "g_back", when = { metBefore = true }, text = "*A familiar scent draws a second look.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*The felbat wheels to face the disturbance. Its jaws part in a cry so high you feel it in your teeth.*" },
        { id = "h_return", when = { metBefore = true }, text = "*A familiar scent draws a second look.*" },
      },
      again = { { id = "h_again", text = "*An ear twitches.*" }, { id = "h_more", text = "*The animal waits.*" } },
      choices = {
        { text = "I back away from the handler.", next = "detail" },
        { text = "I keep my hands still.", next = "place" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*The bat folds its wings halfway, keeping both ears trained on the sound of your boots.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*The hooked claws relax their grip on the stone. The creature still blocks the way forward.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Only the steady sound of breathing answers you.*" } } },
}

-- Lunaclaw Spirit
P:NPC {
  key = "road_lunaclaw_spirit", id = TODO_NPC("Lunaclaw Spirit"), name = "Lunaclaw Spirit",
  role = "elder", tier = "service",
  impression = {
    first = "Moonlight outlines the curve of a great beak.",
    third = "{name} spoke with Lunaclaw Spirit.",
  },
  greetings = {
    { id = "g_first", text = "You have faced the strength of the bear." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "You have faced the strength of the bear. Now tell me what you would shelter beneath it." },
        { id = "h_return", when = { metBefore = true }, narr = "Moonlight outlines the curve of a great beak.", text = "I remember you. Come a little closer." },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "Can strength be learned?", next = "detail" },
        { text = "What should I take from this place?", next = "place" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "You learned the first part when you stood your ground. You will learn the rest when another stands behind you." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Remember how the earth felt beneath your feet as I charged. A druid in the shape of a bear should know that ground well." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}

-- Captain O'Neal
P:NPC {
  key = "road_captain_oneal", id = TODO_NPC("Captain O'Neal"), name = "Captain O'Neal",
  title = "Weapons Quartermaster", role = "vendor", tier = "service",
  impression = {
    first = "The captain tests a sword's balance on two fingers.",
    third = "{name} spoke with Captain O'Neal.",
  },
  greetings = {
    { id = "g_first", text = "Let me see your rank and the hand you fight with." },
    { id = "g_back", when = { metBefore = true }, text = "Back this way again? Keep your eyes open." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Let me see your rank and the hand you fight with. I can tell more from the second than you might expect." },
        { id = "h_return", when = { metBefore = true }, narr = "The captain tests a sword's balance on two fingers.", text = "Back this way again? Keep your eyes open." },
      },
      again = { { id = "h_again", text = "I can spare a moment." }, { id = "h_more", text = "Keep to this side where I can see you." } },
      choices = {
        { text = "What do you look for?", next = "detail" },
        { text = "Who may draw weapons here?", next = "place" },
        { text = "Show me the weapons.", next = "BUSINESS" },
        { text = "I'll be on my way.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The callus at the base of the thumb. It tells me where the grip has been fighting its owner." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "The Alliance honours service in the field. Ask about a particular weapon and we'll see what your rank entitles you to carry." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll be on my way.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "You'll have to ask somebody off duty." } } },
}

-- Field Repair Bot 74A
P:NPC {
  key = "road_field_repair_bot_74a", id = TODO_NPC("Field Repair Bot 74A"), name = "Field Repair Bot 74A",
  role = "vendor", tier = "service",
  impression = {
    first = "A tiny hammer unfolds on a jointed arm.",
    third = "{name} spoke with Field Repair Bot 74A.",
  },
  greetings = {
    { id = "g_first", text = "Field Repair Bot 74A is ready for service." },
    { id = "g_back", when = { metBefore = true }, text = "Repair service is available." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Field Repair Bot 74A is ready for service. Please remove the damaged item from the damaged adventurer." },
        { id = "h_return", when = { metBefore = true }, narr = "A tiny hammer unfolds on a jointed arm.", text = "Repair service is available." },
      },
      again = { { id = "h_again", text = "Please report any remaining faults." }, { id = "h_more", text = "The mechanism is ready." } },
      choices = {
        { text = "Can you repair a dented helm?", next = "detail" },
        { text = "How long will you stay?", next = "place" },
        { text = "I'd like to see your repair supplies.", next = "BUSINESS" },
        { text = "Good day to you.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Certainly. Please confirm that the head has been removed from the helm before the hammer descends." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Service lasts while the mechanism is wound. Customers are advised to finish shopping before the final click." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "Good day to you.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "This unit is equipped for repairs only." } } },
}
