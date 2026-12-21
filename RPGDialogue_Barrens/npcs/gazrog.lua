-- Gazrog, the Crossroads officer who lost the guards' payroll to raptors. Voice: bibles/gazrog.md
-- An orc who cannot get over the fact that the thieves were lizards, and who has to answer to every unpaid grunt.
local P = RPGDialogueAPI:Pack("rpgd.barrens")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "gazrog", id = TODO_NPC("Gazrog"), name = "Gazrog",
  bible = "bibles/gazrog.md", role = "soldier", tier = "quest",
  communities = { "crossroads" }, temper = { "gruff" }, values = { "dutiful", "practical" },
  notices = { "pet", "class" },
  impression = {
    first = "He lost the guards' silver to a pack of raptors.",
    third = "{name} met Gazrog at the Crossroads, the orc whose guard payroll was stolen by raptors.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, {class}, back again, and you're one of the few I'd trust near my strongbox. That's high praise from me these days, believe it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. If it's about the pay, the answer's no, and if it's about anything else, I'd still rather you made it quick." },
    { id = "g_tower", when = { ["not"] = { questDone = TODO_QUEST("Stolen Silver") } }, text = "If you've come about the pay, the answer's still no. If you've come about raptors, talk." },
    { id = "g_heads", when = { questActive = TODO_QUEST("Raptor Thieves"), ["not"] = { questReady = TODO_QUEST("Raptor Thieves") } }, text = "Bring me twelve raptor heads, {class}. I want to look the thieves in the eye." },
    { id = "g_silver", when = { questActive = TODO_QUEST("Stolen Silver") }, text = "The Raptor Grounds, south of Ratchet. If the silver's anywhere, it's in a nest down there." },
    { id = "g_paid", when = { questDone = TODO_QUEST("Stolen Silver") }, text = "The guards got paid, and they've stopped glaring at me. That's your doing." },
    { id = "g_away", when = { away = 14 }, text = "Back after {away}, are you? Nothing's been stolen since you left, which I'm counting as a victory." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You're not the same {class} who went raptor hunting for me. These days I'd worry for the raptors." },
  },

  notice = {
    { id = "n_raptorpet", cat = "pet", when = { pet = { family = "Raptor" } },
      text = "Is that a raptor? Keep it away from my strongbox, I mean it, I've been robbed by its cousins once already." },
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "If you'd stolen the silver I'd at least understand it, but what does a raptor want with coin?" },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "visit_first", key = true, priority = 34, when = { metBefore = false,
          ["not"] = { any = { { questActive = TODO_QUEST("Raptor Thieves") }, { questDone = TODO_QUEST("Raptor Thieves") } } } },
          text = "Someone stole the guards' pay, and now I've got to stand in front of every grunt at the Crossroads and tell them it was raptors." },
        { id = "visit_curious", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Raptor Thieves"), npcFlagBefore = "gazrog_intro_curious", ["not"] = { npcFlag = "gazrog_report" } },
          text = "That's the same ugly snout I saw on the first thief. How many heads did you bring?" },
        { id = "visit_skeptical", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Raptor Thieves"), npcFlagBefore = "gazrog_intro_skeptical", ["not"] = { npcFlag = "gazrog_report" } },
          text = "Did any of those thieves tell you what they meant to buy before you took their heads?" },
        { id = "visit_ready", priority = 25, when = { questReady = TODO_QUEST("Raptor Thieves"), ["not"] = { npcFlag = "gazrog_report" } },
          text = "Set that sack well away from the guards. They're still hoping it's their pay." },
        { id = "h_default", key = true, text = "Gazrog. I keep the guard tower and the Crossroads' strongbox, or I kept the strongbox, until a shipment of silver went missing on my watch. The guards' payroll, every coin of it." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Raptor Thieves") },
          text = "A shipment of silver was stolen from our guard tower, meant to pay the Crossroads' guards. And we caught one of the thieves on the night of the theft, {class}, and it was a raptor! I don't know what a raptor wants with silver, and I don't care, I just want them dead." },
        { id = "h_heads_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Raptor Thieves"), days = 3 } },
          text = "You got rid of the raptors, {name}, and you're a {class} of worth. But the silver's still out there, and the guards still haven't been paid." },
        { id = "h_silver_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Stolen Silver"), days = 3 } },
          text = "So they did hide it in their lair! It's hard to believe beasts would want silver, so maybe the stories about how clever they are aren't so far off. Thank you, {name}." },
        { id = "h_dogran", when = { questActive = TODO_QUEST("News of Dogran") },
          text = "You're asking after Grunt Dogran? He was taken by the Bristleback down in the south, near Agama'gor, and Grunt Logmar at Camp Taurajo knows more than I do." },
      },
      again = {
        { id = "h_again", text = "I've got a strongbox to stare at, if you've nothing better for me." },
        { id = "h_again2", text = "Nobody else here wants to talk to me until payday, and some of the grunts have stopped talking to me at all." },
      },
      choices = {
        { text = "What makes you so sure it was raptors?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "gazrog.visit_first", ["not"] = { npcFlag = "gazrog_intro" } },
          reply = "We caught one of the thieves. I'd like a good look at a dozen more of their heads before I'm through.",
          fx = { trait = { curious = 1 }, npcFlag = { set = { "gazrog_intro", "gazrog_intro_curious" } } } },
        { text = "What would a raptor spend silver on?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "gazrog.visit_first", ["not"] = { npcFlag = "gazrog_intro" } },
          reply = "Ask one for me. The last one tried to take my fingers off before I could get a word out.",
          fx = { trait = { skeptical = 1 }, npcFlag = { set = { "gazrog_intro", "gazrog_intro_skeptical" } } } },
        { text = "I brought twelve raptor heads. The silver's still missing.", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Raptor Thieves"), ["not"] = { npcFlag = "gazrog_report" } },
          reply = "A dozen dead thieves and I still have to face those grunts. We'd better find out where the raptors nest.",
          fx = { trait = { stern = 1 }, npcFlag = "gazrog_report" } },
        { text = "I've got twelve heads. You're welcome to question them yourself.", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Raptor Thieves"), ["not"] = { npcFlag = "gazrog_report" } },
          reply = "They'll tell me as much as the live one did, and I can get a lot closer.",
          fx = { trait = { witty = 1 }, npcFlag = "gazrog_report" } },
        { text = "Raptors stole your silver? You can't be serious.", next = "raptors" },
        { text = "How are the guards taking it?", next = "guards" },
        { text = "The Crossroads seems to have trouble on every side.", next = "crossroads" },
        { text = "I'm looking for word of Grunt Dogran.", next = "dogran", when = { class = "WARLOCK" } },
        { text = "I've got work in me.", next = "BUSINESS" },
        { text = "Keeping the tower looks like a lonely post.", next = "tower" },
        { text = "What's down at the Raptor Grounds?", next = "grounds" },
        { text = "What if the silver never turns up?", next = "w5_never", when = { ["not"] = { questDone = TODO_QUEST("Stolen Silver") } } },
        { text = "Good luck with the lizards.", next = "END" },
      },
    },
    w5_never = {
      lines = { { id = "w5_never_l", text = "Then I pay it back myself, out of my own wages, one coin at a time. It'll take me four years. Thork says it wasn't my fault. Thork also hasn't offered to pay it for me, I notice." } },
      choices = {
        { text = "Should you have to pay it back at all?", next = "w5_never2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w5_never2 = {
      lines = { { id = "w5_never2_l", text = "Raptors took it on my watch. Raptors, of all things. Every grunt at this post knows it, and every grunt looks at me on payday. If I pay it back, maybe they stop looking. If I don't, I'm the orc who lost the silver forever." } },
      choices = {
        { text = "A keeper answers for his box, whatever took it. Pay it back.", next = "BACK", reply = "Aye. That's the hard road, and the only one where I can look them in the eye.", fx = { align = { honor = 1 } } },
        { text = "The Horde should cover it. You aren't to blame for raptors.", next = "BACK", reply = "Tell that to Thork, and loudly, because he hasn't heard it from me yet.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    raptors = {
      lines = { { id = "r_default", text = "Really! The night watch caught one with a sack in its jaws, and it bit the watchman and ran off laughing, or whatever raptors do instead of laughing. Nobody in the Crossroads believes me, and I was there." } },
      choices = {
        { text = "Maybe someone trained them to steal.", next = "trained" },
        { text = "Maybe they just like shiny things.", next = "shiny" },
      },
    },
    trained = {
      lines = { { id = "t_default", text = "It keeps me up at night, {class}. If somebody out there is teaching raptors to rob the Horde, then it's not a hunt, it's a war, and I'm praying to the ancestors it's only lizards." } },
      choices = {
        { text = "Then I'll find the truth, whatever it is.", next = "truth" },
        { text = "Can we turn to something else, Gazrog?", next = "BACK" },
      },
    },
    truth = {
      big = true,
      lines = { { id = "tr_default", text = "Find the silver first, and the truth will be lying next to it. Thork, who keeps the Crossroads, wants me to write it off and I won't, because the guards would never trust that strongbox again." } },
      choices = {
        { text = "The guards earned that silver. It comes back.", next = "BACK", reply = "Good, because that's the only answer the guards will accept. Bring it back to this strongbox, and I'll count every coin of it in front of them.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let it go. Pay them from somewhere else.", next = "BACK", reply = "That's Thork's argument, and I've already told Thork no. Pay a guard from some other purse and he learns that his own pay was never safe.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    shiny = {
      lines = { { id = "sh_default", text = "Then they've got expensive taste. I've seen magpies with more sense, and they at least don't bite." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    guards = {
      lines = { { id = "g_default", text = "Badly. A grunt who isn't paid still stands his watch, because he's Horde, but he stands it angry, and angry guards look at me when I walk past." } },
      choices = {
        { text = "They'll forgive you when they're paid.", next = "BACK", fx = { affinity = 1 } },
        { text = "It wasn't your fault. Nobody stands watch against raptors.", next = "BACK", fx = { trait = { kind = 1 } } },
      },
    },
    crossroads = {
      lines = { { id = "c_default", text = "Harpies to the north, centaur to the west, quilboar to the south, and now raptors in the strongbox. Thork holds it together, and the rest of us try not to make his job harder." } },
      choices = {
        { text = "That's a lot of enemies for one town.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    dogran = {
      lines = { { id = "d_default", text = "Dogran was a good grunt, and the Bristleback took him near Agama'gor. Logmar at Camp Taurajo was with him, so start there, and bring him home if there's anything left to bring." } },
      choices = { { text = "I'll find him.", next = "BACK", fx = { affinity = 1 } } },
    },
    tower = {
      lines = { { id = "tw_default", text = "Highest perch in the post, and I like it that way. From the top I can see the dust of a centaur raid an hour before it reaches the gate, and the strongbox sits under my bunk so nobody gets to it without stepping on me. Nobody but a raptor, it seems." } },
      choices = {
        { text = "You sleep on the guards' pay?", next = "tower2" },
        { text = "A raptor got past you. That must sting.", next = "BACK", reply = "It stings worse than the bite would have, {class}. I was on watch, and I still never saw it coming." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    tower2 = {
      lines = { { id = "tw2_default", text = "On top of it, and I was awake that night, which makes it worse. The thing came up the outside of the tower like a lizard up a wall and went out the window before I'd got my axe. Thork says I did nothing wrong, and I don't believe him." } },
      choices = { { text = "Thork's probably right. Something else.", next = "BACK" } },
    },
    grounds = {
      lines = { { id = "gr3_default", text = "Nests and bones and more raptors than any sane hunter would count, south of Ratchet along the coast. Sunscale, Takk's kin, the big ones with the bright hides. The goblins won't go near it, and the goblins will go near anything for coin." } },
      choices = {
        { text = "Takk? Who's that?", next = "grounds2" },
        { text = "Raptors with a lair full of silver. I'd go.", next = "BACK", reply = "Careful, {class}. Those raptors like to come down on you from the high rocks." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    grounds2 = {
      lines = { { id = "gr4_default", text = "Takk the Leaper, a raptor so big the hunters at Taurajo have a price on him. If he's the one teaching the others to steal, he's smarter than half my grunts. Go carefully, {class}, and if you see him, don't let him get above you." } },
      choices = {
        { text = "I'm a hunter. A raptor that clever might be worth taming.", next = "BACK", reply = "Taming him? You're madder than I am, and you can keep him out of my tower.", when = { class = "HUNTER" } },
        { text = "Can we turn to something else, Gazrog?", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I keep a strongbox and a tower. I was good at it until the lizards came." } },
    advice = { { id = "tp_ad", text = "Lock your valuables in a vault, not a tower. Raptors can climb, as I found out the hard way." } },
    centaur = { { id = "tp_centaur", text = "The Kolkar raid caravans out west, and at least nobody blames them for the silver. I'd still rather fight them than face the unpaid guards again." } },
    quilboar = { { id = "tp_quilboar", text = "The Razormane come up the road and test our walls like they think we won't notice. We notice, and we have arrows enough for all of them." } },
    ratchet = { { id = "tp_ratchet", text = "The goblins would've kept the silver in a vault with three locks and a trap. I'm starting to think the goblins have a point." } },
    thrall = { { id = "tp_thrall", text = "The Warchief trusts the Crossroads to us, and here I am losing silver to lizards. If he ever hears about it, I'd like it to be after I've got it back." } },
    _none = { { id = "tp_none", text = "Don't know. Ask Thork; he knows everything that happens here, and he never lets an orc forget it." } },
  },
}
