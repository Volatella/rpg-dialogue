-- More Ironforge folk: Deliana at the High Seat, Gerrig Bonegrip and Alexander Calder in the Forlorn Cavern,
-- Laris Geardawdle and Roetten Stonehammer in the Library, Muren Stormpike, Pilot Longbeard and the Thundergranites
-- in the Hall of Arms, Tormus Deepforge at the Great Forge, Artilleryman Sheldonore and Lieutenant Rotimer in the Commons,
-- and Valgar Highforge in the Hall of Mysteries.
-- Voice: bibles/more_folk.md
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Deliana: a human woman at the High Seat with a proposition for veterans in old dungeon-made armour.
---------------------------------------------------------------------------
P:NPC {
  key = "mf_deliana", id = TODO_NPC("Deliana"), name = "Deliana",
  bible = "bibles/more_folk.md", role = "questgiver", tier = "quest",
  communities = { "ironforge" }, temper = { "composed", "patient" }, values = { "practical", "loyal" },
  notices = { "greenness", "class" },
  impression = {
    first = "She is measuring whether I'm worth her proposition.",
    third = "{name} met Deliana, a human woman waiting at the High Seat for an audience with King Magni, who has a proposition for seasoned adventurers.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are! I'd hoped you'd come back, because you're the only one who's taken my proposition seriously, and I've another." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. I'm still waiting for the king, and I'd rather wait in silence than with someone who's wasted my time before." },
    { id = "g_wait", text = "Good day. If you've come to see the king, you'll want to join the queue, and I'm afraid I'm at the front of it." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again. I'm still waiting, as you can see, and the guards have started nodding to me like a neighbour." },
    { id = "g_vet", when = { minLevel = 55 }, text = "Now there's someone who has seen the inside of a few strongholds. Have you a moment for a proposition?" },
    { id = "g_active", when = { questActive = TODO_QUEST("An Earnest Proposition") }, text = "Have you gathered what I asked for? I can't begin the work without it, and I'd rather not wait longer than I must." },
  },
  notice = {
    { id = "n_low", cat = "greenness", when = { maxLevel = 30 },
      text = "You're young for the road you're on. Come back when your armour has a few more dents in it, and we'll talk business." },
    { id = "n_paladin", cat = "class", when = { class = "PALADIN" },
      text = "A paladin of the Silver Hand. I've seen a fair few of your order pass through these halls hoping the king will spare more men for Lordaeron." },
  },
  start = "hello",
  nodes = {
    q4_guards = {
      lines = {
        { id = "q4_guards_l", text = "Every one, and their shifts, and which of them hums when he thinks no one is listening. The Royal Guard change at the bell, and the young ones on the late watch have started bringing me a cup of something hot, which I suspect is against regulations." },
      },
      choices = {
        { text = "They've adopted you.", next = "BACK", reply = "I suppose they have, and they tell me less than they think and more than they should. I keep it to myself, which is why the cups keep coming." },
        { text = "What do the guards tell you?", next = "q4_guards2" },
        { text = "Kind of them. I'll ask you something else.", next = "BACK" },
      },
    },
    q4_guards2 = {
      lines = {
        { id = "q4_guards2_l", text = "Less than they think and more than they should, mostly about which thane has gone in angry and come out angrier. I keep it to myself, because a petitioner who repeats the stair's gossip doesn't stay on the stair for long." },
      },
      choices = {
        { text = "Wise. Discretion keeps you welcome.", next = "BACK", reply = "So does knowing when to stop talking, which is now." },
        { text = "You'd make a fine spy, Deliana.", next = "BACK", reply = "Hush. Say that a little louder and I'll be waiting in a cell instead of on a stair." },
      },
    },
    q4_proof = {
      lines = {
        { id = "q4_proof_l", text = "Wear and tear, to begin with. Armour that's been through the Spire and the plagued city comes back scarred in ways a smith can't fake, and I want to see that before I spend a single copper of my contact's time. Where have you been, then?" },
      },
      choices = {
        { text = "I've walked Stratholme's streets and come back out.", next = "q4_proof2", when = { minLevel = 55 }, fx = { affinity = 1 } },
        { text = "Nowhere so grim yet, I'll admit.", next = "q4_proof2" },
        { text = "That's my business, not yours.", next = "q4_proof2", fx = { affinity = -1 } },
      },
    },
    q4_proof2 = {
      lines = {
        { id = "q4_proof2_l", text = "You know what I mean, then, or you will. The work I'm offering is for those who've already been tested and want their armour to remember it, and I won't pretend it's for anyone else, however much they offer to pay." },
      },
      choices = {
        { text = "A fair standard. I'll meet it.", next = "BACK", reply = "Good. Come back with the proof, and the stair will still be here, and so will I." },
        { text = "Seems a lot of fuss over armour.", next = "BACK", reply = "Armour is the only thing between you and the Scourge in those halls, so I'd call it the right amount of fuss." },
      },
    },
    w2_pass = {
      lines = {
        { id = "w2_pass_l0", text = "I watch the court. A great deal happens in front of a throne that never reaches the throne: thanes who don't speak to one another, envoys who are kept waiting longer than me, and a king who listens to more than he lets on." },
      },
      choices = {
        { text = "What have you learned about Magni?", next = "w2_pass_magni" },
        { text = "A strange use of time.", next = "BACK" },
      },
    },
    w2_pass_magni = {
      lines = {
        { id = "w2_pass_magni_l0", text = "That he is fond of his brothers and tired of explaining himself. And that he looks toward the doors whenever a messenger comes from the south, as if he is waiting for news he will not like." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "My name is Deliana, and I've been waiting for an audience with King Magni for longer than I care to count. While I wait, I have business with anyone who has fought through the worst places in this land and kept their armour." },
        { id = "h_human", when = { race = "Human" }, text = "Someone from home, or near enough. My name is Deliana, and I've been waiting on the king's pleasure long enough to learn the name of every guard on this stair." },
        { id = "h_done", when = { questDone = TODO_QUEST("Saving the Best for Last") }, text = "There you are, wearing it well. I'll admit I had my doubts that anyone would see the whole business through, and I'm glad you proved me wrong." },
      },
      again = {
        { id = "h_again", text = "Take your time. I have nowhere to be, as it happens." },
        { id = "h_again2", text = "The king's door isn't opening any faster, so we may as well keep talking." },
      },
      choices = {
        { text = "What's your proposition?", next = "offer" },
        { text = "What business do you have with King Magni?", next = "king" },
        { text = "You look like you've been standing here a while.", next = "waiting" },
        { text = "I've found Anthion Harmon in Stratholme.", next = "anthion", when = { questActive = TODO_QUEST("In Search of Anthion") } },
        { text = "What do you do with yourself, waiting here so long?", next = "w2_pass" },
        { text = "You said you know every guard on this stair.", next = "q4_guards" },
        { text = "What would you need to see from me?", next = "q4_proof" },
        { text = "Good day, Deliana.", next = "END" },
      },
    },
    offer = {
      lines = {
        { id = "of_default", text = "The armour that veterans carry out of Scholomance and Stratholme and Blackrock Spire is fine work, but it could be finer, and I know a man who learned how to make it so. His name is Anthion Harmon, and I've not heard from him in a long while." },
        { id = "of_low", when = { maxLevel = 50 }, text = "It's for those who've walked the halls of Stratholme and Blackrock Spire and come out wearing the proof. Come back when you've done that, and I'll explain properly." },
      },
      choices = {
        { text = "Who is Anthion Harmon?", next = "offer_anthion" },
        { text = "And what's in it for you?", next = "offer_price" },
        { text = "Can we turn to something else, Deliana?", next = "BACK" },
      },
    },
    offer_anthion = {
      lines = { { id = "oa_default", text = "A scholar and a craftsman who went into Stratholme to study what the Scourge left behind. He sent word that he'd found a way to strengthen old armour, and then the letters stopped." } },
      choices = {
        { text = "Nobody comes out of Stratholme unchanged.", next = "offer_grim" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    offer_grim = {
      big = true,
      lines = { { id = "og_default", text = "I know it, and I've made my peace with whatever you find. If he's dead, I'd still want his work finished, and if he's something worse than dead, I'd want that finished too." } },
      choices = {
        { text = "Then I'll find him, whatever he's become.", next = "BACK", reply = "Thank you. Bring me word, good or bad, and I'll know what to do next.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "His work matters more than he does, then.", next = "BACK", reply = "That's a cold way to put it, but I won't pretend you're wrong. The work is what he'd want saved.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, Deliana.", next = "BACK" },
      },
    },
    offer_price = {
      big = true,
      lines = { { id = "op_default", text = "A fair question, and I'll answer it plainly: I'm paid for the work, and the materials don't come cheap. I'd rather be honest about the coin than have you think me a charity." } },
      choices = {
        { text = "Honest about coin. I can respect that.", next = "BACK", reply = "Good, then we'll get along. Most folk who come up these stairs want something for nothing.", fx = { align = { honor = 1 } } },
        { text = "I'll find someone cheaper, then.", next = "BACK", reply = "You're welcome to try. I'll still be here when you've finished looking.", fx = { align = { honor = -1 } } },
      },
    },
    king = {
      lines = { { id = "k_default", text = "That's between me and the king, I'm afraid, and I've been asked not to discuss it on the stair. I'll only say that I've come a long way, and I mean to be heard." } },
      choices = {
        { text = "The thanes keep a lot of people waiting.", next = "king_thanes" },
        { text = "I had something else on my mind, then.", next = "BACK" },
      },
    },
    king_thanes = {
      lines = { { id = "kt_default", text = "The guards tell me the king's had little time for anyone since the Dark Irons grew bold again. I don't blame him for that, but it does make for a long queue." } },
      choices = { { text = "I'll leave you to it.", next = "BACK" } },
    },
    waiting = {
      lines = { { id = "w_default", text = "I have, and I've learned more about Ironforge from this stair than I would in a year of walking it. Dwarves argue very loudly, and they assume a human can't follow a word of it." } },
      choices = {
        { text = "So what have you overheard?", next = "waiting_gossip" },
        { text = "Patience suits you.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    waiting_gossip = {
      lines = { { id = "wg_default", text = "That the Dark Irons are bolder than they've been in years, and that the Explorers' League spends more on maps than the army spends on rifles. I'd keep that second one to yourself, mind." } },
      choices = { { text = "My lips are sealed.", next = "BACK" } },
    },
    anthion = {
      big = true,
      lines = { { id = "an_default", text = "You found him, then, and from your face I can guess what state he's in. Tell me what he said, all of it, and don't soften it for my sake." } },
      choices = {
        { text = "He's a ghost, but he remembers you.", next = "BACK", reply = "Then he's still himself, in some fashion. That's more than I hoped for, and I'm grateful you told me gently.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "He's dead and bound there. That's the truth.", next = "BACK", reply = "Then that's the truth, and I'll carry it. Thank you for not dressing it up.", fx = { align = { light = -1 } } },
      },
    },
  },
  topics = {
    stratholme = { { id = "tp_strat", text = "Stratholme was a proud city once, and now it's a graveyard that walks. Anthion went there because the dead don't guard their secrets as well as the living." } },
    background = { { id = "tp_bg", text = "I'm a woman with business before the king and a good deal of time on my hands. That's all you need of me for now." } },
    _none = { { id = "tp_none", text = "I couldn't say, I'm afraid. I've spent my time on this stair, not out in the world." } },
  },
}

---------------------------------------------------------------------------
-- Gerrig Bonegrip: keeper of Bonegrip's Runes and Dooms; buys forbidden lore and doesn't say why.
---------------------------------------------------------------------------
P:NPC {
  key = "mf_gerrig", id = TODO_NPC("Gerrig Bonegrip"), name = "Gerrig Bonegrip",
  bible = "bibles/more_folk.md", role = "questgiver", tier = "quest",
  communities = { "ironforge" }, temper = { "secretive", "wry" }, values = { "knowledge", "greedy" },
  notices = { "class" },
  impression = {
    first = "He wants certain manuscripts very badly and won't explain why.",
    third = "{name} met Gerrig Bonegrip, the dwarf who runs Bonegrip's Runes and Dooms in the Forlorn Cavern and pays well for forbidden lore.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my best fetcher's back! Come in, an' mind the shelves, for I've a new list, an' ye're the only one I'd trust tae fill it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back in the stacks, are ye? Mind the books, for some o' them bite, an' I'll no' stop them if they take a liking tae ye." },
    { id = "g_shop", text = "Runes and Dooms, that's what the sign says, an' that's what I sell. Mind the shelves; some o' those books bite." },
    { id = "g_back", when = { metBefore = true }, text = "Back again? Good, for I've a list that never gets shorter, an' ye've the look o' someone who goes places." },
    { id = "g_lock", when = { class = "WARLOCK" }, text = "Ah, one o' the cavern's own sort. Ye'll find the folk in here don't ask what ye do wi' yer evenings, an' I'd thank ye tae return the favour." },
  },
  notice = {
    { id = "n_priest", cat = "class", when = { class = { "PRIEST", "PALADIN" } },
      text = "A servant o' the Light in my shop, is it? Look all ye like; there's nothin' on these shelves that's against the law, quite." },
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "A mage! Ye'll appreciate a good manuscript, I'd wager, more than the brutes who usually bring them tae me." },
  },
  start = "hello",
  nodes = {
    q4_skulls = {
      lines = {
        { id = "q4_skulls_l", text = "Trogg, quilboar, a gnoll from Redridge, an' one I bought from a trader in the Badlands who swore it was an ogre mage. The guards like tae think they're trophies, but I keep them because a skull remembers the shape o' what thought inside it." },
      },
      choices = {
        { text = "And the one at the end, with the horns?", next = "q4_skulls2" },
        { text = "That's grim, even for this cavern.", next = "BACK", reply = "Grim's my trade, friend. There's one at the end I'll no' name, an' the candles burn a wee bit lower when I take it down tae dust it." },
        { text = "I'll take your word on the skulls. Next question.", next = "BACK" },
      },
    },
    q4_skulls2 = {
      lines = {
        { id = "q4_skulls2_l", text = "That one I'll no' name, for I paid a great deal so that nobody would ask. I'll tell ye only that it came out o' Blackrock Mountain, an' that the candles burn a wee bit lower when I take it down tae dust it." },
      },
      choices = {
        { text = "Then maybe stop dusting it.", next = "BACK", reply = "Aye, that's what my last apprentice said, an' he left. Practical lad." },
        { text = "I'd like to know more about it, someday.", next = "BACK", reply = "Someday, maybe, when ye've earned it an' I've forgotten what it cost me.", fx = { affinity = 1 } },
      },
    },
    q4_calder = {
      lines = {
        { id = "q4_calder_l", text = "Every week, for candles, chalk an' the wee things a summonin' circle needs that the Commons won't stock. Calder sends them up wi' a list an' a warnin', an' I fill the list an' ignore the warnin', which has worked for us both so far." },
      },
      choices = {
        { text = "What's the warning?", next = "q4_calder2" },
        { text = "I'm one of Calder's students.", next = "q4_calder2_g", when = { class = "WARLOCK" } },
        { text = "Business is business. Something else, Gerrig.", next = "BACK" },
      },
    },
    q4_calder2 = {
      lines = {
        { id = "q4_calder2_l", text = "That I'm no' tae sell them anythin' from the back shelves, no matter how they ask. Calder says a student who learns from a book before a teacher learns the wrong lessons first, an' I'll grant him that, though I sell them the candles extra dear for it." },
      },
      choices = {
        { text = "Calder sounds sensible.", next = "BACK", reply = "Sensible for a warlock, which is a low bar, but he clears it." },
        { text = "I'd ask anyway, given the chance.", next = "BACK", reply = "Aye, they all would. That's why the back shelves have a lock." },
      },
    },
    q4_calder2_g = {
      lines = {
        { id = "q4_calder2_wl", when = { class = "WARLOCK" }, text = "Then ye'll know the warnin' already: nothin' from the back shelves, however sweetly ye ask. Calder says a student who learns from a book before a teacher learns the wrong lessons first, an' I'll grant him that, so don't bother askin'." },
      },
      choices = {
        { text = "Calder sounds sensible.", next = "BACK", reply = "Sensible for a warlock, which is a low bar, but he clears it." },
        { text = "I'd ask anyway, given the chance.", next = "BACK", reply = "Aye, they all would. That's why the back shelves have a lock." },
      },
    },
    w2_book = {
      narr = "He nods at a small, plain volume chained to the bottom shelf.",
      lines = {
        { id = "w2_book_l0", text = "That one. No illustrations, no gold leaf, an' I bought it from a gnome who'd read the first chapter an' wouldnae say what was in it. He just gave me the book an' walked straight out o' the city." },
      },
      choices = {
        { text = "Have you read it?", next = "w2_book_read" },
        { text = "Burn it.", next = "BACK", reply = "Burnin' knowledge is how ye lose it. I'll keep it chained, an' I'll keep it closed.", fx = { align = { light = 1 } } },
        { text = "Sell it to me.", next = "BACK", reply = "Ha! No' for any price, friend, an' that's the first time I've said that in this shop.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_book_read = {
      lines = {
        { id = "w2_book_read_l0", text = "The first page, an' then I put the chain on it. Some knowledge ye collect so that nobody else can have it, an' that's a kind o' collectin' the Library upstairs would never understand." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Gerrig Bonegrip, an' this is my shop. I collect old knowledge, the kind the Library upstairs won't touch, an' I pay well for anyone who'll fetch it from places I'd rather no' go myself." },
        { id = "h_deeps", when = { questActive = TODO_QUEST("Knowledge in the Deeps") }, text = "The Lorgalis Manuscript, have ye got it? It's down in Blackfathom Deeps, past the naga an' worse, an' I've waited a long time tae hold it." },
        { id = "h_deeps_done", when = { questDone = TODO_QUEST("Knowledge in the Deeps") }, text = "I've been readin' that manuscript ye brought me every night since, an' I've no' slept much. Worth every copper, it was." },
        { id = "h_forbid", when = { questActive = TODO_QUEST("Forbidden Knowledge") }, text = "Ye've the pieces, or ye're close? Good. Don't open anythin' on the way back; I mean that most sincerely." },
      },
      again = {
        { id = "h_again", text = "Mind the candles while ye ask; they're older than ye are." },
        { id = "h_again2", text = "I answer what I like an' charge for the rest. Fair warning." },
      },
      choices = {
        { text = "What sort of knowledge do you collect?", next = "lore" },
        { text = "You've work for me?", next = "work" },
        { text = "This cavern seems a dark place for a shop.", next = "cavern" },
        { text = "Wouldn't a dwarf sooner burn warlock books?", next = "why", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "Which book in here is the most dangerous?", next = "w2_book" },
        { text = "Whose skulls are those on the shelf?", next = "q4_skulls" },
        { text = "Do Alexander Calder's students buy from you?", next = "q4_calder" },
        { text = "Good day, Gerrig.", next = "END" },
      },
    },
    lore = {
      lines = { { id = "lo_default", text = "Rituals, mostly, an' the names o' things that lived under the world before the titans tidied it. The Library calls it nonsense an' locks it away, which only tells me it isnae nonsense at all." } },
      choices = {
        { text = "Some things are locked away for good reason.", next = "lore_reason" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    lore_reason = {
      big = true,
      lines = { { id = "lr_default", text = "Maybe so, but ye cannae fight what ye refuse tae read about. Every dwarf who ever sealed a tunnel did it because someone first went in an' looked." } },
      choices = {
        { text = "Then read carefully, and burn what's too dangerous.", next = "BACK", reply = "Careful's my middle name, near enough. As for burnin', I'll be the judge o' that.", fx = { align = { light = 1 } } },
        { text = "Knowledge is knowledge. Burning books is for cowards.", next = "BACK", reply = "Now there's a customer after my own heart. Keep sayin' that, quietly.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    work = {
      lines = { { id = "wk_default", text = "There's a manuscript in Blackfathom Deeps, the Lorgalis Manuscript, kept by the naga who've taken the old temple. An' there's a digest from the Swamp o' Sorrows I'd dearly like, though that's for someone wi' more years on the road." } },
      choices = {
        { text = "What's in the Lorgalis Manuscript?", next = "work_lorgalis" },
        { text = "Who'd be fool enough to go?", next = "work_who" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    work_lorgalis = {
      lines = { { id = "wl_default", text = "Prayers tae somethin' the naga worship down there, written by hands that weren't quite sane. I want tae know what they were prayin' to, an' whether it ever answered." } },
      choices = {
        { text = "And if it did answer?", next = "work_answer" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    work_answer = {
      big = true,
      lines = { { id = "wa_default", text = "Then I'll know somethin' nobody else in Ironforge knows, an' that's worth more tae me than gold. Ye'll forgive me if I don't say what I'd do with it." } },
      choices = {
        { text = "Share what you learn with the Library.", next = "BACK", reply = "Share it wi' those dusty old beards? Maybe, if they ask nicely, which they never do.", fx = { align = { order = 1 } } },
        { text = "Keep it to yourself. Secrets are worth more hoarded.", next = "BACK", reply = "Ye think like a shopkeeper. Ye'd do well down here.", fx = { align = { order = -1 } } },
      },
    },
    work_who = {
      lines = { { id = "ww_default", text = "Ye, I'd hope, an' anyone ye can find tae go with ye. The Deeps lie on the Zoram Strand in Ashenvale, an' they don't forgive anyone who goes alone." } },
      choices = { { text = "I'll think about it.", next = "BACK" } },
    },
    cavern = {
      lines = { { id = "ca_default", text = "Dark, aye, an' quiet, an' nobody upstairs comes down unless they've a reason. That suits me an' my customers, an' Alexander Calder teaches his warlocks next door without anyone pokin' their nose in." } },
      choices = {
        { text = "Do the guards ever trouble you?", next = "cavern_guards" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    cavern_guards = {
      lines = { { id = "cg_default", text = "Now an' then they wander through, look at my skulls, an' leave again lookin' green. I've a license from the city, an' I keep it framed where they can see it." } },
      choices = { { text = "Very wise.", next = "BACK" } },
    },
    why = {
      big = true,
      lines = { { id = "wy_default", text = "Ye'd sooner the only folk readin' these books were the ones who mean harm, priest? Somebody had best understand them, an' it might as well be a dwarf who keeps a tidy shop." } },
      choices = {
        { text = "Fair point. Someone has to know the enemy.", next = "BACK", reply = "There, ye see? We're on the same side, you an' I, near enough.", fx = { align = { order = -1 } } },
        { text = "Nobody should read them. The Light needs no help.", next = "BACK", reply = "The Light's no' the one standin' guard in the tunnels at night. Good day tae ye.", fx = { align = { order = 1 } } },
      },
    },
  },
  topics = {
    blackfathom_deeps = { { id = "tp_bfd", text = "An old night elf temple, sunk under the Zoram Strand, an' now the naga keep it. Whatever they found down there, they're prayin' to it." } },
    background = { { id = "tp_bg", text = "I'm a collector an' a shopkeeper, an' that's all I'll say tae a stranger." } },
    _none = { { id = "tp_none", text = "If it's no' written in an old book wi' a lock on it, I've no interest in it." } },
  },
}

---------------------------------------------------------------------------
-- Laris Geardawdle: gnome ooze theorist in the Library.
---------------------------------------------------------------------------
P:NPC {
  key = "mf_laris", id = TODO_NPC("Laris Geardawdle"), name = "Laris Geardawdle",
  bible = "bibles/more_folk.md", role = "scholar", tier = "quest",
  communities = { "ironforge", "gnomeregan" }, temper = { "eager", "scatterbrained" }, values = { "knowledge", "curious" },
  notices = { "race", "class" },
  impression = {
    first = "He believes slime from far-off places holds the secret of life.",
    third = "{name} met Laris Geardawdle, a gnome scholar in the Ironforge Library with a passionate theory about the origin of oozes.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You're back! Wonderful, wonderful, you're the only person who's ever brought me an ooze in a jar that was actually sealed." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Mind the jars, please, and please don't touch the green one, because I remember very clearly what happened last time." },
    { id = "g_hi", text = "Oh, hello, hello! Mind the jars, they're labelled but not sealed, which is a problem I've been meaning to solve." },
    { id = "g_back", when = { metBefore = true }, text = "You're back! Have you seen any oozes since we spoke? Any colour, any consistency, I'm not fussy." },
    { id = "g_active", when = { questActive = TODO_QUEST("A Little Slime Goes a Long Way") }, text = "Have you been to Un'Goro yet? The slimes there are the purest I've read about, and I simply must have samples!" },
  },
  notice = {
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A fellow gnome! You'll understand when I say the oozes in Gnomeregan weren't there before the radiation, and that's a clue, a very important clue." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "The dwarves in this library think I'm daft, you know, but they let me keep my desk, which is very decent of them." },
  },
  start = "hello",
  nodes = {
    q4_method = {
      lines = {
        { id = "q4_method_l", text = "Patiently, and with a great many notebooks! I feed them bread, salt, copper filings and once a very small cheese, and I write down what each one does, which is mostly nothing, except the Dustwallow sample, which ate the cheese and then the label." },
      },
      choices = {
        { text = "What did you learn from the cheese?", next = "q4_method2" },
        { text = "I've worked with stranger reagents than slime.", next = "q4_method2_g", when = { profession = "Alchemy" } },
        { text = "Fascinating, mostly. Something else, Laris.", next = "BACK" },
      },
    },
    q4_method2 = {
      lines = {
        { id = "q4_method2_l", text = "That oozes prefer food that was once alive, which is exactly what my theory predicts, since they're the oldest living things there are! I've written it up for the Explorers' League twice, and they've sent back two very polite notes, which I'm choosing to read as encouragement." },
      },
      choices = {
        { text = "Polite notes are a start.", next = "BACK", reply = "Precisely! The third note will be enthusiastic, I'm sure of it." },
        { text = "Maybe the League needs better evidence.", next = "BACK", reply = "Then the Un'Goro samples will give it to them, and you'll be in the footnotes!", fx = { affinity = 1 } },
      },
    },
    q4_method2_g = {
      lines = {
        { id = "q4_method2_al", when = { profession = "Alchemy" }, text = "Then you'll appreciate this: oozes prefer reagents that were once alive, exactly as my theory predicts, and they curdle anything made from ore. I've written it up for the Explorers' League twice, and they've sent back two very polite notes, which I'm reading as encouragement." },
      },
      choices = {
        { text = "Polite notes are a start.", next = "BACK", reply = "Precisely! The third note will be enthusiastic, I'm sure of it." },
        { text = "Maybe the League needs better evidence.", next = "BACK", reply = "Then the Un'Goro samples will give it to them, and you'll be in the footnotes!", fx = { affinity = 1 } },
      },
    },
    q4_peers = {
      lines = {
        { id = "q4_peers_l", text = "Not one, sadly, because everyone in Tinker Town is far too busy with Gnomeregan to think about where life begins. They say it began with the engineering, and I say it began in a puddle, and they say I smell like one, which is unkind and only partly true." },
      },
      choices = {
        { text = "Gnomeregan is the bigger problem, Laris.", next = "q4_peers2" },
        { text = "Every great idea gets laughed at first.", next = "q4_peers2" },
      },
    },
    q4_peers2 = {
      lines = {
        { id = "q4_peers2_l", text = "Oh, it is, it is, and I'd never say otherwise, but somebody has to keep asking the big questions while everyone else fixes the leak. When they take the city back, they'll want to know why the oozes down there grew so big, and I'll be ready with the answer." },
        { id = "q4_peers2_gn", when = { race = "Gnome" }, text = "Oh, it is, and you'll know that better than any dwarf, but somebody has to keep asking the big questions while the rest of us fix the leak. When we take the city back, we'll want to know why the oozes grew so big down there, and I'll have the answer." },
      },
      choices = {
        { text = "Then keep asking, Laris.", next = "BACK", reply = "I shall, loudly, and with diagrams." },
        { text = "Just keep the lids on.", next = "BACK", reply = "I've bought new lids, you'll be pleased to know. With latches!" },
      },
    },
    w2_escape = {
      lines = {
        { id = "w2_escape_l0", text = "Only once, and it was a very small one! It went under the door and down two flights of stairs, and a guard found it trying to climb into a forge. I like to think it was cold." },
      },
      choices = {
        { text = "What happened to it?", next = "w2_escape_end" },
        { text = "Your jars need lids, Laris.", next = "BACK" },
      },
    },
    w2_escape_end = {
      lines = {
        { id = "w2_escape_end_l0", text = "The guard stepped on it, then wrote me a letter about it, a very long one. I've kept the letter, actually; he describes the ooze's death in more scientific detail than anything I've managed in my notes." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Laris Geardawdle, natural philosopher, and I've a theory about oozes that will change everything we know about how life begins. Nobody believes it yet, but nobody believed in the mechanostrider either!" },
        { id = "h_done", when = { questDone = TODO_QUEST("A Little Slime Goes a Long Way") }, text = "My samples are doing marvellously, thanks to you, and two of them have started to move toward the lamp, which I'm told is not normal for jam jars." },
      },
      again = {
        { id = "h_again", text = "Oh, there's so much more to tell you! Where shall we go next?" },
        { id = "h_again2", text = "Anything at all, though slime is my speciality, and if you're holding a jar, I'd love to look." },
      },
      choices = {
        { text = "What's your theory about oozes?", next = "theory" },
        { text = "What do you need from me?", next = "samples" },
        { text = "Those jars smell terrible.", next = "jars" },
        { text = "Did Gnomeregan's oozes come from the radiation?", next = "gnomer", when = { race = "Gnome" } },
        { text = "Has an ooze ever escaped from your jars?", next = "w2_escape" },
        { text = "How does one actually study a jar of slime?", next = "q4_method" },
        { text = "Doesn't anyone in Tinker Town agree with you?", next = "q4_peers" },
        { text = "Goodbye, Laris.", next = "END" },
      },
    },
    theory = {
      lines = { { id = "th_default", text = "Every ooze I've studied has the same basic composition, whether it came from a swamp in Dustwallow or a sewer in Stormwind. That means they all share a common source, and I believe that source is older than anything else living!" } },
      choices = {
        { text = "Older than the titans?", next = "theory_titans" },
        { text = "So oozes are... ancestors?", next = "theory_ancestors" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    theory_titans = {
      lines = { { id = "tt_default", text = "Well, I'm not saying older than the titans, the historians upstairs would chase me out with brooms. But I'm not not saying it, if you take my meaning." } },
      choices = { { text = "I won't tell the historians.", next = "BACK", fx = { affinity = 1 } } },
    },
    theory_ancestors = {
      big = true,
      lines = { { id = "ta_default", text = "In a manner of speaking, yes, and isn't that wonderful? Imagine everything that walks or flies, all of it starting as a little puddle of goo!" } },
      choices = {
        { text = "It is wonderful. Keep at it, Laris.", next = "BACK", reply = "Thank you! Nobody ever says that, and I'll write it down so I remember.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "It sounds mad. Prove it before you preach it.", next = "BACK", reply = "Prove it, yes, of course, that's what the samples are for! You sound like my old tutor.", fx = { align = { order = 1 } } },
      },
    },
    samples = {
      lines = { { id = "sa_default", text = "Slime, pure slime, from the crater called Un'Goro in the far south of Kalimdor, where the land is supposed to be older than anywhere. I'd go myself, but I'm told the lizards there are the size of houses." } },
      choices = {
        { text = "They are the size of houses.", next = "samples_lizards" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    samples_lizards = {
      lines = { { id = "sl_default", text = "Oh dear, then I'm glad I asked you. Just scoop the samples into jars and keep them out of the sun, and if anything inside tries to get out, let it." } },
      choices = {
        { text = "What if something does get out?", next = "samples_out" },
        { text = "I'll keep that in mind.", next = "BACK" },
      },
    },
    samples_out = {
      big = true,
      lines = { { id = "so_default", text = "Then I'll have proven that the slime of Un'Goro wants to live, which is the whole point of the theory! Tell me honestly, would you catch it again, or let it go?" } },
      choices = {
        { text = "Let it go. Living things deserve their freedom.", next = "BACK", reply = "How kind! I'd write it a letter of apology if it could read.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Catch it again. Science needs it in the jar.", next = "BACK", reply = "Quite right, quite right, though I'd feel a little guilty, I think.", fx = { align = { light = -1 } } },
      },
    },
    jars = {
      lines = { { id = "ja_default", text = "Do they? I stopped noticing years ago, which my landlord says is the most worrying part. The green one smells of vinegar, and the brown one smells of something I'm still trying to name." } },
      choices = { { text = "Leave it unnamed.", next = "BACK" } },
    },
    gnomer = {
      big = true,
      lines = { { id = "gn_default", text = "Yes, and it frightens me a little, because it means the radiation made something new. I'd love to study them, but I'm not going back down there, not for all the gears in Tinker Town." } },
      choices = {
        { text = "Someday we'll take the city back and you can.", next = "BACK", reply = "Someday, yes! I'll bring extra jars. Lots of them.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Let the city rot. It's poisoned anyway.", next = "BACK", reply = "Oh, don't say that, please. Even poisoned, it's home.", fx = { align = { light = -1 } } },
      },
    },
  },
  topics = {
    gnomeregan = { { id = "tp_gnomer", text = "Gnomeregan has oozes now, and it never did before. I think about that more than I should." } },
    background = { { id = "tp_bg", text = "I'm a gnome with a desk in the Library and a theory nobody believes. That's enough to be going on with." } },
    _none = { { id = "tp_none", text = "I'm afraid I've not studied that, though if it oozes, do tell me." } },
  },
}

---------------------------------------------------------------------------
-- Muren Stormpike: tests young warriors in the Hall of Arms; sends them after Vejrek.
---------------------------------------------------------------------------
P:NPC {
  key = "mf_muren", id = TODO_NPC("Muren Stormpike"), name = "Muren Stormpike",
  bible = "bibles/more_folk.md", role = "questgiver", tier = "quest",
  communities = { "ironforge" }, temper = { "stern", "proud" }, values = { "brave", "clan" },
  notices = { "class", "race" },
  impression = {
    first = "He speaks of his clan's name like a weapon he keeps sharp.",
    third = "{name} met Muren Stormpike, a Stormpike warrior in the Hall of Arms who tests young fighters before they earn their weapons.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, ye've come back tae the Hall, an' standin' straight, too. Come in, for ye've done the Stormpike name proud, an' I'll no' forget it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back, recruit? Stand straight an' state yer business, for I've young warriors tae test an' little patience for idlers." },
    { id = "g_hi", text = "Stand straight when ye come into the Hall o' Arms. What's yer business wi' Muren Stormpike?" },
    { id = "g_back", when = { metBefore = true }, text = "Back again, are ye? Good, for it's the ones who don't come back that I worry about." },
    { id = "g_war", when = { class = "WARRIOR" }, text = "Ye're a warrior, an' a young one. Granis Swiftaxe sent ye, I'll wager, an' he always sends me the stubborn ones." },
  },
  notice = {
    { id = "n_war", cat = "class", when = { class = "WARRIOR", race = "Dwarf" },
      text = "A dwarf warrior, an' ye've the shoulders for it, so now let's see if ye've the head tae go wi' them." },
    { id = "n_stormpike", cat = "race", when = { origin = "dwarf_stormpike" },
      text = "Ye've a Stormpike look about ye, or I'm a trogg. Whose son or daughter are ye, then, for I'll be holdin' ye tae the clan's measure an' no' a hair less." },
    { id = "n_pal", cat = "class", when = { class = "PALADIN" },
      text = "A paladin. I'll no' test ye, for that's Highforge's business, but I'll say ye'd make a fair warrior if the Light ever gives up on ye." },
  },
  start = "hello",
  nodes = {
    w2_mistake = {
      lines = {
        { id = "w2_mistake_l0", text = "Thinkin' the fight's won when the first one falls. I've buried more young dwarves who turned tae cheer than who were ever outfought, an' I tell every one o' them so before they leave this hall." },
      },
      choices = {
        { text = "Do they listen?", next = "w2_mistake_listen" },
        { text = "A warrior should never stop until the field is clear.", next = "BACK" },
      },
    },
    w2_mistake_listen = {
      lines = {
        { id = "w2_mistake_listen_l0", text = "The ones who've lost a friend do. The rest learn it the hard way, or they dinnae learn it at all. That's why I send them tae Vejrek: a frost troll teaches the lesson quicker than I can." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I'm Muren Stormpike, an' I test the warriors who come up from Dun Morogh. A dwarf isnae a warrior because he holds an axe; he's a warrior when he's proven he can use it." },
        { id = "h_vejrek", when = { questActive = TODO_QUEST("Vejrek") }, text = "Vejrek's still breathin', then? He's a frost troll in the high snows near Frostmane Hold, an' he's killed better fighters than ye, so don't be hasty." },
        { id = "h_vejrek_done", when = { questDone = TODO_QUEST("Vejrek") }, text = "Ye brought me Vejrek's head, an' I'll no' forget it. Tormus Deepforge at the Great Forge is the one tae see next." },
        { id = "h_vejrek_news", tags = { "news" }, when = { class = "WARRIOR", questRecent = { TODO_QUEST("Vejrek"), days = 2 } }, text = "There's the warrior who walked intae Frostmane Hold an' came out wi' a troll's head! Ye've earned yer Defensive Stance, so sit a moment, for I've a few words on how tae use it." },
        { id = "h_old", when = { class = "WARRIOR", minLevel = 30 }, text = "I tested ye once, an' ye passed, an' now look at the iron on ye. I'll admit I didnae think ye'd get this far, an' I've never been happier tae be wrong." },
      },
      again = {
        { id = "h_again", text = "Make it quick an' make it plain, for that's how a warrior speaks." },
        { id = "h_again2", text = "I'm listenin', but stand up straight while ye talk." },
      },
      choices = {
        { text = "Granis Swiftaxe sent me to you.", next = "test", when = { class = "WARRIOR" } },
        { text = "What do you test them on?", next = "test" },
        { text = "The Stormpikes are a proud clan, I hear.", next = "clan" },
        { text = "Your hall is full of young fighters.", next = "hall" },
        { text = "Vejrek fought harder than I expected.", next = "vejrek_fought", when = { class = "WARRIOR", questDone = TODO_QUEST("Vejrek") } },
        { text = "What is Defensive Stance really for, Muren?", next = "defstance", when = { class = "WARRIOR", minLevel = 10 } },
        { text = "A gnome's head is level with a troll's knee.", next = "gnome", when = { race = "Gnome", class = "WARRIOR", maxLevel = 19 } },
        { text = "My kin fight for the clan in Alterac.", next = "kin", when = { origin = "dwarf_stormpike" } },
        { text = "What's the worst mistake a young warrior makes?", next = "w2_mistake" },
        { text = "I'll be off, Muren.", next = "END" },
      },
    },
    test = {
      lines = { { id = "te_default", text = "There's a frost troll called Vejrek who's been raidin' the high passes, an' I want his head. A warrior who can bring it back has earned a proper weapon." } },
      choices = {
        { text = "What makes Vejrek the one to hunt?", next = "test_vejrek" },
        { text = "What happens after I bring it?", next = "test_after" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    test_vejrek = {
      lines = { { id = "tv_default", text = "Three mountaineers this season, an' he's clever as well as strong. A troll who only hits hard is a test for a hunter; a troll who thinks is a test for a warrior." } },
      choices = {
        { text = "Then I'll outthink him.", next = "test_how" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    test_how = {
      big = true,
      lines = { { id = "th_default", text = "That's the spirit, but tell me how. Do ye go at him head on, or wait for him tae make a mistake?" } },
      choices = {
        { text = "Head on. A warrior doesn't hide.", next = "BACK", reply = "Brave, an' maybe foolish, but brave's what I'm lookin' for. Keep yer shield high.", fx = { align = { honor = 1 } } },
        { text = "I'll wait for an opening and strike from behind.", next = "BACK", reply = "Hmph. Not the Stormpike way, but a dead troll's a dead troll, I suppose.", fx = { align = { honor = -1 } } },
      },
    },
    test_after = {
      lines = { { id = "ta_default", text = "Then ye'll go tae Tormus Deepforge at the Great Forge, an' he'll have more for ye. Tormus makes the grey iron weapons we give tae warriors who've proven themselves." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    clan = {
      lines = { { id = "cl_default", text = "Proud, aye, an' we've reason tae be. Stormpikes have fought in every war Ironforge ever had, an' now our kin are pushin' into Alterac, where the orcs have dug in." } },
      choices = {
        { text = "Alterac Valley? What's there?", next = "clan_alterac" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    clan_alterac = {
      big = true,
      lines = { { id = "ca_default", text = "Old dwarven land, an' iron in the hills, an' a clan o' Frostwolf orcs who say it's theirs. We say it's ours, an' we've the deeds tae prove it." } },
      choices = {
        { text = "Then it's yours, and you should take it.", next = "BACK", reply = "That's how I see it too. Lieutenant Rotimer in the Commons is takin' names, if ye want tae help.", fx = { align = { order = 1 } } },
        { text = "Old deeds don't make a fight right.", next = "BACK", reply = "Maybe no', but iron does. Mind yer tongue near my kin.", fx = { align = { order = -1 } } },
      },
    },
    vejrek_fought = {
      big = true,
      lines = {
        { id = "vf_default", text = "He would have, for he knew he was fightin' for his life, an' a troll fightin' for his life is a different beast from one fightin' for a meal. Tell me true, now: did ye feel sorry for him at the end?" },
      },
      choices = {
        { text = "A little. He died defending his people.", next = "BACK", reply = "Aye, an' that's what makes ye a warrior an' no' a butcher. Keep that.", fx = { align = { light = 1 } } },
        { text = "No. He killed three mountaineers.", next = "BACK", reply = "He did, an' they'd thank ye for it. That's a hard answer, an' a fair one.", fx = { align = { light = -1 } } },
        { text = "I'd rather not say, Muren.", next = "BACK" },
      },
    },
    defstance = {
      lines = {
        { id = "ds_default", text = "It's for the day ye stop fightin' for yerself an' start fightin' for the dwarf behind ye, an' that's the day ye truly become a warrior. Ye'll hit softer an' bleed less, an' with Taunt an' Sunder Armor the beast'll forget the priest is even there." },
        { id = "ds_low", when = { maxLevel = 9 }, text = "It's a thing ye'll earn from me, an' no' before ye're ready, so dinnae ask me tae describe a meal ye've no' yet sat down tae. Come back when ye've ten summers o' fightin' an' a strong stomach for the snow." },
      },
      choices = {
        { text = "Then I'll fight for the one behind me.", next = "BACK", reply = "Aye, that's a Stormpike's answer, whatever yer name is.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "I fight for myself first, Muren.", next = "BACK", reply = "Then ye'll use the stance tae save yer own skin, an' it'll do that too. It's a start.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    gnome = {
      lines = { { id = "gn_default", text = "Aye, an' a troll's knee is a fine thing tae hit, for he cannae fight standin' on one leg. I've sent gnomes after Vejrek before an' they came back wi' his head, so dinnae let the dwarves at the bar tell ye different." } },
      choices = { { text = "Knees first, then. Something else.", next = "BACK", fx = { trait = { brave = 1 } } } },
    },
    kin = {
      lines = { { id = "ki_default", text = "Then they fight for all of us, an' I'll raise a glass tae them in the Stonefire tonight. Vanndar holds Dun Baldar wi' too few, so if ye've a mind tae join them, Lieutenant Rotimer in the Commons can tell ye where tae go." } },
      choices = {
        { text = "I'll go when I'm ready. The clan comes first.", next = "BACK", reply = "Clan first, aye, that's the Stormpike way. I'll tell yer kin ye said so.", fx = { affinity = 2 } },
        { text = "I'll make my own name before the clan's.", next = "BACK", reply = "Hmph. Every Stormpike says that once, an' then comes home tae Alterac.", fx = { trait = { stern = 1 } } },
      },
    },
    hall = {
      lines = { { id = "ha_default", text = "Aye, an' most o' them will be dead or famous in ten years, an' I cannae tell which by lookin'. That's why I test them; it saves the Dark Irons the trouble." } },
      choices = { { text = "That's a grim way to think, Muren.", next = "BACK" } },
    },
  },
  topics = {
    alterac_valley = { { id = "tp_av", text = "It's Stormpike land, an' the Frostwolf orcs can argue the point wi' our rifles if they like." } },
    background = { { id = "tp_bg", text = "I'm a Stormpike an' a warrior, an' I've tested more young fighters than I can count." } },
    _none = { { id = "tp_none", text = "That's no' my concern, {g:lad|lass}, so go an' ask somebody who cares about it." } },
  },
}

---------------------------------------------------------------------------
-- Tormus Deepforge: smith at the Great Forge who makes grey iron weapons for warriors who pass Muren's test.
---------------------------------------------------------------------------
P:NPC {
  key = "mf_tormus", id = TODO_NPC("Tormus Deepforge"), name = "Tormus Deepforge",
  bible = "bibles/more_folk.md", role = "questgiver", tier = "quest",
  communities = { "ironforge" }, temper = { "gruff", "proud" }, values = { "craft", "honest" },
  notices = { "class", "craft" },
  impression = {
    first = "He only gives his weapons to those who earn them twice.",
    third = "{name} met Tormus Deepforge, a smith at the Great Forge who makes grey iron weapons for proven warriors.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, ye're back, an' I'll gladly stop the hammer for ye. Ye've earned a place by my fire, which is more than most can say." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "It's you. Stand back from the sparks an' say yer piece quick, for I've blades on the fire that matter more than this." },
    { id = "g_hi", text = "Mind the sparks, an' state yer business. I've three blades on the fire an' no patience for idle talk." },
    { id = "g_back", when = { metBefore = true }, text = "Ach, company. If ye've come tae watch me work, stand back an' don't touch anythin'." },
    { id = "g_muren", when = { questActive = TODO_QUEST("Tormus Deepforge") }, text = "Muren sent ye, did he? Then ye've killed Vejrek, an' I'll believe it when I've seen yer hands." },
  },
  notice = {
    { id = "n_smith", cat = "craft", when = { profession = "Blacksmithing" },
      text = "A smith, eh? Ye hold yer hammer too high, I'd guess, but most young smiths do." },
    { id = "n_war", cat = "class", when = { class = "WARRIOR" },
      text = "Ye're a warrior, so let me see yer weapon. Hmph, it's held together by hope, an' I've seen better on a trogg." },
  },
  start = "hello",
  nodes = {
    q4_earn = {
      lines = {
        { id = "q4_earn_l", text = "Once by the deed, an' once by the keepin'. Killin' Dark Irons at Ironband's proves ye can swing, but carryin' the blade a year without lettin' it rust proves ye deserve it, an' I've taken back more than one from a warrior who forgot the second part." },
      },
      choices = {
        { text = "You took them back? They were paid for.", next = "q4_earn2" },
        { text = "A neglected blade shames its maker.", next = "q4_earn2" },
        { text = "I'll keep mine oiled. Something else.", next = "BACK" },
      },
    },
    q4_earn2 = {
      lines = {
        { id = "q4_earn2_l", text = "Paid for wi' a deed, no' coin, an' a deed can be forgotten like anythin' else. I give them a new one when they come back sorry, which most do, for nae warrior wants tae tell the Hall of Arms that Tormus Deepforge took his sword for bein' a slob." },
        { id = "q4_earn2_wa", when = { class = "WARRIOR" }, text = "Paid for wi' a deed, {class}, no' coin, an' ye'll know a deed can be forgotten. I give them a new one when they come back sorry, for nae warrior wants tae tell the Hall of Arms that Tormus Deepforge took his sword for bein' a slob." },
      },
      choices = {
        { text = "I'd be too ashamed to come back.", next = "BACK", reply = "Then ye'd lose twice, which is worse. Pride's a poor whetstone." },
        { text = "Fair. The Hall would never let them forget.", next = "BACK", reply = "Aye, an' that's my real price, if ye want the truth." },
      },
    },
    q4_broken = {
      lines = {
        { id = "q4_broken_l", text = "Once, in forty years. A mace, snapped clean at the head, brought back by a lass from Thelsamar who'd hit a trogg so hard the iron gave before the skull did. I'd quenched it a breath too fast, an' I knew it the moment I saw the grain." },
      },
      choices = {
        { text = "What did you do with it?", next = "q4_broken2" },
        { text = "Even a master can make one mistake.", next = "q4_broken2" },
      },
    },
    q4_broken2 = {
      lines = {
        { id = "q4_broken2_l", text = "Made her a new one, an' kept the broken head on my bench so I'd see it every mornin'. My grandmother would've melted it down an' never spoken of it again. What would ye have done, in my boots?" },
      },
      choices = {
        { text = "Kept it, like you did. A smith should face his failures.", next = "BACK", reply = "Aye, an' I face it every day, an' it's made me slower an' better both.", fx = { align = { honor = 1 } } },
        { text = "Melted it down. Nobody needs to see that.", next = "BACK", reply = "My grandmother would've liked ye. I'm no' sure I do, but she would have.", fx = { align = { honor = -1 } } },
        { text = "I'm no smith. I couldn't say.", next = "BACK", reply = "Honest, at least. Most folk who aren't smiths have plenty tae say." },
      },
    },
    w2_taught = {
      lines = {
        { id = "w2_taught_l0", text = "My grandmother, at this very anvil. She'd strike once an' make me strike after, for a whole year, till my blow rang the same as hers. Only then did she let me near a blade." },
      },
      choices = {
        { text = "A year of matching strokes?", next = "w2_taught_year" },
        { text = "A slow way to learn.", next = "BACK" },
      },
    },
    w2_taught_year = {
      lines = {
        { id = "w2_taught_year_l0", text = "Aye, an' I hated every day of it, an' I'd do it again. A smith who cannae hear the iron is only hittin' it. I've had three apprentices since, an' only one o' them could hear." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Tormus Deepforge, smith o' the Great Forge, an' my family's worked iron in this hall since before the kings had beards. I make the grey iron weapons for warriors who've proved their worth, an' nobody else gets one." },
        { id = "h_comp", when = { questActive = TODO_QUEST("Ironband's Compound") }, text = "Ye've no' finished at Ironband's Compound yet. I'll no' put grey iron in yer hands until ye have, so get tae it." },
        { id = "h_done", when = { questDone = TODO_QUEST("Grey Iron Weapons") }, text = "That's my grey iron on yer belt, an' ye're still wearin' it proudly. Keep it oiled, an' it'll outlive ye." },
        { id = "h_old", when = { class = "WARRIOR", minLevel = 30 }, text = "Ye've put my grey iron aside for somethin' heavier, I see, an' I'll no' take offence, for a blade's meant tae be outgrown. Show me what ye carry now, an' I'll tell ye who made it badly." },
      },
      again = {
        { id = "h_again", text = "Anythin' else? These blades won't quench themselves, an' I'll no' let them sit." },
        { id = "h_again2", text = "Talk while the iron's heatin', but keep it short, for I'll hear the colour change before ye've finished." },
      },
      choices = {
        { text = "What makes grey iron special?", next = "iron" },
        { text = "What's at Ironband's Compound?", next = "compound" },
        { text = "This forge must never cool.", next = "forge" },
        { text = "Which grey iron weapon should a warrior choose?", next = "choose", when = { class = "WARRIOR", any = { { questActive = TODO_QUEST("Ironband's Compound") }, { questDone = TODO_QUEST("Ironband's Compound") } } } },
        { text = "I've outgrown your grey iron, Tormus.", next = "outgrown", when = { class = "WARRIOR", minLevel = 25, questDone = TODO_QUEST("Grey Iron Weapons") } },
        { text = "Can you teach me a thing or two?", next = "smithtalk", when = { profession = "Blacksmithing" } },
        { text = "Who taught you to work iron?", next = "w2_taught" },
        { text = "Warriors have to earn your blades twice?", next = "q4_earn" },
        { text = "Has a blade of yours ever come back broken?", next = "q4_broken" },
        { text = "I'll leave you to it.", next = "END" },
      },
    },
    iron = {
      lines = { { id = "ir_default", text = "It's ore from deep under Dun Morogh, an' it takes the heat slow an' gives it up slow. A grey iron blade bends before it breaks, an' a warrior needs that more than he knows." } },
      choices = {
        { text = "Where does the ore come from?", next = "iron_ore" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    iron_ore = {
      lines = { { id = "io_default", text = "From the old shafts, the ones the Dark Irons haven't found yet. I'll no' say more, for I've heard their spies are everywhere these days." } },
      choices = {
        { text = "You think there are spies in Ironforge?", next = "iron_spies" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    iron_spies = {
      big = true,
      lines = { { id = "is_default", text = "A Dark Iron can shave his beard an' wash the soot off his face like any other dwarf, an' that's what worries me. Tell me, would ye report a neighbour if ye only suspected him?" } },
      choices = {
        { text = "Yes. Better safe than sorry.", next = "BACK", reply = "Aye, that's what I'd do, though my wife says I'm too suspicious by half.", fx = { align = { order = 1 } } },
        { text = "No. Suspicion alone isn't proof.", next = "BACK", reply = "That's fair, an' maybe kinder than me, but keep yer eyes open all the same.", fx = { align = { order = -1 } } },
      },
    },
    compound = {
      lines = { { id = "co_default", text = "Ironband's Compound lies south o' Helm's Bed Lake, east o' Kharanos, an' the Dark Irons have taken it an' dug in. There's a load o' Umbral Ore in a strongbox there that I want for the weapons, so fetch it out from under their noses, an' I'll know ye're worth my iron." } },
      choices = {
        { text = "Dark Irons so close to Kharanos?", next = "compound_dark" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    compound_dark = {
      lines = { { id = "cd_default", text = "Aye, an' that's what keeps me up at night, for if they can dig in by the lake, they can dig anywhere. Mind the basement when ye go, for whoever leads them down there will no' be a raw recruit like the ones at the gate." } },
      choices = { { text = "I'll mind the basement. Something else.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
    choose = {
      big = true,
      lines = { { id = "ch_default", text = "Axe, mace, sword or dagger, all o' them forged wi' that Umbral ore, an' I'll tell ye now that the choosin' says more about ye than the weapon does. The mace is for the patient, the axe for the stubborn, the sword for the quick, an' the dagger for the ones who should've been rogues." } },
      choices = {
        { text = "The axe. Stubborn suits me.", next = "BACK", reply = "Ha! A proper dwarf's answer, that.", fx = { affinity = 1 } },
        { text = "The mace. I'll wait for the right blow.", next = "BACK", reply = "Good, patience is the rarest metal in this hall.", fx = { trait = { cautious = 1 } } },
        { text = "The sword. Quick hands win fights.", next = "BACK", reply = "Until they meet a dwarf wi' a mace. Choose it anyway.", fx = { trait = { brave = 1 } } },
      },
    },
    outgrown = {
      lines = { { id = "og_default", text = "Course ye have, for grey iron's for the first year an' no' the tenth. Hang it on a wall somewhere, an' when a young one asks ye what it was for, tell them about Vejrek an' the Compound, for that's what it's really made of." } },
      choices = {
        { text = "I've hung it above my bed already.", next = "BACK", reply = "Good. That's the best place for it, an' the worst place for a thief.", fx = { affinity = 2 } },
        { text = "I sold it to a merchant, honestly.", next = "BACK", reply = "Hmph. Then some trogg will be carryin' it next spring, an' I'll have tae make another.", fx = { trait = { witty = 1 } } },
      },
    },
    forge = {
      lines = { { id = "fo_default", text = "It hasnae cooled in my lifetime, nor my grandfather's, an' the day it does, Ironforge will be finished. Every smith in this hall feeds it, an' we're proud o' it." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    smithtalk = {
      lines = { { id = "sm_default", text = "Bengus Deepforge's the trainer, an' he'll teach ye properly. But I'll tell ye one thing: watch the colour, no' the clock, for the iron tells ye when it's ready." } },
      choices = { { text = "Thanks for the tip.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Deepforges have worked iron in this hall for generations, an' I'm no different, save that I'm better at it than most." } },
    _none = { { id = "tp_none", text = "Unless it's iron or fire, I couldnae care less about it, so ask me about one o' those." } },
  },
}

---------------------------------------------------------------------------
-- Roetten Stonehammer: Reclaimers Inc. agent pacing the Library, recruiting for work in Desolace.
---------------------------------------------------------------------------
P:NPC {
  key = "mf_roetten", id = TODO_NPC("Roetten Stonehammer"), name = "Roetten Stonehammer", title = "Reclaimers Inc.",
  bible = "bibles/more_folk.md", role = "questgiver", tier = "quest",
  communities = { "ironforge" }, temper = { "restless", "salesman" }, values = { "profit", "practical" },
  notices = { "greenness", "craft" },
  impression = {
    first = "He talks about Desolace as though it were a gold mine.",
    third = "{name} met Roetten Stonehammer, a Reclaimers Inc. agent in the Ironforge Library who recruits for salvage work in Desolace.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my favourite recruit! Reclaimers Inc. could use more folk like you, and Desolace could use a bit more cheer as well." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. If you've come to work, there's Desolace, and if you've come to complain, I'll need that in writing." },
    { id = "g_hi", text = "Reclaimers Inc., at your service! Well, at our service, really, but you'll be paid for it." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, you again! Thought any more about Desolace? It's not as bad as they say, mostly." },
  },
  notice = {
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy" },
      text = "An alchemist! Then you already know what a clean Desolace reagent fetches, and you'll understand why I can't sit still." },
    { id = "n_vet", cat = "greenness", when = { minLevel = 30 },
      text = "Now you've the look of someone who could cross Desolace and come back with the cargo, which is exactly the sort we're after." },
    { id = "n_young", cat = "greenness", when = { maxLevel = 25 },
      text = "You're a bit green for our line of work, if you don't mind me saying. Come back with a few more scars." },
  },
  start = "hello",
  nodes = {
    w2_best = {
      lines = {
        { id = "w2_best_l0", text = "A chest of dwarven coin off a wreck near the Barrens coast, three generations lost, with the family's seal still on the lock. We found the family in the Commons and gave them their share, which is more than a goblin outfit would have done." },
      },
      choices = {
        { text = "Were they grateful?", next = "w2_best_family" },
        { text = "You could have kept it all.", next = "BACK" },
      },
    },
    w2_best_family = {
      lines = {
        { id = "w2_best_family_l0", text = "Grateful enough to invest, which is how we bought the boat we use now. Gratitude with interest; that's the best kind, I always say, and I say it to anyone who'll stand still long enough." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Roetten Stonehammer, Reclaimers Inc. We recover things, lost cargo and sunken chests and the like, from places too dangerous for honest merchants to go. Right now that's Desolace, and we're short of hands." },
        { id = "h_active", when = { questActive = TODO_QUEST("Reclaimers' Business in Desolace") }, text = "Off to Desolace, are you? Find our people at Nijel's Point, and tell them Roetten sent you, and don't drink the water." },
      },
      again = {
        { id = "h_again3", text = "Something more? Go on, the ship's late anyway, and so is everything else this week." },
        { id = "h_again", text = "Be quick about it. I've letters to write and a ship to catch." },
        { id = "h_again2", text = "Walk with me, if you don't mind, and talk as we go." },
      },
      choices = {
        { text = "What's in Desolace worth recovering?", next = "desolace" },
        { text = "What does Reclaimers Inc. do, exactly?", next = "company" },
        { text = "You're pacing a groove into the Library floor.", next = "pacing" },
        { text = "A library seems an odd place to recruit, doesn't it?", next = "library" },
        { text = "I know what Desolace reagents are worth.", next = "reagents", when = { profession = { "Alchemy", "Herbalism" } } },
        { text = "I've finished your company's business in Desolace.", next = "done", when = { questDone = TODO_QUEST("Reclaimers' Business in Desolace") } },
        { text = "What's the best thing Reclaimers ever recovered?", next = "w2_best" },
        { text = "Farewell, Roetten.", next = "END" },
      },
    },
    desolace = {
      lines = { { id = "de_default", text = "Shipwrecks along the coast, for one, like the Karnitol, which went down with a chest nobody's ever recovered. And there's reagents to gather, odd things only Desolace grows, that alchemists pay handsomely for." } },
      choices = {
        { text = "Tell me about the Karnitol.", next = "desolace_karnitol" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    desolace_karnitol = {
      lines = { { id = "dk_default", text = "Merchant ship, sank off the coast with her captain's chest still aboard. The naga have been circling the wreck, which means there's something in it worth having." } },
      choices = {
        { text = "Or something that's better left alone.", next = "desolace_left" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    desolace_left = {
      big = true,
      lines = { { id = "dl_default", text = "Ha! Spoken like someone who's never had to make payroll. Tell me, would you leave a fortune at the bottom of the sea because it might be cursed?" } },
      choices = {
        { text = "If it's cursed, yes. Not worth the risk.", next = "BACK", reply = "Poor, but alive, and there's something to be said for that.", fx = { align = { light = 1 } } },
        { text = "No. A fortune's a fortune.", next = "BACK", reply = "Now you're talking like a Reclaimer! I like you already.", fx = { align = { light = -1 } } },
      },
    },
    company = {
      lines = { { id = "co_default", text = "We find what's lost and return it to whoever pays, mostly the original owner, sometimes not. It's honest work, if you squint, and better paid than mining." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    pacing = {
      lines = { { id = "pa_default", text = "Am I? The librarians keep giving me looks, so I suppose I must be. Our last shipment from Nijel's Point is a week late, and I can't think about anything else." } },
      choices = { { text = "I hope it turns up.", next = "BACK", fx = { affinity = 1 } } },
    },
    library = {
      lines = { { id = "li_default", text = "A wreck is only worth chasing if you know what she carried, and every chart and shipping record in Khaz Modan is under this roof, kept by the Explorers' League. Mae Paledust lets me read the manifests so long as I keep my voice down, which I mostly manage." } },
      choices = {
        { text = "The League doesn't mind you profiting from its records?", next = "library_league" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    library_league = {
      lines = { { id = "ll_default", text = "The League digs for knowledge and we dig for cargo, and we stay out of each other's holes. Laris Geardawdle over there has even asked me to bring him back a jar of anything that oozes, and I've told him I'll think about the price." } },
      choices = {
        { text = "You'd charge a scholar for a jar of slime?", next = "library_price" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    library_price = {
      lines = { { id = "lp_default", text = "I'd charge my own mother for a jar of slime, if she wanted it carried out of Desolace past the centaur. Carriage is the cost, friend, and the slime itself comes free." } },
      choices = { { text = "I'll remember that. Something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    reagents = {
      lines = { { id = "re_default", text = "You know the trouble, too: everything worth picking out there grows beside something that wants to kill you. We pay by the bundle at Nijel's Point, and we pay better for bundles that aren't crushed." } },
      choices = {
        { text = "I pack my herbs properly.", next = "BACK", reply = "That puts you ahead of our last three hires, and I mean that kindly.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    done = {
      lines = { { id = "dn_default", text = "So I heard, and the letter from Nijel's Point spoke well of you, which they never do. The shipment's still late, mind, but that's the sea's fault and not yours." } },
      choices = { { text = "Glad it went well. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    nijels_point = { { id = "tp_nijel", text = "It's the Alliance's foothold in Desolace, up in the northern hills, and our people keep an office there. It's the only place in that whole grey country where you can sleep without one hand on your purse." } },
    explorers_league = { { id = "tp_league", text = "Good neighbours, if a little slow to get to the point. They'll spend a year measuring a wall that we'd have crated and shipped in a week." } },
    desolace = { { id = "tp_desolace", text = "Grey, dusty and full of centaur, but rich as anything if you know where to dig." } },
    background = { { id = "tp_bg", text = "I'm a Reclaimer. That says it all, really." } },
    _none = { { id = "tp_none", text = "Couldn't say, friend, unless there's money in it." } },
  },
}

---------------------------------------------------------------------------
-- Pilot Longbeard: retired gyrocopter pilot in the Hall of Arms, friend of the Brassbolts brothers.
---------------------------------------------------------------------------
P:NPC {
  key = "mf_longbeard", id = TODO_NPC("Pilot Longbeard"), name = "Pilot Longbeard",
  bible = "bibles/more_folk.md", role = "questgiver", tier = "quest",
  communities = { "ironforge" }, temper = { "jovial", "nostalgic" }, values = { "friendship", "adventure" },
  notices = { "race", "craft" },
  impression = {
    first = "He has a story ready for anyone who stands still.",
    third = "{name} met Pilot Longbeard, a jovial dwarf pilot in the Hall of Arms with friends among the racers of the Shimmering Flats.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ho, there's a face I've been hopin' for! Sit down, for I've a story tae tell ye about the time my engine caught fire over Loch Modan." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. I'd tell ye a story, but ye didnae listen tae the last one, so I'll save my breath for the gyrocopter." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "Up late, are ye? So am I, for an old pilot never sleeps sound wi'out an engine hummin' under him." },
    { id = "g_hi", text = "Ho there! Pilot Longbeard, at your service, though my flyin' days are fewer than they were." },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Have ye been tae the Shimmering Flats yet? Tell me everythin'." },
  },
  notice = {
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "Ye've oil under yer nails, an' that's the mark o' somebody who'd keep a gyrocopter in the air instead o' just ridin' in one." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome! I've flown wi' more gnomes than dwarves, an' they've never once let me down, except when they forgot the fuel." },
  },
  start = "hello",
  nodes = {
    q4_gryphon = {
      lines = {
        { id = "q4_gryphon_l", text = "Ha, now there's a question tae start a fight in any tavern in Khaz Modan! A gryphon thinks for itself an' won't fly intae a mountain, but a gyrocopter doesnae bite ye, doesnae need feedin', an' doesnae look at ye like ye're dinner when ye're late with the oats." },
      },
      choices = {
        { text = "The Wildhammer would say the gryphon, surely.", next = "q4_gryphon2" },
        { text = "A machine that won't bite sounds better to me.", next = "q4_gryphon2" },
        { text = "I'll stay out of that fight. Another question.", next = "BACK" },
      },
    },
    q4_gryphon2 = {
      lines = {
        { id = "q4_gryphon2_l", text = "They would, loudly, an' Gryth Thurden up at the gryphon roost says the same every time I pass him. But I'll tell ye a secret: on a cold mornin' over the Steppes, wi' my engine coughin', I'd have traded every bolt in her for a bird that wanted tae get home as much as I did." },
      },
      choices = {
        { text = "So the gryphon wins after all.", next = "BACK", reply = "Dinnae tell Gryth, or I'll never hear the end of it." },
        { text = "Machines don't get tired, though.", next = "BACK", reply = "No, but they get shot, an' they don't care if ye live. That's the difference, in the end." },
      },
    },
    q4_still = {
      lines = {
        { id = "q4_still_l", text = "No' since my knees went, an' the army doesnae lend gyrocopters tae old pilots who tell too many stories. I go out tae the airfield now an' then an' watch the young ones take off, an' I shout advice they cannae hear over the engines." },
      },
      choices = {
        { text = "Do you miss it?", next = "q4_still2" },
        { text = "They'd probably appreciate the advice anyway.", next = "BACK", reply = "Maybe, if they could hear it over the engines. I miss it every day, an' that's the truth under all the stories." },
      },
    },
    q4_still2 = {
      lines = {
        { id = "q4_still2_l", text = "Every day, an' that's the truth under all the stories. Have ye ever been up yerself, friend, high enough tae see the whole of Dun Morogh laid out white below ye?" },
      },
      choices = {
        { text = "On a gryphon, yes. It's like nothing else.", next = "BACK", reply = "Then ye know, an' ye'll forgive an old pilot for goin' on about it.", fx = { affinity = 1 } },
        { text = "Never. I keep my feet on the ground.", next = "BACK", reply = "Then go, once, before ye're old. The ground'll still be there when ye come back." },
        { text = "I've flown in a gyrocopter or two.", next = "BACK", when = { race = "Gnome" }, reply = "Course ye have, yer folk built half of them! Then ye know the sound an engine makes when it's happy.", fx = { affinity = 1 } },
      },
    },
    w2_landing = {
      lines = {
        { id = "w2_landing_l0", text = "Straight intae the roof o' the Thunderbrew Distillery, durin' the harvest festival, in front o' half o' Kharanos. I came through the ceilin' an' landed on a table, an' a dwarf handed me a mug before I'd stopped spinnin'." },
      },
      choices = {
        { text = "Was anyone hurt?", next = "w2_landing_hurt" },
        { text = "That's a landing worth remembering.", next = "BACK" },
      },
    },
    w2_landing_hurt = {
      lines = {
        { id = "w2_landing_hurt_l0", text = "Only the roof an' my pride. Belm made me pay for the beams, an' the gyrocopter's still in the rafters, if ye look up from the bar. They hang lanterns from it now." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I flew gyrocopters for the army back in the day, an' now I mostly tell stories about it. But I've friends out at the Shimmering Flats, the Brassbolts brothers, an' they could use a hand." },
        { id = "h_active", when = { questActive = TODO_QUEST("The Brassbolts Brothers") }, text = "Off tae the Flats, are ye? Tell the Brassbolts I said hello, an' tell them their engine's still too loud." },
      },
      again = {
        { id = "h_again3", text = "Still here? Good, for the recruits round here have heard all my stories twice." },
        { id = "h_again", text = "Stories enough for a week, friend, and you've only heard two. Pick another." },
        { id = "h_again2", text = "Now that's what I like, a good question. Got another?" },
      },
      choices = {
        { text = "Who are the Brassbolts brothers?", next = "brothers" },
        { text = "Tell me about your flying days.", next = "flying" },
        { text = "You must know Pilot Stonegear.", next = "stonegear" },
        { text = "The Hall of Arms is an odd roost for a pilot.", next = "hall" },
        { text = "I know my way around an engine.", next = "engine", when = { any = { { profession = "Engineering" }, { race = "Gnome" } } } },
        { text = "I've met your friends on the Flats.", next = "met", when = { questDone = TODO_QUEST("The Brassbolts Brothers") } },
        { text = "What was your worst landing?", next = "w2_landing" },
        { text = "Gryphon or gyrocopter, Pilot? Which is better?", next = "q4_gryphon" },
        { text = "Do you ever still go up?", next = "q4_still" },
        { text = "Farewell, Pilot.", next = "END" },
      },
    },
    brothers = {
      lines = { { id = "br_default", text = "Two gnomes who race rocket cars across the salt flats in Thousand Needles, an' they're the fastest things on wheels I've ever seen. They're racin' against a goblin team, an' it's gettin' nasty." } },
      choices = {
        { text = "Nasty how?", next = "brothers_nasty" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    brothers_nasty = {
      lines = { { id = "bn_default", text = "Sabotage, mostly, an' a few blown tyres that weren't accidents. The goblins'll do anythin' tae win, an' my friends are too honest by half." } },
      choices = {
        { text = "Then they should fight dirty too.", next = "brothers_dirty" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    brothers_dirty = {
      big = true,
      lines = { { id = "bd_default", text = "Tell them that, an' they'll no' hear it. I've tried. What would ye do, if ye were them?" } },
      choices = {
        { text = "Win clean. Let the goblins disgrace themselves.", next = "BACK", reply = "Aye, they'd say the same, an' I'm proud o' them for it, even if it costs them.", fx = { align = { honor = 1 } } },
        { text = "Sabotage the goblins first. Fair's fair.", next = "BACK", reply = "Ha! I like ye, but don't tell the brothers I said so.", fx = { align = { honor = -1 } } },
      },
    },
    flying = {
      lines = { { id = "fl_default", text = "I flew scouting runs over the Burning Steppes durin' the Second War, an' I've the burns tae prove it. A gyrocopter's a wonderful thing until somethin' starts shootin' at it." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    stonegear = {
      lines = { { id = "st_default", text = "Every pilot in Khaz Modan knows every other, an' Stone's one o' the best o' the young ones. He's out at Steelgrill's Depot now wi' that siege engine o' his, an' I hear he talks tae it more than tae folk." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    hall = {
      lines = { { id = "hl_default", text = "Odd, but the airfield's a long cold climb an' the Hall has a fire an' folk tae talk at. Muren Stormpike lets me sit so long as I don't tell his young warriors that the real fightin' is done from the air." } },
      choices = {
        { text = "And do you tell them anyway?", next = "hall_tell" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hall_tell = {
      lines = { { id = "ht_default", text = "Every chance I get, an' Muren pretends he cannae hear me. Belia Thundergranite says I'm worse than her bears for noise, an' she may be right, though the bears never flew over Blackrock." } },
      choices = { { text = "You like it here, I think.", next = "BACK", fx = { affinity = 1 } }, { text = "Let me ask you about something else.", next = "BACK" } },
    },
    engine = {
      lines = {
        { id = "en_default", text = "Then tell me this, for the Brassbolts an' I have argued it for years: is it better tae build an engine that's fast, or one that comes home every time?" },
        { id = "en_gnome", when = { race = "Gnome" }, text = "O' course ye do, ye were likely born holdin' a spanner. So settle an argument for me: should an engine be built fast, or built tae come home every time?" },
      },
      choices = {
        { text = "One that comes home. A pilot matters more than a race.", next = "BACK", reply = "That's a pilot's answer, an' it's kept me alive, though it never won me a race.", fx = { align = { order = 1 } } },
        { text = "Fast. Nobody remembers the careful ones.", next = "BACK", reply = "Ha! Ye'd get on wi' the brothers, an' ye'd likely lose yer eyebrows alongside them.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    met = {
      lines = { { id = "me_default", text = "Did ye now! An' are they well, an' is that rocket car still held together wi' hope an' rivets? I'd fly out myself if my knees would take the landin'." } },
      choices = {
        { text = "They're well, and still racing.", next = "BACK", reply = "Then that's the best news I've had this month, an' I thank ye for carryin' it back.", fx = { affinity = 1 } },
      },
    },
  },
  topics = {
    gyrocopters = { { id = "tp_gyro", text = "Gnomish cleverness wi' dwarven nerve in the seat, an' that's the only way they've ever worked. Ye fly them by ear, for when the engine changes its tune ye've about a breath tae find somewhere flat." } },
    burning_steppes = { { id = "tp_steppes", text = "I've seen it from above, an' it's all ash an' orc fires as far as the mountain. I didnae care for it then, an' I'd no' care for it now." } },
    shimmering_flats = { { id = "tp_flats", text = "Salt as far as the eye can see, an' rocket cars racin' across it. Best place in the world, if ye ask me." } },
    background = { { id = "tp_bg", text = "I'm an old pilot wi' more stories than sense." } },
    _none = { { id = "tp_none", text = "No idea, friend, unless it flies." } },
  },
}

---------------------------------------------------------------------------
-- Artilleryman Sheldonore: Commons artilleryman who thinks bows are for sissies.
---------------------------------------------------------------------------
P:NPC {
  key = "mf_sheldonore", id = TODO_NPC("Artilleryman Sheldonore"), name = "Artilleryman Sheldonore",
  bible = "bibles/more_folk.md", role = "questgiver", tier = "quest",
  communities = { "ironforge" }, temper = { "loud", "boastful" }, values = { "proud", "craft" },
  notices = { "class", "craft" },
  impression = {
    first = "He seems to think archery is a hobby for elves.",
    third = "{name} met Artilleryman Sheldonore, a gun-loving dwarf in the Commons who thinks arrows are for sissies.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ha, my favourite shot! Come here an' tell me what ye've brought down since I saw ye last, an' dinnae spare the details." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. If ye've come tae talk about bows again, ye can keep walkin', for I've a rifle tae clean." },
    { id = "g_dwarf", when = { race = "Dwarf" }, text = "A dwarf, good! Now tell me ye carry a rifle an' no' one o' those bent sticks, an' we'll be friends." },
    { id = "g_hi", text = "Bang! Ha, made ye jump, didn't I? Artilleryman Sheldonore, an' I love the sound o' a good rifle." },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Ye've no' taken up the bow, I hope?" },
    { id = "g_active", when = { questActive = TODO_QUEST("Arrows Are For Sissies") }, text = "Got what I asked for yet? I'm itchin' tae get to work." },
  },
  notice = {
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "Is that powder I smell on ye? An engineer! Now there's a trade that understands a proper bang." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter, eh? If that's a bow on yer back, we need tae have a word." },
  },
  start = "hello",
  nodes = {
    q4_gates = {
      lines = {
        { id = "q4_gates_l", text = "Day an' night, an' the crews polish them like they're the crown jewels. Ye'll have walked past the big cannons at the gates o' Ironforge on the way in, an' I'll wager ye didnae look up, which is exactly what an attacker would do, right before he stopped walkin'." },
      },
      choices = {
        { text = "Have they ever fired them since the war?", next = "q4_gates2" },
        { text = "I did look up, actually. They're impressive.", next = "BACK", reply = "Then ye've a better eye than most attackers. Once a year we fire them wi' nae shot, just tae shake the snow off the mountain an' remind the troggs." },
        { text = "I'll look next time. Ask you something else?", next = "BACK" },
      },
    },
    q4_gates2 = {
      lines = {
        { id = "q4_gates2_l", text = "Once a year, at the turnin' o' winter, wi' nae shot in them, just tae shake the snow off the mountain an' remind the troggs who lives here. The whole Commons rattles, an' the gnomes in Tinker Town complain for a week, an' I sleep like a babe that night." },
      },
      choices = {
        { text = "That sounds like a sight worth seeing.", next = "BACK", reply = "A sight an' a sound, an' ye'll feel it in yer teeth. Come in winter." },
        { text = "The gnomes have a point.", next = "BACK", reply = "Eh? Speak up! Ach, never mind, I heard ye. They don't." },
      },
    },
    q4_ears = {
      lines = {
        { id = "q4_ears_l", text = "Twenty years o' standin' beside a cannon when it goes off, that's how, an' we were supposed tae stuff our ears wi' wool, but wool's for sheep. By the end o' the Second War I could only hear the gun itself, an' some days I think it was the only thing worth hearin'." },
      },
      choices = {
        { text = "Do you regret not using the wool?", next = "q4_ears2" },
        { text = "That's a high price for a trade.", next = "BACK", reply = "It is, an' I pay it every time my grandchildren whisper. I tell every young gunner tae use the wool, an' they look at me like I've gone soft." },
      },
    },
    q4_ears2 = {
      lines = {
        { id = "q4_ears2_l", text = "Regret it? Some, aye, when my grandchildren whisper an' I miss it. I tell every young gunner in the Military Ward tae use the wool, an' they look at me like I've gone soft, which is what I'd have done at their age." },
      },
      choices = {
        { text = "Keep telling them. Some will listen.", next = "BACK", reply = "Eh? Oh, aye. Some will, an' they'll be the ones who hear their grandchildren." },
        { text = "They'll learn the hard way, like you did.", next = "BACK", reply = "That's the dwarven way, I'm afraid. We learn everythin' the loud way." },
      },
    },
    w2_gun = {
      lines = {
        { id = "w2_gun_l0", text = "A siege cannon on the west wall, so big it took four o' us tae load an' two tae aim. We fired it once in anger durin' the Second War, at a column o' orc wolf-riders comin' up the pass, an' they turned back." },
      },
      choices = {
        { text = "Did it hit them?", next = "w2_gun_hit" },
        { text = "One shot and they ran? Impressive.", next = "BACK" },
      },
    },
    w2_gun_hit = {
      lines = {
        { id = "w2_gun_hit_l0", text = "Not a one, between ye an' me. Hit the mountainside above them an' brought down half a cliff. Ye'd be surprised how quick an orc turns round when the mountain starts comin' tae meet him." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I served on the big guns along the walls for twenty years, an' I've never met a problem that couldnae be solved by more powder. Arrows are for sissies, an' I'll say it tae any elf's face." },
        { id = "h_done", when = { questDone = TODO_QUEST("Arrows Are For Sissies") }, text = "There's the one who saw sense! How's that rifle treatin' ye? Better than any bow, I'll wager." },
      },
      again = {
        { id = "h_again3", text = "Eh? Ask it again, an' louder this time, for the guns took the top off my hearin' years ago." },
        { id = "h_again", text = "Somethin' more? Make it loud, my ears are no' what they were." },
        { id = "h_again2", text = "Louder, if ye've more tae ask!" },
      },
      choices = {
        { text = "You really hate bows, don't you?", next = "bows" },
        { text = "What did you do on the walls?", next = "walls" },
        { text = "My bow has served me well.", next = "defend", when = { class = "HUNTER" } },
        { text = "The Commons is a quiet post for a gunner.", next = "commons" },
        { text = "I mix my own powder.", next = "powder", when = { profession = "Engineering" } },
        { text = "What was the biggest gun you ever fired?", next = "w2_gun" },
        { text = "Are the guns on the gates still manned?", next = "q4_gates" },
        { text = "How did the guns take your hearing?", next = "q4_ears" },
        { text = "Farewell, Sheldonore.", next = "END" },
      },
    },
    bows = {
      lines = { { id = "bo_default", text = "I don't hate them, I just don't respect them. A bow's a stick wi' a string, an' a rifle's a work o' art, made by dwarven hands wi' dwarven powder." } },
      choices = {
        { text = "So you want me to switch?", next = "bows_switch" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    bows_switch = {
      lines = { { id = "bs_default", text = "I want ye tae see sense, an' I'll make it worth yer while. Bring me what I need, an' I'll show ye what a proper gun can do." } },
      choices = {
        { text = "What makes a rifle better than a bow?", next = "bows_better" },
        { text = "I'll think about it.", next = "BACK" },
      },
    },
    bows_better = {
      lines = { { id = "bb_default", text = "Range, noise an' the look on a troll's face when the shot lands, an' ye don't need arms like a blacksmith tae draw it. Any dwarf can learn the rifle, an' the elves need a hundred years tae learn the bow." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK" } },
    },
    walls = {
      lines = { { id = "wa_default", text = "Manned the cannons, an' kept the powder dry, an' kept the Horde off the gates in the Second War. Loud work, an' I loved every minute o' it." } },
      choices = {
        { text = "Did you ever fire on the orcs yourself?", next = "walls_orcs" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    walls_orcs = {
      big = true,
      lines = { { id = "wo_default", text = "More times than I can count, an' I'd do it again tomorrow. Tell me, d'ye think the orcs can be trusted now, with this new Horde o' theirs?" } },
      choices = {
        { text = "Never. Keep the powder dry.", next = "BACK", reply = "Music tae my ears! Keep yer rifle loaded.", fx = { align = { order = 1 } } },
        { text = "Maybe. People can change.", next = "BACK", reply = "Hmph. Maybe, but I'll believe it when I see it.", fx = { align = { order = -1 } } },
      },
    },
    defend = {
      big = true,
      lines = { { id = "de_default", text = "Has it, now? Then ye've no' seen what a dwarven rifle can do. Will ye give one a try, at least?" } },
      choices = {
        { text = "I'll try one. I'm not too proud to learn.", next = "BACK", reply = "That's the spirit, an' once ye've felt a good stock against yer shoulder, ye'll never look back.", fx = { align = { honor = 1 } } },
        { text = "No. My bow and I are done talking.", next = "BACK", reply = "Suit yerself, but don't come cryin' when yer string snaps.", fx = { align = { honor = -1 } } },
      },
    },
    commons = {
      lines = { { id = "cm_default", text = "Quiet! Wi' the auctioneers bellowin' an' Lieutenant Rotimer shoutin' for volunteers ten paces off? I came down off the walls for a rest, an' I've had less peace here than I had beside a cannon." } },
      choices = {
        { text = "You and Rotimer must get along.", next = "commons_rotimer" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    commons_rotimer = {
      lines = { { id = "cr_default", text = "He's a good lad wi' a good cause, an' I'll no' hear a word against the Stormpike. I only wish he'd ask for gunners instead o' axes, for one decent battery would settle that valley by teatime." } },
      choices = { { text = "You should tell him that.", next = "BACK", reply = "I have, an' loudly. He says Vanndar's got cannons enough, which shows ye what officers know.", fx = { trait = { witty = 1 } } }, { text = "Can we turn to something else?", next = "BACK" } },
    },
    powder = {
      lines = { { id = "po_default", text = "Do ye, now! Then ye'll know it's all in the grain, for coarse powder throws a ball an' fine powder throws a tantrum. Who taught ye, somebody up in Tinker Town?" } },
      choices = {
        { text = "I mostly learned by blowing things up.", next = "BACK", reply = "Ha! That's the only school worth attendin', so long as ye graduate wi' all yer fingers.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    second_war = { { id = "tp_war", text = "The Horde came at Khaz Modan wi' everythin' it had, an' the gates o' Ironforge never opened for them. I like tae think my battery had a say in that." } },
    stormpike = { { id = "tp_storm", text = "Good dwarves in a hard valley. Rotimer'll tell ye the rest, whether ye ask him or no'." } },
    rifles = { { id = "tp_rifles", text = "Buy dwarven, keep it oiled, an' never lend it tae a gnome who says he can improve it. That's forty years o' wisdom, free." } },
    background = { { id = "tp_bg", text = "I'm an artilleryman, an' proud o' it. Twenty years on the guns." } },
    _none = { { id = "tp_none", text = "Eh? Speak up! Oh, never mind, I wouldnae know anyway." } },
  },
}

---------------------------------------------------------------------------
-- Alexander Calder: human warlock trainer in Bonegrip's Runes and Dooms.
---------------------------------------------------------------------------
P:NPC {
  key = "mf_calder", id = TODO_NPC("Alexander Calder"), name = "Alexander Calder", title = "Warlock Trainer",
  bible = "bibles/more_folk.md", role = "trainer", tier = "service",
  communities = { "ironforge" }, temper = { "cold", "precise" }, values = { "power", "knowledge" },
  notices = { "class", "race" },
  impression = {
    first = "Alexander Calder stands among Gerrig Bonegrip's shelves in a dark coat, a tall human in a cavern built for dwarves. He speaks as if each word costs him, and he rarely blinks.",
    third = "{name} met Alexander Calder, a human warlock trainer in the Forlorn Cavern.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You have come back down the stairs again. I find that I am glad of it, which is not something I often say." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. I will teach what you have paid to learn, and nothing more, and I would prefer you did not linger." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "The cavern is quieter at this hour, and I prefer it. Speak softly, if you must speak." },
    { id = "g_back", when = { metBefore = true }, text = "You have come back down the stairs. Most do not, once they have seen the shelves." },
    { id = "g_hi", text = "Yes? If you've come to learn, I'll teach you, and if not, I'd prefer you didn't linger among the books." },
    { id = "g_lock", when = { class = "WARLOCK" }, text = "Another of the craft, and in one piece. I trust your servants have been behaving themselves?" },
    { id = "g_lockh", when = { class = "WARLOCK", race = "Human" }, text = "A human warlock under Ironforge rather than under Stormwind. Either the Lamb's cellar was too crowded for you, or you have the sense I had." },
  },
  notice = {
    { id = "n_holy", cat = "class", when = { class = { "PALADIN", "PRIEST" } },
      text = "You carry the Light in here as if it were a lantern in a cellar. Hold it as high as you like, but do not expect me to squint." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome. Your people take to this art more readily than the dwarves do, and I have never decided whether that is curiosity or simply a lack of fear." },
    { id = "n_lock", cat = "class", when = { class = "WARLOCK" },
      text = "You carry the shadow well. Some take years to stop flinching from it." },
    { id = "n_steed", cat = "class", when = { class = "WARLOCK", minLevel = 40 },
      text = "You have walked a long way on your own feet for someone of your standing. We should speak about that." },
  },
  start = "hello",
  nodes = {
    hello = {
      narr = "He closes the book he was reading without marking the page, as though he already knows where he left off.",
      lines = {
        { id = "h_default", text = "Alexander Calder. I teach those who would master the shadow, in a cavern where nobody asks too many questions, and the dwarves tolerate us, which is more than Stormwind ever did." },
        { id = "h_lock", when = { class = "WARLOCK" }, text = "Then you are a student, and I will tell you what I tell all of them: I teach power, and what you do with it is a matter for you and whatever gods still speak to you. What would you learn today?" },
      },
      again = {
        { id = "h_again3", text = "You have more questions. Ask them quietly, please, because Gerrig's customers startle easily." },
        { id = "h_again", text = "Is there anything else? I would ask you to be brief." },
        { id = "h_again2", when = { class = "WARLOCK" }, text = "Go on, then, and ask what you came down here to ask." },
      },
      choices = {
        { text = "A pact should be kept to the letter, even with a demon.", next = "BACK", reply = "A demon keeps its bargains to the letter, so you had better keep yours just as closely.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Cheat the demon if you can. It deserves no honesty.", next = "BACK", reply = "A pleasant thought, and a short-lived one, for the demons have been at this game longer than we have.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Train me.", next = "BUSINESS", when = { class = "WARLOCK" } },
        { text = "I'm tired of walking everywhere.", next = "steed", when = { class = "WARLOCK", minLevel = 40 } },
        { text = "What do you teach that the gnomes don't?", next = "power", when = { class = "WARLOCK" } },
        { text = "You chose Ironforge over Stormwind to teach?", next = "stormwind" },
        { text = "Isn't what you teach dangerous?", next = "danger" },
        { text = "You teach out of the back of a bookshop.", next = "shop" },
        { text = "The Light has no quarrel with you, if you keep control.", next = "holy", when = { class = { "PALADIN", "PRIEST" } } },
        { text = "Farewell.", next = "END" },
      },
    },
    stormwind = {
      lines = { { id = "st_default", text = "There are warlocks in Stormwind, beneath the Slaughtered Lamb, but they're watched closely by the Church. Here, the dwarves care more about whether we pay our rent than what we do with our evenings." } },
      choices = {
        { text = "Who teaches in the Lamb's cellar?", next = "lamb" },
        { text = "I had something else on my mind, then.", next = "BACK" },
      },
    },
    lamb = {
      lines = {
        { id = "lb_default", text = "Demisette Cloyce, who trained me and still writes to remind me of it, and Gakin the Darkbinder, who sets the bindings. They are good teachers working under a cathedral's shadow, and a teacher who is always looking over his shoulder cannot look closely at anything else." },
      },
      choices = {
        { text = "Is that the only reason you left?", next = "lamb2" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    lamb2 = {
      lines = { { id = "lb2_default", text = "No. Some years ago the Defias broke into the cellar and carried off tomes that should never have left it, and the Church's answer was to watch us harder rather than to catch the thieves. I decided I would rather be trusted by dwarves than suspected by my own city." } },
      choices = {
        { text = "The Defias have warlocks of their own, then.", next = "BACK", reply = "They have stolen books and a few fools who can read them, and that is worse than having warlocks." },
        { text = "That's a fair grievance.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    danger = {
      lines = { { id = "da_default", text = "Of course it is, and so is a forge, and so is a rifle. Power is always dangerous to those who can't control it, and only somewhat less dangerous to those who can." } },
      choices = {
        { text = "And can you control it?", next = "danger_control" },
        { text = "I'll take your word for it.", next = "BACK" },
      },
    },
    danger_control = {
      big = true,
      lines = { { id = "dc_default", text = "I've controlled it for twenty years, and I'm still here. Tell me, do you think power should be feared, or mastered?" } },
      choices = {
        { text = "Feared. Some power should never be touched.", next = "BACK", reply = "Then the warlock's path isn't yours, and perhaps that's for the best.", fx = { align = { light = 1 } } },
        { text = "Mastered. Fear is for the weak.", next = "BACK", reply = "Now that's an answer I can respect, and I'd ask you to remember it the first time you're afraid.", fx = { align = { light = -1 } } },
      },
    },
    power = {
      lines = {
        { id = "pw_gnome", when = { race = "Gnome" }, text = "Briarthorn and Thistleheart teach you to keep a demon from killing you, which is necessary and dull. I teach you what to do with it once it has stopped trying, and that is the part that wins wars against the Legion." },
        { id = "pw_default", text = "The gnomes teach you to keep a demon from killing you, which is necessary and dull. I teach you what to do with it once it has stopped trying, and that is the part that wins wars against the Legion." },
      },
      choices = {
        { text = "You sound ambitious for a teacher.", next = "power2" },
        { text = "Back to the other questions.", next = "BACK" },
      },
    },
    power2 = {
      big = true,
      lines = { { id = "pw2_default", text = "I am ambitious, and I see no shame in it, since the Burning Legion is the most ambitious thing in creation and I would rather not meet it with modest goals. What about you, {class}? Why did you take this road?" } },
      choices = {
        { text = "For power. I'll not be weak again.", next = "BACK", reply = "An honest answer, and a dangerous one, which is how the honest ones usually are.", fx = { align = { light = -1 } } },
        { text = "To turn the Legion's weapons back on them.", next = "BACK", reply = "That's the answer the gnomes give, and I've noticed they live longer than the rest of us.", fx = { align = { light = 1 } } },
        { text = "I'm still working that out.", next = "BACK", reply = "Then work it out before your demon does it for you." },
      },
    },
    steed = {
      lines = { { id = "sd_default", text = "You're ready for the Felsteed, which is a demon of the Nether made to carry a rider and nothing more. I teach the summoning of it here, and it will bear you faster than any horse in Katie Hunter's paddock, though it will never once be glad of you." } },
      choices = {
        { text = "A demon that only carries me? Is it safe?", next = "steed2" },
        { text = "Then teach me.", next = "BUSINESS" },
      },
    },
    steed2 = {
      lines = { { id = "sd2_default", text = "Safer than most, because it has no wit to plot with, only hooves and fire. Feed it nothing, thank it never, and dismiss it before you dismount in a town, because the dwarves have very long memories for scorched cobbles." } },
      choices = { { text = "Never thank it. Noted.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
    shop = {
      lines = { { id = "sh_default", text = "Gerrig Bonegrip rents me the corner, and in return my students buy his books. It is a sensible arrangement, since he asks nothing about my lessons and I ask nothing about where his manuscripts come from." } },
      choices = {
        { text = "What do you make of Gerrig?", next = "shop_gerrig" },
        { text = "Do the dwarves ever send you students?", next = "shop_students" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    shop_gerrig = {
      lines = { { id = "sg_default", text = "He is a collector, and collectors are safer than believers. A man who wants a forbidden book in order to own it will rarely do anything so foolish as read it aloud." } },
      choices = { { text = "That is a thin sort of comfort.", next = "BACK", reply = "It is the only sort this cavern offers, and I have learned to be content with it." }, { text = "Let's move on.", next = "BACK" } },
    },
    shop_students = {
      lines = { { id = "ss_default", text = "Very few, because a dwarf who feels the pull usually drinks until it goes away. Most who come down these stairs are gnomes from Tinker Town or humans who found Stormwind too watchful, and I turn away the ones who are only angry, since anger is a poor reason to open a door that does not close again." } },
      choices = {
        { text = "At least you turn some away.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you, then.", next = "BACK" },
      },
    },
    holy = {
      lines = { { id = "hy_default", text = "That is more generous than your Church has ever been, and I will accept it in the spirit you offer it. Control is the whole of what I teach, as it happens, and the rest is only vocabulary." } },
      choices = { { text = "Then we understand each other.", next = "BACK", fx = { affinity = 1 } }, { text = "I'll keep an eye on you all the same.", next = "BACK", reply = "Do, by all means. I have been watched by better." } },
    },
  },
  topics = {
    stormwind = { { id = "tp_sw", text = "A handsome city with a cathedral at its heart and my colleagues in its cellar. I did not care to live under a floor." } },
    demons = { { id = "tp_demons", text = "They are servants, and a servant you do not watch becomes a master. That is the first lesson, and for some students it is also the last." } },
    forlorn_cavern = { { id = "tp_cavern", text = "It is damp, ill lit, and avoided by everyone with a reputation to keep. I could not have designed a better classroom." } },
    gerrig = { { id = "tp_gerrig", text = "My landlord. He pays for books that others would burn, and I find it more restful not to ask why." } },
    slaughtered_lamb = { { id = "tp_lamb", text = "The tavern in Stormwind's Mage Quarter where I learned the craft, under Demisette Cloyce. The ale was poor and the lessons were not." } },
    background = { { id = "tp_bg", text = "I am a teacher from Stormwind who preferred a mountain over his head to a cathedral. The rest is my own affair." } },
    _none = { { id = "tp_none", text = "I have no interest in that, and I suspect you have better people to ask." } },
  },
}

---------------------------------------------------------------------------
-- Valgar Highforge: senior paladin of the Silver Hand in Ironforge.
---------------------------------------------------------------------------
P:NPC {
  key = "mf_valgar", id = TODO_NPC("Valgar Highforge"), name = "Valgar Highforge", title = "Paladin Trainer",
  bible = "bibles/more_folk.md", role = "trainer", tier = "service",
  communities = { "ironforge" }, temper = { "stern", "kind" }, values = { "faith", "duty" },
  notices = { "class" },
  impression = {
    first = "He speaks gently and expects much of anyone who takes the hammer.",
    third = "{name} met Valgar Highforge, the senior paladin of the Silver Hand in Ironforge.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye've come back again, an' I'm glad o' it, for ye've grown in the Light since last we spoke, an' it shows on ye." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye've come back, which is somethin'. The Light still has room for ye, but I'll want tae see ye earn it." },
    { id = "g_back", when = { metBefore = true }, text = "Ye've returned, an' that's good, for a body that comes back tae this hall o' its own accord is half taught already." },
    { id = "g_human", when = { race = "Human" }, text = "The Light be wi' ye, {g:son|daughter} o' Lordaeron or Stormwind, whichever it is. Yer people brought the Hand tae us, an' ye're welcome here." },
    { id = "g_hi", text = "The Light be with ye. Are ye here tae learn, or tae listen?" },
    { id = "g_pal", when = { class = "PALADIN" }, text = "Welcome back, {g:brother|sister} o' the Hand. What would ye learn today?" },
  },
  notice = {
    { id = "n_dwarfpal", cat = "class", when = { class = "PALADIN", race = "Dwarf" },
      text = "A dwarf o' the Hand. There were few enough of us when I took my oaths, an' it does an old heart good tae see another." },
    { id = "n_lock", cat = "class", when = { class = "WARLOCK" },
      text = "I ken what ye are, an' I'll no' pretend it sits easy wi' me. Mind what ye bring intae this hall." },
    { id = "n_pal", cat = "class", when = { class = "PALADIN" },
      text = "Ye carry the Light well, but mind ye don't carry it proudly." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I'm Valgar Highforge, an' I train paladins for the Silver Hand. It's no' an easy road, an' I'll no' pretend it is, but it's a road worth walkin'." },
      },
      again = {
        { id = "h_again3", text = "Ye've more on yer mind, I can see it. Out wi' it, then, for the Hall's quiet today." },
        { id = "h_again", text = "Anythin' else? The Light is patient, an' so am I." },
        { id = "h_again2", text = "Take yer time; I'll answer what I can." },
      },
      choices = {
        { text = "A paladin keeps his word, even to an enemy.", next = "BACK", reply = "Aye, for the Light doesnae bargain, an' a paladin who lies has stopped bein' one.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "A lie that saves lives is no sin.", next = "BACK", reply = "It may save lives, but it'll cost ye somethin' o' the Light, an' I've seen paladins pay that price.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Train me.", next = "BUSINESS", when = { class = "PALADIN" } },
        { text = "What's become of the Silver Hand?", next = "hand" },
        { text = "What makes a good paladin?", next = "good" },
        { text = "The Hall of Mysteries holds more than paladins.", next = "hall" },
        { text = "I took the same oaths you did.", next = "oaths", when = { class = "PALADIN" } },
        { text = "Who else teaches the Light in Ironforge?", next = "d0_teach" },
        { text = "You train paladins for a war far from here.", next = "d0_war" },
        { text = "Farewell, Valgar.", next = "END" },
      },
    },
    d0_teach = {
      lines = { { id = "d0te_default", text = "Brandur Ironhammer an' Beldruk Doombrow share the work wi' me, an' Azar Stronghammer takes the young ones at Kharanos once Bromos Grummner's done wi' them at Anvilmar. We each teach a wee bit different, which is as it should be, for the Light doesnae come tae everybody by the same door." } },
      choices = {
        { text = "How do you differ from Beldruk?", next = "d0_teach_beldruk" },
        { text = "Many teachers, one Light.", next = "BACK" },
      },
    },
    d0_teach_beldruk = {
      lines = { { id = "d0tb_default", text = "Beldruk teaches mercy first an' I teach duty first, an' we argue about it over supper twice a week. The young ones hear us both an' come out the better for it, though they think we're a pair o' daft old dwarves." } },
      choices = {
        { text = "They'll understand the argument later.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else, Valgar.", next = "BACK" },
      },
    },
    d0_war = {
      lines = { { id = "d0wa_default", text = "Aye, it's far, but no' as far as it was. Refugees from Lordaeron come through the gates wi' tales o' the Plaguelands, an' the Argent Dawn sends word askin' for paladins, so I teach every one as if they'll stand in Andorhal one day." } },
      choices = {
        { text = "Do many of them go north?", next = "d0_war_north" },
        { text = "I'd go north if the order asked it of me.", next = "d0_war_go", when = { class = "PALADIN" } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    d0_war_north = {
      lines = { { id = "d0wn_default", text = "Some never come back at all, an' that's the truth of it. Some join the Argent Dawn at Light's Hope, an' some just walk north wi' a hammer an' nae orders at all. I write tae the ones I can, an' I light a candle for the rest." } },
      choices = { { text = "Keep lighting them. Something else.", next = "BACK" } },
    },
    d0_war_go = {
      lines = { { id = "d0wg_default", text = "I believe ye would, an' I'll no' stop ye. But learn everythin' this hall can teach ye first, for courage on its own has filled too many graves in Lordaeron." } },
      choices = {
        { text = "Then I'll learn first, and go after.", next = "BACK", fx = { trait = { brave = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hand = {
      lines = { { id = "ha_default", text = "We've seen better days. Uther's dead, Lordaeron's fallen, an' the order's scattered tae the winds. But the Light doesnae need a kingdom tae shine, an' we're still here." } },
      choices = {
        { text = "Who leads you now?", next = "hand_lead" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hand_lead = {
      big = true,
      lines = { { id = "hl_default", text = "Nobody, an' everybody, which isnae how it should be. Some say we should rebuild the order; others say we should go north an' fight. What say ye?" } },
      choices = {
        { text = "Rebuild first. A scattered order can't fight.", next = "BACK", reply = "That's my thinkin' too, an' it's a slow, patient road.", fx = { align = { order = 1 } } },
        { text = "Go north now. The dead won't wait.", next = "BACK", reply = "Brave, an' maybe right. I pray for those who've gone.", fx = { align = { order = -1 } } },
      },
    },
    good = {
      lines = { { id = "go_default", text = "Humility, first an' last. The Light gives ye strength, but it can take it away just as quick if ye forget who it's for." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    hall = {
      lines = { { id = "hm_default", text = "Aye, we share it wi' the priests an' the mages, an' it works better than ye'd think. High Priest Rohan keeps the Light's side o' the house, an' the mages keep tae their own corner an' try no' tae set fire tae ours." } },
      choices = {
        { text = "How do paladins and priests differ, to you?", next = "hall_priests" },
        { text = "And the warlocks, down in the Forlorn Cavern?", next = "hall_warlocks" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hall_priests = {
      lines = { { id = "hp_default", text = "A priest carries the Light tae folk who need it, an' a paladin stands between those folk an' whatever means them harm. Rohan would say it's the same work done wi' different tools, an' he's likely right, though my tool is heavier." } },
      choices = { { text = "Well said. Something else.", next = "BACK" } },
    },
    hall_warlocks = {
      big = true,
      lines = { { id = "hw_default", text = "The king permits them, an' so I hold my tongue an' keep my eyes open. There's some in the order who'd have them driven out o' the mountain, an' some who say a warlock ye can see is safer than one ye cannae. Where do ye stand?" } },
      choices = {
        { text = "Watch them, but let them be. They've broken no law.", next = "BACK", reply = "That's the king's own thinkin', an' it's mine on my better days.", fx = { align = { light = 1 } } },
        { text = "Drive them out. Shadow doesn't stay in its corner.", next = "BACK", reply = "Hard words, an' I've heard them from good dwarves. I'll no' say ye're wrong, only that it isnae mine tae order.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    oaths = {
      lines = {
        { id = "oa_default", text = "Then ye ken they're easy tae say an' hard tae keep. I've buried better paladins than me who kept theirs tae the end, an' I think o' them every time a young one kneels here." },
        { id = "oa_dwarf", when = { race = "Dwarf" }, text = "Aye, an' in the same hall, most likely, wi' the forge-heat on yer back. Keep them the way a dwarf keeps a debt, an' ye'll no' go far wrong." },
      },
      choices = { { text = "I'll keep them, Valgar.", next = "BACK", fx = { affinity = 1 } }, { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
  },
  topics = {
    scourge = { { id = "tp_scourge", text = "The dead o' Lordaeron, raised an' driven. Every paladin I train will face them sooner or later, an' I train them wi' that in mind." } },
    rohan = { { id = "tp_rohan", text = "High Priest Rohan tends the Light's flock in this hall. He's a wiser dwarf than me, an' he's kinder about it." } },
    uther = { { id = "tp_uther", text = "The best of us, an' betrayed by the prince he'd trained. I'll say nae more than that, for it still sticks in my throat." } },
    hall_of_mysteries = { { id = "tp_hall", text = "Priests, mages an' paladins under one roof in the Mystic Ward. It's the quietest corner o' Ironforge, which isnae sayin' a great deal." } },
    background = { { id = "tp_bg", text = "I'm a paladin o' the Silver Hand, an' that's all that matters." } },
    _none = { { id = "tp_none", text = "That's past what I know, friend. Bring me a question about the hammer or the vows an' I'll do better." } },
  },
}

---------------------------------------------------------------------------
-- Belia Thundergranite: pet trainer in the Hall of Arms; kin to Regnus the hunter trainer.
---------------------------------------------------------------------------
P:NPC {
  key = "mf_belia", id = TODO_NPC("Belia Thundergranite"), name = "Belia Thundergranite", title = "Pet Trainer",
  bible = "bibles/more_folk.md", role = "trainer", tier = "service",
  communities = { "ironforge" }, temper = { "warm", "brisk" }, values = { "animals", "family" },
  notices = { "class", "pet" },
  impression = {
    first = "She greets the animals before she greets their owners.",
    third = "{name} met Belia Thundergranite, a dwarf pet trainer in the Hall of Arms.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye're back! The bear's already sniffin' at yer boots, an' I'd say that means he's missed ye as much as I have." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Whisht, the cubs are settled, so keep yer voice low an' yer business short, if ye please." },
    { id = "g_back", when = { metBefore = true }, text = "Ye're back! The bear remembers ye, or remembers yer boots, I'm no' sure which." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "Whisht, keep yer voice down, I've only just got the cubs tae settle." },
    { id = "g_hi", text = "Hello there, an' where's yer beast? Oh, ye've none at all, which is a terrible shame, but ye can still come in." },
    { id = "g_hunter", when = { class = "HUNTER", pet = { type = "Beast" } }, text = "Hello, hunter, an' hello tae you too, {pet}! Come here an' let me have a look at ye." },
    { id = "g_train", when = { questActive = TODO_QUEST("Training the Beast") }, text = "Ah, ye've tamed yer first beast, have ye? Come here an' let me teach ye how tae look after it." },
  },
  notice = {
    { id = "n_hunter_nopet", cat = "class", when = { class = "HUNTER" },
      text = "A hunter! I can always tell, for ye lot look at the beasts before ye look at me, an' quite right too." },
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "That's a fine {pet} ye've got there. I can tell ye feed it well." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Belia Thundergranite, pet trainer, an' my cousin Regnus teaches the huntin' side o' things. A hunter's only as good as the beast at their side, an' a beast's only as good as the care it gets." },
      },
      again = {
        { id = "h_again3", text = "Still here? Then mind yer fingers near the cages, an' ask what ye like." },
        { id = "h_again", text = "I've a bear in the back who wants his supper, so ask quick." },
        { id = "h_again2", text = "Aye, I'm listenin'." },
      },
      choices = {
        { text = "A beast should be tamed with patience, never with a whip.", next = "BACK", reply = "Aye, the patient way's the only way, for a beast broken by a whip will bite the hand that broke it.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Break a beast fast with a whip. It learns quicker.", next = "BACK", reply = "It learns tae hate ye quicker, an' then it learns where yer throat is.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Train my pet.", next = "BUSINESS", when = { class = "HUNTER" } },
        { text = "How do you train a beast?", next = "train" },
        { text = "You seem fond of animals.", next = "fond" },
        { text = "The Hall of Arms is full of beasts as well as blades.", next = "hall" },
        { text = "What do you make of my companion?", next = "mypet", when = { pet = { type = "Beast" } } },
        { text = "What's the hardest beast you ever trained?", next = "hardest" },
        { text = "Grif sent me to learn how to keep a beast.", next = "hp_tb", when = { class = "HUNTER", questActive = TODO_QUEST("Training the Beast") } },
        { text = "What does a beast need from me, as the years go on?", next = "hp", when = { class = "HUNTER", minLevel = 10 } },
        { text = "How do humans fare with beasts, Belia?", next = "hp_human", when = { race = "Human", class = "HUNTER" } },
        { text = "The beasts of my isle were different from these.", next = "hp_sky", when = { race = "Skyborne", class = "HUNTER" } },
        { text = "Farewell, Belia.", next = "END" },
      },
    },
    hp_tb = {
      lines = { { id = "hptb_default", text = "Did he, now! Then ye've tamed somethin' on his hill an' come all this way wi' it, an' I'm glad tae see ye both. I'll teach yer beast new tricks for a few coppers, an' I'll teach you tae feed it right an' keep it happy, which is the half Grif forgets tae mention." } },
      choices = {
        { text = "What does a beast need most?", next = "hp" },
        { text = "Thank you, Belia. I'll look after it.", next = "BACK", reply = "Ye will, I can see it in how ye stand next tae it. Off ye go, then, an' come back when it's learned somethin'.", fx = { affinity = 1 } },
      },
    },
    hp = {
      hub = true,
      lines = {
        { id = "hp_default", text = "Food, an' the right food, an' a hunter who notices when it's unhappy. A beast learns tae trust ye a wee bit every day ye keep it fed an' alive, an' if ye neglect it, it'll leave ye, an' there's nae gettin' it back." },
        { id = "hp_pet", when = { pet = { type = "Beast" } }, text = "Look at {pet}'s ears, now, for that's where a beast tells ye how it's feelin'. Food, the right food an' a hunter who notices when it's unhappy, that's all it needs, an' ye'd be amazed how many forget the third." },
      },
      again = { { id = "hp_again", text = "Anythin' more? Mind the cages." } },
      choices = {
        { text = "What's the right food?", next = "hp_food" },
        { text = "How does my beast learn new tricks?", next = "hp_tricks" },
        { text = "What if my beast dies in a fight?", next = "hp_dies" },
        { text = "I have another question for you, Belia.", next = "hello" },
      },
    },
    hp_food = {
      lines = { { id = "hpf_default", text = "Depends on the beast. A boar'll eat anythin' ye drop, a bear likes fish an' fruit an' bread, an' a cat or wolf wants meat an' looks at ye like ye've insulted its mother if ye offer a biscuit. Feed it somethin' near its own strength, for a beast grown past wolf meat won't thank ye for it." } },
      choices = {
        { text = "I'll carry what it likes, even if it costs me.", next = "BACK", reply = "That's a good hunter, an' yer beast will know it, even if ye never see it say so.", fx = { align = { light = 1 } } },
        { text = "It'll eat what I have, or go hungry.", next = "BACK", reply = "Then it'll go hungry, an' then it'll go, an' ye'll have only yerself tae blame.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hp_tricks = {
      lines = { { id = "hpt_default", text = "Two ways. I can teach it, for a few coppers an' a bit o' patience, or ye can tame a wild beast that knows the trick already an' learn it from them yourself, an' then teach yer own. Either way, the more yer beast trusts ye, the more it can learn, for a wary beast won't take instruction." } },
      choices = {
        { text = "Then I'll earn its trust first.", next = "BACK", reply = "Aye, an' the rest follows, as it always does." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hp_dies = {
      lines = { { id = "hpd_default", text = "Then ye revive it, for ye'll have learned how, an' ye say sorry, an' ye mean it. It'll come back, but each time it dies on ye it trusts ye a little less, an' a beast that's been dropped too often learns no' tae trust anyone again." } },
      choices = {
        { text = "Then I'll never let it die for my mistakes.", next = "BACK", reply = "That's a promise I like tae hear, an' I hope ye keep it.", fx = { trait = { kind = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hp_human = {
      lines = { { id = "hph_default", text = "Better than I expected, an' I'll say so tae anyone. There were nae human hunters when I was a girl, an' the first ones I met handled their beasts like plough horses, but the ones comin' through now are gentler, an' the beasts like them for it." } },
      choices = {
        { text = "We learned from dwarves, so it's your credit.", next = "BACK", reply = "Ha! Flatterer. I'll take it, though, an' tell Regnus.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hp_sky = {
      lines = { { id = "hps_default", text = "I'd expect so, an' I'd love tae hear about them some day, for I've never seen anythin' that lived on a cloud. But a beast's a beast wherever it comes from, an' it wants food an' a kind word, so the old lessons should hold." } },
      choices = {
        { text = "They held on the isle. They'll hold here.", next = "BACK", reply = "Then ye'll do grand, an' so will yer beast.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    train = {
      lines = { { id = "tr_default", text = "Patience, kindness, an' plenty o' meat. A beast learns faster from a full belly than a sharp word, an' it remembers who fed it." } },
      choices = {
        { text = "And if it won't learn?", next = "train_wont" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    train_wont = {
      big = true,
      lines = { { id = "tw_default", text = "Then ye're doin' somethin' wrong, no' the beast. Some hunters think a sharp hand teaches quicker. What do ye think?" } },
      choices = {
        { text = "Kindness, always. A beast trusts what's kind to it.", next = "BACK", reply = "That's it exactly! Ye'll make a fine hunter.", fx = { align = { light = 1 } } },
        { text = "A firm hand. Beasts respect strength.", next = "BACK", reply = "Respect, maybe, but no' love, an' a beast that doesnae love ye won't stand by ye when it counts.", fx = { align = { light = -1 } } },
      },
    },
    fond = {
      lines = { { id = "fo_default", text = "Fond? I'd sooner talk tae a ram than most dwarves, an' the ram would have more sense. Regnus says I'm daft, but he talks tae his wolf more than he talks tae me." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    hall = {
      lines = { { id = "hl_default", text = "Fur an' feathers everywhere, an' the warriors grumble about the smell, an' I tell them they smell worse after drill. Regnus an' Daera Brightspear teach the huntin', Ulbrek Firehand stables the beasts, an' I teach the beasts their manners." } },
      choices = {
        { text = "Which beasts do dwarves take to best?", next = "hall_beasts" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hall_beasts = {
      lines = { { id = "hb_default", text = "Bears, every time, for a Dun Morogh bear is stubborn, hungry an' loyal, an' so is a dwarf. The young ones want a snow leopard because it looks grand, an' then they find out a leopard does what it pleases." } },
      choices = {
        { text = "And what would you choose?", next = "hall_choice" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hall_choice = {
      lines = { { id = "hc_default", text = "A boar, an' ye can laugh, for Regnus does. A boar will charge anythin' ye point it at an' eat anythin' ye drop, an' I've never asked more than that o' any companion." } },
      choices = { { text = "A sensible beast. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    mypet = {
      lines = { { id = "mp_default", text = "Let me see. Bright eyes, a good coat, an' {pet} keeps lookin' back at ye tae see what ye'll do next, which is the best sign there is. Ye've done well by this one, an' I don't say it tae everybody." } },
      choices = {
        { text = "We look after each other.", next = "BACK", reply = "Aye, an' that's the whole o' the craft, right there.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hardest = {
      lines = { { id = "hd_default", text = "A crag boar that'd been kept on a chain by a fool o' a trapper, an' wouldnae let anybody within ten paces. I sat outside his pen wi' a bucket o' turnips for a fortnight an' never once reached for him, an' on the fifteenth day he came tae me." } },
      choices = { { text = "A fortnight of turnips. That's patience.", next = "BACK", fx = { affinity = 1 } }, { text = "I had something else on my mind.", next = "BACK" } },
    },
  },
  topics = {
    ulbrek = { { id = "tp_ulbrek", text = "Ulbrek Firehand keeps the stable next tae me. He's a soft hand wi' a frightened beast, an' I trust him wi' any o' mine." } },
    dun_morogh = { { id = "tp_dm", text = "Snow, pine an' the best bears in Khaz Modan. If ye want a companion that'll stand a winter, look there first." } },
    regnus = { { id = "tp_regnus", text = "My cousin, an' the better shot o' the two of us, though I'll thank ye no' tae tell him I said so." } },
    beasts = { { id = "tp_beasts", text = "Feed them before ye feed yerself, an' never raise yer hand tae one. Everythin' else is practice." } },
    background = { { id = "tp_bg", text = "I'm a Thundergranite an' a pet trainer, an' I love my work." } },
    _none = { { id = "tp_none", text = "No idea, friend. Ask me about beasts instead." } },
  },
}

---------------------------------------------------------------------------
-- Lieutenant Rotimer: Stormpike Guard recruitment officer in the Commons.
---------------------------------------------------------------------------
P:NPC {
  key = "mf_rotimer", id = TODO_NPC("Lieutenant Rotimer"), name = "Lieutenant Rotimer", title = "Stormpike Guard Recruitment Officer",
  bible = "bibles/more_folk.md", role = "soldier", tier = "service",
  communities = { "ironforge" }, temper = { "loud", "earnest" }, values = { "duty", "clan" },
  notices = { "greenness", "soldier" },
  impression = {
    first = "He believes every word he shouts about Alterac Valley.",
    third = "{name} met Lieutenant Rotimer, a Stormpike Guard recruitment officer calling for volunteers in the Commons.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's an arm the Guard's already proud of! Step up, an' let me tell ye how much the Stormpikes still talk about ye." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "The Stormpike Guard takes any arm that'll fight, an' that includes yers, more's the pity. Sign up an' be quick about it." },
    { id = "g_war", when = { class = { "WARRIOR", "PALADIN" }, minLevel = 51 }, text = "Now there's an arm the Guard could use! Step up, an' let me tell ye where it's needed." },
    { id = "g_hi", text = "The Stormpike Guard needs ye! Have ye heard about Alterac Valley?" },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Ready tae sign up yet?" },
    { id = "g_rep", when = { reputation = { faction = "Stormpike Guard", min = "honored" } }, text = "There's one o' ours! The Guard's proud o' ye, an' so am I." },
  },
  notice = {
    { id = "n_vet", cat = "soldier", when = { minLevel = 51 },
      text = "Now ye're the sort I've been shoutin' for all week! Ye've the look o' somebody who's stood in a line an' held it." },
    { id = "n_dwarf", cat = "soldier", when = { race = "Dwarf" },
      text = "A dwarf, an' fit tae fight. I'll no' need tae explain tae ye what kin are worth." },
    { id = "n_young", cat = "greenness", when = { maxLevel = 50 },
      text = "Ye're a bit young for Alterac yet, but come back when ye've grown a bit." },
  },
  start = "hello",
  nodes = {
    w2_been = {
      lines = {
        { id = "w2_been_l0", text = "Twice, an' I came back wi' a frostbitten ear an' a Frostwolf arrow in my shield, which I keep on the wall at home. Vanndar sent me back tae recruit, for he says I shout louder than any horn the Guard owns." },
      },
      choices = {
        { text = "What's Vanndar like?", next = "w2_been_vann" },
        { text = "Better to fight than shout about it.", next = "BACK" },
      },
    },
    w2_been_vann = {
      lines = {
        { id = "w2_been_vann_l0", text = "Stern as granite an' twice as stubborn, an' the Frostwolves fear him for it. He doesnae make speeches; he walks the line before a battle an' looks every dwarf in the eye. That's worth a hundred speeches." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Lieutenant Rotimer, Stormpike Guard. Our kin are fightin' the Frostwolf orcs in Alterac Valley, an' we need every axe an' rifle Ironforge can spare." },
      },
      again = {
        { id = "h_again3", text = "Louder, if ye can, over the auctioneers, for they've been outshoutin' me all mornin'." },
        { id = "h_again", text = "Anythin' else? I've a crowd tae shout at." },
        { id = "h_again2", text = "Quick, then, before the auctioneers start up again an' drown us both." },
      },
      choices = {
        { text = "A soldier should keep faith with his company, whatever the cost.", next = "BACK", reply = "Aye, an' that's what the Stormpike Guard's built on, through every snowdrift in Alterac.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "A clever soldier looks after himself first.", next = "BACK", reply = "Then he'll make a poor Stormpike, for the Frostwolves come for the dwarf who stands alone.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What's happening in Alterac?", next = "alterac" },
        { text = "Why should I fight for the Stormpikes?", next = "why" },
        { text = "You've a hard crowd to recruit from.", next = "crowd" },
        { text = "I've already fought for the Guard.", next = "fought", when = { reputation = { faction = "Stormpike Guard", min = "friendly" } } },
        { text = "What does a recruit need before heading to Alterac?", next = "d0_kit" },
        { text = "Are the Stormpikes an Ironforge clan?", next = "d0_clan" },
        { text = "Have you been to Alterac yourself?", next = "w2_been" },
        { text = "Farewell, Lieutenant.", next = "END" },
      },
    },
    d0_kit = {
      lines = { { id = "d0ki_default", text = "Warm boots first, for the valley's colder than Dun Morogh an' the wind comes straight off the Frostwolf ridges. Then a weapon ye trust, an' enough sense tae follow orders when a battle's goin' sideways." } },
      choices = {
        { text = "How does a recruit reach the valley?", next = "d0_kit_road" },
        { text = "Boots before glory. That's sensible.", next = "BACK" },
      },
    },
    d0_kit_road = {
      lines = { { id = "d0kr_default", text = "South through the Wetlands, north again by Arathi, then intae Hillsbrad an' up the mountain roads till the Stormpike pickets stop ye. Ask the militia at Southshore for the way; they've watched enough dwarves march past tae draw ye a map." } },
      choices = {
        { text = "A long march for a cold war.", next = "BACK" },
        { text = "I had something else on my mind, Lieutenant.", next = "BACK" },
      },
    },
    d0_clan = {
      lines = { { id = "d0cl_default", text = "Aye, Ironforge dwarves through an' through, an' Vanndar's kin have served this mountain for generations. The expedition went north wi' the king's blessin', so when the Frostwolves came at them, they came at Ironforge." } },
      choices = {
        { text = "So the throne backs the war?", next = "d0_clan_throne" },
        { text = "Then their fight is my clan's fight too.", next = "BACK", when = { race = "Dwarf" }, reply = "Now that's a mountain heart talkin'! Tell that tae Dun Baldar when ye get there, an' they'll stand ye a drink." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d0_clan_throne = {
      lines = { { id = "d0ct_default", text = "It backs us wi' words an' a recruitin' post in the Commons, which is me. I'll no' say a word against the king, but the Senate counts every copper sent north twice an' then sends half." } },
      choices = {
        { text = "The Senate's right to count. Wars bleed a treasury dry.", next = "BACK", reply = "Aye, an' a careful purse has kept this mountain standin' when braver ones fell. I'll grant them that much.", fx = { align = { order = 1 } } },
        { text = "Kin in danger shouldn't wait on a counting-house.", next = "BACK", reply = "I'd shout the very same from the Senate floor, if they'd let a lieutenant in.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    alterac = {
      lines = { { id = "al_default", text = "The Stormpike expedition dug intae the valley lookin' for relics an' iron, an' the Frostwolves didnae like it. Now it's war, an' Commander Vanndar Stormpike is holdin' Dun Baldar against them." } },
      choices = {
        { text = "Who started it?", next = "alterac_start" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    alterac_start = {
      big = true,
      lines = { { id = "as_default", text = "The orcs say we did, an' we say they did, an' I'll no' bore ye wi' the details. What matters is our kin are there, an' they need help. Will ye go?" } },
      choices = {
        { text = "Our kin need us. I'll fight.", next = "BACK", reply = "That's the spirit! Head tae Alterac an' report tae Dun Baldar.", fx = { align = { order = 1 } } },
        { text = "Not for a war over digging rights.", next = "BACK", reply = "Hmph. Suit yerself, but don't come cryin' when the orcs reach the gates.", fx = { align = { order = -1 } } },
      },
    },
    why = {
      lines = { { id = "wh_default", text = "Dwarves, that's who's up there, an' the orcs would take every inch o' Alterac if we let them. An' there's glory in it, if that's what ye're after." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    crowd = {
      lines = { { id = "cw_default", text = "The Commons is the best spot in Ironforge for it, for everybody passes through on the way tae the bank or the auction house. The trouble is they're all thinkin' about their purses, an' Alterac's a long cold way from a purse." } },
      choices = {
        { text = "How many sign on?", next = "crowd_many" },
        { text = "Sheldonore says you need gunners.", next = "crowd_guns" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    crowd_many = {
      lines = { { id = "cy_default", text = "Fewer than I'd like an' more than the senators expected. Most are young an' want a story tae tell, an' I send them north tae the Alterac Mountains an' hope they come home wi' one." } },
      choices = { { text = "I hope they do too.", next = "BACK", fx = { affinity = 1 } }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    crowd_guns = {
      lines = { { id = "cg_default", text = "The Artilleryman says everybody needs gunners, includin' the bakers. He's no' wrong that a battery would help, but I've nae cannon tae give away, only a place in the line." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK" } },
    },
    fought = {
      lines = { { id = "fo_default", text = "Have ye! Then ye've seen Dun Baldar wi' yer own eyes, which is more than I've managed since they gave me this post. Tell me true, how's the line holdin'?" } },
      choices = {
        { text = "It holds, and the Guard fights well.", next = "BACK", reply = "I tell the crowd so every day, an' it's grand tae hear it from somebody who's been.", fx = { affinity = 1 } },
        { text = "It's a hard fight, and it isn't ending soon.", next = "BACK", reply = "Aye, I feared as much. I'll keep shoutin', then.", fx = { trait = { honest = 1 } } },
      },
    },
  },
  topics = {
    dun_baldar = { { id = "tp_baldar", text = "The Stormpike stronghold at the north end o' the valley. It's cold, it's crowded, an' it's ours." } },
    vanndar = { { id = "tp_vanndar", text = "Vanndar Stormpike commands at Dun Baldar, an' ye'll no' meet a harder dwarf nor a fairer one." } },
    frostwolf = { { id = "tp_frost", text = "Orcs who've lived in that valley for years an' mean tae keep it. I'll give them this much, they fight for it." } },
    alterac_valley = { { id = "tp_av", text = "Stormpike land, an' we'll hold it." } },
    background = { { id = "tp_bg", text = "I'm a soldier o' the Stormpike Guard, an' I'm proud o' it." } },
    _none = { { id = "tp_none", text = "No idea, but have ye heard about Alterac?" } },
  },
}
