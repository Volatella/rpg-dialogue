-- Nijel's Point: Corporal Melkins (Centaur Bounty), Talendria (Vyletongue Corruption), and Baritanas
-- Skyriver (hippogryph master). Alliance. Voice: bibles/nijels_point_watch.md
local P = RPGDialogueAPI:Pack("rpgd.desolace")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Corporal Melkins: human corporal of the Nijel's Point garrison, collecting centaur ears.
P:NPC {
  key = "melkins", id = TODO_NPC("Corporal Melkins"), name = "Corporal Melkins",
  bible = "bibles/nijels_point_watch.md", role = "soldier", tier = "quest",
  communities = { "nijels_point" }, temper = { "earnest", "tired" }, values = { "dutiful", "loyal" },
  notices = { "race", "class", "soldier" },
  impression = {
    first = "He believes in the mission and hates the job.",
    third = "{name} met Corporal Melkins, who pays the Alliance's centaur bounty at Nijel's Point.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Good to see you again, {class}! The garrison's ledger looks a good deal healthier whenever you're about." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. State your business, if you please, because the Captain wants these numbers by dusk." },
    { id = "g_default", text = "I'm Corporal Melkins of the Nijel's Point garrison. If you're here about the bounty, I've the ledger right here." },
    { id = "g_active", when = { questActive = TODO_QUEST("Centaur Bounty") }, text = "I need fifteen ears, {class}, from any clan. I'm not fussy, only thorough." },
    { id = "g_done", when = { questDone = TODO_QUEST("Centaur Bounty") }, text = "Your name's in the ledger with a good number beside it. Captain Pentigast reads it every week, you know." },
    { id = "g_away", when = { away = 14 }, text = "You've been gone {away}. Three of the lads on the wall rotated home in that time, and I'm still here, of course." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You look harder than when you first came up the pass. Desolace does that to everyone, me included." },
  },

  notice = {
    { id = "n_human", cat = "race", when = { race = "Human" },
      text = "Another Stormwind face! Where are you from? I'm Elwynn born, near Goldshire, and I haven't seen a green field in two years." },
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "You're a priest, aren't you? Would you say a word over the lads' graves behind the barracks before you go? Brother Anton of the Scarlet Crusade offers, but he says the wrong sort of words." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf! Kreldig Ungor, our salvager, will want to know you're here, and he'll talk your ear off about salvage, so consider yourself warned." },
    { id = "n_kills", cat = "soldier", when = { killed = { name = "Kolkar", min = 30 } },
      text = "The patrols say the Kolkar camps are thinner, and your name keeps coming up. That's the kind of report I like writing." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_dd_deaths", when = { deaths = { min = 10 } },
          text = "According to my ledger, you've been carried back to the spirit healer more often than any of my men. I don't keep a column for that, mind you, but if I did, you'd be at the top of it." },
        { id = "h_default", key = true,
          text = "I'm Corporal Melkins, of the Stormwind Army's garrison here at Nijel's Point. I keep the watch rota, the stores ledger and the bounty book, which makes me the most important man in the outpost, according to me." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Centaur Bounty") },
          text = "Many clans make up the centaur race, each with its own leader and its own plans, but they all share one thing, and that's cruelty. If we're ever to have peace out here, they must be driven off, so hunt them as you cross Desolace and bring me their ears, as many as you can carry." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Centaur Bounty") },
          text = "Fifteen ears, from any clan, and I'll mark them down in the book. Do it in the Alliance's service, and every ear brings this war one step closer to its end." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Centaur Bounty"), days = 3 } },
          text = "That's fifteen, all counted and all in the book, and the Captain will be pleased. I'll be honest, I wash my hands three times after every count, but the numbers look good." },
        { id = "h_priest", when = { class = "PRIEST", faction = "Alliance" },
          text = "A priest of the Light at Nijel's Point, and not a Scarlet one, I hope. We've had enough preaching from Brother Anton, and too little praying from anyone else." },
      },
      again = {
        { id = "h_again", text = "The ledger can wait a minute." },
        { id = "h_again2", text = "I've a watch to post, but not for an hour." },
      },
      choices = {
        { text = "Ears? Of all things, ears?", next = "ears" },
        { text = "How bad are the centaur here?", next = "centaur" },
        { text = "What's it like serving at Nijel's Point?", next = "post" },
        { text = "What do you think of Captain Pentigast?", next = "captain" },
        { text = "Where's home for you, Corporal?", next = "home" },
        { text = "What needs doing?", next = "BUSINESS" },
        { text = "You've sheep waiting somewhere, Corporal. I can tell.", next = "sheep", when = { race = "Human" } },
        { text = "A paladin's oath covers work like this.", next = "oath", when = { class = "PALADIN" } },
        { text = "Carry on, Corporal.", next = "END" },
      },
    },

    ears = {
      lines = {
        { id = "ea_default", text = "Proof, for the Captain's purse. Nothing else looks like a centaur's ear. I tried accepting tails once, and a dwarf brought me a bag of kodo tails, and I paid for every one." },
      },
      choices = {
        { text = "Doesn't the work bother you?", next = "ears_bother" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ears_bother = {
      big = true,
      lines = {
        { id = "eb_default", text = "Every day, if I'm honest, but the centaur took two of our patrols last winter and left them in the pass for us to find. I tell myself it's a ledger, not a trophy shelf, and some days I even believe it." },
      },
      choices = {
        { text = "They earned it. Count every ear proudly.", next = "BACK", reply = "Proudly might be a stretch, but I'll count them, and I'll remember why the count started.", fx = { align = { light = -1 } } },
        { text = "It should bother you. That keeps you decent.", next = "BACK", reply = "My mother would say the same, and she's probably right, so I'll keep letting it bother me a little.", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    centaur = {
      lines = {
        { id = "ce_default", text = "The Kolkar raid the roads to the north, the Magram and Gelkis fight each other in the south, and every clan hates us because we're here. The Captain thinks we can play them against each other, and I think he's cleverer than I am, so I count the ears and hope." },
      },
      choices = {
        { text = "Can the clans really be played?", next = "centaur_play" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    centaur_play = {
      big = true,
      lines = {
        { id = "cp_default", text = "The Captain's sure of it, and he's been right before. I'd rather we just held the Point and let them be, but that's a corporal's opinion, and it's worth exactly a corporal's pay." },
      },
      choices = {
        { text = "Holding the Point is enough. Leave the clans alone.", next = "BACK", reply = "That's my thinking too, but it'll stay between you and me and the corporal's pay.", fx = { align = { order = -1 } } },
        { text = "The Captain's plan is sound. Follow it.", next = "BACK", reply = "Sound enough, I suppose, and I'll follow it, because that's what corporals do, even when they've got doubts.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    post = {
      lines = {
        { id = "po_default", text = "Cold at night, hot at noon, and the water tastes of iron. We've a handful of soldiers, a dwarf salvage outfit, a keeper from the Cenarion Circle and a Scarlet priest, and none of them agree on anything except that the food is bad." },
      },
      choices = {
        { text = "What do you make of Brother Anton?", next = "post_anton" },
        { text = "Who lies behind the barracks?", next = "graves" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    post_anton = {
      lines = {
        { id = "pa_default", text = "He's kind enough to me, and he prays harder than anyone I've met, but he keeps asking the lads which of them have doubts. I don't like a man who counts doubts the way I count ears." },
      },
      choices = {
        { text = "I'll keep an eye on him.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    graves = {
      lines = {
        { id = "gr_default", text = "Eleven of ours, mostly from the two patrols the centaur caught in the pass last winter. I carved the markers myself, because nobody else could spell all the names, and I go out there on the first of each month to clear the dust off them." },
        { id = "gr_priest", when = { class = "PRIEST" }, text = "Eleven of ours, and nobody's said a proper prayer over them since the chaplain went home. I carved the markers myself; if you'd say the words, {class}, I'd stand with you while you did." },
      },
      choices = {
        { text = "Why does it fall to you?", next = "graves_why" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    graves_why = {
      big = true,
      lines = {
        { id = "gw_default", text = "Their names were in my ledger, and it felt wrong to just strike them out. The Captain says a soldier shouldn't dwell on the dead, and he's probably right, but somebody ought to." },
      },
      choices = {
        { text = "The dead deserve remembering. Keep going.", next = "BACK", reply = "Thank you, I'll keep at it, and maybe one day somebody will do the same for me.", fx = { align = { order = -1 } } },
        { text = "The Captain's right. Duty is for the living.", next = "BACK", reply = "He probably is, and I'll keep the ledger for the living, but I'll keep a page at the back for the dead.", fx = { align = { order = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    captain = {
      lines = {
        { id = "ca_default", text = "He's the best officer I've served under, and the hardest, and he never asks anyone to do what he wouldn't. He writes to Stormwind every week for more men, and every week they send him a letter saying no." },
      },
      choices = {
        { text = "Has Stormwind forgotten you out here?", next = "captain_why" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    captain_why = {
      lines = {
        { id = "cw_default", text = "Ever looked at a map of Kalimdor from a Stormwind window? Desolace is a long way off, and the city has the Defias in Westfall, the orcs in Redridge and the king gone. We're a line in a ledger too, I suppose, and not a large one." },
      },
      choices = {
        { text = "Then we'll hold it ourselves.", next = "BACK", fx = { affinity = 1, standing = { nijels_point = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    home = {
      lines = {
        { id = "ho_default", text = "Elwynn, near Goldshire, and I miss it every day. My mother keeps sheep there, and she writes to tell me which ones have died, as if I'd remember them, and I do, mind you, every one." },
        { id = "ho_human", when = { race = "Human" }, text = "Elwynn, near Goldshire, and you'll understand missing it better than the elves do. My mother keeps sheep there, and her letters are all about which ones have died, and I read every one twice." },
      },
      choices = {
        { text = "You'll see Elwynn again.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Farewell, Corporal.", next = "END" },
      },
    },
    sheep = {
      lines = {
        { id = "sheep_d", text = "Is it that plain? You've an Elwynn eye, then, or a Westfall one. Yes, there's a flock, and a brother minding it badly, and I think about the lambing every spring while I'm counting ears." },
      },
      choices = {
        { text = "You'll see another lambing, Corporal.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    oath = {
      lines = {
        { id = "oath_d", text = "Does it? I'm glad to hear it, because I've wondered. Brother Anton says the Light asks us to defend the living and doesn't ask us to enjoy the tally, and that's the nearest thing to comfort I've had out here." },
      },
      choices = {
        { text = "Anton has the right of it.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I was an Elwynn farm boy, then a Stormwind recruit, and now I'm a Desolace corporal, which makes two promotions, both of them farther from home." } },
    advice = { { id = "tp_ad", text = "Keep to the road through the pass, and if you hear hooves, get off it." } },
    _none = { { id = "tp_none", text = "Not in my ledger, I'm afraid. Try the Captain, or Kreldig, who knows everything that can be sold." } },
  },
}

-- Talendria: night elf at Nijel's Point who sends adventurers into Maraudon to heal Vyletongue's vines.
P:NPC {
  key = "talendria", id = TODO_NPC("Talendria"), name = "Talendria",
  bible = "bibles/nijels_point_watch.md", role = "questgiver", tier = "quest",
  communities = { "nijels_point" }, temper = { "intense", "sorrowful" }, values = { "nature", "devout" },
  notices = { "race", "class" },
  impression = {
    first = "She wants Maraudon healed, not just cleared, and minds the difference.",
    third = "{name} met Talendria, the night elf at Nijel's Point who wants Maraudon's poisoned vines healed.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back to Nijel's Point, and the vines of Maraudon have one more friend for it. Sit with me a while, {class}." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Again you interrupt me. I have prayed over those vines longer than you have been alive, so say what you need and let me return to it." },
    { id = "g_default", text = "Ishnu-alah, {class}. You've the look of someone who might go where I cannot." },
    { id = "g_active", when = { questActive = TODO_QUEST("Vyletongue Corruption") }, text = "Fill the vial at the orange pool, then pour it on the vines. Be ready for what Vyletongue sends out of them." },
    { id = "g_done", when = { questDone = TODO_QUEST("Vyletongue Corruption") }, text = "Eight vines are healed. It is a small thing against all he has poisoned, but every healing is a word against him." },
    { id = "g_cleared", when = { cleared = "Maraudon" }, text = "You walked to the bottom of Maraudon and returned. I can feel it on you, like the air after a storm." },
  },

  notice = {
    { id = "n_nelf", cat = "race", when = { race = "NightElf" },
      text = "One of our people. Then you'll understand what a satyr is, and what he once was, and why it shames us that he lives." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "Child of the Circle, the vines in Maraudon will speak to you if you let them, though you won't like what they say." },
    { id = "n_lock", cat = "class", when = { class = "WARLOCK" },
      text = "You carry the stink of the Legion, the same stink that made the satyrs. Do not bring it near the vines." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_dd_seed", when = { questDone = TODO_QUEST("Corruption of Earth and Seed") },
          text = "Keeper Marandis says you helped him against the corruption in the land here. I'm grateful, because what Vyletongue does below the earth, the land shows above it, and every bit of it healed is a step toward healing Maraudon." },
        { id = "h_default", key = true,
          text = "I am Talendria. A satyr called Vyletongue has corrupted the caverns of Maraudon and stunted the growth of every plant inside, and I mean to see them healed, even if I must do it by another's hand." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Vyletongue Corruption") },
          text = "Take this vial. Fill it at the corrupted orange pool inside the caverns, and the coating within will counter the toxins and turn it into a healing draught; then find the Vylestem vines and pour it on them, but know that Vyletongue still controls them, and he may turn them against you." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Vyletongue Corruption") },
          text = "The vines will purge the corruption when you pour the draught on them, and it will come out as a living thing, a scion of rot. Destroy it, and the plant is free; eight of them, and I will know the caverns can still be saved." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Vyletongue Corruption"), days = 3 } },
          text = "Eight vines are healed and their scions destroyed. Elune be thanked, and you as well, {name}; Maraudon is not lost yet." },
        { id = "h_young", when = { maxLevel = 38 },
          text = "You are not ready for Maraudon. Its corruption would eat you before you found the pool, so grow stronger, and then come back to me." },
      },
      again = {
        { id = "h_again", text = "Plainly, please; I have no patience for riddles today." },
        { id = "h_again2", text = "Talking beats waiting, so go ahead." },
      },
      choices = {
        { text = "What is a satyr?", next = "satyr" },
        { text = "Is Maraudon sacred to your people?", next = "why" },
        { text = "How does the vial heal the vines?", next = "vial" },
        { text = "Do you work with Keeper Marandis?", next = "marandis" },
        { text = "Why can't you go yourself?", next = "self" },
        { text = "What would you have me do?", next = "BUSINESS" },
        { text = "A druid might do more inside than carry a vial.", next = "druid", when = { class = "DRUID" } },
        { text = "Talendria, are you old enough to remember the War of the Ancients?", next = "old", when = { race = "NightElf" } },
        { text = "Elune keep you, Talendria.", next = "END" },
      },
    },

    satyr = {
      lines = {
        { id = "sa_default", text = "Once they were kaldorei, Highborne who bargained with the Legion for power in the old days and were twisted into horned, cloven things. They have hated everything green and living ever since, perhaps because it reminds them of what they were." },
      },
      choices = {
        { text = "Could a satyr be saved?", next = "satyr_saved" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    satyr_saved = {
      big = true,
      lines = {
        { id = "ss_default", text = "Some of the priestesses say Elune's mercy reaches even them, and I have never seen it reach one. Vyletongue has had ten thousand years to repent, and he has spent them poisoning caves." },
      },
      choices = {
        { text = "Then show him no mercy. Destroy him.", next = "BACK", reply = "That is my wish too, and I would see it done, though the priestesses would frown at me for saying so.", fx = { align = { light = -1 } } },
        { text = "Elune's mercy shouldn't have limits.", next = "BACK", reply = "Perhaps it shouldn't, and perhaps I am too bitter to understand, but I have seen what he did to the caves.", fx = { align = { light = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    why = {
      lines = {
        { id = "wh_default", text = "Zaetar, son of Cenarius, lies in Maraudon, and his spirit wanders there still. A satyr's poison in his resting place is an insult to everything my people hold holy." },
      },
      choices = {
        { text = "Zaetar? Who was he?", next = "why_zaetar" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    why_zaetar = {
      lines = {
        { id = "wz_default", text = "A son of the forest lord Cenarius, who loved Theradras, a princess of the earth, and their children were the first centaur. Those children killed him, and his lover hid his body in the caves, and the centaur have been savage ever since." },
      },
      choices = {
        { text = "The centaur killed their own father?", next = "why_father" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    why_father = {
      big = true,
      lines = {
        { id = "wf_default", text = "They did, and the keepers have never forgiven it, though Keeper Marandis says the children were born mad and were not to blame. I think a mad child is still a child, and a murderer is still a murderer, and I cannot decide which matters more." },
      },
      choices = {
        { text = "They were born wrong. They're not to blame.", next = "BACK", reply = "Marandis would agree with you, and perhaps you are both kinder than I am, but I have seen the bodies.", fx = { align = { honor = 1 } } },
        { text = "Murder is murder. Their blood answers for it.", next = "BACK", reply = "That is my view, though it grieves me to hold it, because they are the children of a keeper.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    vial = {
      lines = {
        { id = "vi_default", text = "The coating inside the vial was made by the Circle's druids from moonwell water and crushed leaves of a plant that grows only in Moonglade. It turns the poison back upon itself, so what was killing the vines becomes what heals them." },
      },
      choices = {
        { text = "And the scions that come out?", next = "vial_scion" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    vial_scion = {
      lines = {
        { id = "vs_default", text = "The corruption made flesh, pushed out of the plant like a splinter from a wound, and still Vyletongue's to command. It will fight you, because it has nowhere else to go, and you must not let it crawl back into the roots." },
      },
      choices = {
        { text = "I'll make sure it doesn't.", next = "BACK", fx = { trait = { brave = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    marandis = {
      lines = {
        { id = "ma_default", text = "The Keeper has his own purpose in Maraudon, which is greater than mine, and he doesn't explain it to me. I heal what I can reach, and he hunts what lies deeper, and we nod to each other at the moonwell." },
      },
      choices = {
        { text = "What does he hunt down there?", next = "marandis_hunt" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    marandis_hunt = {
      lines = {
        { id = "mh_default", text = "Theradras herself, and Zaetar's body, which the Circle wants returned to the forest. The Keeper says it plainly, as if killing a princess of the earth were an errand, and I've never known whether to admire that or fear it." },
      },
      choices = {
        { text = "I'd fear it, a little.", next = "BACK", fx = { trait = { cautious = 1 }, learn = { "cenarion_circle" } } },
        { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "cenarion_circle" } } },
      },
    },
    self_dream = {
      lines = {
        { id = "sd_default", text = "I dream of purple light with something laughing behind it, and of vines that tighten when I try to step back. I wake with my hands clenched, and I go to the moonwell and wash them, and it helps a little." },
      },
      choices = {
        { text = "I'll carry the vial for both of us.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    self = {
      lines = {
        { id = "se_default", text = "I went in, once, when I first came to Desolace, and I came out sick for a month, and I still dream of the purple caves. The priestesses say I was lucky, and I don't feel lucky, but I don't feel brave enough to go back, either." },
      },
      choices = {
        { text = "There's no shame in that.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "What do you dream of?", next = "self_dream" },
        { text = "Farewell, Talendria.", next = "END" },
      },
    },
    druid = {
      lines = {
        { id = "druid_d", text = "You might. The vines answer to those who know the Dream, and where the vial heals a plant, your own hands may tell you why it sickened. Bring that knowledge back to Marandis as well as the proof I have asked for." },
      },
      choices = {
        { text = "I'll bring both.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    old = {
      lines = {
        { id = "old_d", text = "I remember what satyrs were before they were satyrs, which is worse. They had names, and some of them had my regard, and that is why I will not hear Vyletongue spoken of as a mere beast." },
      },
      choices = {
        { text = "Then he chose it, and he'll answer for it.", next = "BACK", fx = { trait = { stern = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I came to Desolace with Keeper Marandis and his people. I stayed because Maraudon would not let me forget it." } },
    advice = { { id = "tp_ad", text = "In Maraudon, trust the glow of the crystals to guide you, but never touch them." } },
    cenarion_circle = { { id = "tp_cc", text = "The Circle sends its keepers where the land is sick. Desolace is very sick." } },
    _none = { { id = "tp_none", text = "I don't know that, and I don't care to guess." } },
  },
}

-- Baritanas Skyriver: night elf hippogryph master at Nijel's Point.
P:NPC {
  key = "baritanas", id = TODO_NPC("Baritanas Skyriver"), name = "Baritanas Skyriver", title = "Hippogryph Master",
  bible = "bibles/nijels_point_watch.md", role = "flightmaster", tier = "service",
  communities = { "nijels_point" }, temper = { "cheerful", "proud" }, values = { "duty", "nature" },
  notices = { "race", "weary", "class" },
  impression = {
    first = "He likes Desolace because he only ever sees it from above.",
    third = "{name} met Baritanas Skyriver, the cheerful hippogryph master at Nijel's Point.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Off you go, friend! The hippogryphs are always glad to carry you, and so am I." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Off you go, or in you come. Either way, pay first." },
    { id = "g_default", text = "Off you go, or in you come? Either way, the hippogryphs are ready." },
    { id = "g_back", when = { metBefore = true }, text = "Back on the Point! The birds remember you, and they've decided you're acceptable." },
  },

  notice = {
    { id = "n_nelf", cat = "race", when = { race = "NightElf" },
      text = "Ishnu-alah! The hippogryphs always sit a little straighter for one of our own, or perhaps I imagine it." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome. You're light enough that the birds hardly notice you, which they prefer, though they do keep trying to groom your hair." },
    { id = "n_skyborne", cat = "race", when = { race = "Skyborne" },
      text = "One of the sky folk! I've heard you can ride the winds yourselves, and I must admit I'm a little jealous." },
    { id = "n_weary", cat = "weary", when = { durability = { max = 0.3 } },
      text = "You're battered. Rest at Innkeeper Lyshaerya's before you fly; the winds over the mountains are no place to faint." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I'm Baritanas Skyriver, keeper of the hippogryphs at Nijel's Point. From here my birds fly north to Stonetalon Peak and south to Feathermoon in Feralas, and from above, even Desolace looks almost beautiful." },
      },
      again = {
        { id = "h_again", text = "The birds are preening, so I've a moment." },
        { id = "h_again2", text = "A hippogryph master has long hours between flights." },
      },
      choices = {
        { text = "Flying keeps the Alliance posts connected.", next = "BACK", reply = "That it does. Without the birds, Nijel's Point would be very lonely.", fx = { align = { order = 1 } } },
        { text = "Flying's a luxury. Walking builds character.", next = "BACK", reply = "Then walk, and build your character, and leave my birds in peace.", fx = { align = { order = -1 } } },
        { text = "Desolace looks beautiful from above?", next = "above" },
        { text = "Skyriver. Is that a real name?", next = "name" },
        { text = "Is it dangerous to fly here?", next = "danger" },
        { text = "I need a flight.", next = "BUSINESS" },
        { text = "Who keeps Nijel's Point standing?", next = "npoint" },
        { text = "You must see the demon fires from the air.", next = "fires" },
        { text = "Do the birds remember the forests of Ashenvale?", next = "hippo_home", when = { race = "NightElf" } },
        { text = "How do you train a hippogryph to carry strangers?", next = "w7_train" },
        { text = "Farewell, Baritanas.", next = "END" },
      },
    },
    w7_train = {
      lines = {
        { id = "w7_train_l1", text = "Patiently, and with a lot of fish. A young bird has to learn that a stranger on its back is a guest and not an attack, and that takes a season of short flights with me riding behind, whispering nonsense into its feathers." },
      },
      choices = {
        { text = "What sort of nonsense?", next = "w7_train2" },
        { text = "I'd rather a bird that didn't trust strangers.", next = "w7_train3" },
        { text = "I had something else on my mind, Baritanas.", next = "BACK" },
      },
    },
    w7_train2 = {
      lines = {
        { id = "w7_train2_l1", text = "Names of stars, mostly, and the roads below, and sometimes a song I learned as a boy in Auberdine. The words don't matter; what matters is that my voice is the same every time, so the bird knows the sky is the same every time too." },
        { id = "w7_train2_l2", when = { race = "NightElf" }, text = "Old star-names, the ones our grandmothers taught us under the boughs of Ashenvale. You know them, so if a bird ever balks under you, say Elune's names softly in its ear, and it will remember me." },
      },
      choices = {
        { text = "I'll remember that.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w7_train3 = {
      lines = {
        { id = "w7_train3_l1", text = "You'd walk to Feathermoon, friend, and it's a long, dry walk with centaur on it. A bird that trusts its rider gets you home; a bird that doesn't throws you off over Mannoroc." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    npoint = {
      lines = { { id = "npoint_d", text = "Corporal Melkins keeps the watch and pays the bounties on centaur, which keeps the Kolkar wary of our walls. We're a handful of soldiers and a few of my people at the end of a long road, and the birds are the only thing that makes us feel less alone." } },
      choices = {
        { text = "A small post for a large country.", next = "npoint_small" },
        { text = "Is this place really worth holding?", next = "npoint_why" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    npoint_small = {
      lines = { { id = "npoint_small_d", text = "Smaller every season, if I'm honest, though the soldiers would argue with me. The centaur ride past, the Horde holds the coast at Shadowprey, and every bird I send north to Stonetalon carries a letter asking for more hands than anyone has to spare." } },
      choices = {
        { text = "Then I'll lend mine while I'm here.", next = "BACK", reply = "Then Melkins will be glad of you, and so will I." },
        { text = "Let us talk of other things.", next = "BACK" },
      },
    },
    npoint_why = {
      lines = { { id = "npoint_why_d", text = "Picture this road with no Nijel's Point on it: nothing for the Alliance between Stonetalon and Feralas but grey dust and centaur. A traveller who reaches us knows there is a bed, a wall and a bird to carry them out, and that is worth holding." } },
      choices = {
        { text = "Fair enough. Something else.", next = "BACK" },
        { text = "A bed and a bird is all most of us want.", next = "BACK", reply = "You'd be surprised how many say so on their way in, and how few on their way out." },
      },
    },
    fires = {
      lines = { { id = "fires_d", text = "Clear as a beacon, and the birds hate it. Over Mannoroc Coven the air tastes of brimstone, and on clear nights the Burning Blade's fires glow green out at Thunder Axe Fortress, so I keep the flights well away from both." } },
      choices = {
        { text = "Has anyone tried to stop them?", next = "fires_stop" },
        { text = "I'd rather see Desolace from the ground.", next = "BACK", reply = "Braver than me, {class}, or you haven't been up there yet." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    fires_stop = {
      lines = { { id = "fires_stop_d", text = "Vahlarriel Demonslayer has, and a few of the braver soldiers with him, though none of them speaks much of what they found. If you mean to go yourself, come to me after, and I'll fly you somewhere green to wash the smell out." } },
      choices = {
        { text = "I'll hold you to that.", next = "BACK" },
        { text = "Another question, then.", next = "BACK" },
      },
    },
    hippo_home = {
      lines = { { id = "hippo_home_d", text = "They remember, though they were hatched far from there. A hippogryph flying south over Desolace calls for trees that aren't there, and I think that is the saddest sound I know." } },
      choices = {
        { text = "Then Feathermoon must comfort them.", next = "BACK", reply = "It does. They fly faster on the southern route, and I don't need to ask why." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    above = {
      lines = {
        { id = "ab_default", text = "Almost! The grey hills have a hundred colours in them at dawn, and the kodo graveyard shines like a lake of pearl, and you can't see the centaur from that high. Everyone on the ground thinks I'm mad, and they're not looking up." },
      },
      choices = {
        { text = "I'll look next time I fly.", next = "BACK", fx = { affinity = 1, trait = { curious = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    name = {
      lines = {
        { id = "na_default", text = "As real as yours, I hope! My mother named me for the river of stars the hippogryphs fly along on Elune's nights, or so she says, though my father says she simply liked the sound of it." },
      },
      choices = {
        { text = "It suits you either way.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "What do the others here think of you?", next = "name_others" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    name_others = {
      lines = {
        { id = "no_default", text = "The Captain thinks I'm too cheerful for a frontier post, and Kreldig thinks my birds should carry salvage, and Brother Anton thinks I'm a heathen. Lyshaerya likes me, though, and she's the one who feeds me, so I count myself well off." },
      },
      choices = {
        { text = "Sounds like you've chosen your friends well.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    danger = {
      lines = {
        { id = "da_default", text = "The harpies in Stonetalon come up at the birds sometimes, and the winds off the mountains can throw a young one into a spin. I only send the steady ones out with riders, and I lose sleep over each flight all the same." },
      },
      choices = {
        { text = "What do you do about the harpies?", next = "danger_harpy" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    danger_harpy = {
      big = true,
      lines = {
        { id = "dh_default", text = "We fly higher and wider and longer, and the birds hate it. The Sentinels say I should send the birds out with archers to clear the cliffs, and I say a hippogryph is a messenger, not a soldier." },
      },
      choices = {
        { text = "Send the archers. Clear the skies.", next = "BACK", reply = "Archers would clear them, perhaps, but my birds would never trust the sky again, and I'd rather they did.", fx = { align = { order = 1 } } },
        { text = "Keep the birds out of the fighting.", next = "BACK", reply = "Thank you, friend, that's exactly what I say, and the birds would agree if they could talk.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I flew messages along the Darkshore coast before the Point needed a keeper. Desolace was a promotion, they told me." } },
    advice = { { id = "tp_ad", text = "Hold on with your knees, not your hands. The bird will thank you." } },
    _none = { { id = "tp_none", text = "I couldn't say! Ask me about birds." } },
  },
}
