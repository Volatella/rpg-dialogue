-- Borook Gallfist, Darkspear Islands battlemaster on Hunter Rise (Forever).
-- A Darkspear far from the sea, sending tauren to fight on his people's old islands.
-- Voice: bibles/borook.md
local P = RPGDialogueAPI:Pack("rpgd.thunderbluff")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "borook", id = TODO_NPC("Borook Gallfist"), name = "Borook Gallfist", title = "Darkspear Islands Battlemaster",
  bible = "bibles/borook.md", role = "soldier", tier = "service",
  communities = { "thunder_bluff" }, temper = { "gruff", "dry" }, values = { "loyal", "practical" },
  notices = { "race", "pvp", "level" },

  impression = {
    first = "He spoke of the Darkspear Islands with something close to tenderness.",
    third = "{name} met Borook Gallfist, the Darkspear battlemaster on Thunder Bluff's Hunter Rise who sends the Horde to fight on the Darkspear Islands.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Well, well, friend. You came up dis rock again. Good. Sit, mon, and tell me what you need." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Well, well. You came all de way up again, mon. What you want this time?" },
    { id = "g_default", text = "Well, well. You come all de way up this rock to fight for the Horde on the Darkspear Islands, mon, or just to look at a troll?" },
    { id = "g_low", when = { maxLevel = 29 }, text = "Sorry, {class}, but you not ready for de islands yet. Go and get a few more fights behind you, then climb back up here, mon." },
    { id = "g_back", when = { metBefore = true, minLevel = 30 }, text = "Ah, it be you. Good, mon, de islands need you more than Borook needs the company, but he'll take both." },
    { id = "g_tb", when = { reputation = { faction = "Darkspear Trolls", min = "honored" } }, text = "Vol'jin's people speak well of you, mon. Then come and fight for the place we came from." },
  },

  notice = {
    { id = "n_troll", cat = "race", when = { race = "Troll" }, place = "before",
      text = "A Darkspear, up here among de tauren! Tell me true, does your stomach still turn when you look over the edge, or be it only mine?" },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Your elders tell me de land be sacred everywhere. Then the islands be sacred too, friend, and somebody should stand on dem who respects that." },
    { id = "n_low", cat = "level", when = { maxLevel = 15 },
      text = "So young, an' already up on Hunter Rise askin' about wars. Go and hunt plainstriders a while longer, little one." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "Borook Gallfist, battlemaster for de Darkspear Raiders. Theramore's soldiers be crawlin' over our old islands, and Borook stands on this windy rock sending tauren to throw dem off, which be a strange life for a troll, mon." },
        { id = "h_low", when = { maxLevel = 29 },
          text = "Borook Gallfist, and Borook be sorry, {class}, but you not experienced enough to go to the Darkspear Islands yet. The jungle there don't care how brave you be, only how strong." },
        { id = "h_troll", when = { race = "Troll" },
          text = "Borook Gallfist, and you be a long way from the sea, same as me. The Raiders be fighting for the islands where Sen'jin met the Warchief, and every Darkspear knows that story." },
        { id = "h_dd_honor", when = { honorKills = { min = 100 } }, text = "Borook hears you been bloodying the Alliance, {rank}, and plenty of it. Good, mon, because the Raiders need fighters who already know what de other side looks like when it falls." },
      },
      again = {
        { id = "h_again", text = "Talk fast, mon, dis wind steals de words right out of your mouth." },
        { id = "h_again2", text = "Borook be listening, mon, when the wind lets him." },
      },
      choices = {
        { text = "Why recruit up here, of all places?", next = "bluff" },
        { text = "What happened on those islands?", next = "islands" },
        { text = "How do you like Thunder Bluff?", next = "likes" },
        { text = "Send me to the Darkspear Islands.", next = "BUSINESS", when = { minLevel = 30 } },
        { text = "I've killed my share of Alliance soldiers, Borook.", next = "dd_honor", when = { honorKills = { min = 100 } } },
        { text = "Who fights for the Darkspear Raiders?", next = "raiders" },
        { text = "This wind would drive any troll mad.", next = "wind" },
        { text = "What do the tauren make of a troll recruiting them?", next = "w5_tauren" },
        { text = "Another time, Borook.", next = "END" },
      },
    },
    w5_tauren = {
      lines = { { id = "w5_tauren_l", text = "At first dey look at Borook like he be a strange bird blown up the cliff. Then they hear about the islands, how Theramore's men burn the huts an' shoot the raptors, and they get quiet. Tauren know about bein' driven from home, mon." } },
      choices = {
        { text = "So they fight for the islands as their own?", next = "w5_tauren2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w5_tauren2 = {
      lines = { { id = "w5_tauren2_l", text = "Some do. Some fight because Cairne say de Horde stand together. A few just like to hit humans, an' Borook don't ask too many questions. When a big tauren come back from de islands an' tell Borook he saw de sea for de first time, dat be a good day." } },
      choices = {
        { text = "A tauren who has seen the sea. That's a good day.", next = "BACK", reply = "It be, mon. He say it look like Mulgore, only wetter an' angrier." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    raiders = {
      lines = { { id = "raiders_d", text = "Darkspear, mostly, mon, and orcs who owe Sen'jin a debt, and tauren who like a fight. Vol'jin say every Horde warrior who bleeds on those islands be blood-kin to the Darkspear, and Borook believe him." } },
      choices = {
        { text = "Vol'jin is generous with his kin.", next = "raiders_voljin" },
        { text = "The islands mean a lot to your people.", next = "BACK", reply = "They mean everything, mon. They be where we became the Horde." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    raiders_voljin = {
      lines = { { id = "raiders_voljin_d", text = "He be generous with everything but his trust, mon. A warrior who fights for the Darkspear gets a place at the fire, but a warrior who betrays dem gets a place in Bwonsamdi's arms, and Vol'jin don't forget either kind." } },
      choices = {
        { text = "Fair enough.", next = "BACK" },
        { text = "May I ask you something else?", next = "BACK" },
      },
    },
    wind = {
      lines = { { id = "wind_d", text = "It nearly has, mon! A troll be made for sea air and jungle heat, not for this cold wind that come screaming across the plains every night. Borook sleep with three blankets and still dream of the beach." } },
      choices = {
        { text = "Has nobody offered to send you somewhere warmer?", next = "wind_warmer" },
        { text = "The tauren seem to love the wind.", next = "BACK", reply = "Like birds, mon. Borook think they be a little mad, but in a good way." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    wind_warmer = {
      lines = { { id = "wind_warmer_d", text = "Somebody gotta speak for de Raiders up here, mon, and Borook got de biggest mouth. When de islands be ours again, Borook go home and never complain about de wind no more. Till then, he stays." } },
      choices = {
        { text = "I hope you get home soon.", next = "BACK" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    dd_honor = {
      lines = {
        { id = "dd_honor_1", text = "Borook can see it, mon, in the way you stand with your back to a wall. De first hundred be the hardest, and after dat you stop counting and start learning, which be where a real raider is born." },
      },
      choices = {
        { text = "Every one of them chose to fight. I don't lose sleep.", next = "BACK", reply = "Dat be the right way to carry it, mon. De ones who lose sleep be the ones who make mistakes in the next fight.", fx = { align = { honor = -1 } } },
        { text = "I fight them, but I don't hate them, Borook.", next = "BACK", reply = "Hmph, Borook heard tauren say that, and a few orcs too. Maybe you be right, but keep your axe sharp while you be not hating them.", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else, Borook.", next = "BACK" },
      },
    },
    bluff = {
      lines = {
        { id = "bl_default", text = "Funny thing, mon. De Raiders want de strongest fighters in de Horde, de ones who don't run when de tide come in, so dey send Borook up a mountain, as far from de sea as a troll can get, to find de tauren." },
      },
      choices = {
        { text = "The tauren don't mind fighting for troll land?", next = "bluff_tauren" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    bluff_tauren = {
      big = true,
      lines = {
        { id = "bt_default", text = "Plenty of dem mind, and dey tell me so, very politely. They say the Horde should mend what it has before it fights for what it lost, and Borook says a people who forget dey old home forget themselves too. Who be right, mon?" },
      },
      choices = {
        { text = "Your people's old home is worth fighting for.", next = "BACK", reply = "Ha, dat be what Borook wants to hear, mon. The Echo Isles still remember Darkspear feet, and one day they gonna feel them again.", fx = { align = { order = -1 } } },
        { text = "Mend what the Horde has first. The past can wait.", next = "BACK", reply = "You talk like a tauren elder, slow and sensible, and maybe you be right. But Zalazane sits on our islands while we mend, and the loa don't wait forever.", fx = { align = { order = 1 } } },
        { text = "You both are, in your way.", next = "BACK", fx = { trait = { kind = 1 } } },
      },
    },
    islands = {
      lines = {
        { id = "is_default", text = "Thrall's ships washed up there in a storm, and old Sen'jin welcomed them, and then murlocs dragged them both into the caves below as offerings to their sea witch. Sen'jin died down there, the island's volcano blew, and the Darkspear left with the Horde." },
      },
      choices = {
        { text = "And now Theramore wants them?", next = "islands_now" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    islands_now = {
      lines = {
        { id = "in_default", text = "Theramore wants dem and the Raiders want dem, but nobody holds them for long. Some of our people never left de islands, and Borook would like to know they be safe before he goes back to complainin' about the wind." },
      },
      choices = {
        { text = "Then we'll go and make sure.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    likes = {
      lines = {
        { id = "lk_default", text = "De wind never stops, the ground be a long way down, and the tauren put grain in everything, even de meat. But dey be kind, they keep their word, and nobody up here ever tried to sell Borook to a sea witch, so he can't complain much, mon." },
      },
      choices = {
        { text = "You've complained quite a lot already.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    echo_isles = { { id = "tp_echo", text = "The Echo Isles be the new home, off Durotar, and Zalazane's madness sits on them now. The Darkspear Islands be the old home, out past the sea, and Borook would like his people to keep at least one of them." } },
    background = { { id = "tp_bg", text = "Borook be a Darkspear who left the islands young and ended up on a mountain. He fights for Vol'jin, and that be all he needs to say about himself." } },
    advice = { { id = "tp_ad", text = "Never stand at de edge of anything in this town when the wind changes. Borook learned dat one the hard way, mon, and he still got the bruise." } },
    _none = { { id = "tp_none", text = "Borook don't know about dat, mon. Ask a tauren, they'll tell you, slowly." } },
  },
}
