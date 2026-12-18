-- Dreka'Sur, an orc widow at Bloodvenom Post. Voice: bibles/dreka.md
local P = RPGDialogueAPI:Pack("rpgd.felwood")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "dreka", id = TODO_NPC("Dreka'Sur"), name = "Dreka'Sur",
  bible = "bibles/dreka.md", role = "questgiver", tier = "quest",
  communities = { "bloodvenom_post" }, temper = { "fierce", "gruff" }, values = { "proud", "loyal" },
  notices = { "trophy", "race" },

  impression = {
    first = "Her grief comes out as anger, and she isn't sorry for it.",
    third = "{name} met Dreka'Sur, an orc widow at Bloodvenom Post who wants her husband's killer to pay.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You've come back. Good; there are few I'd stand beside at a fire, and you're one of them now." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back to stare, are you? If you've no business with me, find someone else, because I'm not in the mood." },
    { id = "g_default", text = "If you've no business with me, find someone else to stare at." },
    { id = "g_ror", when = { questActive = TODO_QUEST("A Husband's Last Battle") }, text = "Does Ror still breathe? Then why are you standing here?" },
    { id = "g_done", when = { questDone = TODO_QUEST("A Husband's Last Battle") }, text = "You kept your word to me. I don't forget that, and neither will my clan." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, and back again. Felwood doesn't let anyone go for long, it seems." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown stronger since you first stood here. Good, because this forest eats the weak." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Word at the post is that you've made enemies. Be careful whose throat you choose to step on here." },
    { id = "g_word_helped", when = { word = "helped" }, text = "They say at the post you've been useful to us. That earns you a word from me, at least." },
  },

  notice = {
    { id = "n_furbolg", cat = "trophy", when = { killed = { name = "Deadwood", min = 20 } },
      text = "You stink of corrupted furbolg, and I can't say the smell bothers me. Did any of them have a claw bigger than the rest?" },
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "Another orc, this far north. My husband came north too, and he never went home." },
  },

  start = "hello",
  nodes = {
    op_ask = {
      big = true,
      lines = {
        { id = "op_ask_default", text = "There are orcs in Jaedenar who still bend the knee to demons, what's left of the Shadow Council, and once the whole Horde marched to that tune. What do you think of warlocks who make bargains with that filth?" },
      },
      choices = {
        { text = "Any who call on demons are traitors to the Horde.", next = "op_r1", fx = { affinity = 1, align = { order = 1 }, trait = { stern = 1 }, opinion = { demons = "hate" } } },
        { text = "Power is power. Use the demon, then break it.", next = "op_r2", fx = { affinity = -1, align = { order = -1 }, opinion = { demons = "useful" } } },
        { text = "Thrall allows warlocks. I'll trust his judgment.", next = "op_r3", fx = { trait = { practical = 1 }, opinion = { demons = "tolerate", warchief = "trust" } } },
        { text = "My demons crawl when I tell them to, Dreka. Never the reverse.", next = "op_r4", fx = { affinity = -1, opinion = { demons = "useful" } }, when = { class = "WARLOCK" } },
        { text = "I've no stomach for that talk.", next = "BACK" },
      },
    },
    op_r1 = {
      lines = { { id = "op_r1_default", text = "You and I would have hanged a good share of the Horde in the old days. I'm glad there are fewer of them left to hang." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    op_r2 = {
      lines = { { id = "op_r2_default", text = "Use it, then break it. That was the Shadow Council's plan too, right up until the demons wore them like cloaks." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    op_r3 = {
      lines = { { id = "op_r3_default", text = "The Warchief trusts them to fight, and he watches them while they do it. Watch them too." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    op_r4 = {
      lines = { { id = "op_r4_default", text = "They all say so, warlock. Come back in ten years and say it to me again." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "o_forsaken_distrust", tags = { "news" }, when = { gossip = { topic = "forsaken", stance = "distrust" } },
          text = "Trull says you don't trust the Forsaken either. Good; nobody at this post does, though most are too polite to say it near the alchemist." },
        { id = "h_default", key = true, text = "I am Dreka'Sur, and my husband fought his way across Felwood for the honor of our clan. He cheated death more times than I could count, and then a druid asked him for help against a befouled furbolg called Overlord Ror, and neither of them came back." },
        { id = "h_active", when = { questActive = TODO_QUEST("A Husband's Last Battle") },
          text = "Ror is to the south, near the Ashenvale border, where the Deadwood are thickest. Bring me its clawed hand, and I don't care how you get it." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("A Husband's Last Battle"), days = 3 } },
          text = "So the beast is dead, and its claw is in my hand. My husband died in battle, and he'd be proud of that, but I couldn't rest until the thing that left me alone had paid for it." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "A tauren. Your druids are always telling us the furbolgs are a sick people and not a wicked one, and maybe that's so, but sick or not, one of them killed my husband." },
      },
      again = {
        { id = "h_again", text = "Plainly, as an orc should." },
        { id = "h_again2", text = "You're still here. Ask, then, and then go and earn some honor in that forest." },
      },
      choices = {
        { text = "What do you think of the orcs in Jaedenar?", next = "op_ask" },
        { text = "Tell me about your husband.", next = "husband" },
        { text = "Who was the druid he went with?", next = "druid" },
        { text = "I've heard the name Overlord Ror.", next = "ror" },
        { text = "Bloodvenom Post seems a hard place to stay.", next = "post" },
        { text = "The furbolgs are sick, Dreka'Sur. Not evil.", next = "xtauren", when = { race = "Tauren" } },
        { text = "Do the spirits tell you where he fell?", next = "xshaman", when = { class = "SHAMAN" } },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    husband = {
      lines = {
        { id = "hu_default", text = "He was a warrior who never learned to sit still, and he came north to fight the Shadow Council and anything else that stank of the old curse. Every letter he sent me had a new scar in it, and he laughed about every one." },
      },
      choices = {
        { text = "His last letter must have said something.", next = "letter" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    letter = {
      lines = {
        { id = "le_default", text = "It said that a druid had asked for his blade against a great furbolg gone foul, and that he'd said yes, because he always said yes. He wrote that he'd be home by the next moon, and the moon came and went, and nothing came after it." },
      },
      choices = {
        { text = "Do you keep the letter?", next = "letter_keep" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    letter_keep = {
      big = true,
      lines = {
        { id = "lk_default", text = "I've read it so often the ink's going grey. Some nights I think I should burn it and be done, and other nights I think it's all I have left of him." },
      },
      choices = {
        { text = "Keep it. Remembering him is no weakness.", next = "BACK", reply = "Maybe it isn't, and maybe I'll keep it a while longer. You talk like a friend of his would have.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Burn it once Ror is dead. Then let him go.", next = "BACK", reply = "Aye, that's the right order of things. When that beast is dead, I'll burn it and let the smoke carry him home.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    druid = {
      lines = {
        { id = "d_default", text = "He never wrote the name, only that it was a druid trying to heal this forest. I don't blame the druid; he chose to go, and it was a good cause, but it was the last thing he chose." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ror = {
      lines = {
        { id = "r_default", text = "An overlord of the Deadwood furbolgs, bigger and more twisted than the rest, the scouts say. It holds the ground in the south near Ashenvale, and no one from this post goes there without a reason." },
      },
      choices = {
        { text = "And you want its hand.", next = "ror_hand" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ror_hand = {
      big = true,
      lines = {
        { id = "rh_default", text = "I want its clawed hand on the table in front of me, so I can look at the thing that took him. I don't care whether it's corrupted or simply angry from living in this cursed place, because no furbolg kills my family and lives." },
      },
      choices = {
        { text = "Blood for blood. I'll bring you that claw.", next = "BACK", reply = "Good. Bring it, and you'll stand at my side when I look at it. He'd have liked you.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Revenge won't fill the empty place, Dreka'Sur.", next = "BACK", reply = "I know it won't, and I don't care. Bring me the claw, and let me find out for myself.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    post = {
      lines = {
        { id = "p_default", text = "He fell somewhere out there, and this is as close as I can stand to it. The post needs every hand it has, too. Felwood doesn't care who's grieving, so I keep watch with the others and wait for news." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xtauren = {
      big = true,
      lines = {
        { id = "xt_default", text = "Maybe they are, and maybe the Earth Mother weeps for them, but I don't. A sick wolf that bites a child still gets put down, and Ror is a sick wolf." },
      },
      choices = {
        { text = "Then put it down cleanly, and mourn what it was.", next = "BACK", reply = "I'll mourn it after, maybe, tauren. Bring me its claw first.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "You're right. Sick or not, it dies.", next = "BACK", reply = "You understand, then. Sick or wicked, it took him from me, and it dies.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xshaman = {
      lines = {
        { id = "xs_default", text = "The spirits here are too sick to tell anyone anything, shaman. I asked the post's own shaman when I first came, and he told me Felwood screams so loudly he can't hear a single voice in it." },
      },
      choices = {
        { text = "Then I'll find Ror without them.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I was a warrior's wife. Now I'm a warrior's widow, and that's all you need to know." } },
    advice = { { id = "tp_ad", text = "If a druid asks you to go somewhere dangerous with them, ask how many came back the last time." } },
    furbolgs = { { id = "tp_furb", text = "The Deadwood are mad with the forest's poison, and the druids say they were a wise people once. I say one of them killed my husband." } },
    thrall = { { id = "tp_thrall", text = "Thrall gave my husband his freedom and his honour. My husband died with both, and I'll not hear a word against the Warchief." } },
    burning_legion = { { id = "tp_burning_legion", text = "The demons poisoned the furbolg that killed my husband, so I count his death as theirs. I want every one of them dead, and I want to watch." } },
    timbermaw = { { id = "tp_timbermaw", text = "The Timbermaw keep to their tunnels and don't bother us. That's all I need from anyone." } },
    _none = { { id = "tp_none", text = "Don't know, and don't care. My husband's blood is in this forest, and that is all I think about." } },
  },
}
