-- Caretaker Alen, who keeps the corpse pit and a general store at Light's Hope. Voice: bibles/alen.md
-- Underpaid, overworked, half-drunk, and a good deal kinder than he'd ever admit.
local P = RPGDialogueAPI:Pack("rpgd.easternplaguelands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "alen", id = TODO_NPC("Caretaker Alen"), name = "Caretaker Alen",
  bible = "bibles/alen.md", role = "vendor", tier = "quest",
  communities = { "light_hope" }, temper = { "gruff" }, values = { "practical", "kind" },
  notices = { "drink", "kit" },
  impression = {
    first = "Under the grumbling, he worries about the souls left wandering Stratholme.",
    third = "{name} met Caretaker Alen, who keeps the corpse pit and sells supplies at Light's Hope Chapel.",
  },

  greetings = {
    { id = "dp_rep_ad_r", when = { rep = { faction = "Argent Dawn", min = "Revered" } }, text = "The Dawn speaks well of you. I'll grant you've earned a good word from me too, and I don't give many." },
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "You. Good. Come in, and mind the pit; I'll not have a friend fall in it." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. State your business, and stay clear of the corpses, and of me." },
    { id = "g_hu", when = { race = "Human" }, priority = 5,
      text = "Oh, wonderful, another human. Most of my customers in the pit are human too, but they're a lot quieter than you're about to be." },
    { id = "g_pit", text = "They hand the corpses to me, and I toss them in the pit. Want something, or are you volunteering?" },
    { id = "g_back", when = { metBefore = true }, text = "Oh, it's you. Good, you're not a corpse, because I'm full up today." },
    { id = "g_zaeldarr", when = { questActive = TODO_QUEST("Zaeldarr the Outcast") }, text = "The Undercroft, to the west. Big dead troll, lots of stolen bodies, can't miss him." },
    { id = "g_egan", when = { questActive = TODO_QUEST("The Restless Souls") }, text = "Found Egan yet? He walks around near Stratholme poking at ghosts with his contraptions. Look for the dwarf talking to nobody." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, and do you know how many bodies I've shoveled since? No, and neither do I, I stopped counting at the first hundred." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You look tougher than last time. Good; tough ones take longer to end up in my pit." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Heard you got somebody's back up round the chapel. Can't blame you, I do it every day, but I don't get paid enough to watch you do it." },
  },

  notice = {
    { id = "n_drunk", cat = "drink", when = { drunk = { min = 1 } },
      text = "You've been at the bottle too, eh? Can't say I blame you, considering the view. Just don't fall in the pit, I'm not fishing you out." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Look at the state of you. Another week like that and you'll be in my pit, and I'll have to toss you in personally." },
  },

  start = "hello",
  nodes = {
    dd_deaths = {
      lines = {
        { id = "dd_deaths_1",
          text = "Course I have, and don't look so offended. The spirit healer's been sending you back so often she's started to look tired, and I'd rather know ahead of time whether to dig a bit deeper." },
        { id = "dd_deaths_2",
          text = "Nobody pays me extra for the heavy ones, mind you. So if you're going to die out there, try to do it close to the chapel, and do it light." },
      },
      choices = {
        { text = "I'll keep dying until the job's done. Dig deep.", next = "BACK", fx = { align = { order = -1 } } },
        { text = "Cross me off your list. I'll be more careful.", next = "BACK", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else, Alen.", next = "BACK" },
      },
    },
    hu_alen = {
      lines = {
        { id = "hual_default", key = true,
          text = "I'm human, and so were they, and I keep finding things in there. A wedding ring. A tin soldier. A Stratholme baker's mark on a belt buckle. I can't burn those, so I put them in a box under the cart." },
      },
      choices = {
        { text = "What do you mean to do with the box?", next = "hu_alen_2" },
        { text = "You're softer than you let on, Alen.", next = "hu_alen_2" },
      },
    },
    hu_alen_2 = {
      big = true,
      lines = {
        { id = "hual2_default",
          text = "Don't tell anyone, I've a reputation to keep. I suppose I'll give it all back one day, if anyone's left in Lordaeron to give it to, and if not, I'll bury it proper, with a stone and a name on it, which is more than the plague gave them." },
      },
      choices = {
        { text = "They deserve a name and a stone, not a pit.", next = "BACK",
          reply = "I keep telling the paladins so, and they keep handing me a shovel. Thanks for agreeing with me, anyway; it doesn't happen often.",
          fx = { align = { light = 1 }, opinion = { undeath = "mourn" } } },
        { text = "Dead is dead. Burn it all and move on.", next = "BACK",
          reply = "You've never had to do the burning, I'd wager. You're probably right, mind, and I'm still keeping the box.",
          fx = { align = { light = -1 }, opinion = { undeath = "burn" } } },
        { text = "I have another question for you, Alen.", next = "BACK" },
      },
    },
    hu_alen_x = {
      lines = {
        { id = "hualx_default", key = true,
          text = "We do, and we're right to. A human gets sixty years if he's lucky, so a name on a stone is the only bit of him that lasts; take that away, as the plague did, and it's like he was never here at all." },
      },
      choices = {
        { text = "I hadn't thought of it that way.", next = "BACK", fx = { affinity = 1 },
          reply = "Nobody does, until they're the one with the shovel. Now, are you buying anything, or just making me sentimental?" },
        { text = "Let me ask you about something else, Alen.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_hu", when = { race = "Human" },
          text = "Every one of those down in the pit was somebody's somebody, and most of them were human, because that's who lived here. Somebody's got to keep count, and the Dawn doesn't pay me enough to forget." },
        { id = "h_dd_deaths", when = { deaths = { min = 10 } },
          text = "Ha, and still upright! I keep a list of folk I reckon I'll be tossing in the pit before the month's out, and your name's been on it more than once." },
        { id = "h_default", key = true, text = "Alen, caretaker, which is a fancy word for the fellow with the shovel. I keep the pit, I sell the bandages, and I don't get paid near enough for either." },
        { id = "h_zaeldarr_before", when = { questBefore = TODO_QUEST("Zaeldarr the Outcast") },
          text = "As if the Plaguelands weren't trouble enough, now I've got grave robbers, and they're dead trolls, of all things, who sneak in at night and cart the bodies off out of my pit. Their chief is a big rotten brute called Zaeldarr, and he hides out in the Undercroft to the west." },
        { id = "h_zaeldarr_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Zaeldarr the Outcast"), days = 3 } },
          text = "Zaeldarr's done for? Ha! Now my corpses stay where I toss them, which is all I've ever asked of a corpse." },
        { id = "h_souls_before", when = { questDone = TODO_QUEST("Zaeldarr the Outcast"), questBefore = TODO_QUEST("The Restless Souls") },
          text = "There's something else that bothers me, and it's not thieves. Folk in Stratholme threw themselves in the fires rather than be turned, and now they walk the streets as ghosts, and somebody ought to help them." },
        { id = "h_souls_done", tags = { "news" }, when = { questDone = TODO_QUEST("The Restless Souls") },
          text = "Egan says you freed a good few of those poor souls in Stratholme. Don't make a fuss about it, but I had a drink for each of them, and that's a lot of drinks." },
        { id = "h_paladin", when = { class = "PALADIN" },
          text = "Another of you shining lot, is it? Ashbringer this, Ashbringer that, all you lot ever talk about. Never heard of it, myself, and stop asking." },
      },
      again = {
        { id = "h_again", text = "The pit isn't going to fill itself. Well, actually, out here it does, which is the whole trouble." },
        { id = "h_again2", text = "I've got a minute before the next cart comes." },
      },
      choices = {
        { text = "You've got a list with my name on it?", next = "dd_deaths", when = { deaths = { min = 10 } } },
        { text = "Tell me about the pit.", next = "pit" },
        { text = "Who's Egan?", next = "egan", when = { any = { { questActive = TODO_QUEST("The Restless Souls") }, { questDone = TODO_QUEST("The Restless Souls") } } } },
        { text = "You clearly hate this job. Yet here you are.", next = "job" },
        { text = "You don't seem to hate the Scourge's victims.", next = "souls", when = { questDone = TODO_QUEST("Zaeldarr the Outcast") } },
        { text = "Can I bless the pit before you fill it again?", next = "bless", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "Show me what you're selling.", next = "BUSINESS" },
        { text = "The pit troubles you, doesn't it, Alen?", next = "hu_alen", when = { race = "Human" } },
        { text = "Humans make a great fuss about burial, don't they?", next = "hu_alen_x", when = { race = { "Dwarf", "Gnome", "NightElf" } } },
        { text = "I'll let you get back to it.", next = "END" },
      },
    },

    pit = {
      lines = { { id = "pi_default", text = "Everything the Dawn kills that used to be a person goes in there, so it can't get up again. We burn it when the wind's right, and when it's not, well, you've smelled it." } },
      choices = {
        { text = "You must wonder who they were.", next = "pit_who" },
        { text = "I had something else on my mind, Alen.", next = "BACK" },
      },
    },
    pit_who = {
      lines = { { id = "pw_default", text = "Every day, and I wish I didn't. Farmers, mostly, and soldiers, and once a little girl's shoe, which I kept, because I couldn't throw it in." } },
      choices = {
        { text = "You care more than you let on.", next = "pit_care" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    pit_care = {
      big = true,
      lines = { { id = "pc_default", text = "Don't spread that around, it'll ruin my reputation. Somebody's got to toss them in, and it ought to be someone who minds." } },
      choices = {
        { text = "Then the dead are in good hands. Thank you.", next = "BACK", reply = "Shh, I said not to spread it. But thank you, all the same.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "They're just bodies, Alen. Stop thinking about it.", next = "BACK", reply = "I try, believe me, and it never works. I keep a list of the ones I recognise, and it's getting long.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    egan = {
      lines = { { id = "eg_default", text = "A dwarf with a head full of gears and a heart full of hate for the Scourge, which is the right way round, if you ask me. He's been working on a way to set the souls of the dead loose from what's holding them, and he's closer than anybody else." } },
      choices = {
        { text = "Where do I find him?", next = "egan_where" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    egan_where = {
      lines = { { id = "ew_default", text = "He walks the eastern Plaguelands near Stratholme, testing his contraptions on anything that glows. If you hear swearing in Dwarven coming out of a ruin, that's him." } },
      choices = {
        { text = "I'll find him.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    job = {
      lines = { { id = "jo_default", text = "Three reasons: nobody else would do it, the Dawn feeds me, and the pit never asks how my day went. Also I lost a bet, but that's a longer story and it doesn't make me look good." } },
      choices = {
        { text = "Tell me the bet.", next = "job_bet" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    job_bet = {
      lines = { { id = "jb_default", text = "No. Some things a man takes to his grave, and seeing as I work next to one, I'll be keeping it close." } },
      choices = {
        { text = "Then I'll leave the graves to you.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    souls = {
      lines = { { id = "so_default", text = "Hate them? No. The ones in Stratholme chose the fire over the Scourge, and they're still stuck walking the streets for their trouble, and that's not right by anyone's reckoning." } },
      choices = {
        { text = "Then let's set them free.", next = "BUSINESS", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    bless = {
      lines = { { id = "bl_default", text = "If it makes you feel better, go on, and say one for me while you're at it. Not that I think the Light listens much out here, but it can't hurt, and the smell won't get any worse." } },
      choices = {
        { text = "Light keep them, and you, Alen.", next = "BACK", fx = { affinity = 2, trait = { pious = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You do honest work out here, and I respect that. Not many do, in this cursed land." },
    },
    grievance = {
      { id = "dp_gv", text = "You've given me cause to dislike you, and out here I don't have the patience to hide it." },
    },
    background = { { id = "tp_bg", text = "Never you mind what I was. Now I'm the fellow with the shovel, and that's enough of a story for anybody." } },
    advice = { { id = "tp_ad", text = "Don't stand downwind of the pit, and don't ask for a raise. Trust me on both." } },
    argent_dawn = { { id = "tp_argent", text = "Good folk, mostly. Terrible pay, though, and the dead don't tip." } },
    scourge = { { id = "tp_scourge", text = "The Scourge sends me more work than any honest man could keep up with, and the Dawn pays me the same whether I toss in ten or a hundred. I don't complain, except to anyone who'll listen." } },
    stratholme = { { id = "tp_stratholme", text = "There are souls still wandering Stratholme that never got a proper burial, and it keeps me up some nights. Somebody ought to see to them, and it won't be me, because I'm not that brave." } },
    kelthuzad = { { id = "tp_kelthuzad", text = "That's his necropolis up in the sky to the east, and I've learned not to look at it too long. It gives me a crick in the neck and a chill in the heart." } },
    holy_light = { { id = "tp_holy_light", text = "The chapel ground keeps the dead off it, and I thank the Light for that every morning. It's the only safe place I've slept in years." } },
    _none = { { id = "tp_none", text = "How should I know? I shovel things. Ask Duke Zverenhoff, he reads." } },
  },
}
