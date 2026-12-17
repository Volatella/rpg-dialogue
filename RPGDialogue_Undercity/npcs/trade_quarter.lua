-- The Trade Quarter and its edges: Jeremiah Payson the cockroach vendor, Alessandro Luca's odd goods,
-- Ophelia Montague at the bank, and the craft teachers and suppliers: Graham Van Talen and Franklin Lloyd (engineering),
-- Arthur Moore (leatherworking), Bowen Brisboise (tailoring). Voices: bibles/<key>.md
local P = RPGDialogueAPI:Pack("rpgd.undercity")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Jeremiah Payson: the cockroach vendor, once Jeremiah Felstone. Rude, ashamed, and attached to his roaches.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_payson", id = TODO_NPC("Jeremiah Payson"), name = "Jeremiah Payson", title = "Cockroach Vendor",
  bible = "bibles/uc_payson.md", role = "vendor", tier = "quest",
  communities = { "undercity" }, temper = { "surly", "nervous" }, values = { "practical" },
  notices = { "race", "purse" },
  impression = {
    first = "He would very much prefer not to be asked who he was.",
    third = "{name} met Jeremiah Payson, the Undercity's cockroach vendor, who was once Jeremiah Felstone.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you. Fine, fine, I'll admit you're the only one who never asks who I was. Want a roach? I'll pick you a lively one." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Want a roach or not? I'm not in the mood for chatter, and I'm certainly not in the mood for questions." },
    { id = "g_default", text = "What? You want a roach or not? I haven't got all night, and neither have they." },
    { id = "g_back", when = { metBefore = true }, text = "You again. Did the last roach die? They don't, usually; they're tougher than you." },
    { id = "g_blues", when = { questActive = TODO_QUEST("The Jeremiah Blues") }, text = "Who sent you? Bauhaus? That census-counting busybody needs to keep my old name out of his mouth." },
    { id = "g_charm", when = { questActive = TODO_QUEST("Good Luck Charm") }, text = "Did you get my good luck charm back from Janice's farm yet? Then why are you standing here looking at me?" },
  },

  notice = {
    { id = "n_living", cat = "race", when = { race = { "Orc", "Tauren", "Troll" } },
      text = "Don't eat them. I've had trolls ask, and I've had a tauren look at them funny, and they're not for eating." },
    { id = "n_broke", cat = "purse", when = { money = { max = 100 } },
      text = "You haven't even got the price of a roach on you, have you? Go on, get out of my light." },
  },

  start = "hello",
  nodes = {
    d2_feed = {
      lines = {
        { id = "d2_feed_1", text = "Scraps from Innkeeper Norman's kitchen and whatever the canals wash up, which is more than you'd think. They eat anything, which is their great virtue, and they don't complain, which is their other one." },
      },
      choices = {
        { text = "You talk about them fondly.", next = "d2_feed2" },
        { text = "Canal scraps. Lovely.", next = "d2_feed2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d2_feed2 = {
      lines = {
        { id = "d2_feed2_1", text = "Fondly's a strong word. I respect them, the way you respect anything that's harder to kill than you were. I've seen a roach walk out of an apothecary's flask that melted the glass, and it looked annoyed more than anything." },
      },
      choices = {
        { text = "Tough little creatures.", next = "BACK", reply = "Tougher than any of us. That's the whole point of them." },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    d2_names = {
      lines = {
        { id = "d2_names_1", text = "No, and I'll not give them any, because a thing with a name is a thing you'll miss. The rogues name the ones they buy, though, and one came back to tell me hers was called Duchess and had been very brave in a Scarlet cellar." },
      },
      choices = {
        { text = "Duchess the roach.", next = "d2_names2" },
        { text = "Brave how?", next = "d2_names2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    d2_names2 = {
      lines = {
        { id = "d2_names2_1", text = "Ran across a Crusader's boot at the right moment and made him scream, so the rogue could get past. I told her I didn't want to hear any more about it, and then I listened to the whole thing twice." },
      },
      choices = {
        { text = "You're softer than you let on.", next = "BACK", reply = "Keep that to yourself. I've a reputation for being disagreeable, and I've worked hard on it." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    d2_rogue = {
      lines = {
        { id = "d2_rogue_1", text = "It would, and it does, and it'll come out the other side with whatever it's found on its legs. Buy two, since one always wanders off, and don't ask me where they go when they do." },
      },
      choices = {
        { text = "Show me the roaches.", next = "BUSINESS" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Jeremiah Payson, and I sell cockroaches. Good ones, healthy ones, the kind that'll follow you about and won't bite more than twice." },
        { id = "h_blues_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("The Jeremiah Blues"), days = 3 } },
          text = "So my sister Janice sent a parcel, years late, and you went to the trouble of finding me. I suppose I owe you something for that, though I'd rather not think about how much." },
        { id = "h_charm_done", tags = { "news" }, when = { questDone = TODO_QUEST("Good Luck Charm") },
          text = "You saw Janice, then, out at the farm. Don't tell me how she looked. I've decided to remember her the way she was, and that's my right." },
        { id = "h_scourge", when = { race = "Scourge", ["not"] = { questDone = TODO_QUEST("The Jeremiah Blues") } },
          text = "You're dead like me, so you'll understand when I say I don't want to talk about before. Buy a roach or move along." },
      },
      again = {
        { id = "h_again", text = "What now? You're scaring off customers, and I haven't got many." },
        { id = "h_again2", text = "Still here? All right, ask your question, but quickly." },
      },
      choices = {
        { text = "Why cockroaches, of all things?", next = "jp_why" },
        { text = "Why cockroaches, of all things?", next = "roaches" },
        { text = "I can't think who would buy cockroaches.", next = "buyers" },
        { text = "You were Jeremiah Felstone, weren't you?", next = "felstone", when = { questDone = TODO_QUEST("The Jeremiah Blues") } },
        { text = "What do you need, Payson?", next = "BUSINESS" },
        { text = "What do you feed the roaches?", next = "d2_feed" },
        { text = "Do your roaches have names?", next = "d2_names" },
        { text = "A roach would fit through any keyhole.", next = "d2_rogue", when = { class = "ROGUE" } },
        { text = "I'll leave you to your roaches.", next = "END" },
      },
    },

    jp_why = {
      lines = {
        { id = "jpw_default", narr = "He picks one up and lets it run across the back of his rotting hand.", text = "Because they lived. The plague came through, the city fell, the Scourge walked every street, and the roaches carried on as if nothing had happened. I respect that. Most of us didn't manage it half so well." },
      },
      choices = {
        { text = "That's oddly inspiring.", next = "jp_wh_inspire" },
        { text = "Who buys them?", next = "jp_wh_buy" },
        { text = "Survival is all that matters, in the end.", next = "jp_wh_survive", fx = { align = { light = -1 } } },
        { text = "There's more to life than just surviving.", next = "jp_wh_more", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    jp_wh_inspire = {
      lines = {
        { id = "jpwi_default", text = "Don't make it sound noble. They're bugs. But on bad nights, when I can't remember why I'm still standing, I watch them scurry about and think, well, if they can, so can I." },
      },
      choices = {
        { text = "Whatever works.", next = "BACK", reply = "Exactly. Whatever works. Now buy one or move along.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    jp_wh_buy = {
      lines = {
        { id = "jpwb_default", text = "Adventurers who want a pet that won't die on them. Apothecaries, for reasons I don't ask about. And the occasional orc who thinks they're a snack. I tell him they're not, and he buys three anyway." },
      },
      choices = {
        { text = "Good for business, at least.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    jp_wh_survive = {
      lines = {
        { id = "jpws_default", narr = "He grunts, the closest thing he has to a laugh.", text = "Now you sound like a roach. That's a compliment, from me. Don't let anyone in this city tell you otherwise." },
      },
      choices = {
        { text = "I'll take it.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    jp_wh_more = {
      lines = {
        { id = "jpwm_default", text = "Maybe for you. For the rest of us down here, surviving is what we have left. You come back and tell me what more there is, once you've died once. I'll listen." },
      },
      choices = {
        { text = "Fair point.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    roaches = {
      lines = { { id = "ro_default", text = "Because they're the only thing that lived through the plague without complaining. Rats got sick, dogs went mad, birds fell out of the sky, and the roaches just carried on, and I respect that." } },
      choices = {
        { text = "You seem to see something of yourself in them.", next = "roaches_self" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    roaches_self = {
      lines = { { id = "rs_default", text = "I see something I'd like to be, which isn't the same. Nobody asks a roach where it came from or who its family was, it just gets on with being a roach." } },
      choices = {
        { text = "And that's what you want? To be left alone?", next = "roaches_alone" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    roaches_alone = {
      big = true,
      lines = { { id = "ra_default", text = "That's what all of us want down here, if we're honest, and most of us aren't. The Dark Lady gave us our minds back, and I'd like to spend mine on something that doesn't hurt." } },
      choices = {
        { text = "The past is gone. You're right to leave it.", next = "BACK", reply = "Gone, aye, and I'm happy to let it lie. The roaches don't ask me about it, which is why I like them.", fx = { align = { light = -1 } } },
        { text = "Hiding from it won't make it hurt less.", next = "BACK", reply = "Maybe not, but it hurts less down here among the roaches. I'll go back up when I'm ready, if I'm ever ready.", fx = { align = { light = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    buyers = {
      lines = { { id = "bu_default", text = "Rogues, mostly, who like something small that can get into places. Some of the apothecaries buy them by the jar, which I don't ask about, and a few lonely sorts who just want something to talk to." } },
      choices = {
        { text = "So the apothecaries buy them by the jar.", next = "buyers_apoth" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    buyers_apoth = {
      lines = { { id = "ba_default", text = "And they never bring the jars back. I sell, they pay, and whatever happens after that happens in the Apothecarium, which is where I like it to stay." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    felstone = {
      lines = { { id = "fe_default", text = "Keep your voice down. Yes, I was, on a farm out in the west of Lordaeron with my sister Janice, and then the plague came and I wasn't anybody for a while." } },
      choices = {
        { text = "Your sister still thinks of you.", next = "felstone_sister" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    felstone_sister = {
      big = true,
      lines = { { id = "fs_default", text = "I know she does, and that's what I can't stand. She sent that parcel when we were both alive, and it took four years and a stranger to reach me, and now I don't know what to do with it." } },
      choices = {
        { text = "Go and see her, Jeremiah. Before it's too late.", next = "BACK", reply = "Too late was four years ago, friend, but I'll think on it. Perhaps a letter, first, to see if she'd even want me.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Some doors stay shut. Let her keep her memories.", next = "BACK", reply = "Perhaps that's kindest, for both of us. She can remember her brother, and I can remember the parcel.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I sell roaches. That's all the background anyone needs." } },
    _none = { { id = "tp_none", text = "Do I look like I'd know? I sell roaches." } },
  },
}

---------------------------------------------------------------------------
-- Alessandro Luca: seller of odd goods, a merchant with a showman's patter.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_luca", id = TODO_NPC("Alessandro Luca"), name = "Alessandro Luca", title = "Blue Moon Odds and Ends",
  gender = "male",
  bible = "bibles/uc_luca.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "smooth", "cheerful" }, values = { "greedy" },
  notices = { "purse", "race" },
  impression = {
    first = "He holds a grudge against the colour green.",
    third = "{name} met Alessandro Luca, who sells blue odds and ends in the Undercity.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you've come back to me! I've a cloak in Lordaeron blue that I hid from the others especially for you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. I'll show you the green things today, since you clearly have no eye for the blue." },
    { id = "g_default", text = "Ah, a discerning customer! I can always tell; they look at the blue things first." },
    { id = "g_back", when = { metBefore = true }, text = "My favourite customer returns! Well, one of my favourites, but you're very high on the list." },
    { id = "g_green", when = { race = "Scourge" }, text = "Welcome, welcome, and you'll forgive me for saying it, but a touch of blue would do wonders against that greenish cast of yours." },
    { id = "g_fl", when = { flirt = true, chance = 0.4, ["not"] = { npcFlagBefore = "luca_fl_no" } }, text = "Ah, a customer who makes even my midnight blue look dull! Come a little closer, my dear, because the light down here is dreadful and I'd like a better look at you." },
    { id = "g_fl_yes", when = { flirt = true, chance = 0.5, npcFlagBefore = "luca_fl_yes" }, text = "My favourite customer, and this time I mean it with all my heart, or what the apothecaries left of it. I put a scarf aside that's very nearly the colour of your eyes." },
    { id = "g_fl_no", when = { flirt = true, chance = 0.3, npcFlagBefore = "luca_fl_no" }, text = "Ah, the customer who only comes for the shirts! Quite right, and the shirts are very glad to see you, even if I'm not allowed to say so." },
  },

  notice = {
    { id = "n_rich", cat = "purse", when = { money = { min = 500000 } },
      text = "You've a good weight to your purse, my friend, and I've just the thing to lighten it gracefully." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "Now there is a complexion! My friend, you are wearing a finer shade of blue than anything on my table, and I'm only slightly jealous." },
  },

  start = "hello",
  nodes = {
    lz_before = {
      lines = {
        { id = "lzb_default", narr = "He smooths a fold of blue cloth with long grey fingers.", text = "Ribbons, buttons and fine thread, my friend, from a narrow little shop off the market square in the Capital City, with a blue door I painted myself every spring. The great ladies of Lordaeron came to me for their trimmings, and a few great gentlemen who'd rather it wasn't mentioned. Then the grain came in from Andorhal, and that was the end of spring." },
      },
      choices = {
        { text = "Is the shop still standing?", next = "lz_be_shop" },
        { text = "Who was your best customer?", next = "lz_be_cust" },
        { text = "Lordaeron's old ways deserve to be remembered.", next = "lz_be_keep", fx = { align = { order = 1 } } },
        { text = "Lordaeron is gone. The Forsaken should leave it behind.", next = "lz_be_forget", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    lz_be_shop = {
      lines = { { id = "lzbs_default", text = "The walls are, I'm told, up in the ruins above our heads. I climbed up once, the first winter after we woke, and the blue door was still there, peeling, with a Scourge footprint in the middle of it. I left it where it was, because some things should be remembered at their best." } },
      choices = {
        { text = "That must have been hard to see.", next = "BACK", reply = "Hard, yes, but I'd already lost my pulse, so a door seemed a small thing.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    lz_be_cust = {
      lines = { { id = "lzbc_default", text = "A baroness from the Lordamere shore, who bought blue ribbon by the furlong and never once paid on time. I forgave her every debt, because she had the loveliest laugh in the Capital, and I've looked for her among the Forsaken ever since without much hope." } },
      choices = {
        { text = "Perhaps she's still out there somewhere.", next = "BACK", reply = "Perhaps, and if she is, there's a ribbon under my counter with her name on it." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    lz_be_keep = {
      lines = { { id = "lzbk_default", text = "My friend, that is why every shirt on this table is blue. The apothecaries can keep their grey and their green, and I'll keep a little of Lordaeron alive by the yard, at a very fair price." } },
      choices = {
        { text = "Long may it last, Luca.", next = "BACK", reply = "Long, yes, and a good deal longer than the shirts.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    lz_be_forget = {
      lines = { { id = "lzbf_default", text = "Forget it! You sound like the apothecaries, who'd have us all in grey smocks with never a button out of place. Lordaeron may be dead, but I'll not pretend I never had a blue door, not for them or for anyone." } },
      choices = {
        { text = "Fair enough. Keep your blue door.", next = "BACK", reply = "I intend to, my friend, in here, where the Scourge can't scuff it." },
        { text = "Let's change the subject.", next = "BACK" },
      },
    },
    fl = {
      lines = { { id = "fl_default", text = "Am I? Forgive me, but I've spent all day among faded grey and canal green, and then you walk in, and suddenly I remember what a summer sky over Lordaeron looked like. I'd wrap you in Capital blue myself, if it weren't so terrible for business." } },
      choices = {
        { text = "A merchant should tell a buyer when a colour won't suit them.", next = "BACK", reply = "I do, every time, and they're cross with me for a week. Then they thank me.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell them the green if they'll pay. Their taste isn't your trouble.", next = "BACK", reply = "Green! You wound me. I would rather close the stall than sell a man canal green.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Then I'll take the compliment, and pay full price.", next = "fl_yes", fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "luca_fl_yes" }, clear = { "luca_fl_no" } } } },
        { text = "Your heart doesn't even beat, Luca. What's all this?", next = "fl_pulse" },
        { text = "We're both dead, Luca. Isn't this a little forward?", next = "fl_dead", when = { race = "Scourge" } },
        { text = "Admiring my blue again, Luca?", next = "fl_yes", when = { race = "Troll" }, fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "luca_fl_yes" }, clear = { "luca_fl_no" } } }, reply = "Admiring it, coveting it, and writing very bad poems about it in the stockroom, yes." },
        { text = "Kind words, but I'm only here to browse.", next = "BACK", fx = { trait = { reserved = 1 }, npcFlag = { set = { "luca_fl_no" }, clear = { "luca_fl_yes" } } }, reply = "Browse away, my friend, and I'll keep my poetry to the price tags." },
        { text = "Save the patter for paying customers, Luca.", next = "BACK", fx = { trait = { stern = 1 }, npcFlag = { set = { "luca_fl_no", "luca_fl_rebuff" }, clear = { "luca_fl_yes" } } }, reply = "Ouch! Straight between the ribs, and I've precious few left. The patter goes back in its box." },
      },
    },
    fl_pulse = {
      lines = { { id = "flp_default", text = "It hasn't beaten since the Plague, my friend, so you can be quite sure it isn't racing now. I simply have an eye for lovely things, and I've never seen the harm in saying so out loud, since the dead have so little else to say that's pleasant." } },
      choices = {
        { text = "Then say it as often as you like.", next = "fl_yes", fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "luca_fl_yes" }, clear = { "luca_fl_no" } } } },
        { text = "I'd rather you kept your eye on the stock.", next = "BACK", fx = { trait = { reserved = 1 }, npcFlag = { set = { "luca_fl_no" }, clear = { "luca_fl_yes" } } }, reply = "As you wish. The stock has never once complained about being looked at." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    fl_dead = {
      lines = { { id = "fld_default", text = "Forward? My dear, we've both been buried once already, and I see no reason to waste what time we've got left on modesty. Besides, you've kept your looks far better than most of us, and that deserves celebrating in blue." } },
      choices = {
        { text = "Then I'll take that as a compliment.", next = "fl_yes", fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "luca_fl_yes" }, clear = { "luca_fl_no" } } } },
        { text = "Let's leave the celebrating to the living, Luca.", next = "BACK", fx = { trait = { reserved = 1 }, npcFlag = { set = { "luca_fl_no" }, clear = { "luca_fl_yes" } } }, reply = "The living never celebrate anything properly, but as you like." },
      },
    },
    fl_yes = {
      lines = { { id = "fly_default", text = "Then we have an understanding, and the best of the midnight blue will sit under my counter with your name on it. Do come by often, because a merchant needs something lovely to look at between customers, and the canal does not qualify." } },
      choices = {
        { text = "I'll be back, Luca.", next = "BACK", reply = "I'll be here, among the blue, counting the hours. Well, the minutes, mostly." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Alessandro Luca, purveyor of Blue Moon odds and ends. Shirts, trinkets and small comforts, all in blue, because grey is the colour of the dead and green is the colour of the canals, and I am tired of both." },
        { id = "h_woman", when = { gender = "female" }, text = "Madam, you've an eye for colour, I can tell, and blue would suit you beautifully, whatever the state of your complexion." },
      },
      again = {
        { id = "h_again", text = "Something else catch your eye? Everything here is blue, so it's an easy choice." },
        { id = "h_again2", text = "More questions, my friend? Ask away; talk is free, though the shirts are not." },
      },
      choices = {
        { text = "Why only blue?", next = "blue" },
        { text = "What did you sell before the Plague, Luca?", next = "lz_before" },
        { text = "Isn't blue just blue?", next = "shades" },
        { text = "I'd not have guessed many folk buy this sort of thing.", next = "buyers" },
        { text = "I'm already blue, Luca.", next = "troll", when = { race = "Troll" } },
        { text = "Some of this looks rather purple to me.", next = "purple", when = { class = "MAGE" } },
        { text = "Show me your wares.", next = "BUSINESS" },
        { text = "You're very attentive today, Luca.", next = "fl", when = { flirt = true, ["not"] = { npcFlagBefore = "luca_fl_rebuff" } } },
        { text = "Good day, Luca.", next = "END" },
      },
    },
    blue = {
      lines = { { id = "bl_default", text = "The sky over Lordaeron was blue, once, on a good summer day, and we can't see it from down here. So I sell a little bit of it by the yard, and people pay surprisingly well for a reminder." } },
      choices = {
        { text = "It's a kind thing to sell, Luca.", next = "BACK", reply = "Kind, perhaps, and profitable, which is the happiest combination I know. Take a yard, and think of summer.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Selling nostalgia to the dead. Clever business.", next = "BACK", reply = "Clever, yes, and I'll take that as a compliment. The dead pay for memories more readily than for bread.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    shades = {
      lines = { { id = "sh_default", text = "Just blue! My friend, you wound me. There's Lordamere blue, which is grey with ambition, and Capital blue, which the old guard wore on parade, and a little midnight blue I keep under the counter for customers with real taste." } },
      choices = {
        { text = "And green? What's wrong with green?", next = "shades_green" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    shades_green = {
      lines = { { id = "sg_default", text = "Green is the canals, and the apothecaries' bottles, and the plague cauldrons out in the fields, and I won't have it on my table. A customer once asked for a green scarf, and I sent him to the tailor with my compliments and my deepest sympathy." } },
      choices = {
        { text = "Then tell me, what colour suits me?", next = "shades_me" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    shades_me = {
      lines = { { id = "sm_default", text = "Ah, now that depends on you, my friend, so let me ask you a question in return. When you think of a good sky, a sky worth remembering, what colour is it?" } },
      choices = {
        { text = "Lordaeron blue, on a summer morning.", next = "shades_blue", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Red, like the dust over Durotar.", next = "shades_red", fx = { trait = { proud = 1 } } },
        { text = "Grey. I've never trusted a cheerful sky.", next = "shades_grey", fx = { trait = { skeptical = 1 } } },
      },
    },
    shades_blue = {
      lines = { { id = "sb_default", text = "Then you and I understand each other perfectly, and you're welcome at my table whenever you like. Capital blue, I think, with a little silver at the cuff." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    shades_red = {
      lines = { { id = "sr_default", text = "Red! Well, I don't sell it, but I can respect a person who knows their own sky. A deep blue sets off red beautifully, so we needn't quarrel." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    shades_grey = {
      lines = { { id = "sy_default", text = "A grey sky! My friend, you've lived in this city too long, or not long enough. Midnight blue, then, which is as close to gloom as I'm willing to sell." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    buyers = {
      lines = { { id = "bu_default", text = "The dead who want to feel dressed, the living who want a souvenir of the Undercity, and the occasional goblin who wants to buy my whole stock and sell it in Booty Bay. I tell the goblins no, because some things are art." } },
      choices = {
        { text = "Art, Luca. They are only shirts.", next = "BACK", reply = "Only shirts, {g:he|she} says! You may leave, and take your colourless soul with you.", fx = { align = { honor = -1 } } },
        { text = "Good. Some things shouldn't be for sale.", next = "BACK", reply = "Exactly so, and the goblins can find their own sky to sell. Mine stays in the Undercity.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    troll = {
      lines = { { id = "tr_default", text = "You are, and it's the finest advertisement I've ever had, so please stand near the table for a while. If anyone asks, tell them it's my Sen'jin blue, and that it's only available in very limited quantities." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    purple = {
      lines = { { id = "pu_default", text = "Purple! That is a violet-tinged Capital blue, my friend, and the only purple in this city belongs to Dalaran, which is a pile of rubble behind a magic wall. I'll thank you not to say that word near the merchandise." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "I don't know, my friend, but I'll wager there's a blue version of it somewhere, and that it's nicer than the original." } },
  },
}

---------------------------------------------------------------------------
-- Ophelia Montague: banker, cool and amused.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_omontague", id = TODO_NPC("Ophelia Montague"), name = "Ophelia Montague", title = "Banker",
  bible = "bibles/uc_omontague.md", role = "banker", tier = "service",
  communities = { "undercity" }, temper = { "cool", "wry" }, values = { "precise", "discreet" },
  notices = { "race", "class" },
  impression = {
    first = "She treats a secret the way other bankers treat gold.",
    third = "{name} met Ophelia Montague, a banker of the Undercity.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Good evening. Your vault is ready, and I've taken the liberty of forgetting everything you told me last time." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Your vault, and nothing more. I keep secrets for those I trust, and I keep receipts for the rest." },
    { id = "g_default", text = "Good evening. Your vault, I presume, and not my life story?" },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back. Your vault hasn't moved, I promise you, although nothing else in this city stays put." },
    { id = "g_regular", when = { timesTalked = { min = 4 } }, text = "Ah, you again. I've begun to know you by what you deposit, which is far more revealing than a face." },
  },

  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Do mind your horns on the vault door. The last tauren took a chip out of the lintel, and William still hasn't forgiven him." },
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "A rogue at the bank. You'll want to look at the locks, I expect, and I'll want to watch you looking." },
  },

  start = "hello",
  nodes = {
    om_heirs = {
      lines = {
        { id = "omh_default", text = "It waits, as everything here does. I keep it sealed for a year and a day, which is the old Lordaeron custom, and then I open it with William as witness and read whatever instructions the owner left. Most leave none, which tells you a great deal about how the dead expect to fare." },
      },
      choices = {
        { text = "And if they left no instructions?", next = "om_he_none" },
        { text = "Has anyone ever come back for a sealed vault?", next = "om_he_back" },
        { text = "Custom matters. The year and a day should be honoured.", next = "om_he_custom", fx = { align = { order = 1 } } },
        { text = "A year is too long. Give it to whoever needs it now.", next = "om_he_now", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    om_he_none = {
      lines = {
        { id = "omhn_default", text = "Then the contents go to the Dark Lady's treasury, all but the letters, which I burn unread. I decided long ago that a stranger's last words aren't mine to keep, even for a banker." },
      },
      choices = {
        { text = "That's a kindness, Ophelia.", next = "BACK", reply = "Don't tell anyone, darling. It would ruin me.", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    om_he_back = {
      lines = {
        { id = "omhb_default", text = "Once, a Deathguard I'd entered in the ledger as fallen at Andorhal, who walked in after eleven months looking very much the worse for wear. He'd been taken by the Scourge and broken free again, and the first thing he asked for was his pipe." },
      },
      choices = {
        { text = "I hope you'd kept his pipe safe.", next = "BACK", reply = "Polished, even. William insisted.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    om_he_custom = {
      lines = {
        { id = "omhc_default", text = "Quite right, and I'm glad someone still says so. The plague took our kings and our churches and our names, but it didn't take the year and a day, and I intend to keep it until the vaults fall in." },
      },
      choices = {
        { text = "Keep it, then.", next = "BACK", reply = "Oh, I shall, with the same stubbornness I keep everything else." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    om_he_now = {
      lines = {
        { id = "omhw_default", text = "Spoken like someone who has never been mistaken for dead. You'd change your mind quickly enough if you came back from Andorhal and found your pipe in somebody else's mouth." },
      },
      choices = {
        { text = "That's a fair point, Ophelia.", next = "BACK", reply = "I'm a banker, darling. All my points are fair, and most of them are sharp." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w3_fees = {
      lines = {
        { id = "w3_fees_1", text = "We pay none and we charge none, only a fee for the space, since every box in these vaults takes a slice of what used to be a crypt. You'd be surprised how many Forsaken pay a year in advance, as if they've lost the habit of expecting to be here next month." },
      },
      choices = {
        { text = "What's the largest deposit you've taken?", next = "w3_largest" },
        { text = "That's a sad thing to notice about people.", next = "BACK", reply = "Banking is the art of noticing sad things about people and keeping them to oneself. I'm very good at it." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w3_largest = {
      lines = {
        { id = "w3_largest_1", text = "By weight, an orc who deposited forty-one axes taken off the Scarlet Crusade and asked us to hold them until he'd collected fifty. By value, I couldn't possibly say, but by weight the axes win, and they took two abominations to carry down." },
      },
      choices = {
        { text = "Has he reached fifty yet?", next = "BACK", reply = "Forty-seven, as of Tuesday. William and I have a wager on whether he lives to finish." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Ophelia Montague, of the bank. I keep the vaults with William, and before you ask, yes, we share a name, and no, I'm not going to tell you what else we share." },
        { id = "h_scourge", when = { race = "Scourge" }, text = "One of ours. Half the Forsaken who come to my counter have nothing in the vault from before, and the other half have nothing else, and I never ask which you are." },
      },
      again = {
        { id = "h_again", text = "Anything else? I've a ledger that's begging to be balanced, and the dead keep dreadful accounts." },
        { id = "h_again2", text = "Go on. Whatever you ask, I'll keep as carefully as the vaults, and twice as quietly." },
      },
      choices = {
        { text = "What happens to a vault when its owner dies for good?", next = "om_heirs" },
        { text = "Are you and William related?", next = "william" },
        { text = "Your vaults must hold some strange things.", next = "strange" },
        { text = "What do the dead bother to keep?", next = "keep" },
        { text = "These locks wouldn't stop me for long.", next = "locks", when = { class = "ROGUE" } },
        { text = "Open my vault.", next = "BUSINESS" },
        { text = "Does the bank charge the dead interest?", next = "w3_fees" },
        { text = "Good evening, Ophelia.", next = "END" },
      },
    },
    william = {
      lines = { { id = "wi_default", text = "Everyone asks that, and William and I agreed long ago that it's more fun not to say. Brother, cousin, husband, perfect stranger, it hardly matters after a plague, does it?" } },
      choices = {
        { text = "Family should still matter, even after death.", next = "BACK", reply = "Should it? Then William would be terribly pleased with you. I'll tell him you said so.", fx = { align = { light = 1 } } },
        { text = "It doesn't. Death made us all strangers.", next = "BACK", reply = "Strangers, perhaps, but very good company. William and I have done rather well out of it.", fx = { align = { light = -1 } } },
        { text = "I'll ask William, then.", next = "william_ask" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    william_ask = {
      lines = { { id = "wa_default", text = "Please do, and tell me what he says, because he gives a different answer every time, and I keep a list. Last month I was his aunt, which I thought was rather unkind of him." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    strange = {
      lines = { { id = "st_default", text = "A wedding dress, folded very carefully, and nothing else in the box. The owner comes in once a month to look at it, and leaves without saying a word, and I've never once asked." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },

    keep = {
      lines = { { id = "ke_default", text = "Not gold, mostly, since gold is easy to come by when you don't need to eat. They keep keys to houses that burned, letters they can't bring themselves to read, and once a single child's shoe, which I'll admit I filed rather quickly." } },
      choices = {
        { text = "And what do you keep, Ophelia?", next = "keep_her" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    keep_her = {
      lines = { { id = "kh_default", text = "My own counsel, and a good deal of other people's. But you've turned the question round very neatly, so let me turn it back: if you could keep only one thing from before, what would it be?" } },
      choices = {
        { text = "A letter from someone I loved.", next = "keep_letter", fx = { trait = { kind = 1 }, affinity = 1 } },
        { text = "My blade. Memories don't keep you alive.", next = "keep_blade", fx = { trait = { stern = 1 } } },
        { text = "Nothing. I'd rather travel light.", next = "keep_nothing", fx = { trait = { skeptical = 1 } } },
        { text = "I don't remember what I had before.", next = "keep_forgot", when = { race = "Scourge" }, fx = { affinity = 1 } },
      },
    },
    keep_letter = {
      lines = { { id = "kl_default", text = "A sensible choice, and a common one. Letters weigh nothing and cost nothing to store, and they're the only deposits I've ever seen anyone weep over." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    keep_blade = {
      lines = { { id = "kb_default", text = "Practical of you, and I'd guessed as much from the look of your deposits. Still, you'd be surprised how many soldiers keep a lock of hair behind the swords." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    keep_nothing = {
      lines = { { id = "kn_default", text = "Then you're a poor customer for a bank, and probably a happier person than most of mine. I'll not hold it against you." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    keep_forgot = {
      lines = { { id = "kf_default", text = "Then you've a clean vault and a clean slate, and that's a rare thing in the Undercity. If anything ever comes back to you, bring it here, and I'll keep it safe until you're ready for it." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },

    locks = {
      lines = { { id = "lo_default", text = "I'm sure they wouldn't, and that's why the locks aren't what keeps the vaults. The Dark Lady's Deathstalkers know every name on my ledger, and none of them has a sense of humour about it." } },
      choices = {
        { text = "Then I'll keep my hands where you can see them.", next = "BACK", reply = "Wise, very wise, and they'll be glad of the exercise if you don't. Shall we discuss your account?", fx = { align = { order = 1 } } },
        { text = "Every vault has a weakness, Ophelia. Even yours.", next = "BACK", reply = "Every vault does, darling, and mine is that the Deathstalkers find you first. Do try it, I could use the entertainment.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Not a thing I keep in the vaults, and so not a thing I know. If I did know, of course, I wouldn't tell you." } },
  },
}

---------------------------------------------------------------------------
-- Graham Van Talen: engineering trainer, a Forsaken who loves explosives a little too much.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_vantalen", id = TODO_NPC("Graham Van Talen"), name = "Graham Van Talen", title = "Engineering Trainer",
  bible = "bibles/uc_vantalen.md", role = "trainer", tier = "service",
  communities = { "undercity" }, temper = { "eager", "scattered" }, values = { "curious" },
  notices = { "craft", "race" },
  impression = {
    first = "He is still building the clockwork dragonling that cost him two fingers.",
    third = "{name} met Graham Van Talen, the Undercity's engineering trainer.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You again! Mind the left, that's still live. No, come in, I've finally got the dragonling's wing to flap." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Stay right where you are, on that flagstone. I've wired the rest of the floor, and I'm in no mood to warn you twice." },
    { id = "g_default", text = "Careful where you step! No, the other way; that one's live." },
    { id = "g_back", when = { metBefore = true }, text = "You're back, wonderful! I've just about finished something that will either impress you or remove the eyebrows you've got left." },
    { id = "g_scourge", when = { race = "Scourge" }, text = "Come in, come in! You've no eyebrows to lose, which makes you my favourite sort of visitor." },
  },

  notice = {
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "An engineer! I can smell the blasting powder on you, and I mean that as the highest compliment." },
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "Your people blow things up very well, I'm told, though rather less precisely than the goblins." },
  },

  start = "hello",
  nodes = {
    gv_apoth = {
      lines = {
        { id = "gva_default", narr = "His grin falters for the first time.", text = "They did, once. A fellow from the Apothecary Society wanted a brass sprayer that would throw a fine mist forty yards on a still day, and I built it, because it was a lovely problem. It was only afterwards that I wondered what they meant to put in the tank." },
      },
      choices = {
        { text = "Did you ever find out?", next = "gv_ap_found" },
        { text = "What made it such a lovely problem?", next = "gv_ap_problem" },
        { text = "Some weapons shouldn't be built, Graham, however clever they are.", next = "gv_ap_light", fx = { align = { light = 1 } } },
        { text = "Plague is just another weapon. The Scourge used it first.", next = "gv_ap_dark", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    gv_ap_found = {
      lines = {
        { id = "gvaf_default", text = "I asked, and the apothecary smiled at me in a way I didn't care for, and said it was for the Scourge. I'm choosing to believe him, mostly because I don't know what I'd do if I didn't." },
      },
      choices = {
        { text = "Let's hope he told the truth.", next = "BACK", reply = "Let's. I've gone back to dragonlings, which only ever hurt me." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    gv_ap_problem = {
      lines = {
        { id = "gvap_default", text = "A mist wants to be a cloud, and a cloud wants to drift, so keeping it low and even over forty yards means fighting the very air. I solved it with a spinning baffle and a bellows the size of a pig, and I'm still proud of it, which is the troubling part." },
      },
      choices = {
        { text = "It does sound ingenious.", next = "BACK", reply = "It was! It is. I only wish it had been for watering crops.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    gv_ap_light = {
      lines = {
        { id = "gval_default", text = "You sound like Franklin, and Franklin is usually right, which is the most irritating thing about him. I've told the Society I'm far too busy for any more of their commissions, and so far they've believed me." },
      },
      choices = {
        { text = "Stay too busy, Graham.", next = "BACK", reply = "I'll build something enormous and noisy to prove it!", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    gv_ap_dark = {
      lines = {
        { id = "gvad_default", text = "That's what the apothecary said, nearly word for word, and it sounded more convincing coming from him. Still, the Scourge doesn't breathe, and I can't help noticing that a mist only troubles things that do." },
      },
      choices = {
        { text = "Then let them aim it at the Scarlets.", next = "BACK", reply = "I'll leave the aiming to the Society. I only make the nozzles." },
        { text = "I'd rather talk about something else.", next = "BACK" },
      },
    },
    w3_students = {
      lines = {
        { id = "w3_students_1", text = "Forsaken, mostly, and they're wonderful, because they've usually lost a finger already and so they aren't frightened of losing another. Now and then an orc comes down from the zeppelin wanting to know how to make a bigger bomb, and I always say yes, and then we talk about fuses for three hours." },
        { id = "w3_students_2", when = { race = { "Orc", "Troll", "Tauren" } }, text = "Forsaken mostly, and the odd one of you living folk from the zeppelin, which I adore, because you've all still got your eyebrows and you look so surprised when you lose them. Stay a while and I'll show you!" },
      },
      choices = {
        { text = "Three hours on fuses seems a lot.", next = "w3_fuses" },
        { text = "Your students sound braver than they should be.", next = "BACK", reply = "Bravery is just ignorance with good timing, and I teach the timing!" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w3_fuses = {
      lines = {
        { id = "w3_fuses_1", text = "It isn't nearly enough! The fuse is the whole conversation between you and the bang, and if you get the fuse wrong, the bang has the last word. Franklin says I should have a sign about it, and I would, if I could stop setting fire to the signs." },
      },
      choices = {
        { text = "Fair point. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Graham Van Talen, engineer. I teach anyone who isn't afraid of a loud noise how to make one, and the Forsaken make excellent students, since we can't go deaf twice." },
        { id = "h_notengineer", when = { ["not"] = { profession = "Engineering" } }, text = "You're not an engineer, are you? Pity. Still, mind the bench, it's just been varnished, and the varnish is flammable." },
      },
      again = {
        { id = "h_again", text = "What else? I've got a fuse burning, but it's a long one." },
        { id = "h_again2", text = "Go on, ask! I can see a question burning on your face like a short fuse." },
        { id = "h_again3", text = "Where was I? Oh, yes, you were asking things, and I was answering them. Carry on!" },
      },
      choices = {
        { text = "An engineer should test his own devices before selling them.", next = "BACK", reply = "That's how I lost the fingers, and I'd do it again. Mostly.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Let the customer test it. That's what the warranty's for.", next = "BACK", reply = "We don't offer a warranty down here, friend, for exactly that reason.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do the Royal Apothecaries ever ask you to build things?", next = "gv_apoth" },
        { text = "Have you ever had an accident at that bench?", next = "fingers" },
        { text = "Why do the dead need engineers?", next = "dead" },
        { text = "What does Franklin next door think of you?", next = "franklin" },
        { text = "Gnomish or goblin engineering, Graham?", next = "school", when = { profession = { name = "Engineering", min = 200 } } },
        { text = "Why not just use magic to blow things up?", next = "magic", when = { class = "MAGE" } },
        { text = "Teach me engineering.", next = "BUSINESS", when = { profession = "Engineering" } },
        { text = "Who comes to you to learn engineering?", next = "w3_students" },
        { text = "I'll leave before something explodes.", next = "END" },
      },
    },
    fingers = {
      lines = { { id = "fi_default", text = "Once, with a clockwork dragonling I was building for a nephew before the plague, and it cost me two fingers. It worked, for a moment, and then it worked rather too well, and I've been trying to build a better one ever since." } },
      choices = {
        { text = "How is the new one coming along?", next = "dragonling" },
        { text = "Some things are worth losing a finger for.", next = "BACK", reply = "There! Somebody understands. I'll name the next dragonling after you, if it doesn't take a finger.", fx = { align = { order = -1 } } },
        { text = "Next time, follow the schematics exactly.", next = "BACK", reply = "Schematics are for engineers who never want to be surprised, and where's the joy in that? I'll keep my fingers crossed, what's left of them.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    dragonling = {
      lines = { { id = "dg_default", text = "Number seven is under that sheet, and it very nearly flaps! Number six flapped beautifully, then set fire to the sheet, and Franklin's awning, and a little bit of Franklin, though he's being very dramatic about it." } },
      choices = {
        { text = "Who's it for, now your nephew's gone?", next = "dragonling_who" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    dragonling_who = {
      big = true,
      lines = { { id = "dw_default", text = "I hadn't really thought about it, which is the sort of thing Franklin says I never do. I suppose it's for whoever's standing nearby when it finally works, and I do hope they enjoy a bit of smoke. Tell me, are you the sort who runs toward a bang, or away from it?" } },
      choices = {
        { text = "Toward it, always. That's where the fun is.", next = "bang_toward", fx = { trait = { brave = 1 }, affinity = 1 } },
        { text = "Away, and quickly, with my head down.", next = "bang_away", fx = { trait = { cautious = 1 } } },
        { text = "Depends who's holding the match.", next = "bang_match", fx = { trait = { witty = 1 } } },
      },
    },
    bang_toward = {
      lines = { { id = "bt_default", text = "Wonderful! Then you're welcome at my bench any time, though I'll ask you to sign something first for Franklin's peace of mind. He keeps a tally on his wall of people like us." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    bang_away = {
      lines = { { id = "ba_default", text = "Sensible, and you'll keep all your fingers, which I can't fault. You'll be a very dull engineer, mind, but a very complete one." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    bang_match = {
      lines = { { id = "bm_default", text = "Ha! If it's me, run, and if it's Franklin, there won't be a bang at all, because he'll have checked the powder twice and decided against it." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },

    dead = {
      lines = { { id = "de_default", text = "For the same reason the living do: the Scourge outnumbers us, and a well-placed explosive evens the odds. The Deathguard in Brill buy my dynamite by the crate, and they never complain about the noise." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    franklin = {
      lines = { { id = "fr_default", text = "That I'm going to blow us both up, and he's been saying it for six years, which shows remarkable faith in my work when you think about it. He's a dear pessimist, and he sells the driest powder in Lordaeron, so I forgive him everything." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    school = {
      lines = { { id = "sc_default", text = "Oh, don't make me choose! The gnomes are clever and careful and terribly smug about it, and the goblins are reckless and brilliant and terribly cheap about it. I'd say goblin, but only because a gnome would never let me near the good parts." } },
      choices = {
        { text = "Gnomish. Precision wins in the end.", next = "BACK", reply = "Precision! Oh, a gnomish soul, and I'll not hold it against you. I'll lend you my calipers sometime.", fx = { align = { order = 1 } } },
        { text = "Goblin. Bigger bangs, fewer rules.", next = "BACK", reply = "A goblin heart! You'll go far and lose eyebrows doing it. I'll keep a spare pair for you.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    magic = {
      lines = { { id = "ma_default", text = "Because your fireball is gone the moment you've cast it, and my dynamite sits in a crate in Brill for months, waiting patiently for the right Scourge. Besides, anyone can say a word and make a flame, but it takes real love to build one by hand." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "No idea, but if you can show me how it works, I can probably make it explode. That's not a threat, mind, it's an offer." } },
  },
}

---------------------------------------------------------------------------
-- Franklin Lloyd: engineering supplies, gloomy salesman.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_flloyd", id = TODO_NPC("Franklin Lloyd"), name = "Franklin Lloyd", title = "Engineering Supplies",
  bible = "bibles/uc_flloyd.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "gloomy", "dry" }, values = { "practical" },
  notices = { "craft" },
  impression = {
    first = "He keeps a calm chalk tally of customers who never came back.",
    third = "{name} met Franklin Lloyd, who sells engineering supplies in the Undercity.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, a customer who keeps coming back! I've wiped your name off the other tally entirely." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Coin first, then powder. I've chalked you up as a slow payer, and the chalk doesn't lie." },
    { id = "g_default", text = "Blasting powder, bolts, copper tubes. Whatever you're building, I hope it works better than Graham's." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Still in one piece, I see, which puts you ahead of most of my customers." },
    { id = "g_regular", when = { timesTalked = { min = 4 } }, text = "You again, and with all your fingers, too. I may stop saving you a space on my wall of customers who never came back." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "Yes, I'm open. Explosions don't keep shop hours, so I gave up keeping them myself." },
  },

  notice = {
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "Another engineer. You'll be wanting blasting powder, I expect. Everyone does, sooner or later." },
  },

  start = "hello",
  nodes = {
    fy_thief = {
      lines = {
        { id = "fyt_default", text = "Twice, and both times from the Rogues' Quarter, which you'd think would teach them better manners. The first lad grabbed a sack of blasting powder in each hand and ran, and the second one took the sacks I'd filled with sawdust for exactly that sort of lad." },
      },
      choices = {
        { text = "What happened to the first thief?", next = "fy_th_first" },
        { text = "You keep sacks of sawdust for thieves?", next = "fy_th_decoy" },
        { text = "You should have handed them both to the Deathstalkers.", next = "fy_th_law", fx = { align = { order = 1 } } },
        { text = "A shopkeeper settles his own scores. Good for you.", next = "fy_th_self", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    fy_th_first = {
      lines = {
        { id = "fytf_default", text = "He ran straight past Graham's bench while Graham was testing a fuse, and I'll leave you to imagine the rest. I put a mark on the wall for him, though I'm still not sure he counts as a customer." },
      },
      choices = {
        { text = "That's one way to stop a thief.", next = "BACK", reply = "It's the only way Graham's ever stopped anything.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    fy_th_decoy = {
      lines = {
        { id = "fytd_default", text = "Two of them, on the bottom shelf by the door, where a man in a hurry reaches first. They're labelled in very large letters, because a thief who can read deserves a little warning, and one who can't deserves the sawdust." },
      },
      choices = {
        { text = "That's clever, Franklin.", next = "BACK", reply = "Careful is all it is. Clever is Graham's department, and look at his hands.", fx = { affinity = 1 } },
        { text = "I'd rather talk about something else.", next = "BACK" },
      },
    },
    fy_th_law = {
      lines = {
        { id = "fytl_default", text = "I did, the second time, and they were very polite and very thorough, and I never saw the fellow again. I've wondered since whether that was justice or something worse, but my powder's still on the shelf, so I suppose I've decided." },
      },
      choices = {
        { text = "The law is the law, Franklin.", next = "BACK", reply = "So it is, and down here the law doesn't blink." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    fy_th_self = {
      lines = {
        { id = "fyts_default", text = "Well, I didn't settle anything; the sawdust did. But I'll grant you there's a satisfaction in watching a man open a stolen sack and find out exactly what you thought of him." },
      },
      choices = {
        { text = "That's the sweetest sort of revenge.", next = "BACK", reply = "And the cheapest, which matters to a merchant.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w3_leftover = {
      lines = {
        { id = "w3_leftover_1", text = "Their kin bring it back, sometimes, in the same sack I sold it in, and I buy it back for half, because I'd rather it sat on my shelf than in somebody's cellar. Then I rub out their mark on the wall and make a new one, slightly larger, and that's the end of it." },
      },
      choices = {
        { text = "That's thoughtful, in a grim way.", next = "BACK", reply = "Grim's the only way I know how to be thoughtful. Graham does cheerful, and look where it's got his fingers." },
        { text = "Do you check the powder they bring?", next = "w3_check" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w3_check = {
      lines = {
        { id = "w3_check_1", text = "Every grain, because a man who knew he'd never come back might have mixed something into it out of spite. It's happened once, a Syndicate fellow's widow with a bag of powder cut with ground glass, and I sent her to the Deathguard in the same sack." },
      },
      choices = {
        { text = "Good riddance. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Franklin Lloyd. I sell engineering supplies, and I keep the shop right next to Graham's, which is either very convenient or very foolish, depending on the day." },
        { id = "h_eng", when = { profession = "Engineering" }, text = "An engineer, so you'll know to keep your powder dry and your bench clear. Graham knows it too; he simply doesn't believe it applies to him." },
      },
      again = {
        { id = "h_again", text = "Anything else? I'll be here until the next explosion, and so will the wall." },
        { id = "h_again2", text = "Go on. I've nowhere to be, and if Graham's fuse is as long as he says, neither have you." },
      },
      choices = {
        { text = "Sell good powder, even if cheaper stuff would turn more profit.", next = "BACK", reply = "Bad powder kills the customer, and dead customers don't come back. Well, rarely.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Cut the powder with sand. Nobody can tell until it's lit.", next = "BACK", reply = "They can tell when it doesn't go off, and they come looking for me after.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Has anyone ever tried to rob your shop?", next = "fy_thief" },
        { text = "Does Graham worry you?", next = "graham" },
        { text = "Your supplies must come from a long way off.", next = "supplies" },
        { text = "What are those chalk marks on the wall?", next = "tally" },
        { text = "Any advice for a fellow engineer?", next = "advice", when = { profession = "Engineering" } },
        { text = "I've died more times than I can count, Franklin.", next = "deaths", when = { deaths = { min = 25 } } },
        { text = "Show me your wares.", next = "BUSINESS" },
        { text = "What happens to powder whose owner never comes back?", next = "w3_leftover" },
        { text = "Goodbye, Franklin.", next = "END" },
      },
    },
    graham = {
      lines = { { id = "gr_default", text = "Every day for six years, and I've made my peace with it. If he blows up the quarter, at least I won't have to listen to him talk about dragonlings anymore." } },
      choices = {
        { text = "Then move your shop somewhere safer.", next = "BACK", reply = "Safer from Graham? There's no such thing in the whole of the Undercity, friend. I'll keep the shop and my eyebrows close.", fx = { align = { order = 1 } } },
        { text = "Safe is dull, Franklin. Stay where the sparks are.", next = "BACK", reply = "Spoken like one of Graham's students, and I'll be the one sweeping up after you. Mind the sparks.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    supplies = {
      lines = { { id = "su_default", text = "Goblins, mostly, through Ratchet and the zeppelin. They charge too much and ask too few questions, which is about the right balance for this city." } },
      choices = {
        { text = "And the blasting powder?", next = "powder" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    powder = {
      lines = { { id = "po_default", text = "The powder is the one thing I'm fussy about, because the barrels sweat in the zeppelin's hold and come down here half damp. I dry every one on the rack myself, a scoop at a time, and anyone who sells you wet powder is selling you a funeral that won't even go off properly." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },

    tally = {
      lines = { { id = "ta_default", text = "One mark for every customer who bought blasting powder and never came back for more. I don't assume the worst, you understand, but I've yet to be pleasantly surprised." } },
      choices = {
        { text = "That's a grim thing to keep.", next = "tally_grim" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    tally_grim = {
      lines = { { id = "tg_default", text = "It's honest, which is more than you can say for most ledgers in this city. Now, since you're a customer, and I like to know which part of the wall to save for you, what is it you're building?" } },
      choices = {
        { text = "Something small and careful. I read the instructions.", next = "tally_careful", fx = { trait = { cautious = 1 }, affinity = 1 } },
        { text = "Something very large and very loud.", next = "tally_loud", fx = { trait = { brave = 1 } } },
        { text = "That's my business, Franklin.", next = "tally_secret", fx = { trait = { discreet = 1 } } },
      },
    },
    tally_careful = {
      lines = { { id = "tc_default", text = "Instructions. I'd forgotten anyone still read those. I'll leave your bit of the wall blank a while longer, then, and that's as close to a compliment as I get." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    tally_loud = {
      lines = { { id = "tl_default", text = "That's what they all say, just before the wall gets another mark. Stand twice as far back as you think you need to, and then take one more step for me." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    tally_secret = {
      lines = { { id = "ts_default", text = "Fair enough. The ones who won't say tend to come back, in my experience, because they've thought about it long enough to be embarrassed." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    advice = {
      lines = { { id = "ad_default", text = "Buy twice what you need, stand twice as far back as you think, and never let Graham hold anything you've built. That last one I learned the expensive way, and I'm still sweeping it up." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    deaths = {
      lines = { { id = "dt_default", text = "Then you've the right attitude for this shop, and I'll not waste my breath on warnings, which suits me, since I haven't any breath. Just try not to do it near my shelves; the spirit healers don't mend copper tubing." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Never heard of it, and I don't care to, if it's anything Graham's interested in. Those things tend to end with me sweeping." } },
  },
}

---------------------------------------------------------------------------
-- Arthur Moore: leatherworking trainer, a tanner who works without a sense of smell.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_amoore", id = TODO_NPC("Arthur Moore"), name = "Arthur Moore", title = "Leatherworking Trainer",
  bible = "bibles/uc_amoore.md", role = "trainer", tier = "service",
  communities = { "undercity" }, temper = { "gruff", "dry" }, values = { "practical" },
  notices = { "craft", "race" },
  impression = {
    first = "He says death improved his trade, since he can't smell the tannery.",
    third = "{name} met Arthur Moore, the Undercity's leatherworking trainer.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back! I've a stack of cured hides on the left, set by for someone who knows their worth." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Hides on the left, tools on the right, and your hands in your pockets, if you please." },
    { id = "g_default", text = "Hides on the left, tools on the right, and don't touch either without asking." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Bring me anything worth tanning?" },
    { id = "g_skinner", when = { metBefore = true, profession = "Skinning" }, text = "Back again, and with a skinning knife on your belt. Let's hope you've been using it properly this time." },
  },

  notice = {
    { id = "n_lw", cat = "craft", when = { profession = { "Leatherworking", "Skinning" } },
      text = "You've been skinning, I can see it on your knife. Good clean cuts, too, or near enough." },
    { id = "n_living", cat = "race", when = { race = { "Orc", "Tauren", "Troll" } },
      text = "You'll want to breathe through your mouth in here. The living never get used to the smell, and I'm told it's quite something." },
  },

  start = "hello",
  nodes = {
    x3_tannery = {
      lines = {
        { id = "x3_tannery_1", text = "Down by the river below the bridge, where the water carried the stink away from the nobles and toward the poor, which is how a city decides where its tanners go. I had six vats, three apprentices and a bookkeeper who never got a column wrong, and I'm told he spends his evenings now shouting at the fighting pit." },
      },
      choices = {
        { text = "Andrew Hartwell kept your books?", next = "x3_tannery2" },
        { text = "Six vats by the river. Something else, Arthur.", next = "BACK" },
      },
    },
    x3_tannery2 = {
      lines = {
        { id = "x3_tannery2_1", text = "He did, for eleven years, and he could tell you to the copper what a bull hide cost us in a wet spring. He doesn't come round and I don't go to the pit, but we nod across the Trade Quarter, and once he sent me a note to say the old ledgers balanced to the very end, which I keep." },
      },
      choices = {
        { text = "A loyal bookkeeper. Something else.", next = "BACK" },
        { text = "Good day, Arthur.", next = "END" },
      },
    },
    x3_boots = {
      lines = {
        { id = "x3_boots_1", text = "A thick sole, a high cuff to keep a ghoul's teeth off the shin, and the seam on the outside of the foot, never the inside, where a dead man's foot rubs through without his knowing. The living can feel a blister coming and the dead can't, so I build the boot to do the feeling for them." },
      },
      choices = {
        { text = "How long does a pair last?", next = "x3_boots2" },
        { text = "A boot that does the feeling. Something else.", next = "BACK" },
      },
    },
    x3_boots2 = {
      lines = {
        { id = "x3_boots2_1", text = "A season at the Bulwark, two in Brill, and forever in the Royal Quarter, where nobody walks anywhere that matters. I'd rather make boots for the Bulwark, honestly, because a boot that comes back worn through has done its work, and that's the only praise leather ever gets." },
      },
      choices = {
        { text = "Worn through is praise. Something else, Arthur.", next = "BACK" },
        { text = "I'll wear mine out, then.", next = "BACK", reply = "Do that, and bring them back to me in pieces, and I'll cut you another pair from the same pattern.", fx = { trait = { brave = 1 } } },
      },
    },
    w3_dan = {
      lines = {
        { id = "w3_dan_1", text = "He cuts a decent strap and a poor seam, which is the right way round for a beginner, since straps keep armour on and seams only keep it handsome. I give him the jobs Gillian Moore sends over, and I check every one before it goes back." },
      },
      choices = {
        { text = "You sound proud of him.", next = "BACK", reply = "Don't you tell him so. A proud apprentice starts cutting corners, and then I'm sewing his mistakes at midnight." },
        { text = "What does he do wrong, mostly?", next = "w3_dan2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w3_dan2 = {
      lines = {
        { id = "w3_dan2_1", text = "He hurries the oiling, because it's dull, and a hide he's hurried creaks at the knee for a month. I made him wear a pair of his own boots round the quarter for a week, and he's not hurried one since." },
      },
      choices = {
        { text = "A good lesson. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Arthur Moore, leatherworker. I tanned hides in the capital for thirty years, and I'll tell you the truth, the worst part of the job was always the smell, and now I don't have that problem." },
        { id = "h_tauren", when = { race = "Tauren" }, text = "A tauren, in a leatherworker's shop. I'll not ask what you think of my work, since you're the only one in here who's ever been a cow's neighbour." },
      },
      again = {
        { id = "h_again", text = "Something else? These hides won't scrape themselves, and Dan's no help today." },
        { id = "h_again2", text = "Go on, then, but I'm working while you talk. A hide doesn't wait for conversation." },
      },
      choices = {
        { text = "A tanner shouldn't waste any part of a hide he's taken.", next = "BACK", reply = "Good. The beast gave it all, and the least we can do is use it.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Take the best strip and throw the rest in the canal.", next = "BACK", reply = "And that's why the canal smells as it does. I'd teach you otherwise.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "I'd guess you miss the smell of the tannery.", next = "smell" },
        { text = "What hides do you work now?", next = "hides" },
        { text = "Why do you keep running your thumb over that hide?", next = "thumb" },
        { text = "What do you think of Brisboise, the tailor?", next = "tailor" },
        { text = "I'm a druid. I wear a bear sometimes.", next = "druid", when = { class = "DRUID" } },
        { text = "Teach me leatherworking.", next = "BUSINESS", when = { profession = "Leatherworking" } },
        { text = "How is Dan Golthas getting on?", next = "w3_dan" },
        { text = "Where was your tannery, in the capital?", next = "x3_tannery" },
        { text = "What makes a good boot for a Deathguard?", next = "x3_boots" },
        { text = "Good day, Arthur.", next = "END" },
      },
    },
    smell = {
      lines = { { id = "sm_default", text = "Not the tannery, but I miss bread, and wet grass, and my wife's hair. Funny, the things you find you've lost when you can't smell them anymore." } },
      choices = {
        { text = "Hold on to those memories, Arthur.", next = "BACK", reply = "I'll try, though they're getting thin. My wife's hair is the hardest to keep, and I'd not let go of it for anything.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Better not to dwell on what's gone.", next = "BACK", reply = "You're right, I suppose, and that's what the Society tells us too. Still, I'll dwell a little, in the quiet.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hides = {
      lines = { { id = "hi_default", text = "Wolves from Tirisfal, bears from Silverpine, and the odd thing from the Plaguelands that I'd rather not name. The Deathguard need boots, and boots need leather, so the work's steady." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },

    thumb = {
      lines = { { id = "th_default", text = "Because I can't smell it, so I read it by hand instead. A good hide tells you how the beast lived and how it died, and a bad one tells you who skinned it, and it's usually some fool in a hurry." } },
      choices = {
        { text = "What does a bad skinner do wrong?", next = "thumb_bad" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    thumb_bad = {
      lines = { { id = "tb_default", text = "Saws at it like he's cutting firewood, and leaves holes I could put my fist through. Every hole's a boot that'll never get made, so think of a Deathguard with wet feet next time you're tempted to rush. Now, who taught you to skin, if anyone did?" } },
      choices = {
        { text = "Nobody. I learned by doing it badly.", next = "thumb_self", fx = { trait = { honest = 1 }, affinity = 1 } },
        { text = "A proper trainer, and I took my time.", next = "thumb_trained", fx = { trait = { patient = 1 } } },
        { text = "I don't skin. I leave that to others.", next = "thumb_none", fx = { trait = { proud = 1 } } },
      },
    },
    thumb_self = {
      lines = { { id = "ts_default", text = "That's how I learned too, and my old master took the cost of every ruined hide out of my wages. Honest answer, and I'll take it over a clever one." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    thumb_trained = {
      lines = { { id = "tt_default", text = "Good. Then you've no excuse, and I'll expect clean hides from you, and I'll know if they aren't." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    thumb_none = {
      lines = { { id = "tn_default", text = "Then you're wearing somebody else's work and never thanking them for it, like most folk. Mind you look after those boots, at least." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },

    tailor = {
      lines = { { id = "ta_default", text = "Bowen's a fine hand with a needle, I'll grant him that, and he knows it, too. But cloth's for people who don't expect to be hit, and down here, everyone ought to expect it." } },
      choices = {
        { text = "Leather's honest work. Cloth is for show.", next = "BACK", reply = "Ha! I'll tell Bowen you said that, and you'll have made an enemy for life. Leather keeps you alive.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "A city needs both, Arthur. Make peace with him.", next = "BACK", reply = "Peace with Bowen? He'd sooner sew his own mouth shut, and I'd almost pay to see it. I'll consider it.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    druid = {
      lines = { { id = "dr_default", text = "Do you, now? Then I'll keep the bearskins out of sight while you're in here, out of respect, and you'll do me the kindness of not turning into one near my racks." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Couldn't say. I know leather, and that's all I've ever needed to know, so ask me about a hide or ask somebody else." } },
  },
}

---------------------------------------------------------------------------
-- Bowen Brisboise: tailoring trainer, a fussy court tailor.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_brisboise", id = TODO_NPC("Bowen Brisboise"), name = "Bowen Brisboise", title = "Tailoring Trainer",
  bible = "bibles/uc_brisboise.md", role = "trainer", tier = "service",
  communities = { "undercity" }, temper = { "fussy", "proud" }, values = { "precise" },
  notices = { "craft", "gear", "class" },
  impression = {
    first = "He visibly winced at my clothes.",
    third = "{name} met Bowen Brisboise, the Undercity's tailoring trainer and a former court tailor.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, you've come back, and look at you, so much better turned out. My lessons are paying off." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh dear. It's you, and you're wearing that again. I really can't bear to look today." },
    { id = "g_default", text = "Oh dear. Oh dear, oh dear. Come in, and let's see what can be done." },
    { id = "g_back", when = { metBefore = true }, text = "You've returned, and your hem is still crooked. Some things never change." },
    { id = "g_mended", when = { metBefore = true, durability = { max = 0.3 } }, text = "Oh, my dear, you're in tatters. Stand still, don't speak, and let me look at you for a moment before I lose my composure entirely." },
  },

  notice = {
    { id = "n_tailor", cat = "craft", when = { profession = "Tailoring" },
      text = "A tailor! Your stitches are a little loose at the shoulder, but the instinct is there." },
    { id = "n_naked", cat = "gear", when = { nearlyNaked = true },
      text = "Where are your clothes? No, don't tell me; just let me find you something before I faint." },
    { id = "n_plate", cat = "class", when = { class = "WARRIOR" },
      text = "All that iron, and not a scrap of good lining under it. You must chafe terribly, and I'm sure you're too proud to say so." },
  },

  start = "hello",
  nodes = {
    bb_livery = {
      lines = {
        { id = "bbl_default", narr = "He presses a hand to his chest, deeply flattered.", text = "I did, my dear, every one of them, and the Dark Lady chose the colours herself. Purple for royalty, she said, and green for the plague that made us, and I've never stitched a sadder pair of colours in my life. The first banner took me a month, because I kept unpicking the hem." },
      },
      choices = {
        { text = "Did the Dark Lady ever see your work?", next = "bb_li_lady" },
        { text = "Why did the first one take a month?", next = "bb_li_hem" },
        { text = "Banners matter. A people should march under proper colours.", next = "bb_li_proud", fx = { align = { order = 1 } } },
        { text = "They're only rags on poles, Bowen. Nobody fights for cloth.", next = "bb_li_rags", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    bb_li_lady = {
      lines = {
        { id = "bbll_default", text = "Once, when the first banner was hung in the Royal Quarter, and she looked at it for a very long while without saying a word. I've decided that silence from a banshee is the highest praise there is, because the alternative doesn't bear thinking about." },
      },
      choices = {
        { text = "Silence from her sounds like praise indeed.", next = "BACK", reply = "That's what I keep telling Arthur Moore, and he keeps laughing at me.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    bb_li_hem = {
      lines = {
        { id = "bblh_default", text = "Because it wouldn't hang straight, and a crooked banner over a throne room is a sort of insult, isn't it? In the end I sewed lead shot into the hem, the way we used to weight the old king's curtains, and it has hung like a plumb line ever since." },
      },
      choices = {
        { text = "You really do think of everything.", next = "BACK", reply = "Not everything, my dear, only the hems. Hems are where everyone else stops thinking.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    bb_li_proud = {
      lines = {
        { id = "bblp_default", text = "Exactly so! A soldier who marches under a frayed banner begins to feel frayed himself, and I'll not have that happen to the Forsaken on my account. I check the stitching on every one of them each spring, and I scold the guards who lean on the poles." },
      },
      choices = {
        { text = "Scold them hard, Bowen.", next = "BACK", reply = "Oh, I do. One of them cried, or he would have, if he still could.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    bb_li_rags = {
      lines = {
        { id = "bblr_default", narr = "He clutches his measuring tape as though you'd struck him.", text = "Rags! My dear, men have died for less than a good bolt of cloth, and a great many for a banner. You'll see it one day, when you're far from home and you catch a glimpse of purple over a wall, and you'll feel something, and you'll think of me." },
      },
      choices = {
        { text = "Perhaps I will, Bowen.", next = "BACK", reply = "You will, and I shall be insufferable about it." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w3_fingers = {
      lines = {
        { id = "w3_fingers_1", text = "By eye, my dear, and by a thimble on every finger, which makes me look like a very small knight. I used to feel a bad stitch before I saw it, and now I hold each seam up to the lamp and squint at it like an old woman reading a letter." },
      },
      choices = {
        { text = "A thimble on every finger? Show me.", next = "w3_thimbles" },
        { text = "You'd never know it from your work.", next = "BACK", reply = "Oh, you darling. Say that again, louder, so that Arthur Moore can hear it through the wall." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w3_thimbles = {
      lines = {
        { id = "w3_thimbles_1", text = "There, ten of them, silver and brass, and that one on the thumb was my mother's, though I couldn't tell you her face any more. I'd rather lose the face than the thimble, if I'm honest, and isn't that a dreadful thing to say?" },
      },
      choices = {
        { text = "It isn't dreadful. It's honest. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Bowen Brisboise, tailor. I made coats for the court of Lordaeron, back when the court still needed coats, and now I teach the Forsaken to sew, which is a different sort of challenge." },
        { id = "h_woman", when = { gender = "female" }, text = "Madam, that cloak does nothing for your shoulders, and I say that with great respect. Let me show you what a proper cut can do." },
        { id = "h_tauren", when = { race = "Tauren" }, text = "Goodness, the yardage! I could dress three of the Dark Lady's guards from one of your robes, and I should very much like to try." },
      },
      again = {
        { id = "h_again", text = "Something else? I've a robe on the table whose sleeves are threatening to leave it." },
        { id = "h_again2", text = "Yes, my dear? Do stand up straight while you ask; it does wonders for the drape." },
      },
      choices = {
        { text = "A tailor should take pride in every hidden seam.", next = "BACK", reply = "Exactly, exactly. Nobody sees the lining, but the lining knows.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "If the seams don't show, stitch them as fast as you like.", next = "BACK", reply = "Oh dear. Oh dear, no. I shall have to sit down a moment.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Who sewed the purple banners hanging all over the city?", next = "bb_livery" },
        { text = "So you made coats for the court.", next = "court" },
        { text = "Why do the dead need tailors?", next = "dead" },
        { text = "Does it matter what cloth I wear?", next = "cloth" },
        { text = "What's wrong with my clothes, exactly?", next = "outfit" },
        { text = "Cloth is all I can wear, Bowen.", next = "caster", when = { class = { "MAGE", "PRIEST", "WARLOCK" } } },
        { text = "Teach me tailoring.", next = "BUSINESS", when = { profession = "Tailoring" } },
        { text = "How do you sew with fingers that can't feel?", next = "w3_fingers" },
        { text = "Good day, Bowen.", next = "END" },
      },
    },
    court = {
      lines = { { id = "co_default", text = "For the King's nobles and their wives, and once, a riding coat for Prince Arthas himself, in blue and gold. I wonder sometimes whether he wore it on his way north." } },
      choices = {
        { text = "You must hate him for what he did.", next = "court_arthas" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    court_arthas = {
      big = true,
      lines = { { id = "ca_default", text = "I hate him with every stitch I've sewn since, and there have been a great many. I hope one day someone hangs him up in that riding coat, and I hope the seams hold." } },
      choices = {
        { text = "Hate him all you like, Bowen. He earned every stitch.", next = "BACK", reply = "Every stitch and more, and I've a riding coat picked out already. May the seams hold, as I said.", fx = { align = { light = -1 } } },
        { text = "Hate won't mend anything, Bowen.", next = "BACK", reply = "No, but it gives me something to do with the needle. Mending is for those who still have something to mend.", fx = { align = { light = 1 } } },
      },
    },
    dead = {
      lines = { { id = "de_default", text = "Because we fall apart, my dear, and someone has to hold us together. A good robe hides a great deal, and the Forsaken have a great deal to hide." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },

    cloth = {
      lines = { { id = "cl_default", text = "Matter? My dear, cloth is character. Linen is honest and wears its creases openly, wool is loyal and a little dull, and silk is a flatterer that will leave you the moment it rains." } },
      choices = {
        { text = "And what about mageweave, or runecloth?", next = "cloth_magic" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    cloth_magic = {
      lines = { { id = "cm_default", text = "Mageweave is clever and knows it, like a young man from Dalaran, and runecloth is the only fabric I've met that's as stubborn as I am. As for that leather Arthur Moore keeps next door, it's not cloth, it's a cow with opinions, and I'll say no more about it." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    outfit = {
      lines = { { id = "ou_default", text = "Where to begin, my dear? The shoulders fight the sleeves, the hem has given up entirely, and someone has mended that seam with what I can only hope was fishing line. So tell me truthfully, who chose all this?" } },
      choices = {
        { text = "I did, and I like it very much.", next = "outfit_proud", fx = { trait = { proud = 1 } } },
        { text = "Whatever the last thing I killed was wearing.", next = "outfit_loot", fx = { trait = { witty = 1 } } },
        { text = "I'd welcome your advice, Bowen.", next = "outfit_advice", fx = { affinity = 1, trait = { kind = 1 } } },
      },
    },
    outfit_proud = {
      lines = { { id = "op_default", text = "Well, confidence is the finest fabric of all, and you're positively draped in it. It's simply a pity about everything else." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    outfit_loot = {
      lines = { { id = "ol_default", text = "Oh, don't, I'd guessed as much and hoped I was wrong. At least wash it first, my dear; the previous owner clearly didn't." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    outfit_advice = {
      lines = { { id = "oa_default", text = "At last, someone who asks! Darker colours at the shoulder, a longer line at the hem, and never, ever tuck a robe into a belt. There, you already look less like a scarecrow from Brill." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    caster = {
      lines = { { id = "ca2_default", text = "Then you're my favourite sort of customer, because you can't escape me. A spellcaster's robe should move like smoke when you cast, and if yours flaps like a sail, you come and see me." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "I wouldn't know. I only know fabric, my dear, and fabric never lies, which is more than can be said for people." } },
  },
}
