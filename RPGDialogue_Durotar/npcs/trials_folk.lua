-- Valley of Trials, one more voice: Canaga Earthcaller, the Darkspear who tests young shaman with the
-- Call of Earth and sends every newcomer to Hana'zua. Voice: bibles/trials_folk.md
local P = RPGDialogueAPI:Pack("rpgd.durotar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "canaga", id = TODO_NPC("Canaga Earthcaller"), name = "Canaga Earthcaller",
  bible = "bibles/trials_folk.md", role = "questgiver", tier = "quest",
  communities = { "valley_of_trials" }, temper = { "calm", "wry" }, values = { "devout", "wise" },
  notices = { "class", "race" },

  impression = {
    first = "He speaks of the earth as old soldiers speak of a comrade.",
    third = "{name} met Canaga Earthcaller, the Darkspear shaman in the Valley of Trials who sets young shaman on the path of earth.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, de earth remember your feet, young one, and it be glad to feel dem again. Come, stand with old Canaga." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You come back. De earth be grumblin' under you today, young one, and I be listenin' to it." },
    { id = "g_default", text = "Stand still a moment, young one. The earth be tellin' me how heavy you walk." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, you come back. The ground remember your feet, even if I forget your name." },
    { id = "g_call", when = { questActive = TODO_QUEST("Call of Earth") }, text = "The felstalkers be north, near the Burning Blade's cave. Two hooves, young shaman, and then we speak of your future." },
    { id = "g_away", when = { away = 14 }, text = "You be away {away}, and the valley be quieter for it. The earth notice, mon, even if the scorpids do not." },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "You carry a totem like you be afraid to drop it. Do not worry, mon, the earth catch what you drop, but it do not give it back for free." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren, so far from the plains. Your people listen to the earth the longest of any of us, so I listen to you careful." },
  },

  start = "hello",
  nodes = {
    x4_land = {
      lines = {
        { id = "x4_land_1", text = "Dey be thirsty spirits, mon, red and dry and short of temper, like de orcs who named de land. De earth here remembers a long time wit' nobody to listen, and now it got a whole Horde stampin' on it, so it be learnin' patience slow." },
      },
      choices = {
        { text = "Can a land learn patience?", next = "x4_land2" },
        { text = "It suits the orcs, then.", next = "BACK", reply = "It suits dem fine, mon, an' it be teachin' dem patience too." },
        { text = "I'll listen to it when I can. Something else.", next = "BACK" },
      },
    },
    x4_land2 = {
      lines = {
        { id = "x4_land2_1", text = "Everything learns, mon, if you give it long enough. De Southfury feeds de land on its western edge, and de spirits dere be gentler, so when de young shaman get angry, I send dem to sit by de river a while." },
      },
      choices = {
        { text = "I'll go and sit by the river.", next = "BACK", reply = "Good. Take no weapon, and stay till de water stops sounding like noise." },
        { text = "Angry spirits suit angry orcs.", next = "BACK", reply = "Ha! Dey do, mon, and dat be exactly what worries me." },
      },
    },
    x4_isles = {
      lines = {
        { id = "x4_isles_1", text = "Every time de wind blows from de east, mon. I can see de isles from de cliffs above Sen'jin, and I know Zalazane sits on dem wit' his hexed trolls, so de missin' be mixed wit' somethin' sharper." },
      },
      choices = {
        { text = "What did Zalazane do to the spirits there?", next = "x4_isles2" },
        { text = "One day the Darkspear will go home.", next = "BACK", reply = "One day, mon, an' de spirits will be glad to see us." },
        { text = "I'll leave you to your memories.", next = "BACK" },
      },
    },
    x4_isles2 = {
      lines = {
        { id = "x4_isles2_1", text = "He bent dem, mon, de way a bad shaman bends de elements to his will instead of askin'. De spirits of de isles be cryin' out, and every Darkspear shaman hears it, which is why I teach de young ones to ask first, always." },
      },
      choices = {
        { text = "Spirits forced to serve are a crime against them.", next = "BACK", reply = "Dat be de first lesson, mon, and Zalazane forgot it. Don't you forget it.", fx = { align = { light = 1 } } },
        { text = "A shaman must be strong enough to command them.", next = "BACK", reply = "Dat be what Zalazane said too, mon, before de madness took him.", fx = { align = { light = -1 } } },
        { text = "I'm Darkspear. I hear the isles too.", when = { race = "Troll" }, next = "BACK", reply = "Den we listen together, cousin, and one day we answer dem.", fx = { affinity = 1 } },
      },
    },
    w2read = {
      lines = {
        { id = "w2rd_shaman", when = { class = "SHAMAN" }, text = "Dat you walk like one who listens, young shaman, but you lean forward too much, always in a hurry to hear de next thing. Stand back on your heels a little, an' de earth will come to you." },
        { id = "w2rd_default", text = "Dat you walk heavy on de left foot, mon, like somebody who expects to be hit from dat side. De earth don't judge it, but it notices, an' dis old troll notices too." },
      },
      choices = {
        { text = "What else does it notice?", next = "w2read2" },
        { text = "That sounds like guesswork.", next = "BACK", reply = "Guess, den, mon, but you still walk heavy on dat left foot." },
        { text = "I have another question for you, Canaga.", next = "BACK" },
      },
    },
    w2read2 = {
      lines = { { id = "w2rd2_default", text = "Dat you came back to dis valley when you didn't have to, which most young ones never do. De earth likes dose who return, mon. It be de one thing it can't do for itself." } },
      choices = { { text = "Then I'll keep coming back.", next = "BACK" }, { text = "Let me take this in another direction.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I be Canaga Earthcaller, and I listen to the ground of this valley for the young ones who need it. Earth be the foundation of all things, mon: your strength, your stamina and your patience." },
        { id = "h_hanazua", when = { questBefore = TODO_QUEST("Hana'zua") },
          text = "Before anything else, go and see Hana'zua, the wounded one by the scorpid nest. He tell you a story the young ones need to hear, and he need somebody to hear it." },
        { id = "h_call_done", when = { questDone = TODO_QUEST("Call of Earth") },
          text = "You took the sapta and the earth answered you, mon. Never forget the secrets it share with you, because earth be fickle like the rest, though slower to show it." },
        { id = "h_shaman", when = { class = "SHAMAN" },
          text = "A young shaman, standin' on my rock. You grow strong and your spirit endure like the earth, so maybe it be time you stand before the earth itself." },
        { id = "h_warrior", when = { class = "WARRIOR" },
          text = "You plant your feet like a stubborn tree, warrior. The earth like that, mon, even if your sergeant tell you to move." },
      },
      again = {
        { id = "h_again", text = "De ground be in no hurry, mon, and neither be I." },
        { id = "h_again2", text = "Talk all you like. De rocks be listenin' too." },
      },
      choices = {
        { text = "Who is Hana'zua?", next = "hanazua" },
        { text = "What does it mean, to call earth?", next = "earth" },
        { text = "Felstalker hooves? Is there something special about them?", next = "felstalkers", when = { class = "SHAMAN" } },
        { text = "What's a sapta?", next = "sapta", when = { class = "SHAMAN" } },
        { text = "How do the trolls fare among orcs here?", next = "trolls" },
        { text = "What does the earth tell you about me?", next = "w2read" },
        { text = "What do the spirits of Durotar say about this land?", next = "x4_land" },
        { text = "Do you miss the Echo Isles, Canaga?", next = "x4_isles" },
        { text = "Farewell, Canaga.", next = "END" },
      },
    },

    hanazua = {
      lines = { { id = "hz_default", text = "A young Darkspear hunter who rush the big scorpid Sarkoth and lose, mon, though he will not tell it that way. He lie wounded on his mat near the scorpid nests, and his story be a warnin' about pride that every young one need to hear." } },
      choices = {
        { text = "Is anything in the valley worse than scorpids?", next = "hz_blade", fx = { learn = { "burning_blade" } } },
        { text = "I'll go and see him.", next = "BACK" },
      },
    },
    hz_blade = {
      lines = { { id = "hzb_default", text = "The Burning Blade, mon, a cult of orcs who miss the old demon power, hidin' in the cave north of here where the felstalkers roam. The demons be gone from the world, they say, but the hunger for them stick around like smoke in a hut." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    earth = {
      big = true,
      lines = { { id = "ea_default", text = "Earth protect you, but only if shown the proper respect, mon. A shaman who call it to crush his enemies and never thank it soon find the ground very soft under his feet." } },
      choices = {
        { text = "Respect first. The elements are not tools.", next = "ea_more", fx = { align = { light = 1 } } },
        { text = "The elements serve the strong. That's how it works.", next = "ea_more", reply = "The earth be stronger than any of us, mon, and it remember who thank it.", fx = { align = { light = -1 } } },
        { text = "How do you thank the earth?", next = "ea_more" },
      },
    },
    ea_more = {
      lines = { { id = "eam_default", text = "You stop, mon, and you notice it, and most folk walk right past. Thrall come back to the old ways because the warlocks forget that, and the whole orc race pay for their forgetting." } },
      choices = {
        { text = "The Warchief is a shaman too.", next = "ea_thrall" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ea_thrall = {
      lines = { { id = "eat_default", text = "He be, and a good one, mon. Like Thrall be to the Horde, a shaman be to the village: the one people look to for wisdom and protection, so you better have some of both." } },
      choices = {
        { text = "I'll try to have both.", next = "BACK", fx = { affinity = 1, trait = { pious = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    felstalkers = {
      lines = { { id = "fe_default", text = "Hooves be a promise, mon. The felstalkers be demon-touched beasts that walk on our earth without its blessing, and takin' their hooves be your way of tellin' the ground you will stand against what poison it." } },
      choices = {
        { text = "Two hooves, then. I'll bring them back.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    sapta = {
      lines = { { id = "sa_default", text = "A little bundle of herbs and earth, mon, made by me and given in good faith. When you take it, you see things only shaman see, and you never quite look at the ground the same way again." } },
      choices = {
        { text = "What if I lose it?", next = "sa_lose" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    sa_lose = {
      lines = { { id = "sal_default", text = "Then come back and Canaga make you another, mon, and give it in good faith again. But me tinkin' you should be more careful in the future, because the earth be patient with fools only once or twice." } },
      choices = { { text = "I'll be careful.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },

    trolls = {
      lines = { { id = "tr_default", text = "Well enough, mon. The orcs save us from the sea witch and the human sailors when we be dyin' on the isles, and Vol'jin swear the Darkspear to Thrall for it. Some orcs still laugh at our tusks, but they laugh less after they see us fight." } },
      choices = {
        { text = "The Horde is stronger with the Darkspear in it.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The earth of this valley talks to me, mon, and so do the young ones who walk on it." } },
    background = { { id = "tp_bg", text = "I be Darkspear, from the isles, and a shaman since before the boats come. The earth do not care where I be born." } },
    advice = { { id = "tp_ad", text = "Stand with your feet apart, mon. The earth like a body it can hold onto." } },
    burning_blade = { { id = "tp_bb", text = "The Burning Blade be orcs who miss the demons, mon, and the earth do not like how they walk." } },
    _none = { { id = "tp_none", text = "The ground say nothin' about that, mon, so I say nothin' too." } },
  },
}
