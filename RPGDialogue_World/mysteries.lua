-- Local mysteries at ten inns. These small tales belong to the addon. Each
-- interview can be heard first, and only the last ending needs all three.
-- Each ending keeps the original wording for older saves. The heard exchange
-- is available once the player has heard that ending's witness in full.
local P = RPGDialogueAPI:Pack("rpgd.world")

-- Kharanos, Dun Morogh
P:Mystery {
  id = "belm_knock", title = "Three Knocks Below", host = "belm",
  name = "Innkeeper Belm", place = "Kharanos, Dun Morogh",
  when = { faction = "Alliance", minLevel = 5 },
  ask = "Who's knocking under the floorboards?",
  opening = "Every night at last orders somebody knocks three times from inside the cellar. Jarven swears he's down there alone, an' last night the whole taproom knocked back. Ye'll be wantin' a room well away from the stairs.",
  accept = "I'll find out who's answering your last call.",
  leads = "Jarven keeps the cellar, Gremlock has the kitchen over it, an' Shelby can hear the racket clear out in the stables. See what those three make of it.",
  later = "I'll keep a pair of thick woollen socks by yer pillow for yer ears.",
  weigh = "I think I know what to do about the knocking, Belm.",
  question = "I've a carpenter here with a hammer an' a room full of folk who'd pay good coin tae hear it again. What am I tae tell him?",
  witnesses = {
    {
      npc = "dm_jarven", name = "Jarven Thunderbrew",
      ask = "Have you seen anyone near the casks at last orders?",
      first = "I stood wi' my back tae the only door, an' the knock came up through the soles of my boots. I near bit through the stem of my pipe.",
      probe = "Where were you standing when you felt it?",
      detail = "I was on the iron plate over the old drain. There's a copper pipe runs through it, an' that pipe was hot enough tae singe my cuff.",
      recap = "Jarven felt the drain plate jump beneath his boots.",
      hint = "Take the cellar stairs down tae Jarven. He'll tell ye more if ye leave the jokes about the ale up here.",
      extra = {
        when = { class = "WARRIOR" },
        ask = "Did the iron ring like a shield struck square?",
        reply = "Aye, an' the last blow rang longest, as though whatever struck it had finally sprung free.",
      },
    },
    {
      npc = "mf_gremlock", name = "Gremlock Pilsnor",
      ask = "What goes down your drain at closing time?",
      first = "The water from my great kettle goes down there, hot enough tae strip the fat from the sides. I pour it in three goes or I scald my shins.",
      probe = "Have you ever emptied it earlier?",
      detail = "We closed early for a wedding once. The knocks came at noon, right in the middle of the vows, an' the bride took it for her father's blessing.",
      recap = "Gremlock can make it happen at noon just by emptyin' his kettle.",
      hint = "Ask Gremlock in the kitchen what he does when the last plate goes back.",
      extra = {
        when = { profession = "Cooking" },
        ask = "Does a cold rinse make the same noise?",
        reply = "I tried it when I spoiled a batch of custard. The pipes took it without a word, which is more than Belm did.",
      },
    },
    {
      npc = "dm_shelby", name = "Shelby Stoneflint",
      ask = "Do the beasts hear the knocking from the inn?",
      first = "My old ram gets up just before it starts. He likes tae stand where the drain comes out, wi' his nose in the steam.",
      probe = "What comes out of the drain before the steam?",
      detail = "There's a wee iron flap at the mouth that freezes fast. It lifts a finger's breadth twice, then springs wide an' knocks the stone a third time.",
      recap = "Shelby saw a frozen flap lift three times out by the stable.",
      hint = "Shelby's out wi' the beasts. If the knock travels that far, her old ram will know.",
      extra = {
        when = { race = "Dwarf" },
        ask = "Does the hinge take the same grease we use on ram tack?",
        reply = "It does, an' I've a pot handy. The trouble is persuadin' the ram tae let me near it.",
      },
    },
  },
  endings = {
    {
      id = "quiet", npc = "dm_jarven",
      text = "Have the carpenter see to the drain. Your guests need sleep.",
      reply = "I'll put him tae work now, an' if the knockin' stops I'll give poor Jarven the quietest room upstairs.",
      heard = {
        text = "Jarven nearly burned his sleeve. Fix that hot pipe before someone gets hurt.",
        reply = "Aye, the carpenter can start at the drain. I'll give Jarven a quiet room upstairs while the hammering lasts.",
      },
      fx = { affinity = 1, standing = { kharanos = 1 } },
      journal = {
        first = "I asked Belm to give his guests a quiet night.",
        third = "{name} asked Belm to silence the knocking in the cellar.",
      },
      echo = {
        priority = 110, text = "I slept through last orders for the first time in years. Belm had tae come down an' rattle the door.",
        ask = "Did the silence take some getting used to?",
        reply = "I woke at dawn wi' my knuckles against the wall. Seems I'd got fond of answerin' the old thing.",
      },
    },
    {
      id = "last_call", npc = "mf_gremlock",
      text = "Let the three knocks call last orders for you.",
      reply = "I'll give the carpenter a pint to sit down. I've worn out two bells this winter an' the cellar's still in fine voice.",
      heard = {
        text = "Gremlock can close the bar just by emptying his kettle. Let him.",
        reply = "I'll tell him before the supper rush. I'd hate for him to close the bar at noon during another wedding.",
      },
      fx = { affinity = 1, standing = { kharanos = 1 } },
      journal = {
        first = "I made the cellar knocks the last call at the Thunderbrew.",
        third = "{name} gave Belm a new way to call last orders.",
      },
      echo = {
        priority = 110, text = "Belm's put me in charge of last orders without so much as a copper more in my pay. Ye might have warned me.",
        ask = "Can you close the bar when you like now?",
        reply = "Aye, an' last night I closed it before the singing reached the verse about the cook.",
      },
    },
    {
      id = "thaw", npc = "dm_shelby", all = true,
      text = "Free the frozen flap and hang a little bell where the steam lifts it.",
      reply = "I'll have the carpenter swing the bell out over the snow. We'll hear when the drain runs free an' know tae fetch hot water when it doesn't.",
      heard = {
        text = "Free the frozen flap. Hang a bell so we can hear it open.",
        reply = "I'll hang it where the steam lifts the flap. If we pour hot water down the drain and hear nothing, we'll know it's frozen again.",
      },
      fx = { affinity = 1, standing = { kharanos = 2 } },
      journal = {
        first = "I turned a frozen drain into a warning bell for Kharanos.",
        third = "{name} helped Belm give the frozen drain a bell.",
      },
      echo = {
        priority = 110, text = "The little bell stayed silent this mornin', so we cleared the ice before the kitchen flooded. Ye should have seen who raised the alarm.",
        ask = "Did your old ram notice first?",
        reply = "He came right into the inn an' butted Gremlock in the knees, which is brave work even for a ram.",
      },
    },
  },
}

-- Dolanaar, Teldrassil
P:Mystery {
  id = "keldamyr_lamps", title = "The Darkest Bend", host = "keldamyr",
  name = "Innkeeper Keldamyr", place = "Dolanaar, Teldrassil",
  when = { faction = "Alliance", minLevel = 5 },
  ask = "Why is that one lamp turned to the wall?",
  opening = "The lamp at the bend below my inn keeps going dark. Each time I relight it someone turns the opening toward the tree, and the travelers who most need a light are the very ones who ask me to leave it be.",
  accept = "I'll ask the people who use that road.",
  leads = "Amara walks it under escort, Shalomon made the frame and Zarrin takes his baskets down it before dawn. They may see something I cannot see from this doorstep.",
  later = "I can wait until the moon has made another crossing.",
  weigh = "I'd like to try something with that lamp before anyone falls.",
  question = "A traveler should be able to find my door, yet I have no wish to blind anyone on the way. Where would you have the light fall?",
  witnesses = {
    {
      npc = "zarrin", name = "Zarrin",
      ask = "How do you find your way with a basket in each hand?",
      first = "I look for the small pale caps that grow along the bank. My mother taught me which were fit for the pot and which were better left to light the way.",
      probe = "Are there any at the bend below the inn?",
      detail = "They grow in two rows there, one on each side of the drop. Stand facing the flame and you lose sight of both.",
      recap = "Zarrin has seen the pale caps vanish in the glare.",
      hint = "Zarrin walks that bend with both hands full. Ask what guides his feet when he cannot carry a lamp.",
      extra = {
        when = { profession = "Herbalism" },
        ask = "Do the caps grow on living wood?",
        reply = "They only grow on fallen branches. That is how I know where the bank has crumbled since my last walk.",
      },
    },
    {
      npc = "shalomon", name = "Shalomon",
      ask = "Can the lamp turn in the wind?",
      first = "It takes a firm hand to turn that collar. I put a spring beneath it after a winter gale sent the flame dancing across the road.",
      probe = "Has the collar been damaged?",
      detail = "Someone has polished the inside of the hood until it shines like silver. Turn it against the bark and a fine line of light falls straight down the trunk.",
      recap = "Shalomon says the hood was polished to cast a line of light down the bark.",
      hint = "Shalomon works with metal all day. Show him how the hood catches the light.",
      extra = {
        when = { race = "NightElf" },
        ask = "Could you work a crescent into the hood?",
        reply = "I can cut it so the lower tip catches the flame. You would see the crescent from the inn even in mist.",
      },
    },
    {
      npc = "amara", name = "Moon Priestess Amara",
      ask = "What happens when you meet the lamp on the road?",
      first = "For a few breaths after I pass it I see a little sun wherever I turn. A few breaths are a long time on a road where the Gnarlpine lie in wait.",
      probe = "Who turns it toward the tree?",
      detail = "I turn it when I pass that way. The light on the trunk lets my escort see the turn and the darkness beyond it at the same time.",
      recap = "Amara turns the lamp herself so her escort can see beyond the bend.",
      hint = "Look for Amara on the road toward Darnassus. She must think about the safety of her escort as well as her own.",
      extra = {
        when = { class = "DRUID" },
        ask = "Do the nightsabers lose the trail there too?",
        reply = "They lower their heads and follow the scent of the rider ahead. The first beast has no such comfort.",
      },
    },
  },
  endings = {
    {
      id = "high", npc = "shalomon",
      text = "Raise the lamp so its flame is above a traveler's eyes.",
      reply = "We have a high bough that reaches out over the road. I shall need a longer ladder and a steadier hand than mine.",
      heard = {
        text = "That polished hood throws light a long way. Raise it above our eyes.",
        reply = "There's a branch over the road that would do nicely. I shall ask Shalomon for a chain so I can reach the wick.",
      },
      fx = { affinity = 1, standing = { dolanaar = 1 } },
      journal = {
        first = "I asked Keldamyr to raise the lamp above the road.",
        third = "{name} found a higher branch for the lamp in Dolanaar.",
      },
      echo = {
        priority = 110, text = "I made a chain for the high lamp. Keldamyr can lower it to trim the wick without risking his neck.",
        ask = "Does he still climb the ladder?",
        reply = "He tells me he only climbs it to look at the stars. I have noticed he takes a spare wick with him.",
      },
    },
    {
      id = "dark", npc = "zarrin",
      text = "Let the bend stay dark. Keep a light here at your door.",
      reply = "Then I shall stand beside it when the mist gathers. A voice carries a good deal farther than a flame on such nights.",
      heard = {
        text = "I trust those glowing mushrooms more than that lamp. Light the inn instead.",
        reply = "Then I shall sing from the doorway when the mist comes down. My guests will find me, however poor their opinion of my singing.",
      },
      fx = { affinity = 1, standing = { dolanaar = 1 } },
      journal = {
        first = "I left the bend dark and the door of the inn bright.",
        third = "{name} asked Keldamyr to light the door instead of the bend.",
      },
      echo = {
        priority = 110, text = "I heard Keldamyr singing in the mist before I could see the inn. For a moment I thought I was walking home to my mother's hearth.",
        ask = "Did she know the same song?",
        reply = "She knew six more verses. I taught him the first of them over breakfast.",
      },
    },
    {
      id = "bark", npc = "amara", all = true,
      text = "Turn the polished hood toward the trunk and leave the little caps in shadow.",
      reply = "I have been undoing the work of a priestess every evening. Tonight I shall turn the lamp for her and walk down to see the road she sees.",
      heard = {
        text = "Amara needs her night sight. Turn the lamp toward the tree as she does.",
        reply = "And every night I have been turning it back. I shall walk that bend with her tonight and see what I have been missing.",
      },
      fx = { affinity = 1, standing = { dolanaar = 2 } },
      journal = {
        first = "I kept the flame off the road so the pale caps could guide travelers.",
        third = "{name} helped Keldamyr light the bend without hiding the glow of the caps.",
      },
      echo = {
        priority = 110, text = "I passed Keldamyr on the road last night. He was on his knees beside a row of luminous caps with a little brush in his hand.",
        ask = "What was he brushing away?",
        reply = "A drift of leaves had hidden the edge of the bank. This morning I saw two small brushes hanging beside the lamp.",
      },
    },
  },
}

-- Sentinel Hill, Westfall
P:Mystery {
  id = "heather_arrows", title = "The Blunt Arrow", host = "heather",
  name = "Innkeeper Heather", place = "Sentinel Hill, Westfall",
  when = { faction = "Alliance", minLevel = 10 },
  ask = "Who shot an arrow through your shutters?",
  opening = "It came in just before dawn with a strip of red cloth on the shaft. I was about to call the militia when I saw the head was a wine cork. This is the third one, and each time a family comes up the hill before breakfast.",
  accept = "I'll see what those red strips mean.",
  leads = "Ask Scout Riell what she saw from the tower. Thor was up with the gryphons, and William MacGregor down by the bows might know the work.",
  later = "I'll keep the shutters open a little wider in the meantime.",
  weigh = "Heather, let's get those families in without anyone drawing a sword.",
  question = "If the next arrow strikes a sentry he'll follow it home with a drawn sword. How do I keep that from happening?",
  witnesses = {
    {
      npc = "macgregor", name = "William MacGregor",
      ask = "Do you know the shafts with red cloth tied to them?",
      first = "I cut those for children to practice with. The feathers are clipped so they can't fly much farther than the end of a field.",
      probe = "How close would the archer have to stand?",
      detail = "Right here on the hill. I found a handful of cork shavings behind the wall where the farm road comes in.",
      recap = "William says the archer stood just inside our wall.",
      hint = "William can tell how far a shaft has flown by the way it sits in the wood. He makes the militia's bows.",
      extra = {
        when = { class = "HUNTER" },
        ask = "Which hand knotted the fletching?",
        reply = "The twist tells me it was a left hand. I teach them to tie the knot where it won't catch the bowstring.",
      },
    },
    {
      npc = "riell", name = "Scout Riell",
      ask = "What's moving on the road when the arrow flies?",
      first = "Every time I've seen a little party coming in from the farms. They send someone running ahead while the rest keep to the ditch.",
      probe = "Why don't they call up to the tower?",
      detail = "They tried that once. A voice carries both ways across these fields, and three red masks came out to see who was calling.",
      recap = "Riell saw what happened the last time a family called out from the road.",
      hint = "Scout Riell keeps watch from above. Ask what happens down on the farm road before I hear the shutter rattle.",
      extra = {
        when = { class = "PALADIN" },
        ask = "Could a shield cover them on the last stretch?",
        reply = "It could, if we knew when to send one down. I'd volunteer for the walk myself.",
      },
    },
    {
      npc = "thor", name = "Thor",
      ask = "Do the gryphons stir before the cork hits the inn?",
      first = "They stir at the flutter of the rag. I've taken to saving the strips, since they're clean and soft enough to bind a sore leg.",
      probe = "Are the strips all the same size?",
      detail = "I laid them out together yesterday. There were two short ones the day two folk came in, then a long one with three knots when three children needed beds.",
      recap = "Thor's been counting knots on those red strips, and they match the number of beds we need.",
      hint = "Thor sees the cloth before the wind carries it away. You'll find him with the gryphons.",
      extra = {
        when = { profession = "First Aid" },
        ask = "Have you seen that sort of cloth on a bandage?",
        reply = "Aye, the women down on the farms tear it from old sheets. See the blue stitching along the edge?",
      },
    },
  },
  endings = {
    {
      id = "runner", npc = "riell",
      text = "Post someone at the wall to take a quiet word from the runner.",
      reply = "I'll take the first watch myself. There's a sheltered place at the wall where I can sit and shell peas till morning.",
      heard = {
        text = "Shouting drew three red masks. Have someone meet the runner at the wall.",
        reply = "I'll sit there myself with a basket of peas to shell. A child can whisper in my ear without a soul on the road hearing.",
      },
      fx = { affinity = 1, standing = { sentinel_hill = 1 } },
      journal = {
        first = "I arranged for a quiet welcome at the wall on Sentinel Hill.",
        third = "{name} helped Heather meet families at the wall on Sentinel Hill.",
      },
      echo = {
        priority = 110, text = "I saw Heather walking up the hill with a child asleep against her shoulder. She'd left a basket by the gate.",
        ask = "Did anyone bring her basket back?",
        reply = "I did, after I finished the peas. I've sat enough lonely watches to know the value of a little company.",
      },
    },
    {
      id = "target", npc = "macgregor",
      text = "Hang an old sack outside for the archer to aim at.",
      reply = "I've a sack of spoiled oats that will stop a cork nicely. I'll sew a bright patch on it where the little ones can see.",
      heard = {
        text = "I'd trust a cork arrow against a sack of oats. Hang one outside.",
        reply = "I've got some spoiled oats in the back. I'll sew a bright patch on the sack and show the children where to aim.",
      },
      fx = { affinity = 1, standing = { sentinel_hill = 1 } },
      journal = {
        first = "I gave the blunt arrows a safer place to land.",
        third = "{name} found a safer target for the cork-tipped arrows.",
      },
      echo = {
        priority = 110, text = "That sack outside the inn is getting to be quite a test of my pupils' accuracy. I had to set a rule about shooting before dawn.",
        ask = "How can you tell a warning from a practice shot?",
        reply = "The children begged a bit of yellow cloth from Heather. They'll leave the red for the folk on the road.",
      },
    },
    {
      id = "knots", npc = "thor", all = true,
      text = "Hang knotted strips at the wall so Heather knows how many beds to make.",
      reply = "I'll show the runners where to tie them. I can count knots in the dark, and nobody on the road need see a thing.",
      heard = {
        text = "Keep the knots for counting beds. Tie the strips to the wall instead.",
        reply = "I'll teach the children a knot I can count by touch. I can have their beds ready before anyone on the road sees a light.",
      },
      fx = { affinity = 1, standing = { sentinel_hill = 2 } },
      journal = {
        first = "I helped the farm families ask for beds with a strip of knotted cloth.",
        third = "{name} taught Heather to count the beds needed by the knots on a strip of cloth.",
      },
      echo = {
        priority = 110, text = "The strip at the wall had five knots this morning. By the time the family arrived Heather had five bowls laid out and a cradle warming by the hearth.",
        ask = "How did she know to bring a cradle?",
        reply = "The last knot was tied with a little blue ribbon. She'd sewn it on the child's first blanket herself.",
      },
    },
  },
}

-- Lakeshire, Redridge Mountains
P:Mystery {
  id = "brianna_fiddle", title = "A Penny for the Fiddler", host = "brianna",
  name = "Innkeeper Brianna", place = "Lakeshire, Redridge Mountains",
  when = { faction = "Alliance", minLevel = 15 },
  ask = "Who earned the pennies in that empty fiddle case?",
  opening = "Someone's paying our old fiddler again, though he took his bow and went home to Stormwind a month ago. The case was empty when I went to bed. This morning there were seven pennies and a request for a reel.",
  accept = "I'll ask who heard music last night.",
  leads = "Darcy had the late tables. Foreman Oslow brought his men up from the bridge, and Verner Osgood came to fix a hinge just as I went upstairs.",
  later = "I'll put the pennies somewhere safe till we know who earned them.",
  weigh = "Before you spend those pennies, hear me out.",
  question = "There's another request in the case, this time for a wedding tune. If I keep taking their pennies I ought to give them a dance. Who shall I pay?",
  witnesses = {
    {
      npc = "darcy", name = "Darcy",
      ask = "Did anyone play for the late tables?",
      first = "I heard a reel clear as day and saw a pair of muddy boots trying to dance it under the table. When I went looking for the fiddler the tune stopped.",
      probe = "What were you doing before you went looking?",
      detail = "I was drawing a wet cloth along the rail. It squeaks something dreadful where the varnish has worn thin, so I try to keep time with the men outside.",
      recap = "Darcy keeps time on the rail with a wet cloth.",
      hint = "Darcy was seeing to the tables after I went up. Ask what she was doing when the music stopped.",
      extra = {
        when = { race = "Human" },
        ask = "Was it the reel they dance at the harvest in Elwynn?",
        reply = "My aunt taught me the steps in Goldshire. She'd have boxed my ears for getting the turn wrong last night.",
      },
    },
    {
      npc = "oslow", name = "Foreman Oslow",
      ask = "Do your men sing at the end of a shift?",
      first = "If I've any breath left I call the strokes while we haul the last timbers in. The lads say I only know one tune, but they pull together to it.",
      probe = "How many people were on the last rope?",
      detail = "There were seven of us, and we each left a penny at the inn. That high sweet note coming back over the water kept us on our feet.",
      recap = "Oslow and his six men each paid a penny for the tune they heard over the water.",
      hint = "Oslow keeps count of the hands working on the bridge. I'd be curious how many came in for a drink.",
      extra = {
        when = { class = "WARRIOR" },
        ask = "Could your call keep a company in step?",
        reply = "It kept a company of half-drowned carpenters together through a rainstorm. I'd wager it would do for soldiers.",
      },
    },
    {
      npc = "verner", name = "Verner Osgood",
      ask = "What did you use to fix the hinge upstairs?",
      first = "I had to make a spring of a strip of scrap. The door sings a little when it closes now, but at least it stays shut.",
      probe = "Can you hear that spring from the taproom?",
      detail = "Aye, when Darcy rubs that rail the spring takes up the note and holds it. I put my hand on it halfway through the tune and seven voices groaned.",
      recap = "Verner can stop the music with one hand on the spring upstairs.",
      hint = "Verner came over from the forge with a bag of tools that night. Ask him what he left behind.",
      extra = {
        when = { profession = "Blacksmithing" },
        ask = "Could you tune it with a file?",
        reply = "Take a hair off the free end and the note goes up. Take too much and Brianna has to buy another hinge.",
      },
    },
  },
  endings = {
    {
      id = "hands", npc = "darcy",
      text = "Give the pennies to Darcy. She kept the men dancing.",
      reply = "I shall let her tell me where to send a fiddler for the wedding. She's got a better ear for the work than anyone I know.",
      heard = {
        text = "Darcy played a dance tune with a wet rag. Pay the woman.",
        reply = "I shall give her the lot. I'd like to see what she can do with a pair of dancing shoes.",
      },
      fx = { affinity = 1, standing = { lakeshire = 1 } },
      journal = {
        first = "I asked Brianna to pay Darcy for the music at the inn.",
        third = "{name} saw that Darcy was paid for the music in Lakeshire.",
      },
      echo = {
        priority = 110, text = "I bought a pair of dancing shoes with the pennies and a little of my own money. I've a blister the size of a plum and a date for the wedding.",
        ask = "Who's taking you to the dance?",
        reply = "The lad with the muddy boots, if he can get them clean. I gave him my best cloth.",
      },
    },
    {
      id = "supper", npc = "oslow",
      text = "Put the pennies toward supper for the bridge crew.",
      reply = "I'll set a long table by the window. If the men can get through a whole meal without drumming on it I'll give them pudding as well.",
      heard = {
        text = "Seven men paid a penny each. I'd feed all seven at one table.",
        reply = "I'll set it by the window so they can see their bridge. If they can keep from drumming on the table through supper, I'll make them a pudding.",
      },
      fx = { affinity = 1, standing = { lakeshire = 1 } },
      journal = {
        first = "I put the fiddler's pennies toward a supper for the bridge crew.",
        third = "{name} spent the fiddler's pennies on supper for Oslow's crew.",
      },
      echo = {
        priority = 110, text = "Brianna fed us like lords last night. We nearly lost our pudding when the fellow at the end reached for a spoon in each hand.",
        ask = "What did he want two spoons for?",
        reply = "He says he meant to pass one down the table. I've heard him play those spoons and I know better.",
      },
    },
    {
      id = "instrument", npc = "verner", all = true,
      text = "Have Verner put a spring on the rail. Darcy can play to Oslow's call.",
      reply = "I can see the sign above the door already. Folks will come all the way from Stormwind to dance to the finest banister in Redridge.",
      heard = {
        text = "Verner found the note. Have him fit a spring to the rail for Darcy.",
        reply = "I'll ask Oslow to call the beat while Darcy plays. I'd better move the tables before seven men in work boots start dancing.",
      },
      fx = { affinity = 1, standing = { lakeshire = 2 } },
      journal = {
        first = "I helped Darcy play a wedding tune on the rail at the inn.",
        third = "{name} found a way for Darcy and the bridge crew to play a wedding reel.",
      },
      echo = {
        priority = 110, text = "It took me three springs to get the high note sweet enough for Darcy. The bride came in for a listen and asked me for a second one.",
        ask = "Is she planning to play along?",
        reply = "She wants it on her front door so she'll hear the wedding tune every time her husband comes home.",
      },
    },
  },
}

-- Razor Hill, Durotar
P:Mystery {
  id = "grosk_shields", title = "The Borrowed Shields", host = "grosk",
  name = "Innkeeper Grosk", place = "Razor Hill, Durotar",
  when = { faction = "Horde", minLevel = 5 },
  ask = "Why are all those shields tied to the bedposts?",
  opening = "Twice now a grunt's woken to find his shield gone. By sunrise it comes back scrubbed clean, with fresh scratches on the rim and the straps a hole tighter. Some of my guests sleep with a hand on their axes now.",
  accept = "I'll find out where the shields go.",
  leads = "Dwukk knows every dent in a shield. Grimtak starts work while the stars are out, and Rawrk was binding a man's hand here last night.",
  later = "They can keep the cords for another night. I've plenty left.",
  weigh = "Grosk, I know how to keep that grunt out of a fight.",
  question = "One of the grunts means to lie awake and catch whoever comes for his shield. I'd like a better plan before he draws blood.",
  witnesses = {
    {
      npc = "dwukk", name = "Dwukk",
      ask = "How would you make scratches like these on a shield?",
      first = "You'd drag it over rough stone, on its edge, with a fair weight hanging from the grips. I've hammered the same bend out of three rims this week.",
      probe = "Why would anyone draw the straps so tight?",
      detail = "Two grips drawn together make a handle a small hand can close around. Try it and you'll find you can carry the thing like a bucket.",
      recap = "Dwukk says a small hand could carry a shield with the grips drawn tight.",
      hint = "Show Dwukk the marks beside the grips. He teaches the young smiths how to read a piece of iron.",
      extra = {
        when = { race = "Orc" },
        ask = "Our young carry their first shields that way. Are these training marks?",
        reply = "A young orc learning to block leaves the paint on the rim and knocks it off the boss. This paint's worn clean around the edge.",
      },
    },
    {
      npc = "grimtak", name = "Grimtak",
      ask = "What passes your block before the sun comes up?",
      first = "I hear a scrape, then a grunt, then another scrape. Yesterday a girl came past with a bundle of rags tied up in a hide, and she stopped to catch her breath at every step.",
      probe = "Where did she take the bundle?",
      detail = "She was bound for the barracks. She traded me a clean strip of linen for a length of rawhide and asked how much weight it would take.",
      recap = "Grimtak saw a girl hauling a heavy bundle to the barracks.",
      hint = "Go to the butcher's block before Grimtak starts chopping. Once he gets going you could march a whole warband past him.",
      extra = {
        when = { class = "HUNTER" },
        ask = "Were there drag marks like a hunter hauling a carcass?",
        reply = "Aye, I saw two lines in the dust the width of a boar apart. Whatever she dragged had a round belly and a hard skin.",
      },
    },
    {
      npc = "rawrk", name = "Rawrk",
      ask = "What have you been using for bandages lately?",
      first = "I'll use whatever I can lay hands on. My youngest pupil washes the used linen and carries it back wet before the dust gets up.",
      probe = "How does she carry so much wet linen?",
      detail = "She slings it between two shields, one inside the other to keep it clean. I told her to borrow mine, and I see now I should have shown her which one it was.",
      recap = "Rawrk's pupil borrows shields to keep the sand out of her washing.",
      hint = "Try the barracks. Rawrk knows which of the grunts are nursing sore hands.",
      extra = {
        when = { profession = "First Aid" },
        ask = "Would a second wrapping keep the sand out?",
        reply = "It would, if we could spare the cloth. The dust gets into every fold before a wet bandage has crossed the yard.",
      },
    },
  },
  endings = {
    {
      id = "stand", npc = "dwukk",
      text = "Keep the shields under guard on a rack by the door.",
      reply = "I'll give the grunts a turn each at the rack. If anybody wants to borrow a shield they'll have to ask the owner face to face.",
      heard = {
        text = "Two grips make a carrying handle. Guard the shields before everyone starts borrowing them.",
        reply = "I'll put a rack beside the door and give each grunt a turn watching it. Anyone who wants a shield can ask.",
      },
      fx = { affinity = 1, standing = { razor_hill = 1 } },
      journal = {
        first = "I helped Grosk set a watch over his guests' shields.",
        third = "{name} arranged a watch over the shields at Razor Hill.",
      },
      echo = {
        priority = 110, text = "A grunt came to the forge to tell me his shield was safe on Grosk's rack. He'd been standing guard over it with a split haft on his axe.",
        ask = "Did you get him to leave the axe with you?",
        reply = "He brought the whole rack down and stood beside the forge while I worked. I admire his devotion.",
      },
    },
    {
      id = "loan", npc = "grimtak",
      text = "Leave a pair of old shields beside the door for anyone to borrow.",
      reply = "I've two dented ones under the stairs that won't turn a blade anymore. I'll paint my mark on them so they find their way back.",
      heard = {
        text = "That girl needs help carrying her load. Leave two battered shields out for her.",
        reply = "I've got a pair under the stairs that won't stop a blade. I'll put my mark on them so everyone knows they're mine to lend.",
      },
      fx = { affinity = 1, standing = { razor_hill = 1 } },
      journal = {
        first = "I found a use for two old shields in Grosk's storeroom.",
        third = "{name} persuaded Grosk to lend out a pair of old shields.",
      },
      echo = {
        priority = 110, text = "Those old shields passed my block three times this morning. On the last trip one came back full of onions.",
        ask = "Did you buy any?",
        reply = "I took the lot. I've been trying to get someone to fetch them for a week.",
      },
    },
    {
      id = "litter", npc = "rawrk", all = true,
      text = "Have Dwukk rivet two grips to a covered carrier for Rawrk's pupil.",
      reply = "I've a broken chest with a good lid, and the bottom would make a fine pair of runners. She can haul her washing without borrowing half the garrison.",
      heard = {
        text = "Give Rawrk's pupil a covered box for the washing, with grips she can reach.",
        reply = "I've got an old chest with a good lid. Dwukk can fit the handles and a pair of runners so she can slide it over the sand.",
      },
      fx = { affinity = 1, standing = { razor_hill = 2 } },
      journal = {
        first = "I found Rawrk's pupil a covered carrier for her bandages.",
        third = "{name} helped Rawrk's pupil carry clean linen without borrowing shields.",
      },
      echo = {
        priority = 110, text = "My pupil brought the linen in without a speck of sand on it. She had me put my hand inside the box before she showed me what else she'd made.",
        ask = "What had she added to the box?",
        reply = "She fitted a little rack for splints beneath the lid. She measured it against her own arm, so we'd best keep the bigger grunts out of trouble.",
      },
    },
  },
}

-- Bloodhoof Village, Mulgore
P:Mystery {
  id = "kauth_tracks", title = "Tracks in the Ash", host = "kauth",
  name = "Innkeeper Kauth", place = "Bloodhoof Village, Mulgore",
  when = { faction = "Horde", minLevel = 5 },
  ask = "What made the tracks around your hearth?",
  opening = "I smooth the ash when the last guest has gone to bed. For three mornings I have found the print of a little hoof beside a dog's paw, both facing the cold fire. No one has heard a thing.",
  accept = "I'll ask who comes here before dawn.",
  leads = "Ahab Wheathoof knows the dogs by the lake. Harb Clawhoof keeps the kodo, and Pyall is usually the first to stir the embers.",
  later = "There is no hurry. I shall leave the ash untouched for a while.",
  weigh = "I've been thinking about those little feet near the fire.",
  question = "I found the prints again today, closer to the coals. I would welcome the company if I knew how to keep those little feet from harm.",
  witnesses = {
    {
      npc = "ahab", name = "Ahab Wheathoof",
      ask = "Has a dog been coming to Kauth's hearth at night?",
      first = "My Kyle comes home with ash in the long hair under his chin. He likes the warmth, but lately he slips away even after the fire has gone cold.",
      probe = "Which way does he go when he leaves you?",
      detail = "He runs to the kodo pens and lies down by the lowest rail. Sometimes a little grey nose comes through and pushes his ear aside.",
      recap = "Ahab's dog goes down to the kodo pens before he visits my hearth.",
      hint = "Ahab can follow his dog's wanderings from the lake all the way to my door. Ask where he stops along the way.",
      extra = {
        when = { class = "DRUID" },
        ask = "Does he invite the calf to follow him?",
        reply = "He sets his forepaws low and his tail high, then looks over his shoulder every few steps. You seem to know the invitation.",
      },
    },
    {
      npc = "harb", name = "Harb Clawhoof",
      ask = "Is a calf small enough to slip under your fence?",
      first = "One was born small enough to sleep beneath her mother's chin. She will go through the rails if she hears a sound she knows.",
      probe = "What sound brings her out at night?",
      detail = "She listens for the click of a dog's claws on hard ground. She lost her sight to a fever, and now she keeps her nose against his flank when she walks.",
      recap = "Harb's little calf has lost her sight and follows the sound of a dog's feet.",
      hint = "Go to the kodo pens while Harb is there. He can tell you which of his herd is small enough to make that print.",
      extra = {
        when = { race = "Tauren" },
        ask = "Can she find the herd by the sound of our bells?",
        reply = "She knows the deep bell her mother wears. I have seen her lift both ears when it sounds across the water.",
      },
    },
    {
      npc = "pyall", name = "Pyall Silentstride",
      ask = "What do you find when you stir the hearth at dawn?",
      first = "I find two hollows side by side in the ash. There is a little salt at the bottom of one, though I keep my salt in a covered jar.",
      probe = "Where would salt come from at a cold hearth?",
      detail = "A piece of the old salt lick broke off when we moved it. I can feel a corner of it under the hearthstone, warm long after the last ember dies.",
      recap = "Pyall found a piece of warm salt beneath the hearthstone.",
      hint = "Pyall tends the first fire of the day. Ask what he finds when he moves the cold ash aside.",
      extra = {
        when = { profession = "Cooking" },
        ask = "Could the salt have drawn the damp from the floor?",
        reply = "Taste this grain and you will know. It carries the sharpness of the earth after rain, and none of the smoke of my fire.",
      },
    },
  },
  endings = {
    {
      id = "screen", npc = "pyall",
      text = "Set a low guard around the coals and leave the visitors a warm spot.",
      reply = "I can bend a ring of green willow well back from the flames. The little ones may sleep against it without rolling into the fire.",
      heard = {
        text = "The salt keeps drawing them back. Fence off the coals so they can stay.",
        reply = "I'll bend some willow into a low fence well away from the flames. There will be room beside it for two warm noses.",
      },
      fx = { affinity = 1, standing = { bloodhoof = 1 } },
      journal = {
        first = "I asked Kauth to guard the coals for the little visitors.",
        third = "{name} helped Kauth shelter the animals at the hearth.",
      },
      echo = {
        priority = 110, text = "The willow ring has made a fine backrest for a tired cook. I sat down beside it before dawn and had to share my blanket.",
        ask = "Which visitor took your blanket?",
        reply = "I felt a cool nose beneath my arm and a very long tongue across my cheek. I have never known a dog with breath quite so sweet as grass.",
      },
    },
    {
      id = "yard", npc = "ahab",
      text = "Lay a bed of straw under the eaves and close the door at dusk.",
      reply = "I shall put it where the wall holds the heat of the hearth. They will have the whole sky above them when they wake.",
      heard = {
        text = "Kyle and his little friend need a bed. Put straw under the eaves.",
        reply = "I'll lay it against the warm wall outside and shut the door at dusk. They can sleep there together as long as they like.",
      },
      fx = { affinity = 1, standing = { bloodhoof = 1 } },
      journal = {
        first = "I made room under the eaves for Kauth's night visitors.",
        third = "{name} found a warm place under the eaves for Kauth's visitors.",
      },
      echo = {
        priority = 110, text = "I went looking for Kyle this morning and found him sound asleep in that straw. There was a great mound beside him that rose and fell as he breathed.",
        ask = "Were they sharing the bed?",
        reply = "The calf had curled herself about him so closely I had to whistle twice before he could find his feet.",
      },
    },
    {
      id = "bell", npc = "harb", all = true,
      text = "Move the salt to the pen. Hang a little bell on Kyle's collar.",
      reply = "Then the calf can follow her friend home even through the long grass. I shall warm a flat stone for them before the night turns cold.",
      heard = {
        text = "The calf follows sounds. Give Kyle a bell and move the salt back outside.",
        reply = "I'll hang a little bell from his collar and set the salt in the pen. She'll be able to follow him through the long grass.",
      },
      fx = { affinity = 1, standing = { bloodhoof = 2 } },
      journal = {
        first = "I gave a blind calf a familiar sound to follow home.",
        third = "{name} helped a blind calf follow Kyle home by the sound of a bell.",
      },
      echo = {
        priority = 110, text = "I heard a little bell crossing the pasture this morning. Halfway to the pen it fell silent and the calf kept walking.",
        ask = "Had she learned the way?",
        reply = "She had heard her mother. The dog sat down to scratch his ear, and for once it was he who had to hurry to catch up.",
      },
    },
  },
}

-- Brill, Tirisfal Glades
P:Mystery {
  id = "renee_register", title = "The Man in Room Four", host = "renee",
  name = "Innkeeper Renee", place = "Brill, Tirisfal Glades",
  when = { faction = "Horde", minLevel = 5 },
  ask = "Why is room four entered twice in your book?",
  opening = "A man paid for that room the night before the plague reached us. Yesterday somebody paid for it again with the same bent coin, and my old guest's name appeared in the book in my own hand. I should remember writing it.",
  accept = "I'll ask around before you give out the key.",
  leads = "Coleman Farthing knew the man at the mill. Gretchen Dedmar sits where she can see my desk, and Angie Cilas has a distressingly good view through the window.",
  later = "An empty room has its virtues. It makes very little washing.",
  weigh = "Renee, I've been thinking about that second payment for room four.",
  question = "I've turned the book every way I can think of and the name is still there. What am I to do with a guest who has paid twice and never come upstairs?",
  witnesses = {
    {
      npc = "coleman", name = "Coleman Farthing",
      ask = "Who used to take room four at the Gallows' End?",
      first = "A carter from the mills took it on market nights. He kept a bent coin for choosing sides at dice, and he always insisted on the bed nearest the window.",
      probe = "Did he have anyone waiting for him in Brill?",
      detail = "His wife used to sit up here with the key in her lap. After the mills fell she kept the room another week, just in case.",
      recap = "Coleman remembers a carter with a bent coin and a wife who waited a week.",
      hint = "Coleman used to know every carter who came through the mills. He still comes in here to sit awhile.",
      extra = {
        when = { race = "Scourge" },
        ask = "Would you recognize him now?",
        reply = "If he had enough fingers left to turn that coin across his knuckles, I would know him in a crowd.",
      },
    },
    {
      npc = "gretchen", name = "Gretchen Dedmar",
      ask = "Did you see Renee writing in her book yesterday?",
      first = "I saw her warming the cover at the fire. The pages had stuck together, and she used the blade of a little knife to part them.",
      probe = "Was the second name there when she opened it?",
      detail = "I watched it come out as the paper dried. The letters run the wrong way, which I only noticed because I was reading them in the mirror.",
      recap = "Gretchen could read the second entry in a mirror, which rather narrows the field of suspects.",
      hint = "Gretchen has the seat nearest the fire. She watched me trying to dry the book yesterday.",
      extra = {
        when = { class = "MAGE" },
        ask = "Did the ink change when the page cooled?",
        reply = "It faded except where the old ink had bitten deepest. I suspect the dead have considerably less to do with this than the damp.",
      },
    },
    {
      npc = "tf_angie", name = "Angie Cilas",
      ask = "What passed through the window at Renee's desk yesterday?",
      first = "A draught came through strong enough to blow her book shut. I ought to charge Renee for keeping an eye on the place while she runs about looking for a latch.",
      probe = "Did you see anyone put down a coin?",
      detail = "I saw the coin drop out of the spine when the book struck the desk. It rolled straight into the saucer where she takes payment, like a good little customer.",
      recap = "Angie watched the coin fall out of the binding and into my saucer.",
      hint = "Angie has a view of this desk through the window. I'd be astonished if she missed so much as a sneeze.",
      extra = {
        when = { class = "ROGUE" },
        ask = "Could you have slipped the coin into the binding from outside?",
        reply = "With my reach I could have taken the saucer as well. I'd thank you to give me credit for a little ambition.",
      },
    },
  },
  endings = {
    {
      id = "hold", npc = "coleman",
      text = "Keep the room for another week in case the carter returns.",
      reply = "I'll turn down the bed by the window. If he does arrive I should like to ask him how he managed to travel so lightly.",
      heard = {
        text = "His wife gave him a week. Give him one more.",
        reply = "I'll keep the room another week. She used to hold that key so tightly you could read the number in her palm.",
      },
      fx = { affinity = 1, standing = { brill = 1 } },
      journal = {
        first = "I asked Renee to keep room four for one more week.",
        third = "{name} asked Renee to hold room four for a missing carter.",
      },
      echo = {
        priority = 110, text = "I carried a chair upstairs for Renee and sat by that window a while. You can see the very bend where the mill carts used to come into view.",
        ask = "Did you see anyone coming?",
        reply = "A cart went by with a wheel that needed greasing. I was halfway down the stairs to tell the driver before I remembered how long it had been.",
      },
    },
    {
      id = "open", npc = "tf_angie",
      text = "Give the room to the next traveler who comes in short of coin.",
      reply = "I've a young fellow asleep in the passage who qualifies on both counts. He has already paid for his breakfast with a very interesting tooth.",
      heard = {
        text = "That coin fell into your saucer. Let it buy a stranger a bed.",
        reply = "There's a young fellow asleep in the passage who would be glad of it. I'll wake him gently this time.",
      },
      fx = { affinity = 1, standing = { brill = 1 } },
      journal = {
        first = "I let a penniless traveler use the carter's room.",
        third = "{name} put the carter's second payment toward a stranger's bed.",
      },
      echo = {
        priority = 110, text = "Your traveler slept in room four with the curtains drawn tight. I had to go inside for the first time in months to find out who he was.",
        ask = "What did you learn?",
        reply = "He used to collect taxes. I went back out through the window before he could place me.",
      },
    },
    {
      id = "mirror", npc = "gretchen", all = true,
      text = "Hold your book to the mirror. See where the coin fits in the spine.",
      reply = "Of course the name rubbed off on the facing page. I have been keeping my own accounts backward for a day and a half and still they balance.",
      heard = {
        text = "Try Gretchen's mirror. Then see if the coin fits inside the binding.",
        reply = "There's the name, printed backward from the other page, and the coin fits the gap exactly. I owe my ghost an apology.",
      },
      fx = { affinity = 1, standing = { brill = 2 } },
      journal = {
        first = "I showed Renee how an old payment had fallen out of her book.",
        third = "{name} solved the second payment for room four with a mirror and a bent coin.",
      },
      echo = {
        priority = 110, text = "Renee has put the mirror over her desk now. She says she means to catch the next ghost in the act.",
        ask = "Has she caught one yet?",
        reply = "She caught me reading the ledger over her shoulder. I had grown rather fond of being invisible.",
      },
    },
  },
}

-- The Crossroads, The Barrens
P:Mystery {
  id = "boorand_banner", title = "A Flag for No Clan", host = "boorand",
  name = "Innkeeper Boorand Plainswind", place = "The Crossroads, The Barrens",
  when = { faction = "Horde", minLevel = 10 },
  ask = "Whose flag is flying from the inn?",
  opening = "No clan I know flies a square of hide with a blue corner and a white stripe. I took it down to mend a tear yesterday, and two caravans drove past us without stopping. This morning it was back.",
  accept = "I'll learn what the drivers see in that flag.",
  leads = "Kil'hala knows the stitching. Zargh had a good view of the road yesterday, and Devrak can tell you what a rider sees from above.",
  later = "The wind has claimed it for the moment. We can wait for a calmer day.",
  weigh = "I'd like to settle what that flag means before the next caravan arrives.",
  question = "Three drivers have asked me to raise it higher. A fourth wanted to know why I was inviting strangers into his camp. What message should we send them?",
  witnesses = {
    {
      npc = "kilhala", name = "Kil'hala",
      ask = "Who paid you to stitch a blue corner onto that hide?",
      first = "Three drivers brought me scraps and each paid for one seam. The blue corner was already there, sewn so loose I could slide a finger under it.",
      probe = "Why leave one corner loose?",
      detail = "There's a second patch underneath, brown as the dust. You can turn the corner over and tie it flat with one pull of the cord.",
      recap = "Kil'hala found a patch the color of dry earth beneath the blue.",
      hint = "Kil'hala can tell you how to turn a scrap of hide into a signal. Take a good look at the stitching.",
      extra = {
        when = { race = "Troll" },
        ask = "Is that the knot we use on sailcloth?",
        reply = "Aye, that be the same knot my uncle taught me on a pitching deck. It slips free even when the cord be wet.",
      },
    },
    {
      npc = "zargh", name = "Zargh",
      ask = "What did the caravans do when the flag came down?",
      first = "The first turned off for the well and the second put the young beasts in the middle of the herd. They cost me the sale of a very fine haunch between them.",
      probe = "What did they buy the last time the flag flew?",
      detail = "Water for the beasts and a slice of roast for each driver. The first thing they did was count the white stitches along the stripe.",
      recap = "Zargh saw the drivers count the stitches before they watered their beasts.",
      hint = "Try Zargh at his block. No other eyes in the Crossroads are so keen when a hungry traveler passes by.",
      extra = {
        when = { class = "SHAMAN" },
        ask = "Did the wind change before they turned aside?",
        reply = "It blew from the south all day. If they were following their noses they would have come straight to my fire.",
      },
    },
    {
      npc = "devrak", name = "Devrak",
      ask = "Can your riders see the flag from the air?",
      first = "A rider can count the white bars from halfway to Ratchet. Last week there were three, yesterday there was one, and the blue patch went brown at sundown.",
      probe = "What else changed at sundown?",
      detail = "We emptied the last trough just as the last free pen filled. A driver climbed up to turn the patch while I was still coiling the rope.",
      recap = "Devrak saw the patch turn brown when the last trough ran dry.",
      hint = "Climb up to the wind riders and ask Devrak what changes when the pens fill.",
      extra = {
        when = { race = "Skyborne" },
        ask = "Could I read the white bars while walking on air?",
        reply = "You'd see the top of the pole well enough on your way down. When you want to go back up for a second look, come see me.",
      },
    },
  },
  endings = {
    {
      id = "welcome", npc = "zargh",
      text = "Fly it high and keep one pen for late arrivals.",
      reply = "I shall move my own beasts near the fire. The drivers can have the long pen until the last of their young are asleep.",
      heard = {
        text = "The drivers count those stitches. Fly it high and save one pen for latecomers.",
        reply = "I can move my own beasts closer to the fire. I remember arriving here with tired young kodo long after the other herds had settled.",
      },
      fx = { affinity = 1, standing = { crossroads = 1 } },
      journal = {
        first = "I asked Boorand to reserve a pen for late caravans.",
        third = "{name} helped Boorand make room for late caravans.",
      },
      echo = {
        priority = 110, text = "A train pulled in so late I had nothing left to sell but the bones. The drivers bought the lot and taught me a trick with the marrow.",
        ask = "What was their trick?",
        reply = "They stood the bones upright in the coals with a sprig of grass in each. When the grass bent over, the marrow was ready.",
      },
    },
    {
      id = "private", npc = "kilhala",
      text = "Give the drivers a post of their own beside the pens.",
      reply = "Then nobody need mistake their signal for a claim on the inn. I have a straight pole left from my father's lodge that will serve them well.",
      heard = {
        text = "Let the drivers turn that patch on a flagpole of their own.",
        reply = "I have a pole from my father's lodge they can use beside the pens. They'll be able to reach it without climbing on my roof.",
      },
      fx = { affinity = 1, standing = { crossroads = 1 } },
      journal = {
        first = "I gave the drivers a place to fly their own signal.",
        third = "{name} moved the caravan flag to a post beside the pens.",
      },
      echo = {
        priority = 110, text = "The new post be too tall for the shortest driver. He asked me to make him a rope ladder, so I sold him a longer cord instead.",
        ask = "Did he mind the simpler answer?",
        reply = "He paid me for the ladder anyway. Said he had spent three days trying to find one long enough.",
      },
    },
    {
      id = "code", npc = "devrak", all = true,
      text = "Use blue for water and one white bar for each free pen.",
      reply = "I shall have Kil'hala make the bars easy to remove. A stranger who has never slept here ought to know as much as an old friend before he turns his team.",
      heard = {
        text = "Show blue when there's water and a white stripe for each empty pen.",
        reply = "I'll ask Kil'hala to make the stripes easy to take off. A driver should know from the road if there's room for the whole herd.",
      },
      fx = { affinity = 1, standing = { crossroads = 2 } },
      journal = {
        first = "I helped Boorand show travelers where to find water and room for their beasts.",
        third = "{name} helped Boorand mark water and empty pens on the caravan flag.",
      },
      echo = {
        priority = 110, text = "The first rider to read your flag circled twice before he landed. He swore he'd counted four bars and could see only three pens.",
        ask = "Where was the fourth pen?",
        reply = "Boorand had turned his own yard over to a caravan of calves. The rider went down there to help them through the gate.",
      },
    },
  },
}

-- Booty Bay, Stranglethorn Vale
P:Mystery {
  id = "skindle_captain", title = "The Captain's Cut", host = "skindle",
  name = "Innkeeper Skindle", place = "Booty Bay, Stranglethorn Vale",
  when = { minLevel = 25 },
  ask = "Why is there a captain's hat nailed over the till?",
  opening = "Three sailors came in here last night and each paid for the same hat, right down to the last copper. They all walked out happy, and I'm left with the hat and three receipts that say the captain gets a cut. I'd like to know which captain.",
  accept = "I'll see what the sailors thought they were buying.",
  leads = "Try Narkk for the hat, Whiskey Slim for the toast and Captain Smotts for the part where everybody stood on a chair. That'll cost you nothing if you keep your hands off the rum.",
  later = "I'll keep the money somewhere safe, pal. I know just the pocket.",
  weigh = "I can settle the captain's cut before the next round of drinks.",
  question = "If I give that money to the wrong sailor I'll have a fight on my hands. If I keep it I'll have three. Who gets the cut?",
  witnesses = {
    {
      npc = "narkk", name = "Narkk",
      ask = "Did you sell a hat three times last night?",
      first = "I sold one hat once, pal, and threw in three feathers for a modest fee. Each man wanted a different color and nobody asked me to fit the band.",
      probe = "Why sew three loops under the brim?",
      detail = "A fellow can hang a coin purse from each one. I charge extra for that stitch on account of how often it gets tested with a knife.",
      recap = "Narkk sold one hat with three places to hang a purse.",
      hint = "You'll want Narkk, pal. He can tell you what every stitch in that hat cost him, right down to the thread.",
      extra = {
        when = { profession = "Tailoring" },
        ask = "Did you put the seams on the outside for a reason?",
        reply = "I charged him extra for it, chum. When you turn that hat upside down the seams make three nice little channels to roll a copper along.",
      },
    },
    {
      npc = "whiskeyslim", name = "Whiskey Slim",
      ask = "What did you drink to under the captain's hat?",
      first = "We drank to the finest ship that never sailed, and then we drank to her crew. I'd have drunk to her cargo too if the rum had held out.",
      probe = "What was the name of the ship?",
      detail = "She was the Second Chance. You paid a copper, put a feather in the hat and named a man you'd sail with again if he could afford a berth.",
      recap = "Slim says a copper bought you the right to put a sailor's name forward.",
      hint = "Whiskey Slim remembers every toast made in this room. Try asking him what the crew drank to.",
      extra = {
        when = { race = "Gnome" },
        ask = "How did anyone my height see past all those chairs?",
        reply = "A gnome set a shaving mirror on the end of a mop and charged a copper a peek. I paid twice just to see how she did it.",
      },
    },
    {
      npc = "smotts", name = "Captain Hecklebury Smotts",
      ask = "Why did everyone stand on a chair last night?",
      first = "A sailor with a bad leg couldn't see over the crowd, so I helped him up on my chair. Then every fool in the room wanted the same view of the bidding.",
      probe = "What did the highest bid buy?",
      detail = "The highest bidder got to call himself captain till morning and name the first hand to get a berth. By midnight the three purses weighed exactly the same.",
      recap = "Smotts saw three equal bids for the captaincy, which makes for a mighty crowded quarterdeck.",
      hint = "Captain Smotts had the best view of the bidding. Give him a moment to finish the tale about the giants first.",
      extra = {
        when = { class = "ROGUE" },
        ask = "Could a man have shifted the coppers to force a tie?",
        reply = "I saw a fellow do it with his left hand while he shook mine with his right. A fine bit of seamanship, if you ask me.",
      },
    },
  },
  endings = {
    {
      id = "old_salt", npc = "smotts",
      text = "Let Captain Smotts pick a sailor who needs the work.",
      reply = "I'll put the receipts in his hands before he starts another speech. If we're quick about it we can get the man to the docks by high tide.",
      heard = {
        text = "Three equal bids leave us short a captain. Let Smotts choose the sailor.",
        reply = "Fine, I'll hand him the money the moment he picks a name. Can you keep him from making a speech until the ship sails?",
      },
      fx = { affinity = 1, standing = { booty_bay = 1 } },
      journal = {
        first = "I left the choice of a new hand to Captain Smotts.",
        third = "{name} trusted Captain Smotts to find a sailor a berth.",
      },
      echo = {
        priority = 110, text = "I picked a lad who could tie a bowline behind his back and tell a fair wind from a foul one before he got out of bed.",
        ask = "How did he know the wind from bed?",
        reply = "His hammock hung over the fish market. He could tell you the wind to a point by the smell of his breakfast.",
      },
    },
    {
      id = "draw", npc = "narkk",
      text = "Put the three feathers in the hat and let a stranger draw one.",
      reply = "That's a fair draw if I can find a stranger in this town who hasn't got a cousin on a crew. I'll ask the next fellow off the boat.",
      heard = {
        text = "Narkk sold them three different feathers. Let a stranger draw one from the hat.",
        reply = "I'll catch the next passenger off the boat before he meets any of the sailors. Give me a hand hiding the rum.",
      },
      fx = { affinity = 1, standing = { booty_bay = 1 } },
      journal = {
        first = "I left the captain's cut to the luck of a feather.",
        third = "{name} persuaded Skindle to settle the bidding with a draw.",
      },
      echo = {
        priority = 110, text = "Skindle found himself a stranger all right. The fellow drew the green feather and ordered a hat to match before he'd even seen the docks.",
        ask = "Did he know what he'd won?",
        reply = "He hadn't won a thing, pal. He just liked the feather, which is exactly the sort of customer I cultivate.",
      },
    },
    {
      id = "crew", npc = "whiskeyslim", all = true,
      text = "Pool the three purses and buy passages for all three hands on one crew.",
      reply = "I can get a better price for three if the mate owes me a favor. Lucky for us he owes me six, and I've got receipts for every one.",
      heard = {
        text = "They wanted a second chance at sea. Pool the money and hire all three.",
        reply = "I know a mate who'll take three hands for the price of two. He's been trying to settle his bill with me since last winter.",
      },
      fx = { affinity = 1, standing = { booty_bay = 2 } },
      journal = {
        first = "I put the three purses together to send three sailors back to sea.",
        third = "{name} turned the captain's cut into three berths on one crew.",
      },
      echo = {
        priority = 110, text = "The Second Chance put out this morning under a different name. I watched all three of her new hands wave their hats at the inn.",
        ask = "Who wore the captain's hat?",
        reply = "They hoisted it on a line between the masts. I've seen prouder flags, but never one with a better view.",
      },
    },
  },
}

-- Gadgetzan, Tanaris
P:Mystery {
  id = "fizzgrimble_water", title = "The Cold Cup", host = "fizzgrimble",
  name = "Innkeeper Fizzgrimble", place = "Gadgetzan, Tanaris",
  when = { minLevel = 35 },
  ask = "Why are you selling empty cups by the window?",
  opening = "Set an empty cup on that sill at sundown and by morning there's a finger of fresh water in it. I put out six last night and got the same finger divided six ways. Somebody's got a very precise idea of what I deserve.",
  accept = "I'll find out where the water comes from.",
  leads = "Sprinkle tasted it, Dirge wants to cook with it and Mux has just sent me a bill for it. Start with any one of those three, sweetheart.",
  later = "Take your time. I've got a nice little business renting the view till then.",
  weigh = "Let's divide the water while there's still some left.",
  question = "Mux is charging by the drop and Dirge wants it by the barrel. There's barely enough for a cup of tea. How would you divide it?",
  witnesses = {
    {
      npc = "sprinkle", name = "Sprinkle",
      ask = "What's in the cup on Fizzgrimble's windowsill?",
      first = "It's the sweetest water I've tasted out here, honey, right up till the last drop. Then there's a little tang like somebody left a copper in your mouth.",
      probe = "Does the taste come from the cup?",
      detail = "I tried my own glass bowl under the sill. The same taste was there, and I found a green streak down the wall from that pipe under the roof.",
      recap = "Sprinkle traced that copper taste to a pipe up by the roof.",
      hint = "Ask Sprinkle how she'd get that taste out of the water. She'll find the source quicker than I could hire a plumber.",
      extra = {
        when = { class = "PRIEST" },
        ask = "Could you use clean water like that to wash a wound?",
        reply = "I'd boil it in a clean pot first, sweetie. I'd take my chances with the bruisers before I trusted that pipe.",
      },
    },
    {
      npc = "dirge", name = "Dirge Quikcleave",
      ask = "What are you cooking when the water starts to run?",
      first = "Clams, pal, in a kettle big enough to bathe a tauren. Takes a whole bucket of brine to steam a batch and I get through three batches a night.",
      probe = "Did you close the kitchen any night this week?",
      detail = "I took one night off for a private dinner and the cup came up dry. Best proof I've ever had that this town would shrivel up without me.",
      recap = "Dirge took a night off from steaming clams and the cup stayed dry.",
      hint = "Catch Dirge in the kitchen between batches. His time's expensive, but you can get him talking for the price of a compliment.",
      extra = {
        when = { profession = "Cooking" },
        ask = "Where does the steam go when you put the lid on?",
        reply = "It goes up that fancy copper hood Mux sold me. He said the steam was worth money and I figured he meant the smell.",
      },
    },
    {
      npc = "mux", name = "Mux Manascrambler",
      ask = "Why send a bill for water you never delivered?",
      first = "I sold the inn a device for detecting ghosts, with an extra charge for any spirits it caught. Every morning my collector's wet and the room's empty. Sounds like a catch to me.",
      probe = "What makes the collector cold enough to catch anything?",
      detail = "I put a long copper coil out in the night air, pal. It's got a little funnel underneath that empties into the first thing you stick on the sill.",
      recap = "Mux gets his precious ghosts out of a cold coil that drains onto my sill.",
      hint = "Find Mux and ask him what he's collecting up on my roof. If he says it's a trade secret, ask for an itemized bill.",
      extra = {
        when = { class = "WARLOCK" },
        ask = "Have you ever tried trapping something that talks back?",
        reply = "Once I heard a voice in the coil demandin' another sack of clams. I sent the order down and the hauntin' stopped.",
      },
    },
  },
  endings = {
    {
      id = "tea", npc = "sprinkle",
      text = "Pay Mux for the pipe and give the first cup to Sprinkle.",
      reply = "I'll pay him once for the pipe and charge him rent on the windowsill. That ought to keep us in tea till the next caravan comes through.",
      heard = {
        text = "Sprinkle found the copper stain. Pay Mux once and let her have the first cup.",
        reply = "She can have it as soon as we get that pipe clean. I'll send Mux a bill for the stain while I'm at it.",
      },
      fx = { affinity = 1, standing = { gadgetzan = 1 } },
      journal = {
        first = "I saved the first cup of water in Gadgetzan for Sprinkle.",
        third = "{name} settled the bill for Sprinkle's morning tea.",
      },
      echo = {
        priority = 110, text = "I got the first cup, sweetie, and cleaned that pipe so well you can see your face in it. Then I made tea for two.",
        ask = "Who had the other cup?",
        reply = "Mux came by to see what sort of spirit we'd caught. He said it tasted a lot like mint and asked for another.",
      },
    },
    {
      id = "kettle", npc = "dirge",
      text = "Give Dirge the water. The kitchen's been paying for it all along.",
      reply = "Dirge can have every drop if he knocks a copper off my supper. That chef knows the price of everything except a satisfied customer.",
      heard = {
        text = "The cup was dry when Dirge took the night off. Give him the water.",
        reply = "He gets the water if I get a taste of whatever he's making with it. I can smell that kitchen from my bed.",
      },
      fx = { affinity = 1, standing = { gadgetzan = 1 } },
      journal = {
        first = "I asked Fizzgrimble to let the kitchen keep the water.",
        third = "{name} sent the water from the sill back to Dirge's kitchen.",
      },
      echo = {
        priority = 110, text = "I used the water for a little sauce and gave Fizzgrimble the first taste. He asked if I could make it again tomorrow.",
        ask = "Can you make enough for everyone?",
        reply = "I can if everybody orders clams. I've been waitin' my whole career for a reason to put that on the menu.",
      },
    },
    {
      id = "still", npc = "mux", all = true,
      text = "Run the clam steam through a clean coil and share the water at dawn.",
      reply = "We've been paying a ghost catcher to make fresh water out of brine. If I can get Mux to build a bigger one without saying the word ghost, we might even turn a profit.",
      heard = {
        text = "Run the steam through a clean copper coil. There's water enough to share.",
        reply = "I'll pay Mux for a bigger coil if he drops that charge for catching ghosts. Bring a jug in the morning, pal.",
      },
      fx = { affinity = 1, standing = { gadgetzan = 2 } },
      journal = {
        first = "I helped Gadgetzan catch fresh water from the steam over Dirge's kettle.",
        third = "{name} helped the Road Warrior turn clam steam into fresh water.",
      },
      echo = {
        priority = 110, text = "The second coil filled a whole jug last night. I had to change the name on the bill when Fizzgrimble refused to pay for any more ghosts.",
        ask = "What's the new invention called?",
        reply = "I'm callin' it a still, on account of how quiet the inn got when I told 'em what the third coil would cost.",
      },
    },
  },
}
