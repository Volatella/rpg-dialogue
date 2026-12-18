-- Watcher Sarah Ladimore, of the Night Watch in Darkshire. Voice: bibles/watcher_ladimore.md
-- Morgan Ladimore's daughter, the only one of her family who lived. Serves the Watch that hunts what he became.
local P = RPGDialogueAPI:Pack("rpgd.duskwood")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "watcher_ladimore", id = TODO_NPC("Watcher Ladimore"), name = "Watcher Ladimore",
  title = "The Night Watch",
  bible = "bibles/watcher_ladimore.md", role = "soldier", tier = "quest",
  communities = { "darkshire" }, temper = { "steady" }, values = { "duty", "honest" },
  notices = { "paladin", "grief" },

  impression = {
    first = "The thing her comrades fear most once tucked her into bed.",
    third = "{name} met Watcher Sarah Ladimore of the Night Watch, daughter of Morgan Ladimore and the only one of her family who survived him.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Evening. It's good to see you on these streets; they feel a little safer with you on them." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Keep to the lit streets, and keep out of trouble, because I'll know if you don't." },
    { id = "g_post", text = "Night Watch. Keep to the lit streets, and you'll be fine." },
    { id = "g_back", when = { metBefore = true }, text = "Good to see you again. Stay safe out there; the woods are worse than they look." },
    { id = "g_ring", when = { questActive = TODO_QUEST("A Daughter's Love") }, text = "Please take it to him. I've wanted to for years, and I never could." },
    { id = "g_after", when = { questDone = TODO_QUEST("A Daughter's Love") }, text = "I sleep a little better now. I didn't think I would." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}. I'm glad you came back from wherever it was; not everyone does." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown stronger since we first spoke. Duskwood does that, or it does the other thing." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The Watch speaks well of you. Most outsiders don't stay long enough for that." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Somebody in town has a quarrel with you. Darkshire is small, and the dark is big, so we can't afford quarrels." },
  },

  notice = {
    { id = "n_paladin", cat = "paladin", when = { class = "PALADIN" },
      text = "A paladin. My father carried the Light once, before, so pardon my staring." },
    { id = "n_grief", cat = "grief", when = { deaths = { min = 15 } },
      text = "You've died out there more than once, haven't you? I can see it. Be careful near Raven Hill; the dead there don't always stay put." },
  },

  start = "hello",
  nodes = {
    lad_watch1 = {
      lines = {
        { id = "lad_watch1_1", text = "Watcher Keefer, though she'd never say so, and Watcher Hartin, who prays for my father by name when he thinks I can't hear. The young ones keep their distance, which I understand, because the name frightens them more than I do." },
      },
      choices = {
        { text = "That must be lonely.", next = "lad_watch2" },
        { text = "Keefer seems the sort to stand by people.", next = "lad_watch2" },
        { text = "Can we turn to something else, Sarah?", next = "BACK" },
      },
    },
    lad_watch2 = {
      lines = {
        { id = "lad_watch2_1", text = "At first, but the Watch is a family whether you want it or not, and Keefer made sure I knew it. She sat with me through my first night on the gate and never said a word, which was exactly what I needed." },
      },
      choices = {
        { text = "Then you're in good company.", next = "BACK" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    lad_hill1 = {
      lines = {
        { id = "lad_hill1_1", text = "Never, not since I was a girl. The house still stands past the Raven Hill road, and people say his ghost walks between it and the graveyard, and I'd rather remember him at our table than see what's walking there." },
      },
      choices = {
        { text = "Is it true, about the ghost?", next = "lad_hill2" },
        { text = "I've walked that road. Something walks it.", next = "lad_hill2", when = { minLevel = 28 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    lad_hill2 = {
      lines = {
        { id = "lad_hill2_1", text = "Commander Ebonlocke has heard enough reports to believe it, and she's never once told me she doesn't. She's kept me off the Raven Hill road since my first week, and I've never asked her why." },
      },
      choices = {
        { text = "She's protecting you.", next = "lad_hill3" },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    lad_hill3 = {
      lines = {
        { id = "lad_hill3_1", text = "I know she is, and I let her, because I'm not sure I'd come back from it if I saw him. Some things are better left to strangers, {class}, which I suppose is what you are." },
      },
      choices = {
        { text = "I'll remember that. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Watcher Ladimore. Sarah, if you'd rather, though most people here don't use it, because of the name my father left me." },
        { id = "h_before", when = { questBefore = TODO_QUEST("The Daughter Who Lived") },
          text = "If you've heard my family's name in this town, you've heard the worst of it. I'd rather not talk about him unless you've a reason." },
        { id = "h_lived", tags = { "news" }, when = { questActive = TODO_QUEST("The Daughter Who Lived") },
          text = "Yes? My father... the Commander sent you, then. I wish there was something I could have done for him, if only I'd talked to him before he..." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("A Daughter's Love") },
          text = "Lay the ring on his grave, past the house on the hill. Maybe he'll know that I'm all right, and that none of us hold him responsible." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("A Daughter's Love"), days = 3 } },
          text = "You heard him say my name? Then he knows, and he can rest, and I can't thank you properly for that." },
        { id = "h_killed", when = { questDone = TODO_QUEST("Mor'Ladim"), questBefore = TODO_QUEST("The Daughter Who Lived") },
          text = "You're the one who put him down. I don't know whether to thank you or hate you, so I'll do neither for now." },
      },
      again = {
        { id = "h_again", text = "Something else? I'm on watch till dawn." },
        { id = "h_again2", text = "Talking helps the hours pass." },
      },
      choices = {
        { text = "What happened to your father?", next = "father" },
        { text = "What brought you into the Night Watch?", next = "watch" },
        { text = "Keeping the Watch must be hard work.", next = "duty" },
        { text = "He spoke your name at the grave.", next = "grave", when = { questDone = TODO_QUEST("A Daughter's Love") } },
        { text = "Can I help?", next = "BUSINESS" },
        { text = "Who else in the Watch looks out for you?", next = "lad_watch1" },
        { text = "Do you ever go up to the old house on the hill?", next = "lad_hill1" },
        { text = "Stay safe, Sarah.", next = "END" },
      },
    },
    father = {
      lines = { { id = "f_default", text = "He came home from the war a hero, and he wasn't himself, and one night it all went wrong. I was the only one of us who lived, and I've stopped asking why." },
      },
      choices = {
        { text = "Do you blame him?", next = "father_blame" },
        { text = "You don't have to say more.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
      },
    },
    father_blame = {
      lines = { { id = "fb_default", text = "I did, for years. Then I joined the Watch and saw what these woods do to people, and I started to wonder how much of him was left that night." },
      },
      choices = {
        { text = "Some darkness out here takes people.", next = "father_dark" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    father_dark = {
      big = true,
      lines = { { id = "fd_default", text = "Some do say so, and Sirra has his books full of theories. But a man still swung the sword, and I can't decide whether to forgive the man or the darkness." },
      },
      choices = {
        { text = "Forgive him. The darkness did this, not your father.", next = "BACK", reply = "My heart wants to hear it, and I thank you for it. He sang to me when I couldn't sleep, and I'd like to remember that man instead of the other.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "He chose. Don't excuse him because it's easier.", next = "BACK", reply = "You're harder than Sirra and maybe more honest. I won't make it easy for him, then, though I wish I could.", fx = { align = { light = -1 } } },
        { text = "That's yours to decide, not mine.", next = "BACK" },
      },
    },
    watch = {
      lines = { { id = "w_default", text = "Better someone who remembered him as he was. Somebody had to keep the town safe from what he became, and the Commander understood that." },
      },
      choices = {
        { text = "So Commander Ebonlocke took you in.", next = "watch_althea" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    watch_althea = {
      lines = { { id = "wa_default", text = "She gave me a post and never once asked if I could handle it, which is the kindest thing anyone's done for me. She'd deny that, so don't tell her I said it." },
      },
      choices = { { text = "I won't. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    duty = {
      lines = { { id = "d_default", text = "Long nights and short sleeps, and too few of us for the woods. We walk the roads, we count who comes back, and we light the lamps again when something blows them out." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    grave = {
      lines = { { id = "g_default", text = "He said my name. All these years I thought he'd want to forget it, and he said it like he was glad." },
      },
      choices = {
        { text = "He was. He's at peace now.", next = "BACK", fx = { affinity = 2 } },
        { text = "I'll leave you with that.", next = "END" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You'd make a fine Watcher, and I'd be glad to stand a night beside you." },
    },
    grievance = {
      { id = "dp_gv", text = "You've made my job harder, and my job is hard enough already. Mind yourself in Darkshire." },
    },
    background = { { id = "tp_bg", text = "A watcher of Darkshire, and the daughter who lived. People here use the second more than the first." } },
    advice = { { id = "tp_ad", text = "Talk to the people you love while you can. I didn't, and I've had years to regret it." } },
    ladimore = {
      { id = "tp_ladimore", text = "Morgan Ladimore was my father, before he was anything else.", next = "father" },
      { id = "tp_ladimore2", text = "There are a dozen tellings of it in this town. Mine's the shortest, and I'll keep it that way." },
    },
    _none = { { id = "tp_none", text = "I couldn't say. Ask the Commander, or Sirra, if you can stand a long answer." } },
    raven_hill = { { id = "tp_raven_hill", text = "My father's grave is at Raven Hill, and I visit when the dead are quiet, which isn't often. I talk to him there, which I should have done more when he was alive." } },
    holy_light = { { id = "tp_holy_light", text = "My father kept the Light all his life, through the war and after, and I still keep his prayer book by my bed. I'm trying to believe enough for both of us now." } },
    dark_riders = { { id = "tp_dark_riders", text = "My watch hears word of them on the roads, and I report it, and nothing changes. I'll keep reporting until something does." } },
  },
}
