-- Cassandra Wheeler, food and drink at Farholde Keep. Voice: bibles/cassandra.md
-- Feeds a keep that remembers half rations, and won't let anyone leave her counter hungry if she can help it.
local P = RPGDialogueAPI:Pack("rpgd.riverglades")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "cassandra", id = TODO_NPC("Cassandra Wheeler"), name = "Cassandra Wheeler", title = "Food & Drink",
  bible = "bibles/cassandra.md", role = "vendor", tier = "service",
  communities = { "farholde" }, temper = { "warm", "brisk" }, values = { "kind", "practical" },
  notices = { "weary", "drink" },
  impression = {
    first = "She watches every soldier at her counter to see who isn't eating.",
    third = "{name} met Cassandra Wheeler, who keeps Farholde Keep fed from her food and drink stall.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's my favourite, back for more! Sit down, love, I kept a bowl of the good stew warm in case you came by." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I see you're back. I'll feed you, because I feed everyone, but don't expect me to smile while I ladle it." },
    { id = "g_bread", text = "Bread's fresh, ale's cold, and the stew's whatever the hunters brought in. What'll it be?" },
    { id = "g_back", when = { metBefore = true }, text = "There you are, love! Good, you looked thin last time." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, and I'll wager you didn't eat a proper meal the whole time. Sit down, I'll find you something." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "Look at you, filled out and fighting fit. My cooking, I'll take the credit, whatever you say." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "Folk at the keep have been saying nice things about you, love. Have a bun on the strength of it." },
  },

  notice = {
    { id = "n_hungry", cat = "weary", when = { resSick = true },
      text = "You look like death, love, and I mean that the old-fashioned way. Eat something before you fall over in my doorway." },
    { id = "n_drunk", cat = "drink", when = { drunk = { min = 1 } },
      text = "Had a few at the port already, have you? Then you'll want bread to soak it up, love, before you go anywhere near a horse." },
  },

  start = "hello",
  nodes = {
    x8_chap = {
      lines = {
        { id = "x8_chap_1", text = "Every morning, love, a pot of broth with barley and whatever greens I can get, because the coughing lot can't keep down anything heavier. Sister Rowland says it's doing more good than half her prayers, though I suspect she says that to make me carry the pot up myself." },
      },
      choices = {
        { text = "Is the coughing getting any better?", next = "x8_chap2" },
        { text = "Broth and prayer together. That's a good pairing.", next = "BACK", reply = "Right you are, love, and the broth works faster, though don't tell Sister Rowland." },
        { text = "Bless you for it. Let's talk of something else.", next = "BACK" },
      },
    },
    x8_chap2 = {
      lines = {
        { id = "x8_chap2_1", text = "A little, for the ones who came in early, and not at all for the ones who waited. That's the lesson I keep trying to teach the young ones, love: you come down off the line feeling poorly, you come straight to me or the Sister, and you don't play brave about it." },
      },
      choices = {
        { text = "That's sense, and I'll heed it myself.", next = "BACK", reply = "See that you do. I'll have no heroes coughing in my dining hall." },
      },
    },
    x8_skip = {
      lines = {
        { id = "x8_skip_1", text = "The Commander, mostly, who takes a bowl to his maps and forgets it's there until it's cold, and Bertrand, who eats standing on his scaffold like a man who's never heard of a table. And the new recruits sometimes, when they're too frightened of the ride to keep anything down." },
      },
      choices = {
        { text = "How do you get them to eat?", next = "x8_skip2" },
        { text = "You keep a close eye on everyone, don't you?", next = "sa_eye" },
      },
    },
    sa_eye = {
      lines = {
        { id = "sa_eye_1", text = "Somebody has to, love, because soldiers will mind their swords and forget their own bellies. I know who's eaten, who's slept and who's been crying behind the stables, and I keep all three to myself." },
      },
      choices = {
        { text = "I'll mind my own belly, then.", next = "BACK" },
      },
    },
    x8_skip2 = {
      lines = {
        { id = "x8_skip2_1", text = "The Commander I shame into it, the dwarf I bribe with dark ale, and the young ones I just sit with until the bowl's empty. Nobody ever won a fight on an empty belly, love, and I'll not have anybody in Farholde try it." },
      },
      choices = {
        { text = "Farholde's lucky to have you watching.", next = "BACK" },
        { text = "Shaming the Commander takes nerve.", next = "BACK", reply = "Nerve, love, and a ladle. He knows which one I'd use first." },
      },
    },

    -- Deeds pass: the scouts the player freed from the Twilight's Shroud.
    dd_cages = {
      lines = { { id = "dc_default", text = "They were, and some of them still are, though they'll mend. The youngest won't talk about the Shroud at all; he only eats and stares at the river, so I keep his bowl full and don't ask him anything." } },
      choices = {
        { text = "A soldier who can't pay should still get fed.", next = "BACK", reply = "I tell the quartermaster so every week, love, and he hates hearing it as much as you'd think.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "If they can't pay, they can go hungry like anyone else.", next = "BACK", reply = "You've never watched a hungry boy pick up a sword, love. I have, and I'll not do it again.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Is there anything they need?", next = "dd_cages2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    dd_cages2 = {
      lines = { { id = "dc2_default", text = "Time, love, and food, and somebody who doesn't ask what they saw in there. Sister Rowland has the worst of them in the chapel, and the rest I can manage with soup and nagging." } },
      choices = {
        { text = "Feed them up and send them back. Demar needs every sword.", next = "BACK", reply = "He does, and they'll go, because they're soldiers and that's what soldiers do. I'll just make sure they go with full bellies.", fx = { align = { order = 1 } } },
        { text = "They've done enough. Let them rest, whatever Demar says.", next = "BACK", reply = "Don't let the Commander hear you say it, love, but I've been hiding the youngest in my kitchen for two days, and nobody's come looking yet.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_cages", tags = { "news" }, when = { questDone = TODO_QUEST("No Soldier Left Behind") },
          text = "Riftan's scouts came down off the line, all five of them, thin as rakes and eating like wolves. They told me who opened their cages, love, so sit down and let me have a proper look at you." },
        { id = "h_dd_curly", when = { questDone = TODO_QUEST("Helping Hands") },
          text = "Hurley from the logging camp was in for oats and couldn't stop talking about how you fetched Curly back out of the woods. He talks more than he eats, that one, and he doesn't eat much." },
        { id = "h_dd_mugg", when = { questDone = TODO_QUEST("Eye of Mugg") },
          text = "The Commander took a second bowl of stew the night you brought back that ogre's eye, and he's never once taken a second bowl. I knew then something had gone right for this keep." },
        { id = "h_default", key = true, text = "Cassandra Wheeler, and this is my counter. Every soldier in Farholde comes past it sooner or later, and I make sure none of them goes past it hungry." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf! You'll want the dark ale, then, which nobody else here drinks. I keep a cask for Bertrand, and he won't miss a pint." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "Your quiver's half empty, hunter. If you bring me boar or crawdad from the river, I'll know what to do with it, and so will every hungry soldier in the keep." },
      },
      again = {
        { id = "h_again", text = "Anything else, love? I've a pot on." },
      },
      choices = {
        { text = "Riftan's scouts were in a bad way when I found them.", next = "dd_cages", when = { questDone = TODO_QUEST("No Soldier Left Behind") } },
        { text = "How do you keep the keep fed?", next = "fed" },
        { text = "What's the gossip around the counter?", next = "gossip" },
        { text = "Do you remember the siege?", next = "siege" },
        { text = "Let me see what you have.", next = "BUSINESS" },
        { text = "What's in the stew today?", next = "w9_stew" },
        { text = "Do you send food up to Sister Rowland's chapel?", next = "x8_chap" },
        { text = "Who doesn't eat at your counter, then?", next = "x8_skip" },
        { text = "Thanks, Cassandra.", next = "END" },
      },
    },

    w9_stew = {
      lines = { { id = "w9_stew_d", text = "Crawdad from the river, boar if the hunters were lucky, and onions, because onions are always lucky, love. There's a little of everything in it, and if you ask what the green bits are, I'll tell you they're herbs and you'll believe me." } },
      choices = {
        { text = "What are the green bits?", next = "w9_stew2" },
        { text = "It smells wonderful.", next = "BACK", reply = "Course it does, love. Onions always smell like home." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    w9_stew2 = {
      lines = { { id = "w9_stew2_d", text = "Herbs, love, I just told you. Well, mostly herbs, and a bit of riverweed that Bertrand swears by, and he's the only one in Farholde who's never once been sick, so I trust him on it." } },
      choices = {
        { text = "Then I'll have a bowl.", next = "BACK", reply = "Good, sit down. You look like you've been living on hope and hardtack." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    fed = {
      lines = { { id = "fe_default", text = "Fish from the sea, boar from the hills when the hunters are lucky, and bread from flour that comes in by sea and costs too much. I stretch it, and I stretch it, and somehow it stretches." } },
      choices = {
        { text = "It can't always be enough.", next = "fed_enough" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    fed_enough = {
      lines = { { id = "fn_default", text = "Some weeks. When it's thin, I feed the ones riding out first and the rest of us eat what's left, and nobody complains, because everybody here remembers the siege." } },
      choices = {
        { text = "The riders first? That seems right.", next = "fed_riders" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    fed_riders = {
      big = true,
      lines = { { id = "fr_default", text = "It's how Demar wants it, and I agree, mostly. Though I sneak a bit extra to the sick ones in Sister Rowland's chapel, and if she notices, she hasn't said." } },
      choices = {
        { text = "Good. The sick need it more than the rules do.", next = "BACK", reply = "Hush, now, Demar counts the sacks and I tell myself the same. Don't tell him, mind, or I'll be cooking for the riders alone.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Orders are orders, even in a kitchen.", next = "BACK", reply = "Mostly, I follow them. The sick ones only get the scrapings, honest.", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    gossip = {
      lines = { { id = "go_default", text = "Who's courting whom, who drank too much at the port, and whether the Commander's ever going to sleep. Mostly it's worry, love, dressed up as gossip." } },
      choices = {
        { text = "Folk here seem worried about something.", next = "gossip_worry" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    gossip_worry = {
      lines = { { id = "gw_default", text = "The cultists in their fortress up the river, the soldiers coughing in the chapel, and the Horde over at Rog'mar. Nobody says Stormwind's coming to help, and nobody's said it in years." } },
      choices = {
        { text = "Maybe I can change that.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "twilights_hammer" } } },
      },
    },

    siege = {
      lines = { { id = "si_default", text = "Back then I was just a girl, and I remember being hungry, and I remember the night the Brotherhood rode out of the gate and didn't stop. After that I decided nobody in this keep would ever go hungry again if I could help it." } },
      choices = {
        { text = "And you've kept that promise.", next = "BACK", fx = { affinity = 2, learn = { "siege_of_farholde" } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Farholde born and bred, love, and I've fed it since I could reach the counter. There's not much more to say than that." } },
    advice = { { id = "tp_ad", text = "Eat before you fight, not after, because after you might not be in a state to." } },
    siege_of_farholde = { { id = "tp_siege", text = "Half rations and no ships. I was small, but I remember every hungry night of it." } },
    bolvar = { { id = "tp_bolvar", text = "Lord Bolvar sends us letters, love, and very little else, and you can't feed a keep on letters. I'll say that much and no more; the Knight Commander says plenty on that score." } },
    holy_light = { { id = "tp_holy_light", text = "Sister Rowland prays over the sick in the chapel, and I bring them soup, and between the two of us I think we do some good. The Light can have the credit, so long as they eat." } },
    booty_bay = { { id = "tp_booty_bay", text = "The boats from the south bring salt fish and gossip, and both of them smell of Booty Bay. I'll take the fish, love, and leave the gossip on the dock." } },
    second_war = { { id = "tp_second_war", text = "Farholde stood through the old war when the orcs came to the gate, and my mother kept the ovens going the whole time. I learned that a full belly holds a wall as well as any mortar does." } },
    _none = { { id = "tp_none", text = "Couldn't tell you, love. Ask whoever's next in my queue; they'll have an opinion." } },
  },
}
