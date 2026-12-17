-- Bolder'ok: the ogres who turned on the Twilight's Hammer's prophets and joined the Horde.
-- Voice: bibles/riverglades.md ("Horde side (1.10.0)")
local P = RPGDialogueAPI:Pack("rpgd.riverglades")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "rg_clugfist", id = TODO_NPC("Clugfist"), name = "Clugfist",
  bible = "bibles/riverglades.md", role = "questgiver", tier = "quest",
  communities = { "bolderok" }, temper = { "gruff", "proud" }, values = { "loyal", "brave" },
  notices = { "race", "class" },

  impression = {
    first = "He hates the Twilight's Hammer with his whole enormous heart.",
    third = "{name} met Clugfist at Bolder'ok, an ogre whose clan broke with the Twilight's Hammer and now stands with the Horde.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Little friend comes back to Bolder'ok! Everybody move, and let friend sit by the fire with Clugfist." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Little one comes back. Clugfist listens, but Clugfist is not sure he likes you yet." },
    { id = "g_default", text = "Little one comes to Bolder'ok. Speak, and Clugfist listens." },
    { id = "g_friend", when = { questDone = TODO_QUEST("Jom-Jom's Escape") }, text = "Little one is back! Little one is friend, so Bolder'ok is happy." },
    { id = "g_hero", when = { townStanding = { town = "bolderok", min = 55 } }, text = "Bolder'ok knows this little one. Everybody move, and let friend sit by the fire." },
  },

  notice = {
    { id = "n_ogre_size", cat = "race", when = { race = "Tauren" },
      text = "Big little one! You are almost as big as an ogre, so Clugfist will not have to bend down so far to talk." },
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "Shaman, like orc shamans. Clugfist likes orc shamans, because they talk to fire and fire does not ask for blood." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Clugfist is of Bolder'ok. Bolder'ok was Twilight once, but not now, and now Bolder'ok is Horde. Only young Jom-jom is missing, and Clugfist is worried.", when = { ["not"] = { questDone = TODO_QUEST("Jom-Jom's Escape") } } },
        { id = "h_jomjom", tags = { "news" }, key = true, when = { questRecent = { TODO_QUEST("Jom-Jom's Escape"), days = 3 } },
          text = "Jom-jom saved by a little one, and Clugfist did not think little ones could carry so much ogre home. Little one is friend now." },
        { id = "h_after", when = { questDone = TODO_QUEST("Jom-Jom's Escape") }, text = "Clugfist is of Bolder'ok. Bolder'ok was Twilight once, but now Bolder'ok is Horde, and young Jom-jom is home safe because of little one." },
        { id = "h_orc", when = { race = "Orc" },
          text = "Orc! Orcs are good to Bolder'ok. Orcs give us a place to stand when the Twilight throw us out." },
        { id = "h_troll", when = { race = "Troll" },
          text = "A troll, with the funny tusks. Clugfist met a troll once who threw a spear at a cultist so far it went over the hill." },
        { id = "h_forsaken", when = { race = "Scourge" },
          text = "You smell like dead, little one. The Twilight talk about dead things a lot, so you stand there where Clugfist can see you." },
        { id = "h_warcl", when = { class = "WARRIOR" }, text = "Little one has big axe. Good! Ogres like little ones who hit hard." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "You do shadow magic, like the Twilight do. Clugfist does not like it, but Horde says you are friend, so Clugfist keeps fists down." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "You make fire from hands? The two-head ogre magi make fire like that, and Clugfist does not trust it, but you can try to be good." },
      },
      again = {
        { id = "h_again", text = "Little one has more words? Clugfist is listening." },
        { id = "h_again2", text = "Say more." },
      },
      choices = {
        { text = "Is it true Bolder'ok walked away from the Twilight's Hammer?", next = "left" },
        { text = "An ogre clan joining the Horde is a strange thing.", next = "horde" },
        { text = "Who is Jom-jom?", next = "jomjom" },
        { text = "Where do the Twilight ogres live now?", next = "kroldok" },
        { text = "Jom-jom seems none the worse for his adventure.", next = "jomjom_after", when = { questDone = TODO_QUEST("Jom-Jom's Escape") } },
        { text = "Do you trust shadow magic now?", next = "xlock", when = { class = { "WARLOCK", "PRIEST" } } },
        { text = "Farewell, Clugfist.", next = "END" },
      },
    },
    left = {
      big = true,
      lines = {
        { id = "le_default", text = "The prophets say the world will end, and they say ogres must bleed on the stones to make it end faster. Bolder'ok said no, and the Twilight threw Bolder'ok out for saying it." },
      },
      choices = {
        { text = "The prophets lied to you?", next = "left_lies" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    left_lies = {
      big = true,
      lines = {
        { id = "ll_default", text = "Prophets promise ogres power, and then ogres go up on the altar and never come down. Clugfist counted, and the prophets never go up on the altar, so Clugfist knows they lie." },
      },
      choices = {
        { text = "You were right to break with them.", next = "BACK", reply = "Clugfist thinks so too, and Clugfist is still alive, which is how Clugfist knows.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "A clan that betrays its masters may betray again.", next = "BACK", reply = "Clugfist does not betray friends, only liars. You are not a liar, so you are safe, probably.", fx = { align = { order = 1 }, affinity = -1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    horde = {
      lines = {
        { id = "ho_default", text = "Horde fights Twilight, Bolder'ok fights Twilight, so Horde and Bolder'ok are friends. The orcs at Rog'mar give us meat and axes, and we give them ogres, which is a good trade." },
      },
      choices = {
        { text = "And the humans in these glades?", next = "horde_humans" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    horde_humans = {
      lines = {
        { id = "hh_default", text = "Humans on horses do not like ogres, and Clugfist does not blame them, because the Twilight ogres burned their towns. Bolder'ok stays on this side of the river, and they stay on that side, and nobody gets hit." },
      },
      choices = {
        { text = "Do you trust the orcs, Clugfist?", next = "ho_trust" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    -- Opinion pass: Clugfist asks the player whether the Horde will keep faith with Bolder'ok.
    ho_trust = {
      big = true,
      lines = { { id = "ht_default", text = "Clugfist trusts axes, and orcs give axes. But you walk with the Horde, so tell Clugfist true: are orcs real friends, or only friends while the Twilight lives?" } },
      choices = {
        { text = "Real friends. The Horde keeps its word.", next = "ho_trust_yes", fx = { opinion = { horde = "loyal" }, align = { honor = 1 }, affinity = 1 } },
        { text = "Only while it suits them. Watch your back.", next = "ho_trust_no", fx = { opinion = { horde = "distrust" }, align = { honor = -1 } } },
        { text = "Leaving the Hammer took more courage than any war.", next = "ho_trust_brave", fx = { opinion = { rg_bolderok = "respect" }, affinity = 1 } },
        { text = "Clugfist should ask the orcs, not me.", next = "BACK" },
      },
    },
    ho_trust_yes = {
      lines = { { id = "hty_default", text = "Good! Clugfist thinks so too, but Clugfist likes hearing it from someone small and clever. Clugfist will tell the others." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    ho_trust_no = {
      lines = { { id = "htn_default", text = "Hrm. Clugfist watches his back already, because the Twilight taught Clugfist that. But Clugfist will watch it harder now, and Clugfist will remember who said it." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    ho_trust_brave = {
      lines = { { id = "htb_default", text = "Nobody says that to Clugfist before. The prophets called us cowards when we left, and Clugfist almost believed them. Clugfist does not believe them now." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    jomjom = {
      lines = {
        { id = "jj_default", text = "Jom-jom is young and big and not very clever, and he wanders. He went looking for a friend, and he did not come back." },
        { id = "jj_done", when = { questDone = TODO_QUEST("Jom-Jom's Escape") },
          text = "Jom-jom is young and big and not very clever, and he wanders. Little one brought him home, so now he wanders only where Clugfist can see." },
      },
      choices = {
        { text = "What friend was he looking for?", next = "jomjom_friend" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    jomjom_friend = {
      lines = {
        { id = "jf_default", text = "Jom-jom does not say who, and Clugfist does not ask. When an ogre of Bolder'ok goes away, the Twilight usually have him, and it is better not to think about where." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    jomjom_after = {
      lines = {
        { id = "ja_default", text = "Jom-jom eats and sleeps and tells the story of the little one who saved him, and it gets bigger each time. Soon little one will be bigger than Clugfist in the story." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 1, standing = { bolderok = 1 } } } },
    },
    kroldok = {
      big = true,
      lines = {
        { id = "kd_default", text = "Krol'dok is where the Twilight ogres live, with Mugg as their big boss. Clugfist knows the caves, and Clugfist knows Mugg, and Mugg is very strong and very stupid, which is the worst kind.",
          fx = { learn = { "krol_dok" } } },
        { id = "kd_done", when = { questDone = TODO_QUEST("Eye of Mugg") },
          text = "Mugg is dead! Little ones killed him, and Bolder'ok sang about it all night. The Twilight ogres in Krol'dok will fight each other now to be the new boss." },
      },
      choices = {
        { text = "The ogres in Krol'dok were your kin once.", next = "kd_kin" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    kd_kin = {
      big = true,
      lines = {
        { id = "kk_default", text = "Some were, and some still are, but they chose the prophets and Bolder'ok chose to live. If they come out of the caves and put down their clubs, Clugfist will let them sit by the fire, but they never come out." },
      },
      choices = {
        { text = "Then they've made their choice. Show no mercy.", next = "BACK", reply = "Clugfist knows, and Clugfist will not cry where the others can see. Bolder'ok will do what it must.", fx = { align = { light = -1 } } },
        { text = "Keep the fire lit for them anyway.", next = "BACK", reply = "Clugfist will keep it lit, a small one, at the edge of camp. Do not tell the others.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      lines = {
        { id = "xl_default", text = "No. Clugfist saw what shadow did to ogres who listened too long to the prophets. But the Horde says you are friend, so Clugfist watches your hands and says nothing more." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Clugfist was born in the mound, served the Twilight for many winters, and left. That is all, and it is enough." } },
    advice = { { id = "tp_ad", text = "If the Twilight say they want to help you, run away. Clugfist did not run fast enough the first time." } },
    twilights_hammer = { { id = "tp_th", text = "Liars with robes and altars. They tell ogres the sky will fall, and they make ogres bleed to help it fall faster." } },
    krol_dok = { { id = "tp_kd", text = "Caves in the mountains, full of Twilight ogres and their slaves. Clugfist does not go there any more." } },
    second_war = { { id = "tp_second_war", text = "Clugfist's grandfather marched with the orcs in the big war and came home with one arm and many stories. Clugfist liked the stories, and did not like the arm." } },
    blackrock = { { id = "tp_blackrock", text = "The Blackrock orcs used ogres like hammers in the old wars and threw them away when they broke. Clugfist does not miss the Blackrock, and the Blackrock do not miss Clugfist." } },
    thrall = { { id = "tp_thrall", text = "Little ones say the new orc chief does not make slaves of ogres. Clugfist has not met him, but Clugfist likes what little ones say about him." } },
    dark_iron = { { id = "tp_dark_iron", text = "The Dark Iron dwarves live in the burning mountain to the west, and they have fire in their eyes and no friends. Clugfist stays away, and so should little one." } },
    _none = { { id = "tp_none", text = "Clugfist does not know that, so little one should ask an orc. Orcs know many things." } },
  },
}

P:NPC {
  key = "rg_jomjom", id = TODO_NPC("Jom-jom"), name = "Jom-jom",
  bible = "bibles/riverglades.md", role = "questgiver", tier = "quest",
  communities = { "bolderok" }, temper = { "anxious" }, values = { "loyal", "kind" },
  notices = { "race" },

  impression = {
    first = "Enormous and frightened, he wants very much to go home.",
    third = "{name} met Jom-jom, a young ogre of Bolder'ok who wandered off to find a friend and needed help getting home.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Little one is back! Jom-jom is so happy, and Jom-jom told everybody about you again." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Jom-jom sees you again. Jom-jom is not sure, so Jom-jom will stand behind Clugfist." },
    { id = "g_default", text = "Jom-jom wants to go home now.", when = { ["not"] = { questDone = TODO_QUEST("Jom-Jom's Escape") } } },
    { id = "g_home", when = { questDone = TODO_QUEST("Jom-Jom's Escape") }, text = "Little one! Jom-jom is home, and Jom-jom told everybody about you." },
  },

  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "You have horns! Jom-jom knew an ogre with one horn, but you have two, and they are the same size." },
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Little one has a beast friend. Jom-jom will not step on {pet}, Jom-jom promises." },
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "An orc! Orcs are Bolder'ok's friends, so you take Jom-jom home, yes?" },
  },

  start = "hello",
  nodes = {
    clugfist = {
      lines = {
        { id = "cl_default", text = "Clugfist looks after everybody, and shouts at everybody, and it is the same thing. Clugfist said the prophets never climb on their own stones, and then Bolder'ok left, and Jom-jom went too." },
      },
      choices = {
        { text = "He sounds like a wise ogre.", next = "clugfist_wise" },
        { text = "Will he be angry with you?", next = "clugfist_angry" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    clugfist_wise = {
      lines = {
        { id = "cw_default", text = "Clugfist is the smartest ogre Jom-jom knows! He can count past his fingers, and he knew the Twilight were lying before anybody. Jom-jom should have listened about not going alone." },
      },
      choices = {
        { text = "You'll listen next time.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    clugfist_angry = {
      lines = {
        { id = "ca_default", text = "Very angry, and very loud, and then he will give Jom-jom meat. That is how Clugfist is angry at ogres he likes. Jom-jom would rather have that than the quiet out here." },
        { id = "ca_done", when = { questDone = TODO_QUEST("Jom-Jom's Escape") }, text = "He was very angry, and very loud, and then he gave Jom-jom meat. That is how Clugfist is angry at ogres he likes, and Jom-jom did not mind the shouting at all." },
      },
      choices = {
        { text = "That's a good kind of angry.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xorc = {
      lines = {
        { id = "xo_default", text = "Yes! Orcs like you come over the river with axes and meat, and Bolder'ok ogres go and fight for the orcs. Jom-jom is not picked to fight yet, but Jom-jom carries the axes, and that is important too." },
      },
      choices = {
        { text = "Every warband needs someone to carry the axes.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xshaman = {
      lines = {
        { id = "xs_default", text = "Little one talks to spirits? The robe men said the spirits wanted ogres on the stones, and Jom-jom believed it for a long time. Jom-jom is glad it was a lie, but Jom-jom is sad for the ones who went up." },
      },
      choices = {
        { text = "It was a lie, Jom-jom. You were right to leave.", next = "BACK", fx = { affinity = 2 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwar = {
      lines = {
        { id = "xw_default", text = "Jom-jom is big, but the Twilight have many, and one big ogre against many is one dead ogre. Clugfist says running is not shame when you run home. Little one fights like many, so now Jom-jom is not hiding." },
      },
      choices = {
        { text = "Then stay behind me, and we'll walk out.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Jom-jom came looking for his friend, and his friend was not there, and now Jom-jom just wants to go home to Bolder'ok.", when = { ["not"] = { questDone = TODO_QUEST("Jom-Jom's Escape") } } },
        { id = "h_escape", when = { questActive = TODO_QUEST("Jom-Jom's Escape") },
          text = "You walk in front, little one, and Jom-jom walks behind. If the Twilight come, you hit them, and Jom-jom hits them too." },
        { id = "h_home", tags = { "news" }, key = true, when = { questDone = TODO_QUEST("Jom-Jom's Escape") },
          text = "Jom-jom is home, and Clugfist was very angry and then very happy. Jom-jom will not go wandering again, or not soon." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "You are big for a little one! Jom-jom feels safer with you walking in front." },
        { id = "h_forsaken", when = { race = "Scourge" },
          text = "You look like the bones the Twilight leave behind. You are not going to put Jom-jom on a stone, are you?" },
      },
      again = {
        { id = "h_again", text = "Little one has more questions? Jom-jom will try to answer." },
        { id = "h_again2", text = "Jom-jom is listening. Jom-jom is also watching for robe men." },
        { id = "h_again3", text = "Quiet, little one, if you got more to ask." },
      },
      choices = {
        { text = "Who was your friend?", next = "friend" },
        { text = "You went alone?", next = "alone" },
        { text = "Bolder'ok must be a fine place for an ogre.", next = "home" },
        { text = "You must miss the Twilight's Hammer a little.", next = "twilight" },
        { text = "I'll get you home, Jom-jom.", next = "END", when = { questBefore = TODO_QUEST("Jom-Jom's Escape") } },
        { text = "Clugfist looks after you, it seems.", next = "clugfist" },
        { text = "The orcs bring axes to Bolder'ok?", next = "xorc", when = { race = "Orc" } },
        { text = "The spirits don't want anyone on those stones, Jom-jom.", next = "xshaman", when = { class = { "SHAMAN", "PRIEST", "DRUID" } } },
        { text = "A warrior your size shouldn't have to hide.", next = "xwar", when = { class = "WARRIOR" } },
        { text = "Stay close.", next = "END", when = { ["not"] = { questDone = TODO_QUEST("Jom-Jom's Escape") } } },
        { text = "Take care, Jom-jom.", next = "END", when = { questDone = TODO_QUEST("Jom-Jom's Escape") } },
      },
    },
    friend = {
      lines = {
        { id = "fr_default", text = "Jom-jom's friend stayed with the Twilight when Bolder'ok left, because he liked their shiny robes. Jom-jom will not say his name, because saying it makes Jom-jom sad, and he was not there anyway." },
      },
      choices = {
        { text = "Where do you think he went?", next = "friend_where" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    friend_where = {
      big = true,
      lines = {
        { id = "fw_default", text = "Clugfist says not to think about it, so Jom-jom tries not to, but Jom-jom thinks about it anyway, mostly at night." },
      },
      choices = {
        { text = "Maybe he's alive. Don't give up on him.", next = "BACK", reply = "Jom-jom will try. Jom-jom likes thinking he is alive better than the other thing.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "He chose the Hammer. Let him go.", next = "BACK", reply = "Jom-jom knows he chose, but Jom-jom still saves him a bone at supper. Maybe Jom-jom will stop soon.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    alone = {
      lines = {
        { id = "al_default", text = "Jom-jom is big! Jom-jom thought it would be easy. And Clugfist would say no, very loudly, so Jom-jom did not ask." },
      },
      choices = {
        { text = "That can't have been easy.", next = "alone_easy" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    alone_easy = {
      lines = {
        { id = "ae_default", text = "No. The Twilight have ogres bigger than Jom-jom, and they have robe men who make the ground burn. Jom-jom ran, and hid, and waited for a little one to come." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    home = {
      lines = {
        { id = "ho_default", text = "Bolder'ok has a big fire and lots of meat and nobody making speeches about the sky falling. The orcs come sometimes and bring axes, and Clugfist lets Jom-jom carry them." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    twilight = {
      lines = {
        { id = "tw_default", text = "No! The Twilight made ogres stand in the cold for chanting, and the prophets took ogres up on the stones, and the ogres did not come back down. Jom-jom likes Bolder'ok better." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "twilights_hammer" } } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Jom-jom is from the mound, and then from Bolder'ok. Jom-jom is not very old, Clugfist says, and not very clever either." } },
    twilights_hammer = { { id = "tp_twilights_hammer", text = "Jom-jom went to the robe men because they said they were friends, and they were not friends. Jom-jom does not want to talk about it, please." } },
    second_war = { { id = "tp_second_war", text = "Clugfist tells stories about the big war, with orcs and dragons and fire. Jom-jom likes the stories, but Jom-jom would not like to be in one." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "Jom-jom heard about a fair with lights and music and little ones who juggle fire. Jom-jom would like to see it, if they let ogres in." } },
    _none = { { id = "tp_none", text = "Jom-jom does not know. Ask Clugfist; Clugfist knows everything." } },
  },
}
