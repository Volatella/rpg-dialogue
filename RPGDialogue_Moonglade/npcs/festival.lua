-- The Lunar Festival in Nighthaven: Fariel Starsong, Valadar's sister, who sells the festival's
-- fireworks, candles and finery. Voice: bibles/fariel.md
local P = RPGDialogueAPI:Pack("rpgd.moonglade")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Fariel Starsong, Lunar Festival Vendor
---------------------------------------------------------------------------
P:NPC {
  key = "fariel", id = TODO_NPC("Fariel Starsong"), name = "Fariel Starsong", title = "Lunar Festival Vendor",
  bible = "bibles/fariel.md", role = "vendor", tier = "service",
  communities = { "nighthaven" }, temper = { "cheerful", "chatty" }, values = { "family", "generous" },
  notices = { "race", "class" },

  impression = {
    first = "She thinks a festival for the dead should be loud.",
    third = "{name} met Fariel Starsong, who sells fireworks and festival finery in Nighthaven.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "There you are! I saved you the good cakes, the ones that aren't secretly rockets, and I've been telling everyone you'd be back." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Oh. It's you. Well, the crates are for sale like they are to anyone, so pick what you like and mind your elbows." },
    { id = "g_default", text = "Welcome, welcome! Mind the crates, because some are rockets and some are cakes, and I can never remember which." },
    { id = "g_festival", when = { holiday = "lunar" }, text = "Happy new year, and Elune's light on you! The sky's been quiet for a whole twelvemonth, so let's make up for it tonight." },
    { id = "g_back", when = { metBefore = true }, text = "You came back! Either you liked the rockets, or you've come to complain about them, and I'm happy either way." },
    { id = "g_omen", when = { questActive = TODO_QUEST("Elune's Blessing") }, text = "Off to wake Omen, are you? Take more rockets than you think you'll need, because he never wakes as quickly as anyone hopes." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "A clear sky and the moon on the lake! You couldn't ask for a better night to set something on fire." },
  },

  notice = {
    { id = "n_gnome", cat = "race", when = { race = { "Gnome", "Dwarf" } },
      text = "Oh, please don't look too closely at my rockets. Your people make the best fireworks in the world, and I'm terribly afraid you'll find mine quaint." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Valadar adores the tauren, you know, because you honour your elders all year round. I adore them because they always buy the biggest rockets." },
    { id = "n_lock", cat = "class", when = { class = "WARLOCK" },
      text = "No setting off rockets with fel fire, please. I had one go up green last year and the Keeper gave me such a look." },
  },

  start = "hello",
  nodes = {
    fs_garb = {
      lines = {
        { id = "fst_default", narr = "She holds up a dress stitched with silver crescents and turns it so it catches the moonlight.", text = "I do, every stitch, from one festival to the next. Valadar thinks I spend the year in quiet contemplation, when really I'm hunched over a lamp with a needle in my mouth. Each moon on the hem is an elder I've honoured, so the older dresses are very crowded." },
      },
      choices = {
        { text = "Which elders are on this dress?", next = "fs_elder" },
        { text = "Do you ever sell your oldest dresses?", next = "fs_old" },
        { text = "Festival garb should keep to the old patterns.", next = "fs_trad", fx = { align = { order = 1 } } },
        { text = "Every festival deserves something new.", next = "fs_new", fx = { align = { order = -1 } } },
        { text = "Something else is on my mind.", next = "BACK" },
      },
    },
    fs_elder = {
      lines = { { id = "fselder_default", text = "This crescent is Elder Bladeleaf, whose spirit waits near Dolanaar, and this one is Elder Starweave. That little lopsided one is the first moon I ever stitched, when I was very young and very impatient." } },
      choices = {
        { text = "The lopsided one is my favourite.", next = "BACK", reply = "Mine too, though I'd never tell Valadar so.", fx = { affinity = 1 } },
        { text = "Let me change the subject.", next = "BACK" },
      },
    },
    fs_old = {
      lines = { { id = "fsold_default", text = "Never those. On the last night I hang them along the paths of Nighthaven, so the elders can see how many of them we still remember. A few have blown into the lake over the years, and I like to think the elders kept them." } },
      choices = {
        { text = "That's a lovely thing to do.", next = "BACK", reply = "Don't say it too loudly, or Valadar will start calling it a rite.", fx = { affinity = 1 } },
        { text = "There's something else I wanted to ask.", next = "BACK" },
      },
    },
    fs_trad = {
      lines = { { id = "fstrad_default", text = "Valadar would embrace you for saying that. The old patterns are beautiful, I'll grant you, and I keep the crescents because they belong to the elders. But I do sneak a little colour into the sleeves when nobody's looking." } },
      choices = {
        { text = "A little colour won't offend the elders.", next = "BACK", reply = "That's exactly what I keep telling my brother!", fx = { affinity = 1 } },
        { text = "Let's turn to another matter.", next = "BACK" },
      },
    },
    fs_new = {
      lines = { { id = "fsnew_default", text = "Yes! I've been saying so for centuries. This year I've stitched tiny rockets on the cuffs, and a young druid asked me whether they really go off. They don't, but I'm working on it." } },
      choices = {
        { text = "Let me know when they do.", next = "BACK", reply = "Oh, you'll hear it. All of Moonglade will.", fx = { affinity = 1 } },
        { text = "I'll ask about something else now.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Fariel Starsong, Valadar's sister, and while he talks about the elders I sell everything you need to make them notice you: rockets, Elune's candles, festive clothes and a great many cakes. Ask me anything, so long as it isn't how many cakes I've eaten." },
        { id = "h_horde", when = { faction = "Horde" },
          text = "A guest from the Horde, and very welcome! For these few days the glade belongs to everyone, and I've never once asked a customer which banner they fight under, because a rocket doesn't care." },
        { id = "h_druid", when = { class = "DRUID" },
          text = "One of the Circle, home for the festival! The druids here pretend they don't like the noise, but I've caught Loganaar, their trainer, watching the rockets with his mouth open." },
      },
      again = {
        { id = "h_again1", text = "What else can I tell you? I've got all night, and so has the moon." },
        { id = "h_again2", text = "Anything else? Ask quickly, before Valadar comes to fetch me for more cakes." },
      },
      choices = {
        { text = "Let me see your wares.", next = "BUSINESS" },
        { text = "Who sews the festive clothes you sell?", next = "fs_garb" },
        { text = "What are the rockets for, really?", next = "rockets" },
        { text = "What are Elune's candles?", next = "candles" },
        { text = "You and Valadar seem very different.", next = "brother" },
        { text = "Dwarves and gnomes make fine fireworks too, you know.", next = "xtinker", when = { race = { "Dwarf", "Gnome" } } },
        { text = "Do the Forsaken have elders worth honouring?", next = "xforsaken", when = { race = "Scourge" } },
        { text = "A druid ought to be quiet at a festival, surely?", next = "xdruid", when = { class = "DRUID" } },
        { text = "Elune's light on you, Fariel.", next = "END" },
      },
    },

    rockets = {
      lines = {
        { id = "r_default", text = "For the ancestors, of course! We light the sky so they can look down and see that the living still remember them, and if the light happens to be red and green and very loud, I don't think they mind." },
        { id = "r_night", when = { timeOfDay = "day" }, text = "They're best after dark, I'll warn you. In daylight they just go bang and leave a smell, and the hippogryphs complain to Sindrayl for an hour." },
      },
      choices = {
        { text = "Who makes them for you?", next = "rockets_make" },
        { text = "Do you really think the dead can see them?", next = "rockets_dead" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    rockets_make = {
      lines = {
        { id = "rm_default", text = "I do, mostly, with powders I buy from a goblin in Everlook who swears every barrel is safe and then stands very far back when I open it. The rest is patience, and a good deal of luck, and eyebrows that grow back." },
      },
      choices = {
        { text = "Goblin powder in a druids' glade? Bold.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    rockets_dead = {
      big = true,
      lines = {
        { id = "rd_default", text = "Valadar says it isn't about whether they see, it's about whether we remember. I say if I were an elder, I'd want a very large rocket in my honour and I'd be cross not to get one. What do you think, friend?" },
      },
      choices = {
        { text = "Remembering matters more than the show. Valadar's right.", next = "BACK", reply = "Oh, you sound just like him, and he'll be insufferable when I tell him. Still, I'll fire a rocket for the remembering, then.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "If I were an elder, I'd want the biggest rocket you have.", next = "BACK", reply = "There, you see? I knew I wasn't the only sensible one in Moonglade! I'll make sure there's a very big one in your honour, someday far off.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    candles = {
      lines = {
        { id = "c_default", text = "Little candles blessed in Elune's name, and they burn bright enough to throw like a rocket. Folk who go down to the lake to wake Omen take them along, because they say Elune's own light sits better with him than gunpowder." },
      },
      choices = {
        { text = "Why would anyone want to wake Omen?", next = "candles_omen", fx = { learn = { "burning_legion" } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    candles_omen = {
      lines = {
        { id = "co_default", text = "Because he wakes anyway, every new year, and it's kinder to meet him with a crowd and a blessing than to let him rage alone in the silt. Valadar can tell you the whole sad story, but I warn you, he'll want to tell you all of it." },
        { id = "co_low", when = { maxLevel = 50 }, text = "Not you, not yet, I hope! Omen was a hero of the War of the Ancients and he's terribly strong, so leave him to the grizzled ones and buy a few rockets for the shore instead." },
      },
      choices = {
        { text = "I'll ask Valadar about him.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    brother = {
      lines = {
        { id = "b_default", text = "Valadar's the solemn one and I'm the loud one, and we've kept the festival together for longer than either of us admits. He'll tell you the elders deserve reverence, and I'll tell you they deserve a party, and the truth is we're both right." },
      },
      choices = {
        { text = "Does he worry about Omen, too?", next = "brother_omen" },
        { text = "Does he really count the cakes?", next = "brother_cakes" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    brother_omen = {
      big = true,
      lines = {
        { id = "bo_default", text = "Every year, whether quieting him is mercy or cruelty, and every year I tell him the same thing: Elune blessed Omen, and Elune doesn't make mistakes. I think Omen's spirit gets a little lighter each time we send him back down, though I've never said so to his face." },
      },
      choices = {
        { text = "Trust Elune's blessing. It's mercy, as you say.", next = "BACK", reply = "Thank you, and I'll tell Valadar you agreed with me, which will annoy him nicely. Elune knows what she's doing, even when we don't.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A blessing that won't let him die sounds like a curse.", next = "BACK", reply = "Oh, don't say that, or you'll start Valadar off again, and he frets enough already. I have to believe it's a kindness.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    brother_cakes = {
      lines = {
        { id = "bc_default", text = "He swears every year that we'll bake fewer, and every year the line of hungry tauren and dwarves is longer, so I bake more. He always eats the first three himself, and then he says the batch is too large." },
      },
      choices = {
        { text = "Your secret's safe with me.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    -- who the player is
    xtinker = {
      big = true,
      lines = {
        { id = "xt_default", text = "Oh, I know, and I'm hopelessly jealous! A gnome told me last year that my blue rocket was 'charmingly rustic', and I've been trying to decide ever since whether that was a compliment. Be a friend and tell me, are mine any good?" },
      },
      choices = {
        { text = "They're lovely. Craft made with joy beats precision.", next = "BACK", reply = "Oh, thank you! I'll tell the next gnome you said so, and then I'll sell him three.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Honestly? They'd never pass inspection in Ironforge.", next = "BACK", reply = "Oh, you're as bad as the gnome! Well, they'd never pass inspection in Darnassus either, and I still sell every one of them.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xforsaken = {
      lines = {
        { id = "xf_default", text = "Oh, I think you of all people might have more of them than most, since everyone you lost is an elder now, in a way. I can't pretend to know what it's like, but the festival doesn't ask whether your heart still beats, only whether you remember." },
      },
      choices = {
        { text = "I remember them. That's the hard part.", next = "xforsaken_rem" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xforsaken_rem = {
      big = true,
      lines = {
        { id = "xfr_default", text = "Then light a rocket for them anyway, and let it be hard. Valadar says grief is only love with nowhere to go, and I've always thought a rocket gives it somewhere to go, even if it's only up." },
      },
      choices = {
        { text = "I'll light one for them, then.", next = "BACK", reply = "Thank you, and I'll light one beside you, if you'll let me. Grief should never go up alone.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "The dead are gone. Rockets won't change that.", next = "BACK", reply = "Maybe not, but I watched a widow laugh last year when a green one went up crooked, and she hadn't laughed since the autumn. That's something.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = {
        { id = "xd_default", text = "Quiet? At the new year? Remulos himself watches the rockets from the shrine, I've seen him, and I'm sure Cenarius enjoyed a bang now and then. Balance means a little noise as well as a lot of silence, don't you think?" },
      },
      choices = {
        { text = "Balance needs a celebration now and then. Agreed.", next = "BACK", reply = "Exactly, and I knew a druid would see sense eventually! Remulos would be the first to clap, I'm certain of it.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "The glade's quiet should be kept. Fire them over the lake.", next = "BACK", reply = "Over the lake? Oh, that would look lovely in the water, actually. You might have just made my festival better.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Valadar and I came to Nighthaven to keep the festival, and I've stayed for the rockets. He'd say he stayed for the elders, but I've seen him eat the cakes." } },
    advice = { { id = "tp_ad", text = "Never light a rocket while you're holding it, never stand downwind of Omen, and always save one cake for the walk home." } },
    _none = { { id = "tp_none", text = "I haven't the faintest idea, I'm afraid! Ask Valadar; he knows everything solemn, and most things that aren't." } },
  },
}
