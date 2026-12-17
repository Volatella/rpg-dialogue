-- Duthorian Rall, Cathedral of Light. Voice: bibles/rall.md
-- Tests new paladins with charity, penance and the Tome of Divinity.
local P = RPGDialogueAPI:Pack("rpgd.stormwind")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "rall", id = TODO_NPC("Duthorian Rall"), name = "Duthorian Rall",
  bible = "bibles/rall.md", role = "questgiver", tier = "quest",
  communities = { "stormwind" }, temper = { "sharp" }, values = { "pious", "stern", "honest" },
  spiritSensitive = true,
  prejudice = { class = "WARLOCK", amount = 12, why = "Spirit-sensitive paladin; the fel on a warlock sits on him like a draught from a grave." },
  notices = { "readiness", "humility", "lock_armor" },
  impression = {
    first = "He calls the Light a debt owed to those who cannot repay.",
    third = "{name} met Duthorian Rall in the Cathedral of Light, who tests the paladins sent to him from across the kingdom.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you. The Light is with you, and the draught is gone. Come in." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I still feel the draught, and I'll still be watching." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "I feel what you carry the way you'd feel a draught from an open grave. The doors are open to you, but I'll be standing between you and the altar." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "Charity is owed to all, and I'll give you mine, but trust is something else. You'll have to earn that, and I doubt you will." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You've been here often enough, and done no harm I could find. Charity I've always given you; a little trust may be due as well, a very little." },
    { id = "g_op_crusade", when = { opinion = { topic = "scarlet_crusade", stance = "hardline" } }, text = "I hear you've a taste for the Crusade's way of doing things. Sit with me a while before you ride north, and let me tell you what Hearthglen was before the red." },
    { id = "g_test", text = "Ready? No one ever is, so come anyway." },
    { id = "g_wilhelm", tags = { "news" }, when = { questRecent = { TODO_QUEST("Tome of Divinity"), days = 2 } }, text = "Wilhelm sent you, and he thinks well of you. Let us see if he's right." },
    { id = "g_tome", when = { questActive = TODO_QUEST("The Tome of Divinity") }, text = "Still at your task? Good, because haste is not a virtue in this work." },
  },

  notice = {
    { id = "n_unready", cat = "readiness", place = "before", when = { class = "PALADIN", durability = { max = 0.25 } },
      text = "You've come into the Cathedral in pieces. Readiness is a virtue too. Mend that, then we'll speak of the Light." },
    { id = "n_proud", cat = "humility", when = { class = "PALADIN", minLevel = 30 },
      text = "You've grown strong since your first test. Strength is the easy part. Tell me you still remember why you picked up the sword." },
    { id = "n_lock_ward", cat = "lock_armor", when = { class = "WARLOCK", aura = { 6229, 11739, 11740, 28610 } },
      text = "You wear a ward against shadow, which I find strange, since shadow is the thing you deal in. Perhaps even you have learned to fear what you call, and that is a better beginning than most I test." },
  },

  start = "hello",
  nodes = {
    op_silverhand = {
      lines = {
        { id = "op_silverhand_a", text = "No. Uther is dead, Lordaeron is a grave, and the knights who are left have gone three ways: some to Hearthglen in red, some to Light's Hope with the Argent Dawn, and some here, teaching recruits. I ask every paladin I test where they'd stand, so where would you?" },
      },
      choices = {
        { text = "With the Argent Dawn. They fight the Scourge without hating the living.", next = "op_silverhand_1", fx = { opinion = { argent_dawn = "admire", silver_hand = "respect" }, align = { light = 1 }, affinity = 2 } },
        { text = "With the Crusade. The Scourge is evil, and mercy won't burn it.", next = "op_silverhand_2", fx = { opinion = { scarlet_crusade = "hardline", silver_hand = "weak" }, align = { light = -1 }, trait = { stern = 1 } } },
        { text = "Here, with Stormwind. Our own lands need us first.", next = "op_silverhand_3", fx = { opinion = { silver_hand = "respect", westfall = "send_soldiers" }, align = { order = 1 } } },
        { text = "The order died with Uther. I serve the Light on my own.", next = "op_silverhand_4", when = { class = "PALADIN" }, fx = { opinion = { silver_hand = "dead" }, align = { order = -1 } } },
        { text = "I haven't chosen yet, Lord Rall.", next = "BACK" },
      },
    },
    op_silverhand_1 = {
      lines = { { id = "op_silverhand_r1", text = "That's where I'd send my best, if I could spare them. Mercy and a blade together; Uther would have recognised it." } },
      choices = { { text = "Can we turn to something else, my lord?", next = "BACK" } },
    },
    op_silverhand_2 = {
      lines = { { id = "op_silverhand_r2", text = "I hear that from good recruits more often than I'd like. Go to Hearthglen if you must, but watch what they do to the living, because that's where they stopped being knights." } },
      choices = { { text = "Let's speak of something else, my lord.", next = "BACK" } },
    },
    op_silverhand_3 = {
      lines = { { id = "op_silverhand_r3", text = "Westfall, Redridge, Duskwood; there's more work south of this city than the order has hands. Stay, then, and I'll keep you busy." } },
      choices = { { text = "I have another question for you, my lord.", next = "BACK" } },
    },
    op_silverhand_4 = {
      lines = { { id = "op_silverhand_r4", text = "Alone, then, and alone is how good paladins become strange ones. I hope you prove me wrong, and I'll pray on it." } },
      choices = { { text = "Let's speak of something else, my lord.", next = "BACK" } },
    },
    xpt_rall = {
      big = true,
      lines = { { id = "xpt_rall_default", text = "Pride tells you to stand in front of every blow, and the Light has no need of your pride. A company where one person insists on bearing everything loses that person first, and then everyone else after." } },
      choices = {
        { text = "We each bear our share, as a company should.", next = "BACK", reply = "Good. Remember that when you're bleeding and someone else steps forward, because letting them is its own kind of courage.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'd take every blow myself, whatever anyone says.", next = "BACK", reply = "Men who do that die young, and some squire carries their shield home. Think on that before you take your next blow alone.", fx = { align = { order = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Service without reward. If your spirits demand the same, we may be closer than either of us thinks." } },
      choices = {
        { text = "Service without reward is the truest kind, Duthorian.", next = "BACK", reply = "We may be closer than I thought, then. Go well, and serve your spirits as honestly as I try to serve the Light.", fx = { align = { light = 1 } } },
        { text = "Even spirits expect something back. Nothing's free.", next = "BACK", reply = "Your spirits and I disagree, and I'll leave you to settle that with them. The Light asks nothing, and that is its hardest demand.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "The Light tests everyone who walks the world, and paladins only differ in that we ask for it to be done in public. A mage is tested every time he chooses who to raise his hand against and who to spare, and some of the finest people I've known passed that test without ever setting foot in a cathedral." },
      },
      choices = {
        { text = "Then I'll choose carefully, Rall.", next = "BACK", reply = "Do. The choosing is the test, and it never ends, not for a mage and not for me.", fx = { align = { light = 1 } } },
        { text = "I choose by what works, Rall, not by tests.", next = "BACK", reply = "Everything works, for a while. It's what happens after that I'd have you think about.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, Rall.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Every gift asks a debt, and yours is heavier than many, because you're given the strength of the wild and must answer to the wild for how you use it. I'd not want to be tested by a forest, I'll tell you that." } },
      choices = {
        { text = "Every gift is a debt, and I mean to repay mine.", next = "BACK", reply = "A better answer than most paladins I've trained could give. Go and pay it in the open.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "My gifts are mine. I owe nobody for them.", next = "BACK", reply = "Mine, you say? I've heard paladins say the same of the Light, and none of them kept it long.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "The Light has a use for anyone willing to stand where they're needed, and some of the bravest people I've known worked in the dark. It asks you the same thing it asks a paladin, which is who your work protects." } },
      choices = {
        { text = "My work protects people who can't protect themselves.", next = "BACK", reply = "We serve the same thing, you and I, whatever we call it. I'll not ask you how.", fx = { align = { honor = 1 } } },
        { text = "My work protects me, Rall. That's enough for now.", next = "BACK", reply = "For now, perhaps. Come back when it isn't enough, and we'll talk again.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I'd test anyone who asked, though I doubt you'd enjoy it, because my tests are about what you give away and yours is a path of taking. Still, I've seen stranger roads lead back to the Light, and I won't say yours can't." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I'd test anyone who asked, though you'd fail the first test before it began, because a path of giving doesn't start with a demon standing at your shoulder. Still, I've seen stranger roads lead back to the Light, and if you ever send that thing away for good, come and ask me again." },
      },
      choices = {
        { text = "Maybe one day I'll take your test, Rall.", next = "BACK", reply = "My door is open, and the tome is on the shelf. I won't hold my breath, but I won't bar it either.", fx = { align = { light = 1 } } },
        { text = "I'll keep my road, and you can keep your tests.", next = "BACK", reply = "Fair. I'll pray for you all the same, and you needn't thank me for it.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Not courage, and not skill, but what you lean on when both run out. A paladin can call on the Light, and a warrior can only call on the person beside him, and that's how warriors become the most loyal comrades I've ever known." } },
      choices = {
        { text = "Then I'll be the comrade others lean on.", next = "BACK", reply = "That's the answer I'd hope for from a paladin. Hold to it when the line breaks.", fx = { align = { honor = 1 } } },
        { text = "I lean on no one. My strength is my own.", next = "BACK", reply = "And when it runs out, you'll stand alone. I'd sooner you didn't, but that's your choice to make.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Patience, and how to look at a thing before you charge it, which is the hardest lesson for a paladin. I've seen Brandur Ironhammer send me dwarves who'd charge a mountain if it looked at them wrong." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Patience, and how to look at a thing before you charge it, which is the hardest lesson for a paladin. Your {pet} has a calm about it that I'd like to see in my students. You must be a patient master to raise a creature so steady." },
      },
      choices = {
        { text = "Anyone can learn patience. Even a hothead like me.", next = "BACK", reply = "They can, though it's the hardest thing to teach a young knight. You'd make a fine example for my squires.", fx = { align = { honor = 1 } } },
        { text = "Paladins should learn from their own mistakes.", next = "BACK", reply = "Some of them don't live to learn from them. I'd spare them that if a hunter could.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_pt_rall", tags = { "news" }, when = { party = true },
          text = "You've brought a company with you, and I'll ask you what I ask every paladin who comes before me with friends: would you die for them, and would you let them die for you? The second is the harder question, and most fail it." },
        { id = "h_default", text = "Duthorian Rall. I test the paladins Brother Wilhelm and Brandur Ironhammer send me, and most pass, though not all the same way." },
        { id = "h_other", when = { ["not"] = { class = "PALADIN" } },
          text = "You're not one of mine, but the Cathedral's doors are open to everyone. Even the ones who only come to look at the windows." },
        { id = "h_tome", tags = { "news" }, when = { questActive = TODO_QUEST("The Tome of Divinity") },
          text = "Whatever the Tome has set you to, it was never about you. It's about who you help on the way, and whether they can repay you. They shouldn't be able to." },
        { id = "h_symbol", tags = { "news" }, when = { questActive = TODO_QUEST("The Symbol of Life") },
          text = "The Symbol of Life is not a trinket. It's a promise that someone will get up again. Carry it like that." },
        { id = "h_henze", tags = { "news" }, when = { questDone = TODO_QUEST("The Symbol of Life") },
          text = "Henze Faulk walks because you knelt by him. Remember how that felt. You'll need to remember it on the days the Light feels far off." },
        { id = "h_stephanie", when = { heardLine = "stephanie.h_tome" },
          text = "Stephanie put you to work, did she? Good; you'd be amazed how many great paladins started with linen for orphans." },
        { id = "h_dwarf", when = { race = "Dwarf", class = "PALADIN" },
          text = "Ironforge's paladins usually go to Brandur, yet you came to me. Either you're curious or lost, and both are forgivable." },
        { id = "h_daphne", tags = { "news" }, when = { questActive = TODO_QUEST("The Tome of Valor") },
          text = "Daphne Stilwell's farm stands above the Westfall shore, and the Brotherhood wants it. Stand with her, and she'll likely save you as often as you save her." },
        { id = "h_valor", when = { class = "PALADIN", minLevel = 20 },
          text = "There's another test when you're ready, a test of valor rather than compassion. Most paladins prefer it, which is exactly why it comes second." },
        { id = "h_nobility", tags = { "news" }, when = { questActive = TODO_QUEST("The Tome of Nobility") },
          text = "So Arthur the Faithful sent you, and not a day too soon. The Light has enemies closer to home than you'd like, so sit, and I'll tell you what he couldn't." },
        { id = "h_priest", when = { class = "PRIEST" },
          text = "You were taught that the Light is a gift, I expect. I teach that it's a test. We're both right, and the novices hate it." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "A rogue in the Cathedral district. The Light doesn't mind where you've been, but it does ask where you're going." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "The Cathedral's doors are open to you as they are to everyone, though you'll understand if I stand beside them while you're here." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "The fel hangs on you like smoke, and I'd know it anywhere. Say what you must, and then let these halls breathe again." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You again. I still feel the cold when you come in, though I've stopped bracing against it, which I suppose is a start." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior. You'll fight as hard as any paladin, I don't doubt, though without the Light behind you, you'll need to be twice as careful." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter. The paladins I test spend their days in halls and chapels, and I sometimes wish they'd spend a week in the woods with someone like you." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid in the Cathedral district. I test paladins, not druids, but I'd guess your goddess asks something of you the way the Light asks something of us." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "A mage. The Light owes you nothing and you owe it less, I suppose, but you're welcome to watch a test." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman. I test paladins, not shamans, but the Light is a debt owed to people who can't repay it. I wonder what your spirits ask." },
      },
      again = {
        { id = "h_again", text = "Put it straight, and I'll answer straight." },
        { id = "h_again2", text = "I've time for questions, though not for excuses." },
      },
      choices = {
        { text = "The Forsaken deserve the Light as much as anyone.", next = "BACK", reply = "That is a generous thought, and I'm not certain the Light agrees. But I'll pray on it.", fx = { align = { light = 1 } } }, -- dp_stance
        { text = "Some things are beyond the Light's reach.", next = "BACK", reply = "Nothing is, though some things refuse to be reached. That's a different sorrow.", fx = { align = { light = -1 } } }, -- dp_stance
        { text = "The Light must ask much of a paladin.", next = "ask" },
        { text = "Why test us at all?", next = "why" },
        { text = "How do you test the paladins they send you?", next = "tome" },
        { text = "Is there a further test for me, Rall?", next = "valor", when = { class = "PALADIN", minLevel = 20 } },
        { text = "Henze lives. That Defias script must have reached someone.", next = "script", when = { questDone = TODO_QUEST("The Symbol of Life") } },
        { text = "I was a squire when the Order fell.", next = "squire", when = { origin = "human_paladin_squire" } },
        { text = "Priests and paladins must learn the same Light.", next = "priest", when = { class = "PRIEST" } },
        { text = "I doubt the Light has much use for a rogue.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "What separates a warrior from a paladin, Duthorian?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "What would a paladin learn from a hunter, Duthorian?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Would you test someone on a darker road, as you test paladins?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Does the Light ask a debt of druids too, Duthorian?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Would the Light ever test a mage, Rall?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "What do your tests ask of paladins, Duthorian?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "How is letting them die for you the harder thing?", next = "xpt_rall", when = { party = true } },
        { text = "I'll go, Rall.", next = "END" },
      },
    },

    ask = {
      big = true,
      lines = {
        { id = "a_default", text = "Compassion, patience and bravery, in that order. Anyone can be made brave, but the other two have to be chosen, every single day." },
      },
      choices = {
        { text = "Then I choose them.", next = "BACK", reply = "Choose them again tomorrow, then, and every day after. That is all I ever ask.", fx = { affinity = 2, align = { light = 2 }, trait = { pious = 1 } } },
        { text = "Patience is for priests. I'll take bravery and leave the rest.", next = "BACK", reply = "Brave for a short while, perhaps. I've buried a great many who said the same, and carved some of their names myself.", fx = { align = { light = -1 } } },
        { text = "Bravery should come first.", next = "brave", fx = { trait = { brave = 1 } } },
      },
    },
    brave = {
      lines = { { id = "b_default", text = "Brave without patience is a dead knight. Brave without compassion is something worse. Think on it." } },
      choices = {
        { text = "Worse than dead?", next = "brave_worse" },
        { text = "I will.", next = "BACK", reply = "Good. Come back when you've thought on it, and we'll see whether you agree with me.", fx = { align = { light = 1 } } },
        { text = "Bravery's served me well enough so far.", next = "BACK", reply = "So far. The road is long, and courage runs out sooner than you'd expect.", fx = { align = { light = -1 } } },
      },
    },
    brave_worse = {
      lines = { { id = "bw_default", text = "Brave men without compassion are how good orders become cruel ones. You've heard what the Scarlet Crusade does in the north, I take it.",
        fx = { learn = { "scarlet_crusade" } } } },
      choices = {
        { text = "I've heard.", next = "BACK", reply = "So you understand why I ask. Never let the Light become an excuse for cruelty.", fx = { align = { light = 1 }, trait = { cautious = 1 } } },
        { text = "Someone has to burn out the plague, compassion or not.", next = "BACK", reply = "That is precisely what they say, and that is why I fear them. Watch yourself, and remember why you took up the hammer.", fx = { align = { light = -1 } } },
      },
    },

    why = {
      lines = {
        { id = "w_default", text = "A paladin left untested goes soft. The tasks keep you honest, and they keep me honest too." },
      },
      choices = {
        { text = "Who tests you?", next = "why_self" },
        { text = "Fair enough, then.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    why_self = {
      lines = { { id = "ws_default", text = "Every paladin I send out who comes back worse than they left tests me. I keep count of them, and it's a short list, but I'd like it shorter." } },
      choices = {
        { text = "Is the Silver Hand still what it was?", next = "op_silverhand" },
        { text = "I won't be on it.", next = "BACK", reply = "See that you aren't. I'll be watching, and praying, in that order.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "The field changes everyone, so I won't promise anything.", next = "BACK", reply = "Honest, at least. Promise me only that you'll try, and that you'll come back to tell me.", fx = { align = { order = -1 } } },
      },
    },

    tome = {
      lines = { { id = "t_default", text = "Wilhelm puts the book in your hands; I set the tasks it asks for. Charity first, then a life held in your hands. The book only says what you should already know." } },
      choices = {
        { text = "Charity comes before everything else?", next = "tome_charity" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    tome_charity = {
      lines = { { id = "tc_default", text = "Stephanie Turner has taught more of mine than I have. A paladin who won't kneel to sew a child's shirt has no business kneeling to the Light." } },
      choices = { { text = "Then I'll start there.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } } },
    },

    valor = {
      lines = { { id = "v_default", text = "The test of valor is at Daphne Stilwell's farm, in Westfall above the shore, which the Defias want. Stand with her, and afterwards Jordan Stilwell in Ironforge will want to hear it from you." } },
      choices = {
        { text = "Who is Jordan Stilwell?", next = "valor_jordan" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    valor_jordan = {
      lines = { { id = "vj_default", text = "He's a smith in Ironforge who was meant to be one of us, before his father's craft claimed him. He's one of the most faithful men I know, and he never took the oath." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 1 } } },
    },

    script = {
      lines = { { id = "sc_default", text = "Gazin brought the script here, I read it, and it went up to the King's advisors. It's proof in the Brotherhood's own hand, so nobody at court can call it rumour now.",
        fx = { learn = { "defias" } } } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    squire = {
      lines = { { id = "sq_default", text = "Your training stopped, but your oaths didn't, so finish it here. The Order broke; the Light didn't." } },
      choices = {
        { text = "I'm ready.", next = "BACK", reply = "Then kneel, and we'll begin where your old masters left off. The Light remembers your oaths even if Lordaeron doesn't.", fx = { affinity = 3, align = { light = 1, order = 1 } } },
        { text = "My oaths broke with the Order, and I'll go my own way.", next = "BACK", reply = "The Order broke, but the Light didn't, and I'll pray you find that out before your road ends. Go carefully.", fx = { align = { order = -1 } } },
      },
    },

    priest = {
      lines = { { id = "pr_default", text = "Different first lessons, that's all. You begin with mercy and learn courage, while we begin with courage and spend our lives learning mercy, so yours is the shorter road." } },
      choices = {
        { text = "It doesn't feel short.", next = "BACK", fx = { affinity = 1 } },
        { text = "Then I'll wait for you at the end of it.", next = "BACK", fx = { affinity = 2, trait = { witty = 1 } } },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You've proven your heart to the Light, and to me." },
    },
    grievance = {
      { id = "dp_gv", text = "You've given me cause to doubt, and the Light does not like doubt." },
    },
    heroes_vigil = {
      { id = "tp_heroes_vigil", text = "Henze Faulk fell on Heroes' Vigil holding off the Defias so Gazin could escape. The Light can bring him back, if the paladin who carries it is steady, and I've sent the steadiest I could find." },
      { id = "tp_heroes_vigil2", when = { class = "PALADIN" }, text = "If you go to Heroes' Vigil, go with the Symbol of Life and a clear heart, and the Light will do the rest. Henze gave his life for his friend, and that's the sort of soul the Light is eager to return." },
    },
    silver_hand = { { id = "tp_silver_hand", text = "The Silver Hand trained me, and I train the young paladins who come after, so its oath doesn't die with us. Uther would say the order is in the hearts of those who serve, not in the halls we've lost." } },
    holy_light = { { id = "tp_holy_light", text = "The Light is a debt we owe to the people who can never repay us, and a paladin is the one who pays it. That's all I teach, and it takes most of a lifetime to learn." } },
    brotherhood_northshire = { { id = "tp_brotherhood_northshire", text = "The Brotherhood of Northshire sends me their best young paladins, and they come well grounded in the Light. Brother Sammuel does fine work there, though I'd not tell him so, because he'd become insufferable." } },
    scourge = { { id = "tp_scourge", text = "The Scourge took Lordaeron and most of the Silver Hand with it, and I lost brothers I'd fought beside for twenty years. I pray for them every night, and I pray they're at rest." } },
    arthas = { { id = "tp_arthas", text = "Arthas Menethil was trained by Uther himself, and he fell further than any paladin in history. I teach his story to every squire, because the Light doesn't protect anyone who stops listening to it." } },
    stratholme = { { id = "tp_stratholme", text = "Stratholme was purged by the prince, and the Silver Hand broke over it. I wasn't there, and I've thanked the Light every day since that I wasn't, and asked its forgiveness for thanking it." } },
    deadmines = { { id = "tp_deadmines", text = "The Defias have a nest under Moonbrook, and Stoutmantle will need paladins when he goes in after VanCleef. If you go, carry the Light into the dark, and bring it back out with you." } },
    knows = {
      { id = "tp_knows", text = "I've trained paladins for this Cathedral long enough to know a good deal, and to keep most of it to myself. These, I'll speak to." },
    },
    background = { { id = "tp_bg", text = "A Knight of the Silver Hand whose work is making more of them. The rest of my story belongs to them.", next = "why" } },
    advice = { { id = "tp_ad", text = "Help someone today who can't help you back. Then do it tomorrow. That's the whole of the lesson; the rest is practice." } },
    tome_of_divinity = {
      { id = "tp_tome", text = "Northshire Abbey's book of paladin trials, and every task in it is one I set. Read it slowly, because it was written slowly.", next = "tome" },
    },
    northshire_abbey = { { id = "tp_abbey", text = "It's where most of us began, and Brother Sammuel still teaches there. Listen to him; he doesn't repeat himself." } },
    defias = { { id = "tp_defias", text = "The Defias are lost men, Westfall's stonemasons turned bandits. Some can be found again, but most won't want to be." } },
    scarlet_crusade = { { id = "tp_scarlet", text = "The Crusade is brave men who forgot compassion, the first virtue. I test my paladins so they never do." } },
    _none = { { id = "tp_none", text = "That's not a matter for the Cathedral. Ask in the Trade District; they'll sell you an answer." } },
  },
}
