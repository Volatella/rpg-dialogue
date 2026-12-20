-- Shadowglen: the glade under Aldrassil where young night elves begin. Voice: bibles/teldrassil.md
-- Classic Shadowglen only (the zone was rebuilt in Cataclysm; those quests are not used).
local P = RPGDialogueAPI:Pack("rpgd.teldrassil")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "ilthalaine", id = TODO_NPC("Conservator Ilthalaine"), name = "Conservator Ilthalaine",
  bible = "bibles/teldrassil.md", role = "questgiver", tier = "quest",
  communities = { "shadowglen" }, temper = { "delighted" }, values = { "kind", "devout" },
  notices = { "greenness", "class", "lock_shadow" },
  impression = {
    first = "He counts the nightsaber cubs like a fond uncle.",
    third = "{name} met Conservator Ilthalaine, who keeps the balance in Shadowglen and delights in the glade he tends.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "My dear friend, back in Shadowglen! The cubs have grown since you left, and I've been longing to show you how big they are." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You come back to us. Mind the saplings and mind the cubs, please, and try not to disturb the balance of the glade this time." },
    { id = "g_hu_prej", when = { race = "Human" }, priority = 5,
      text = "A human, in Shadowglen! How marvellous, and how strange; do mind the saplings, they've never seen anyone so quick." },
    { id = "g_hu_soft", when = { race = "Human", npcFlagBefore = "ilthalaine_human_soft" }, priority = 10,
      text = "My human friend! The orchard you asked about is in bloom, and I thought of you when the first petals opened." },
    { id = "g_glade", text = "Look at the light through the leaves. Every morning it's new, and after more centuries than I can count, I am still glad of it." },
    { id = "g_back", when = { metBefore = true }, text = "In the glade again. Does it still take your breath? It still takes mine." },
    { id = "g_away", when = { away = 14 }, text = "Away from the glade {away}, and the cubs have grown in that time, just as you have. Come and look at the light with me." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You were so new when you first stood in this glade, and look at you now! It does my heart good to see one of Shadowglen's young grown so strong." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Word in the glade is you've been helping folk these past days. That pleases me more than I can say, and the cubs would agree if they could." },
  },

  notice = {
    { id = "n_green", cat = "greenness", when = { maxLevel = 2 },
      text = "Newly woken to the world, and already sent to me! Let us begin gently, for the forest will be less gentle with you later." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "A young druid! There's word waiting for you from your teacher. The glade has been expecting you." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The boars I count every morning have all turned their heads toward you, and they do that only for a hunter or a storm. Your shadow lies heavier on the grass than it ought to, and the balance of this glade feels it." },
  },

  start = "hello",
  nodes = {
    -- Humans (human patch): admiring view of humans; Persuade softener sets ilthalaine_human_soft.
    hu_view = {
      lines = {
        { id = "huv_default", key = true,
          text = "Oh, I find them wonderful, though I'd not say it too loudly to my sisters! They live a single season, as we count it, and they still plant orchards they'll never eat from, which is either the bravest thing I've ever heard or the most foolish." },
        { id = "huv_human", when = { race = "Human" },
          text = "I find your people wonderful, though my sisters disagree. You live a single season, as we count it, and still plant orchards you'll never eat from." },
      },
      choices = {
        { text = "Why do your sisters disagree?", next = "hu_view2" },
        { text = "That sounds like admiration and pity in one breath.", next = "BACK", reply = "Both, and I have stopped trying to separate them. Something that brave and that brief deserves both." },
        { text = "Let's speak of something else, Conservator.", next = "BACK" },
      },
    },
    hu_view2 = {
      big = true,
      lines = {
        { id = "huv2_default",
          text = "They remember the Warsong's axes in Ashenvale, and the humans who came with Jaina across the sea, and they say that where humans go, the trees fall. That's true, I'll admit, but I've watched a human farmer kneel to look at a seedling, and I'd swear by Elune he loved it as much as I do." },
      },
      choices = {
        { text = "Humans love the land, in their way. They deserve patience.", next = "BACK",
          reply = "That is my hope as well, and I'll keep watching for proof.",
          fx = { align = { light = 1 }, opinion = { humans = "respect" } } },
        { text = "Where humans go, the trees fall. Your sisters are right.", next = "BACK",
          reply = "Perhaps they are, and I am too fond of small things. Still, a seedling doesn't care who planted it.",
          fx = { align = { light = -1 }, opinion = { humans = "distrust" } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hu_x = {
      lines = {
        { id = "hux_default", key = true,
          text = "No, and I'm sorry for it. My people see an axe in every human hand, because the last humans they met came with the orcs and the war at Hyjal, and Ashenvale still bears the scars." },
      },
      choices = {
        { text = "Let me plant something here, then, before I leave.", tag = "Persuade", next = "hu_x_soft",
          check = { pass = { any = { { disposition = { min = 40 } }, { class = { "DRUID", "PRIEST" } }, { profession = "Herbalism" } } } },
          fail = { next = "hu_x_fail", fx = { affinity = -1 } } },
        { text = "Their manners need work, then. I've done nothing to them.", next = "BACK",
          reply = "You haven't, and you're quite right to say so, though I'd not say it too loudly here.", fx = { affinity = -1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hu_x_soft = {
      lines = {
        { id = "huxs_default", key = true, fx = { npcFlag = { set = { "ilthalaine_human_soft" } } },
          text = "Plant something? Oh, that's wonderful, and exactly the right answer! There's a patch by the moonwell that needs a sapling, and I'll tell everyone a human put it there." },
      },
      choices = {
        { text = "I'll tend it until I go.", next = "BACK", fx = { affinity = 2 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hu_x_fail = {
      lines = {
        { id = "huxf_default", text = "A lovely thought, but the glade needs a little more trust before it lets a stranger dig. Come back when the wisps know you." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
        { text = "Farewell, Conservator.", next = "END" },
      },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "They know the forest, which may be near enough. They play in the light and sleep in the shade, and I think your spirits would like them." } },
      choices = {
        { text = "They are a joy, Conservator. Guard them well.", next = "BACK", reply = "I guard them as fiercely as I can. Thank you for seeing the joy in them.", fx = { align = { light = 1 } } },
        { text = "Cubs grow into hunters. Do not grow too fond.", next = "BACK", reply = "Every cub grows, and that is as it should be. I am fond of them anyway, and I do not mean to stop.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Every season, because I ask the young ones to cull grells and nightsabers that only want to live as we do. I pray over the glade each evening and ask Elune to forgive what the balance requires of us." } },
      choices = {
        { text = "Then I'll pray for the glade's creatures as well.", next = "BACK", reply = "They deserve it as much as anyone, {class}. I pray for them too, every night.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Beasts don't need prayers, Conservator, and the balance is enough.", next = "BACK", reply = "Perhaps they do not, but I need them, after the cull. The balance does not ease my conscience.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else, Conservator.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Evil is a big word for a small glade, and I won't spend it here. The grells are a nuisance and the Webwood spiders are worse, but they're only creatures out of balance, so cull them cleanly and don't make a crusade of it." } },
      choices = {
        { text = "I'll do what the balance needs and nothing more.", next = "BACK", reply = "The glade needs exactly that help. I am grateful for it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "If it threatens your young ones, I'll judge it myself.", next = "BACK", reply = "Then judge carefully, and come to me first if you are unsure. The young ones are my charge as well as yours.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else, Conservator.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Too many young nightsabers and too many grell, mostly, for the balance here tips quickly when it tips at all. A warrior's blade can set it right, so long as you remember that the cats are part of the glade too, and take only what you must." } },
      choices = {
        { text = "Only what I must. I'll keep the balance.", next = "BACK", reply = "You will be welcome in Shadowglen for as long as you like. The balance is fragile here.", fx = { align = { light = 1 } } },
        { text = "If they threaten the glade, I'll clear them out.", next = "BACK", reply = "Clear only what I ask, warrior, for the glade is not a battlefield. The balance tips both ways.", fx = { align = { light = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    xmage = {
      lines = {
        { id = "xma_default", text = "Some of us did. The Highborne, Queen Azshara's court, drew on the Well of Eternity until they called the Burning Legion into the world, and the Well's destruction tore the land apart. That is why you will find few here glad to see a mage, though I will try to be one of them." },
      },
      choices = {
        { text = "Then I'll use my craft carefully here, Conservator.", next = "BACK", reply = "The glade has long memories of what careless magic did to our people, mage, so your care means more here than you know. Walk softly and you are welcome.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The Highborne's failure is no reason to forget the craft.", next = "BACK", reply = "No, it is not, but it is a reason to remember. Use it carefully, and we will not quarrel.", fx = { align = { order = -1 } } },
        { text = "What does balance mean, here?", next = "balance" },
      },
    },
    xrogue = {
      lines = {
        { id = "xro_default", text = "Remember that they are not your enemies, only the glade's overflow. Thin the young nightsabers and the grell only as much as the balance needs, and no more." },
        { id = "xro_nightelf", when = { race = "NightElf" }, text = "There is a hunter's stillness about you, child, and Shadowglen's creatures are not your enemies, only the glade's overflow. Thin them as much as the balance needs, and no more." },
      },
      choices = {
        { text = "Only as many as you ask, Conservator.", next = "BACK", reply = "I ask no more of anyone who hunts here, and more than most young ones manage. Bring me a count when you are done.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Whatever I hunt, I'll hunt my own way.", next = "BACK", reply = "Then hunt as I ask, at least, even if you do it your own way. The glade does not care how, only how many.", fx = { align = { honor = -1 } } },
        { text = "I'm not sure what the balance asks of me.", next = "balance" },
      },
    },
    hunter_i = {
      lines = {
        { id = "hi_default", text = "You must, young hunter, and your companion would understand it better than you think, because every beast culls. The glade has more boars and nightsabers than it can feed this year, and thinning them keeps the rest from starving through winter." },
      },
      choices = {
        { text = "Then the cull is a kindness.", next = "BACK", reply = "A hard one, but a kindness all the same. Thank you for understanding.", fx = { align = { order = 1 } } },
        { text = "The glade would find its own balance without us.", next = "BACK", reply = "It would, in time, but the time would be cruel to the young ones. I would rather help it along gently.", fx = { align = { order = -1 } } },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Everything that walks here shifts the balance a little, so I count the cubs and the boars and the grellkin every morning. What walks with you would tip the scale like a stone dropped in a moonwell, so keep it close, and I'll count you with the rest." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Everything that walks here shifts the balance a little, so I count the cubs and the boars and the grellkin every morning. Now your servant stands in my glade, and I can feel every creature for a mile holding its breath, so keep it close and I'll count you with the rest." },
      },
      choices = {
        { text = "I'll keep it close. The glade deserves care.", next = "BACK", reply = "Elune keep you for that, for the glade is fragile still and its young ones frighten easily. Keep it close until you are past the moonwell.", fx = { align = { order = 1 } } },
        { text = "The balance can bear one more creature.", next = "BACK", reply = "It can, perhaps, but I would rather not test it. Keep it close, please.", fx = { align = { order = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    dd_iverron = {
      lines = {
        { id = "ddi_default", text = "The young of Shadowglen must learn the glade's dangers somehow, and the Webwood spiders teach hard lessons. I have asked the Sentinels to post a watch by the cave, though I doubt it will keep the curious away for long." },
      },
      choices = {
        { text = "Forbid the cave outright. Rules would have spared him.", next = "BACK", reply = "A conservator's word carries weight here, and I may yet give it. You think like one who has seen what disorder costs.", fx = { align = { order = 1 } } },
        { text = "He'll learn more from the scare than from any rule.", next = "BACK", reply = "A druid's view, and I hold it more often than not. Iverron will not wander there again, of that I am sure.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    voice_silk = {
      rotating = true,
      lines = {
        { id = "voice_silk_ask", narr = "Ilthalaine tilts a leaf until the fine strands catch the light.",
          text = "Watch where the little flies go when you disturb the grass. I am afraid you and this spider have both chosen the easiest way through the wood. Which of you should move?" },
      },
      choices = {
        { text = "She was up before I was. I'll take the long way round.", next = "BACK",
          reply = "If you follow the curve of that root you will come to a little pool. I think you may prefer the longer walk.",
          fx = { affinity = 1, trait = { kind = 1 }, npcFlag = { set = { "ilthalaine_silk", "ilthalaine_silk_detour" } } } },
        { text = "She can have the path if she pays me in silk.", next = "BACK",
          reply = "I shall explain the terms. You must understand that her habit is to wrap her creditors very carefully and keep them until winter.",
          fx = { trait = { greedy = 1 }, npcFlag = { set = { "ilthalaine_silk", "ilthalaine_silk_charge" } } } },
        { text = "The path stays clear. I'll cut the bottom thread so she builds higher.", next = "BACK",
          reply = "Make one clean cut, then, and watch what she does with the others. She is quite capable of surprising you.",
          fx = { affinity = 1, trait = { stern = 1 }, npcFlag = { set = { "ilthalaine_silk", "ilthalaine_silk_cut" } } } },
        { text = "I'd anchor that loose thread higher. May I try?", next = "BACK", when = { profession = "Tailoring" },
          reply = "Mind the bright threads. Those are the ones that catch, and I have a feeling she will object to catching a tailor.",
          fx = { affinity = 1, trait = { curious = 1 }, npcFlag = { set = { "ilthalaine_silk", "ilthalaine_silk_weave" } } } },
        { text = "[Back]", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "voice_silk_detour", once = true, priority = 32, when = { npcFlagBefore = "ilthalaine_silk_detour" },
          text = "I looked for your tracks by the pool and found a nightsaber's beside them. You chose a popular detour." },
        { id = "voice_silk_charge", once = true, priority = 32, when = { npcFlagBefore = "ilthalaine_silk_charge" },
          text = "Your tenant has left a little parcel in the web. From the shape of it I suspect you are owed another beetle." },
        { id = "voice_silk_cut", once = true, priority = 32, when = { npcFlagBefore = "ilthalaine_silk_cut" },
          text = "She has raised the whole web above our heads. I saw her take a moth as broad as my hand." },
        { id = "voice_silk_weave", once = true, priority = 32, when = { npcFlagBefore = "ilthalaine_silk_weave" },
          text = "Your alteration is holding beautifully. She has put in two rows of her own along the edge." },
        { id = "h_hu_prej", when = { race = "Human", ["not"] = { npcFlagBefore = "ilthalaine_human_soft" } },
          text = "Ishnu-alah! I'm Conservator Ilthalaine. Forgive the wisps if they flit around you; they've never met a human, and nor, if I'm honest, have most of my sisters." },
        { id = "h_hu_soft", when = { race = "Human", npcFlagBefore = "ilthalaine_human_soft" },
          text = "Welcome back! I told my sisters about the human who asked to plant something, and they've stopped frowning, mostly." },
        { id = "h_dd_iverron", tags = { "news" }, when = { questDone = TODO_QUEST("Iverron's Antidote") }, text = "Dirania tells me Iverron is on his feet again, thanks to you. The glade is small, and a life saved in it is felt by every one of us who keeps it." },
        { id = "h_alt_kin", when = { alt = { kin = true }, metBefore = false },
          text = "You remind me of {alt}, a young {altclass} who learned the balance here in Shadowglen and thinned the boars without any malice in it. If that one is kin to you, I hope you were taught the same gentleness." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest in Shadowglen! The young ones here learn Elune's ways from the cradle, but they'll be glad of a healer, for the beasts this year bite harder than they should." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin, here in our little glade! You've come a long way from the Eastern Kingdoms, by sea and by rope ladder, and I hope Shadowglen gives you a gentler welcome than the roads did." },
        { id = "h_default", key = true,
          text = "I am Conservator Ilthalaine, and I keep the balance in Shadowglen. It's a lovely place, and a lovely place is the first to be trampled if no one tends it." },
        { id = "h_balance", tags = { "news" }, when = { questActive = TODO_QUEST("The Balance of Nature") },
          text = "The spring rains were heavy, and now there are more young nightsabers and thistle boars than the glade can feed. Thin them gently, for balance is a matter of numbers, not of hatred." },
        { id = "h_sigil", when = { any = {
            { questActive = TODO_QUEST("Verdant Sigil") }, { questActive = TODO_QUEST("Hallowed Sigil") },
            { questActive = TODO_QUEST("Simple Sigil") }, { questActive = TODO_QUEST("Etched Sigil") },
            { questActive = TODO_QUEST("Encrypted Sigil") } } },
          text = "Your teacher's sigil came for you by messenger. Read it, then find them in Aldrassil. They'll show you the next step." },
        { id = "h_cubs", when = { metBefore = true }, text = "I counted the nightsaber cubs this morning and found seven, where last spring there were five. The glade is generous this year, and that worries me a little." },
        { id = "h_night", when = { timeOfDay = "night" }, text = "Elune's light on the glade. This is the hour I remember why I asked to keep it." },
        { id = "h_grown", when = { minLevel = 20 },
          text = "You've grown since the glade last saw you. Out there in the world, is the balance kept any better than in here?" },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior in Shadowglen! The glade is lovely, but even lovely places need someone to stand between them and harm." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "Gently with the cubs, stranger. They're curious little things, and they've gone very still since you came up the path." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Grell", min = 20 } },
          text = "The grells have thinned since you began your work in the glade, and the balance is easier to keep for it. Take care not to tip it the other way, though, because Shadowglen needs a few of everything, even grells." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "The morning light delights me every day, and one who speaks with spirits delights me too. Ishnu-alah, shaman, and welcome to Shadowglen." },
      },
      again = {
        { id = "voice_silk_again", text = "You can stand quite still now. The little fellow has gone about his business." },
        { id = "h_again", text = "The light's moving; walk with me a little, and ask as we go." },
        { id = "h_again2", text = "I'll keep counting cubs while you talk." },
      },
      choices = {
        { text = "I've walked through that web twice. Why mend it across a path?", next = "voice_silk",
          when = { ["not"] = { npcFlag = "ilthalaine_silk" } } },
        { text = "Iverron should have known better than to go near that cave.", next = "dd_iverron", when = { questDone = TODO_QUEST("Iverron's Antidote") } },
        { text = "How do you know when the forest is out of balance?", next = "balance" },
        { text = "Has Shadowglen changed much since last spring?", next = "rains" },
        { text = "Who will train me?", next = "sigils" },
        { text = "I've seen the world since. It's not balanced.", next = "world", when = { minLevel = 20 } },
        { text = "I'm a long way from home here.", next = "stranger", when = { ["not"] = { race = "NightElf" } } },
        { text = "Must I cull beasts when my companion is one of them?", next = "hunter_i", when = { class = "HUNTER" } },
        { text = "I hear the kaldorei once ruled through magic.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Shadowglen's creatures never hear me coming.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "What threatens Shadowglen, Conservator?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Does keeping the balance ever trouble you, Conservator?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Is there any evil in Shadowglen a paladin should face?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do I upset the balance of Shadowglen, Conservator?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Do the nightsaber cubs know the spirits, Conservator?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Why did we plant a new World Tree at all, Conservator?", next = "ne_why_tree", when = { race = "NightElf" } },
        { text = "Some days I can't believe we're mortal now.", next = "ne_mortal", when = { race = "NightElf" } },
        { text = "What do you make of humans, Conservator?", next = "hu_view" },
        { text = "The other kaldorei here won't meet my eyes, Conservator.", next = "hu_x", when = { race = "Human", ["not"] = { npcFlagBefore = "ilthalaine_human_soft" } } },
        { text = "Thank you, Conservator.", next = "END" },
      },
    },
    balance = {
      big = true,
      lines = {
        { id = "b_default", key = true, text = "I look at what the animals leave behind. If the deer eat every young shoot, there will be no trees here for their fawns. We must leave a share for the rest of the forest too." },
        { id = "b_default_more", once = true, when = { heardLine = "ilthalaine.b_default" },
          text = "I watch the smallest creatures first. When they start coming right up to us for food, I know something else has eaten more than its share." },
      },
      choices = {
        { text = "I'll remember that.", next = "BACK", reply = "Do, and teach it to others when you can. It is the oldest lesson of the kaldorei.", fx = { affinity = 2, align = { light = 1 }, learn = { "cenarion_circle" } } },
        { text = "The strong take what they can, and that's the forest's way too.", next = "BACK", reply = "The forest's way, yes, and it is how forests die. Ask any druid who walked Hyjal after the burning.", fx = { align = { light = -1 } } },
        { text = "Even if it means killing?", next = "balance_kill" },
      },
    },
    balance_kill = {
      lines = { { id = "bk_default", text = "Even then. Killing for balance is a sorrow, but killing for pleasure is where corruption begins, so learn the difference here while it's easy to see." } },
      choices = {
        { text = "A necessary sorrow, then.", next = "BACK", reply = "A necessary sorrow, yes, and you have learned it faster than most. Keep it close.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Hunting needs no excuse, since it's the oldest thing in the forest.", next = "BACK", reply = "The oldest thing, yes, and it still needs a reason. Without one, it is only killing.", fx = { align = { order = -1 } } },
        { text = "I'll try to tell them apart.", next = "BACK", fx = { trait = { kind = 1 } } },
      },
    },
    rains = {
      lines = { { id = "r_default", text = "The spring rains brought a great deal of new growth. The beasts have had so many young that the glade is struggling to feed them all." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    sigils = {
      lines = { { id = "s_default", text = "Your trainers in Aldrassil. Mardant for the druids, Shanda for the priests, and the others for theirs. They watch for new students the way I watch for cubs." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    world = {
      lines = { { id = "w_default", text = "No, I don't suppose it is. Sit with me a moment and tell me: was it the beasts that were out of balance, or the people?" } },
      choices = {
        { text = "The people. Always the people.", next = "BACK", fx = { affinity = 1, trait = { stern = 1 } } },
        { text = "The beasts. Something's sickening them.", next = "BACK", fx = { affinity = 1, trait = { curious = 1 } } },
        { text = "Both. I don't know where to start.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
      },
    },
    stranger = {
      lines = { { id = "st_default", text = "Then welcome twice over. The glade doesn't mind who walks in it, so long as they walk gently." } },
      choices = { { text = "I'll walk gently.", next = "BACK", fx = { affinity = 1, standing = { shadowglen = 1 } } } },
    },
    ne_why_tree = {
      lines = {
        { id = "nwt_default", text = "Think what it is to be suddenly mortal. Nordrassil gave up its strength to end Archimonde, and our long years went with it, and a people in that state will reach for anything that might give them back. The Archdruid reached highest, and here we stand on what he grew." },
      },
      choices = {
        { text = "You sound unsure of it.", next = "ne_why_tree2" },
        { text = "I have another question for you, Conservator.", next = "BACK" },
      },
    },
    ne_why_tree2 = {
      lines = {
        { id = "nwt2_default", text = "I am sure the tree stands, and sure that this glade is lovely, and sure that the grells in the Fel Rock should not be here at all. The rest I leave to wiser heads, and I keep the balance in my own small corner, which is all a conservator is for." },
      },
      choices = { { text = "Then I'll help keep this corner.", next = "BACK", fx = { affinity = 1, learn = { "teldrassil" } } } },
    },
    ne_mortal = {
      big = true,
      lines = {
        { id = "nmr_default", text = "Nor can I, some mornings, and I have had ten thousand years to grow used to being otherwise. The young ones born since the mountain never knew any different, and I think they will be braver than we were, because they know the days are counted." },
      },
      choices = {
        { text = "Then we spend the days well, and without fear.", next = "BACK", reply = "Yes. That is the balance too, now, and harder than the old one.", fx = { align = { light = 1 } } },
        { text = "I'll take back what we lost, whatever it costs.", next = "BACK", reply = "Careful, young one. That is the same hunger that drew the Highborne to the Well.", fx = { align = { light = -1 } } },
      },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "Oh, I do love a question! Pick any of these and I'll tell you everything I know, and probably a little more besides." },
    },
    background = { { id = "tp_bg", text = "I keep Shadowglen. That's the whole of my story, and it's plenty." } },
    advice = { { id = "tp_ad", text = "Walk softly in a young forest, because it remembers everything." } },
    cenarion_circle = { { id = "tp_circle", text = "The Circle teaches what I try to practice. They're better at it than I am, but I'm more cheerful about it." } },
    nordrassil = { { id = "tp_nordrassil", text = "Teldrassil was Fandral's hope of a new Nordrassil, and Aldrassil grew in its shade. Every young druid in Shadowglen asks me which is the oldest tree, and I always say the one on Hyjal." } },
    elune = { { id = "tp_elune", text = "Elune watches over Shadowglen at night, and I watch over it in the day. Between us, the young ones are seldom left alone." } },
    burning_legion = { { id = "tp_burning_legion", text = "The young ones here weren't born when the Legion came to Hyjal, and I'd like the war to stay a story for them." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "Shadowglen's youngsters hear about the Darkmoon Faire from travellers and dream of it. I tell them to finish their training first, and they never listen." } },
    malfurion = {
      { id = "tp_malfurion", text = "Malfurion Stormrage taught the first druids, and he sleeps now in the Dream while the Circle waits for him. The young ones in Shadowglen ask about him more than anyone else, and I tell them he'll wake when he's needed." },
      { id = "tp_malfurion2", when = { class = "DRUID" }, text = "You walk his path now, young druid, so remember he learned it slowly too. Even Malfurion was a student once, and Cenarius was not always pleased with him." },
    },
    _none = { { id = "tp_none", text = "I have no idea! Isn't it lovely, though, not knowing things? It leaves room for wonder." } },
  },
}

P:NPC {
  key = "melithar", id = TODO_NPC("Melithar Staghelm"), name = "Melithar Staghelm",
  bible = "bibles/teldrassil.md", role = "questgiver", tier = "quest",
  communities = { "shadowglen" }, temper = { "earnest" }, values = { "dutiful", "patient" },
  prejudice = { class = "WARLOCK", amount = 10, why = "Tends Aldrassil's roots and has watched the Gnarlpine go mad from fel rot." },
  notices = { "class", "form", "lock_taint" },
  impression = {
    first = "He is so earnest that I lowered my voice near the roots.",
    third = "{name} met Melithar Staghelm, the earnest young druid who tends Aldrassil's roots and the newcomers who gather beneath them.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "The roots are quiet when you come now, and I've stopped worrying about it. Welcome back, friend; Aldrassil seems to like you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back at Aldrassil? Stay on the ramp, please, and speak from there; the roots are uneasy when you come too near." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "I won't have a demon-caller at Aldrassil's roots. Say your piece from the ramp, please, and come no closer." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "The roots stay still when you come now, or nearly. I don't understand it, and I'm not sure I like it, but I'll hear you." },
    { id = "g_tree", text = "Peace, young one. Aldrassil is listening, as it always is. Speak kindly near it." },
    { id = "g_away", when = { away = 14 }, text = "You've been gone {away}, young one, and Aldrassil has been listening for your step. Speak kindly near it, as before." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown since you first walked under these roots, and Aldrassil knows it. I think it's pleased, in its quiet way." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Harsh words passed between you and someone in the glade, I'm told. Aldrassil hears everything, young one, so let the next words be kinder." },
  },

  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "A druid of the glade. The first lessons are the slowest. They're also the ones you'll lean on longest." },
    { id = "n_lock_taint", cat = "lock_taint", when = { taint = { min = 30 } },
      text = "The tree trembled when you stepped onto its roots, as it did when the fel moss crept up from Fel Rock, and I think the green in you has run deeper than your skin. Tread lightly here, I beg you, and do not linger by the saplings." },
  },

  react = {
    { id = "r_bear", on = "form", when = { form = "bear" }, text = "Ah, you've found the bear. Careful of the steps; Aldrassil's roots were not made for paws." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I believe so, with all my heart. The old tree is wiser than we know. Your spirits might hear its answer." } },
      choices = {
        { text = "Then I will speak with respect, Melithar.", next = "BACK", reply = "Aldrassil will be glad of it, I think. It has been listening for a very long time.", fx = { align = { order = 1 } } },
        { text = "A tree is a tree. It does not listen.", next = "BACK", reply = "You have not sat with it long enough. Come back in a few hundred years and tell me so again.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "The druids say a tree wants water and patience rather than prayers, but I've sat with Aldrassil long enough to think it listens to more than they believe. Pray if you like, and I'll not tell the Arch Druid." } },
      choices = {
        { text = "Every living thing can feel a prayer, so I'll say one.", next = "BACK", reply = "Aldrassil has heard many prayers in its long life, priest, and I like to think it keeps every one. Say yours, and I will listen with it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A tree is a tree, and it needs water, not words.", next = "BACK", reply = "Perhaps it does, but I have sat with it too long to believe that is all. Water and words together, perhaps.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "I have heard that they were knights who healed as well as fought, and that a great many of them fell defending Lordaeron when the plague came. If even half of it is true, I'd count you good company for the young ones here." } },
      choices = {
        { text = "It's true, and I mean to be worthy of them.", next = "BACK", reply = "Then I hope you are, and I think you will be. Lordaeron needed more of you.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Books flatter us, and most paladins I know are only soldiers.", next = "BACK", reply = "Perhaps they do, and perhaps you are right. But the books are all I have to go on.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "It minds noise, I think, and it remembers the war against the Legion even if the young ones don't. Train where you must, warrior, but sheathe your blade when you pass the roots, as a courtesy to an old friend." } },
      choices = {
        { text = "I'll sheathe it as I pass. A courtesy costs nothing.", next = "BACK", reply = "Courtesy is never wasted on an old tree, warrior, and Aldrassil remembers more than you would guess. You have my gratitude, and perhaps its as well.", fx = { align = { order = 1 } } },
        { text = "A tree can't hear steel. I'll train where I like.", next = "BACK", reply = "Perhaps it cannot, but it remembers the war all the same. Train somewhere else, please.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else, then.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Learn that the nightsabers and thistle boars of the glade are neighbors rather than targets, until the balance tips and the Conservator asks for them to be thinned. Take what he asks and no more, and the glade will keep feeding you all your life." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Learn that the beasts of the glade are neighbours rather than targets, until the Conservator asks for them to be thinned. Your {pet} has the look of something that grew up beneath good roots, so bring it past Aldrassil now and then." },
      },
      choices = {
        { text = "Only what the Conservator asks, and no more.", next = "BACK", reply = "The Conservator will be glad of you, and so will I. The balance is a delicate thing.", fx = { align = { order = 1 } } },
        { text = "The forest has plenty. I'll take what I need.", next = "BACK", reply = "There is plenty, for now, but plenty does not last. The boars stripped the eastern slope bare last spring, and it has not grown back.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    rogue_m = {
      lines = {
        { id = "rm_default", text = "You can indeed; you're quiet enough to hear it, unlike the young warriors who crash about the roots. The tree doesn't care what you do in the dark, only whether you listen to it in the daylight." },
      },
      choices = {
        { text = "I listen. That's half my trade.", next = "BACK", fx = { affinity = 1 } },
        { text = "What does it say?", next = "hum" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "I don't know, and I'd not like to test it, because Aldrassil is old and very patient, and patience can run out. The Highborne's magic is why our people fell, so I'll ask you to be gentle here, as you would be in a temple." },
      },
      choices = {
        { text = "I'll keep my spells quiet beneath its roots.", next = "BACK", reply = "Patience is easier to keep when it is not tested, and you have spared it a test today. Aldrassil and I are both grateful, mage.", fx = { align = { order = 1 } } },
        { text = "A tree can't mind magic, Melithar.", next = "BACK", reply = "Perhaps it cannot, but I would rather not find out. The High Priestess would not like it either.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, then.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I believe it can, the way it felt the fel moss creeping up from Fel Rock before any of us saw it, and it hasn't been easy since. Keep that creature back, and the tree and I will both thank you." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I believe it can, the way it felt the fel moss creeping up from Fel Rock before any of us saw it. It feels your demon now, standing there among its roots, and the leaves have stopped moving, so send it back and the tree and I will both thank you." },
      },
      choices = {
        { text = "I'll keep it well back from the roots.", next = "BACK", reply = "It still remembers the fel moss creeping up from Fel Rock, and it will rest easier with that thing well back. So will I, to be honest.", fx = { align = { light = 1 } } },
        { text = "Your tree will have to bear it.", next = "BACK", reply = "It will, I suppose, but it will not like it. Neither will I.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_balance", when = { questDone = TODO_QUEST("The Balance of Nature") }, text = "Ilthalaine says you thinned the nightsabers and boars as he asked, and the glade breathes easier for it. Some would call that killing, but a druid calls it tending, and I'll not argue with a druid." },
        { id = "h_dd_iverron", tags = { "news" }, when = { questDone = TODO_QUEST("Iverron's Antidote") }, text = "Iverron came out to the glade this morning, pale but walking, and he told everyone who would listen that you brought the cure. I am glad the antidote worked, {class}." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest at Aldrassil's roots! I've often wondered whether a prayer does a tree any good, and now I can ask someone who would know." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "I've only read of your order, paladin, and I confess I imagined you taller, though perhaps that's the armor making me expect it." },
        { id = "h_default", key = true,
          text = "I am Melithar Staghelm. I tend Aldrassil's roots and the young ones who come to it, and both need the kind of patience only long centuries teach." },
        { id = "h_woodland", tags = { "news" }, when = { questActive = TODO_QUEST("The Woodland Protector") },
          text = "Tarindrella the dryad has come back to Shadowglen, after years unseen. A Sentinel spotted her southwest of Aldrassil. Find out why she's come." },
        { id = "h_hum", when = { metBefore = true }, text = "Aldrassil hums when the wind is right, so put your ear to the bark one day and listen. Tenaron, up at the crown, finds it undignified, but Tenaron is wrong." },
        { id = "h_moss", when = { questDone = TODO_QUEST("The Woodland Protector") },
          text = "So there was fel moss on the grells, and Tarindrella was right to come. If it's in them, I fear it's in the Gnarlpine too." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Lower your voice near the roots, warrior, please, because Aldrassil has heard enough clashing steel for one age." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "The young ones of Aldrassil learn the bow and the beast together, and I'm glad to see a hunter who has stuck with it." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "A mage, beneath Aldrassil! Forgive me for staring, but I've never seen one this close to the old tree, and I can't help wondering whether it hums for you as it hums for us." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "The Gnarlpine went mad from the same rot you carry, and I won't let it near Aldrassil. Speak from where you are." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You've come and gone without the roots shuddering, mostly. Say what you need, and I'll try not to stare." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "The roots of Aldrassil shivered when you came up the ramp. Keep whatever follows you away from them, because the old tree has felt enough of the fel already." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Speak softly near the roots, shaman, for I believe Aldrassil hears every word, as the old forests of Ashenvale did. Do your spirits hear it too?" },
      },
      again = {
        { id = "h_again", text = "Aldrassil's in no hurry, and neither am I." },
        { id = "h_again2", text = "Something else? The roots can wait a moment." },
      },
      choices = {
        { text = "What's it like, tending Aldrassil?", next = "tending" },
        { text = "You share a name with the Arch Druid, I think.", next = "kin" },
        { text = "Who is Tarindrella?", next = "dryad", when = { any = { { questActive = TODO_QUEST("The Woodland Protector") }, { questDone = TODO_QUEST("The Woodland Protector") } } } },
        { text = "Teach me what you know.", next = "druid_m", when = { class = "DRUID" } },
        { text = "Even a rogue can feel Aldrassil hum.", next = "rogue_m", when = { class = "ROGUE" } },
        { text = "Could a prayer do Aldrassil any good, Melithar?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "What did you read about the Silver Hand, Melithar?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Does Aldrassil mind the arcane, Melithar?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Can Aldrassil really feel what walks with me, Melithar?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Does Aldrassil actually hear us, Melithar?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Does Aldrassil remember Nordrassil, do you think?", next = "ne_remember", when = { race = "NightElf" } },
        { text = "I'll leave you to the roots.", next = "END", fx = { affinity = 1 } },
        { text = "Does Aldrassil mind warriors training beneath it?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "What should a young hunter of Shadowglen learn first?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
      },
    },
    kin = {
      lines = { { id = "k_default", text = "Everyone points that out. My work is here, at the roots, and whatever name I carry, the tree doesn't care, and neither should you." } },
      choices = {
        { text = "Then I'll stop asking.", next = "BACK" },
        { text = "Would you tell me if you were his kin?", next = "kin2", fx = { trait = { witty = 1 } } },
      },
    },
    kin2 = {
      lines = { { id = "k2_default", text = "Probably not, for a name is heavy enough without anyone else's hung on it." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    tending = {
      lines = {
        { id = "t_slow", text = "Slowly. A tree this old hurries for no one, and I've learned to measure my days in new leaves and my years in rings I'll never see." },
      },
      choices = {
        { text = "A patient life.", next = "BACK", fx = { affinity = 1, trait = { patient = 1 } } },
        { text = "Does the tree tell you things?", next = "hum" },
      },
    },
    hum = {
      lines = { { id = "hu_default", text = "Not in words. It creaks when it's thirsty and goes quiet before storms. I've learned to hear the difference." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    dryad = {
      lines = { { id = "d_default", text = "A dryad, a protector of the woods. She hasn't been felt in Kalimdor's forests for years, and she doesn't wander without reason." } },
      choices = {
        { text = "What reason, this time?", next = "dryad2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    dryad2 = {
      lines = { { id = "d2_default", text = "Fel moss, I fear. The grells have been eating it, and the Gnarlpine furbolgs have left their homes in the hills. Athridas in Dolanaar watches them closest." } },
      choices = { { text = "I'll look into it.", next = "BACK", fx = { affinity = 1, trait = { curious = 1 } } } },
    },
    druid_m = {
      lines = { { id = "dm_default", text = "Mardant upstairs does the training, not I. But I will tell you something he won't: the bear is easy to learn, and patience is not." } },
      choices = { { text = "I'll work on patience.", next = "BACK", fx = { affinity = 1, trait = { patient = 1 } } } },
    },
    ne_remember = {
      lines = {
        { id = "nrm_default", text = "It remembers something, I'm sure, because it hums the same way the old druids say Nordrassil hummed before the Legion came. It grows from Teldrassil, and Teldrassil was grown in Nordrassil's image, so perhaps every tree in this glade is a little homesick." },
      },
      choices = {
        { text = "Homesick for a mountain it never saw.", next = "ne_remember2" },
        { text = "Let's speak of something else, Melithar.", next = "BACK" },
      },
    },
    ne_remember2 = {
      lines = {
        { id = "nrm2_default", text = "We are all homesick for places we never saw, if we were born after the Sundering. I put my hands on these roots every morning and try to give it something to remember besides the mountain, and some mornings I think it listens." },
      },
      choices = { { text = "I think it does. Something else.", next = "BACK", fx = { affinity = 1, learn = { "nordrassil" } } } },
    },
  },

  topics = {
    knows = {
      { id = "tp_knows", text = "Aldrassil's roots run deep, and so does what I've learned tending them. Ask, and be patient with my answers." },
    },
    background = { { id = "tp_bg", text = "I tend Aldrassil's roots. I'm better at roots than at stories." } },
    advice = { { id = "tp_ad", text = "Stay on the paths until you know which roots trip." } },
    fel_moss = { { id = "tp_moss", text = "It's in the grells, and Tarindrella the dryad thinks it's in the furbolgs too. I hope she's wrong." } },
    cenarion_circle = { { id = "tp_circle", text = "Every druid in Shadowglen hopes the Circle will notice them one day. Few say so aloud." } },
    nordrassil = { { id = "tp_nordrassil", text = "Aldrassil's roots are deep, but Nordrassil's go down past where anything ought to grow. I've only seen them in drawings, and the drawings frightened me." } },
    emerald_dream = { { id = "tp_emerald_dream", text = "When I sleep beside Aldrassil's roots, I dream green. I suppose that means something, though nobody in Shadowglen has told me what." } },
    green_dragons = { { id = "tp_green_dragons", text = "The dragons of the Dream care for the great trees, the old druids say. I've never seen one, and I've spent a long time looking up." } },
    _none = { { id = "tp_none", text = "I couldn't say, but Tenaron might, at the top of Aldrassil." } },
  },
}

P:NPC {
  key = "tenaron", id = TODO_NPC("Tenaron Stormgrip"), name = "Tenaron Stormgrip",
  bible = "bibles/teldrassil.md", role = "noble", tier = "major",
  communities = { "shadowglen" }, temper = { "warm" }, values = { "wise", "kind" },
  notices = { "greenness", "race", "lock_shadow", "lock_shards" },
  impression = {
    first = "He hopes each young elf will one day climb back up.",
    third = "{name} climbed to the crown of Aldrassil and met Tenaron Stormgrip, who watches over Shadowglen and blesses all who leave it.",
  },

  greetings = {
    { id = "g_aldrassil", text = "Welcome to the top of Aldrassil. From here you can see most of Shadowglen, and it looks small from up here, though it isn't." },
    { id = "g_back", when = { metBefore = true }, text = "You've made the climb again. I always have time for those who climb." },
    { id = "g_away", when = { away = 14 }, text = "More than once in {away} I watched the path for you. Come, the view from Aldrassil hasn't changed, though you may have." },
    { id = "g_away_long", when = { away = { min = 30, levels = 5 } }, text = "It has been {away} since you walked down this tree, and you've climbed back up as something more than you were. This is what I hope for, every time one of you leaves." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown much since you first made this climb, young one. Shadowglen looks smaller from up here, and so, I suspect, does the world to you now." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "Someone in the glade has spoken warmly of you, and those words climb all the way up Aldrassil. I'm glad to hear them." },
  },

  notice = {
    { id = "n_ready", cat = "greenness", when = { minLevel = 5, maxLevel = 9 },
      text = "You've grown since you came to the glade, and it shows in how you stand. Soon you'll walk down to Dolanaar for good." },
    { id = "n_kaldorei", cat = "race", when = { race = "NightElf" },
      text = "Child of the kaldorei, the forest remembers us even when we forget it, so remember it in turn." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "I last felt this chill in the air at Zin-Azshari, when the Highborne sang in the palace and every candle in the lower city bent toward the towers. You carry the same cold, and I will not pretend I have forgotten where it led." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 15 } },
      text = "Fifteen souls or more lie cold in your pack, by the way the air sours around it. The Highborne kept souls in jars and called it scholarship, and Azshara fed them to the Legion all the same." },
  },

  start = "hello",
  nodes = {
    op_ask = {
      big = true,
      lines = {
        { id = "op_ask_default", text = "The High Priestess leads, and the Archdruid would like to, and the rest of us look from one to the other like children at supper. You will stand before both of them before long, so tell me whom you would follow." },
      },
      choices = {
        { text = "Tyrande. She led at Hyjal and she held the line.", next = "op_r1", fx = { affinity = 1, align = { order = 1 }, opinion = { tyrande = "admire" } } },
        { text = "Fandral. He grew this tree, and he thinks ahead.", next = "op_r2", fx = { align = { order = -1 }, opinion = { fandral = "admire" } } },
        { text = "Neither of them. I'll follow my own sense.", next = "op_r3", fx = { trait = { brave = 1 }, opinion = { tyrande = "doubt", fandral = "doubt" } } },
        { text = "Malfurion. I'll wait for him to wake.", next = "op_r4", fx = { affinity = 1, trait = { patient = 1 }, opinion = { malfurion = "faith" } }, when = { race = "NightElf" } },
        { text = "I haven't met either of them yet.", next = "BACK" },
      },
    },
    op_r1 = {
      lines = { { id = "op_r1_default", text = "So would I, and so I did, at Hyjal. Her arrows did more there than any speech I heard." } },
      choices = { { text = "I'll think on it.", next = "BACK" } },
    },
    op_r2 = {
      lines = { { id = "op_r2_default", text = "He thinks ahead, I'll give him that, and he thinks loudly. Mind that he doesn't think ahead of you." } },
      choices = { { text = "I'll think on it.", next = "BACK" } },
    },
    op_r3 = {
      lines = { { id = "op_r3_default", text = "A young one's answer, and not a bad one, though in Darnassus you'll find that choosing nobody is a choice as well." } },
      choices = { { text = "I'll think on it.", next = "BACK" } },
    },
    op_r4 = {
      lines = { { id = "op_r4_default", text = "A long wait, and a kind one. I hope he wakes to find that we kept his house in order." } },
      choices = { { text = "I'll think on it.", next = "BACK" } },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I hope for every one of them, though not all return. Perhaps a shaman's spirits could watch over the ones who don't." } },
      choices = {
        { text = "I hope they all return, Tenaron. That is a good hope.", next = "BACK", reply = "I hold to it every night. Thank you for sharing it.", fx = { align = { light = 1 } } },
        { text = "Not all can return. Accept it.", next = "BACK", reply = "Yes, and I have accepted it more times than I can count. But I still hope.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Brighter, and kinder, as though Elune leaned a little closer to the young ones beneath her. Whatever you pray to, {class}, I think you'll find it easier up here, where the wind carries the words away gently." } },
      choices = {
        { text = "Then I'll say a prayer here before I go down.", next = "BACK", reply = "Elune will hear it, {class}, wherever you go. The young ones will be glad of it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The moon's the same from anywhere, and height won't help a prayer.", next = "BACK", reply = "Perhaps it does not, but the young ones believe it does, and that is enough for me. Pray anyway.", fx = { align = { light = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Nothing they would ask for, because they are proud, as all young kaldorei are. Show them what it is to fight beside someone for no reward but the fighting, though, and they'll carry it longer than any lesson of mine." } },
      choices = {
        { text = "Then I'll set them an example worth following.", next = "BACK", reply = "They will watch you more closely than you think, paladin, for pride learns best by example. Show them what a steady heart looks like.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "They aren't my people, so I'll mind my own road.", next = "BACK", reply = "True. They will remember you either way. I would rather they remembered someone kind.", fx = { align = { honor = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    xmage = {
      lines = {
        { id = "xma_default", text = "Then study it from the ground, stranger, and with your eyes and not your spells. The last of my people who studied great power too closely brought the Legion to Hyjal, and the ash of it settled before your kingdom had a name." },
        { id = "xma_gnome", when = { race = "Gnome" }, text = "Then study it from the ground, and with your eyes and not your spells. Your people lost their city to their own cleverness, I'm told, and mine lost a world to theirs, so we may understand each other better than either of us expects." },
      },
      choices = {
        { text = "I'll respect your tree and your history.", next = "BACK", reply = "Some of us are still slow to trust your kind, stranger, and I am one of them. You have made it a little easier today.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Not every mage is a Highborne.", next = "BACK", reply = "Every Highborne began as a mage. Forgive me if I am slow to believe the difference.", fx = { align = { order = -1 } } },
        { text = "What can you see from up here?", next = "view" },
      },
    },
    xlock = {
      lines = {
        { id = "xwl_default", text = "Once, and longer and harder than your people can imagine, at the foot of Hyjal and in the ruins of our own cities. I can smell the same burning on you that I smelt on them, and you'll find no welcome here while it clings to you." },
        { id = "xwl_demon", when = { pet = { type = "Demon" } }, text = "Once, and longer and harder than your people can imagine, at the foot of Hyjal and in the ruins of our own cities. And you bring one of them here, to stand before me in Shadowglen and look at me with the same eyes I saw then, so there is no welcome for you while it lingers." },
      },
      choices = {
        { text = "Then I'll turn it against the Legion, never for it.", next = "BACK", reply = "The Legion will learn to fear you, and I will be glad of it. Never forget which side you stand on.", fx = { align = { light = 1 } } },
        { text = "Your war is over. Mine is only beginning.", next = "BACK", reply = "Mine will never be over, not while I remember Hyjal. I hope yours ends better than it began.", fx = { align = { light = -1 } } },
        { text = "What happened at Hyjal?", next = "hyjal" },
      },
    },
    warrior_tn = {
      lines = {
        { id = "wtn_default", text = "Start with the grells and the mangy wolves at the glade's edge, and don't be ashamed of them, because every Sentinel in Ashenvale started there. When you can walk to Dolanaar without stopping to bind a wound, go and see Elanaria on the Warrior's Terrace." },
        { id = "wtn_watch", when = { origin = "nightelf_auberdine_watch" },
          text = "Start with the grells and wolves at the glade's edge, soldier's stance or not, and I'd guess Auberdine taught you that stance. The glade will feel small after a coast watch, but its lessons are older than any watch." },
      },
      choices = {
        { text = "I'll go straight for the strongest thing, then find Elanaria.", next = "warrior_tn2", fx = { align = { order = -1 }, trait = { brave = 1 } }, reply = "Go for the strongest, then, and I'll keep a bandage ready for when you limp back up the path." },
        { text = "I'll take it in order, as you say, then find Elanaria.", next = "warrior_tn2", fx = { align = { order = 1 } }, reply = "Good, that is the patient road, and it is the one that tends to reach Darnassus." },
        { text = "Who is Elanaria?", next = "warrior_tn2" },
      },
    },
    warrior_tn2 = {
      lines = {
        { id = "wtn2_default", text = "Elanaria trains warriors on the terrace in Darnassus, and she's a proud one who'll test you before she teaches you, which is the right way round. From up here I've watched a great many young warriors run down that path, and the ones who came back were never the fastest." },
      },
      choices = { { text = "Let me take this another way, Tenaron.", next = "BACK" } },
    },
    hunter_tn = {
      lines = {
        { id = "htn_default", text = "Whatever the forest has too much of this year, and Conservator Ilthalaine will tell you what that is. A hunter who takes what the glade can spare is welcome here, and one who takes more won't be for long." },
        { id = "htn_saber", when = { origin = "nightelf_nightsaber_rider" },
          text = "Whatever the glade has too much of, as Ilthalaine will tell you, and I've seen the sabers in the paddock let you close, which is a good start. When you're grown into that bow, Jocaste in the Enclave will teach you to keep a companion of your own." },
      },
      choices = {
        { text = "I'll take only what's needed.", next = "BACK", reply = "That is all the Conservator asks. Start near the moonwell, where the young sabers have grown too bold.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "The strong eat. That's the forest's way too.", next = "BACK", reply = "Until the forest runs out. Take less, and the strong will eat for longer.", fx = { align = { order = -1 } } },
      },
    },
    rogue_tn = {
      lines = {
        { id = "rtn_default", text = "So I noticed, since you were halfway up the stair before I heard you. We need quiet feet as much as loud swords, more so where the satyrs hide, but quiet feet need a good heart behind them, so keep yours." },
        { id = "rtn_watch", when = { origin = "nightelf_watcher_trained" },
          text = "Someone has trained you who doesn't usually train children, I think, and I won't ask who. Just remember the glade raised you before they did." },
      },
      choices = {
        { text = "I'll use the shadows to protect the glade.", next = "BACK", reply = "Quiet feet are a gift, rogue, and the glade will be safer for yours. You will be welcome in Shadowglen.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "A heart is a weakness in my line of work.", next = "BACK", reply = "Then I pity you, for you will never have anything worth protecting. A heart is what makes the shadows worth walking in.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Gladly, for yours is the road Malfurion walked before you, and he sleeps in the Dream now while the rest of us keep his ways. Walk it gently, and may the wild know you as its own." } },
      choices = {
        { text = "I'll walk gently, and keep the ways Malfurion taught.", next = "BACK", reply = "Then Malfurion would be proud of you, and so am I. Walk gently, druid.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll find my own way, even if it isn't Malfurion's.", next = "BACK", reply = "That is your right, and Malfurion would not begrudge it. Only remember the road he walked.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "All the way up at Aldrassil's crown, priest! From here the moon seems close enough to touch, and I've always thought your kind ought to see it so." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin, in Shadowglen of all places! Mind your step on the ramp, because Aldrassil's bark has seen fewer iron boots than you have." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A young druid, setting out from Shadowglen. Aldrassil has watched many of the Circle's children go down that path, and each carried a little of its strength away with them." },
        { id = "h_default", key = true,
          text = "I am Tenaron Stormgrip, and I watch over Shadowglen from Aldrassil's crown. Every young kaldorei who leaves the glade passes beneath me on the way, and I remember each of them." },
        { id = "h_summons", tags = { "news" }, when = { questActive = TODO_QUEST("Tenaron's Summons") },
          text = "You came when I called, and that is good. There is a task that will take you beyond the glade, and you are ready for it." },
        { id = "h_crown", when = { questActive = TODO_QUEST("Crown of the Earth") },
          text = "Take this vial to the moonwell and fill it. Then carry it down to Dolanaar. Corithras will know what to do with it." },
        { id = "h_count", when = { metBefore = true }, text = "Every morning I watch the young ones walk the path down to Dolanaar. Most come back one day, taller and quieter, and that's the part I like." },
        { id = "h_returned", when = { minLevel = 20 },
          text = "You came back up the tree. Most don't, once the world below has them. Sit, and tell me what you've seen down there." },
        { id = "h_visitor", when = { ["not"] = { race = "NightElf" } },
          text = "A visitor, all the way up to Aldrassil's crown! You are either very curious or very lost, and both are welcome here." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Come to the crown of Aldrassil, shaman! I have watched every young one walk down to Dolanaar for longer than your mountains have had names, and your path is unusual, but welcome." },
      },
      again = {
        { id = "h_again", text = "The view will keep. What would you ask?" },
        { id = "h_again2", text = "I've been up here a long while; I can listen a while longer." },
      },
      choices = {
        { text = "What was it like, to lose your immortality?", next = "tn_mortal" },
        { text = "Who leads your people, now that Malfurion sleeps?", next = "op_ask" },
        { text = "What lies beyond the glade?", next = "beyond" },
        { text = "Filling a phial seems a small errand for a first lesson.", next = "crown", when = { any = { { questActive = TODO_QUEST("Crown of the Earth") }, { questDone = TODO_QUEST("Crown of the Earth") } } } },
        { text = "What happened at Hyjal?", next = "hyjal" },
        { text = "You must see the whole glade from up here.", next = "view" },
        { text = "I've been down in the world. It's hard.", next = "world_t", when = { minLevel = 20 } },
        { text = "I'm not kaldorei. Am I welcome here?", next = "welcome", when = { ["not"] = { race = "NightElf" } } },
        { text = "Corithras told me the rest of the story.", next = "story", when = { questDone = TODO_QUEST("Crown of the Earth") } },
        { text = "I was raised to the blade. Where do I start?", next = "warrior_tn", when = { class = "WARRIOR" } },
        { text = "My bow is strung. What should I hunt first?", next = "hunter_tn", when = { class = "HUNTER" } },
        { text = "I learned to move quietly before I could fight.", next = "rogue_tn", when = { class = "ROGUE" } },
        { text = "I came a long way to study your great tree.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "I'd heard the kaldorei fought the Legion once.", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Does the moon look different from Aldrassil's crown?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "What does a paladin owe the young elves of Shadowglen?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Will you bless a druid's road, Tenaron?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Do you hope every young one returns, Tenaron?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Tell me what our people were, before the Sundering.", next = "ne_were", when = { race = "NightElf", maxLevel = 15 } },
        { text = "I'll go when I'm ready.", next = "END" },
      },
    },
    tn_mortal = {
      lines = {
        { id = "tnm_default", narr = "The old elf is quiet for a long moment, watching the leaves of Aldrassil turn in the wind.", text = "Strange, more than terrible. For ten thousand years I never counted my days. When Nordrassil gave its strength to stop Archimonde, the World Tree's blessing went with it. One morning I found a grey hair, and I laughed, and then I wept." },
      },
      choices = {
        { text = "Do you regret the sacrifice?", next = "tn_mo_regret" },
        { text = "How have your people changed?", next = "tn_mo_changed" },
        { text = "A short life lived fully is worth more than forever.", next = "tn_mo_short", fx = { align = { light = 1 } } },
        { text = "Your people should find a way to win it back.", next = "tn_mo_back", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    tn_mo_regret = {
      lines = {
        { id = "tnmr_default", text = "Never. The Legion would have taken the world. A few centuries of life in exchange for the whole of Azeroth is a bargain any of us would make again. But the young ones who never knew the old way do not always understand what was given." },
      },
      choices = {
        { text = "Then tell them.", next = "BACK", reply = "Why else would I sit on this branch and talk to everyone who climbs it.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    tn_mo_changed = {
      lines = {
        { id = "tnmc_default", text = "We are in a hurry, now, which we never were. Young sentinels rush to Ashenvale, young druids rush to the Dream. Everyone wants to do a thousand years of work before the grey comes. I counsel patience, and they look at me as though I were a tree." },
      },
      choices = {
        { text = "Patience is easier for the old.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    tn_mo_short = {
      lines = {
        { id = "tnms_default", narr = "He smiles warmly.", text = "Perhaps that is the gift in your short years, learning from humans and dwarves how to treasure a single season. I am still learning. It is a slow lesson for an old elf." },
      },
      choices = {
        { text = "You'll get there.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    tn_mo_back = {
      lines = {
        { id = "tnmb_default", text = "Some would agree with you. The Archdruid planted Teldrassil in part for that very hope. But I have seen what happens when our people grasp too hard at power. The Well of Eternity was a reaching too far, and the world broke for it." },
      },
      choices = {
        { text = "I hadn't thought of it that way.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    beyond = {
      big = true,
      lines = {
        { id = "bd_default", text = "First Dolanaar, then Darnassus, and then the whole world below the tree. Some of it is beautiful and some of it is sick, and you will learn to tell which. Go with my blessing." },
      },
      choices = {
        { text = "Thank you.", next = "BACK", reply = "You are welcome, and may Elune walk with you down the tree. Come back and tell us what you find.", fx = { affinity = 2, align = { light = 1 }, standing = { shadowglen = 1 } } },
        { text = "I'll go, but I'll make my own way, blessing or not.", next = "BACK", reply = "Go with it anyway, whether you want it or not. Elune does not ask permission.", fx = { align = { order = -1 } } },
        { text = "You make it sound as if parts of the tree are sick.", next = "sick" },
      },
    },
    sick = {
      lines = { { id = "si_default", text = "Starbreeze Village, where the Gnarlpine turned, and the moonwells too, if Corithras is right. Even the tree itself grows faster than any tree should." } },
      choices = {
        { text = "Then someone should look into it.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    crown = {
      lines = { { id = "c_default", text = "The druids in Darnassus use the moonwells' water, and the wells must be watched. The phial is a lesson as much as an errand. Corithras will teach you the rest." } },
      choices = {
        { text = "What lesson?", next = "crown2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    crown2 = {
      lines = { { id = "c2_default", text = "Our history since Hyjal. Nordrassil spent its power to destroy Archimonde, and our immortality went with it. The young ought to know what that cost." } },
      choices = { { text = "I'll listen to Corithras.", next = "BACK", fx = { affinity = 1 } } },
    },
    hyjal = {
      lines = { { id = "hy_default", text = "We fought the Legion beside orcs and humans, and the World Tree gave everything it had to end Archimonde. We won, and we have been paying for it ever since." } },
      choices = {
        { text = "I don't understand what you've been paying.", next = "hyjal2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hyjal2 = {
      lines = { { id = "hy2_default", text = "We grow old now, and we sicken, and some of my people cannot bear it. I find I don't mind the years, so long as I spend them up here." } },
      choices = {
        { text = "That's a good way to spend them.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "I'd mind. I'd mind a great deal.", next = "BACK", fx = { trait = { stern = 1 } } },
      },
    },
    view = {
      lines = { { id = "v_default", text = "Every path in Shadowglen, from the spider cave in the north to the road south to Dolanaar, and every young elf who walks them. I watch each one until the trees hide them." } },
      choices = {
        { text = "Not all of them come back, I'd guess.", next = "view2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    view2 = {
      lines = { { id = "v2_default", text = "Most of them do, one day, and taller than they left. A few never return, and I remember those names and say them up here, where the wind carries them." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK", fx = { affinity = 1 } },
        { text = "You blame yourself for the ones who don't come back.", tag = "Persuade", next = "view_names",
          check = { pass = { any = { { disposition = { min = 65 } }, { trait = "kind" }, { questDone = TODO_QUEST("Crown of the Earth") } } } },
          fail = { next = "view_wind", fx = { affinity = -1 } } },
      },
    },
    world_t = {
      lines = { { id = "wt_default", text = "It is. Sit with me a moment, and tell me what the worst of it is, down there." } },
      choices = {
        { text = "The Horde, cutting Ashenvale.", next = "BACK", fx = { affinity = 1, trait = { stern = 1 } } },
        { text = "The corruption. I see it everywhere I look.", next = "BACK", fx = { affinity = 1, trait = { cautious = 1 } } },
        { text = "Honestly? Being far from home.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
      },
    },
    welcome = {
      lines = { { id = "we_default", text = "You climbed Aldrassil, and that is welcome enough. The glade asks only that you walk gently and leave it as you found it." } },
      choices = { { text = "I will. Thank you.", next = "BACK", fx = { affinity = 1, standing = { shadowglen = 1 } } } },
    },
    story = {
      lines = { { id = "so_default", text = "So you know about the dragons' refusal, and the furbolgs. It is better that you hear it from us than learn it from the sickness itself." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { affinity = 1 } } },
    },
    view_names = {
      lines = {
        { id = "vn_default", text = "Not blame, exactly, but I send each of them down with a blessing, and since Hyjal we are not what we were. A young elf who falls in the forest now does not get up again, and I am still learning to say goodbye as if it might be the last time." },
        { id = "vn_kin", when = { race = "NightElf" },
          text = "You were one of them not long ago, so I'll tell you plainly. Since Hyjal a fall in the forest can be the last one, and every time I bless one of you on your way down, I wonder whether I said enough." },
      },
      choices = {
        { text = "Your blessings are enough, Tenaron. They remember them.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    view_wind = {
      lines = {
        { id = "vw_default", text = "The wind carries their names, and I let it. That is all there is to say about it on a morning as fine as this one." },
        { id = "vw_world", when = { minLevel = 20 },
          text = "You've been down in the world long enough to know there are things a person keeps to himself. Let an old watchman keep this one." },
      },
      choices = {
        { text = "Of course.", next = "BACK" },
      },
    },
    ne_were = {
      lines = {
        { id = "nwr_default", text = "Proud, brilliant and deathless, and dangerously fond of magic. We built cities of marble on the shores of the Well of Eternity, and a queen named Azshara drew something terrible through it, and the world broke under our feet. Everything you see here is what came after." },
      },
      choices = {
        { text = "Do the young ones never hear this?", next = "ne_were2" },
        { text = "Let me take this another way, Tenaron.", next = "BACK" },
      },
    },
    ne_were2 = {
      lines = {
        { id = "nwr2_default", text = "We tell it, but gently, because the young ones were not there and the old ones were, and the old ones still wake some nights to the sound of the sea. Ask the High Priestess in Darnassus when you are older; she remembers it better than any of us." },
      },
      choices = { { text = "I'll ask her one day.", next = "BACK", fx = { learn = { "highborne" } } } },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "That is a generous thing to say to an old druid at the top of a tree. I thank you, and I think Shadowglen has taught you well." },
        { id = "s2", text = "You warm me more than the climb did, friend. It is good to know that those I send down the tree think kindly of what they found at the top." },
      },
      fail = {
        { id = "f1", text = "You are kind, but I have watched a great many young ones climb this tree with fair words ready. I listen more closely to what they do once they walk back down." },
        { id = "f2", text = "Praise slides off me like rain off a leaf, I'm afraid. Tell me instead what you have seen in the glen, for that I can use." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! It has been an age since anyone climbed all this way only to tease me. You have spirit, and Shadowglen is too quiet for want of it." },
        { id = "s2", text = "You are impertinent, and I find I rather enjoy it. The young should prod at the old, or else we take root where we stand." },
      },
      fail = {
        { id = "f1", text = "I have time for those who climb, but I had hoped you climbed for a better reason than that. Unkind words carry a long way from the top of Aldrassil." },
        { id = "f2", text = "That did not sting as you meant it to, though it saddens me a little. I had thought better of you when you came up the ramp." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "Peace, peace. I am a keeper of saplings and not a warrior, and I'll not stand against you over this, now that you've shown me how much it matters to you." },
        { id = "s2", text = "There is a fierceness in you I did not see at first, and it gives me pause. Very well, I will not argue it, though I ask you to carry that temper carefully." },
      },
      fail = {
        { id = "f1", text = "I watched the Legion burn its way up Hyjal, so there is little left that can make me tremble. Sit down and breathe, and tell me what truly troubles you." },
        { id = "f2", text = "You would threaten me here, in the heart of Shadowglen? I am not angry, but I am disappointed, and the Sentinels below would be a good deal less patient than I am." },
      },
    },
  },
  blurts = {
    { id = "bl1", text = "The Gnarlpine were a gentle people once, but something on Teldrassil has driven them mad, and the fel moss is part of it. Whatever spreads it festers in the dark of Fel Rock, and I fear what grows there." },
    { id = "bl2", text = "Teldrassil was planted without the Dreamer's blessing, and the Arch Druid will not speak of it. I pray each morning that the tree will forgive us our haste." },
  },
  confides = {
    { id = "cnf_1", text = "The satyr Lord Melenas hides in the deepest hollow of Fel Rock, and the moss grows thickest there because he tends it himself." },
    { id = "cnf_2", text = "The nightsabers at the northern edge of the glade are only hungry and not mad, so you can pass them safely if you keep a steady pace and do not run." },
    { id = "cnf_3", text = "The Gnarlpine who still sing at dusk have not yet eaten the moss, and they will leave you alone if you leave them alone." },
  },
  topics = {
    grievance = {
      { id = "gv1", text = "I don't come to dislike anyone easily, young one, and it grieves me that I've come to it with you. You've given me little to hope on, and hope is what I keep up here." },
      { id = "gv_values", when = { grudge = "values" }, text = "You've walked through Shadowglen as though the glade were yours to take from and never to tend. Teldrassil is young, and it remembers who treats it carelessly." },
      { id = "gv_town", when = { grudge = "town" }, text = "The sentinels and the young druids speak of you, and nothing kind has climbed up this tree. I listen to them, as I would once have listened to you." },
      { id = "gv_wronged", when = { grudge = "wronged" }, text = "You spoke harshly to me, and I can bear that, but I watched you do it to others in the glade as well. That I find harder to forgive." },
    },
    amends = {
      { id = "am1", text = "Go back down into the glade and do some good there, without anyone asking you to. When the young ones speak your name gladly, I'll be glad to hear it." },
      { id = "am_values", when = { grudge = "values" }, text = "Learn to tend before you take, young one. Plant something, mend something, and watch it grow." },
    },
    spite = {
      { id = "sp1", text = "You came down this tree and forgot every lesson it gave you. I had hoped for more from you, and that hope is all I truly regret." },
      { id = "sp_values", when = { grudge = "values" }, text = "I think you would strip this whole forest bare and never once look back at the stumps. Our people nearly ended the world with that same hunger, long ago." },
    },
    _gated = {
      { id = "gt1", text = "That is a thing I share only with those I have come to know well. Climb to me a few more times, and we shall see." },
      { id = "gt2", text = "I would rather keep that to myself for now, friend. You and I have not yet shared enough for me to speak of it." },
    },
    knows = {
      { id = "tp_knows", text = "From the top of Aldrassil I see much of the glade, and the wind brings me the rest. Ask what you like, young one." },
      { id = "tp_knows_warm", when = { disposition = { min = 70 } },
        text = "You always climb back up to me, and I'm glad of it. Ask me anything; there's little I would keep from you." },
    },
    background = { { id = "tp_bg", text = "I watch over Shadowglen from up here. Someone should see the whole glade at once." } },
    advice = { { id = "tp_ad", text = "Stay on the road to Dolanaar. The forest has grown dangerous beasts of late." } },
    teldrassil = { { id = "tp_teldrassil", text = "Young, tall, and still growing. Too quickly, some say. I only see it from the top." } },
    nordrassil = { { id = "tp_nordrassil", text = "From up here I can see half of Teldrassil, and on a clear night I imagine I can see Hyjal. I can't, of course, but it helps to look." } },
    elune = { { id = "tp_elune", text = "The moon rises right over Shadowglen, and from the crown you can watch Elune climb the whole sky. I think I chose this post for that, more than the view." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "Travellers tell me the Darkmoon Faire is all lanterns and music. From up here I'd see it coming from leagues away, if it ever came." } },
    _none = { { id = "tp_none", text = "That is beyond what I can see from here, and I can see a long way." } },
    regard = {
      { id = "rg_1", text = "You climbed all the way up Aldrassil to see an old elf when you could have gone straight on to Dolanaar. I have watched a great many young ones leave Shadowglen, and few ever climb back." },
      { id = "rg_earned", when = { fondness = "earned" }, text = "You helped the glade when it needed hands, and you did it without being asked twice. I watched you from up here, and I was proud of you." },
      { id = "rg_town", when = { fondness = "town" }, text = "Everyone in Shadowglen speaks well of you, even Melithar, and Melithar speaks well of almost no one." },
      { id = "rg_light", when = { fondness = "alignment", alignment = { axis = "light", min = 30 } }, text = "There is a gentle light about you, {name}, like the moon coming up over the crown of the glade. I am glad to have it climbing my stairs." },
    },
    confide = {
      { id = "cf_1", text = "I took this post because I was afraid of the world below after Hyjal, and I told everyone it was for the view. The view turned out to be worth it, so perhaps it was not entirely a lie." },
      { id = "cf_2", text = "Conservator Ilthalaine counts every grell and every nightsaber in the glade, and he frets over each one that goes missing. He would never say so, but he has been worried for months." },
    },
    trust = {
      { id = "tr_1", text = "Trust Ilthalaine and Melithar and anyone else who tends the glade, young one. Shadowglen is small, and those who stay here stay because they love it." },
      { id = "tr_2", text = "Trust the Sentinels on the road to Dolanaar, and be wary of any stranger who comes up from the shore without the priestesses knowing their name." },
    },
    watchout = {
      { id = "wo_1", text = "Watch for the fel moss around Fel Rock, because the Gnarlpine eat it and it turns them savage. If you see a furbolg stagger, give it a wide berth." },
      { id = "wo_2", text = "Beware the spiders in the western woods, which have grown bold of late and nest close to the path. I have seen more than one novice carried home with a swollen leg." },
    },
    worries = {
      { id = "wy_1", text = "The Gnarlpine were my neighbours, and I used to trade songs with their elders at the edge of the glade. Now I watch them go mad from up here, and there is little an old elf in a tree can do about it." },
      { id = "wy_2", text = "I worry that Teldrassil does not want us here as much as we want to be here. Trees have their own minds, young one, and this one was never asked." },
    },
    hopes = {
      { id = "hp_1", text = "Some day the Gnarlpine may come back to themselves and walk up to the glade's edge to sing with me again. I have kept the old songs, in case they do." },
      { id = "hp_2", text = "I hope to watch the young ones of Shadowglen go out into the whole wide world and come back now and then to tell me of it. You are one of them, if you will allow me." },
    },
    favor = {
      { id = "fv_1", text = "If you go through Dolanaar, tell the innkeeper that old Tenaron is still up his tree and still well. He worries about me, and I would rather he did not." },
      { id = "fv_2", text = "Come up and tell me what you have seen out in the world whenever you are passing. My eyes are good from up here, but they do not reach past the edge of Teldrassil." },
    },
    friendship = {
      { id = "fr_1", text = "Remember you? Young one, I have since the day you first climbed these stairs out of breath and pretending you were not." },
      { id = "fr_earned", when = { fondness = { best = "earned" } }, text = "You have helped this glade and come back to tell me of it, and an old elf cannot ask more of a friend than that." },
    },
    never_told = {
      { id = "nt_1", text = "I was at Hyjal, {name}, and I ran when the demons broke our line on the western slopes. I came back and I fought, but I ran first, and I have never told a soul in Shadowglen." },
      { id = "nt_2", text = "My sister lies buried among Aldrassil's roots, and I watch from the top of the tree so that I do not have to pass her stone every morning. She would laugh at me for it, I think." },
    },
  },
}

P:NPC {
  key = "dirania", id = TODO_NPC("Dirania Silvershine"), name = "Dirania Silvershine",
  bible = "bibles/teldrassil.md", role = "questgiver", tier = "quest",
  communities = { "shadowglen" }, temper = { "wistful" }, values = { "kind", "loyal" },
  notices = { "pet", "lock_pact" },
  impression = {
    first = "Her mind was plainly on a friend who keeps finding trouble.",
    third = "{name} met Dirania Silvershine, a wistful soul of Shadowglen forever worrying over her friend Iverron.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You've come back, and the glade feels a little more like home with you in it. Iverron sends his thanks, as always." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "I've Iverron to worry about, so please be brief; I've no time for anyone else's troubles." },
    { id = "g_home", text = "All isn't well in the glade, I know, but coming back here always feels like coming home, the way the moonlight always finds its way back to the same leaves." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "What a fine companion! Be good to it, for friends are what get us through the dark parts of the forest." },
    { id = "n_lock_pact", cat = "lock_pact", when = { aura = { 6307, 7804, 7805, 11766, 11767 } },
      text = "You are flushed as if with fever, and I wonder if that is the imp's blood pact, because the herbs I keep for fevers have all turned toward you. Do not let Iverron see you so hot and pale, or he will think the venom is catching." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Iverron gets into trouble every time he goes near that cave, the fool, and I worry. Perhaps your spirits could watch over him." } },
      choices = {
        { text = "I'll help him, Dirania. He's lucky to have a friend like you.", next = "BACK", reply = "He will be glad of it, though he will not say so. He never does.", fx = { align = { honor = 1 } } },
        { text = "Let him learn his lesson.", next = "BACK", reply = "He has learned it a dozen times already, and he never remembers. Please help him anyway.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "I don't know, and that's what frightens me, because the venom from the Webwood works slowly and stubbornly. A prayer might ease him while the antidote is made, though, and I think he'd simply like the company." } },
      choices = {
        { text = "I'll go to him and pray beside him.", next = "BACK", reply = "He will be glad of the company, priest, for he hates lying there alone with the trees spinning. Every prayer helps while I finish the antidote.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Prayers won't help him, and only the antidote will.", next = "BACK", reply = "You are right, I know, and that is why I am working so hard on it. Please help me finish.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Iverron, first, though he'd never say it, and then any young elf foolish enough to wander toward Shadowthread Cave. The spiders have grown bold this season, and I'd sleep easier knowing someone in armor walked those paths." } },
      choices = {
        { text = "Then I'll walk those paths until they're safe.", next = "BACK", reply = "Iverron will be glad to hear it, and so will the young ones who have to walk those paths after dark. Go carefully, paladin.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Fools who wander into spider caves get what they find.", next = "BACK", reply = "But Iverron is my friend, and I would rather he lived. Please help him anyway.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Please don't charge in, because the spiders are thick in that cave and Iverron is already sick from their venom. Find him on the path near the cave and help him get his antidote, and if anything with eight legs comes for you on the way, then you can swing." } },
      choices = {
        { text = "I'll find him first and fight only if I must.", next = "BACK", reply = "Please do, and please be careful, because the spiders are worse than they look. Iverron would never forgive himself if you were bitten too.", fx = { align = { order = 1 } } },
        { text = "Better to clear the cave so it never happens again.", next = "BACK", reply = "Perhaps, but Iverron first, please. The cave can wait.", fx = { align = { order = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "More every day, and they've started taking the small animals from the edge of the glade, which they never used to do. I keep thinking one of them will take Iverron next, and he will insist on walking that way." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "More every day, and they've started taking the small animals from the edge of the glade. Keep your {pet} close if you go near the cave, because the webs are strong enough to hold a cat." },
      },
      choices = {
        { text = "I'll drive the spiders back from the glade.", next = "BACK", reply = "The small animals will thank you, hunter, and the glade has been so quiet lately that I would welcome their noise again. Drive them back to the cave.", fx = { align = { order = 1 } } },
        { text = "Spiders hunt like anything else. Leave them be.", next = "BACK", reply = "But they are hunting where they never used to. Something is wrong, and I would rather know what.", fx = { align = { order = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    rogue_d = {
      lines = {
        { id = "rd_default", text = "Do you? Then you'll know that spider venom is quick at first and slow afterwards, and that Iverron hasn't got much of the slow part left. Please don't tell me how you learned it; just help me make the antidote." },
      },
      choices = {
        { text = "I'll help. The how doesn't matter.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Perhaps one of the elders could, but you are as young as he is, and webwood venom is stubborn stuff. Help me with the antidote instead, and save your healing for whatever bites you next." } },
      choices = {
        { text = "The antidote, then, and I'll gather what it needs properly.", next = "BACK", reply = "Properly is exactly right, druid, for webwood venom punishes shortcuts. Iverron will thank you himself when he can stand.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll try my own healing on him anyway.", next = "BACK", reply = "Please, at least let me finish the antidote first. Webwood venom is stubborn stuff.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Not your kind, I'm afraid, because spider venom wants herbs and patience, not fire and frost. If you go into the Webwood, though, I'd be glad of a mage beside him, because the spiders there hate fire as much as anything." },
      },
      choices = {
        { text = "I'll go carefully and bring him back.", next = "BACK", reply = "Be careful in there, mage, because the webs catch more than spiders and the cave is darker than you expect. Bring him home to me.", fx = { align = { light = 1 } } },
        { text = "Then I'll burn the spiders out of their cave.", next = "BACK", reply = "Please do not, for the tree is young and the Webwood would burn for days. Bring Iverron back first.", fx = { align = { light = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I'd rather you went yourself, if you don't mind my saying, because Iverron would faint clean away if that thing came to fetch him. Bring back what he needs for the antidote, and I'll not ask what helped you do it." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I'd rather you went yourself, if you don't mind my saying, because Iverron would faint clean away if that thing came to fetch him. It's already been eyeing my herb basket, so take it with you and bring back what he needs for the antidote, and I'll not ask what helped you do it." },
      },
      choices = {
        { text = "I'll go myself. Iverron's had enough fright.", next = "BACK", reply = "Oh, he will be so glad of it. He has had a very bad week.", fx = { align = { honor = 1 } } },
        { text = "My companion will go. Iverron can faint.", next = "BACK", reply = "Iverron will faint, and then he will tell the whole of Shadowglen about it. Please go yourself.", fx = { align = { honor = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    dd_egg = {
      lines = {
        { id = "dde_default", text = "Pleased is a mild word for it. He means to study how the spiders have grown so many and so bold, and I hope he finds the answer before another child of Shadowglen goes wandering near that cave." },
      },
      choices = {
        { text = "Did the egg tell him anything?", next = "dd_egg2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    dd_egg2 = {
      lines = {
        { id = "dde2_default", text = "Only that the brood is healthy, which is no comfort at all. He thinks something in the den feeds them better than the glade alone could, and he will not say what he suspects until he is sure." },
      },
      choices = {
        { text = "I'll keep my eyes open near the den.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    voice_rehearse = {
      rotating = true,
      lines = {
        { id = "voice_rehearse_ask", narr = "Dirania draws a deep breath, then lets it out through her nose.",
          text = "My friend Iverron has a habit of wandering off near the spider cave. I've been practicing what I'll say when I see him. Could I try it on you?" },
      },
      choices = {
        { text = "Go on. I'll stand here and look thoroughly ashamed.", next = "BACK",
          reply = "How could you go off like that when you knew I'd wait for you? Oh, please stop making that face, you're awfully good at it.",
          fx = { affinity = 1, trait = { kind = 1 }, npcFlag = { set = { "dirania_rehearse", "dirania_rehearse_listen" } } } },
        { text = "I'd start with how glad you are to see him.", next = "BACK",
          reply = "I'm so glad you're safe, Iverron. Oh, I can say that part quite easily. I thought I'd be shouting by now.",
          fx = { affinity = 1, trait = { reserved = 1 }, npcFlag = { set = { "dirania_rehearse", "dirania_rehearse_sorry" } } } },
        { text = "Let him have it, Dirania. I'd want to know I'd hurt someone.", next = "BACK",
          reply = "Oh, he knows. He always knows the very instant he sees me, and then I have to be angry enough for both of us.",
          fx = { trait = { stern = 1 }, npcFlag = { set = { "dirania_rehearse", "dirania_rehearse_temper" } } } },
        { text = "At the temple we pause between verses. Try taking a breath before you start.", next = "BACK", when = { class = "PRIEST" },
          reply = "Will you breathe with me? I get halfway through what I want to tell him and run out of air.",
          fx = { affinity = 1, trait = { pious = 1 }, npcFlag = { set = { "dirania_rehearse", "dirania_rehearse_breath" } } } },
        { text = "[Back]", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "q_dirania_ready", priority = 25, when = { questReady = TODO_QUEST("A Friend in Need") },
          text = "You've seen Iverron? Please, tell me what happened to him." },
        { id = "voice_rehearse_listen", once = true, priority = 32, when = { npcFlagBefore = "dirania_rehearse_listen" },
          text = "I managed the whole speech this morning. I had to turn my back on the path so I wouldn't picture your face." },
        { id = "voice_rehearse_sorry", once = true, priority = 32, when = { npcFlagBefore = "dirania_rehearse_sorry" },
          text = "I've decided to ask him to sit down first. That way, if the shouting never comes, at least we'll be together." },
        { id = "voice_rehearse_temper", once = true, priority = 32, when = { npcFlagBefore = "dirania_rehearse_temper" },
          text = "I tried raising my voice. A sentinel came running and I ended up telling her the whole dreadful thing." },
        { id = "voice_rehearse_breath", once = true, priority = 32, when = { npcFlagBefore = "dirania_rehearse_breath" },
          text = "I can get through his name now. I still need a breath before I can say my own." },
        { id = "h_dd_egg", when = { questDone = TODO_QUEST("Webwood Egg") }, text = "Gilshalan says you brought a Webwood egg out of the spiders' den, which was braver than it was wise. Every nest disturbed is one less brood of the venom that nearly took Iverron, so I'll forgive the recklessness." },
        { id = "h_apriest", when = { ["not"] = { questDone = TODO_QUEST("Iverron's Antidote") }, class = "PRIEST", faction = "Alliance" }, text = "Oh, a priest, I'm glad, for my friend Iverron lies poisoned near the Webwood and I can't stop thinking of him, so perhaps you'll go and see him for me." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin, here in Shadowglen? Then perhaps you'll understand why I worry so, because your order swears to stand by those who can't stand alone." },
        { id = "h_default", key = true,
          when = { ["not"] = { questDone = TODO_QUEST("Iverron's Antidote") } }, text = "I am Dirania Silvershine, and Shadowglen has always felt like home to me, even now, though a friend of mine has me worried today, Elune keep him." },
        { id = "h_friend", tags = { "news" }, when = { questActive = TODO_QUEST("A Good Friend") },
          text = "Iverron visits me at the same hour every day, and today he hasn't. He spends far too long by that spider cave. Please, look for him." },
        { id = "h_antidote", when = { questActive = TODO_QUEST("Iverron's Antidote") },
          text = "Hyacinth mushrooms, moonpetal lilies, and ichor from the very spiders that bit him. Bring them, and I'll make the antidote. Hurry, if you can." },
        { id = "h_saved", when = { questDone = TODO_QUEST("Iverron's Antidote") }, text = "Iverron's on his feet already, and talking about going back into the cave. Some friends you have to keep saving. Thank you for this time." },
        { id = "h_bitten", tags = { "news" }, when = { questActive = TODO_QUEST("A Friend in Need"), ["not"] = { questReady = TODO_QUEST("A Friend in Need") } },
          text = "Bitten by Githyiss? I've warned him about those spiders more times than I can count! All right, then, we can make an antidote." },
        { id = "h_warcl", when = { ["not"] = { questDone = TODO_QUEST("Iverron's Antidote") }, class = "WARRIOR", faction = "Alliance" }, text = "Oh, good, a warrior, because my friend Iverron went too near the spider cave, and I'm not much use with a blade." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "You'll know spider tracks when you see them, hunter, and there are far too many near the cave today." },
        { id = "h_druidcl", when = { ["not"] = { questDone = TODO_QUEST("Iverron's Antidote") }, class = "DRUID", faction = "Alliance" }, text = "Iverron has gone near the spider cave again, and I keep thinking a druid's healing might do more for that venom than anything I can brew." },
        { id = "h_magecl", when = { ["not"] = { questDone = TODO_QUEST("Iverron's Antidote") }, class = "MAGE", faction = "Alliance" }, text = "You couldn't magic away spider venom, mage, I suppose, because Iverron's gone into the Webwood again." },
        { id = "h_lockcl", when = { ["not"] = { questDone = TODO_QUEST("Iverron's Antidote") }, class = "WARLOCK", faction = "Alliance" }, text = "I suppose that little horror of yours doesn't mind spider venom? Iverron's gone and got himself bitten again." },
        { id = "h_dshaman", when = { ["not"] = { questDone = TODO_QUEST("Iverron's Antidote") }, class = "SHAMAN", faction = "Alliance" }, text = "Forgive me, shaman, my friend is in the spider cave again and I keep looking for him, so if your spirits can see further than I can, please ask them." },
      },
      again = {
        { id = "voice_rehearse_again", text = "Stay a little while, if you can. It helps to have someone to talk to." },
        { id = "h_again", text = "Sorry, I keep looking toward the cave. What were you saying?" },
        { id = "h_again2", text = "It helps to talk while I wait." },
      },
      choices = {
        { text = "He's alive, Dirania. A spider bit him near the cave.", next = "BACK",
          when = { questReady = TODO_QUEST("A Friend in Need"), ["not"] = { npcFlag = "dirania_report" } },
          reply = "Alive, thank Elune. I can make something for the venom if you'll help me gather the ingredients.",
          fx = { trait = { kind = 1 }, npcFlag = "dirania_report" } },
        { text = "A spider bit Iverron. Tell me what you need for an antidote.", next = "BACK",
          when = { questReady = TODO_QUEST("A Friend in Need"), ["not"] = { npcFlag = "dirania_report" } },
          reply = "I'll write it down while you catch your breath. Can you hold this page still for me? My hands keep shaking.",
          fx = { trait = { stern = 1 }, npcFlag = "dirania_report" } },
        { text = "You keep looking up the path. Are you waiting for someone?", next = "voice_rehearse",
          when = { ["not"] = { npcFlag = "dirania_rehearse" } } },
        { text = "Gilshalan seems pleased about that Webwood egg.", next = "dd_egg", when = { questDone = TODO_QUEST("Webwood Egg") } },
        { text = "What was Iverron like before you had to worry about him?", next = "iverron" },
        { text = "Even the birds sound uneasy. What's happened here?", next = "glen" },
        { text = "The antidote needs a fair few ingredients, it seems.", next = "herbs", when = { questActive = TODO_QUEST("Iverron's Antidote") } },
        { text = "I know a thing or two about poisons.", next = "rogue_d", when = { class = "ROGUE" } },
        { text = "Is Iverron's poison beyond a priest's help, Dirania?", next = "xapriest", when = { ["not"] = { questDone = TODO_QUEST("Iverron's Antidote") }, class = "PRIEST", faction = "Alliance" } },
        { text = "Who needs protecting here, Dirania?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Can't magic help Iverron, Dirania?", next = "xmage", when = { ["not"] = { questDone = TODO_QUEST("Iverron's Antidote") }, class = "MAGE", faction = "Alliance" } },
        { text = "Should my companion go into the Webwood for Iverron?", next = "xlock", when = { ["not"] = { questDone = TODO_QUEST("Iverron's Antidote") }, class = "WARLOCK", faction = "Alliance" } },
        { text = "Is your friend often in danger, Dirania?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { when = { ["not"] = { questDone = TODO_QUEST("Iverron's Antidote") } }, text = "I'll help him.", next = "END", fx = { affinity = 2, trait = { kind = 1 } } },
        { when = { questDone = TODO_QUEST("Iverron's Antidote") }, text = "Give Iverron my regards, and keep him from that cave.", next = "END" },
        { text = "Should I go into the Webwood after him, Dirania?", next = "xwarcl", when = { ["not"] = { questDone = TODO_QUEST("Iverron's Antidote") }, class = "WARRIOR", faction = "Alliance" } },
        { text = "Are the Webwood spiders coming out of their cave?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Couldn't a druid simply cure Iverron's poison, Dirania?", next = "xdruid", when = { ["not"] = { questDone = TODO_QUEST("Iverron's Antidote") }, class = "DRUID", faction = "Alliance" } },
      },
    },
    iverron = {
      lines = {
        { id = "i_brave", key = true, text = "Oh, I worried about him then too. Iverron comes by at the same hour every day and always has some new scrape to tell me about. When that hour passes I start looking down the path." },
        { id = "i_brave_more", once = true, when = { heardLine = "dirania.i_brave" },
          text = "When we were younger he'd climb a tree just to see if he could get down again. He still likes finding out what he can do, and I'm still the one standing underneath." },
      },
      choices = {
        { text = "He's lucky to have you.", next = "BACK", fx = { affinity = 2 } },
        { text = "What keeps drawing him to the cave?", next = "iverron2" },
      },
    },
    iverron2 = {
      lines = { { id = "i2_default", text = "He says the spiders are bigger than they ought to be, and he wants to know why. Gilshalan, who studies them from Aldrassil's steps, says the same from much further away." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    glen = {
      lines = { { id = "gl_default", text = "There are grells to the south, spiders to the north, and even the furbolgs have begun to act strangely. I grew up here, and for the first time I have to think about which path to take home." } },
      choices = {
        { text = "What's wrong with the furbolgs?", next = "glen2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    glen2 = {
      lines = { { id = "gl2_default", text = "Ask Melithar; he's had word from a dryad about it. Or Athridas, down in Dolanaar. I only know the Gnarlpine have left their homes in the hills." } },
      choices = { { text = "I'll ask them.", next = "BACK", fx = { trait = { curious = 1 } } } },
    },
    herbs = {
      lines = { { id = "he_default", text = "Hyacinth mushrooms grow under the trees, and the grells to the south hoard them, while moonpetal lilies only grow by the pools. The ichor you'll have to take from the spiders themselves." } },
      choices = { { text = "I'll be quick.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "These woods feel like home every time I come back, and that is my whole story. Iverron's is longer, and more foolish." } },
    advice = { { id = "tp_ad", text = "Never go into a spider cave alone. Tell Iverron that, if you see him." } },
    elune = { { id = "tp_elune", text = "I pray to Elune for patience with Iverron, which she has given me in very small portions. I think she finds him funny." } },
    timbermaw = { { id = "tp_timbermaw", text = "The Timbermaw are the furbolgs that stayed sane, in Felwood far north. I wish ours had been so lucky." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "Iverron wants to go to the Darkmoon Faire and wrestle a bear. I've told him the bear will win, and he says that's the fun of it." } },
    _none = { { id = "tp_none", text = "Forgive me; my mind is on Iverron." } },
  },
}

P:NPC {
  key = "gilshalan", id = TODO_NPC("Gilshalan Windwalker"), name = "Gilshalan Windwalker",
  bible = "bibles/teldrassil.md", role = "questgiver", tier = "quest",
  communities = { "shadowglen" }, temper = { "solitary" }, values = { "curious" },
  notices = { "craft", "lock_eyes" },
  impression = {
    first = "I suspect his distance from the spiders is not only for science.",
    third = "{name} met Gilshalan Windwalker, a solitary scholar on Aldrassil's steps who studies the Webwood spiders of Shadowthread Cave.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, hello again! Come and sit on the steps with me; Aldrassil doesn't mind, and I've missed the company." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ah. I'm only sitting, as you see, and I'd rather sit alone today, if it's all the same to you." },
    { id = "g_steps", text = "Oh, hello. I was only sitting, for the steps are good for sitting, and Aldrassil doesn't mind being leaned on." },
  },

  notice = {
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy" },
      text = "You work with venoms and draughts? Then you'll understand why I need what I need." },
    { id = "n_lock_eyes", cat = "lock_eyes", when = { class = "WARLOCK", aura = { 132, 2970, 11743 } },
      text = "Your eyes are following little spiders in the canopy that I can barely see myself, and that is a warlock's sight, if I am any judge. Tell me where they nest, at least, since you can see them better than I can." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Distance, mostly, since the cubs bite. I prefer to keep it. Your spirits might not mind the bites." } },
      choices = {
        { text = "Study them carefully, Gilshalan. Caution is wise.", next = "BACK", reply = "I will be careful, I promise. The bites are very unpleasant.", fx = { align = { honor = 1 } } },
        { text = "Get closer. You will learn more.", next = "BACK", reply = "Easy for you to say, but I would rather learn from a distance than from a bite. Perhaps you could go closer for me.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Not yet, though Iverron came near enough, and the webs creep a little farther from Shadowthread Cave every week. If any of the young ones are caught, I'd want someone like you on the way back, because the venom works slowly enough to leave time for a healer." } },
      choices = {
        { text = "Then I'll stay near the cave in case they need me.", next = "BACK", reply = "The young ones will be safer with a healer close by, priest, and I will tell them where to find you. They never listen to me about that cave.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Young ones who stray near the cave should know better.", next = "BACK", reply = "They should, and I tell them so, but the young never listen. Please help them anyway.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Every step, I should think, through the stone and the webs both. If you mean to go in, go in openly and let them come to you, because trying to creep about in that armor would only end with you hanging in a web." } },
      choices = {
        { text = "I'll walk in openly and let them come.", next = "BACK", reply = "Then they will come, and quickly. Be ready.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'd rather draw them out one by one, from the dark.", next = "BACK", reply = "Wiser, I think, and the spiders may not notice. Be careful in the dark.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Quickly, and with your mouth closed, because the venom is in the bite and the webs are in everything else. I can tell you how they hunt, from a safe distance, and none of it will help you once you're inside." } },
      choices = {
        { text = "I'll learn what you know first, then go in.", next = "BACK", reply = "I will tell you everything I know, warrior, though it is not much, and most of it is about how much the bites hurt. Listen well, then go.", fx = { align = { order = 1 } } },
        { text = "I'll go in. The studying can come after.", next = "BACK", reply = "Go quickly, and keep your mouth closed. I will be here when you come back.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, then.", next = "BACK" },
      },
    },
    xrogue = {
      lines = {
        { id = "xro_default", text = "Count them, please, and mind where you step, for the webs feel you before the spiders do. Your quiet will serve you well in there, though venom doesn't care how quiet you are." },
      },
      choices = {
        { text = "I'll do exactly as you ask, no more.", next = "BACK", reply = "Every web tells me something, rogue, and a careful count tells me more than a dead spider ever could. I will be grateful for every number.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Better to burn the nest while I'm there.", next = "BACK", reply = "Please do not, for the tree is young and the Webwood would burn for days. Count them, and leave the rest to me.", fx = { align = { order = -1 } } },
        { text = "What's down in the cave?", next = "cave" },
      },
    },
    xmage = {
      lines = {
        { id = "xma_default", text = "Fire, on Teldrassil? The tree is young and alive, and a fire in the Webwood would scar it worse than any spider. Use your craft if you must, but use frost, and use it sparingly." },
      },
      choices = {
        { text = "Frost it is. The tree comes first.", next = "BACK", reply = "The tree will thank you for it, mage, and frost will slow them just as well as fire. You have spared Teldrassil a scar.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "If the spiders spread, the tree suffers anyway.", next = "BACK", reply = "True, but a fire would hurt it more than the spiders ever could. Frost, please.", fx = { align = { order = -1 } } },
        { text = "What got you studying spiders?", next = "why" },
      },
    },
    hunter_g = {
      lines = {
        { id = "hgl_default", text = "Please don't send it into Shadowthread Cave on my account. The Webwood spiders treat anything with four legs as a meal, and I would sooner study them from these steps than write an account of how your companion died." },
      },
      choices = {
        { text = "My companion goes where I go.", next = "BACK", fx = { trait = { brave = 1 } } },
        { text = "Then I'll watch from a distance with you.", next = "BACK", fx = { affinity = 1, trait = { cautious = 1 } } },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "They came up with the tree like everything else on it, so I suppose they are, but there are more of them every season and they're larger than they ought to be. The tree feeds them well, and I would very much like to know why." } },
      choices = {
        { text = "Then thin them only as much as the balance needs.", next = "BACK", reply = "The Conservator will be glad of that answer, druid, for balance is all we ask of anyone here. Thin them gently and leave the rest.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "There are too many, so clear out the whole cave.", next = "BACK", reply = "Perhaps there are, but I would rather understand them first. Clear only what you must.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Afraid is a strong word, though I'll admit it's the one I'd use. The spiders at least are honest about wanting to eat me, and I can't tell what that creature of yours wants, which is worse in a scholar's book." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Afraid is a strong word, though I'll admit it's the one I'd use with your {pet} standing so near my notes. The spiders at least are honest about wanting to eat me, and that creature has done nothing but watch me write, which is worse in a scholar's book." },
      },
      choices = {
        { text = "It wants what I tell it to want. Nothing more.", next = "BACK", reply = "For both our sakes, I hope so. The spiders at least are honest about it.", fx = { align = { order = 1 } } },
        { text = "You're wise to fear it, scholar.", next = "BACK", reply = "I will go on fearing it, from a respectful distance. The spiders are quite enough.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, then.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_balance", when = { questDone = TODO_QUEST("The Balance of Nature") }, text = "The Conservator says you have kept the young nightsabers and boars in balance for him. Good, because a glade overrun with hungry beasts drives the spiders out of their den looking for food, and I would rather they stayed in it." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "You've a gentle look about you, priest, and the folk who come asking about the cave usually have only swords and boasting." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "You're very loud, {class}, and I mean that kindly, but the spiders feel every step on the stone, so go into the cave knowing they'll be waiting." },
        { id = "h_default", key = true,
          text = "I'm Gilshalan Windwalker, and I study the Webwood spiders in the cave to the north, from a distance, mostly." },
        { id = "h_venom", tags = { "news" }, when = { questActive = TODO_QUEST("Webwood Venom") },
          text = "I need venom sacs from the Webwood spiders. I believe the new world tree has changed these spiders, and their venom will tell me how." },
        { id = "h_egg", when = { questActive = TODO_QUEST("Webwood Egg") },
          text = "There's a nest deep in Shadowthread Cave. Bring me an egg, unhatched. A live spider is more than either of us should handle." },
        { id = "h_summons", when = { questActive = TODO_QUEST("Tenaron's Summons") },
          text = "Tenaron is asking for you, at the very top of the tree. He is a patient elf, but I wouldn't test it." },
        { id = "h_shipped", when = { questDone = TODO_QUEST("Webwood Egg") },
          text = "The egg has gone to Darnassus with the venom, and I'll follow when I'm done here, or when it hatches, whichever comes first." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "You'll want to study the Webwood spiders up close, warrior, I suppose, which is the opposite of my method." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "You'll want to tell me the Webwood spiders are part of the balance too, druid, and I won't argue, though I'd like the balance to keep its fangs to itself." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "I study the Webwood spiders from a careful distance, and I'd like to study whatever is behind you from a slightly greater one." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Webwood", min = 20 } },
          text = "By my count, and I do count, you've cut the Webwood's numbers down by a fair few. The spiders are no less hungry for it, but there are fewer of them, which from a distance is the next best thing." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "I study the Webwood spiders, mostly from a respectful distance, shaman, and I suspect your spirits could study them a good deal more closely than I'd care to." },
      },
      again = {
        { id = "h_again", text = "Sitting is all I'm doing, after all. Stay as long as you like." },
        { id = "h_again2", text = "Those spiders aren't going anywhere, which is rather the problem." },
      },
      choices = {
        { text = "Why study spiders?", next = "why" },
        { text = "You'd rather sit out here than inside?", next = "steps" },
        { text = "What's in the cave to the north?", next = "cave" },
        { text = "I'm an alchemist. Venom interests me.", next = "alch", when = { profession = "Alchemy" } },
        { text = "My companion could take a spider's measure for you.", next = "hunter_g", when = { class = "HUNTER" } },
        { text = "I could slip into the spider cave and count the eggs.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "A little fire would clear that cave.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "What's the best way to fight the Webwood spiders?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Have the spiders taken anyone from the glade, Gilshalan?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Would the spiders hear a paladin coming, Gilshalan?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Are the Webwood spiders really part of the balance, Gilshalan?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Are you afraid of my companion, Gilshalan?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "You keep your distance from the spiders, Gilshalan?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "The Highborne kept rare beasts, didn't they? Did they study them too?", next = "ne_study", when = { race = "NightElf" } },
        { text = "I'll go to the cave.", next = "END", fx = { affinity = 1, trait = { brave = 1 } } },
      },
    },
    why = {
      lines = {
        { id = "w_silk", text = "Their silk is stronger than it has any right to be, and in the right hands their venom heals. They also frighten me witless, so I'd like them to frighten me less." },
      },
      choices = {
        { text = "Good luck with that.", next = "BACK", fx = { affinity = 1 } },
        { text = "Do you think the tree has changed them?", next = "tree_g" },
      },
    },
    tree_g = {
      lines = { { id = "tg_default", text = "They're cousins of a much smaller spider from the mainland, and here they've grown huge. Something in Teldrassil feeds them more than it should." } },
      choices = {
        { text = "That's unsettling.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    steps = {
      lines = { { id = "s_default", text = "Inside the tree, everyone asks me about spiders. Out here hardly anyone does, and one at a time suits me far better." } },
      choices = { { text = "That seems fair to me.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } } },
    },
    cave = {
      lines = { { id = "c_default", text = "Webwood spiders, their nest, and deep at the back one big enough that the Sentinels name it: Githyiss the Vile. Don't go that far unless you mean to." } },
      choices = {
        { text = "Githyiss bit Iverron.", next = "cave2",
          when = { any = { { questActive = TODO_QUEST("A Friend in Need") }, { questActive = TODO_QUEST("Iverron's Antidote") } } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    cave2 = {
      lines = { { id = "c2_default", text = "Then Dirania will be furious, and rightly, for she's warned him often enough. Her antidote needs the spiders' own ichor, so you'll be going back in." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    alch = {
      lines = { { id = "a_default", text = "You know, then, that a venom that kills can cure, measured right. Dirania's antidote uses their ichor for exactly that reason." } },
      choices = { { text = "I'll keep a sac or two.", next = "BACK", fx = { affinity = 1, trait = { curious = 1 } } } },
    },
    ne_study = {
      lines = {
        { id = "nsd_default", text = "They kept them in cages for the court to admire, and when they studied them it was to find which parts could be put to magical use. I study the Webwood spiders of Shadowthread Cave so that we may live beside them, which I like to think is the difference, though the spiders may not agree." },
      },
      choices = { { text = "Living beside them is better. Something else.", next = "BACK", fx = { learn = { "highborne" } } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I came to Shadowglen to watch spiders, and I'm still watching them, from the steps, mostly." } },
    advice = { { id = "tp_ad", text = "Never stand under a web you can't see the end of." } },
    blackfathom = { { id = "tp_blackfathom", text = "There are spiders in Blackfathom Deeps that grow larger than any on this tree, or so a scholar told me. I'd go and see, if they didn't also have naga." } },
    elune = { { id = "tp_elune", text = "Elune's light is good for spider-watching, actually, because the webs catch it. I don't think the priestesses would approve of the use, but I find it devotional." } },
    emerald_dream = { { id = "tp_emerald_dream", text = "I'd like to know if there are spiders in the Emerald Dream. I asked a druid once, and she told me not to dream about it." } },
    _none = { { id = "tp_none", text = "Spiders I know, and the Webwood has kept me busy since the tree first grew. Most other things, less so." } },
  },
}
