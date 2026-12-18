-- Thorium Point, more of the Brotherhood: Taskmaster Scrange (who pays out on the Wanted board) and Evonice Sootsmoker.
-- Voice: bibles/thoriumpoint_brotherhood.md
local P = RPGDialogueAPI:Pack("rpgd.searinggorge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

local Q_CULL = TODO_QUEST("JOB OPPORTUNITY: Culling the Competition")
local Q_STOLEN = TODO_QUEST("STOLEN: Smithing Tuyere and Lookout's Spyglass")

---------------------------------------------------------------------------
-- Evonice Sootsmoker
---------------------------------------------------------------------------
P:NPC {
  key = "evonice", id = TODO_NPC("Evonice Sootsmoker"), name = "Evonice Sootsmoker",
  title = "The Thorium Brotherhood",
  bible = "bibles/thoriumpoint_brotherhood.md", role = "citizen", tier = "service",
  communities = { "thorium_point" }, temper = { "cheerful", "sly" }, values = { "ambitious", "curious" },
  notices = { "race", "purse" },

  impression = {
    first = "She keeps a very sharp eye on what everyone is carrying.",
    third = "{name} met Evonice Sootsmoker, a cheerful and slightly mercenary Dark Iron at Thorium Point.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back at Thorium Point, and carrying less than you'd think for all that walking. Come, show me what the Gorge gave you this time." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I see you, and I see what's in your packs, so don't think to hide anything from me today." },
    { id = "dp_rep_tb_f", when = { rep = { faction = "Thorium Brotherhood", min = "Friendly" } }, text = "The Brotherhood counts you a friend, I hear. Good; we need friends out here more than we need ore." },
    { id = "dp_rep_tb_h", when = { rep = { faction = "Thorium Brotherhood", min = "Honored" } }, text = "The Brotherhood honours you, and I'll show you the finer bits of thorium, the pieces we keep for ourselves." },
    { id = "g_default", text = "Oh, a visitor! Come in, come in, mind the slag, an' tell me where ye've been, because I want tae go there next." },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Did ye find anythin' worth bringin' home? I'm only askin' for science." },
  },

  notice = {
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome! I've heard ye can make a machine that does the work o' ten dwarves, an' I've been dyin' tae see one, preferably for sale." },
    { id = "n_rich", cat = "purse", when = { money = { min = 100000 } },
      text = "That's a fine heavy purse, friend, an' I'm no' sayin' that because I'm interested in it, though I am." },
  },

  start = "hello",
  nodes = {
    ev_name = {
      lines = {
        { id = "evt_default", narr = "She taps the side of her nose and leaves a black smudge there.", text = "From the vents, o' course! My family's tended the smoke shafts above Shadowforge City for six generations, keepin' the Black Forge's fumes from chokin' everyone below. Ye learn tae read smoke like a ledger, an' I can tell ye what a forge is burnin' from a mile off." },
      },
      choices = {
        { text = "What can you tell from a forge's smoke?", next = "ev_read" },
        { text = "Do you miss tending the vents?", next = "ev_miss" },
        { text = "A family trade ought to pass down the line.", next = "ev_keep", fx = { align = { order = 1 } } },
        { text = "Name or no name, you choose your own trade.", next = "ev_choose", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ev_read = {
      lines = { { id = "evread_default", text = "Grey an' thin means honest coal, black an' oily means someone's cuttin' corners, an' green means run. From here I watch the smoke comin' off the Spire, an' I can tell ye it's no' honest coal they're burnin' up there." } },
      choices = {
        { text = "Remind me never to ignore green smoke.", next = "BACK", reply = "Ha! Ye'd be surprised how many do, an' how few o' them I see again.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ev_miss = {
      lines = { { id = "evmiss_default", text = "I miss the view, if ye can believe it, for ye could see the whole city glowin' from the shafts. I dinnae miss the Emperor's overseers countin' our coughs, though. A Sootsmoker's lungs belonged tae Thaurissan once, an' now they're mine." } },
      choices = {
        { text = "They suit you better out here, I think.", next = "BACK", reply = "Aye, though they still wheeze when the wind's cold.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ev_keep = {
      lines = { { id = "evkeep_default", text = "My granny said the same, bless her soot-black heart. She'd have chained me tae a vent if she'd known I'd go off explorin'. Still, I keep the trick o' it, an' maybe I'll teach it tae someone worth the trouble." } },
      choices = {
        { text = "Teach me sometime, and I'll pay the fee.", next = "BACK", reply = "A fee! Now ye're speakin' my language, friend.", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ev_choose = {
      lines = { { id = "evchoose_default", text = "That's the Brotherhood's creed in a sentence. We walked out o' the Depths because we were tired o' bein' told who we were by an emperor an' his fire lord. Mind, I'll still charge ye for smoke readin', choice or no." } },
      choices = {
        { text = "I'd expect nothing less from you, Evonice.", next = "BACK", reply = "Good, because ye'll get nothin' less, an' nothin' free.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    es_oil = {
      lines = { { id = "eso_1", text = "Oilfist runs Thorium Point, an' he runs it like a forge, hot an' loud an' everybody sweatin'. He made the rules: no blades drawn in camp, no slaves kept, an' no sellin' a Brotherhood seam tae anyone but the Brotherhood, which is the one that pinches me." } },
      choices = {
        { text = "You've tried selling a seam elsewhere?", next = "es_oil2" },
        { text = "Those sound like good rules to me.", next = "BACK", reply = "Good rules, aye, until one o' them stands between me an' a fortune." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    es_oil2 = {
      lines = { { id = "eso2_1", text = "Tried is a strong word; asked a goblin what he'd pay, hypothetically, is nearer the mark. Oilfist found out an' had me sweepin' the smithy for a month, which was very nostalgic an' no' at all what I left home for." } },
      choices = {
        { text = "A month of sweeping. You got off lightly.", next = "BACK", reply = "Oilfist said so, an' then he handed me the broom." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    es_loyal = {
      lines = { { id = "esl_1", text = "Most of them do, aye, an' they spit when they see the Brotherhood's colours. The Emperor tells them we're traitors who'll sell the mountain tae the surface folk, an' between you an' me, some of us would, if the price was right." } },
      choices = {
        { text = "Where are the Emperor's people thickest?", next = "es_loyal2" },
        { text = "I'm a miner. Which seams out here are worth it?", next = "es_seam", when = { profession = "Mining" } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    es_loyal2 = {
      lines = { { id = "esl2_1", text = "The Cauldron, the Slag Pit, an' the dig sites round Grimesilt, where they've set the Explorers' League prisoners tae work. I mark those on my maps in red, which means stay away unless ye're well armed or very stupid." } },
      choices = {
        { text = "Well armed, I'd like to think.", next = "BACK", reply = "Then go an' make a few red marks into black ones, an' I'll redraw the map for ye." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    es_seam = {
      lines = { { id = "ess_1", text = "Thorium, always, in the hills north o' the camp where the Dark Irons havenae dug yet. Ye'll find iron an' mithril along the road too, but the thorium's the prize, an' I'd rather ye took it than the Emperor." } },
      choices = {
        { text = "Thanks for the tip, Evonice.", next = "BACK", reply = "Dinnae thank me, just mention my name if anybody asks who found it first.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Evonice Sootsmoker, o' the Thorium Brotherhood. We chose tae leave the comfort o' the Depths tae exploit, er, I mean, tae explore the world, an' that's exactly what I've been doin'." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "An Ironforge dwarf! I've always wanted tae see the Great Forge, ye know, just tae look, an' maybe tae see what they charge for their ore." },
        { id = "h_horde", when = { faction = "Horde" },
          text = "Horde, all the way up here! Ye've come through the Badlands, I expect, an' ye'll know where the good ore is in Kargath's hills, so let's talk." },
        { id = "dd_rep", when = { reputation = { faction = "Thorium Brotherhood", min = "friendly" } },
          text = "Overseer Oilfist says ye're a friend o' the Brotherhood now, which means I'm no' allowed tae exploit ye. Explore ye, I mean, explore. Ach, ye know what I mean." },
      },
      again = {
        { id = "h_again", text = "I'm all ears, an' most o' my ears are for business." },
        { id = "h_again2", text = "I've time. The slag's no' goin' anywhere." },
      },
      choices = {
        { text = "Where does a name like Sootsmoker come from?", next = "ev_name" },
        { text = "Is the Brotherhood here to explore, or to exploit?", next = "slip" },
        { text = "What's it like out of the Depths?", next = "outside" },
        { text = "What are you working on?", next = "work" },
        { text = "Gnomes don't sell their best machines.", next = "xgnome", when = { race = "Gnome" } },
        { text = "Who runs things here at Thorium Point?", next = "es_oil" },
        { text = "Plenty of Dark Iron here still kneel to the Emperor.", next = "es_loyal" },
        { text = "Where do you sell what you find?", next = "w9_sell" },
        { text = "I'll leave you to it.", next = "END" },
      },
    },

    w9_sell = {
      lines = { { id = "w9_sell_d", text = "Tae Lokhtos, in the Depths, for the Brotherhood's coffers, an' tae Graw Cornerstone, the Ironforge fella here, when Lokhtos isnae lookin'. Graw pays in silver an' complaints, an' Lokhtos pays in thorium an' threats, so I like Graw better." } },
      choices = {
        { text = "Doesn't Lokhtos mind?", next = "w9_sell2" },
        { text = "Sounds risky.", next = "BACK", reply = "Risky's just profitable wi' a worried face, friend." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    w9_sell2 = {
      lines = { { id = "w9_sell2_d", text = "He'd mind if he knew, which is why I never sell Graw anythin' Lokhtos would want. It's no' cheatin', it's what the goblins call diversification, an' I learned it from a goblin, so it must be respectable." } },
      choices = {
        { text = "Very respectable.", next = "BACK", reply = "See? Ye understand. I knew ye were one o' the clever ones." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    slip = {
      lines = { { id = "sl_default", text = "Explore, of course! An' anyway, what's the difference between the two, really, apart from who ends up wi' the gold? Oilfist made me say it twenty times when I joined, an' I still get it wrong." } },
      choices = {
        { text = "There's a big difference.", next = "slip_diff" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    slip_diff = {
      big = true,
      lines = { { id = "sld_default", text = "Is there? The Emperor exploited us an' called it glory, an' the Brotherhood pays us an' calls it work, an' I'd say the Brotherhood's the honest one. If I'm goin' tae exploit anythin', I'd rather it was a seam o' ore than a dwarf." } },
      choices = {
        { text = "The world's there to be taken. Nothing wrong with that.", next = "BACK", reply = "Now that's a wage-earner talkin', an' I'll drink tae that. The world owes us a bit, after all.", fx = { align = { honor = -1 } } },
        { text = "Explore all you like, but leave something for the next dwarf.", next = "BACK", reply = "Fair, an' sensible, an' I'll grant it's kinder than the Emperor ever was. Leave a bit for the next lot.", fx = { align = { honor = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    outside = {
      lines = { { id = "ou_default", text = "Bright! Too bright, at first, an' I walked about squintin' for a month, but now I cannae get enough of it. In the Depths everything's red an' black an' hot, an' out here there's sky, which I'm told goes on forever, though I havenae checked." } },
      choices = {
        { text = "Where do you want to go first?", next = "outside_go" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    outside_go = {
      lines = { { id = "oug_default", text = "The sea, because I've heard there's more water in it than in all the mountain's cisterns put together, an' I'd like tae see if that's true. An' then wherever the gold is, which I'm told is often near the sea." } },
      choices = { { text = "Good luck to you. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },

    work = {
      lines = { { id = "wo_default", text = "Prospectin', mostly, out in the gorge, which is half mine an' half war these days. I find a seam, I mark it, an' the Brotherhood sends the miners, an' I get a share, which is a very good arrangement for everybody except the Dark Irons who were standin' on it." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    xgnome = {
      lines = { { id = "xg_default", text = "No? Then I'll have tae trade for the second best, an' learn how it works, an' build the best one myself. That's how the Dark Irons learned smithin' in the first place, ye know, though we dinnae like tae say so." } },
      choices = { { text = "That's how gnomes learn too. Something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I grew up in Shadowforge City, sweepin' soot out o' the forges, which is where the name comes from, an' I got tired o' sweepin'. So I walked up the road one day an' kept walkin'." } },
    _none = { { id = "tp_none", text = "I dinnae know, but if there's money in it, come back an' tell me." } },
  },
}
