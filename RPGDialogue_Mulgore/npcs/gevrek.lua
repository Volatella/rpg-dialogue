-- Camp Gev'rek: the Windshapers' camp in Mulgore. Voice: bibles/mulgore.md
-- Skyborne facts ONLY from the brief (§10). Where the brief is silent, she stays vague.
local P = RPGDialogueAPI:Pack("rpgd.mulgore")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "ayessa", id = TODO_NPC("Ayessa Dawnsinger"), name = "Ayessa Dawnsinger",
  bible = "bibles/mulgore.md", role = "noble", tier = "major",
  communities = { "gevrek" }, temper = { "steady" }, values = { "loyal", "devout", "proud" },
  likesTone = "polite", private = { "two_orders" },
  spiritSensitive = true,
  notices = { "race", "class", "lock_shadow", "lock_pact" },
  impression = {
    first = "She is determined the tauren never regret welcoming her people.",
    third = "{name} met Ayessa Dawnsinger, leader of the Windshapers at Camp Gev'rek in Mulgore.",
  },

  greetings = {
    { id = "g_winds", text = "Winds be with you. You're welcome at Gev'rek, as long as you come in peace." },
    { id = "g_skyborne", when = { race = "Skyborne" }, text = "Winds be with you, child of the isle. The ground still feels strange under your feet, doesn't it?" },
    { id = "g_back", when = { metBefore = true }, text = "You've come back to us. Sit, and tell me what the land below the sky taught you." },
  },

  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID", race = "Skyborne" },
      text = "A druid. There are few of you among us. The Cenarion Circle will want to know you; let them, but remember it was the elements that raised you." },
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "You've walked the elemental trials; I can see it in how you stand, and that is good." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Thunder Bluff opened its gates to us. We won't forget that, and we won't make the tauren regret it." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The elements in this camp have drawn back from you like water from a hot stone, and my Windshapers have stopped their chant to listen. The Earthen Ring taught us to hear what the world is saying, and right now it is saying something about you." },
    { id = "n_lock_pact", cat = "lock_pact", when = { aura = { 6307, 7804, 7805, 11766, 11767 } },
      text = "There's a fever in your blood that no sickness put there, the heat of some small fire-thing, and the spirits around me can feel it burning. Whoever bound you into that pact, I hope they paid for it themselves." },
  },

  start = "hello",
  nodes = {
    op_horde = {
      lines = {
        { id = "oph_q", text = "I'm grateful to the Horde every day, and I'll not pretend otherwise. But I still don't know it the way you do, so tell me: what do you think the Horde truly is?" },
        { id = "oph_q_ally", when = { faction = "Alliance" }, text = "You're of the Alliance, so your eyes see the Horde from the other side of the fence, and those are the eyes I most want to borrow. What do you think of the Horde that took us in?" },
      },
      choices = {
        { text = "A family of exiles who chose each other. That's its strength.", next = "op_horde_r1", fx = { affinity = 2, align = { order = 1 }, opinion = { horde = "kin" } } },
        { text = "An army first. Don't mistake its kindness for anything softer.", next = "op_horde_r2", fx = { align = { order = -1 }, trait = { skeptical = 1 }, opinion = { horde = "army" } } },
        { text = "Dangerous company. I'd keep the Windshapers a little apart.", next = "op_horde_r3", fx = { affinity = -1, opinion = { horde = "dangerous" } }, when = { faction = "Alliance" } },
        { text = "The Horde gave my people a home too. You'll find it worthy.", next = "op_horde_r4", fx = { affinity = 1, opinion = { horde = "kin" } }, when = { race = { "Tauren", "Orc", "Troll", "Scourge" } } },
        { text = "I'd sooner you judged it for yourself, Elder.", next = "BACK" },
      },
    },
    op_horde_r1 = {
      lines = {
        { id = "op_horde_r1", text = "Then the Windshapers chose well, and I'll tell my people so when they doubt it. Thank you for that." },
      },
      choices = {
        { text = "Let me take this another way, Elder.", next = "BACK" },
      },
    },
    op_horde_r2 = {
      lines = {
        { id = "op_horde_r2", text = "I've seen the axes, so I don't mistake them, but I've also seen Baine carry water for my elders. It's both, I think, and that's what makes it strange." },
      },
      choices = {
        { text = "I have another question for you, Elder.", next = "BACK" },
      },
    },
    op_horde_r3 = {
      lines = {
        { id = "op_horde_r3", text = "We were apart once, on Skywall, and the winds left us anyway. I'll not choose to be alone again, though I thank you for the warning." },
      },
      choices = {
        { text = "I'd like to talk about something else, Elder.", next = "BACK" },
      },
    },
    op_horde_r4 = {
      lines = {
        { id = "op_horde_r4", text = "That's twice now someone born to it has told me so. I'm beginning to believe it, which is more than I could say on the day we landed." },
      },
      choices = {
        { text = "I have another question for you, Elder.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "The elements came first for my people, and the Light is a stranger to us. But we came to the Horde with our own odd gifts and were given a place to stand, and I would offer you the same welcome the tauren offered us." } },
      choices = {
        { text = "Then I'll honour that welcome, and earn it.", next = "BACK", reply = "Halfway to earning it already, and I will tell the camp so. They worry the tauren will tire of us, and you give me something better to tell them.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I've earned my place already, Ayessa.", next = "BACK", reply = "Perhaps you have, and I will not count anyone's deeds for them. Still, the tauren were not obliged to take us in, and I like to remind myself of that each morning.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "We have those who ask the wind to carry sickness away, and sometimes it listens, though it is a fickle healer. Your way seems steadier to me, and I would be grateful if you shared a little of it with Gev'rek's young ones." } },
      choices = {
        { text = "Gladly, Elder. Healing should be shared.", next = "BACK", reply = "Thank you, and the young ones will thank you too, once they stop staring. The wind has been a fickle healer this season.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "My faith isn't for sharing with outsiders, Elder.", next = "BACK", reply = "Then I will not ask again, and I hope I gave no offence. We are new here, and still learning which doors open and which do not.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else, Elder.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "We need friends more than we need blades, but a friend with a blade is welcome at Gev'rek. The plains are new to us, and the gnolls and the goblins do not care whose guests we are, so a warrior who stands with us honours the welcome Thunder Bluff gave us." } },
      choices = {
        { text = "I'll stand with Gev'rek, Elder, as the Horde does.", next = "BACK", reply = "Welcome to our fire, then, and the gnolls will learn to think twice about Gev'rek. The tauren gave us this ground, and we would keep it well.", fx = { align = { honor = 1 } } },
        { text = "Your people should learn to guard themselves, Elder.", next = "BACK", reply = "We are learning, and quickly, I promise you that. But no people stands alone on new ground, as the tauren taught us when they took us in.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Very strange, and very beautiful. The kodo walk so slowly that the young ones laughed at first, until they saw one charge, and now they watch the herds with as much respect as any tauren, which is a lesson I hope we keep." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Very strange, and very beautiful. Your {pet} is a fine creature. The young ones will want to follow it about the camp, and I hope you'll forgive them." },
      },
      choices = {
        { text = "Respect the herds, and the plains will welcome you.", next = "BACK", reply = "That is the lesson I hope we never forget. The plains have been kinder to us than we had any right to expect.", fx = { align = { honor = 1 } } },
        { text = "The herds are food, Elder. That's all they are.", next = "BACK", reply = "To you, perhaps, and I will not argue with how you hunt. But the tauren taught us otherwise, and I think they were right.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "We do not, because the wind answers us as a friend and not as a tool, and I would rather not say more of our ways than that. The Horde's mages have been kind to us, though, and I would only ask that you be careful with fire on these plains, which we owe to the tauren." },
      },
      choices = {
        { text = "I'll be careful, Elder. Mulgore is the tauren's gift to you.", next = "BACK", reply = "It is, and I am grateful you see it so. The tauren have been patient with us, and I would not have them regret it.", fx = { align = { order = 1 } } },
        { text = "My magic is my own affair, Elder.", next = "BACK", reply = "It is, and I would never ask you to change it. I only ask about the fire, because the grass here is not ours to burn.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else, Elder.", next = "BACK" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "We fear what we don't understand, and we don't understand the things you call, though the orcs have told us their story. Gev'rek owes Thunder Bluff its welcome, so I would ask you to keep your companion out of our camp, out of respect for them and for us." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "We fear what we don't understand, and the Gev'rek hunters have gone still and silent since your demon walked into camp. They owe Thunder Bluff their welcome, so I'd ask you to take it back to the edge of the trees, out of respect for them and for us." },
      },
      choices = {
        { text = "I'll keep it out of your camp, Elder.", next = "BACK", reply = "Thank you, and Gev'rek thanks you, though the young ones will still stare. Come to us without it, and you will be welcome.", fx = { align = { order = 1 } } },
        { text = "Your people will have to get used to me. Eventually.", next = "BACK", reply = "They may, in time, but I would rather they never had to. Gev'rek is a guest on tauren ground, and I will not have them shamed by us.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin. The Windshapers know something about being strange in the Horde, so I will not stare. Much." },
        { id = "h_default", key = true,
          text = "I'm Ayessa Dawnsinger, and I lead the Windshapers. The Earthen Ring answered when we called, and the Horde gave us a place to stand." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde", ["not"] = { race = "Skyborne" } }, text = "A warrior. The Horde gave us a place to stand, and its warriors are the reason that place stays standing." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde", ["not"] = { race = "Skyborne" } }, text = "A hunter, with a beast that walks beside you. These plains hold creatures I'm still learning to name." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde. The Windshapers pray to the winds and not to gods, but Mulgore has taught me that the Horde holds many faiths, and I would understand yours." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde", ["not"] = { race = "Skyborne" } }, text = "A mage, at Gev'rek. My people shape the wind, so we know a little of what it is to bend the world, and to be careful when we do." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde", ["not"] = { race = "Skyborne" } }, text = "I'll speak plainly, as I try to with everyone: the wind goes still around you, and my people notice." },
        { id = "h_windshaper", when = { origin = "skyborne_windshaper" }, text = "You passed the trials and took the sapta before we left the isle, and you came down with us anyway. The winds that sheltered us are gone, but Gev'rek is full of people who swore to them, and you're one of the few who still says the oath aloud." },
      },
      choices = {
        { text = "Why did your people leave their home?", next = "skywall" },
        { text = "What do the Windshapers believe?", next = "believe" },
        { text = "Did all your people come to the Horde?", next = "order" },
        { text = "I've begun the trials, Elder. The elements answer me.", next = "shaman", when = { race = "Skyborne", class = "SHAMAN" } },
        { text = "I chose the blade over the trials. Is that a failing?", next = "warrior", when = { race = "Skyborne", class = { "WARRIOR", "ROGUE", "HUNTER" } } },
        { text = "I'm a druid. Does that set me apart from the Windshapers?", next = "druid", when = { race = "Skyborne", class = "DRUID" } },
        { text = "The Earthen Ring trained me too.", next = "ring", when = { race = { "Orc", "Troll", "Tauren" }, class = "SHAMAN" } },
        { text = "How do I honor winds that aren't here anymore, Elder?", next = "xhonor", when = { origin = "skyborne_windshaper" } },
        { text = "The Windshapers could use a few warriors, Elder.", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde", ["not"] = { race = "Skyborne" } } },
        { text = "The beasts of the plains must be strange to your people.", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde", ["not"] = { race = "Skyborne" } } },
        { text = "Do the Windshapers have healers of their own, Elder?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "I'd guess the Windshapers practise the arcane too.", next = "xmage", when = { class = "MAGE", faction = "Horde", ["not"] = { race = "Skyborne" } } },
        { text = "Your people seem to fear what follows me, Elder.", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde", ["not"] = { race = "Skyborne" } } },
        { text = "Do the Windshapers find the Light strange, Ayessa?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "My skysight dims each season, Elder. I fear the day it's gone.", next = "xorig_totem", when = { origin = "skyborne_gevrek_totem_keeper" } },
        { text = "Winds be with you.", next = "END", fx = { affinity = 1, standing = { gevrek = 1 } } },
      },
      again = {
        { id = "h_again", text = "The wind is gentle today, and so is my patience." },
        { id = "h_again2", text = "Gev'rek keeps no secrets from its friends, or few, and the ones it keeps are mostly about whose turn it is to haul water." },
      },
    },
    xorig_totem = {
      lines = {
        { id = "xto_default", text = "So do I, and I am older than you, so I will likely meet that day first. Until then you'll tend the totems as if you could see every spirit around them, because a totem doesn't need our eyes to stand. Will you keep them for me, even blind?" },
      },
      choices = {
        { text = "Even blind, Elder.", next = "BACK", fx = { affinity = 2, standing = { gevrek = 1 } } },
        { text = "I'll try, but I won't pretend it doesn't frighten me.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    shaman = {
      big = true,
      lines = {
        { id = "sh_default", text = "The wind, is it? You carry the oldest thing we brought down from the sky. Our patrons fell silent, but the elements did not, and every Windshaper who learns to hear them is proof that the wind didn't abandon us entirely." },
      },
      choices = {
        { text = "I'll serve the elements, as our people always have.", next = "BACK", reply = "Then the wind is glad of you, and so am I. Every Windshaper who hears it is a promise kept to those who came before.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "The spirits left us once. I'll trust my own strength.", next = "BACK", reply = "I understand that, more than I would like to admit. But the elements did not leave us, only our patrons did, and I would ask you not to confuse them.", fx = { affinity = -1, align = { order = -1 } } },
        { text = "Why did the spirits go silent?", next = "shaman_silent" },
      },
    },
    shaman_silent = {
      lines = { { id = "ss_default", text = "I don't know, and anyone who tells you they know is guessing. They would never speak of the Windlord, and then one day they didn't speak at all. Listen hard down here, child, because the answer may be in the ground as easily as in the sky." } },
      choices = { { text = "I'll listen.", next = "BACK", fx = { affinity = 1, learn = { "al_aketh" } } } },
    },
    warrior = {
      lines = {
        { id = "wa_default", text = "No failing at all. The Peacekeepers carried blades on the isle, and Gev'rek needs blades as much as totems. Keep the camp safe while our shamans listen; that is its own kind of devotion." },
        { id = "wa_recruit", when = { origin = "skyborne_empyrean_recruit" },
          text = "You trained with the Empyrean Blades, didn't you? They guarded the Shal'nan once. Here there's no Shal'nan to guard, only us, and we're grateful." },
      },
      choices = { { text = "Then I'll guard the camp.", next = "BACK", fx = { affinity = 2, standing = { gevrek = 1 } } } },
    },
    druid = {
      lines = {
        { id = "dr_default", text = "It does, a little, and I won't hide it. The elements raised you, but something in you answers the green as well, and the tauren druids here will understand that part better than I can." },
        { id = "dr_nightclaw", when = { origin = "skyborne_nightclaw" },
          text = "Nightclaw, from Shadowgale. They kept to themselves on the isle, and you'll be tempted to do the same here, so don't. The Horde trusts what it can see." },
      },
      choices = {
        { text = "I'll walk both paths, Elder.", next = "BACK", reply = "Then walk them carefully, and listen to both voices. The tauren druids will help with the green, and the wind will always know where you are.", fx = { affinity = 2, align = { order = -1 } } },
        { text = "I'm a Windshaper first, and always will be.", next = "BACK", reply = "Then the wind will be glad of you, and you will always have a home at Gev'rek. Still, the green has its own wisdom, if you ever want it.", fx = { affinity = 2, align = { order = 1 } } },
      },
    },
    ring = {
      lines = {
        { id = "ri_default", text = "Then we owe your teachers our home. The Earthen Ring answered when the sky was falling around us, and I'll never forget that. Sit with our initiates, if you'd like; they've only ever known one sky's spirits, and they could use another view." },
        { id = "ri_tauren", when = { race = "Tauren" },
          text = "A tauren shaman! Your people taught us how the Earth Mother is honored here, and our initiates have taken to it more readily than I expected. They ask me why the ground here hums at night, and I tell them to ask you." },
      },
      choices = { { text = "I'd be glad to sit with them.", next = "BACK", fx = { affinity = 2, standing = { gevrek = 1 } } } },
    },
    xhonor = {
      big = true,
      lines = {
        { id = "xho_default", text = "The tauren taught me an answer without meaning to. They thank the Earth Mother for every kodo and every stalk of grain, though she never thanks them back, so I've started thanking the wind for every breeze over the plateau, whether it's ours or not. Would you call that faith, or habit?" },
      },
      choices = {
        { text = "Faith. A debt honored in silence is still honored.", next = "BACK", reply = "Then I am not so foolish as I feared, and I will keep thanking it. Perhaps the debt is honoured simply by not forgetting it.", fx = { affinity = 2, align = { light = 1 }, trait = { pious = 1 } } },
        { text = "Habit, and a comfortable one. The debt died with them.", next = "BACK", reply = "Maybe it did, and maybe I only keep it because it comforts me. Still, a comfortable habit is no bad thing for a people far from home.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "I'd like to talk about something else, Elder.", next = "BACK" },
      },
    },
    skywall = {
      big = true,
      lines = {
        { id = "s_default", text = "The spirits who sheltered us fell silent, and the isles began to drift apart. Then the Al'Aketh lit their beacon, and we left before the Windlord could answer it." },
      },
      choices = { { text = "That must have been hard.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 }, learn = { "al_aketh" } } } },
    },
    believe = {
      lines = {
        { id = "b_default", text = "The four elements, and a debt to the wind that carried us. Our initiates pass the trials and take the sapta. The rest you learn by walking it." },
      },
      choices = {
        { text = "How do the Windshapers see the Horde, Elder?", next = "op_horde" },
        { text = "I'd like to learn.", next = "BACK", reply = "Then come to the camp and walk with us a while, and the rest will follow. The wind on this hill is a gentle first teacher.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "The elements don't need my worship, and I don't need theirs.", next = "BACK", reply = "Perhaps they do not, and the wind will not mind either way. Still, Gev'rek will welcome you, worship or no.", fx = { align = { light = -1 } } },
      },
    },
    order = {
      lines = {
        { id = "o_default", text = "The High Order didn't. They went to the Kirin Tor, and we went to the Earthen Ring. Some of what lies between us is old, and some of it is fresh graves. Don't ask me to pretend otherwise." },
      },
      choices = { { text = "I won't.", next = "BACK", fx = { affinity = 1, learn = { "two_orders" } } } },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "That's kindly said, and I'll carry it back to my people, who need kind words more than I do. Winds be with you for it." },
        { id = "s2", text = "We came to this land as strangers, and every warm word still surprises me. Thank you; I'll not forget who spoke it." },
      },
      fail = {
        { id = "f1", text = "The wind spirits taught me to listen for what's under a voice, and under yours I hear something being asked for. Say it plainly, and we'll get on better." },
        { id = "f2", text = "My people can't afford a leader who's easily flattered, not with so much still to prove down here. I'd rather have your honesty." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! On the isle the elders would have sent you to fast for that, but I find I'd rather laugh. It's good to be teased like kin and not handled like a guest." },
        { id = "s2", text = "You've a bold tongue, and you use it on me as you might on one of your own. That's a kind of welcome, and I'll take it as one." },
      },
      fail = {
        { id = "f1", text = "I've given the tauren no cause to regret us, and I'll give you none either, but I won't be mocked in my own camp. Mind your words at Gev'rek." },
        { id = "f2", text = "My people crossed more than you know to stand on this ground, and they did it without your leave. Keep your scorn for someone who's earned it." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "I feel that as I'd feel a storm front coming over the plain, and I know better than to stand against one. Speak, and I'll listen with care." },
        { id = "s2", text = "The wind's gone still around you, and it doesn't do that lightly. I've no wish for a quarrel, so tell me what you need." },
      },
      fail = {
        { id = "f1", text = "I've walked the elemental trials and stood in winds that would strip the hide from you, so a hard voice at my fire doesn't shake me." },
        { id = "f2", text = "You came in peace or you came by mistake, and either way you'll not frighten the Windshapers from the home we were given. Sit down, or go." },
      },
    },
  },
  confides = {
    { id = "cnf_1", text = "The goblins of the Venture Company send a scout to the ridge above Gev'rek every few nights, and he counts our tents before he slips away." },
    { id = "cnf_2", text = "There is a windstone in the hills north of Gev'rek that my Windshapers have not yet tamed, and the spirit bound there grows restless when strangers pass." },
    { id = "cnf_3", text = "Some of our own elders still keep their sky-charms packed and ready, as if we might go back, and they meet at the eastern edge of camp after dark." },
  },
  blurts = {
    { id = "bl1", text = "Not every elder at Gev'rek wanted to come down from the sky, and some of them still say we should have stayed with the isle. I have never told Thunder Bluff how close that vote was." },
    { id = "bl2", text = "The Al'Aketh were never all accounted for when we left the isle, and I lie awake wondering whether any of the grey robes followed us down." },
    { id = "bl3", text = "The goblins at the Venture Company mine in the north hills have been watching Gev'rek since the day we arrived. I don't believe it is our welfare they are counting." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "I think the winds carry you well, {name}, and they do not carry everyone so kindly. The spirits around Gev'rek have grown easy in your presence." },
      { id = "rg_2", when = { fondness = "earned" }, text = "You have helped my people find their footing on the ground below the sky, and we owe you more than words. I will not forget it." },
      { id = "rg_3", when = { fondness = "tone" }, text = "You speak to me with courtesy, and that means much to a people who are still strangers here. Thank you for it." },
      { id = "rg_al", when = { alignment = { axis = "order", min = 30 } }, text = "You keep faith with your oaths, and the elements respect such constancy. So do I, for my people live by our debt to the wind." },
    },
    confide = {
      { id = "cf_1", text = "Some nights I stand at the edge of Gev'rek and look up, and I wonder whether we were right to come down. The ground is kind, but it is not home yet." },
      { id = "cf_2", text = "Our debt to the wind spirits is heavier than we tell the tauren. We paid it once to leave the isle, and the winds have not yet said they are satisfied." },
    },
    trust = {
      { id = "tr_1", text = "Trust the High Chieftain, who opened his gates to us when he owed us nothing. Trust the Earthen Ring, who answered when we called." },
      { id = "tr_2", text = "Be wary of anyone who speaks for the High Order, {name}, whatever robe they wear. Our quarrel is old, and not all of it has stayed in the sky." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the goblins of the Venture Company mine in the north hills. They have watched Gev'rek since the day we arrived, and I do not think they mean us well." },
      { id = "wo_2", text = "If you find a windstone that hums when you near it, do not touch it without a Windshaper beside you. The spirits bound there do not forgive carelessness." },
    },
    worries = {
      { id = "wy_1", text = "I worry that the Al'Aketh followed us down, and that one day they will walk into Gev'rek with smiles and grey robes. I have no proof, only a feeling in the wind." },
      { id = "wy_2", text = "I worry the tauren will tire of us if we stay strangers too long. Hospitality is a gift, and gifts can be taken back." },
    },
    hopes = {
      { id = "hp_1", text = "I hope my people come to love this land as the tauren do, and that our children never long for the sky. That would be the truest homecoming." },
      { id = "hp_2", text = "I hope to see our debt to the winds paid in full, so that the Windshapers can sing again without fear. The elements have been patient with us." },
    },
    favor = {
      { id = "fv_1", text = "Speak kindly of the Windshapers in Thunder Bluff when you pass there. A good word from a friend opens more doors than any envoy." },
      { id = "fv_2", text = "If you see grey robes anywhere in Mulgore, tell me at once. I would rather be warned of nothing than surprised by something." },
    },
    friendship = {
      { id = "fr_1", text = "I do, {name}. You were among the first on the ground to welcome us, and the winds remember who held out a hand." },
      { id = "fr_2", when = { fondness = { best = "earned" } }, text = "You have given my people your help and your trust, and among the Windshapers that is how friendship is made. Winds be with you, friend." },
    },
    never_told = {
      { id = "nt_1", text = "When we voted to leave the isle, I cast the deciding voice, and I have never told my people. If coming down was a mistake, it is mine alone." },
      { id = "nt_2", text = "Sometimes, when the wind blows from the west, I hear voices I left behind in the sky. I tell my people it is only the spirits, but I know whose voices they are." },
    },
    grievance = {
      { id = "gv1", text = "I gave you the welcome of Gev'rek, and you have not honoured it. I will say no more than that, because I would rather not speak ill of a guest." },
      { id = "gv_values", when = { grudge = "values" }, text = "The winds go quiet around people who live as you do, and my Windshapers notice. I cannot pretend I don't notice it too." },
      { id = "gv_wronged", when = { grudge = "wronged" }, text = "You spoke to me as if my people were beggars at Thunder Bluff's door. We came down from the sky with nothing, but we did not come without our pride." },
      { id = "gv_town", when = { grudge = "town" }, text = "My people talk at the fires, and none of them speak well of you. I listen to my people, because they are all I have left of Skywall." },
    },
    amends = {
      { id = "am1", text = "Come to Gev'rek in peace, and keep coming, and let the camp see it. Trust is a slow wind, but it does turn." },
      { id = "am_wronged", when = { grudge = "wronged" }, text = "Speak to us as you would speak to any tauren of the plains. That is all we have ever asked of anyone down here." },
    },
    spite = {
      { id = "sp1", text = "I think you are the kind of storm my people fled from, loud and careless and sure of itself. We have weathered worse, but I would rather not weather you." },
      { id = "sp_values", when = { grudge = { worst = "values" } }, text = "I think the winds were right to fall still when you walked in. They have always been wiser than I am about people." },
    },
    _gated = {
      { id = "gt1", text = "That's a matter for my own people, and for friends who've proven themselves to us. You may become one, but you aren't yet." },
      { id = "gt2", text = "I'll not speak of that with you today. Some of what we carried from the isle isn't mine to hand to a stranger." },
    },
    two_orders = { { id = "tp_orders", text = "Sacred sites, old wrongs and new deaths. We'll speak of it another day, but not today." } },
    al_aketh = { { id = "tp_aketh", text = "Grey robes and shaved heads. If you ever see them on this side of the sky, tell me before you tell anyone else." } },
    windstones = { { id = "tp_windstones", text = "Power and coin both, on the isle. Down here they're a reminder of home, mostly." } },
    cenarion_circle = { { id = "tp_circle", text = "Our druids feel a pull toward them, and I won't stand in the way; the elements are generous enough to share." } },
    centaur = { { id = "tp_centaur", text = "The centaur raided the wandering tauren for generations, and my people have heard the stories at every fire. Thunder Bluff gave us shelter from all that, and we do not forget it." } },
    cairne = { { id = "tp_cairne", text = "Cairne gave the Windshapers a place in Mulgore when we had nowhere else to go. I owe him more than I can say, and I mean to repay it with loyalty." } },
    earth_mother = { { id = "tp_earth_mother", text = "The Earth Mother is the land, and the Windshapers have always listened to her through the wind. We hear her clearly here, more clearly than we ever did in the sky." } },
    the_elements = { { id = "tp_the_elements", text = "The wind spirits are our oldest friends, and they carried us down from the sky when the isle itself was failing. We still follow them, though now we follow them across the plains." } },
    _none = { { id = "tp_none", text = "I don't know. Down here, there's so much I don't know yet." } },
  },
}

-- Muln Earthfury: leader of the Earthen Ring, at Gev'rek with the Windshapers (Forever).
-- warcraft.wiki.gg Forever section: Ayessa called on him when her island in Skywall was failing; through him
-- the Windshapers joined the Earthen Ring and the Horde; he and Ring forces went to Skywall against Rohash.
-- Gloomrise (a tauren burial ground) is beset by spiders whose venom raises the dead; "The Broodmother"
-- (Valraxx, a red-skinned night elf druid turned spider, serving a "Wild King" in a "Pact"); "A Darker Truth"
-- (he will ask the Cenarion Circle). Everything beyond that he does not know, and says so.
P:NPC {
  key = "muln_earthfury", id = TODO_NPC("Muln Earthfury"), name = "Muln Earthfury", title = "The Earthen Ring", gender = "male",
  bible = "bibles/mulgore.md", role = "questgiver", tier = "major",
  communities = { "gevrek" }, temper = { "calm", "patient" }, values = { "devout", "loyal", "wise" },
  likesTone = "polite",
  spiritSensitive = true,
  notices = { "race", "class" },
  impression = {
    first = "He listens to the ground before he answers you, as if it might speak first.",
    third = "{name} met Muln Earthfury of the Earthen Ring at Camp Gev'rek, where the dead of Gloomrise will not rest.",
  },

  barks = {
    { id = "mu_b_ground", text = "The ground beneath Gloomrise is restless, and the ancestors do not sleep well when it is." },
    { id = "mu_b_wind", text = "The Windshapers hear the sky, and we hear the earth. Between us, little in Mulgore goes unheard." },
    { id = "mu_b_brood", when = { questActive = TODO_QUEST("The Broodmother") }, text = "The broodmother waits in the dark below Gloomrise. Walk carefully, and let your ancestors walk with you." },
  },

  greetings = {
    { id = "mu_g_default", text = "Peace, traveler. Sit a moment by the fire, for the Earth Mother is in no hurry, and neither am I." },
    { id = "mu_g_tauren", when = { race = "Tauren" }, text = "Child of the plains, you are welcome at Gev'rek. The Earth Mother walks with you here, even so close to troubled ground." },
    { id = "mu_g_back", when = { metBefore = true }, text = "You have come back to the plateau. Good; the fire is warm, and the spirits remember your step." },
    { id = "mu_g_done", when = { questDone = TODO_QUEST("The Broodmother") }, text = "The broodmother is dead, and Gloomrise breathes a little easier for it. Yet the earth tells me the true trouble has only begun." },
  },

  notice = {
    { id = "mu_n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "The elements stir when you pass, young shaman, and they are not afraid of you. That is the first thing the Earthen Ring looks for in anyone." },
    { id = "mu_n_druid", cat = "class", when = { class = "DRUID" },
      text = "A druid, and the green is strong in you. I may have need of your Circle's wisdom before long, so keep your ears open in Moonglade." },
    { id = "mu_n_tauren", cat = "race", when = { race = "Tauren" },
      text = "The ancestors at Gloomrise may be your own kin, so what is done to them is done to all the tribes. I will not ask you to stand aside." },
    { id = "mu_n_scourge", cat = "race", when = { race = "Scourge" },
      text = "You walk after death by your own will, and the dead of Gloomrise walk by another's. The difference matters to me, and I hope it matters to you." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "mu_h_default", key = true,
          text = "I am Muln Earthfury of the Earthen Ring. We came to this plateau to stand with the Windshapers, but the earth has given us other work, and it is grim work." },
        { id = "mu_h_active", when = { questActive = TODO_QUEST("The Broodmother") },
          text = "You go to face the broodmother, then. Strike where her brood is thickest, and do not let her venom touch your blood if you can help it." },
        { id = "mu_h_done", when = { questDone = TODO_QUEST("The Broodmother") },
          text = "You saw what Valraxx became when she died, and so did I. A night elf of the green, turned to a spider's shape and set loose among our dead, is not something I can let lie." },
        { id = "mu_h_truth", when = { questDone = TODO_QUEST("A Darker Truth") },
          text = "I have sent word to the Cenarion Circle, as I promised. The druids are slow to answer, like old oaks, but they will answer." },
      },
      choices = {
        { text = "What troubles Gloomrise, Earthfury?", next = "mu_gloom" },
        { text = "How did the Earthen Ring come to know the Windshapers?", next = "mu_sky" },
        { text = "Shamans and skyborne sharing a camp. That's an odd herd.", next = "mu_camp" },
        { text = "What is the Earthen Ring, Earthfury?", next = "mu_ring" },
        { text = "What did Valraxx turn out to be?", next = "mu_valraxx", when = { questDone = TODO_QUEST("The Broodmother") } },
        { text = "The elements near Gloomrise feel wrong to me, elder.", next = "mu_shaman", when = { class = "SHAMAN" } },
        { text = "My ancestors may lie at Gloomrise, Earthfury.", next = "mu_kin", when = { race = "Tauren" } },
        { text = "A night elf druid did this? My people will want answers.", next = "mu_kaldorei", when = { race = "NightElf", questDone = TODO_QUEST("The Broodmother") } },
        { text = "Walk with the Earth Mother, Earthfury.", next = "END", fx = { affinity = 1 } },
      },
      again = {
        { id = "mu_h_again1", text = "Plenty of wood is on the fire, and I have patience enough for both of us." },
        { id = "mu_h_again2", text = "There is more on your mind, I think. Speak it, and let the wind carry off what does not matter." },
        { id = "mu_h_again3", when = { race = "Tauren" }, text = "Go on, child of the plains. An elder who will not answer questions is only a stone with horns." },
      },
    },

    -- Gloomrise chain: hub -> gloom -> venom -> brood
    mu_ring = {
      lines = {
        { id = "mu_ri_default", narr = "He feeds a stick to the fire and watches it catch.", text = "A circle of shamans who keep the balance between the elements and the world they shape. We are tauren, orcs and trolls, and we answer to no chieftain in this, only to the earth, the fire, the water and the wind." },
      },
      choices = {
        { text = "Who leads the Ring?", next = "mu_ring_lead" },
        { text = "What does 'balance' mean, to a shaman?", next = "mu_ring_bal" },
        { text = "The Ring should serve the Horde first.", next = "mu_ring_horde", fx = { align = { order = 1 } } },
        { text = "Good. The elements belong to no chieftain.", next = "mu_ring_free", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    mu_ring_lead = {
      lines = {
        { id = "mu_rl_default", text = "No one leads it the way a chieftain leads. The eldest of us speak at the fire, and I am one of those, but the Ring moves when the elements move. Even the Warchief, shaman that he is, sends word when the earth troubles him." },
      },
      choices = {
        { text = "The Warchief consults you, then?", next = "BACK", reply = "He consults the elements. When we are wise, they and we say the same thing.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mu_ring_bal = {
      lines = {
        { id = "mu_rb_default", text = "Fire that warms the lodge also burns the grass. Water that feeds the plains also drowns the calf. A shaman does not choose one spirit over another, but asks each to keep its place. When one grows too strong, as the earth beneath Gloomrise has, we go to it." },
      },
      choices = {
        { text = "That's a heavy charge.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    mu_ring_horde = {
      lines = {
        { id = "mu_rh_default", text = "The Ring serves the Horde best by serving the earth first, young one. An angry mountain does not care whose banner flies over it. But I understand you, and I would not send a shaman away from a Horde that needed him." },
      },
      choices = {
        { text = "Fair enough, elder.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    mu_ring_free = {
      lines = {
        { id = "mu_rf_default", narr = "He nods slowly.", text = "Free, and yet not wild. The elements belong to no one, but they will answer someone, and it is better they answer us than a warlock or a madman. That is why the Ring exists at all." },
      },
      choices = {
        { text = "Then the Ring has my respect.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    mu_gloom = {
      lines = {
        { id = "mu_gl_default", text = "Gloomrise is a burial ground, sacred to the tauren since before Thunder Bluff was raised. Now spiders crawl among the graves, and where they bite, the dead get up and walk." },
      },
      choices = {
        { text = "How can a spider's bite raise the dead?", next = "mu_venom" },
        { text = "Spiders don't usually care much for graves.", next = "mu_venom" },
        { text = "I had something else on my mind, elder.", next = "BACK" },
      },
    },
    mu_venom = {
      lines = {
        { id = "mu_ve_default", text = "No spider born of the Earth Mother carries such a venom, so something has made them this way. It poisons the ground itself, and the spirits of the ancestors cannot find their rest while their bones are stirred." },
        { id = "mu_ve_scourge", when = { race = "Scourge" }, text = "No spider of the plains carries such a venom, and I think you know better than most what it is to be raised without asking. The spirits at Gloomrise did not choose this, and they cannot find their rest." },
      },
      choices = {
        { text = "Then who made them this way?", next = "mu_brood" },
        { text = "It sounds like Scourge work to me.", next = "mu_brood" },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    mu_brood = {
      lines = {
        { id = "mu_br_default", text = "The spiders answer to a broodmother called Valraxx, who nests deep in Gloomrise, and while she lives her children will keep coming. The Ring can calm the spirits, but someone must go down and end her." },
        { id = "mu_br_done", when = { questDone = TODO_QUEST("The Broodmother") }, text = "Valraxx was their mother, and you have already ended her, for which the ancestors are grateful. Her children wander without a will now, and the Ring is calming the spirits they disturbed." },
      },
      choices = {
        { text = "The dead deserve their rest. I'll see it done.", next = "BACK",
          reply = "Spoken like one who honors the ancestors, whoever your own may be. Go with the Earth Mother's strength, and come back to the fire when it is done.",
          fx = { affinity = 2, align = { honor = 1 } } },
        { text = "Bones are bones, elder. I'll do it for the living.", next = "BACK",
          reply = "Then do it for the living, and the dead will thank you whether you listen or not. The reason is yours; I only ask that the work be done well.",
          fx = { align = { honor = -1 } } },
        { text = "Burn the whole nest and the graves with it.", next = "BACK",
          reply = "No. Fire would cleanse the spiders, but it would also scorch the ancestors' resting place, and that is a wound the tribes would not forgive. We cut out the sickness and leave the body whole.",
          fx = { affinity = -1 } },
        { text = "I'd like to talk about something else, Earthfury.", next = "BACK" },
      },
    },

    -- Skywall chain: hub -> sky -> rohash
    mu_sky = {
      lines = {
        { id = "mu_sk_default", text = "Ayessa Dawnsinger called to me across the winds when her island in Skywall began to fail. The Earthen Ring does not ignore a cry from the elemental planes, so I listened, and then I went." },
      },
      choices = {
        { text = "You went into Skywall yourself?", next = "mu_rohash" },
        { text = "And through you they came to the Horde.", next = "mu_horde" },
        { text = "I had something else on my mind, elder.", next = "BACK" },
      },
    },
    mu_rohash = {
      lines = {
        { id = "mu_ro_default", text = "I did, with others of the Ring at my side. Rohash's winds were turned against the skyborne, and we stood with them until the storm could be faced, though it cost them dearly all the same." },
      },
      choices = {
        { text = "Facing an elemental lord takes courage.", next = "mu_horde" },
        { text = "That's enough of the sky for now.", next = "BACK" },
      },
    },
    mu_horde = {
      lines = {
        { id = "mu_ho_default", text = "Their island was lost, and they needed ground beneath their feet. I brought Ayessa's words to Thunder Bluff, and the tauren opened their arms, as the Earth Mother would want. Now the Windshapers stand with the Ring and the Horde both." },
        { id = "mu_ho_ally", when = { faction = "Alliance" }, text = "Their island was lost, and the tauren had ground to spare, so the Windshapers came to the Horde. You are of the Alliance, and I know that sits strangely with you, but a people adrift goes where the hands reach out." },
      },
      choices = {
        { text = "The Horde was right to take them in.", next = "BACK",
          reply = "I believe so too, and Ayessa has given us no reason to doubt it. A tribe grows stronger when it makes room at its fire.",
          fx = { affinity = 1, align = { order = 1 } } },
        { text = "Strangers from the sky could bring trouble with them.", next = "BACK",
          reply = "They may, for no people comes without its old quarrels. But the tauren were strangers once too, wandering the plains with the centaur at our heels, and someone made room for us.",
          fx = { align = { order = -1 }, trait = { skeptical = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    -- Observation about the camp
    mu_camp = {
      lines = {
        { id = "mu_ca_default", text = "It is, and you are not the first to say so. The Windshapers listen to the wind and the Ring listens to the earth, but the elements are one family, and so are those who hear them. Ayessa and I understand each other well enough." },
      },
      choices = {
        { text = "What does Ayessa make of Mulgore?", next = "mu_ayessa" },
        { text = "I'd like to talk about something else, elder.", next = "BACK" },
      },
    },
    mu_ayessa = {
      lines = {
        { id = "mu_ay_default", text = "She worries her people will never feel the ground is home, and she worries the tauren will tire of them. Neither will happen, I think, but she carries a whole people on her back, and that makes any leader worry. Speak with her yourself; she is kinder than she lets on." },
      },
      choices = {
        { text = "I'll go and speak with her.", next = "BACK" },
        { text = "Let us talk of other things.", next = "BACK" },
      },
    },

    -- After the Broodmother: hub -> valraxx -> pact -> circle
    mu_valraxx = {
      lines = {
        { id = "mu_va_default", text = "When she died, her spider's shape fell away, and beneath it lay a night elf, red of skin and dressed as a druid of the wild. That one of the green would choose to defile the dead troubles me more than the spiders ever did." },
      },
      choices = {
        { text = "Did she say who she served?", next = "mu_pact" },
        { text = "A druid betraying nature. That isn't madness, it's purpose.", next = "mu_pact" },
        { text = "I had something else on my mind, Earthfury.", next = "BACK" },
      },
    },
    mu_pact = {
      lines = {
        { id = "mu_pa_default", text = "She served one she called the Wild King, as part of something named only the Pact. The spiders and the risen dead were an experiment, she said, a test for some conflict still to come, and I do not know what that means. I like not knowing even less." },
      },
      choices = {
        { text = "Who could help us find out?", next = "mu_circle" },
        { text = "Then we'd best find this Wild King before he finds us.", next = "mu_circle" },
        { text = "That's enough dark news for one day.", next = "BACK" },
      },
    },
    mu_circle = {
      lines = {
        { id = "mu_ci_default", text = "The Cenarion Circle, I think. If one of their own has gone astray, the druids will know her name, or they will want to. I will ask them, and I will ask carefully, for they are proud and they will not like the question." },
        { id = "mu_ci_druid", when = { class = "DRUID" }, text = "Your own Circle, druid. If one of its children has gone astray, the elders of Moonglade will know her name, or they will want to. I will ask them, and you may hear the asking before I hear the answer." },
      },
      choices = {
        { text = "Ask openly. If the Circle is clean, it has nothing to hide.", next = "BACK",
          reply = "That is a young bull's way, and sometimes it is the right one. But a proud people pushed too hard closes its gates, and I would rather they open them to us.",
          fx = { align = { order = -1 } } },
        { text = "Go gently. The Circle shouldn't answer for one traitor.", next = "BACK",
          reply = "Just so. One sick tree does not make a rotten forest, and Hamuul Runetotem would say the same. I will go gently, and I will listen hard.",
          fx = { affinity = 1, align = { order = 1 } } },
        { text = "Can we turn to something else, elder?", next = "BACK" },
      },
    },

    -- Gated: shaman
    mu_shaman = {
      lines = {
        { id = "mu_sh_default", text = "They should, for the earth at Gloomrise is sick with venom and the spirits there are angry and afraid. Listen to them, young shaman, but do not take their anger into yourself. A shaman who drinks a spirit's rage becomes its weapon." },
      },
      choices = {
        { text = "I'll soothe them before I strike anything.", next = "BACK",
          reply = "The Ring teaches that lesson first, and you have it already. The elements remember those who were gentle with them when they were hurt.",
          fx = { affinity = 2, align = { light = 1 } } },
        { text = "Their anger is strength. I'll put it to use.", next = "BACK",
          reply = "Many young shamans think so, and some of them learn otherwise in time. Be careful, for the spirits will not always want to be put down again.",
          fx = { affinity = -1, align = { light = -1 } } },
        { text = "I had something else on my mind, elder.", next = "BACK" },
      },
    },

    -- Gated: tauren
    mu_kin = {
      lines = {
        { id = "mu_ki_default", text = "Then this is your fight before it is mine. The tribes have laid their dead on that hill for many generations, and every tauren who walks the plains carries a little of Gloomrise in their blood. When you go there, go as kin, not as a stranger with a blade." },
      },
      choices = {
        { text = "I'll go as kin, and I'll go angry.", next = "BACK",
          reply = "Anger is honest, and I will not tell you to bury it. Only let it serve the ancestors, and not the other way around.",
          fx = { affinity = 1, standing = { gevrek = 1 } } },
        { text = "I'd rather we spoke of other things.", next = "BACK" },
      },
    },

    -- Gated: night elf after the Broodmother
    mu_kaldorei = {
      lines = {
        { id = "mu_ka_default", text = "I do not blame your people for one who strayed, and I will not let others blame them either. But Valraxx wore the shape of the Circle's own magic, so the druids of your land must hear of this. Your word may carry farther in Darnassus than mine ever could." },
      },
      choices = {
        { text = "I'll carry word to my people myself.", next = "BACK",
          reply = "Then the Earth Mother and Elune will both be glad of you. Tell them a tauren asked, and that he asked with respect.",
          fx = { affinity = 2, align = { honor = 1 } } },
        { text = "This shame belongs to my people. Let us handle it.", next = "BACK",
          reply = "I understand the wish, and I honor it. But she struck at tauren dead, so I will be asking my own questions all the same, quietly.",
          fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Earthfury?", next = "BACK" },
      },
    },
  },

  topics = {
    gloomrise = { { id = "mu_tp_gloomrise", text = "A sacred burial ground of the tauren, near the plateau. The dead there should sleep under the Earth Mother's hand, and they will again." } },
    earth_mother = { { id = "mu_tp_earth_mother", text = "She is the land beneath us and the sky above, An'she by day and Mu'sha by night. Every shaman of the Ring learns to hear her first, before any element." } },
    the_elements = { { id = "mu_tp_elements", text = "Earth, fire, water and air, and the spirit that binds them. The Earthen Ring exists to keep them in balance, and to listen when they cry out." } },
    cenarion_circle = { { id = "mu_tp_circle", text = "Wise in the ways of the green, and slow to trust. Hamuul Runetotem walks among them, which is why I believe they will answer us." } },
    cairne = { { id = "mu_tp_cairne", text = "The High Chieftain is the strength of the tauren, and he opened Mulgore to the Windshapers without a moment's doubt. The Earth Mother chose well in him." } },
    _none = { { id = "mu_tp_none", text = "That, I do not know. The earth keeps many secrets, and it has not told me that one." } },
  },
}
