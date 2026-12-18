-- Talin Keeneye, hunter by the frozen lake in Coldridge Valley. Voice: bibles/talin_keeneye.md
-- Loves boar hunting; there are now so many boars the sport has turned into a chore.
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "talin_keeneye", id = TODO_NPC("Talin Keeneye"), name = "Talin Keeneye",
  bible = "bibles/talin_keeneye.md", role = "questgiver", tier = "quest",
  communities = { "coldridge" }, temper = { "cheerful" }, values = { "practical", "nature" },
  notices = { "animal", "weapon" },

  impression = {
    first = "There are too many boars now for him to enjoy hunting them.",
    third = "{name} met Talin Keeneye, a cheerful hunter by Coldridge's frozen lake whose favourite sport has been spoiled by too many boars.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my friend! Fine day fer huntin', an' finer fer huntin' with you." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Hunt where ye like, but not near my traps." },
    { id = "g_lake", text = "Fine day fer huntin', wouldn't ye say? Mind where ye step; the boars are everywhere." },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Have ye come tae shoot somethin', or just tae watch me miss?" },
    { id = "g_hunt", when = { questActive = TODO_QUEST("The Boar Hunter") }, text = "How goes the hunt? I can still hear them grunting out there, so I'd guess there's a few left." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, an' the boars have been breedin' the whole time ye were away, I'd wager. Welcome back tae the valley." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "Ye were thinning boars fer me no' so long ago, an' now ye've the look o' somebody who hunts bigger game. Good on ye." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Sten Stoutarm says ye've been carryin' letters an' clearin' the hills. The valley could do wi' a few more like ye." },
    { id = "g_word_angered", when = { word = "angered" }, text = "I hear somebody in the valley's sore wi' ye. Out here we settle that sort o' thing over a roast, so think on it." },
  },

  notice = {
    { id = "n_pet", cat = "animal", when = { pet = { type = "Beast" } },
      text = "Now there's a fine beast at yer heel. Keep {pet} away from the boars, mind, for they'll charge anythin' that moves." },
    { id = "n_gun", cat = "weapon", when = { class = "HUNTER" },
      text = "Ye carry yerself like a hunter. Tell me ye've a decent piece o' Hegnar's work on yer back, an' no' some gnomish contraption." },
  },

  start = "hello",
  nodes = {
    q4_rifle = {
      lines = {
        { id = "q4_rifle_l", text = "A rifle, every time, an' I'll argue it wi' any elf who'll listen. A bow's a fine thing in a forest, but up here the wind takes an arrow sideways, an' a good dwarven barrel doesnae care what the wind thinks." },
      },
      choices = {
        { text = "Where does a recruit learn to shoot like that?", next = "q4_rifle2" },
        { text = "A rifle's loud. Doesn't it scare the game?", next = "q4_rifle2" },
        { text = "I'll take your word for it. Something else.", next = "BACK" },
      },
    },
    q4_rifle2 = {
      lines = {
        { id = "q4_rifle2_l", text = "Thorgas Grimson trains the hunters in Anvilmar, an' he'll teach ye tae shoot an' tae tame a beast both, if ye've the patience. Loud, aye, but a boar that's heard the shot is already down, so the noise only scares the ones ye meant tae leave alone." },
        { id = "q4_rifle2_hu", when = { class = "HUNTER" }, text = "Ye'll have met Thorgas Grimson already, then, in Anvilmar, an' he'll have told ye the same as me. A boar that's heard the shot is already down, an' the noise only scares the ones ye meant tae leave alone." },
      },
      choices = {
        { text = "I'll stick with what I know.", next = "BACK", reply = "Fair enough. The boars don't care what killed them, only that somethin' did." },
        { text = "Maybe I'll visit Thorgas.", next = "BACK", reply = "Tell him Talin sent ye, an' he'll grumble, which means he's pleased." },
      },
    },
    q4_meat = {
      lines = {
        { id = "q4_meat_l", text = "The meat goes up tae the kitchens in Anvilmar, the hides go tae whoever's tannin' that week, an' the tusks I sell tae the recruits who think they look fierce wearin' them. Nothin' goes tae waste, or the valley would stink tae Ironforge." },
      },
      choices = {
        { text = "Do the kitchens ever turn any away?", next = "q4_meat2" },
        { text = "I've seen a recruit with tusks on his helmet.", next = "BACK", reply = "That'll be one o' mine, an' he paid too much for them. Nothin' goes tae waste, mind, an' the spare haunches I smoke by the lake for folk headed tae Kharanos." },
        { text = "Practical. Ask you something else, Talin?", next = "BACK" },
      },
    },
    q4_meat2 = {
      lines = {
        { id = "q4_meat2_l", text = "This year they've started sendin' it back, there's that much, so I've been smokin' haunches by the lake an' givin' them tae anyone headed for Kharanos. Can ye cook, yerself, or do ye just eat whatever's nearest?" },
      },
      choices = {
        { text = "I can cook. Boar ribs are my specialty.", next = "BACK", when = { profession = "Cooking" }, reply = "Then ye're welcome at my fire any night, an' bring yer own salt, for I'm out.", fx = { affinity = 1 } },
        { text = "I eat whatever's nearest, mostly.", next = "BACK", reply = "Ha! Then ye'll be eatin' boar for a long while in this valley." },
        { text = "I'd burn water, Talin.", next = "BACK", reply = "Then stick tae huntin', an' leave the cookin' tae somebody wi' patience." },
      },
    },
    w2_young = {
      lines = {
        { id = "w2_young_l0", text = "Fewer boars an' more wolves, an' the wolves kept the boars honest. Somebody in Ironforge paid good coin for wolf pelts a few years back, an' the trappers took nearly all of them. Now look at the place." },
      },
      choices = {
        { text = "So the boars have no hunter left but you.", next = "w2_young_hunter" },
        { text = "The wolves were a danger to travellers.", next = "BACK" },
      },
    },
    w2_young_hunter = {
      lines = {
        { id = "w2_young_hunter_l0", text = "Me, an' every recruit Sten sends me. I'll grant ye, the recruits are keen. But a wolf takes the weak boars an' leaves the strong; a recruit takes whatever's nearest, an' the strong ones get stronger." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Talin Keeneye, an' I've been huntin' boar by this lake since before ye were born, likely, an' I've never seen so many o' the brutes. It almost takes the fun out of it." },
        { id = "h_before", when = { questBefore = TODO_QUEST("The Boar Hunter") },
          text = "No need tae get the boars charging, for they're all angry already. If ye've a mind tae thin a few, I'd be grateful, an' I could get back tae huntin' at a gentler pace." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("The Boar Hunter") },
          text = "The small crag boars, all around the lake an' up the slopes. A dozen should do it, an' dinnae let them corner ye against the ice." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("The Boar Hunter"), days = 3 } },
          text = "Ye've done it! I went out this mornin' an' had a whole hour's quiet stalkin' before one o' them found me. That's leisure, that is." },
        { id = "h_mail", when = { questActive = TODO_QUEST("Coldridge Valley Mail Delivery") },
          text = "Mail from Sten, is it? Hand it over, an' I'll wager half o' it's no' even fer me." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "Ye're a hunter, an' a fresh one, by the look o' ye. There's no better place tae learn than a valley that's too full o' game." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "A gnome, out by the lake in the cold! Ye're braver than ye look, an' ye'll want tae keep yer feet dry." },
        { id = "dd_newthreat", when = { questDone = TODO_QUEST("A New Threat") },
          text = "Balir tells me ye cleared the Rockjaw troggs out o' the valley for him. Good, for they'd been scarin' my boars an' spoilin' my huntin' for weeks." },
      },
      again = {
        { id = "h_again", text = "Anythin' else? The boars'll wait, more's the pity." },
        { id = "h_again2", text = "I'm listenin', though I'm watchin' the treeline too." },
      },
      choices = {
        { text = "There seem to be boars everywhere this year.", next = "boars" },
        { text = "Sten says half your mail is for Grelin.", next = "mail", when = { any = { { heardLine = "sten.ma_default" }, { questActive = TODO_QUEST("Coldridge Valley Mail Delivery") } } } },
        { text = "What's the trick to hunting boar?", next = "trick" },
        { text = "Teach a fellow hunter something, Talin.", next = "hunter", when = { class = "HUNTER" } },
        { text = "Could the troggs be pushing the boars down too?", next = "troggs", when = { questDone = TODO_QUEST("The Boar Hunter") } },
        { text = "I'll help thin them.", next = "BUSINESS" },
        { text = "What did the valley look like when you were young?", next = "w2_young" },
        { text = "Rifle or bow, Talin? What does a dwarf hunter trust?", next = "q4_rifle" },
        { text = "What happens to all the boars you bring down?", next = "q4_meat" },
        { text = "Good hunting, Talin.", next = "END" },
      },
    },
    boars = {
      lines = { { id = "b_default", text = "Mild winters, if ye can believe there's such a thing up here, an' fewer wolves tae keep them down. Every sow had a litter twice over, an' now they're all grown an' bad-tempered." },
      },
      choices = {
        { text = "So the wolves kept them in check?", next = "boars_wolves" },
        { text = "Too much of a good thing, then.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
      },
    },
    boars_wolves = {
      lines = { { id = "bw_default", text = "Aye, an' then the recruits at Anvilmar took tae huntin' wolves fer the meat Sten Stoutarm wanted, so the wolves thinned an' the boars didnae. I've no' said that tae Sten, an' I'd thank ye no' tae either." },
      },
      choices = {
        { text = "Then the valley needs balance, not slaughter.", next = "boars_balance" },
        { text = "Your secret's safe with me.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    boars_balance = {
      big = true,
      lines = { { id = "bb_default", text = "That's the hunter's way o' thinkin', an' I like ye fer it. Take the boars that are too many an' leave the rest, an' in a year or two the valley sorts itself out." },
      },
      choices = {
        { text = "Take only what's needed. The land will thank you.", next = "BACK", reply = "That's it exactly, an' the valley will thank ye with fat boars for years tae come, which is the best thanks a hunter could ask for.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "A boar's a boar. I'll take every one I see.", next = "BACK", reply = "Steady on, there's a difference between a hunter an' a famine, an' I'd rather have boars tae hunt next winter than a valley full o' empty snow.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else, Talin.", next = "BACK" },
      },
    },
    mail = {
      lines = { { id = "m_default", text = "Half of it, an' it's always the heavy parcels, too. Grelin's camped out by the troll caves wi' his notebooks, so I send it on wi' whoever's goin' that way, which is usually ye." },
      },
      choices = {
        { text = "What's Grelin doing near the trolls?", next = "mail_grelin" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    mail_grelin = {
      lines = { { id = "mg_default", text = "Watchin' the Frostmane fer the Senate, so he says, an' writin' it all down fer his brother Senir in Kharanos. A clever man, Grelin, though he couldnae hit a boar if it sat on him." },
      },
      choices = { { text = "Let's speak of something else, then.", next = "BACK" } },
    },
    trick = {
      lines = { { id = "t_default", text = "Let it come tae ye. A boar charges in a straight line an' it cannae turn worth a copper, so step aside at the last moment an' it'll go right past wi' its tusks in the snow." },
      },
      choices = {
        { text = "And if I don't step aside in time?", next = "trick_late" },
        { text = "I'd rather meet it head on.", next = "BACK", fx = { trait = { brave = 1 } } },
      },
    },
    trick_late = {
      lines = { { id = "tl_default", text = "Then ye'll learn, an' ye'll limp back tae Anvilmar an' Durnan will laugh at ye over his mornbrew. Everybody learns it once." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 1 } } },
    },
    hunter = {
      lines = {
        { id = "hu_default", text = "Watch the snow, no' the beast. Tracks tell ye where it's been an' how fast it was goin', an' a boar in a hurry is a boar that's already seen ye." },
        { id = "hu_pet", when = { pet = { type = "Beast" } }, text = "Watch the snow, no' the beast, for a boar in a hurry is a boar that's already seen ye. An' let yer {pet} do the flushin'; that's what it's for, an' it'll enjoy it more than ye will." },
      },
      choices = {
        { text = "Patience, then. I can learn that.", next = "BACK", reply = "Patience is half the huntin'. The rest is bein' cold an' hungry an' no' complainin' about it, which takes longer tae learn.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "I'd rather trust my instincts than the snow.", next = "BACK", reply = "Ha, so did I at yer age, an' I came home wi' no boar an' a bruise the size o' my fist, so trust the snow until yer instincts earn it.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    troggs = {
      lines = { { id = "tr_default", text = "The troggs push the boars down out o' the hills, aye, an' Balir Frosthammer's been sayin' as much fer weeks. Fewer boars by the lake now, thanks tae ye, but the troggs are another matter." },
      },
      choices = {
        { text = "Then I'll see Balir about the troggs.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "Ye've a keen eye, an' a keener heart, an' I'd hunt with ye anytime." },
    },
    grievance = {
      { id = "dp_gv", text = "Ye've been careless in my huntin' grounds, an' the beasts remember." },
    },
    background = { { id = "tp_bg", text = "I hunt, I eat what I hunt, an' I pass on Sten's mail when I have tae. It's a good life when there's fewer boars in it." } },
    advice = { { id = "tp_ad", text = "Step aside when it charges. That's all the advice a body needs in Coldridge." } },
    troggs = { { id = "tp_troggs", text = "I dinnae hunt troggs; there's no meat on them worth the name. Ask Balir Frosthammer at the camp, for he hates them enough fer the both of us." } },
    frostmane = { { id = "tp_frostmane", text = "The Frostmane hunt the same boars as me, an' they're no' bad at it, which I'll only admit tae ye. We stay out o' each other's way, an' it works." } },
    wildhammer = { { id = "tp_wildhammer", text = "I've hunted wi' a Wildhammer once, an' he shot from his gryphon an' hit the boar right between the eyes. Show-off, an' I've been jealous ever since." } },
    timbermaw = { { id = "tp_timbermaw", text = "There's bears in the north that talk, I'm told, an' I'd love tae ask one how it feels about boar. I suspect we'd get on." } },
    _none = { { id = "tp_none", text = "Couldnae tell ye, friend. I know boars, an' I know which way the wind's blowin', an' that's about it." } },
  },
}
