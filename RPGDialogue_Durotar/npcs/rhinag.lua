-- Rhinag, stung by a venomtail at Rocktusk Farm and running out of time. Voice: bibles/rhinag.md
-- A Darkspear initiate who keeps his humor while the poison works, and grumbles once he lives.
local P = RPGDialogueAPI:Pack("rpgd.durotar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "rhinag", id = TODO_NPC("Rhinag"), name = "Rhinag",
  bible = "bibles/rhinag.md", role = "questgiver", tier = "quest",
  temper = { "dry" }, values = { "practical", "loyal" },
  notices = { "class", "weary" },
  impression = {
    first = "He trusts his teacher to save him and dreads the lessons after.",
    third = "{name} met Rhinag at Rocktusk Farm, a poisoned Darkspear who needed Kor'ghan's venomtail antidote within the hour.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Still alive, mon, thanks to you! Every boar I owe Kor'ghan, I count with a smile now, because you gave me de days to count dem." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Rhinag see you comin', mon. I be fine, so don't look at me like I owe you somethin', even if I do." },
    { id = "g_sweat", when = { ["not"] = { questDone = TODO_QUEST("Need for a Cure") } }, text = "Don't mind the sweat, mon. The poison makes it, not the weather, though the weather helps." },
    { id = "g_active", when = { questActive = TODO_QUEST("Need for a Cure") }, text = "Kor'ghan in Orgrimmar's Cleft of Shadow can make the antidote, mon. I be counting the minutes, so you count them too." },
    { id = "g_saved", when = { questDone = TODO_QUEST("Need for a Cure") }, text = "Still alive, mon, thanks to you. Kor'ghan say I owe him forty boars for being careless, and he be counting, mon, out loud, every morning." },
    { id = "g_away", when = { away = 14 }, text = "{away} gone, mon, and I still be breathing, which you can take some credit for. Sit, if the boars let you." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You got tougher since I last saw you, mon. I hope the venomtails noticed, because I sure did." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "Folk say good things about you around here, mon. I tell them I knew you before you was famous, when you was just running errands for a dying troll." },
  },

  notice = {
    { id = "n_healer", cat = "class", when = { class = { "PRIEST", "SHAMAN", "DRUID" } },
      text = "You got a healer's look, mon. Don't waste it on me, because this poison only listen to Kor'ghan's brew." },
    { id = "n_weary", cat = "weary", when = { resSick = true },
      text = "You look worse than me, mon, and I be dying. What happened to you?" },
  },

  start = "hello",
  nodes = {
    w2after = {
      lines = { { id = "w2af_default", text = "Dey never be done, mon, dat be de first thing he taught me. But one day I want my own hut in de Cleft, next to his, wit' my own jars an' my own careless student to shout at." } },
      choices = {
        { text = "Will you be as hard as he is?", next = "w2after2" },
        { text = "You'll need to stop getting stung first.", next = "BACK", reply = "Dat be fair, mon, an' I be workin' on it." },
        { text = "Let's speak of something else, Rhinag.", next = "BACK" },
      },
    },
    w2after2 = {
      lines = {
        { id = "w2af2_troll", when = { race = "Troll" }, text = "Harder, cousin, because now I know why he does it. You'd do de same; a Darkspear teacher who goes soft be a teacher wit' dead students. But I'll sit by deir mats when dey get stung, like he sat by mine." },
        { id = "w2af2_default", text = "Harder, mon, because now I know why he does it. But I'll sit by deir mats when dey get stung, like he sat by mine, an' I won't tell dem either." },
      },
      choices = { { text = "A good teacher, then.", next = "BACK" }, { text = "I had something else on my mind.", next = "BACK" } },
    },
    rh_rituals = {
      lines = { { id = "rh_rituals_l", text = "Boars, then scorpids, then things that think back at you, mon, and every one with a ritual before and after. He say a troll who wants the old knowledge must prove he can hunt, and not just fight." } },
      choices = {
        { text = "What does the ritual ask of you?", next = "rh_rituals2" },
        { text = "It sounds like a long road.", next = "BACK", reply = "Long, mon, an' every step of it be a lesson." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    rh_rituals2 = {
      lines = { { id = "rh_rituals2_l", text = "You thank de beast and you take a piece of it to carry, a tusk or a tail, so de spirit know you didn't kill it for nothin'. Kor'ghan say de shadow hunters of de old days carried a hundred pieces, and I carry nine so far." } },
      choices = {
        { text = "Nine is a good start.", next = "BACK" },
        { text = "Let me take this another way, Rhinag.", next = "BACK" },
      },
    },
    rh_quiet = {
      lines = { { id = "rh_quiet_l", text = "Quiet for de boars, mon, not for us. Slizzy Kreeg be out by de pens with dat broken beast, and Slizzy don't talk much, but nobody watches de scorpids better." } },
      choices = {
        { text = "Slizzy's beast looked half dead to me.", next = "rh_quiet2" },
        { text = "Do the farmers trust her?", next = "rh_quiet2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    rh_quiet2 = {
      lines = { { id = "rh_quiet2_l", text = "Half dead, and all fight, de same as me today. De farmers trust anyone who keep de scorpids off de feed, mon, and Slizzy keeps watch at night so I can sleep, which I be grateful for." } },
      choices = {
        { text = "Then the farm's in good hands.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Need for a Cure") } }, key = true, text = "Rhinag, mon, of the Darkspear. I tend this hut by the farm and hunt what Kor'ghan tell me to hunt, and today it hunted me back." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Need for a Cure") },
          text = "{name}, your timing be perfect, and I hope your feet be as quick. A venomtail stung me deep out by the farm, and I got maybe an hour before the poison finish what it started." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Need for a Cure") },
          text = "Kor'ghan know how to make the antidote, mon, and he be in the Cleft of Shadow in Orgrimmar. Hurry, because my legs already stopped listening to me." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Need for a Cure"), days = 3 } },
          text = "You saved my life, mon, plain and simple. Now Kor'ghan gonna march me through more of his rituals until I prove myself, more boars and more scorpid tails, so maybe I owe you less than I thought." },
        { id = "h_after", when = { questDone = TODO_QUEST("Need for a Cure") }, text = "Rhinag, mon, of the Darkspear. The venomtail poison be out of my blood, thanks to you, and now Kor'ghan got me huntin' boars to pay for bein' careless." },
        { id = "h_later", when = { questLater = { TODO_QUEST("Need for a Cure"), days = 7 } },
          text = "I carry the antidote everywhere now, mon, a little flask on a cord. Kor'ghan never said I told you so, but he didn't have to." },
      },
      again = {
        { id = "h_again", text = "Something else, mon? Make it quick if I still be dying." },
        { id = "h_again2", text = "Talk to me, mon. It keep me awake." },
      },
      choices = {
        { text = "Are you hurt, Rhinag?", next = "sting", when = { ["not"] = { questDone = TODO_QUEST("Need for a Cure") } } },
        { text = "Who is Kor'ghan to you?", next = "korghan" },
        { text = "What do you do out here?", next = "farm" },
        { text = "Let me see if I can slow the poison.", next = "heal", when = { ["not"] = { questDone = TODO_QUEST("Need for a Cure") }, class = { "PRIEST", "SHAMAN", "DRUID" } } },
        { text = "I'll see what needs doing.", next = "BUSINESS" },
        { text = "How did you come to hunt boars for Kor'ghan?", next = "rh_rituals" },
        { text = "The farm seems quiet, apart from the scorpids.", next = "rh_quiet" },
        { text = "What will you do, once Kor'ghan's lessons are done?", next = "w2after" },
        { text = "Hold on, Rhinag.", next = "END", when = { ["not"] = { questDone = TODO_QUEST("Need for a Cure") } } },
        { text = "Mind the venomtails, Rhinag.", next = "END", when = { questDone = TODO_QUEST("Need for a Cure") } },
      },
    },
    sting = {
      lines = {
        { id = "s_default", text = "Bad enough that I stopped feeling my toes, mon. Venomtails be the deadliest scorpids in Durotar, and I went out after them without the antidote because I thought I was faster than a tail." },
        { id = "s_saved", when = { questDone = TODO_QUEST("Need for a Cure") }, text = "It was bad, mon, the kind where you start saying goodbye to people in your head. The scar still itch when it rain, which be not often here, so I take it." },
      },
      choices = {
        { text = "You went without the antidote?", next = "pride" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    pride = {
      lines = { { id = "p_default", text = "A scorpid be a scorpid, I said, and the scorpid disagreed. Kor'ghan say study the creature first, and I thought I already knew it." } },
      choices = {
        { text = "Kor'ghan sounds like a wise teacher.", next = "korghan" },
        { text = "So what did you learn?", next = "lesson" },
      },
    },
    lesson = {
      big = true,
      lines = { { id = "l_default", text = "That knowing a thing and respecting it be two different kinds of knowing, mon. I'll study every beast I hunt from now on, even the ones that look easy, especially those." } },
      choices = {
        { text = "Respect for the prey keeps you alive.", next = "BACK", reply = "I learn it with a scar to remind me, mon. The beasts be wiser than we think, and the wise hunter knows it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Or strike faster next time. Study wastes time.", next = "BACK", reply = "Faster, maybe, but faster be what got me hurt. I'll study the next one, mon, and strike after.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    korghan = {
      lines = { { id = "k_default", text = "My teacher, mon, and a hard one. He keep to the Cleft of Shadow and set me rituals to prove myself, killing boars, gathering tails, and each one come with a lecture about understanding what you hunt." } },
      choices = {
        { text = "He'll save you, then.", next = "BACK", fx = { affinity = 1 } },
        { text = "He'll be angry you got stung.", next = "angry" },
      },
    },
    angry = {
      lines = { { id = "a_default", text = "Kor'ghan don't get angry, mon, he gets disappointed, and that be much worse. He'll make the antidote first and save the scolding for when I can stand up to hear it." } },
      choices = { { text = "Small mercies, then. Something else.", next = "BACK" } },
    },
    farm = {
      lines = { { id = "f_default", text = "Rocktusk Farm raise boars for Orgrimmar's tables, and the scorpids come up out of the rocks to steal the feed. I keep dem back, mostly, and today mostly wasn't enough, mon." } },
      choices = {
        { text = "Honest work. Somebody has to do it.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    heal = {
      lines = { { id = "he_default", text = "You can try, mon, and bless you for it. It feel cooler where your hands are, but the poison be in deep, so I still need Kor'ghan's brew before the hour run out." } },
      choices = {
        { text = "Then I'll run for it.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "I've done what I can.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A Darkspear, a boar-keeper, and Kor'ghan's worst student this week. Ask me next week, mon, maybe it change." } },
    advice = { { id = "tp_ad", text = "Carry the antidote before you need it, mon, because by the time you need it, you can't walk to get it." } },
    thrall = { { id = "tp_thrall", text = "The Warchief got the finest hammer in Durotar, and he never once been stung by a venomtail. Dat be the kind of leader I want, one who don't step on scorpids." } },
    darkspear = { { id = "tp_darkspear", text = "My people at Sen'jin know more about poisons dan anybody in Durotar, mon. I wish I asked one about venomtails before I got stung." } },
    centaur = { { id = "tp_centaur", text = "The Kolkar centaur brew poisons worse than any venomtail, mon, so I suppose I got stung by the gentle kind." } },
    _none = { { id = "tp_none", text = "Don't know that one, mon. My head be full of poison and boars right now." } },
  },
}
