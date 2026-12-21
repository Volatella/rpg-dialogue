-- Azshara folk with no conversation until now: three passengers of the sunken Horizon Scout, ashore at the
-- captain's camp: Alexandra Blazen (priestess), Patrick Mills (paladin) and Lindros (a close-mouthed mage).
local P = RPGDialogueAPI:Pack("rpgd.azshara")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Alexandra Blazen
---------------------------------------------------------------------------
P:NPC {
  key = "az_alexandra", id = TODO_NPC("Alexandra Blazen"), name = "Alexandra Blazen",
  role = "citizen", tier = "service", race = "Human",
  communities = { "ruined_reaches" }, temper = { "weary", "kind" }, values = { "healing", "faith" },
  impression = {
    first = "A priestess who has been mending sailors alone since the night the ship went down.",
    third = "{name} met Alexandra Blazen, a priestess who survived the wreck of the Horizon Scout on the Azshara coast.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, it's you! Light bless you; your visits help more than you know. Sit, if you can find a dry spot." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Light be with you, I suppose. I'm very tired, and I'd like to rest." },
    { id = "g_default", text = "Light be with you. Forgive me if I don't stand; I haven't slept since the wreck." },
    { id = "g_healer", when = { class = { "PRIEST", "PALADIN", "SHAMAN", "DRUID" } }, text = "A healer! Oh, thank the Light. Two of the sailors still have fevers, and I'm nearly out of strength." },
    { id = "g_crew", when = { questDone = TODO_QUEST("A Crew Under Fire") }, text = "You held the beach for us when the naga came. I prayed for you that night, {name}, and I'll keep praying." },
  },
  start = "hello",
  nodes = {
    x8_water = {
      lines = {
        { id = "x8_water_1", text = "Barely, if I'm honest. There's a trickle of sweet water among the old elven stones up the slope, and the sailors take turns filling the casks at dawn, when the naga sleep or whatever it is they do instead. Food is fish, mostly, and whatever the tide leaves behind." },
      },
      choices = {
        { text = "Who decides who gets the water?", next = "x8_water2" },
        { text = "Fish and rainwater. It's a hard life on this beach.", next = "BACK", reply = "It is, but the Light never promised an easy one, and we're alive to complain about it." },
        { text = "That's grim. Let me ask about something else.", next = "BACK" },
      },
    },
    x8_water2 = {
      lines = {
        { id = "x8_water2_1", text = "Me, because nobody else wanted to, and because the sick need it first. Patrick backs me when the bosun grumbles, and Lindros takes his share without a word of thanks, which I've decided to count as a small mercy rather than an insult." },
      },
      choices = {
        { text = "Fair rationing is its own kind of healing.", next = "BACK", reply = "I hadn't thought of it that way, but I'll hold on to it tonight. Thank you." },
        { text = "Someone will resent you for it eventually.", next = "BACK", reply = "They already do, I expect, and I'll bear it. Better they resent me than bury each other." },
      },
    },
    x8_hills = {
      lines = {
        { id = "x8_hills_1", text = "Horned shapes at the edge of the firelight, twice now, watching the camp from the ridge and gone before anyone could draw a blade. The sailors say they're satyrs, and from the way the shapes walked, I'm afraid the sailors are right." },
        { id = "x8_hills_2", when = { class = { "PRIEST", "PALADIN" } }, text = "Horned shapes at the edge of the firelight, twice now, and you'll understand why my prayers came harder those nights. The sailors say they're satyrs, and there was something in the air afterwards that the Light didn't like at all." },
      },
      choices = {
        { text = "What did you do when you saw them?", next = "x8_hills2" },
        { text = "Satyrs on one side and naga on the other. You're boxed in.", next = "BACK", reply = "Tight as a barrel, and the sailors know it. So I keep them scrubbing and splicing, so they don't have time to count the enemies." },
      },
    },
    x8_hills2 = {
      lines = {
        { id = "x8_hills2_1", text = "I built up the fire and prayed out loud, which is not a strategy the Cathedral ever taught me but seemed to do some good. We've kept a second fire burning on the slope since, and nobody sleeps on that side of the camp anymore." },
      },
      choices = {
        { text = "Keep the fires high. I'll ask about something else.", next = "BACK" },
      },
    },

    xsurvive = {
      narr = "She looks down at her hands; they are still raw from rope and salt.",
      lines = { { id = "xsurvive_default", text = "Patrick pulled me out of the water by my collar. I don't remember much after that, only the singing in the dark and the cold. I woke on the sand with a sailor's head in my lap, and I started praying." } },
      choices = {
        { text = "The Light will see the survivors home.", next = "BACK", reply = "I believe it will. I have to believe it, or I would not get up in the morning.", fx = { align = { light = 1 } } },
        { text = "Faith won't get you off this beach. Planning will.", next = "BACK", reply = "Faith is what gets me through the night, though. Please let me rest.", fx = { align = { light = -1 } } },
        { text = "The singing?", next = "xsing" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xsing = {
      lines = { { id = "xsing_default", text = "The naga sing before they strike. Some of the sailors say it's how they call the waves. I only know I hear it in my sleep, and I wake with the Light already on my lips." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    xlindros = {
      lines = { { id = "xlindros_default", text = "He is cold, and frightened, and he hides the fear under rudeness. The sailors want him gone. I think a stranded camp can't afford to cast anyone out. What would you have me do?" } },
      choices = {
        { text = "Keep him close. Mercy keeps a camp together.", next = "BACK", reply = "I hoped you'd say that. I'll ask him to help with the fires.", fx = { align = { light = 1 } } },
        { text = "Watch him closely. He's hiding something dangerous.", next = "BACK", reply = "I'll watch him, then. Though I hate to.", fx = { align = { light = -1 } } },
      },
    },
    xlearn = {
      lines = { { id = "xlearn_default", text = "In the Cathedral of Light in Stormwind, under Bishop Farthing. I was a poor student of scripture and a good one of bandages, and he decided the Light could use both kinds." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    xpriest = {
      lines = { { id = "xpriest_default", text = "Oh, would you? The two by the rocks have fevers that won't break. Pray over them while I rest my eyes for an hour, and I'll owe you more than I can say." } },
      choices = { { text = "Rest. I'll see to them.", next = "BACK", reply = "Bless you. I'll be right here." } },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Alexandra Blazen. I paid for passage on the Horizon Scout, and when the naga sank her, I found myself the only priestess on a beach full of drowned and wounded men." },
      },
      again = {
        { id = "h_again", text = "Is there anything else? I should check on the wounded soon." },
        { id = "h_again2", text = "I can spare a moment." },
      },
      choices = {
        { text = "How did you survive the wreck?", next = "xsurvive" },
        { text = "What do you make of Lindros?", next = "xlindros" },
        { text = "Where did you learn to heal?", next = "xlearn" },
        { text = "I'm a priest. Let me help with the wounded.", next = "xpriest", when = { class = "PRIEST" } },

        { text = "What brought you to Azshara?", next = "why" },
        { text = "How are the wounded?", next = "wounded" },
        { text = "What keeps you going, out here?", next = "w_going" },
        { text = "How are you keeping everyone fed and watered?", next = "x8_water" },
        { text = "Have you seen anything in the hills behind the beach?", next = "x8_hills" },
        { text = "Rest, Alexandra. I'll keep watch.", next = "END" },
      },
    },
    why = {
      lines = { { id = "wh_default", text = "I'd rather not say, if you'll forgive me. Patrick and I had our reasons, and they hardly matter now that the ship is at the bottom of the sea." } },
      choices = {
        { text = "Everyone here keeps secrets. It makes me uneasy.", next = "why2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    why2 = {
      lines = { { id = "w2_default", text = "Lindros most of all, I know. But a secret isn't a sin, and I won't judge a man for keeping his own counsel when I'm keeping mine." } },
      choices = {
        { text = "Secrets on a stranded crew can get people killed.", next = "BACK", reply = "Perhaps. I'll speak to Patrick about it.", fx = { align = { order = 1 } } },
        { text = "Fair. A person's business is their own.", next = "BACK", reply = "That's more grace than I expected.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    wounded = {
      lines = { { id = "wo_default", text = "Most will live, if the fevers break. Some won't, and I'll bury them as gently as I can. The Light gives what it gives." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    w_going = {
      lines = {
        { id = "w_going_default", text = "The Light, and Patrick, and the sailors' faces in the morning when they find they're still alive. Bishop Farthing used to say a priest's strength is borrowed from the people she serves, and I never understood it until this beach." },
      },
      choices = {
        { text = "Borrowed how?", next = "w_going2" },
        { text = "Patrick seems very devoted.", next = "BACK", reply = "He is, to the Light and to this crew both. I don't know what I'd do on this beach without him." },
      },
    },
    w_going2 = {
      lines = {
        { id = "w_going2_default", text = "Every time one of them wakes and asks for water, I find I can stand a little longer. They think I'm keeping them alive. Some nights I think they're keeping me. That's the Light's arithmetic, Bishop Farthing would say, and it never comes out even." },
        { id = "w_going2_w1", when = { class = "PRIEST" }, text = "You'll have felt it too, sister or brother of the Light. Tell me it gets easier. Or tell me it doesn't, and I'll believe you either way." },
      },
      choices = {
        { text = "The Light gives back.", next = "BACK", fx = { align = { light = 1 } }, reply = "It does. I only wish it gave back faster, some nights." },
        { text = "You're keeping yourself alive.", next = "BACK", fx = { align = { light = -1 } }, reply = "Perhaps. But I'd rather believe someone was helping." },
        { text = "Let me ask you about something else, Alexandra.", next = "BACK" },
      },
    },
  },
  topics = {
    patrick = { { id = "tp_xpatrick", text = "My oldest friend. He'd walk into the sea after me again, I think." } },
    horizon_scout = { { id = "tp_xhorizon", text = "Our ship. She's on the bottom now, with half our supplies and two good sailors." } },
  },
}

---------------------------------------------------------------------------
-- Patrick Mills
---------------------------------------------------------------------------
P:NPC {
  key = "az_patrick", id = TODO_NPC("Patrick Mills"), name = "Patrick Mills",
  role = "soldier", tier = "service", race = "Human",
  communities = { "ruined_reaches" }, temper = { "steady", "earnest" }, values = { "duty", "faith" },
  impression = {
    first = "A paladin standing guard over a camp of shipwrecked sailors.",
    third = "{name} met Patrick Mills, a paladin who survived the wreck of the Horizon Scout and now guards the captain's camp.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "You're a sight for sore eyes, friend. Sit down; the naga have been quiet, thanks to you." },
    { id = "g_disp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Hold there. I know you, and I'd rather not. Say what you need, and then let me get back to the watch." },
    { id = "g_default", text = "Hold there. Ah, you're no naga. Forgive me, friend; we're all a little jumpy since the wreck." },
    { id = "g_pal", when = { class = "PALADIN" }, text = "A {g:brother|sister} of the Light! Good. One more sword and one more prayer might be the difference out here." },
  },
  start = "hello",
  nodes = {
    ylife = {
      lines = { { id = "ylife_x", text = "Honestly? I followed a girl. Alexandra took her vows at the Cathedral of Light in Stormwind and I couldn't bear to be left behind, so, not being brave like her, I took up a hammer instead. The Light took me anyway, which still surprises me." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    yvoyage = {
      lines = { { id = "yvoyage_x", text = "We sailed from Stormwind on the Horizon Scout, the captain, twelve sailors, Alexandra, Lindros and me. The sea was calm until the last night. Then the singing started. I'll hear it the rest of my life." } },
      choices = {
        { text = "Standing by Alexandra is the bravest thing you've done.", next = "BACK", reply = "Maybe it is. It doesn't feel brave, it just feels like the only thing to do.", fx = { align = { honor = 1 } } },
        { text = "You should have stayed in Stormwind where it was safe.", next = "BACK", reply = "Probably. But then who would have pulled her out of the water?", fx = { align = { honor = -1 } } },
        { text = "What should be done about Lindros?", next = "ylindros" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ylindros = {
      lines = { { id = "ylindros_x", text = "He knew where the ruins were, and he won't say why. The sailors want him tied up until he talks. Should I let them, or protect him?" } },
      choices = {
        { text = "Protect him. He's done nothing wrong yet.", next = "BACK", reply = "Aye. That's what the Light asks of me. I'll keep the sailors back.", fx = { align = { honor = 1 } } },
        { text = "Let them. Our lives depend on what he knows.", next = "BACK", reply = "Hm. Hard, but not wrong. I'll speak to him first, at least.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xalex = {
      narr = "His face softens for a moment before he looks back to the water.",
      lines = { { id = "xalex_default", text = "Since we were children in Goldshire. She was always braver than me, and smarter. When she said she was going to Azshara, I didn't ask why. I just packed my armor." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xhold = {
      lines = { { id = "xhold_default", text = "A week, maybe two, if the naga don't come in force. The water's the problem, not the food. Ravencrest's old ruins have a spring, but getting there means crossing the beach." } },
      choices = {
        { text = "Should we risk the spring?", next = "xspring" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xspring = {
      lines = { { id = "xspring_default", text = "I'd go myself, but then who guards the camp? Some say send the strongest sailors; others say we wait for rain and keep everyone together. You've seen the beach. What would you do?" } },
      choices = {
        { text = "Send a party. Waiting won't bring water.", next = "BACK", reply = "Right. I'll ask for volunteers tonight.", fx = { align = { honor = 1 } } },
        { text = "Keep everyone together. Splitting up invites slaughter.", next = "BACK", reply = "Wise, perhaps. I'll pray for rain.", fx = { align = { honor = -1 } } },
      },
    },
    xlindros = {
      lines = { { id = "xlindros_default", text = "I trust him to save himself. Beyond that, I don't know. He knew where the ruins were before the captain did, and he won't tell us how. That bothers me more than the naga." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    xpaladin = {
      lines = { { id = "xpaladin_default", text = "Gladly, brother or sister of the Hand. Take the north end of the beach, and if you hear singing, call out. The Light shines a little brighter when there are two of us holding it." } },
      choices = { { text = "I'll take the north end.", next = "BACK", reply = "Good. Light keep you." } },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "Patrick Mills, paladin, at your service. Alexandra and I came aboard the Horizon Scout together, and now I keep watch so she can tend the wounded without looking over her shoulder." },
        { id = "yh_dwarf", when = { race = "Dwarf" }, text = "A dwarf! Good, a strong arm and a steady head. We need both. Watch the waterline with me, if you've a moment." },
      },
      again = {
        { id = "h_again", text = "Talk if you like, but I need to keep my eyes on the water." },
        { id = "h_again2", text = "Listening and watching at once is half my job, friend." },
      },
      choices = {
        { text = "How long have you known Alexandra?", next = "xalex" },
        { text = "How long can the camp hold?", next = "xhold" },
        { text = "Do you trust Lindros?", next = "xlindros" },
        { text = "I'm a paladin too. Stand watch with me.", next = "xpaladin", when = { class = "PALADIN" } },

        { text = "What happened to the ship?", next = "wreck" },
        { text = "What brought a paladin to Azshara?", next = "why" },
        { text = "How did you come to be a paladin?", next = "ylife" },
        { text = "What happened on the voyage?", next = "yvoyage" },
        { text = "What would you do if Lindros betrays the camp?", next = "w_betray" },
        { text = "Farewell, Patrick.", next = "END" },
      },
    },
    wreck = {
      lines = { { id = "wr_default", text = "Naga, singing in the dark, and then the hull split open. The captain got most of us ashore, but the naga still come up the beach at night to see who's left." } },
      choices = {
        { text = "Then we strike them before they strike again.", next = "BACK", reply = "Then we strike first. I'll follow your lead, if you'll go.", fx = { align = { honor = 1 } } },
        { text = "Better to hold the camp and wait for rescue.", next = "BACK", reply = "That's my thinking too. Our first duty is to the living.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "wy_default", text = "Duty, of a sort, and I'll leave it at that. I'll tell you this much: Lindros knew more about where we were going than any of us did." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    w_betray = {
      lines = {
        { id = "w_betray_default", text = "Stop him, as gently as I can and as hard as I must. I've thought about it every night, standing watch. He's frightened, not wicked, I think, and frightened men do terrible things when they're cornered. I'd rather he wasn't cornered." },
      },
      choices = {
        { text = "How do you keep him from being cornered?", next = "w_betray2" },
        { text = "You've thought about this a lot.", next = "BACK", reply = "Every night, on watch. There isn't much else to do out here but think, and pray I'm thinking right." },
      },
    },
    w_betray2 = {
      lines = {
        { id = "w_betray2_default", text = "I don't ask him questions in front of the sailors. I share my water with him. I let him keep his trunk. Alexandra says I'm being soft, and she's probably right, but the Light didn't ask me to judge him, only to stand between him and the worst of himself." },
        { id = "w_betray2_w1", when = { class = "PALADIN" }, text = "You walk the same road. Tell me if I'm wrong to be gentle with him. I'll listen, brother or sister of the Hand." },
      },
      choices = {
        { text = "Gentleness is strength.", next = "BACK", fx = { align = { light = 1 } }, reply = "I hope so. It's the only strength I've got that the naga can't take." },
        { text = "Watch him closely instead.", next = "BACK", fx = { align = { light = -1 } }, reply = "Both ways. Being gentle doesn't mean being blind." },
        { text = "Let me ask you about something else, Patrick.", next = "BACK" },
      },
    },
  },
  topics = {
    horizon_scout = { { id = "ytp_hs", text = "The Horizon Scout was a good ship. She's at the bottom of the bay now." } },
    goldshire = { { id = "ytp_gs", text = "Goldshire's where I grew up. Alexandra and I used to fish in the river there." } },
    alexandra = { { id = "tp_xalex", text = "She'll heal everyone but herself. Make her rest, if you can." } },
    naga = { { id = "tp_xnaga", text = "They come with the tide. Keep your back to the trees and your eyes on the water." } },
  },
}

---------------------------------------------------------------------------
-- Lindros
---------------------------------------------------------------------------
P:NPC {
  key = "az_lindros", id = TODO_NPC("Lindros"), name = "Lindros",
  role = "citizen", tier = "service", race = "Human",
  communities = { "ruined_reaches" }, temper = { "cold", "guarded" }, values = { "knowledge", "privacy" },
  impression = {
    first = "A mage who survived the wreck and will not say why he came.",
    third = "{name} met Lindros, the tight-lipped mage who survived the wreck of the Horizon Scout.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "It's you, then. Fine, come in. You're the only one here with sense enough to talk to." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You. If you're here about the trunk, it's still at the bottom of the sea. Go away." },
    { id = "g_default", text = "Yes? If you're here to ask about my trunk, it's at the bottom of the sea, and good riddance." },
    { id = "g_mage", when = { class = "MAGE" }, text = "Ah, a mage. Perhaps you, at least, won't ask me foolish questions." },
  },
  start = "hello",
  nodes = {
    ysent = {
      lines = { { id = "ysent_x", text = "No one sends me. A patron in Stormwind paid for the voyage, and I agreed to bring back anything of interest. He wants Highborne relics. I want to understand them. Those are different things." } },
      choices = {
        { text = "The Highborne relics belong in a museum, not a private collection.", next = "BACK", reply = "How quaint. My patron would laugh, but I suppose I don't entirely disagree.", fx = { align = { honor = 1 } } },
        { text = "Relics go to whoever pays the most. That's the trade.", next = "BACK", reply = "At last, someone honest about it. Not that it makes me like you any better.", fx = { align = { honor = -1 } } },
        { text = "And if he wants something dangerous?", next = "ydanger" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ydanger = {
      lines = { { id = "ydanger_x", text = "Then I'll decide when I find it. Some would say knowledge should belong to whoever pays. Others would say it should go to the Kirin Tor, or be buried. Which do you think?" } },
      choices = {
        { text = "Give it to the Kirin Tor. They'll keep it safe.", next = "BACK", reply = "They'll lock it in a vault and argue about it for a century. Still, it's a sensible answer.", fx = { align = { order = 1 } } },
        { text = "Keep it yourself. You found it.", next = "BACK", reply = "Now that is the answer I'd give, if anyone asked me honestly.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ypatrick = {
      lines = { { id = "ypatrick_x", text = "Patrick is a good man. That's the trouble. Good men ask too many questions about other people's business, and they always think they're entitled to the answers." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    xstudy = {
      narr = "He straightens his salt-stained robe with a flick of irritation.",
      lines = { { id = "xstudy_default", text = "Dalaran, before the Scourge made the Kirin Tor so very careful. I studied the theory of ancient magic, which is to say I studied what the elves wrote about their ancestors and then disagreed with them." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xwreck = {
      lines = { { id = "xwreck_default", text = "A small ward of air, held beneath the water for longer than I'd like to admit. I could have saved the trunk instead of myself. I chose myself, which tells you what I value." } },
      choices = {
        { text = "What was in the trunk?", next = "xtrunk" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xtrunk = {
      lines = { { id = "xtrunk_default", text = "Notes. Maps of ruins. A few instruments of my own design. Nothing anyone here would understand, and nothing they'd thank me for recovering. Leave it at that." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    xnaga = {
      lines = { { id = "xnaga_default", text = "They were Highborne once, the Queen's own court, and the sea changed them. Their sorceresses still wield magic I'd give my right hand to study. Patrick thinks that's madness. Is it?" } },
      choices = {
        { text = "Some knowledge isn't worth the hand.", next = "BACK", reply = "A paladin's answer. How dull.", fx = { align = { order = 1 } } },
        { text = "No. Understanding them may be our best defense.", next = "BACK", reply = "Finally, a mind that isn't asleep.", fx = { align = { order = -1 } } },
      },
    },
    xmage = {
      lines = { { id = "xmage_default", text = "The Highborne shaped the arcane before humans had words for it. Their ruins are libraries carved in stone. To a mage, walking past one is like walking past a book you're forbidden to open." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "My name is Lindros. I had business in Azshara, and the naga have delayed it considerably. That is all anyone in this camp needs to know." },
        { id = "yh_human", when = { race = "Human" }, text = "Another human. If you're from Stormwind, tell no one there you saw me. If you're from Dalaran, tell them even less." },
      },
      again = {
        { id = "h_again", text = "Is there more? Be brief; I have no wish to be remembered on this shore." },
        { id = "h_again2", text = "You're persistent. Go on." },
      },
      choices = {
        { text = "Where did you study magic?", next = "xstudy" },
        { text = "How did you survive the wreck?", next = "xwreck" },
        { text = "What do you know of the naga?", next = "xnaga" },
        { text = "Fellow mage, what draws you to these ruins?", next = "xmage", when = { class = "MAGE" } },

        { text = "What business does a mage have in Azshara?", next = "business" },
        { text = "The others don't trust you, you know.", next = "trust" },
        { text = "Who sent you here, really?", next = "ysent" },
        { text = "You don't trust Patrick?", next = "ypatrick" },
        { text = "What did you see in Dalaran, before?", next = "w_dalaran" },
        { text = "Fine. Keep your secrets.", next = "END" },
      },
    },
    business = {
      lines = { { id = "bu_default", text = "Azshara is littered with the ruins of the Highborne, the greatest arcanists this world has known. Any mage worth the name would want to see them, wouldn't you agree?" } },
      choices = {
        { text = "Knowledge is worth the risk.", next = "BACK", reply = "Finally, someone sensible.", fx = { align = { light = -1 } } },
        { text = "The Highborne's magic destroyed the world. Leave it buried.", next = "BACK", reply = "Spoken like someone who has never read a page of it.", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    trust = {
      lines = { { id = "tr_default", text = "Let them stare; I do not care. I paid my fare like everyone else. If they need someone to blame for the wreck, they should look at the naga, not at me." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    w_dalaran = {
      lines = {
        { id = "w_dalaran_default", text = "Libraries that went down further than the city went up, and teachers who could make the rain fall upward for an afternoon's amusement. Then the Scourge came, and the Kirin Tor locked every door they had, and I was on the wrong side of most of them." },
      },
      choices = {
        { text = "You were locked out?", next = "w_dalaran2" },
        { text = "Do you miss it?", next = "w_dalaran2" },
      },
    },
    w_dalaran2 = {
      lines = {
        { id = "w_dalaran2_default", text = "Locked out, and then forgotten, which is worse. A student without a library is only a man with a lot of questions. The Highborne ruins are the only library that hasn't closed its doors to me. That should tell you more than I meant to say." },
        { id = "w_dalaran2_w1", when = { class = "MAGE" }, text = "You studied somewhere too, I imagine. Then you know what it is to love a library more than most people. Don't pretend you don't." },
      },
      choices = {
        { text = "Knowledge isn't worth any price.", next = "BACK", fx = { align = { order = 1 } }, reply = "Spoken like someone who still has a library. Keep it." },
        { text = "I'd have done the same.", next = "BACK", fx = { align = { order = -1 } }, reply = "You're more honest than the others on this beach, at least." },
        { text = "Let's speak of something else, Lindros.", next = "BACK" },
      },
    },
  },
  topics = {
    stormwind = { { id = "ytp_sw", text = "My patron lives in Stormwind. I'll say no more about him." } },
    ruins = { { id = "ytp_ruins", text = "The ruins of Azshara hold more secrets than the whole of Dalaran's library." } },
    highborne = { { id = "tp_xhighborne", text = "The masters of the arcane. Arrogant, yes, but magnificent in their arrogance." } },
    dalaran = { { id = "tp_xdalaran", text = "My alma mater. The Kirin Tor would not approve of this trip, so I didn't ask them." } },
  },
}

---------------------------------------------------------------------------
-- Elder Skygleam: a kaldorei elder honoured at the Lunar Festival, among Azshara's ruins.
---------------------------------------------------------------------------
P:NPC {
  key = "az_elder_skygleam", id = 15600, name = "Elder Skygleam", gender = "male",
  role = "questgiver", tier = "quest",
  temper = { "calm" }, values = { "tradition", "memory" },
  notices = { "race", "faction" },
  impression = {
    first = "An ancient night elf stands among the fallen pillars near the Ravencrest Monument, his gaze fixed on the stars. The ruins around him seem to hold their breath.",
    third = "{name} paid respects to Elder Skygleam of the Lunar Festival.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ishnu-alah, friend, and welcome back. The stars are bright tonight, and I am glad to share them with you once more." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "The old stones felt you coming. The ancestors watch you closely tonight, and I'd ask you to honor them properly." },
    { id = "g_default", text = "Ishnu-alah. You have travelled far to find an old elf among old stones, and I thank you for it." },
    { id = "g_festival", when = { holiday = "lunar" }, text = "The Lunar Festival has come round again, and the ancestors gather near the ruins tonight. I am glad you came to honor them." },
    { id = "g_back", when = { metBefore = true }, text = "The stars bring you back to me. Come, look up with me a while." },
  },
  start = "hello",
  nodes = {
    x8_raven = {
      lines = {
        { id = "x8_raven_1", text = "Lord Kur'talos Ravencrest, yes, though not as a friend, for he was a great lord and I counted stars. He served the Queen until he saw what her Highborne had become, and then he turned his house and his soldiers against them, and few lords of that court found such courage." },
        { id = "x8_raven_2", when = { race = "NightElf" }, text = "Lord Kur'talos Ravencrest, yes, and your line may owe him more than you know, child. He served the Queen until he saw what her Highborne had become, and then he turned his house against them when few lords had the courage." },
      },
      choices = {
        { text = "What became of him?", next = "x8_raven2" },
        { text = "Do many still remember him?", next = "x8_raven2" },
        { text = "His story can wait. Let me ask another thing.", next = "BACK" },
      },
    },
    x8_raven2 = {
      lines = {
        { id = "x8_raven2_1", text = "He fell in that war, betrayed by one who stood close beside him, and the resistance had to go on without him. This monument was raised long after, by those who remembered, and I come here in the festival season because so few remain who do." },
      },
      choices = {
        { text = "Then I'm glad someone remembers.", next = "BACK" },
      },
    },
    x8_forget = {
      big = true,
      lines = {
        { id = "x8_forget_1", text = "They forget that the stones were warm once, child, and that the people who lived among them were not so different from you. The young see ruins and think of treasure or of ghosts, but these were kitchens and gardens and nurseries before they were ruins. Tell me, what will you remember of this place?" },
      },
      choices = {
        { text = "That even the proudest empire fell. Pride must be watched.", next = "BACK", reply = "A sober lesson, and a true one. Carry it gently, and it will serve you.", fx = { align = { order = 1 } } },
        { text = "That it was beautiful. Ambition built it, after all.", next = "BACK", reply = "It did, and it was. I only ask that you remember the price alongside the beauty.", fx = { align = { order = -1 } } },
        { text = "Why does it matter what I remember?", next = "x8_forget2" },
      },
    },
    x8_forget2 = {
      lines = {
        { id = "x8_forget2_1", text = "One year I will not come back. Memory is all the elders carry to the living, and when the last of us who walked these streets is gone, the city will exist only in what people like you chose to keep." },
      },
      choices = {
        { text = "Then I'll keep what I can.", next = "BACK" },
      },
    },

    ylife = {
      lines = { { id = "ylife_x", text = "A star-reader in the temple of Elune at Eldarath. I mapped the heavens for the priestesses and warned them of omens. On the last night, the stars went wrong, and no one listened. Then the sea came in." } },
      choices = {
        { text = "What did the stars show?", next = "ystars" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ystars = {
      lines = { { id = "ystars_x", text = "A green light at the heart of the sky, where none should be. I told the High Priestess, and she told the court, and the court laughed. Should I have defied the court, or kept to my place?" } },
      choices = {
        { text = "Defied them. Truth matters more than rank.", next = "BACK", reply = "Perhaps. I have had ten thousand years to wish I had.", fx = { align = { order = -1 } } },
        { text = "Kept your place. You did what you could.", next = "BACK", reply = "A kind answer, child, and a sad one.", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yhighborne = {
      lines = { { id = "yhighborne_x", text = "I knew them, as a lamplighter knows the lords he lights the way for. Proud, beautiful and cold. Some of them still walk these ruins as ghosts, still proud, still certain they were right." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Skygleam, and in this season the people honour the elders who carry their memories. I carry a great many of them, and some are heavier than others." },
        { id = "h_q", when = { questActive = TODO_QUEST("Skygleam the Elder") }, text = "You have come to honour the elders, and your journey has been seen. Take this coin of ancestry, and carry the past gently." },
        { id = "h_ne", when = { race = "NightElf" }, text = "A child of the kaldorei, come to these ruins. Do you feel it, little one, the weight of what was lost here?" },
        { id = "yh_tauren", when = { race = "Tauren" }, text = "A child of the Earth Mother, come to honour an old elf. Your people and mine share the druids' craft, and so we share the moon tonight. I am Skygleam." },
      },
      again = {
        { id = "h_again", text = "The stars are patient. What else would you ask?" },
        { id = "h_again2", text = "Stay a while, child; the night is long." },
      },
      choices = {
        { text = "What keeps you here, among these ruins?", next = "ruins" },
        { text = "What does the festival mean to you?", next = "festival" },
        { text = "You watch the stars very closely.", next = "stars" },
        { text = "Are these the ruins of Queen Azshara's realm?", next = "queen", when = { race = "NightElf" } },
        { text = "Who were you in the old empire?", next = "ylife" },
        { text = "Did you know the Highborne?", next = "yhighborne" },
        { text = "Did you ever see the Queen?", next = "w_queen" },
        { text = "This monument bears the name Ravencrest. Did you know him?", next = "x8_raven" },
        { text = "What do the young forget, Elder?", next = "x8_forget" },
        { text = "Elune-adore, Elder.", next = "END" },
      },
    },
    ruins = {
      lines = { { id = "r_default", text = "I still see the lanterns. Most who come to Azshara see only ruins and satyrs, but these stones were once a city, and I walked its streets when I was young." } },
      choices = {
        { text = "What happened to it?", next = "happened" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    happened = {
      lines = { { id = "h2_default", text = "The Highborne's pride called the Burning Legion into the world, and the Well of Eternity tore itself apart. The sea took the heart of our empire, and what remains is what you see." } },
      choices = {
        { text = "Pride like that must never return.", next = "BACK", fx = { align = { order = 1 } } },
        { text = "Their ambition built wonders, though.", next = "BACK", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    festival = {
      lines = { { id = "f_default", text = "On this one night, the living and the remembered sit together. The druids light the sky at Moonglade, and the elders tell the young what the young have forgotten." } },
      choices = { { text = "Then tell me something I've forgotten.", next = "BACK", fx = { affinity = 1 } } },
    },
    stars = {
      lines = { { id = "s_default", text = "Elune's light is in every star, and I have counted them for more years than I can number. I find the counting comforting, though I always lose my place." } },
      choices = { { text = "That's a lovely way to pass the night.", next = "BACK" } },
    },
    queen = {
      lines = { { id = "q_default", text = "Her realm, yes, and her name still sits on this land like a curse. We do not speak it lightly, child, and you would do well not to either." } },
      choices = { { text = "I'll remember.", next = "BACK" } },
    },
    w_queen = {
      lines = {
        { id = "w_queen_default", text = "Once, child, from the lowest step of the temple at Eldarath, as she passed in a procession of lanterns. She was more beautiful than anything I have seen since, and she did not look at any of us. I remember thinking that the stars did not look at us either, and I forgave her for it." },
      },
      choices = {
        { text = "Do you still forgive her?", next = "w_queen2" },
        { text = "That's a strange memory to keep.", next = "BACK", reply = "Strange indeed, child, but the old keep what they cannot put down. I have tried to put it down." },
      },
    },
    w_queen2 = {
      lines = {
        { id = "w_queen2_default", text = "No. I forgave the woman who did not look at me. I cannot forgive the queen who opened the sky to the Legion. They were the same person, which is the hardest thing I have ever had to understand, and I have had ten thousand years to try." },
        { id = "w_queen2_w1", when = { race = "NightElf" }, text = "You are of my people. Remember that the beautiful and the terrible can wear the same face. It is the oldest lesson our people learned, and the most costly." },
      },
      choices = {
        { text = "That's a hard lesson.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Can we turn to something else, Elder?", next = "BACK" },
      },
    },
  },
  topics = {
    eldarath = { { id = "ytp_eld", text = "Eldarath was a city of white towers by the sea. Now the sea has it." } },
    elune = { { id = "ytp_elune", text = "Elune's light falls on Azshara still. It is gentler than the light of the old court." } },
    _none = { { id = "tp_none", text = "My memories hold nothing of that. Ask the druids of Moonglade, child." } },
  },
}

---------------------------------------------------------------------------
-- Xiggs Fuselighter: Ironforge pilot whose flying machine sets down at a helipad in Azshara.
---------------------------------------------------------------------------
P:NPC {
  key = "az_xiggs_fuselighter", id = 8517, name = "Xiggs Fuselighter", gender = "male",
  role = "questgiver", tier = "quest",
  communities = { "ironforge" }, temper = { "gruff" }, values = { "craft", "duty" },
  impression = {
    first = "A dwarf in goggles and a scorched flying cap stands beside a battered gyrocopter, tightening bolts with the tender care other dwarves keep for their beards.",
    third = "{name} met Xiggs Fuselighter, a dwarven pilot of Ironforge who flies into Azshara.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There ye are, friend! She's purrin' like a cat today, an' I'd let ye stand closer to the rotor than most, if ye like." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Clear o' the rotor, an' watch yerself. I'll talk if ye need me to, but keep yer hands well off my gyrocopter." },
    { id = "g_default", text = "Duck under the rotor, friend! She stops slow, and she's not fussy about what she chops." },
    { id = "g_back", when = { metBefore = true }, text = "Come tae check on her? She's still in one piece, and so am I. Mostly." },
  },
  start = "hello",
  nodes = {
    ylearn = {
      lines = { { id = "ylearn_x", text = "A gnome in Gnomeregan taught me, before the city fell. He crashed three times teaching me and laughed every time. I named the gyrocopter after him. She's called Fizzle. Don't laugh." } },
      choices = {
        { text = "What happened to your teacher?", next = "yteacher" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    yteacher = {
      lines = { { id = "yteacher_x", text = "He stayed behind when Gnomeregan was flooded with radiation, trying to shut the valves. Nobody's seen him since. I'd go and look, if the troggs weren't so thick. Should I risk it, or stay with my job?" } },
      choices = {
        { text = "Go. A friend is worth the risk.", next = "BACK", reply = "Aye. That's what I keep tellin' myself. One day, {g:lad|lass}. One day.", fx = { align = { order = -1 } } },
        { text = "Stay. The Explorers' League needs you here.", next = "BACK", reply = "Sensible answer, that. I'll keep flyin'.", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ydanger = {
      lines = { { id = "ydanger_x", text = "A blue dragon, sleeping on the cliffs past the ruins, bigger than Fizzle and the rest of Ironforge put together. I flew right over him. He opened one eye. I've never climbed so fast in my life." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Xiggs Fuselighter, pilot out of Ironforge. I fly where the King's men can't walk, and Azshara has more such places than I'd like." },
        { id = "h_q", when = { questActive = TODO_QUEST("Xiggs Fuselighter") }, text = "So they sent you, then. Good. Let's see what you've brought me, and quick, before the satyrs hear my engine cool." },
        { id = "yh_gnome", when = { race = "Gnome" }, text = "A gnome! Come look at my rotor coupling, would you? I swear she rattles at altitude and I can't find why." },
        { id = "yh_hunter", when = { class = "HUNTER" }, text = "Keep that pet clear of Fizzle's rotor, would you? Last wolf that sniffed her lost the tip of its tail, and it's never forgiven me." },
      },
      again = { { id = "h_again", text = "Quick, if there's more; I've a long flight home." } },
      choices = {
        { text = "What brings a dwarf pilot this far?", next = "why" },
        { text = "Is flying that thing safe?", next = "safe" },
        { text = "You keep glancing at the trees, Xiggs.", next = "satyrs" },
        { text = "A fellow {g:son|daughter} of Khaz Modan! How fares the mountain?", next = "kin", when = { race = "Dwarf" } },
        { text = "How did you learn to fly?", next = "ylearn" },
        { text = "What's the most dangerous thing you've seen here?", next = "ydanger" },
        { text = "What's the worst crash you've had?", next = "w_crash" },
        { text = "Safe flight, Xiggs.", next = "END" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Old ruins, old magic, and folk in Ironforge who want to know what's buried here before somebody else digs it up. Azshara was a kingdom once, and kingdoms leave a great deal behind." } },
      choices = {
        { text = "Better the Alliance study it than leave it to rot.", next = "BACK", fx = { align = { order = 1 } } },
        { text = "Some ruins should be left buried.", next = "BACK", fx = { align = { order = -1 } } },
        { text = "What exactly are they hoping to find?", next = "find" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    find = {
      lines = { { id = "fi_default", text = "Highborne writings, mostly, and anything that still hums with the old magic. The Explorers' League wants it catalogued, and the mages in Stormwind want it locked away, so I fly the maps and let them argue." } },
      choices = {
        { text = "Who draws the maps, then?", next = "maps" },
        { text = "Let me take this another way, Xiggs.", next = "BACK" },
      },
    },
    maps = {
      lines = { { id = "ma_default", text = "Me, from the air, with a pencil in my teeth and one hand on the stick. Half the coast's not on any chart in Ironforge yet, and the half that is, I drew wrong the first time." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    satyrs = {
      lines = { { id = "sa_default", text = "Aye, and with good reason. The satyrs and the Highborne ghosts in those woods don't care for engines, and the blue dragons over the cliffs care for them even less. I land quick and leave quicker." } },
      choices = {
        { text = "Dragons? Should I worry?", next = "dragons" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    dragons = {
      lines = { { id = "dr_default", text = "Only if you go poking about their shore, east past the ruins. They've never come after me, but I've seen one take a wyvern clean out of the sky, and I'd rather not learn how they feel about gyrocopters." } },
      choices = { { text = "I'll keep my distance. Something else.", next = "BACK" } },
    },
    kin = {
      lines = { { id = "ki_default", text = "Ha! Loud and smoky as ever, {g:lad|lass}, and the Thunderbrew still flows. I miss the forges something fierce out here, but that stays between us." } },
      choices = { { text = "Your secret's safe. Something else.", next = "BACK" } },
    },
    safe = {
      lines = { { id = "s_default", text = "Safer than walking through Azshara, {g:lad|lass}, I'll promise you that much. The worst I've had is a fire in the engine and a soft landing in a lake." } },
      choices = { { text = "That's not as reassuring as you think.", next = "BACK" } },
    },
    w_crash = {
      lines = {
        { id = "w_crash_default", text = "Into the Bay of Storms, two summers back, when a gust came off the cliffs and flipped me tail over goggles. I swam to shore holding the propeller, because a dwarf doesnae leave his propeller, and a naga watched me the whole way without lifting a finger." },
      },
      choices = {
        { text = "It didn't attack you? How did you manage that?", next = "w_crash2" },
        { text = "You saved the propeller?", next = "w_crash2" },
      },
    },
    w_crash2 = {
      lines = {
        { id = "w_crash2_default", text = "Couldnae say, {g:lad|lass}. Maybe it was laughing, if naga laugh. I've a theory it thought I was too daft to be worth the bother. I rebuilt the whole 'copter round that propeller, and I've never flown as well since." },
        { id = "w_crash2_w1", when = { race = "Dwarf" }, text = "Ye'll understand, bein' from the mountain. A dwarf's gear is half his soul, and the other half's in his beard." },
      },
      choices = {
        { text = "Never leave the propeller.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Can we turn to something else, Xiggs?", next = "BACK" },
      },
    },
  },
  topics = {
    gyrocopters = { { id = "ytp_gyro", text = "Gyrocopters are the finest invention ever, after beer." } },
    explorers_league = { { id = "ytp_el", text = "The Explorers' League pays me to fly and look. Best job in the world, mostly." } },
    _none = { { id = "tp_none", text = "Can't help you there. Ask me about engines, or ask someone else." } },
  },
}

-- Hydraxian Honor Guard
P:NPC {
  key = "road_hydraxian_honor_guard", id = TODO_NPC("Hydraxian Honor Guard"), name = "Hydraxian Honor Guard",
  role = "soldier", tier = "service",
  impression = {
    first = "A crest of foam hangs motionless above the water.",
    third = "{name} spoke with Hydraxian Honor Guard.",
  },
  greetings = {
    { id = "g_first", text = "Speak before the tide turns." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Speak before the tide turns. Duke Hydraxis has little patience for those who bring the stink of flame into his waters." },
        { id = "h_return", when = { metBefore = true }, narr = "A crest of foam hangs motionless above the water.", text = "I remember you. Come a little closer." },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "Whom do you guard against?", next = "detail" },
        { text = "Can fire reach this far?", next = "place" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The servants of Ragnaros would boil away the sea if they could. They have found the sea willing to fight back." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Even here the tide carries ash from distant shores. Crush it between your fingers and tell me you feel no heat." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}

-- Spirit of Azuregos
P:NPC {
  key = "road_spirit_of_azuregos", id = TODO_NPC("Spirit of Azuregos"), name = "Spirit of Azuregos",
  role = "citizen", tier = "service",
  impression = {
    first = "The spectral dragon seems to be suppressing a yawn.",
    third = "{name} spoke with Spirit of Azuregos.",
  },
  greetings = {
    { id = "g_first", text = "I had hoped that being a spirit might discourage visitors." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I had hoped that being a spirit might discourage visitors. Apparently the living will go to extraordinary lengths to interrupt my studies." },
        { id = "h_return", when = { metBefore = true }, text = "You again. Do you have any idea how much study I could have accomplished by now?" },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "Did you really entrust a shard to a fish?", next = "detail" },
        { text = "How would anyone find it again?", next = "place" },
        { text = "Was it at least a large minnow?", next = "story" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "A minnow is a splendid custodian. No pockets to pick, no taste for treasure and an entire ocean in which to disappear." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "That is precisely the quality I prized in the arrangement. You might consult a very good engineer if you insist on spoiling it." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "It was a very special minnow. I suspect you will find the distinction significant when you meet." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}
