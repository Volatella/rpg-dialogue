-- Thal'trak Proudtusk: a Darkspear soldier at Kargath whose wife, Sha'ni, went into the Burning Steppes with her platoon and never reported back. Voice: bibles/thaltrak.md
local P = RPGDialogueAPI:Pack("rpgd.badlands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "thaltrak", id = TODO_NPC("Thal'trak Proudtusk"), name = "Thal'trak Proudtusk",
  bible = "bibles/thaltrak.md", role = "questgiver", tier = "quest",
  communities = { "kargath" }, temper = { "restless", "warm" }, values = { "loyal", "dutiful" },
  notices = { "race", "kin" },

  impression = {
    first = "He keeps looking west, where his wife went with her platoon.",
    third = "{name} met Thal'trak Proudtusk at Kargath, a troll soldier waiting on word of his wife, Sha'ni.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my friend, you come back! Sit, mon, and tell me what the road be saying today." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I got enough trouble waiting on my Sha'ni without your kind of trouble too." },
    { id = "g_default", when = { ["not"] = { questDone = TODO_QUEST("Krom'Grul") } }, text = "Hey, mon, you be coming from the west? You see any troll soldiers on the road, any word at all?" },
    { id = "g_back", when = { ["not"] = { questDone = TODO_QUEST("Krom'Grul") }, metBefore = true }, text = "You be back, mon. Sit with me a while, I still be watching that road." },
    { id = "g_away", when = { away = 14 }, text = "You been gone {away}, and I been standing right here every day of it, because the Warlord say I can't leave my post, and my feet be blistered to the bone from it." },
    { id = "g_grief", when = { questDone = TODO_QUEST("Krom'Grul") }, text = "Ah, it be you, mon. I don't watch the road no more, so I don't know what I be doing out here." },
    { id = "g_word_kind", when = { word = "helped" }, text = "Kargath be saying you help people, mon. That be a good thing to be known for in a fort like this." },
  },

  notice = {
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "Darkspear, eh, mon? Good to see tusks that ain't mine around here, it make the place feel a little more like home." },
    { id = "n_kin", cat = "kin", when = { race = "Orc" },
      text = "You got the look of a soldier, mon, so maybe you understand what it be like to wait on a platoon that don't come back." },
  },

  start = "hello",
  nodes = {
    op_post = {
      lines = {
        { id = "opo_default", text = "That be the question I ask the sky every night, mon, and the sky never answer. The Warlord got Blackrock on every side, and my Sha'ni be out there alone. You tell me, is he right?" },
      },
      choices = {
        { text = "Orders are orders, soldier. Your Warlord is right to hold you here.", next = "op_post_right", fx = { align = { order = 1 }, opinion = { goretooth = "respect" } } },
        { text = "Your wife comes first. The orders can wait.", next = "op_post_wrong", fx = { affinity = 2, align = { order = -1 }, opinion = { goretooth = "wrong" } } },
        { text = "Let's get Sha'ni home first. Then we'll judge the Warlord.", next = "BACK", fx = { trait = { kind = 1 } } },
      },
    },
    op_post_right = {
      lines = {
        { id = "opor_default", text = "Yeah, mon, I know it, and I hate that I know it. If every soldier left, the Blackrock would walk in, so I stand here and I hate it." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    op_post_wrong = {
      lines = {
        { id = "opow_default", text = "You say it like it be easy, and I love you for saying it, mon. But Sha'ni would box my ears if she found out I deserted, so I'll keep standing, and you keep looking." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Krom'Grul") } }, key = true,
          text = "Thal'trak Proudtusk, Kargath Expeditionary Force. My wife Sha'ni went out to the Burning Steppes more than three weeks ago, and nobody in her platoon been heard from since." },
        { id = "h_rock_active", tags = { "news" }, when = { questActive = TODO_QUEST("Dreadmaul Rock") },
          text = "You going to look for her, mon? She went to see what the Firegut ogres be doing up on Dreadmaul Rock, and that be where you start looking." },
        { id = "h_rock_done", tags = { "news" }, when = { questDone = TODO_QUEST("Dreadmaul Rock"), questBefore = TODO_QUEST("Krom'Grul") },
          text = "You found something up on that rock, I can see it in your face, mon. Don't make me wait for it, please." },
        { id = "h_ring", tags = { "news" }, when = { questRecent = { TODO_QUEST("Krom'Grul"), days = 3 } },
          text = "Keep the ring, throw it away, I don't care, mon. It don't mean nothing to me now, not without her." },
        { id = "h_later", when = { questLater = { TODO_QUEST("Krom'Grul"), days = 7 } },
          text = "I keep thinking I should write to her mother and father, mon, but I don't got the words yet. Maybe there be no words for it." },
        { id = "h_after", when = { questDone = TODO_QUEST("Krom'Grul") }, text = "Thal'trak Proudtusk, Kargath Expeditionary Force. Sha'ni be gone, mon, and I know it now, which they tell me be better than not knowing. I still sit here, because I don't know where else to sit." },
        { id = "h_troll", when = { ["not"] = { questDone = TODO_QUEST("Krom'Grul") }, race = "Troll" },
          text = "A Darkspear, good. Sit with me, mon, because my wife be out past the mountains and I could use a voice that sound like home." },
      },
      again = {
        { id = "h_again", text = "I still be standing here, mon." },
        { id = "h_again2", text = "I be listening, with one eye on the road." },
      },
      choices = {
        { text = "Tell me about your wife.", next = "shani" },
        { text = "What took her out there?", next = "mission" },
        { text = "Can't you go after her yourself?", next = "post", when = { ["not"] = { questDone = TODO_QUEST("Krom'Grul") } } },
        { text = "What will you do now?", next = "after", when = { questDone = TODO_QUEST("Krom'Grul") } },
        { text = "The spirits might know where she is.", next = "xspirit", when = { ["not"] = { questDone = TODO_QUEST("Krom'Grul") }, class = { "SHAMAN", "PRIEST" } } },
        { text = "Rest a while, Thal'trak.", next = "END", when = { questDone = TODO_QUEST("Krom'Grul") } },
        { text = "I'll keep my eyes open on the road.", next = "END", when = { ["not"] = { questDone = TODO_QUEST("Krom'Grul") } } },
      },
    },

    shani = {
      lines = {
        { id = "sh_default", text = "Best scout in the platoon, and stubborn as a raptor, and she laugh louder than anyone in Kargath. We was married before the Warlord sent us out here, and we said this would be our last tour." },
        { id = "sh_done", when = { questDone = TODO_QUEST("Krom'Grul") },
          text = "She was the best scout in the platoon, mon, and stubborn, and she laugh louder than anybody. Listen to me, mon, already saying 'was' like it be nothing." },
      },
      choices = {
        { text = "Your last tour? Then what?", next = "shani_plans" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    shani_plans = {
      lines = {
        { id = "sp_default", text = "We was going to the Hinterlands to live with her mother and father, mon, away from forts and ogres and orders. Her people got trees there, real green ones, not this red dust." },
      },
      choices = {
        { text = "That's a good thing to come home to.", next = "shani_hope" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    shani_hope = {
      lines = {
        { id = "sho_default", text = "It be the only thing I think about out here, mon, when I ain't thinking the worst. You go find her for me, and maybe I get to see those trees after all." },
        { id = "sho_done", when = { questDone = TODO_QUEST("Krom'Grul") },
          text = "It would have been, mon. Now I don't know where I go, because the Hinterlands was her home and not mine." },
      },
      choices = {
        { text = "I'll find her, Thal'trak, one way or another. You have my word.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    mission = {
      lines = {
        { id = "mi_default", text = "The Firegut ogres on Dreadmaul Rock been doing some kind of ritual, chanting and burning things, and the Warlord sent Sha'ni's platoon to see what it was. Strange things on that mountain, mon, strange and ugly." },
      },
      choices = {
        { text = "What sort of ritual?", next = "mission_ritual" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    mission_ritual = {
      lines = {
        { id = "mr_default", text = "Nobody know, that be why they sent scouts. Ogres don't do much magic, mon, so when they start, it be because somebody bigger taught them, and I don't like to think who." },
        { id = "mr_done", when = { questDone = TODO_QUEST("Krom'Grul") },
          text = "You told me the ogre Krom'Grul had her chained to an altar up there for it. I don't want to know no more about that ritual, mon, not ever." },
      },
      choices = {
        { text = "The Warlord shouldn't have sent so few.", next = "mission_blame" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    mission_blame = {
      lines = {
        { id = "mb_default", text = "Maybe, mon, but the Warlord got Blackrock on every side and not enough soldiers for any of it. Warlord Goretooth tell me to move on and focus on the task at hand, and I can't believe he say that about my wife." },
      },
      choices = {
        { text = "A soldier's orders come first. He's right.", next = "BACK", reply = "Maybe he is, mon, and I been telling myself the same thing every night. It don't make the nights any shorter, though.", fx = { align = { order = 1 } } },
        { text = "Orders be damned. She's your wife.", next = "BACK", reply = "That be what my heart say too, every day, mon. But a soldier who walks off his post don't help her, and she'd tell me so herself.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    post = {
      lines = {
        { id = "po_default", text = "De Warlord say I hold my post, mon. Every soldier in Kargath run after someone they love, and soon there be no Kargath at all. I know that. Knowing it don't make me like it." },
      },
      choices = {
        { text = "Is the Warlord right to keep you here?", next = "op_post" },
        { text = "You could go anyway.", next = "post_desert" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    post_desert = {
      lines = {
        { id = "pd_default", text = "And what Sha'ni say if she come back and find I deserted for her? She laugh at me first and then she hit me, mon. No, I stay, and you go, if you be willing." },
      },
      choices = {
        { text = "I'll go to Dreadmaul Rock for you.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    after = {
      lines = {
        { id = "af_default", text = "Stand here, I guess, because it be the only thing I know how to do. You told me what she said, that we meet again in another life, and I hold on to that, mon, because I got nothing else to hold." },
      },
      choices = {
        { text = "Krom'Grul paid for it. That's something.", next = "after_krom" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    after_krom = {
      lines = {
        { id = "ak_default", text = "He paid, and I'm glad, mon, I'm glad you did it. But the ogre being dead don't make her any less gone, and I keep waiting for it to feel like enough." },
      },
      choices = {
        { text = "It won't ever be enough. You'll carry her instead.", next = "BACK", reply = "Carry her, ya, I think you be right. Maybe that be what the spirits been trying to say to me all along.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Then go kill more ogres. It helped me.", next = "BACK", reply = "More ogres? Ha, maybe it help for a day, mon. But I don't think Sha'ni would want me to turn into a killer for her sake.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    xspirit = {
      big = true,
      lines = {
        { id = "xs_default", text = "You think so, mon? I been asking the spirits every night, but they don't answer a soldier the way they answer someone like you. If you hear her, you tell me, even if it be bad." },
        { id = "xs_done", when = { questDone = TODO_QUEST("Dreadmaul Rock") },
          text = "You already found her, mon, up on that rock, and I be grateful and I hate it at the same time. Did she seem at peace to you?" },
      },
      choices = {
        { text = "I'll tell you the truth, whatever it is.", next = "BACK", reply = "The truth, ya, whatever it be. That be all I ask, mon, and more than anyone else been willing to give me.", fx = { align = { honor = 1 } } },
        { text = "Some truths are better left unsaid, Thal'trak.", next = "BACK", reply = "Better left unsaid? Then you already know something, mon, or you think you do. Don't you keep it from me.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You be a true friend to Thal'trak, mon, and I tell Sha'ni about you when I talk to the wind at night." },
    },
    grievance = {
      { id = "dp_gv", text = "You treat me like I be nothing, mon, and I already lose enough this year. Walk on if that be how it is." },
    },
    background = { { id = "tp_ba", text = "Darkspear, mon, from the Echo Isles, and a soldier of the Horde since the Warchief bring us across the sea. Kargath be where they put me." } },
    advice = { { id = "tp_ad", text = "Say the important things before somebody leave on a mission, mon, because you don't always get to say them after." } },
    voljin = { { id = "tp_voljin", text = "Vol'jin be our chief, mon, and he bring us across the sea to the Warchief. Sha'ni say he be the wisest troll alive, and I believe her." } },
    darkspear = { { id = "tp_darkspear", text = "The Darkspear be my people, mon, and they be good people, but Sha'ni's mother and father live in the Hinterlands. We was going to live there with them, after." } },
    echo_isles = { { id = "tp_echo_isles", text = "The Echo Isles be where I grew up, mon, before the sea witch came. I'd like to take Sha'ni there someday, to see the water." } },
    thrall = { { id = "tp_thrall", text = "The Warchief give the Darkspear a home when we had none, mon, and I fight for him because of it. That be all there is to it." } },
    firegut = {
      { id = "tp_firegut", text = "The Firegut ogres took Sha'ni's platoon, mon, I know it in my bones. Some day I go up that mountain myself." },
      { id = "tp_firegut2", when = { questDone = TODO_QUEST("Krom'Grul") }, text = "The Firegut be fewer now, mon, because of you. It don't bring her back, but it be something." },
    },
    _none = { { id = "tp_none", text = "I don't know nothing about that, mon. Ask me about the road west, that be all I watch." } },
  },
}
