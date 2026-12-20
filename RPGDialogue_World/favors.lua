-- The Roads Between Us. Keep the request, the answer and its letter together in World
-- so travel, logout and loading only the current zone never strand a conversation.
local P = RPGDialogueAPI:Pack("rpgd.world")

-- The Last Loaf
P:Errand {
  id = "farley_bread", title = "The Last Loaf", npc = "farley",
  home = "Innkeeper Farley · Goldshire, Elwynn Forest",
  when = { faction = "Alliance", minLevel = 8 },
  offerChoice = "Why are you weighing yesterday's bread?",
  offer = "My father sold yesterday's loaves for a copper, but these days I could fill a cart with what we leave on the tables. Salma Saldean over in Westfall knows who goes hungry. Would you ask her where the bread ought to go?",
  acceptChoice = "I'll ask Salma where to send the bread.",
  accepted = "Her farm's along the road to Sentinel Hill. Tell her I'll pay the carter, or she'll try to walk the whole way here herself.",
  later = "Well, there's always another baking in the morning.",
  need = { talk = "salma", pack = "RPGDialogue_Westfall",
    destination = "Salma Saldean · Saldean's Farm, Westfall" },
  witness = "lewis", witnessName = "Quartermaster Lewis",
  witnessPlace = "Sentinel Hill, Westfall",
  answers = {
    {
      id = "kitchen", text = "Farley's offering bread. Could you put it in your stew?",
      reply = "Oh, a heel of bread will thicken a pot better than a sack of flour, if you give it time. Have him leave it at my door. Anyone who wants a bowl can sit at the table with us.",
      doneChoice = "Salma will feed whoever comes to her door.",
      thanks = "Then I'll see she gets the brown loaves. The white ones turn to paste in broth, and I've too much respect for that woman's cooking.",
      reward = { letter = "farley_bread_kitchen", standing = { westfall_farms = 2 } },
      journal = {
        first = "I found a place for Farley's spare bread in Salma's stew.",
        third = "{name} arranged for Farley's spare bread to go to Salma's kitchen.",
      },
      echo = {
        priority = 110, text = "I went down to Salma's to count how many of my men were eating there. She put a bowl in my hands and told me to count the carrots instead.",
        choice = "How many carrots did you count?",
        reply = "I counted one, sliced thin enough to show up in every bowl. I could learn a thing or two about provisioning from that woman.",
      },
    },
    {
      id = "road", text = "Farley has bread to spare. Who can't get to your kitchen?",
      reply = "The folk minding the fields alone can't leave their plough for fear of losing the ox as well. Tell Farley to send small loaves to the Hill, and Lewis can put one in each patrol's bag.",
      doneChoice = "Send small loaves to Sentinel Hill for the patrols to carry out.",
      thanks = "We'll bake little round ones and cut a cross in each so a farmer can break it one-handed.",
      reward = { letter = "farley_bread_road", standing = { sentinel_hill = 2 } },
      journal = {
        first = "I asked Farley to send small loaves out with the Westfall patrols.",
        third = "{name} helped the militia take bread to Westfall's isolated farms.",
      },
      echo = {
        priority = 110, text = "I had a fine argument with a farmer who wouldn't take charity. In the end he gave us a nail for the loaf, and now there's a nail in my ledger.",
        choice = "What will you do with one nail?",
        reply = "I've driven it into the wagon seat. The board's held for three days now, so I reckon he paid us fair.",
      },
    },
  },
  reward = { affinity = 1, standing = { goldshire = 1 } },
}

P:Letter {
  id = "farley_bread_kitchen", npc = "salma", from = "Salma Saldean", delay = 1800,
  subject = "A seat on the bench",
  body = "Dear {name},\n\nI took the door off the old henhouse to make a longer bench. A man came by with a hammer while we were eating and fixed the wobble. He took his bowl outside after, same as he always does.\n\nToday he ate at the table.\n\nGive Farley my love, and tell him the brown bread holds up beautifully.\n\nSalma",
  replies = {
    { id = "personal", text = "Tell him I saved him the seat by the fire.", fx = { affinity = 1 },
      response = "I told him about the seat you saved. He gets here early now and puts a log on the fire before he sits down." },
    { id = "practical", text = "I'll tell Farley you could use another loaf.", fx = { standing = { westfall_farms = 1 } },
      response = "That extra loaf you wrote about came this morning. I cut it thick for the hands who've been digging since sunrise." },
    { id = "cooking", text = "Try frying the heels in dripping before they go in.",
      when = { profession = "Cooking" }, fx = { affinity = 2 },
      response = "I tried your trick with the dripping. Next time I'll have to fry the bread where the children can't reach it." },
    { id = "priest", text = "I'll say a blessing for the hands that made that bench.",
      when = { class = "PRIEST" }, fx = { affinity = 2 },
      response = "I passed your blessing on to the fellow with the hammer. He sat down beside me and asked if I'd say it again." },
  },
}

P:Letter {
  id = "farley_bread_road", npc = "salma", from = "Salma Saldean", delay = 1800,
  subject = "What came back in the sack",
  body = "Dear {name},\n\nThere was a little sack of seed in the empty bread basket this morning. Nobody will own up to putting it there. My husband rubbed one grain between his fingers and said it was good winter wheat.\n\nHe went straight out to turn over the patch by the pump. I haven't seen him so eager to break ground in a long while.\n\nSalma",
  replies = {
    { id = "personal", text = "Keep the seed for the next family short of bread.", fx = { affinity = 1 },
      response = "I put your letter with the seed so I'd remember to share it. There are three little rows of wheat coming up beyond our fence now." },
    { id = "practical", text = "Farley would like to hear what his loaves bought.", fx = { standing = { sentinel_hill = 1 } },
      response = "Farley had your note read aloud at the inn. The carter says a dozen folk have asked what a loaf will buy them in Westfall." },
    { id = "paladin", text = "I'll walk with a patrol when my duties permit.",
      when = { class = "PALADIN" }, fx = { affinity = 2 },
      response = "Lewis heard you'd walk with his men. He wants you on the far road, where a little Light would do the most good." },
  },
}

-- What the Road Eats
P:Errand {
  id = "ragnar_rations", title = "What the Road Eats", npc = "ragnar",
  home = "Ragnar Thunderbrew · Kharanos, Dun Morogh",
  when = { faction = "Alliance", minLevel = 8 },
  offerChoice = "Why's that sausage hanging over the map?",
  offer = "A mountaineer brought it back from the pass hard enough tae drive a peg. I'm a brewer, an' I know when tae ask a cook. Will ye take the matter up wi' Vidra Hearthstove at the Stoutlager in Thelsamar?",
  acceptChoice = "I'll ask Vidra what'll keep on the pass.",
  accepted = "See if ye can get the secret out of her. If she says it stays in the family, remind her we're all kin somewhere down the line.",
  later = "Take care on the pass, then. If ye meet a hungry dwarf, mind yer fingers.",
  need = { talk = "vidra", pack = "RPGDialogue_LochModan",
    destination = "Vidra Hearthstove · Thelsamar, Loch Modan" },
  witness = "kadrell", witnessName = "Mountaineer Kadrell",
  witnessPlace = "Thelsamar, Loch Modan",
  answers = {
    {
      id = "links", text = "Ragnar's men need something they can eat on the march.",
      reply = "Tell him tae twist the casing every thumb's breadth. A lad can bite off one wee link without takin' his mitts off, an' the rest stays sweet till he gets home.",
      doneChoice = "Vidra says to make the links no longer than your thumb.",
      thanks = "Did she mean my thumb or hers? There's half a supper between the two, so we'll use mine.",
      reward = { letter = "ragnar_rations_links", standing = { thelsamar = 2 } },
      journal = {
        first = "I took Vidra's measure for a marching sausage back to Ragnar.",
        third = "{name} brought Ragnar a recipe for thumb-length links.",
      },
      echo = {
        priority = 110, text = "Ragnar's wee sausages have put an end tae the lads stoppin' every mile for a bite. Now they march on an' argue about whose thumb he used.",
        choice = "Did the short links last the whole march?",
        reply = "Till we met the other patrol, aye. Ye dinnae eat in front of a hungry friend, even if he's just eaten.",
      },
    },
    {
      id = "pot", text = "Could a whole patrol share one hot meal at the pass?",
      reply = "They can if Ragnar remembers what a skin of ale is for. Split a sausage into a pan wi' a splash of dark beer, put a lid on it an' let it simmer while the watch changes.",
      doneChoice = "Vidra wants the sausage simmered in your dark ale at the watch fire.",
      thanks = "She's found a way tae sell my beer twice, once by the mug an' once by the spoon. I'll put a keg aside for the lads.",
      reward = { letter = "ragnar_rations_pot", standing = { kharanos = 2 } },
      journal = {
        first = "I carried Vidra's recipe for a hot watch supper to Kharanos.",
        third = "{name} persuaded Ragnar to spare dark ale for the watch supper.",
      },
      echo = {
        priority = 110, text = "Ye can smell the watch fire halfway down the pass these days. I've had three volunteers for the coldest shift of the night.",
        choice = "Who gets the bottom of the pan?",
        reply = "We save it for the last one off watch. We kept it warm for him once an' he near wept into his beard.",
      },
    },
  },
  reward = { affinity = 1, standing = { kharanos = 1 } },
}

P:Letter {
  id = "ragnar_rations_links", npc = "vidra", from = "Vidra Hearthstove", delay = 1800,
  subject = "A very large thumb",
  body = "{name},\n\nThe first string from Kharanos arrived this morning. I've laid it alongside a ruler an' reached a grave conclusion about the size of Ragnar's hands.\n\nA second string came back empty, wi' the knots still in the twine. That's as close as a cook gets tae a medal.\n\nVidra Hearthstove",
  replies = {
    { id = "personal", text = "Tell him he's to use his little finger next time.", fx = { affinity = 1 },
      response = "Ragnar took your advice about his little finger. He's sent me a drawing of it so I can check the measure myself." },
    { id = "practical", text = "I've seen the lads share them. Keep the measure.", fx = { standing = { thelsamar = 1 } },
      response = "I told the lads what ye wrote about sharing. The next string came tied in pairs, one for each pocket and a friend tae empty it." },
    { id = "dwarf", text = "Any dwarf knows ye measure supper wi' both hands.",
      when = { race = "Dwarf" }, fx = { affinity = 2 },
      response = "I read yer letter tae the room, an' every dwarf in it held up both hands for a second helping." },
    { id = "gnome", text = "I could draw you a gauge with a sliding stop.",
      when = { race = "Gnome" }, fx = { affinity = 2 },
      response = "That wee sliding stop ye drew works a treat. Now if I could only stop the lads from sliding it back." },
  },
}

P:Letter {
  id = "ragnar_rations_pot", npc = "vidra", from = "Vidra Hearthstove", delay = 1800,
  subject = "The scrapings",
  body = "{name},\n\nThey sent my pan back scrubbed bright. Forty years of seasoning, gone in the name of good manners!\n\nI was halfway through a fine angry letter when I found a little keg from Ragnar tucked inside it. I'll be seasoning the pan again tonight. Ye may tell him he's forgiven.\n\nVidra",
  replies = {
    { id = "personal", text = "I'll advise the lads to leave the washing to you.", fx = { affinity = 1 },
      response = "Ye spoke too late about the washing. The lads have polished the outside of the kettle as well, an' now I can see my face in it." },
    { id = "practical", text = "Ask Ragnar for a second keg while he's feeling generous.", fx = { standing = { kharanos = 1 } },
      response = "Ragnar sent the second keg ye suggested, addressed tae the pan. I'm acting on its behalf." },
    { id = "hunter", text = "A little bear fat will set that pan right again.",
      when = { class = "HUNTER" }, fx = { affinity = 2 },
      response = "That bear fat ye recommended worked so well the eggs slipped right out of the pan an' onto the hearth." },
  },
}

-- The Height of a Leaf
P:Errand {
  id = "denalan_browse", title = "The Height of a Leaf", npc = "denalan",
  home = "Denalan · Lake Al'Ameth, Teldrassil",
  when = { faction = "Alliance", minLevel = 8 },
  offerChoice = "What do the threads on those branches measure?",
  offer = "I tied them where the deer had stripped the lowest leaves. Each evening the line rises a little higher. Would you ask Alanndarian Nightsong in Auberdine how high the sick deer of Darkshore reach?",
  acceptChoice = "I'll speak to Alanndarian about the deer.",
  accepted = "She knows them by sight. If she is cooking when you arrive, give her time to put the spoon down.",
  later = "I shall leave the threads where they are a little longer.",
  need = { talk = "alanndarian", pack = "RPGDialogue_Darkshore",
    destination = "Alanndarian Nightsong · Auberdine, Darkshore" },
  witness = "tharnariun", witnessName = "Tharnariun Treetender",
  witnessPlace = "Auberdine, Darkshore",
  answers = {
    {
      id = "low", text = "Denalan is studying the deer. Shall we look where the leaves are untouched?",
      reply = "There's a hind I can pick out by her torn ear. She walks under the branches with her head down, even when the leaves brush her nose. Tell Denalan I'll watch what she takes from the ground.",
      doneChoice = "One sick hind walks past leaves she can easily reach.",
      thanks = "I have been measuring the reach of a healthy animal. Tomorrow I shall have to get down on my hands and knees to see what I have missed.",
      reward = { letter = "denalan_browse_low", standing = { auberdine = 2 } },
      journal = {
        first = "I asked Alanndarian to watch what a sick hind eats from the ground.",
        third = "{name} brought Denalan news of a hind that passed under untouched leaves.",
      },
      echo = {
        priority = 110, text = "I found Alanndarian lying quite still in the bracken. She beckoned me down beside her, and we watched a deer nose the moss from a stone.",
        choice = "What did she find under the moss?",
        reply = "She found water in a hollow no deeper than your palm. I wonder how many such little wells the bears and the deer share.",
      },
    },
    {
      id = "fawns", text = "Could you compare a doe and her fawn for Denalan?",
      reply = "I saw a fawn reach higher than its dam last night. It stood on a fallen limb to do it. Ask Denalan if he has allowed for clever feet in his measurements.",
      doneChoice = "A fawn climbed a fallen limb to reach the higher leaves.",
      thanks = "There is a log beneath my highest thread. I have spent three evenings waiting to see the largest stag on Teldrassil, and now I suspect I have seen him already.",
      reward = { letter = "denalan_browse_fawns", standing = { dolanaar = 2 } },
      journal = {
        first = "I helped Denalan account for a fawn with a head for heights.",
        third = "{name} told Denalan how a fawn reached the highest leaves.",
      },
      echo = {
        priority = 110, text = "Alanndarian asked me to watch a fawn climb a fallen limb. I went to see how it kept its footing, and stayed to see what its mother would do.",
        choice = "Did the doe climb up after it?",
        reply = "She waited until the branch bent low under its weight, then ate her fill. I wish my own students were half so useful.",
      },
    },
  },
  reward = { affinity = 1, standing = { dolanaar = 1 } },
}

P:Letter {
  id = "denalan_browse_low", npc = "alanndarian", from = "Alanndarian Nightsong", delay = 1800,
  subject = "A hollow in a stone",
  body = "Dear {name},\n\nI took a cup out to the stone today. There was scarcely a spoonful in it by dawn. Before I could leave, the hind came out of the trees and waited for me to put it back.\n\nI did, of course. I shall have to find another stone for my studies. That one belongs to her.\n\nAlanndarian",
  replies = {
    { id = "personal", text = "I hope she comes back tomorrow.", fx = { affinity = 1 },
      response = "Your wish came true. The hind came back at dawn, and this time she stayed to drink while I sat beside her." },
    { id = "practical", text = "Look for other hollows along the same path.", fx = { standing = { auberdine = 1 } },
      response = "I followed the path you suggested. There is a little chain of those hollows all the way down to the sea." },
    { id = "druid", text = "I'll watch from the trees in a shape she knows.",
      when = { class = "DRUID" }, fx = { affinity = 2 },
      response = "I have been very careful what I say to the cats along the path since I received your letter." },
    { id = "fishing", text = "Fishermen know the seeps that feed a stream. Ask down at the pier.",
      when = { profession = "Fishing" }, fx = { affinity = 2 },
      response = "An angler at the pier knew the very stone you meant. He drank there himself as a boy." },
  },
}

P:Letter {
  id = "denalan_browse_fawns", npc = "alanndarian", from = "Alanndarian Nightsong", delay = 1800,
  subject = "The tallest stag on the island",
  body = "Dear {name},\n\nDenalan has sent me a drawing of the creature he believes stripped his highest branch. It has the legs of a spider, the neck of a heron and the smallest pair of antlers I have ever seen.\n\nI have pinned it over the stove. I had forgotten how good it feels to laugh after a long day among the sick.\n\nAlanndarian",
  replies = {
    { id = "personal", text = "Ask him for a drawing of the mother.", fx = { affinity = 1 },
      response = "I asked for the drawing of the mother. Denalan sent a perfectly ordinary doe with a look of profound embarrassment." },
    { id = "practical", text = "Keep watching that little family for us.", fx = { standing = { dolanaar = 1 } },
      response = "I took your advice and stayed with the little family till moonrise. The fawn sleeps with its chin on that limb." },
    { id = "nightelf", text = "I shall look for his strange stag on my way home.",
      when = { race = "NightElf" }, fx = { affinity = 2 },
      response = "If you find that stag on your way home, do persuade it to sit for another portrait. The cook at the inn would like a copy." },
  },
}

-- One Wagon Short
P:Errand {
  id = "parker_count", title = "One Wagon Short", npc = "parker",
  home = "Guard Parker · Duskwood road, Redridge Mountains",
  when = { faction = "Alliance", minLevel = 18 },
  offerChoice = "Why keep count of the wagons going into Duskwood?",
  offer = "I counted six going in yesterday. A lad from Darkshire swears only five came through, and I've no way of knowing if the sixth turned back. Could you ask Commander Ebonlocke how she'd like me to keep count?",
  acceptChoice = "I'll take it up with the Night Watch.",
  accepted = "Tell her the last one had a blue wheel. That's all I could make out in the rain.",
  later = "I'll keep an eye out for that blue wheel, then.",
  need = { talk = "althea", pack = "RPGDialogue_Duskwood",
    destination = "Commander Althea Ebonlocke · Darkshire, Duskwood" },
  witness = "smitts", witnessName = "Tavernkeep Smitts",
  witnessPlace = "Scarlet Raven Tavern, Darkshire",
  answers = {
    {
      id = "names", text = "Parker's a wagon short. Should he ask each driver for a name?",
      reply = "Have him ask for two names, the driver's and whoever's waiting at the other end. If a man fails to arrive, I'd sooner knock on his sister's door than send a patrol into the woods on a guess.",
      doneChoice = "Ask the driver's name and who's expecting them.",
      thanks = "That's something I can do. Might even learn the name of the fellow who brings me an apple every Thursday.",
      reward = { letter = "parker_count_names", standing = { darkshire = 2 } },
      journal = {
        first = "I helped Parker match drivers with the people waiting for them in Darkshire.",
        third = "{name} urged Parker to learn who was waiting for each driver.",
      },
      echo = {
        priority = 110, text = "Parker's list says a woman here was waiting for the man with the blue wheel. She was sitting right where you are when I asked her.",
        choice = "Did she know where he'd gone?",
        reply = "He'd stopped to pick her a bunch of wildflowers. She married him ten years ago and still blushes at the mention of it.",
      },
    },
    {
      id = "wheels", text = "Could Parker mark each passing wheel with chalk instead of asking names?",
      reply = "A stroke on the hub would do. My watch can wipe it off as the wagon passes through Darkshire. If the driver turns back, Parker will see his own mark coming home.",
      doneChoice = "Chalk the hubs. The Night Watch will wipe them clean at Darkshire.",
      thanks = "I'll need to borrow a stick from the schoolhouse. I'd rather the children heard I was drawing on wheels than what I thought had become of that driver.",
      reward = { letter = "parker_count_wheels", standing = { lakeshire = 2 } },
      journal = {
        first = "I arranged for chalk marks to follow the wagons between Redridge and Darkshire.",
        third = "{name} helped Parker and the Night Watch count wagons by their chalked hubs.",
      },
      echo = {
        priority = 110, text = "A driver with a blue wheel came in asking who'd drawn a duck on his hub. Seems Parker let the schoolchildren choose the mark.",
        choice = "Was the man cross about the duck?",
        reply = "He paid my boy a copper to put it back on after the Watch wiped it off. Says he'll know his own wheel in any yard now.",
      },
    },
  },
  reward = { affinity = 1, standing = { lakeshire = 1 } },
}

P:Letter {
  id = "parker_count_names", npc = "althea", from = "Commander Althea Ebonlocke", delay = 1800,
  subject = "The name in the margin",
  body = "{name},\n\nOne driver gave Parker my name. I sent a watchman to correct the mistake. He came back with a cold pie and a note from the baker in Lakeshire who used to feed me when I was a girl.\n\nI gave the watchman half. Next time I shall go to the door myself.\n\nAlthea Ebonlocke",
  replies = {
    { id = "personal", text = "I'll tell Parker to leave the name as it stands.", fx = { affinity = 1 },
      response = "I see Parker took you at your word. My name is still on his list, and the baker has put me down for a dozen rolls." },
    { id = "practical", text = "Send the baker a note with the empty dish.", fx = { standing = { darkshire = 1 } },
      response = "The note you suggested came back with the baker's reply written between my lines. I've sent a longer sheet this time." },
    { id = "warrior", text = "A good watch shares its supper. You're leading well.",
      when = { class = "WARRIOR" }, fx = { affinity = 2 },
      response = "I read what you wrote about sharing supper to the Watch. They voted to extend the custom to my breakfast." },
    { id = "human", text = "I remember that pie crust from the fairs in Elwynn.",
      when = { race = "Human" }, fx = { affinity = 2 },
      response = "I mentioned the fairs to the baker. He wanted to know if you were the one who used to pay him in frogs." },
  },
}

P:Letter {
  id = "parker_count_wheels", npc = "althea", from = "Commander Althea Ebonlocke", delay = 1800,
  subject = "The first rain",
  body = "{name},\n\nWe lost every mark in the first downpour. The drivers pulled up under the eaves of the Scarlet Raven and waited to be counted anyway.\n\nOne showed my youngest sentry a dry spot under the wagon bed where a mark will keep. The sentry has chalk in his hair and a much better opinion of teamsters.\n\nCommander Ebonlocke",
  replies = {
    { id = "personal", text = "I'll show Parker where to put the next mark.", fx = { affinity = 1 },
      response = "Parker sent a rubbing of the spot you showed him. I've put it by the gate for the relief watch to study." },
    { id = "practical", text = "Give that sentry my thanks for crawling under there.", fx = { standing = { lakeshire = 1 } },
      response = "I gave the sentry your thanks. He's taken to carrying a scrap of sacking to kneel on, and a second for whoever helps him." },
    { id = "rogue", text = "The inside of a spoke takes a discreet mark too.",
      when = { class = "ROGUE" }, fx = { affinity = 2 },
      response = "We tried the spoke you suggested. The mark's hard to see from the road, which suits more of our travelers than I expected." },
  },
}

-- Last Across the Bridge
P:Errand {
  id = "takrin_rearguard", title = "Last Across the Bridge", npc = "takrin",
  home = "Takrin Pathseeker · Razor Hill, Durotar",
  when = { faction = "Horde", minLevel = 9 },
  offerChoice = "Why did you turn that recruit around?",
  offer = "He ran all the way to the bridge and never looked back for his brother. I can teach him the road myself. Will you ask Thork at the Crossroads what he'd have me teach him about the one who falls behind?",
  acceptChoice = "I'll ask Thork how he trains his scouts.",
  accepted = "Tell him I was the fast one myself once. He'll remember the day.",
  later = "I'll give the boy another turn at it in the morning.",
  need = { talk = "thork", pack = "RPGDialogue_Barrens",
    destination = "Thork · The Crossroads, The Barrens" },
  witness = "sergra", witnessName = "Sergra Darkthorn",
  witnessPlace = "The Crossroads, The Barrens",
  answers = {
    {
      id = "pace", text = "Takrin's fastest recruit left his brother behind. Give the slower one the lead?",
      reply = "Put him in front with the water. His brother can carry both packs at the rear. By the time they reach me they'll have learned enough about each other to fight side by side.",
      doneChoice = "Thork says the slower one leads and his brother carries both packs.",
      thanks = "He gave me two packs once. I remember the buckles grinding into my shoulder, and I remember the hand that reached back for one halfway home.",
      reward = { letter = "takrin_rearguard_pace", standing = { razor_hill = 2 } },
      journal = {
        first = "I brought Takrin orders to put the slower brother in front.",
        third = "{name} passed on Thork's lesson about the weight of two packs.",
      },
      echo = {
        priority = 110, text = "Two brothers came in from Razor Hill this morning. The smaller one picked the pace, and neither had breath to spare for boasting.",
        choice = "How did you split the packs on the way back?",
        reply = "I left them to it. They cut a stout pole, slung the packs in the middle and took an end each.",
      },
    },
    {
      id = "relay", text = "Let Takrin's fast runners scout ahead, then double back for the others.",
      reply = "We've got good ground for it here. A runner goes as far as the next rise, counts the heads behind him and comes back with word of the road ahead. Tell Takrin I'll take the first pair.",
      doneChoice = "Thork will train the brothers to scout from rise to rise.",
      thanks = "That boy will run twice as far for the pleasure of telling his brother what lies ahead. Thork's a clever old wolf.",
      reward = { letter = "takrin_rearguard_relay", standing = { crossroads = 2 } },
      journal = {
        first = "I found a place for Takrin's runners scouting ahead of the column.",
        third = "{name} sent Takrin's runners to learn the ground with Thork.",
      },
      echo = {
        priority = 110, text = "That fast boy from Razor Hill came flying over the ridge waving both arms. I had my axe out before I heard what he was shouting.",
        choice = "What had he seen over the ridge?",
        reply = "A kodo cow had gone into labor across the track. He took us around her, and we came back in time to see the calf stand.",
      },
    },
  },
  reward = { affinity = 1, standing = { razor_hill = 1 } },
}

P:Letter {
  id = "takrin_rearguard_pace", npc = "thork", from = "Thork", delay = 1800,
  subject = "The pole",
  body = "{name},\n\nThe brothers left their pole by the gate. A patrol took it out yesterday and carried a wounded grunt home on it. I've ordered a pair cut for every patrol.\n\nTell Takrin his recruits taught an old warrior something. If he laughs, remind him who carried his pack across that bridge.\n\nThork",
  replies = {
    { id = "personal", text = "I think he remembers every buckle on it.", fx = { affinity = 1 },
      response = "Takrin wrote back about those buckles. He claims there were seven, and he can still tell me where each one bit." },
    { id = "practical", text = "Have the brothers show the next patrol how they tied it.", fx = { standing = { razor_hill = 1 } },
      response = "I had the brothers teach their knot as you suggested. The younger one made me tie it twice before he'd pass me." },
    { id = "warrior", text = "I'll drill my own companions in carrying a wounded fighter.",
      when = { class = "WARRIOR" }, fx = { affinity = 2 },
      response = "When your fighters practice the carry, put the heaviest one on the pole first. We learned that lesson halfway up a hill." },
    { id = "orc", text = "Our clan taught that knot with a spear between two shields.",
      when = { race = "Orc" }, fx = { affinity = 2 },
      response = "I knew the knot in your letter. My mother used it to bind our shields together when we crossed the mountains." },
  },
}

P:Letter {
  id = "takrin_rearguard_relay", npc = "thork", from = "Thork", delay = 1800,
  subject = "A runner's first report",
  body = "{name},\n\nThe boy told me how many beasts he saw, which way the wind blew, and where the ground would take the weight of a loaded cart. His brother had a shorter report.\n\nHe said he could see the boy the whole time.\n\nThat's the one I passed on to Takrin.\n\nThork",
  replies = {
    { id = "personal", text = "Let the younger scout take the next ridge.", fx = { affinity = 1 },
      response = "You asked me to give the other brother a turn in front. He found a shorter road while the fast one was still lacing his boots." },
    { id = "practical", text = "Keep both reports. A carter will want the longer one.", fx = { standing = { crossroads = 1 } },
      response = "A carter paid a silver piece for a copy of the long report you told me to keep. I made the boy give half to his brother." },
    { id = "hunter", text = "Teach them to read a trail after the herd has passed.",
      when = { class = "HUNTER" }, fx = { affinity = 2 },
      response = "The herd trampled every track as you warned. One of the boys thought to look for broken twigs above the dust." },
  },
}

-- Under a Swoop's Wing
P:Errand {
  id = "harken_shadow", title = "Under a Swoop's Wing", npc = "harken",
  home = "Harken Windtotem · Bloodhoof Village, Mulgore",
  when = { faction = "Horde", minLevel = 6 },
  offerChoice = "Who made those little hoofprints beside yours?",
  offer = "A child comes to watch the swoops with me. Each time a shadow crosses the grass she shuts her eyes, and I have run out of stories to tell her. Will you seek Melor Stonehoof on Hunter Rise and ask how he began?",
  acceptChoice = "I'll ask Melor about his first hunt.",
  accepted = "He may take a little while to remember it. Sit with him if he does.",
  later = "We have a good view of the clouds while we wait.",
  need = { talk = "melor", pack = "RPGDialogue_ThunderBluff",
    destination = "Melor Stonehoof · Hunter Rise, Thunder Bluff" },
  witness = "zarlman", witnessName = "Zarlman Two-Moons",
  witnessPlace = "Bloodhoof Village, Mulgore",
  answers = {
    {
      id = "listen", text = "Harken's young friend closes her eyes. Could she learn to hunt by ear?",
      reply = "Then she has already begun as my grandmother taught me. Let Harken shut his eyes too, and ask which of them can hear the grass spring back after a bird takes flight.",
      doneChoice = "Melor wants you both to close your eyes and listen to the grass.",
      thanks = "I shall have to practice. I have spent so many years looking up that I could scarcely tell you what grows at my feet.",
      reward = { letter = "harken_shadow_listen", standing = { bloodhoof = 2 } },
      journal = {
        first = "I brought Harken a listening game for the child who fears the swoops.",
        third = "{name} passed on the first lesson Melor learned from his grandmother.",
      },
      echo = {
        priority = 110, text = "I walked past Harken with my softest tread this morning. Two voices greeted me by name before I had drawn near, and both hunters had their eyes shut.",
        choice = "How did they know it was you?",
        reply = "The child tells me the beads in my hair sound like rain on a lodge. I had forgotten they made a sound at all.",
      },
    },
    {
      id = "shade", text = "Can Harken show her where the shadow will fall before it reaches her?",
      reply = "Give her a stick and let her plant it where she thinks the next shadow will pass. I lost many a fine stick that way before I learned to look for the sun behind me.",
      doneChoice = "Let her plant a stick where she thinks the shadow will pass.",
      thanks = "She has a favorite stick already. She has been using it to draw wings in the dust while I talk.",
      reward = { letter = "harken_shadow_shade", standing = { thunder_bluff = 2 } },
      journal = {
        first = "I showed Harken how to turn a passing shadow into a guessing game.",
        third = "{name} carried a game of sun and shadows down from Hunter Rise.",
      },
      echo = {
        priority = 110, text = "A little hunter asked me to stand in the sun this afternoon with my arms spread wide. I believe I was meant to be a swoop.",
        choice = "Did she guess where your shadow would fall?",
        reply = "She did, and then she took my place. I had to kneel very low indeed to fit inside her shadow.",
      },
    },
  },
  reward = { affinity = 1, standing = { bloodhoof = 1 } },
}

P:Letter {
  id = "harken_shadow_listen", npc = "melor", from = "Melor Stonehoof", delay = 1800,
  subject = "The sound of a name",
  body = "Friend {name},\n\nMy grandmother could tell which of her children was coming home by the sound of our feet on the rise. We would trade moccasins and try to fool her.\n\nI thought of her today when I heard a small voice below my window trying to imitate a swoop. It was a very good imitation.\n\nMelor Stonehoof",
  replies = {
    { id = "personal", text = "Did you ever fool your grandmother?", fx = { affinity = 1 },
      response = "You asked if we fooled my grandmother. Once she called me by my sister's name, and winked where only I could see." },
    { id = "practical", text = "Teach her to call the other birds too.", fx = { standing = { bloodhoof = 1 } },
      response = "I taught her the call of a plainstrider as you suggested. She has attracted a very devoted little flock." },
    { id = "tauren", text = "I know the sound of my own lodge in the wind.",
      when = { race = "Tauren" }, fx = { affinity = 2 },
      response = "I read your words about home on a windy night. For a moment I could hear the old hides of my mother's lodge." },
    { id = "mage", text = "I could teach her to tell a true call from an echo.",
      when = { class = "MAGE" }, fx = { affinity = 2 },
      response = "Your lesson about echoes would serve me well too. I spent half the morning answering my own whistle on the rise." },
  },
}

P:Letter {
  id = "harken_shadow_shade", npc = "melor", from = "Melor Stonehoof", delay = 1800,
  subject = "A bundle of sticks",
  body = "Friend {name},\n\nHarken sent me a bundle of little sticks, each with a feather tied to the top. I took them out with my hunters, who thought the game beneath them until the youngest guessed right three times in a row.\n\nWe missed our evening meal. Tomorrow they want to try again at dawn.\n\nMelor Stonehoof",
  replies = {
    { id = "personal", text = "Tell the young hunter who taught you the game.", fx = { affinity = 1 },
      response = "The young hunter heard who taught me the game. He has gone to Bloodhoof to ask the child for a harder one." },
    { id = "practical", text = "Invite Harken to bring his pupil up for the morning.", fx = { standing = { thunder_bluff = 1 } },
      response = "I sent your invitation down to Harken. He came before dawn with a sleepy child on his shoulders and a dozen sticks under his arm." },
    { id = "shaman", text = "Ask them to watch how the wind turns the feathers.",
      when = { class = "SHAMAN" }, fx = { affinity = 2 },
      response = "We watched the feathers as you asked. One turned against the others just before the first bird rose from the grass." },
  },
}

-- In His Own Hand
P:Errand {
  id = "sevren_register", title = "In His Own Hand", npc = "sevren",
  home = "Magistrate Sevren · Brill, Tirisfal Glades",
  when = { faction = "Horde", minLevel = 10 },
  offerChoice = "Why has someone scratched a name out of your register?",
  offer = "A scout from Silverpine came to report his own death. He took exception to the name on the certificate and left before I could ask what to put in its place. Will you consult High Executor Hadrec on the matter?",
  acceptChoice = "I'll ask Hadrec how he records the fallen.",
  accepted = "You will find him at the Sepulcher. Kindly spare him the joke about the dead man arriving late, as I have already used it.",
  later = "I shall put the matter under unfinished business. It has a drawer of its own.",
  need = { talk = "hadrec", pack = "RPGDialogue_Silverpine",
    destination = "High Executor Hadrec · The Sepulcher, Silverpine Forest" },
  witness = "yorick", witnessName = "Rane Yorick",
  witnessPlace = "The Sepulcher, Silverpine Forest",
  answers = {
    {
      id = "chosen", text = "A scout struck out his old name in Brill. Let him sign a new one.",
      reply = "I call the roll every evening. A soldier who answers to a name has as much right to it as any living man. Tell Sevren to accept the signature my scout gives him.",
      doneChoice = "Hadrec will vouch for the name the scout answers to now.",
      thanks = "I'll have the clerk sharpen his best quill. I shall leave a space wide enough for a flourish, should he feel the occasion warrants one.",
      reward = { letter = "sevren_register_chosen", standing = { sepulcher = 2 } },
      journal = {
        first = "I won a Silverpine scout the right to sign his own name in Brill.",
        third = "{name} persuaded Sevren to accept a scout's chosen name.",
      },
      echo = {
        priority = 110, text = "My scout spent half the night practicing his signature on the backs of old reports. I'd begun to fear he was writing a memoir.",
        choice = "Did he settle on something he liked?",
        reply = "He signed with a single crooked stroke. It was the mark his father cut into the handles of his tools.",
      },
    },
    {
      id = "sealed", text = "Keep the old name under seal in case someone comes looking for him.",
      reply = "Someone did come looking once. I sent her away because I had nothing to tell her. Let Sevren take a sealed statement and bring any inquiries to the scout himself.",
      doneChoice = "Seal the old name. The scout can decide whom to answer.",
      thanks = "I shall seal the record myself. I have a good lock on the drawer and, for once, an excellent reason to keep the only key.",
      reward = { letter = "sevren_register_sealed", standing = { brill = 2 } },
      journal = {
        first = "I helped a scout keep his old name private without losing all ties to Brill.",
        third = "{name} asked Sevren to keep the scout's former name under seal.",
      },
      echo = {
        priority = 110, text = "A woman came up the road from Brill with an empty envelope. She said Sevren had promised her a reply if my scout wished to give one.",
        choice = "Did he send her anything?",
        reply = "He folded a little paper boat and set it in her hand. She knew how to unfold it without tearing the sail.",
      },
    },
  },
  reward = { affinity = 1, standing = { brill = 1 } },
}

P:Letter {
  id = "sevren_register_chosen", npc = "hadrec", from = "High Executor Hadrec", delay = 1800,
  subject = "A change to the roll",
  body = "{name},\n\nI called the name beside the new mark this evening. Two men answered.\n\nWe have settled the matter to the satisfaction of both parties. One will answer to Left and the other to Right until they see fit to stand in different places.\n\nPlease advise the magistrate that I will accept no further correspondence on this subject.\n\nHadrec",
  replies = {
    { id = "personal", text = "I'll spare you the magistrate's next letter.", fx = { affinity = 1 },
      response = "I did appreciate your offer to intercept the magistrate's mail. A parcel arrived instead, containing a stamp for each man." },
    { id = "practical", text = "You may wish to keep them in the same patrol.", fx = { standing = { sepulcher = 1 } },
      response = "I kept them on the same patrol as you suggested. They found their way back in a fog by shouting their names at each other." },
    { id = "scourge", text = "Some of us spend years finding a name that fits.",
      when = { race = "Scourge" }, fx = { affinity = 2 },
      response = "I took your point about the time a name can take. I have left a blank line on tomorrow's roll for anyone who needs it." },
  },
}

P:Letter {
  id = "sevren_register_sealed", npc = "hadrec", from = "High Executor Hadrec", delay = 1800,
  subject = "For the magistrate's drawer",
  body = "{name},\n\nThe scout has requested leave to visit Brill. I granted it on condition that he take the long road and report on the state of the bridges.\n\nHe has returned with a thorough account of every bridge in Silverpine and two small paper boats. I have put one in my desk. It seems I have a use for a private drawer myself.\n\nHadrec",
  replies = {
    { id = "personal", text = "Keep the second boat for the next visitor.", fx = { affinity = 1 },
      response = "A visitor did ask for the second boat. I had to admit I'd already floated it in the washbasin." },
    { id = "practical", text = "I'll let Sevren know the lock was worth the trouble.", fx = { standing = { brill = 1 } },
      response = "Sevren heard your praise of his lock. He has submitted an expense claim for a second one." },
    { id = "rogue", text = "A ribbon caught in the lid will tell you if anyone looks.",
      when = { class = "ROGUE" }, fx = { affinity = 2 },
      response = "I tried your ribbon in the drawer. I now know exactly how often my clerk borrows my ink." },
    { id = "warlock", text = "A seal can carry a warning that only its maker hears.",
      when = { class = "WARLOCK" }, fx = { affinity = 2 },
      response = "Your warning seal interests me. Would I hear it through two walls and an argument with the apothecaries?" },
  },
}

-- Where the Song Breaks
P:Errand {
  id = "gadrin_lesson", title = "Where the Song Breaks", npc = "gadrin",
  home = "Master Gadrin · Sen'jin Village, Durotar",
  when = { faction = "Horde", minLevel = 6 },
  offerChoice = "Why do the children stop singing at the same place?",
  offer = "That be an old paddlin' song from the islands, mon. I taught Vol'jin the last verse when his arms were too short to reach the water, and now I can't call it to mind. Will you ask him how it ends?",
  acceptChoice = "I'll ask Vol'jin for the last verse.",
  accepted = "Go see him in Orgrimmar. If he says he be too busy to sing, tell him his old teacher be waitin'.",
  later = "We can sing the first verse twice till you come back.",
  need = { talk = "voljin", pack = "RPGDialogue_Orgrimmar",
    destination = "Vol'jin · Valley of Wisdom, Orgrimmar" },
  witness = "vornal", witnessName = "Master Vornal",
  witnessPlace = "Sen'jin Village, Durotar",
  answers = {
    {
      id = "silence", text = "Gadrin's forgotten the last verse. Can you sing it as your father did?",
      reply = "My father would lift his paddle out of the water and let the canoe glide. You could hear the surf on the reef then, even in the dark. Tell Gadrin that be the part I remember.",
      doneChoice = "Sen'jin lifted his paddle and let everyone hear the reef.",
      thanks = "My old friend knew when to hold his tongue, and here I been fillin' up the quiet with my own.",
      reward = { letter = "gadrin_lesson_silence", standing = { senjin = 2 } },
      journal = {
        first = "I brought Gadrin the silence at the end of Sen'jin's paddling song.",
        third = "{name} reminded Gadrin how Sen'jin listened for the reef.",
      },
      echo = {
        priority = 110, text = "Those children went so quiet I came out to see what trouble they be makin'. They were all sittin' in a line with their ears turned to the sea.",
        choice = "What could you hear from where you stood?",
        reply = "I heard the water rollin' stones up the shore. For a little while I could feel that old canoe movin' under me again.",
      },
    },
    {
      id = "new", text = "Gadrin wants an ending. What would you sing about this shore?",
      reply = "I would sing about the first fire we lit here, with wood so green the smoke made every eye run. Give the children that first line, mon. They can tell us what came after.",
      doneChoice = "Vol'jin remembers the smoke of the first fire here. Let the children finish it.",
      thanks = "I remember who gathered that wet wood, too. I best get down to the beach before they find a rhyme for my name.",
      reward = { letter = "gadrin_lesson_new", standing = { orgrimmar = 2 } },
      journal = {
        first = "I helped the children of Sen'jin Village make a verse about their own shore.",
        third = "{name} brought the children a new beginning for the end of an old song.",
      },
      echo = {
        priority = 110, text = "The little ones been singin' about the smoke from our first fire. Every time they get to the part about wet wood, they point at Gadrin.",
        choice = "Did he really gather all that wood himself?",
        reply = "I helped him carry it, mon. You keep that to yourself till they finish the song.",
      },
    },
  },
  reward = { affinity = 1, standing = { senjin = 1 } },
}

P:Letter {
  id = "gadrin_lesson_silence", npc = "voljin", from = "Vol'jin", delay = 1800,
  subject = "The length of a breath",
  body = "Friend {name},\n\nI tried it here in the city. I held still for the length of that last verse and heard a hammer, a wolf scratchin' at a door and somebody tryin' hard to walk quiet in heavy boots.\n\nI turned around before he knocked. He still be wonderin' how I knew he was there.\n\nVol'jin",
  replies = {
    { id = "personal", text = "I'll tell Gadrin the lesson still serves you.", fx = { affinity = 1 },
      response = "Gadrin sent a list of other lessons after you spoke to him. He underlined the one about mindin' my elders." },
    { id = "practical", text = "Try it again when the city sleeps.", fx = { standing = { senjin = 1 } },
      response = "I tried your suggestion after midnight. That wolf got through the door at last, and you could hear him snorin' from the street." },
    { id = "shaman", text = "There is a great deal to hear beneath the hammering.",
      when = { class = "SHAMAN" }, fx = { affinity = 2 },
      response = "I listened under the hammerin' like you said. The earth here takes a long time to settle after the last blow." },
    { id = "first_aid", text = "Those heavy boots might be hiding a limp. Check his bandages.",
      when = { profession = "First Aid" }, fx = { affinity = 2 },
      response = "You heard a limp all the way from the village, mon. We dressed the heel again, and now he can sneak up on me." },
  },
}

P:Letter {
  id = "gadrin_lesson_new", npc = "voljin", from = "Vol'jin", delay = 1800,
  subject = "A rhyme for my teacher",
  body = "Friend {name},\n\nA young singer came up from the village and stood straight as a spear while she sang me the new verse. Then she asked if I knew a word that rhymed with Vornal.\n\nI told her I would give the matter my full attention. Some duties of a chief be sweeter than others.\n\nVol'jin",
  replies = {
    { id = "personal", text = "Give Vornal a little warning before the next verse.", fx = { affinity = 1 },
      response = "I sent Vornal a warning like you asked. He sent back three whole verses about Gadrin, just to be safe." },
    { id = "practical", text = "Tell her the old teacher deserves a verse of his own.", fx = { standing = { orgrimmar = 1 } },
      response = "The girl took your suggestion and gave Gadrin a verse of his own. He sings it louder than anybody." },
    { id = "troll", text = "I know a few Darkspear rhymes best saved for grown ears.",
      when = { race = "Troll" }, fx = { affinity = 2 },
      response = "I took your advice and saved the rougher rhymes for the elders. One of 'em laughed so hard we had to start the song again." },
  },
}
