-- King Anduin Wrynn, ten years old, Stormwind Keep. Voice: bibles/anduin.md
-- Trying to be the king the kingdom needs while his father is missing.
local P = RPGDialogueAPI:Pack("rpgd.stormwind")
local TODO_NPC = P.TODO_NPC

P:NPC {
  key = "anduin", id = 1747, name = "Anduin Wrynn",
  bible = "bibles/anduin.md", role = "noble", tier = "major",
  communities = { "stormwind" }, temper = { "steady" }, values = { "kind", "curious" },
  notices = { "wonder", "far", "form", "lock_steed", "lock_soulstone" },
  impression = {
    first = "He seems far more curious about me than about being king.",
    third = "{name} was received by the boy king Anduin Wrynn, who rules until his father comes home and tries very hard at it.",
  },

  greetings = {
    { id = "hum_g1", when = { race = "Human" }, priority = 5,
      text = "Oh, you're from Stormwind! Lord Bolvar says I should know my subjects, so I'm trying to learn everyone's face, but there are rather a lot of you." },
    { id = "g_op_bolvar", when = { gossip = { topic = "bolvar", stance = "trusted" } }, text = "Somebody told me you said you'd follow Bolvar anywhere. So would I, only he never lets me go anywhere at all." },
    { id = "g_op_orcs", when = { opinion = { topic = "orcs", stance = "wary" } }, text = "You said to judge every orc by what he does! I said it at council, and one of the dukes dropped his spoon." },
    { id = "g_formal", text = "Welcome to Stormwind Keep! Um, I mean, be welcome; I think that's how you're supposed to say it." },
    { id = "g_back", when = { metBefore = true }, text = "You came back! I mean, the crown recognizes you, and it's very glad you're here." },
  },

  notice = {
    { id = "n_shadow", cat = "form", when = { form = "shadow" },
      text = "You've gone all dark and see-through! Is that the Light, only backwards? Does it hurt? Bolvar will want to know if it hurts." },
    { id = "n_cat", cat = "wonder", place = "replace", when = { form = { "cat", "bear" } },
      text = "Is that- you were a person a moment ago! Can you do that whenever you like? Highlord, did you see that? Oh, he's not even looking." },
    { id = "n_pet", cat = "wonder", when = { pet = { type = "Beast" } },
      text = "Does {pet} have a title? Everyone in the Keep has one, and I could give {pet} a title, because I'm allowed." },
    { id = "n_skyborne", cat = "far", when = { race = "Skyborne" },
      text = "You're one of the elves from the sky! Lady Prestor says not to stare. I'm only staring a little." },
    { id = "n_dwarf", cat = "far", when = { race = { "Dwarf", "Gnome" } },
      text = "Did you come on the tram? I've never been on it, because kings aren't allowed, though I did ask." },
    { id = "n_lock_steed", cat = "lock_steed", when = { class = "WARLOCK", aura = { 5784, 23161 } },
      text = "Is that horse on fire? Its hooves left little green flames all the way across the throne room floor, and I know I'm meant to look royal, but I really want to ask whether it bites." },
    { id = "n_lock_soulstone", cat = "lock_soulstone", when = { aura = { 20707, 20762, 20763, 20764, 20765 } },
      text = "Bolvar says a soulstone keeps a piece of you safe so you can come back if you fall. I think that's the bravest and the most frightening thing I've ever heard, and I hope you never need it." },
  },

  react = {
    { id = "r_shadow", on = "form", when = { form = "shadow" }, text = "You just went dark! Can you do it again? Slowly, so I can see?" },
  },

  start = "hello",
  nodes = {
    dd_anduin_e = {
      lines = {
        { id = "dd_anduin_e_a", text = "He does, and so does Lady Prestor, though she says it differently, and I can never tell if she means it kindly. I try to listen to what people do rather than what they say, which my father told me once, before he went away." },
      },
      choices = {
        { text = "Your father was right. Deeds matter more than words.", next = "dd_anduin_e2", fx = { align = { honor = 1 } } },
        { text = "Words matter too, Your Majesty. They move nobles.", next = "dd_anduin_e2", fx = { align = { honor = -1 } } },
      },
    },
    dd_anduin_e2 = {
      lines = {
        { id = "dd_anduin_e2a", text = "I'll remember that, and I'll write it in the book where I keep things I want to remember. I'm still learning how to be king, but I think I'm learning who to trust, and you're on that page." },
      },
      choices = { { text = "I'm honored, Your Majesty. Something else.", next = "BACK" } },
    },

    op_orcs = {
      lines = {
        { id = "op_orcs_a", text = "The orcs, mostly. Lady Prestor says they're beasts and always will be, and Bolvar says some of them only ever wanted to go home, and I can't tell which of them is right. What do you think?" },
      },
      choices = {
        { text = "Some orcs want peace, Your Majesty. The Highlord's right to hope.", next = "op_orcs_1", fx = { opinion = { orcs = "trust", peace = "for" }, align = { light = 1 }, affinity = 1 } },
        { text = "Lady Prestor's right. Orcs only understand the sword.", next = "op_orcs_2", fx = { opinion = { orcs = "hate", prestor = "ally" }, align = { light = -1 } } },
        { text = "Judge each orc by what he does, not by what he is.", next = "op_orcs_3", fx = { opinion = { orcs = "wary" }, align = { honor = 1 }, trait = { kind = 1 }, affinity = 2 } },
        { text = "The orcs are still cutting Ashenvale's trees. Ask my people about peace.", next = "op_orcs_4", when = { race = "NightElf" }, fx = { opinion = { orcs = "distrust", ashenvale = "orcs_wrong" } } },
        { text = "They burned my home in Lordaeron, Your Majesty. I won't forgive that.", next = "op_orcs_5", when = { origin = "human_lordaeron_refugee" }, fx = { opinion = { orcs = "hate" } } },
        { text = "That's a question for the Regent, Your Majesty.", next = "BACK" },
      },
    },
    op_orcs_1 = {
      lines = { { id = "op_orcs_r1", text = "I hoped you'd say that, because I think so too, only I'm not allowed to say it at council. Please don't tell Lady Prestor I agreed with you." } },
      choices = { { text = "I have another question for you, Your Majesty.", next = "BACK" } },
    },
    op_orcs_2 = {
      lines = { { id = "op_orcs_r2", text = "Oh. That's what the nobles say too, and they always say it very loudly. I suppose you've met more orcs than I have, so you'd know." } },
      choices = { { text = "Can we turn to something else, Your Majesty?", next = "BACK" } },
    },
    op_orcs_3 = {
      lines = { { id = "op_orcs_r3", text = "That's the sort of thing my father would say, I think. I'm going to write it down before I forget it, and then I'll say it at council and see who frowns." } },
      choices = { { text = "I'd like to talk about something else, Your Majesty.", next = "BACK" } },
    },
    op_orcs_4 = {
      lines = { { id = "op_orcs_r4", text = "I didn't know they were still fighting anywhere. Nobody tells me about Ashenvale, because they think it's too far away to matter, and I don't think it is." } },
      choices = { { text = "Can we turn to something else, Your Majesty?", next = "BACK" } },
    },
    op_orcs_5 = {
      lines = { { id = "op_orcs_r5", text = "I'm sorry. Bolvar says the people from the north lost more than anyone, and I shouldn't ask anybody to forgive things I never had to." } },
      choices = { { text = "Let me ask you about something else, Your Majesty.", next = "BACK" } },
    },
    xpt_anduin = {
      big = true,
      lines = { { id = "xpt_anduin_default", text = "Not really, because everyone wants something from me, even the ones who are nice about it. Lady Prestor says a king doesn't need friends, only loyal servants, but my father had Uncle Bolvar, so I don't think she's right." } },
      choices = {
        { text = "Lady Prestor is right. A king must keep himself apart.", next = "BACK", reply = "Oh. Everybody says that, so I suppose it must be true, though it does make the Keep feel very big at night.", fx = { align = { order = 1 } } },
        { text = "Find friends anyway, Your Majesty. Some rules are meant to bend.", next = "BACK", reply = "Do you really think so? I'll try, then, but please don't tell Lady Prestor it was your idea, because she'll give you that look.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "One book said the orcs listened to the land before they listened to demons. I liked that part, but my tutor said I should not repeat it at court." } },
      choices = {
        { text = "Repeat it, Your Majesty. Listening is never a thing to be ashamed of.", next = "BACK", reply = "Do you think so? I'll still say it quietly, though, because my tutor gets a sort of pained face and I don't like making people unhappy.", fx = { align = { light = 1 } } },
        { text = "Your tutor is right. Some things are better kept quiet at court.", next = "BACK", reply = "I suppose so. I'll keep it in my own head, then, where nobody can tell me off for it, and think about it when it's raining.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Bolvar says they keep the kingdom safe in ways that wouldn't look very nice if I saw them, and that's why he doesn't let me see them. I think a king ought to know, though, even if he's only ten." } },
      choices = {
        { text = "A king should know what's done in his name, Your Majesty.", next = "BACK", reply = "I said so! Bolvar only sighed and told me I'd understand when I'm older, which is what grown-ups say when they've lost an argument.", fx = { align = { honor = 1 } } },
        { text = "Some things are better left in the dark, Your Majesty.", next = "BACK", reply = "Maybe you're right, but I don't like not knowing. I'll leave it to Bolvar for now, since he's very good at worrying for me.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Yes, please, only a small one, so the guards don't come running! Bolvar says magic is like a sword, because it's only as good as the person holding it, and I've decided that's true of kings as well." } },
      choices = {
        { text = "Power is only good when it serves others, Your Majesty.", next = "BACK", reply = "That's just what Bolvar says! He'll be pleased someone agrees with him, because I usually argue with him for fun.", fx = { align = { light = 1 } } },
        { text = "Power is its own reward, Your Majesty, so use it freely.", next = "BACK", reply = "That doesn't sound right to me, because then what's it for? Bolvar says power used for nothing but itself is how the old warlocks started.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "The Archbishop says some people in this city bargain with the same things the orcs used in the war, and that it's terribly dangerous. You don't look like a bad person, though, so I suppose it depends on why you do it." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "The Archbishop says warlocks call on demons like the ones the orcs used in the war, and I never thought I'd see one standing in my father's hall. You don't look like a bad person, though, so I suppose it depends on why you do it, but I do wish it would stop looking at me like that." },
      },
      choices = {
        { text = "It does. What I hold, I hold so it harms no one else.", next = "BACK", reply = "Oh, good, what a relief, honestly. I'll tell the Archbishop you said so, though I don't think he'll believe me, because he never does when it's about the Lamb.", fx = { align = { light = 1 } } },
        { text = "It's power, Your Majesty. The timid fear it, and the clever take it.", next = "BACK", reply = "Oh. That sounds like something the Archbishop would warn me about, so I think I'll stand a little closer to the guards now, if that's all right.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xalt_anduin = {
      big = true,
      lines = { { id = "xalt_anduin_default", text = "Their name was {alt}, a {altclass}, and they let me hold their gloves while we talked, which the guards didn't like at all. Bolvar says a king mustn't have favourites among his subjects, but I think I'm allowed to have favourite visitors." } },
      choices = {
        { text = "I'll pass on your regards, Your Majesty.", next = "BACK", fx = { affinity = 1 } },
        { text = "Your guards are right to be careful, Your Majesty.", next = "BACK" },
        { text = "Let me take this another way, Your Majesty.", next = "BACK" },
      },
    },
    hu_lordaeron = {
      lines = {
        { id = "hum_lord", key = true,
          text = "Did they? Lord Bolvar told me that when Stormwind fell in the first war, King Terenas took my father in, and all our people with him, and that's why we owe Lordaeron forever. I'm sorry it's gone, truly, and I'm sorry if anyone here has been unkind to your family." },
      },
      choices = {
        { text = "Some people have been, Your Majesty.", next = "hu_lordaeron2" },
        { text = "Everyone's been kind enough. Something else.", next = "BACK" },
      },
    },
    hu_lordaeron2 = {
      big = true,
      lines = {
        { id = "hum_lord2",
          text = "Then I'll tell Lord Bolvar, and he'll tell the guards, and maybe that will help a little. I don't understand why people are unkind to refugees, when my own father was one once and nobody was unkind to him." },
      },
      choices = {
        { text = "People are frightened, Your Majesty. Fear makes them cruel.", next = "BACK",
          reply = "That's true, isn't it? The Light is for frightened people most of all. I'll try to remember it when I'm frightened.",
          fx = { align = { light = 1 } } },
        { text = "Some refugees bring trouble. People remember that.", next = "BACK",
          reply = "Oh. Lady Prestor says something like that, and I never know what to say back. I suppose I'll have to think of something before I'm grown.",
          fx = { align = { light = -1 } } },
        { text = "I should let you rule, Your Majesty.", next = "END" },
      },
    },
    hu_people = {
      lines = {
        { id = "hum_people", key = true,
          text = "I want them to be brave like the soldiers and kind like the Archbishop, and I'd like them not to be hungry, because I've read the letters from Westfall. Lord Bolvar says that's a good start for a king, and that the hard part is the middle." },
      },
      choices = {
        { text = "Let me take this another way, Your Majesty.", next = "BACK" },
        { text = "I should let you rule, Your Majesty.", next = "END" },
      },
    },
    hu_what = {
      lines = {
        { id = "hum_what", key = true,
          text = "It's mostly sitting very still while grown-ups talk, if I'm honest. But Lord Bolvar says a human king must remember his people don't live very long, so every year he wastes is a year they never get back, and that frightens me a little." },
      },
      choices = {
        { text = "Let me ask you about something else, Your Majesty.", next = "BACK" },
        { text = "I should let you rule, Your Majesty.", next = "END" },
      },
    },
    hello = {
      lines = {
        { id = "hum_h1", when = { race = "Human" },
          text = "Are you from the city, or from Elwynn, or somewhere further? Lady Prestor says a king shouldn't ask so many questions, but I think a king who never asks won't learn anything about his own people." },
        { id = "dd_exalted_anduin", when = { reputation = { faction = "Stormwind", min = "exalted" } },
          text = "Lord Bolvar says your name in council, and he doesn't say many names there unless he's cross with them, and he isn't cross with you. I've been hoping you'd come so I could thank you myself, because the city's been safer for what you've done." },

        { id = "h_alt_kin", when = { alt = { kin = true }, metBefore = false },
          text = "You look ever so much like {alt}! That one came to see me too, and told me a story about a gryphon that I'm fairly sure wasn't true, but I liked it anyway, so are you related?" },
        { id = "h_alt_other", when = { alt = { notKin = true }, metBefore = false },
          text = "Do you know {alt}? I only ask because a {altrace} {altclass} by that name came to visit, and you have the same way of bowing, as if you're not quite sure whether you ought to." },
        { id = "h_alt_back", when = { alt = { days = 14 }, metBefore = true }, cooldown = "5d",
          text = "{alt} came back to see me not long ago, which hardly anybody does, and now you've come back too. I'm starting to think the two of you are taking turns, and I don't mind at all." },
        { id = "h_pt_anduin", tags = { "news" }, when = { party = true },
          text = "Are all of these your friends? I'm not allowed to go anywhere with friends, only with guards, and the guards are very kind, but they won't play anything." },
        { id = "h_default", text = "I'm the king, at least until my father comes home. Everyone's been very kind about it, though I don't think I'm very good at it yet." },
        { id = "h_paladin", when = { class = "PALADIN" },
          text = "You're a paladin. Bolvar says paladins are the Light's hands. Do your hands feel any different?" },
        { id = "h_priest", when = { class = "PRIEST" },
          text = "The priests at the Cathedral let me sit in on lessons sometimes. Don't tell Lady Prestor, though; she thinks it's a waste of a king's time." },
        { id = "h_hero", when = { minLevel = 40 },
          text = "The Highlord reads your name out at council sometimes. I always sit up straighter when he does." },
        { id = "h_warm", when = { disposition = { min = 70 } },
          text = "It's you! I asked the guards to tell me if you came, and they did, so I'm not supposed to run but I nearly did." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "Are you one of Master Shaw's people? He never tells me who works for him, though I think he tells Bolvar." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "Can you really make water out of nothing? The mages who come to court never show me anything, because Lady Prestor says it isn't dignified." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "You smell a bit like the candles in the Cathedral crypt. I'm sorry, that was rude, and a king shouldn't say things like that." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Are you a shaman? I have read about shamans, but only orc ones, and the books were not very kind to them." },
      },
      again = { { id = "h_again", text = "Do you have another question? I like questions, and hardly anybody asks me any." } },
      choices = {
        { text = "Do you remember your mother, Your Majesty?", next = "an_mother" },
        { text = "Bolvar mentions me in council, Your Majesty?", next = "dd_anduin_e", when = { reputation = { faction = "Stormwind", min = "exalted" } } },

        { text = "You must miss your father terribly.", next = "father" },
        { text = "Being king must leave you little time for yourself.", next = "fun" },
        { text = "Would you like a prayer for your father?", next = "prayer", when = { class = "PRIEST" } },
        { text = "The Highlord seems a good man to have about.", next = "bolvar" },
        { text = "Lady Prestor seems a serious sort of woman.", next = "prestor" },
        { text = "Would you like a paladin's blessing?", next = "bless", when = { class = "PALADIN" } },
        { text = "What's it like being king?", next = "king" },
        { text = "I came all the way from Teldrassil, Your Majesty.", next = "teldrassil", when = { race = "NightElf" } },
        { text = "Ironforge sends its greetings, Your Majesty.", next = "ironforge", when = { race = "Dwarf" } },
        { text = "I'm from Gnomeregan, Your Majesty.", next = "gnomeregan", when = { race = "Gnome" } },
        { text = "My people came down from the sky, Your Majesty.", next = "sky", when = { race = "Skyborne" } },
        { text = "Would you like to meet {pet}, Your Majesty?", next = "pet", when = { class = "HUNTER", pet = { type = "Beast" } } },
        { text = "Shall I show you a proper sword stance?", next = "sword", when = { class = "WARRIOR" } },
        { text = "Would you like to see me turn into a bear, Your Majesty?", next = "bear", when = { class = "DRUID" } },
        { text = "Do you know what SI:7 does, Your Majesty?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Would you like to see a little magic, Your Majesty?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Has the Archbishop ever warned you about the folk below the Lamb, Your Majesty?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Did your books say anything good about shamans, Your Majesty?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Do you have friends of your own, Your Majesty?", next = "xpt_anduin", when = { party = true } },
        { text = "Who was this other visitor, Your Majesty?", next = "xalt_anduin", when = { alt = true } },
        { text = "My family came south from Lordaeron, Your Majesty.", next = "hu_lordaeron", when = { race = "Human" } },
        { text = "What do you want your people to be, Your Majesty?", next = "hu_people", when = { race = "Human" } },
        { text = "What's it like being a human king, Your Majesty?", next = "hu_what", when = { race = { "Dwarf", "Gnome", "NightElf" } } },
        { text = "Long live the king.", next = "END", fx = { affinity = 1 } },
      },
    },
    an_mother = {
      lines = {
        { id = "anm_default", narr = "He looks down at his hands, and for a moment he is only a small boy on a very large chair.", text = "A little. Queen Tiffin. She sang to me in the garden, and she smelled like the lavender by the fountain. I was very small when she died. Sometimes I worry I only remember the stories people tell me about her." },
      },
      choices = {
        { text = "What do the stories say?", next = "an_mo_stories" },
        { text = "Does Highlord Bolvar talk about her?", next = "an_mo_bolvar" },
        { text = "She watches over you, in the Light.", next = "an_mo_light", fx = { align = { light = 1 } } },
        { text = "Memories fade. It's all right to let them.", next = "an_mo_fade", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    an_mo_stories = {
      lines = {
        { id = "anms_default", text = "That she was kind to everyone, even the servants nobody else noticed. That she laughed loudly, which the nobles thought was improper. Father used to say she was the only person who could make him put his sword down." },
      },
      choices = {
        { text = "She sounds wonderful.", next = "BACK", reply = "I think she was. I try to be kind like her. It's harder than it sounds.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    an_mo_bolvar = {
      lines = {
        { id = "anmb_default", text = "Not much. His face goes quiet when I ask. Archbishop Benedictus says some grown-ups keep their sad things locked up so the rest of us don't have to carry them. I think that's very silly, but I don't tell Bolvar so." },
      },
      choices = {
        { text = "That's kind of you.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    an_mo_light = {
      lines = {
        { id = "anml_default", text = "I'd like to believe that. I pray for her every night, and for Father. Sometimes I think I can feel somebody listening, and I hope it's her." },
      },
      choices = {
        { text = "I'm sure it is.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    an_mo_fade = {
      lines = {
        { id = "anmf_default", narr = "He frowns, and his chin juts out stubbornly.", text = "I don't want them to fade. A king should remember the people he's lost. That's what Father would say. I'll write them down, every one, so I can't forget." },
      },
      choices = {
        { text = "That's a good idea, Your Majesty.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    father = {
      big = true,
      lines = {
        { id = "f_default", text = "Every day. Everyone says he's coming home, and I say it too when the people are frightened, because it helps them. I think it helps me, too." },
      },
      choices = {
        { text = "He'd be proud of you.", next = "BACK", reply = "Do you think so? I hope so, because I'm trying very hard, and I want him to find everything in order when he comes back.", fx = { affinity = 2, align = { light = 1 }, trait = { kind = 1 } } },
        { text = "Keep saying it. Kings have to.", next = "BACK", reply = "I know. I'll keep saying it, even on the days when it's hard to, because that's what he'd do for me.", fx = { affinity = 1, align = { order = 1 } } },
      },
    },
    king = {
      lines = {
        { id = "k_default", text = "Mostly listening. The Highlord talks and Lady Prestor talks and the nobles talk, and I listen, and then I ask one question and they all go quiet." },
      },
      choices = {
        { text = "What do the nobles argue about most, Your Majesty?", next = "op_orcs" },
        { text = "That sounds like a good king.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to hear what you ask them.", next = "ask" },
      },
    },
    fun = {
      lines = { { id = "fu_default", text = "I read, and I watch the guards change, and I sneak into the Cathedral when Bolvar's at council. Don't tell anyone that last one; you're the second person who knows." } },
      choices = { { text = "Your secret's safe, Your Majesty.", next = "BACK", fx = { affinity = 2 } } },
    },
    prayer = {
      big = true,
      lines = { { id = "pr_default", text = "Would you? Only a short one, please, one I can remember at night when the Keep's quiet and I'm not supposed to be awake." } },
      choices = {
        { text = "\"Light, keep him safe, wherever he is, and bring him home.\"", next = "prayer_said",
          fx = { affinity = 3, align = { light = 2 }, trait = { kind = 1 } },
          journal = { first = "Taught the boy king a prayer for his father. He said it back to me twice, to be sure he had it.",
                      third = "{name} taught King Anduin a prayer for his missing father." } },
        { text = "Prayers won't bring him home, Your Majesty, but the Regent's soldiers might.", next = "BACK", reply = "I know that, really, but Bolvar's soldiers have been looking for a long time. I'd still like a prayer, if you don't mind, just for the nights.", fx = { align = { light = -1 } } },
        { text = "The Light hears you without the words.", next = "BACK", fx = { affinity = 1, trait = { pious = 1 } } },
      },
    },
    prayer_said = {
      lines = { { id = "ps_default", text = "Light, keep him safe wherever he is, and bring him home. There, I'll say it every night, and thank you. Only don't tell Lady Prestor, because she says prayers are for people without armies." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    bolvar = {
      lines = { { id = "bo_default", text = "Kind, and tired, though he thinks I don't notice he's tired. He reads me stories about my father when nobody's watching, and they're all about battles, but I like the ones where Father wins." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { trait = { kind = 1 } } } },
    },
    prestor = {
      lines = { { id = "pe_default", text = "She's very clever, but she doesn't laugh much, so I try to make her laugh at dinner. It hasn't worked yet, though Bolvar laughs, so it's not all wasted." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
        { text = "You can tell me what you really think of her.", tag = "Persuade", next = "prestor_true",
          check = { pass = { any = { { disposition = { min = 60 } }, { class = "PRIEST" }, { trait = "kind" } } } },
          fail = { next = "prestor_proper", fx = { affinity = -1 } } },
      },
    },
    bless = {
      lines = { { id = "bl_default", text = "Really? Here, in the throne room? Bolvar does it before council sometimes, so go on, and I'll stand very still. Kings are good at standing still." } },
      choices = {
        { text = "Light keep you, Your Majesty.", next = "BACK", reply = "And you! I didn't even wobble. I'll remember it tonight, when the Keep's quiet and I'm meant to be asleep.", fx = { affinity = 3, align = { light = 1 } } },
        { text = "Kings make their own luck, Your Majesty. You don't need my blessing.", next = "BACK", reply = "Oh, all right, I suppose that makes sense. Bolvar says the Light helps those who help themselves, so I'll try to make some luck tomorrow.", fx = { align = { light = -1 } } },
      },
    },
    ask = {
      lines = { { id = "a_default", text = "Usually, \"but what about the people who aren't here?\" They hate that one." } },
      choices = {
        { text = "Keep asking it.", next = "BACK", reply = "I will! Even if they groan. They have to answer me, you see, because I've got the crown on.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "Learn when to stay quiet, Your Majesty, because courts punish awkward questions.", next = "BACK", reply = "Lady Prestor says that too, but I think if I stop asking, nobody will ask at all. I'll try to ask it more politely, though.", fx = { align = { honor = -1 } } },
      },
    },
    prestor_true = {
      big = true,
      lines = {
        { id = "pt_default", text = "Promise you won't tell? I don't like the way she looks at me when she thinks I'm not looking, as if I were a sum she's working out. It's silly, I know, because she's never been anything but kind." },
        { id = "pt_father", text = "And when anyone talks about Father coming home she goes very still and very polite, and the hair on my arms stands up. Bolvar says that's only because I'm tired, so it probably is." },
      },
      choices = {
        { text = "It isn't silly to trust your own feelings.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "I won't tell anyone, Your Majesty.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    prestor_proper = {
      lines = {
        { id = "pp_default", text = "Lady Prestor is a valued advisor to the crown, and the crown is very grateful for her counsel. That's what I'm meant to say, and I'm saying it." },
        { id = "pp_default2", text = "Talking about my advisors isn't allowed, not with anyone. Bolvar says it's the first rule of being king, and I've already broken lots of the others today." },
      },
      choices = {
        { text = "As you say, Your Majesty.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    teldrassil = {
      lines = { { id = "te_default", text = "From the big tree? Lady Prestor says it's only a large tree, but the Highlord says it's taller than the Cathedral, and I like his answer better. Do you have to climb it to get home?" } },
      choices = {
        { text = "There's a portal at its foot, Your Majesty.", next = "teldrassil_old" },
        { text = "Every step of the way.", next = "teldrassil_old", fx = { trait = { witty = 1 } } },
      },
    },
    teldrassil_old = {
      lines = { { id = "to_default", text = "I knew it, because my tutor says your people lived here before there were any humans at all! Is it rude to ask how old you are? I think it might be, and I'm sorry if it is." } },
      choices = { { text = "It's not rude, Your Majesty.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } } },
    },
    ironforge = {
      lines = { { id = "if_default", text = "Thank you, and please greet them back for me! Is King Magni really as loud as the Highlord says? He says you can hear him from the tram." } },
      choices = {
        { text = "Louder, Your Majesty.", next = "ironforge_tram" },
        { text = "A king should be heard.", next = "ironforge_tram", fx = { trait = { stern = 1 } } },
      },
    },
    ironforge_tram = {
      lines = { { id = "it_default", text = "Louder? Then I hope he visits again soon. Bolvar says the dwarves dug the tram so the Alliance could never be cut in two, and I'd love to ride it." } },
      choices = { { text = "Let me ask you about something else, Your Majesty.", next = "BACK", fx = { affinity = 1 } } },
    },
    gnomeregan = {
      lines = { { id = "gn_default", text = "The city that got lost? I'm sorry; that's what I heard someone call it, and it's not a very kingly thing to say. Do you miss it, the way I miss my father?" } },
      choices = {
        { text = "Every day, Your Majesty.", next = "gnomeregan_home" },
        { text = "We'll take it back. Gnomes always fix things.", next = "gnomeregan_home", fx = { trait = { brave = 1 } } },
      },
    },
    gnomeregan_home = {
      lines = { { id = "gh_default", text = "Then I hope you get it back, and I'll ask the Highlord about it at council, even if he says I'm too young. I'm allowed to ask; I'm the king." } },
      choices = { { text = "Thank you, Your Majesty.", next = "BACK", fx = { affinity = 2 } } },
    },
    sky = {
      lines = { { id = "sk_default", text = "From the sky! Is it true there's an island up there that floats? Bolvar told me, and then he said he wasn't sure, and he's usually sure about everything." } },
      choices = {
        { text = "It's true, Your Majesty. The winds held it up.", next = "sky_wind" },
        { text = "Some secrets a people keeps, Your Majesty.", next = "BACK", fx = { trait = { cautious = 1 } } },
      },
    },
    sky_wind = {
      lines = { { id = "sw_default", text = "I'd be frightened of falling off, I think. Maybe I wouldn't be, if I'd grown up there; you probably don't think about it at all." } },
      choices = { { text = "Can we turn to something else, Your Majesty?", next = "BACK", fx = { affinity = 2 } } },
    },
    pet = {
      lines = { { id = "pt_yes", text = "Yes, please! Does {pet} bite? I won't mind if it does, only a little, and the guards won't see if you're quick about it." } },
      choices = {
        { text = "Only people who deserve it.", next = "pet_pat" },
        { text = "Gently, Your Majesty. Hold out your hand.", next = "pet_pat", fx = { trait = { kind = 1 } } },
      },
    },
    pet_pat = {
      lines = { { id = "ptp_warm", text = "It's warm! I wanted a dog, but Lady Prestor says a king can't have a dog in the throne room. I think a king should be allowed one dog." } },
      choices = {
        { text = "A king should have whatever dog he likes.", next = "BACK", reply = "I knew it! I'm going to tell Bolvar that a real adventurer agrees with me, and then perhaps he'll help me ask Lady Prestor again.", fx = { affinity = 2, align = { order = -1 } } },
        { text = "Lady Prestor has a point, Your Majesty.", next = "BACK", reply = "I suppose she does, and the throne room is very shiny, so a dog would probably slip. Still, I think a king should be allowed one dog.", fx = { align = { order = 1 } } },
      },
    },
    sword = {
      lines = { { id = "swd_default", text = "Would you? The Highlord only lets me hold a wooden one, and only in the courtyard. He says a king needs to know how swords work so he knows what he's asking of people." } },
      choices = {
        { text = "He's right. Feet apart, Your Majesty.", next = "sword_stance" },
        { text = "Better you never need one.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
      },
    },
    sword_stance = {
      lines = { { id = "ss_default", text = "Like this? I'm going to practise it every morning, and then I'll show the Highlord, and he'll pretend to be surprised, the way he always does." } },
      choices = { { text = "I'd like to talk about something else, Your Majesty.", next = "BACK", fx = { affinity = 2 } } },
    },
    bear = {
      lines = { { id = "bear_l", text = "A real bear, in the throne room? The Highlord will say no, so please do it quickly, before he looks up from his papers." } },
      choices = {
        { text = "A small one, Your Majesty. Just for a moment.", next = "bear2" },
        { text = "Perhaps somewhere with fewer guards.", next = "BACK", fx = { trait = { cautious = 1 } } },
      },
    },
    bear2 = {
      lines = { { id = "bear2_l", text = "That was amazing, and the guards all jumped, did you see? I'm going to remember that forever, even when I'm old and boring like the House of Nobles." } },
      choices = { { text = "Can we turn to something else, Your Majesty?", next = "BACK", fx = { affinity = 2 } } },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "That's a very kind thing to say! I'll tell Bolvar tonight, though he'll only say that a king shouldn't listen to compliments, and then he'll smile anyway." },
        { id = "s2", text = "Nobody at council says nice things unless they want a road built, so thank you. I think you meant that one, and I'm going to remember it." },
      },
      fail = {
        { id = "f1", text = "The dukes talk to me like that right before they ask for something, and I've learned to tell. You don't have to do it, because I'd have listened anyway." },
        { id = "f2", text = "Um, thank you, I suppose, but Bolvar says a king who likes flattery ends up with very bad advisers. I'd rather you just told me about the places you've been." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! Nobody's dared tease me since I got the crown, and I've missed it terribly. Don't let the guards hear you, though, because they take it much more seriously than I do." },
        { id = "s2", text = "That was almost rude, and I liked it, because everyone else here bows so much that I only ever see the tops of their heads. I'm not as small as I look, you know." },
      },
      fail = {
        { id = "f1", text = "That wasn't very kind, and I don't think it was meant to be. My father would have known what to say back, but I'm only going to ask you not to do it again." },
        { id = "f2", text = "The crown may slip down over my ears, but it's still mine, and you shouldn't talk to me like that in my own hall. Bolvar's looking at you now, and I'd stop if I were you." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "You, um, you needn't stand so close. I'll hear what you wanted to say, only please say it from over there, where the guards can stop frowning." },
        { id = "s2", narr = "He takes half a step back toward the throne, then makes himself stand still.", text = "I'm not supposed to look frightened in front of the court, so I'm going to pretend I'm not. What is it you wanted?" },
      },
      fail = {
        { id = "f1", text = "My father sailed off to make peace and never came home, so there isn't much left that you could scare me with. You'd better stop before Bolvar notices, because he's much less patient than I am." },
        { id = "f2", text = "Kings aren't supposed to be frightened in their own keep, and I've been practising. I think you should say sorry, and then we can talk about something else." },
      },
    },
  },
  blurts = {
    { id = "bl1", text = "Nobody's meant to know, but Lord Lescovar meets a man in a black cloak in the Keep's garden after dark. I saw them from my window." },
    { id = "bl2", text = "Bolvar still sends ships out to look for my father, even though the council says it costs too much. He thinks I don't know, so please don't tell him." },
    { id = "bl3", text = "I don't like the way Lady Prestor watches Bolvar when he isn't looking at her. I've never told anyone that, because I can't explain why." },
  },
  alignment = { light = 1 },
  confides = {
    { id = "cnf_1", text = "The kitchen boys use a little door behind the Keep's larder to slip down to the Trade District, and the guards on it are always asleep after lunch. I've used it twice, and Bolvar only caught me once." },
    { id = "cnf_2", text = "Lord Lescovar's man in the black cloak always leaves through the garden gate by the moat, never the front. If you watched that gate after dark, I think you'd learn more than I can from my window." },
    { id = "cnf_3", text = "Lady Prestor's clerks carry the letters from the provinces up to her rooms before they go to Bolvar. I saw a seal from Lakeshire on one, and I never heard it read at council." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "You talk to me as if I'll understand the answer, and hardly any grown-up does that. I usually do, you know, if people let me try." },
      { id = "rg_2", text = "You're brave, and not in the way the knights at council say it, all puffed up. You just go and do things, and then you come back and tell me about them." },
      { id = "rg_earned", when = { fondness = { best = "earned" } }, text = "You've been kind to me every time, even when there was nothing to get from it. Bolvar says that's how you know who someone really is, and I think he's right." },
      { id = "rg_light", when = { alignment = { axis = "light", min = 30 } }, text = "Archbishop Benedictus says some people carry the Light so plainly you can almost see it on them. I think you're one of those, {name}, and I'm not just being polite." },
      { id = "rg_shadow", when = { alignment = { axis = "light", max = -30 } }, text = "I like you, but sometimes you look at things the way the people in the old stories do, just before they go wrong. Please don't go wrong; I'd hate that." },
    },
    confide = {
      { id = "cf_1", text = "The crown is far too heavy for me, so the one I wear at council is made of tin and painted gold. The real one sits in a box, and I've only had it on twice." },
      { id = "cf_2", text = "Bolvar falls asleep in his chair after the long councils, and Lady Prestor always stays behind with him. I've never seen what she does there, because they send me to bed." },
      { id = "cf_3", text = "I practise being king in front of the mirror in my father's room. I'm much better at it when nobody's watching, which I don't think is how it's supposed to work." },
    },
    trust = {
      { id = "tr_1", text = "Bolvar, always, because he's never once lied to me, even when I wanted him to. And the Archbishop, because he listens to the end before he answers." },
      { id = "tr_2", text = "Master Shaw, I think, though he frightens me a little. He told me once that his job is to distrust everyone so that I don't have to, which was nice of him, in a way." },
      { id = "tr_3", text = "I'm still working out the nobles, so I'd say none of them yet. The ones who smile the most at me are the ones who never write to Westfall." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the people at court who agree with everything. My father used to say that a man who never argues with you is usually arguing with you somewhere else." },
      { id = "wo_2", text = "The guards say the Stockade is still full of rioters, and nobody will tell me why we haven't put it down. Please don't go near it alone, even if they ask you to." },
      { id = "wo_low", when = { maxLevel = 20 }, text = "Watch the roads to Westfall, because the soldiers say the farms there belong to the Defias now. I'd hate for you to get hurt before you come back to tell me things." },
    },
    worries = {
      { id = "wy_1", text = "I worry that my father won't recognise me when he comes home, because I'm taller now and I've started saying things the way Bolvar does. What if he wanted me to stay the way I was?" },
      { id = "wy_2", text = "I worry that I'll make a mistake at council and people far away will be hungry because of it. Bolvar says that's what a crown is, and I don't think I like crowns very much." },
      { id = "wy_3", text = "Sometimes I dream the ship comes back empty, and I wake up and can't tell anyone, because a king isn't supposed to be frightened. I'm telling you, though." },
    },
    hopes = {
      { id = "hp_1", text = "More than anything, I want my father to come home and take the crown back, and then I can go to the Darkmoon Faire like a normal boy. I'd watch the fire juggler all day." },
      { id = "hp_2", text = "When I'm grown, I'd like it if nobody in Westfall had to be a Defias just to eat. I don't know how to do that yet, but I'm writing ideas down in a book." },
      { id = "hp_3", text = "I'd like to meet Thrall one day and ask him how his people changed. If orcs can change, then anybody can, and that seems important to know." },
    },
    favor = {
      { id = "fv_1", text = "Would you write down what you see out there and tell me? Everyone at council only tells me about money, and I want to know what the world actually looks like." },
      { id = "fv_2", text = "If you ever hear anything about my father's ship, anything at all, please come straight to me before you tell anyone else. I promise I'll be brave about it." },
    },
    friendship = {
      { id = "fr_1", text = "I do, {name}, and I don't have very many, because people are always being my servant or my teacher instead. You're the first one who's just been my friend." },
      { id = "fr_2", text = "Yes, and when I'm grown up and properly king, I'm going to remember it. Bolvar says kings should remember their friends, so I've written your name down already." },
      { id = "fr_light", when = { alignment = { axis = "light", min = 40 } }, text = "Of course I do. The Archbishop says the Light gathers people together who need each other, and I think that's what happened with us." },
    },
    never_told = {
      { id = "nt_1", text = "The night my father left, I was cross with him because he wouldn't take me, and I didn't say goodbye properly. I've never told anyone, not even Bolvar, because I don't want it to be the last thing." },
      { id = "nt_2", text = "I touched the Tome of Divinity when Duthorian Rall wasn't looking, and it felt warm, like a hand. I've never told anyone, because I don't know whether it meant anything, and I'm a bit afraid it did." },
    },
    grievance = {
      { id = "gv1", text = "I don't like saying this, and I know I'm supposed to be fair to everyone, but you've made it very hard. Bolvar says a king should say so plainly, so I am." },
      { id = "gv_wronged", when = { grudge = "wronged" }, text = "You talked to me like I was just a little boy playing at being king. I know I'm young, but I'm still trying, and that hurt." },
      { id = "gv_values", when = { grudge = "values" }, text = "I've heard what you do when you think nobody important is watching. Archbishop Benedictus says the Light is in everyone, but I'm having trouble finding it in you." },
      { id = "gv_town", when = { grudge = "town" }, text = "The guards and the servants talk about you when they think I can't hear. None of them say anything nice, and I listen to the guards." },
    },
    amends = {
      { id = "am1", text = "Be kind to someone who can't do anything for you, and don't tell me about it. I'll find out anyway; people tell me things." },
      { id = "am_wronged", when = { grudge = "wronged" }, text = "Just talk to me like a person, the way you would if I weren't king. That's all, really." },
    },
    spite = {
      { id = "sp1", text = "I think my father wouldn't have liked you. I'm sorry, but you asked, and he always said a king shouldn't lie." },
      { id = "sp_values", when = { grudge = { worst = "values" } }, text = "I think you're the kind of person the statues in the Valley of Heroes are there to remind us not to be. That's a horrible thing to say, and I meant it." },
    },
    _gated = {
      { id = "gt1", text = "Bolvar says I'm not to talk about that with people the crown doesn't know well yet. I'm sorry, but I did promise him." },
      { id = "gt2", text = "I'd like to tell you, only I don't really know you yet, and a king has to be careful who he tells things to." },
    },
    varian = {
      { id = "tp_varian", text = "My father went to Theramore to make peace and never got there, and nobody will tell me what happened to his ship. Bolvar says he'll come home, and I say it too, every night, so it stays true." },
      { id = "tp_varian2", when = { disposition = { min = 65 } }, text = "Sometimes I go into his study and sit in his chair, just to see the room the way he saw it. I'm not supposed to, so please don't tell Bolvar, though I think he knows." },
    },
    bolvar = { { id = "tp_bolvar", text = "Bolvar runs the kingdom until I'm old enough, and he's very patient with me, even when I ask too many questions. He used to be a paladin in Lordaeron, and he still prays like one, every morning before council." } },
    prestor = { { id = "tp_prestor", text = "Lady Prestor says I'm a good listener, and she sits beside me at council and tells me which lords are being silly. Everyone agrees with her, so she must be very wise, though she never laughs at anything." } },
    jaina = { { id = "tp_jaina", text = "Lady Jaina Proudmoore is a great sorceress, and she was a friend of my father's. She sent me a book about the stars once, and I've read it four times." } },
    thrall = { { id = "tp_thrall", text = "Thrall is the warchief of the orcs now, and Bolvar says he's not like the ones who burned Stormwind. I don't know how a whole people can change, but I'd like to ask him, if anyone ever let me." } },
    magni = { { id = "tp_magni", text = "King Magni came to visit when I was little and let me pull his beard, and he laughed so hard the windows shook. I'd like a beard like that, though Bolvar says I'll have to wait." } },
    valley_of_heroes = { { id = "tp_valley_of_heroes", text = "The statues in the Valley of Heroes are of people who saved the world, and I go and look at them when I'm feeling small. I wonder whether I'll have one someday, or whether you have to do something first." } },
    holy_light = { { id = "tp_holy_light", text = "Archbishop Benedictus teaches me about the Light every week, and he says it's in everyone, even people who are cross. I'm still looking for it in some of the council, but I'm trying." } },
    scourge = { { id = "tp_scourge", text = "Bolvar won't talk about the Scourge when I'm there, but I've heard the soldiers say the dead walk in Lordaeron. I had a nightmare about it once, and I didn't tell anybody but you." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "I've never been to the Darkmoon Faire, because a king can't just go to a faire, apparently. I've heard there's a man who juggles fire, and I'd give anything to see it." } },
    tyrande = { { id = "tp_tyrande", text = "Tyrande Whisperwind is the high priestess of the night elves, and she's thousands of years old. I asked if she remembered the beginning of the world, and the ambassador went very quiet." } },
    knows = {
      { id = "tp_knows", text = "I hear a lot at council, because everyone forgets I'm there. Ask me about any of it and I'll tell you, as long as it isn't a secret." },
      { id = "tp_knows_warm", when = { disposition = { min = 70 } }, text = "You can ask me about anything here, and I'll tell you the parts Bolvar skips, too." },
    },
    westfall = { { id = "tp_westfall", text = "I asked about Westfall at council and everyone went quiet, so that's how I know it's bad." } },
    defias = { { id = "tp_defias", text = "Bolvar won't say much about them when I'm in the room, but I hear anyway. I'm small, not deaf." } },
    tome_of_divinity = { { id = "tp_tome", text = "Duthorian Rall showed me the Tome once, and I wasn't allowed to touch it, though I touched it a little." } },
    _none = { { id = "tp_none", text = "I don't know, I'm afraid; I'm only ten. But I'll ask Bolvar for you, if you like." } },
  },
}
