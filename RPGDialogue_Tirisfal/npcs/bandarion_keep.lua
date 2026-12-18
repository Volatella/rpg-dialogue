-- Bandarion Keep (Forever): the Forsaken paladins' order on the bluffs west of Deathknell,
-- and Bareth Dawnstone, held captive at the Crusader's Outpost. Voice: bibles/bandarion_keep.md
local P = RPGDialogueAPI:Pack("rpgd.tirisfal")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "danitha", id = TODO_NPC("Danitha Morr"), name = "Danitha Morr",
  bible = "bibles/bandarion_keep.md", role = "questgiver", tier = "major",
  communities = { "bandarion_keep" }, temper = { "steady", "warm" }, values = { "devout", "loyal", "dutiful" },
  private = { "background" },
  notices = { "paladin", "origin", "light" },
  impression = {
    first = "The Light is an old friend who has started to hurt her.",
    third = "{name} met Danitha Morr, who leads the Forsaken paladins at Bandarion Keep and named it for her fallen friend, Garek Bandarion.",
  },

  greetings = {
    { id = "g_default", text = "Welcome to Bandarion Keep. Mind the stairs on your way up; we haven't mended half of them yet." },
    { id = "g_back", when = { metBefore = true }, text = "Back again? Good. Sit, if you've a moment, and tell me what the glades are saying about us." },
    { id = "g_paladin", when = { class = "PALADIN", race = "Scourge" }, text = "Welcome, {g:brother|sister}. Come up and sit with me; the Light is easier to bear in company." },
    { id = "g_tarnished", when = { questActive = TODO_QUEST("The Tarnished") }, text = "Shadowvale is southwest, past the lake. Come back with the head of Gelhardt, who leads the Tarnished, or not at all." },
    { id = "g_away", when = { away = 14 }, text = "You've been gone {away}, and I'd begun to worry. We're few enough that I notice when one of us goes quiet." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8, class = "PALADIN" }, text = "You carry the Light more easily than when you first came up the hill, though I doubt it burns any less." },
  },

  notice = {
    { id = "n_knight", cat = "origin", when = { origin = "forsaken_risen_knight" },
      text = "You stand like one of the Silver Hand, with your weight on the back foot and your shield arm ready. Old habits outlive us all, it seems." },
    { id = "n_green", cat = "paladin", when = { class = "PALADIN", maxLevel = 12 },
      text = "You still flinch when the Light comes; I can see it in your hands. That passes, or rather you learn to stop flinching, which is nearly the same thing." },
    { id = "n_priest", cat = "light", when = { class = "PRIEST", race = "Scourge" },
      text = "A priest of the Forsaken, up here among us. Your brothers in the Undercity would not approve, so I'll take your visit as a kindness." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "I'm Danitha Morr, the closest thing this keep has to a commander. We are paladins who woke dead and found the Light still waiting for us, and we mean to serve the Forsaken with it, whether they want us to or not." },
        { id = "h_touring", tags = { "news" }, when = { questActive = TODO_QUEST("Touring the Grounds") },
          text = "Breton sent you up, then. You've seen what we have, which isn't much yet, but it's ours, and there are walls to raise and roofs to mend before it's a proper home. We'd be grateful for your hands." },
        { id = "h_tarnished", tags = { "news" }, when = { questActive = TODO_QUEST("The Tarnished") },
          text = "Gelhardt and his Tarnished are in Shadowvale, southwest of here. It pains me to cross blades with our old brothers and sisters, but every Forsaken they kill is another reason for the Undercity to fear us all." },
        { id = "h_tarnished_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("The Tarnished"), days = 3 } },
          text = "Gelhardt was a knight once, and I knew men like him in life. It gives me no joy to see his head in a sack, but it may take years to win the Forsaken's trust, and I won't have him squander any more of it." },
        { id = "h_token", tags = { "news" }, when = { questActive = TODO_QUEST("A Token of Good Faith") },
          text = "Take the head to the Dark Lady and say as little as you can. She'll judge us by what we do, not by anything we say in our own defence." },
        { id = "h_token_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("A Token of Good Faith"), days = 5 } },
          text = "She told you they'd be watching, did she? Then let them watch, because we've nothing to hide and a great deal to prove." },
        { id = "h_divinity", when = { questActive = TODO_QUEST("A Lesson in Divinity") },
          text = "Small acts of service, done well, are how we keep hold of the grace that made us paladins. Go and do what I asked, and come back to me when it's done." },
        { id = "h_diplomatic", tags = { "news" }, when = { questActive = TODO_QUEST("Diplomatic Incident") },
          text = "Trevan Rol at the Sepulcher will know more than I do. If we can find those Earthen Ring travellers, the Horde may start to think of us as something more than a curiosity." },
        { id = "h_nonpal", when = { race = "Scourge", ["not"] = { class = "PALADIN" } },
          text = "You're no paladin, but you climbed the hill to see us, and few of the Forsaken have bothered. Ask whatever you like." },
        { id = "h_horde", when = { race = { "Orc", "Troll", "Tauren" } },
          text = "The Horde sends visitors now. Good; I'd rather your people saw what we are with their own eyes than heard about us from an apothecary." },
      },
      again = {
        { id = "h_again", text = "I've letters waiting, but they've waited this long." },
        { id = "h_again2", text = "I'd rather answer a question than let it fester." },
        { id = "h_again3", text = "The keep is quiet for once, {class}, and I've learned to make use of it." },
      },
      choices = {
        { text = "Who was Bandarion, that the keep bears his name?", next = "garek" },
        { text = "Why does the Dark Lady mistrust you?", next = "sylvanas" },
        { text = "Who are the Tarnished?", next = "tarnished" },
        { text = "What does it mean to be a paladin now?", next = "divinity" },
        { text = "How can a dead woman hold the Light?", next = "light_np", when = { ["not"] = { class = "PALADIN" } } },
        { text = "Does the Light ever stop burning, Danitha?", next = "burn", when = { class = "PALADIN" } },
        { text = "I was a knight of the Silver Hand, before.", next = "knight", when = { origin = "forsaken_risen_knight" } },
        { text = "Leonid wanted you to join the Argent Dawn.", next = "leonid", when = { questDone = TODO_QUEST("A Righteous Cause") } },
        { text = "The priests in the Undercity call you heretics.", next = "xpriest", when = { class = "PRIEST", race = "Scourge" } },
        { text = "Put me to work, Danitha.", next = "BUSINESS" },
        { text = "Light be with you.", next = "END" },
      },
    },

    garek = {
      lines = {
        { id = "ga_default", text = "Garek Bandarion was the first captain of the Deathguard, and as far as anyone knows, the first of us to lift the Light again after death. He gave his life against the Scourge when Naxxramas came for the Undercity, and I named this place for him so the Forsaken wouldn't forget it." },
      },
      choices = {
        { text = "You knew him well?", next = "garek_friend" },
        { text = "What was this place before?", next = "dawnswatch" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    garek_friend = {
      lines = {
        { id = "gf_default", text = "Well enough to argue with him, which was the only way to know Garek. He found the Light again and hardly knew what to do with it, and when he died, I decided someone had better find out." },
      },
      choices = {
        { text = "So you went looking for others like you.", next = "order" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    order = {
      lines = {
        { id = "or_default", text = "I did, and I found them in ditches and graveyards and burned-out chapels, knights who'd woken dead and couldn't bring themselves to pray. One young man I found sitting at his own grave, a Crusader once, killed by the men he served beside." },
      },
      choices = {
        { text = "A Crusader, among your paladins?", next = "cormack" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    cormack = {
      big = true,
      lines = {
        { id = "co_default", text = "Cormack, Gavinrad the Dire's son, taught the old ways of the Silver Hand by his father before he ever wore the red. The Light burns him now, as it burns us all, but it still answers him, and I helped him see that it respects his faith even if it no longer spares his flesh." },
      },
      choices = {
        { text = "What he does now is all that matters.", next = "BACK", reply = "That's how I see it, and it's how I'd want to be judged myself. Cormack has given this order more than most, and the red is long gone from his shoulders.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A man who wore the red should be watched, Danitha.", next = "BACK", reply = "Watched, yes, and he'd say so himself, which is why I trust him. We all wore colours once that we'd rather forget, {class}.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    dawnswatch = {
      lines = {
        { id = "dw_default", text = "Dawn's Watch, raised by Lordaeron's army on Northface Rock. The Argent Dawn held it after the fall, until they went east to the Plaguelands and left it to the weeds and the murlocs, and we've been patching it up ever since." },
      },
      choices = {
        { text = "That's a great deal of patching.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    sylvanas = {
      big = true,
      lines = {
        { id = "sy_default", text = "Look at the tabards we used to wear. Men in those colours hunted and burned a great many of the Forsaken, and the Dark Lady remembers what the living did in the Light's name as well as any of them. When they look at a paladin, that's what they see first." },
        { id = "sy_token", when = { questDone = TODO_QUEST("A Token of Good Faith") },
          text = "You heard her yourself, so you know she only tolerates us. Still, she didn't send Gelhardt's head back, and from the Dark Lady that's very nearly a compliment." },
      },
      choices = {
        { text = "Then serve her loyally until she sees otherwise.", next = "BACK", reply = "That is what I intend, and what every knight in this keep has sworn. Loyalty given patiently is the only kind she'll ever believe.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "She hasn't earned your loyalty, Danitha.", next = "BACK", reply = "Perhaps not yet, but she freed us, and that's a debt I'll not pretend away. I'll serve her, and let her judge us by what we do.", fx = { affinity = -1, align = { order = -1 } } },
        { text = "Do you fear she'll turn on you?", tag = "Persuade", next = "syl_truth",
          check = { pass = { any = { { disposition = { min = 65 } }, { class = "PALADIN", race = "Scourge" }, { questDone = TODO_QUEST("A Token of Good Faith") } } } },
          fail = { next = "syl_no", fx = { affinity = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    syl_truth = {
      lines = {
        { id = "st_default", text = "Some nights, yes. She has said she may one day decide we're not worth tolerating, and she meant every word, so I build this order as though each season could be our last. I don't tell the recruits that, and I'd thank you not to either." },
      },
      choices = {
        { text = "Your secret's safe with me.", next = "BACK", fx = { affinity = 2 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    syl_no = {
      lines = {
        { id = "sn_default", text = "That's between me and the Dark Lady, {class}. Ask me something I can answer without sounding like a traitor or a fool." },
      },
      choices = { { text = "I had something else on my mind, then.", next = "BACK" } },
    },

    tarnished = {
      lines = {
        { id = "ta_default", text = "Risen paladins who carried their old hatreds out of the grave. They hold the Light and turn it on the Forsaken, the very people we swore to protect, and each one they kill makes it easier for our detractors to stoke mistrust of us all." },
      },
      choices = {
        { text = "Couldn't you try to bring them back to the fold?", next = "tarnished_mercy" },
        { text = "Who leads them?", next = "gelhardt" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    tarnished_mercy = {
      big = true,
      lines = {
        { id = "tm_default", text = "I tried, with the first few. They called me an abomination in the same breath they used for their prayers, and two of my brothers fell before I stopped trying." },
      },
      choices = {
        { text = "Then they've chosen, and the sword is the only answer.", next = "BACK", reply = "It's the answer I came to as well, though I came to it slowly and over two graves. Strike true, and don't let their prayers stay your hand.", fx = { align = { light = -1 } } },
        { text = "Keep trying anyway. They were knights once.", next = "BACK", reply = "You're kinder than I've managed to be, and perhaps that's why the Light still keeps you close. If you can reach one of them, I'll gladly be proven wrong.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    gelhardt = {
      lines = {
        { id = "ge_default", text = "Rudolph Gelhardt, a commander in life, and I suspect he still thinks he is one. He has holed up in a farmhouse in Shadowvale with his zealots, and I mean to send his head to the Dark Lady as proof that we tend our own house." },
        { id = "ge_done", when = { questDone = TODO_QUEST("The Tarnished") },
          text = "Gelhardt is dead, thanks to you, though I doubt he's the last of his kind. The grave seems to send back as many fanatics as it does saints." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
        { text = "I'll go, then. Farewell, Danitha.", next = "END" },
      },
    },

    divinity = {
      lines = {
        { id = "dv_default", text = "It means divinity, which isn't the pursuit of godhood but the pursuit of good itself, for its own sake. We've all come here through one tragedy or another, and it would be easy to lose the grace that made us paladins in the first place." },
      },
      choices = {
        { text = "Good for its own sake, even for those who hate you?", next = "divinity_hate" },
        { text = "What do you ask of your paladins?", next = "divinity_ask" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    divinity_hate = {
      big = true,
      lines = {
        { id = "dh_default", text = "Especially for them, because doing good for people who already love you costs nothing. When a Forsaken flinches from one of us and then thanks us anyway, that's a little of the old hatred undone." },
      },
      choices = {
        { text = "Then I'll do good whether they thank me or not.", next = "BACK", reply = "Most of my knights didn't understand the heart of this order so well on their first day. Go and do it, and don't count the thanks.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Kindness to people who hate you is a fool's errand.", next = "BACK", reply = "A fool's errand, perhaps, but it's the only one worth running. Somebody has to break the chain, and I'd rather it was us.", fx = { align = { light = -1 } } },
      },
    },
    divinity_ask = {
      lines = {
        { id = "da_default", text = "Small things, mostly, done well and without being asked: a beggar fed, a Deathguard's friend brought home, a cellar cleared. The grand deeds will come, but the Forsaken will trust us for the small ones first." },
        { id = "da_done", when = { questDone = TODO_QUEST("A Lesson in Divinity") },
          text = "Billmuth's commander has the Crusade's plans now, and the Deathguard are talking about a paladin who brought one of their own back. That one deed did more for us than a year of my letters to the Undercity." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
        { text = "Then I'd better get to work.", next = "BUSINESS" },
      },
    },

    light_np = {
      big = true,
      lines = {
        { id = "ln_default", text = "Painfully, and badly at first. The Light is anathema to the power that raised us, and it burns, but it still answers, and I've come to think the pain is how it reminds us it's there." },
      },
      choices = {
        { text = "Faith that burns is still faith.", next = "BACK", reply = "Faith still, and the burning keeps it honest. A faith that cost us nothing would be very easy to lose.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A power that burns you is no friend.", next = "BACK", reply = "No, not a friend, but something truer than one, I think. A friend tells you what you want to hear, and the Light only tells me I'm still here.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    burn = {
      lines = {
        { id = "bu_default", text = "No, and I've stopped wishing it would. When I was alive the Light came easily and I took it for granted, and now every time it answers it costs me something, so I think I understand it better than I ever did." },
      },
      choices = {
        { text = "I'll learn to bear it, then.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    knight = {
      big = true,
      lines = {
        { id = "kn_default", text = "So you know the oath, and you know the people we swore it to are the Forsaken now, whatever they think of us. Leonid of the Argent Dawn calls our state a condition to be cured, but I call it who we are, and I'd sooner serve Lordaeron as I am than wait for a cure." },
      },
      choices = {
        { text = "The oath still holds. I'll keep it.", next = "BACK", reply = "You're one of us, whatever the Undercity thinks of it. Keep it as I do, for the people we have, and not the ones we lost.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "The oath died with Lordaeron, Danitha.", next = "BACK", reply = "Lordaeron died, but its people walk the Glades still, and I swore to them, not to a crown. You're free to think otherwise, but you'll not change my mind.", fx = { affinity = -1, align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    leonid = {
      big = true,
      lines = {
        { id = "le_default", text = "Leonid is an old friend, and he means well, but among the Argent Dawn we'd be weapons against the Scourge and patients waiting for a cure. Our fledgling order has to find itself among our own kind, and that is why it matters so much that we stay." },
      },
      choices = {
        { text = "You were right to refuse him. Our place is here.", next = "BACK", reply = "Then we stand together on it, and I'll tell Leonid so when he writes again. He'll sigh, but he'll understand.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The Dawn would have kept you safe. You should have gone.", next = "BACK", reply = "Safe, yes, and smaller, and waiting for a cure that might never come. I'd rather be a knight here than a patient there.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xpriest = {
      lines = {
        { id = "xp_default", text = "Some of them do, and I can't blame them, because they remember the Light carried as a torch to burn them. But the Light that answers you and the one that answers me aren't so different, and one day I'd like to sit down with your brothers and say so." },
      },
      choices = {
        { text = "I'll tell them you said so.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "That's kindly said, and I'll not pretend it's unwelcome. We hear so little praise at the keep that I'd half forgotten what to do with it." },
        { id = "s2", text = "Garek used to say such things to cheer the squires, and I see now why it worked. Thank you; I'll carry that up the stairs with me tonight." },
        { id = "s3", when = { class = "PALADIN", race = "Scourge" }, text = "From one who carries the Light in dead hands as I do, that means a good deal more than courtesy. Thank you, {g:brother|sister}." },
      },
      fail = {
        { id = "f1", text = "You needn't sweeten me, friend, because I'd have heard you out regardless. A knight learns early to tell a kind word from a convenient one." },
        { id = "f2", text = "I've been praised by bishops who later called me an abomination, so fine words weigh very little with me now. Tell me plainly what it is you want." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha, you've a soldier's mouth on you, and I've missed that since the old barracks. Go on and laugh at us; we're dead paladins in a ruin, and I know how it looks." },
        { id = "s2", text = "It'll take better than that to sting me, though I'll grant you had the nerve to try. I like someone who tests the ground before standing on it." },
      },
      fail = {
        { id = "f1", text = "I've buried friends for this keep, and I'll not hear it mocked by someone who hasn't bled for it. Mind your tongue under my roof." },
        { id = "f2", text = "The Crusade says worse of us every day, and says it with torches, so you've neither hurt me nor made me laugh. I thought better of you than that." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "You've steel in you, and I'll not pretend I didn't feel it. I'd sooner have that pointed at Shadowvale than at me, so say what you need and we'll leave it there." },
        { id = "s2", text = "There's no call to square up to me, though I'll own that you do it well. Very well, you've my full attention." },
      },
      fail = {
        { id = "f1", text = "I held a line against the Scourge with the Light burning my own hands, and you think to frighten me with a hard look. Stand down, before you shame yourself." },
        { id = "f2", text = "I don't frighten, friend, because I died already, and what's left is mostly stubbornness and prayer. Threaten my people again and you'll leave by the broken stairs." },
      },
    },
  },
  confides = {
    { id = "cnf_1", text = "The cellars beneath Shadowvale run much deeper than the Deathguard think, and Hilda believes something of the Scourge is still waking down there." },
    { id = "cnf_2", text = "Leonid of the Argent Dawn has offered more than once to take this whole order east to Light's Hope, and I've turned him down every time." },
    { id = "cnf_3", text = "The murlocs at the lake below the keep will trade fish for scraps of iron, and they've warned us of Crusade patrols more than once." },
  },
  blurts = {
    { id = "bl1", text = "The Crusade means to burn the zeppelin tower outside Brill, and they're bold enough to try it. If you're any friend to the Forsaken at all, warn the Deathguard before I have to." },
    { id = "bl2", text = "The Solliden farmers have thrown in with the Crusade at their outpost, and they feed the zealots from their own fields. That's where Bareth was taken, and they mean to try him for the crime of existing." },
    { id = "bl3", text = "The Dark Lady all but openly sneers at this keep, and half her court would be glad to see us gone. I never put that in my letters." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "You're a good soul, {name}, whatever else the plague did to you, and I've learned not to say that lightly. Most who climb these stairs want something from us, and you've given more than you've taken." },
      { id = "rg_earned", when = { fondness = "earned" }, text = "You've done right by this keep when nobody was watching and nobody would have thanked you. That's divinity, whether or not you'd call it that." },
      { id = "rg_paladin", when = { class = "PALADIN" }, text = "You carry the Light in hands that it burns, and you haven't put it down. I know what that costs, {g:brother|sister}, better than anyone in Tirisfal." },
      { id = "rg_al_light", when = { alignment = { axis = "light", min = 30 } }, text = "There's Light in you, and you haven't turned it into a torch to burn people with. After the Crusade, that's the thing I most hoped to see again." },
      { id = "rg_al_dark", when = { alignment = { axis = "light", max = -30 } }, text = "You walk closer to the shadow than I'd like, and I won't pretend otherwise. Still, you've been kind to us, and I'd sooner judge you by that than by what you pray to." },
    },
    confide = {
      { id = "cf_1", text = "In life the Light came to me as easily as breathing, and I never once thanked it. Now every prayer costs me, and I think I've finally learned what it was worth." },
      { id = "cf_2", text = "I argued with Garek the week before he fell, over something so small I can't remember it now. I named this keep for him partly out of love and partly, I think, to apologise." },
    },
    trust = {
      { id = "tr_1", text = "Trust Hilda, however she barks, because she'd carry any of us off a battlefield on her back. Trust Jorin's counts and Breton's heart, and you won't go far wrong here." },
      { id = "tr_2", text = "Trust the Argent Dawn more than you'd expect to. Leonid has never once lied to me, even when the truth would have been unkind." },
      { id = "tr_court", when = { race = "Scourge" }, text = "In the Undercity, trust very few of the Dark Lady's court where we're concerned. They'd see this order ended, and they're patient about it." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the Tarnished in Shadowvale, who still look like knights from a distance. By the time you're close enough to see their eyes, they've already drawn." },
      { id = "wo_2", text = "Watch the Solliden fields after dusk, because the farmers there feed the Crusade and keep watch for it. A Forsaken caught on their land doesn't come back." },
      { id = "wo_3", text = "Watch your temper in Brill, if you wear the Light. The Deathguard there remember the Crusade's paladins, and they don't always stop to ask which kind you are." },
    },
    worries = {
      { id = "wy_1", text = "That the Dark Lady will one day decide we're more trouble than we're worth. I build every wall here as though this season might be our last, and I pray I'm wrong." },
      { id = "wy_2", text = "The young ones who come to us, still flinching from the Light. I worry I'm asking them to bear a pain that will break them before it makes them stronger." },
      { id = "wy_3", text = "I worry about the first Tarnished I tried to save. I lost two brothers bringing him in, and he turned on us anyway, and I still don't know if I was wrong to try." },
    },
    hopes = {
      { id = "hp_1", text = "I hope that one day a Forsaken in Brill watches a paladin walk by and thinks nothing strange of it. That would be enough for me." },
      { id = "hp_2", text = "I hope Bareth comes home, and that he still believes the Light is worth it when he does. He's young, and the Crusade will try very hard to teach him otherwise." },
    },
    favor = {
      { id = "fv_1", text = "Do one kind thing for a Forsaken in Brill who doesn't expect it, and don't tell them it came from us. That's how hearts change, slowly and quietly." },
      { id = "fv_2", text = "If you pass Shadowvale, put the Tarnished down cleanly, with no cruelty in it. They were our brothers once, and they deserve that much from someone." },
    },
    friendship = {
      { id = "fr_1", text = "I count you a friend, {name}, and in this keep that's not a small word. We've too few of them to spend them carelessly." },
      { id = "fr_earned", when = { fondness = { best = "earned" } }, text = "After everything you've done for this keep? You're one of us in all but oath, and if you ever wanted to take that oath, I'd stand beside you while you did." },
      { id = "fr_al_light", when = { alignment = { axis = "light", min = 30 } }, text = "We walk the same road, you and I, with the same burn in our hands. Yes, you're my friend, and I'd say so in front of the Dark Lady herself." },
    },
    never_told = {
      { id = "nt_1", text = "Some mornings I wake and, just for a moment, I'm in my mother's house in Andorhal and none of it has happened yet. Then the Light stings when I pray, and I remember." },
      { id = "nt_2", text = "When I found Cormack at his own grave, I nearly left him there, because I was afraid of what he'd become. I'm ashamed of that, and he's never known." },
    },
    grievance = {
      { id = "gv1", text = "I try to see the good in everyone who climbs to this keep, and with you I've had to try very hard. If I'm honest, I'm tired of trying." },
      { id = "gv_values", when = { grudge = "values" }, text = "You treat being strong as leave to be cruel, and I've seen where that road ends. It ends in Scarlet red, with the Light in the hand and hatred in the heart." },
      { id = "gv_town", when = { grudge = "town" }, text = "Brill talks, and the letters that reach this keep talk too. Very few of them have anything kind to say of you." },
      { id = "gv_wronged", when = { grudge = "wronged" }, text = "You spoke to me as though a Forsaken paladin were a joke in poor taste. I've heard that from the Crusade and from the Undercity both, and I didn't expect it from you." },
    },
    amends = {
      { id = "am1", text = "Do some good for its own sake, with nobody watching and nothing to gain. That's all divinity ever asked of any of us." },
      { id = "am_wronged", when = { grudge = "wronged" }, text = "Speak to us as you would to any knight of the Silver Hand. We were knights once, and some of us still are." },
    },
    spite = {
      { id = "sp1", text = "The Light abandons your sort long before you notice it's gone. I'd pray for you, but I'm not sure you'd want me to." },
      { id = "sp_values", when = { grudge = "values" }, text = "I think you'd have worn Scarlet red very comfortably, and I don't say that lightly. I knew those people, and I've buried some of them." },
    },
    knows = {
      { id = "t_kn", text = "Letters reach me from Brill, the Undercity and Light's Hope, and the murlocs bring the rest. Ask, and I'll tell you what I can." },
      { id = "t_kn_warm", when = { disposition = { min = 65 } }, text = "You've done right by this keep, so I'll tell you what I don't put in my letters." },
    },
    scarlet_crusade = { { id = "tp_crusade", text = "They wield the Light with hatred in their hearts, and they call us the abomination. I knew some of them in life, and I pray for them, though I'd still not turn my back on one." } },
    argent_dawn = { { id = "tp_argent", text = "Good people, and Leonid is the best of them. They held this keep before us, and they'd have us back among them if I'd let them." } },
    background = { { id = "tp_bg", text = "A knight of the Silver Hand, once, and now whatever this is. I'm still deciding what to call it, and so is the Dark Lady." } },
    _none = { { id = "tp_none", text = "I don't know, and I won't guess at it. Ask Jorin; he hears everything that comes up the road." } },
    _gated = {
      { id = "gt1", text = "That's a thing I keep for friends of this keep, and you're not that yet. Stand with us a while, and then I'll speak of it gladly." },
      { id = "gt2", text = "I'll not talk of that with someone I've only just met. Forgive me, but trust comes slowly here, and for good reason." },
    },
  },
}

P:NPC {
  key = "breton", id = TODO_NPC("Breton Samuels"), name = "Breton Samuels",
  bible = "bibles/bandarion_keep.md", role = "questgiver", tier = "quest",
  communities = { "bandarion_keep" }, temper = { "warm", "earnest" }, values = { "kind", "loyal" },
  notices = { "paladin", "greenness" },
  impression = {
    first = "He greets whoever climbs the hill as though they'd come home.",
    third = "{name} met Breton Samuels, who welcomes new arrivals at Bandarion Keep and keeps the Vile Fin murlocs from its gates.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome home, friend, and welcome back! The gate still sticks, but the murlocs have learned to fear your name." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "At the gate again? Watch it, because it sticks, and watch the murlocs, because I won't be watching them for you." },
    { id = "g_default", text = "Welcome home, friend. Watch the gate; it sticks." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, and in one piece. That's more than the murlocs can say." },
    { id = "g_murloc", when = { questActive = TODO_QUEST("Murlocs at the Gates") }, text = "These murlocs just don't quit, do they? Keep at it." },
    { id = "g_paladin", when = { class = "PALADIN", race = "Scourge" }, text = "Good to see you, {g:brother|sister}. The Light keep you, even when it stings." },
  },

  notice = {
    { id = "n_green", cat = "greenness", when = { maxLevel = 9, race = "Scourge" },
      text = "Freshly risen, aren't you? You've still got grave dirt under your nails. Don't worry; it took me a month to stop finding it." },
    { id = "n_paladin", cat = "paladin", when = { class = "PALADIN", race = "Scourge", maxLevel = 14 },
      text = "You hold your hammer the way I held mine when I first woke, as if it might bite you. It won't, though the Light might." },
  },

  start = "hello",
  nodes = {
    brt_first = {
      lines = {
        { id = "brt_first_d", narr = "He smiles a little ruefully and scratches at the gate's rusted hinge.", text = "That they're welcome, first of all, because nobody's told them so since they woke. Then I show them where the bunks are and warn them that the Light will hurt the first time they call on it here. Most of them don't believe me until they try, and then they come and find me at the gate." },
      },
      choices = {
        { text = "What do you say when they come to find you?", next = "brt_fi_after" },
        { text = "Do any of them leave?", next = "brt_fi_leave" },
        { text = "Tell them the whole truth from the start, burns and all.", next = "brt_fi_truth", fx = { align = { honor = 1 } } },
        { text = "Let them believe a little longer. The truth can wait.", next = "brt_fi_spare", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    brt_fi_after = {
      lines = { { id = "brt_fi_after_d", text = "I sit with them on the steps and tell them about my own first time, when I dropped my hammer in the courtyard and swore like a dockhand. It makes them laugh, usually, and a laugh is as good a place as any to begin a vigil." } },
      choices = {
        { text = "I'd have liked to see that.", next = "BACK", reply = "Ask Hilda. She saw it, and she's never once let me forget it.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    brt_fi_leave = {
      lines = { { id = "brt_fi_leave_d", text = "A few do. One lad went back to Brill after a week and joined the Deathguard, and he still waves when he passes on the road. I don't count that as losing him, only as him finding a different way to be useful." } },
      choices = {
        { text = "That's a generous way to see it.", next = "BACK", reply = "It's the only way I can see it and still sleep, so I'll keep it.", fx = { affinity = 1 } },
        { text = "Let's speak of something else, Breton.", next = "BACK" },
      },
    },
    brt_fi_truth = {
      lines = { { id = "brt_fi_truth_d", text = "That's Hilda's view as well, and she says it a good deal louder than you. I do tell them, you know, but I've found that a warm word before the hard one makes the hard one easier to hear." } },
      choices = {
        { text = "Warmth first, then the truth.", next = "BACK", reply = "Just so. You'd make a fair gatekeeper yourself, friend.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    brt_fi_spare = {
      lines = { { id = "brt_fi_spare_d", text = "I'm tempted, every single time. But a recruit who's lied to on their first night won't trust me on their second, and trust is about the only thing we've plenty of up here." } },
      choices = {
        { text = "Then keep spending it wisely.", next = "BACK", reply = "I will. It's cheaper than murloc spears, and it lasts longer.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "If you've come seeking the fellowship of your fellow paladins, you've come to the right place. I'm Breton Samuels, and I meet whoever climbs the hill, which lately has been more murlocs than recruits." },
        { id = "h_secondhome", tags = { "news" }, when = { questActive = TODO_QUEST("A Second Home") },
          text = "Another fresh recruit? Shari Stilwell sent you, I'd wager, and she sends only the good ones. Welcome to Bandarion Keep, {g:brother|sister}, and welcome home." },
        { id = "h_murloc_before", when = { questBefore = TODO_QUEST("Murlocs at the Gates"), class = "PALADIN" },
          text = "Normally we'd show a newcomer more hospitality, but the Vile Fins are at our gates again. You look like you've seen some action, and I could use a hand driving them back." },
        { id = "h_murloc_active", tags = { "news" }, when = { questActive = TODO_QUEST("Murlocs at the Gates") },
          text = "They lurk in the bluffs along the road to the east and in the camps around the lake to the west. Mind the wolves by the water, too, because they carry a sickness you'll want to purify before it settles in." },
        { id = "h_murloc_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Murlocs at the Gates"), days = 2 } },
          text = "That won't stop the attacks entirely, but it'll slow them down. It's hard enough rebuilding this place without a murloc trying to put a spear in your back." },
        { id = "h_touring", tags = { "news" }, when = { questActive = TODO_QUEST("Touring the Grounds") },
          text = "Have you met everyone yet? Hilda's by the training dummies, Jorin's inside with the stores, and Ander walks the east road, and when you've seen them, go on up to Danitha." },
        { id = "h_touring_done", when = { questDone = TODO_QUEST("Touring the Grounds") },
          text = "You've met Danitha, then. She's the reason most of us are here and not wandering the glades in rusted plate." },
        { id = "h_repairs", when = { questDone = TODO_QUEST("Making Repairs") },
          text = "Jorin's sending me down into that Shadowvale cellar to clear out what you left behind. I'll think of you fondly while the rats chew my boots." },
        { id = "h_nonpal", when = { race = "Scourge", ["not"] = { class = "PALADIN" } },
          text = "You're not one of us, but you're welcome all the same. Paladin or not, we're all Forsaken under this roof." },
        { id = "h_horde", when = { race = { "Orc", "Troll", "Tauren" } },
          text = "A visitor from the Horde, all the way up here? Most of your folk give us a wide berth, and I can't say I blame them." },
      },
      again = {
        { id = "h_again", text = "I've a few minutes before the next murloc." },
        { id = "h_again2", text = "Nobody's asked me anything but where the privy is all week, so please, go ahead." },
      },
      choices = {
        { text = "What do the murlocs want, that they keep attacking?", next = "murlocs" },
        { text = "What do you tell new recruits on their first night?", next = "brt_first" },
        { text = "What is this place, Breton?", next = "place" },
        { text = "How did you come to be here?", next = "self" },
        { text = "Who else should I meet here?", next = "who" },
        { text = "I don't know if I belong here.", next = "belong", when = { class = "PALADIN", race = "Scourge" } },
        { text = "Do the Forsaken trust you lot?", next = "xhorde", when = { race = { "Orc", "Troll", "Tauren" } } },
        { text = "I'm ready to help.", next = "BUSINESS" },
        { text = "Light guide you, Breton.", next = "END" },
      },
    },

    murlocs = {
      big = true,
      lines = {
        { id = "mu_default", text = "The Vile Fin used the keep as their spawning grounds before we moved in and drove them out. They've never forgiven us for it, and lately they've grown bold enough to come right up to the gates." },
      },
      choices = {
        { text = "They were here first. Perhaps the lake can be shared.", next = "BACK", reply = "A generous thought, and I've wondered it myself on quiet nights. But the Vile Fin don't share, and they've made that very plain at our gates.", fx = { align = { light = 1 } } },
        { text = "Then we drive them into the lake for good.", next = "BACK", reply = "Easier said than done, because the lake is where they come from. Still, if you've the arm for it, the gates could do with a quieter week.", fx = { align = { light = -1 } } },
        { text = "Have you ever tried leaving them be?", next = "murloc_share" },
      },
    },
    murloc_share = {
      lines = {
        { id = "ms_default", text = "Once, and I'd like to say it worked. The last time I left a few of them be, they came over the wall at night and stabbed our cook, and he's still sore about it." },
      },
      choices = {
        { text = "What does Hilda the Breaker say about it?", next = "murloc_drive" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    murloc_drive = {
      lines = {
        { id = "md_default", text = "Hilda says drive them into the lake and keep driving, and she's usually right about anything that can be solved with a mace. I only wish there were fewer of them and more of us." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },

    place = {
      lines = {
        { id = "pl_default", text = "Dawn's Watch, it was called, back when Lordaeron's soldiers held it. Danitha renamed it for Garek Bandarion, and she'll tell you about him if you ask, though you'll want a chair." },
      },
      choices = {
        { text = "Who was Garek Bandarion?", next = "garek" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    garek = {
      lines = {
        { id = "gb_default", text = "The first captain of the Deathguard and, they say, the first of us to wield the Light after death. I never met him myself, but I've met plenty who'd have followed him anywhere." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    self = {
      lines = {
        { id = "se_default", text = "I woke in a field near Brill with my old shield still strapped to my arm, and when I prayed out of habit, the Light answered and it burned. I thought I'd gone mad until Shari Stilwell found me and told me there were others." },
      },
      choices = {
        { text = "Shari Stilwell?", next = "shari" },
        { text = "It still burns you?", next = "self_burn" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    shari = {
      lines = {
        { id = "sh_default", text = "She trains the newly risen in Brill and sends them up here once they're ready. She found me and a good many others, and I owe her more than I'll ever manage to repay." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    self_burn = {
      big = true,
      lines = {
        { id = "sb_default", text = "Every time. I've stopped minding, mostly, and I think minding less is most of what Danitha means by faith." },
      },
      choices = {
        { text = "Then the pain is worth bearing.", next = "BACK", reply = "I'm glad to hear it from someone else for a change. Some days I need the reminder more than the healing.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A Light that burns you is no friend of yours.", next = "BACK", reply = "Perhaps not, but it's the only friend that ever answered me after I died. I'll take the burning over the silence.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    who = {
      lines = {
        { id = "wh_default", text = "Hilda's out by the training dummies, Jorin keeps the stores inside, and Ander walks the east road to the old watch tower. Danitha's upstairs in the command room, and she'll want to meet you once you've seen the rest." },
      },
      choices = {
        { text = "Tell me about Hilda.", next = "hilda" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hilda = {
      lines = {
        { id = "hi_default", text = "She takes the soft and weak and hammers them back into fighters, and I was one of the soft ones. Don't ask her why they call her the Breaker, because I did, and I still regret it." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    belong = {
      lines = {
        { id = "be_default", text = "I felt the same, and so does everyone who comes up that hill. You belong if you choose to, because the Light doesn't ask anyone for papers, and neither does Danitha." },
      },
      choices = {
        { text = "Then I choose to stay.", next = "BACK", fx = { affinity = 2 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhorde = {
      lines = {
        { id = "xh_default", text = "Not much, no. Most Forsaken remember the living burning them in the Light's name, and they see us and remember it all over again. We'll earn it slowly, I think, one murloc and one favour at a time." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  },

  topics = {
    murlocs_east = { { id = "tp_murloc", text = "If they're anything like our Vile Fins, they'll be back no matter how many you kill. Bring a spear of your own." } },
    _none = { { id = "tp_none", text = "That's beyond me, I'm afraid. Ask Jorin, or ask Danitha, if you want an answer worth having." } },
  },
}

P:NPC {
  key = "jorin", id = TODO_NPC("Jorin Croge"), name = "Jorin Croge",
  bible = "bibles/bandarion_keep.md", role = "questgiver", tier = "quest",
  communities = { "bandarion_keep" }, temper = { "dry", "steady" }, values = { "practical", "careful" },
  notices = { "kit", "soldier" },
  impression = {
    first = "He counts every nail as if it were gold.",
    third = "{name} met Jorin Croge, who keeps Bandarion Keep provisioned with whatever can be scavenged so far from the Undercity.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You're back, and I'll admit I'm glad of it. I've counted the crates twice, and they're fuller because of you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Unless you're carrying lumber, I've nothing to give you and no time to talk." },
    { id = "g_default", text = "Mind the crates. They're the only thing standing between us and starving, and I've counted them twice." },
    { id = "g_back", when = { metBefore = true }, text = "Back at the camp? Unless you're carrying lumber, I'm afraid I've nothing to give you." },
    { id = "g_repairs", when = { questActive = TODO_QUEST("Making Repairs") }, text = "I need twelve pieces of good lumber from the root cellar in Shadowvale. I'll be here counting what we haven't got." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Your armour's coming apart at the seams. Angus, our smith, can mend it, though he'll charge you for the iron, because I won't give him any more." },
    { id = "n_soldier", cat = "soldier", when = { origin = "forsaken_lordaeron_soldier" },
      text = "You've the look of a soldier who once stood in a supply line and wondered why the bread never came. I was the one who didn't send it." },
  },

  start = "hello",
  nodes = {
    jl_names = {
      lines = {
        { id = "jl_names_l", narr = "He turns the ledger over to show a second set of pages bound in at the back.", text = "Names. Everyone who has come to Bandarion Keep since Danitha raised the banner, and where they went after, whether to the Undercity or the Crusade's pyres or simply away. Nobody asked me to keep it. A clerk can't help himself, I suppose, and somebody ought to remember who stood on these walls." },
      },
      choices = {
        { text = "How many names are in it?", next = "jl_na_count" },
        { text = "Is your own name written there?", next = "jl_na_own" },
        { text = "Records matter. Someone should keep account of the dead.", next = "jl_na_keep", fx = { align = { order = 1 } } },
        { text = "Burn it. The Forsaken shouldn't chain themselves to old lists.", next = "jl_na_burn", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else, Jorin.", next = "BACK" },
      },
    },
    jl_na_count = {
      lines = { { id = "jl_na_count_l", text = "Forty-one, and nine of those with a line through them. I don't write how they fell, only the day, because the how is never as tidy as a ledger would like. The ink up here is thin, so I write small." } },
      choices = {
        { text = "Forty-one is more than I expected.", next = "BACK", reply = "The Undercity expected fewer, too, which is partly why I keep count." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    jl_na_own = {
      lines = { { id = "jl_na_own_l", text = "On the first line, in my own hand, which felt very strange to write. In life I filled ledgers with other men's barrels and never once thought to put myself in one. Now I suppose I'm stores like everything else, and I've counted myself twice." } },
      choices = {
        { text = "Did you tally the same both times?", next = "BACK", reply = "Near enough. I'm a little lighter than I was in life.", fx = { affinity = 1 } },
        { text = "Let me take this another way.", next = "BACK" },
      },
    },
    jl_na_keep = {
      lines = { { id = "jl_na_keep_l", text = "That's how I see it. The Scourge took our names along with everything else, and the Crusade would burn the rest, so a list in a dry box is a small kind of defiance. Danitha has never said a word about it, but she reads it when she thinks I'm not looking." } },
      choices = {
        { text = "Then keep writing, Jorin.", next = "BACK", reply = "I will, so long as the ink lasts and the nails don't wander off." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    jl_na_burn = {
      lines = { { id = "jl_na_burn_l", text = "You sound like half the Undercity, who'd sooner forget every name they ever answered to. I understand it, truly. But a keep that can't account for its own people is just a ruin with a garrison, and I've no wish to run one of those." } },
      choices = {
        { text = "Perhaps you're right.", next = "BACK", reply = "I usually am, about stores. People are harder to tally." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w3_nails = {
      lines = {
        { id = "w3_nails_1", text = "Into Ephram's horseshoes, I'd wager, though he'll swear on every saint in Lordaeron that he's never touched my stores. A dead horse doesn't need shoes, I've told him, and he looks at me as if I'd insulted his mother." },
      },
      choices = {
        { text = "Have you asked him outright?", next = "w3_ask" },
        { text = "Eleven nails hardly seems worth a feud.", next = "BACK", reply = "Up here, eleven nails is a door, and a door is the difference between a room and a ruin. I'll have my nails." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w3_ask = {
      lines = {
        { id = "w3_ask_1", text = "I have, and he said a horse is a horse, dead or not, and walked off whistling. I'll find them nailed to a hoof by morning, and I'll write it in the ledger as \"lost to sentiment,\" which is the only column Ephram ever fills." },
      },
      choices = {
        { text = "That's fair accounting. Something else.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "I'm Jorin Croge, and I keep the stores here. There's much lurking out there in the dark, and the Light is needed now more than ever, if only the poor souls in Brill could see that we aren't the monsters the living say we are." },
        { id = "h_touring", tags = { "news" }, when = { questActive = TODO_QUEST("Touring the Grounds") },
          text = "Breton sent you round, did he? I'm Jorin Croge, and I keep us fed, armed and roofed, more or less in that order." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Making Repairs"), questDone = TODO_QUEST("Touring the Grounds") },
          text = "This far from the Undercity, every nail and plank is a battle, and we've a dire shortage of building materials. If you've a strong back, there's a cellar in Shadowvale I'd like you to plunder." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Making Repairs") },
          text = "The root cellar is beneath a ruined house on the south side of Shadowvale. Twelve pieces of sound lumber, if you please, and watch your footing in the dark." },
        { id = "h_ready", tags = { "news" }, when = { questReady = TODO_QUEST("Making Repairs") },
          text = "Is that lumber I see? Set it down gently; it's worth more up here than anything in your purse." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Making Repairs"), days = 3 } },
          text = "Your lumber's already in the east wall, and it's holding. I'll send Breton and a few of the new recruits to clear out the rest of that cellar." },
        { id = "h_horde", when = { race = { "Orc", "Troll", "Tauren" } },
          text = "A Horde traveller this far west? If you've news of the roads east, I'll take it, since nothing reaches us out here but rain and murlocs." },
      },
      again = {
        { id = "h_again", text = "More? Fine, but the ledger is short by eleven nails and I mean to find them before supper." },
        { id = "h_again2", text = "Talking is the one thing up here we have plenty of, so talk." },
      },
      choices = {
        { text = "Do you keep anything in that ledger besides nails?", next = "jl_names" },
        { text = "What is it you do here at the keep?", next = "work" },
        { text = "Who thought to build a keep so far from anywhere?", next = "location" },
        { text = "What do you need most?", next = "needs" },
        { text = "Why would anyone call us monsters?", next = "monsters" },
        { text = "What's down in the cellar?", next = "cellar", when = { questActive = TODO_QUEST("Making Repairs") } },
        { text = "I served in Lordaeron's army. Supply was always short.", next = "xsoldier", when = { origin = "forsaken_lordaeron_soldier" } },
        { text = "I'll see what I can find.", next = "BUSINESS" },
        { text = "Where do you think the eleven nails went?", next = "w3_nails" },
        { text = "Good luck with the ledger.", next = "END" },
      },
    },

    work = {
      lines = {
        { id = "wo_default", text = "I make sure we're provisioned and that the scant resources we have go where they're needed. In a proper order I'd be the quartermaster, but such as we are, I just try to keep us equipped well enough to face what's out there." },
      },
      choices = {
        { text = "What did you do in life?", next = "life" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    life = {
      lines = {
        { id = "li_default", text = "I was a clerk in the quartermaster's office of Lordaeron's army, which is a grand way of saying I counted barrels. It turns out counting barrels is the most useful thing I ever learned, since nobody else here can be bothered to do it." },
      },
      choices = {
        { text = "And the Light? Do you hold it too?", next = "life_light" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    life_light = {
      lines = {
        { id = "ll_default", text = "A little, enough to close a cut or steady a frightened recruit, and I thank it for that much. I leave the great works to Danitha and Hilda, and I keep the candles stocked so they've light of the other kind to read by." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },

    location = {
      lines = {
        { id = "lo_default", text = "They say location is everything, and this fortress looks very grand perched on its bluffs. But it's a long way from proper civilization, every supply has to walk here, and that was an unfortunate oversight on our part." },
      },
      choices = {
        { text = "Who chose this place?", next = "location_why" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    location_why = {
      lines = {
        { id = "lw_default", text = "Danitha, because of Garek, and because nobody else wanted it. I grumbled at the time, but I'd rather be hungry somewhere that's ours than well fed somewhere we're watched." },
      },
      choices = {
        { text = "Does the Undercity send you nothing?", next = "undercity" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    undercity = {
      big = true,
      lines = {
        { id = "uc_default", text = "Not a nail. Some in the Undercity would be glad to see this place fall down around us, and the rest have the Scourge and the Crusade to worry about before they think of a few paladins on a hill." },
      },
      choices = {
        { text = "We should earn our keep before asking for anything.", next = "BACK", reply = "That's the right way to look at it, and it's how Danitha sees it too. We'll build the walls ourselves and let the Undercity notice later.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The Dark Lady owes you more than this.", next = "BACK", reply = "She owes us nothing she hasn't already given, which was our freedom. The rest we'll earn with a hammer, one stone at a time.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    needs = {
      lines = {
        { id = "ne_default", text = "Ask the Undercity and you'll get nothing, so we scavenge what we can. Lumber, nails, cloth, and paladins who don't mind carrying them, and Shadowvale's cellars are the nearest place left with anything worth taking." },
      },
      choices = {
        { text = "Isn't Shadowvale where the Tarnished are?", next = "shadowvale" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    shadowvale = {
      lines = {
        { id = "sv_default", text = "The Tarnished, aye, and something's stirring in the cellars below them besides, which Hilda the Breaker doesn't like one bit. Go armed and go in daylight, though I suppose daylight matters less to us than it used to." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    cellar = {
      lines = {
        { id = "ce_default", text = "Old stores, mostly, and whatever the villagers hid when the plague came. Take what's sound and leave the rest, because I don't want anything in my stores that's been chewing on bones." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    monsters = {
      big = true,
      lines = {
        { id = "mo_default", text = "The living look at us and see the Scourge, and too many Forsaken look at a paladin and see the men who burned them. Between the two, we're trying to prove we can be neither, and some days I wonder if anyone's watching." },
      },
      choices = {
        { text = "Then we'll show them otherwise, Jorin.", next = "BACK", reply = "We will, and I'll feel better for having said it to someone who means it. One kind deed at a time, as Danitha says.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "We are monsters now. Best to own it.", next = "BACK", reply = "Some of us have, and I've watched it eat them from the inside. I'd rather keep trying to be something better, even if nobody's watching.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xsoldier = {
      lines = {
        { id = "xs_default", text = "You know how it went, then: the generals got the glory, and the clerks got the blame when the bread ran short. I'm still the clerk, only now the bread is lumber." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  },

  topics = {
    scarlet_crusade = { { id = "tp_crusade", text = "Their dead carry better kit than ours, which I hate to admit. Angus, our smith, has been beating their plate into something we can use." } },
    _none = { { id = "tp_none", text = "If it isn't in my ledger, I don't know about it, and it isn't in my ledger." } },
  },
}

P:NPC {
  key = "ephram", id = TODO_NPC("Ephram Barbaro"), name = "Ephram Barbaro",
  bible = "bibles/bandarion_keep.md", role = "stablemaster", tier = "quest",
  communities = { "bandarion_keep" }, temper = { "gruff", "blunt" }, values = { "practical", "loyal" },
  notices = { "pet", "mount" },
  impression = {
    first = "Nothing makes him happier than a hammer and something that deserves it.",
    third = "{name} met Ephram Barbaro, the gruff stable master of Bandarion Keep, who believes most problems can be solved with a hammer.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oi, it's you! Good, good. The horses are fine, and so am I, and I've got a hammer and something that deserves it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oi. You again. I'm busy, the horses are fine, and I've nothing to say to you, so out with it." },
    { id = "g_default", text = "Oi, what do you want?" },
    { id = "g_back", when = { metBefore = true }, text = "Oi, you again. Horses are fine, before you ask." },
    { id = "g_active", when = { questActive = TODO_QUEST("The One That Got Away") }, text = "Did you find the damned thing yet? No? Then why are you standing here?" },
    { id = "g_done", when = { questDone = TODO_QUEST("The One That Got Away") }, text = "Oi, it's my favourite crystal-hunter. Got anything else that needs smashing?" },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Keep your {pet} away from my chargers. They're dead, but they still kick, and they've no sense of humour about it." },
    { id = "n_mount", cat = "mount", when = { mounted = true },
      text = "Get down off that beast before you talk to me. It's rude, and besides, my chargers are watching." },
  },

  start = "hello",
  nodes = {
    x3_riders = {
      lines = {
        { id = "x3_riders_1", text = "Like sacks of turnips, most of them, because half were clerks and cobblers before they died, and the other half learned to ride on living horses that cared whether they fell off. A dead charger doesn't care, so I spend my mornings teaching knights to stay in the saddle and my afternoons picking them out of the mud." },
      },
      choices = {
        { text = "Who's the worst of them?", next = "x3_riders2" },
        { text = "Turnips with swords. I'll keep that picture. Something else.", next = "BACK" },
      },
    },
    x3_riders2 = {
      lines = {
        { id = "x3_riders2_1", text = "I'll not name names, oi, but there's one who steers with his knees and prays at the horse, and neither of them listens to the other. Danitha rides like she was born in a saddle, mind, and the trainees would learn more watching her than listening to Hilda shout." },
      },
      choices = {
        { text = "Then I'll watch Danitha. Something else, Ephram.", next = "BACK" },
        { text = "I ride well enough myself.", next = "BACK", when = { class = "PALADIN" }, reply = "We'll see about that, won't we? Come round the back one morning and I'll put you up on old Cinder, and we'll find out who's the turnip." },
      },
    },
    x3_mount = {
      lines = {
        { id = "x3_mount_1", text = "Dearer than you can pay, because these are the keep's horses and they carry the keep's knights, not every traveller who wanders up the hill. Tell me, though, do you ride at all, or do you walk everywhere like a gnoll?" },
      },
      choices = {
        { text = "I ride when I can afford to.", next = "BACK", reply = "Then you know what a horse costs in oats. A dead horse costs nothing in oats and everything in temper." },
        { text = "Tauren don't ride horses, Ephram. We'd flatten them.", next = "BACK", when = { race = "Tauren" }, reply = "Ha! You would, and I'd charge you for the horse. Kodo, isn't it, with your lot? I'd like to shoe one of those before I fall apart." },
        { text = "I walk. What's wrong with walking?", next = "x3_mount2" },
      },
    },
    x3_mount2 = {
      lines = {
        { id = "x3_mount2_1", text = "Nothing, if you like blisters and turning up late to every fight. A horse carries you to the battle with your wind still in you, and carries you out of it when the battle's gone wrong, which is the part folk forget until they're limping home." },
      },
      choices = {
        { text = "Point taken. Something else, Ephram.", next = "BACK" },
        { text = "I'll walk on, then. Good day.", next = "END" },
      },
    },
    w3_shoe = {
      lines = {
        { id = "w3_shoe_1", text = "Same as a living one, only it doesn't flinch when the nail goes in, which takes the fun out of it if I'm honest. Angus makes the shoes from old scrap and I nail them on, and Jorin pretends he doesn't know where the nails come from." },
      },
      choices = {
        { text = "Does a dead horse even need shoes?", next = "w3_need" },
        { text = "Jorin knows exactly where they come from.", next = "BACK", reply = "Course he does. He writes it in his little book and I don't care, because the horses go sound on the rock and that's my job." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w3_need = {
      lines = {
        { id = "w3_need_1", text = "Need? Oi, a horse wears shoes because it's a horse, and I'll not have one of mine clopping about the keep on bare bone like some Scourge nag. They were proud beasts once, and they can be proud beasts again, if I've anything to say about it." },
      },
      choices = {
        { text = "Fair enough, Ephram. Something else.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "Oi, what do you want? If it's a horse, they're out back, and if it's conversation, you've come to the wrong stable." },
        { id = "h_before", when = { questBefore = TODO_QUEST("The One That Got Away"), race = "Scourge", minLevel = 7 },
          text = "Oi, you! Word travels quickly in our ranks, and I heard about your work with those cultists by the old battlefield. Trouble is, one of them got away, and I've a job for you." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("The One That Got Away") },
          text = "The cultist's gone to ground beneath Shadowvale, that's our best guess, and the crystal fragment he took still has some juice in it, and it's either raising the dead down there or making them stronger, and you don't want either one." },
        { id = "h_ready", tags = { "news" }, when = { questReady = TODO_QUEST("The One That Got Away") },
          text = "Well done, and quick, too! Hand it over, because now comes my favourite part." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("The One That Got Away"), days = 3 } },
          text = "Smashed it to powder with my best hammer, I did, and it's the most fun I've had since I died. The chargers didn't even flinch." },
        { id = "h_hilda", when = { questDone = TODO_QUEST("As Above, So Below") },
          text = "Hilda's got you fetching glowing bones so she can study them. Study! I'd put a hammer through the lot, and so would you, if you had any sense." },
      },
      again = {
        { id = "h_again", text = "Well? Spit it out, I've stalls to muck." },
        { id = "h_again2", text = "Anything else, or can I get back to the horses? They're better company." },
      },
      choices = {
        { text = "Has the Cult of the Damned been stirring near here, Ephram?", next = "crystal" },
        { text = "Tell me about your horses.", next = "horses" },
        { text = "You're a gruff one, Ephram.", next = "gruff" },
        { text = "Do you hold the Light, like the others?", next = "light" },
        { text = "A hammer seems a blunt answer to it.", next = "smash", when = { questDone = TODO_QUEST("The One That Got Away") } },
        { text = "I've a way with beasts myself.", next = "xhunt", when = { class = "HUNTER" } },
        { text = "Show me the stables.", next = "BUSINESS" },
        { text = "How do you shoe a dead horse?", next = "w3_shoe" },
        { text = "Do the paladins here ride well?", next = "x3_riders" },
        { text = "What would it take to ride one of your chargers?", next = "x3_mount" },
        { text = "I'll leave you to it.", next = "END" },
      },
    },

    crystal = {
      lines = {
        { id = "cr_default", text = "The Cult of the Damned had a focusing crystal out by what's left of the battle with Naxxramas, and somebody broke it, which I approve of. But one of the cultists ran off with a piece, and a piece is plenty, if you know what to do with it." },
      },
      choices = {
        { text = "Wouldn't it be wiser to study it?", next = "crystal_study" },
        { text = "Who are these cultists?", next = "cult" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    crystal_study = {
      big = true,
      lines = {
        { id = "cs_default", text = "Study it? You sound like Hilda. Every scholar who ever studied a necromancer's toy ended up working for the necromancer, and I've no wish to watch it happen again." },
      },
      choices = {
        { text = "You're right. Some things just need smashing.", next = "BACK", reply = "Some do, and the crystals are one of them. I'll hand you the hammer myself if you'll help me convince Hilda.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Knowing how it works is how we beat it.", next = "BACK", reply = "Hilda says that, word for word, and I suspect she's paying you. Study it from a distance, then, and don't put it in your pack.", fx = { affinity = -1, align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    cult = {
      lines = {
        { id = "cu_default", text = "Living fools who worship the Lich King and dig up graves for him, and they think they're clever. Some of us knelt to that master once without any choice, so you'll forgive me if I don't feel generous toward the ones who chose it." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    smash = {
      lines = {
        { id = "sm_default", text = "Best tool ever made, a hammer. It doesn't argue, doesn't listen to whispers, and doesn't care how powerful something is, and Angus the smith agrees with me, which is the only thing we've ever agreed on." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    horses = {
      lines = {
        { id = "ho_default", text = "They're risen chargers and a warhorse or two, dead as us and twice as stubborn. They remember the old commands, mostly, though they bite now, which they never used to." },
      },
      choices = {
        { text = "Were any of them yours, in life?", next = "horses_life" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    horses_life = {
      lines = {
        { id = "hl_default", text = "One was. I kept horses for the soldiers here when this was still Dawn's Watch, and when I woke and walked back up the hill, old Cinder was standing in the yard as if he'd been waiting for me. Don't you dare tell anyone I got sentimental about it." },
      },
      choices = {
        { text = "Your secret's safe, Ephram.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    gruff = {
      lines = {
        { id = "gr_default", text = "Manners? Nobody ever taught me any. I mucked out stables most of my life and lay in a grave the rest of it, and Danitha says I'm good for morale, though I think she means I make everyone else look gentle." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    light = {
      lines = {
        { id = "lt_default", text = "Me? I can barely hold a hammer straight, never mind the Light. I look after the horses, the horses carry the paladins, and that's my share of the holy work." },
      },
      choices = {
        { text = "That's a fine share, Ephram.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhunt = {
      lines = {
        { id = "xh_default", text = "Right. A dead horse is still a horse: it wants feeding, it wants talking to, and it wants to know who's in charge. Most of the paladins here treat them like furniture, and the horses know it." },
        { id = "xh_pet", when = { pet = { type = "Beast" } }, text = "Then you'll know a dead horse is still a horse, same as your {pet} is still a beast whatever you call it. Most of the paladins here treat them like furniture, and the horses know it." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Do I look like a scholar? Ask Hilda; she likes questions, and she likes bones." } },
  },
}

P:NPC {
  key = "bareth", id = TODO_NPC("Bareth Dawnstone"), name = "Bareth Dawnstone",
  bible = "bibles/bandarion_keep.md", role = "questgiver", tier = "quest",
  communities = { "bandarion_keep" }, temper = { "earnest", "fierce" }, values = { "devout", "brave" },
  notices = { "paladin", "race" },
  impression = {
    first = "Even beaten and bound, he says the Light is on his side.",
    third = "{name} met Bareth Dawnstone, a Forsaken paladin of Bandarion Keep held captive by the Scarlet Crusade at the Crusader's Outpost.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "{name}! I'm always glad to see you, and the Light is glad as well, I think. I owe you more than I can repay." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Come to judge me again, have you? The Light's on my side, whatever you think of me, so say your piece and let me be on my way." },
    { id = "g_default", text = "Light bless you for finding me." },
    { id = "g_active", when = { questActive = TODO_QUEST("Seeking Refuge") }, text = "Prepare yourself; they'll see us from the road." },
    { id = "g_done", when = { questDone = TODO_QUEST("Seeking Refuge") }, text = "{name}! I owe you my unlife, and I haven't forgotten it." },
  },

  notice = {
    { id = "n_paladin", cat = "paladin", when = { class = "PALADIN", race = "Scourge" },
      text = "You're one of us, I can feel it from here. They'd burn you on the same pyre as me, so watch yourself on these stairs." },
    { id = "n_living", cat = "race", when = { race = { "Orc", "Troll", "Tauren" } },
      text = "A living face that isn't wearing red. I'd almost forgotten there were such things." },
  },

  start = "hello",
  nodes = {
    bd_guard = {
      lines = {
        { id = "bd_guard_d", narr = "He lowers his voice and nods toward the door.", text = "One of them, yes. The tall one on the night watch is Aldous, a cooper's son from my own village, and we threw stones at the same crows when we were boys. He hasn't looked me in the face once since they brought me in, and I can't decide whether that's shame or fear." },
      },
      choices = {
        { text = "Have you tried speaking to him?", next = "bd_gu_spoke" },
        { text = "What was your village like?", next = "bd_gu_home" },
        { text = "Then he can still be reached. Try him once more.", next = "bd_gu_reach", fx = { align = { light = 1 } } },
        { text = "He chose the Crusade. He's no friend of yours now.", next = "bd_gu_lost", fx = { align = { light = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    bd_gu_spoke = {
      lines = { { id = "bd_gu_spoke_d", text = "Once, the first night, through the door. I asked after his mother, and he stopped walking for a breath, and then he walked on and said nothing at all. I think that silence is the only kindness he can afford while he wears that tabard." } },
      choices = {
        { text = "Silence can be a kindness too.", next = "BACK", reply = "It can. I've decided to take it as one, at any rate.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    bd_gu_home = {
      lines = { { id = "bd_gu_home_d", text = "A handful of houses north of Brill, with a mill, a chapel and a pond full of carp nobody could ever catch. It's ash and nettles now, and I walked straight past it on my way here without stopping, because I knew that if I stopped, I'd stay." } },
      choices = {
        { text = "Perhaps one day you'll go back.", next = "BACK", reply = "Perhaps, once I'm free and the keep can spare me. I'd like to try for those carp again.", fx = { affinity = 1 } },
        { text = "Let's speak of something else, Bareth.", next = "BACK" },
      },
    },
    bd_gu_reach = {
      lines = { { id = "bd_gu_reach_d", text = "You sound like my old knight, who said there was no heart so hard the Light couldn't find a crack in it. I'll try again tonight, if I'm still here, though I'll keep my hopes as small as I can manage." } },
      choices = {
        { text = "Small hopes still count.", next = "BACK", reply = "They do. Thank you for reminding a prisoner of it.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    bd_gu_lost = {
      lines = { { id = "bd_gu_lost_d", text = "Maybe so, and I'd be a fool to wait on him for a rescue. But I knew him when he was nine years old, and I'm not ready to call him an enemy just because he's decided that I'm one." } },
      choices = {
        { text = "That's more grace than he's shown you.", next = "BACK", reply = "Grace isn't a trade, friend. If it were, I'd have run out long ago.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w3_prayers = {
      lines = {
        { id = "w3_prayers_1", text = "The same evening litany I learned as a squire, word for word, and it's the strangest thing, but I find myself saying it with them. They'd be horrified to know a dead man was praying alongside them through the wood, and I've half a mind to say the amen loudly to see what happens." },
      },
      choices = {
        { text = "Does the Light answer you when you pray?", next = "w3_answer" },
        { text = "Say the amen loudly. I'd like to see it.", next = "BACK", reply = "Ha! Perhaps on the way out, then, once you've got me past the door. Let them have something to think about." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w3_answer = {
      lines = {
        { id = "w3_answer_1", text = "It answers, and it burns, and it's no less real for the burning. The guards outside pray and feel nothing, I think, and I pray and feel the fire, and I can't decide which of us the Light is more disappointed in." },
      },
      choices = {
        { text = "Perhaps neither. Something else.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "Light bless you for finding me. I'm Bareth Dawnstone of Bandarion Keep, and these zealots meant to try me for my crimes, which as far as I can tell amount to existing at all." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Seeking Refuge") },
          text = "Stay close; the Crusaders and their farmhands will see me coming from the road and won't wait to ask questions. Brill is east, and Bandarion Keep is up the path past Solliden, if you ever want to visit." },
        { id = "h_done", when = { questDone = TODO_QUEST("Seeking Refuge") },
          text = "Shari Stilwell tells me you saw my word safely to Brill. Our ranks are thin, and you kept them from growing thinner, so whatever brings you back to this cursed tower, the Light go with you." },
        { id = "h_paladin", when = { class = "PALADIN", race = "Scourge" },
          text = "Another of us! Then you know why they hate us most of all: we hold their Light, and they can't bear to see it in our hands." },
      },
      again = {
        { id = "h_again", text = "Be quick; the guards change soon." },
        { id = "h_again2", text = "I'd rather talk than listen to them pray outside the door." },
      },
      choices = {
        { text = "How did the Crusade come to capture you?", next = "captured" },
        { text = "Do you know any of these Crusaders from your old life?", next = "bd_guard" },
        { text = "Where were you headed?", next = "message" },
        { text = "Who are you, Bareth?", next = "self" },
        { text = "Can a dead man really hold the Light?", next = "light", when = { ["not"] = { class = "PALADIN" } } },
        { text = "Are you from the keep? I haven't been there yet.", next = "xpal", when = { class = "PALADIN", race = "Scourge" } },
        { text = "What was the small matter you had to attend to?", next = "matter", when = { questDone = TODO_QUEST("Seeking Refuge") } },
        { text = "Let's get you out of here.", next = "BUSINESS" },
        { text = "What do the guards pray outside your door?", next = "w3_prayers" },
        { text = "Hold on a little longer.", next = "END" },
      },
    },

    captured = {
      big = true,
      lines = {
        { id = "ca_default", text = "I was on the road from Bandarion Keep when they took me. They wield the Light with a hatred in their hearts that makes what's left of my blood seethe, and it goes against everything a paladin is meant to stand for." },
      },
      choices = {
        { text = "They're no paladins. They've forgotten what the Light is for.", next = "BACK", reply = "No, they've forgotten, and they've dragged the Light along with them into their cellars. I mean to remember for all of us, if I get out of here.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Hatred serves them well. Maybe we need some too.", next = "BACK", reply = "No. You'd be no better than them, and I'd sooner stay in these chains. Hatred is the one thing I'll not borrow from the Crusade.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "What did they do to you?", next = "captured_what" },
      },
    },
    captured_what = {
      lines = {
        { id = "cw_default", text = "They tested me, as they call it, with holy water and sermons and the Light turned on me until I couldn't stand. When I answered with the Light myself, one of them dropped his torch and ran, and I think that frightened them more than any ghoul ever has." },
      },
      choices = {
        { text = "You frightened them with their own Light.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    message = {
      lines = {
        { id = "me_default", text = "I was headed to Brill, carrying word from the keep to Shari Stilwell. The letter's in some Crusader's pocket now, but I remember every word of it, and I'll deliver it with my own mouth if you'll help me get there." },
      },
      choices = {
        { text = "Who is Shari Stilwell?", next = "shari" },
        { text = "Who leads you at the keep?", next = "danitha" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    shari = {
      lines = {
        { id = "sh_default", text = "She trains the newly risen paladins in Brill and sends the ones who're ready up to Bandarion Keep. She has a gentler way about her than the rest of us, and the recruits need it more than they'll admit." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    danitha = {
      lines = {
        { id = "da_default", text = "Danitha Morr leads us. She gathered up knights who'd lost their way after death and showed us the Light still answers, even if it burns. Our order is still taking root, and she'd not thank me for getting myself killed on an errand." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },

    self = {
      lines = {
        { id = "se_default", text = "I'm a paladin now, though the Light hurts to hold. My pain is my strength, or so I tell myself when the Crusaders are listening, and most days it's even true." },
      },
      choices = {
        { text = "What were you before you died?", next = "self_before" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    self_before = {
      lines = {
        { id = "sb_default", text = "A squire who never took his vows, because the plague came before my knight could hear them. I suppose I'm taking them now, a little late and a good deal colder, and I mean every word." },
      },
      choices = {
        { text = "Vows taken late still count, Bareth.", next = "BACK", fx = { affinity = 2 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    light = {
      lines = {
        { id = "lt_default", text = "I can, though it burns every time I call it. They hoped the pain would break me, and instead it's the one thing in this tower that reminds me who I am." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    xpal = {
      lines = {
        { id = "xp_default", text = "I am, and you should come, once you're able. Follow the path up from Solliden into Bandarion Keep; others like us are stationed there, and you'll find a welcome you won't get in Brill." },
      },
      choices = {
        { text = "I'll go. Let's get you out first.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    matter = {
      lines = {
        { id = "ma_default", text = "Oh, that. One of the farmhands here slipped me water when the others weren't looking, and I wanted to leave something on his doorstep so he'd know the monster he helped was grateful. That's all I'll say, and I'd thank you not to tell the Executor." },
      },
      choices = {
        { text = "That was kind of you.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    scarlet_crusade = { { id = "tp_crusade", text = "They call themselves the Light's chosen, and they torture prisoners in its name. I've decided the Light will judge them, and I only hope I'm there to see it." } },
    _none = { { id = "tp_none", text = "I don't know, friend, and I'm in no position to find out. Ask me again when I'm not tied to a post." } },
  },
}

P:NPC {
  key = "hilda", id = TODO_NPC("Hilda the Breaker"), name = "Hilda the Breaker",
  bible = "bibles/bandarion_keep.md", role = "trainer", tier = "quest",
  communities = { "bandarion_keep" }, temper = { "gruff", "sharp" }, values = { "stern", "practical" },
  notices = { "class", "kit" },
  impression = {
    first = "She won't say how she earned her name.",
    third = "{name} met Hilda the Breaker, the paladin trainer at Bandarion Keep, who reshapes soft recruits into hardened fighters.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again, recruit, and standing straighter than last time. Good. Maybe I'll tell you how I got my name someday." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Fall in, recruit, and stand straight, and don't ask me any questions, because I'm in no mood to answer them." },
    { id = "g_default", text = "Why do they call me the Breaker? Trust me, you don't want to know." },
    { id = "g_back", when = { metBefore = true }, text = "Still standing, recruit? Good. Stand straighter." },
    { id = "g_active", when = { questActive = TODO_QUEST("As Above, So Below") }, text = "Bring me glowing bones, recruit, not dull ones and not nice ones, glowing ones." },
  },

  notice = {
    { id = "n_paladin", cat = "class", when = { class = "PALADIN", race = "Scourge", maxLevel = 15 },
      text = "You're dropping your shield every time the Light stings you. Stop it, or the first Crusader you meet will notice before I do." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Look at the state of that armour. Either you've been fighting well or losing badly, and from here I can't tell which." },
  },

  start = "hello",
  nodes = {
    hz_pray = {
      lines = {
        { id = "hz_pray_l", narr = "She rubs the back of her hand, where the grey skin has blistered.", text = "Every night, recruit, in the old chapel after the trainees have gone to rot in their bunks. It burns like lye in a cut, and I keep at it anyway, because the alternative is admitting the Light was only ever a habit. Some nights I think it answers, and some nights I think I'm talking to a wall." },
      },
      choices = {
        { text = "What makes it hurt you so?", next = "hz_pr_hurt" },
        { text = "What do you pray for?", next = "hz_pr_for" },
        { text = "The Light hasn't forsaken us. Keep praying, burns and all.", next = "hz_pr_keep", fx = { align = { light = 1 } } },
        { text = "If the Light burns you, trust your mace instead.", next = "hz_pr_mace", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else, Hilda.", next = "BACK" },
      },
    },
    hz_pr_hurt = {
      lines = { { id = "hz_pr_hurt_l", text = "Danitha says it's the plague in us fighting back, like a fever fighting a cure. I say it's the Light checking whether we mean it. Either way, the ones who flinch never learn to hold it, so I don't flinch." } },
      choices = {
        { text = "That sounds like you.", next = "BACK", reply = "It sounds like a paladin, recruit. Get used to it." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hz_pr_for = {
      lines = { { id = "hz_pr_for_l", text = "Not for myself, if that's what you're asking. I pray the trainees stand up when they fall, and that Danitha's knees hold out, and that I never meet a Crusader I knew in life. That last one, I don't think the Light is listening to." } },
      choices = {
        { text = "I hope it is.", next = "BACK", reply = "So do I, recruit. Don't tell anyone I said so.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hz_pr_keep = {
      lines = { { id = "hz_pr_keep_l", text = "Burns and all, aye. You'd make a decent paladin with that stubbornness, whatever you are now. The Light didn't ask whether we were breathing when it answered us, so I won't ask it why it hurts." } },
      choices = {
        { text = "Stubbornness is half the battle.", next = "BACK", reply = "It's most of it, recruit. The rest is footwork." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hz_pr_mace = {
      lines = { { id = "hz_pr_mace_l", text = "A mace never burned me, I'll grant you that. But a mace doesn't close a wound or steady a frightened trainee, and the Scarlets have maces too. If we give up the Light, recruit, we're just the dead in better armour." } },
      choices = {
        { text = "Fair point. I'll think on it.", next = "BACK", reply = "Think on the dummies. You'll get your answer faster." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    x3_dummy = {
      lines = {
        { id = "x3_dummy_1", text = "They're Scarlet tabards stuffed with straw from the old keep's mattresses, and the trainees hit harder once they know whose colours they're hitting. Angus stitches them back together every evening, grumbling that it's the worst use of a smith he's ever heard of." },
      },
      choices = {
        { text = "Where did you come by Scarlet tabards?", next = "x3_dummy2" },
        { text = "Fitting target practice. Something else, Hilda.", next = "BACK" },
      },
    },
    x3_dummy2 = {
      lines = {
        { id = "x3_dummy2_1", text = "Off Scarlets, recruit, where else? The Crusade sends patrols past the bluffs every other week, and the ones who don't go home leave their laundry behind, so it's a sort of donation, if you squint." },
      },
      choices = {
        { text = "Generous of them. Can I ask you something else?", next = "BACK" },
        { text = "That's grim, even for the Forsaken.", next = "BACK", reply = "Grim's the whole country, recruit. At least our grim gets put to some use." },
      },
    },
    x3_test = {
      lines = {
        { id = "x3_test_1", text = "To get up, first, because everyone falls on the dummies and only the ones who stand again are worth teaching. Here's your first test, then: when the trainee beside you goes down, do you haul them up, or let them find their own feet?" },
      },
      choices = {
        { text = "I haul them up. Nobody stands alone.", next = "BACK", reply = "Soft, but the right kind of soft, and Danitha would keep you for it. I'd only shout at you a little.", fx = { align = { light = 1 } } },
        { text = "They rise alone. That's how they learn.", next = "BACK", reply = "Hard, and fair. You'd last a season on my yard, which is more than most of them manage.", fx = { align = { light = -1 } } },
        { text = "Which is the right answer?", next = "x3_test2" },
      },
    },
    x3_test2 = {
      lines = {
        { id = "x3_test2_1", text = "Both, recruit, which is why it's a test and not a rule. On the yard you let them find their own feet, and on a battlefield you drag them out by the collar, and the whole trick is never mixing up the two." },
      },
      choices = {
        { text = "A fine distinction. Something else.", next = "BACK" },
        { text = "I'll remember that. Good day, Hilda.", next = "END" },
      },
    },
    w3_danitha = {
      lines = {
        { id = "w3_danitha_1", text = "She's the only commander I've served under, living or dead, who's never once asked me to be gentle. She took a ruin and a handful of burned-out knights and called it a keep, and I'd follow her into the Plaguelands with a broken mace and no shield." },
      },
      choices = {
        { text = "High praise, from you.", next = "w3_praise" },
        { text = "Does she know you think that?", next = "BACK", reply = "No, and if you tell her, I'll break you like a green colt. Some things a commander doesn't need to hear." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w3_praise = {
      lines = {
        { id = "w3_praise_1", text = "I don't give it often, recruit, so you'd best remember you heard it once. Now get out there and swing something, before I start praising you instead and we both regret it." },
      },
      choices = {
        { text = "I'm going. Something else.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "Why do they call me \"the Breaker\"? Trust me, recruit, you don't want to know, and the trainees who found out wish they hadn't." },
        { id = "h_paladin", when = { class = "PALADIN", race = "Scourge" },
          text = "Another soft one for the dummies? Good. Stand up straight, because the Light won't respect you any more than I do if you slouch." },
        { id = "h_touring", tags = { "news" }, when = { questActive = TODO_QUEST("Touring the Grounds") },
          text = "Breton's sent you round to gawk at us, has he? Fine, have a good look, and then go and tell Danitha her trainees are hopeless." },
        { id = "h_before", when = { questBefore = TODO_QUEST("As Above, So Below"), race = "Scourge", minLevel = 7 },
          text = "The Tarnished in Shadowvale are a problem, but the cellars under that village worry me more. I'm getting the trainees up to snuff, and you, recruit, are getting what I like to call a crash course." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("As Above, So Below") },
          text = "I need the bones that still hold some of the reanimation magic, which means the glowing ones. Come back with six, or come back on a stretcher so I know you gave it your all." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("As Above, So Below"), days = 3 } },
          text = "Well done, recruit; we might make something of you yet. With those bones we may learn how such a threat festered under our noses for so long." },
        { id = "h_ephram", when = { questDone = TODO_QUEST("The One That Got Away") },
          text = "Ephram smashed that crystal before I could get a look at it. Typical stableman, all hammer and no curiosity." },
      },
      again = {
        { id = "h_again", text = "What now? The dummies won't hit themselves, recruit, and neither will you." },
        { id = "h_again2", text = "Make it quick. I've three trainees out there who think a mace is for leaning on." },
      },
      choices = {
        { text = "Do you still pray, Hilda?", next = "hz_pray" },
        { text = "What do you do here, Hilda?", next = "work" },
        { text = "How did you earn the name Breaker?", next = "breaker" },
        { text = "What's wrong with the cellars under Shadowvale?", next = "cellars" },
        { text = "How are the trainees coming along?", next = "trainees" },
        { text = "Could you train someone who isn't a paladin?", next = "xnonpal", when = { ["not"] = { class = "PALADIN" } } },
        { text = "Please train me.", next = "BUSINESS", when = { class = "PALADIN" } },
        { text = "What do you make of Danitha Morr?", next = "w3_danitha" },
        { text = "Those training dummies have taken some punishment.", next = "x3_dummy" },
        { text = "What would you teach me, if I were one of yours?", next = "x3_test" },
        { text = "I'll let you get back to it.", next = "END" },
      },
    },

    work = {
      big = true,
      lines = {
        { id = "wo_default", text = "A little bit of a lot of things, but mostly I take the soft and weak and reshape them into hardened fighters. It's a tough world, and even our own people mistrust us, so we'd better be tough and self-reliant if we're to fit into this \"Horde\" with the rest of our people." },
      },
      choices = {
        { text = "The Horde are our allies. We'll earn our place among them.", next = "BACK", reply = "Earn it, yes, and earn it with blood and sweat like the orcs do. They respect strength, and I mean to give them plenty of it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "We should rely on ourselves and nobody else.", next = "BACK", reply = "That's how I'd have started, but nobody holds a wall alone, not even the dead. Rely on yourself first and your allies second.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    breaker = {
      lines = {
        { id = "br_default", text = "I told you, you don't want to know. Ask me again after you've survived a month on the dummies." },
      },
      choices = {
        { text = "I've survived worse than dummies. Tell me.", next = "breaker_truth", when = { disposition = { min = 60 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    breaker_truth = {
      lines = {
        { id = "bt_default", text = "Fine. In life I broke warhorses for the Silver Hand's stables, and now I break paladins, which kick less but whine considerably more. Tell anyone, and you'll find out the other reason." },
      },
      choices = {
        { text = "My lips are sealed, Hilda.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    trainees = {
      lines = {
        { id = "tr_default", text = "There are three of them out there on the dummies, and not one could stop a murloc with a door. Give me a season and they'll stop a Crusader, or I'll know the reason why." },
      },
      choices = {
        { text = "You're hard on them.", next = "hard" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hard = {
      lines = {
        { id = "ha_default", text = "I'm hard on them because the Crusade won't be; it'll just be quick. Every bruise they take from me is one they won't take from a zealot's mace, and they'll thank me for it when they're older, or deader." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    cellars = {
      lines = {
        { id = "ce_default", text = "Something's been rising beneath Shadowvale, right under the Tarnished's feet, and nobody noticed until the bones started to glow. If we're careless, it'll become a proper Scourge uprising on our doorstep, a stone's throw from Brill." },
      },
      choices = {
        { text = "You study the bones instead of burning them?", next = "study" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    study = {
      big = true,
      lines = {
        { id = "st_default", text = "Ever learned anything from a pile of ash? I want to know how a thing like that went unnoticed for so long. Ephram would sooner smash everything, but Ephram also once tried to shoe a ghoul." },
      },
      choices = {
        { text = "Study them. We beat what we understand.", next = "BACK", reply = "Good, then I've an ally in this keep at last. Bring me anything strange you find, and I'll keep it well away from Ephram's hammer.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Ephram's right. Burn them and be done.", next = "BACK", reply = "Ephram's right about a great many things, but rarely for the right reasons. Burn them if you must, but don't come crying when the next one surprises you.", fx = { affinity = -1, align = { honor = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xnonpal = {
      lines = {
        { id = "xn_default", text = "No; I train paladins, and you're not one. But you can stand over there and watch the trainees fall down, if you want a laugh, and I won't charge you for it." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Do I look like a librarian, recruit? Ask Jorin, or better yet, go hit a dummy." } },
  },
}

P:NPC {
  key = "angus", id = TODO_NPC("Angus Hammerhand"), name = "Angus Hammerhand",
  bible = "bibles/bandarion_keep.md", role = "blacksmith", tier = "service",
  communities = { "bandarion_keep" }, temper = { "steady", "dry" }, values = { "craft", "honest" },
  notices = { "kit", "craft" },
  impression = {
    first = "He jokes that his brother got the Light and he the hammer.",
    third = "{name} met Angus Hammerhand, blacksmith of Bandarion Keep and kin to Aramis Hammerhand of Deathknell.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again, and only a little broken this time. Bring it over, and I'll find a decent bit of salvage to mend it with." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hmph. Put it on the anvil and stand back, because I've no stories for you today, nor jokes either." },
    { id = "g_default", text = "Need something mended, or something new? It's all salvage either way." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Let's see what you've broken this time." },
    { id = "g_fpal", when = { class = "PALADIN", race = "Scourge" }, text = "Another of Danitha's knights. Stand still and let me look at your straps, because I'll wager nobody has since you left Deathknell." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Light's mercy, look at that armour. Give it here before it falls off you on the road." },
    { id = "n_smith", cat = "craft", when = { profession = "Blacksmithing" },
      text = "You've a smith's burns on your hands, I see. Good; one more who knows what a hammer's for." },
    { id = "n_plate", cat = "kit", when = { class = "WARRIOR" },
      text = "That's a soldier's kit, and looked after like one. You'd be surprised how many knights can call down the Light and can't oil a hinge." },
  },

  start = "hello",
  nodes = {
    w3_strange = {
      lines = {
        { id = "w3_strange_1", text = "A Scarlet chapel bell, cracked through, that the knights dragged up from the road past Solliden Farmstead. I melted it down for shield rims, and every shield I made from it still rings a little when it takes a blow, like it's calling folk to prayer." },
      },
      choices = {
        { text = "Do the paladins mind?", next = "w3_mind" },
        { text = "A shield that prays for you. Fitting.", next = "BACK", reply = "Aramis said the same, word for word. I'll not tell him you agreed with him, or he'll be unbearable." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w3_mind = {
      lines = {
        { id = "w3_mind_1", text = "They fight over those shields. Danitha says a bell that once called the living to the Light now calls it into our hands, and I say it's good bronze, and we're both right." },
      },
      choices = {
        { text = "Both right indeed. Something else.", next = "BACK" },
      },
    },
    smithy = {
      lines = {
        { id = "sm_default", text = "It is. The hearth's from when this was Dawn's Watch and Lordaeron's army shod its horses here, and I only had to dig a murloc's nest out of the chimney to get it drawing. The tools I carried up from Deathknell on my own back." },
      },
      choices = {
        { text = "Who else uses the forge?", next = "smithy2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    smithy2 = {
      lines = {
        { id = "sm2_default", text = "Ephram Barbaro, for his horseshoes, and he's the only man in the keep I'll trust with my second-best hammer. Evin Schmidtt comes by for hinges and nails nearly every day, and he always tells me which door they're for, as if I'd asked." },
      },
      choices = {
        { text = "You sound fond of the pair of them.", next = "BACK", reply = "Don't spread it about. A smith who's known to be soft gets asked for favours." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    light = {
      lines = {
        { id = "li_default", text = "Not a spark of it, and I've never minded. Aramis had the calling since we were boys, and somebody in the family had to learn a trade that pays, so he got the Light and I got the hammer." },
      },
      choices = {
        { text = "Yet you've thrown in with paladins.", next = "light2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    light2 = {
      big = true,
      lines = {
        { id = "li2_default", text = "I have. I watch them pick up the Light knowing it'll burn them, every morning, and go out and do it again, and I'm not a man who can see that and go back to selling horseshoes in Brill. What I can't tell you is whether it's wisdom or plain stubbornness." },
      },
      choices = {
        { text = "It's faith, Angus, and it deserves your hammer.", next = "BACK", reply = "That's about what Aramis says, though he takes longer over it. They'll have my hammer as long as there's an arm to swing it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "It's stubbornness. The Light has no use for the dead.", next = "BACK", reply = "Maybe so. But I've seen it answer them, burning or not, and a thing that answers isn't finished with you.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xsmith = {
      lines = {
        { id = "xs_default", text = "I don't trust any piece until I've seen its grain, so everything gets broken down, sorted by how it sparks on the wheel, and welded up again in layers. It's slow, and Jorin complains about the charcoal, but I've not had a blade snap in a knight's hand yet." },
      },
      choices = {
        { text = "Sorting by spark is an old army trick.", next = "BACK", reply = "Old as the walls. I had it from an army farrier in this very yard, a long time ago. Good to know somebody else still remembers it.", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "It's my job to see the paladins of Bandarion Keep properly armed and armoured. It's not much, but it's honest work, and I've a thing or two for sale as well, should you need gear." },
        { id = "h_aramis", when = { heardLine = "aramis.h_default" },
          text = "You've met Aramis down at Deathknell, have you? Then you've met the Hammerhand who got the Light, and now you've met the one who got the hammer." },
        { id = "h_smith", when = { profession = "Blacksmithing" },
          text = "A fellow smith is always welcome at this forge. I keep the paladins of Bandarion Keep armed and armoured, mostly out of scrap, so if you see me doing something foolish with a rivet, say so." },
      },
      again = {
        { id = "h_again", text = "The forge doesn't like waiting." },
        { id = "h_again2", text = "Hammering doesn't stop my ears, so carry on." },
        { id = "h_again3", text = "Mind the sparks while you talk." },
      },
      choices = {
        { text = "Are you kin to Aramis Hammerhand?", next = "aramis" },
        { text = "What do the paladins need most?", next = "gear" },
        { text = "Any advice for a new paladin?", next = "xpal", when = { class = "PALADIN", race = "Scourge" } },
        { text = "I'd like to see your wares.", next = "BUSINESS" },
        { text = "Your forge looks older than your tools.", next = "smithy" },
        { text = "You don't carry the Light yourself, then.", next = "light" },
        { text = "How do you make salvage hold an edge, Angus?", next = "xsmith", when = { profession = "Blacksmithing" } },
        { text = "What's the strangest salvage you've ever worked?", next = "w3_strange" },
        { text = "Keep the forge hot, Angus.", next = "END" },
      },
    },
    aramis = {
      lines = {
        { id = "ar_default", text = "Aye, we're Hammerhands both, and he says the Light and the hammer are the same thing, only one of them burns you on purpose. He trains the newly risen down at Deathknell, and the good ones end up here with me, wanting swords." },
      },
      choices = {
        { text = "He told me the pain is a forge.", next = "forge" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    forge = {
      lines = {
        { id = "fo_default", text = "He would; he's said that since we were boys. Back then he meant our father's forge, and he usually said it while he was nursing a burnt hand." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    gear = {
      lines = {
        { id = "ge_default", text = "Chain and shields, mostly, because a Forsaken paladin takes more blows than a living one and doesn't always feel them in time. Jorin rations my iron like it's gold, so most of what they wear is salvage I've beaten back into shape." },
      },
      choices = {
        { text = "Salvage from where?", next = "salvage" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    salvage = {
      lines = {
        { id = "sa_default", text = "Old army stores from the cellars, Crusader plate off the dead near Solliden, and whatever Breton drags back from Shadowvale. I don't ask whose it was, and the iron doesn't tell me." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    xpal = {
      lines = {
        { id = "xp_default", text = "Keep your shield up and your mouth shut when Hilda's talking. And bring me your armour before it's in pieces, not after, because I can mend a dent but I can't mend a hole you've been bleeding through." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },

  topics = {
    scarlet_crusade = { { id = "tp_scarlet", text = "They make good plate and they leave it lying about on their dead, so I've no complaint against them as suppliers. As neighbours they're another matter." } },
    background = { { id = "tp_bg", text = "My father was a smith and I'm a smith. Aramis is the one in the family with a story worth telling." } },
    advice = { { id = "tp_ad", text = "Bring your armour in when it's dented, not when it's holed. I say it to every knight here, and about one in five of them listens." } },
    forsaken = { { id = "tp_forsaken", text = "Most of Brill thinks a dead paladin is either a liar or a traitor waiting to happen. I shoe the horses of some who are neither, and that's all I know about it." } },
    _none = { { id = "tp_none", text = "Can't help you there. If it isn't made of iron, I don't know much about it." } },
  },
}

P:NPC {
  key = "ander", id = TODO_NPC("Ander Solliden"), name = "Ander Solliden",
  bible = "bibles/bandarion_keep.md", role = "soldier", tier = "quest",
  communities = { "bandarion_keep" }, temper = { "quiet", "steady" }, values = { "loyal", "protective" },
  notices = { "origin", "greenness" },
  impression = {
    first = "He put down people he loved rather than leave them to strangers.",
    third = "{name} met Ander Solliden, a lookout of Bandarion Keep who grew up on the Solliden Farmstead nearby.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again, and welcome. Walk with me to the tower, if you like; it's a long way, and better shared with a friend." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "On my road again? It's quiet, and I'd prefer it stayed that way, so say what you need and let me be." },
    { id = "g_default", text = "The road's quiet for now, though it rarely stays that way." },
    { id = "g_back", when = { metBefore = true }, text = "Good to see you again. Walk with me a bit, if you like; I've a long way to the tower." },
  },

  notice = {
    { id = "n_farmer", cat = "origin", when = { origin = "forsaken_brill_farmer" },
      text = "You've the hands of someone who worked the soil before all this, the same as me. They never quite lose the shape of a hoe, do they?" },
    { id = "n_green", cat = "greenness", when = { maxLevel = 9, race = "Scourge" },
      text = "Newly risen, are you? If you see a face you know out in the fields, don't stop to talk to it. It won't know you." },
    { id = "n_fpal", cat = "origin", when = { class = "PALADIN", race = "Scourge" },
      text = "You carry the Light, and it costs you to carry it; I can see that in how you hold your shoulders. They'll be glad of you up at the keep, and Hilda will be glad of somebody new to shout at." },
  },

  start = "hello",
  nodes = {
    tower = {
      lines = {
        { id = "to_default", text = "At the ruined watch tower south of the keep, where the bluff road meets the fields. The Crusade held it once and may want it again, so I climb what's left of the stair every round and look toward their outpost before I turn for home." },
      },
      choices = {
        { text = "What do you see from the top?", next = "tower2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    tower2 = {
      lines = {
        { id = "to2_default", text = "The Crusader's Outpost and its red tents, and my family's chimney beyond it with smoke still coming out. I count the Crusaders and I look at the smoke, and I tell Breton about the first and nobody about the second." },
      },
      choices = {
        { text = "You've told me.", next = "BACK", reply = "So I have. It must be the walking, because I don't usually say so much standing still.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    keepfolk = {
      lines = {
        { id = "kf_default", text = "I'm no paladin, only a farmer's son with good legs and a reason to watch these fields. Breton Samuels takes my reports at the gate, and if it's serious he walks me in to Danitha Morr, who has never once made me feel like the hired hand." },
      },
      choices = {
        { text = "And the rest of them?", next = "keepfolk2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    keepfolk2 = {
      lines = {
        { id = "kf2_default", text = "Hilda the Breaker shouts at the trainees until they stop flinching, and Jorin Croge counts every nail I ask him for. Angus Hammerhand mended my scythe without being asked, though, and Evin Schmidtt saves me the dry corner of the gatehouse when it rains." },
      },
      choices = {
        { text = "They've made room for you.", next = "BACK", reply = "They have, and I didn't expect it. I suppose people who've been turned away themselves know what a door's worth." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    murlocs = {
      lines = {
        { id = "mu_default", text = "The Vile Fin come up from the coast and the lake, and before the paladins arrived they'd made the keep itself their spawning ground. They've not forgotten it, so every few nights a pack of them tries the road, and I run for the gate with them croaking behind me." },
      },
      choices = {
        { text = "You run? You don't fight them?", next = "murlocs2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    murlocs2 = {
      big = true,
      lines = {
        { id = "mu2_default", text = "One or two I'll fight, and gladly. Six I'll outrun, because a lookout who dies on the road has warned nobody, and Breton would sooner have me breathless at the gate than brave in a ditch." },
      },
      choices = {
        { text = "That's a lookout's duty, and you do it right.", next = "BACK", reply = "Thank you. It doesn't feel like much when I'm running, but the gate's never been taken by surprise on my watch.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'd have stood and fought them all.", next = "BACK", reply = "A fine story and a poor lookout, that would make. I'll keep to running, and leave the stories to the knights.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xpal = {
      lines = {
        { id = "xp_default", text = "I didn't think it would, from what the knights tell me. Danitha says the Light answers what you mean and not how much it hurts, so if you mean to give the ones in the fields their rest, I'd guess it's with you out there whether it eases you or not." },
      },
      choices = {
        { text = "Then I'll mean it, every time.", next = "BACK", reply = "That's all any of us can do. Say a word over the Solliden ones for me, if you pass that way.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "I lived near here in my first life, and I still wander the fields of my childhood farmstead now and then. It saddens me to see the people I knew and loved shambling about as mindless thralls, but that pain gives me strength and purpose." },
        { id = "h_touring", tags = { "news" }, when = { questActive = TODO_QUEST("Touring the Grounds") },
          text = "Breton's sending you round, is he? I'm Ander Solliden, and I walk this road from the ruined tower to the gates and back, and I report to the paladins at the keep." },
        { id = "h_back", when = { metBefore = true },
          text = "I've been to the tower and back twice since we last spoke, and the fields were no emptier for it. Walk a little way with me, if you've a question, because I think better when I'm moving." },
      },
      again = {
        { id = "h_again", text = "I don't mind; the road is lonely." },
        { id = "h_again2", text = "Talking keeps me from listening for footsteps." },
        { id = "h_again3", text = "We'll keep walking while you talk." },
      },
      choices = {
        { text = "What dangers do you face out here, Ander?", next = "dangers" },
        { text = "Solliden, like the farmstead?", next = "farm" },
        { text = "You walk the fields even though it hurts?", next = "fields" },
        { text = "I farmed near Brill, before.", next = "xfarmer", when = { origin = "forsaken_brill_farmer" } },
        { text = "Where does this road of yours end?", next = "tower" },
        { text = "You report to the paladins, yet you carry no Light.", next = "keepfolk" },
        { text = "The murlocs come this far inland?", next = "murlocs" },
        { text = "The Light has not made the fields easier for me.", next = "xpal", when = { class = "PALADIN", race = "Scourge" } },
        { text = "Keep watch, Ander.", next = "END" },
      },
    },
    dangers = {
      lines = {
        { id = "da_default", text = "Mostly the usual: murloc attacks and the odd skirmish with the Crusade. There are even paladins who can't adjust to being Forsaken, and far too often we have to put down the ones who turn their blades on their brothers." },
      },
      choices = {
        { text = "What's the worst of it?", next = "worst" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    worst = {
      big = true,
      lines = {
        { id = "wo_default", text = "When some mindless thrall wanders too close. I can kill murlocs all day, but some of the Scourge I've had to destroy were friends of mine, and some were family, and better my hand than some passing adventurer's, though it still stings." },
      },
      choices = {
        { text = "It's a mercy, Ander. You're giving them rest.", next = "BACK", reply = "I tell myself that every time, and some days it even sounds true. Thank you for saying it, all the same.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "They aren't your family any more. They're just corpses.", next = "BACK", reply = "Perhaps, but I knew their faces before the plague, and I can't unknow them. You'll forgive me if I take a moment after each one.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    farm = {
      lines = {
        { id = "fa_default", text = "It's my family's name, and still my family's farm, after a fashion. The Solliden working it now has taken the Crusade's protection, and he'd put a pitchfork through me if he saw me at the fence." },
      },
      choices = {
        { text = "Do you hate him for it?", next = "farm_hate" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    farm_hate = {
      lines = {
        { id = "fh_default", text = "No. He's frightened, and the Crusade told him we're the plague walking, and I can't say they're wrong about the walking part. I just keep to my side of the fence and hope he keeps to his." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    fields = {
      lines = {
        { id = "fi_default", text = "The day I stop is the day I start forgetting them, and they deserve better than that from the one of us who woke up with his wits. Some days I find something of theirs in the furrows, a button or a spoon, and I keep it." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    xfarmer = {
      lines = {
        { id = "xf_default", text = "Then you remember how the glades smelled at harvest, before the rot got into everything. I still catch it some mornings, just for a moment, and then the wind changes." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },

  topics = {
    scarlet_crusade = { { id = "tp_crusade", text = "They hold the tower west of my family's fields and pay my kin in protection. I try not to think about what that makes us." } },
    scourge = { { id = "tp_scourge", text = "The ones in my family's fields don't answer to anyone now, I think; they only wander where they used to work. I'd take that as a mercy if they didn't still go for the throat." } },
    lordaeron = { { id = "tp_lord", text = "For me it was forty acres, a pumpkin patch and a chapel bell on rest days. I never saw the capital, and I never wanted to." } },
    forsaken = { { id = "tp_forsaken", text = "We woke up with our wits, and that's the whole difference between me and the ones I put down. I try to deserve it." } },
    _none = { { id = "tp_none", text = "I wouldn't know. I walk a road and watch the trees; that's about the size of my world now." } },
  },
}

P:NPC {
  key = "billmuth", id = TODO_NPC("Deathguard Billmuth"), name = "Deathguard Billmuth",
  bible = "bibles/bandarion_keep.md", role = "guard", tier = "quest",
  communities = { "bandarion_keep" }, temper = { "nervous", "earnest" }, values = { "loyal", "kind" },
  notices = { "paladin", "light" },
  impression = {
    first = "He plainly cares about his friend Falgan more than his pride.",
    third = "{name} met Deathguard Billmuth, who came to Bandarion Keep for help when his friend Falgan was lost in Venomweb Vale.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh! It's you, good. I mean, really good, because I've been hoping someone I trust would come up this way." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's you. I'm doing my rounds, so if you need something, please say it quickly." },
    { id = "g_default", text = "Oh! Sorry, I didn't hear you come up." },
    { id = "g_back", when = { metBefore = true }, text = "It's you. Good, I mean, it's good to see someone I know up here." },
    { id = "g_discipline", when = { questActive = TODO_QUEST("Discipline") }, text = "Is that the Executor's rod? I've been doing my rounds, I swear it." },
  },

  notice = {
    { id = "n_paladin", cat = "paladin", when = { class = "PALADIN", race = "Scourge" },
      text = "You're one of them, aren't you? Sorry, I don't mean it like that. I'm still getting used to it, that's all." },
    { id = "n_priest", cat = "light", when = { class = "PRIEST", race = "Scourge" },
      text = "Priest, eh? Your lot sent me away when I asked for help, you know, though I don't suppose it was you personally." },
  },

  start = "hello",
  nodes = {
    bm_life = {
      lines = {
        { id = "bm_life_d", narr = "He looks down at his hands as though they belonged to somebody else.", text = "I was a candlemaker's boy in Brill, would you believe it. I dipped tallow from dawn till supper and smelled of mutton fat for years. When I woke up dead, the first thing I noticed was that I couldn't smell it any more, and I've never decided whether I miss it." },
      },
      choices = {
        { text = "Is the candle shop still standing?", next = "bm_li_shop" },
        { text = "How did you end up in the Deathguard?", next = "bm_li_join" },
        { text = "The old life's gone. Better to let it go and serve.", next = "bm_li_forget", fx = { align = { order = 1 } } },
        { text = "Hold on to who you were. That's what makes you Forsaken.", next = "bm_li_keep", fx = { align = { order = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    bm_li_shop = {
      lines = { { id = "bm_li_shop_d", text = "The building is, in the lane behind the Gallows' End, though someone keeps bat feed in it now. I walked in once on patrol and stood where the vats used to be, and Dillinger asked if I'd lost something. I said no, which wasn't quite true." } },
      choices = {
        { text = "I'm sorry, Billmuth.", next = "BACK", reply = "Don't be, really. It's only a room now, and I know where it is.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    bm_li_join = {
      lines = { { id = "bm_li_join_d", text = "A sergeant found me sitting in the road outside Brill in half a nightshirt and asked if I could hold a spear. I said I'd held a candle wick, which is nearly the same shape, and he put me in the line that very afternoon." } },
      choices = {
        { text = "He saw something in you.", next = "BACK", reply = "He saw a pair of legs, I think. Still, I've tried to be worth his trouble.", fx = { affinity = 1 } },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    bm_li_forget = {
      lines = { { id = "bm_li_forget_d", text = "Maybe you're right, and it would make the rounds go quicker. The Executor would certainly like it if I stopped staring into shop windows. Only I'm not sure what would be left of me if I did." } },
      choices = {
        { text = "Something steadier, perhaps.", next = "BACK", reply = "Steadier, maybe. I'll think on it, though I'll probably still look in the windows.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    bm_li_keep = {
      lines = { { id = "bm_li_keep_d", text = "I'm trying. Falgan was a shepherd, and he still whistles for dogs he hasn't got any more. I suppose a candlemaker carrying a spear is still better than a spear that walks about on its own." } },
      choices = {
        { text = "Much better, I'd say.", next = "BACK", reply = "Thanks. I'll tell Falgan you said so, and he'll whistle about it all day.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    d2_brill = {
      lines = {
        { id = "d2_brill_1", text = "Busy and cold, and somebody's always shouting. Zygand has us walking the roads to the Bulwark and back, and Dillinger tells the new ones that if they're slow the Crusade will wear their bones as buttons, which isn't true, I think." },
      },
      choices = {
        { text = "Do you like the work?", next = "d2_brill2" },
        { text = "Dillinger sounds like a charmer.", next = "BACK", reply = "He's a charmer the way a grave is a bed, friend. I like the walking with him, though, because it's quiet and nobody's looking at me." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    d2_brill2 = {
      lines = {
        { id = "d2_brill2_1", text = "I like the walking, because it's quiet and nobody's looking at me. What I don't like is the reporting after, where you stand in front of the Executor and he asks why you've come back with fewer than you went out with, and I've only had to do that once." },
      },
      choices = {
        { text = "Once is enough for anyone.", next = "BACK", reply = "It was. I'd rather walk into the Vale again than stand there twice." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    d2_vale = {
      lines = {
        { id = "d2_vale_1", text = "Worse than it sounds. The spiders are big enough to carry a Deathguard off whole, and the Crusade go there because nobody sensible would, and that's exactly why we were sent to watch them." },
      },
      choices = {
        { text = "What were the Crusade doing there?", next = "d2_vale2" },
        { text = "I'd not go in without a torch.", next = "BACK", reply = "Wise, though a torch near those webs brings everything with eight legs to look at you." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    d2_vale2 = {
      lines = {
        { id = "d2_vale2_1", text = "Meeting, mostly, the ones from the Monastery and the ones from the camps, out of sight where they could talk plans. Falgan said they'd never expect anyone to come through the webs, and he was right, right up until the twig." },
      },
      choices = {
        { text = "The twig again.", next = "BACK", reply = "I'll never live it down. I'd say I'll never die of it either, but that's already happened." },
        { text = "I had something else on my mind, Billmuth.", next = "BACK" },
      },
    },
    d2_pal = {
      lines = {
        { id = "d2_pal_1", text = "Thank you, I mean it, though you'll understand I've a habit of checking where your hands are. The ones here at the keep have been kinder to me than most of Brill, and it's making a muddle of everything I thought I knew." },
      },
      choices = {
        { text = "Muddles are where better thinking starts.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "Sorry, I'm a bit on edge. I'm Billmuth, Deathguard out of Brill, and I'll admit this isn't a place I ever thought I'd come asking for help." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("A Lesson in Divinity"), class = "PALADIN" },
          text = "Did Danitha send you? Then please help my friend Falgan; he's out in Venomweb Vale, and the priests wouldn't even look at me when I asked them." },
        { id = "h_done", when = { questDone = TODO_QUEST("A Lesson in Divinity"), class = "PALADIN" },
          text = "My commander has the Crusade's plans, and they'll get a welcome at Brill they won't forget. I've told every Deathguard who'll listen what you did for Falgan, and a few who wouldn't." },
        { id = "h_discipline", tags = { "news" }, when = { questActive = TODO_QUEST("Discipline") },
          text = "If that's the Executor's motivator in your hand, I'll have you know I'm here on orders. Well, on a request, anyway, and I only stepped on the one twig." },
        { id = "h_nonpal", when = { ["not"] = { class = "PALADIN" } },
          text = "You're not one of the paladins, are you? Good. I mean, it's fine, they've been decent to me; it's only that I'm not used to it yet." },
      },
      again = {
        { id = "h_again", text = "Sorry, I keep looking at the stairs." },
        { id = "h_again2", text = "It helps to talk, a bit." },
      },
      choices = {
        { text = "You seem nervous. Is something wrong?", next = "nervous" },
        { text = "What did you do before you were a Deathguard?", next = "bm_life" },
        { text = "What happened to your friend?", next = "falgan" },
        { text = "What do the Deathguard think of the paladins?", next = "deathguard" },
        { text = "Who was Garek Bandarion to the Deathguard?", next = "garek" },
        { text = "How's the Executor treating you?", next = "zygand", when = { questDone = TODO_QUEST("Discipline") } },
        { text = "I'll help you.", next = "BUSINESS", when = { class = "PALADIN" } },
        { text = "What's Brill like, for a Deathguard?", next = "d2_brill" },
        { text = "Venomweb Vale sounds a foul place for scouting.", next = "d2_vale" },
        { text = "I'm a paladin, and I mean you no harm.", next = "d2_pal", when = { class = "PALADIN" } },
        { text = "Take care, Billmuth.", next = "END" },
      },
    },
    nervous = {
      lines = {
        { id = "ne_default", text = "Look around you. I'm a Deathguard in a keep full of paladins, and the last time I stood this close to so many of them, they were alive and trying to burn me. It's not their fault, I know that, but my legs don't." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    falgan = {
      lines = {
        { id = "fa_default", text = "We were scouting the Crusade in Venomweb Vale and got close enough to hear their orders, something about an attack on Brill. Then I stepped on a twig, and Falgan yelled at me to run, so I ran, and I was halfway to Brill before I noticed he wasn't behind me." },
      },
      choices = {
        { text = "That wasn't your fault.", next = "falgan_fault" },
        { text = "You went to the paladins for help?", next = "priests" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    falgan_fault = {
      lines = {
        { id = "ff_default", text = "It was my twig, wasn't it? He'd have done the same for anyone, the brave idiot, and I keep thinking about how I'd have told his commander." },
        { id = "ff_done", when = { questDone = TODO_QUEST("A Lesson in Divinity"), class = "PALADIN" },
          text = "It was my twig, but you brought him back, and he stood up as if he'd only been napping. He said he hadn't seen a Symbol of Life since before the war, and neither had I." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    priests = {
      big = true,
      lines = {
        { id = "pr_default", text = "The priests waved me off like a beggar and said it wasn't their concern. Maybe it wasn't, but it was the paladins who listened, and I won't forget that, though I'm not proud of having to ask." },
      },
      choices = {
        { text = "The priests had their orders. Don't hold it against them.", next = "BACK", reply = "Maybe they did, and maybe I'm too sore about it. I'll try to be fairer to them next time, though I'll not be asking them for help.", fx = { align = { order = 1 } } },
        { text = "They failed you. Tell your commander so.", next = "BACK", reply = "I already have, and the commander just nodded and wrote something down. Still, it's good to hear someone else say it plainly.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    deathguard = {
      big = true,
      lines = {
        { id = "dg_default", text = "Most of them don't trust paladins, and I didn't either, not after what the living did to us in the Light's name. But I'll tell anyone who'll listen what Danitha's people did for Falgan, and some might even believe it." },
      },
      choices = {
        { text = "The Forsaken should welcome them. They've earned it.", next = "BACK", reply = "Earned it, aye, and I'll be shouting it in the Gallows' End until someone listens. Falgan's still walking because of them.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Caution is wise. The Light burned us once.", next = "BACK", reply = "It did, and I've not forgotten either. But I'll judge these paladins by what they did for Falgan, and that was everything.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    garek = {
      lines = {
        { id = "ga_default", text = "Captain Bandarion was the first captain of the Deathguard, and he was a paladin too, which most of the lads forget when they're grumbling about this place. He died fighting Naxxramas so the Undercity could stand." },
      },
      choices = {
        { text = "Then the Deathguard owe paladins more than they admit.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    zygand = {
      lines = {
        { id = "zy_default", text = "He keeps a ledger with names in it, and a rod that makes you thank him for the pain, and I'm told I'm in the ledger twice. I suppose that's why he didn't mind sending me all the way out here." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
  },

  topics = {
    scarlet_crusade = { { id = "tp_crusade", text = "They mean to burn Brill, zeppelin tower and all. I heard it with my own ears, right before the twig." } },
    _none = { { id = "tp_none", text = "Sorry, I wouldn't know. I'm just a Deathguard; they don't tell us much." } },
  },
}

P:NPC {
  key = "evin", id = TODO_NPC("Evin Schmidtt"), name = "Evin Schmidtt",
  bible = "bibles/bandarion_keep.md", role = "worker", tier = "service",
  communities = { "bandarion_keep" }, temper = { "fussy", "warm" }, values = { "careful", "dutiful" },
  notices = { "greenness" },
  impression = {
    first = "He loves the old fortress as some men love a difficult horse.",
    third = "{name} met Evin Schmidtt, keeper of Bandarion Keep, who knows the old fortress and its history better than anyone there.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's you, and you've wiped your boots without my asking. The old keep likes you, I think, and so do I." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back, and in those boots? Wipe them, keep off the north stairs, and try not to track anything in that I'll have to sweep." },
    { id = "g_default", text = "Mind the north stairs; they're older than I am, and I'm dead." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, you again. Wipe your boots, if you would; I've just swept." },
    { id = "g_living", when = { race = { "Orc", "Troll", "Tauren" } }, text = "Oh! A guest with a pulse. Do mind your head on the lintels, because the keep was built for men of Lordaeron and nobody thought to allow for horns or tusks." },
  },

  notice = {
    { id = "n_green", cat = "greenness", when = { maxLevel = 10, race = "Scourge" },
      text = "First time in the keep? Don't lean on the battlements on the west side, because they lean back, and it's a long way down." },
    { id = "n_kit", cat = "greenness", when = { durability = { max = 0.3 } },
      text = "You're shedding rivets on my clean flagstones. Angus Hammerhand has the forge across the yard, and I'd take it as a kindness if you saw him before you walked through the hall." },
    { id = "n_fpal", cat = "greenness", when = { class = "PALADIN", race = "Scourge" },
      text = "One of the knights, and a new one. Your cot is in the east barracks, the roof there only leaks at the far end, and I'll thank you not to hang your shield on the lamp brackets." },
  },

  start = "hello",
  nodes = {
    w3_locked = {
      lines = {
        { id = "w3_locked_1", text = "I've no idea, and that's what keeps me up at night, or would, if I slept. They've been locked since Dawn's Watch was abandoned, and the keys went east with the Argent Dawn, and I've listened at those doors more times than I'd like to admit." },
      },
      choices = {
        { text = "What have you heard behind them?", next = "w3_heard" },
        { text = "I could pick the locks for you.", next = "BACK", when = { class = "ROGUE" }, reply = "Could you? Oh, don't, please. I'd rather wonder than know, and Danitha would have my title if anything got out." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w3_heard = {
      lines = {
        { id = "w3_heard_1", text = "Dripping, mostly, which is the cistern. Once, though, I heard something like a page turning, very slowly, as if someone were reading in the dark. I fetched Breton Samuels, and he listened a long while, and he said I'd imagined it, and he never once looked me in the eye." },
      },
      choices = {
        { text = "That's unsettling, Evin. Something else.", next = "BACK" },
      },
    },
    cistern = {
      lines = {
        { id = "ci_default", text = "Somehow, and I wish I knew how. There must be a channel from the lake that Lordaeron's masons cut and nobody wrote down, because I've barred the cistern door twice and still found Vile Fin tracks on the inside of it." },
      },
      choices = {
        { text = "What do you do when you find one?", next = "cistern2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    cistern2 = {
      lines = {
        { id = "ci2_default", text = "I shut the door very quietly and I go and fetch Breton Samuels, who is good at murlocs. I am good at hinges, and I've found that a man is happiest when he knows which of the two he is." },
      },
      choices = {
        { text = "That's sound sense, keeper.", next = "BACK", reply = "It's kept me in one piece through two lives, more or less. I can't say the same for the cistern door.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    rooms = {
      lines = {
        { id = "ro_default", text = "Forty-one that I can get into, and at least three that I can't. The cellars are the trouble, because the lower doors are rusted shut and Jorin Croge says something's been moving behind them, which is why he wants Breton and the recruits to clear it." },
      },
      choices = {
        { text = "Which room do you like best?", next = "rooms2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    rooms2 = {
      big = true,
      lines = {
        { id = "ro2_default", text = "The old chapel, though it's hardly a room any more, with half its roof gone. The knights want it mended first, before the barracks or the wall, and I've told Danitha that people who sleep dry will pray better than people who sleep wet." },
      },
      choices = {
        { text = "The chapel first. It's what the keep is for.", next = "BACK", reply = "Danitha said so too, in nearly those words. Very well, I'll find the slates somewhere, and the barracks can drip a while longer.", fx = { align = { light = 1 } } },
        { text = "Walls and roofs first. Prayer keeps no rain off.", next = "BACK", reply = "Thank you! A practical voice at last. I'll tell her a visitor agreed with me, though I shan't say which one.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    short = {
      lines = {
        { id = "sh_default", text = "We are a long way from the Undercity, and the Undercity is in no hurry to send carts to paladins. Jorin stretches what we have, Angus makes iron out of scrap, and I've learned to cut one good door out of two rotten ones." },
      },
      choices = {
        { text = "And still you all stay.", next = "BACK", reply = "Where else would we go? It's a grand old place, and it was empty, and now it isn't, and I think the stones like that." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "Evin Schmidtt, keeper of Bandarion Keep, which means I count the rooms, mend the doors, and chase the murlocs out of the cistern. It's a grand old place, if you don't look at it too closely." },
        { id = "h_back", when = { metBefore = true },
          text = "Evin Schmidtt, keeper of the keep, as before. I've mended two doors and lost a third to the damp since you were last here, so you find me about even." },
      },
      again = {
        { id = "h_again", text = "That door's come off its hinges again, but I'm listening." },
        { id = "h_again2", text = "I know every stone of this place, so try me." },
        { id = "h_again3", text = "Questions about the old place are my favourite kind." },
      },
      choices = {
        { text = "How old is this keep?", next = "history" },
        { text = "What does a keeper do, exactly?", next = "keeper" },
        { text = "Who's the man with the dog?", next = "relreo" },
        { text = "Do many outsiders come here?", next = "xvisitor", when = { race = { "Orc", "Troll", "Tauren" } } },
        { text = "The murlocs get into the cistern?", next = "cistern" },
        { text = "You count the rooms. How many are there?", next = "rooms" },
        { text = "Your knights seem short of everything but faith.", next = "short" },
        { text = "What's behind the rooms you can't get into?", next = "w3_locked" },
        { text = "I'll let you get on.", next = "END" },
      },
    },
    history = {
      lines = {
        { id = "hi_default", text = "Lordaeron's army built it on Northface Rock and called it Dawn's Watch, and after the fall the Argent Dawn held it against the Crushridge ogres. It was Garek Bandarion and a dark ranger who broke that siege, and Danitha says that's when the Dawn first agreed to fight beside the Forsaken." },
      },
      choices = {
        { text = "And then the Argent Dawn left?", next = "history2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    history2 = {
      lines = {
        { id = "h2_default", text = "They went east to the Plaguelands, and the place fell to weeds and Vile Fins until we came. I found murloc spawn in the old barracks, if you can believe it, and I'm still finding it in places I'd rather not mention." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    keeper = {
      lines = {
        { id = "ke_default", text = "Danitha gave me the title because nobody else wanted it, and because I'm the only one who remembers where every key goes. I was a groundskeeper in life, not a knight, but the Light found me anyway, and I'm not one to argue with it." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    relreo = {
      lines = {
        { id = "re_default", text = "That's Relreo Emberlight, who keeps a cottage out in the Whispering Forest and walks up now and then with his dog, Max. Max is the only one here who's glad to see everybody, and I've come to think he's the best of us." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    xvisitor = {
      lines = {
        { id = "xv_default", text = "Fewer than murlocs, and the murlocs are better at climbing the walls. You're welcome, though; just keep to the paths, and don't feed the horses whatever Ephram tells you they like." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },

  topics = {
    argent_dawn = { { id = "tp_dawn", text = "They held this keep before us and left it tidy, I'll say that. I still find their candle stubs in the wall niches, and I leave them where they are." } },
    lordaeron = { { id = "tp_lord", text = "The army built this place to last, and it nearly has. You can tell which walls are theirs, because those are the ones still standing straight." } },
    background = { { id = "tp_bg", text = "I was a groundskeeper in life, and I'm a groundskeeper now with a larger set of keys. It's the only promotion I ever had, and I had to die for it." } },
    advice = { { id = "tp_ad", text = "Keep off the west battlements and the north stairs, and always shut the cistern door behind you. That's all the wisdom this keep has taught me." } },
    _none = { { id = "tp_none", text = "Couldn't say. If it isn't a door, a stair or a leaking roof in this keep, it's beyond me." } },
  },
}

-- Bandarion Keep Paladin: the elite Forsaken paladins who hold the keep's walls.
P:NPC {
  key = "bk_keep_paladin", id = TODO_NPC("Bandarion Keep Paladin"), name = "Bandarion Keep Paladin", gender = "male",
  bible = "bibles/bandarion_keep.md", role = "guard", tier = "service",
  communities = { "bandarion_keep" }, temper = { "grave", "dry" }, values = { "duty", "faith" },
  notices = { "class" },
  impression = {
    first = "His plate is old Lordaeron work, polished until the dents shine.",
    third = "{name} spoke with one of the Forsaken paladins who guard the walls of Bandarion Keep.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back. The Light's dead keep a watch on every stranger here, but they've stopped watching you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back at the keep? The walls are still standing, and so am I, so state your business and be about it." },
    { id = "g_default", text = "Walk in the Light, or at least walk carefully. This keep is held by the Light's own dead, and we keep a sharp watch." },
    { id = "g_back", when = { metBefore = true }, text = "You again. The walls are still standing, if that was your question." },
    { id = "g_paladin", when = { class = "PALADIN", race = "Scourge" }, text = "A {g:brother|sister} of the order, risen like the rest of us. The Light welcomes you home, whatever the Apothecaries mutter." },
  },
  notice = {
    { id = "n_living_pal", cat = "class", when = { class = "PALADIN", race = { "Human", "Dwarf" } },
      text = "A living paladin of the Alliance, at our gate. You'll forgive me if I keep my hand near my hammer while we talk." },
  },
  start = "hello",
  nodes = {
    hello = {
      narr = "He leans on a warhammer whose head has been reforged more than once.",
      lines = {
        { id = "h_default", key = true, text = "I keep the walls of Bandarion Keep, as my brothers and sisters do. The Scarlet Crusade calls us abominations for wielding the Light, and they'd be glad to prove it at the point of a sword." },
        { id = "h_horde", when = { faction = "Horde", race = { "Orc", "Troll", "Tauren" } }, text = "A friend of the Horde, then, and welcome enough. Our order is small, so we keep the walls ourselves and leave the Deathguard to the roads." },
      },
      again = {
        { id = "h_again", text = "Something more? I'll be standing here either way." },
        { id = "h_again2", text = "Waiting is most of what the Crusade gives me to do." },
      },
      choices = {
        { text = "A keep stands because every sentry keeps the watch he's given.", next = "BACK", reply = "Just so. These walls have outlasted kings because the watch was never broken, not even by death.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "A sentry who sees trouble coming should act, orders or not.", next = "BACK", reply = "And leave his post empty while he does? The Scourge would thank you for that, and so would the Crusade.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "How does the Light answer the dead?", next = "light" },
        { text = "Who are you watching for?", next = "watch" },
        { text = "What were you, before you died?", next = "life" },
        { text = "That hammer's been reforged more than once.", next = "hammer" },
        { text = "Have you faced the Tarnished yourself?", next = "tarn" },
        { text = "Does the Deathguard treat you as their own?", next = "dg" },
        { text = "Living paladins would call you an abomination.", next = "living", when = { class = "PALADIN", race = { "Human", "Dwarf" } } },
        { text = "The Apothecaries watch this keep closely, I hear.", next = "apoth", when = { race = "Scourge" } },
        { text = "Do the Earth Mother's people have room for you?", next = "tauren", when = { race = "Tauren" } },
        { text = "I'll leave you to the wall.", next = "END" },
      },
    },
    light = {
      lines = { { id = "l_default", text = "It burns, at first, like a fire held too close, and then it steadies, and you remember why you served it in the first place. Some of us never get past the burning, and Hilda says those ones are better off in the ground." } },
      choices = {
        { text = "The Light doesn't turn away from anyone who seeks it.", next = "BACK", reply = "I've come to believe it, and I've the burns to show for the believing.", fx = { align = { light = 1 } } },
        { text = "Maybe it burns because it wants you gone.", next = "BACK", reply = "Maybe so, but it still comes when I call it, and that's more than the Crusade can say for their own.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    watch = {
      lines = { { id = "w_default", text = "Scarlets, mostly, from their outposts on the coast, and the odd mindless wretch wandering up from the fields. The murlocs along the lake are a nuisance, but they've never once tried the gate." } },
      choices = { { text = "Then I'll keep an eye out on the road. Something else.", next = "BACK" } },
    },
    life = {
      lines = { { id = "li_default", text = "A sergeant of the Silver Hand in Andorhal, which is a grand title for a man who mostly drilled farm lads with pitchforks. I held the Light then, too, though I never thought much about it until it was gone." } },
      choices = {
        { text = "Gone? You said it answers you now.", next = "life_fall" },
        { text = "Andorhal was where the plague grain went out.", next = "life_grain" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    life_grain = {
      lines = { { id = "lg_default", text = "It was, and I stood guard over the granaries while it went out, never knowing what I guarded. Kel'Thuzad's cultists thanked us for our diligence, I remember, and I thanked them back." } },
      choices = {
        { text = "You couldn't have known.", next = "life_fall", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    life_fall = {
      lines = { { id = "lf_default", text = "It was gone the day the plague took me, and it stayed gone while the Lich King had my hands. I killed men I'd trained in that time, and I've no idea how many, because the Scourge doesn't keep a ledger." } },
      choices = {
        { text = "And when you woke, it came back?", next = "life_return" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    life_return = {
      big = true,
      lines = { { id = "lr_default", text = "Not at once, and not kindly. I prayed for a year in a cellar under Brill before it so much as warmed my palm, and when it did, I wept, if a dead man can be said to weep. Some say it came back to forgive me, and some say it came back to punish me." } },
      choices = {
        { text = "It came back because you never stopped deserving it.", next = "BACK", reply = "I'd like to believe that, and on good days I nearly do. Thank you, {class}.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The Light owes nobody anything. You serve it anyway.", next = "BACK", reply = "That's a hard creed, but it's the one that gets me up the wall each night, so I'll not argue.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hammer = {
      lines = { { id = "ha_default", text = "Three times, by Angus, and once by a Scarlet's skull, which did it no favours. The haft is the one I carried in life, and I'll not part with it while it holds together." } },
      choices = {
        { text = "Angus keeps the keep's steel, then?", next = "angus" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    angus = {
      lines = { { id = "an_default", text = "He does, and he grumbles about every dent as if we put them there to spite him. Most of our plate is taken off dead Crusaders, so whatever you see shining on these walls was bought with someone else's blood." } },
      choices = { { text = "Fitting, in its way. Something else.", next = "BACK" } },
    },
    tarn = {
      lines = { { id = "ta_default", text = "Once, on the road to Shadowvale, and I wish I hadn't. He called on the Light in the same words I use and struck me with it, and for a moment I couldn't tell which of us the Light preferred." } },
      choices = {
        { text = "Did you kill him?", next = "tarn_end" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    tarn_end = {
      big = true,
      lines = { { id = "te_default", text = "I did, and I buried him, which Hilda says was a waste of an afternoon. He'd been a knight of my own chapter, and I couldn't leave him for the crows, whatever he'd become." } },
      choices = {
        { text = "Burying him was right. He was your brother once.", next = "BACK", reply = "I told myself so with every spadeful. Danitha didn't scold me for it, at least.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Hilda's right. Traitors don't earn graves.", next = "BACK", reply = "You sound just like her, and maybe she's the wiser of us. I'd still do it again.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    dg = {
      lines = {
        { id = "dg_default", text = "The Deathguard on the road nod to us and keep their crossbows loaded, which is about as warm as Tirisfal gets. Garek Bandarion was one of them, and that buys us a little patience." },
        { id = "dg_scourge", when = { race = "Scourge" }, text = "You'd know as well as I do. A Forsaken who prays is a Forsaken who's halfway to the Crusade, as far as Brill is concerned." },
      },
      choices = { { text = "Patience will have to do. Something else.", next = "BACK" } },
    },
    living = {
      big = true,
      lines = { { id = "lv_default", text = "They would, and some of them did, right before they lit the pyre under me. Tell me honestly, {g:brother|sister}, when you look at me, what do you see?" } },
      choices = {
        { text = "A paladin. The Light answers you, and that settles it.", next = "BACK", reply = "You're a rarer sort than the ones I met in life. Go carefully past the Deathguard; they won't be so generous with you.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "A corpse that the Light hasn't finished with yet.", next = "BACK", reply = "Honest, at least, and I've heard worse said with a torch behind it. Keep your hammer close, then, and I'll keep mine.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    apoth = {
      lines = { { id = "ap_default", text = "They send a man up the hill every few weeks to count us and sniff at our chapel, and Danitha gives him tea he can't drink. They think the Light is a sickness that might spread, and I've stopped trying to tell them it isn't catching." } },
      choices = {
        { text = "Maybe they fear it is catching.", next = "BACK", reply = "Then let them fear it. A Forsaken who finds the Light again is no threat to the Dark Lady." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    tauren = {
      lines = { { id = "tu_default", text = "I'm told your people pray to the sun and call it An'she, and I'd like to think the Light and your sun are cousins at least. Your folk have been kinder to the Forsaken than our own kin ever were, and I don't forget it." } },
      choices = { { text = "The Earth Mother turns no one away. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    scarlet_crusade = { { id = "tp_crusade", text = "They burned my chapter's dead and called it mercy. Now I wear their plate and call it justice, and I'm not sure either of us is right." } },
    andorhal = { { id = "tp_andorhal", text = "I was posted there in life, guarding the granaries. If you go, don't eat anything." } },
    _none = { { id = "tp_none", text = "I guard a wall, friend, and that doesn't take much knowing. Ask Breton or Danitha inside." } },
  },
}

-- Paladin Trainee: three Forsaken recruits drilling at the dummies under Hilda the Breaker.
P:NPC {
  key = "bk_paladin_trainee", id = TODO_NPC("Paladin Trainee"), name = "Paladin Trainee", gender = "male",
  bible = "bibles/bandarion_keep.md", role = "apprentice", tier = "service",
  communities = { "bandarion_keep" }, temper = { "anxious", "eager" }, values = { "faith", "duty" },
  notices = { "class" },
  impression = {
    first = "He hits the dummy as if it might complain to Hilda about him.",
    third = "{name} spoke with one of the trainee paladins drilling under Hilda the Breaker at Bandarion Keep.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you again! Hilda's looking the other way, so I can talk for a whole minute, maybe two." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Sorry, I really can't stop, and I'd rather Hilda didn't see me talking to you anyway." },
    { id = "g_default", text = "Sorry, I can't stop long, or Hilda will notice and I'll be on dummy duty till midnight." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, you again! I've only been knocked down twice today, which is a record for me." },
  },
  notice = {
    { id = "n_pal", cat = "class", when = { class = "PALADIN", race = "Scourge" },
      text = "You're one of us! Did your hands smoke the first time you called the Light, or was it only mine that did?" },
  },
  start = "hello",
  nodes = {
    w3_name = {
      lines = {
        { id = "w3_name_1", text = "I don't remember it, which is embarrassing for a squire who used to recite his master's titles in full. Hilda calls me \"Recruit,\" and the others call me \"Squire,\" and I answer to both, though I keep hoping someone will call me something else and I'll know it." },
      },
      choices = {
        { text = "What would you like to be called?", next = "w3_choose" },
        { text = "A name will come back, in time.", next = "BACK", reply = "Do you think so? Breton says names come back to some people, a piece at a time. I'll keep listening for mine." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w3_choose = {
      lines = {
        { id = "w3_choose_1", text = "I've thought about it, on the long nights. Something plain, I think, a name a farmer would give his son, so that when I'm a proper paladin nobody can say I was born to it. Hilda says I'm overthinking a word, and she's probably right." },
      },
      choices = {
        { text = "Pick one you can live up to. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "We're the new ones, the three of us, and Hilda the Breaker has us at these dummies from dawn until she gets bored, which she never does. I was a squire in Lordaeron once, though I don't remember much of it except the smell of horses." },
      },
      again = {
        { id = "h_again", text = "Quickly, please, before she looks this way." },
        { id = "h_again2", text = "My arm's grateful for the rest, at least." },
      },
      choices = {
        { text = "What is Hilda like as a teacher?", next = "hilda" },
        { text = "How did you come back to the Light, after dying?", next = "why" },
        { text = "You were a squire? Whose?", next = "squire" },
        { text = "Who are the other two trainees?", next = "others" },
        { text = "You're holding that mace too close to the head.", next = "grip" },
        { text = "What happens once Hilda's done with you?", next = "after" },
        { text = "I'm a paladin too. Want some advice?", next = "advice", when = { class = "PALADIN" } },
        { text = "Does it hurt, calling the Light?", next = "hurt", when = { ["not"] = { class = "PALADIN" } } },
        { text = "What's your name, trainee?", next = "w3_name" },
        { text = "Back to your drill, then.", next = "END" },
      },
    },
    hilda = {
      lines = { { id = "hi_default", text = "Loud, and right far more often than I'd like, and she's never told any of us why they call her the Breaker. One of the others thinks it's about shields, and I'm hoping very much that it's about shields." } },
      choices = {
        { text = "A hard teacher makes a hard fighter.", next = "BACK", reply = "She says that, almost word for word, so I suppose you'd get along with her.", fx = { align = { order = 1 } } },
        { text = "Fear makes a poor teacher, whatever she thinks.", next = "BACK", reply = "Don't let her hear you say that, please, because she'll make us all prove you wrong.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Nobody expected the Light to answer me, least of all me, and yet it did when I called. If it hasn't given up on the dead, I don't see why I should." } },
      choices = { { text = "Keep at it, then. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    squire = {
      lines = { { id = "sq_default", text = "A knight's from somewhere near Hearthglen, though I can't for the life of me remember his name, which is a poor joke, I know. I remember polishing his boots and the way he laughed, and then nothing until I woke in a field with a hole in my side." } },
      choices = {
        { text = "Hearthglen belongs to the Scarlets now.", next = "squire_scarlet" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    squire_scarlet = {
      lines = { { id = "ss_default", text = "I know, and that's the part that frightens me. If he lived, he's likely wearing red now, and one day I'll be on a wall and he'll be at the gate, and neither of us will know the other." } },
      choices = {
        { text = "And if you did know him?", next = "squire_stance" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    squire_stance = {
      big = true,
      lines = { { id = "st_default", text = "I've lain awake over that one, if you can call it lying awake when you don't sleep. What would you do, if it were you?" } },
      choices = {
        { text = "Hold the wall. Whatever he was to you, he's the enemy now.", next = "BACK", reply = "Hilda would say the same, and I suppose it's the right answer for a paladin of this keep.", fx = { align = { order = 1 } } },
        { text = "Talk to him first. You owe him that much.", next = "BACK", reply = "I would, even if it got me killed again. It's good to hear someone else would too.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    others = {
      lines = { { id = "ot_default", text = "One was a Crusader, like Cormack, and doesn't talk about it, and the other was a farmer's daughter from near Brill who hits harder than both of us. Hilda says she's the only one of us worth the bread we don't eat." } },
      choices = { { text = "Then learn from the farmer's daughter. Something else.", next = "BACK" } },
    },
    grip = {
      lines = { { id = "gr_default", text = "Am I? Oh, I am, aren't I. Hilda says my hands remember a broom better than a mace, and she isn't wrong, since I spent more of my squiring sweeping stables than swinging anything." } },
      choices = {
        { text = "Slide it back a hand's width and let the weight work.", next = "grip_try" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    grip_try = {
      lines = { { id = "gt_default", text = "<He shifts his grip and swings; the dummy's head spins half round.> Oh! Oh, that's much better, thank you, and please don't tell Hilda it wasn't my own idea." } },
      choices = { { text = "Your secret's safe. Something else.", next = "BACK", fx = { affinity = 2 } } },
    },
    after = {
      lines = { { id = "af_default", text = "Then Danitha gives us a tabard and sends us out to do some good, which mostly means helping the Deathguard and putting down the Tarnished. I'd like to go to Brill and show them a paladin needn't be a Scarlet, if they'd let me." } },
      choices = {
        { text = "Brill won't make it easy for you.", next = "BACK", reply = "No, I don't expect it will, but Danitha says nothing worth doing has been easy since we died." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    advice = {
      lines = {
        { id = "ad_default", text = "Please! Anything, honestly, because Hilda's advice is mostly shouting. What's the one thing you wish someone had told you?" },
        { id = "ad_living", when = { race = { "Human", "Dwarf" } }, text = "From a living paladin? I didn't think any of you would speak to us. Go on, then, what's the one thing you wish you'd been told?" },
      },
      choices = {
        { text = "The Light answers faith, not fear. Stop fearing it.", next = "BACK", reply = "Faith, not fear. I'll try to remember that the next time my hands start smoking.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Keep your shield up. Faith won't stop a blade.", next = "BACK", reply = "Hilda says that too, only louder. Maybe there's something to it, then.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hurt = {
      lines = { { id = "hu_default", text = "Like holding a hot coal, but from the inside. Hilda says that if it ever stops hurting, we should come and tell her straight away, and she wouldn't tell us why, which is somehow worse." } },
      choices = { { text = "That does sound worse. Something else.", next = "BACK" } },
    },
  },
  topics = {
    hilda = { { id = "tp_hilda", text = "She's frightening and she's fair, and I'm still deciding which one matters more." } },
    scarlet_crusade = { { id = "tp_crusade", text = "My old knight might be one of them now. I try not to think about it during drills." } },
    _none = { { id = "tp_none", text = "I'm only a trainee, so I don't know much yet. Ask Hilda, if you're brave." } },
  },
}

-- Risen Warhorse: a dead charger kept at Bandarion Keep. It does not talk.
P:NPC {
  key = "bk_risen_warhorse", id = TODO_NPC("Risen Warhorse"), name = "Risen Warhorse",
  bible = "bibles/bandarion_keep.md", role = "citizen", tier = "service",
  communities = { "bandarion_keep" }, temper = { "cold" }, values = { "loyal" },
  impression = {
    first = "Its ribs show through the barding, but it stands as steady as any living charger.",
    third = "{name} met one of the risen warhorses of Bandarion Keep, which still carries its old barding.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "<The warhorse lowers its bony head and nudges your shoulder, cold breath puffing against your neck.>" },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "<The warhorse flattens its ears and stamps a bare hoof, turning one clouded eye away from you.>" },
    { id = "g_default", text = "<The dead horse turns one clouded eye on you and snorts a puff of cold air.>" },
  },
  start = "hello",
  nodes = {
    w3_bags = {
      lines = {
        { id = "w3_bags_1", text = "<The leather is cracked and the buckle rusted shut, but one bag gives when you tug it. Inside are a curry comb worn smooth with use and a folded letter, stained and soft as cloth.>" },
      },
      choices = {
        { text = "Read the letter.", next = "w3_letter" },
        { text = "Leave the bags as they are.", next = "BACK" },
      },
    },
    w3_letter = {
      lines = {
        { id = "w3_letter_1", text = "<Most of the ink has run, but a few lines remain in a careful hand: a child's request for her father to come home by harvest, and to bring the grey horse. The warhorse is grey beneath the dirt.>" },
      },
      choices = {
        { text = "Fold it away and put it back.", next = "BACK" },
        { text = "Step back.", next = "BACK" },
      },
    },
    yhooves = {
      lines = { { id = "yhooves_x", text = "<The shoes are old Lordaeron iron, worn thin and never replaced. One has been nailed on recently, crooked, by someone who cared more than they knew.>" } },
      choices = {
        { text = "Someone here still tends it.", next = "ytend" },
        { text = "Step back.", next = "BACK" },
      },
    },
    ytend = {
      lines = { { id = "ytend_x", text = "<A little pile of straw lies by the wall, swept into a bed the horse will never need. A curry comb hangs on a nail beside it, its bristles clogged with grey hair.>" } },
      choices = { { text = "Step back.", next = "BACK" } },
    },
    yscars = {
      lines = { { id = "yscars_x", text = "<Three long furrows run along its flank, the mark of claws, not blades. They never healed. The flesh around them is grey and dry, and the horse flinches when your shadow falls across them.>" } },
      choices = { { text = "Step back.", next = "BACK" } },
    },
    ywhistle = {
      lines = {
        { id = "ywhistle_x", text = "<Its ears flick at the sound. For a moment it seems about to answer, then its head drops again and it stands as still as before.>" },
        { id = "ywhistle_hunter", when = { class = "HUNTER" }, text = "<Its ears swivel toward you at once. It knows a handler's whistle, even now, and it waits for a command that you have no right to give.>" },
      },
      choices = { { text = "Step back.", next = "BACK" } },
    },
    hello = {
      narr = "Tatters of a Lordaeron caparison still hang from its flanks.",
      lines = {
        { id = "h_default", text = "<The warhorse stamps a bare hoof on the stones and waits, as if for a rider who isn't coming.>" },
        { id = "yh_paladin", when = { class = "PALADIN" }, text = "<The warhorse lifts its head at the sight of you and takes one stiff step forward, as though it remembers the bearing of a knight.>" },
      },
      choices = {
        { text = "Look over its old barding.", next = "xbard" },
        { text = "Offer it a handful of oats.", next = "xoats" },
        { text = "Try to climb into the saddle.", next = "xmount" },
        { text = "Lay a hand on its brow and pray.", next = "xpray", when = { class = "PALADIN" } },
        { text = "Easy there. Good horse.", next = "pat" },
        { text = "Check its hooves.", next = "yhooves" },
        { text = "Look at the scars on its flank.", next = "yscars" },
        { text = "Whistle softly to it.", next = "ywhistle" },
        { text = "Check its saddlebags.", next = "w3_bags" },
        { text = "Leave it be.", next = "END" },
      },
    },
    pat = {
      lines = { { id = "p_default", text = "<It lowers its head and lets you touch its neck, which is cold and still under your hand.>" } },
      choices = { { text = "Leave it be.", next = "END", fx = { affinity = 1 } } },
    },
    xbard = {
      lines = {
        { id = "xb1", text = "<The caparison is Silver Hand blue under the mud, and a stitched crest on the breastplate has been cut away with a knife.>" },
      },
      choices = {
        { text = "Whoever rode you, they're gone now.", next = "xgone" },
        { text = "Step back.", next = "BACK" },
      },
    },
    xgone = {
      lines = {
        { id = "xg1", text = "<The horse turns its head toward the gate of the keep and holds still, ears forward, the way a living horse listens for a familiar step.>" },
      },
      choices = {
        { text = "Someone should put this poor beast to rest.", next = "BACK", reply = "<The horse snorts and sidles away from you, hooves scraping on the stone.>", fx = { align = { light = 1 } } },
        { text = "It chose to stay. Let it serve, as the rest do.", next = "BACK", reply = "<It settles, and the dull eye stays on you a while longer.>", fx = { align = { light = -1 } } },
      },
    },
    xoats = {
      lines = {
        { id = "xo1", text = "<The horse lips at the oats out of old habit, then lets them spill through its teeth onto the stones. It does not seem to mind, and neither, after a moment, do you.>" },
      },
      choices = {
        { text = "Ask Ephram what it does eat.", next = "xephram" },
        { text = "Step back.", next = "BACK" },
      },
    },
    xephram = {
      lines = {
        { id = "xe1", text = "<Across the yard, a Forsaken stablehand calls out that the dead horses eat nothing at all, and that Ephram still puts out hay for them every morning anyway.>" },
      },
      choices = {
        { text = "Step back.", next = "BACK" },
      },
    },
    xmount = {
      lines = {
        { id = "xm1", text = "<The horse stands rock-still while you take the reins, then swings its head round and closes its bare teeth on your sleeve, not hard, but plainly.>" },
        { id = "xm2", when = { race = "Scourge" }, text = "<The horse lets you set a foot in the stirrup before it shies, as if the weight of a cold rider is the only kind it remembers.>" },
      },
      choices = {
        { text = "Fair enough. You have a rider already.", next = "BACK", reply = "<It lets go of your sleeve and blows a gust of cold air through its nose.>" },
      },
    },
    xpray = {
      lines = {
        { id = "xp1", text = "<A faint warmth gathers under your palm, and the horse shudders once from ears to tail and does not pull away. When you lift your hand, it is still standing, still dead, and somehow quieter.>" },
      },
      choices = {
        { text = "Step back.", next = "BACK" },
      },
    },
  },
  topics = {
    silver_hand = { { id = "ytp_sh", text = "<The cut-away crest on its barding says more than any rider could.>" } },
    bandarion_keep = { { id = "ytp_bk", text = "<The horse looks toward the keep's gate, and waits.>" } },
    ephram = { { id = "xtp_ep", text = "<The horse's ears swivel toward the stables at the name.>" } },
    _none = { { id = "tp_none", text = "<The horse flicks a ragged ear and looks away.>" } },
  },
}
