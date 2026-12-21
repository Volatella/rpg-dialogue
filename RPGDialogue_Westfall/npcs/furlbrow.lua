-- Farmer Furlbrow (Theodore), squatting at the Jansen Stead. Voice: bibles/furlbrow.md
-- Lost his farm to the Defias and his wagon to the road.
local P = RPGDialogueAPI:Pack("rpgd.westfall")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "furlbrow", id = TODO_NPC("Farmer Furlbrow"), name = "Farmer Furlbrow",
  bible = "bibles/furlbrow.md", role = "farmer", tier = "quest",
  communities = { "westfall_farms" }, temper = { "cowardly" }, values = { "honest" },
  notices = { "startle", "mount", "lock_taint" },
  impression = {
    first = "He insists they're only minding the place for now.",
    third = "{name} met Farmer Furlbrow, driven from his pumpkin farm by thieves, who still hopes to go home.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's you. Come in; we're still just minding it, but you're welcome." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "This isn't our place, and you're not welcome in it." },
    { id = "g_porch", text = "This isn't our place, you understand. We're just minding it for now." },
    { id = "g_deed", when = { questActive = TODO_QUEST("Furlbrow's Deed") }, text = "The deed? You've found our deed? Oh, let me see it, please, let me see." },
    { id = "g_watch", when = { questDone = TODO_QUEST("The Forgotten Heirloom") }, text = "It still ticks, you know, and I wind it every morning like a silly old man." },
    { id = "g_away", when = { away = 14 }, text = "Oh, it's you, and after {away}! I'd half feared something dreadful had happened, though I fear that about most things these days." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown so strong since we first met by this wagon, and I'm a little in awe of it. I wish I'd half your nerve, and I'd settle for a quarter of it." },
    { id = "g_word_intim", when = { word = "intimidated" }, text = "I heard you gave someone round the farms a proper fright. Please don't do it to me, because I frighten easily enough on my own." },
  },

  notice = {
    { id = "n_startle", cat = "startle", place = "replace", when = { stealthed = true },
      text = "Light's sake! Don't creep up on a man like that, not out here, not after what we've been through." },
    { id = "n_horse", cat = "mount", when = { mounted = true },
      text = "Lovely animal. Don't let it near our wagon wheel; it's the only one that still turns." },
    { id = "n_lock_taint", cat = "lock_taint", when = { class = "WARLOCK", taint = { min = 30 } },
      text = "There's fel on you, and I know the smell, because I've lain awake wishing I had the nerve to go looking for it. You look like someone who found what I was afraid of finding." },
  },

  start = "hello",
  nodes = {
    dd_blanchy_f = {
      lines = {
        { id = "dd_blanchy_f_a", text = "Better than me, I'd say, and she's the only one of us who doesn't lie awake at night thinking about the farm. She pulled our plough for eleven years, and I wasn't going to leave her behind when the Defias came." },
      },
      choices = {
        { text = "You did right by her. Loyalty runs both ways.", next = "dd_blanchy_f2", fx = { align = { honor = 1 } }, reply = "Kind of you. Plenty of folk on the road told me I ought to have sold her." },
        { text = "A horse is a horse. You should have sold her.", next = "dd_blanchy_f2", fx = { align = { honor = -1 } } },
      },
    },
    dd_blanchy_f2 = {
      lines = {
        { id = "dd_blanchy_f2a", text = "Besides, who'd buy a tired old mare in Westfall these days, and what would Verna say? No, she stays with us, and when we get the farm back she'll be the first one through the gate." },
      },
      choices = { { text = "I hope that day comes soon. Something else.", next = "BACK" } },
    },

    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I tell Verna we will, and I mostly believe it. The land's still ours in my heart, whatever the thieves think. Maybe the earth remembers whose it was." } },
      choices = {
        { text = "Hold on to hope, Theodore. The land remembers you.", next = "BACK", reply = "I'll try, friend, I will, though hope's a heavy thing to carry with a broken wagon. Verna carries most of it for me.", fx = { align = { light = 1 } } },
        { text = "Let it go. Start fresh somewhere safer.", next = "BACK", reply = "Somewhere safer, {g:he|she} says, as if there's anywhere in Westfall that fits. I'll think on it, but I'll not like it.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Any means? I've lain awake thinking about that, I'll not lie to you, and some nights I'd have shaken hands with anything that offered. But Verna would know, and she'd never look at me the same, so the farm stays lost until somebody honest fetches it." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Any means? I've lain awake thinking about that, I'll not lie to you, and with that thing of yours watching me now I can almost feel what it would offer. But Verna would know, and she'd never look at me the same, so the farm stays lost until somebody honest fetches it." },
      },
      choices = {
        { text = "Then I'll leave it to honest hands, Theodore.", next = "BACK", reply = "Right you are, and Verna would thank you for saying so. Somebody honest will come along, I keep telling myself.", fx = { align = { light = 1 } } },
        { text = "Honest hands lost it. Mine could bring it back.", next = "BACK", reply = "Maybe so, maybe so, and I'll not ask how. Just don't tell Verna it was me who said yes.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, Theodore.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Not one, no; there were too many, and they came at night with torches. But a dozen like you might have, and the king sent none, so here we sit, with Blanchy and a broken wagon." } },
      choices = {
        { text = "I'll help take back what's yours.", next = "BACK", reply = "You would? Then I'll stop counting the days on the wagon wheel and start counting them toward home.", fx = { align = { honor = 1 } } },
        { text = "It's gone, old man. Look forward instead.", next = "BACK", reply = "Easy said, friend, but I'm old and forward looks a lot like this wagon. I'll try, for Verna's sake.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "He chased the first of them off the porch and never came back, and I like to think he's out there somewhere, chasing gnolls. Verna says I'm a fool for hoping, and she's right, but I hope anyway." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "He chased the first of them off the porch and never came back, and I like to think he's out there somewhere, chasing gnolls. That {pet} has the look of a loyal beast too, so keep it close, because the Defias don't spare animals." },
      },
      choices = {
        { text = "I'll keep watch for him, Theodore.", next = "BACK", reply = "That's more than anyone else has offered, friend. He's a brown dog with one floppy ear, if you see him.", fx = { align = { light = 1 } } },
        { text = "He's gone. Best not to hope.", next = "BACK", reply = "Verna says the same, and you're both right, and I'll hope anyway. A man needs something to whistle for.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xmage = {
      lines = { { id = "xma_default", text = "I asked a mage that once, on the road out of Elwynn, and he looked at the axle like I'd asked him to raise the dead. Turns out spells don't come cheap, and neither do wheelwrights out here, so here we sit." } },
      choices = {
        { text = "A proper wheelwright beats any spell, Theodore.", next = "BACK", reply = "I said so to Verna, and she laughed at me, so it's nice to be right for once. If you know one, send him our way.", fx = { align = { order = 1 } } },
        { text = "Forget the wagon. Take what you need and walk.", next = "BACK", reply = "Walk, and leave Blanchy and everything we have left? No, friend, we'll wait for the wheel.", fx = { align = { order = -1 } } },
        { text = "Will you ever go back to the farm?", next = "back" },
      },
    },
    druid_talk = {
      lines = { { id = "dt_default", text = "Stormwind needed timber to rebuild after the orcs burned it, and Westfall had timber to give. They paid us for it, too, for a while. Now the wind blows straight off the sea, and the topsoil goes with it." } },
      choices = {
        { text = "Plant a windbreak. I'll show you which saplings will take.", next = "BACK", reply = "You'd do that? Then I'll plant them myself, every one, if we ever get the farm back. Show me which ones before you go.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "That's what comes of selling your land to a city.", next = "BACK", reply = "Aye, it is, and I'm ashamed of it, but we were hungry and they paid well. Nobody thought the wind would come.", fx = { align = { light = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Every night, and Verna does it twice as often as I do. Nobody's answered with a wheelwright yet, but you came up the road, so maybe somebody's listening after all." } },
      choices = {
        { text = "Someone is listening, Theodore. Hold on to that.", next = "BACK", reply = "I'll try, friend, and I'll tell Verna you said so. She'll be pleased, though she'll pretend she already knew.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Prayer won't mend a wagon wheel. Hands will.", next = "BACK", reply = "They will, if I can find a pair that knows wheels. Mine only know shovels, and they're getting old.", fx = { align = { light = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Nobody, I expect. The thieves have the house, Stormwind has its own troubles, and I've a broken wagon and a tired horse, so if there's justice left in this kingdom, it hasn't come down the road to Westfall yet." } },
      choices = {
        { text = "The law will reach Westfall again. I'll see that it does.", next = "BACK", reply = "Do that, and I'll believe in the king again, and I'll even tell Verna I was wrong. That's a rare thing.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Forget the law, Theodore. Take your farm back by force.", next = "BACK", reply = "By force, me? I couldn't take back a hen from a fox, friend. I'll leave that to braver men.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else, Theodore.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "visit_first", key = true, priority = 34, when = { metBefore = false,
          ["not"] = { any = { { questActive = TODO_QUEST("The Forgotten Heirloom") }, { questDone = TODO_QUEST("The Forgotten Heirloom") } } } },
          text = "I've checked this pocket six times since we left the farm. I know full well my watch is in the wardrobe back home." },
        { id = "visit_curious", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("The Forgotten Heirloom"), npcFlagBefore = "furlbrow_intro_curious", ["not"] = { npcFlag = "furlbrow_report" } },
          text = "Did you get into the farmhouse? I can see something on a chain in your hand." },
        { id = "visit_kind", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("The Forgotten Heirloom"), npcFlagBefore = "furlbrow_intro_kind", ["not"] = { npcFlag = "furlbrow_report" } },
          text = "Is that my watch? Verna's going to say I've kept her waiting long enough." },
        { id = "visit_ready", priority = 25, when = { questReady = TODO_QUEST("The Forgotten Heirloom"), ["not"] = { npcFlag = "furlbrow_report" } },
          text = "Is that my watch you've got there? I'd know that dent in the case anywhere." },
        { id = "dd_blanchy_f", tags = { "news" }, when = { questDone = TODO_QUEST("Poor Old Blanchy") },
          text = "Blanchy's eating proper oats again, thanks to you, and she's got some life back in her eyes. Verna sings to her in the mornings now, and I haven't heard Verna sing since we left the farm." },
        { id = "dd_stew_f", when = { questDone = TODO_QUEST("Westfall Stew") },
          text = "Salma Saldean says you helped her with her stew, and she brought a bowl round for Verna and me. Good neighbours are still good neighbours, even when the neighbourhood's gone to the Defias." },

        { id = "h_druidx", when = { class = "DRUID" },
          text = "You've the look of the forest about you. We had trees here once, before the war and the woodcutters took them all." },
        { id = "h_default", text = "Theodore Furlbrow's the name. Verna and I grew pumpkins north of here until the thieves came, and now we grow nothing." },
        { id = "h_deed_before", when = { questBefore = TODO_QUEST("Furlbrow's Deed") },
          text = "They made me give up the deed. Stood over me till I did. It's out there somewhere, in one of their pockets." },
        { id = "h_deed_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Furlbrow's Deed"), days = 3 } },
          text = "Our deed, with our names on it, Verna's and mine. The note says they kept it to copy for their forgeries, but not anymore." },
        { id = "h_heirloom", when = { questActive = TODO_QUEST("The Forgotten Heirloom"), ["not"] = { questReady = TODO_QUEST("The Forgotten Heirloom") } },
          text = "It's my pocket watch. Verna's father gave it to me the day we wed, and it's in the wardrobe at the old house, with thieves sleeping in our beds." },
        { id = "h_heirloom_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("The Forgotten Heirloom"), days = 3 } },
          text = "Her father's watch, and you brought it back to me. I've nothing to give you but this handshake, and it's a good one." },
        { id = "h_wagon", text = "We tried to leave for Elwynn, but the wagon broke on the road. So here we are in someone else's empty house, sharing it with the mice and waiting on a wheel." },
        { id = "h_dream", when = { metBefore = true }, text = "I dreamt about the pumpkins again, each one as big as a wagon wheel. Then I woke up and remembered, but it was a good dream while it lasted." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "If you'd come a year ago, maybe I'd still be on my farm, and maybe not, but I'd have liked to see you try." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Is that your beast? We had a dog once, a good dog, before the thieves came, and I miss him more than the pumpkins." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Verna will be glad of a priest, since she's been doing all the praying and I've not been much help with it." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "If the Light's finally come to Westfall, it'll find plenty of work waiting." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "You've a smell of brimstone about you, stranger. Verna won't like it, but I'm past minding much." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A dwarf shaman. We're only minding this spot for now, you understand. If your spirits could speak to our farm, they'd find it full of thieves." },
      },
      again = {
        { id = "h_again", text = "Something else? I've time enough, since time's about all I've got." },
        { id = "h_again2", text = "I'm only watching the road for a wheelwright." },
      },
      choices = {
        { text = "Which farm is yours?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "furlbrow.visit_first", ["not"] = { npcFlag = "furlbrow_intro" } },
          reply = "Look for the pumpkin patch west of here. The house behind it was ours, till the thieves moved in.",
          fx = { trait = { curious = 1 }, npcFlag = { set = { "furlbrow_intro", "furlbrow_intro_curious" } } } },
        { text = "Who gave you the watch?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "furlbrow.visit_first", ["not"] = { npcFlag = "furlbrow_intro" } },
          reply = "Verna's father gave it to me on our wedding day. Told me I'd best be on time for the rest of my life.",
          fx = { trait = { kind = 1 }, npcFlag = { set = { "furlbrow_intro", "furlbrow_intro_kind" } } } },
        { text = "Here's your watch. Shall I wind it for you?", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("The Forgotten Heirloom"), ["not"] = { npcFlag = "furlbrow_report" } },
          reply = "Let me do it, please. There's a little catch on the third turn, and I've missed the feel of it.",
          fx = { trait = { kind = 1 }, npcFlag = "furlbrow_report" } },
        { text = "Your watch says I'm just in time for supper.", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("The Forgotten Heirloom"), ["not"] = { npcFlag = "furlbrow_report" } },
          reply = "Then it must have stopped the night we left. I can almost smell what Verna had on the stove.",
          fx = { trait = { witty = 1 }, npcFlag = "furlbrow_report" } },
        { text = "How's Blanchy doing, Theodore?", next = "dd_blanchy_f", when = { questDone = TODO_QUEST("Poor Old Blanchy") } },

        { text = "There used to be trees here, by the look of the stumps.", next = "druid_talk", when = { class = "DRUID" } },
        { text = "Will you go back to your farm?", next = "back" },
        { text = "What happened the night you left?", next = "night" },
        { text = "You could fix the wagon and go.", next = "wagon" },
        { text = "What did the thieves take from you?", next = "deed" },
        { text = "Fear isn't a sin, Theodore.", next = "courage", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "I remember your pumpkins. Everyone did.", next = "pumpkins", when = { origin = "human_westfall_farmhand" } },
        { text = "Can I help?", next = "BUSINESS" },
        { text = "I could get your deed back from the Defias.", next = "rogue", when = { ["not"] = { questDone = TODO_QUEST("Furlbrow's Deed") }, class = "ROGUE" } },
        { text = "Couldn't magic mend your wagon, Theodore?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "A warrior might have saved your farm, Theodore.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "What happened to your dog, Theodore?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Have you prayed about the farm, Theodore?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Who'll answer for taking your farm, Theodore?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Would you take back your farm by any means, Theodore?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "I'd guess you'll get your farm back one day, Theodore.", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Take care, Theodore.", next = "END" },
      },
    },
    back = {
      big = true,
      lines = {
        { id = "b_default", text = "Verna says yes, and I say yes when she's listening. Truth is, I don't know if I've the stomach for it anymore." },
      },
      choices = {
        { text = "You will. Give it time.", next = "BACK", reply = "Maybe you're right, and maybe the soil will forgive me for leaving it. Verna's always been the patient one, so I'll borrow some of hers until I find my own again.", fx = { affinity = 2, trait = { kind = 1 }, align = { light = 1 } } },
        { text = "There's no shame in starting over.", next = "BACK", reply = "No, I suppose there isn't, though it feels like there is. Verna will have to be brave enough for both of us again.", fx = { align = { light = -1 }, affinity = 1, trait = { skeptical = 1 } } },
        { text = "What would it take?", next = "back_take" },
      },
    },
    back_take = {
      lines = { { id = "bt_default", text = "The thieves gone, and the Harvest Watchers, those walking scarecrows, gone too, and me not jumping every time a crow lands. That last one's the hardest." } },
      choices = {
        { text = "The first two, I can help with.", next = "BACK", reply = "The third I'll handle myself, somehow. Thank you, friend, it means more than I can say.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Thieves and scarecrows are the militia's problem, not mine.", next = "BACK", reply = "Aye, the militia's, and they've got more problems than men. I'll keep jumping at crows, then.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    night = {
      lines = {
        { id = "ni_default", text = "Verna heard it first, a noise out in the fields. I looked out and they were everywhere, red in the lamplight, so we took what we could carry and ran." },
        { id = "ni_done", when = { questDone = TODO_QUEST("The Forgotten Heirloom") },
          text = "We ran so fast I left the one thing I'd have carried through fire, and you fetched it back. I still can't believe it." },
      },
      choices = {
        { text = "You must have left things behind.", next = "watch" },
        { text = "Running kept you both alive.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
      },
    },
    watch = {
      lines = { { id = "wa_default", key = true, text = "My pocket watch, in the wardrobe. Verna's father gave it to me on our wedding day, and I left it for thieves. I'd like it back before I'm too old to wind it." } },
      choices = {
        { text = "I'll find it.", next = "BACK", fx = { affinity = 2, trait = { brave = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    wagon = {
      lines = { { id = "wg_default", text = "With what? The wheel's split clean through, and nobody out here mends wheels anymore, because they've all gone east. So we sit, and Verna calls it resting." } },
      choices = {
        { text = "Others stayed on their farms. Why not you?", next = "saldean" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    saldean = {
      lines = { { id = "sd_default", text = "Farmer Saldean down the road is as stubborn as a stump. I begged him to pack up and come with us, and he laughed at me. Well, I'm not stubborn, I'm stuck, and there's a difference." } },
      choices = {
        { text = "I'd wager he says the same of you.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Maybe staying takes a different courage.", next = "BACK", fx = { affinity = -1, trait = { stern = 1 } } },
      },
    },
    deed = {
      lines = { { id = "de_default", text = "Our deed, to start with. The thieves leaned on me till I signed it over, and I'm not proud of it. They'd have burned the house with us in it." } },
      choices = {
        { text = "What use is a deed to thieves?", next = "forgery" },
        { text = "You did what you had to.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
      },
    },
    forgery = {
      lines = { { id = "fg_default", text = "To copy, so they could forge their own deeds and call our farms theirs, all neat and legal. Paper's a weapon too, in the wrong hands." } },
      choices = {
        { text = "Then the deed's worth fighting for.", next = "BACK", reply = "I'll keep it under my shirt where it belongs. Thank you for understanding, friend.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Paper's only paper. Hold the land and let them forge all they like.", next = "BACK", reply = "Easy to say when they haven't forged your name on a deed. I'll keep mine close, thank you.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    courage = {
      big = true,
      lines = { { id = "co_default", text = "Isn't it? It feels like one. A man's supposed to stand in front of his wife, not behind her holding the lamp." } },
      choices = {
        { text = "You got her out alive, Theodore. Wagons can be mended.", next = "BACK", reply = "Aye, I suppose I did, and Blanchy did, too. I'll try to remember that tonight.", fx = { affinity = 3, align = { light = 1 }, trait = { kind = 1 } } },
        { text = "Then stand in front of her next time.", next = "BACK", reply = "Next time, aye, if there is one, and I'll not run. I promise you that, and myself.", fx = { align = { light = -1 }, affinity = -1, trait = { stern = 1 } } },
      },
    },
    pumpkins = {
      lines = { { id = "pu_default", text = "You remember them? Rows and rows of them, orange right up to the hills, and somebody still remembers. Thank you for that." } },
      choices = {
        { text = "They'll grow again.", next = "BACK", reply = "Do you think so? I'd like to see that, just once more before I'm too old to carry them.", fx = { affinity = 3, align = { light = 1 } } },
        { text = "Those fields are gone, friend. Best let them go.", next = "BACK", reply = "You're right, friend, but it's a hard thing to let go of a field you planted. Verna's better at it than me.", fx = { align = { light = -1 } } },
      },
    },
    rogue = {
      lines = { { id = "rogue_l", text = "Could you? Quietly, I mean, without anyone getting hurt? Because I've no wish to see another soul die over a piece of paper with my name on it." } },
      choices = {
        { text = "Quietly. Nobody will even know I was there.", next = "BACK", reply = "Quietly, thank you, that's all I want. Verna doesn't need to hear about blood on her account.", fx = { affinity = 2, align = { honor = -1 } } },
        { text = "Not quietly. They should know who took it back.", next = "BACK", reply = "Oh, dear, that sounds like trouble, and they'll come looking. Do it however you must, but mind yourself.", fx = { align = { honor = 1 }, trait = { brave = 1 } } },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You've been kind to us, and we've had little kindness since the farm." },
    },
    grievance = {
      { id = "dp_gv", text = "You've been rude, and we've had enough of that." },
    },
    deadmines = { { id = "tp_deadmines", text = "The Defias are down in the old Moonbrook mines, they say, and that's where all our stolen grain must have gone. I'd like to see it again, just to know it went somewhere." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "Verna and I went to the Darkmoon Faire when it camped by Goldshire, years back, and I bought her a little carved horse. She said it looked just like Blanchy, and I thought so too." } },
    holy_light = { { id = "tp_holy_light", text = "I'm no churchman, but I've prayed more since we lost the farm than I did in thirty years of having one. The Light hasn't answered yet, but Verna says it's thinking it over." } },
    second_war = { { id = "tp_second_war", text = "The orcs came within a mile of this farm in the Second War and turned back for reasons nobody ever explained. The Defias didn't turn back, and that's the difference, I suppose." } },
    theramore = { { id = "tp_theramore", text = "A man came through on the road saying Lady Proudmoore's giving land to settlers in Theramore. Verna says we'd never survive a sea crossing with Blanchy, and she's right, and I'd never leave her anyway." } },
    knows = {
      { id = "tp_knows", text = "I've had a lot of time to think, sitting here by a broken wagon. Ask me about any of this, if you've a mind to." },
    },
    background = { { id = "tp_bg", text = "I grow pumpkins and I'm husband to Verna, which is the better job of the two. There's not much else to me, these days.", next = "night" } },
    advice = { { id = "tp_ad", text = "Get out of Westfall while you still can, or don't, since nobody listens to me anyway. Saldean certainly doesn't." } },
    defias = { { id = "tp_defias", text = "Please, don't ask me about them. I see red masks every time I close my eyes." } },
    old_blanchy = { { id = "tp_blanchy", text = "She's pulled our wagon longer than I can remember, and now she can barely pull herself. Verna won't hear of selling her." } },
    westfall = { { id = "tp_westfall", text = "There were pumpkins here once, rows of them all the way to the hills. You'd never believe it now." } },
    _none = { { id = "tp_none", text = "I don't know much anymore. Ask Verna; she remembers for both of us." } },
  },
}
