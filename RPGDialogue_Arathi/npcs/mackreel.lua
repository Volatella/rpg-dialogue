-- Foggy MacKreel: one of Longbraid's dwarves, stranded on the broken Thandol Span and worried mainly about his moonshine.
-- Voice: bibles/mackreel.md
local P = RPGDialogueAPI:Pack("rpgd.arathi")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "ar_mackreel", id = TODO_NPC("Foggy MacKreel"), name = "Foggy MacKreel",
  bible = "bibles/mackreel.md", role = "soldier", tier = "quest",
  communities = { "thandol_span" }, temper = { "jovial", "cowardly" }, values = { "friendly", "practical" },
  notices = { "drink", "travel" },

  impression = {
    first = "I'm fairly sure he slept through the explosion.",
    third = "{name} met Foggy MacKreel, a dwarf of Longbraid's stranded on the broken Thandol Span with a jug of moonshine and no way down.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's ye! Pull up a plank, friend, and I'll pour ye a wee drop o' the good stuff before the lads drink it all." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's ye again. I'll just keep me jug on this side o' the span, if it's all the same tae ye." },
    { id = "g_default", text = "Well, hello there! Ye found yer way out here, an' that's the easy part; the way back's a tricky wee path after a dram or two." },
    { id = "g_back", when = { metBefore = true }, text = "Ye climbed all the way up again! I'd offer ye a seat, but there's only the one, an' it's a long way down." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, an' I'm still here, which tells ye how the rescue's goin'." },
    { id = "g_active", when = { questActive = TODO_QUEST("MacKreel's Moonshine") }, text = "Take that moonshine tae Bilger in Southshore, an' hurry! He's countin' the minutes, an' so am I." },
    { id = "g_drunk", when = { drunk = true }, text = "Ye've had a nip yerself, I see! Good, then ye'll understand me better than most." },
  },

  notice = {
    { id = "n_drink", cat = "drink", when = { drunk = true },
      text = "Is that MacKreel's finest I smell on ye, or some lesser brew? Either way, ye're among friends." },
    { id = "n_travel", cat = "travel", when = { mounted = true },
      text = "Ye didnae jump that gap on that beast, did ye? By my beard, that's the bravest daft thing I've seen all year." },
  },

  start = "hello",
  nodes = {
    w2_watch = {
      lines = {
        { id = "w2_watch_l", text = "Dark Irons, mostly, an' anythin' else comin' up from the south. Longbraid keeps us on the Wetlands side o' the Span tae guard the road, an' I was meant tae guard this end of it, which went about as well as ye'd think." },
      },
      choices = {
        { text = "Did the Dark Irons come through here?", next = "w2_watch2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w2_watch2 = {
      lines = {
        { id = "w2_watch2_l", text = "They must have, mustn't they, for somebody packed the Span wi' powder. Longbraid says they were after the road tae Stromgarde an' Ironforge both, an' that if I'd been awake I'd be dead, so there's a mercy in it." },
        { id = "w2_watch2_l1", when = { race = "Dwarf" }, text = "They must have, cousin, for no honest dwarf would treat a bridge like that. Longbraid says if I'd been awake I'd be dead, an' I'd thank ye no' tae tell him I've taken comfort from it." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Foggy MacKreel, one o' Longbraid's lads, at yer service. Had quite a bit o' the ol' moonshine the other night, an' the noggin hurts somethin' fierce, but I'll live." },
        { id = "h_before", when = { questBefore = TODO_QUEST("MacKreel's Moonshine") },
          text = "Oh my, look at the time! I promised Brewmeister Bilger in Southshore I'd repay my debt wi' a batch o' moonshine, an' there's scarcely a quarter hour before I'm overdue." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("MacKreel's Moonshine"), days = 3 } },
          text = "Bilger got it in time? Ha! Then my name's good in Southshore for another month, an' that's a fine thing for a dwarf who cannae leave this rock." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf! Don't tell Longbraid ye saw me, for he'd have my head if he knew I'd passed out on watch." },
        { id = "h_horde", when = { faction = "Horde" },
          text = "Oh, ye're Horde. Well, I've no axe handy an' nowhere tae run, so we'd best be friendly, hadn't we?" },
      },
      again = {
        { id = "h_again", text = "I've nowhere tae be, as ye can see, an' a jug that's gettin' lighter by the hour." },
        { id = "h_again2", text = "Talkin's better than lookin' down, so ask away." },
      },
      choices = {
        { text = "You look like you've been stranded up here a while.", next = "stranded" },
        { text = "The Span looks like it was blown apart.", next = "span" },
        { text = "Do you brew your own moonshine, Foggy?", next = "moonshine" },
        { text = "Who's Brewmeister Bilger to you?", next = "bilger" },
        { text = "How do I get back down?", next = "down" },
        { text = "Share that jug with a fellow dwarf?", next = "kin", when = { race = "Dwarf" } },
        { text = "What does Longbraid have you lot watching for out here?", next = "w2_watch" },
        { text = "Take care up here, Foggy.", next = "END" },
      },
    },

    stranded = {
      lines = {
        { id = "st_default", text = "I was on watch, which is tae say I was sittin' wi' the jug, an' I nodded off. When I woke up, the bridge on both sides o' me was gone, an' here I am." },
      },
      choices = {
        { text = "So you slept through the explosion.", next = "stranded_slept" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    stranded_slept = {
      lines = {
        { id = "ss_default", text = "Felt like a whole brigade o' siege engines passed overhead, all that rumblin', but I put it down tae the moonshine. Now that I say it out loud, I suppose it wasnae the moonshine." },
      },
      choices = {
        { text = "You should tell Longbraid what happened.", next = "stranded_tell" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    stranded_tell = {
      big = true,
      lines = {
        { id = "st2_default", text = "Tell him I was drunk on watch while the Dark Irons blew the Span? He'd throw me off it himself, an' I'd no' blame him." },
      },
      choices = {
        { text = "The truth is owed to the dead, Foggy.", next = "BACK", reply = "Aye, it is, an' I know it, which is why I drink. Maybe one day I'll have the stones tae say it to his face.", fx = { align = { honor = 1 } } },
        { text = "Your secret's safe with me. It changes nothing now.", next = "BACK", reply = "Bless ye for that. It changes nothin', true, but it lets an old fool sleep a wee bit easier.", fx = { affinity = 2, align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    span = {
      lines = {
        { id = "sp_default", text = "Dark Irons, they say, wi' powder enough tae crack a mountain. Longbraid's lads are holdin' the edge o' Dun Modr, an' I'm holdin' this bit, for all the good it does." },
      },
      choices = {
        { text = "Did you see any Dark Irons?", next = "span_see" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    span_see = {
      lines = {
        { id = "sw_default", text = "No' a one, which tells ye somethin' about how sharp my watch was. If ye see Rhag Garmason on the Wetlands side, tell him I'm alive, an' leave the rest out." },
      },
      choices = { { text = "Let's speak of something else, Foggy.", next = "BACK", fx = { learn = { "thandol_span" } } } },
    },

    moonshine = {
      lines = {
        { id = "mo_default", text = "MacKreel's Moonshine, my own recipe, an' it'll warm ye tae the toes on a brisk day. Bilger says it's the best in Lordaeron, an' he's a brewmeister, so he'd know." },
      },
      choices = {
        { text = "What's in it?", next = "moonshine_in" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    moonshine_in = {
      lines = {
        { id = "mi_default", text = "Barley, a wee bit o' Arathi heather an' three winters o' patience in the cask. The rest is a family secret, an' the family's mostly me." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },

    bilger = {
      lines = {
        { id = "bi_default", text = "The brewmeister at Southshore, an' my creditor, which is a fancy word for a dwarf ye owe money. I pay him in moonshine when I can, an' I can mostly remember tae." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    kin = {
      lines = {
        { id = "ki_default", text = "For a fellow dwarf, aye, just the one, for there's only the one jug an' Bilger's waitin' on the rest. Here's tae Longbraid, an' tae the Span, an' tae no' lookin' down." },
      },
      choices = {
        { text = "To the Span, and to the lads who held it.", next = "BACK", fx = { affinity = 2 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    down = {
      lines = {
        { id = "dn_default", text = "Same way ye came up, I'd imagine, an' I'd love tae know how that was. I've thought about jumpin', but I've thought about the bottom more." },
      },
      choices = {
        { text = "I'll send help when I can.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "Ye're a good sort, friend, the kind that'd carry a dwarf's jug across a broken bridge an' not take a sip. That's rarer than mithril." },
    },
    grievance = {
      { id = "dp_gv", text = "Ye've made me nervous, an' I'm nervous enough already, perched out here on half a bridge. Mind yer manners or mind yer own way home." },
    },
    knows = { { id = "tp_knows", text = "I've a fine view from up here, if nothin' else, an' I hear the odd bit o' news shouted across the gap. Ask." } },
    background = { { id = "tp_bg", text = "One o' Longbraid's lads, an' a brewer on the side. Truth be told, the brewin' goes a good deal better than the soldierin'." } },
    advice = { { id = "tp_ad", text = "Never drink on watch. I'm livin' proof o' why, an' I'm stuck here provin' it." } },
    thandol_span = { { id = "tp_span", text = "Broken on both sides o' me, as ye can see. It's no' a view I'd recommend." } },
    magni = { { id = "tp_magni", text = "The King'll be angry about the Span, an' rightly, but I didnae blow it up. I was asleep at the time, which I'm told is a poor excuse." } },
    booty_bay = { { id = "tp_booty_bay", text = "Southshore's got the best brewmeister this side o' the Wetlands, an' I owe him more than I'd like tae say. He's patient, but no' that patient." } },
    wildhammer = { { id = "tp_wildhammer", text = "The Wildhammer'll fly me off this bridge, if I can only get one tae stop laughin' at me. I've been waitin' a week now." } },
    _none = { { id = "tp_none", text = "No idea, friend. Ask Bilger, he knows everythin', or says he does after a pint." } },
  },
}
