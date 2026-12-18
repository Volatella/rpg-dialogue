-- Clarice Foster, a Forsaken woman by the Pools of Vision, done with her dead husband. Voice: bibles/clarice.md
-- Bitter, sharp-tongued and still not finished being angry at a man who chose a crusade over her.
local P = RPGDialogueAPI:Pack("rpgd.thunderbluff")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "clarice", id = TODO_NPC("Clarice Foster"), name = "Clarice Foster",
  bible = "bibles/clarice.md", role = "citizen", tier = "quest",
  communities = { "thunder_bluff" }, temper = { "sharp" }, values = { "proud", "honest" },
  notices = { "race", "light" },
  impression = {
    first = "She wants her husband's pendant on his grave and him forgotten.",
    third = "{name} met Clarice Foster in Thunder Bluff, a bitter Forsaken woman who sent her late husband's pendant back to his tomb.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you. I suppose I'm glad, which is more than I can say for most people who come by the Pools." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Don't stare, and don't ask about him, because I've no patience left for either." },
    { id = "g_pools", text = "Don't stare. The tauren already do enough of that, and they're politer about it." },
    { id = "g_active", when = { questActive = TODO_QUEST("Until Death Do Us Part") }, text = "The Sepulcher, in Silverpine. Put it on his tomb and walk away; that's what he did." },
    { id = "g_done", when = { questDone = TODO_QUEST("Until Death Do Us Part") }, text = "It's on his grave, then. Good. I thought I'd feel something, and I don't, which is also good." },
    { id = "g_away", when = { away = 14 }, text = "{away} gone. I noticed, which surprises me, since the grave cured me of noticing most things." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You're stronger than when we first met. The grave does that to some of us, and life does it to others, for a while." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Somebody on the rises is angry with you. Welcome to my world, though at least yours might forgive you." },
  },

  notice = {
    { id = "n_forsaken", cat = "race", when = { race = "Scourge" },
      text = "One of us, this far from Lordaeron. Don't let them make you a curiosity; I made that mistake my first week." },
    { id = "n_light", cat = "light", when = { class = { "PRIEST", "PALADIN" }, ["not"] = { race = "Scourge" } },
      text = "You smell of the Light. My husband used to come home smelling like that, on the rare nights he came home at all." },
  },

  start = "hello",
  nodes = {
    x7_pools = {
      lines = { { id = "x7_pools_l", text = "There are, and I visit them about as often as I visited my in-laws. Apothecary Zamah keeps asking whether I'd like to be useful, and Birgitte Cranston keeps offering to open a portal home, as if I had one." } },
      choices = {
        { text = "They might only be trying to be kind.", next = "BACK", reply = "Kindness is how the Royal Apothecary Society began too, right before it handed me a vial. This life I'd like to spend being useless to everyone, thank you." },
        { text = "Is being useful so terrible?", next = "x7_pools2" },
        { text = "Never mind the Pools.", next = "BACK" },
      },
    },
    x7_pools2 = {
      lines = { { id = "x7_pools2_l", text = "Do you know who else called me useful? The Royal Apothecary Society, right before it handed me a vial. I spent one life being useful to a man who wanted to save the world. This one I'd like to spend being useless to everyone, thank you." } },
      choices = {
        { text = "The Dark Lady needs every one of us.", next = "BACK", reply = "Then she can come to Thunder Bluff and ask me herself. I'll put the kettle on, out of habit.", fx = { align = { order = 1 } } },
        { text = "Your unlife is yours to waste as you please.", next = "BACK", reply = "Finally, someone who understands. Don't tell Zamah you said so.", fx = { align = { order = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    x7_why = {
      lines = { { id = "x7_why_l", text = "Of course I do; everyone leaves eventually, and the living leave quickest. So tell me, since you're still here: why does someone like you waste an afternoon on a dead woman's complaints?" } },
      choices = {
        { text = "Because nobody else listens to you.", next = "x7_why2", fx = { trait = { kind = 1 } } },
        { text = "Your complaints are more interesting than most people's praise.", next = "x7_why2", fx = { trait = { witty = 1 } } },
        { text = "I'm Forsaken too. Who else would I talk to?", next = "x7_why2", when = { race = "Scourge" }, fx = { trait = { practical = 1 } } },
      },
    },
    x7_why2 = {
      lines = { { id = "x7_why2_l", text = "Hm. That's a better answer than Yuriv ever gave me, and he had eleven years to think of one. Stay a while longer, then, if you must, but don't expect me to be grateful about it." } },
      choices = {
        { text = "I wouldn't dream of it.", next = "BACK", reply = "Good. Dreams are another thing the grave took, and I don't miss them." },
        { text = "Then let me ask you something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Clarice Foster. I came to Thunder Bluff because it was as far from Lordaeron as the zeppelin and my own two feet would take me, and I stay because the tauren don't ask about my husband." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Until Death Do Us Part") },
          text = "He left me for his blasted crusade, because the Light was the most important thing we had against the undead, he said. Well, he's dead now, and I'm the very thing he was trying to stop, so take this pendant to his tomb at the Sepulcher. I want nothing more to do with it, or with him." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Until Death Do Us Part"), days = 3 } },
          text = "You put it on his tomb, and the gem went dull? Fitting, really, because so did everything else about that man, eventually." },
        { id = "h_forsaken", when = { race = "Scourge" },
          text = "Another one of the Dark Lady's lost souls, so far from the Undercity. Sit, if you like; the tauren won't mind, and I've stopped caring who does." },
      },
      again = {
        { id = "h_again", text = "I'm not going anywhere; the dead rarely have appointments." },
        { id = "h_again2", text = "Talking passes the time, and unlife has left me nothing but time." },
      },
      choices = {
        { text = "Tell me about your husband.", next = "yuriv" },
        { text = "What brought you to Thunder Bluff, of all places?", next = "bluff" },
        { text = "You must remember being alive.", next = "alive" },
        { text = "I'm Forsaken too. How do you bear it here?", next = "kin", when = { race = "Scourge" } },
        { text = "I serve the Light. Your husband might have been right.", next = "light", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "What do you need?", next = "BUSINESS" },
        { text = "What do you do with your days, up here?", next = "w5_days" },
        { text = "There are other Forsaken down in the Pools of Vision.", next = "x7_pools" },
        { text = "You keep waiting for me to leave.", next = "x7_why" },
        { text = "Goodbye, Clarice.", next = "END" },
      },
    },
    w5_days = {
      lines = { { id = "w5_days_l", text = "I walk. Up the bridges and down again, around the rises, past the lifts. The tauren nod at me and keep going, and that is the finest courtesy anyone has paid me since I died. Nobody here knew me as a wife. I am only a dead woman who walks." } },
      choices = {
        { text = "Doesn't that ever feel lonely?", next = "w5_days2" },
        { text = "I walk too. It's the only thing that quiets my head.", next = "BACK", when = { race = "Scourge" }, reply = "Then there are two of us walking these bridges, and neither of us has anywhere to be. I find that oddly comforting." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w5_days2 = {
      lines = { { id = "w5_days2_l", text = "Lonely? I spent eleven years married to Yuriv. Loneliness is a gift by comparison. Some evenings I stand by the bonfire on the Elder Rise and listen to the tauren sing, and I do not understand a word, and it is the most peaceful hour of my week." } },
      choices = {
        { text = "Then may the songs keep you company.", next = "BACK", reply = "In their way, they do. It is more than I hoped for, when I came here." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    yuriv = {
      lines = { { id = "y_default", text = "Yuriv. He took up the Light and a crusade with it, and every night I sat waiting while he went out to fight the dead. I always came second to his blasted duty, and now he lies in a tomb in Silverpine." } },
      choices = {
        { text = "He was trying to protect you.", next = "protect" },
        { text = "He sounds like a fool.", next = "fool" },
      },
    },
    protect = {
      lines = { { id = "p_default", text = "He said so too, and I believed him for years. But what about his children? What about me, sitting there with the door barred, wondering which knock would be the one that told me he was dead?" } },
      choices = {
        { text = "Your children? What happened to them?", next = "children" },
        { text = "Let's speak of something else, Clarice.", next = "BACK" },
      },
    },
    children = {
      big = true,
      lines = { { id = "ch_default", text = "Don't. I don't talk about them, not to strangers and not to myself. Ask me about Yuriv; that anger at least I can stand to hold." } },
      choices = {
        { text = "I'm sorry. I won't ask again.", next = "BACK", reply = "Good. You'd be surprised how few of the living can manage that much, they always want to see the wound. Ask about Yuriv, if you must ask anything.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "You can't run from them forever, Clarice.", next = "BACK", reply = "I can run as long as I like, I've no breath to lose. Leave it, or leave me, and I'd honestly prefer the second.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "Then tell me more about Yuriv.", next = "fool" },
      },
    },
    fool = {
      lines = { { id = "f_default", text = "A fool and a hero, and I never could tell which was which. People said he died bravely, and I'm sure he did, because he was always braver about other people's lives than about our own." } },
      choices = { { text = "Can we turn to something else, Clarice?", next = "BACK" } },
    },
    bluff = {
      lines = { { id = "b_default", text = "A clean slate, mostly. Nobody here knew me before, and nobody here knew him. The tauren treat me like a strange guest, which is a great deal kinder than the living of Lordaeron would be." } },
      choices = {
        { text = "The tauren are good hosts.", next = "BACK", fx = { affinity = 1 } },
        { text = "Then Lordaeron's loss is Thunder Bluff's gain.", next = "BACK", fx = { trait = { kind = 1 } } },
      },
    },
    alive = {
      lines = { { id = "a_default", text = "Some of it, the way you remember a dream after waking. I remember the kitchen and the smell of bread, and I remember being angry, and the anger came through death better than the bread did." } },
      choices = {
        { text = "Maybe you could let the anger go.", next = "BACK", reply = "And keep what, then, the bread? The bread is gone, darling, and the anger is all that stayed loyal to me.", fx = { align = { order = 1 } } },
        { text = "Keep the anger. It's yours.", next = "BACK", reply = "Finally, someone who doesn't want to save me. It's mine, and it's earned, and Yuriv can feel it from whatever crusade he's still marching.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    kin = {
      lines = { { id = "k_default", text = "By keeping my hands busy and my mouth sharp. The tauren are kind in their way, but they look at us like a sickness that learned to talk, and we have to make them forget it one conversation at a time." } },
      choices = { { text = "Then we'll keep talking.", next = "BACK", fx = { affinity = 2 } } },
    },
    light = {
      lines = { { id = "l_default", text = "Right? Perhaps, but he's dead and I'm still here, so you tell me what his Light bought him. Go ahead and pray for him if you like, because I've given up doing it." } },
      choices = {
        { text = "I'll pray for him, and for you.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A wife, once, in Lordaeron. Now I'm a Forsaken woman in a tauren city, and that's as much of my story as you'll get." } },
    advice = { { id = "tp_ad", text = "Don't marry anyone who loves a cause more than you. Take it from a woman who did." } },
    scarlet_crusade = { { id = "tp_sc", text = "Zealots who want people like me burned. Yuriv would have hated them, I think, or joined them, and I truly can't say which." } },
    scourge = { { id = "tp_scourge", text = "The Scourge took me in my own kitchen, and I woke up dead and hungry and answering to a voice in my head. The Dark Lady silenced that voice, and I have been grateful in my cold way ever since." } },
    forsaken = { { id = "tp_forsaken", text = "We are the Forsaken, which is a gloomy name, but an honest one. The tauren are kind to me here, which is more than the living of Lordaeron ever were." } },
    sylvanas = { { id = "tp_sylvanas", text = "The Dark Lady freed us from the Lich King, and she asks for very little in return. Only everything, I suppose, but I gave that up when I died." } },
    lordaeron = { { id = "tp_lordaeron", text = "Lordaeron was my home, and it is a graveyard now. My husband left it to fight for the Crusade, and I stayed to watch it fall, and I don't know which of us chose worse." } },
    stratholme = { { id = "tp_stratholme", text = "My sister lived in Stratholme when the prince came, and I never heard from her again. I do not go looking for her, because I am afraid of what I would find." } },
    _none = { { id = "tp_none", text = "I don't know and I don't care. Ask someone with a pulse; they still think everything matters." } },
  },
}
