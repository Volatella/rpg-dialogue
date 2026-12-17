-- Highlord Bolvar Fordragon, Stormwind Keep. Voice: bibles/bolvar.md
-- Regent for a ten-year-old king, with a missing king to find and a kingdom to hold.
local P = RPGDialogueAPI:Pack("rpgd.stormwind")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "bolvar", id = TODO_NPC("Highlord Bolvar Fordragon"), name = "Highlord Bolvar Fordragon",
  bible = "bibles/bolvar.md", role = "noble", tier = "major",
  communities = { "stormwind" }, temper = { "steady" }, values = { "lawful", "brave", "honest" },
  likesTone = "blunt",
  spiritSensitive = true,
  prejudice = { class = "WARLOCK", amount = 12, why = "Silver Hand paladin who fought Gul'dan's warlocks and their raised dead in the Second War." },
  notices = { "reputation", "paladin", "lock_armor", "lock_taint" },
  impression = {
    first = "He looks tired in the way only honest men get tired.",
    third = "{name} stood before Highlord Bolvar Fordragon, Regent of Stormwind, who keeps the throne for a king who never came home.",
  },

  greetings = {
    { id = "g_overheard", when = { overheard = "ex_bolvar_katrana" }, text = "You heard Lady Prestor and me on Westfall, I take it. Court business is rarely quiet, though I would rather it were kinder." },
    { id = "hum_g1", when = { race = "Human" }, priority = 5,
      text = "A citizen of Stormwind. You're welcome in the Keep, and I'll ask you to remember that the King's absence is no one's gossip, only the kingdom's grief." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "I fought Gul'dan's warlocks in the Second War, and I've not forgotten what they made of the dead. You stand in this hall because the law allows it, not because I do." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "The Light has given me no reason to trust what you carry, and the war gave me every reason not to. Be brief." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You've served Stormwind well, and I'll not deny it before the court. Still, I'd sleep easier if you laid that craft down." },
    { id = "g_op_argent", when = { gossip = { topic = "argent_dawn", stance = "admire" } }, text = "Lord Rall tells me you favour the Argent Dawn. So do I, quietly, and I'd thank you to keep it quiet, since the Crusade still has friends at court." },
    { id = "g_op_peace_against", when = { opinion = { topic = "peace", stance = "against" } }, text = "I'm told you've no use for peace with the Horde. Keep that sword sharp, then, but point it where I tell you, and not at Theramore's envoys." },
    { id = "g_op_orcs_hate", when = { gossip = { topic = "orcs", stance = "hate" } }, text = "The king tells me you think orcs understand nothing but the sword. I fought them in the Second War, so I won't argue, but I'd thank you not to teach it to a ten-year-old." },
    { id = "g_court", text = "Speak plainly. The court has enough of the other kind." },
    { id = "g_hero", when = { townStanding = { town = "stormwind", min = 55 } }, text = "Ah. I've read your name in more reports than I can count. Good reports, mostly." },
    { id = "g_distrust", when = { townStanding = { town = "stormwind", max = -20 } }, text = "The Watch has spoken of you. Be brief, and be careful." },
    { id = "g_away", when = { away = 14 }, text = "You've been away from the city {away}, and the reports kept coming without you. It's good to see you back in the Keep." },
    { id = "g_away_long", when = { away = { min = 60, levels = 5 } }, text = "You've been gone {away}, and you come back carrying yourself like a veteran. Whatever you faced out there, it seems you met it squarely." },
    { id = "g_word_helped", when = { word = "helped" }, text = "I'm told you've been doing honest work for the city's people these past days. That's the kind of report I'm glad to read." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "Word reached the Keep that someone in the city caught you in a lie. Speak plainly with me, then, because I've no patience left for the other kind." },
  },

  notice = {
    { id = "n_paladin", cat = "paladin", when = { class = "PALADIN", minLevel = 20 },
      text = "A paladin of the Light in my hall. Uther would have liked to see more of you. So would I." },
    { id = "n_hero", cat = "reputation", place = "before", when = { minLevel = 50 },
      text = "Veterans of your kind are rare. Rarer every year. Stormwind is grateful, whether or not it remembers to say so." },
    { id = "n_lock_armor", cat = "lock_armor", when = { class = "WARLOCK", aura = { 687, 696, 706, 1086, 11733, 11734, 11735 } },
      text = "That ward you wear is demon hide, isn't it? I fought beside paladins who'd have drawn steel at the sight of it, and I'll only say that the Light in this chamber can feel it as plainly as I can." },
    { id = "n_lock_taint", cat = "lock_taint", when = { class = "WARLOCK", taint = { min = 30 } },
      text = "There is fel on you, {class}, more than the craft alone leaves, and I can see it in the green at the edges of your eyes. Stormwind needs every hand it has, but I'd ask you to remember whose hand you're feeding." },
  },

  start = "hello",
  nodes = {
    op_jaina = {
      lines = {
        { id = "op_jaina_a", text = "She keeps faith with peace, which isn't always the same thing. Jaina Proudmoore writes that Thrall's orcs want only to be left alone in Durotar, and the loudest voices in the House of Nobles call her a fool for believing it. You've seen more of the world than they have, so what do you make of it?" },
      },
      choices = {
        { text = "Lady Proudmoore is right. Peace with Thrall is worth the risk.", next = "op_jaina_1", fx = { opinion = { jaina = "trust", peace = "for" }, align = { light = 1 } } },
        { text = "The orcs burned this city once. I'd never trust them again.", next = "op_jaina_2", fx = { opinion = { jaina = "naive", peace = "against" }, align = { light = -1 }, trait = { stern = 1 } } },
        { text = "Trust Thrall's word, but keep the scouts out and the walls manned.", next = "op_jaina_3", fx = { opinion = { jaina = "respect", peace = "for" }, trait = { cautious = 1 }, affinity = 2 } },
        { text = "Ironforge remembers Grim Batol, my lord. The orcs owe us blood.", next = "op_jaina_4", when = { race = "Dwarf" }, fx = { opinion = { orcs = "hate", peace = "against" } } },
        { text = "The Light asks mercy even for orcs, my lord.", next = "op_jaina_5", when = { class = "PALADIN" }, fx = { opinion = { orcs = "pity", peace = "for" }, trait = { pious = 1 } } },
        { text = "I'd rather not speak for the kingdom, Highlord.", next = "BACK" },
      },
    },
    op_jaina_1 = {
      lines = { { id = "op_jaina_r1", text = "You and she would get on, and I hope you're both right. I'll keep the garrison ready all the same, because hope has never yet held a wall." } },
      choices = { { text = "Let me ask you something else.", next = "BACK" } },
    },
    op_jaina_2 = {
      lines = { { id = "op_jaina_r2", text = "Plenty in this hall would cheer you for that, and I saw the old city burn, so I don't blame them. But I'd rather not start a war while Westfall is still on fire." } },
      choices = { { text = "Let me ask you something else.", next = "BACK" } },
    },
    op_jaina_3 = {
      lines = { { id = "op_jaina_r3", text = "That's very nearly what I wrote back to her, word for word. You'd make a fair regent, and I wouldn't wish the chair on you." } },
      choices = { { text = "Let me ask you something else.", next = "BACK" } },
    },
    op_jaina_4 = {
      lines = { { id = "op_jaina_r4", text = "They do, and Magni has never let me forget it. If it comes to war again, I'll want every dwarf who feels as you do on the wall beside me." } },
      choices = { { text = "Let me ask you something else.", next = "BACK" } },
    },
    op_jaina_5 = {
      lines = { { id = "op_jaina_r5", text = "It does, and Uther said the same when they filled the camps after the war. He was a better man than most of us, and I try to remember him when the nobles shout." } },
      choices = { { text = "Let me ask you something else.", next = "BACK" } },
    },
    xpt_bolvar = {
      big = true,
      lines = { { id = "xpt_bolvar_default", text = "They matter more than the army would like to admit. The regulars hold the roads and the walls, but it's companies like yours that go into the Deadmines and the Stockade and come back with what we needed to know, and half my reports these days are written by people who never swore an oath to anyone." } },
      choices = {
        { text = "Then the Crown should bring free companies under its banner.", next = "BACK", reply = "I've argued for it at council, and the House of Nobles argued back about the cost. Until they relent, the Crown will pay you in thanks and bounties.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "We fight better without the Crown's leash, Highlord.", next = "BACK", reply = "Perhaps you do, and I'll not pretend the army could do your work. Only remember whose roads you walk on, and whose people you're protecting.", fx = { align = { order = -1 } } },
        { text = "Who were the companies you remember from the Second War?", next = "xpt_bolvar2" },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xpt_bolvar2 = {
      lines = { { id = "xpt_bolvar2_default", text = "Ten men from Lordaeron with a cart and one good bowman held a bridge on the Thandol Span for two days while Lothar's lines reformed, and I never learned most of their names. I think of them whenever someone tells me that wars are won by kings." } },
      choices = {
        { text = "Someone ought to remember their names, Highlord.", next = "BACK" },
      },
    },
    xcl_bwl = {
      big = true,
      lines = { { id = "xcl_bwl_default", text = "The Blackrock orcs have lost their master, and the Dark Irons below them have lost an ally, so for a season the Burning Steppes may be quieter than they've been since the Second War. I'd send men to hold the passes if I had them, but the honest answer is that I'll send letters and hope Lakeshire holds." } },
      choices = {
        { text = "Hold the passes with what you have. The kingdom mustn't overreach.", next = "BACK", reply = "That's the counsel I'd give myself, and the one I'll likely follow. A kingdom that overreaches gives the Horde nothing to do but wait.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Forget the passes. Let free blades clean out the mountain.", next = "BACK", reply = "Free blades are welcome to try, and I'll gladly sign the bounties. But I've buried enough brave fools in the Steppes to know the mountain fights back.", fx = { align = { order = -1 } } },
        { text = "What was Nefarian building up there?", next = "xcl_bwl2" },
      },
    },
    xcl_bwl2 = {
      lines = { { id = "xcl_bwl2_default", text = "The reports from the Spire spoke of dragons bred in strange colours and orcs sworn to him like hounds, and I've no scholar who can tell me what he meant by any of it. Now that you've ended it, I'm content never to find out." } },
      choices = {
        { text = "Some secrets are better left in the ashes, Highlord.", next = "BACK" },
      },
    },
    xcl_onyxia = {
      big = true,
      lines = { { id = "xcl_onyxia_default", text = "Dead, and you saw the end of her, which I couldn't see coming for years, though I sat in the same chamber every day. I've ordered every decree she touched read again, and I'll answer for each one I signed, because the boy will ask me one day and he deserves the truth." } },
      choices = {
        { text = "Answer for it openly, Highlord. The people deserve the whole truth.", next = "BACK", reply = "You're right, and it will cost me, and I'll pay it. A regent who hides his mistakes teaches a boy king to hide his.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Read the old decrees quietly. Shame weakens a throne more than dragons.", next = "BACK", reply = "There's sense in that, and the court would thank you for it. But I'll not have Anduin learn that a throne survives on silence.", fx = { align = { honor = -1 } } },
        { text = "How did no one at court see it?", next = "xcl_onyxia2" },
      },
    },
    xcl_onyxia2 = {
      lines = { { id = "xcl_onyxia2_default", text = "A few nobles grumbled, but grumbling is the court's weather and I'd stopped listening to it. Dragons are patient and their magic is old, though I'll not hide behind that, since I sat closer than anyone." } },
      choices = {
        { text = "No one could have known, Highlord. Don't carry it alone.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "It does, so long as I hold this seat, though the House of Nobles asks what the Alliance owes a people it barely knows. Darnassus answered when we called, and I mean to answer when they do." } },
      choices = {
        { text = "Then I'll hold you to it, Highlord, and so will my people.", next = "BACK", reply = "Do, and I'll be glad of it. A promise that nobody holds you to is only a pleasant sound in a council chamber.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "My people stood alone for ages. We need nobody's oath.", next = "BACK", reply = "I know, and I respect it, and I'll keep my oath all the same. Darnassus may never need us, but it will never find us absent.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "I trust Mathias Shaw, which isn't the same thing, and I've signed orders I'd sooner not have read twice. A kingdom with its king missing can't afford clean hands everywhere, though I pray it keeps them where it can." } },
      choices = {
        { text = "The crown's work should still be honest work, Highlord.", next = "BACK", reply = "It should, and most of it is. The rest I carry, and I'll answer for it when the king comes home to ask.", fx = { align = { honor = 1 } } },
        { text = "Clean hands don't keep a kingdom, Highlord, and Shaw knows it.", next = "BACK", reply = "Shaw would say so too, and he'd be right more often than I'd like. That's exactly why I read every order twice.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Drive them out and they only go deeper, where I can't see them, and SI:7 would rather they stayed in a cellar it already watches. Don't mistake that for approval. The Second War taught every man in this hall what fel magic costs." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Drive them out and they only go deeper, where I can't see them, and SI:7 would rather they stayed in a cellar it already watches. That tolerance does not extend to a demon in this hall, so dismiss it now, before my guards decide the matter for you." },
      },
      choices = {
        { text = "What I keep leashed stays on the battlefield, Highlord, and nowhere else.", next = "BACK", reply = "See that you do. If what you call ever turns on this city, I'll not ask SI:7 to watch the cellar; I'll ask it to close it.", fx = { align = { light = 1 } } },
        { text = "The orcs won a war with that power, Highlord. Stormwind could too.", next = "BACK", reply = "It also cost them their homeland and nearly their souls, and I watched what it did to them at Blackrock. Stormwind will win its wars without it.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Redridge and Duskwood, if you ask me plainly. The orcs in the Redridge hills and whatever stalks the Duskwood roads outnumber the men I can send, and a hunter who can read a trail is worth a squad of guards who can't." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Redridge and Duskwood, if you ask me plainly. That {pet} of yours looks keen enough to follow a worg into Duskwood. Keep it fed and keep it close, and the Light will watch over you both." },
      },
      choices = {
        { text = "I'll go where the roads are worst, Highlord.", next = "BACK", reply = "Then the kingdom owes you, and so do I. Tell Magistrate Solomon in Lakeshire I sent you, and he'll point you at the worst of it.", fx = { align = { order = 1 } } },
        { text = "I hunt for my own reasons, not the crown's.", next = "BACK", reply = "That's your right, and I'll not ask more. But if your reasons take you to Redridge, the people there won't ask what they were.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Less than I should, and mostly at night, when the petitions stop. I pray for King Varian's return and for the strength to carry the boy's crown until then, and some nights I'm not sure which prayer I need more." } },
      choices = {
        { text = "A tired man's prayer is heard as well as any, Highlord.", next = "BACK", reply = "I hope so, for I've little else to give at that hour. Thank you; I'll remember it tonight.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Prayers won't bring the king home. Soldiers and searching will.", next = "BACK", reply = "I've sent both, and I'll keep sending them. But I'll keep praying too, because a regent who stops hoping has no business sitting here.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Every day I sit in this hall, though I'd never say so before the court. A paladin is meant to stand between the weak and the dark, and instead I stand between the nobles and the treasury, which is a darker place than it sounds." } },
      choices = {
        { text = "The kingdom needs a steady hand here more than another sword.", next = "BACK", reply = "I tell myself the same each morning, and some mornings I believe it. Thank you for saying it aloud.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let the court squabble. A paladin belongs where the fighting is.", next = "BACK", reply = "You speak for my heart, and the oath I took when I first held a hammer. But a boy needs a regent more than the field needs one more paladin.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xalt_bolvar = {
      big = true,
      lines = { { id = "xalt_bolvar_default", text = "A {altrace} {altclass} called {alt}, who gave me a plain answer on a day when the court had given me nothing else. I keep a short list of people I'd trust with a hard errand, and that name is on it, so you'll forgive me for hoping you're cut from the same cloth." } },
      choices = {
        { text = "Then I'll try to deserve a place on that list.", next = "BACK", reply = "You've made a good start by asking. Go and keep making it; the list is short, and I'd like it longer.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A borrowed reputation still opens doors. I'll use it.", next = "BACK", reply = "That's honest, at least. Mind you don't spend it faster than you earn your own, because names wear thin.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else, Highlord.", next = "BACK" },
      },
    },
    hu_varian = {
      lines = {
        { id = "hum_varian", key = true,
          text = "I pray for it every morning in the Cathedral, and I have men searching who don't stop to sleep. Until he comes, I hold his kingdom and his son, and I mean to hand back both in better order than I found them, if the Light allows it." },
      },
      choices = {
        { text = "And if he never comes home?", next = "hu_varian2" },
        { text = "Can we turn to something else, Highlord?", next = "BACK" },
      },
    },
    hu_varian2 = {
      big = true,
      lines = {
        { id = "hum_varian2",
          text = "Then Anduin will be king in more than name, and I'll serve him as I served his father, and the people will have to learn to trust a boy. I'd ask you not to put that question aloud in the city, friend, because the fear does more harm than any answer could." },
      },
      choices = {
        { text = "He'll come home. Stormwind's kings don't abandon her.", next = "BACK",
          reply = "I'll take your faith over my fears, and gladly. Keep it for me, on the mornings I can't.",
          fx = { align = { honor = 1 } } },
        { text = "Better to ready the boy than wait on the father.", next = "BACK",
          reply = "Lady Prestor says much the same, in nearly the same words, and I can't fault the sense of it. Still, I'll keep hoping, because the boy does.",
          fx = { align = { honor = -1 } } },
        { text = "I'll take my leave, Highlord.", next = "END" },
      },
    },
    hu_strain = {
      lines = {
        { id = "hum_strain", key = true,
          text = "They are, and I'll not insult them by denying it. Gilneas has shut its wall, Stromgarde keeps to its highlands, and Stormwind still pays the Alliance's debts while Westfall goes hungry, and I sign the orders that make it so." },
      },
      choices = {
        { text = "Then the Alliance carries its share, or we let it go.", next = "BACK",
          reply = "Gilneas and Stromgarde said the same, and look where it left them, alone behind their walls. I'll not have Stormwind join them, but I hear the anger, and it's honest.",
          fx = { align = { order = -1 } } },
        { text = "We hold the Alliance together because nobody else will.", next = "BACK",
          reply = "That's the hard truth of it, and I'm glad to hear a citizen say it without being ordered to. Some nights it's the only reason I sleep.",
          fx = { align = { order = 1 } } },
        { text = "Do you believe in what you sign, Highlord?", next = "hu_strain2" },
      },
    },
    hu_strain2 = {
      lines = {
        { id = "hum_strain2",
          text = "Honestly? I'm told the kingdom can't afford to do otherwise, and the people telling me are better at sums than I am. A soldier learns to trust his quartermaster, friend, though I sometimes wonder whether that's a habit a regent ought to keep." },
      },
      choices = {
        { text = "I'd like to talk about something else, Highlord.", next = "BACK" },
        { text = "I'll take my leave, Highlord.", next = "END" },
      },
    },
    hu_what = {
      lines = {
        { id = "hum_what", key = true,
          text = "Stubborn, short-lived and quarrelsome, and I love them for every bit of it. We've lost two kingdoms in my lifetime and raised one of them again, and I think what makes a human is that we never quite believe a thing is finished." },
      },
      choices = {
        { text = "Let me ask you about something else, Highlord.", next = "BACK" },
        { text = "I'll take my leave, Highlord.", next = "END" },
      },
    },
    hello = {
      narr = {
        { text = "He comes down a step from the throne to meet you, his gauntleted hand rising to his chest in the Silver Hand's salute.", when = { class = "PALADIN" } },
        { text = "He stands at the foot of the throne with one hand resting on the arm of the boy king's chair, and turns from Lady Prestor to face you." },
      },
      lines = {
        { id = "hum_h1", when = { race = "Human" },
          text = "Our people have been asked to bear a great deal, friend: the Second War, the camps' cost, Lordaeron's refugees and now a missing king. I won't pretend it isn't heavy, but I've never known Stormwind to set a burden down halfway." },
        { id = "h_alt_kin", when = { alt = { kin = true }, metBefore = false },
          text = "Forgive me for staring. A {altrace} named {alt} stood in this hall not long ago, and you carry yourself so much like that one that I took you for kin before you'd said a word." },
        { id = "h_alt_higher", when = { alt = { higher = true }, metBefore = false },
          text = "Your name isn't in my reports yet, but there's a {altclass} called {alt} whose name is in a good many of them. You've something of the same look about you, and I hope you'll earn the same kind of reports." },
        { id = "h_alt_back", when = { alt = { days = 30 }, metBefore = true }, cooldown = "5d",
          text = "{alt} came through the Keep a little while ago with news from the roads, and it matched yours so closely that I've begun to think the two of you ride the same circuit. Is there a word between you I ought to know about?" },
        { id = "h_pt_bolvar4", tags = { "news" }, when = { party = { size = 4 } },
          text = "Five of you, armed and walking the Keep as one company. That's how Stormwind was held in the Second War, {name}, by small bands who trusted each other more than they trusted orders, and I'm glad to see it hasn't gone out of fashion." },
        { id = "h_pt_bolvar", tags = { "news" }, when = { party = true },
          text = "You've brought companions to the Keep, I see. Good; I'd rather hear a report from a band who watched each other's backs than from one tired soul who's been riding alone." },
        { id = "h_cl_bwl", tags = { "news" }, when = { cleared = "Blackwing Lair", faction = "Alliance" },
          text = "Nefarian's head hangs at the city gate, and the guards have stopped making jokes about it, which tells me they understand what it means. You were at the top of Blackrock Mountain when he fell, and Stormwind won't forget it." },
        { id = "h_cl_onyxia", tags = { "news" }, when = { cleared = "Onyxia's Lair", faction = "Alliance", questDone = TODO_QUEST("The Great Masquerade") },
          text = "The dragon's head hangs over the city gate where every merchant has to pass beneath it, and I gave the order myself. I want Stormwind to remember how near she came, and how close I let her." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest of the Alliance. The Archbishop's people have been good to this city in a hard year, and I'm glad of every one I see in these halls." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin! It's been too long since I stood with the Silver Hand in the field rather than beside this throne, and I'll confess I look at your armour a little enviously." },
        { id = "h_default", text = "Bolvar Fordragon. I keep the kingdom for King Anduin until his father comes home, or until he's grown. Whichever the Light allows first." },
        { id = "h_new", when = { maxLevel = 15 },
          text = "You're young for this hall, and that's good, because the young still believe the kingdom's worth defending. Don't lose that in Westfall." },
        { id = "h_westfall", when = { thread = { id = "westfall_left", beat = "b3_danuvin" } },
          text = "You've been to Sentinel Hill. Stoutmantle is a better man than this court deserves. Tell him I said so, if he'll hear it from me." },
        { id = "h_varian", when = { minLevel = 30 },
          text = "The king left for Theramore and never arrived. Each morning I look at that empty seat and tell the boy it's only a while longer." },
        { id = "h_masquerade", tags = { "news" }, when = { questDone = TODO_QUEST("The Great Masquerade") }, narr = "He turns a sealed decree over in his hands without breaking the wax.",
          text = "I trusted Lady Prestor's counsel for years, every word of it, and now I'll be reading old decrees for months, looking for her hand in them." },
        { id = "h_solomon", tags = { "news" }, when = { questRecent = { TODO_QUEST("The True Masters"), days = 5 } },
          text = "Magistrate Solomon's evidence from Lakeshire isn't enough to march an army on, and it's too much to ignore, so I'm sending you. Lakeshire deserves an army; it gets my best instead." },
        { id = "h_light", when = { alignment = { axis = "light", min = 50 } },
          text = "There's something steady in you. The Light, or plain decency; on a good day they look the same." },
        { id = "h_skyborne", when = { race = "Skyborne" },
          text = "Your High Order sought out the Kirin Tor, and through them, us. Stormwind keeps its friends. I hope your people find us worth the journey." },
        { id = "h_warm", when = { disposition = { min = 70 } },
          text = "Ah, it's you. Sit, if the guards will let you, because I'd rather hear how the roads really are from someone I trust than read it in a report." },
        { id = "h_cold", when = { disposition = { max = 34 } },
          text = "State your business. I've heard enough about you from the Watch to want this conversation short." },
        { id = "h_guard", when = { origin = "human_city_guard" },
          text = "I know that walk; the Watch teaches it to every recruit who's ever carried a lantern down the Trade District. You traded the halberd for the road, I hear, and the road could use you more than the Watch can." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "Shaw tells me you're one of his, or near enough. I don't ask him how his people do their work, and I trust I'll never need to ask you." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "The Church tells me what's kept under the Slaughtered Lamb, and the Church is not pleased, nor am I. You stand in my hall openly, though, so I'll hear you." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "A warlock, standing openly in the king's hall. I fought your craft in the Second War and buried good men because of it, so say your business plainly." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You again, and once more you've come openly. I respect that much, though I'll not pretend I've made peace with what you are." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter. The kingdom's roads run longer than its soldiers can walk, and I'm grateful for anyone who knows the wilds past Elwynn." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "A druid of the kaldorei in the Regent's hall. Your people's envoys have been unfailingly courteous, and I'd like Stormwind to deserve that courtesy." },
      },
      again = {
        { id = "h_again", text = "Briefly, if you would; the council sits at noon." },
        { id = "h_again2", text = "I have a moment, for once, so let's use it." },
      },
      choices = {
        { text = "How fares the young king, Anduin?", next = "bv_anduin" },
        { text = "Westfall seems left to fend for itself.", next = "westfall" },
        { text = "What do you make of Lady Prestor?", next = "prestor" },
        { text = "The Church seems to have the crown's ear.", next = "church", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "Stormwind took my family in, after Lordaeron.", next = "refugee", when = { origin = "human_lordaeron_refugee" } },
        { text = "There's still no word of King Varian, I take it.", next = "varian" },
        { text = "I don't know how you bear the regency, Highlord.", next = "bear" },
        { text = "I'm a soldier, Highlord, and I'm yours to send.", next = "soldier", when = { class = "WARRIOR" } },
        { text = "Ironforge stands with Stormwind, Highlord.", next = "ironforge", when = { race = "Dwarf" } },
        { text = "My people lost Gnomeregan. Will Stormwind help take it back?", next = "gnomeregan", when = { race = "Gnome" } },
        { text = "Why should the kaldorei trust Stormwind, Highlord?", next = "kaldorei", when = { race = "NightElf" } },
        { text = "The High Order sent me to learn what Stormwind is.", next = "highorder", when = { race = "Skyborne" } },
        { text = "Dalaran's mages could help this kingdom more than they do.", next = "dalaran", when = { class = "MAGE" } },
        { text = "I speak to the spirits of the earth, Highlord.", next = "shaman", when = { class = "SHAMAN" } },
        { text = "Do you trust SI:7's methods, Highlord?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Where would a hunter serve the kingdom best, Highlord?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Why does the crown tolerate what gathers beneath the Lamb, Highlord?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Do you ever find time to pray, Highlord?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Do you miss the field, Highlord?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Does Stormwind truly mean to stand by the night elves, Highlord?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Onyxia is dead, Highlord. I was there in her lair.", next = "xcl_onyxia", when = { cleared = "Onyxia's Lair", faction = "Alliance", questDone = TODO_QUEST("The Great Masquerade") } },
        { text = "Nefarian is dead. What becomes of Blackrock Mountain now?", next = "xcl_bwl", when = { cleared = "Blackwing Lair", faction = "Alliance" } },
        { text = "Do small companies like ours still matter to Stormwind, Highlord?", next = "xpt_bolvar", when = { party = true } },
        { text = "Have you met someone like me before, Highlord?", next = "xalt_bolvar", when = { alt = true } },
        { text = "Will King Varian come home, Highlord?", next = "hu_varian", when = { race = "Human" } },
        { text = "Our people are tired, Highlord. The Alliance asks too much.", next = "hu_strain", when = { race = "Human" } },
        { text = "What are humans, at heart, Highlord?", next = "hu_what", when = { race = { "Dwarf", "Gnome", "NightElf" } } },
        { text = "I'll take my leave, Highlord.", next = "END" },
      },
    },
    bv_anduin = {
      lines = {
        { id = "bva_default", narr = "The Highlord's stern face eases for a moment.", text = "He is ten years old and sits a throne made for a grown man, and he does it with more grace than half the nobles who bow to him. He asks after his father every morning. I have yet to give him an answer worth hearing." },
      },
      choices = {
        { text = "What do you tell him?", next = "bv_an_tell" },
        { text = "Is he being taught to rule?", next = "bv_an_taught" },
        { text = "Tell him the truth, however hard it is.", next = "bv_an_truth", fx = { align = { honor = 1 } } },
        { text = "Let the boy keep his hope. Lie if you must.", next = "bv_an_hope", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    bv_an_tell = {
      lines = {
        { id = "bvat_default", text = "That his father's ship has not been found, and that Stormwind's best are searching still. Both of those things are true. What I do not tell him is how long it has been since the searching turned up anything at all." },
      },
      choices = {
        { text = "That must weigh on you, Highlord.", next = "BACK", reply = "It does. But I would rather carry it than set it on a boy's shoulders.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    bv_an_taught = {
      lines = {
        { id = "bvan_default", text = "Archbishop Benedictus sees to his letters and his prayers, and I see to his history and his sword arm, though he would much rather read than fence. Lady Prestor has taken a great interest in his schooling as well. The court finds her most helpful." },
      },
      choices = {
        { text = "A gentle king is no bad thing.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    bv_an_truth = {
      lines = {
        { id = "bvatr_default", text = "You speak as Uther would have, and I have heard his voice in my own head more than once. Perhaps you are right. A king who learns that the world can be cruel at ten may be a wiser one at thirty." },
      },
      choices = {
        { text = "Or a harder one. Go gently, Highlord.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    bv_an_hope = {
      lines = {
        { id = "bvah_default", narr = "His jaw tightens.", text = "I will not lie to my king, however young he is. But I will choose which truths he hears today and which can wait until tomorrow. That is the whole art of a regent, I am learning." },
      },
      choices = {
        { text = "That's fair, Highlord.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    westfall = {
      big = true,
      narr = "He glances toward Lady Prestor at the council table before he answers.",
      lines = {
        { id = "t_westfall", key = true,
          text = "I know what they say out there. The kingdom is stretched thinner than any of us would like, and my council urges patience. I mislike it." },
      },
      choices = {
        { text = "Then send them help.", next = "help", fx = { opinion = { westfall = "abandoned" }, align = { honor = 1 } } },
        { text = "Patience is wise, Highlord, however much it chafes.", next = "BACK", reply = "It is, so my councillors keep telling me, and I know a kingdom cannot spend what it does not have. Still, patience comes easier in a palace than on a burning farm, and I try never to forget that.", fx = { opinion = { westfall = "patience" }, affinity = 1, align = { order = 1 } } },
      },
    },
    help = {
      lines = {
        { id = "hp_default", text = "I can't empty the city's garrison into the fields on a feeling. I need proof of who leads them, and where. Bring me that, and I'll have something to argue with." },
      },
      choices = {
        { text = "I'll find it.", next = "BACK", fx = { affinity = 2, trait = { brave = 1 } } },
        { text = "Proof won't feed Westfall.", next = "BACK", fx = { affinity = -1, trait = { stern = 1 } } },
      },
    },
    varian = {
      lines = {
        { id = "v_default", text = "None I can share. Lady Prestor advised that the crown pass to Anduin, to keep order, and it has kept order, but it hasn't brought his father home." },
      },
      choices = { { text = "I hope he returns.", next = "BACK", fx = { affinity = 1 } } },
    },
    bear = {
      big = true,
      narr = "He looks past you to the boy on the throne, who is swinging his heels against the legs of the great chair.",
      lines = {
        { id = "b_default", text = "I bear it by not acting on suspicion, and not breaking faith with the people who serve. Some days that's all a regent has, and it has to be enough." },
      },
      choices = {
        { text = "It's more than most have.", next = "BACK", reply = "Perhaps it is. I'll take that, and hold to it on the hard days.", fx = { affinity = 2, align = { order = 1, light = 1 } } },
        { text = "Faith alone won't stop a knife in the dark, my lord.", next = "BACK", reply = "No, and I've guards at every door for that reason. But if I start eyeing every page and cook in this Keep as an assassin, Anduin will learn to do the same, and I'll not teach him that.", fx = { align = { light = -1 } } },
        { text = "Sometimes suspicion is enough.", next = "suspicion", fx = { trait = { skeptical = 1 } } },
        { text = "You can tell me what it really costs you, Highlord.", tag = "Persuade", next = "bear_true",
          check = { pass = { any = { { disposition = { min = 65 } }, { class = "PRIEST" }, { townStanding = { town = "stormwind", min = 55 } } } } },
          fail = { next = "bear_closed", fx = { affinity = -1 } } },
      },
    },
    bear_true = {
      big = true,
      narr = "He steps to the side of the dais, out of earshot of the boy, and lowers his voice.",
      lines = {
        { id = "bt_default", text = "Sleep, mostly. I sit up with the boy until he drops off, and then I sit up with the reports, and some nights I put my sword on the table just to remember I used to know what to do with my hands." },
        { id = "bt_patience", text = "And patience. My council tells me patience is strength, and I've said it to the court so often it sounds like my own voice, though some nights I wonder whether it's only patience after all." },
        { id = "bt_priest", when = { class = "PRIEST" },
          text = "You asked as a priest would, so I'll answer as a man would at confession: I pray every night that I'm keeping the kingdom and not just keeping the chair warm, and I don't always hear an answer." },
      },
      choices = {
        { text = "You're keeping more than a chair, my lord.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Then trust your own voice more than your council's.", next = "BACK", fx = { trait = { skeptical = 1 } } },
        { text = "Thank you for telling me.", next = "BACK" },
      },
    },
    bear_closed = {
      lines = {
        { id = "bc_default", text = "What it costs me is my own affair, and I'll thank you not to make a confessor of yourself in the king's hall. The kingdom is your business here, and the man holding it is not." },
        { id = "bc_default2", text = "I appreciate the concern, I'm sure, but a regent who shares his doubts with every visitor soon has a court full of them. Ask me about the kingdom instead." },
      },
      choices = {
        { text = "Of course, Highlord.", next = "BACK" },
        { text = "Then I'll ask about the kingdom.", next = "BACK" },
      },
    },
    prestor = {
      narr = "He glances to where Lady Prestor stands beside the throne, and she inclines her head to him.",
      lines = { { id = "pr_default", text = "Her counsel has kept this city steady through a hard few years, and there's no sharper mind on the council. Some find her cold; I find her useful, and a regent needs useful more than warm." } },
      choices = {
        { text = "Useful to whom?", next = "BACK", fx = { trait = { skeptical = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    church = {
      big = true,
      lines = { { id = "ch_default", text = "His Grace has my ear whenever he wants it, and the Cathedral's doors are the one thing in this city nobody argues about. Pray for the king, both of them, if you would." } },
      choices = {
        { text = "I pray for them every day.", next = "BACK", narr = "He bows his head to you, briefly, the way he would to a priest of the Cathedral.", reply = "Every day? That's more than half this court does for them. Thank you, and the Light keep you.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Prayers won't bring a king home, my lord.", next = "BACK", reply = "No, but they keep me on my feet while the searching goes on. I'll not apologise for leaning on them.", fx = { align = { light = -1 } } },
        { text = "Pray for the people outside the walls too.", next = "church_outside" },
      },
    },
    church_outside = {
      lines = { { id = "co_default", text = "Especially for them. They need it more, and they get less of everything else. Tell the Archbishop I said so; he'll pretend to be surprised." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    refugee = {
      lines = { { id = "rf_default", text = "Then you know what it is to have a home taken and another one offered. I hope Stormwind has been a good one, and if it hasn't, tell me, because I'd rather hear it from you than from a riot." } },
      choices = { { text = "It has, Highlord.", next = "BACK", fx = { affinity = 2, standing = { stormwind = 1 } } } },
    },
    suspicion = {
      lines = { { id = "s_default", text = "Then show me. I'm not a stubborn man but a careful one, and the difference matters, in this chair." } },
      choices = { { text = "Understood.", next = "BACK" } },
    },
    soldier = {
      big = true,
      lines = {
        { id = "so_default", text = "Everywhere at once, which is the trouble. The army I have is spread from Lakeshire to Darkshire, Westfall has a militia of farmers, and I sign every posting knowing it leaves a hole somewhere else." },
        { id = "so_dwarf", when = { race = "Dwarf" },
          text = "A dwarf offering Stormwind a sword arm, unasked, and I'll not refuse it. The army I have is spread from Lakeshire to Darkshire, and every posting I sign leaves a hole somewhere else." },
      },
      choices = {
        { text = "Then send me where the hole is worst.", next = "soldier_where" },
        { text = "I'll go where the crown sends me, Highlord.", next = "BACK", reply = "Good. Report to the barracks, and I'll make sure the orders are worth following.", fx = { affinity = 2, align = { order = 2 } } },
        { text = "I'll go where people need me, orders or not.", next = "BACK", reply = "I'd rather you did both, but I'll not fault you for that. Just remember that orders are often how the people who need you get help at all.", fx = { align = { order = -2 } } },
        { text = "Let me ask you about something else, Highlord.", next = "BACK" },
      },
    },
    soldier_where = {
      lines = { { id = "sw_default", text = "Westfall, if you ask my conscience, and Redridge, if you ask General Jonathan. The council asks me to wait on both, and I've waited longer than I like; a soldier who goes without waiting may do more good than I can." } },
      choices = {
        { text = "Then I'll go without waiting.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "Who on the council counsels waiting?", next = "prestor" },
      },
    },
    ironforge = {
      big = true,
      lines = { { id = "if_default", text = "It always has. When Stromgarde walked away from the Alliance and Gilneas shut its gate, King Magni kept his word, and every dwarf who walks this hall reminds me what that word cost Ironforge." } },
      choices = {
        { text = "And Theramore? Does Lady Proudmoore keep faith with Stormwind?", next = "op_jaina" },
        { text = "What did it cost us?", next = "ironforge_cost" },
        { text = "An alliance is only worth the oaths kept in it.", next = "BACK", reply = "Exactly so, and Ironforge has kept every one. I'll not forget it while I sit in this hall.", fx = { affinity = 1, align = { honor = 2 } } },
        { text = "Ironforge keeps faith, but it minds its own halls first.", next = "BACK", reply = "Their own halls first, and then ours, and that's more than most kingdoms managed. I'll take that bargain gladly.", fx = { align = { honor = -1 } } },
      },
    },
    ironforge_cost = {
      lines = { { id = "ic_default", text = "Dwarven blood at Grim Batol and on Lordaeron's fields, and dwarven masons' marks on the footings of this very Keep. I'd thank Magni in person if the regency let me leave the Keep for a week." } },
      choices = { { text = "I'll tell him so.", next = "BACK", fx = { affinity = 1 } } },
    },
    gnomeregan = {
      lines = { { id = "gn_default", text = "I'd like to promise that, and I won't, because I'd be lying to you. Mekkatorque has asked, and the kingdom hasn't the soldiers to spare for a city full of radiation and troggs; it shames me to say it plainly, but you deserve it plainly." } },
      choices = {
        { text = "Then we'll take it back ourselves.", next = "gnomeregan_alone" },
        { text = "Plain words help nobody. We need soldiers.", next = "BACK", fx = { affinity = -1, trait = { stern = 1 } } },
      },
    },
    gnomeregan_alone = {
      lines = { { id = "ga_default", text = "If any people could, it's yours. When the day comes, tell Mekkatorque Stormwind will send what it can, and I'll make sure that's more than a letter." } },
      choices = {
        { text = "I'll hold the kingdom to that.", next = "BACK", reply = "Please do, and loudly, at every council you can. I'd rather be reminded than forgetful.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "We'll manage without Stormwind's letters.", next = "BACK", reply = "That I believe, and I admire it. But the offer stands, and it'll stand whether you take it or not.", fx = { align = { order = -1 } } },
      },
    },
    kaldorei = {
      big = true,
      lines = { { id = "ka_default", text = "You shouldn't, not yet, not on my word alone. Your people bled at Mount Hyjal beside ours, and since then we've sent letters to Darnassus and very little else; I'd rather you judged us by what we do in Ashenvale than by anything I say in this hall." } },
      choices = {
        { text = "Then do something in Ashenvale.", next = "kaldorei_ash" },
        { text = "Hyjal was enough. I'll trust you.", next = "BACK", reply = "Then I'll work to deserve it. Tell your people Stormwind remembers Hyjal, even if our letters have been few.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "I'll trust Stormwind when it earns it.", next = "BACK", reply = "That's fair, and I'd say the same in your place. We'll try to earn it, one honest letter at a time.", fx = { align = { order = -1 } } },
      },
    },
    kaldorei_ash = {
      lines = { { id = "kas_default", text = "Ashenvale is half a world from Stormwind, and the orcs there are Thrall's, which makes every soldier I send a question for the council. Tell your Sentinels I know their names, if nothing else, and that I mean to do better." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    highorder = {
      lines = { { id = "ho_default", text = "Then learn us as we are, the empty throne included. The Kirin Tor vouched for your High Order, and in this court that still carries weight, though I'll admit I know less about your people than I'd like." } },
      choices = {
        { text = "What would you like to know?", next = "highorder_ask" },
        { text = "I had something else on my mind, Highlord.", next = "BACK" },
      },
    },
    highorder_ask = {
      lines = { { id = "hoa_default", text = "Only what you'd tell a friend: whether your people came to us out of need or out of choice. I ask because Stormwind has been both kinds of ally, and the second kind lasts longer." } },
      choices = {
        { text = "Need brought us. Choice will keep us.", next = "BACK", reply = "That's the best answer I've heard in a year of asking, and I mean to repeat it at the next council, with or without your leave.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "Need, plainly. We go where we must.", next = "BACK", reply = "Honest, and I thank you for it. Need is a sound foundation, if we build on it carefully.", fx = { align = { honor = -1 } } },
      },
    },
    dalaran = {
      lines = { { id = "da_default", text = "Dalaran is still half a ruin, and the Kirin Tor are rebuilding it and slow to open their gates. The Mage Quarter here does what it can, but I've stopped asking Dalaran for more than its prayers." } },
      choices = {
        { text = "They should open those doors.", next = "dalaran_doors" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    dalaran_doors = {
      lines = { { id = "dd_default", text = "Perhaps. They opened them once, to the Scourge, without meaning to, and I can't blame them for being careful now. Can you?" } },
      choices = {
        { text = "Caution is how a kingdom survives.", next = "BACK", reply = "It is, and I learned that the hard way at Lordaeron. Dalaran has earned its caution.", fx = { align = { order = 1 } } },
        { text = "Caution is how a kingdom dwindles.", next = "BACK", reply = "Sometimes, and I fear for theirs. But better a smaller Dalaran than another Scourge in its halls.", fx = { align = { order = -1 } } },
      },
    },
    shaman = {
      lines = { { id = "sh_default", text = "Do you? Then you're the first I've met who wasn't an orc, and I'll confess the word still makes the old soldiers in this hall reach for their swords. Tell me what the earth says, and I'll decide what I think of it." } },
      choices = {
        { text = "It says it's tired of war.", next = "shaman_tired" },
        { text = "It says nothing to men who reach for swords.", next = "BACK", fx = { affinity = -1, trait = { witty = 1 } } },
      },
    },
    shaman_tired = {
      lines = { { id = "st_default", text = "Then the earth and I agree on something. If Ironforge vouches for you, so will I; just keep the drums out of the Keep." } },
      choices = { { text = "I'd like to talk about something else, Highlord.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "I've had little thanks since I took the regency and less that I believed, so I'll take yours as honestly meant. It belongs to the men on the walls as much as to me." },
        { id = "s2", text = "That's kindly said, and plainly, which is rarer in this hall than you'd think. I'll remember who said it when the petitions pile up." },
        { id = "s3", text = "Praise from one who carries the Light's hammer weighs more with me than the whole court's applause, {g:brother|sister}. I thank you for it." },
      },
      fail = {
        { id = "f1", text = "I hear a dozen speeches like that before noon, and every one of them ends in a request for land or a title. Spare me the rest and tell me what you came for." },
        { id = "f2", text = "Save the fine words for the House of Nobles, who feed on them. A regent who believes his flatterers will lose the kingdom he's keeping, and I don't mean to lose this one." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Hah! It's been a long year since anyone in this keep dared speak to me like a sergeant in the mess tent, and I'd forgotten how much I missed it. You've nerve, and Stormwind has need of nerve." },
        { id = "s2", text = "You've a soldier's tongue, and I was a soldier long before I was a regent, so I'll not pretend it stings. Stand closer and say the rest, because it's the first honest thing I've heard today." },
      },
      fail = {
        { id = "f1", text = "You mistake my patience for softness, and men have made that mistake on the field and not lived to correct it. Mind your tongue before the king, {class}." },
        { id = "f2", text = "I hold this throne for a boy who's lost his father, and I'll not have it mocked in front of him. Say something worth my time or leave the hall." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "You press hard, and I'll grant there's weight behind it. I'll not yield the point, but I'll hear it argued, which is more than I meant to give you when you walked in." },
        { id = "s2", text = "I've stood against worse than you, though I'll own that few of them looked me in the eye while they did it. Very well, you have my attention, so use it carefully." },
      },
      fail = {
        { id = "f1", text = "I fought the Horde through the Second War, and I've buried better threats than yours. Take your hand from your weapon, or the royal guard will take it for you." },
        { id = "f2", text = "Whoever threatens the regent in the king's own hall is a fool or an assassin, and I've no time for the one and a cell in the Stockade for the other. Decide which you are, and quickly." },
      },
    },
  },
  blurts = {
    { id = "bl1", text = "SI:7 has never found a plank of the King's ship, nor a body, nor a ransom note. I've told no one outside this hall, and I'd thank you to forget it." },
    { id = "bl2", text = "The Stockade's riot is led by a Defias named Bazil Thredd, and someone at court keeps telling me to leave him be. I've not yet learned who started that advice." },
    { id = "bl3", text = "Theramore has asked for soldiers against the black dragon in Dustwallow Marsh, and the House of Nobles has voted every request down. I sign the refusals with a heavy hand." },
  },
  alignment = { light = 1 },
  confides = {
    { id = "cnf_1", text = "The guard rotation at the Stockade changes at the second bell, and for a quarter of an hour the inner gate is held by two men. Thredd's rioters know it too, which is why I've ordered it doubled, and why the order keeps going astray." },
    { id = "cnf_2", text = "Gryan Stoutmantle has asked for soldiers eleven times, and I have signed four of those requests myself. Somewhere between my desk and the barracks, every one of them was lost." },
    { id = "cnf_3", text = "The Keep's treasury pays the House of Nobles' debts before it pays the city's soldiers, by an old law nobody has troubled to change. If you wonder why the Army is thin, begin there." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "I think you're the sort of {class} the Alliance was built on, in the days before it was all treaties and tariffs. You do the work in front of you and don't wait to be thanked." },
      { id = "rg_2", text = "I spend my days among men who speak a great deal and do little, so you'll forgive me if I find you a relief. You've never once asked me for anything you hadn't earned." },
      { id = "rg_earned", when = { fondness = "earned" }, text = "You've done this city more good than half the lords who sit in the Keep, and I've seen the reports to prove it. I don't forget that, {name}." },
      { id = "rg_light", when = { alignment = { axis = "light", min = 30 } }, text = "The Light is on you, plain as dawn on a shield. I knew men like that in the Silver Hand, and I trusted every one of them with my life." },
      { id = "rg_order", when = { alignment = { axis = "order", max = -30 } }, text = "You keep your own counsel and answer to no one, and as Regent I ought to mind that more than I do. As an old soldier, I find I rather understand it." },
    },
    confide = {
      { id = "cf_1", text = "I never wanted the Regency, and I've drafted the letter giving it up more than once. Every time, I think of the boy and put it back in the drawer." },
      { id = "cf_2", text = "I sleep badly since the King's ship was lost, and I've taken to walking the walls before dawn. The guards have stopped saluting, because they know I'd rather be left with my thoughts." },
      { id = "cf_3", text = "There are days when the council's counsel feels like a fog I can't see through, and I come away agreeing to things I'd have refused that morning. I put it down to weariness, but I've begun to wonder." },
    },
    trust = {
      { id = "tr_1", text = "Trust General Jonathan; he has never told me a comfortable lie in twenty years. And trust the Archbishop, who would sooner lose his mitre than his honesty." },
      { id = "tr_2", text = "Mathias Shaw, for the things he knows, though not always for the things he tells you. SI:7 serves the crown, and it serves it in its own way." },
      { id = "tr_3", text = "The provinces, more than the Keep. Solomon and Stoutmantle write to me in plain words about plain troubles, and a man who asks for help is rarely the one who'll knife you." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the House of Nobles, {name}. They've money tied up in Westfall's ruin, and they don't care to see it cleared before they've had their return." },
      { id = "wo_2", text = "Watch the Stockade, and anyone who tells you it's best left as it is. A riot left alone becomes a garrison, and a garrison becomes an army." },
      { id = "wo_3", text = "Watch for the Scourge's agents in the north, and for anyone preaching that the Light has abandoned us. Despair is how Lordaeron fell, long before the walls did." },
    },
    worries = {
      { id = "wy_1", text = "I worry that I'm keeping a throne warm for a king who won't return, and that the boy will grow up in a court that taught him only to wait. That isn't what Varian would want for him." },
      { id = "wy_2", text = "I worry that Lordaeron's fate is waiting for us too, and that we're too busy counting coin to see it coming. I saw a great kingdom die once, and it began with exactly this sort of quarrelling." },
      { id = "wy_3", text = "I worry that I've grown too used to the word patience. It's on my lips in every council, and some nights I can't remember when I first started saying it." },
    },
    hopes = {
      { id = "hp_1", text = "I hope to hand Varian his crown back, and then go home to a quiet chapel and pray for a month without anyone asking me to sign a thing." },
      { id = "hp_2", text = "I hope Anduin grows into a better king than any of us deserve. He has his father's courage and his mother's heart, and if the court doesn't spoil him, he'll be remarkable." },
      { id = "hp_3", text = "I hope to see the Silver Hand stand together again, not as it was, but honest and whole. Uther would have wanted that more than any statue." },
    },
    favor = {
      { id = "fv_1", text = "Look in on the boy when you're in the Keep. He hears too much and is told too little, and a friendly face who isn't paid to be here would do him good." },
      { id = "fv_2", text = "If you're in Westfall or Redridge, carry back what you see with your own eyes and bring it straight to me. I'm told a great deal, and I've stopped being sure how much of it is true." },
    },
    friendship = {
      { id = "fr_1", text = "I do, {name}. A regent has many servants and fewer friends than you'd think, and I count you among the few I'd trust at my back." },
      { id = "fr_2", text = "Aye, and I'll say it plainly, since I say so little plainly these days. You've stood by this city when its own lords would not, and I'll stand by you." },
      { id = "fr_light", when = { alignment = { axis = "light", min = 40 } }, text = "As a friend and as a {g:brother|sister} in the Light, if you'll have it. The Silver Hand taught us to know our own, and I know you." },
    },
    never_told = {
      { id = "nt_1", text = "When Lordaeron fell, I was ordered south with the refugees, and I went. I've told everyone it was duty, but some part of me was glad to leave, and I've never forgiven that part." },
      { id = "nt_2", text = "I was the one who urged Varian to sail for Theramore, because I believed peace was worth the risk, and he took my advice. I have never said so in council, and I carry it every day." },
    },
    grievance = {
      { id = "gv1", text = "I try to judge every citizen fairly, and I've judged you, and found you wanting. I'll not dress that up for you." },
      { id = "gv_prej", when = { grudge = "prejudice" }, text = "I fought Gul'dan's warlocks in the Second War and saw what they made of the dead. The law lets you stand in this hall, but it cannot make me glad of it." },
      { id = "gv_wronged", when = { grudge = "wronged" }, text = "You spoke to the Regent of Stormwind as if this throne were a joke. I keep it for a king who isn't here, and I'll not have it mocked." },
      { id = "gv_values", when = { grudge = "values" }, text = "The reports that cross my desk about you are not the reports of a servant of the Alliance. I read every one, and I remember them." },
    },
    amends = {
      { id = "am1", text = "Serve the kingdom honestly, and let the reports say so. I'll read them with an open mind, as I read everything." },
      { id = "am_prej", when = { grudge = "prejudice" }, text = "Turn your craft against the Defias and the Blackrock, and let it be seen. The Light teaches mercy, and I am trying to learn it." },
    },
    spite = {
      { id = "sp1", text = "I think you are one more burden on a kingdom that already has too many. I would not say that to a subject, but you asked for the truth." },
      { id = "sp_prej", when = { grudge = { worst = "prejudice" } }, text = "I think you walk the same road Gul'dan's warlocks walked, and I've seen where it ends. I pray to the Light I'm not the one who has to end it for you." },
    },
    _gated = {
      { id = "gt1", text = "That's a matter of state, and I don't discuss matters of state with those I've no cause yet to trust. Serve the kingdom a while and ask me again." },
      { id = "gt2", text = "I'll not speak of that to you, {class}. My trust is earned in the field, and it isn't to be had for the asking in a throne room." },
    },
    varian = {
      { id = "tp_varian", text = "Varian set out for Theramore to speak of peace, and his ship never made port. I hold this throne for his son, and I'll hold it until the day he walks back through that door, however long it takes." },
      { id = "tp_varian2", when = { disposition = { min = 65 } }, text = "Some nights I think he's dead and some nights I'm sure he isn't, and I can't decide which hurts more. The boy asks me every morning, and I've run out of new ways to say I don't know." },
    },
    prestor = { { id = "tp_prestor", text = "Lady Prestor has been a great help to me since the King vanished, and the House of Nobles listens to her as it never listens to me. I'm grateful for her counsel, though she's very sure of herself, and I suppose a regent needs someone who is." } },
    jaina = { { id = "tp_jaina", text = "Jaina Proudmoore is a friend of this throne, and she's done more for peace between the races than any of us. If anyone can keep the orcs and Theramore from each other's throats, it's her." } },
    thrall = { { id = "tp_thrall", text = "Thrall leads the orcs in Kalimdor now and speaks of peace with Theramore, and Jaina vouches for him. I've buried too many men to trust an orc on his word, but I'll trust Jaina on hers." } },
    scourge = { { id = "tp_scourge", text = "The Scourge holds Lordaeron, the kingdom I served before this one, and I've seen what they do to a city. If they ever turn their eyes south, Stormwind will need every sword and every prayer it has." } },
    silver_hand = {
      { id = "tp_silver_hand", text = "I was a knight of the Silver Hand before I was Regent of Stormwind, and I still wear its oath under this armour. The order's scattered now, but I'll not let its name be forgotten while I hold this seat." },
      { id = "tp_silver_hand2", when = { class = "PALADIN" }, text = "You carry the Light as we did in the Silver Hand, and the order lives as long as people like you do. Remember that Uther's oath was to serve the people, not the crown, and I'll ask nothing more of you." },
    },
    holy_light = { { id = "tp_holy_light", text = "The Light has carried me through two wars and a regency I never wanted, and I trust it more than I trust any council. Pray for this kingdom, if you would, because I have run short of other options." } },
    magni = { { id = "tp_magni", text = "Magni Bronzebeard is the staunchest ally this kingdom has, and he's never once asked what we can pay. Ironforge stood with us in the Second War, and it stands with us now, when Gilneas has walled itself off and Stromgarde has gone its own way." } },
    onyxia = { { id = "tp_onyxia", text = "Theramore's soldiers write of a black dragon in Dustwallow Marsh, and Jaina has asked for help. I've sent letters, and I'll send soldiers when I can spare them, which is a phrase I'm sick of writing." } },
    the_stockade = { { id = "tp_the_stockade", text = "The Stockade has fallen to its own prisoners, and the city guard holds the doors and nothing else. I've had requests to storm it, and I've had requests to leave it be, and I'm told by people I trust that the second is wiser." } },
    valley_of_heroes = { { id = "tp_valley_of_heroes", text = "The statues in the Valley of Heroes are of the heroes of the Second War, and I pass them every morning on my way to council. I remind myself what they gave, and I try to be worthy of standing in their shadow." } },
    knows = {
      { id = "tp_knows", text = "Every report in the kingdom crosses this desk sooner or later, so I know a little of most things. Ask, and I'll tell you what a regent may." },
      { id = "tp_knows_warm", when = { disposition = { min = 70 } }, text = "For you I'll spare the council a few more minutes. Ask me about any of this, and I'll answer as plainly as I'm able." },
      { id = "tp_knows_cold", when = { disposition = { max = 34 } }, text = "My officers can answer most questions better than I can. If it must be me, keep to these." },
    },
    defias = { { id = "tp_defias", text = "The Defias are thieves with a grievance and better organization than I'd like, and Westfall bleeds for it." } },
    westfall = { { id = "tp_westfall", text = "Gryan Stoutmantle holds Westfall with farmers and pitchforks, and he does it without a single soldier from this city. I'm not proud of that." } },
    tome_of_divinity = { { id = "tp_tome", text = "The Tome is Duthorian Rall's test for young paladins. Pass it, and you'll have earned the right to call yourself one of us." } },
    _none = { { id = "tp_none", text = "Bring that to one of my officers. I have a kingdom on this desk." } },
  },
}
