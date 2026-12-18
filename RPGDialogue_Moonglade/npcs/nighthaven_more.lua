-- Nighthaven, the people earlier passes skipped (0.38.0): the tauren druid trainer and the Cenarion Circle's supplier. Voice: bibles/nighthaven.md
local P = RPGDialogueAPI:Pack("rpgd.moonglade")
local TODO_NPC = P.TODO_NPC

P:NPC {
  key = "lorelae", id = TODO_NPC("Lorelae Wintersong"), name = "Lorelae Wintersong", title = "Cenarion Supplier",
  bible = "bibles/nighthaven.md", role = "vendor", tier = "service",
  communities = { "nighthaven" }, temper = { "gracious" }, values = { "dutiful", "nature" },
  impression = {
    first = "She keeps careful track of who has earned the Circle's trust.",
    third = "{name} met Lorelae Wintersong, who sells the Cenarion Circle's supplies in Nighthaven.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "You honor the shelves by coming back to them. Please, take your time, and ask me anything you wish." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "The Circle's mark still opens the shelves. My good opinion, I'm afraid, is not so easily opened." },

    { id = "g_rep1", when = { rep = { faction = "Cenarion Circle", min = "Honored" } }, text = "The Circle has marked you as a friend, so I can open the better shelves for you. Look as long as you like." },
    { id = "g_default", text = "Ishnu-alah, traveller. The Circle's wares are here for those who have earned them." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back. Let me see if the Circle thinks better of you than it did last time." },
    { id = "g_away", when = { away = 14 }, text = "Welcome back after {away}, traveller. I'll need to look again at what the Circle thinks of you, because opinions shift in this grove, slowly but surely." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Word in the village is that you've helped Nighthaven, and the Circle notices who comes to mend, so I've made a note of it." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "I've heard you were caught in an untruth in Nighthaven, and the Circle notices that as surely as it notices good work. Keep it in mind when you come to trade." },
  },

  notice = {
    { id = "n_lock_stones", cat = "lock_stones", when = { carrying = { 5512, 19004, 19005, 5511, 19006, 19007, 5509, 19008, 19009, 5510, 19010, 19011, 9421, 19012, 19013 } },
      text = "Is that a healthstone? The druids will smell it, I'm afraid, because a warlock's stone always smells faintly of what it was made from. I'd keep it in your pack while you shop, and I'll pretend I didn't notice." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Not favour, exactly, but the Circle notices who comes to mend and who comes to take. Shamans usually come to mend, and I'll be interested to see whether a dwarf does the same." } },
      choices = {
        { text = "I've come to mend, Lorelae.", next = "BACK", reply = "The Circle's door will open wider each time you come back to it. A dwarf who mends would be a fine thing to see.", fx = { align = { honor = 1 } } },
        { text = "I've come for what the Circle can offer me.", next = "BACK", reply = "Many come for that, and the Circle gives what it can to those who've given first. Bring us some mending, and the rest will follow.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Not favour, exactly, but the Circle notices who comes to mend and who comes to take, and shamans usually come to mend. Your people have tauren among the Circle's druids, so you'll find friends in Moonglade, and my wares will be waiting when you've earned them." } },
      choices = {
        { text = "I'll earn your wares fairly, like anyone else.", next = "BACK", reply = "That's the right way. Hamuul's students came up the road with the same promise, and now half my ledger is tauren names.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "If the Circle trusts my people, it should trust me now.", next = "BACK", reply = "The Circle trusts the tauren because they've worked beside us, not because of their name. Your own deeds will speak for you soon enough.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "The same way anyone does, by helping the land rather than taking from it. The Timbermaw tunnels, the furbolgs of Felwood, the corruption in the woods, all of it needs mending, and a paladin who spends a season on that work will find my shelves much more generous." } },
      choices = {
        { text = "I'll earn it the right way, through good work.", next = "BACK", reply = "Good work is the only kind the Circle remembers. Start with the Timbermaw, who keep score more closely than I do.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Trust ought to be given, not traded for chores.", next = "BACK", reply = "Perhaps among friends it should be, but the Circle has been betrayed before by those who asked for trust and gave nothing. Mending is how we learn who you are.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "By fighting the things the Circle cannot heal, mostly, the corrupted beasts of Felwood and the cultists who trouble Cenarion Hold in Silithus. The druids would rather mend than kill, but some things are past mending, and the Circle remembers who stood beside it then." } },
      choices = {
        { text = "Then I'll fight where the Circle needs me, and earn it slowly.", next = "BACK", reply = "Slowly is the only way the Circle ever trusts anyone, warrior. I'll be glad to see your name come up in the reports.", fx = { align = { honor = 1 } } },
        { text = "I'll fight for the Circle when it pays. Friendship is a trade.", next = "BACK", reply = "Paid in what the Circle can offer, and no more. I keep no shelf here for sellswords, warrior.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else, Lorelae.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "A little more, perhaps, because a good hunter knows the land as well as any druid, and cares for it as much. But a bad hunter takes too much and leaves the land poorer, and the Circle remembers that too." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "A little more, perhaps, and {pet} speaks well for you, because it's plainly well cared for. The Circle notices such things, and so do I." },
      },
      choices = {
        { text = "I take only what I need. The land deserves that.", next = "BACK", reply = "That's the kind of hunter the Circle welcomes. Bring me a clean hide from Winterspring one day, and I'll show you what the druids make of it.", fx = { align = { light = 1 } } },
        { text = "The wild has plenty. A little extra won't hurt it.", next = "BACK", reply = "A little extra, taken by everyone, is how Felwood began to starve. I'd ask you to think on that.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "The Circle trusts deeds, not banners or faiths, and it remembers both kinds of deed. Heal the sick lands in Felwood, and the druids will speak your name kindly, whatever it is you pray to." } },
      choices = {
        { text = "Then I'll earn it with deeds, in Felwood and beyond.", next = "BACK", reply = "Then the druids will speak your name gladly, whatever banner you march under. Felwood has need of every healer.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I don't need the Circle's trust to do good.", next = "BACK", reply = "No, you don't, and I'd not argue otherwise. Only the Circle remembers kindly, and it's good to be remembered.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "The Circle trusts deeds, and a rogue's deeds are usually done where no one can see them, which makes the trusting harder. Cleanse a songflower in Felwood, though, and the druids will remember who did it, quiet or not." } },
      choices = {
        { text = "Then I'll do my work where the druids can see.", next = "BACK", reply = "That would be a fine thing, and the druids would notice it quickly. A songflower cleansed in daylight speaks for itself.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Deeds done unseen are still deeds, Lorelae.", next = "BACK", reply = "The land feels them even when the druids don't. But trust grows slower in the dark, I'm afraid.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "The arcane borrows from the world and seldom pays it back, and the Circle has watched that debt come due before. A druid's work leaves the land as whole as it found it. That's the only kind of craft I'm trusted to sell." } },
      choices = {
        { text = "There's wisdom in leaving the world whole.", next = "BACK", reply = "There is, and it's the Circle's whole teaching in one sentence. I'm glad to hear a mage say it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Borrowing is how anything great gets built.", next = "BACK", reply = "And how anything great gets broken, too, as the Highborne learned. I hope your debts are smaller than theirs.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "It's been done, I'm told, though not often, and never by talking. Help heal what your craft has harmed, in Felwood and wherever else the land is sick, and the druids may yet forgive the company you keep." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "It's been done, I'm told, though not often, and never by talking, and certainly never with a demon standing at the warlock's elbow in the grove. Help heal what your craft has harmed, in Felwood and wherever else the land is sick, and the druids may yet forgive the company you keep." },
      },
      choices = {
        { text = "Then I'll heal what I can, for the forest's sake.", next = "BACK", reply = "Then the forest will feel it, and the druids will notice in time. They'll grumble about your company all the while, but they'll notice.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Forgiveness is their concern. I'll keep my company.", next = "BACK", reply = "That's your right, and the Circle won't force you. But I hope you'll think on what you carry.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "By serving where the land is hurting most, in Silithus or Felwood or wherever the Circle sends you. I don't care whether you came from Teldrassil or Thunder Bluff, only whether you've stood and done the work, and I keep careful track of who has." } },
      choices = {
        { text = "Trust should be earned in the field. That's right.", next = "BACK", reply = "From a druid, that means something. The day you've done that work, you'll find your name in my ledger, right beside the elders'.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Any druid should have what the Circle has. We're all its children.", next = "BACK", reply = "We are, and the Circle gives freely to its children, in time. But a child who never helps at home learns nothing, druid.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Lorelae?", next = "BACK" },
      },
    },
    dd_honored = {
      lines = {
        { id = "ddh_default", text = "It seems so, and the Circle is slow to trust anyone who isn't a druid, so that means something. Keep doing the work wherever the land is sick, and the elders will remember your name long after you've forgotten theirs." },
      },
      choices = {
        { text = "I'd like to see what you keep for the Circle's friends.", next = "BUSINESS" },
        { text = "I have another question for you, Lorelae.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_honored", when = { reputation = { faction = "Cenarion Circle", min = "honored" } }, text = "The Circle speaks well of you now, from Nighthaven to the edges of Felwood, and I keep the best of what I hold for those it trusts. You have earned your place at our table, friend." },
        { id = "h_shamancl", when = { class = "SHAMAN", faction = "Horde" },
          text = "A shaman of the Horde. The Circle sells its wares to those it trusts, and I've a feeling you'll grow that trust faster than most, since the land already speaks to you." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "Welcome, servant of the Light. The Circle sells its wares to those it trusts, and trust in Moonglade is grown, not bought, so I'll be curious to see what you grow while you're here." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "The Circle's goods are for its friends, warrior, and the Circle has few warriors among them, but the Keeper says friendship is grown, so let us see what you grow." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "You have a hunter's quiet. The Circle has always had friends among your kind, for you take from the wild as the druids do, only what it gives." },
        { id = "h_default", text = "I am Lorelae, and I keep the Circle's supplies in Nighthaven. Most of what I hold is for friends of the Circle, and friendship, as Remulos says, is grown and not bought." },
        { id = "h_cond", when = { race = "NightElf" }, text = "One of our own, come home to the glade. Walk with Elune, {g:brother|sister}, and take your time here." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde. The Circle sells its wares to those it trusts, and trust in Moonglade is grown, not bought, but I'm glad to see what you'll grow." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "Forgive my caution, rogue. The Circle's goods are counted twice a day, and I'm the one who counts them, so I'd ask you to keep your hands where I can see them." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "A mage. Most of what I hold was made by druid hands, without a spark of the arcane in it, and the Circle prefers it that way." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "I'll be courteous, as the Keeper asks, but the Circle's wares are for its friends, and the Circle is slow to befriend anyone who smells of brimstone." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "A druid of the Circle. You're one of ours, and you'll find I keep the Circle's goods for those who've earned its trust, so let's see how far you've come." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A dwarf shaman. The Circle sells its wares to those it trusts, and I'll admit I'm curious how a child of Ironforge earns it." },
      },
      again = {
        { id = "h_again1", text = "Anything else I can help you with? The Circle's memory is long, and so is mine." },
        { id = "h_again2", text = "Yes? Speak, and I'll listen as the glade does." },
      },
      choices = {
        { text = "The Circle trusts me now, it seems.", next = "dd_honored", when = { reputation = { faction = "Cenarion Circle", min = "honored" } } },
        { text = "Show me your goods.", next = "BUSINESS" },
        { text = "What does the Circle sell?", next = "goods" },
        { text = "How does one earn the Circle's trust?", next = "trust" },
        { text = "It's good to be in the glade again.", next = "elf", when = { race = "NightElf" } },
        { text = "Does the Circle trust a priest of the Horde?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Does the Circle trust a rogue at all?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "The Circle prefers goods without the arcane in them?", next = "xmage", when = { class = "MAGE" } },
        { text = "I doubt someone like me could ever win the Circle's friendship.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "How does a warrior grow the Circle's friendship?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Does the Circle trust hunters more than others?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "So how does one earn the Circle's trust?", next = "xdruid", when = { class = "DRUID" } },
        { text = "How does a paladin earn the Circle's trust?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Does the Circle favour shamans?", next = "xhsham", when = { class = "SHAMAN", faction = "Horde" } },
        { text = "Does the Circle favour shamans?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Thank you, Lorelae.", next = "END" },
      },
    },
    goods = {
      lines = {
        { id = "goods_default", text = "Patterns and formulas the druids have shared, mostly, and things the Circle needs made. Most of them I can only offer to those the Circle trusts, and the Circle is slow to trust." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    trust = {
      lines = {
        { id = "trust_default", text = "By helping where the world is sick, in Felwood and Silithus and wherever else the land cries out. The druids remember who came to help, and so do I." },
      },
      choices = {
        { text = "I'll keep that in mind.", next = "BACK" },
      },
    },
    elf = {
      lines = {
        { id = "elf_default", text = "It always is, and the glade knows its own. Stay for the lake at moonrise, if you can spare the time." },
      },
      choices = {
        { text = "I might. Something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I keep the Circle's stores, and I keep every count true." } },
    timbermaw = { { id = "tp_timbermaw", text = "The Timbermaw trade with the Circle now and then, mostly hides for honey. They drive a hard bargain, and they never cheat." } },
    emerald_dream = { { id = "tp_emerald_dream", text = "The druids talk about the Dream as though it's another country. I keep the stores here in this one, and that's enough for me." } },
    everlook = { { id = "tp_everlook", text = "Everlook's goblins sell us winter supplies at a price I'd call robbery if they weren't the only ones who'd make the trip." } },
    _none = { { id = "tp_none", text = "That I couldn't tell you, I'm afraid, and I've kept the Circle's stores for longer than most kingdoms have stood." } },
  },
}
