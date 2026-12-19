-- Rezlak, the Tinkers' Union's man on the road south of Orgrimmar. Voice: bibles/rezlak.md
-- One of Gazlowe's boys, losing caravans to the harpies and money by the hour.
local P = RPGDialogueAPI:Pack("rpgd.durotar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "rezlak", id = TODO_NPC("Rezlak"), name = "Rezlak", title = "Tinkers' Union",
  bible = "bibles/rezlak.md", role = "questgiver", tier = "quest",
  temper = { "anxious" }, values = { "profit", "practical" },
  notices = { "purse", "craft" },
  impression = {
    first = "He talks faster every time he counts what the harpies cost.",
    third = "{name} met Rezlak of the Tinkers' Union, a harried goblin trying to keep Gazlowe's caravans safe from the Durotar harpies.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hey, it's my favourite harpy-killer, back again! Listen, pal, you've saved me more caravans than I can count, and I can count real high." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Aw, not you again. Look, pal, standing still on this road costs me money, so if you're not helping, keep walking." },
    { id = "g_road", text = "Keep moving, pal, keep moving, because standing still on this road is how you get carried off by a harpy, and I can't afford to lose another customer." },
    { id = "g_sacks", when = { questActive = TODO_QUEST("Winds in the Desert") }, text = "It's five sacks in Razorwind Canyon with harpies sitting right on top of 'em, buddy, and every hour they sit there I'm paying interest. You remember the deal, right?" },
    { id = "g_harpies", when = { questActive = TODO_QUEST("Securing the Lines") }, text = "Every harpy you drop is a caravan I don't have to explain to the boss, and that's worth more than gold to me, almost. Keep counting, pal!" },
    { id = "g_safe", when = { questDone = TODO_QUEST("Securing the Lines") }, text = "Two caravans through this week without a feather in sight, and the ledger's finally in the black! That's a record, pal, and you're half of it." },
    { id = "g_away", when = { away = 14 }, text = "There you are! {away} gone, and do you know what I lost while you were away, down to the copper? Don't answer that, buddy, it'll ruin both our days." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "Look at you, all grown up and dangerous. If I'd known you'd turn out this tough, pal, I'd have paid you more from the start, and by my last copper, I almost mean that." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Word on the road says you've been helping folks out, pal. Good for business, because helpful people are the ones I hire, and they come cheap." },
  },

  notice = {
    { id = "n_rich", cat = "purse", when = { money = { min = 500000 } },
      text = "Whoa, whoa, you're jinglin', pal! Somebody's been doing well for themselves, and I respect a full purse, so let's talk about how you might invest some of it." },
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "Is that grease under your fingernails? An engineer! Sparks and sprockets, finally somebody on this road who knows a sprocket from a spoon." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Rezlak, Tinkers' Union, one of Gazlowe's boys. The boss sent me up from Ratchet to keep the orcs supplied, pal, and that'd be easy money if the harpies would stop eating my caravans and my profits along with 'em." },
        { id = "h_op_venture", when = { opinion = { topic = "venture_company", stance = "hate" } },
          text = "Hey, it's the Venture-hater! Pal, you've got no idea how good that is for my reputation, so stand right there where the orcs can see us talking." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Winds in the Desert") },
          text = "You look like you can swing something sharp, pal. The last shipment, the one they PROMISED would get through, got snatched by the Dustwind harpies down in Razorwind Canyon, and I need those supplies back before somebody up the chain notices the hole in my books." },
        { id = "h_sacks_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Winds in the Desert"), days = 3 } },
          text = "My sacks! Every one of 'em, and only a little chewed, so I can still sell 'em at nearly full price. Now I just need somebody to haul 'em, because I'm a thinker, pal, not a lifter." },
        { id = "h_lines_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Securing the Lines"), days = 3 } },
          text = "No harpies over the canyon for three days running, and I can finally breathe, pal. Word is the next shipment has some fun little toys in it, so I'd better be here to sign for 'em before somebody else does and blows up the depot." },
        { id = "h_alliance", when = { faction = "Alliance" },
          text = "Don't give me that look, pal. This road belongs to the orcs, sure, but my business belongs to whoever's paying, and the harpies don't check colors before they bite, so neither do I." },
        { id = "h_goblinfriend", when = { race = "Troll" }, text = "A troll! You lot have long arms, buddy, and long arms carry sacks. Tell me you've got a strong back to match, because I pay by the sack." },
      },
      again = {
        { id = "h_again", text = "Talk fast, pal. The clock's running, and it's running on my coin." },
        { id = "h_again2", text = "Time's money, buddy, and right now you're spending mine. Next question?" },
      },
      choices = {
        { text = "What happened to your caravans?", next = "caravans" },
        { text = "What's a goblin doing working for the orcs?", next = "orcs" },
        { text = "Who's your boss out here, Rezlak?", next = "gazlowe" },
        { text = "I'm Alliance. Why deal with me at all?", next = "alliance", when = { faction = "Alliance" } },
        { text = "I know engines. What's in the next shipment?", next = "toys", when = { profession = "Engineering" } },
        { text = "Let's talk business.", next = "BUSINESS" },
        { text = "Good luck with the harpies.", next = "END" },
      },
    },
    caravans = {
      lines = { { id = "c_default", text = "The Dustwind harpies nest in Razorwind Canyon, pal, right where the road squeezes between the walls. A kodo can't turn around in there, and a harpy can drop on you from three sides, so every caravan's a coin toss, and I keep losing the toss and the coin." } },
      choices = {
        { text = "You should hire guards.", next = "guards" },
        { text = "Then go around the canyon.", next = "around" },
      },
    },
    guards = {
      lines = { { id = "gu_default", text = "Guards cost money, pal, and dead guards cost more, because then there's paperwork. Gazlowe told me once that if you want something done well, you do it yourself, so here I am, doing it myself, by paying you." } },
      choices = {
        { text = "That's not quite doing it yourself.", next = "price" },
        { text = "I have another question for you, Rezlak.", next = "BACK" },
      },
    },
    price = {
      big = true,
      lines = { { id = "pr_default", text = "Sure it is! The other thing the boss taught me is that you can get anything done for a price, so doing it myself means finding the price, see? Anyway, pal, the harpies don't care whose coin it is, and neither should you." } },
      choices = {
        { text = "Fair work for fair pay. I'll take it.", next = "BACK", reply = "Now that's a professional, pal, and I like doin' business with professionals. Bring me the proof and I'll count it out right here.", fx = { align = { order = 1 } } },
        { text = "I'd clear those harpies for nothing. They're a menace.", next = "BACK", reply = "For nothin'? Pal, you're makin' me nervous, because nobody works for free in my experience. I'll pay you anyway, so the books stay balanced.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    around = {
      lines = { { id = "ar_default", text = "Around? There is no around, pal, that's the whole problem with canyons. The only other way is through the scorpid country, and the scorpids are worse, because scorpids don't even want the cargo, they just want you." } },
      choices = { { text = "Fair point, Rezlak. Something else.", next = "BACK" } },
    },
    orcs = {
      lines = { { id = "o_default", text = "Orgrimmar didn't build itself, pal. Gazlowe put his boys to work on it back when the Warchief first landed, and the orcs have been good customers ever since, which in my line of work is the same as being friends, only with invoices." } },
      choices = {
        { text = "So you're friends with whoever pays.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "The orcs can't trust you much.", next = "trust" },
      },
    },
    trust = {
      lines = { { id = "t_default", text = "They trust me to show up and they trust me to charge 'em, buddy, and I've never let 'em down on either one. That's more than you can say for most people, if you think about it." } },
      choices = { { text = "Let's speak of something else, Rezlak.", next = "BACK" } },
    },
    gazlowe = {
      lines = { { id = "gz_default", text = "Gazlowe. He runs Ratchet, down on the coast past the Crossroads. Best boss I ever had, pal, and the only one who never set me on fire, so if you're ever in Ratchet, tell him Rezlak sent you, and tell him I'm working hard and worth every copper." } },
      choices = {
        { text = "I'll tell him you're working hard.", next = "BACK", fx = { affinity = 1, learn = { "steamwheedle" } } },
        { text = "I'll tell him what I see.", next = "BACK", fx = { learn = { "steamwheedle" } } },
        { text = "Are all goblins like Gazlowe?", next = "venture_op" },
      },
    },
    venture_op = {
      lines = { { id = "vo_default", text = "Like the boss? Pal, I wish. There's the Venture Company up in Stonetalon chewing through the forest and anybody standing in it, and every time they do, somebody spits at my caravans, so tell me: when you think goblin, do you think Gazlowe or them?" } },
      choices = {
        { text = "Gazlowe built Orgrimmar. That's what goblins mean to me.", next = "vo_gazlowe", fx = { affinity = 2, opinion = { goblins = "respect", steamwheedle = "trust" } } },
        { text = "The Venture Company should be hunted out of Stonetalon.", next = "vo_hunt", fx = { affinity = 1, align = { light = 1 }, opinion = { venture_company = "hate" } } },
        { text = "The Venture Company gets results. I can't fault that.", next = "vo_results", fx = { affinity = -1, align = { light = -1 }, opinion = { venture_company = "useful" } } },
        { text = "Goblins are goblins. You all sell to the highest bidder.", next = "vo_same", fx = { affinity = -1, opinion = { goblins = "distrust" } } },
        { text = "Never met the Venture Company, Rezlak.", next = "BACK" },
      },
    },
    vo_gazlowe = {
      lines = { { id = "vog_default", text = "Now that's what I like to hear, buddy! I'm gonna tell the boss you said it, and then I'm gonna tell him I said it first." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    vo_hunt = {
      lines = { { id = "voh_default", text = "Hunt 'em with my blessing, pal, and if you find any shredder parts lying around afterward, I know a buyer. Strictly salvage, you understand." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    vo_results = {
      lines = { { id = "vor_default", text = "Results, sure, if you like your results on fire with a tauren war party chasing 'em. Do me a favor and don't say that near my caravans, buddy." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    vo_same = {
      lines = { { id = "vos_default", text = "Highest bidder? Pal, I sell to the first bidder, because the highest one's always late. But fine, fine, I'll put you down as a skeptic and charge you accordingly." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    alliance = {
      lines = { { id = "al_default", text = "Sides? Pal, the Tinkers' Union takes orders and fills 'em. You get your hands dirty with my harpies, I pay you the same as anybody, and nobody in Orgrimmar has to know who cleared the road." } },
      choices = {
        { text = "A neutral road helps everyone. I'll do it.", next = "BACK", reply = "A neutral road's a profitable road, and you just made my whole week. Go get 'em, pal, and send the bill to me.", fx = { align = { order = 1 } } },
        { text = "I'll take Horde-side coin and enjoy it.", next = "BACK", reply = "Coin's coin, pal, and it spends the same in Orgrimmar as anywhere else. Enjoy it all you like.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    toys = {
      lines = { { id = "ty_default", text = "Wouldn't you like to know! The manifest says fun little toys, pal, which in the Tinkers' Union means anything from a pocket clock to something that eats a wall. I'll find out when I sign for it, same as you, hopefully from a safe distance." } },
      choices = { { text = "Save me one of the wall-eaters.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Born in Undermine, raised on invoices, working my way up one caravan at a time. That's all you get for free, pal." } },
    advice = { { id = "tp_ad", text = "Never trust a canyon, buddy, and never pay up front. Those two rules have kept me alive and solvent longer than any armor." } },
    steamwheedle = { { id = "tp_steam", text = "Gazlowe's in with the Steamwheedle folk down in Ratchet, pal, and that means a port that'll sell to anybody with coin. You want neutral, that's as neutral as it gets, and as profitable." } },
    thrall = { { id = "tp_thrall", text = "The Warchief's a great customer, pal, pays his bills, never haggles, and keeps the roads mostly clear. Mostly, I said, because these harpies don't read his treaties." } },
    ratchet = { { id = "tp_ratchet", text = "Ratchet's the home office, and Gazlowe's my boss, and every caravan I lose comes out of his ledger and then out of mine. I'd like to keep my hide, so I'd like to keep my caravans." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay's got the same problem I do, only with pirates instead of harpies. Different predator, same overhead, friend." } },
    venture_company = { { id = "tp_venture_company", text = "The Venture boys tried to hire me once, good pay, terrible benefits, mostly in explosions. I'm loyal to the Cartel, and I'm not just saying that because they might be listening." } },
    _none = { { id = "tp_none", text = "Don't know, don't care, unless there's money in it. Is there money in it?" } },
  },
}
