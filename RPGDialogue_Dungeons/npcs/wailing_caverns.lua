-- Wailing Caverns: Naralex himself, waking from the nightmare at the end of the escort, and
-- Lady Anacondra, the Druid of the Fang who speaks before she strikes. (The Disciple of Naralex
-- lives in RPGDialogue_Barrens.)
-- Voices: bibles/dg_naralex.md, bibles/dg_anacondra.md
local P = RPGDialogueAPI:Pack("rpgd.dungeons")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Naralex: the night elf druid whose dream turned to nightmare beneath the Barrens.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_naralex", id = TODO_NPC("Naralex"), name = "Naralex",
  bible = "bibles/dg_naralex.md", role = "story", tier = "major",
  temper = { "gentle", "haunted" }, values = { "wise", "faithful" },
  notices = { "class", "race" },
  impression = {
    first = "He looks thin and dazed, like a man surfacing from deep water.",
    third = "{name} helped wake Naralex from his nightmare in the Wailing Caverns.",
  },

  greetings = {
    { id = "g_default", text = "Is this real? The stone is cold and wet under my hands, so I think it must be. Thank you, whoever you are." },
    { id = "g_leaders", when = { questActive = TODO_QUEST("Leaders of the Fang") }, text = "You carry the smell of the Fang on you. Cobrahn, Anacondra, Pythas, Serpentis... they followed me down here, and I led them into this." },
    { id = "g_back", when = { metBefore = true }, text = "You came back. I still wake some nights unsure which world I'm in, so your face helps." },
  },

  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "A druid. Listen to me, then, as one of the Circle to another: the Dream is not safe anymore. Something in it is sick." },
    { id = "n_nelf", cat = "race", when = { race = "NightElf" },
      text = "One of the Kaldorei, so far from the forest. You'll know my teacher's name, then, for I studied under Malfurion like so many of us." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren. Your shamans warned me the land here was wounded in ways I didn't understand. I should have listened more carefully." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Naralex, of the Cenarion Circle. I came to the Barrens to heal it, and I went into the Emerald Dream to find the strength for it. I don't know how long I slept." },
        { id = "h_druid", when = { class = "DRUID" }, text = "You walk the same path I did, so let my mistake be a lesson. I reached too deep and too fast, and the Dream reached back." },
      },
      again = {
        { id = "h_again", text = "Talking helps me remember which world is which." },
      },
      choices = {
        { text = "Why did you go into the caverns at all?", next = "nx_why" },
        { text = "What did you see in the Dream?", next = "nightmare" },
        { text = "Your disciples became the Druids of the Fang.", next = "fang" },
        { text = "Why did you come to the Barrens?", next = "barrens" },
        { text = "What happens now that you're awake?", next = "now" },
        { text = "Something huge burst out of the water as you woke.", next = "mutanus" },
        { text = "Your disciple waited at the entrance all this time.", next = "disciple" },
        { text = "How does a druid tell the Dream is turning?", next = "druid_warn", when = { class = "DRUID" } },
        { text = "Does Malfurion know what happened to you?", next = "malfurion", when = { race = "NightElf" } },
        { text = "Rest, Naralex. I'll go.", next = "END" },
      },
    },
    nx_why = {
      lines = {
        { id = "nxw_default", narr = "He shifts on the stone, and for a moment he looks less like a dreamer and more like a tired young druid.", text = "Those springs were the last green in the land. The Barrens were dying, and I thought that if I dreamed deep enough beside those waters, I could dream the whole plain back to life." },
      },
      choices = {
        { text = "Did anyone try to stop you?", next = "nx_why_stop" },
        { text = "Was it worth the risk?", next = "nx_why_worth" },
        { text = "It was pride, Naralex. You should have waited for the Circle.", next = "nx_why_pride", fx = { align = { order = 1 } } },
        { text = "Someone had to try. You were brave to go.", next = "nx_why_brave", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    nx_why_stop = {
      lines = {
        { id = "nxws_default", text = "My elders in the Circle told me to wait for a better season, and to take more druids with me. I took a handful of disciples and left before they could forbid it. Most of those disciples are the ones you fought on your way down." },
      },
      choices = {
        { text = "That's a heavy thing to carry.", next = "BACK", reply = "It is. I will carry it out of these caverns and lay it before the Circle myself.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    nx_why_worth = {
      lines = {
        { id = "nxwo_default", text = "Ask me again when the Barrens bloom. If they never do, then no, and I will have traded my friends for a nightmare. I would like very much to be able to tell you yes, someday." },
      },
      choices = {
        { text = "I hope you can.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    nx_why_pride = {
      lines = {
        { id = "nxwp_default", text = "You are not the first to tell me so, and you are right. I wanted to be the one who healed the land. A druid who wants to be remembered for his healing has already forgotten what healing is for." },
      },
      choices = {
        { text = "At least you know it now.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    nx_why_brave = {
      lines = {
        { id = "nxwb_default", narr = "He smiles faintly, though it does not reach his eyes.", text = "Brave, or foolish, and in the end it is often the same deed. Thank you all the same. It is kinder than what I have been telling myself down here in the dark." },
      },
      choices = {
        { text = "Then tell yourself something kinder.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    nightmare = {
      lines = { { id = "n_default", text = "At first, only beauty, the world as it was meant to be, green and endless. Then the green began to rot at the edges, and voices I couldn't see started whispering that I would never leave." } },
      choices = {
        { text = "Whose voices were they?", next = "voices" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    voices = {
      lines = { { id = "v_default", text = "I don't know, and that frightens me more than anything I saw. Something has taken root in the Dream, and it is clever enough to wear the shape of what you love." } },
      choices = {
        { text = "The Circle must be warned at once.", next = "BACK", reply = "Yes. I'll go to Moonglade when I can stand, and I'll tell Remulos everything. You've given me the chance to do that, at least.", fx = { align = { order = 1 }, learn = { "nightmare" } } },
        { text = "Maybe the Dream should be left alone.", next = "BACK", reply = "Perhaps, but the Dream doesn't leave us alone. You've seen what it did to the beasts here, and that was only one sleeper's nightmare.", fx = { align = { order = -1 }, learn = { "nightmare" } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    fang = {
      lines = { { id = "f_default", text = "They were my friends and my students, and they followed me in hoping to share my vision. The nightmare found them weaker than me and took them whole, and they turned what I meant as healing into a hunt." } },
      choices = {
        { text = "They chose their path. It isn't your fault.", next = "BACK", reply = "You're kind to say it, but I opened the door they walked through. I'll carry that, and I'll try to deserve the forgiveness you're offering.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "You led them here. You owe them.", next = "BACK", reply = "I do, and I won't argue. If any of them can still be saved, I'll spend the rest of my life trying.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    barrens = {
      lines = { { id = "b_default", text = "This land was green once, before the Sundering and before war after war stripped it. I found springs in these caverns that still remembered, and I thought I could coax them into singing again." } },
      choices = {
        { text = "Can the Barrens still be healed?", next = "heal" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    heal = {
      lines = { { id = "hl_default", text = "I believe so, but slowly, and not by one druid dreaming alone in the dark. It will need tauren and night elves and anyone else willing to plant and wait. That's a lesson I learned too late." } },
      choices = {
        { text = "Tauren and night elves, working together?", next = "heal_together" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    heal_together = {
      lines = { { id = "ht_default", text = "Why not? The tauren have walked with Cenarius' teachings longer than many of my own people would admit, and the land doesn't care whose banner the planter carries. It's only our wars that care." } },
      choices = {
        { text = "The land should come before any war.", next = "BACK", reply = "A better druid than I was, friend. Hold to that when someone hands you a reason to forget it.", fx = { align = { order = -1 } } },
        { text = "The Alliance and Horde have their reasons for war.", next = "BACK", reply = "They do, and I won't pretend those reasons are empty. I only wish the springs didn't have to pay for them.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mutanus = {
      narr = "He shudders and pulls his robe tighter about his shoulders.",
      lines = { { id = "mu_default", text = "Mutanus the Devourer. I think the nightmare shaped him out of everything I feared down here, and when I began to wake, he came to keep me sleeping. If he's dead, then something in me is quieter for it." } },
      choices = {
        { text = "Was he real, or only part of the dream?", next = "mutanus_real" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    mutanus_real = {
      lines = { { id = "mr_default", text = "Real enough to bleed, you saw that yourself. That's what frightens me most, that a dream can leak out and take on flesh and teeth. I don't know what that means for the rest of the world's sleepers." } },
      choices = {
        { text = "Then other sleepers may be in danger.", next = "mutanus_others" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    mutanus_others = {
      lines = { { id = "mo_default", text = "Many of my order dream for years at a time, and some of them have not woken on schedule. I pray I'm wrong, but I'll be saying so to the Circle all the same." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    disciple = {
      lines = { { id = "di_default", text = "He did? Faithful soul, he must have sat by that mouth of stone and listened to me scream in my sleep for months. I'll thank him on my knees when I see him." } },
      choices = {
        { text = "He needed strangers to do what he couldn't.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    druid_warn = {
      lines = { { id = "dw_default", text = "The colours go too bright, and the animals stop looking at you as a friend. If you feel the Dream holding on when you try to leave, don't push deeper to find the cause. Come back at once, and tell someone." } },
      choices = {
        { text = "I'll remember that.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    malfurion = {
      lines = { { id = "ml_default", text = "My shan'do sleeps in the barrow dens with the eldest of the Circle and walks the Dream far deeper than I ever dared. If anyone has felt this sickness, he has, and that thought gives me no comfort at all." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    now = {
      lines = { { id = "nw_default", text = "Now I find my disciples who are still themselves and tell them they waited for a reason. After that, I go to Moonglade, if my legs will carry me, and I never sleep that deeply again." } },
      choices = {
        { text = "I'm glad we reached you in time.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  blurts = {
    { id = "bl1", text = "The Fanglords were my disciples once: Cobrahn, Anacondra, Pythas and Serpentis. The Nightmare turned them, and each one keeps a den of their own in these caverns." },
    { id = "bl2", text = "When I wake, the Nightmare will send Mutanus the Devourer after us. It does not let go of its prey easily, so keep your weapons ready." },
  },
  alignment = { light = 1 },
  confides = {
    { id = "cnf_1", text = "Each of the Fanglords keeps a den of their own deep in the caverns, and they call the deviate beasts to them when they're pressed. Take them one at a time, and never two at once." },
    { id = "cnf_2", text = "My disciple will only begin the waking once all four Fanglords are dead. Clear their dens before you go to him, or you'll be fighting the whole cavern while he chants." },
  },
  topics = {
    grievance = {
      { id = "gv1", text = "I'm grateful you woke me, truly, but you've made it hard to remember why. The Dream was quieter than you are." },
      { id = "gv_values", when = { grudge = "values" }, text = "You walk these caverns killing what is already sick and calling it a cure. I made that mistake once, and you can see where it led." },
      { id = "gv_wronge", when = { grudge = "wronged" }, text = "I told you what I did to the Barrens, and you mocked me for it. I mock myself enough without your help." },
    },
    amends = {
      { id = "am1", text = "Find my disciples who are still themselves and bring them out of the caverns. That would mend more than words could." },
      { id = "am_values", when = { grudge = "values" }, text = "Learn what balance means before you swing at the next thing that frightens you." },
    },
    spite = {
      { id = "sp1", text = "I think you are a waking nightmare of your own, and you don't even need the Dream to be one." },
      { id = "sp_values", when = { grudge = "values" }, text = "I think the Nightmare would welcome you gladly, and you would never notice the difference." },
    },
    nightmare = { { id = "tp_nm", text = "The sickness in the Dream. I've no better name for it yet.", next = "nightmare" } },
    wailing_caverns = { { id = "tp_wc", text = "These caverns were meant to be the heart of a reborn Barrens, and I made them a nest of nightmares instead." } },
    _none = { { id = "tp_none", text = "Forgive me, my mind is still half in the Dream. I can't speak to that." } },
    regard = {
      { id = "rg_1", text = "I think you're real, which still matters to me more than you'd guess. And I think you're good, which matters even more." },
      { id = "rg_2", text = "You pulled me out of a dream I'd stopped trying to escape. I'll think well of you for the rest of my days, however many there are." },
      { id = "rg_druid", when = { class = "DRUID" }, text = "You're of the Circle, and you came all this way down for one of your own. Malfurion would be proud of you, if he were awake to see it." },
      { id = "rg_light", when = { alignment = { axis = "light", min = 30 } }, text = "There's a clean light about you, like the first morning after a long fever. I'd almost forgotten what that looked like." },
    },
    confide = {
      { id = "cf_1", text = "I still dream of the caverns some nights, and I wake with the taste of the green water in my mouth. I'm not sure I ever entirely left." },
      { id = "cf_2", text = "I chose these caverns because the Barrens were dying and I thought I could save them alone. I never asked the Circle's leave, because I knew they'd tell me to wait." },
    },
    trust = {
      { id = "tr_1", text = "Trust the disciple who stayed by my side all those years, and the druids of the Circle in Thunder Bluff and Moonglade. They'll tell you the truth about the Dream, even when it frightens them." },
      { id = "tr_2", text = "Not my old disciples, whatever they say to you. Cobrahn and the others still wear the Fang's robes, and the Nightmare still wears them." },
    },
    watchout = {
      { id = "wo_1", text = "Beware dreams that feel too real, especially after a hard fight. If you wake more tired than you lay down, find a druid before you sleep again." },
      { id = "wo_2", text = "Beware the deviate creatures in these caverns, for they were ordinary once and the sickness is still in them. Don't eat anything that crawled out of this place." },
    },
    worries = {
      { id = "wy_1", text = "That the sickness I found in the Dream isn't confined to these caverns, and I've seen only the smallest corner of it. If it could reach me here, it can reach anyone sleeping anywhere." },
      { id = "wy_2", text = "That my disciples can't be brought back, and that I'll have to go on living knowing I led them down here." },
    },
    hopes = {
      { id = "hp_1", text = "To see the oases of the Barrens run clean and green again, the way I dreamed they would. That was the whole reason I came." },
      { id = "hp_2", text = "That I'll sleep one night without dreaming at all. Just once, an ordinary, empty sleep, and I'd count it a gift." },
    },
    favor = {
      { id = "fv_1", text = "If you pass the oases of the Barrens, look at the water for me and tell me whether it's any clearer. I need to know whether I made things better or only worse." },
      { id = "fv_2", text = "Tell the Circle what you saw down here, plainly. They'll take it more seriously from you than from a druid who slept through his own mistake." },
    },
    friendship = {
      { id = "fr_1", text = "You're my friend, {name}, the first I made after waking. I think I'll always remember that, even if I forget the dream." },
      { id = "fr_2", text = "I owe you my life and my mind both, and friend is the smallest name I could give you. Yes, a thousand times over." },
      { id = "fr_earned", when = { fondness = { best = "earned" } }, text = "You came back into the caverns for me after you'd already done more than anyone could ask. That's friendship, whatever else it is, and I'll answer it however I can." },
    },
    never_told = {
      { id = "nt_1", text = "There were moments in the Dream when I didn't want to be woken. The Nightmare was terrible, but it was also quiet, and I was so very tired." },
      { id = "nt_2", text = "I heard Mutanus long before I ever saw him, and he spoke in my own voice, telling me I'd failed. I believed him, and some days I still do." },
    },
  },
}
