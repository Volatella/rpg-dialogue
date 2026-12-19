-- Razzle Sprysprocket, gnome tinker in Kharanos, partner of Ozzie Togglevolt. Voice: bibles/razzle_sprysprocket.md
-- Building the Recombobulator to undo what Gnomeregan's radiation did to his people.
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "razzle_sprysprocket", id = TODO_NPC("Razzle Sprysprocket"), name = "Razzle Sprysprocket",
  bible = "bibles/razzle_sprysprocket.md", role = "questgiver", tier = "quest",
  communities = { "kharanos" }, temper = { "eager" }, values = { "craft", "hopeful" },
  notices = { "gnome", "craft" },

  impression = {
    first = "I think he is grieving, and building is how he does it.",
    third = "{name} met Razzle Sprysprocket in Kharanos, a gnome tinker building a machine to restore the gnomes ruined at Gnomeregan.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you! I've got a new gadget, and it hardly explodes at all now!" },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. I'm very busy, and the gadgets are very sensitive to bad moods." },
    { id = "g_hu_prej", when = { race = "Human" }, priority = 5,
      text = "Oh, a human! No, I don't need help reaching anything, and no, I'm not lost; I'm working, which is a very different thing." },
    { id = "g_hu_soft", when = { race = "Human", npcFlagBefore = "razzle_human_soft" }, priority = 10,
      text = "My human friend! You talk to me like an engineer, and I've been telling everyone in Kharanos it's not impossible." },
    { id = "g_shop", text = "Careful, that's live! No, not that one, the other one, though that one's only mostly fine." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, it's you! Good, good, I've had three new ideas since you left and only one of them caught fire." },
    { id = "g_op", when = { questActive = TODO_QUEST("Operation Recombobulation") }, text = "Cogs and gears, cogs and gears! The Recombobulator won't recombobulate itself." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}! Ozzie and I recalibrated the whole thing twice while you were away, and we're very nearly where we started." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "My, you've come along since you first fetched gears for us. If you ever fancy going back into Gnomeregan properly, you look ready." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Everyone in Kharanos says you've been helping out. That's exactly the sort of variable we like to see!" },
    { id = "g_word_angered", when = { word = "angered" }, text = "Somebody in town's cross with you, I hear. I find a good apology works about as well as a good spanner, and it's lighter to carry." },
  },

  notice = {
    { id = "n_gnome", cat = "gnome", when = { race = "Gnome" },
      text = "Another one of us out of the city! Did you get out before or after the radiation? You don't have to say, I'm only glad you're here." },
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "Is that a blasting powder burn on your sleeve? An engineer! Oh, you'll understand the schematics, finally someone will." },
  },

  start = "hello",
  nodes = {
    -- Humans (human patch): wry view of humans; Persuade softener sets razzle_human_soft.
    hu_view = {
      lines = {
        { id = "huv_default", key = true,
          text = "They're very good at being tall, and very good at hiring gnomes, and not very good at the bit in between where you treat us like grown folk. A human merchant once offered me a sugar cake for fixing his pocketwatch, and I think he meant it kindly, which was the worst part." },
        { id = "huv_human", when = { race = "Human" },
          text = "Your people are very kind, mostly, in the way one is kind to a child who's fixed something clever, and I've had three sugar cakes offered for repairs this year alone." },
      },
      choices = {
        { text = "Did Stormwind take in gnomish refugees?", next = "hu_view2" },
        { text = "A sugar cake is better than nothing, surely.", next = "BACK", reply = "It's better than nothing, which is what most of us got. Stormwind took the engineers with patents, and Ironforge took the rest of us." },
        { text = "Let me take this another way, Razzle.", next = "BACK" },
      },
    },
    hu_view2 = {
      big = true,
      lines = {
        { id = "huv2_default",
          text = "Stormwind took the engineers, the ones with patents, and they gave them very nice workshops by the harbour. The rest of us, the burned and the sick and the ones who only had their hands, were told Ironforge was closer, and Ironforge was, and Ironforge took us." },
      },
      choices = {
        { text = "Stormwind should have opened its gates to every gnome.", next = "BACK",
          reply = "Hear, hear! I'm going to have that engraved on my machine, very small, where only a gnome can read it.",
          fx = { align = { light = 1 }, opinion = { humans = "distrust" } } },
        { text = "A kingdom can't take everyone. Stormwind did what it could.", next = "BACK",
          reply = "Perhaps, but they found room for the gnomes who could make them money, and that's the sort of sum even a sugar cake can't sweeten.",
          fx = { align = { light = -1 }, opinion = { humans = "respect" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hu_x = {
      lines = {
        { id = "hux_default", key = true,
          text = "Expect? I've measured it! Seven of the last ten humans through Kharanos crouched down to speak to me, and two asked if my parents knew where I was, and I'm forty-one." },
      },
      choices = {
        { text = "Then I'll stand up straight and ask about your machine properly.", tag = "Persuade", next = "hu_x_soft",
          check = { pass = { any = { { disposition = { min = 50 } }, { profession = "Engineering" }, { class = "MAGE" } } } },
          fail = { next = "hu_x_fail", fx = { affinity = -1 } } },
        { text = "Maybe gnomes should stop building things that explode.", next = "BACK",
          reply = "Maybe humans should stop building things that burn, and then we'll compare notes.", fx = { affinity = -1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hu_x_soft = {
      lines = {
        { id = "huxs_default", key = true, fx = { npcFlag = { set = { "razzle_human_soft" } } },
          text = "Properly? With questions about tolerances and output? Oh, that's very nice, and you're welcome to look, only don't touch the blue lever, because I genuinely don't know what it does yet." },
      },
      choices = {
        { text = "I'll leave the blue lever alone, Razzle.", next = "BACK", fx = { affinity = 2 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hu_x_fail = {
      lines = {
        { id = "huxf_default", text = "That's very sweet, but it sounded rather like a sugar cake, if you see what I mean. Ask me about tolerances some time and we'll see." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
        { text = "Farewell, Razzle.", next = "END" },
      },
    },
    hello = {
      lines = {
        { id = "h_hu_prej", when = { race = "Human", ["not"] = { npcFlagBefore = "razzle_human_soft" } },
          text = "Razzle Sprysprocket, and yes, I'm building it myself, and no, I'm not anybody's little helper. Your people do ask the most remarkable questions." },
        { id = "h_hu_soft", when = { race = "Human", npcFlagBefore = "razzle_human_soft" },
          text = "Welcome back! The machine's nearly calibrated, and I've stopped hiding it under a tarp when humans pass, mostly because of you." },
        { id = "h_default", key = true, text = "Razzle Sprysprocket, at your service, and that's Ozzie Togglevolt with his head in the gearbox. Between the two of us, we're going to put the gnomish race back together." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Operation Recombobulation") },
          text = "Upon further analysis, the High Tinker's plan didn't only fail to get rid of the troggs, it turned most of our own people into leper gnomes. Ozzie and I mean to reverse it, with the Recombobulator!" },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Operation Recombobulation") },
          text = "Restabilization cogs and gyromechanic gears, eight of each. The leper gnomes outside Gnomeregan carry them about, and I try not to work out why." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Operation Recombobulation"), days = 3 } },
          text = "Perfect, every one, exactly to Ozzie's schematics! A little hydrolubricant on the pistons, a turn of the crank-o-ratchet, and the gnomish race will be as good as new." },
        { id = "h_later", when = { questDone = TODO_QUEST("Operation Recombobulation"), metBefore = true },
          text = "No, it hasn't worked yet, before you ask. But it's failed in very interesting new ways, and that's how you know you're close." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf! Your folk have been so kind about letting us crowd into Kharanos. I keep meaning to bake something, but the oven's full of parts." },
      },
      again = {
        { id = "h_again", text = "I can talk and solder at the same time, so fire away." },
        { id = "h_again2", text = "Anything you like, because Ozzie's not listening anyway!" },
      },
      choices = {
        { text = "What happened at Gnomeregan?", next = "gnomeregan" },
        { text = "What are you and Ozzie building?", next = "machine" },
        { text = "Tell me about Ozzie.", next = "ozzie" },
        { text = "Can I look at the schematics?", next = "schematics", when = { profession = "Engineering" } },
        { text = "Do you think the lepers can really be saved?", next = "saved", when = { race = "Gnome" } },
        { text = "What do you need?", next = "BUSINESS" },
        { text = "My brother is one of the lepers outside Gnomeregan, Razzle.", next = "xorig_leperkin", when = { origin = "gnome_leper_kin" } },
        { text = "What do you make of humans, Razzle?", next = "hu_view" },
        { text = "You expect every human to talk down to you, Razzle.", next = "hu_x", when = { race = "Human", ["not"] = { npcFlagBefore = "razzle_human_soft" } } },
        { text = "Good luck, Razzle.", next = "END" },
      },
    },
    xorig_leperkin = {
      lines = {
        { id = "xoleperkin_default", text = "Oh! Oh, I'm so sorry, and I'm sorry I talked about putting the race back together as though it were a clock. Your brother is exactly who the machine is for, and if it works he'll be first through it, or second, after Ozzie tests it on himself. What was his trade, before?" },
      },
      choices = {
        { text = "He mended clocks. Thank you, Razzle.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Test it properly first. I won't lose him twice.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    gnomeregan = {
      lines = { { id = "g_default", text = "The troggs came up from beneath the city, and the High Tinker had a plan to flush them out with radiation. It went badly, and we lost the city and most of the people in it." },
      },
      choices = {
        { text = "Lost how?", next = "gnomeregan_lost" },
        { text = "Was the plan a mistake?", next = "gnomeregan_blame" },
      },
    },
    gnomeregan_lost = {
      lines = { { id = "gl_default", text = "Some died, and the rest were changed, and now they wander outside the gates picking at scrap like they've forgotten their own names. Some of them I knew by name, so if it's all the same to you, let's talk about gears." },
      },
      choices = {
        { text = "I'm sorry, Razzle.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Gears, then.", next = "machine" },
      },
    },
    gnomeregan_blame = {
      big = true,
      lines = { { id = "gb_default", text = "Everyone asks that, and Ozzie won't hear a word against the High Tinker. I say the plan was sound and the radiation simply got away from us, but I've been wrong about bigger things than that." },
      },
      choices = {
        { text = "Mekkatorque did what he had to. Stand by him.", next = "BACK", reply = "Oh, I do stand by him, completely, at least ninety-four percent of the time, and the other six percent I keep to myself, which I think is very loyal.", fx = { align = { order = 1 } } },
        { text = "Someone should answer for it, High Tinker or not.", next = "BACK", reply = "Someone perhaps should, but I don't think it should be him alone, and if we started handing out blame for Gnomeregan, I'm not sure any of us would come out clean.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    machine = {
      lines = { { id = "m_default", text = "You put a leper gnome in one end and a gnome comes out the other, in theory! In practice, it's a matter of viscosity in the electrogum gel and getting the inner combustion pistons to agree with each other." },
      },
      choices = {
        { text = "I'd hope you've tested it on someone.", next = "machine_test" },
        { text = "I understood about half of that.", next = "BACK", fx = { trait = { witty = 1 }, affinity = 1 } },
      },
    },
    machine_test = {
      lines = { { id = "mt_default", text = "On a turnip, which came out a slightly different turnip. Ozzie says that's progress, and I've decided to believe him." },
      },
      choices = { { text = "I had something else on my mind, then.", next = "BACK" } },
    },
    ozzie = {
      lines = { { id = "o_default", text = "The cleverest gnome I know and the worst at remembering lunch. He draws the schematics, and I make them work, or at least make them explode less." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    schematics = {
      lines = { { id = "s_default", text = "Here, look, that's the crank-o-ratchet and that's the restabilization housing. See how the cogs have to sit? That's why the lepers' parts are so valuable; they're all from Gnomeregan's own workshops." },
      },
      choices = {
        { text = "That housing will crack under the heat.", next = "BACK", fx = { affinity = 2, trait = { curious = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    saved = {
      lines = { { id = "sv_default", text = "I have to think so, or I'd stop working, and if I stop working I'll start remembering. So yes, they can be saved, and we'll be the ones to do it." },
      },
      choices = {
        { text = "Then we'll save them together.", next = "BACK", reply = "Together, yes, that's exactly the right word, and I'll put your name on the schematic right beside mine, because a cure always works better with two signatures.", fx = { align = { light = 1 }, affinity = 2 } },
        { text = "Some of them may be past saving. Be ready for that.", next = "BACK", reply = "I know, I know, and I've done the sums, but if I let myself believe it I'd put down my tools, and then where would any of us be?", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "What a great help you are, really great, and Ozzie says so too, when he's not on fire." },
    },
    grievance = {
      { id = "dp_gv", text = "You've been unkind, and the gadgets don't like unkind people. Neither do I." },
    },
    background = { { id = "tp_bg", text = "Tinker, Gnomeregan born, Kharanos for now. That's the short version, and the long one has more explosions." } },
    advice = { { id = "tp_ad", text = "Always label your wires. I didn't once, and my eyebrows still haven't grown back." } },
    gnomeregan = { { id = "tp_gnomeregan", text = "Home, until the troggs and the radiation. We'll have it back one day.", next = "gnomeregan" } },
    scourge = { { id = "tp_scourge", text = "A plague that turns the living into the dead is the opposite of everything I'm trying to do here, and it frightens me more than the radiation. If I can clean one, maybe someday someone can clean the other." } },
    kirin_tor = { { id = "tp_kirin_tor", text = "The Kirin Tor have some cleansing spells I'd dearly love to study, but they won't answer my letters. I'd send another, but I've run out of polite ways to ask." } },
    magni = { { id = "tp_magni", text = "King Magni took us in when Gnomeregan fell, and he never once asked what we'd pay him back with. I'm going to cure the lepers and pay him that way, I've decided." } },
    _none = { { id = "tp_none", text = "Ooh, no idea, but if you find out, write it down for me. I collect facts like other people collect spoons." } },
  },
}
