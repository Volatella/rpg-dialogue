-- Ashenvale, Alliance folk we had missed: Liladris Moonriver (Maestra's Post, waiting for Kerlonian),
-- Shael'dryn (the dryad of Raene's Cleansing), Illiyana (the dryad at the Shrine of Aessina), Talen
-- (Blackfathom Camp, the Ring of Zoram) and Maluressian (Astranaar's stable master). Classic only.
-- Voice: bibles/ashenvale_folk.md
local P = RPGDialogueAPI:Pack("rpgd.ashenvale")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Liladris Moonriver
---------------------------------------------------------------------------
P:NPC {
  key = "liladris", id = TODO_NPC("Liladris Moonriver"), name = "Liladris Moonriver",
  bible = "bibles/ashenvale_folk.md", role = "questgiver", tier = "quest",
  communities = { "maestras_post" }, temper = { "dry", "warm" }, values = { "loyal", "patient" },
  notices = { "class", "weary" },

  impression = {
    first = "She is as fond of her overdue druid as she is exasperated.",
    third = "{name} met Liladris Moonriver at Maestra's Post, who waits for her beloved Kerlonian Evershade to wake up and come home.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back! Oh, I'm glad, even if you've no word of Kerlonian; sit with me a while and help me wait." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hello, traveller. No sign of him, I suppose, and no point asking, so say what you need and let me get back to waiting." },
    { id = "g_hello", when = { ["not"] = { questDone = TODO_QUEST("The Sleeper Has Awakened") } }, text = "You came up the north road? Did you see a druid asleep under a tree, by any chance?" },
    { id = "g_back", when = { ["not"] = { questDone = TODO_QUEST("The Sleeper Has Awakened") }, metBefore = true }, text = "Good morning, or evening; I've lost track. Any sign of him? No, of course not, why would there be." },
    { id = "g_done", when = { questDone = TODO_QUEST("The Sleeper Has Awakened") },
      text = "He's here, and awake, mostly, and it's your doing. Kerlonian hasn't stopped talking about you between naps." },
  },

  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "So you're another of the Cenarion sort. Tell me, do all of you come back from the Dream this sleepy, or is it only the one I chose?" },
    { id = "n_weary", cat = "weary", when = { resting = true },
      text = "You look tired. Please don't fall asleep here, I've had quite enough of that from one person." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("The Sleeper Has Awakened") } }, key = true,
          text = "I am Liladris Moonriver. My beloved, Kerlonian Evershade, woke from the Emerald Dream months ago and set out to meet me here, and I've been waiting at Maestra's Post ever since." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("The Sleeper Has Awakened") },
          text = "You've found him, then, and he's dozing somewhere between here and Darkshore. Keep the horn of awakening close, and blow it whenever he nods off, and please don't let the furbolgs eat him on the way." },
        { id = "h_done", when = { questDone = TODO_QUEST("The Sleeper Has Awakened") },
          text = "He's sleeping in the back room right now, so speak softly, though I don't suppose a stampede of kodo would wake him. Thank you for bringing him home, with all my heart." },
        { id = "h_druid", when = { ["not"] = { questDone = TODO_QUEST("The Sleeper Has Awakened") }, class = "DRUID" },
          text = "A druid, and awake! You've no idea how rare that seems to me just now. I'm waiting on one of your sort, who's been waking from the Dream for about three months and hasn't quite managed it." },
      },
      again = {
        { id = "h_again", text = "Waiting is all I have to do, so I may as well talk." },
        { id = "h_again2", text = "I'll keep half an eye on the road while we talk." },
      },
      choices = {
        { text = "How did you and Kerlonian meet?", next = "li_met" },
        { text = "Who is Kerlonian?", next = "kerlonian" },
        { text = "Does he always fall asleep like that?", next = "dream" },
        { text = "He told me he was going home to Auberdine.", next = "auberdine" },
        { text = "What's Maestra's Post like?", next = "post" },
        { text = "Was it worth the wait?", next = "after", when = { questDone = TODO_QUEST("The Sleeper Has Awakened") } },
        { text = "What will you two do now?", next = "w_now" },
        { text = "I'll keep an eye out for him.", next = "END", when = { ["not"] = { questDone = TODO_QUEST("The Sleeper Has Awakened") } } },
        { text = "Give Kerlonian my regards, when he wakes.", next = "END", when = { questDone = TODO_QUEST("The Sleeper Has Awakened") } },
      },
    },

    li_met = {
      lines = {
        { id = "lim_default", narr = "Her face softens, and she forgets for a moment to watch the road.", text = "In Auberdine, long before Teldrassil had leaves. He was a young druid who kept falling asleep in the middle of conversations, which should have warned me. He said I was the only person who ever waited for him to finish a sentence." },
      },
      choices = {
        { text = "And you've been waiting ever since.", next = "li_me_wait" },
        { text = "What made you fall for him?", next = "li_me_fall" },
        { text = "Love that waits is the truest kind.", next = "li_me_true", fx = { align = { order = 1 } } },
        { text = "You deserve someone who stays awake for you.", next = "li_me_awake", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    li_me_wait = {
      lines = {
        { id = "limw_default", text = "Ever since, yes. I tell myself it's romantic. Some days it is. Other days I want to throw his horn of awakening into the lake and see whether he notices." },
      },
      choices = {
        { text = "He'd sleep right through it.", next = "BACK", reply = "Of course he would. That's what makes it so maddening.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    li_me_fall = {
      lines = {
        { id = "limf_default", text = "When he's awake, truly awake, he sees the world as if it were new. He once spent an hour telling me about a single moth. I didn't know a moth could be so beautiful until he described it." },
      },
      choices = {
        { text = "That's lovely.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    li_me_true = {
      lines = {
        { id = "limt_default", narr = "She smiles, a little tearfully.", text = "Thank you. Everyone at the outpost tells me to give up on him. It's good to hear someone say that waiting isn't foolish." },
      },
      choices = {
        { text = "It isn't. Not for him.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    li_me_awake = {
      lines = {
        { id = "lima_default", text = "Perhaps I do. But I chose him, sleepy and all, and choices like that are not easily unmade. If he comes home, I'll be here. If he doesn't, well, ask me again then." },
      },
      choices = {
        { text = "Fair enough.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    kerlonian = {
      lines = { { id = "ke_default", text = "He's a druid of the Cenarion Circle, gentle and clever and absolutely hopeless at being on time. He went into the Dream with the others, long ago, and I waited, and now he's out and I'm still waiting, which I'm told is very romantic." } },
      choices = {
        { text = "It is romantic.", next = "romantic" },
        { text = "It sounds exhausting.", next = "exhausting" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    romantic = {
      lines = { { id = "ro_default", text = "You can wait for him next time, and I'll go to the inn at Astranaar. No, I don't mean that, or not entirely, because I'd wait another thousand years if he asked me to, though I'd complain about it." } },
      choices = {
        { text = "Love that waits is worth more than gold.", next = "BACK", reply = "Is it? I'll remind myself of that the next time he oversleeps by a century. You're kind to say it.", fx = { align = { order = 1 } } },
        { text = "Life is short. Go and drag him here yourself.", next = "BACK", reply = "Ha! If I could drag a druid out of the Dream, I'd have done it long ago. But I like the way you think.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    exhausting = {
      lines = { { id = "ex_default", text = "Thank you, someone finally said it! Everyone else sighs and tells me how lucky I am to love a druid, and they're not the ones sitting on a wall for a season." } },
      choices = { { text = "I had something else on my mind, then.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } } },
    },

    dream = {
      lines = { { id = "dr_default", text = "Those who sleep long in the Emerald Dream find it hard to leave, and something in it pulls at them for a long while afterward. The Circle sent word that it would pass, which is what the Circle says about everything." } },
      choices = {
        { text = "Can anything wake him?", next = "horn" },
        { text = "Is the Dream dangerous?", next = "dream_danger" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    horn = {
      lines = { { id = "ho_default", text = "There's a horn of awakening, which the Circle uses for exactly this sort of trouble. Blow it near him and he'll wake, for a while, and you'll have to blow it again before the next bend in the road." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    dream_danger = {
      lines = { { id = "dd_default", text = "He says it's beautiful and he won't say more, and when I ask, he goes quiet in a way I don't like. I think he saw something there that frightened him, and I think he's sleeping to look at it again." } },
      choices = {
        { text = "Trust him. He'll tell you when he's ready.", next = "BACK", reply = "I will, I suppose, because I've always trusted him. It's just hard to wait when he looks like that.", fx = { align = { honor = 1 } } },
        { text = "Make him tell you. You've earned it.", next = "BACK", reply = "I've earned it, haven't I? Perhaps you're right, and I'll ask him again, gently.", fx = { align = { honor = -1 } } },
      },
    },

    auberdine = {
      lines = { { id = "au_default", text = "Of course he did, because that's where we lived when he went to sleep, and he's forgotten I wrote to him that I'd moved. The Sentinels sent me down to the Post with the supplies, and I left word in Auberdine, and he left the letter unread in his pack, I expect." } },
      choices = {
        { text = "Should I tell him?", next = "au_tell" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    au_tell = {
      lines = { { id = "at_default", text = "Bring him here and he'll find out. I'd like to see his face when he understands he's walked twice as far as he needed to." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    post = {
      lines = { { id = "po_default", text = "It's a watch post on the edge of the forest, with Delgren the Purifier and his paladins, a few Sentinels, and more orc scouts in the trees than anyone likes to count. It's not a home, but the moon comes up beautifully over the hills, and I watch it every night." } },
      choices = {
        { text = "What do you make of Delgren?", next = "delgren" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    delgren = {
      lines = { { id = "de_default", text = "He's earnest, young and very human, and he prays out loud, which none of us are used to. But he stands his watch without complaining, and he never once told me how lucky I am to love a druid." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    after = {
      lines = { { id = "af_default", text = "He woke up properly this morning and looked at me as if no time had passed, and asked if I'd waited long. I told him no, which is the first lie I've ever told him, and I think he knew." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { trait = { kind = 1 } } } },
    },
    w_now = {
      lines = {
        { id = "w_now_default", text = "Go home to Auberdine, eventually, by the slowest road there is, so that I can keep him awake the whole way. I've bought a bell from that goblin who sells gingerbread to the Sentinels, and I mean to ring it every time his eyes start to close." },
      },
      choices = {
        { text = "He'll love that.", next = "w_now2" },
        { text = "A bell seems cruel.", next = "w_now2" },
      },
    },
    w_now2 = {
      lines = {
        { id = "w_now2_default", text = "He'll hate it, and he'll deserve it, and then he'll take it from me and ring it at me while I'm trying to sleep, and we'll laugh about it. That's what I missed most while he was in the Dream: someone to be annoyed with properly." },
        { id = "w_now2_w1", when = { class = "DRUID" }, text = "You walk the Dream too, so promise me you'll set a bell of your own before you go too deep. Someone out here will be waiting for you." },
      },
      choices = {
        { text = "Annoyance is a kind of love.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I'd like to talk about something else, Liladris.", next = "BACK" },
      },
    },
  },
}

---------------------------------------------------------------------------
-- Shael'dryn
---------------------------------------------------------------------------
P:NPC {
  key = "shaeldryn", id = TODO_NPC("Shael'dryn"), name = "Shael'dryn",
  bible = "bibles/ashenvale_folk.md", role = "questgiver", tier = "quest",
  communities = { "astranaar" }, temper = { "cheerful", "gentle" }, values = { "nature", "kind" },
  notices = { "class", "form" },

  impression = {
    first = "She knows where the pieces of Dartol's Rod were hidden.",
    third = "{name} met Shael'dryn, a dryad of Ashenvale who helped rebuild Dartol's Rod for Raene Wolfrunner.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back! Hehe, I knew you would; come and sit by the moonwell, it's lovely and clean today." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh! It's only you. Mind the water, please, and don't touch it; it's the only clean moonwell for miles." },
    { id = "g_hello", text = "Oh, a visitor! Mind the water, it's the only clean moonwell for miles and I like it that way." },
    { id = "g_back", when = { metBefore = true }, text = "You came back! Hehe, I hoped you would." },
    { id = "g_done", when = { questDone = TODO_QUEST("Raene's Cleansing") },
      text = "The rod is whole and you're whole, and that's two good things in one day, which is more than this forest usually manages." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "You've a hunter's eyes, always on the treeline. Please don't shoot the deer that drink here, hehe, they're my guests and they'd never forgive me." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "Oh, you smell of the Moonglade, druid, or of somewhere very like it. Have you come to help, or only to visit?" },
    { id = "n_form", cat = "form", when = { form = { "bear", "cat", "travel" } },
      text = "You're wearing an animal, how lovely! The treants won't be fooled, though, they can smell what's under any fur." },
  },

  start = "hello",
  nodes = {
    well = {
      lines = { { id = "we_default", text = "It frightens me a little to say so aloud. The streams to the west run past the furbolg villages and come out tasting of something sour, and the ones to the east run past the orcs' saws. This one comes up from under the hill, where nothing has touched it yet." } },
      choices = {
        { text = "What would you do if it soured too?", next = "well2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    well2 = {
      lines = { { id = "we2_default", text = "I don't know, truly. A dryad doesn't leave her grove the way your people leave a house, so I suppose I would stay and tend it and hope someone like Raene came by. So I help her whenever she asks, and gladly, even with things as worrying as that rod." } },
      choices = {
        { text = "The Sentinels will keep it clean. Trust them.", next = "BACK", reply = "I do trust them, I do! They're so serious about everything, and this is worth being serious about.", fx = { align = { order = 1 } } },
        { text = "Don't wait for rescue. Learn to guard it yourself.", next = "BACK", reply = "With what, my spear? I suppose I could be fierce, if I practised. I'll frown at the frogs and see how it goes.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xdruid = {
      lines = { { id = "xd_default", text = "Then the treants must pain you as they pain me. In the Dream they are still whole, green and slow and kind, and it's only here that the sickness has them. If you can, speak to them the old way before you have to strike, because some part of them might hear it." } },
      choices = { { text = "I will speak first. Something else.", next = "BACK", fx = { affinity = 1, learn = { "cenarion_circle" } } } },
    },
    xrace = {
      lines = { { id = "xr_default", text = "Not up close, no! Raene told me the people from over the sea were coming to help, but she didn't say you'd be so, well, so differently shaped. Is it true that you build your homes out of dead stone on purpose?" } },
      choices = {
        { text = "On purpose, yes. Stone keeps the rain off.", next = "BACK", reply = "So do leaves, hehe, and they're much prettier. But I'm glad you're dry.", fx = { trait = { witty = 1 } } },
        { text = "We'd build with trees, but yours object.", next = "BACK", reply = "They do object! Oh, I like you. Don't say that near the treants, though.", fx = { trait = { witty = 1 } } },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_branch", when = { questDone = TODO_QUEST("The Branch of Cenarius") }, text = "Illiyana says you took the Branch of Cenarius back from that horrid satyr, and she has stopped weeping by the shrine. You have been kind to both of Father's daughters now, and we do not forget kindness." },
        { id = "h_default", key = true,
          text = "I'm Shael'dryn, a daughter of Cenarius, and I keep this moonwell for as long as anyone lets me. Raene Wolfrunner sent you, didn't she? She only sends people when she's worried about something." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Raene's Cleansing") },
          text = "Dartol's Rod is in pieces, and the pieces are in places no sensible person would go, so I'm very glad you came. Bring them to me and I'll put the rod back together, and then we'll find the shrine that can wake it." },
        { id = "h_done", when = { questDone = TODO_QUEST("Raene's Cleansing") },
          text = "Raene has her rod and I have my well, and the treants are still sick, but one thing at a time. You did well, you really did." },
        { id = "h_druid", when = { class = "DRUID" },
          text = "Someone who knows Cenarius's ways, come all the way up the hill! Father Cenarius would be glad of you, and so am I, because there are treants in these woods that need someone who understands what they were." },
      },
      again = {
        { id = "h_again3", text = "Oh, do stay a little longer! The frogs are good company, but they never ask me anything." },
        { id = "h_again", text = "I've all day, and the well doesn't mind waiting." },
        { id = "h_again2", text = "More questions? I like questions. They're like seeds, hehe." },
      },
      choices = {
        { text = "What is Dartol's Rod?", next = "rod" },
        { text = "What happened to the treants?", next = "treants" },
        { text = "What happened to the druids of Dor'Danil?", next = "dordanil" },
        { text = "You're a daughter of Cenarius?", next = "cenarius" },
        { text = "This well is the only clean thing for miles.", next = "well" },
        { text = "I walk the Dream's edge myself, sister.", next = "xdruid", when = { class = "DRUID" } },
        { text = "You've never seen one of my kind, have you?", next = "xrace", when = { race = { "Dwarf", "Gnome", "Human" } } },
        { text = "Do you ever leave this well?", next = "w_leave" },
        { text = "I'll come back with the pieces.", next = "END", when = { ["not"] = { questDone = TODO_QUEST("Raene's Cleansing") } } },
        { text = "Keep the well clean, Shael'dryn.", next = "END", when = { questDone = TODO_QUEST("Raene's Cleansing") } },
      },
    },

    rod = {
      lines = { { id = "ro_default", text = "Dartol was a druid with clever hands, and he made a rod that could let its bearer wear another shape for a while. When he died, his friends broke it apart and hid the pieces, because a thing like that shouldn't be found by just anyone." } },
      choices = {
        { text = "Does Raene have some use for it?", next = "raene" },
        { text = "Should it be put back together at all?", next = "rod_should" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    rod_should = {
      lines = { { id = "rs_default", text = "I asked myself that too, all night by the well. But Raene's people are dying out there, and a tool that lets them walk where they couldn't before might save some of them, so I decided yes." } },
      choices = {
        { text = "Dartol's friends hid it for a reason. Be careful.", next = "BACK", reply = "I will, I promise, and I'll watch it closely. Dartol's friends weren't fools.", fx = { align = { order = 1 } } },
        { text = "A tool that saves lives should be used.", next = "BACK", reply = "It helps to hear it from someone else, because I've been arguing it with myself all week. Raene's people need every chance.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    raene = {
      lines = { { id = "ra_default", text = "She'd have to tell you herself, she keeps her plans close. But she's fighting the furbolgs and the corruption both, and I think she wants to look at the sickness from the inside." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    treants = {
      lines = { { id = "tr_default", text = "They were Dartol's friends, tending this part of the forest, and now they're twisted and angry and they don't know me any more. One of them held the key to the rod's chest, and you'll have to take it from him." } },
      choices = {
        { text = "I'll be as gentle as I can.", next = "treants_gentle" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    treants_gentle = {
      lines = { { id = "tg_default", text = "That's kind of you, and a bit silly, because they won't be gentle with you. But thank you anyway, because nobody else has said it." } },
      choices = {
        { text = "They were good once. They deserve mercy.", next = "BACK", reply = "They were, and I'm so glad you remember it. Be gentle, if you can, and safe, if you can't.", fx = { align = { light = 1 } } },
        { text = "What they were doesn't matter. They're dangerous now.", next = "BACK", reply = "I know, and I won't ask you to stand still for them. Just, please, don't hate them for it.", fx = { align = { light = -1 } } },
      },
    },

    dordanil = {
      lines = { { id = "do_default", text = "They took the last piece of the rod to keep it safe, in their barrow den east of the road toward the Barrens. Something killed them, not long ago, and I cannot bear to think on it, so I'll only say be careful there." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    cenarius = {
      lines = { { id = "ce_default", text = "All the dryads are, and the keepers of the grove are his sons. I've only seen him once, from very far away, and he was so tall that the trees seemed to bow to him, though maybe they were only bending in the wind." } },
      choices = {
        { text = "That must have been something to see.", next = "BACK", fx = { trait = { curious = 1 }, learn = { "cenarion_circle" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w_leave = {
      lines = {
        { id = "w_leave_default", text = "Not far, and not often. The well is the only clean water I can feel for a mile in any direction, and if I go too far from it, I start to feel sick the way the treants do. I'm not brave enough to find out how far is too far." },
      },
      choices = {
        { text = "That sounds lonely.", next = "w_leave2" },
        { text = "You're braver than you think.", next = "w_leave2" },
      },
    },
    w_leave2 = {
      lines = {
        { id = "w_leave2_default", text = "Braver or lonelier, I couldn't say, but Raene's scouts stop to drink and tell me what they've seen. And the birds still come. When the forest is well again, I want to walk the whole of it, root to root, and see everything I've only heard about." },
        { id = "w_leave2_w1", when = { race = "NightElf" }, text = "You're kaldorei; you'll have seen the parts of Ashenvale I haven't. Tell me about one place I should go first, when I can." },
      },
      choices = {
        { text = "You'll walk it one day.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I'd like to talk about something else, Shael'dryn.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Cenarius is my father, and the moonwell on this hill is mine to keep. It's quiet work, and I like it." } },
    furbolgs = { { id = "tp_furbolgs", text = "The furbolgs used to leave berries by the well, years ago. Now they foul their own streams and snarl at anything that moves, and it makes me so sad." } },
    _none = { { id = "tp_none", text = "Oh, that one's a mystery to me, I'm sorry! I know the well and the trees and not much past the hill." } },
  },
}

---------------------------------------------------------------------------
-- Illiyana
---------------------------------------------------------------------------
P:NPC {
  key = "illiyana", id = TODO_NPC("Illiyana"), name = "Illiyana",
  bible = "bibles/ashenvale_folk.md", role = "questgiver", tier = "quest",
  communities = { "astranaar" }, temper = { "fierce", "gentle" }, values = { "nature", "loyal" },
  notices = { "class", "fel" },

  impression = {
    first = "Her grief for Anilia comes out as a hunger for satyr horns.",
    third = "{name} met Illiyana, a dryad of the Shrine of Aessina who mourns her friend Anilia and wants the satyr punished.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Aessina's shrine is glad of your return, and so am I. Sit a while; the satyrs are fewer, thanks to you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You're back. If you've brought horns, put them down, and if you've only brought questions, keep them short." },
    { id = "g_hello", text = "Step softly, this is Aessina's shrine. And if you've satyr blood on your boots, so much the better." },
    { id = "g_back", when = { metBefore = true }, text = "Returned, then. Did you bring me horns, or only questions?" },
    { id = "g_branch", when = { questDone = TODO_QUEST("The Branch of Cenarius") },
      text = "You brought the Branch home. Anilia can rest now, I think, and maybe I can too." },
  },

  notice = {
    { id = "n_lock", cat = "fel", when = { class = "WARLOCK" },
      text = "You smell like the satyr do, of smoke and something sour. I'll assume you're on our side, but I'll watch you." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "You have the Circle's look about you. Anilia loved the druids; she used to follow them through the woods and hide their boots for a joke." },
  },

  start = "hello",
  nodes = {
    dd_raene = {
      lines = {
        { id = "ddr_default", text = "She would; she talks to anyone who stops long enough, and she has been lonely. The furbolgs were Cenarius' friends once, as we are his daughters, and it hurts us both to see them turned against the woods they guarded." },
      },
      choices = {
        { text = "The furbolgs are lost. The forest comes first.", next = "BACK", reply = "The Sentinels would say the same, and perhaps you are right. I still hope for them, because someone should.", fx = { align = { light = -1 } } },
        { text = "Maybe the furbolgs can still be saved.", next = "BACK", reply = "My father would like you for saying so. Go gently in the north, then, and look for the ones who can still hear reason.", fx = { align = { light = 1 } } },
        { text = "Let me take this another way, Illiyana.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_raene", when = { questDone = TODO_QUEST("Raene's Cleansing") }, text = "Shael'dryn sings again in the north, and she says it is because of you. My sister's grove was dying of the furbolgs' corruption, and now it breathes, so I count you twice a friend." },
        { id = "h_default", key = true,
          text = "I'm Illiyana, a daughter of Cenarius. The satyr of these woods killed my friend Anilia and stole the Branch of Cenarius from her, and I want them to answer for it." },
        { id = "h_slay", tags = { "news" }, when = { questActive = TODO_QUEST("Satyr Slaying!") },
          text = "Sixteen horns, and I'll know each one belonged to a creature that earned its end. The satyr gather to the north and east of here, in the Night Run and around Satyrnaar." },
        { id = "h_branch", tags = { "news" }, when = { questActive = TODO_QUEST("The Branch of Cenarius") },
          text = "Anilia spoke to you before she died? Then you know who took it: Geltharis, the satyr, and he'll be somewhere close to where she fell." },
        { id = "h_done", when = { questDone = TODO_QUEST("Satyr Slaying!") },
          text = "I counted the horns twice, and I felt a little better each time, and then I felt worse. I don't think grief listens to arithmetic." },
      },
      again = {
        { id = "h_again", text = "Be quick, please; I don't like talking about her for long." },
        { id = "h_again2", text = "The forest is listening with me, so say what you will." },
      },
      choices = {
        { text = "Shael'dryn told me about the corruption in her grove.", next = "dd_raene", when = { questDone = TODO_QUEST("Raene's Cleansing") } },
        { text = "Tell me about Anilia.", next = "anilia" },
        { text = "What is the Branch of Cenarius?", next = "branch" },
        { text = "Who are these satyr?", next = "satyr" },
        { text = "Does killing them really help?", next = "help" },
        { text = "Who else guards Aessina's shrine?", next = "shrine" },
        { text = "Raene Wolfrunner speaks well of you.", next = "raene" },
        { text = "What will you do when the satyrs are gone?", next = "w_after" },
        { text = "I'll hunt the satyr for you.", next = "END" },
      },
    },

    anilia = {
      lines = { { id = "an_default", text = "We grew up in these woods together, if dryads grow up at all. She was always the brave one and I was always the one telling her not to be, and she never listened, not once." } },
      choices = {
        { text = "I'm sorry for your loss.", next = "anilia_sorry" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    anilia_sorry = {
      lines = { { id = "as_default", text = "Thank you. I'm not used to being sad, it isn't really what dryads are made for, so I keep turning it into being angry instead, because I know how to do that." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { trait = { kind = 1 } } } },
    },

    branch = {
      lines = { { id = "br_default", text = "It's a branch from the Lord of the Forest himself, given to the dryads to keep, and it holds a little of his strength. In a satyr's hands it could poison a whole grove, which is why Anilia went after it alone." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { learn = { "cenarion_circle" } } } },
    },

    satyr = {
      lines = { { id = "sa_default", text = "They were elves once, Azshara's people, and now they're horns and hooves and hate. They foul the moonwells and they laugh while they do it, and I've never heard a sound I hated more." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { learn = { "satyrs" } } } },
    },

    help = {
      lines = { { id = "he_default", text = "I don't know. But every satyr that falls is one fewer that can do to someone else what was done to her, and that has to count for something, doesn't it?" } },
      choices = {
        { text = "It counts. Every one stopped saves a life.", next = "BACK", reply = "Doesn't it? Thank you, I needed to hear someone say it.", fx = { align = { light = -1 } } },
        { text = "Revenge won't heal you. Mourn her instead.", next = "BACK", reply = "I know, and I'll mourn her too, I promise. But I can't sit still while the satyrs are out there.", fx = { align = { light = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    shrine = {
      lines = { { id = "sh_default", text = "Me, the trees, and the wisps that come out at night, which are better company than most Sentinels. The shrine belongs to Aessina, the Mother of Wisps, who's said to have woken this whole forest a long time ago. I just keep the satyrs from spitting in it." } },
      choices = {
        { text = "Do the wisps talk to you?", next = "shrine2" },
        { text = "Aessina woke the whole forest? That's quite a tale.", next = "BACK", reply = "So the wisps say, and they remember it better than any of us. They were there." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    shrine2 = {
      lines = { { id = "sh2_default", text = "Not in words. They brighten when someone kind comes up the path and dim when someone cruel does, and they've been very dim lately. Anilia used to say they liked her better than me, and she was right, and I'm going to stop talking about it now." } },
      choices = { { text = "All right. Something else.", next = "BACK" } },
    },
    raene = {
      lines = { { id = "ra_default", text = "Does she? She sends me her best hunters when the satyrs get bold, and she never asks me to leave the shrine for Astranaar, which is the nicest thing anyone can do for a dryad. She understands about staying where you belong." } },
      choices = {
        { text = "Do you ever go into Astranaar?", next = "raene2" },
        { text = "She's carrying a lot, keeping that town safe.", next = "BACK", reply = "She is. She carries too much and laughs anyway, which is how you know she's carrying it well." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    raene2 = {
      lines = { { id = "ra2_default", text = "Once, and the bridges made me nervous, all that water and no roots. Raene carries too much, and she laughs anyway, which is how you know she's carrying it well. If you're one of her people, be kind to her, because no one else remembers to." } },
      choices = {
        { text = "I'm a druid. I'll stand with you at the shrine.", next = "BACK", reply = "Then stand quietly, and don't step on the moss, and we'll get on fine.", when = { class = "DRUID" } },
        { text = "I'd like to talk about something else, Illiyana.", next = "BACK" },
      },
    },
    w_after = {
      lines = {
        { id = "w_after_default", text = "Go back to laughing, I hope, the way dryads are meant to. Anilia used to say I laughed like a stream over stones, and I haven't laughed like that since Xavian. I'm afraid I've forgotten how, and I'm too proud to ask anyone to teach me." },
      },
      choices = {
        { text = "You'll remember.", next = "w_after2" },
        { text = "Grief takes time.", next = "w_after2" },
      },
    },
    w_after2 = {
      lines = {
        { id = "w_after2_default", text = "Perhaps. Therysil laughs for both of us, these days, and sometimes I catch myself smiling at her and stop. I think Anilia would be cross with me for stopping. She was always cross with me for something." },
      },
      choices = {
        { text = "She'd want you to laugh.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I had something else on my mind, Illiyana.", next = "BACK" },
      },
    },
  },
}

---------------------------------------------------------------------------
-- Talen
---------------------------------------------------------------------------
P:NPC {
  key = "talen", id = TODO_NPC("Talen"), name = "Talen",
  bible = "bibles/ashenvale_folk.md", role = "scholar", tier = "quest",
  communities = { "astranaar" }, temper = { "nervous", "chatty" }, values = { "curious", "ambitious" },
  notices = { "class", "race" },

  impression = {
    first = "Nearly eaten, and he still cares more for the drowned city.",
    third = "{name} met Talen, a night elf scholar camped near the Zoram Strand who lost his ancient statuette to a naga ambush.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you! Welcome back to my so-called camp; nothing's tried to eat me since you left, and I've you to thank for that." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, you startled me. Well, you're back, and I suppose you'll want something, so say it quickly." },
    { id = "g_hello", text = "Oh! You startled me. Welcome, welcome, to what I'm generously calling a camp." },
    { id = "g_back", when = { metBefore = true }, text = "Look who's walked up from the shore, and nothing's tried to drag you into the sea. Good, good." },
    { id = "g_done", when = { questDone = TODO_QUEST("Ruuzel") },
      text = "The Ring of Zoram, in my hands! I keep looking at it to make sure it's still there." },
  },

  notice = {
    { id = "n_nelf", cat = "race", when = { race = "NightElf" },
      text = "One of our own people! Please don't tell the Sentinels at Astranaar how near the water I've pitched this, because they've warned me twice already." },
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "Oh, a spellcaster, what a relief! You'll understand, I hope, that a lock made by the Highborne isn't the sort of thing you pick with a hairpin." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf! The Explorers' League would give their beards for what's under that water, so don't tell them I said so." },
  },

  start = "hello",
  nodes = {
    camp = {
      lines = { { id = "ca_default", text = "Very close, isn't it? I keep meaning to move it up the slope, but then I couldn't see the towers at low tide, and I'd miss the one hour a day when the ruins show themselves. So I sleep lightly and I keep my boots on." } },
      choices = {
        { text = "Does anyone know you're out here?", next = "camp2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    camp2 = {
      lines = { { id = "ca2_default", text = "Raene Wolfrunner knows, and disapproves, and sends a scout past every few days to see whether I've been eaten. And there's a Horde camp further up the strand, trolls mostly, who must know I'm here and have decided I'm not worth the walk." } },
      choices = {
        { text = "Go back to Astranaar. No relic is worth dying for.", next = "BACK", reply = "You're very sensible, and so is Raene, and I'm going to ignore you both. But I'll move the tent a little, I promise.", fx = { align = { order = 1 } } },
        { text = "Stay. Nobody found anything by playing safe.", next = "BACK", reply = "I tell the scout that every time! She doesn't laugh either.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      lines = { { id = "xm_default", text = "Do you? Then look at this, look, just here under the base, where the stone is a different colour. It isn't a lock for a key at all, it's a lock for a particular enchantment, and the Ring of Zoram carries that enchantment the way a seal carries a crest." } },
      choices = {
        { text = "Then what's inside was meant for one owner.", next = "xmage2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xmage2 = {
      lines = { { id = "xm2_default", text = "One owner, or one family, yes, that's my thought exactly. Some noble of Zoram sealed away something they wanted nobody else to touch, and then the sea came in before they could fetch it. I lie awake wondering what a Highborne would think worth that much trouble." } },
      choices = { { text = "Open it carefully, Talen. Something else.", next = "BACK", fx = { learn = { "highborne" } } } },
    },
    xdwarf = {
      lines = { { id = "xdw_default", text = "They would, and they'd have forty diggers and a brass band on this beach by the next tide. Please, I beg you, let me finish first. I'll write to Ironforge myself once I've opened it, and I'll even spell the League's name correctly." } },
      choices = {
        { text = "Your secret's safe. For now.", next = "BACK", reply = "For now is all I need. Thank you, truly.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Ruuzel") } }, key = true,
          text = "I'm Talen. I was skimming my little boat over the drowned ruins of Zoram when the naga came up out of the water and tore at me, and I fled with what I could carry, which turned out not to include the one thing I came for." },
        { id = "h_statuette", tags = { "news" }, when = { questActive = TODO_QUEST("The Ancient Statuette") },
          text = "The ambush was along the coast to the north of here. The statuette's small and dark and very, very old, so look in the sand and among the wreckage, and look over your shoulder while you're at it." },
        { id = "h_ruuzel", tags = { "news" }, when = { questActive = TODO_QUEST("Ruuzel") },
          text = "Ruuzel leads the naga from an isle on the northern edge of Zoram, and the ring will be on her or near her. I'd come with you, but I'd only get in the way, and probably drown." },
        { id = "h_done", when = { questDone = TODO_QUEST("Ruuzel") },
          text = "Ring and statuette together, and the lock's still holding, which is maddening, but it's the good sort of maddening. I'll have it open by the next moon, or the one after." },
      },
      again = {
        { id = "h_again3", text = "Yes? Ask, please, ask, because the alternative is that I go back to listening for splashing." },
        { id = "h_again", text = "I'm always glad of someone to talk at." },
        { id = "h_again2", text = "What a welcome change; I've been talking to the statuette." },
      },
      choices = {
        { text = "What was Zoram?", next = "zoram" },
        { text = "What's so special about the statuette?", next = "statuette" },
        { text = "Who's Ruuzel?", next = "ruuzel" },
        { text = "Why risk your life for old things?", next = "risk" },
        { text = "This camp is very close to the naga.", next = "camp" },
        { text = "I know a little of Highborne wards.", next = "xmage", when = { class = { "MAGE", "WARLOCK" } } },
        { text = "The Explorers' League would pay well for this.", next = "xdwarf", when = { race = { "Dwarf", "Gnome" } } },
        { text = "What's the most beautiful thing you've found in Zoram?", next = "w_found" },
        { text = "I'll see what I can find.", next = "END", when = { ["not"] = { questDone = TODO_QUEST("Ruuzel") } } },
        { text = "Good luck with that lock, Talen.", next = "END", when = { questDone = TODO_QUEST("Ruuzel") } },
      },
    },

    zoram = {
      lines = { { id = "zo_default", text = "It was a Highborne city on this coast, before the Sundering, and a grand one by the look of what's left. When the Well was destroyed the sea came in and swallowed it, and you can still see the tops of its towers at low tide." } },
      choices = {
        { text = "And the naga live there now?", next = "naga" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    naga = {
      lines = { { id = "na_default", text = "They seem to think it's theirs, and perhaps it is, if the stories are true and some of them were Highborne once. I find that a very uncomfortable thought, and I try not to have it when I'm out in the boat." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { learn = { "highborne" } } } },
    },

    statuette = {
      lines = { { id = "st_default", text = "It has a lock in it, a tiny one, made by someone who didn't want it opened by just anyone. Whatever the Highborne thought worth hiding inside a statue, I want to know what it is." } },
      choices = {
        { text = "Some things were hidden for good reason.", next = "st_stance" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    st_stance = {
      lines = { { id = "sts_default", text = "Now you're my mother, and every Sentinel who's walked past my camp. But nobody learns anything by leaving locks alone." } },
      choices = {
        { text = "Leave the Highborne's secrets drowned.", next = "BACK", reply = "There, you sound like my mother too, now. Well, it's too late, because I've already started.", fx = { align = { order = 1 } } },
        { text = "Open it. Knowledge belongs to whoever finds it.", next = "BACK", reply = "Exactly, exactly, and you're the first person who's said so! I'll write your name in my notes.", fx = { align = { order = -1 } } },
      },
    },

    ruuzel = {
      lines = { { id = "ru_default", text = "She's the naga who leads the raiders on the strand, and the one who found the Ring of Zoram before I could. The ring was the key to the statuette all along, which I'd have known sooner if I'd read more carefully." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },

    risk = {
      lines = { { id = "ri_default", text = "Bravery has nothing to do with it, only curiosity, and some days that comes to the same thing. Leave the old things, and the sea keeps them, and the naga keep them, and everything Zoram knew is lost for another ten thousand years." } },
      choices = {
        { text = "That's a good enough reason.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w_found = {
      lines = {
        { id = "w_found_default", text = "A mosaic, on the floor of a drowned house, of a woman feeding birds from her hand. I only saw it once, at the lowest tide of the year, for an hour. Then the water came back and I haven't been able to find the house again." },
      },
      choices = {
        { text = "You never found it again?", next = "w_found2" },
        { text = "An hour of beauty.", next = "BACK", reply = "An hour, and then the leaves closed over it again. I've been looking for it ever since." },
      },
    },
    w_found2 = {
      lines = {
        { id = "w_found2_default", text = "Not yet. I've drawn it from memory twenty times, and every drawing is a bit different, and I'm beginning to worry I'm drawing what I want it to be. That's the trouble with old things. You fall in love with them, and then you can't see them clearly." },
        { id = "w_found2_w1", when = { class = "MAGE" }, text = "You know a little of the Highborne, you said. Would they have made a mosaic like that, of something so simple? I want to think there was some gentleness in them." },
      },
      choices = {
        { text = "Keep looking for the house.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "Let me ask you about something else, Talen.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I study what's left of Zoram from a tent on the strand. It's wet and frightening, and I wouldn't be anywhere else." } },
    highborne = { { id = "tp_highborne", text = "The Highborne built Zoram and drowned with it, or didn't quite drown, if the naga are what the stories say. Either way they left their locks behind." } },
    _none = { { id = "tp_none", text = "Oh, I don't know, I'm sorry. If it isn't under that water, I've probably not read about it." } },
  },
}

---------------------------------------------------------------------------
-- Maluressian (stable master, Astranaar)
---------------------------------------------------------------------------
P:NPC {
  key = "maluressian", id = TODO_NPC("Maluressian"), name = "Maluressian",
  title = "Stable Master",
  bible = "bibles/ashenvale_folk.md", role = "stablemaster", tier = "service",
  communities = { "astranaar" }, temper = { "calm", "gentle" }, values = { "patient", "kind" },
  notices = { "pet" },

  impression = {
    first = "He has opinions on how hunters treat their companions and shares them.",
    third = "{name} met Maluressian, Astranaar's stable master.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, it's you. The animals know your step and stay calm for it. Come in; I've a quiet stall ready." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Quietly. The animals are resting. Say what you need, and let them be." },
    { id = "g_hello", text = "Quietly, please. The animals are resting, and so am I." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back to the stables. Come for a companion, or to leave one with me?" },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { named = true } },
      text = "Your {pet} looks well fed and well kept. I can always tell, you know; a neglected beast carries its head differently." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Maluressian, and I keep the stables here on the island. I'll look after any companion you leave with me as if it were my own, and better than some keep their own." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "I can see you keep beasts of your own. Your companions are safe with me, though I'll ask you to come and visit them, because they notice when you don't." },
        { id = "h_druid", when = { class = "DRUID" },
          text = "A druid, and the sabers lifted their heads when you came up the path, which they only do for kin. I am Maluressian, and I keep the stables here; you'll forgive me if I talk to them more than to you." },
      },
      again = {
        { id = "h_again", text = "Speak softly; the water is listening." },
        { id = "h_again2", text = "Before the next rider comes in, may I do anything more for you?" },
      },
      choices = {
        { text = "A companion left in good hands rests easier.", next = "BACK", reply = "They rest easier, and so do I. I treat each one as my own.", fx = { align = { light = 1 } } },
        { text = "A beast doesn't care who feeds it.", next = "BACK", reply = "They care a great deal. Speak more quietly, please.", fx = { align = { light = -1 } } },
        { text = "I'd like to see the stables.", next = "BUSINESS" },
        { text = "What sort of beasts do you keep?", next = "beasts" },
        { text = "How do the animals take the war?", next = "war" },
        { text = "Astranaar seems a strange place for stables.", next = "island" },
        { text = "How would I find a companion of my own?", next = "find", when = { class = "HUNTER" } },
        { text = "The Horde ride wolves here too. Do you hate them?", next = "wolves", when = { faction = "Horde" } },
        { text = "Do you have a companion of your own?", next = "w_own" },
        { text = "Thank you.", next = "END" },
      },
    },
    beasts = {
      lines = { { id = "be_default", text = "Sabers mostly, and wolves, and once a bear who stayed a month and ate most of Astranaar's honey. Every beast among them was easier to care for than the hunters who left them here." } },
      choices = {
        { text = "What makes a good hunter, then?", next = "good" },
        { text = "Tell me about this bear.", next = "bear" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    bear = {
      lines = { { id = "br_default", text = "His hunter left him with me for a week and came back after a month, smelling of Darkshore and full of apologies. In the meantime the bear found the beekeepers' stores, and the beekeepers found me, and I paid for that honey for a season." } },
      choices = {
        { text = "Did the hunter ever pay you back?", next = "bear_paid" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    bear_paid = {
      lines = { { id = "bp_default", text = "In apologies, at great length, and in coin, eventually. The bear paid me back better: he slept against the stable door every night and nothing came near it. I still miss him, if I'm honest, and I don't miss the hunter at all." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    good = {
      lines = { { id = "go_default", text = "One who thinks of the beast as a companion and not a weapon. You can tell the difference in the way they call them back; one sort calls, the other sort commands." } },
      choices = {
        { text = "A companion is an equal. I call mine.", next = "BACK", reply = "Your beast is lucky, and you'll find it comes back gladly. That's how it should be.", fx = { align = { order = -1 } } },
        { text = "A beast needs a firm hand. I command.", next = "BACK", reply = "Command it, and it will obey, and you'll never know what it might have given you freely. Think on that.", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    war = {
      lines = { { id = "wa_default", text = "Badly. They hear the Warsong axes long before we do, and on bad nights the sabers pace all night long. I sing to them, which helps them more than it helps me." } },
      choices = {
        { text = "What do you sing to them?", next = "song" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    song = {
      lines = { { id = "so_default", text = "An old lullaby from Darnassus about the moon walking the forest to check that every creature is asleep. My mother sang it to me, and I sing it badly, but the sabers have never once complained about my voice, which is more than Kimlya can say." } },
      choices = {
        { text = "The Warsong's axes are the real trouble, though.", next = "axes" },
        { text = "Let's speak of something else for a moment.", next = "BACK", fx = { learn = { "elune" } } },
      },
    },
    axes = {
      big = true,
      lines = { { id = "ax_default", text = "They are. Every tree they fell is a den gone, or a nest, and the beasts that lose their homes wander toward the lake and into the hunters' traps. Some at the Sentinels' table want to burn the lumber camps, and some want to wait for the Horde to tire of it." } },
      choices = {
        { text = "Burn the camps. The forest can't wait for them.", next = "BACK", fx = { align = { light = -1 } } },
        { text = "Fire only kills more beasts. Find another way.", next = "BACK", fx = { align = { light = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK", fx = { learn = { "warsong" } } },
      },
    },
    island = {
      lines = { { id = "is_default", text = "Strange, but safe. The lake keeps the wolves of the Horde at a distance, and the only way in is over the bridges, which the Sentinels watch. A frightened beast sleeps better with water all around it, and so, I find, do I." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { learn = { "ashenvale" } } } },
    },
    find = {
      lines = { { id = "fi_default", text = "Not by chasing the strongest thing in the forest, which is what young hunters always do. Watch a beast for a day before you call it, and see how it treats its own; the gentle ones make the best companions, and they're braver than they look." } },
      choices = {
        { text = "Any beast near Astranaar you'd recommend?", next = "find_where" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    find_where = {
      lines = { { id = "fw_default", text = "The ghostpaw wolves in the west are clever and loyal, and the sabers on the ridges are proud but true. Leave the bears near the furbolg camps alone, though; the sickness that took the Foulweald gets into everything that drinks near them." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { learn = { "furbolgs" } } } },
    },
    wolves = {
      lines = { { id = "wo_default", text = "Hate them? No. A wolf doesn't choose its rider, any more than my sabers choose theirs, and I've seen Horde wolves loose in the forest that were as frightened as anything of ours. It's the riders I have opinions about, and I keep them to myself." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    w_own = {
      lines = {
        { id = "w_own_default", text = "An old owl, who sleeps in the rafters of the stable and has not flown in years. She was a Sentinel's scout once, and her Sentinel did not come back from the Barrens. She came here on her own and has never left." },
      },
      choices = {
        { text = "She came back alone?", next = "w_own2" },
        { text = "That's a sad story.", next = "BACK", reply = "Sad, and then a little less sad. She came back alone one stormy night, and she has stayed." },
      },
    },
    w_own2 = {
      lines = {
        { id = "w_own2_default", text = "She did, on a stormy night, soaked through, and landed on my shoulder as though she knew me. I suppose she knew the stable. I feed her by hand, and she watches over the young beasts at night, and I think she has decided that is her duty now." },
        { id = "w_own2_w1", when = { class = "HUNTER" }, text = "You have a companion. Think about what they would do if you did not come home. Then come home, if you can, for their sake." },
      },
      choices = {
        { text = "She found a new duty.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I'd like to talk about something else, Maluressian.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The beasts of the forest, and the hunters who are kind to them, and the ones who aren't." } },
    warsong = { { id = "tp_warsong", text = "Every tree they fell sends something frightened toward my stables. I count the cost in sleepless sabers." } },
    _none = { { id = "tp_none", text = "I wouldn't know. Ask me about a beast instead; I know beasts." } },
  },
}
