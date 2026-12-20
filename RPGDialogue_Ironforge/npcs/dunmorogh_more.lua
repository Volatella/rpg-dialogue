-- Dun Morogh, two more quest givers: Foreman Stonebrow of the Miners' League at Gol'Bolar Quarry (Those Blasted Troggs!)
-- and Felix Whindlebolt, a gnome refugee at Anvilmar (A Refugee's Quandary). Voices: bibles/dunmorogh_more.md
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Foreman Stonebrow
---------------------------------------------------------------------------
P:NPC {
  key = "dm_stonebrow", id = TODO_NPC("Foreman Stonebrow"), name = "Foreman Stonebrow",
  title = "Miners' League",
  bible = "bibles/dunmorogh_more.md", role = "questgiver", tier = "quest",
  communities = { "dunmorogh" }, temper = { "furious", "proud" }, values = { "work", "craft" },
  notices = { "class", "race" },

  impression = {
    first = "His rage at the troggs made me worry for his heart.",
    third = "{name} met Foreman Stonebrow of the Miners' League, who ran Gol'Bolar Quarry until the troggs took it.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, there's the one who knows how tae break a trogg! Come here, come here, for my heart's beatin' easier just seein' ye." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Unless ye've come tae clear my quarry, stand aside, for I've powder tae count an' tempers tae keep." },
    { id = "g_default", text = "Look at that, look at it! The troggs are smashin' another barrel o' my powder down in the quarry, an' I'm standin' up here like a statue watchin' it happen!" },
    { id = "g_back", when = { metBefore = true }, text = "Ye're back! Tell me ye've been down there breakin' trogg skulls, for nothin' else will calm me." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, an' the troggs have dug another tunnel in that time. They've no respect for a survey line." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A rifle on yer back! Good, for mine shakes in my hands these days, an' a foreman wi' a shaky aim is no use to anyone." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf o' Khaz Modan, an' ye'll know what it means to see good stone given to beasts. It makes my beard itch." },
  },

  start = "hello",
  nodes = {
    q4_league = {
      lines = {
        { id = "q4_league_l", text = "Keeps every pick in Khaz Modan honest, that's what. We set the fair price for ore an' stone, settle the claims, an' make sure the Explorers' League doesnae dig up a perfectly good seam lookin' for some dead king's teacup." },
      },
      choices = {
        { text = "You and the Explorers don't get along, then.", next = "q4_league2" },
        { text = "I've worked a few seams myself.", next = "q4_league2_g", when = { profession = "Mining" } },
        { text = "Teacups and seams. Something else, Foreman.", next = "BACK" },
      },
    },
    q4_league2 = {
      lines = {
        { id = "q4_league2_l", text = "We get along fine, so long as they stay out o' my quarry, an' they stay out o' my quarry because I shout. The Explorers think the past is buried treasure, an' I think it's just rock somebody else got tired o' cuttin'." },
      },
      choices = {
        { text = "The past is worth digging for too.", next = "BACK", reply = "Aye, maybe, as long as it's no' diggin' under my benches." },
        { text = "Rock is rock. You're right.", next = "BACK", reply = "Finally, somebody wi' sense! Ye'd make a fine foreman, given forty years.", fx = { affinity = 1 } },
      },
    },
    q4_league2_g = {
      lines = {
        { id = "q4_league2_mn", when = { profession = "Mining" }, text = "Have ye, now? Then ye'll know a claim's worth fightin' for, an' ye'll know the Explorers' League would trade a whole copper seam for one carved pebble. We get along fine, so long as they stay out o' my quarry, because I shout." },
      },
      choices = {
        { text = "The past is worth digging for too.", next = "BACK", reply = "Aye, maybe, as long as it's no' diggin' under my benches." },
        { text = "Rock is rock. You're right.", next = "BACK", reply = "Finally, somebody wi' sense! Ye'd make a fine foreman, given forty years.", fx = { affinity = 1 } },
      },
    },
    q4_after = {
      lines = {
        { id = "q4_after_l", text = "Light knows, for they gnaw the granite like it's bread an' leave the good ore lyin' where it fell. A scholar from the Explorers' League came an' looked at them once an' said they're older than the mountains themselves, an' then he ran, which told me more than his books did." },
      },
      choices = {
        { text = "Older than the mountains? What did he mean?", next = "q4_after2" },
        { text = "I'd have run too.", next = "BACK", reply = "Ye'd no' be the first. It wasnae the troggs that put the wind up him, mind; it was somethin' he read in the old carvin's down at Uldaman." },
        { text = "Never mind the troggs' tastes. Something else.", next = "BACK" },
      },
    },
    q4_after2 = {
      lines = {
        { id = "q4_after2_l", text = "Somethin' about the old stone halls down at Uldaman, an' carvin's that show troggs where there ought tae be dwarves. I didnae follow the half of it, an' I'll say plain I don't care where they came from so long as they go back there." },
      },
      choices = {
        { text = "Wherever they came from, they're not welcome here.", next = "BACK", reply = "Good. Not welcome is the only history I need." },
        { text = "I'd like to see those carvings someday.", next = "BACK", reply = "Then take a lantern an' a strong stomach, an' don't go askin' me tae come along." },
      },
    },
    w2_after = {
      lines = {
        { id = "w2_after_l0", text = "Take back every bench an' every barrel, an' then put a wall across that bottom seam so thick no trogg could dig through it in a hundred years. After that, I'll have a drink, an' then another, an' then I'll go back tae work." },
      },
      choices = {
        { text = "And your crew?", next = "w2_after_crew" },
        { text = "Maybe the troggs will come back anyway.", next = "BACK" },
      },
    },
    w2_after_crew = {
      lines = {
        { id = "w2_after_crew_l0", text = "Half o' them have gone tae Ironforge, an' I'll go fetch every one by the ear if I must. A quarry wi'out its crew is only a hole, an' I'll no' be foreman o' a hole." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Foreman Stonebrow, Miners' League, an' that was my quarry before those Light-blasted troggs turned it into a wreck. I'd wring every one o' their scrawny necks myself, but all this stress an' anger can't be good for my health, an' my aim's no good anymore." },
        { id = "h_help", tags = { "news" }, when = { questActive = TODO_QUEST("Help for the Quarry") },
          text = "Somebody finally sent help! Took them long enough, but I'll not complain, not while there are troggs in my quarry." },
        { id = "h_troggs", tags = { "news" }, when = { questActive = TODO_QUEST("Those Blasted Troggs!") },
          text = "The Rockjaw skullthumpers, they're the worst o' them, an' they're the ones smashin' my powder kegs. Six of them, an' I'll pay ye, just hurt them, kill them!" },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Those Blasted Troggs!"), days = 3 } },
          text = "Six skullthumpers fewer, an' the quarry's a little quieter for it. I've not felt this calm in weeks, an' I nearly don't know what to do wi' myself." },
      },
      again = {
        { id = "h_again", text = "Talk fast, I'm countin' troggs." },
        { id = "h_again2", text = "Fine, but if one o' those troggs touches that blue powder barrel I'm goin' to scream." },
      },
      choices = {
        { text = "Where did the troggs come from?", next = "troggs" },
        { text = "What did the quarry dig, before?", next = "quarry" },
        { text = "You'd rather not face the troggs yourself?", next = "aim" },
        { text = "What about the blasting powder?", next = "powder" },
        { text = "Gnomeregan's troggs came from below too, Foreman.", next = "gnome", when = { race = "Gnome" } },
        { text = "I've swung a pick in a quarry myself, Foreman.", next = "dw_pick", when = { race = "Dwarf" } },
        { text = "What will you do once the quarry's cleared?", next = "w2_after" },
        { text = "What does the Miners' League actually do?", next = "q4_league" },
        { text = "What are the troggs even after in your quarry?", next = "q4_after" },
        { text = "I'll go and hurt some troggs.", next = "END" },
      },
    },

    troggs = {
      lines = { { id = "tr_default", text = "From below, from somewhere deep we never dug, an' they came up all at once like water through a cracked dam. One mornin' my lads were cuttin' stone, an' by noon we were runnin' up the road wi' troggs behind us throwin' our own picks." } },
      choices = {
        { text = "Did anyone die?", next = "troggs_dead" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    troggs_dead = {
      big = true,
      lines = { { id = "td_default", text = "Two, an' a third who'll never swing a pick again. The League wants me to reopen the quarry once it's clear, an' some o' my lads say they'll never go down there again, while the rest want to go down wi' torches an' bury every trogg in the stone they stole." } },
      choices = {
        { text = "Clear it out and reopen it. The stone's yours.", next = "BACK", reply = "Aye, that's what I say, an' the League will be glad o' it, but I'll be the one tellin' the widows the quarry's open again, an' that's no small thing.", fx = { align = { honor = -1 }, learn = { "troggs" } } },
        { text = "Honor your dead first. The stone can wait.", next = "BACK", reply = "Ye're right, an' I'm ashamed I needed tellin', so we'll raise a stone for them at the lip o' the quarry before a single pick goes down there again.", fx = { align = { honor = 1 }, learn = { "troggs" } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    quarry = {
      lines = { { id = "qu_default", text = "Granite for Ironforge, the good grey stuff that takes a chisel like butter. Half the new stair in the Commons came out o' Gol'Bolar, an' I'll tell ye which half if ye've an afternoon free." } },
      choices = {
        { text = "I'd like to hear about it sometime.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    aim = {
      lines = { { id = "ai_default", text = "Look at these eyes, gone cloudy from forty years o' stone dust! I'd miss, an' the trogg wouldn't. The healer says another bout o' rage like this one might stop my heart, so here I stand, shoutin' at them from a safe distance." } },
      choices = {
        { text = "Then let me do the fighting for you.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Try shouting less, then.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },

    powder = {
      lines = { { id = "po_default", text = "Ach, the powder. Quarrymaster Thesten's been sayin' the troggs carried off kegs of it, an' I'd rather not think what a trogg does wi' blastin' powder. Speak to him if ye've a stomach for it, he's just over there." } },
      choices = {
        { text = "I'll talk to Thesten.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    gnome = {
      lines = { { id = "gn_default", text = "I've thought on that more than once, believe me. Yer people tried to drive them out wi' some clever contraption an' poisoned their own city doin' it, an' I'll not be tryin' that here, I promise ye. Plain steel an' honest anger, that's my method." } },
      choices = {
        { text = "That's probably wise.", next = "BACK", fx = { affinity = 1, learn = { "gnomeregan" } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    dw_pick = {
      lines = {
        { id = "dwp_default", text = "Have ye, now? Then ye'll know what it does tae a dwarf's heart tae see good stone left half cut, wi' the wedges still in it an' troggs squattin' on the ledges. I had a crew o' twenty in that quarry, an' every one o' them could split a block straighter than a Stormwind mason with a ruler." },
        { id = "dwp_miner", when = { origin = { "dwarf_ironforge_miner", "dwarf_quarry_foreman" } }, text = "Aye, I can see it in yer shoulders, an' ye'll know what it does tae a dwarf's heart tae see good stone left half cut, wi' the wedges still in it an' troggs squattin' on the ledges. Ye'd have fit right in wi' my crew o' twenty." },
      },
      choices = {
        { text = "Where's your crew now?", next = "dw_pick_crew" },
        { text = "I'd like to talk about something else, Foreman.", next = "BACK" },
      },
    },
    dw_pick_crew = {
      lines = {
        { id = "dwpc_default", text = "Scattered tae Kharanos an' the city, drinkin' too much an' waitin' for word that it's safe tae go back. Two o' them didnae run fast enough when the troggs came up, an' I'll see their names cut intae the quarry wall the day we take it back, if I have tae cut them myself." },
      },
      choices = {
        { text = "Then I'll help you take it back.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "Can we turn to something else, Foreman?", next = "BACK" },
      },
    },
  },

  topics = {
    troggs = { { id = "tp_troggs", text = "Filthy, stupid, strong as rams, an' they'll eat the boots off yer feet if ye stand still. Don't stand still." } },
    _none = { { id = "tp_none", text = "Couldnae tell ye, an' couldnae care less, not while there's troggs in my quarry." } },
  },
}

---------------------------------------------------------------------------
-- Felix Whindlebolt
---------------------------------------------------------------------------
P:NPC {
  key = "dm_felix", id = TODO_NPC("Felix Whindlebolt"), name = "Felix Whindlebolt",
  bible = "bibles/dunmorogh_more.md", role = "questgiver", tier = "quest",
  communities = { "coldridge" }, temper = { "nervous", "gentle" }, values = { "family", "invention" },
  notices = { "race", "level" },

  impression = {
    first = "He apologized three times for asking me to fetch his things.",
    third = "{name} met Felix Whindlebolt at Anvilmar, a gnome refugee whose belongings were carried off by trolls.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, you're here, and I'm so glad! I've only lost two things since you were last here, which is a record, I think." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, you again. Sorry, sorry, I don't mean to be rude, only I'm rather busy losing things, and you've distracted me before." },
    { id = "g_default", text = "Oh! Hello, hello, sorry, I didn't see you there, I was trying to remember everything I've lost and it's taking rather a long time." },
    { id = "g_back", when = { metBefore = true }, text = "You came back! Nobody comes back, usually. Well, the dwarves do, but they're paid to." },
  },

  notice = {
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome! Were you in Gnomeregan? Did you see the lift go? No, don't tell me, I'll cry, and the dwarves will stare." },
    { id = "n_level", cat = "level", when = { minLevel = 20 },
      text = "You've grown so strong since Coldridge! I remember when you were frightened of the wolves. Well, I don't, but I'm sure you were." },
  },

  start = "hello",
  nodes = {
    w2_friends = {
      lines = {
        { id = "w2_friends_l0", text = "Oh, a few! There's a dwarf at Anvilmar who brings me soup and never asks me to talk, which I appreciate, because I always talk anyway. And a rabbit who comes by in the mornings. I'm fairly sure it's the same rabbit." },
      },
      choices = {
        { text = "A rabbit counts.", next = "BACK", fx = { affinity = 1 } },
        { text = "What do you talk about with the dwarf?", next = "w2_friends_dwarf" },
      },
    },
    w2_friends_dwarf = {
      lines = {
        { id = "w2_friends_dwarf_l0", text = "Gears, mostly, and he nods at all the right places. Yesterday he asked what a torque converter was, and I explained it for an hour, and at the end he said it sounded like a very fine thing. I think he might have been asleep for part of it." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Felix Whindlebolt, refugee, formerly of the Gnomeregan Institute of Applied Gear-Work, Second Wing. We tried to drive the troggs out, and it all went so horribly wrong, and now we gnomes are scattered all over Dun Morogh, and I lost all my belongings on the way." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("A Refugee's Quandary") },
          text = "My box, my chest and my bucket of bolts, the trolls took all three back to their camps southwest of Anvilmar. I'm no adventurer, and I'd only get my head knocked in, so I'd be so grateful if you could fetch them." },
        { id = "h_done", tags = { "news" }, when = { questDone = TODO_QUEST("A Refugee's Quandary") },
          text = "My bucket of bolts! I've counted them twice and they're all here, every one, even the bent one I was saving. You're a hero, and I'm going to tell everyone." },
      },
      again = {
        { id = "h_again", text = "Anything you need, really. I'm sorry, I talk too much when I'm nervous, and I'm always nervous." },
        { id = "h_again2", text = "Oh, ask anything, it takes my mind off the trolls." },
      },
      choices = {
        { text = "What did you leave behind in Gnomeregan?", next = "fx_gnome" },
        { text = "What happened in Gnomeregan?", next = "gnomeregan" },
        { text = "What's so special about a bucket of bolts?", next = "bolts" },
        { text = "How did the trolls get your things?", next = "trolls" },
        { text = "Where will you go now?", next = "future" },
        { text = "We'll get our city back, Felix.", next = "gnome", when = { race = "Gnome" } },
        { text = "What was your work in Gnomeregan?", next = "d0_work" },
        { text = "Coldridge must feel very strange after home.", next = "d0_cold" },
        { text = "Have you made any friends since you came here?", next = "w2_friends" },
        { text = "Take care of yourself, Felix.", next = "END" },
      },
    },
    fx_gnome = {
      lines = {
        { id = "fxg_default", narr = "He stops fidgeting for the first time, and his hands go still in his lap.", text = "My workshop. Forty years of notes on self-winding clocks, a kettle that whistled in three keys, and a little brass bird that sang when you came home. I ran with the clothes I wore and a single spanner. I still have the spanner." },
      },
      choices = {
        { text = "Will you go back for them someday?", next = "fx_gn_back" },
        { text = "What happened to the bird?", next = "fx_gn_bird" },
        { text = "Gnomeregan must be retaken, every workshop of it.", next = "fx_gn_retake", fx = { align = { order = 1 } } },
        { text = "Build new things. The old ones are gone.", next = "fx_gn_new", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    fx_gn_back = {
      lines = {
        { id = "fxgb_default", text = "When the High Tinker says the radiation's cleared. Or before, if I'm brave, which I'm usually not. Mostly I lie awake drawing the workshop from memory so I don't forget where the shelves went." },
      },
      choices = {
        { text = "Keep drawing. You'll need it.", next = "BACK", reply = "Oh, I will! I've drawn it forty times. The shelves keep moving, but that's memory for you.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    fx_gn_bird = {
      lines = {
        { id = "fxgbi_default", text = "Still in there, I suppose, singing for nobody. Or the troggs have it. I hope it's singing for the troggs, actually. Even troggs deserve a song when they come home." },
      },
      choices = {
        { text = "That's a generous thought.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    fx_gn_retake = {
      lines = {
        { id = "fxgr_default", narr = "He straightens, and for a moment looks almost fierce.", text = "Yes! Every last bolt of it! I'll be at the front, with my spanner. Well. Near the front. Somewhere behind the front, holding the spanner very bravely." },
      },
      choices = {
        { text = "That's all anyone could ask.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    fx_gn_new = {
      lines = {
        { id = "fxgn_default", text = "I've tried! I built a clock last month. It ran backwards. I think it misses home too. But you're right, I suppose. A gnome who only rebuilds the past never invents anything." },
      },
      choices = {
        { text = "A backwards clock is still an invention.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    d0_work = {
      lines = { { id = "d0wk_default", text = "I tested pressure valves, which sounds dull, and it was, wonderfully dull, the same nine valves every morning with a little gauge. I was very good at it, and I'd give anything to be bored like that again." } },
      choices = {
        { text = "Could you test valves here?", next = "d0_work_here" },
        { text = "Dull work done well is still worth doing.", next = "BACK", fx = { trait = { kind = 1 } } },
      },
    },
    d0_work_here = {
      lines = { { id = "d0wh_default", text = "I asked at Anvilmar, and the dwarves were very kind, but they haven't any valves, only doors and fires and an enormous number of axes. Balir says I can help count the supplies, so I count the supplies, and some of them are nearly valves." } },
      choices = {
        { text = "What would you need to start again?", next = "d0_work_need" },
        { text = "Counting supplies keeps the valley running.", next = "BACK" },
      },
    },
    d0_work_need = {
      lines = { { id = "d0wn_default", text = "My box of tools, which the trolls have, and my gauges, which the trolls also have, and a workbench somewhere warm, which Tinker Town might have if I ever get there. Everyone says Mekkatorque is finding work for all of us, so I'm trying very hard to believe it." } },
      choices = {
        { text = "He is. Tinker Town needs every pair of hands.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else, Felix.", next = "BACK" },
      },
    },
    d0_cold = {
      lines = { { id = "d0cd_default", text = "Very! At home the cold came out of the pipes, and you could turn it down. Here it comes from everywhere at once, and the dwarves just laugh and drink something brown." } },
      choices = {
        { text = "Have the dwarves treated you well?", next = "d0_cold_dwarves" },
        { text = "I still dream about the warm halls at home.", next = "BACK", when = { race = "Gnome" }, reply = "So do I, every night, and then I wake up with snow on my blanket. We'll be warm again one day, won't we?" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    d0_cold_dwarves = {
      lines = { { id = "d0cw_default", text = "Oh, wonderfully, though they're very loud about it. Sten Stoutarm gave me his own spare blanket and told me gnomes were made of tougher stuff than we looked, and I've been trying to live up to it ever since." } },
      choices = {
        { text = "You're doing well, Felix.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    gnomeregan = {
      lines = { { id = "gn_default", text = "There was a siren, and green light coming up the stairwells, and somebody shouting that the High Tinker had a plan. Then we were running, all of us, and I grabbed what I could, and I didn't even think to grab my good spectacles." } },
      choices = {
        { text = "What became of the gnomes who stayed?", next = "stayed" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    stayed = {
      big = true,
      lines = { { id = "st_default", text = "The ones who stayed got sick, and the sickness changed them, and now they wander the halls and don't remember us. Some say we should leave them be, and some say we should go back and drag them out, and I don't know, I just don't know." } },
      choices = {
        { text = "Go back for them. No one should be left behind.", next = "BACK", reply = "Do you really think so, because I've wanted to hear someone say it, and I'm frightened, but I think I'd go if somebody went with me.", fx = { align = { light = 1 }, learn = { "gnomeregan" } } },
        { text = "They're lost, Felix. Save the living instead.", next = "BACK", reply = "Maybe you're right, and I know I should listen, but my own cousin is down there somewhere, and I don't know how to stop looking for him.", fx = { align = { light = -1 }, learn = { "gnomeregan" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    bolts = {
      lines = { { id = "bo_default", text = "They're Institute bolts, machined to a tolerance you couldn't see without a lens, and I've been collecting them since I was an apprentice. Without them, I'm just a gnome with a screwdriver, and there are an awful lot of those in Dun Morogh just now." } },
      choices = {
        { text = "I'll find them for you.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    trolls = {
      lines = { { id = "tr_default", text = "I was resting by the road with my things beside me, and I'm afraid I fell asleep, and when I woke up the Frostmane were running off into the snow with all of it. I shouted at them, which I'm told was very brave and also very silly." } },
      choices = {
        { text = "It was a little of both.", next = "BACK", fx = { trait = { witty = 1 }, learn = { "frostmane" } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    future = {
      lines = { { id = "fu_default", text = "Ironforge, I suppose, to Tinker Town, where Mekkatorque is gathering everyone who's left. The dwarves have been very kind, though they keep offering me ale for breakfast, and I'm not sure I'll ever get used to that." } },
      choices = {
        { text = "You'll find your feet in Tinker Town.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    gnome = {
      lines = { { id = "gg_default", text = "Do you really think so? Then I'll believe it too, at least until supper, and maybe longer if somebody else says it. Thank you, it helps to hear it from one of our own." } },
      choices = {
        { text = "We will, I promise you that.", next = "BACK", fx = { affinity = 2 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    gnomeregan = { { id = "tp_gnomeregan", text = "Home, with the lifts and the gears and the lovely hum. I can still hear the hum when it's quiet, so I try never to let it be quiet." } },
    _none = { { id = "tp_none", text = "Oh, I'm afraid I don't know about that. I'm sorry, I'm only a refugee." } },
  },
}

-- Quarrymaster Thesten
P:NPC {
  key = "dm_thesten", id = TODO_NPC("Quarrymaster Thesten"), name = "Quarrymaster Thesten", title = "Miners' League",
  race = "Dwarf", gender = "male", bible = "bibles/dunmorogh_more.md", role = "questgiver", tier = "quest",
  communities = { "kharanos" }, temper = { "brisk", "careful" }, values = { "work", "duty" },
  notices = { "craft", "class" },
  impression = {
    first = "He counts the picks before he'll count the powder.",
    third = "{name} spoke with Quarrymaster Thesten about the missing blasting powder at Gol'Bolar.",
  },
  greetings = {
    { id = "g_default", text = "Step clear of the cart track, {g:lad|lass}. Even an empty cart comes down here fast." },
    { id = "g_back", when = { metBefore = true }, text = "Have ye heard anything stirring down below since we spoke?" },
    { id = "g_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Come up beside me, {name}. I could use another pair of eyes on the cut." },
  },
  notice = {
    { id = "n_craft", cat = "craft", when = { profession = "Mining" }, text = "Ye've swung a pick before. Listen for the change in pitch when the stone goes hollow." },
    { id = "n_class", cat = "class", when = { class = "HUNTER" }, text = "If ye spy tracks in the powder dust, hunter, I'd like to know which way they lead." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "hello_default", text = "I've a pit full of troggs and a store of blasting powder gone missing. Stonebrow wants the pit back. I'd settle for knowing where the powder went before somebody strikes a spark." },
        { id = "hello_powder", when = { questActive = TODO_QUEST("Stolen Blasting Powder") }, tags = { "news" }, text = "Have ye word of the powder? I've had the lads looking for a trail of spilled grains, but there's precious little to see once it snows." },
      },
      again = {
        { id = "h_again1", text = "Aye, we've a moment before the next cart." },
        { id = "h_again2", text = "Go on, I can count and listen both." },
      },
      choices = {
        { text = "You're counting picks on the rack.", next = "count" },
        { text = "What use would a trogg have for blasting powder?", next = "powder" },
        { text = "Stonebrow sounds ready to take the pit himself.", next = "foreman" },
        { text = "I've worked a seam that ran hollow.", next = "seam", when = { profession = "Mining" } },
        { text = "I'll keep clear of the carts.", next = "END" },
      },
    },
    count = {
      lines = { { id = "count_default", text = "A miner takes a pick down and hangs it up again when he comes out. If there's an empty peg at supper I go looking for the owner." } },
      choices = {
        { text = "There's an empty one now.", next = "missing" },
        { text = "That's a good custom, Thesten.", next = "BACK" },
      },
    },
    missing = {
      narr = "He opens a fist to reveal a very flat wedge of cheese.",
      lines = { { id = "missing_default", text = "Aye, mine. I went down with my dinner still in my hand when the shouting started. Brought the lads up, left my pick, and somehow I've still got the cheese." } },
      choices = {
        { text = "Best eat it while you have the chance.", next = "BACK" },
      },
    },
    powder = {
      big = true,
      lines = { { id = "powder_default", text = "They may only fancy the hoops off the kegs. That's the trouble, ye see. Would ye send a crew down there on the strength of a guess?" } },
      choices = {
        { text = "Keep them out until you know.", next = "BACK", reply = "Aye, Stonebrow can come curse me up here where it's safe.", fx = { align = { order = 1 } } },
        { text = "Let an old hand take a look on his own.", next = "BACK", reply = "That's a fine way to lose the one dwarf who knows the lower workings.", fx = { align = { order = -1 } } },
        { text = "I'd ask Stonebrow what he saw.", next = "BACK" },
      },
    },
    foreman = {
      lines = { { id = "foreman_default", text = "He knows every turn of that pit. If ye see him heading down alone, tell him his quarrymaster wants a word about the cost of replacing a foreman." } },
      choices = {
        { text = "That should give him pause.", next = "BACK" },
      },
    },
    seam = {
      lines = { { id = "seam_default", text = "Then ye know the sound. When a whole wall gives back that wee drumbeat I can feel it through my boots. These days there's something on the other side tapping back." } },
      choices = {
        { text = "I'll listen for the second tap.", next = "BACK" },
      },
    },
  },
  topics = {
    troggs = { { id = "tp_troggs", text = "The first one I saw at Gol'Bolar came through a crack I'd have sworn was too small for a badger." } },
    _none = { { id = "tp__none", text = "Ask me about anything under this hill and I can help ye. That's a bit far afield." } },
  },
}

-- Namdo Bizzfizzle
P:NPC {
  key = "dm_namdo", id = TODO_NPC("Namdo Bizzfizzle"), name = "Namdo Bizzfizzle", title = "Engineering Supplies",
  race = "Gnome", gender = "male", bible = "bibles/dunmorogh_more.md", role = "vendor", tier = "service",
  communities = {}, temper = { "anxious", "precise" }, values = { "craft", "home" },
  notices = { "craft", "race" },
  impression = {
    first = "He still listens for the change of shift.",
    third = "{name} found Namdo Bizzfizzle selling engineering parts outside the Gnomeregan workshop.",
  },
  greetings = {
    { id = "g_default", text = "If you need parts, please do come closer. Otherwise I'm shouting prices down a tunnel." },
    { id = "g_back", when = { metBefore = true }, text = "A second visit! That makes you a regular, by a considerable margin." },
  },
  notice = {
    { id = "n_craft", cat = "craft", when = { profession = "Engineering" }, text = "An engineer can tell by the threads which tube fits. The last fellow tried them all with a hammer." },
    { id = "n_race", cat = "race", when = { race = "Gnome" }, text = "It's good to see another of us down here with a little colour in the cheeks." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "hello_default", text = "Do you need a copper tube? I used to sell them by the crate when a shift came off the train. Now if I sell two together I wrap them separately for the pleasure of it." } },
      again = {
        { id = "h_again1", text = "There's nobody waiting behind you, I'm afraid." },
        { id = "h_again2", text = "We can talk while I sort these by size." },
      },
      choices = {
        { text = "What did the depot sound like then?", next = "shift" },
        { text = "Those little silver contacts look freshly polished.", next = "stock" },
        { text = "I still listen for the trains too.", next = "home", when = { race = "Gnome" } },
        { text = "Let me see your engineering supplies.", next = "BUSINESS" },
        { text = "I hope the next shift comes soon.", next = "END" },
      },
    },
    shift = {
      lines = { { id = "shift_default", text = "First a whistle, then the brakes, then about eighty pairs of boots coming for my counter. The little bell on it would ring the whole time." } },
      choices = {
        { text = "Does the bell still work?", next = "bell" },
        { text = "I wish I could have heard that.", next = "BACK" },
      },
    },
    bell = {
      lines = { { id = "bell_default", text = "Give it a try. Just once, please. The second ring brings the troggs to see what the first one was." } },
      choices = {
        { text = "I'd better take your word for it.", next = "BACK" },
      },
    },
    stock = {
      lines = { { id = "stock_default", text = "A speck of grit on one of those can stop a whole mechanism. Every day I clean a tray of them, and that's one small part of Gnomeregan in working order." } },
      choices = {
        { text = "It's good to find someone still tending the place.", next = "BACK" },
      },
    },
    home = {
      lines = { { id = "home_default", text = "Sometimes a pipe cools and gives a little squeal just like a wheel taking the bend. For half a breath I start reaching for the crates." } },
      choices = {
        { text = "I know that sound.", next = "BACK" },
      },
    },
  },
  topics = {
    gnomeregan = { { id = "tp_gnomeregan", text = "We used to complain about the length of the walk from the train to the workshop. I'd give a year's takings to walk it in a crowd again." } },
    _none = { { id = "tp__none", text = "I'd usually ask the next passenger through. We could be here a while." } },
  },
}
