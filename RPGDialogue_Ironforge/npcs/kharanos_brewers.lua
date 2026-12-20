-- Brewers and tinkers of Kharanos and Brewnall Village: Marleth Barleybrew and Jarven Thunderbrew (the Bitter Rivals
-- prank), Rejold Barleybrew (The Perfect Stout), Ozzie Togglevolt (Gnogaine) and Shelby Stoneflint (stable master).
-- Voices: bibles/kharanos_brewers.md
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Marleth Barleybrew
---------------------------------------------------------------------------
P:NPC {
  key = "dm_marleth", id = TODO_NPC("Marleth Barleybrew"), name = "Marleth Barleybrew", gender = "female",
  bible = "bibles/kharanos_brewers.md", role = "questgiver", tier = "quest",
  communities = { "dunmorogh" }, temper = { "mischievous", "proud" }, values = { "family", "craft" },
  notices = { "race", "drunk" },

  impression = {
    first = "She grinned while planning my raid on the Thunderbrews' cellar.",
    third = "{name} met Marleth Barleybrew of Brewnall Village, who'd like the whole of Dun Morogh to know the Thunderbrews aren't the only brewers in it.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's my favourite accomplice, back at last! Sit down quick, for I've a fresh plan for those Thunderbrews an' it needs a clever pair o' hands." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Well, well. Keep yer voice low an' yer boots quiet, for I've no' forgotten how loud ye were the last time." },
    { id = "g_default", text = "Well now, ye've an honest face an' quiet boots, an' that's exactly what I need. Come here, come here, I've a wee job for ye.", when = { ["not"] = { questDone = TODO_QUEST("Return to Marleth") } } },
    { id = "g_back", when = { metBefore = true }, text = "There's my accomplice! Sit down an' have a mug, for ye've earned one, or ye will have soon enough." },
    { id = "g_fl_eye", when = { flirt = true, chance = 0.4 },
      text = "Well now, ye've broad shoulders for barrel work an' a smile that'd make old Jarven forget what he was guardin'. Come here, {g:lad|lass}, I've a mug wi' yer name on it." },
    { id = "g_fl_back", when = { flirt = true, npcFlagBefore = "fl_sweet" }, cooldown = "3d",
      text = "There's my handsome accomplice! I told cousin Rejold about ye, an' he says I've gone soft, an' I told him tae mind his stout." },
    { id = "g_fl_no", when = { flirt = true, npcFlagBefore = "fl_no" }, once = true,
      text = "Ach, it's you! Dinnae fret, I've no designs on ye but the barrel-swappin' kind, an' those I'll never give up." },
  },

  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf! Then tell me true, an' I'll not be offended: do ye drink Thunderbrew or Barleybrew at home? Ach, don't answer, I can see it on ye." },
    { id = "n_drunk", cat = "drunk", when = { drunk = true },
      text = "Ye've had a few already, I can tell. If it was Thunder Ale, ye'll have a sore head by mornin', an' if it was ours, ye'll want another." },
  },

  start = "hello",
  nodes = {
    mb_forge = {
      lines = {
        { id = "mbt_default", narr = "She slaps the counter hard enough to rattle the mugs.", text = "Oh, I've tried, {g:lad|lass}, believe me I've tried. I hauled six casks up the road on a cart last spring, an' every tavernkeeper in the Commons told me the same thing: they've a contract wi' the Thunderbrews, signed an' stamped by the brewers' guild. Six casks, an' I sold two o' them tae a gnome who thought it was cough syrup." },
      },
      choices = {
        { text = "Who sits on this brewers' guild?", next = "mb_fo_guild" },
        { text = "A gnome mistook your ale for cough syrup?", next = "mb_fo_gnome" },
        { text = "Petition the guild properly. Do it by the rules.", next = "mb_fo_rules", fx = { align = { order = 1 } } },
        { text = "Forget the guild. Sell from a cart by the gate.", next = "mb_fo_cart", fx = { align = { order = -1 } } },
        { text = "Never mind the guild. Something else.", next = "BACK" },
      },
    },
    mb_fo_guild = {
      lines = { { id = "mbfoguild_default", text = "Three old beards who've drunk nothin' but Thunder Ale since the Second War, an' one o' them's married tae a Thunderbrew cousin. I asked for a hearin', an' they put me down for one in two years' time, which in guild years means never." } },
      choices = {
        { text = "Two years? That's barely a dwarf's afternoon.", next = "BACK", reply = "Ha! Aye, but it's a long afternoon when ye're sittin' on full casks.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    mb_fo_gnome = {
      lines = { { id = "mbfognome_default", text = "Burns goin' down, that's the secret: it's dark an' sweet, an' the gnomes have been coughin' ever since they came up out o' Gnomeregan. He came back a week later wantin' a whole barrel, an' swore it cured his wheeze. I didnae argue wi' him." } },
      choices = {
        { text = "Barleybrew Scalder, sold as medicine. Clever.", next = "BACK", reply = "Dinnae say it so loud, or the priests in the Mystic Ward will want a cut.", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    mb_fo_rules = {
      lines = { { id = "mbforules_default", text = "Ye sound like my da, an' he's been sayin' it for forty years, an' we've still no' got a tap in Ironforge. Still, I'll grant ye a guild seal would make the Thunderbrews choke on their own foam, an' I'd pay good silver tae see that." } },
      choices = {
        { text = "Then wait your two years and choke them properly.", next = "BACK", reply = "Two years o' patience. My grandmother would be proud, an' I'd be miserable." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mb_fo_cart = {
      lines = { { id = "mbfocart_default", text = "Now ye're talkin' my language! A wee cart by the gate, a free sip for anyone comin' in out o' the snow, an' by the time they reach the Commons they'll be askin' for Scalder by name. The guards might have somethin' tae say about it, mind." } },
      choices = {
        { text = "Give the guards a free sip too.", next = "BACK", reply = "Ha! Diplomacy in a mug. I knew I liked ye.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    q4_jarven = {
      lines = {
        { id = "q4_jarven_l", text = "Jarven? He's the youngest o' that lot, so they stuck him on the cellar door, where he stands all day starin' at the casks like a hound at a butcher's window. Hand him a mug o' Thunder Ale an' he forgets the whole world, which is the only reason my plan works at all." },
      },
      choices = {
        { text = "You almost sound fond of him.", next = "q4_jarven2" },
        { text = "Won't he get the blame for the swapped barrel?", next = "q4_jarven2" },
        { text = "Poor lad. Let me ask about something else.", next = "BACK" },
      },
    },
    q4_jarven2 = {
      lines = {
        { id = "q4_jarven2_l", text = "Fond? Away wi' ye! Well, maybe a wee bit, for he's the only Thunderbrew who ever said my Scalder had a nice colour, though he whispered it. If old Ragnar shouts at him, I'll send him a barrel o' the good stuff tae make up for it, an' he'll never know who it came from." },
      },
      choices = {
        { text = "Your secret's safe with me, Marleth.", next = "BACK", reply = "It'd better be, or I'll tell everyone in Kharanos ye cried at the bard last night.", fx = { affinity = 1 } },
        { text = "A Barleybrew and a Thunderbrew. Your da would love that.", next = "BACK", reply = "Hush! Don't even say it aloud, the walls in this town have ears an' every one o' them drinks." },
      },
    },
    q4_pour = {
      lines = {
        { id = "q4_pour_l", text = "Coin's coin, an' a thirsty throat's a thirsty throat, whatever height it sits at. The gnomes in Kharanos drink more than ye'd think for their size, an' the human hunters passin' through to Loch Modan always ask for somethin' weaker, which I pretend not tae hear." },
      },
      choices = {
        { text = "What do the gnomes drink?", next = "q4_pour2" },
        { text = "And what would you pour for me?", next = "q4_pour2" },
        { text = "Fair enough. Back to Kharanos business, then.", next = "BACK" },
      },
    },
    q4_pour2 = {
      lines = {
        { id = "q4_pour2_l", text = "The gnomes like it fizzy, an' they keep askin' me tae put bubbles in the Scalder, as if a brew was a contraption. As for ye, {g:lad|lass}, tell me what ye usually drink an' I'll tell ye what's wrong wi' it." },
        { id = "q4_pour2_gn", when = { race = "Gnome" }, text = "Your folk like it fizzy, an' they keep askin' me tae put bubbles in the Scalder, as if a brew was a contraption wi' a valve on it. So what d'ye usually drink, an' how many bubbles does it have?" },
      },
      choices = {
        { text = "Thunder Ale, mostly. It's everywhere.", next = "BACK", reply = "Everywhere, aye, like a cough in winter. Try somethin' wi' a family behind it next time.", fx = { affinity = -1 } },
        { text = "Goldshire's finest, back in Elwynn.", next = "BACK", when = { race = "Human" }, reply = "Elwynn ale? That's barley water wi' ambition, {g:lad|lass}, an' I'll say it tae any human's face." },
        { text = "Whatever's nearest, if I'm honest.", next = "BACK", reply = "Honest, an' a wee bit sad. Ye'll be wantin' a Scalder, then, for it's always nearest in here." },
        { text = "Water, Marleth. I need my wits.", next = "BACK", reply = "Water! In Kharanos! I'll pretend I didnae hear that, for both our sakes." },
      },
    },
    w2_best = {
      lines = {
        { id = "w2_best_l0", text = "Honestly? My grandmother, an' she's been dead thirty years. The Barleybrews make the second best, an' the Thunderbrews make the most, which isnae the same thing, though ye'd never know it from the way they talk." },
      },
      choices = {
        { text = "What made your grandmother's so good?", next = "w2_best_gran" },
        { text = "Thunderbrew's on every table for a reason.", next = "BACK" },
      },
    },
    w2_best_gran = {
      lines = {
        { id = "w2_best_gran_l0", text = "Patience an' spite, she said. She'd let a cask sit a full year just tae spite the Thunderbrews, who'd sell theirs after a season. Nobody's had the patience since; we've only kept the spite." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Marleth Barleybrew, an' my family's been brewin' in Dun Morogh as long as the Thunderbrews, whatever they tell the tourists. They need to learn that theirs isn't the only decent brew in these mountains, an' I've a barrel here that'll teach them.", when = { ["not"] = { questDone = TODO_QUEST("Return to Marleth") } } },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Bitter Rivals") },
          text = "Have ye switched the barrel yet? It's down in the cellar o' the Thunderbrew Distillery, an' if Jarven Thunderbrew's on guard there, ye'll need to give him somethin' to look at besides the barrels." },
        { id = "h_return", tags = { "news" }, when = { questActive = TODO_QUEST("Return to Marleth") },
          text = "Ye did it? Ha! I can just see it now, half o' Kharanos takin' a pull o' Thunder Ale an' gettin' a mouthful o' Barleybrew Scalder instead!" },
        { id = "h_done", when = { questDone = TODO_QUEST("Return to Marleth") },
          text = "Word is the Thunderbrews' regulars have been askin' for 'that new one' all week, an' nobody in the distillery can tell them what it was. I've never been so happy in my life." },
      },
      again = {
        { id = "h_again", text = "Keep yer voice down, now; the Thunderbrews have ears. What's next on yer mind?" },
        { id = "h_again2", text = "I've time, an' I've ale, an' neither one's got Thunderbrew on the barrel, so carry on." },
      },
      choices = {
        { text = "Surely the taverns in Ironforge would stock your Scalder?", next = "mb_forge" },
        { text = "What started the feud with the Thunderbrews?", next = "feud" },
        { text = "What's in Barleybrew Scalder?", next = "scalder" },
        { text = "Isn't swapping their barrel a bit low?", next = "prank" },
        { text = "Tell me about Brewnall Village.", next = "brewnall" },
        { text = "My clan drinks Thunderbrew, Marleth.", next = "clan", when = { race = "Dwarf" } },
        { text = "Why pick me for the job, Marleth?", next = "fl_why", when = { flirt = true } },
        { text = "Who makes the best ale in Dun Morogh, honestly?", next = "w2_best" },
        { text = "What's Jarven Thunderbrew like, under the guard's helmet?", next = "q4_jarven" },
        { text = "Do you ever pour for anyone but dwarves?", next = "q4_pour" },
        { text = "I'll be on my way.", next = "END" },
      },
    },
    fl_why = {
      lines = {
        { id = "fl_why_default", text = "Shall I be honest? Ye've the kind o' smile that gets a body past a cellar door wi'out a word said. The other truth is I'd no' mind lookin' at it a while longer meself." },
        { id = "fl_why_dwarf", when = { race = "Dwarf" },
          text = "That beard, if I'm honest, braided proper an' combed besides, an' a Barleybrew lass notices a beard. I'd no' mind lookin' at it a good while longer, an' that's nothin' tae do wi' barrels." },
      },
      choices = {
        { text = "Then I'll stay a while longer. Pour the Scalder.", next = "fl_why2",
          fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "fl_sweet" } } } },
        { text = "Like the beard? Wait until you see it braided for a feast.", next = "fl_why2", when = { race = "Dwarf" },
          fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "fl_sweet" } } } },
        { text = "I'm here for the prank, Marleth, not for courting.", next = "BACK",
          reply = "Ha! Fair enough, an' a Barleybrew can take no for an answer, so long as the barrel still gets swapped.",
          fx = { trait = { reserved = 1 }, npcFlag = { set = { "fl_no" } } } },
        { text = "I'd sooner court a Thunderbrew, Marleth.", next = "BACK",
          reply = "Ach, that's a low blow, {g:lad|lass}, an' I'll be chewin' on a reply tae it for days.",
          fx = { trait = { witty = 1 }, npcFlag = { set = { "fl_no" } } } },
      },
    },
    fl_why2 = {
      lines = {
        { id = "fl_why2_default", text = "Ha! Ye're a bold one, an' I like a bold one. Mind, if my da ever hears I'm sweet on somebody who's drunk Thunder Ale, he'll write me out o' the family recipe, so we'll keep this between us an' the barrels." },
      },
      choices = {
        { text = "Between us and the barrels, then.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    feud = {
      lines = { { id = "fe_default", text = "The Thunderbrews think they own beer, that's why! Every caravan out o' Ironforge carries their name on the casks, an' every traveller in Kharanos drinks at their distillery, an' nobody ever stops at Brewnall to see what real brewin' tastes like." } },
      choices = {
        { text = "Has it always been this bad?", next = "feud_old" },
        { text = "I have another question for you, Marleth.", next = "BACK" },
      },
    },
    feud_old = {
      lines = { { id = "fo_default", text = "My grandda an' old Ragnar's grandda once fought a duel over a hop field, an' they were both so drunk they missed with every swing an' fell asleep in the field. The families have been arguin' over who won ever since." } },
      choices = {
        { text = "Ha. I'd wager they both lost.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    scalder = {
      lines = { { id = "sc_default", text = "Barley, highland water, a bit o' honey an' a secret I'll take to my grave, an' it goes down hot an' sweet an' leaves ye warm to the toes. One taste an' nobody in that distillery will want Thunder Ale again, mark me." } },
      choices = {
        { text = "So the prank is really an advertisement.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    prank = {
      big = true,
      lines = { { id = "pr_default", text = "Low? It's a free sample, that's all, an' nobody gets hurt, the drinkers get a better beer than they paid for, an' the Thunderbrews get taken down a peg. Mind, Jarven down in the cellar might get a talkin' to for lettin' it happen." } },
      choices = {
        { text = "Then Jarven gets punished for your joke. That's not right.", next = "BACK", reply = "Och, ye've a conscience on ye, and I'll grant ye've a point, so if Ragnar starts shoutin' I'll put in a word for Jarven, quietly, where nobody hears it.", fx = { align = { honor = 1 } } },
        { text = "A good prank always costs somebody. Jarven will live.", next = "BACK", reply = "Ha, now there's a prankster after my own heart, and Jarven's had worse scoldings for less, believe me.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    clan = {
      lines = { { id = "cl_default", text = "Ach, I knew it the moment ye walked in, ye've got that Thunderbrew squint. Never mind, {g:lad|lass}, one mug o' Scalder an' yer clan can change its mind, an' I'll not tell them it was me that turned ye." } },
      choices = {
        { text = "One mug, then. For science.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "My clan's loyal. We'll stay with Thunderbrew.", next = "BACK", fx = { trait = { stern = 1 } } },
      },
    },
    brewnall = {
      lines = { { id = "br_default", text = "A wee village o' brewers up the road, where the Barleybrews have been brewin' since before the Thunderbrews learned to spell. My cousin Rejold's there too, chasin' a daft notion o' the perfect stout brewed wi' a weed the Frostmane trolls grow." } },
      choices = {
        { text = "A weed from the trolls? That sounds like trouble.", next = "BACK", fx = { learn = { "frostmane" } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Can't say I know it, an' I'd wager the Thunderbrews haven't either." } },
  },
}

---------------------------------------------------------------------------
-- Jarven Thunderbrew
---------------------------------------------------------------------------
P:NPC {
  key = "dm_jarven", id = TODO_NPC("Jarven Thunderbrew"), name = "Jarven Thunderbrew",
  bible = "bibles/kharanos_brewers.md", role = "questgiver", tier = "quest",
  communities = { "kharanos" }, temper = { "grumpy", "dutiful" }, values = { "family", "duty" },
  notices = { "drunk", "race", "class" },

  impression = {
    first = "Guarding ale he may not touch has not improved his temper.",
    third = "{name} met Jarven Thunderbrew, who guards the cellar of the Thunderbrew Distillery and is not allowed to drink any of it.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ach, it's you. I'll grant ye're the only one who comes down here wi' a kind word, so ye can stay a while, but dinnae touch the barrels." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Ye've no' got a mug, an' ye're no' family, so tell me quick why I shouldnae throw ye back up the stair." },
    { id = "g_default", text = "Hmph. Who let ye down here? This cellar's family only, an' I don't recall ye bein' family." },
    { id = "g_back", when = { metBefore = true }, text = "Down the stair again, are ye? Ye've not got a mug on ye, have ye? No? Then what good are ye?" },
  },

  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "Ye move too quiet for my likin', an' I've barrels tae think of. Keep yer hands where I can see them." },
    { id = "n_drunk", cat = "drunk", when = { drunk = true },
      text = "Ye've been drinkin'. I can smell it from here, an' I'm jealous, an' I want ye to know I'm jealous." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf, at least. Ye'll understand the cruelty o' guardin' a cellar ye can't drink from." },
  },

  start = "hello",
  nodes = {
    w2_else = {
      lines = {
        { id = "w2_else_l0", text = "Brewin'. I've a recipe in my head for a dark stout wi' honey an' smoke in it, an' Ragnar won't let me near a vat till I've \"proved my responsibility,\" which means standin' here dry till I'm grey." },
      },
      choices = {
        { text = "Tell me about the stout.", next = "w2_else_stout" },
        { text = "Prove him wrong, then. Stand your watch.", next = "BACK" },
      },
    },
    w2_else_stout = {
      narr = "He lowers his voice as if the barrels might report him.",
      lines = {
        { id = "w2_else_stout_l0", text = "Pine smoke from Coldridge, heather honey from the Barleybrew side o' the hills, an' a Gnomeregan trick for coolin' the wort that I'll no' tell ye. I'd call it Cellar Watch, an' I'd drink the first barrel alone." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Jarven Thunderbrew, guardian o' the family cellar. There's all this booze down here an' I've strict orders not to touch it, so I stand here all day smellin' it like a dog at a butcher's window." },
        { id = "h_distract", tags = { "news" }, when = { questActive = TODO_QUEST("Bitter Rivals") },
          text = "If only I could get a taste o' some Thunder Ale, that would sharpen my wits, no lyin'. Ye wouldn't happen to have a mug o' the stuff, would ye, an' be feelin' generous?" },
        { id = "h_drank", tags = { "news" }, when = { questDone = TODO_QUEST("Distracting Jarven") },
          text = "That Thunder Ale ye brought me was the best thing that's happened in this cellar all year. Though somethin' tastes off in barrel nine since, an' I can't think what." },
        { id = "h_found", when = { questDone = TODO_QUEST("Return to Marleth") },
          text = "Somebody swapped a barrel on my watch, an' Ragnar's not spoken to me since. If I ever find out who did it, they'll be cleanin' these vats with their beard." },
      },
      again = {
        { id = "h_again3", text = "Ye're still here, an' I'm still dry. Ask yer question an' let me get back tae my countin'." },
        { id = "h_again", text = "Make it quick, whatever it is, for I'm on watch." },
        { id = "h_again2", text = "Nothin' else tae do but stand here an' suffer, so ye may as well talk." },
      },
      choices = {
        { text = "Rejold says he'll win the winter vote this year.", next = "jv_vote" },
        { text = "You can't drink a drop of it? That seems cruel.", next = "orders" },
        { text = "What's down here worth guarding?", next = "barrels" },
        { text = "What do you think of the Barleybrews?", next = "barleybrews" },
        { text = "Here, have a Thunder Ale on me.", next = "BUSINESS", when = { questActive = TODO_QUEST("Distracting Jarven") } },
        { text = "Do the Thunderbrews ever bless their vats?", next = "priest", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "It's a long watch down here.", next = "watch" },
        { text = "A dwarf who can't drink has my sympathy.", next = "dwarf", when = { race = "Dwarf" } },
        { text = "What would you be doing if you weren't guarding the cellar?", next = "w2_else" },
        { text = "I'll leave you to your watch.", next = "END" },
      },
    },

    jv_vote = {
      lines = {
        { id = "jvv_default", narr = "He snorts so hard his beard bounces.", text = "Barleybrew says that every year! Eleven winters runnin', the Thunderbrew cask has won, an' eleven winters runnin' he's sworn the next one's his. His stout tastes like a wet boot that's been told about hops. Ye can quote me." },
      },
      choices = {
        { text = "Have you ever tasted his newest batch?", next = "jv_vo_taste" },
        { text = "What's the secret to your lager?", next = "jv_vo_secret" },
        { text = "Tradition wins. The old Thunderbrew recipe is the best.", next = "jv_vo_old", fx = { align = { order = 1 } } },
        { text = "Maybe Rejold's experiments will surprise you.", next = "jv_vo_new", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    jv_vo_taste = {
      lines = {
        { id = "jvvt_default", text = "Once, in secret, behind the inn. It was... no' terrible. Don't ye dare tell him that. If Barleybrew ever finds out a Thunderbrew drank his stout an' didn't spit, I'll never hear the end o' it." },
      },
      choices = {
        { text = "Your secret's safe with me.", next = "BACK", reply = "It had better be. I know where ye drink.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    jv_vo_secret = {
      lines = {
        { id = "jvvs_default", text = "Patience, an' a cellar colder than a frost giant's heart, an' a recipe four hundred years old. Ye'll get no more than that from me, no' if ye bring a whole keg o' gold." },
      },
      choices = {
        { text = "Worth a try, at least.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    jv_vo_old = {
      lines = {
        { id = "jvvo_default", narr = "He slaps the nearest barrel proudly.", text = "Finally, a sensible head on yer shoulders! Four hundred years an' never a bad batch. Barleybrew can chase his shimmerweed an' troll spices. We'll keep winnin'." },
      },
      choices = {
        { text = "To the Thunderbrews!", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    jv_vo_new = {
      lines = {
        { id = "jvvn_default", text = "Surprise me? He'll poison half o' Kharanos first. But aye, maybe. Every few hundred years somethin' new comes along that's worth the drinkin'. Just no' this year. This year's mine." },
      },
      choices = {
        { text = "We'll see.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    orders = {
      lines = { { id = "or_default", text = "Ragnar's orders. Last spring I had one wee taste from each barrel to make sure they'd come along proper, an' by the time I'd finished the row I'd sung the whole o' the Ballad o' Khaz Modan to the rats. Ragnar says that's not what a guard's for." } },
      choices = {
        { text = "Ragnar has a point.", next = "orders_point" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    orders_point = {
      big = true,
      lines = { { id = "op_default", text = "Aye, he does, an' I hate it. But what's a family business if ye can't sample the family product? I've half a mind to sneak a mug when nobody's lookin', an' the other half o' my mind keeps tellin' on me." } },
      choices = {
        { text = "Orders are orders, Jarven. Keep your hands off the barrels.", next = "BACK", reply = "Aye, aye, I know it, an' ye sound just like Ragnar, which is no compliment, but I'll keep my hands in my pockets till ye're gone at least.", fx = { align = { order = 1 } } },
        { text = "One mug won't hurt. Ragnar will never know.", next = "BACK", reply = "Ye're a terrible influence, an' I like ye for it, but Ragnar knows every drop in these barrels by heart, an' I'd sooner face the troggs than his ledger.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    barrels = {
      lines = { { id = "ba_default", text = "Thunder Ale, mostly, the finest drink in Khaz Modan, an' a few casks o' the special for the King's table in Ironforge. If anyone so much as breathes on those, it's my beard, so I count them every hour." } },
      choices = {
        { text = "Then I'll keep my breath off them.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    barleybrews = {
      lines = { { id = "bb_default", text = "Sour folk with sour beer, an' they've been jealous o' this family for three generations. Marleth Barleybrew would sell her own beard to see us embarrassed, an' I keep an eye on that cellar door for that very reason." } },
      choices = {
        { text = "I'm sure she means no harm.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    priest = {
      lines = { { id = "pr_default", text = "Not if Ragnar can help it, for he says the Light has no business in a brewer's yeast. Still, I'd not turn ye away if ye said a wee word over barrel nine, for it's been tastin' strange lately." } },
      choices = {
        { text = "I'll say a word for barrel nine.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    watch = {
      lines = { { id = "wt_default", text = "From first light till the tavern shuts, an' the only company's the rats an' whatever noise comes down through the floor. I can tell ye who's singin' up there by the stamp o' their boots, an' Granis Swiftaxe's recruits stamp the loudest." } },
      choices = {
        { text = "What do you hear from upstairs?", next = "watch_hear" },
        { text = "Does anyone come down to see you?", next = "watch_visit" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    watch_hear = {
      lines = { { id = "wh_default", text = "Innkeeper Belm laughin' at his own jokes, mugs goin' down on the bar, an' every toast in Kharanos but none for me. Worst is when they tap a fresh keg, for I hear the bung go an' I know exactly which barrel it was." } },
      choices = { { text = "That is a hard thing to listen to.", next = "BACK", fx = { affinity = 1 } }, { text = "I have another question for you.", next = "BACK" } },
    },
    watch_visit = {
      lines = { { id = "wv_default", text = "Ragnar, tae count the barrels after I've counted them, an' the lad who brings my supper an' a mug o' water. Water, I ask ye, in a distillery!" } },
      choices = {
        { text = "Ragnar doesn't trust your counting?", next = "watch_count" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    watch_count = {
      lines = { { id = "wc_default", text = "He trusts my countin' fine. It's my thirst he doesnae trust, an' I cannae say he's wrong, which is the worst o' it." } },
      choices = { { text = "At least you're honest about it.", next = "BACK", fx = { trait = { kind = 1 } } } },
    },
    dwarf = {
      lines = { { id = "dw_default", text = "Then ye're the first today tae offer any. Folk come down, look at the barrels, look at me, an' laugh, but a dwarf knows there's nothin' funny in it at all." } },
      choices = {
        { text = "I'll drink one for you upstairs.", next = "BACK", reply = "Cruellest kindness I've ever been offered, an' I'll take it. Make it a Thunder Ale.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    thunderbrew = { { id = "tp_thunder", text = "My family's name an' my family's ale, an' the best in Khaz Modan. I'd tell ye how it tastes this year, but I'm no' permitted tae know." } },
    ragnar = { { id = "tp_ragnar", text = "Ragnar runs the distillery an' he runs me. He's fair, I'll say that through my teeth." } },
    _none = { { id = "tp_none", text = "Couldnae say, an' I'm not allowed upstairs to find out." } },
  },
}

---------------------------------------------------------------------------
-- Rejold Barleybrew
---------------------------------------------------------------------------
P:NPC {
  key = "dm_rejold", id = TODO_NPC("Rejold Barleybrew"), name = "Rejold Barleybrew",
  bible = "bibles/kharanos_brewers.md", role = "questgiver", tier = "quest",
  communities = { "dunmorogh" }, temper = { "dreamy", "earnest" }, values = { "craft", "family" },
  notices = { "craft", "race" },

  impression = {
    first = "He chases the perfect stout, and his plan involves trolls.",
    third = "{name} met Rejold Barleybrew, a brewer of Brewnall Village who believes the perfect stout grows on Shimmer Ridge.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my favourite taster! Come here, come here, I've a new batch that's almost good enough tae make ye weep, an' I want ye first." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ah. You. I'd offer ye a taste, but ye pulled a face at the last one, an' I've no' forgotten it." },
    { id = "g_default", text = "Ah, a visitor! Have ye ever tasted a stout so good it made ye weep? No? Neither have I, but I mean to brew one." },
    { id = "g_back", when = { metBefore = true }, text = "There ye are! I'm closer, I swear it. Taste this. No, wait, don't, it's not ready." },
  },

  notice = {
    { id = "n_cook", cat = "craft", when = { profession = { "Cooking", "Alchemy" } },
      text = "Ye've a nose for ingredients, I can tell by how ye sniffed my kettle. Come, come, smell this and tell me what's missin'." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A troll! Ye're not Frostmane, are ye? No, no, of course not, ye'd have stabbed me by now. But tell me, do yer folk ever brew with shimmerweed?" },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Rejold Barleybrew, an' I'm on a quest to make the perfect stout. Brewin's in my blood, an' I know I can do it, but I need the right recipe, an' the right recipe needs a weed that only grows among trolls.", when = { ["not"] = { questDone = TODO_QUEST("The Perfect Stout") } } },
        { id = "h_stout", tags = { "news" }, when = { questActive = TODO_QUEST("The Perfect Stout") },
          text = "The shimmerweed, have ye got it? The Frostmane keep it in baskets up on Shimmer Ridge for their rituals. Seven, I need, an' I'll pay well for every one ye can borrow." },
        { id = "h_stout_done", tags = { "news" }, when = { questDone = TODO_QUEST("The Perfect Stout") },
          text = "The shimmerweed's in the kettle, an' it smells like nothin' I've ever brewed. It might be the perfect stout, or it might be poison, an' there's only one way to find out." },
        { id = "h_evershine", when = { questActive = TODO_QUEST("Evershine") },
          text = "Pilot Bellowfiz wants Evershine, does he? That gnome has good taste for a gnome. I'll see what I can do, but I'll need a favor first." },
        { id = "h_shimmer", when = { questActive = TODO_QUEST("Shimmer Stout") },
          text = "Take that cask o' Shimmer Stout up the road and mind ye don't drink it on the way, for it's the best thing I've ever made and I've only the one cask." },
      },
      again = {
        { id = "h_again", text = "The kettle's bubblin', friend, so I've a minute for ye." },
        { id = "h_again2", text = "Brewin's mostly waitin', an' waitin's better with company. What's on yer mind?" },
      },
      choices = {
        { text = "How do you get on with the Thunderbrews?", next = "rj_thunder" },
        { text = "What is the perfect stout?", next = "perfect" },
        { text = "What's so special about shimmerweed?", next = "weed" },
        { text = "Stealing from the Frostmane? Isn't that dangerous?", next = "steal" },
        { text = "How do you get on with Marleth?", next = "marleth" },
        { text = "I know herbs. Let me smell the kettle.", next = "kettle", when = { profession = { "Herbalism", "Alchemy", "Cooking" } } },
        { text = "Why does a Barleybrew care so much about beating Thunderbrew?", next = "dw_rival" },
        { text = "Where does a Kharanos brewer get his barley?", next = "d0_barley" },
        { text = "Kharanos seems a hard town for a brewer.", next = "d0_town" },
        { text = "Good luck with the stout.", next = "END" },
      },
    },
    rj_thunder = {
      lines = {
        { id = "rjt_default", narr = "He puffs out his cheeks and glares down the road toward the distillery.", text = "Oh, splendidly, so long as nobody mentions the Thunderbrew Lager. They've the biggest still in Dun Morogh an' a name that sells itself. I've a kettle, a hunch, an' a recipe that's almost there. Almost." },
      },
      choices = {
        { text = "Is it a friendly rivalry?", next = "rj_th_friendly" },
        { text = "What makes your brew different?", next = "rj_th_diff" },
        { text = "Stick to the old recipes. They're old because they work.", next = "rj_th_old", reply = "Oh, they work, I'll grant ye, an' they taste perfectly fine.", fx = { align = { order = 1 } } },
        { text = "Experiment! The perfect stout won't brew itself.", next = "rj_th_new", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    rj_th_friendly = {
      lines = {
        { id = "rjtf_default", text = "Friendly enough. Every winter we each bring a cask to the Thunderbrew common room, an' the whole of Kharanos votes. They've won eleven years runnin'. This year, mark me, it's mine." },
      },
      choices = {
        { text = "I'll vote for yours.", next = "BACK", reply = "Ha! A bribe, then. Here, have a taste. No, wait, not that one.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    rj_th_diff = {
      lines = {
        { id = "rjtd_default", text = "Heart, mostly. The Thunderbrews brew for coin. I brew because my grandmother brewed, an' her grandfather before her, an' not one of 'em ever made the perfect stout. I mean to be the first." },
      },
      choices = {
        { text = "That's a fine reason.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    rj_th_old = {
      lines = {
        { id = "rjto_default", narr = "He scratches his beard, unconvinced.", text = "My da brewed by the old recipes all his life, an' his stout was never more than decent, though he was proud o' it. I don't want decent, friend. I want the kind that makes a dwarf put down his hammer an' sing." },
      },
      choices = {
        { text = "Fair enough.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    rj_th_new = {
      lines = {
        { id = "rjtn_default", text = "Now ye're talkin' like a true Barleybrew! Shimmerweed, troll spices, a dash o' something I won't name. Some of it's poison, some of it's glory, an' the only way to find out is to brew it." },
      },
      choices = {
        { text = "Here's to glory.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    d0_barley = {
      lines = { { id = "d0ba_default", text = "No' from here, that's certain, for nothin' grows in Dun Morogh but pine an' grudges. It comes up by wagon from the Loch Modan farms through the South Gate, an' when the troggs are out on the road I pay double for half a sack." } },
      choices = {
        { text = "Is the road that bad?", next = "d0_barley_road" },
        { text = "My grandfather swore barley tastes of the land it grew in.", next = "BACK", when = { race = "Dwarf" }, reply = "Then Loch Modan barley tastes o' rain an' sheep, an' I've made my peace wi' it. Yer grandfather kent his malt." },
        { text = "A dear grain makes for a dear stout.", next = "BACK" },
      },
    },
    d0_barley_road = {
      lines = { { id = "d0br_default", text = "Worse every month. Mountaineer Kadrell keeps the far end safe at Thelsamar, but between the South Gate an' Kharanos there's only the odd patrol, an' my last wagon came in wi' a trogg's tooth stuck in the axle." } },
      choices = {
        { text = "I'll keep an eye out for your wagons.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else, Rejold.", next = "BACK" },
      },
    },
    d0_town = {
      lines = { { id = "d0to_default", text = "Hard? It's the finest brewin' town in Khaz Modan, an' that's the trouble, for every dwarf here has an opinion on stout an' the Thunderbrews have the loudest. Still, the mountaineers come in off the road thirsty, an' a thirsty dwarf isnae fussy whose tap he drinks from." } },
      choices = {
        { text = "Who drinks your stout, then?", next = "d0_town_drink" },
        { text = "My own clan swears by Thunderbrew lager.", next = "d0_town_lager", when = { race = "Dwarf" } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    d0_town_drink = {
      lines = { { id = "d0td_default", text = "Old Kogan Forgestone, who'll drink anythin' if ye let him talk while he does it, an' Tognus Flintfire, who says my dark is the only thing that cuts forge smoke. That's two customers an' a half, an' the half is Belm, who tastes mine an' then buys Ragnar's." } },
      choices = {
        { text = "Two and a half loyal drinkers is a start.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    d0_town_lager = {
      lines = { { id = "d0tl_default", text = "Aye, most clans do, an' I'll no' fight ye over it in my own cellar. Lager's a fine drink for washin' dust down, but a stout is a meal an' a conversation, an' one day yer clan will taste the difference." } },
      choices = { { text = "Maybe they will. Something else.", next = "BACK" } },
    },

    perfect = {
      lines = { { id = "pe_default", text = "Dark as a mine shaft, smooth as a polished anvil, an' with a taste at the back that ye can't quite name, so ye have to keep drinkin' to work it out. My da said it couldn't be done, an' I mean to prove him wrong over his grave with a mug in my hand." } },
      choices = {
        { text = "Your father didn't believe in you?", next = "father" },
        { text = "I'd like to talk about something else, Rejold.", next = "BACK" },
      },
    },
    father = {
      lines = { { id = "fa_default", text = "He believed in barley, water an' doin' things the way they'd always been done. He'd have thrown my kettle in the snow for puttin' a troll weed in it, an' maybe he'd be right, but I'll never know unless I try." } },
      choices = {
        { text = "Then try. He'd be proud of the effort.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    weed = {
      lines = { { id = "we_default", text = "It has a taste like nothin' else in these mountains, sharp an' green an' a wee bit like a winter mornin'. The Frostmane use it in their rituals an' we've never found a use for it at all, which seems like a terrible waste to me." } },
      choices = {
        { text = "The trolls might not agree.", next = "steal" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    steal = {
      big = true,
      lines = { { id = "st_default", text = "Dangerous, aye, so I'd not go myself, an' I'm askin' ye instead. I'd buy it off them if they'd trade, but the Frostmane would sooner put a spear in a dwarf than sell him anythin', so borrowin' it from their baskets is the only way." } },
      choices = {
        { text = "They're trolls. Take what you need from them.", next = "BACK", reply = "Aye, an' the Frostmane would do the same tae us without blinkin', so fetch me a basketful an' I'll name the first barrel after ye.", fx = { align = { light = -1 }, learn = { "frostmane" } } },
        { text = "It's their sacred plant. Stealing it is wrong.", next = "BACK", reply = "Och, I hadnae thought o' it like that, an' now I'll feel guilty every sip, though I'm no' sure I'll feel guilty enough tae give up the stout.", fx = { align = { light = 1 }, learn = { "frostmane" } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    kettle = {
      lines = { { id = "ke_default", text = "Be honest wi' me, now. Too much malt, I think, or not enough bitter to hold it up, an' my nose has been in that kettle so long it's stopped tellin' me anythin' useful." } },
      choices = {
        { text = "Not enough bitter. Try a little more shimmerweed.", next = "BACK", fx = { affinity = 2, trait = { curious = 1 } } },
        { text = "It smells perfect already. Stop fussing.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
      },
    },
    marleth = {
      lines = { { id = "ma_default", text = "My cousin? She's spent her whole life tryin' to beat the Thunderbrews, an' I've spent mine tryin' to beat the stout, an' neither of us has managed it. Don't tell her I said so, but I think she'd rather win the feud than brew a good beer." } },
      choices = {
        { text = "Your secret's safe with me.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    dw_rival = {
      lines = {
        { id = "dwrv_default", text = "My father swore a Barleybrew would pour the best stout in Khaz Modan before his beard went white. Well, his beard went white, so it's my oath now. Thunderbrew's got the big hall an' the King's custom an' the name every dwarf knows; we've a cellar, a kettle an' better taste." },
        { id = "dwrv_brewer", when = { origin = "dwarf_brewer" }, text = "Ye're a brewer's child yerself, so ye'll understand: they've the big hall an' the King's custom, an' we've a cellar, a kettle an' better taste. My father swore we'd pour the best stout in Khaz Modan before his beard went white, an' it went white, so the oath's mine now." },
      },
      choices = {
        { text = "An oath's an oath. Brew until you win.", next = "BACK", reply = "Aye, I tell myself the same every mornin', an' then I taste yesterday's batch an' tell myself again. Thank ye, friend, I needed hearin' it from somebody else.", fx = { align = { honor = 1 } } },
        { text = "Your father's oath shouldn't cost you your life's joy.", next = "BACK", reply = "Joy? Brewin' is the joy, friend, it's the losin' I could do without. Still, there's sense in that, an' my wife would kiss ye for sayin' it.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else, Rejold.", next = "BACK" },
      },
    },
  },

  topics = {
    frostmane = { { id = "tp_frostmane", text = "Nasty folk with good taste in weeds. Up on Shimmer Ridge, an' ye'll hear their drums before ye see them." } },
    _none = { { id = "tp_none", text = "Couldn't say. Is it somethin' ye can brew with?" } },
  },
}

---------------------------------------------------------------------------
-- Ozzie Togglevolt
---------------------------------------------------------------------------
P:NPC {
  key = "dm_ozzie", id = TODO_NPC("Ozzie Togglevolt"), name = "Ozzie Togglevolt",
  bible = "bibles/kharanos_brewers.md", role = "questgiver", tier = "quest",
  communities = { "kharanos" }, temper = { "distracted", "hopeful" }, values = { "invention", "loyal" },
  notices = { "race", "class" },

  impression = {
    first = "He came out of a gearbox with grease to the eyebrows.",
    third = "{name} met Ozzie Togglevolt in Kharanos, the gnome inventor working with Razzle Sprysprocket on a cure for Gnomeregan's sickness.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you! Perfect timing, I've got two ideas that haven't exploded yet, and I wanted you here when I try the third." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. You. I'm in the middle of something delicate, so please don't lean on the gearbox, and please do speak quickly." },
    { id = "g_default", text = "Hold that thought, hold it, I've nearly got this coupling seated. There! Now, what can I do for you, and please don't touch anything glowing." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, it's you! Good, good, I've had three new ideas since you were here, and two of them haven't exploded yet." },
  },

  notice = {
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome! Were you in the city when it happened? No, don't tell me, everybody was somewhere, and everybody has a story, and I can't hear them all and still work." },
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "You're a priest, then. Razzle says we shouldn't need a priest for science, but I say a little extra help never hurt a cure, so you're welcome here." },
  },

  start = "hello",
  nodes = {
    q4_shed = {
      lines = {
        { id = "q4_shed_l", text = "Better than you'd expect, honestly, though Innkeeper Belm asked me very politely to stop venting the purple smoke toward his kitchen window. The dwarves here took in a lot of us after the fall, and they've only complained about the explosions twice, which by Tinker Town standards is practically affection." },
      },
      choices = {
        { text = "Only twice? That's restraint.", next = "q4_shed2" },
        { text = "What did you blow up, exactly?", next = "q4_shed2" },
        { text = "I'll steer clear of the purple smoke. Something else?", next = "BACK" },
      },
    },
    q4_shed2 = {
      lines = {
        { id = "q4_shed2_l", text = "A pressure valve, a kettle, and one very small corner of the roof, which Razzle insists was a structural improvement. The dwarves fixed the roof before we'd even finished apologizing, and then they asked if we could make the kettle explode again for the children, which I took as a compliment." },
        { id = "q4_shed2_eng", when = { profession = "Engineering" }, text = "A pressure valve, a kettle, and a small corner of the roof, which you'll understand is three different failure modes in one afternoon. The dwarves fixed the roof before we'd finished apologizing, and they asked for the kettle again for the children." },
      },
      choices = {
        { text = "Good neighbours are worth more than a roof.", next = "BACK", reply = "Exactly what I told Razzle, and Razzle said a roof keeps the rain off the gearbox, which is also true.", fx = { affinity = 1 } },
        { text = "I'd want the kettle again too.", next = "BACK" },
      },
    },
    q4_trial = {
      lines = {
        { id = "q4_trial_l", text = "Fallout samples, so far, in jars, which are very patient test subjects and never bite. Razzle thinks the next step should be a real leper gnome, caught alive outside the city, and I keep finding reasons to tighten one more bolt first." },
      },
      choices = {
        { text = "Why do you keep putting it off?", next = "q4_trial2" },
        { text = "You're afraid it won't work on them.", next = "q4_trial2" },
        { text = "Jars it is, then. Ask you about something else?", next = "BACK" },
      },
    },
    q4_trial2 = {
      lines = {
        { id = "q4_trial2_l", text = "A failure on a jar wastes a jar. A failure on a gnome fails a gnome who might have been my neighbour. Razzle says every day we wait, more of them are lost anyway, and Razzle is usually right, which is very annoying." },
      },
      choices = {
        { text = "Test it. Waiting helps no one down there.", next = "BACK", reply = "I know, I know, and I'll tell Razzle you agreed with him, which will make him insufferable for a week.", fx = { align = { light = -1 } } },
        { text = "Take your time. A bad cure could be worse than none.", next = "BACK", reply = "That's precisely the worry, though I suspect Razzle would call it an excuse with a monocle on.", fx = { align = { light = 1 } } },
        { text = "I couldn't make that choice either.", next = "BACK" },
      },
    },
    w2_recomb = {
      lines = {
        { id = "w2_recomb_l0", text = "Recombobulating, obviously! It takes something that's been knocked out of true, a gear or a valve or an idea, and puts it back the way it was before, only slightly better. Razzle says that last part is optimistic." },
      },
      choices = {
        { text = "Could it fix Gnomeregan?", next = "w2_recomb_gnomer" },
        { text = "Every tinker's dream is a machine that undoes mistakes.", next = "BACK" },
      },
    },
    w2_recomb_gnomer = {
      narr = "He goes very still for a gnome, which is to say he only fidgets with one hand.",
      lines = {
        { id = "w2_recomb_gnomer_l0", text = "If I made one the size of a mountain, perhaps. I've done the sums. It would take forty years and every gear in Ironforge, and Mekkatorque would have to sign for the parts, so I've put it on my list for later." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    dd_oz_leper = {
      lines = {
        { id = "dd_oz_leper1", text = "Don't apologise; you had to, because they're past reasoning with while the sickness is in them. That's exactly why Razzle and I work through the night on the Recombobulator, so one day nobody will have to choose between their own skin and a sick neighbour's." },
      },
      choices = {
        { text = "I'll help with the cure, then, not just the killing.", next = "BACK", reply = "Oh, wonderful! Every helper raises our odds by at least four percent, and I've done the sums.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "They're past saving. Mercy is a quick blade.", next = "BACK", reply = "Gosh, I'd really rather you were wrong. I'll keep working as if you are, if that's all right with you.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else, Ozzie?", next = "BACK" },
      },
    },
    voice_knob = {
      rotating = true,
      lines = {
        { id = "voice_knob_ask", narr = "Ozzie clamps both hands over a brass cylinder. The ticking continues.",
          text = "Oh, splendid, you can hear it too! I was beginning to worry about my left ear. Would you mind telling me what happens when I turn this little wheel?" },
      },
      choices = {
        { text = "I'll tell you from outside. How thick is that wall?", next = "BACK",
          reply = "Eight inches of stone, except where the last wheel went through it. Stand a little to your left, please.",
          fx = { affinity = 1, trait = { cautious = 1 }, npcFlag = { set = { "dm_ozzie_knob", "dm_ozzie_knob_door" } } } },
        { text = "Go on, give it a good turn. I'll catch whatever comes off.", next = "BACK",
          reply = "You'll need both hands for the flywheel. Oh, wait, hang on, I've still got my sleeve in there!",
          fx = { trait = { brave = 1 }, npcFlag = { set = { "dm_ozzie_knob", "dm_ozzie_knob_faster" } } } },
        { text = "There's a second tick between the loud ones. Can you hear it?", next = "BACK",
          reply = "That's my watch! Oh, my goodness, I've spent three days taking this apart to find a fault in my waistcoat.",
          fx = { affinity = 1, trait = { curious = 1 }, npcFlag = { set = { "dm_ozzie_knob", "dm_ozzie_knob_listen" } } } },
        { text = "Those gears are turning the wrong way. Give me that wheel.", next = "BACK", when = { profession = "Engineering" },
          reply = "I copied the plans from their reflection in a copper plate. Oh, of all the mistakes to make twice!",
          fx = { affinity = 1, trait = { stern = 1 }, npcFlag = { set = { "dm_ozzie_knob", "dm_ozzie_knob_ratchet" } } } },
        { text = "[Back]", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "voice_knob_door", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "dm_ozzie_knob_door" },
          text = "I took your point about the wall. The wheel's on the outside now, and I'm coming round to join you." },
        { id = "voice_knob_faster", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "dm_ozzie_knob_faster" },
          text = "Razzle's asking whether you'd be willing to catch things on a more regular basis. He can offer you a very handsome pair of mittens." },
        { id = "voice_knob_listen", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "dm_ozzie_knob_listen" },
          text = "I've left the watch at home. Would you listen once more, please? I rather liked having a second pair of ears." },
        { id = "voice_knob_ratchet", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "dm_ozzie_knob_ratchet" },
          text = "You'll be pleased to know I've stamped LEFT on the new wheel. Could you check which way it's facing?" },
        { id = "h_default", key = true,
          text = "Ozzie Togglevolt, inventor, and that's my partner Razzle muttering at the Recombobulator. We're working on a cure for the sickness that took Gnomeregan, or possibly the recipe for a very powerful rum, and we won't know which until we test it." },
        { id = "h_dayafter", tags = { "news" }, when = { questActive = TODO_QUEST("The Day After") },
          text = "Gnoarn sent you? Bless that old tinker's bald head. He'll tell you he had a magnificent gnomefro before the radiation, and I'm not saying he's lying, but I've never seen a drawing." },
        { id = "h_gnogaine", tags = { "news" }, when = { questActive = TODO_QUEST("Gnogaine") },
          text = "The phial, you have the phial? Hold it up to the irradiated troggs in Gnomeregan and let it fill with their green fallout. Don't drink it, don't sniff it, and don't let it touch your skin, though that last part's more of a suggestion." },
        { id = "h_gnogaine_done", tags = { "news" }, when = { questDone = TODO_QUEST("Gnogaine") },
          text = "The Gnogaine works! Well, it works on the fallout, it turns bright purple, which is either very good or very bad, and I'm leaning towards good." },
        { id = "h_glow", when = { questActive = TODO_QUEST("The Only Cure is More Green Glow") },
          text = "Yes, more fallout, I know, I know. The only cure is more green glow, which Razzle says is a terrible slogan, but I've had it painted on the shed anyway." },
        { id = "dd_leper", when = { killed = { name = "Leper Gnome", min = 30 } },
          text = "You've been fighting the leper gnomes outside Gnomeregan, I can tell; you've got that greenish sort of grime on your boots. I don't blame you, they'll bite, but please remember they were gnomes like me once, and they still might be again." },
      },
      again = {
        { id = "voice_knob_again", text = "Keep talking at exactly that volume, please. I can hear you over the pump." },
        { id = "h_again", text = "Talk while I tighten this; I can do both at once." },
        { id = "h_again2", text = "The gearbox can wait. No, it can't. Never mind, it'll have to, so let's hear it." },
      },
      choices = {
        { text = "Am I supposed to be able to hear that ticking?", next = "voice_knob",
          when = { ["not"] = { npcFlag = "dm_ozzie_knob" } } },
        { text = "I've had to kill a lot of leper gnomes, Ozzie.", next = "dd_oz_leper", when = { killed = { name = "Leper Gnome", min = 30 } } },
        { text = "What can a bottle of Gnogaine do for a city that size?", next = "gnogaine" },
        { text = "What happened in Gnomeregan?", next = "gnomeregan" },
        { text = "How do you and Razzle agree on which lever to pull?", next = "razzle" },
        { text = "Can the leper gnomes really be cured?", next = "cure" },
        { text = "I lost my workshop in the city too.", next = "workshop", when = { race = "Gnome" } },
        { text = "Could magic scrub the radiation instead?", next = "magic", when = { class = { "MAGE", "WARLOCK" } } },
        { text = "What's the Recombobulator for?", next = "w2_recomb" },
        { text = "How do the dwarves of Kharanos take to your shed?", next = "q4_shed" },
        { text = "Who do you test the Gnogaine on?", next = "q4_trial" },
        { text = "I'll let you get back to work.", next = "END" },
      },
    },

    gnogaine = {
      lines = {
        { id = "gn_default", key = true, text = "It's a mixture I invented to soak up radiation the way a sponge soaks up gravy. The trouble is making enough to clean a whole city. Have you any idea how many bottles that takes?" },
        { id = "gn_default_more", once = true, when = { heardLine = "dm_ozzie.gn_default" },
          text = "The part I'm proud of is how it traps the radiation. Once the Gnogaine soaks it up we can carry it out of Gnomeregan in sealed bottles, provided nobody drops one." },
      },
      choices = {
        { text = "And the gnomes still inside?", next = "cure" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    gnomeregan = {
      lines = { { id = "gr_default", text = "The troggs came up from below, and the High Tinker flooded the city with radiation to drive them out, and it worked on the troggs for about a week. It worked on us a good deal longer, and most of the people who stayed behind are leper gnomes now." } },
      choices = {
        { text = "Was the High Tinker wrong to do it?", next = "mekkatorque" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    mekkatorque = {
      big = true,
      lines = { { id = "mk_default", text = "Razzle thinks the plan was sound and the radiation simply got away from us, and I won't hear a word against the High Tinker myself. But some nights I wonder what would have happened if we'd just packed up and left the troggs to it." } },
      choices = {
        { text = "He did what he had to. Gnomeregan was worth fighting for.", next = "BACK", reply = "I say it every single day, and the High Tinker would be glad to hear it, though I think he says it to himself more than anyone.", fx = { align = { order = 1 }, learn = { "gnomeregan" } } },
        { text = "He gambled with everyone's lives. That was wrong.", next = "BACK", reply = "Please don't say that too loudly in Kharanos, because some nights, alone with this gearbox, I'm afraid you might be right.", fx = { align = { order = -1 }, learn = { "gnomeregan" } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    workshop = {
      lines = { { id = "ws_default", text = "Everybody did, everybody. Mine had a window that looked onto the great lift, and I used to time my lunch by it. When we go back, and we will go back, you can have the one next door, and we'll complain about each other's noise like proper neighbors." } },
      choices = {
        { text = "I'd like that, Ozzie.", next = "BACK", fx = { affinity = 2 } },
        { text = "I'm not sure I'll ever go back.", next = "BACK", fx = { trait = { stern = 1 } } },
      },
    },
    magic = {
      lines = { { id = "mg_default", text = "Razzle asked a mage from the Mystic Ward once, and the mage cast something very impressive and the fallout turned blue for an hour and then went back to green. So I'm sticking with chemistry, but you're welcome to try, as long as you do it well away from my shed." } },
      choices = {
        { text = "Chemistry it is.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    razzle = {
      lines = { { id = "ra_default", text = "We seldom agree, so I put labels on the levers. Razzle changes the labels when I'm out. We once turned a turnip into a slightly different turnip and we're still arguing about whose idea that was." } },
      choices = {
        { text = "That sounds like a good partnership.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    cure = {
      lines = { { id = "cu_default", text = "I have to believe so, or I'd have to stop, and I don't know how to stop. Every leper gnome down there was somebody's neighbor, and some of them were mine, and one of them still owes me a spanner." } },
      choices = {
        { text = "Then I'll help however I can.", next = "BACK", fx = { affinity = 2, learn = { "gnomeregan", "troggs" } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    gnomeregan = { { id = "tp_gnomeregan", text = "Home. It'll be home again, once we've scrubbed it clean, and I've already picked out which workshop I want." } },
    _none = { { id = "tp_none", text = "No idea! But give me a week and a spare gearbox and I'll find out." } },
  },
}

---------------------------------------------------------------------------
-- Shelby Stoneflint, stable master
---------------------------------------------------------------------------
P:NPC {
  key = "dm_shelby", id = TODO_NPC("Shelby Stoneflint"), name = "Shelby Stoneflint",
  title = "Stable Master",
  bible = "bibles/kharanos_brewers.md", role = "stablemaster", tier = "service",
  communities = { "kharanos" }, temper = { "warm", "brisk" }, values = { "beasts", "practical" },
  notices = { "pet" },

  impression = {
    first = "A bear cub sleeps on her boots while she talks.",
    third = "{name} met Shelby Stoneflint, the stable master of Kharanos.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again! Yer beast's stall is clean an' the straw's fresh, for I like a rider who looks after their animal." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Yer beast can stay, for it's done nothin' wrong. Ye, on the other hand, can mind yer manners in my stables." },
    { id = "g_default", text = "Hush fer the cub, he's sleepin', an' watch the ram, he's not. What can I do for ye?" },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Yer beast'll be glad o' the straw, I'd wager." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "{pet}'s got snow packed between the toes, poor thing. Bring them in by the brazier an' I'll pick it out for ye." },
  },

  start = "hello",
  nodes = {
    w2_forget = {
      lines = {
        { id = "w2_forget_l0", text = "Too many, if ye want the truth. There's a boar in the back pen who's been waitin' on his hunter since last spring, an' I've stopped expectin' her back. Some go intae Gnomeregan or the Wetlands an' simply don't come home." },
      },
      choices = {
        { text = "What happens to the boar?", next = "w2_forget_boar" },
        { text = "A hunter who abandons her beast deserves no second one.", next = "BACK", reply = "Aye, if she abandoned him. I'd like tae think she didnae have the choice.", fx = { align = { honor = 1 } } },
        { text = "Hunters die. The beasts go on.", next = "BACK", reply = "Somebody has tae see that they go on fed, an' that somebody's me.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_forget_boar = {
      lines = {
        { id = "w2_forget_boar_l0", text = "He stays, an' he eats, an' every mornin' he stands by the gate an' looks down the road. I'll keep him till he stops lookin', an' I suspect that'll be never." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    voice_glove = {
      rotating = true,
      lines = {
        { id = "voice_glove_ask", narr = "The ram tips his head. The glove slips a little farther down.",
          text = "A wee gnome left it here. Every time I reach for it he backs up, an' every time I turn away he comes close enough to breathe down my collar." },
      },
      choices = {
        { text = "He's winning, Shelby. I'd like to put a silver on the ram.", next = "BACK",
          reply = "I've been at this since breakfast, an' now ye're takin' bets? Give me a price worth puttin' my boots on for.",
          fx = { trait = { witty = 1 }, npcFlag = { set = { "dm_shelby_glove", "dm_shelby_glove_play" } } } },
        { text = "He's found a way to keep you near him. I'd let him wear it.", next = "BACK",
          reply = "Och, he used to share this stall wi' an old mare. I could sit here a while an' do my mendin'.",
          fx = { affinity = 1, trait = { kind = 1 }, npcFlag = { set = { "dm_shelby_glove", "dm_shelby_glove_lonely" } } } },
        { text = "Hold the horn steady. I can tug it free.", next = "BACK",
          reply = "You'll split the seam if you pull that hard. The poor gnome's had to knit that thumb twice already.",
          fx = { trait = { stern = 1 }, npcFlag = { set = { "dm_shelby_glove", "dm_shelby_glove_horn" } } } },
        { text = "Show him the other glove. He'll want to sniff it.", next = "BACK", when = { class = "HUNTER" },
          reply = "That's how ye get a fox to give up a sock, isn't it? There's a spare mitten in my pocket that'll do.",
          fx = { affinity = 1, trait = { curious = 1 }, npcFlag = { set = { "dm_shelby_glove", "dm_shelby_glove_trade" } } } },
        { text = "[Back]", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "voice_glove_play", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "dm_shelby_glove_play" },
          text = "The gnome came back, whistled once an' got his glove. I reckon that makes the gnome the winner." },
        { id = "voice_glove_lonely", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "dm_shelby_glove_lonely" },
          text = "I sat wi' him till he fell asleep. Woke up myself an hour later wi' the glove in my lap." },
        { id = "voice_glove_horn", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "dm_shelby_glove_horn" },
          text = "Our friend got his glove back in one piece. Now he wants to know who stretched it wide enough for a dwarf." },
        { id = "voice_glove_trade", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "dm_shelby_glove_trade" },
          text = "The mitten did the trick. Would ye happen to know how to get a mitten back?" },
        { id = "h_default", key = true,
          text = "Shelby Stoneflint, stable master o' Kharanos. I keep hunters' beasts warm an' fed while their masters go off an' get themselves bitten, an' I've never yet lost a beast to the cold." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "Ye've a beast at yer heel, so ye'll be a hunter. Leave it with me whenever ye need, for the snow's hard on paws an' I've a warm stall an' a bucket o' boar scraps." },
      },
      again = {
        { id = "voice_glove_again", text = "Scratch him between the ears if ye like. Mind ye don't stop too soon." },
        { id = "h_again", text = "Anythin' else? The ram wants his supper." },
        { id = "h_again2", text = "Never mind the smell. I can talk an' muck out at the same time." },
      },
      choices = {
        { text = "Should that ram be wearing a glove on his horn?", next = "voice_glove",
          when = { ["not"] = { npcFlag = "dm_shelby_glove" } } },
        { text = "I need to stable a beast.", next = "BUSINESS", when = { class = "HUNTER" } },
        { text = "Whose bear cub is that?", next = "cub" },
        { text = "Which beast gave you the most trouble?", next = "hardest" },
        { text = "That ram's been eyeing my pockets since I walked in.", next = "ram" },
        { text = "I'm freezing in my boots. How do the beasts manage?", next = "winter" },
        { text = "Did my cat give you trouble too?", next = "elf", when = { race = "NightElf" } },
        { text = "Would you stable a mechanostrider?", next = "strider", when = { race = "Gnome" } },
        { text = "Which beast should a new hunter tame here?", next = "tame", when = { class = "HUNTER" } },
        { text = "Do the hunters ever forget to collect their beasts?", next = "w2_forget" },
        { text = "I'll be going.", next = "END" },
      },
    },

    ram = {
      lines = { { id = "ra_default", text = "Aye, he would, he can smell an apple through two layers o' leather. He's one o' Veron Amberstill's rams from the ranch down the road, here to be shod, an' he's decided my stable's a better class o' lodging than his own." } },
      choices = {
        { text = "Tell me about the Amberstill ranch.", next = "ra_ranch" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ra_ranch = {
      lines = { { id = "rar_default", text = "Veron raises the finest rams in Dun Morogh, the kind the Mountaineers ride an' the kind every young dwarf dreams o' owning. They're nae cheap, mind, an' he'll nae sell one to just anybody, but once ye've ridden a ram ye'll never want a horse." } },
      choices = {
        { text = "What has he got against selling to just anybody?", next = "ra_sell" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ra_sell = {
      lines = { { id = "ras_default", text = "Veron calls it his business, an' that's mostly the end of it. A ram's a dwarf's beast, an' he thinks it takes a dwarf, or a friend o' the dwarves, to understand one. Some call that stubborn an' some call it proper." } },
      choices = {
        { text = "Good beasts should go to whoever can pay.", next = "BACK", fx = { align = { order = -1 } },
          reply = "Ye'd get on wi' the goblins, then. Veron wouldnae." },
        { text = "He's right. A beast should go to those who honor it.", next = "BACK", fx = { align = { order = 1 } },
          reply = "Veron'll be glad tae hear it. I'll tell him ye said so." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    winter = {
      lines = { { id = "wi_default", text = "I give them a foot of straw, a good fire and a warm mash of oats and boar fat. Check their toes for ice every night, and keep an ear out for wolves when the snow gets deep." } },
      choices = {
        { text = "Wolves come down this far?", next = "wi_wolves" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    wi_wolves = {
      lines = { { id = "wiw_default", text = "In a hard winter, aye, an' the Frostmane trolls behind them sometimes, sniffin' about for anything they can carry off. I keep a hammer by the door an' the cub's mother's growl in my memory, an' between the two o' them I've nae lost a beast yet." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "frostmane" } } } },
    },

    elf = {
      lines = { { id = "el_default", text = "Not yet, but give it time! Your folk's cats are lovely beasts that hate snow wi' the whole o' their hearts. Leave yours by the brazier an' keep yer blankets well away from it." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { trait = { witty = 1 } } } },
    },

    strider = {
      lines = { { id = "st_default", text = "I'd stable it, but I wouldnae know what to feed it! Ozzie Togglevolt says they drink oil an' complain in clicks, an' I've enough complainin' wi' the ram. Take it to a gnome, love, I'll keep to the beasts that breathe." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    tame = {
      lines = { { id = "ta_default", text = "A bear, if ye've the patience, for they're steady an' they don't mind the cold. A boar's a good fighter but thick as a door, an' a snow leopard's lovely if ye can find one that'll let ye near. Whatever ye pick, bring it here first an' let me have a look at its paws." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    cub = {
      big = true,
      lines = { { id = "cu_default", text = "Nobody's, now. A hunter tamed his mother up by the Grizzled Den an' left the wee one behind, so I took him in. Some say I should let him go back to the wild before he gets too big, an' some say a bear raised by a dwarf would make a fine guard for the stables." } },
      choices = {
        { text = "Let him go back to the wild where he belongs.", next = "BACK", reply = "Aye, ye're probably right, an' I'll take him up tae the Grizzled Den when he's bigger, though I'll miss him snorin' on my boots somethin' terrible.", fx = { align = { order = -1 } } },
        { text = "Train him. He'll make a fine stable guard.", next = "BACK", reply = "Och, I've been thinkin' the same, an' he's already growlin' at the rams, so with a wee bit o' trainin' he'll be the finest guard in Dun Morogh.", fx = { align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    hardest = {
      lines = {
        { id = "ha_default", key = true, text = "A night elf brought me a nightsaber from Teldrassil that wouldn't stop yowling at the snow. I wrapped it in a blanket and it ate the blanket. We finally agreed it could sleep beside the fire." },
        { id = "ha_default_more", once = true, when = { heardLine = "dm_shelby.ha_default" },
          text = "That nightsaber from Teldrassil still turns up in my dreams. I can hear it yowling every time it snows, and I live in Dun Morogh." },
      },
      choices = {
        { text = "Cats and snow don't mix.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "I couldn't tell ye. Ask Innkeeper Belm at the Thunderbrew, for he hears everythin'." } },
    knows = { { id = "tp_knows", text = "Beasts, straw, an' how to keep paws warm in the snow." } },
    advice = { { id = "tp_ad", text = "Check yer beast's paws every night. Ice cuts worse than any wolf." } },
    frostmane = { { id = "tp_frostmane", text = "Thievin' trolls. They follow the wolves down in a hard winter, an' I keep a hammer by the door." } },
  },
}
