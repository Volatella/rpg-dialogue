-- Sha'ni Proudtusk: the ghost of a Kargath scout, chained and killed on the altar atop Dreadmaul Rock by the ogre Krom'Grul. Voice: bibles/shani.md
local P = RPGDialogueAPI:Pack("rpgd.burningsteppes")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "shani", id = TODO_NPC("Sha'ni Proudtusk"), name = "Sha'ni Proudtusk",
  bible = "bibles/shani.md", role = "questgiver", tier = "quest",
  communities = { "dreadmaul_rock" }, temper = { "fierce", "sorrowful" }, values = { "loyal", "brave" },
  notices = { "race", "soldier" },

  impression = {
    first = "She was angrier at losing her ring than at losing her life.",
    third = "{name} found the ghost of Sha'ni Proudtusk, a Kargath scout, on the altar atop Dreadmaul Rock in the Burning Steppes.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back, my friend, an' de fire burns a little less when you near. Sit with me a while, mon." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The spirits sent you, but they not tell me I have to like you." },
    { id = "g_default", text = "You can see me, mon? Then the spirits sent you, and I know by who, so sit down and listen before the fire takes my voice." },
    { id = "g_back", when = { metBefore = true }, text = "You come back to dis cursed rock. Did you find him, the ogre with my ring?" },
    { id = "g_done", when = { questDone = TODO_QUEST("Krom'Grul") }, text = "Thal'trak has my ring now, I know it, even if he threw it in the river. I can feel the rock letting go of me a little more every day, and Bwonsamdi waiting at the edge of it." },
  },

  notice = {
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear, climbin' dis rock for a dead troll. You make my spirit proud, cousin." },
    { id = "n_soldier", cat = "soldier", when = { class = "WARRIOR" },
      text = "You carry yourself like one of de platoon, and you'd have stood with us when the ogres came. I be sorry you weren't here." },
  },

  start = "hello",
  nodes = {
    x8_scout = {
      lines = {
        { id = "x8_scout_1", text = "Went where de grunts couldn't, mon, and came back before anybody knew I'd gone. I crawled the ridges of the Badlands lookin' for Dark Iron patrols and the Blackrock's runners, and I could count a camp's fires from a mile off and tell you how many were sleepin'." },
        { id = "x8_scout_2", when = { race = "Troll" }, text = "Went where de grunts couldn't, cousin, same as any Darkspear worth her tusks. I crawled the ridges of the Badlands countin' Dark Iron patrols and Blackrock runners, and I could tell a camp's numbers from its fires at a mile." },
      },
      choices = {
        { text = "And yet the ogres caught you.", next = "x8_scout2" },
        { text = "Counting fires at a mile is a fine skill.", next = "x8_scout2" },
        { text = "Rest from scouting now. I'll ask something else.", next = "BACK" },
      },
    },
    x8_scout2 = {
      lines = {
        { id = "x8_scout2_1", text = "Proud scouts get close, mon, and I be proud. De chanting up here was so strange dat I wanted to see it with my own eyes and not just tell Kargath I'd heard it, and dat be de last mistake I made in dis body." },
      },
      choices = {
        { text = "A scout's curiosity cost you dearly.", next = "BACK", reply = "It did, mon, so you learn from me and stay a little farther back." },
      },
    },
    x8_ring = {
      lines = {
        { id = "x8_ring_1", text = "My wedding ring, mon, a nose-ring of bone and silver dat Thal'trak carved himself, badly, because he be a soldier and not a carver. It be crooked and too heavy and it pinched, and I'd give anything to have it back on my face where it belongs." },
      },
      choices = {
        { text = "How did the ogre come by it?", next = "x8_ring2" },
        { text = "A crooked ring carved with love. That's the best kind.", next = "BACK", reply = "It be de best kind, mon. Thal'trak carved it wit' his own hands, an' it never sat straight." },
      },
    },
    x8_ring2 = {
      lines = {
        { id = "x8_ring2_1", text = "Ogres take what shines from de dead and wear it to look important, mon, and Krom'Grul be very fond of lookin' important. When you take it back, give it to Thal'trak, not to me. I can't wear nothin' now, and he needs somethin' to hold." },
      },
      choices = {
        { text = "I'll put it in his hand myself.", next = "BACK", reply = "Den I can rest easier, mon, knowin' dat.", fx = { affinity = 1 } },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I be Sha'ni Proudtusk, Darkspear, scout of the Kargath Expeditionary Force, or I was, before this rock. My whole platoon was captured and slain, all except me, because their leader wanted me for some kind of ritual." },
        { id = "h_rock", tags = { "news" }, when = { questActive = TODO_QUEST("Dreadmaul Rock") },
          text = "Thal'trak sent you, didn't he, mon? My poor Thal'trak, standing at his post and staring at the road, I know he is, the same way he used to watch the tide come in at the Echo Isles." },
        { id = "h_krom", tags = { "news" }, when = { questActive = TODO_QUEST("Krom'Grul") },
          text = "Krom'Grul is somewhere in the caves and mines of this rock, and he wears my wedding nose-ring on his finger like a prize. Kill him and take it back to Thal'trak." },
        { id = "h_alliance", when = { faction = "Alliance" },
          text = "Alliance, on dis rock? The dead don't keep sides, I find, so if you came to see the ogres die, you be welcome to my grave." },
      },
      again = {
        { id = "h_again", text = "I got time now, mon, more than I ever wanted." },
        { id = "h_again2", text = "The fire doesn't hurt anymore, mon, so I can talk." },
      },
      choices = {
        { text = "Your platoon never came home, Sha'ni.", next = "platoon" },
        { text = "Who led the ones who took you?", next = "krom" },
        { text = "Is there anyone I should carry word to?", next = "thaltrak" },
        { text = "What were the ogres doing up here?", next = "ritual" },
        { text = "I can feel the spirits restless here.", next = "xspirit", when = { class = { "SHAMAN", "PRIEST" } } },
        { text = "How did you meet Thal'trak?", next = "w9_met" },
        { text = "What did a scout of Kargath do, in life?", next = "x8_scout" },
        { text = "Tell me about the ring Krom'Grul took.", next = "x8_ring" },
        { text = "Rest easy, Sha'ni.", next = "END" },
      },
    },

    w9_met = {
      lines = { { id = "w9_met_d", text = "He tried to scout a ridge I was already scoutin', mon, and he was so loud dat I had to knock him down to keep de ogres from hearin'. He looked up at me from de dirt and asked me to marry him, and I said only if he learned to walk quiet." } },
      choices = {
        { text = "Did he learn?", next = "w9_met2" },
        { text = "That's a fine story.", next = "BACK", reply = "It be a true one, mon, an' dat be better than fine." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    w9_met2 = {
      lines = { { id = "w9_met2_d", text = "Never, mon, not once, and I married him anyway, because a loud man be an honest man. Tell him I said dat, if you see him, and tell him to stop standin' at his post starin' at de road, because I ain't comin' down it." } },
      choices = {
        { text = "I'll tell him gently.", next = "BACK", reply = "Gentle be good. He always cried at de sad songs, my Thal'trak." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    platoon = {
      lines = {
        { id = "pl_default", text = "We came to see what de Firegut were chantin' about, and we came too close. They took us at night, all of us, and the others died fighting, which be the good death, and I didn't get one." },
      },
      choices = {
        { text = "How did you die?", next = "platoon_death" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    platoon_death = {
      lines = {
        { id = "pd_default", text = "Chained to dis altar, and the beast brutalized me for an hour until my body stopped. Then he ripped my wedding nose-ring off my face and stuck it on his finger, and I never saw such savagery, mon, not even from the Blackrock." },
      },
      choices = {
        { text = "He'll pay for every minute of it.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    krom = {
      lines = {
        { id = "kr_default", text = "He be the leader of these Firegut, huge and cruel, and smarter than an ogre has any right to be. He hides in de caves of this rock with his guards, so don't you go in alone." },
      },
      choices = {
        { text = "What do you want done with him?", next = "krom_fate" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    krom_fate = {
      lines = {
        { id = "kf_default", text = "Find Krom'Grul and kill him, mon, and take my ring back to Thal'trak. Dat be all the vengeance I want, because I'm dead and I got no use for more." },
      },
      choices = {
        { text = "Then he dies, and slowly.", next = "BACK", reply = "I won't stop you, an' I won't pretend I'd mind hearin' him scream. Just bring the ring home first, because Thal'trak matters more than my anger.", fx = { align = { honor = -1 } } },
        { text = "He'll die quick and clean, like a warrior should.", next = "BACK", reply = "You'd give dat brute a warrior's death? Fine, then, you got more honor than he ever showed me, and I suppose that counts for somethin'.", fx = { align = { honor = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    thaltrak = {
      lines = {
        { id = "th_default", text = "Find Thal'trak, my husband, at Kargath, and tell him we meet again, in another life. Tell him dis was my last mission, and we were going to the Hinterlands to live with my mother and father, and that I be sorry I made him wait." },
      },
      choices = {
        { text = "He'll want to know if you suffered.", next = "thaltrak_lie" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    thaltrak_lie = {
      lines = {
        { id = "tl_default", text = "You decide what to tell him, mon, because I can't. If he asks, and you think de truth will break him, I won't haunt you for a kind lie." },
      },
      choices = {
        { text = "He deserves the truth, all of it.", next = "BACK", reply = "Then tell him all of it, and tell him I didn't beg. He grieve hard, dat one, but he never forgive a lie, and neither would I.", fx = { align = { order = 1 } } },
        { text = "I'll spare him the worst of it.", next = "BACK", reply = "Be kind to him, then, as I can't be anymore. He'll know you held somethin' back, though, because he always knew when I did, mon.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    ritual = {
      lines = {
        { id = "ri_default", text = "Somethin' old and ugly, with fire and chanting and blood on de altar, and they wanted a living sacrifice for the end of it. I never learned who taught them, because they killed me before the chanting was done." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },

    xspirit = {
      big = true,
      lines = {
        { id = "xs_default", text = "There be many of us here, my platoon and others before us, and none of us can leave while de Firegut chant over the stones. Maybe when Krom'Grul is dead they stop, and Bwonsamdi can come fetch us." },
      },
      choices = {
        { text = "I'll see you all freed. Vengeance can come after.", next = "BACK", reply = "You'd put us before your own blood-price? My platoon would have liked you, mon, and I think I do too, for whatever a ghost's liking be worth.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Vengeance first. The dead can wait a little longer.", next = "BACK", reply = "A soldier's answer, mon, and I can't fault it. We've waited this long under the drums, so a little more won't break us.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You be brave, and you be kind to a dead woman, and that be two things I not find often on this rock." },
    },
    grievance = {
      { id = "dp_gv", text = "You treat me like I be just another ghost, mon. I be a soldier of Kargath, and I want respect." },
    },
    background = { { id = "tp_ba", text = "I was a Darkspear scout of the Horde and a wife, and now I be a ghost on a rock in the Burning Steppes, waiting for the loa to come and fetch me." } },
    advice = { { id = "tp_ad", text = "Never get close enough to hear the chanting, mon, because by then they've already seen you, and no voodoo of mine could hide me." } },
    _none = { { id = "tp_none", text = "I don't know dat one. De dead don't know near as much as folk think, mon." } },
    voljin = { { id = "tp_voljin", text = "Vol'jin be our chief, mon, and he be wise. Tell him a Darkspear scout died well, if you ever see him." } },
    darkspear = { { id = "tp_darkspear", text = "The Darkspear be my people and my husband's, mon, but my mother and father live in the Hinterlands now. We was going to live there with them, after." } },
    firegut = { { id = "tp_firegut", text = "The Firegut chained me to this altar for their ritual. Krom'Grul be the one who did it, mon, and I hope you make him pay." } },
    thrall = { { id = "tp_thrall", text = "The Warchief give de Darkspear a home when we had none, and my husband fight for him. I fight for him too, in my way, even now." } },
  },
}
