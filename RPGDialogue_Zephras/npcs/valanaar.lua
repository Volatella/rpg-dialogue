-- Valanaar, Zephras Isle: the Skyborne capital on the island's southern tip, with the
-- Calmbreeze Inn and the skydocks. Ealaane Nimbuswalker (refugee), Sirocca "Swimmers"
-- Starfeather and Donaal Downbreeze at the inn, and Nyalah Brightfire the cook.
-- Voice and sources: bibles/zephras.md (facts from warcraft.wiki.gg).
local P = RPGDialogueAPI:Pack("rpgd.zephras")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Ealaane Nimbuswalker: refugee from Ban'aethal, which fell into the sky.
-- Lost her lover Resaan; knows Luminarian's work and the twin blades.
---------------------------------------------------------------------------
P:NPC {
  key = "zep_ealaane", id = TODO_NPC("Ealaane Nimbuswalker"), name = "Ealaane Nimbuswalker", title = "Ban'aethal Refugee",
  bible = "bibles/zephras.md", role = "questgiver", tier = "quest",
  communities = { "zephras_isle" }, temper = { "gentle", "steady" }, values = { "loyal", "kind" },
  notices = { "class", "stranger", "kin" },

  impression = {
    first = "The man she loved went back for supplies and never returned.",
    third = "{name} met Ealaane Nimbuswalker, a refugee from fallen Ban'aethal who mourns her lover Resaan and knows the works of the magesmith Luminarian.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You're here again. That's very kind of you, and the stool by the fire is yours, if you want it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Winds be with you. Forgive me, but I'm not in the mood for company today." },
    { id = "g_default", text = "Winds be with you. Forgive me; I wasn't expecting anyone to stop." },
    { id = "g_again", when = { metBefore = true }, text = "You came back. That's kind of you. The stool by the fire's still warm, if you want it." },
  },

  notice = {
    { id = "n_blade", cat = "class", when = { class = { "WARRIOR", "PALADIN" } },
      text = "May I look at your blade a moment? No, it isn't Luminarian's work, I can see that, but you hold it as if you'd want to know whose it was, and I like that in a fighter." },
    { id = "n_stranger", cat = "stranger", when = { ["not"] = { race = "Skyborne" } },
      text = "A mainlander, out here among us refugees? Most of your kind stay by the skydocks, where the ground is sure." },
    { id = "n_kin", cat = "kin", when = { race = "Skyborne", maxLevel = 12 },
      text = "You're young to be out so far from the villages. Keep your relic close, please; we've lost enough of them already." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Ealaane Nimbuswalker, and I came here from Ban'aethal, or from what was Ban'aethal. We fled in the night when it began to fall into the sky, and there are a great many of us now with nowhere to go but here." },
        { id = "h_hilt", tags = { "news" }, when = { questDone = TODO_QUEST("The Ancient Hilt") },
          text = "I still think of that hilt you brought me out of the ruins. Luminarian's own work, carried all that way, and it found its way to you; I don't believe that was chance." },
        { id = "h_blade", tags = { "news" }, when = { questDone = TODO_QUEST("Eluvi'ana") },
          text = "You have both of them now, Eluvi'tor and Eluvi'ana, the twin blades of Luminarian. Keep them safe, because one day there may be a way to make them whole again." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "You're a smith's people, I've heard, and you look at metal the way I do. Our finest craftsmen were the magesmiths of Ban'aethal, and I'd have loved to show you their forges before they fell." },
        { id = "h_highorder", when = { origin = "skyborne_high_order" },
          text = "You're of one of the old magister lines, aren't you? Your families kept the books, and Ban'aethal's magesmiths kept the forges, and between you we remembered a little of what we were. Ban'aethal's forges are lost to the sky now, so I hope your books came through better." },
        { id = "h_blades", when = { origin = "skyborne_empyrean_recruit" },
          text = "You trained with the Empyrean Blades, didn't you? Their oldest swords were Ban'aethal work, some of them Luminarian's own, and I used to watch the recruits come to have them sharpened and pretend they weren't nervous." },
      },
      again = {
        { id = "h_again", text = "Stay a little. It helps, a little, to talk." },
        { id = "h_again2", text = "As you can see, I'm staying right here." },
      },
      choices = {
        { text = "What happened to Ban'aethal?", next = "banaethal" },
        { text = "What did Ban'aethal make, before it fell?", next = "luminarian" },
        { text = "The refugees don't seem to be managing well.", next = "refugees" },
        { text = "Is Zephras safe?", next = "zephras" },
        { text = "I'm glad Resaan's heirloom came home.", next = "heirloom", when = { questDone = TODO_QUEST("The Fate of a Loved One") } },
        { text = "I rode the Ban'aethal ruins on my Galestrider, hunting what crept in.", next = "xorig_rider", when = { origin = "skyborne_banaethal_rider" } },
        { text = "Take care, Ealaane.", next = "END" },
      },
    },
    xorig_rider = {
      lines = {
        { id = "xri_default", text = "You went back in there? Then you've seen it as I never will again, the old streets with the grass grown up between the stones. Did you ever pass the magesmiths' forges, and were any of the doors still standing?" },
      },
      choices = {
        { text = "A few. I kept away from them out of respect.", next = "BACK", fx = { affinity = 1 } },
        { text = "Most were gone, Ealaane. I'm sorry.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    banaethal = {
      lines = {
        { id = "ba_default", text = "The islands began to drift apart a few years ago, and great pieces of Zephras have been breaking away ever since. Ban'aethal went in the night, slowly enough to run and too quickly to take much with us, and we left nearly everything behind." },
      },
      choices = {
        { text = "I hope everyone got out.", next = "resaan" },
        { text = "What's left of it now?", next = "ruins" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    resaan = {
      lines = {
        { id = "rs_default", text = "Nearly everyone. Resaan, the man I loved, went back for supplies once we were clear, because he couldn't bear the thought of the others going hungry, and he didn't come back to me." },
      },
      choices = {
        { text = "I'm so sorry, Ealaane.", next = "resaan2", fx = { affinity = 1 } },
        { text = "Did nobody try to stop him?", next = "resaan2" },
      },
    },
    resaan2 = {
      big = true,
      lines = {
        { id = "r2_default", text = "Some of us needed what he went to fetch, and he'd have gone anyway. I've had a long while to decide whether he was brave or foolish, and I still change my mind every evening." },
      },
      choices = {
        { text = "He was brave. He gave his life for others.", next = "BACK", reply = "It holds until dusk, when I tell it to myself in the mornings. Thank you for saying it aloud.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "He should have stayed with you. The others weren't his to save.", next = "BACK", reply = "Perhaps he should have, and some evenings I believe it. But then he would not have been Resaan.", fx = { align = { light = -1 } } },
        { text = "Is there anything I can do for you?", next = "heirloom_ask" },
      },
    },
    heirloom_ask = {
      lines = {
        { id = "ha_default", text = "His heirloom is still out there, in the ruins where he fell. It should be passed on to someone young, as our custom asks, and I can't bear to go and look for it myself." },
      },
      choices = {
        { text = "I'll look for it.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    heirloom = {
      lines = {
        { id = "he_default", text = "So am I, more than I can say. It will go to the High Elder's keeping and then to some child coming of age, and some part of Resaan will go on with them, which is what he would have wanted." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    ruins = {
      lines = {
        { id = "ru_default", text = "Ruins, and worse than ruins; the Peacekeepers warn everyone away from them and from Shadowgale Forest alike. People say there are spirits out there now that look hollowed out, as if something had scraped them empty, and I don't know what to believe." },
      },
      choices = {
        { text = "I'll find out for myself.", next = "BACK", fx = { trait = { brave = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    luminarian = {
      lines = {
        { id = "lu_default", text = "Arms and armor, in the style of Luminarian, the greatest magesmith our people ever had. He came with our ancestors when they fled Kalimdor and worked in the Skyborne Isles for centuries after, and most of the arms and armor you see on Zephras today are still made in his style." },
      },
      choices = {
        { text = "How do you know his work?", next = "luminarian_mark" },
        { text = "A smith like that must have made something famous.", next = "twins" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    luminarian_mark = {
      lines = {
        { id = "lm_default", text = "He left arcane markings on everything he made, small and easy to miss if you don't know to look. In Ban'aethal you grew up looking, because our magesmiths learned their craft from secrets handed down from his time." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    twins = {
      big = true,
      lines = {
        { id = "tw_default", text = "A pair of swords, Eluvi'tor and Eluvi'ana, twins forged together, and both lost for centuries. Their magic would be faint by now, if anyone found them, but even broken they'd be beyond price to our people." },
      },
      choices = {
        { text = "Treasures like that belong to all your people.", next = "BACK", reply = "I'd want them in Valanaar, where everyone could see them. Bring them home, if you ever find them.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Whoever finds them should keep them. That's the way of things.", next = "BACK", reply = "That's an outsider's way of thinking, and I'll not blame you for it. But to us they'd be a memory, not a prize.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    refugees = {
      lines = {
        { id = "rf_default", text = "Badly, for the most part. Valanaar has taken in everyone it can, but there's never enough, and some who came from the fallen places have turned to banditry, or to the Al'Aketh, just to eat." },
      },
      choices = {
        { text = "It's hard to blame them.", next = "bandits" },
        { text = "How can I help?", next = "help" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    bandits = {
      big = true,
      lines = {
        { id = "bd_default", text = "I try not to, but it's hard when they rob people who have just as little. The Peacekeepers caught one who'd killed one of their own for windstones, a man whose family escaped Shen'dramar on one of the last skycutters before it broke apart, and they mean to execute him." },
      },
      choices = {
        { text = "He lost everything. Show him mercy.", next = "BACK", reply = "I'd want the same, if it were Resaan. But I'm not the one who has to sign it.", fx = { opinion = { zep_bandit = "mercy" }, affinity = 1, align = { light = 1 } } },
        { text = "He killed a Peacekeeper. The law must hold.", next = "BACK", reply = "It must, I suppose, or there's nothing left holding us together. I only wish it didn't feel so cruel.", fx = { opinion = { zep_bandit = "hang" }, align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    help = {
      lines = {
        { id = "hp_default", text = "Bring what you can spare to the refugees outside the town, food and cloth especially. And if you're going out into the wilds anyway, keep an eye out for anything with Luminarian's markings; you'd be surprised what people left behind." },
      },
      choices = {
        { text = "I will.", next = "BACK", fx = { affinity = 1, standing = { zephras_isle = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    zephras = {
      lines = {
        { id = "ze_default", text = "Safer than Ban'aethal, but not safe, and I don't think anyone who's honest would tell you otherwise. The pylons are failing, Zephras itself has begun to come apart at the edges, and we've nowhere further to run." },
        { id = "ze_after", when = { questDone = TODO_QUEST("What Comes Next") },
          text = "Safer than Ban'aethal, but not safe. The orders have gone down to the mainland to look for answers, and I pray they find some before the edges of Zephras come any closer." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Ban'aethal, what's left of it, and old craftsmanship are what I know. Ask about those." } },
    advice = { { id = "tp_ad", text = "Hold on to the people you love, and if they go back for supplies, go with them." } },
    windstones = { { id = "tp_stones", text = "Men have killed for them since the islands began to fall. That tells you what they're worth now." } },
    highborne = { { id = "tp_highborne", text = "Our Highborne ancestors made things that outlast us, and I've spent my life learning how they did it. The craft is worthy, whatever we think of the crafters." } },
    the_elements = { { id = "tp_the_elements", text = "The winds held Ban'aethal up until the night they didn't, and then it fell into the sky. I don't know whether they let go or were made to." } },
    elune = { { id = "tp_elune", text = "I prayed to the winds the night he went back for supplies, and they gave no answer. Lately I've tried the moon, and she gives no answer either, but she's gentler about it." } },
    _none = { { id = "tp_none", text = "I'm sorry; I've no answer for that. Most of what I knew fell with Ban'aethal." } },
  },
}

---------------------------------------------------------------------------
-- Sirocca "Swimmers" Starfeather: a grounded skycutter sailor, drunk at the
-- Calmbreeze Inn, swearing Shadowgale Forest is haunted.
---------------------------------------------------------------------------
P:NPC {
  key = "zep_swimmers", id = TODO_NPC("Sirocca \"Swimmers\" Starfeather"), name = "Sirocca \"Swimmers\" Starfeather",
  bible = "bibles/zephras.md", role = "citizen", tier = "quest",
  communities = { "zephras_isle" }, temper = { "jovial", "anxious" }, values = { "honest" },
  notices = { "drink", "stranger", "class" },

  impression = {
    first = "He swears Shadowgale Forest is haunted, and I'm not sure he's wrong.",
    third = "{name} met Swimmers Starfeather, a grounded skycutter sailor who drinks at the Calmbreeze Inn and tells ghost stories about Shadowgale Forest.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "My friend, you're back! Sit, sit, you're the only one here who believes me about the forest, and my mug agrees." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, hullo, it's you. You don't believe me about the forest, do you? Nobody does." },
    { id = "g_hic", text = "<He sways, peering at you.> Oh, hullo. Are you real? You look real." },
    { id = "g_again", when = { metBefore = true }, text = "Ah, my faithful audience! The only one in this inn who listens to me, aside from my mug." },
  },

  notice = {
    { id = "n_drunk", cat = "drink", when = { drunk = { min = 1 } },
      text = "Ha! You've been at it too, I can tell. Sit down, sit down, now there's two of us, and Donaal the innkeeper can't call it crazy talk when it's a majority." },
    { id = "n_stranger", cat = "stranger", when = { ["not"] = { race = "Skyborne" } },
      text = "You came up on one of their skycutters, didn't you? Didn't you! Their skycutters run and mine sits in the yard, and nobody will tell me why." },
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You're dressed all in dark colours, like the thing in the forest. You're not the thing in the forest, are you? Say you're not." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "<He leans heavily on the table.> I was a sailor, you know, before the trouble. The skycutters used to run between all the islands, and then one day it was too dangerous, or so they say, and I've been stuck on this rock ever since." },
        { id = "h_donaal", text = "<He turns and bellows across the room.> WHAT ARE THEY KEEPING FROM US, DONAAL? <He turns back to you, quite calm.> He knows something, that innkeeper; innkeepers always know something, and so did we skycutter men, back when anything still sailed." },
      },
      again = {
        { id = "h_again", text = "Where was I? Oh yes, being ignored. Go on, then." },
        { id = "h_again2", text = "<hic> Another question! You're better company than Donaal." },
      },
      choices = {
        { text = "You sailed between the islands?", next = "sailing" },
        { text = "Seen anything strange on the isle lately?", next = "forest" },
        { text = "You don't believe what they tell you, do you?", next = "secret" },
        { text = "I came up on a skycutter from below.", next = "xcame", when = { ["not"] = { race = "Skyborne" } } },
        { text = "I walked the Peacekeepers' line at Shadowgale, Swimmers.", next = "xpeace", when = { origin = "skyborne_peacekeeper" } },
        { text = "Perhaps you've had enough, Swimmers.", next = "enough" },
        { text = "Good night, Swimmers.", next = "END" },
      },
    },
    sailing = {
      lines = {
        { id = "sa_default", text = "Ferries and skycutters both, along the skystreams, out to the other islands and back. There were towns out there, Shen'dramar and New Eldre'naar and more, and I could have flown to any of them blindfolded." },
      },
      choices = {
        { text = "What happened to the skystreams?", next = "skystreams" },
        { text = "Swimmers seems an odd name for a sailor.", next = "name" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    skystreams = {
      lines = {
        { id = "ss_default", text = "Gone, or closed, or wrong, nobody'll say which. Nothing's sailed between the islands in years, so for all anyone knows, there's nobody left out there at all, and that thought makes me thirsty." },
      },
      choices = {
        { text = "Someone will find a way back.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    name = {
      lines = {
        { id = "nm_default", text = "<He grins and taps his nose.> Ask me when I've had less to drink, and I'll tell you a better story than the true one." },
      },
      choices = {
        { text = "I'll hold you to that.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    forest = {
      lines = {
        { id = "fo_default", text = "Shadowgale Forest is haunted, as sure as the sky is blue! There are wraiths blown about on the wind, spirits that go for your ankles, and terror birds with talons as long as your arm." },
      },
      choices = {
        { text = "Wraiths? Tell me more.", next = "wraith" },
        { text = "You're drunk, Swimmers.", next = "forest_doubt" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    wraith = {
      lines = {
        { id = "wr_default", text = "There's one worse than all the rest, dressed all in black and wicked-looking, and I saw it with these two eyes. <He points at one of them, then corrects himself.> These two, I mean." },
      },
      choices = {
        { text = "Where exactly did you see it?", next = "wraith_where" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    wraith_where = {
      big = true,
      lines = {
        { id = "ww_default", text = "Out past Ban'aethal, where the trees grow thick and the wind sounds like singing. Go and see for yourself, if you don't believe me, and then come back here and tell Donaal I was right." },
      },
      choices = {
        { text = "I believe you. I'll go and look.", next = "BACK", reply = "Ha! At last, somebody with sense! Donaal, did you hear that? Somebody believes me!", fx = { affinity = 2, align = { order = -1 }, trait = { brave = 1 } } },
        { text = "The Peacekeepers said keep away. I'll listen to them.", next = "BACK", reply = "The Peacekeepers say a lot of things, and none of them have seen what I've seen. Suit yourself, friend, and pass the bottle.", fx = { affinity = -1, align = { order = 1 }, trait = { cautious = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    forest_doubt = {
      lines = {
        { id = "fd_default", text = "<He belches magnificently.> I am drunk, yes, AND I saw what I saw; one doesn't cancel out the other. AND IT ISN'T NONSENSE, DONAAL, YOU HEAR ME?" },
      },
      choices = {
        { text = "Can't argue with a man that loud.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    secret = {
      big = true,
      lines = {
        { id = "se_default", text = "The High Order and the Windshapers have their skycutters running again, but I'm grounded, and the elders swear nothing's changed. Something has, and if they won't tell us plain folk what it is, then what are they saving us from, eh?" },
      },
      choices = {
        { text = "People deserve the truth, even frightening truth.", next = "BACK", reply = "I've been shouting it for a week! Donaal, did you hear? The stranger agrees with me!", fx = { opinion = { zep_council = "secretive" }, affinity = 2, align = { order = -1 } } },
        { text = "The elders know best. Panic helps nobody.", next = "BACK", reply = "Panic? I'm not panicking, I'm drinking, which is entirely different. Pass the bottle, friend.", fx = { opinion = { zep_council = "trust" }, affinity = -1, align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xcame = {
      lines = {
        { id = "xc_default", text = "From BELOW? <He stares at you for a long moment.> So that's where they've been going, down off the edge of Skywall altogether. I knew it, I knew it, and nobody listened." },
        { id = "xc_horde", when = { faction = "Horde" },
          text = "From BELOW? From some place called Mulgore, is it? <He stares at you for a long moment.> So that's where the Windshapers' boat goes, right off the edge of Skywall. I knew it, and nobody listened." },
        { id = "xc_alliance", when = { faction = "Alliance" },
          text = "From BELOW? From that wizard city, Dalaran? <He stares at you for a long moment.> So that's where the High Order's boat goes, right off the edge of Skywall. I knew it, and nobody listened." },
      },
      choices = {
        { text = "What's it like, sailing the skystreams?", next = "sailing" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    enough = {
      lines = {
        { id = "en_default", text = "Enough? I've had too much, friend, which is a different thing entirely, and I'll have had enough when I'm sailing again. Until then, Donaal can keep pouring." },
      },
      choices = {
        { text = "I hope you sail again soon.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xpeace = {
      lines = {
        { id = "xpc_default", text = "<He grabs your sleeve with both hands.> Then you've SEEN it, haven't you, the black one on the wind! You kept folk out of that forest for a reason, Peacekeeper, so you tell Donaal what the reason was, because he'll believe a badge before he believes me." },
      },
      choices = {
        { text = "I saw things in there I can't explain.", next = "xpeace_saw", fx = { affinity = 2 } },
        { text = "We kept people out because the paths were falling, Swimmers.", next = "xpeace_saw", fx = { affinity = -1, trait = { cautious = 1 } } },
      },
    },
    xpeace_saw = {
      lines = {
        { id = "xps_default", text = "<He sags back into his chair, looking oddly sober.> Either way, you had orders and nobody told you why, same as me with my skycutter, and that's the whole trouble with this isle, isn't it? Everybody's keeping somebody safe from something they won't name." },
      },
      choices = {
        { text = "Maybe so. Get some sleep, Swimmers.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "<hic> I know the skystreams, the forest, and that Donaal waters the ale. Ask me!" } },
    advice = { { id = "tp_ad", text = "Stay out of Shadowgale Forest, unless you want your ankles gnawed." } },
    two_orders = { { id = "tp_orders", text = "They've got skycutters and secrets, and I've got neither. That's the orders for you." } },
    al_aketh = { { id = "tp_aketh", text = "Shaved heads! Why would anyone shave a perfectly good head? Madness, I tell you." } },
    highborne = { { id = "tp_highborne", text = "The Highborne! Fancy folk, all spells and no seamanship, and not one of 'em could sail a skycutter through a squall. Donaal, another, and don't make that face!" } },
    the_elements = { { id = "tp_the_elements", text = "The winds used to carry my skycutter between the islands as sweet as you please, and now they won't even fill a sail. Something spooked 'em, mark me, the same thing that haunts Shadowgale." } },
    elune = { { id = "tp_elune", text = "The moon? She's pretty enough, but she never once filled my sails. Donaal, the moon wants a drink, and so do I!" } },
    _none = { { id = "tp_none", text = "<He squints.> Never heard of it, and I've heard of everything, twice." } },
  },
}

---------------------------------------------------------------------------
-- Donaal Downbreeze: innkeeper of the Calmbreeze Inn in Valanaar.
---------------------------------------------------------------------------
P:NPC {
  key = "zep_donaal", id = TODO_NPC("Donaal Downbreeze"), name = "Donaal Downbreeze", title = "Innkeeper",
  bible = "bibles/zephras.md", role = "innkeeper", tier = "service",
  communities = { "zephras_isle" }, temper = { "dry", "warm" }, values = { "practical", "patient" },
  notices = { "guest", "drink" },

  impression = {
    first = "Business is thin, and he worries more than he lets on.",
    third = "{name} met Donaal Downbreeze, the long-suffering innkeeper of the Calmbreeze Inn in Valanaar.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are, home out of the wind! Sit by the fire, and I'll pour you something before Swimmers starts on his ghosts." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I'll rent you a bed, since business is thin, but keep the windows shut and the trouble outside." },
    { id = "g_default", text = "Come in out of the wind, traveller; this is the Calmbreeze Inn, the only place in Valanaar where it's polite to keep the windows shut. Will you have something to drink?" },
    { id = "g_home", when = { homeInn = true }, text = "Back home to the Calmbreeze. Your bed's made, more or less." },
    { id = "g_away", when = { away = 14 }, text = "Look who's blown in after {away}! Come in out of the wind, and I'll pour you something before Swimmers starts in on his ghost stories." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "Someone came into the inn tonight in a fine mood and said it was your doing, and a good mood is good for business. He even tipped, which nobody on this isle does." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Someone was in here tonight grumbling about you over their cup, and I'd much rather they grumbled about Swimmers' ghosts, so whatever it was, I'd smooth it over." },
    { id = "g_peace", when = { origin = "skyborne_peacekeeper" }, text = "A Peacekeeper at the Calmbreeze, and off duty, I hope. Sit where Swimmers can see you, would you? He behaves a little better when there's a badge in the room." },
  },

  notice = {
    { id = "n_guest", cat = "guest", when = { ["not"] = { race = "Skyborne" } },
      text = "A mainlander at my inn! Sit down, please, and ignore anything Swimmers tells you about ghosts." },
    { id = "n_drunk", cat = "drink", when = { drunk = { min = 2 } },
      text = "One Swimmers is plenty, friend. Sit down and have some water before you start seeing wraiths too." },
  },

  start = "hello",
  nodes = {
    w8_reg = {
      lines = { { id = "w8_reg_a", text = "Swimmers, every night, at the table nearest the fire, and a Peacekeeper and a Windshaper who sit in the corner and argue in whispers so the other customers don't hear. And the refugees, now, on the floor by the hearth when the beds are full." } },
      choices = {
        { text = "Do the Peacekeeper and the Windshaper ever settle it?", next = "w8_reg2" },
        { text = "You've a soft heart, taking in refugees.", next = "w8_reg2" },
        { text = "Let's speak of something else, Donaal.", next = "BACK" },
      },
    },
    w8_reg2 = {
      lines = { { id = "w8_reg2_a", text = "Not in my lifetime, and I hope they never do, because they tip better when they're both sure they're right. As for the refugees, a bed's a bed, and an empty one earns nothing either way, so I'll thank you not to call it soft where Swimmers can hear." } },
      choices = {
        { text = "Your secret's safe.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    -- Deeds pass: Alvarion Windfield, avenged by the player (Blood Tithe).
    dd_alvarion = {
      lines = { { id = "da_default", text = "Better, and complaining about it, which Melasa says is the surest sign. He keeps asking whether the orchard's been picked, and I keep telling him Aamelia's seeing to it, and he keeps not believing me." } },
      choices = {
        { text = "Those bandits got what they deserved.", next = "BACK", reply = "Maybe so. I'll only say that half my customers are refugees too, and some of them knew those bandits before they were bandits.", fx = { align = { light = -1 } } },
        { text = "I took no joy in it. I hope it was the last of them.", next = "BACK", reply = "So do I, friend, so do I. Sit by the fire a while; you look as if you need it more than you'll say.", fx = { align = { light = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_tithe", tags = { "news" }, when = { questDone = TODO_QUEST("Blood Tithe") },
          text = "Alvarion upstairs slept through the night for the first time since they carried him in, and he told me in the morning it was your doing. Whatever you did to those bandits, I'll not ask, but I'm glad of a quiet floor above me." },
        { id = "h_dd_bulwark", when = { questDone = TODO_QUEST("The Skybreaker Bulwark") },
          text = "Seena Skybreaker drank here last night, which she never does, and raised her cup to someone who'd done right by her family's Bulwark. I gathered from the look she gave the door that she meant you." },
        { id = "h_default", key = true, text = "Donaal Downbreeze, and the Calmbreeze is mine. We've fewer customers than we used to, so I'll thank you for coming in, and I'll thank you double if you don't mind the noise from the corner." },
        -- Opinion pass: what Valanaar has heard the player say.
        { id = "h_o_mercy", once = true, when = { gossip = { topic = "zep_bandit", stance = "mercy" } },
          text = "Most of Valanaar has heard you'd spare the bandit the Peacekeepers are holding, and anyone who hadn't has since heard it from Swimmers, loudly, so I expect the High Elder has too." },
        { id = "h_o_hang", once = true, when = { gossip = { topic = "zep_bandit", stance = "hang" } },
          text = "Word is you'd have the High Elder sign the bandit's sentence. The Peacekeepers drink here, and they've been saying your name kindly, which isn't something I hear often." },
        { id = "h_o_side", once = true, when = { gossip = { topic = "zep_orders", stance = { "take_side", "both_proud" } } },
          text = "I hear you've told someone what you think of the orders' quarrel. Do me a kindness and don't repeat it in here, because I've one of each in the corner most nights." },
      },
      again = { { id = "h_again", text = "I've glasses to wipe and a sailor to hush." } },
      choices = {
        { text = "How is Alvarion doing upstairs?", next = "dd_alvarion", when = { questDone = TODO_QUEST("Blood Tithe") } },
        { text = "Swimmers looks like a man with troubles.", next = "swimmers" },
        { text = "How do your customers take to mainlanders?", next = "mainland" },
        { text = "What's good to eat here?", next = "food" },
        { text = "Anything worth seeing in the inn?", next = "crystal" },
        { text = "I'd like a room, please.", next = "BUSINESS" },
        { text = "Who are your regulars at the Calmbreeze?", next = "w8_reg" },
        { text = "Just passing through.", next = "END" },
      },
    },
    -- Opinion pass: Donaal wants to know if opening the skydocks was wise.
    mainland = {
      big = true,
      lines = { { id = "ml_default", text = "Better than I expected, and worse than the High Elder hoped. They stare, or they ask whether you breathe the same air we do. You've seen both sides of the clouds, so tell me: were we wise to open the skydocks?" } },
      choices = {
        { text = "Yes. Your people can't live alone in the sky forever.", next = "mainland_yes", fx = { opinion = { zep_outsiders = "welcome" }, align = { order = -1 } } },
        { text = "Be careful. The mainland has wars you don't want.", next = "mainland_no", fx = { opinion = { zep_outsiders = "wary" }, align = { order = 1 } } },
        { text = "The Kirin Tor will treat your people well.", next = "mainland_kt", when = { faction = "Alliance" }, fx = { opinion = { kirin_tor = "trust" } } },
        { text = "The tauren are the best friends you could ask for.", next = "mainland_tauren", when = { faction = "Horde" }, fx = { opinion = { tauren = "trust" } } },
        { text = "Ask me again when I've had a drink.", next = "BACK" },
      },
    },
    mainland_yes = {
      lines = { { id = "mly_default", text = "When the beds are empty, I remind myself of that. A few more customers and a little less sky, and I'd call it a fair trade." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    mainland_no = {
      lines = { { id = "mln_default", text = "Swimmers says so, between drinks, and he's not wrong as often as he's loud. I'll keep the good room for our own folk, then, just in case." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    mainland_kt = {
      lines = { { id = "mlk_default", text = "So the High Order keeps telling everyone, usually at great length. I hope you're right, because the ones who've come back from Dalaran won't stop talking about the libraries." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    mainland_tauren = {
      lines = { { id = "mlt_default", text = "The Windshapers say the same, and the ones who've come back from Mulgore smell of grass and won't stop smiling. I'll take your word for it, and theirs." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    swimmers = {
      lines = {
        { id = "sw_default", text = "He was a skycutter man, and a good one, and now he's grounded and drinks to forget it. Then he tells the room that Shadowgale Forest is haunted, which scares off the few customers I have left." },
      },
      choices = {
        { text = "Is the forest haunted?", next = "swimmers2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    swimmers2 = {
      lines = {
        { id = "s2_default", text = "<He lowers his voice.> The Peacekeepers keep folk away from it, and from Ban'aethal, so something's out there. I'd just rather he didn't describe it at supper." },
      },
      choices = {
        { text = "I'll go easy on him.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    food = {
      lines = {
        { id = "fd_default", text = "Gustberry pie, if you've never had it, and a wedge of Pungent Skycheddar, which is better than it smells. The Red Delicious Stormapples come from the Windfield Orchard out in the lowlands, and they're the best thing on the island." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    crystal = {
      lines = {
        { id = "cr_default", text = "There's a recall crystal upstairs that tells part of the story of the rebellion in Eldre'Thalas, when we rose against Prince Tortheldrin. Touch it and you'll hear it on the wind, and do mind the stairs, because they creak." },
      },
      choices = {
        { text = "I'll go and listen.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Everything said at the Calmbreeze reaches my ears, and I believe about a third of it. The rest I let the wind carry off." } },
    _none = { { id = "tp_none", text = "Not that I've heard over the bar, and on an isle this small I hear a good deal over the bar." } },
    the_elements = { { id = "tp_the_elements", text = "When the winds were with us, the skycutters ran and the inn was full every night. Now it's mostly Swimmers, and Swimmers doesn't pay." } },
    highborne = { { id = "tp_highborne", text = "Our ancestors were Highborne, and they'd have had servants to wipe these tables. I've got a rag and a sore back." } },
    elune = { { id = "tp_elune", text = "A few of my guests have taken to raising a cup to the moon. I don't mind what they toast, so long as they pay for the cup." } },
  },
}

---------------------------------------------------------------------------
-- Nyalah Brightfire: Valanaar's cooking trainer. Old kaldorei recipes made
-- new; Crab Season; the islands where crab was a delicacy.
---------------------------------------------------------------------------
P:NPC {
  key = "zep_nyalah", id = TODO_NPC("Nyalah Brightfire"), name = "Nyalah Brightfire", title = "Cook",
  bible = "bibles/zephras.md", role = "trainer", tier = "quest",
  communities = { "zephras_isle" }, temper = { "cheerful", "warm" }, values = { "generous", "craft" },
  notices = { "craft", "race", "kin" },

  impression = {
    first = "She treats every dish as a small defiance of hard times.",
    third = "{name} met Nyalah Brightfire, Valanaar's cheerful cook, who keeps old kaldorei recipes alive with island ingredients.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "The winds have blown you back to me! Come in, come in, I've a new crab recipe and I'm dying to share it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ah, it's you. If you're here to cook, wash your hands, and if you're not, I'm rather busy." },
    { id = "g_default", text = "The winds have blown you my way! Are you hungry, or here to learn?" },
    { id = "g_cook", when = { profession = { "Cooking" } }, text = "A fellow cook! I can smell the smoke on you, and I mean that as praise." },
  },

  notice = {
    { id = "n_cook", cat = "craft", when = { profession = { "Cooking" } },
      text = "You cook! Then you'll understand that cooking on Zephras means making do, and making do is where all the best recipes come from." },
    { id = "n_nelf", cat = "race", when = { race = "NightElf" },
      text = "Kaldorei! Oh, I've so many questions; half my recipes are your people's, made with things I've only read about. Have you ever actually tasted a moonberry?" },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Oh my, you must have a fine appetite. Please don't take that wrongly; I've been waiting my whole life to cook for someone with a proper appetite." },
    { id = "n_leaving", cat = "kin", when = { race = "Skyborne", minLevel = 10 },
      text = "You'll be leaving on the skycutters soon, I can see it on you. Take a recipe or two with you, so you'll have something that tastes like home." },
  },

  start = "hello",
  nodes = {
    w8_dish = {
      lines = { { id = "w8_dish_a", text = "Stormapple tart with a crust of crushed flutterfly honey, which my grandmother made on every coming-of-age in Valanaar. Since the Windfields had their trouble, I've only had enough apples for half the tarts, so I make them smaller and everyone pretends not to notice." } },
      choices = {
        { text = "Could I help gather apples?", next = "w8_dish2" },
        { text = "Smaller tarts still taste of home.", next = "w8_dish2" },
        { text = "I cook. What's the secret to the crust?", next = "w8_dish2_g", when = { profession = "Cooking" } },
        { text = "I had something else on my mind, Nyalah.", next = "BACK" },
      },
    },
    w8_dish2 = {
      lines = {
        { id = "w8_dish2_a", text = "If you're passing Windfield Orchard, Aamelia would be glad of the hands, and I'd be glad of the apples, so that's two of us in your debt. Small tarts or large, the young ones eat them on the day they come of age, and that's what matters." },
      },
      choices = {
        { text = "I'll remember the salt.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w8_dish2_g = {
      lines = {
        { id = "w8_dish2_cook", when = { profession = "Cooking" }, text = "Cold butter, cold hands, and a pinch of salt in the honey, which my grandmother swore by and nobody believes until they taste it. Try it below the clouds, with whatever apples they have there, and write and tell me if it works." },
      },
      choices = {
        { text = "I'll remember the salt.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_dd_news", when = { questDone = TODO_QUEST("Deliver the News") },
          text = "Aamelia Windfield is safe at the orchard, I hear, and it was you who carried word to Alvarion. I'd been worried sick for her, and then, I'm ashamed to say, for the stormapples." },
        { id = "h_default", key = true, text = "I'm Nyalah, and I teach cooking here in Valanaar. It may look hard to cook well on a dwindling island, and I suppose it is, but I enjoy every dish all the same, and I'll gladly teach you if you've the inclination." },
        { id = "h_crabs", tags = { "news" }, when = { questActive = TODO_QUEST("Crab Season") },
          text = "The crabs are thick on the shore this time of year, so bring me as many as you can manage. Everyone on Zephras eats crab, but you should have seen the faces on Anvilas when a crate of it arrived." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf! I'm told your people take their ale and their roasts very seriously, and I'd love to hear how you keep a fire going in a mountain." },
      },
      again = {
        { id = "h_again", text = "The pot's simmering, so there's time for more." },
        { id = "h_again2", text = "I can stir and talk at once; it's most of the job." },
      },
      choices = {
        { text = "Your recipes must be very old.", next = "recipes" },
        { text = "Do you cook anything from the shore?", next = "crab" },
        { text = "What grows on Zephras?", next = "produce" },
        { text = "I could tell you about moonberries.", next = "xnelf", when = { race = "NightElf" } },
        { text = "I'll be leaving the isle soon.", next = "xleave", when = { race = "Skyborne" } },
        { text = "I wove cloaks on your street, Nyalah. Do you remember me?", next = "xorig_cloth", when = { origin = "skyborne_valanaar_clothcrafter" } },
        { text = "What's the dish everyone asks you for?", next = "w8_dish" },
        { text = "Winds be with you, Nyalah.", next = "END" },
      },
    },
    xorig_cloth = {
      lines = {
        { id = "xcl_default", text = "Remember you? I still wear the apron you made me, the blue one with hippogryph feathers along the hem, though I've scorched a corner of it on the oven twice. You took windstones from everyone else, but from me you took a pot of stew every week for a season. Do you still trade like that?" },
      },
      choices = {
        { text = "Stew's worth more than stones these days.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "Only with friends, Nyalah.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    recipes = {
      lines = {
        { id = "re_default", text = "The recipes of our ancestors, mostly, from when we were kaldorei in Kalimdor. Many of the old ingredients don't exist up here, so I've had great fun inventing new versions with whatever the island gives us." },
      },
      choices = {
        { text = "What's missing from the old recipes?", next = "missing" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    missing = {
      lines = {
        { id = "mi_default", text = "Oh, all sorts; herbs and fruits our grandparents' grandparents only described, and nobody living has tasted. I swap in gustberries and stormapples and island herbs, and I like to think the old cooks would forgive me." },
      },
      choices = {
        { text = "Do you think they'd taste the same?", next = "missing2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    missing2 = {
      big = true,
      lines = {
        { id = "m2_default", text = "Not quite, and I've made my peace with it. A recipe that never changes is one nobody's cooking anymore, and I want ours to taste of Zephras, not of a place none of us remember." },
      },
      choices = {
        { text = "Exactly. Let the old ways grow into new ones.", next = "BACK", reply = "That's it exactly, and you'd make a fine cook with that attitude. Have a bite of this.", fx = { affinity = 2, align = { order = -1 } } },
        { text = "The old recipes should be kept exactly as they were.", next = "BACK", reply = "You'd be eating the same supper as a ghost, friend. I'll keep mine fresh, thank you.", fx = { affinity = -1, align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    crab = {
      lines = {
        { id = "cr_default", text = "On Zephras crab is common fare, but on Anvilas and Siroccas it was a treat, and we used to send it out to them by the crate. There are towns out there, Shen'dramar and New Eldre'naar, that I haven't been able to reach in years." },
      },
      choices = {
        { text = "You can't reach them? Not at all?", next = "crab_cut" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    crab_cut = {
      lines = {
        { id = "cc_default", text = "The skystreams the boats used to follow became impassable, and nobody's sailed them since. I keep thinking of the cooks out there, wondering what they're making do with now." },
      },
      choices = {
        { text = "Do you think they're still out there?", next = "crab_hope" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    crab_hope = {
      big = true,
      lines = {
        { id = "ch_default", text = "I have to, or I'd stop sending recipes into the wind for them. Everyone says we're all that's left, and I say that's a very sad thing to believe on an empty stomach." },
      },
      choices = {
        { text = "Keep hoping. Someone will reach them one day.", next = "BACK", reply = "I will, every season, and I'll keep a crab on the fire for them. Thank you.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "It's kinder to accept they're gone.", next = "BACK", reply = "Kinder, perhaps, but not tastier. I'll keep cooking for them anyway.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    produce = {
      lines = {
        { id = "pr_default", text = "Stormapples from the Windfield Orchard in the lowlands, berries of all kinds, crab from the shore, and the ursera give us tallow for frying eggs, which you must try before you leave. We've less than we used to, but the isle still feeds us well." },
      },
      choices = {
        { text = "Who keeps the orchard?", next = "orchard" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    orchard = {
      lines = {
        { id = "or_default", text = "Alvarion and Aamelia Windfield. Bandits have given them a dreadful time lately, I hear, and an old wind construct that's wandered their fields for decades stepped in to help, if you can believe it." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xnelf = {
      lines = {
        { id = "xn_default", text = "Would you? Please! I've had to guess at almost everything, and I'd love to know if I've guessed right. Is it sweet or sharp, and does it stain your fingers?" },
      },
      choices = {
        { text = "Sweet, with a little sharpness. It stains everything.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xleave = {
      lines = {
        { id = "xl_default", text = "Then learn a few dishes before you go. Wherever the winds carry you, I hope these recipes bring you a taste of home, and if you find anything wonderful down there, bring me back a handful of it." },
      },
      choices = {
        { text = "I'll bring you something back.", next = "BACK", fx = { affinity = 2 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Food, mostly, and who eats what, since a family's table says more about it than its crest does. A good table is an art like clothcraft, and on Zephras we take our arts seriously." } },
    advice = { { id = "tp_ad", text = "Eat something before you go out there. The last fellow who went to Shadowgale hungry fainted at his first vuldren and was carried home over a Peacekeeper's shoulder, complaining all the way." } },
    windstones = { { id = "tp_stones", text = "They keep my stove hot when the wood runs short. I treat them like gold, because they nearly are." } },
    highborne = { { id = "tp_highborne", text = "The Highborne ate off silver and never cooked a meal in their lives, and I'd wager their food was dreadful. Mine's better, and I made it from crab and stubbornness." } },
    the_elements = { { id = "tp_the_elements", text = "The winds used to dry the herbs and fish for us, and now I hang them by the fire and hope. Hard times make clever cooks." } },
    elune = { { id = "tp_elune", text = "My grandmother had a kaldorei recipe for moon cakes, baked for Elune's feast. I still make them, with whatever we have, and they still taste of her." } },
    _none = { { id = "tp_none", text = "If it isn't food, I'm the wrong person to ask, but come back hungry." } },
  },
}
