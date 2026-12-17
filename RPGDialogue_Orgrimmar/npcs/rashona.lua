-- Rashona Straglash, Horde Cloth Quartermaster in Magar's Cloth Goods on the Drag. Voice: bibles/rashona.md
-- Brisk, practical and quietly fierce about who the cloth is for.
local P = RPGDialogueAPI:Pack("rpgd.orgrimmar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "rashona", id = TODO_NPC("Rashona Straglash"), name = "Rashona Straglash", title = "Horde Cloth Quartermaster",
  bible = "bibles/rashona.md", role = "questgiver", tier = "quest",
  communities = { "orgrimmar" }, temper = { "brisk" }, values = { "practical", "generous" },
  notices = { "craft", "purse" },
  impression = {
    first = "She thinks of the wounded and the poor before the donors.",
    third = "{name} met Rashona Straglash, the Horde's cloth quartermaster on the Drag, who gathers cloth for bandages and for Orgrimmar's needy.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are! Come in and mind the bolts. The healers ask after you, you know, because your cloth always arrives when it is needed most." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Set down what you've brought and I'll count it, and I'll count it twice, {class}, as I do for everyone now." },
    { id = "g_drag", text = "Mind the bolts of cloth on the floor, {class}. Every one of them will be bandages someday." },
    { id = "g_wool", when = { questActive = TODO_QUEST("A Donation of Wool") }, text = "Wool, is it? Set it on the table and I'll count it in front of you." },
    { id = "g_rune", when = { questDone = TODO_QUEST("A Donation of Runecloth") }, text = "Runecloth from you again, I hope. The healers never stop asking for it." },
    { id = "g_away", when = { away = 21 }, text = "You've been gone {away}, and the pile's gone down twice in that time. Bandages go fast in a city full of soldiers who think a sparring match isn't finished until somebody bleeds." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 10 }, text = "Look at you, carrying yourself like a veteran now. I hope you've been bleeding less than you used to, at least." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Folk on the Drag say you've been helping people out. I'd expect nothing less from someone who knows where the cloth goes." },
  },

  notice = {
    { id = "n_tailor", cat = "craft", when = { profession = { name = "Tailoring", min = 150 } },
      text = "You've got a tailor's hands, I can see the calluses. You know what good cloth is worth, then." },
    { id = "n_firstaid", cat = "craft", when = { profession = { name = "First Aid", min = 150 } },
      text = "You wrap bandages yourself, don't you? Then you know exactly how much cloth a bad day eats." },
  },

  start = "hello",
  nodes = {
    w2count = {
      lines = { { id = "w2ct_default", text = "A good bolt of wool makes forty, if the cutter is careful and doesn't let the apprentices near the shears. Forty bandages is a bad afternoon in Ashenvale, or a quiet week in the Valley of Honor, whichever comes first." } },
      choices = {
        { text = "And how many bolts come in each week?", next = "w2count2" },
        { text = "Forty seems like a great many.", next = "w2count2" },
        { text = "I'd like to talk about something else, Rashona.", next = "BACK" },
      },
    },
    w2count2 = {
      lines = {
        { id = "w2ct2_aid", when = { profession = "First Aid" }, text = "Never enough, and you'd know it better than anyone, since you wrap them yourself. Tell the healers in the field to bring the bloody ones back if they can be boiled, because a washed bandage is still a bandage." },
        { id = "w2ct2_default", text = "Never enough. I tell the healers in the field to bring the bloody ones back if they can be boiled, because a washed bandage is still a bandage, and the Horde can't afford to be proud about it." },
      },
      choices = { { text = "I'll bring you what I can.", next = "BACK" }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    rs_strange = {
      lines = { { id = "rs_strange_l", text = "A human banner from Southshore, still with its lion on it, which a grunt brought in thinking it would be funny. I cut it up for bandages and sent it to the Valley of Honor, so it's doing more good now than it ever did on a pole." } },
      choices = {
        { text = "Did the grunt laugh?", next = "rs_strange2" },
        { text = "A fitting end for an Alliance banner.", next = "rs_strange2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    rs_strange2 = {
      lines = { { id = "rs_strange2_l", text = "He laughed until I told him a wounded grunt would be wrapped in it, and then he went quiet. Cloth is cloth, {class}, and I don't care whose lion was on it so long as it stops the bleeding." } },
      choices = {
        { text = "Cloth is cloth. That's fair.", next = "BACK" },
        { text = "Can we turn to something else, Rashona?", next = "BACK" },
      },
    },
    rs_cities = {
      lines = { { id = "rs_cities_l", text = "They do, in Thunder Bluff and the Undercity both, and we send each other word of what's needed. The tauren never have enough wool, and the Forsaken never seem to need bandages, which I try not to think about too hard." } },
      choices = {
        { text = "Why don't the Forsaken need bandages?", next = "rs_cities2" },
        { text = "So the whole Horde shares its cloth.", next = "rs_cities2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    rs_cities2 = {
      lines = { { id = "rs_cities2_l", text = "They stitch themselves back together with thread, I'm told, and they ask for thread by the spool. So we send them thread, and they send us silk, and nobody asks the other how they use it." } },
      choices = {
        { text = "A strange trade, but a fair one.", next = "BACK" },
        { text = "And what does Thunder Bluff send you?", next = "rs_cities3" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    rs_cities3 = {
      lines = { { id = "rs_cities3_l", text = "Kodo-hide thread, which is the toughest I have ever worked, and blessings, which the tauren put on every bale. I've stopped laughing at the blessings, because their cloth never rots in the damp the way ours does." } },
      choices = {
        { text = "Tauren blessings seem to work.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Rashona Straglash, cloth quartermaster for the Horde. In the camps we bled through rags, so a simple donation of cloth goes a long way here; it makes garments and bandages, and the Horde never has enough of either." },
        { id = "h_lowlevel", when = { maxLevel = 40 }, text = "Rashona Straglash, cloth quartermaster. You're young for donating, {class}, but keep your scraps when you find them, and come back when your packs are heavy." },
        { id = "h_rune_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("A Donation of Runecloth"), days = 3 } },
          text = "The runecloth you brought went to the healers at the Valley of Honor this morning. They said it was the best weave they'd seen this season, and I didn't tell them it was yours, but I was proud of it." },
      },
      again = {
        { id = "h_again", text = "I've got counting to do, so if there's more, say it." },
        { id = "h_again2", text = "I can listen while I fold, so don't mind my hands." },
      },
      choices = {
        { text = "Who gets the cloth you collect?", next = "who" },
        { text = "Why not just buy cloth from the goblins?", next = "goblins" },
        { text = "What's in it for the donors?", next = "donors" },
        { text = "I'm a tailor. What do you need most?", next = "tailor", when = { profession = "Tailoring" } },
        { text = "I have cloth to give.", next = "BUSINESS" },
        { text = "What's the strangest cloth anyone's donated?", next = "rs_strange" },
        { text = "Do the other capitals collect cloth too?", next = "rs_cities" },
        { text = "How many bandages does a bolt of cloth make?", next = "w2count" },
        { text = "For the Horde.", next = "END" },
      },
    },
    who = {
      lines = { { id = "w_default", text = "Bandages go to the healers and the barracks, and garments go to whoever needs them most. There are orcs in this city who came out of the internment camps with nothing, and trolls who left the isles with less, and winter on the Drag is colder than people think." } },
      choices = {
        { text = "People still need help, years after the camps.", next = "camps" },
        { text = "Can we turn to something else, Rashona?", next = "BACK" },
      },
    },
    camps = {
      lines = { { id = "c_default", text = "Some of them came out of those camps young and never learned a trade, so they've got their freedom and not much else. The Warchief freed them, and the rest is up to the rest of us." } },
      choices = {
        { text = "Then I'll give what I can.", next = "camps_end" },
        { text = "They should learn to provide for themselves.", next = "camps_end" },
      },
    },
    camps_end = {
      big = true,
      lines = { { id = "ce_default", text = "They will, in time, and plenty already have. But you don't teach a cold orc to sew by leaving him cold, so I give him a shirt first and a needle second." } },
      choices = {
        { text = "A shirt first. That's the right order.", next = "BACK", reply = "You understand it, then, and that's rarer than good wool in this city. Warm hands learn faster than cold ones, every time.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Charity makes people soft. A needle first.", next = "BACK", reply = "Soft? I've seen what cold does to an orc who came out of the camps, and soft is the least of it. Give me a shirt first, and I'll show you how hard they work after.", fx = { align = { light = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    goblins = {
      lines = { { id = "g_default", text = "Have you seen goblin prices, {class}? The Horde's purse isn't bottomless. Every bolt you donate is a bolt the quartermasters don't have to haggle for." } },
      choices = { { text = "Goblin prices. Say no more. Something else.", next = "BACK", fx = { learn = { "steamwheedle" } } } },
    },
    donors = {
      lines = { { id = "d_default", text = "Recognition, mostly, and I make sure the city knows whose cloth it was. Orgrimmar remembers the ones who gave, and it remembers the ones who could have and didn't." } },
      choices = {
        { text = "I'd give without anyone knowing.", next = "BACK", reply = "A better heart than most who come to my door, that is. I'll keep your name to myself, if that's what you want.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "If I give, I want it known.", next = "BACK", reply = "Then give, and I'll see that Orgrimmar knows it. Pride's a fine reason to clothe a cold orc.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    tailor = {
      lines = { { id = "ta_default", text = "Runecloth, always runecloth, because it holds a bandage tight and doesn't fray in the heat. But a tailor knows the scraps matter too, so don't throw away your wool just because you've moved on to finer things." } },
      choices = { { text = "I'll save my scraps for you.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I sew, I count, and I make sure the cloth goes where the Horde bleeds. That's all the story there is, and it's enough." } },
    advice = { { id = "tp_ad", text = "Carry spare bandages. The grunt bleeding next to you will never have brought his own." } },
    scourge = { { id = "tp_scourge", text = "The Scourge's plague is spreading in the north, and the wounded keep coming in from everywhere. I collect cloth for all of them, and it's never enough." } },
    forsaken = { { id = "tp_forsaken", text = "The Forsaken don't need bandages, which is a mercy. They do need clothes, though, and some of them have forgotten how to sew." } },
    thrall = { { id = "tp_thrall", text = "The Warchief wants the cloth to go where it's needed most, and I make sure it does, even when the donors grumble. A leader who thinks of the poor deserves a collector who does the same." } },
    _none = { { id = "tp_none", text = "Couldn't tell you, grunt. Ask me about cloth and I'll talk your ear off." } },
  },
}
