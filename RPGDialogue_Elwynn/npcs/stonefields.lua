-- The rest of the Stonefield farm, and the Maclure boy across the field.
-- Voices: bibles/bernice.md, bibles/ma_stonefield.md, bibles/billy.md
local P = RPGDialogueAPI:Pack("rpgd.elwynn")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- "Auntie" Bernice Stonefield: a lost necklace, a suspected Maclure, and a pie she resents baking.
-- A widow: her husband's last campaign is in the Goldtooth turn-in.
P:NPC {
  key = "bernice", id = TODO_NPC("\"Auntie\" Bernice Stonefield"), name = "\"Auntie\" Bernice Stonefield",
  bible = "bibles/bernice.md", role = "questgiver", tier = "quest",
  communities = { "goldshire" }, temper = { "proud" }, values = { "honest", "stern" },
  notices = { "craft", "lock_shadow" },
  impression = {
    first = "She guards her kitchen like a fortress and her grudges like heirlooms.",
    third = "{name} met Auntie Bernice Stonefield, a baker with strong opinions about pie crusts and the Maclure family.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Come in, come in, and welcome! There's a pie cooling just for you, and you've earned a slice, and I don't say that to just anyone." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Stay back from the sill, and keep your hands off the pies. I've not decided yet whether you're any better than that Maclure boy." },
    { id = "g_pie", text = "Mind the sill, there's pies cooling, so keep your hands off." },
    { id = "g_necklace", when = { questActive = TODO_QUEST("Lost Necklace") }, text = "Well? Has that Maclure boy confessed yet?" },
    { id = "g_after", when = { questDone = TODO_QUEST("Goldtooth") }, text = "My necklace, safe round my neck where it belongs. You're welcome in this kitchen any time." },
  },

  notice = {
    { id = "n_cook", cat = "craft", when = { profession = "Cooking" },
      text = "A cook! Then you know a pork belly pie wants patience and good boar, and that most folk rush the crust. Don't you rush the crust." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The milk's turned in the jug, and it was fresh this morning, so I'll guess it's you and not the cow. Come in and eat anyway, but I'll do the pouring." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "That Maclure boy took it, and everyone knows it, so your spirits won't change my mind." } },
      choices = {
        { text = "Be sure before you blame, Bernice. Honesty matters.", next = "BACK", reply = "Honesty, is it? I'm being perfectly honest about who I think did it, thank you very much.", fx = { align = { honor = 1 } } },
        { text = "Trust your instinct. You're probably right.", next = "BACK", reply = "Well, I am, and it's nice to hear somebody say it for once. Gramma says I'm too quick, but Gramma's soft.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Not a bit, for a hungry stomach's a hungry stomach, whatever's following it about. But I'll ask you to leave your little friend outside, because the last thing that came into my kitchen uninvited ate half a pie, and that was only Billy Maclure." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Not a bit, for a hungry stomach's a hungry stomach, whatever's following it about. But your friend's already got one foot through my kitchen door and its eye on the cooling pies, so out it goes, because the last thing that came in uninvited was Billy Maclure." },
      },
      choices = {
        { text = "Of course, Auntie. I'll leave it outside.", next = "BACK", reply = "There's a dear, and mind it doesn't eat the chickens. Sit down and I'll cut you a slice.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "It goes where I go, Auntie. It always will.", next = "BACK", reply = "It can sit by the door and behave itself, then, and you'll get no pie for it. Rules are rules.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else, Auntie.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Gramma thinks the Maclures cursed them, and I don't argue with Gramma, but I'll say the soil on our side of the river has gone tired these last few years. If a druid can tell me whether it's a curse or just poor dirt, I'd be glad to know." } },
      choices = {
        { text = "It's tired soil, not a curse. The Maclures aren't to blame.", next = "BACK", reply = "Tired soil? Well, I suppose that's what my husband always said, rest him. Don't tell Gramma I agreed.", fx = { align = { honor = 1 } } },
        { text = "Could be a curse. I'd not put it past a Maclure.", next = "BACK", reply = "I'd not put it past them either. Mind you don't say it near the boy.", fx = { align = { honor = -1 }, affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Need, no, but I'd not say no to someone strong enough to make that Maclure boy think twice about my fence. And the kobolds that took my necklace could do with a lesson too, if you're passing." } },
      choices = {
        { text = "I'll teach the kobolds a lesson, Auntie.", next = "BACK", reply = "That's the spirit, and you'll have a slice of pie for it. Goldtooth, the kobolds call him, and he's got my necklace.", fx = { align = { honor = 1 } } },
        { text = "I'll put a scare into that Maclure boy.", next = "BACK", reply = "Now you're talking sense, though I'd not have you hurt him, mind. Just a fright, so he keeps off my fence.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "For pies, of course, and Billy, the Maclure boy who hangs round my fence, won't stop talking about them. Bring me good meat and I'll bake, though I'll not promise it'll be for him." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "For pies, of course, and Billy, the Maclure boy who hangs round my fence, won't stop talking about them. That {pet} of yours looks well fed, so don't let it near my window when the pie's cooling, mind." },
      },
      choices = {
        { text = "I'll bring you the best boar I can find.", next = "BACK", reply = "Bring it, and I'll make the pie worth it. The Maclure boy can watch.", fx = { align = { honor = 1 } } },
        { text = "I'll bring whatever I catch. Boar's boar.", next = "BACK", reply = "Boar's boar, but some's tougher than others. Bring me a young one if you can.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Everyone who's ever walked past this window has thought about it, and half of them have tried, including Billy Maclure. You'd be the first rogue to resist, and I'd like to see it." } },
      choices = {
        { text = "I'll leave your pie alone, Auntie. You have my word.", next = "BACK", reply = "I'll believe it when I see the pie still there tomorrow. You're welcome to try, though.", fx = { align = { honor = 1 } } },
        { text = "Every pie on a sill is an invitation, Auntie.", next = "BACK", reply = "An invitation, is it? Then I'll be sure to sit by the window with a rolling pin.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Gramma says it would, because she says magic leaves a taste, but Gramma also says the Maclures put curses on our turnips. I'm willing to try it once, if you are." } },
      choices = {
        { text = "Gramma knows best. Bake it the old way, Auntie.", next = "BACK", reply = "Gramma will be pleased, and so will the pie. The old way it is.", fx = { align = { order = 1 } } },
        { text = "Let's try it. Old wives' tales shouldn't stop good bread.", next = "BACK", reply = "Old wives' tales, says you! Well, I'm willing, and if it tastes funny, I'll blame you.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "If they asked, which they won't, and if they meant it, which they wouldn't. I've forgiven plenty in my life, but a family that lets a boy hang about my fence all week is a family that's up to something." } },
      choices = {
        { text = "Forgive first, Auntie. Let them answer to their own hearts.", next = "BACK", reply = "Easy for you to say, dear, it's not your necklace. I'll think on it, though.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Some families earn suspicion. Keep your guard up.", next = "BACK", reply = "I will, and gladly. You've a good head on you, dear.", fx = { align = { light = -1 } } },
        { text = "Let me take this another way, Auntie.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Nothing cruel, mind; I just want the truth, and I want him to say it to my face. If he took it, he can work it off on my farm, and if he didn't, I'll bake him a pie and say I'm sorry, though it'll choke me." } },
      choices = {
        { text = "The truth first, then fair judgement. That's justice, Auntie.", next = "BACK", reply = "That's all I'm asking for, and it's nice to hear somebody say so. Go and find out for me.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "He's only a boy. Let it go, whatever he did.", next = "BACK", reply = "I would, dear, if I knew he'd done nothing. But I'll have the truth first.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { ["not"] = { questDone = TODO_QUEST("Goldtooth") }, class = "PRIEST", faction = "Alliance" }, text = "Oh, a priest at last! Come in and close the door, the bread's rising, and say a word for my necklace while you're at it." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin, here! Well, you're just what this farm needs, because nobody believes me about that Maclure boy, and maybe they'll believe you." },
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Goldtooth") } }, text = "I'm Bernice Stonefield, and everyone calls me Auntie, whether they're kin or not. I bake, I mend, and I keep an eye on that vineyard, all the more since my necklace went missing." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Lost Necklace") },
          text = "My necklace is gone, and that Maclure boy's been hanging round the fence all week. You do the arithmetic." },
        { id = "h_pie", tags = { "news" }, when = { questActive = TODO_QUEST("Pie for Billy") },
          text = "So the thief wants a pie before he'll talk, does he? Fine; bring me good boar meat and I'll bake it, and I'll hate every minute." },
        { id = "h_after_done", when = { questDone = TODO_QUEST("Goldtooth") }, text = "My necklace is back round my neck, and I've not taken it off since, not even to knead. I still keep an eye on that vineyard, mind, out of habit." },
        { id = "h_after", tags = { "news" }, when = { questRecent = { TODO_QUEST("Goldtooth"), days = 3 } },
          text = "A kobold had it, down in the Fargodeep Mine, a kobold! And how it got from my neck to a mine, nobody can tell me, though I have my suspicions." },
        { id = "h_bread", when = { metBefore = true }, text = "The bread rose proper this morning, first time all week, so don't you dare let that door slam." },
        { id = "h_billy_pie", when = { questActive = TODO_QUEST("Back to Billy") },
          text = "There, take the pie to Billy, and tell him it's poisoned. No, don't; tell him it's good. It is good, and that's the worst of it." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "Quick hands, I see, and I've a pie cooling on the sill, so I'll be watching both of them." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "You'd be a mage, then? Could you warm my oven a little faster, dear? The wood's damp, and the bread won't rise without heat." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Big boots, warrior. Wipe your boots, then; I've just swept, and I don't sweep twice for anyone." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Hunter, are you? If you're after good boar, the ones out past the Maclure vines are fattest, and I'd thank you to bring me some." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "A night elf in my kitchen yard! Look at the turnips if you like, but mind the vineyard side, because the Maclures watch this fence like hawks." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "You've the look of someone who doesn't sleep much, dear. Well, sit down anyway; I've fed worse, and I've fed Billy, which is worse than most." },
        { id = "h_dshaman", when = { ["not"] = { questDone = TODO_QUEST("Goldtooth") }, class = "SHAMAN", faction = "Alliance" }, text = "Now, shaman, mind my kitchen, and no, your spirits won't tell me who stole my necklace; I already know." },
      },
      again = {
        { id = "h_again", text = "Talk while I knead; I can do both." },
        { id = "h_again2", text = "Still here? Then make yourself useful and hand me that bowl." },
      },
      choices = {
        { text = "Why keep an eye on the vineyard, Auntie?", next = "maclures" },
        { text = "Tell me about the necklace.", next = "necklace" },
        { text = "What sort of pies are those cooling?", next = "pie" },
        { text = "Billy let slip he dropped it.", next = "billy_slip", when = { heardLine = "billy.s_slip" } },
        { text = "Was the necklace a gift from your husband?", next = "husband", when = { questDone = TODO_QUEST("Goldtooth") } },
        { text = "A gnome could build you a better oven, Auntie.", next = "gnome", when = { race = "Gnome" } },
        { text = "You seem to think I'd steal your pie, Auntie.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Wouldn't a spell spoil the bread somehow?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Do you need a warrior's help on the farm, Auntie?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "What do you want boar meat for, Auntie?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Would you forgive the Maclures, Auntie, if they asked?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "What do you want done about the Maclure boy, Auntie?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Is something wrong with your turnips, Auntie?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Feeding someone like me must bother you, Auntie.", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Who stole your necklace, Auntie Bernice?", next = "xdsham", when = { ["not"] = { questDone = TODO_QUEST("Goldtooth") }, class = "SHAMAN", faction = "Alliance" } },
        { text = "I'll leave you to your baking.", next = "END" },
      },
    },

    maclures = {
      lines = { { id = "m_default", text = "We don't speak to them and they don't speak to us, and it's worked for years. Ask Gramma if you want a sermon on it." } },
      choices = {
        { text = "What did they ever do to you?", next = "maclures_what" },
        { text = "Gramma doesn't seem to agree.", next = "maclures_gramma", fx = { trait = { witty = 1 }, learn = { "maybell_tommy" } } },
      },
    },
    maclures_what = {
      lines = {
        { id = "mw_default", text = "Ask me after supper and ask me again at breakfast. You'll get two answers, and I'll mean both." },
      },
      choices = {
        { text = "That's no answer.", next = "BACK", fx = { trait = { skeptical = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    maclures_gramma = {
      lines = {
        { id = "mg_default", text = "Gramma's earned the right to be wrong. I'll keep the fence; she can keep the sermons." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },

    necklace = {
      lines = {
        { id = "n_default", text = "Not worth much, to anyone but me. It sat round my neck so long I still feel the cold where it was." },
        { id = "n_back", when = { questDone = TODO_QUEST("Goldtooth") },
          text = "It's back now, thanks to you, and it's not leaving this neck again. I sleep in it, so don't you tell anyone." },
      },
      choices = {
        { text = "You seem very quick to blame Billy.", next = "necklace_billy" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    necklace_billy = {
      lines = {
        { id = "nb_default", text = "He's always at our fence, he's a Maclure, and he looks guilty. That's three reasons more than I need." },
      },
      choices = {
        { text = "Looking guilty isn't proof.", next = "BACK", reply = "It isn't, I'll grant you, but it's a fair start. Bring me proof and I'll listen.", fx = { align = { order = 1 }, affinity = -1 } },
        { text = "He does look guilty.", next = "BACK", reply = "Doesn't he, though? I knew I wasn't imagining it.", fx = { align = { order = -1 }, affinity = 1 } },
      },
    },

    pie = {
      lines = {
        { id = "p_default", text = "Boar belly, simmered slow in the right spices, because wild boar's bland until you coax it. And patience, which is the ingredient nobody buys." },
      },
      choices = {
        { text = "Will you teach me?", next = "pie_teach" },
        { text = "I cook too.", next = "pie_cook", when = { profession = "Cooking" } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    pie_teach = {
      lines = {
        { id = "pt_default", text = "Teach you? Watch, and learn by watching; teaching's for people who'll rush the crust the minute I turn my back." },
      },
      choices = { { text = "I'll watch, then.", next = "BACK", fx = { affinity = 1 } } },
    },
    pie_cook = {
      lines = {
        { id = "pc_default", text = "You know it, then: low fire, long wait. A pie that's rushed is a pie that's wasted, and a cook who rushes is no cook of mine." },
      },
      choices = { { text = "Yes, Auntie.", next = "BACK", fx = { affinity = 2 } } },
    },

    billy_slip = {
      lines = {
        { id = "bs_default", text = "Did he, now? Dropped it, off my neck, into his pocket and out at the mine, all by itself, I suppose, the little wretch." },
      },
      choices = {
        { text = "He's only a boy.", next = "BACK", fx = { affinity = -1, trait = { kind = 1 } } },
        { text = "He did get you to bake him a pie.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
      },
    },

    husband = {
      big = true,
      lines = {
        { id = "hu_default", text = "It was his lucky charm, and he said so every time he put it on. Then he went on his last campaign and left it on the peg." },
      },
      choices = {
        { text = "Would you like a prayer said for him?", next = "husband_priest", when = { class = "PRIEST" } },
        { text = "He'd be glad it's back where it belongs.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "I'm sorry.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    husband_priest = {
      lines = {
        { id = "hp_default", text = "I've said all mine, but it would be nice to hear one in a voice that isn't mine. Go on, then, and I'll keep kneading." },
      },
      choices = {
        { text = "Light keep him, wherever the campaign ended.", next = "BACK", reply = "Thank you, dear, that's lovely. He'd have liked you.", fx = { affinity = 3, align = { light = 2 } },
          journal = { first = "Said a prayer for Bernice Stonefield's husband, who never came home from his last campaign. She kept kneading.",
                      third = "{name} prayed for Auntie Bernice's husband in the Stonefield kitchen." } },
        { text = "I didn't know him, Bernice, so the prayer's better from you.", next = "BACK", reply = "That's fair, dear, and I'll say it again tonight. Kneading's prayer enough some days.", fx = { align = { light = -1 } } },
      },
    },
    gnome = {
      lines = { { id = "gnome_l", text = "Could they now? My oven's older than my husband was, and it's never once exploded, which I'm told is more than gnome ovens can say." } },
      choices = {
        { text = "Only the early models.", next = "gnome2", fx = { trait = { witty = 1 } } },
        { text = "Fair. Keep your oven.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    gnome2 = {
      lines = { { id = "gnome2_l", text = "Well, you build me one of the late models and I'll bake you a pie in it, and if the farm's still standing after, I'll bake you two." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I married into the Stonefields, and I've been a widow these years. I bake, and that's the rest of it." } },
    advice = { { id = "tp_ad", text = "Don't rush the crust. It's good advice for more than pies." } },
    maybell_tommy = { { id = "tp_lovers", text = "What about them? There's nothing to tell about them, so why do you ask, and what have you heard?" } },
    kobolds = { { id = "tp_kobolds", text = "Kobolds are thieving little candle-heads, and nearly worse than Maclures." } },
    _none = { { id = "tp_none", text = "I've no idea, but you can ask me about pie." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "I sold pork pies at the Faire one year and came home with an empty basket and a headache from all that music. I didn't go back, but I think of it fondly." } },
    holy_light = { { id = "tp_holy_light", text = "I pray to the Light for patience with that Maclure boy, and some days it comes and some days it doesn't. Today it hasn't, so don't ask me about him." } },
    scourge = { { id = "tp_scourge", text = "I heard the plague up north came in the flour, and I've not looked at a sack the same way since. Mine's from the farm, every grain, and you can tell anybody who asks." } },
  },
}

-- Ma Stonefield: the Brackwells' prize pig has been eating her crop. (Classic: Princess lives at
-- the Brackwell Pumpkin Patch, east beyond the Maclures, with her entourage; the Brackwells are gone.)
P:NPC {
  key = "ma_stonefield", id = TODO_NPC("Ma Stonefield"), name = "Ma Stonefield",
  bible = "bibles/ma_stonefield.md", role = "farmer", tier = "quest",
  communities = { "goldshire" }, temper = { "sharp" }, values = { "stern", "honest" },
  notices = { "trophy", "lock_steed" },
  impression = {
    first = "She says she is not a crier, and I believe her.",
    third = "{name} met Ma Stonefield, whose cabbages are being devoured by the Brackwells' prize sow, Princess.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, there you are, and welcome back! My cabbages and I are both glad to see you, though only I can say so." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hmph. If you're here for the vegetables, there aren't many, and I'll not give the ones that are left to you." },
    { id = "hum_g1", when = { race = "Human" }, priority = 5,
      text = "Elwynn folk! Good, then you'll know a pig in the carrots is no laughing matter, whatever the Brackwells say." },
    { id = "g_field", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") } }, text = "If you're here for the vegetables, there aren't many left. Ask the pig." },
    { id = "g_princess", when = { questActive = TODO_QUEST("Princess Must Die!") }, text = "Is she dead? Is that great sow dead yet?" },
    { id = "g_after", when = { questDone = TODO_QUEST("Princess Must Die!") }, text = "My cabbages thank you, and so do I. Wherever the Brackwells are, I hope they never hear of it." },
  },

  notice = {
    { id = "n_collar", cat = "trophy", place = "before", when = { questReady = TODO_QUEST("Princess Must Die!") },
      text = "Is that her collar, the brass one? Give it here; I'm hanging it over the door." },
    { id = "n_lock_steed", cat = "lock_steed", when = { aura = { 5784, 23161 } },
      text = "If that's your horse with its feet on fire, get it off my cabbages before it burns the lot. Light knows the Maclures will say I did it myself to spite them." },
  },

  start = "hello",
  nodes = {
    dd_escape_ma = {
      lines = {
        { id = "dd_escape_ma_a", text = "I know, and I know who helped, and I know Gramma's been grinning about it since breakfast. A Stonefield and a Maclure, after all these years of feuding over a fence line, and it's my boy that does it." },
      },
      choices = {
        { text = "Love doesn't care about fences, Ma. Let them be happy.", next = "dd_escape_ma2", fx = { align = { light = 1 } } },
        { text = "A feud is a feud. They should have asked first.", next = "dd_escape_ma2", fx = { align = { order = 1 } } },
        { text = "Will you ever speak to the Maclures again?", next = "dd_escape_ma2" },
      },
    },
    dd_escape_ma2 = {
      lines = {
        { id = "dd_escape_ma2a", text = "I'll speak to them when they bring my son home for supper, and not a day before. I'm not a crier, mind, so don't look at me like that, and the cabbages won't weed themselves." },
      },
      choices = { { text = "I'll leave you to them. Something else.", next = "BACK" } },
    },

    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "She's eaten every last cabbage, and that pig's an insult. If your spirits have a word for her, I'll not say no to it." } },
      choices = {
        { text = "I'll deal with the pig fairly, Ma. You'll have your crop back.", next = "BACK", reply = "That's all I'm asking, and I'll be grateful. She's by the Brackwell patch, eating somebody else's cabbages now.", fx = { align = { honor = 1 } } },
        { text = "A pig's a pig. Make bacon of it.", next = "BACK", reply = "Bacon, aye, and the best bacon in Elwynn, I'd wager. Just don't let the Brackwells see you do it.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Spoil it? Not a bit, and I'd thank you for it, for that prize pig is the cause of all my troubles this year. Turn it into a sheep and it'll eat the grass instead of my crop, and the Brackwells will never know the difference." } },
      choices = {
        { text = "I'd sooner catch it and return it properly.", next = "BACK", reply = "That's more decent than I'd manage, I'll admit. Do it however you like, so long as she stays off my field.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A sheep it is. The Brackwells won't miss a pig.", next = "BACK", reply = "Ha! I like the way you think. The Brackwells will never know the difference, I promise.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind, Ma.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Dangerous to my carrots, at least, and her hogs will take a shin off anyone who gets too close. She's the size of a cart, and she's had the run of my field all season, so I'd say she's due." } },
      choices = {
        { text = "I'll put her down and save your field.", next = "BACK", reply = "My carrots will be grateful. Mind her hogs.", fx = { align = { honor = 1 } } },
        { text = "I'll put her down and take her for the inn.", next = "BACK", reply = "Tomas at the inn would be glad of her, and so would I. Just don't tell the Brackwells where she went.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "I'd want it killed any way at all, because that sow's eaten more of my cabbages than my family has, but I'd rather it was done quietly so the neighbours don't talk. Whatever Brackwells are left can think she wandered off." } },
      choices = {
        { text = "I'll kill her openly, Ma. No need for sneaking.", next = "BACK", reply = "Openly, then, and I'll not complain about the talk. Just get it done.", fx = { align = { honor = 1 } } },
        { text = "Quiet's best. Nobody needs to know who did it.", next = "BACK", reply = "I'd want it that way too, and I'll keep my mouth shut. Whoever's left over there can wonder.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Light, no, I'd rather have the pig than have that thing loose among my cabbages. Kill the sow with an honest blade, and leave your friend outside the fence." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Light, no, and your thing's already standing among my cabbages, which is exactly what I didn't want. Kill the sow with an honest blade, and take that creature back outside the fence before the hens stop laying." },
      },
      choices = {
        { text = "I'll use my own hands, Ma. It stays outside the fence.", next = "BACK", reply = "Good. An honest blade's the way I'd want it done, and I'll not look while you do it.", fx = { align = { light = 1 } } },
        { text = "It would make short work of her, Ma. Your loss.", next = "BACK", reply = "My loss I'll live with, so long as I don't have to watch. Keep it outside.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "The feud with the Maclures has, every way it could, and the young ones worst of all, because they've grown up hating folk they've never spoken to. Gramma says it's a waste of good years, and she's right, though I'd never tell her so." } },
      choices = {
        { text = "Then make peace, Ma. The young ones deserve better.", next = "BACK", reply = "And I'd like to see it, but I'm not the one who can make it happen. Maybe the young ones will.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Old wounds run deep. Some things can't be mended.", next = "BACK", reply = "Deeper than the well, and I'll not pretend otherwise. But Gramma keeps hoping, and so do I, a little.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else, Ma.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "They should be, but old Brackwell says Princess is a prize sow and a free creature, and Marshal Dughan won't fine a man over a pig. If there's a law that protects my carrots, I've never heard of it, and believe me, I've asked." } },
      choices = {
        { text = "There should be. A neighbor must answer for his beast.", next = "BACK", reply = "There should, and I've told the Marshal so till I'm blue in the face, and he just laughs and asks after the carrots.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The law can't fix this. Deal with the pig yourself.", next = "BACK", reply = "I'm asking you to do just that, dear. Off you go.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else, Ma.", next = "BACK" },
      },
    },
    hu_farm = {
      lines = {
        { id = "hum_farm", key = true,
          text = "It's always hard, but it's harder with the gnolls in the woods and half the young ones gone to the army or the city. My Tommy Joe would sooner make eyes at a Maclure than pull a turnip, and there's the next generation of Elwynn farming for you." },
      },
      choices = {
        { text = "The Westfall farms had it worse, I hear.", next = "hu_farm2" },
        { text = "I'd like to talk about something else, Ma.", next = "BACK" },
      },
    },
    hu_farm2 = {
      big = true,
      lines = {
        { id = "hum_farm2",
          text = "They did, and I've had Westfall families stop on this road with everything they owned on one cart. I gave them bread and sent them on to the city, and I've wondered since whether the city gave them anything at all." },
      },
      choices = {
        { text = "Elwynn should take them in, Ma. They're our people.", next = "BACK",
          reply = "Easy to say with someone else's barn, but you're not wrong, and I've a loft that's stood empty since the last harvest. Don't you tell the Maclures I said so.",
          fx = { align = { light = 1 } } },
        { text = "Elwynn can barely feed itself. Send them on.", next = "BACK",
          reply = "I told myself the same, and I'll not pretend it wasn't true. It only sits badly when a little one waves at you from the back of the cart.",
          fx = { align = { light = -1 } } },
        { text = "I'll let you get back to the field.", next = "END" },
      },
    },
    hello = {
      lines = {
        { id = "hum_h1", when = { race = "Human" },
          text = "You're from round here, or near enough, because I can tell by your boots. City boots don't last a week in this mud." },
        { id = "dd_escape_ma", tags = { "news" }, when = { questDone = TODO_QUEST("The Escape") },
          text = "My Tommy Joe's gone off with that Maclure girl, and Gramma tells me you had a hand in it. I'll not say I'm happy, but I'll not say I'm surprised, either." },
        { id = "dd_hogger_ma", when = { killed = { name = "Hogger" } },
          text = "With Hogger dead, the gnolls in the woods have gone quiet, and I can work the south field without one eye on the treeline. You've my thanks for that, and I don't give it often." },

        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Bless you, priest, but unless you've a prayer that keeps pigs out of carrots, I've no work for you, but sit, the kettle's on." },
        { id = "h_apaladin", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") }, class = "PALADIN" }, text = "Paladin, please! Can you do anything about a pig? I know it's not your usual work, but she's the size of a cart." },
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") } }, text = "I'm Ma Stonefield, and this is my field, or it was, until the Brackwells' prize pig found it." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Princess Must Die!") },
          text = "Princess, they call her, Princess! She's the size of a cart and eats like a regiment, and she'll have the whole crop by harvest." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Princess Must Die!") },
          text = "She's over at the Brackwell patch, east past the Maclures, with two hogs trailing her like courtiers. Get her before she's hungry again." },
        { id = "h_after", when = { questDone = TODO_QUEST("Princess Must Die!") }, text = "The field's coming back row by row, now that great sow's gone. The Brackwells are sulking about it, but my carrots don't care." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Princess Must Die!"), days = 3 } },
          text = "I pulled my first whole carrot of the season this morning and nearly cried, and I'm not a crier." },
        { id = "h_billy", when = { metBefore = true }, text = "Tommy Joe's mooning by the fence again over that Maclure girl. A Stonefield and a Maclure, I ask you!" },
        { id = "h_roguecl", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") }, class = "ROGUE", faction = "Alliance" },
          text = "You're a sly one, rogue. You could slip into the Brackwell patch and do away with that pig, couldn't you, without anyone the wiser?" },
        { id = "h_lockcl", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") }, class = "WARLOCK", faction = "Alliance" },
          text = "Whatever that is at your heel, keep it out of my field, because I've enough trouble with one beast eating my crop." },
        { id = "h_warcl", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") }, class = "WARRIOR", faction = "Alliance" }, text = "You've a warrior's arm on you! Now you're who I need, because that pig of the Brackwells' won't stop for a pitchfork." },
        { id = "h_magecl", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") }, class = "MAGE", faction = "Alliance" }, text = "Mage, listen. If you can turn a pig into a sheep, I've one in mind, and she's eaten half my field." },
        { id = "h_dshaman", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") }, class = "SHAMAN", faction = "Alliance" }, text = "Oh, shaman! Can your spirits do something about that pig? Princess is eating our whole crop, and I'm not a crier." },
      },
      again = {
        { id = "h_again", text = "I've weeding, and the weeds don't wait, so ask." },
        { id = "h_again2", text = "Quick, before she smells the carrots." },
      },
      choices = {
        { text = "Tommy Joe and Maybell are together now, Ma.", next = "dd_escape_ma", when = { questDone = TODO_QUEST("The Escape") } },

        { text = "You might talk to the Brackwells about their pig.", next = "brackwells" },
        { text = "Ma, what's this I hear about the Brackwells' prize pig?", next = "princess" },
        { text = "The rest of the farm seems busy enough.", next = "farm" },
        { text = "What will you do with the collar?", next = "collar", when = { questDone = TODO_QUEST("Princess Must Die!") } },
        { text = "My pet could deal with her.", next = "hunter", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") }, class = "HUNTER" } },
        { text = "Westfall lost whole farms to the Defias.", next = "farmhand", when = { origin = "human_westfall_farmhand" } },
        { text = "I could ask Princess to leave, the druid's way.", next = "druid", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") }, class = "DRUID" } },
        { text = "Would you really want the pig killed in secret?", next = "xrogue", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") }, class = "ROGUE", faction = "Alliance" } },
        { text = "Something of mine could deal with the Brackwells' pig, Ma.", next = "xlock", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") }, class = "WARLOCK", faction = "Alliance" } },
        { text = "Is the Brackwells' pig really so dangerous, Ma?", next = "xwarcl", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") }, class = "WARRIOR", faction = "Alliance" } },
        { text = "Has anything besides the pig troubled your family, Ma?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Couldn't the Brackwells be made to keep their pig penned?", next = "xapala", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") }, class = "PALADIN" } },
        { text = "Could a mage do anything about the Brackwells' pig, Ma?", next = "xmage", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") }, class = "MAGE", faction = "Alliance" } },
        { text = "Is Princess really eating your whole crop, Ma?", next = "xdsham", when = { ["not"] = { questDone = TODO_QUEST("Princess Must Die!") }, class = "SHAMAN", faction = "Alliance" } },
        { text = "Farming's hard in Elwynn these days, isn't it, Ma?", next = "hu_farm", when = { race = "Human" } },
        { text = "Good luck with the crop.", next = "END" },
      },
    },

    brackwells = {
      lines = { { id = "b_default", text = "Talk to who? Bandits took the pumpkin patch, the Brackwells are gone nobody knows where, and their pig stayed behind to eat my crop." } },
      choices = {
        { text = "Gone where?", next = "brackwells_gone" },
        { text = "Ha. The pig outlasted the family.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
      },
    },
    brackwells_gone = {
      lines = {
        { id = "bg_default", text = "Nobody knows. One week there were Brackwells, the next there were men in red masks. Marshal Dughan says he's looking into it." },
        { id = "bg_manhunt", when = { questDone = TODO_QUEST("Manhunt") },
          text = "Marshal Dughan's men got the one running that patch, they say, but there's still no sign of the Brackwells. I've stopped expecting any." },
      },
      choices = {
        { text = "I'll keep an eye out for them.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 }, learn = { "defias" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK", fx = { learn = { "defias" } } },
      },
    },

    princess = {
      lines = {
        { id = "pr_default", text = "She won first prize at some fair and got a brass collar for it, and it went to her head, then to her belly, and then to my cabbages." },
      },
      choices = {
        { text = "Why does she come here?", next = "princess_why" },
        { text = "She's just a pig.", next = "princess_pig", fx = { trait = { skeptical = 1 } } },
      },
    },
    princess_why = {
      lines = {
        { id = "pw_default", text = "Better than anything on that pumpkin patch, my vegetables are, that's why. I'd be flattered if I weren't starving." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    princess_pig = {
      lines = {
        { id = "pp_default", text = "Just a pig. Go and stand next to her, then come back and say 'just'." },
      },
      choices = { { text = "Fair point.", next = "BACK", fx = { affinity = 1 } } },
    },

    farm = {
      lines = {
        { id = "fa_default", text = "Bernice bakes, Gramma schemes, my boy Tommy Joe moons, and I'm the only one actually farming." },
      },
      choices = {
        { text = "Gramma schemes?", next = "farm_gramma" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    farm_gramma = {
      lines = {
        { id = "fg_default", text = "She hums, and when Gramma hums, somebody's about to be surprised. I keep my head down and my hoe moving." },
      },
      choices = { { text = "Wise.", next = "BACK", fx = { learn = { "maybell_tommy" } } } },
    },

    collar = {
      lines = {
        { id = "c_default", text = "It's over the door. Any Brackwell pig that wanders this way can see it and think twice." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    hunter = {
      lines = {
        { id = "hu_default", text = "Could it? Then set it on her, but mind it doesn't get a taste for my carrots after." },
      },
      choices = { { text = "It prefers pork.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } } },
    },
    farmhand = {
      lines = {
        { id = "fh_default", text = "So I hear, and here's me shouting about a pig. Still, a pig you can kill; bandits, you need the army for, and the army's not coming." },
      },
      choices = {
        { text = "No, it isn't coming.", next = "BACK", fx = { affinity = 1, opinion = { westfall = "abandoned" } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    druid = {
      lines = { { id = "druid_l", text = "Ask her? That pig doesn't listen to the Brackwells, and they feed her. If you can talk sense into her, you're welcome to try, but I've my doubts, and so does the cabbage patch." } },
      choices = {
        { text = "Some beasts can't be reasoned with.", next = "BACK", fx = { trait = { stern = 1 } } },
        { text = "I'll try kindness first.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I farm, and I've farmed since I could hold a hoe. That's the whole of it, and it's enough." } },
    advice = { { id = "tp_ad", text = "Never name a pig. Once you name it, it thinks it owns the place." } },
    maybell_tommy = { { id = "tp_lovers", text = "Tommy Joe? He's mending the east fence, and he's been mending it for months. It must be a very broken fence." } },
    defias = { { id = "tp_defias", text = "The Defias took the Brackwell farm whole, pumpkins, house and all, but they left the pig, which tells you they've got some sense." } },
    _none = { { id = "tp_none", text = "I don't know and I don't care, because I've got a pig to worry about." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Faire tried to buy Princess off us once for their menagerie, and I'd have sold her too, if she'd let anybody near enough to put a rope on her. Now she's eating my cabbages instead." } },
    holy_light = { { id = "tp_holy_light", text = "I've no time for long prayers, so I say a short one to the Light every time I pick up a hoe. It hasn't broken yet, so I reckon it's working." } },
    varian = { { id = "tp_varian", text = "A king's not much use to a farm unless he keeps the roads clear, and this one's been gone so long the roads have noticed. Somebody ought to tell him." } },
  },
}

-- Billy Maclure: Maybell's little brother; accused, hungry, and he dropped it near the mine.
P:NPC {
  key = "billy", id = TODO_NPC("Billy Maclure"), name = "Billy Maclure",
  bible = "bibles/billy.md", role = "child", tier = "quest",
  communities = { "goldshire" }, temper = { "cowardly" }, values = { "witty" },
  notices = { "food", "wonder", "lock_shards" },
  impression = {
    first = "He swore he didn't do it before I'd accused him of anything.",
    third = "{name} met young Billy Maclure, accused of a theft he swears he didn't commit and hungry enough to bargain over it.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's you! I didn't do anything bad since you left, I promise, and if you've got any pie, I'll share, mostly." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "I didn't do it, whatever it is! And I'm not talking to you, because you didn't believe me last time either." },
    { id = "g_kid", text = "I didn't do it, whatever it is, I was here the whole time!" },
    { id = "g_pie", when = { questActive = TODO_QUEST("Back to Billy") }, text = "Is that my pie? Oh, gimme, gimme, gimme, I've been waiting all day!" },
    { id = "g_after", when = { questDone = TODO_QUEST("Goldtooth") }, text = "Told you it wasn't me! I told everybody, and nobody listened." },
  },

  notice = {
    { id = "n_food", cat = "food", when = { profession = "Cooking" },
      text = "You smell like a kitchen; got anything, even a crust? I'm not fussy, I'm a growing boy, Ma says." },
    { id = "n_cat", cat = "wonder", place = "replace", when = { form = "cat" },
      text = "Kitty, a big kitty! Do you eat kobolds, because you should, there's loads of them up at the mine." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 5 } },
      text = "Are those soul shards in your bag? Tommy Joe says they've got real ghosts inside, and I'd trade you a whole pie just to hold one for a minute." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Nothing! I didn't do nothing. Though I am hungry, and there's pie at the Stonefields'. Your spirits wouldn't tell, would they?" } },
      choices = {
        { text = "Tell the truth, Billy. Your ma will find out anyway.", next = "BACK", reply = "She will, she always does, but not if you don't tell her first. Please?", fx = { align = { honor = 1 } } },
        { text = "A little pie never hurt anyone. I won't tell.", next = "BACK", reply = "Really? You're the best! I'll save you a crust.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "You look like you'd do something worse than shout about it, and everybody accuses me of something. I only know where things are, that's all, and if you ever lose something, I'll tell you where it went for a slice of pie." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Everybody accuses me of something, and that thing behind you has been looking at me since you came up as if it already knows what I've done. I only know where things are, honest, and if you ever lose something, you'll know where it went for a slice of pie." },
      },
      choices = {
        { text = "I believe you, Billy. Knowing things isn't stealing.", next = "BACK", reply = "Thank you! Nobody ever believes me, but you do. I'll tell you anything you want for a pie.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Knowing where things go sounds suspicious, Billy.", next = "BACK", reply = "Everybody says that, but I'm only clever. Ask anyone. Well, don't ask anyone.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind, Billy.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Everything, because I'm always out where nobody's looking, and there's a fox that takes the Stonefield eggs every Tuesday. Everybody thinks it's me, but I'm not telling them it's the fox, because then they'd shoot it." } },
      choices = {
        { text = "Tell the truth, Billy, and let the grown-ups sort out the fox.", next = "BACK", reply = "I'll think about it, honest, but not if they shoot the fox. It's a nice fox.", fx = { align = { order = 1 } } },
        { text = "Keep the fox's secret. The grown-ups don't need to know.", next = "BACK", reply = "I knew you'd understand! The fox and me, we're friends now.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "He's a kobold, down in Fargodeep, and he likes shiny things, and he's got Auntie Bernice's necklace. I saw it, only I didn't, because I wasn't there, so don't tell my ma." } },
      choices = {
        { text = "I'll get the necklace back, and I'll keep your secret.", next = "BACK", reply = "You will? And you won't tell Ma? You're the best!", fx = { align = { honor = 1 } } },
        { text = "Tell your ma the truth, Billy, or I will.", next = "BACK", reply = "You wouldn't! Oh, all right, I'll tell her, but not till after supper.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Starving, nearly! Ma says I eat too much, but I don't, I'm just growing, and Auntie Bernice's pie is the best in Elwynn. If you bring her boar meat, she'll make one, and then I'll tell you everything." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Starving, nearly, and Auntie Bernice's pie is the best in Elwynn, so bring her boar meat and then you can ask me anything. Is that your {pet}? Does it eat pie? I'd share, only not very much." },
      },
      choices = {
        { text = "I'll bring the meat, Billy, but the pie's not yours.", next = "BACK", reply = "Oh, all right, but if there's a crust left over, can I have it? Just one?", fx = { align = { honor = 1 } } },
        { text = "Here's a bit of jerky. Now talk.", next = "BACK", reply = "Thanks! All right, all right, here's what I know, but you didn't hear it from me.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Only for a little while, just long enough for everyone to laugh, and then you could turn him back. Pa would say it's wicked, but Pa says everything's wicked when it's about Stonefields." } },
      choices = {
        { text = "Magic isn't for pranks, Billy. It's dangerous.", next = "BACK", reply = "You sound like Pa. Fine, fine, but it would have been funny.", fx = { align = { order = 1 } } },
        { text = "A little prank never hurt anyone. I'll consider it.", next = "BACK", reply = "Really? Oh, please, please do, because a Stonefield going baa at supper would be the funniest thing in all of Elwynn.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Ma makes me, every night, and I always pray for pie, and Ma says that's not a proper prayer. I pray Auntie Bernice stops thinking I'm a thief too, but that one never works either." } },
      choices = {
        { text = "Keep praying, Billy, and tell the truth. Both help.", next = "BACK", reply = "I will, I promise, both of them. Mostly the pie one, though.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Prayers don't fix anything, Billy. Clear your own name.", next = "BACK", reply = "I'm trying, honest! It's hard when you're a Maclure.", fx = { align = { light = -1 } } },
        { text = "I have another question for you, Billy.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Ma would've skinned me, that's why. I was where I wasn't meant to be, by the mine. And nobody believes a Maclure anyway, so what's the point of telling?" } },
      choices = {
        { text = "The truth matters, Billy, even when it gets you in trouble.", next = "BACK", reply = "I know, I know, but it's hard. I'll try, I promise.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Sometimes keeping quiet is the smart thing, Billy.", next = "BACK", reply = "I keep telling Ma! She never listens.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dd_escape_billy", tags = { "news" }, when = { questDone = TODO_QUEST("The Escape") },
          text = "Maybell's gone! Pa's shouting and Ma's crying and I've got her room now, and everybody says you helped her, so I think you're the best person in all of Elwynn." },

        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Are you a priest? Can you tell when someone's lying? Because I'm not, but Auntie Bernice thinks I am." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Are you a paladin? Are you here to arrest me? I didn't do it, honest, I just know who did!" },
        { id = "h_default", text = "I'm Billy Maclure, and everybody at the Stonefields thinks I'm a thief, but I'm not. I just know things." },
        { id = "h_necklace", tags = { "news" }, when = { questActive = TODO_QUEST("Lost Necklace") },
          text = "Auntie Bernice thinks I took her necklace? I didn't! I might know who did, only I can't remember properly, because I'm too hungry to remember." },
        { id = "h_pie", when = { questActive = TODO_QUEST("Pie for Billy") },
          text = "Auntie Bernice makes the best pie in Elwynn, but don't tell my ma I said so. It's pork belly, so get boar meat, good boar meat." },
        { id = "h_tell", tags = { "news" }, when = { questActive = TODO_QUEST("Goldtooth") },
          text = "Goldtooth's got it; I saw, and he likes shiny things. Don't tell anyone I told you, and don't tell anyone I was there." },
        { id = "h_denial", when = { metBefore = true }, text = "I didn't eat the pie, I didn't! Ma says I did, but Ma's wrong, mostly." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A real mage! Can you do the thing where you turn somebody into a sheep? I know a Stonefield who'd look good as a sheep." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Are you a warrior? You could beat up Goldtooth! Only don't tell anyone I said, because I wasn't there." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Are you a hunter? Have you got a boar? I'm not hungry, I'm just asking, because I'm hungry." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "You're a night elf! I didn't take anything, before you ask, and I've never even seen one of your lot before." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "Your bag just moved! I didn't take anything of yours, I swear, and I didn't even look at it." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "I didn't do it! Oh, you're a shaman. Well, I still didn't do it, whatever it was." },
      },
      again = {
        { id = "h_again", text = "What? I'm listening, I'm always listening, that's how I know things." },
        { id = "h_again2", text = "Something else, maybe, only not about the necklace." },
      },
      choices = {
        { text = "I'm not sure you didn't take it, Billy.", next = "sure" },
        { text = "Where were you playing?", next = "mine", when = { any = { { questActive = TODO_QUEST("Goldtooth") }, { questDone = TODO_QUEST("Back to Billy") } } } },
        { text = "Do you have any brothers or sisters, Billy?", next = "maybell" },
        { text = "I'd be scared of kobolds, at your age.", next = "kobolds", when = { any = { { questActive = TODO_QUEST("Goldtooth") }, { questDone = TODO_QUEST("Back to Billy") } } } },
        { text = "I could teach you to lift a purse.", next = "rogue", when = { class = "ROGUE" } },
        { text = "Would you really want a Stonefield turned into a sheep?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Who's Goldtooth, and why should a warrior fight him?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "You look hungry, Billy.", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "I'd guess your ma makes you say your prayers, Billy.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "You never told anyone what you saw, Billy?", next = "xapala", when = { class = "PALADIN" } },
        { text = "What do you know about the animals round the farm, Billy?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Why do you think I'd accuse you, Billy?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "What do you think you didn't do, Billy?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "See you, Billy.", next = "END" },
      },
    },

    sure = {
      lines = { { id = "s_default", text = "I'm a Maclure, and we don't steal from Stonefields; we just don't talk to them, which is different, Ma says." } },
      choices = {
        { text = "That's not an answer.", next = "sure_push" },
        { text = "If your ma says so, Billy.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    sure_push = {
      lines = { { id = "sp_default", text = "It is too an answer, it's a Maclure answer, and you just don't speak Maclure." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { trait = { skeptical = 1 } } } },
    },

    mine = {
      lines = {
        { id = "s_slip", key = true,
          text = "Near Fargodeep Mine, not in it, near it, and I dropped- I mean I SAW the necklace there, and seeing's different." },
      },
      choices = {
        { text = "You dropped it.", next = "mine_caught", fx = { trait = { skeptical = 1 } } },
        { text = "Of course you saw it.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    mine_caught = {
      lines = {
        { id = "mc_default", text = "Saw! I said saw! Don't tell Auntie Bernice, or she'll bake me a pie with nails in." },
      },
      choices = {
        { text = "Your secret's safe, Billy, but only this time.", next = "BACK", reply = "Thanks! I owe you one, maybe two.", fx = { affinity = 2, align = { honor = -1 } } },
        { text = "You should tell her yourself.", next = "BACK", reply = "Me? She'd skin me! Maybe after I'm grown up.", fx = { affinity = -1, align = { honor = 1 } } },
      },
    },

    maybell = {
      lines = {
        { id = "m_river", key = true,
          text = "There's my sister Maybell, and she's at the river again; she's always at the river. I'm not saying anything, I'm just saying." },
      },
      choices = {
        { text = "The river, of all places?", next = "maybell_why" },
        { text = "Leave your sister be.", next = "BACK", fx = { affinity = -1, trait = { kind = 1 } } },
      },
    },
    maybell_why = {
      lines = {
        { id = "mb_default", text = "She says she's counting grapes, but there aren't any grapes at the river, because I checked, twice." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "maybell_tommy" } } } },
    },

    kobolds = {
      lines = {
        { id = "k_default", text = "I'm not. Well, the big one, a bit; he's got a gold tooth and he screams if you go near his candles. Kobolds are weird about candles." },
      },
      choices = {
        { text = "Stay away from the mine, Billy.", next = "BACK", fx = { trait = { kind = 1 }, learn = { "kobolds" } } },
        { text = "Ha! Do it again, Billy.", next = "BACK", fx = { affinity = 1 } },
      },
    },

    rogue = {
      lines = {
        { id = "ro_default", text = "Really? No, Ma would skin me, and so would Maybell, and so would Auntie Bernice, and she's not even my auntie." },
      },
      choices = {
        { text = "Smart lad.", next = "BACK", reply = "Ma says so too, sometimes. Not often, though.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Your loss.", next = "BACK", reply = "Sure, but I like my skin where it is.", fx = { align = { honor = -1 } } },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I'm Billy, and I live at the vineyard, and that's everything, and I didn't do anything." } },
    advice = { { id = "tp_ad", text = "If you're hungry, say you can't remember things. Grown-ups give you pie." } },
    maybell_tommy = { { id = "tp_lovers", text = "Maybell goes to the river a LOT. I'm not saying anything, I'm just saying." } },
    kobolds = { { id = "tp_kobolds", text = "They live in the mines and they like shiny stuff, and candles, which is weird." } },
    _none = { { id = "tp_none", text = "I don't know, I'm just a kid. Ask a grown-up, only not Auntie Bernice." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "At the Faire there's sweets and a fire-eater and a lady who tells fortunes, and she said I'd be rich one day. I didn't take anything, I only listened." } },
    heroes_vigil = { { id = "tp_heroes_vigil", text = "There's an island in the lake with a big stone on it, and you're not supposed to go there because of the wizards. I didn't go there, and I didn't see anything shiny on it either." } },
    scourge = { { id = "tp_scourge", text = "Tommy Joe says the dead in the north come for children who tell fibs. I don't tell fibs, so I'm not worried, not at all." } },
  },
}
