-- Splintertree Post (Horde). Voice: bibles/ashenvale.md
-- Classic quests only (Mastok's Befouled Element is a later quest; his Classic errand is
-- Stonetalon Standstill).
local P = RPGDialogueAPI:Pack("rpgd.ashenvale")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "senani", id = TODO_NPC("Senani Thunderheart"), name = "Senani Thunderheart",
  bible = "bibles/ashenvale.md", role = "questgiver", tier = "quest",
  communities = { "splintertree" }, temper = { "reflective" }, values = { "reverent", "kind" },
  notices = { "pet", "class" },
  impression = {
    first = "She stayed for the forest's beauty and grieves the war in it.",
    third = "{name} met Senani Thunderheart at Splintertree Post, a tauren hunter who honours the great beasts of Ashenvale even as she hunts them.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You've come back, friend, and the forest is still beautiful. Sit with me a while, and we'll look at it together." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've come back. The forest is still beautiful, but I find I'd rather look at it alone today." },
    { id = "g_forest", text = "Look at this forest, really look at it. The Earth Mother made nothing more beautiful, and whatever happens tomorrow, it was beautiful today." },
    { id = "g_back", when = { metBefore = true }, text = "Still in one piece, I see; the Hunt hasn't eaten you yet, and that is good." },
    { id = "g_axes_resolved", when = { thread = { id = "ashenvale_axes", state = "resolved" } }, text = "Kuray'bin says you went to Orgrimmar and learned that the Warchief himself reads Mastok's wagon counts. I'm glad someone does, though I wish someone in Orgrimmar would also count the trees." },
    { id = "g_narache", when = { origin = "tauren_narache_hunter" }, text = "A Narache hunter's child, I'd know that careful step anywhere. Your mother would have said her thanks over every beast in this forest, and I try to do the same, though the Warsong's axes make it hard to hear myself." },
    { id = "g_away", when = { away = 14 }, text = "You've been gone {away}, and the forest has turned its colors a little since then, though I doubt the Warsong noticed. I'm glad you came back to see it." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown much stronger since we last spoke, and I can see it in the way you move. Strength is a fine thing, so long as you remember to look up at the trees now and then." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Someone in the camp is angry with you, and in a place this tense it doesn't take much to start a fire. I'd let it cool, and perhaps think about what was said." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The camp says you've done good work for Splintertree, and I'm glad of it, even if I wish more of that work were about sparing the forest than cutting it." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "You are a hunter, so you know that the Hunt isn't about killing; it's about knowing a beast well enough to earn the right." },
    { id = "n_pet", cat = "pet", when = { pet = true },
      text = "Your companion walks proudly. Treat it well, for the forest is watching how we treat its children." },
  },

  start = "hello",
  nodes = {
    op_ask = {
      big = true,
      lines = {
        { id = "op_ask_default", text = "My people walked with the kaldorei at Hyjal, and now orcs I call brothers cut their trees. I have not made my peace with it. What do you think of the logging in Ashenvale?" },
      },
      choices = {
        { text = "The Horde needs timber. That's survival, not cruelty.", next = "op_r1", fx = { align = { light = -1 }, opinion = { ashenvale = "necessary" } } },
        { text = "It's wrong. The forest deserves better from us.", next = "op_r2", fx = { affinity = 1, align = { light = 1 }, opinion = { ashenvale = "wrong" } } },
        { text = "The elves started this war long before the axes did.", next = "op_r3", fx = { trait = { stern = 1 }, opinion = { ashenvale = "provoked" } } },
        { text = "The Earth Mother weeps for every stump, Senani.", next = "op_r4", fx = { affinity = 1, trait = { kind = 1 }, opinion = { ashenvale = "wrong" } }, when = { race = "Tauren" } },
        { text = "I haven't decided.", next = "BACK" },
      },
    },
    op_r1 = {
      lines = { { id = "op_r1_default", text = "Survival is the word the Warsong use, and they use it often. The forest has its own word for it, and it is quieter." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    op_r2 = {
      lines = { { id = "op_r2_default", text = "We think alike, you and I, or near enough. The Earth Mother does not ask us to cut her for walls." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    op_r3 = {
      lines = { { id = "op_r3_default", text = "Perhaps, though I have counted the stumps, and I have not yet counted the arrows that came first." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    op_r4 = {
      lines = { { id = "op_r4_default", text = "She does, and I hunt the beasts of this forest anyway, because the Horde needs meat as well as wood. We are not so clean, you and I." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Only if we take as the tauren do, a little and with thanks, but the Warsong's saws don't know how. I've told Splintertree as much, and they listen politely and send more axes." } },
      choices = {
        { text = "The Warchief needs lumber. We obey, but we take wisely.", next = "BACK", reply = "Wisely, yes, and with thanks, as my people take from the plains. The Earth Mother will notice the difference.", fx = { align = { order = 1 } } },
        { text = "Then I'll stand against the axes, even if Splintertree objects.", next = "BACK", reply = "A brave heart, and the Earth Mother will walk beside it. But be gentle with Splintertree too; they are only hungry.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "The Earth Mother raised these trees long before either of us came, and you are here to fight among them. A warrior who knows what they fight for fights better. The Warsong cut and the elves strike back; I ask only that you remember." } },
      choices = {
        { text = "I'll remember. The forest deserves that much.", next = "BACK", reply = "Thank you, young one. A warrior who remembers what they fight over fights better, and wounds less.", fx = { align = { light = 1 } } },
        { text = "Trees don't win wars. I'm here to fight.", next = "BACK", reply = "Perhaps they don't, but they shelter the ones who do. I hope you'll remember that, even so.", fx = { align = { light = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Patience more than power, I think. The Sentinels say the trees remember every wound, so if you must cast fire among them, aim it carefully, and do not leave the forest more scars than the axes already have." } },
      choices = {
        { text = "I'll fight carefully. The forest isn't my enemy.", next = "BACK", reply = "Then the forest will be grateful, and so will I. Walk around the young groves if you can, because they bruise easily.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "War is war. The trees will have to endure it.", next = "BACK", reply = "They will, as they always have. But I would ask you not to make it harder for them.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhrogue = {
      big = true,
      lines = { { id = "xhrogue_default", text = "I have, and they have seen me, and so far we have each pretended not to. They take only what they need from the deer, the same as I do, so I leave them to their watching, though the Warsong would call that treason." } },
      choices = {
        { text = "Leave them be. Your truce keeps arrows out of us.", next = "BACK", reply = "Thank you. The truce is small, but it is the only one in this forest, and I would keep it.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I'll report them to the Warsong. That's my duty.", next = "BACK", reply = "That is your duty, I know, and I will not stop you. But you may find fewer deer on the path afterwards.", fx = { align = { order = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "They blame the axes, and the axes are ours, so I suppose they blame us all. The Earth Mother teaches that we take only what we need, and I have watched the Warsong take far more than that, and I grieve for it." } },
      choices = {
        { text = "Then the Horde must take less and make peace with the forest.", next = "BACK", reply = "That is my hope too, and I'll keep praying for it. The Earth Mother is patient with her children.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The Horde needs timber to survive. The forest will grow back.", next = "BACK", reply = "It will, in time, if we let it. I only ask that we let it.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    orc_s = {
      big = true,
      lines = {
        { id = "os_default", text = "No, it makes you a hunter's guest at a hunter's fire. I've told the Warsong foremen that they take more than the forest can give, and they listen to me the way a river listens to a stone, but they still let me sit with them." },
        { id = "os_warsong", when = { origin = "orc_warsong_kin" },
          text = "You're Warsong blood, then, and Grom's name still means something in this camp. I won't speak ill of him here, but I'll say this: he freed your people, and this forest paid for it." },
      },
      choices = {
        { text = "The Horde needs the lumber. That's the end of it.", next = "BACK", reply = "For the Warchief, perhaps. But the forest will remember who took more than they needed.", fx = { align = { order = 1 } } },
        { text = "We take too much. I've seen it.", next = "BACK", reply = "Honest eyes, young one. I am glad someone in Splintertree sees it.", fx = { align = { order = -1 }, affinity = 2 } },
        { text = "What would you have the Warsong do?", next = "war_s" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_torek", when = { questDone = TODO_QUEST("Torek's Assault") }, text = "Torek's raiders say you stood with them at the Silverwing Outpost. I understand why the Horde fights here, little one, but I hope you will remember the forest when the fighting is done." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Earth Mother guide you, shaman. You must feel it too, the way the ancient spirits of this forest watch us, and how little they welcome what we do here." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde. So many hunters come back hurt from the trees that I am glad of anyone who can mend them, whatever voice answers your prayers." },
        { id = "h_hmage", when = { class = "MAGE", race = { "Troll", "Scourge" } }, text = "The arcane comes off you like heat off a stone, and I can feel it from here. Please be careful with your fire in this forest, because it is the most beautiful thing I know, and it would burn very quickly." },
        { id = "h_hlock", when = { class = "WARLOCK", race = { "Orc", "Scourge" } }, text = "This forest still has burned ground where the demons walked not so long ago, and it goes quiet around you. I will not turn you away, but I would ask you to keep what follows you close." },
        { id = "h_hrogue", when = { class = "ROGUE", race = { "Orc", "Troll", "Scourge" } }, text = "You walk lightly, and the forest does not seem to mind you, unlike the Warsong and their axes. I think you would make a fine hunter, if you ever put the knives down." },
        { id = "h_default", key = true,
          text = "I am Senani Thunderheart. I came here to hunt and stayed because this forest is the most beautiful thing the Earth Mother has shown me, and that we are at war in it is a sorrow I carry." },
        { id = "h_hunt", tags = { "news" }, when = { questActive = TODO_QUEST("The Ashenvale Hunt") },
          text = "Three great beasts walk this forest: Ursangous the bear, Shadumbra the nightsaber and Sharptalon the hippogryph. The bear is the gentlest test and the cat the quickest, but the bird will try to kill you." },
        { id = "h_bear", when = { questActive = TODO_QUEST("Ursangous's Paw") },
          text = "Ursangous walks near the Talondeep Path, west of Mystral Lake, and he is old, strong and slow to anger. Honour him with a clean kill; he deserves that much." },
        { id = "h_cat", when = { questActive = TODO_QUEST("Shadumbra's Head") },
          text = "Shadumbra's fur is the colour of pitch, and you won't see her until she wants you to, so listen more than you look." },
        { id = "h_bird", tags = { "news" }, when = { questActive = TODO_QUEST("Sharptalon's Claw") },
          text = "Sharptalon is proud and fierce, and the most dangerous of the three. Bring friends with you, for that isn't shameful but wise." },
        { id = "h_done", when = { questDone = TODO_QUEST("The Hunt Completed") },
          text = "All three! The forest knows your name now, hunter, so carry it gently." },
        { id = "h_call", when = { metBefore = true },
          text = "Can you hear the Hunt calling? It is quiet, and it doesn't come from the trees; it comes from somewhere deep inside you." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "A warrior. You will want to fight in this forest, I know, but I ask you to look at it first." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "One who walks the Dream, here in this forest! Then you see what I see, and you know how it hurts to fight the kaldorei over trees we both love." },
      },
      again = {
        { id = "h_again", text = "The forest is listening, and so are the ancestors, so speak softly." },
        { id = "h_again2", text = "When we are done, go and listen to the trees a while, as a calf listens to the herd." },
      },
      choices = {
        { text = "What do you think of the logging, Senani?", next = "op_ask" },
        { text = "Do the forest spirits blame the Horde for the Warsong camp?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "This forest seems to need something a spellcaster could give.", next = "xhcast", when = { class = { "PRIEST", "MAGE", "WARLOCK" }, race = { "Orc", "Troll", "Scourge" } } },
        { text = "Have you seen elves watching the hunting grounds?", next = "xhrogue", when = { class = "ROGUE", race = { "Orc", "Troll", "Scourge" } } },
        { text = "Why hunt them, if you love the forest?", next = "why" },
        { text = "Tell me about the three beasts.", next = "beasts", when = { any = { { questActive = TODO_QUEST("The Ashenvale Hunt") }, { questDone = TODO_QUEST("The Ashenvale Hunt") } } } },
        { text = "Fighting a war here seems to trouble you.", next = "war_s" },
        { text = "I'm a hunter. Where should I start?", next = "start", when = { class = "HUNTER" } },
        { text = "The Earth Mother would weep at this war.", next = "mother", when = { race = "Tauren" } },
        { text = "My kin cut these trees. Does that make me your enemy?", next = "orc_s", when = { race = "Orc" } },
        { text = "I've tamed a beast of this forest. Is that wrong?", next = "hnt_tamed", when = { class = "HUNTER", pet = { type = "Beast" } } },
        { text = "The elf hunters here are good. They track us like prey.", next = "hnt_elves", when = { class = "HUNTER", minLevel = 22 } },
        { text = "When I finish the Hunt, what comes after?", next = "hnt_after", when = { class = "HUNTER", questDone = TODO_QUEST("The Hunt Completed") } },
        { text = "I'll take on the Hunt.", next = "END", fx = { affinity = 1 } },
        { text = "Should a warrior care how beautiful this forest is?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Can the Horde take wood here without wounding the forest?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
      },
    },
    why = {
      big = true,
      lines = {
        { id = "w_default", text = "The beasts do not hate us; they test us, and I would rather we passed. Loving a forest means knowing all of it, teeth included." },
      },
      choices = {
        { text = "That's a good way to see it.", next = "BACK", fx = { affinity = 2, trait = { patient = 1 } } },
        { text = "And the night elves?", next = "elves_s" },
      },
    },
    elves_s = {
      lines = { { id = "es_default", text = "They tame these beasts; Ursangous's paw bears a crescent that I believe is their mark. To them we are poachers in their home, and I understand why they hate us, even when I cannot agree." } },
      choices = {
        { text = "That's generous.", next = "BACK", reply = "Perhaps, but I have hunted long enough to know why a creature fights for its home. I would do the same.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "They'd do the same to us.", next = "BACK", reply = "They would, and perhaps they already do. But I would rather understand them than hate them.", fx = { align = { honor = -1 }, trait = { stern = 1 } } },
      },
    },
    beasts = {
      lines = { { id = "b_default", text = "Ursangous troubles the road to Stonetalon, Shadumbra makes the walk west to the Zoram Strand a gamble, and Sharptalon tears at the peons coming from the lumber camps. Ending them is a service as well as a test." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { trait = { curious = 1 } } } },
    },
    war_s = {
      lines = { { id = "ws_default", text = "Every day. The orcs need the wood and the elves need the forest, and I need both sides to stop long enough to see what they are fighting over." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    start = {
      lines = { { id = "st_default", text = "Start with the bear, near the Talondeep Path. He will teach you what the cat won't forgive and the bird won't wait for." } },
      choices = { { text = "The bear, then.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } } },
    },
    mother = {
      lines = { { id = "mo_default", text = "She would, and I think she does, every time an axe bites. But she also made both the hunter and the hunted, and I try to honour them both." } },
      choices = { { text = "May she watch over us.", next = "BACK", fx = { affinity = 2, trait = { pious = 1 } } } },
    },
    hnt_tamed = {
      lines = { { id = "hta_d", text = "Not wrong, if the beast chose you as much as you chose it. The Earth Mother made the hunter and the hunted to walk together sometimes, and a beast that leaves this forest beside you is still a child of it, so let it rest under trees when you can and it will thank you." } },
      choices = {
        { text = "It came to me freely. I'm sure of it.", next = "BACK", reply = "Blessed, both of you. Walk with the Earth Mother.", fx = { affinity = 1 } },
        { text = "I took it because I needed it.", next = "BACK", reply = "That is honest, and honesty is a beginning. Need can become friendship, if you feed it well and ask little.", fx = { trait = { stern = 1 } } },
      },
    },
    hnt_elves = {
      big = true,
      lines = { { id = "hel_d", text = "Better than good, and I will not pretend otherwise, because I have watched a kaldorei huntress stalk a Warsong scout for an hour without a leaf moving. They have hunted this forest for longer than my people have had a name, and I think they see us as the orcs once saw the humans, as something that came to take." } },
      choices = {
        { text = "Then we should respect them as hunters, even in war.", next = "BACK", reply = "That is what I believe. Respect does not mean you lower your bow, only that you never stop seeing who is at the end of it.", fx = { align = { honor = 1 } } },
        { text = "Then we must hunt them first, and better.", next = "BACK", reply = "The Warsong talk that way. I will not stop you, but I will not cheer, either.", fx = { align = { honor = -1 } } },
      },
    },
    hnt_after = {
      lines = { { id = "haf_d", text = "After the Hunt comes the long quiet, when you know the forest knows your name and you must decide what you will do with that. Some hunters go home to Mulgore and never shoot again, and some go to Feralas, where the beasts are even older than these, and I think you are the second kind." } },
      choices = { { text = "Feralas, then. Thank you, Senani.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "This forest teaches anyone who is quiet enough to learn, and I have been very quiet here. Ask what you wish." },
    },
    background = { { id = "tp_bg", text = "I'm a hunter who came for the Hunt and never quite left." } },
    advice = { { id = "tp_ad", text = "When you hunt, learn your quarry first; the kill is the smallest part of it." } },
    warsong = { { id = "tp_warsong", text = "They cut what they need, and a little more. I tell them so, and they don't listen." } },
    cenarion_circle = { { id = "tp_circle", text = "The druids would weep to see this war, and some of them do. I've met a few under the trees, where neither side was looking." } },
    earth_mother = {
      { id = "tp_earth_mother", text = "The Earth Mother made this forest as surely as she made the plains, and she is grieving it now. I hunt here to honour what she made, and I take only what the Hunt allows." },
      { id = "tp_earth_mother2", when = { race = "Tauren" }, text = "You hear her too, then, in the roots here, and they are weeping. Walk softly in this forest, as I try to." },
    },
    cairne = { { id = "tp_cairne", text = "Cairne Bloodhoof is the wisest chief our people have had, and he sent many of us to stand with the Horde. I trust his judgement more than my own." } },
    thrall = { { id = "tp_thrall", text = "Thrall gave my people a place in the Horde, and he honours the Earth Mother in his own way. I follow him gladly, though I wish his orcs cut fewer trees." } },
    elune = { { id = "tp_elune", text = "The elves call the moon Elune, and we call her Mu'sha, the Earth Mother's left eye. I think we see the same light." } },
    centaur = { { id = "tp_centaur", text = "The centaur are cruel to my people in the Barrens, and they always have been. I hunt them without regret." } },
    _none = { { id = "tp_none", text = "I don't know. But walk out under those trees a while, and the Earth Mother may tell you herself." } },
  },
}

P:NPC {
  key = "mastok", id = TODO_NPC("Mastok Wrilehiss"), name = "Mastok Wrilehiss",
  bible = "bibles/ashenvale.md", role = "questgiver", tier = "quest",
  communities = { "splintertree" }, temper = { "gruff" }, values = { "practical" },
  notices = { "kit" },
  impression = {
    first = "He prefers wagons to people, because wagons never ask anything.",
    third = "{name} met Mastok Wrilehiss, the gruff orc who tracks every caravan in and out of Splintertree Post.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you, and that's a relief. You're one of the few who doesn't waste my time, so say what you need." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "What is it? I'm counting wagons, grunt, and you're not one of them, so speak fast or speak elsewhere." },
    { id = "g_gruff", text = "What is it? I'm counting wagons, so speak fast or speak elsewhere, grunt." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, it's you. Fine; you're one of the few who doesn't waste my time." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, were you? I counted every wagon that came through while you were away, and I'll tell you now that most of them arrived in pieces." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've put on some real weight in the shoulders since I last saw you, the useful kind. Maybe now you could ride beside a wagon and make sure it gets where it's going." },
    { id = "g_word_threat", when = { word = "intimidated" }, text = "I hear you leaned on somebody here until they folded, and I've written that down too. Lean on the Sentinels next time, because they're the ones burning my wagons." },
    { id = "g_word_persuaded", when = { word = "persuaded" }, text = "Somebody told me you talked them round to your way of thinking, which is more than I've managed with this camp in a year. If you've got words left over, try them on the quartermaster." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "You look like a wagon the elves got to. Get yourself mended, because I can't count you if you're dead." },
  },

  start = "hello",
  nodes = {
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Kaldorei druids do, because a wagon tips over awful easy when a bear walks into the ox team. I've lost four that way this season, and I've written each one down, so I'll know who to be angry at." } },
      choices = {
        { text = "They're defending their home. I'd do the same in their place.", next = "BACK", reply = "Maybe, but I'm not in their place, I'm in mine, and mine has four dead oxen in it. Still, I'll not argue.", fx = { align = { honor = 1 } } },
        { text = "Then the wagons need guards who'll put those bears down.", next = "BACK", reply = "I keep asking for exactly that, and nobody listens. Maybe they'll listen to you.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "All of them, though Splintertree never has warriors to spare. Seventeen wagons this week and three of them burned, and if a warrior rode with each, I'd have fewer things to count and fewer people to be angry at." } },
      choices = {
        { text = "I'll guard your wagons. Splintertree needs them.", next = "BACK", reply = "Good. That's two fewer wagons on my burned list, if you hold. Splintertree thanks you.", fx = { align = { honor = 1 } } },
        { text = "Wagons are your problem. I came for the fighting.", next = "BACK", reply = "Then go and find it, and leave the wagons to me. There's plenty of fighting on the road anyway.", fx = { align = { honor = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "The ghostpaw wolves follow the wagons at night for scraps, and the kodos hate them. A hunter who thinned the pack along the road would save me a ditch or two, and I'd remember the name." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "The ghostpaw wolves follow the wagons at night for scraps, and the kodos hate them. Thin the pack along the road for me, and keep your {pet} on the far side of the road from my kodos while you do." },
      },
      choices = {
        { text = "I'll thin the wolves along the road.", next = "BACK", reply = "Good, and I'll write it down. The kodos will be grateful, and so will I.", fx = { align = { order = 1 } } },
        { text = "The wolves were here first. Your wagons can manage.", next = "BACK", reply = "Maybe they were, but the wagons are here now. I'll find someone else.", fx = { align = { order = -1 } } },
        { text = "Let me take this another way, then.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Only if it can fix a cart wheel or make a kodo walk faster, and I've yet to meet the mage who could do either. What I really need is someone who can tell when the elves have trapped the road ahead, because they leave no tracks and plenty of widows." } },
      choices = {
        { text = "I'll ride with the next caravan and keep watch.", next = "BACK", reply = "Good. That's worth more than a hundred spells, and I'll write your name on the ledger.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Your carts aren't my concern. Pay me and I'll consider it.", next = "BACK", reply = "Pay? Everything's on the ledger, friend, and so are you. We'll talk.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhrogue = {
      big = true,
      lines = { { id = "xhrogue_default", text = "Salt, rope, and a whole crate of axe heads last month, which the elves have no use for at all. So either they're getting clever or somebody in Splintertree is selling my freight, and I'd like to know which before I start shouting." } },
      choices = {
        { text = "I'll find the thief and bring them to the commander.", next = "BACK", reply = "Good. If it's one of ours, the commander will want to know, and so will I.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Maybe I'll find them, and maybe I'll take a cut.", next = "BACK", reply = "A cut of my own stolen goods? Bold, I'll give you that, and I'll be watching.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Wagons break and kodos go lame, and once a whole load of timber rolled off a cart on a flat road with no wind at all. The grunts blamed the elves' spirits and I blamed the driver, and I'm still not sure which of us was right." } },
      choices = {
        { text = "Respect the forest, and your wagons might roll easier, Mastok.", next = "BACK", reply = "Maybe I should, and the grunts would agree with you. I'll leave a little salt by the road, just in case.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Spirits don't tip wagons. Sack the driver.", next = "BACK", reply = "I did, and the next one tipped too. Maybe there's something to it after all.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    warsong_m = {
      lines = {
        { id = "wsm_default", text = "Ours, is it? Every log here is Orgrimmar's, and it's on my ledger before it's on anyone's shoulders. Your family can be as Warsong as they like, but if they want a plank, they sign for it like everybody else." },
      },
      choices = {
        { text = "Fair. Rules are rules.", next = "BACK", reply = "Good. You'd be surprised how many Warsong think otherwise.", fx = { align = { order = 1 } } },
        { text = "Grom's kin don't sign for anything.", next = "BACK", reply = "They do in my yard, or they get no planks. Grom himself would have signed, I'll wager.", fx = { align = { order = -1 }, affinity = -1 } },
      },
    },
    tauren_m = {
      lines = {
        { id = "tm_default", text = "I'd guessed. Your people look at the stumps the way I look at a short count, like somebody owes somebody. Orgrimmar needs walls and Thunder Bluff doesn't send any wood, so tell your elders that next time they sigh at me." },
      },
      choices = {
        { text = "Fair. Walls don't grow on mesas.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "The Earth Mother keeps her own ledger.", next = "BACK", fx = { affinity = -1 } },
      },
    },
    hello = {
      lines = {
        { id = "o_ashenvale_wrong", tags = { "news" }, when = { gossip = { topic = "ashenvale", stance = "wrong" } },
          text = "Senani says you think the logging's wrong. I count the logs, and I'd count fewer if you had your way, but I'd still count them." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Totems, eh? You lot talk to everything, I hear, so maybe you can talk my wagon wheels out of the mud on the Splintertree road." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Holy type, are you? Good, then you can pray over the next wagon the elves set fire to, because I've run out of things to say to them." },
        { id = "h_hmage", when = { class = "MAGE", race = { "Troll", "Scourge" } }, text = "Spellcaster, is it? I suppose you'll want to know where the caravans are headed. Don't light anything near the timber, that's all I ask, because a burning wagon means a week of recounting." },
        { id = "h_hlock", when = { class = "WARLOCK", race = { "Orc", "Scourge" } }, text = "The kodos don't like the smell of whatever you keep in that pocket, and neither do I, so state your business and keep your pet away from the harness." },
        { id = "h_hrogue", when = { class = "ROGUE", race = { "Orc", "Troll", "Scourge" } }, text = "You're the sort who counts other people's wagons, I can tell. So am I, so let's be clear that every crate here has already been counted twice." },
        { id = "h_default", text = "Name's Mastok. I track every caravan in and out of Splintertree, because people are trouble and wagons are just wagons, and the Horde fights on its supplies whether the warriors admit it or not." },
        { id = "h_element", tags = { "news" }, when = { questDone = TODO_QUEST("Stonetalon Standstill") },
          text = "Somebody churned that lake up good, I hear, and the transports to Stonetalon are moving again. That's what I call useful." },
        { id = "h_standstill", when = { questActive = TODO_QUEST("Stonetalon Standstill") },
          text = "The lake by the Talondeep Path has come alive and attacks anything on the road, so the transports to Stonetalon are at a standstill. Put it down, and while you're there, scout that gazebo on Mystral Lake." },
        { id = "h_count", when = { metBefore = true }, text = "Seventeen wagons this week, and the elves burned three of them. I count the burned ones too, so I remember who to be angry at." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "Good, an axe. The elves keep burning my wagons on the Stonetalon road, and a few axes riding along might change their minds." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "A hunter. Your beast had better not spook the kodos, because a spooked kodo is a wagon in a ditch." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "There's leaf-smell on you. If you're here to tell me the lumber hurts the trees, you'll have to get in line, and the line is long." },
      },
      again = {
        { id = "h_again", text = "What now? Make it quick, because I've wagons to count." },
        { id = "h_again2", text = "Still here? Then ask, and let me count. Three wagons short again, and I'd bet my tusks the peons sold the axles to a goblin." },
      },
      choices = {
        { text = "Do the elves' spirits ever bother your caravans?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Could magic help keep your caravans moving?", next = "xhcast", when = { class = { "PRIEST", "MAGE", "WARLOCK" }, race = { "Orc", "Troll", "Scourge" } } },
        { text = "What goes missing from your wagons?", next = "xhrogue", when = { class = "ROGUE", race = { "Orc", "Troll", "Scourge" } } },
        { text = "You seem to count everything.", next = "count" },
        { text = "You don't seem to like people much.", next = "people" },
        { text = "What's going on at Mystral Lake?", next = "mystral", when = { any = { { questActive = TODO_QUEST("Stonetalon Standstill") }, { questDone = TODO_QUEST("Stonetalon Standstill") } } } },
        { text = "For the Horde, Mastok.", next = "orc_m", when = { race = "Orc" } },
        { text = "My family's Warsong. Every log here is ours.", next = "warsong_m", when = { origin = "orc_warsong_kin" } },
        { text = "The tauren don't love what this lumber costs.", next = "tauren_m", when = { race = "Tauren" } },
        { text = "Fine. Bye.", next = "END" },
        { text = "Do your caravans need a warrior's escort, Mastok?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "The forest beasts must trouble your caravans, Mastok.", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Do druids ever trouble your caravans, Mastok?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
      },
    },
    people = {
      lines = { { id = "p_default", text = "People talk at you, like you're doing now. Wagons never ask anything, so go away now." } },
      choices = { { text = "Ha.", next = "BACK", fx = { affinity = 1 } } },
    },
    count = {
      lines = {
        { id = "c_lumber", text = "The Warchief asked for lumber, and lumber doesn't lie. Grunts lie all the time, but wagons don't." },
      },
      choices = {
        { text = "Where does it all go?", next = "lumber2" },
        { text = "Fair enough, then.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    lumber2 = {
      lines = { { id = "l2_default", text = "Down the road to Orgrimmar, where it comes back as walls and roofs and boats. Every plank's a fight with the elves, so I count every plank." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    mystral = {
      lines = { { id = "my_default", text = "There are water elementals risen out of the lake, and an Alliance outpost at Silverwind with a pretty gazebo looking right at it. Somebody watching from that gazebo could see everything the elves get up to." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { trait = { curious = 1 } } } },
    },
    orc_m = {
      lines = { { id = "or_default", text = "Yeah, yeah, for the Horde. The Horde needs wood, the wood needs counting, and I'm the orc who counts it, so that's my part done." } },
      choices = { { text = "Lok'tar.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "Caravans carry gossip as well as wood, and I count both. Ask, and don't waste my time." },
    },
    background = { { id = "tp_bg", text = "I count wagons. That's my whole story, and it's a good one." } },
    advice = { { id = "tp_ad", text = "Never ride on top of the lumber wagons, because the elves shoot at those first." } },
    warsong = { { id = "tp_warsong", text = "They're Grom's clan, and they cut what the Warchief needs, and I count it." } },
    thrall = { { id = "tp_thrall", text = "The Warchief needs wagons, so I count wagons. He doesn't need my opinions, which suits me." } },
    ratchet = { { id = "tp_ratchet", text = "Ratchet ships the timber and Ratchet takes a cut. Goblins, they're worse than people." } },
    centaur = { { id = "tp_centaur", text = "Centaur hit the Barrens road and the wagons don't get through. I don't like centaur, and I don't like people, but I like wagons." } },
    booty_bay = { { id = "tp_booty_bay", text = "I've never been to Booty Bay and I never mean to go, because I hear it's nothing but people." } },
    _none = { { id = "tp_none", text = "That's not a wagon, so it's not my problem. Take it to Ertog, and leave me to my counting." } },
  },
}

P:NPC {
  key = "kuraybin", id = TODO_NPC("Kuray'bin"), name = "Kuray'bin",
  bible = "bibles/ashenvale.md", role = "soldier", tier = "quest",
  communities = { "splintertree" }, temper = { "wary" }, values = { "loyal", "cunning" },
  notices = { "stealth", "race" },
  impression = {
    first = "He thinks the elves and the Horde are each a little right.",
    third = "{name} met Kuray'bin, a wary troll who watches the paths into Splintertree for night elf runners.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Easy, cousin, an' welcome back. You be one of de few out here I'd trust to watch my back in dese woods." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Easy, mon. Eyes open an' back to de wall, an' I be keepin' my eyes on you too, while you be here." },
    { id = "g_wary", text = "Easy, mon. Eyes open and back to the wall, that be how we live in these woods." },
    { id = "g_sailed", when = { origin = "troll_sailed_with_thrall" }, text = "Easy, cousin, I know you from da boats. We both swore for the Horde on dat beach when Sen'jin did, and now look where da debt bring us, into an elf forest with our backs to a tree." },
    { id = "g_echo", when = { origin = "troll_echo_isles" }, text = "Easy, mon, you got da sea in your voice still. Every time da wind come up off da river here I think of da Echo Isles, and then an elf arrow remind me where I be." },
    { id = "g_away", when = { away = 14 }, text = "Been a long while, mon, {away} by my count, and you still be walking. Dat be the first thing I check on anybody in these woods." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "Somebody in da camp say they caught you in a lie, mon. I don't judge, but out here a man who lies about little things gets left behind on da big ones, so be careful." },
    { id = "g_word_deceived", when = { word = "deceived" }, text = "Word be going round dat you be slick with your tongue, mon, and somebody in da camp believed every word you said. Clever, but don't you go trying dat on Kuray'bin." },
  },

  notice = {
    { id = "n_rogue", cat = "stealth", when = { class = "ROGUE" },
      text = "A shadow-walker, good. We need folk who can see de elves before de elves see us." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "Darkspear! Good to see a cousin this far from the Echo Isles; the forest be strange to us, but we be stranger to it." },
  },

  start = "hello",
  nodes = {
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Splintertree only be listening to da Warchief and to da sound of wood piling up, mon. But da forest be patient, and one day it gonna take back every clearing we made, whether we listen or not." } },
      choices = {
        { text = "We owe the forest respect, even while we fight in it.", next = "BACK", reply = "Ya, mon, you see it. Da forest be watching us, and it got a long memory.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Respect is for allies. The forest is just wood to cut.", next = "BACK", reply = "Den it gonna cut you back one day, mon. Respect cost nothin', and it save a lot of blood.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "You don't chase them, mon, you wait where they gotta pass, because they always take the same paths home through the trees. Stand still in the right place and let them run into you, and that be the whole trick." } },
      choices = {
        { text = "I'll wait in the right place. Patience wins.", next = "BACK", reply = "Ya, mon, you get it. Patience be de troll way, and de elves never see it coming.", fx = { align = { order = 1 } } },
        { text = "I'll run them down. No elf outruns me.", next = "BACK", reply = "Ha! Maybe not, mon, but dey know dese trees better than you do. Run careful.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Light the dark places, mon, because the elves love the dark and they run through it like it be their mother's arms. A little fire in the right spot at the right time, and I see every runner before he see me." } },
      choices = {
        { text = "I'll light your paths and keep the forest standing.", next = "BACK", reply = "Ya, mon, that be the way, and de forest stay standin' for it. Keep your torch low near the old trees.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Burn the whole thicket. Then there's nowhere to hide.", next = "BACK", reply = "Dat be a lot of fire, mon, and de whole Horde gonna smell it. Be careful what you start.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Sometimes the runner turn away before I see him, like the trees told him I be waiting. I don't like fighting the forest as well as the elves, but the Warchief need the timber, so I watch the paths anyway." } },
      choices = {
        { text = "Fight the elves, not the forest. The spirits aren't our enemy.", next = "BACK", reply = "Ya, mon, that be what de spirits tell me too. Fight the elves and leave the trees be.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "If the trees take the elves' side, they're enemies too.", next = "BACK", reply = "Den you fightin' de whole forest, mon, and dat be a fight nobody ever win.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hunter_k = {
      lines = {
        { id = "hk_default", text = "Ha, now dat be useful talk. The outrunners come down the creek bed at dusk, low and fast, and they don't stop for nothin' but a good arrow; put your beast on the bank and your bow in the trees, and we see who gets home." },
        { id = "hk_head", when = { origin = "troll_headhunter" },
          text = "A headhunter of the Darkspear, mon! Then you know the work already; the elves be quicker than a raptor and twice as proud, so take your time and take your trophy." },
      },
      choices = {
        { text = "I'll take them quiet, one by one.", next = "BACK", reply = "Ya, mon, quiet and one by one, that be the best way. De creek gonna be quiet tonight.", fx = { align = { honor = -1 }, affinity = 1 } },
        { text = "I'll meet them head on. Let them see me.", next = "BACK", reply = "Ha! Brave, mon, and maybe foolish, but de elves gonna remember you. Good luck.", fx = { align = { honor = 1 } } },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_torek", tags = { "news" }, when = { questDone = TODO_QUEST("Torek's Assault") }, text = "You went with Torek to hit the elves' outpost and came back with all your fingers, mon. Dat be a good day for Splintertree, and a bad one for de Sentinels." },
        { id = "o_warchief_soft", tags = { "news" }, when = { gossip = { topic = "warchief", stance = "soft" } },
          text = "Torek be tellin' everyone you think Thrall gone soft, mon. Careful, de Darkspear owe him our lives, an' we don't forget it." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Spirits be walkin' wit' you, I see. The night elves got their own spirits in these trees, and they be whispering about us, so keep your ears open on the paths." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest walkin' into Splintertree, mon. The loa or the Light or whatever you be listenin' to, I hope it tell you where the elves be hidin', because the trees sure won't." },
        { id = "h_hmage", when = { class = "MAGE", race = { "Troll", "Scourge" } }, text = "You got da arcane in your fingers, mon. De elf runners be too quick for arrows half the time, so if you can freeze one where he stand, Kuray'bin gonna like you a lot." },
        { id = "h_hlock", when = { class = "WARLOCK", race = { "Orc", "Scourge" } }, text = "The orcs here be watchin' you sideways, mon, so don't take it personal. They got long memories about the kind of power you smell of." },
        { id = "h_default", text = "I be Kuray'bin, and I watch the paths into Splintertree. The night elves send runners through the trees, quick and quiet, and I make sure they don't get home." },
        { id = "h_outrunners", tags = { "news" }, when = { questActive = TODO_QUEST("Ashenvale Outrunners") },
          text = "Outrunners from Silverwing Outpost be sneakin' round our ground, countin' our numbers for dey captains. Hunt dem in the forest south of here before they get home." },
        { id = "h_creak", when = { metBefore = true }, text = "Every night the trees creak and I think it be elves, and every morning I still be alive. Either I'm lucky, mon, or the trees be on my side." },
        { id = "h_blind", when = { questDone = TODO_QUEST("Ashenvale Outrunners") },
          text = "Those outrunners won't be tellin' anybody nothin' now. Blind the Alliance, mon, and they think twice before they come." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "Big axe you got dere, mon. The elf runners be too quick for big axes, so you gonna have to learn to move." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "You smell like da woods, druid. You be listening to dis forest more than any of us, so tell me, is it angry with da Horde or only with da axes?" },
      },
      again = {
        { id = "h_again", text = "Keep your voice down out here, mon, and tell me what you be needin'." },
        { id = "h_again2", text = "Be quick, mon. Last fella who stood here chattin' took an arrow in the backside, and he still be sittin' sideways." },
      },
      choices = {
        { text = "Do the forest spirits warn the night elf runners about you?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "What could a spellcaster do on your watch paths?", next = "xhcast", when = { class = { "PRIEST", "MAGE", "WARLOCK" }, race = { "Orc", "Troll", "Scourge" } } },
        { text = "Do you miss the islands?", next = "islands" },
        { text = "The fighting looks bad from here.", next = "fighting" },
        { text = "How do the Darkspear see the night elves?", next = "kaldorei" },
        { text = "The outrunners seem to be after something.", next = "outrun" },
        { text = "Echo Isles born, cousin?", next = "cousin", when = { race = "Troll" } },
        { text = "I can slip past their scouts.", next = "rogue_k", when = { class = "ROGUE" } },
        { text = "I've taken heads before. Show me where they run.", next = "hunter_k", when = { class = "HUNTER" } },
        { text = "Stay sharp.", next = "END" },
        { text = "A warrior can't catch an elf runner on foot, Kuray'bin.", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "The forest is angry at the axes. Will Splintertree ever listen?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
      },
    },
    kaldorei = {
      lines = {
        { id = "ka_default", text = "Longer than anybody, mon. Before de kaldorei had a single city, trolls ruled this land from the jungles to the cold north, and the elves be the young ones who pushed us back, so we remember them from long before any orc came over the sea." },
        { id = "ka_orc", when = { race = "Orc" },
          text = "You orcs think this war start with Grom and his axe, mon, but trolls been fighting elves since before the world broke. The old songs name them, and none of the names be kind." },
        { id = "ka_tauren", when = { race = "Tauren" },
          text = "Your people walked with them once, so you hear a gentler story, mon. Ours be older, from when the troll empires ruled this land and the elves be the young ones pushing us back." },
      },
      choices = {
        { text = "So the Darkspear hate them?", next = "kaldorei_hate" },
        { text = "You don't sound angry about it.", next = "kaldorei_calm" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    kaldorei_hate = {
      lines = {
        { id = "kh_default", text = "Some do, mon, and they say the elves act like de forest be theirs alone, like nobody ever walked under these trees before them. Me, I watch their runners come down the creek at dusk and I think they be just as scared of losing home as we were on the Echo Isles." },
      },
      choices = {
        { text = "They took troll land once. Let them lose some now.", next = "BACK", reply = "Ha, you sound like my uncle, mon, and he never lose an argument or a grudge. Watch the creek, then, and let the old songs keep your spear warm.", fx = { align = { light = -1 }, opinion = { night_elves = "hate" } } },
        { text = "Old wars stay old. We fight for today's reasons.", next = "BACK", reply = "Ya, mon, timber and arrows be reason enough without digging up the dead. Better to hate the elf in front of you than the one your grandmother sang about.", fx = { align = { light = 1 }, opinion = { night_elves = "mixed" } } },
        { text = "Kadrak swears the elves pay the centaur to raid us.", next = "kaldorei_kolkar", when = { heardClaim = "kadrak_elves_pay_kolkar" } },
      },
    },
    kaldorei_kolkar = {
      lines = {
        { id = "kk_default", fx = { expose = "kadrak_elves_pay_kolkar" },
          text = "Kadrak got a long memory and a short list of enemies, mon. I've watched that creek two seasons, and the Kolkar shoot elf outrunners as quick as they shoot ours, so whoever be paying them, it ain't the Sentinels." },
      },
      choices = {
        { text = "I'll tell Kadrak, if he'll listen.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    kaldorei_calm = {
      lines = {
        { id = "kc_default", text = "Angry be for the young, mon. The loa teach that every people get a season, and the elves had a long one, and I don't need to hate them to watch the paths; I only need to see them first." },
      },
      choices = {
        { text = "That's a wise way to fight a war.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    fighting = {
      big = true,
      lines = {
        { id = "f_default", text = "The elves think every tree we cut be a murder, and we think we need the wood to live. Both of us be right a little, and that never stopped a war, mon." },
      },
      choices = {
        { text = "Who's winning?", next = "winning" },
        { text = "I have another question for you.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    winning = {
      lines = { { id = "wi_default", text = "Nobody, mon. Maybe the forest be winnin', because it grows back and we don't." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    islands = {
      lines = {
        { id = "i_sand", text = "Every day, mon. Warm sand and salt wind back there, and here it be all shadow and bark, but the Horde needs wood and the Darkspear pay their debts." },
      },
      choices = {
        { text = "What debt?", next = "debt" },
        { text = "The Horde's lucky to have you.", next = "BACK", fx = { affinity = 2 } },
      },
    },
    debt = {
      lines = { { id = "de_default", text = "Thrall saved our people when the sea witch and the humans had us cornered, and he gave us a place in the Horde. Darkspear don't forget a debt like that, mon." } },
      choices = {
        { text = "A debt like that is worth honoring.", next = "BACK", reply = "It be, mon, and de Darkspear honor it every day. Thrall be family now.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Thrall bought loyal soldiers cheaply. That was smart of him.", next = "BACK", reply = "Cheap? Maybe, mon, but he earned it fair. Darkspear don't forget, and Darkspear don't sell.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    outrun = {
      lines = { { id = "ou_default", text = "Numbers, mon: how many grunts, how many wagons, where the walls be weak. When they be blind, the Alliance thinks twice before it comes." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    cousin = {
      lines = { { id = "co_default", text = "That I be. Here it be all wind in the leaves instead of the sea, so tell me, how be things back home?" } },
      choices = {
        { text = "Sen'jin Village is holding.", next = "BACK", fx = { affinity = 2 } },
        { text = "I haven't been back in a long time.", next = "BACK", fx = { affinity = 1, trait = { cautious = 1 } } },
      },
    },
    rogue_k = {
      lines = { { id = "rk_default", text = "Den go south of the post and east of Silverwing, quiet-like. De outrunners be fast, but they never look up into the branches." } },
      choices = { { text = "I'll be in the branches.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I be a Darkspear far from home, watchin' trees for elves. Not much more to it than that, mon." } },
    advice = { { id = "tp_ad", text = "Listen to the birds, mon, because when they stop singin', somebody be comin'." } },
    voljin = { { id = "tp_voljin", text = "Vol'jin be our chieftain, and he brought the Darkspear out of the Broken Isles alive. I'd follow him into any forest, mon, even dis one." } },
    thrall = { { id = "tp_thrall", text = "Thrall saved de Darkspear when we had nowhere else to run, mon. We pay him back by watchin' his trees for elves." } },
    darkspear = { { id = "tp_darkspear", text = "The Darkspear be proud and few, mon, and we don't forget who helped us or who didn't. I'm far from home, but I'm still Darkspear." } },
    zul_gurub = { { id = "tp_zul_gurub", text = "Hakkar's priests in Zul'Gurub be no friends of de Darkspear. If dey bring him back, we all be in trouble." } },
    _none = { { id = "tp_none", text = "Don't know, mon, so ask the shamans; they be talkin' to the spirits, not me." } },
  },
}
