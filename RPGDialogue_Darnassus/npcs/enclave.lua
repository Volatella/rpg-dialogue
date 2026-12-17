-- The Cenarion Enclave: the druid, hunter and rogue trainers, and Jenal behind the Arch Druid's tree.
-- Voices: bibles/enclave.md
-- Fandral is written straight: abrasive and proud, nothing more is hinted.
local P = RPGDialogueAPI:Pack("rpgd.darnassus")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Jenal: shuffles dirt outside the Enclave and calls himself a visionary; receives the Un'Goro soil.
P:NPC {
  key = "jenal", id = TODO_NPC("Jenal"), name = "Jenal",
  title = "Ditch Digger",
  bible = "bibles/enclave.md", role = "worker", tier = "quest",
  communities = { "darnassus" }, temper = { "proud", "chatty" }, values = { "ambitious", "proud" },
  notices = { "class", "kit", "lock_shards" },

  impression = {
    first = "He digs ditches and insists he is a visionary kept down.",
    third = "{name} met Jenal, who shovels dirt behind the Cenarion Enclave and considers himself a misunderstood visionary.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You again, and you didn't step in the dirt! At last, someone who understands what I'm building here." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Mind the dirt, please. You stepped in it last time, and it took me all evening to sort that pile again." },
    { id = "g_dirt", text = "Mind where you step, please. That pile is sorted, and so is that one." },
    { id = "g_back", when = { metBefore = true }, text = "You again! At last, someone who listens. Don't step in the dirt." },
  },

  notice = {
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "A priest! Perhaps you'll understand, since you've a calling yourself. My calling is greater than this shovel, though the shovel hasn't heard yet." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "One of the Circle's own. Tell the Arch Druid I'm still out here, would you? He forgets, and I suspect it's on purpose." },
    { id = "n_dirty", cat = "kit", when = { durability = { max = 0.3 } },
      text = "You've been rolling in worse dirt than mine, I see. Mine is at least sorted." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 5 } },
      text = "Your satchel hums like a dowsing rod over a hidden spring, and I've half a mind to dig right where you're standing. I won't, of course, because it would be very hard to explain to the Archdruid." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Ditches that carry water to every tree in Darnassus! The Enclave ignores me, but your earth spirits might see the beauty." } },
      choices = {
        { text = "Keep digging the proper way, Jenal, and no shortcuts.", next = "BACK", reply = "No shortcuts, I promise you, because a visionary never cuts corners, he only cuts channels. The water will flow exactly where it ought to, shaman.", fx = { align = { honor = 1 } } },
        { text = "Your vision is ditches. Aim higher.", next = "BACK", reply = "Higher? These ditches feed every tree in the city, friend, which is about as high as it gets. You simply cannot see it yet, and that is quite all right.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "I have vision, and patience, and I listen to people, mostly, when they aren't talking nonsense. The Sisterhood says faith begins with humility, which I've always thought a very convenient rule for the people already in charge." } },
      choices = {
        { text = "Humility is where faith begins, Jenal, and they're right.", next = "BACK", reply = "Faith begins in humility, yes, and greatness begins in vision, and I happen to have both in reasonable supply. The Sisterhood will come round to me eventually.", fx = { align = { light = 1 } } },
        { text = "You may have a point, for humility mostly serves the powerful.", next = "BACK", reply = "Now that is a thought worth digging into, priest, and I am delighted somebody finally said it. Keep your voice down near the Temple, though.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "To guard the soil shipments, of course, and to impress visitors, and to make sure nobody overlooks a dreamer when the honors are handed out. You've done all that and more for your king, I expect, so you see the sense in it." } },
      choices = {
        { text = "A knight serves others, Jenal, not their own honors.", next = "BACK", reply = "Serving others, yes, of course, and I serve the trees every day of my life. I only think someone ought to notice it once in a while.", fx = { align = { honor = 1 } } },
        { text = "Honors are worth chasing, and I'd want my share too.", next = "BACK", reply = "We understand one another perfectly, paladin, and there is no shame in wanting it. When they hand me mine, I will remember you were kind.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Faster? You've missed the point entirely, because any brute can move dirt quickly and it takes a visionary to move it thoughtfully. Still, a warrior's back is a fine thing, and when I'm running the Enclave one day I'll have a dozen of you." } },
      choices = {
        { text = "Every task deserves to be done well, even dirt.", next = "BACK", reply = "Exactly so, and finally someone with the eyes to see it! Even a ditch can be a masterpiece if the hands that dig it believe.", fx = { align = { order = 1 } } },
        { text = "Dirt is dirt. Your visions won't change that.", next = "BACK", reply = "Dirt is dirt, yes, until someone with vision moves it, and then it becomes irrigation. You will understand when the city is green because of me.", fx = { align = { order = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Every night, and I've no idea what, because I'm far too important to stay up and watch. Something small with clever paws, I think, and if you caught it I'd name a dirt pile after you." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Every night, and I've no idea what, though I think it's something small with clever paws. And your {pet} is eyeing my piles right now, isn't it? I'll thank it to think about something else." },
      },
      choices = {
        { text = "I'll catch your little digger and let it go elsewhere.", next = "BACK", reply = "Would you really? How very kind, and do be gentle with the clever little creature, since it is only admiring my work. Imitation is a compliment, after all.", fx = { align = { honor = 1 } } },
        { text = "Your dirt isn't worth a night's lost sleep.", next = "BACK", reply = "To you, perhaps, but you have not seen how straight my channels run at dawn. Every one of them is a small work of art.", fx = { align = { honor = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Constantly, and I once fancied myself a rogue like you, slipping through the back windows of grand houses. The trouble is I can't keep quiet for more than a minute, so I'm back with the dirt, which never tells anyone what I've said." },
      },
      choices = {
        { text = "Honest dirt is better than a dishonest trade, Jenal.", next = "BACK", reply = "That is what my mother always said, and I suppose you are both right, which is annoying. Still, the dirt does not judge me, so there is that.", fx = { align = { honor = 1 } } },
        { text = "A rogue's life beats digging, and you know it.", next = "BACK", reply = "It does, and you need not rub my nose in it, especially when it is already rather full of soil. Off you go to your windows, then.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Ask any of them and you'll hear how the arcane drowned our old lands, and they're not wrong, are they? Still, a spell for shoveling would be very nice, and I'd keep it a secret if you had one." },
      },
      choices = {
        { text = "Dig with your hands, Jenal. The druids are right.", next = "BACK", reply = "Yes, well, the druids are usually right, which is the most irritating thing about them. My hands and I will press on.", fx = { align = { order = 1 } } },
        { text = "If I had that spell, I'd teach it you myself.", next = "BACK", reply = "Would you really? Oh, that would be wonderful, though perhaps we had better not tell the Enclave who taught me. Our little secret.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    gnome_j = {
      lines = {
        { id = "gj_default", text = "Machines that dig! There, you see, a visionary idea, and I'm nearly certain I had it first. Don't mention it to the Arch Druid, though, because he'd only make me dig the machine a ditch." },
      },
      choices = {
        { text = "I could sketch one for you.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "The druids would never allow it.", next = "BACK", fx = { trait = { skeptical = 1 } } },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "They look down on everyone with an idea of their own, and mine are better than most, if I say so myself. You and I are both misunderstood, I think, though I'd still thank you to keep your little friend out of my ditch, because it scratches." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "They look down on everyone with an idea of their own, and mine are better than most, if I say so myself. You and I are both misunderstood, warlock, but your servant is standing in my ditch as we speak, so would you please call it out before it scratches the sides in?" },
      },
      choices = {
        { text = "The druids have reasons to watch me. Not you.", next = "BACK", reply = "That is a little hurtful, even if it is true. I suppose a ditch is not quite as alarming as whatever that is lurking behind you.", fx = { align = { order = 1 } } },
        { text = "Misunderstood suits us both. Dig on, Jenal.", next = "BACK", reply = "Misunderstood together, then, and that is a fine thing to be. Mind your little friend does not trample my channels on the way out.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else, then?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest! Now there's a calling, though I've always thought I'd make a fine priest myself, if the Temple ever stopped looking at me like that." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin! I've always said the Circle should have knights of its own, and here you are, proving me right." },
        { id = "h_default", key = true,
          text = "Jenal, at your service, though not for long, I hope. I'm a dreamer, you see, a visionary, and until the world sees it I help the Cenarion Circle by moving these piles of dirt about." },
        { id = "h_soil", tags = { "news" }, when = { questActive = TODO_QUEST("Un'Goro Soil") },
          text = "Is that soil from Un'Goro? Unload it here, carefully, noble {class}. It must have been quite a burden, not unlike the burden of being a visionary, and I'll see to the honorarium the Arch Druid set aside." },
        { id = "h_soil_done", when = { questDone = TODO_QUEST("Un'Goro Soil") },
          text = "Your Un'Goro soil is in the third pile, the important one. The Arch Druid wanted a word with you after, and I'd go, since he doesn't ask twice and he certainly doesn't ask me." },
        { id = "h_night", when = { timeOfDay = "night" },
          text = "Still here, yes, and still digging. A visionary keeps odd hours, and the dirt doesn't mind the dark." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "Oh, a rogue! Have you come to dig too? No, of course you haven't, nobody does, but you're welcome to stand there and look thoughtful." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "A real mage, here among the dirt piles! Could you make these move themselves? No, the druids would have my ears for it, forget I asked." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior! Mind the dirt, would you, because I've only just got that pile exactly where I want it." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter! Don't let your beast dig in my piles, because the last one undid three days of my work." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "Oh, you've a smell about you like a snuffed candle. At last, someone else the druids look down on! Mind the dirt, though, because it's been arranged very carefully." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman! Please don't step in the dirt. I am a visionary, you know, held back by lesser minds for a good few centuries now, and I think your spirits would understand." },
      },
      again = {
        { id = "h_again", text = "I've got all night, and more dirt than any one elf should have to sort." },
        { id = "h_again2", text = "Nobody ever asks me anything, so I'll gladly take another question." },
      },
      choices = {
        { text = "What are you actually doing?", next = "dirt" },
        { text = "You look like someone with big dreams.", next = "dream" },
        { text = "Who's keeping you down?", next = "conspiracy" },
        { text = "The Circle seems very interested in Un'Goro soil.", next = "soil", when = { any = { { questActive = TODO_QUEST("Un'Goro Soil") }, { questDone = TODO_QUEST("Un'Goro Soil") } } } },
        { text = "Gnomes build machines that dig, you know.", next = "gnome_j", when = { race = "Gnome" } },
        { text = "Did you ever think about another line of work?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Surely the druids wouldn't object to a little magic?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Need someone to shift those piles faster, Jenal?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Has anything been digging through your piles at night?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Why do you think you'd make a fine priest, Jenal?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Why would the Circle want knights of its own, Jenal?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do the druids look down on you, Jenal?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "What is your grand vision, Jenal?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "I'll let you dig.", next = "END" },
      },
    },
    dirt = {
      lines = {
        { id = "di_default", text = "Moving it from there to here, and occasionally back again. The druids want the ground around the Enclave just so, and somebody has to do it, apparently forever." },
      },
      choices = {
        { text = "Honest work is nothing to be ashamed of.", next = "BACK", reply = "There, you see, and it is honest work done by a visionary, which makes it doubly honourable. I am glad you understand.", fx = { align = { order = 1 }, affinity = -1 } },
        { text = "You're wasted on a shovel.", next = "BACK", reply = "I have said so for years, and nobody listens! When my visions come true, I will tell them you saw it first, {name}.", fx = { align = { order = -1 }, affinity = 2 } },
        { text = "Who told you to do it?", next = "fandral" },
      },
    },
    fandral = {
      lines = {
        { id = "fa_default", text = "The Arch Druid himself. I told him I was a dreamer, and he looked at me with that face of his and said the world has need of people who dig ditches, too." },
      },
      choices = {
        { text = "He's not wrong.", next = "BACK", reply = "Not wrong, perhaps, but he could have said it with a little more warmth. One does not tell a dreamer that his dreams are dirt.", fx = { align = { order = 1 }, trait = { witty = 1 } } },
        { text = "That was cruel of him.", next = "BACK", reply = "Thank you, it was a little cruel, though I am sure he did not mean it. The Arch Druid has a great many things on his mind, besides me.", fx = { align = { order = -1 }, affinity = 1, trait = { kind = 1 } } },
        { text = "I hope you gave him a sharp answer.", next = "fandral2" },
      },
    },
    fandral2 = {
      lines = {
        { id = "f2_default", text = "Nothing, to my lasting shame, because he's Fandral Staghelm and I am holding a shovel. I've thought of a great many good answers since, mostly at night." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { learn = { "cenarion_circle" } } } },
    },
    dream = {
      big = true,
      lines = {
        { id = "dr_default", text = "A better future for all of us, naturally. I don't have the details yet, because a vision comes first and details come later, but when it arrives you'll hear about it." },
      },
      choices = {
        { text = "A dream without a plan is just sleep.", next = "BACK", reply = "Sleep has given me some of my best ideas, so I am not sure that is the insult you meant. The plan is coming along, I assure you.", fx = { align = { order = 1 }, trait = { skeptical = 1 }, affinity = -1 } },
        { text = "Every great thing started as a dream.", next = "BACK", reply = "Exactly, exactly, and the Temple was once only a dream in somebody's head! I knew you had a dreamer's eyes the moment I saw you.", fx = { align = { order = -1 }, affinity = 2 } },
        { text = "What sort of better future?", next = "dream2" },
      },
    },
    dream2 = {
      lines = {
        { id = "d2_default", text = "One where a night elf can be judged by his ideas and not by his shovel, for a start. Beyond that, I'm keeping it to myself, because there are people who'd steal a vision like that." },
      },
      choices = { { text = "Your secret's safe with me. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    conspiracy = {
      lines = {
        { id = "co_default", text = "Conspiracies abound, friend. There are those without the vision to understand what I do, and they would keep me chained to obscurity, here, behind a tree." },
      },
      choices = {
        { text = "Name them, then.", next = "conspiracy2" },
        { text = "Perhaps no one is plotting against you.", next = "BACK", reply = "That is precisely what a conspirator would say, you know. I will keep an eye on you, friend, though a friendly one.", fx = { align = { honor = 1 }, trait = { skeptical = 1 } } },
        { text = "Then outwit them, and do it quietly.", next = "BACK", reply = "Quietly, yes, oh, that is very good advice. I shall outwit them so quietly that nobody even notices I have done it.", fx = { align = { honor = -1 }, affinity = 2 } },
      },
    },
    conspiracy2 = {
      lines = {
        { id = "c2_default", text = "I couldn't possibly, not out loud, not this close to the Enclave. Let's say a certain tree has a certain arch druid in it, and leave it there." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    soil = {
      lines = {
        { id = "so_default", text = "They say the soil of Un'Goro is rich with some sort of power, and the Arch Druid wants facts from falsehoods. I sort it, label it and keep it out of the rain, and a mislabeled jar could cost the Circle a season's study." },
      },
      choices = {
        { text = "The Circle studies everything.", next = "BACK", fx = { learn = { "cenarion_circle" } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "People talk in front of a man with a shovel as if he were a tree stump. I've heard plenty, so ask." } },
    background = { { id = "tp_bg", text = "A visionary, currently digging, and one day the two will meet. On that day you'll be glad you knew me." } },
    advice = { { id = "tp_ad", text = "Never let anyone tell you you're only a ditch digger, even if, at the moment, you are." } },
    cenarion_circle = { { id = "tp_circle", text = "Great druids, the lot of them, and not one of them has ever asked my opinion. Their loss." } },
    dalaran = { { id = "tp_dalaran", text = "The wizards of Dalaran rebuilt their city with magic, which shows a lamentable lack of shovels. I'd have dug them proper foundations, if anyone had thought to ask me." } },
    gnomeregan = { { id = "tp_gnomeregan", text = "The gnomes tunnelled a whole city under a mountain, and I think about that every day. I've written to them twice offering my services, and I'm sure the replies are only delayed." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Darkmoon Faire has a strongman who can lift an anvil, I'm told. I'd like to see him dig a proper ditch, because lifting isn't everything." } },
    nordrassil = { { id = "tp_nordrassil", text = "The World Tree has roots deeper than any ditch anyone has ever dug. Someday I'll make it down to them, and I'll say hello on behalf of all of us." } },
    _none = { { id = "tp_none", text = "No idea, friend. I've been out here with the dirt; it doesn't gossip." } },
  },
}

-- Syurna: rogue trainer in the Enclave; plagued by Jannok's roses; sends rogues after Sethir the Ancient.
P:NPC {
  key = "syurna", id = TODO_NPC("Syurna"), name = "Syurna",
  title = "Rogue Trainer",
  bible = "bibles/enclave.md", role = "trainer", tier = "quest",
  communities = { "darnassus" }, temper = { "cold", "sharp" }, values = { "cunning", "careful" },
  notices = { "class", "stealth", "lock_eyes" },

  impression = {
    first = "Under the chill, she cares deeply about Teldrassil's forests.",
    third = "{name} met Syurna, the cool and guarded rogue trainer of the Cenarion Enclave.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You're back, and you wiped your boots. That puts you ahead of most of my students, so come in and say what you need." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You're standing in my light again. If there's something you want, say it; otherwise, step aside." },
    { id = "g_cold", text = "You're standing in my light. Was there something?" },
    { id = "g_rogue", when = { class = "ROGUE" }, text = "Young rogue. Wipe your boots; the last one tracked Ashenvale mud across my floor and swore he'd never been here." },
  },

  notice = {
    { id = "n_canal", cat = "class", when = { origin = "human_canal_pickpocket" },
      text = "You learned on Stormwind's canals, I'd wager, because you've checked where my hands are twice already. Keep the habit; it's the only one of theirs worth having." },
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "A priest, in the dim corners of the Enclave. Your kind usually stands in the middle of the room and glows; it's restful to see one who doesn't." },
    { id = "n_stealth", cat = "stealth", when = { stealthed = true },
      text = "I saw you come in, so you can stop that. It was decent work, though, and better than Jannok's couriers ever manage." },
    { id = "n_lock_eyes", cat = "lock_eyes", when = { class = "WARLOCK", aura = { 132, 2970, 11743 } },
      text = "Your eyes have been touched to see what hides, and you looked straight at the student crouched in the corner as you came in. I'll thank you not to ruin a lesson, and I'll remind you that I can see you just as well." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "They do, though few listen, and the corruption creeps further every season. If your spirits feel it, you're less useless than most." } },
      choices = {
        { text = "Then I will help guard the forests, Syurna.", next = "BACK", reply = "Good, and keep your eyes open while you do it. The rot does not wait for anyone to agree it is there.", fx = { align = { honor = 1 } } },
        { text = "Corruption is the druids' problem, not mine.", next = "BACK", reply = "Then it will be your problem soon enough, when it reaches the water you drink. The druids are not hurrying.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "You go where the dying are and I go where the guilty are, and neither of us is welcome until we're needed. The difference is that you're thanked afterward, and I prefer not to be." } },
      choices = {
        { text = "I'd rather heal than hunt, thanked or not.", next = "BACK", reply = "Kinder than I could ever be. The dying will be lucky to have you. Someone should be.", fx = { align = { light = 1 } } },
        { text = "Some of the guilty deserve whatever comes to them.", next = "BACK", reply = "Most of the ones I meet do. You will find that is less comfort than you expect when the job is done.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "I doubt anyone's justice once it has to be done quickly and quietly, because an open court is a luxury. If you ever learn to hold to your oaths when nobody is watching, come back and tell me, and I'll be impressed." } },
      choices = {
        { text = "My oaths hold whether anyone is watching or not.", next = "BACK", reply = "A rarer thing than I thought. I hope it lasts you. Most oaths bend in the dark.", fx = { align = { honor = 1 } } },
        { text = "Sometimes justice has to be done quietly, and I know it.", next = "BACK", reply = "You surprise me, paladin. Keep that quiet, too, or your order may start wondering what else you know.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I'll leave you to your corner.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "That the loudest fighter is the easiest to find, and usually the first to die. The Gnarlpine went for the shouting camps first every time, so think on that before you bang your shield again." } },
      choices = {
        { text = "A warrior stands in the open so others can hide.", next = "BACK", reply = "Braver than most, and I mean that kindly for once. Just be sure the others actually hide.", fx = { align = { honor = 1 } } },
        { text = "Quiet works. I'll learn to use it.", next = "BACK", reply = "Good, because the Gnarlpine will still be listening for the shouting. Let them listen while you walk past.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else, then.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Close enough that I've lost marks to hunters who got there first. You stalk to kill a beast and I stalk to finish a job, but the forest doesn't care which, so long as you keep off the dry leaves." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Close enough that I've lost marks to hunters who got there first, and the forest doesn't care which of us is stalking. Your {pet} moves more quietly than you do, which you should take as a lesson rather than an insult." },
      },
      choices = {
        { text = "I hunt in the open. My quarry sees me coming.", next = "BACK", reply = "Honest of you, and the quarry will appreciate the warning. I prefer my marks to be surprised.", fx = { align = { honor = 1 } } },
        { text = "Quarry that never sees me is quarry I keep.", next = "BACK", reply = "Now that is a hunter I could teach a thing or two. Do not mistake me for one of your marks, though.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Your kind crackles, and anyone with patience can feel it across a room, the way our ancestors felt Azshara's palace humming before it fell. If you ever need to go unnoticed, let a rogue do it, and don't be too proud to ask." },
      },
      choices = {
        { text = "I'll ask. There's no shame in using the right tool.", next = "BACK", reply = "Wise, and rarer in a mage than you would think. Tell me when you are ready and I will show you how silence is done.", fx = { align = { order = 1 } } },
        { text = "I'll do my own work, unseen or not.", next = "BACK", reply = "As you like, though everyone in the room will hear you coming. Do not say I did not warn you.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Both, and with good reason, since the Highborne who called the Legion into this world began as curious as you. I'll tell you plainly that if that thing at your heel so much as turns toward a student of mine, I'll have my blade in it before it finishes turning." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Both, and with good reason, since the Highborne who called the Legion into this world began as curious as you. Your demon is watching my students right now, and I'll tell you plainly that if it so much as turns toward one of them, I'll have my blade in it before it finishes turning." },
      },
      choices = {
        { text = "Fair. I'll keep it leashed while I'm here.", next = "BACK", reply = "Good, because I would hate to have to explain a dead servant to the Sentinels. Keep it closer than your purse.", fx = { align = { light = 1 } } },
        { text = "What walks with me is harder to kill than you think.", next = "BACK", reply = "Many have said that to me, and I have heard it from fewer of them twice. Keep it leashed anyway.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    rogue_s = {
      big = true,
      lines = {
        { id = "rs_default", text = "Shadowmeld is a gift; everything after it is patience. Humans learn the dark in alleys, but we learned it from the forest, which hides better than any alley and never boasts of what it saw." },
        { id = "rs_watch", when = { origin = "nightelf_watcher_trained" },
          text = "You stand with your back to the wall, like the Watchers teach, and I won't ask who taught you. Then you already know we don't take a life for coin; we take it for the forest, or not at all." },
      },
      choices = {
        { text = "Shadows or not, I keep my word.", next = "rogue_s2", fx = { align = { honor = 1 } } },
        { text = "I work in the dark because it works. Nothing more.", next = "rogue_s2", fx = { align = { honor = -1 } } },
        { text = "What's the first lesson, then?", next = "rogue_s2" },
      },
    },
    rogue_s2 = {
      lines = {
        { id = "rs2_default", text = "Stillness. Most rogues get caught moving, because they are afraid of being seen, and the fear makes them hurry; stand still in a shadow long enough and even a Sentinel will walk past you." },
      },
      choices = { { text = "I'll practise, I promise. Something else.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "That the rot in Darkshore's woods is creeping across the water into ours, and that nobody in the Enclave seems to be in a hurry about it. I had to send a rogue to learn that much, so you may judge for yourself how hard the druids were looking." } },
      choices = {
        { text = "The Circle will act once it has proof, so bring it to them.", next = "BACK", reply = "The Circle will act once its debating is finished, perhaps in a century or two. Bring them proof if you like, but bring it quickly.", fx = { align = { order = 1 } } },
        { text = "Then I won't wait for the Circle, and I'll go and look myself.", next = "BACK", reply = "Good, but go quietly and come back alive, because proof does no good bleeding out in Darkshore. Tell me what you find before you tell them.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest. You won't learn anything from me, but I'll grant that your trade and mine both work in the dark, after a fashion." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin, in my shade. Your kind speak loudly of justice, and I'm always curious how much of it survives a dark alley." },
        { id = "h_default", text = "I'm Syurna, and I train rogues. If you aren't one, I can't teach you anything, and I rarely talk for the pleasure of it, so choose your questions well." },
        { id = "h_rogue", when = { class = "ROGUE" },
          text = "We are darkness and shadow, rogue, and the forest needs both now more than ever. Ask what you came to ask." },
        { id = "h_rose", tags = { "news" }, when = { questActive = TODO_QUEST("The Apple Falls") },
          text = "Another rose, and I suppose it's from Jannok. If I'd kept every flower that fool sent, I could have opened a shop, but his latest courier may prove more useful than he is." },
        { id = "h_sethir", tags = { "news" }, when = { questActive = TODO_QUEST("Destiny Calls") },
          text = "Sethir the Ancient hides on a branch beyond the Oracle Glade, and everyone who approached him openly met their doom. Go unseen, take what he carries and bring it to me." },
        { id = "h_sethir_done", when = { questDone = TODO_QUEST("Destiny Calls") },
          text = "Sethir's journal said what I feared: the sickness in Darkshore's forests is creeping into ours. You did well, but this is beyond a rogue's reach now." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "You aren't a rogue, so I can't teach you anything. You are a mage, though, and that makes you very easy to hear coming." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "Something cold came into the Enclave with you. You're bolder than most of my students, and I don't mean that kindly." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior. I don't teach your kind, and you make far too much noise in my alcove." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter, which at least means you know how to keep still. Most who come down these steps clatter like a cart full of pans." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid, in my alcove. You can't learn anything from me, but your Circle ought to be listening harder to what Teldrassil's forests are trying to tell it." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman. I speak to rogues, not to spirit-callers, but the forests suffer all the same, so tell me whether your spirits feel it." },
      },
      again = {
        { id = "h_again", text = "Anything else? Be brief, for the shadows under the tree don't wait on anyone." },
        { id = "h_again2", when = { class = "ROGUE" }, text = "Go on. You've earned a few more questions." },
      },
      choices = {
        { text = "Train me.", next = "BUSINESS", when = { class = "ROGUE" } },
        { text = "Who is Jannok?", next = "jannok", when = { any = { { questActive = TODO_QUEST("The Apple Falls") }, { questDone = TODO_QUEST("The Apple Falls") } } } },
        { text = "I've heard something is wrong in Teldrassil's forests.", next = "forest", when = { any = { { questActive = TODO_QUEST("Destiny Calls") }, { questDone = TODO_QUEST("Destiny Calls") } } } },
        { text = "Why do night elves need rogues?", next = "why" },
        { text = "Teach me how the kaldorei move unseen.", next = "rogue_s", when = { class = "ROGUE" } },
        { text = "Is a mage really so easy to notice?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "What could a rogue teach a warrior, Syurna?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Do rogues and hunters stalk the same way, Syurna?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Do the kaldorei hate people like me, or only fear us?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "How do our trades both work in the dark, Syurna?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Do you doubt a paladin's justice, Syurna?", next = "xapala", when = { class = "PALADIN" } },
        { text = "What should the Circle be hearing in the forests, Syurna?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Do the forests of Teldrassil suffer, Syurna?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "I'll leave you to your dark corner, then.", next = "END" },
      },
    },
    jannok = {
      lines = {
        { id = "ja_default", text = "Jannok Breezesong, who paints my face on his walls and forgets to eat while he sighs about the love we could have had. We never had anything; I spoke to him once, about the weather." },
      },
      choices = {
        { text = "Let him down gently, at least.", next = "BACK", reply = "Gently? I have been gentle with him for three hundred years, and it has only made him write longer poems.", fx = { align = { honor = 1 }, trait = { kind = 1 } } },
        { text = "Ignore him. He'll tire of it.", next = "BACK", reply = "He has not tired of it in three centuries, so I doubt he will start now. Still, ignoring him is my favourite pastime.", fx = { align = { honor = -1 }, affinity = 1 } },
        { text = "Why won't you see him?", next = "jannok2" },
      },
    },
    jannok2 = {
      lines = {
        { id = "j2_default", text = "He knows perfectly well I only talk to rogues, so he keeps sending you instead. Tell him I said so, if you like; he'll only paint another picture." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    forest = {
      big = true,
      lines = {
        { id = "fo_default", text = "Something is wrong with the trees and the water beyond the Oracle Glade, and the satyr Sethir the Ancient knows more than he should. His journal points to the same sickness that grips Darkshore." },
      },
      choices = {
        { text = "The druids should be told at once.", next = "BACK", reply = "They have been told, and they nodded, and they went back to arguing about seeds. Tell them again if you think it will help.", fx = { align = { order = 1 }, learn = { "satyrs" } } },
        { text = "Some things are better learned quietly first.", next = "BACK", reply = "Now you are thinking like one of mine. Learn what the satyr knows first, and the druids can have whatever is left.", fx = { align = { order = -1 }, affinity = 1, learn = { "satyrs" } } },
        { text = "Why steal from Sethir instead of fighting him?", next = "forest2" },
      },
    },
    forest2 = {
      lines = {
        { id = "f2_default", text = "Think about it. A satyr expects a sword or a speech, and both were tried, and his minions came for everyone who tried them. What he never expects is a quiet hand in his pack." },
      },
      choices = {
        { text = "Stealth has its place.", next = "BACK", reply = "It does, and against Sethir it is the only place left. Remember that when you go looking for him.", fx = { align = { honor = -1 }, affinity = 1 } },
        { text = "I'd rather face an enemy openly.", next = "BACK", reply = "His last visitors felt the same, and they met the end you would. Openness is a fine virtue in a city and a poor one in his grove.", fx = { align = { honor = 1 }, trait = { brave = 1 } } },
      },
    },
    why = {
      lines = {
        { id = "wh_default", text = "Our enemies are older than your kingdoms and patient as stone, and not all of them can be fought in the open. The Sentinels guard the gates; we watch the places the gates don't reach." },
        { id = "wh_rogue", when = { class = "ROGUE", race = "Human" },
          text = "You'd know, human; your SI:7 has the same idea. Our ways are older, and quieter, but the Alliance needs both kinds of shadow." },
      },
      choices = {
        { text = "That's honest of you.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I hear what moves in the dark parts of the forest. Choose your question carefully; I don't answer twice." } },
    background = { { id = "tp_bg", text = "I teach rogues. What I did before that isn't anyone's business." } },
    advice = { { id = "tp_ad", text = "Watch the hands, not the face. The face lies more often." } },
    satyrs = { { id = "tp_satyrs", text = "Old enemies, twisted from our own people. They hide on the edges of Teldrassil, and they know more than they should." } },
    ravenholdt = { { id = "tp_ravenholdt", text = "I've heard of Ravenholdt, always from people who were careful to say it quietly. If they want you, they'll find you, so don't go looking." } },
    highborne = { { id = "tp_highborne", text = "Azshara's court had its knives too, you know, more of them than anyone admits. Some of what I teach is older than this tree." } },
    booty_bay = { { id = "tp_booty_bay", text = "A goblin port where the law is whoever paid last. It's a useful place to sell what you'd rather not explain, though I'd never recommend it." } },
    onyxia = { { id = "tp_onyxia", text = "A black dragon in the southern marsh, the stories go. Rogues who go after a dragon's hoard tend to become part of it." } },
    _none = { { id = "tp_none", text = "I don't know, and I wouldn't tell a stranger if I did." } },
  },
}

-- Jocaste: hunter trainer in the Enclave; stern, revered; teaches young hunters to train their pets.
P:NPC {
  key = "jocaste", id = TODO_NPC("Jocaste"), name = "Jocaste",
  title = "Hunter Trainer",
  bible = "bibles/enclave.md", role = "trainer", tier = "quest",
  communities = { "darnassus" }, temper = { "stern", "steady" }, values = { "wise", "proud" },
  notices = { "class", "pet", "lock_pact" },

  impression = {
    first = "She is stern, but she watches the young ones with pride.",
    third = "{name} met Jocaste, the stern and respected hunter trainer of the Cenarion Enclave.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, hunter, and your companion looks well. That tells me more about you than any boast could." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've come to the Enclave again. Speak plainly, and see that your companion is cared for; I'll know if it isn't." },
    { id = "g_hunter", when = { class = "HUNTER" }, text = "Welcome to the Cenarion Circle, hunter. Is your companion fed and well?" },
    { id = "g_other", text = "You've come to the Enclave. Speak plainly, and I'll answer plainly." },
    { id = "g_road20", when = { class = "HUNTER", minLevel = 20, maxLevel = 39 }, text = "There you are, with your companion fat and your quiver light. Sit down and tell me where the road has taken you, hunter." },
    { id = "g_road40", when = { class = "HUNTER", minLevel = 40 }, text = "I hear mail on you, hunter, and you've learned to make it whisper. That took me fifty years, so do not tell me how long it took you." },
  },

  notice = {
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "A priest among the hunters. You'll find we mend our own beasts as often as you mend people, though we use rather less prayer." },
    { id = "n_pet", cat = "pet", when = { pet = { family = "Cat" } },
      text = "A good cat, and well kept. Mind its claws in the Enclave; the druids take it personally." },
    { id = "n_pet_any", cat = "pet", when = { class = "HUNTER", pet = { named = true } },
      text = "{pet} looks healthy and alert. That tells me more about you than anything you could say." },
    { id = "n_lock_pact", cat = "lock_pact", when = { class = "WARLOCK", aura = { 6307, 7804, 7805, 11766, 11767 } },
      text = "My cat bristles at the heat in your blood, and so do I, for that is an imp's fever in you and not your own warmth. A bond freely made doesn't burn, warlock." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Some do, by asking too much of the spirits. Yours must give as much as they take, because that is the law of the wild, and I keep it." } },
      choices = {
        { text = "Balance is wise, Jocaste. I will respect it.", next = "BACK", reply = "Then the forest will welcome you, shaman, as it welcomes any who keep its law. I will be watching, but kindly.", fx = { align = { order = 1 } } },
        { text = "Balance is for hunters. My spirits have their own law.", next = "BACK", reply = "Every law answers to the forest in the end, whether its keeper admits it or not. I hope your spirits learn that gently.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Every living thing has a place in it, and a healer's place is to mend what the hunt leaves behind. Don't heal the beast my hunters have rightly brought down, though, for that is not mercy, it is meddling." } },
      choices = {
        { text = "Mercy is never meddling, Jocaste, and I'll heal what suffers.", next = "BACK", reply = "Then heal what suffers, and I will not quarrel with your mercy. Only do not mend a beast my hunters have rightly brought down.", fx = { align = { light = 1 } } },
        { text = "Then I'll leave the hunt's dead to the balance.", next = "BACK", reply = "That is wise, priest, and harder than most healers can bear. The wolves that eat tonight keep the deer from starving next winter.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "There is corruption, like the fel moss that has turned the Gnarlpine, and I would have you strike it wherever you find it. But a wolf that kills a deer is not evil, and I'd thank you not to judge it as if it were." } },
      choices = {
        { text = "The balance is yours to keep, so I'll strike only corruption.", next = "BACK", reply = "That is all I ask, and it is more than most paladins manage. Corruption is enemy enough for any blade.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Anything that preys on the helpless is evil, to my eyes.", next = "BACK", reply = "Evil to your eyes, perhaps, but the owl is not evil to the mouse it eats. Strike the fel moss and leave the hunt alone.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "A warrior can, though most don't try, because steel teaches you to strike first and ask nothing. Learn the beasts of Teldrassil before you cut them down, and you'll find that fewer of them need cutting." } },
      choices = {
        { text = "I'll learn the forest before I draw a blade in it.", next = "BACK", reply = "Very few warriors earn the forest's trust, and you may be one. Begin with the sabers.", fx = { align = { honor = 1 } } },
        { text = "A beast that charges me gets my blade. That's balance enough.", next = "BACK", reply = "It is a kind of balance, I suppose, but a crude one. Learn which beasts charge to kill and which charge only to warn.", fx = { align = { honor = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "A hunter hides to watch the balance, and strikes only when the balance asks it. A rogue hides for whatever reason pleases them, and that is the difference, so take care which of the two you become." },
      },
      choices = {
        { text = "I'll strike only when there's need, as a hunter does.", next = "BACK", reply = "A hunter's heart under a rogue's cloak. I will gladly teach it. Strike seldom, and strike true.", fx = { align = { light = 1 } } },
        { text = "I hide for my own reasons, and they stay mine.", next = "BACK", reply = "As you wish, but the forest learns your reasons by watching you. Be sure they are reasons you would like it to know.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "A hunter's companion is bound by trust and freely given, while your servant is bound by chains and hates you for them. The forest knows the difference, and you'll find every beast in Teldrassil does too." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "A hunter's companion is bound by trust and freely given, while your servant is bound by chains and hates you for them. Watch the way {pet} looks at you when you turn your back, and then tell me the forest is wrong to know the difference." },
      },
      choices = {
        { text = "Then I'll be gentler with what I keep, at least.", next = "BACK", reply = "That is a start, and more than most who walk your road offer. Even a chained thing feels kindness.", fx = { align = { light = 1 } } },
        { text = "Chains work. Trust is slower and less reliable.", next = "BACK", reply = "Chains work until they break, and every chain does in the end. I would not want to be near you on that day.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    sabers = {
      lines = {
        { id = "sb_default", text = "You learned the first lesson before you came to me, I see: a saber carries you because it chooses to. Riders make patient hunters or impatient ones, so which are you?" },
      },
      choices = {
        { text = "Patient. A hunt is won in the waiting.", next = "BACK", reply = "Then the saber taught you well, and so will I. Sit with me by the moonwell one evening, and we will see which of us moves first.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Impatient. The saber taught me speed.", next = "BACK", reply = "Speed has its place, but the saber also taught you when to stop. Learn that part of the lesson, too.", fx = { align = { order = -1 } } },
      },
    },
    human_h = {
      lines = {
        { id = "hh_default", text = "Somewhere I didn't expect, and I'll admit it. Your people fence the land and farm it, so the balance is harder to see in Elwynn than in Ashenvale, but a hunter who learns to see it there will see it anywhere." },
        { id = "hh_wood", when = { origin = "human_eastvale_woodsman" },
          text = "A woodsman's child from Eastvale. Then you grew up between the axe and the forest, and you know already that a tree is not only lumber; that puts you ahead of most of my students." },
      },
      choices = {
        { text = "What do you see in Elwynn that I don't?", next = "human_h2" },
        { text = "Every land feeds its hunters. Mine included.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    human_h2 = {
      lines = {
        { id = "hh2_default", text = "Wolves pushed off their ground by your farms, and bears driven down by your logging camps, and both of them turning on the roads. Nothing in a forest goes hungry without a reason, and the reason is usually one of us." },
      },
      choices = {
        { text = "People have to eat too.", next = "BACK", reply = "They do, and so do the wolves, which is the whole trouble. Find a way for both of you to eat and you will have found balance.", fx = { align = { order = 1 } } },
        { text = "Then the land should be given back.", next = "BACK", reply = "Perhaps it should, though I doubt your kings would hear it. The wolves would thank you, if they could.", fx = { align = { order = -1 } } },
      },
    },
    gun_h = {
      lines = {
        { id = "gh_default", text = "Every beast in Teldrassil heard you arrive, I'm sure, and so did the Sentinels on the far bridges. I won't tell you to put it down, since Ironforge's hunters swear by them, but a bow lets the forest keep its silence, and the forest remembers who keeps it." },
      },
      choices = {
        { text = "A clean kill matters more than a quiet one.", next = "BACK", reply = "It does, and I will not argue that a clean kill is a kindness. Only remember that the whole forest heard it.", fx = { align = { order = -1 } } },
        { text = "I'll learn the bow as well, then.", next = "BACK", reply = "Good, and you will find the bow teaches patience that powder never does. Come and see me when your arm is ready.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "The same, though from different ends of it, because a hunter takes what the wild can spare and a druid mends what it cannot. When the Gnarlpine went mad it was my hunters who were sent and your Circle who grieved, and I think both of them were right." } },
      choices = {
        { text = "I'd rather cure a maddened furbolg than see any hunter shoot it.", next = "BACK", reply = "So would I, druid, and so would every hunter worth their bow. Cure what you can, and we will do what we must with the rest.", fx = { align = { honor = 1 } } },
        { text = "Sometimes the arrow is the kinder cure, and I accept that.", next = "BACK", reply = "It sometimes is, and accepting it is a hard lesson for a druid. I am sorry you had to learn it.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "A mage can respect anything, if they choose to, but the arcane takes from the world and seldom asks. A hunter's first lesson is awe, and I'd say it should be yours too, before you learn another spell." },
      },
      choices = {
        { text = "Awe first, then. I'll take the lesson.", next = "BACK", reply = "Good, and you will find the forest a stranger and finer place for it. Stand under the old trees at Starbreeze one dawn before you cast anything.", fx = { align = { order = 1 } } },
        { text = "The arcane is a tool, not a sin.", next = "BACK", reply = "A tool that tore our homeland in half, mage. I will not call it a sin, but I will not call it a friend either.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    dd_hunt = {
      lines = {
        { id = "ddh_default", text = "Good, because a hunt that cannot kill you teaches nothing. Shadumbra, Ursangous and Sharptalon have killed better-armed hunters than you, and the orcs of Splintertree send their young hunters after them to prove themselves. Wear what you took with some pride." },
      },
      choices = {
        { text = "They were magnificent beasts. I'm almost sorry.", next = "BACK", reply = "Almost sorry is the right measure. A hunter who feels nothing has stopped hunting and started butchering.", fx = { align = { light = 1 } } },
        { text = "Beasts like that exist to be bested.", next = "BACK", reply = "Spoken with a young hunter's pride, and I won't scold it out of you. The forest will do that soon enough.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_hunt", tags = { "news" }, when = { killed = { name = { "Ursangous", "Shadumbra", "Sharptalon" } } }, text = "Word came up from Ashenvale that you brought down one of its great beasts, the old bear, the black saber or the hippogryph of the high cliffs. There is no finer proof of a hunter in Kalimdor, and I will say so to anyone who asks." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest. Respect the balance, as I tell my hunters, and you'll find the beasts of Teldrassil kinder to a healer than to a hunter." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin. Your order judges good and evil, I'm told, but in the wild there is only the balance, and the balance does not take sides." },
        { id = "h_default", text = "I am Jocaste, and I train the hunters of Darnassus. Always respect the balance and live in awe of the nature around you, because that's the first lesson, and the last." },
        { id = "h_path", tags = { "news" }, when = { questActive = TODO_QUEST("The Hunter's Path") },
          text = "Yes, it's time. You're skilled enough to keep a beast at your side, so go to Dazalar in Dolanaar; he'll set you on the path to earning one." },
        { id = "h_beast", tags = { "news" }, when = { questActive = TODO_QUEST("Training the Beast") },
          text = "A fledgling hunter, with a companion of your own now. I can teach you to train it, to feed it and to call it back if it falls, so listen well." },
        { id = "h_beast_done", when = { questDone = TODO_QUEST("Training the Beast") },
          text = "You and your companion have grown since we last spoke. Remember the balance, and we shall speak again when you're ready for more." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "You move like a hunter stalking, rogue, only without the respect. The forest still notices you, even if the guards don't." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "The beasts have been restless since you came in, and so am I. Whatever walks behind you is no part of the balance I teach." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior. You'll find no training here, but you may stand and listen if you keep still." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid, a keeper of the balance as my hunters are. Yours is the gentler half of the work, though I've seen a druid in cat shape who would shame any hunter of mine." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "A mage. The Highborne's magic once tore this world apart, and I cannot greet you without remembering it." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman. Balance is the oldest law of the wild, older than my people's memory, so tell me whether your spirits respect it or upset it." },
      },
      again = {
        { id = "h_again", text = "I'll listen as the forest listens, without hurry." },
        { id = "h_again2", text = "Another question? Good. Ask whatever you like, and I will tell you if it is a foolish one." },
      },
      choices = {
        { text = "That beast in Ashenvale nearly killed me.", next = "dd_hunt", when = { killed = { name = { "Ursangous", "Shadumbra", "Sharptalon" } } } },
        { text = "Train me.", next = "BUSINESS", when = { class = "HUNTER" } },
        { text = "What is the balance you teach your hunters?", next = "balance" },
        { text = "Choosing a companion must take care.", next = "companion" },
        { text = "Who else teaches hunters here?", next = "dorion" },
        { text = "How do I teach my companion new tricks?", next = "teach", when = { class = "HUNTER" } },
        { text = "I rode nightsabers before I ever drew a bow.", next = "sabers", when = { origin = "nightelf_nightsaber_rider" } },
        { text = "Humans hunt too. Where do I fit?", next = "human_h", when = { race = "Human", class = "HUNTER" } },
        { text = "My rifle serves me as well as any bow.", next = "gun_h", when = { race = "Dwarf", class = "HUNTER" } },
        { text = "What does a hunter think of a rogue's stealth?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Can a warrior keep the balance as a hunter does?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Is my companion really so different from a hunter's pet?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Does a priest have any place in the balance, Jocaste?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Is there no evil in the wild, Jocaste?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do hunters and druids keep the same balance, Jocaste?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Can a mage respect the balance, Jocaste?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Do you think shamans upset the balance, Jocaste?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Where does the hunter's road go from here, Jocaste?", next = "hr_road", when = { class = "HUNTER", minLevel = 10 } },
        { text = "Why do kaldorei hunters still walk beside beasts?", next = "ne_why", when = { race = "NightElf" } },
        { text = "Farewell, Jocaste.", next = "END" },
      },
    },
    balance = {
      big = true,
      lines = {
        { id = "ba_default", text = "Take only what you need, and never kill for the pleasure of it. The forest feeds the hunter as long as the hunter remembers that she belongs to the forest, and not the other way around." },
      },
      choices = {
        { text = "The wild should be left to itself.", next = "BACK", reply = "Left to itself, it would be in balance, yes, if it were not for us. That is why someone has to stand between.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Someone has to keep the wild in order.", next = "BACK", reply = "Order and balance are not the same thing, friend, and the druids still argue it. A hunter only keeps the scales from tipping.", fx = { align = { order = 1 } } },
        { text = "And those who break the balance on purpose?", next = "balance2" },
      },
    },
    balance2 = {
      lines = {
        { id = "b2_default", text = "Poachers, demons, orcs with axes in Ashenvale? We answer them, with arrows if we must. Balance isn't the same thing as peace, and every hunter learns that sooner or later." },
      },
      choices = {
        { text = "Then I'll answer them too.", next = "BACK", reply = "Good, and Ashenvale will need every bow you can give it. Answer them well.", fx = { align = { honor = 1 }, trait = { brave = 1 } } },
        { text = "I'd rather avoid fights I don't need.", next = "BACK", reply = "Wise, though they rarely give you a choice. Balance has teeth, and you must be ready to use them.", fx = { align = { honor = -1 }, trait = { cautious = 1 } } },
      },
    },
    companion = {
      lines = {
        { id = "cm_default", text = "You don't choose; you earn. A beast that follows you because you beat it will leave the first chance it gets, but one that follows you because you fed it and stood by it will die for you." },
        { id = "cm_hunter", when = { class = "HUNTER", pet = { named = true } },
          text = "Look at {pet}, and ask yourself whether it follows you from fear or from trust. You already know the answer; the beast knows it too." },
      },
      choices = {
        { text = "I'll earn its trust, then.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    teach = {
      lines = {
        { id = "tc_default", text = "Patiently, and one lesson at a time, the same way I teach you. A beast learns from what it sees you do far more than from what you tell it, so fight cleanly in front of it." },
      },
      choices = {
        { text = "A companion should obey, first and always.", next = "BACK", reply = "Obedience is easy to get and quick to lose. A companion that trusts you will obey without being asked.", fx = { align = { order = 1 }, trait = { stern = 1 } } },
        { text = "A companion should be free to follow its instincts.", next = "BACK", reply = "Free, yes, but guided by you, or its instincts will lead it into an orc's camp. A wise companion follows both.", fx = { align = { order = -1 }, affinity = 1 } },
      },
    },
    dorion = {
      lines = {
        { id = "do_default", text = "Dorion, over there with his wolf, Shadow. He's gentler than I am, and the young ones like him better, which is how it should be, since they learn more from me." },
      },
      choices = {
        { text = "A stern teacher is a good one.", next = "BACK", reply = "It is, but Dorion's kindness teaches lessons I never could. The young ones need both of us.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Kindness teaches too.", next = "BACK", reply = "It does, and Dorion is living proof of it, though I would never tell him so. Shadow is the best-behaved wolf on Teldrassil.", fx = { align = { order = -1 }, trait = { kind = 1 } } },
      },
    },
    hr_road = {
      hub = true,
      lines = {
        { id = "hr_default", text = "Further than you can see from Teldrassil's roots, and it will change you on the way. Ask me about what lies ahead, and I'll tell you what I tell every hunter of the Enclave who asks." },
        { id = "hr_far", when = { minLevel = 50 }, text = "You're near the end of what I can teach, and I'm glad of it. Ask what you will, and I'll tell you what little lies beyond." },
      },
      again = {
        { id = "hr_again", text = "More about the road? I have time, and so does the balance." },
        { id = "hr_again2", text = "Your companion seems to be listening too. Continue when you're ready." },
      },
      choices = {
        { text = "What comes after the taming?", next = "hr_aspects" },
        { text = "They say I'll learn to feign death.", next = "hr_feign", when = { minLevel = 24 } },
        { text = "Hunters wear mail later. Isn't that heavy for us?", next = "hr_mail", when = { minLevel = 34 } },
        { text = "I've heard of a bow the Ancients give.", next = "hr_rhok", when = { minLevel = 50 } },
        { text = "That's enough of the road.", next = "hello" },
      },
    },
    hr_aspects = {
      lines = {
        { id = "hra_default", text = "More aspects, each a lesson from a beast: the hawk for a steady eye, the cheetah for the long road, and later the beast and the pack, when you've earned the right to share what you've learned with others. Then traps, which the Sentinels taught us, and shots that slow or sting." },
      },
      choices = {
        { text = "The pack's aspect. Do others really run faster?", next = "hr_aspects2" },
        { text = "Something else about the road.", next = "hr_road" },
      },
    },
    hr_aspects2 = {
      lines = {
        { id = "hra2_default", text = "They do, and they'll curse you for it when something leaps out of the brush and they're too quick to dodge. Use it on the road and drop it in a fight, and your friends will keep trusting you." },
      },
      choices = { { text = "Run together, fight wary. I'll remember.", next = "hr_road" } },
    },
    hr_feign = {
      big = true,
      lines = {
        { id = "hrf_default", text = "You will, and it's the strangest gift on the whole road: you fall, and stop breathing, and let your enemy believe it has won, and then you rise when it turns away. The Sentinels laughed when they first saw us do it, and then they asked us to teach them." },
      },
      choices = {
        { text = "It's cunning, and cunning keeps a hunter alive.", next = "hr_road", reply = "It does, and the owl and the opossum agree with you. Use it well.", fx = { align = { honor = -1 } } },
        { text = "It feels dishonest, falling without a wound.", next = "hr_road", reply = "Then use it only to save your companion or your friends, and never to save your pride. That is honour enough.", fx = { align = { honor = 1 } } },
        { text = "Does it ever fail?", next = "hr_feign2" },
      },
    },
    hr_feign2 = {
      lines = {
        { id = "hrf2_default", text = "Against the clever ones, yes, and against things that do not care whether you are dead before they eat you. Ogres fall for it every time, and the Warsong rarely do anymore, so don't stake your life on it twice in one day." },
      },
      choices = { { text = "Something else about the road.", next = "hr_road" } },
    },
    hr_mail = {
      lines = {
        { id = "hrm_default", text = "It is, at first, and the leather-wearers will pity you for a season. But the beasts you'll face in Feralas and the Hinterlands bite through leather like bark, and a hunter in mail lives long enough to learn to move quietly in it." },
        { id = "hrm_ne", when = { race = "NightElf" }, text = "For us more than most, since our people were made to move like wind through leaves. But the beasts of Feralas and the Hinterlands bite through leather like bark, and a kaldorei in mail lives long enough to learn to move quietly in it, which I promise you can be done." },
      },
      choices = {
        { text = "Then I'll learn to move quietly in mail.", next = "hr_road", fx = { affinity = 1 } },
        { text = "Something else about the road.", next = "hr_road" },
      },
    },
    hr_rhok = {
      lines = {
        { id = "hrr_default", text = "Rhok'delar, the longbow of the Ancient Keepers. Vartrus the Ancient guards the old groves of Felwood, and they say he will shape it for a hunter who brings him a petrified leaf from the deepest fires under Blackrock and proves {g:himself|herself} against the demons that hunt hunters." },
      },
      choices = {
        { text = "Demons that hunt hunters?", next = "hr_rhok2" },
        { text = "Something else about the road.", next = "hr_road" },
      },
    },
    hr_rhok2 = {
      lines = {
        { id = "hrr2_default", text = "Four of them, wearing fair faces, who have killed better hunters than either of us. Vartrus asks you to face each one with only your companion beside you, because a bow of the Ancients is not given to someone who needed an army to earn it." },
      },
      choices = {
        { text = "Then I'll face them, when I'm ready.", next = "hr_road", fx = { affinity = 1 } },
        { text = "That sounds like a fine way to die.", next = "hr_road", reply = "It is. Go anyway, when the time comes." },
      },
    },
    ne_why = {
      big = true,
      lines = {
        { id = "nwy_default", text = "The beasts walked with us before there was any magic in our hands, and they kept walking with us after we threw the magic away. The druids took the forest's shapes and the priestesses served the moon, while we hunters stayed what our grandmothers were: the forest's friends." },
      },
      choices = {
        { text = "That's worth keeping, whatever the druids say.", next = "BACK", reply = "It is, and the wiser druids agree, quietly, when the Archdruid is not listening.", fx = { align = { order = -1 } } },
        { text = "The Circle guides us all. Hunters should heed it.", next = "BACK", reply = "Heed it, yes, but do not let it tell you that your companion is only a lesser kind of shape. That would be the balance broken.", fx = { align = { order = 1 } } },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Hunters bring back more than pelts; they bring news from every corner of the forest. Ask, and I'll share what's worth sharing." } },
    background = { { id = "tp_bg", text = "I teach hunters, and I teach them hard. Ask any of them in ten years whether it was worth it." } },
    advice = { { id = "tp_ad", text = "Feed your companion before you feed yourself. It's watching to see whether you will." } },
    centaur = { { id = "tp_centaur", text = "The centaur of the Barrens and Desolace ride in war bands and hold nothing sacred but the hunt. Respect that, because it means they're good at it." } },
    timbermaw = { { id = "tp_timbermaw", text = "The Timbermaw are proud and quick to anger, but they keep their word, even to those they would sooner see gone from their tunnels." } },
    blackfathom = { { id = "tp_blackfathom", text = "The drowned temple off Ashenvale's coast, where the naga crawl. Bring a pet that can swim, and don't go alone." } },
    emerald_dream = { { id = "tp_emerald_dream", text = "I leave the Dream to the druids. A hunter's job is the waking world, and that keeps me plenty busy." } },
    _none = { { id = "tp_none", text = "That's no concern of the hunt, and Elune gave me only so many years to learn the hunt in. Ask someone else." } },
  },
}

-- Denatharion: druid trainer in the Enclave; sends young druids up to Mathrengyl (Heeding the Call).
P:NPC {
  key = "denatharion", id = TODO_NPC("Denatharion"), name = "Denatharion",
  title = "Druid Trainer",
  bible = "bibles/enclave.md", role = "trainer", tier = "quest",
  communities = { "darnassus" }, temper = { "calm", "patient" }, values = { "wise", "loyal" },
  prejudice = { class = "WARLOCK", amount = 11, why = "Heals land the Legion burned; sees warlocks as keeping its fire alive." },
  notices = { "form", "class", "lock_shadow" },

  impression = {
    first = "He blesses everyone in Cenarius's name, druid or not.",
    third = "{name} met Denatharion, a patient druid trainer of the Cenarion Enclave.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Cenarius bless you, friend, and this time I mean every word. Your hands have healed more than they've harmed, and I've noticed." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Cenarius bless you, I'll say, because I say it to everyone, but I'll not pretend the words come easily." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "Cenarius bless you, I say to everyone, though the words stick today. The groves I heal were burned by the masters you bargain with." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "I've watched you come and go, and no grove has blackened behind you yet. Cenarius bless you, then, and I'll try to mean it." },
    { id = "g_cenarius", text = "The blessings of Cenarius be yours, {class}." },
    { id = "g_druid", when = { class = "DRUID" }, text = "Cenarius bless you, young druid. The forest has been waiting for you to grow into it." },
    { id = "dr_g_bear", when = { class = "DRUID", minLevel = 10, maxLevel = 13 }, text = "Cenarius bless you, young druid, and I think the bear is very near now. Mathrengyl has been asking after you, so climb up to him when we are done." },
    { id = "dr_g_old", when = { class = "DRUID", minLevel = 40 }, text = "Cenarius bless you, and look at you, taller in every shape than when you first sat on my bench. Sit anyway; the bench has forgiven you." },
  },

  notice = {
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "A priest in the Enclave! The Temple and the Circle are old friends who argue, so you're welcome here, as long as you don't take sides." },
    { id = "n_bear", cat = "form", when = { form = { "bear", "cat" } },
      text = "You wear that shape well, but take it off before you sit down, please. The benches are older than you are." },
    { id = "n_travel", cat = "form", when = { form = "travel" },
      text = "Running indoors? The Arch Druid would have words, and none of them kind." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The moss on the stones has drawn back from your boots, and that moss has grown there since the first roots of this city were sunk. I will not offer you tea, but I will ask you to keep to the path." },
  },

  start = "hello",
  nodes = {
    op_ask = {
      big = true,
      lines = {
        { id = "op_ask_default", text = "That is the question young druids ask in whispers. It stands without the blessing the Aspects gave Nordrassil, and the forests at its feet sicken here and there, and yet our people live in its branches and sleep soundly. What do you think of the tree, {class}?" },
      },
      choices = {
        { text = "It's a marvel, and the Archdruid was right to grow it.", next = "op_r1", fx = { affinity = 1, align = { order = 1 }, opinion = { teldrassil_tree = "admire", fandral = "admire" } } },
        { text = "A tree grown without blessing will bear bad fruit.", next = "op_r2", fx = { align = { order = -1 }, trait = { cautious = 1 }, opinion = { teldrassil_tree = "wrong" } } },
        { text = "It's home now. Tend it and stop asking.", next = "op_r3", fx = { affinity = 1, trait = { practical = 1 }, opinion = { teldrassil_tree = "home" } } },
        { text = "The furbolgs and timberlings are sick. Something here is wrong.", next = "op_r4", fx = { trait = { curious = 1 }, opinion = { teldrassil_tree = "uneasy" } }, when = { class = "DRUID" } },
        { text = "I've no answer for that.", next = "BACK" },
      },
    },
    op_r1 = {
      lines = { { id = "op_r1_default", text = "Say so in the Cenarion Enclave and you'll have friends there for life. I hope you're right." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    op_r2 = {
      lines = { { id = "op_r2_default", text = "Hush, now, not so loud under the Archdruid's own branches. Some of us think it, and none of us say it." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    op_r3 = {
      lines = { { id = "op_r3_default", text = "A good answer for a gardener, and maybe the right one. Rellian would agree with you, if he ever stopped fussing over his timberlings long enough to say so." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    op_r4 = {
      lines = { { id = "op_r4_default", text = "So you've seen it too. The Gnarlpine and the timberlings are not the tree's fault, I tell myself, though I tell myself rather often." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Some in the Enclave see you as crude imitators of our craft, others as distant kin. I see a seeker of the world's voices, and a seeker gets my blessing, crude or not." } },
      choices = {
        { text = "I accept your blessing gladly, Denatharion.", next = "BACK", reply = "Then take it, shaman, and walk carefully in the world's wild places. Cenarius would have liked you, I think.", fx = { align = { light = 1 } } },
        { text = "I need no blessing. My spirits are enough.", next = "BACK", reply = "Perhaps they are, for now. A blessing costs nothing to carry, though, and you may be glad of it someday.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "That healing begins with the one being healed and not with the healer's power, which the young ones are slow to learn. A priest sits with the dying, and a druid too often rushes to save what was meant to go back to the earth." } },
      choices = {
        { text = "Every life is worth saving, whatever the earth wants.", next = "BACK", reply = "Every life is worth honouring, but sometimes honour means letting go. I hope you never have to learn that at a bedside.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Some things should be let go, and the druids are right.", next = "BACK", reply = "That is a hard wisdom for a priest to accept, and I respect you for it. The earth takes back what it is owed.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Only when it's swung carelessly, and I suspect your order swings it less carelessly than most. Show my students that strength can be held back as well as used, and you'll teach them something I've struggled to." } },
      choices = {
        { text = "Strength held back is still strength, and I'll show them.", next = "BACK", reply = "Then my students will have a teacher in you, paladin, as much as in me. Come and show them.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Strength is for using, and holding back gets people killed.", next = "BACK", reply = "It is, sometimes, and sometimes the strength that holds back is the only reason anyone lives. I hope you never have to learn which.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Most of my students think a bear's claws make a warrior unnecessary, until the first time they're knocked out of the shape and find themselves on the ground. I tell them to watch how you stand, because a warrior knows how to take a blow, and that is a lesson for any guardian." } },
      choices = {
        { text = "I'll stand in front, so your druids can heal.", next = "BACK", reply = "Every bear needs a wall in front of it, and the druids will remember who stood there.", fx = { align = { honor = 1 } } },
        { text = "Your druids should learn to take their own blows.", next = "BACK", reply = "They do learn it, warrior, eventually, and usually the hard way. Your shield might spare them some of the lesson.", fx = { align = { honor = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Some do, and I tell them it's a different bond, because they become the beast for a while and you walk beside one for years. The best of them come to respect you for it, and the rest grow up eventually." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Some do, and I tell them it's a different bond, because they become the beast for a while and you walk beside one for years. Your {pet} has the calm of a well-loved animal, and Cenarius would be glad of it." },
      },
      choices = {
        { text = "My companion is family, as Cenarius would want.", next = "BACK", reply = "Then Cenarius smiles on you, and so do I. He ran with the stags himself, and he never once called one of them a tool.", fx = { align = { light = 1 } } },
        { text = "It's a hunting beast. Sentiment gets you killed.", next = "BACK", reply = "Perhaps, but so does a lack of it, hunter. The beast that loves you will fight harder than the one that fears you.", fx = { align = { light = -1 } } },
        { text = "I have another question for you, then.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Mostly how you can draw on something so wild without it drawing on you in turn. Malfurion taught us that the arcane was a wound in the world, and so we turned to Cenarius instead; I've yet to meet a mage who could tell me he was wrong." },
      },
      choices = {
        { text = "Maybe he wasn't wrong. I'll take care with the wound.", next = "BACK", reply = "That is all he would ask, and all I ask too. The arcane is less of a danger in careful hands.", fx = { align = { order = 1 } } },
        { text = "Malfurion knew nature. He didn't know my craft.", next = "BACK", reply = "He knew the world your craft wounded, mage, and that is knowledge enough. I would not say that near the Enclave.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "There is, slowly, and so Felwood still has druids working at its edges instead of only graves. It takes a hundred of us a year to cleanse what one careless summoner can burn in an afternoon, so you'll understand why I do not offer you tea." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "There is, slowly, and so Felwood still has druids working at its edges instead of only graves. It takes a hundred of us a year to cleanse what one careless summoner can burn in an afternoon, and the grass under your servant is browning as we speak, so you'll understand why I do not offer you tea." },
      },
      choices = {
        { text = "Then I'll be the careful kind, whatever you take me for.", next = "BACK", reply = "There is such a thing, though there are far too few of you. I will hold you to it.", fx = { align = { light = 1 } } },
        { text = "Rot spreads quicker than you heal. That's your problem, druid.", next = "BACK", reply = "It does, and that is exactly why I refuse to stop. I have walked Felwood, and I would not wish its poisoned springs on anyone.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    forms = {
      big = true,
      lines = {
        { id = "fm_default", text = "Every young druid asks me that, and every old one has a different answer. The bear stands and holds, the cat hunts unseen, the seal goes where we can't, and your true shape is the one you are when you come back from them." },
      },
      choices = {
        { text = "The bear. Stand where everyone can see you.", next = "forms2", fx = { align = { honor = 1 } } },
        { text = "The cat. Strike before they know you're there.", next = "forms2", fx = { align = { honor = -1 } } },
        { text = "And what if I don't come back?", next = "forms2" },
      },
    },
    forms2 = {
      lines = {
        { id = "fm2_default", text = "You'll not be the first, and that's why Mathrengyl tests the heart and not only the body. Come back to yourself every evening, even when it would be easier to stay four-footed, and you'll be fine." },
      },
      choices = { { text = "I'll remember that. Something else.", next = "BACK", fx = { learn = { "cenarion_circle" } } } },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Cenarius blesses all that lives in balance with the world, and a quiet step doesn't trouble that balance at all. What you do when you get where you're going is another matter, and I'll trust you to judge it as the wild would." },
      },
      choices = {
        { text = "I'll strike only when I must.", next = "BACK", reply = "Closer to balance than most of your trade. Cenarius would not object to that.", fx = { align = { light = 1 } } },
        { text = "The wild kills without a second thought, and so do I.", next = "BACK", reply = "The wild kills to eat, rogue, not for coin. There is a difference, and the forest knows it even if you do not.", fx = { align = { light = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest. The young druids think healing is all growing vines over wounds, so I'm always glad when a priest comes by to remind them there's more than one way." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin, in the Enclave. The young druids will stare at your armor, I'm afraid, because they think anything made of iron must be at war with the forest." },
        { id = "h_default", text = "I am Denatharion, one of those who teach the young druids of the Enclave. Most of them come to me knowing how to grow a vine and leave knowing why they shouldn't always." },
        { id = "h_call", tags = { "news" }, when = { questActive = TODO_QUEST("Heeding the Call") },
          text = "Mathrengyl Bearwalker has asked for you by name, young druid. He's on the second floor of the Arch Druid's tree, and you'll find no wiser teacher in all of Teldrassil." },
        { id = "h_bear_done", when = { questDone = TODO_QUEST("Body and Heart") },
          text = "You've met the Great Bear, I can tell; you stand differently. Mathrengyl chose well." },
        { id = "dr_h_young", when = { class = "DRUID", maxLevel = 9 },
          text = "You've come up from Dolanaar with Wrath and a little Rejuvenation, I expect, and a great many questions. Ask them, because the questions are what I'm here for." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "A mage in the Enclave, studying us studying the land. I suppose that's fair, since we spend enough time wondering about you." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "I spend my years healing the scars the Legion left on this world, and you trade with its servants. You'll forgive me if I don't bless you." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You again. I still don't like what you carry, but you've kept it leashed longer than I expected. What is it you need?" },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "I teach young druids to heal burned places, and you smell faintly of one. You'll understand if I'd rather you kept walking." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Cenarius bless you, warrior. Even those who will never take a shape are welcome in the Enclave." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Cenarius bless you, hunter, and whatever walks beside you. You and my students share a love of the wild, though you show it differently." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "Cenarius bless you, rogue, even if you walk too quietly for the young druids' comfort. They're used to hearing people coming before they see them." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman. Cenarius bless you, even though your path is different from ours; the Enclave argues about such things, but I have lived too long to bother." },
      },
      again = {
        { id = "h_again", text = "The Enclave is slow, and so are its answers, but they come." },
        { id = "h_again2", text = "Keep asking, then, since questions are how roots find water." },
      },
      choices = {
        { text = "Is Teldrassil a true world tree?", next = "op_ask" },
        { text = "Train me.", next = "BUSINESS", when = { class = "DRUID" } },
        { text = "Who is Cenarius, to you?", next = "cenarius" },
        { text = "A young druid must have much to learn.", next = "first" },
        { text = "How is the Circle under Fandral?", next = "circle" },
        { text = "Which shape is truest to a druid?", next = "forms", when = { class = "DRUID" } },
        { text = "Why give the Mark of the Wild to strangers?", next = "d_mark", when = { class = "DRUID", maxLevel = 29 } },
        { text = "Entangling Roots and Hibernate. Aren't they cruel?", next = "d_roots", when = { class = "DRUID", minLevel = 8 } },
        { text = "I've met the Great Bear and Lunaclaw, Denatharion.", next = "d_bearback", when = { class = "DRUID", questDone = TODO_QUEST("Body and Heart") } },
        { text = "The Sentinels say the druids slept while they bled.", next = "d_sentinels", when = { race = "NightElf" } },
        { text = "Why do you bless everyone, even those who aren't druids?", next = "d_bless", when = { ["not"] = { class = "DRUID" } } },
        { text = "What do druids wonder about mages?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "What do druids think of warriors, Denatharion?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Do your young druids envy a hunter's companion?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Is there any healing for what was done to Felwood?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "What can young druids learn from a priest, Denatharion?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Is iron really at war with the forest, Denatharion?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Does Cenarius bless rogues as well, Denatharion?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Do the druids argue about shamans, Denatharion?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Why do the old druids sleep in the barrow dens?", next = "ne_barrow", when = { race = "NightElf" } },
        { text = "Hunters and druids both live with beasts. Are we rivals?", next = "hunt_d", when = { class = "HUNTER" } },
        { text = "Farewell.", next = "END" },
      },
    },
    d_mark = {
      big = true,
      lines = { { id = "dr_mark", text = "Oh, I bless everyone, as you may have noticed. The Mark of the Wild is the forest saying that a creature belongs to it, and I have never met a creature the forest would turn away, not even a gnome." } },
      choices = {
        { text = "Then I'll mark every traveller I pass.", next = "BACK", reply = "Cenarius bless you for it, and so will a great many confused travellers.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'll keep it for those who've earned it.", next = "BACK", reply = "That is your choice to make, young druid, though the forest has never once asked me to earn the rain.", fx = { align = { light = -1 } } },
        { text = "And Thorns? Is that a blessing too?", next = "d_mark2" },
      },
    },
    d_mark2 = {
      lines = { { id = "dr_mark2", text = "Thorns is a blessing with an edge to it, like a wild rose, which is the forest's favourite sort of joke. Put it on whoever stands in front, and let the wolves learn some manners." } },
      choices = { { text = "I have another question for you, Denatharion.", next = "BACK" } },
    },
    d_roots = {
      big = true,
      lines = { { id = "dr_roots", text = "No crueller than a bramble, and kinder than a blade, though my students think otherwise once they've watched a boar fight the roots. Hibernate comes later, and that one I like better, because a sleeping bear harms nobody and wakes no worse for it." } },
      choices = {
        { text = "Better to bind a foe than kill it.", next = "BACK", reply = "Not always, but more often than the young believe. Cenarius bless the patient hand.", fx = { align = { honor = 1 } } },
        { text = "The roots only hold it still for the killing blow.", next = "BACK", reply = "That is how most use them, and I won't pretend otherwise. Only remember that you chose the blow.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else, Denatharion.", next = "BACK" },
      },
    },
    d_bearback = {
      lines = { { id = "dr_bearback", text = "Then tell me honestly whether you were dazed afterwards. Every druid is, and the ones who say they weren't are lying to their teacher." } },
      choices = {
        { text = "I was. It took a day to remember my name.", next = "BACK", reply = "Good, then it took properly. Mine took three days, and Mathrengyl brought me soup.", fx = { affinity = 1 } },
        { text = "Not at all. I knew the bear at once.", next = "BACK", reply = "Lucky or proud, one of the two, and I'll find out which in a year or two.", fx = { trait = { proud = 1 } } },
      },
    },
    d_sentinels = {
      big = true,
      lines = {
        { id = "dr_sentinels", text = "They do say it, and they're right to, because the Sisterhood held our people together for ten thousand years while we walked the Dream. I have never once argued with a Sentinel about it, and I've been glad of their arrows every day since we woke." },
        { id = "dr_sentinels_dr", when = { class = "DRUID" }, text = "They do say it, young druid, and you'll hear it more now that you wear the Circle's colours. The Sisterhood held our people together for ten thousand years while we walked the Dream, and I have never once argued with a Sentinel about it." },
      },
      choices = {
        { text = "The druids' sleep kept the world whole. It mattered.", next = "BACK", reply = "I believe it did, though I'd rather a Sentinel said so than a druid. Bless you for saying it.", fx = { align = { order = 1 }, opinion = { druids = "admire" } } },
        { text = "The Sisterhood paid for the Circle's dreaming.", next = "BACK", reply = "They did, and the Circle has a long debt to pay. I try to pay a little of it every day.", fx = { align = { order = -1 }, opinion = { druids = "wary" } } },
        { text = "I had something else on my mind, Denatharion.", next = "BACK" },
      },
    },
    d_bless = {
      lines = {
        { id = "dr_bless", text = "Have you ever seen rain choose between the warrior and the druid? I've never seen why I should be stingier than rain. Besides, a blessing given freely is one you never have to explain." },
        { id = "dr_bless_war", when = { class = "WARRIOR" }, text = "Rain falls on the warrior and the druid alike, and I've never seen why I should be stingier than rain. You'll stand in front of some young druid one day, and I'd like the blessing to be there already when you do." },
        { id = "dr_bless_mage", when = { class = "MAGE" }, text = "Rain falls on the mage and the druid alike, and the forest never asked who drank from the Well. A blessing given freely is one you never have to explain, even to the Arch Druid." },
      },
      choices = { { text = "Then I'll take it gladly. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    cenarius = {
      big = true,
      lines = {
        { id = "ce_default", text = "The forest's demigod, and the first teacher of our druids, long ago. He fell in the war against the orcs, in Ashenvale, and we still teach in his name because the forest hasn't forgotten him either." },
      },
      choices = {
        { text = "The orcs should answer for his death.", next = "BACK", reply = "Many say so, and the Sentinels in Ashenvale make them answer every day. I am not sure the forest wants the war to go on forever.", fx = { align = { honor = 1 }, learn = { "warsong" } } },
        { text = "Vengeance won't bring him back.", next = "BACK", reply = "No, it will not, and I am glad someone sees it. His children still walk the woods, and they need us more than our anger does.", fx = { align = { honor = -1 }, learn = { "warsong" } } },
        { text = "Do druids still feel him?", next = "cenarius2" },
      },
    },
    cenarius2 = {
      lines = {
        { id = "c2_default", text = "Some say they do, in the old groves, and I won't tell them they're wrong. I feel the forest, and most days I don't need it to answer." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    first = {
      lines = {
        { id = "fi_default", text = "Patience, then the bear, then the rest. A druid who rushes the shapes ends up wearing them badly, like a borrowed cloak." },
        { id = "fi_druid", when = { class = "DRUID", maxLevel = 15 },
          text = "You'll learn it soon enough. When Mathrengyl sends for you, go at once, and don't be ashamed if the Great Bear leaves you a little dazed." },
      },
      choices = {
        { text = "Patience isn't my strength.", next = "BACK", reply = "It is no one's, at first, and the bear will teach it to you whether you like it or not. Come back when you are ready to be humbled.", fx = { align = { order = -1 }, trait = { witty = 1 } } },
        { text = "Discipline first, then. I understand.", next = "BACK", reply = "Most of my students take years to say that. The bear will be kind to you.", fx = { align = { order = 1 }, affinity = 1 } },
      },
    },
    circle = {
      lines = {
        { id = "ci_default", text = "Busy, and loud, and growing like the tree. The Arch Druid has a vision for Teldrassil, and he pursues it harder than anyone, which some admire and some find tiring." },
      },
      choices = {
        { text = "I can't tell which you are.", next = "circle2" },
        { text = "I have another question for you.", next = "BACK", fx = { learn = { "cenarion_circle" } } },
      },
    },
    circle2 = {
      lines = {
        { id = "c2b_default", text = "A teacher, which means I admire him on the days I'm rested and find him tiring on the others. Don't tell him which day it is." },
      },
      choices = {
        { text = "A leader needs that drive.", next = "BACK", reply = "It does, and Fandral has more drive than the rest of the Circle put together. I only wish it came with a little more rest.", fx = { align = { order = 1 }, learn = { "cenarion_circle" } } },
        { text = "A leader needs to listen, too.", next = "BACK", reply = "It does, and I have told him so more than once, gently, on a rested day. Perhaps you could try on a tired one.", fx = { align = { order = -1 }, learn = { "cenarion_circle" } } },
      },
    },
    ne_barrow = {
      lines = {
        { id = "nbr_default", text = "Someone must walk the Emerald Dream and keep it whole, for it is the world as Cenarius dreamed it, before we spoiled it. Malfurion taught the first of us to sleep for centuries and wake when the waking world has need, and in the barrow dens beneath Moonglade and Hyjal they sleep still." },
      },
      choices = {
        { text = "Would you take that sleep yourself?", next = "ne_barrow2" },
        { text = "Let me ask you about something else, Denatharion.", next = "BACK" },
      },
    },
    ne_barrow2 = {
      lines = {
        { id = "nbr2_default", text = "One day, perhaps, when I have taught enough young druids that I am not needed here. But I have seen what the long sleep did to Oben Rageclaw, and I would like to be sure of my own heart before I lie down and leave it unguarded for a hundred years.", fx = { learn = { "emerald_dream" } } },
      },
      choices = { { text = "Sure of your heart first. Something else.", next = "BACK" } },
    },
    hunt_d = {
      big = true,
      lines = {
        { id = "hd_default", text = "Rivals? No, though I know some in the Enclave speak as if we were. A druid learns the beast from inside its skin and a hunter from beside it, and Cenarius blessed both, so long as neither of you treats the forest as a larder." },
      },
      choices = {
        { text = "Then we're kin in the same work.", next = "BACK", reply = "Cenarius bless you for saying so. Come and argue with my students about it some evening.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "A hunter answers to the wild, not to the Circle.", next = "BACK", reply = "The wild and the Circle want the same thing more often than you would think, but I will not quarrel with you.", fx = { align = { order = -1 } } },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The Enclave is full of druids, and druids whisper beneath the boughs as freely as any gossip in a tavern. Ask, and I'll tell you what I've overheard." } },
    background = { { id = "tp_bg", text = "I teach the young druids before Mathrengyl takes them further. It's a gentle post, and I like it." } },
    advice = { { id = "tp_ad", text = "Listen to the forest before you speak for it. Most druids skip that step." } },
    cenarion_circle = { { id = "tp_circle", text = "We are the Circle, and we serve the balance. Our leaders disagree sometimes, but the duty doesn't change." } },
    emerald_dream = {
      { id = "tp_emerald_dream", text = "The Dream is the world as it might have been, green and unbroken, and every druid feels it at the edges of sleep. Don't chase it yet, because it will find you when you're ready." },
      { id = "tp_emerald_dream2", when = { class = "DRUID" }, text = "You've felt it already, haven't you, at the edges of your sleep. Be patient with it, because it's been waiting a long time and can wait a little longer." },
    },
    nordrassil = { { id = "tp_nordrassil", text = "Nordrassil is the first World Tree, on Hyjal's summit, and it once kept our long lives. Every young druid should see it once before they decide they know everything." } },
    green_dragons = { { id = "tp_green_dragons", text = "Ysera's flight guards the Dream and the druids who walk it. Be respectful if you ever meet one, and don't ask them to explain themselves." } },
    elune = { { id = "tp_elune", text = "Elune and Cenarius were close in the old stories, closer than the Temple and the Enclave are now. I'd like to see that again." } },
    _none = { { id = "tp_none", text = "The forest hasn't told me that one. Try the Temple, perhaps." } },
  },
}
