-- The Mirage Raceway on the Shimmering Flats: a gnome and a goblin settling an argument with rockets. Voice: bibles/thousandneedles.md
-- Neutral ground: both factions talk to everyone here.
local P = RPGDialogueAPI:Pack("rpgd.thousandneedles")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "pozzik", id = TODO_NPC("Pozzik"), name = "Pozzik",
  rivals = { "fizzle", "wizzle" },
  bible = "bibles/thousandneedles.md", role = "questgiver", tier = "quest",
  prejudice = { race = "Gnome", amount = 12, why = "Fizzle's crew copied his exhaust and his paint job; every gnome is a spy until proven otherwise" },
  communities = { "mirage_raceway" }, temper = { "eager" }, values = { "ambitious", "proud" },
  notices = { "craft", "status" },

  impression = {
    first = "He built a raceway to prove goblins are better engineers than gnomes.",
    third = "{name} met Pozzik, the goblin half of the rivalry that runs the Mirage Raceway.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hey, hey, it's my favourite pit visitor! Come in, pal, I've been savin' a seat right next to the good spanners." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Look who it is, huh? I've got the boys countin' the spanners already, so let's make this quick, pal." },
    { id = "g_pj_gnome", when = { prejudiced = true }, text = "Whoa, whoa, a gnome in my pit! Keep your hands where I can see 'em, pal, because the last gnome who wandered in here just to look walked off with my fuel ratios in his hat." },
    { id = "g_pj_gnome2", when = { prejudiced = true, metBefore = true }, text = "Hey, look who's here! I had the boys count the spanners after your last visit and they're all here, which is either honest or very, very clever, and I'm still decidin' which." },
    { id = "g_pj_over", when = { prejudiced = "overcome" }, text = "Listen, I'll say this once and deny it at the next heat: you're the only gnome I'd let near my engine, kid, and that's worth more than a sponsorship, so don't spend it all at once." },
    { id = "o_gb_distrust", when = { gossip = { topic = "goblins", stance = "distrust" } }, text = "Hey, hey, I heard you told Fizzle goblins are reckless and greedy. Greedy, fine, that's just business, but reckless? I resent that, kid, from a very safe distance." },
    { id = "g_race", text = "Hey hey, kid, here for the race? There's always a race, every day, rain or shine, and mostly shine, since it's a salt flat, and the betting window's open now." },
    { id = "g_back", when = { metBefore = true }, text = "My favorite spectator returns! You bet on us last time? Smart, kid, so bet again, and bet bigger." },
    { id = "g_away", when = { away = 14 }, text = "My favorite spectator, back after {away}! You missed a dozen races, and we won most of them, so bet on us again." },
    { id = "g_word_deceived", when = { word = "deceived" }, text = "Word around the track is somebody fell for one of your stories, and I respect that. Half of racing is getting the other guy to believe something, ask any gnome." },
    { id = "g_word_persuaded", when = { word = "persuaded" }, text = "The pit crew says you talked somebody into seeing things your way out here. You ever want to sell race tickets, kid, you've got a job waiting." },
  },

  notice = {
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "An engineer! Ever thought about rockets, kid, or about bigger rockets? Sparks and sprockets, we should talk, and I'll buy the first round of fuel." },
    { id = "n_alliance", cat = "status", when = { faction = "Alliance" },
      text = "Alliance, huh? Bet you're cheering for the gnomes, and that's fine; cheer loud, it makes winning sweeter." },
  },

  start = "hello",
  nodes = {
    pj_pozzik = {
      lines = { { id = "pj_pozzik_default", text = "Face value's the worst rate in the business, kid. Fizzle's crew have copied my exhaust twice and my paint job once, and every gnome I've met is a spy or an engineer, which on this track is the same thing with better gloves." } },
      choices = {
        { text = "They copied your paint? What happened?", next = "pj_pozzik2" },
        { text = "Judge me by what I do, Pozzik, not by Fizzle.", next = "BACK", reply = "Deal, kid, I'll judge you by what you do, and right now what you're doin' is standin' in my pit without a pass.", fx = { align = { honor = 1 } } },
        { text = "Maybe I am a spy. Better make me a better offer.", next = "BACK", reply = "Ha, now there's a spy I can do business with, kid, so let's talk numbers somewhere Fizzle can't hear us.", fx = { align = { honor = -1 } } },
        { text = "I'm only here to watch the race, Pozzik.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    pj_pozzik2 = {
      lines = { { id = "pj_pozzik2_default", text = "Red with yellow stripes, my own mix, and the very next heat their car rolls out red with yellow stripes and a little gnome smile painted on the nose. I lost three wagers because the punters cheered the wrong car, so it's in the ledger as a gnome debt, with interest." } },
      choices = {
        { text = "That's petty, but it's funny. I'm not with them.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    op_gnomes = {
      lines = {
        { id = "opg_q", text = "Look, look, you've seen both crews now, so I want an honest opinion from a neutral party, and I'll know if you're lyin'. What do you really think of gnomes?" },
        { id = "opg_q_gn", when = { race = "Gnome" }, text = "Well, well, so you're a gnome, which makes this awkward, but I've paid for awkward before. Be honest with me, what do you think of your own people's engineerin'?" },
      },
      choices = {
        { text = "Brilliant engineers. They lost Gnomeregan, not their wits.", next = "op_gnomes_r1", fx = { affinity = -2, align = { honor = 1 }, opinion = { gnomes = "admire" } } },
        { text = "All theory and no nerve. Goblins actually finish things.", next = "op_gnomes_r2", fx = { affinity = 3, align = { honor = -1 }, opinion = { gnomes = "soft" } } },
        { text = "Both crews are mad. You deserve each other.", next = "op_gnomes_r3", fx = { affinity = 1, trait = { witty = 1 }, opinion = { mirage_raceway = "madness" } } },
        { text = "Gnomeregan's fall wasn't our fault, and we'll take it back.", next = "op_gnomes_r4", fx = { affinity = -1, opinion = { gnomeregan = "reclaim" } }, when = { race = "Gnome" } },
        { text = "I'm not getting between you two, Pozzik.", next = "BACK" },
      },
    },
    op_gnomes_r1 = {
      lines = {
        { id = "op_gnomes_r1", text = "Brilliant, you say! Brilliant engineers don't flood their own city with radiation, pal. I'll overlook it, because you've got honest eyes, but write that one off as a loss." },
      },
      choices = {
        { text = "Let's speak of something else, Pozzik.", next = "BACK" },
      },
    },
    op_gnomes_r2 = {
      lines = {
        { id = "op_gnomes_r2", text = "Finally, somebody who gets it! Go tell Fizzle that, would ya, and stand well back, because he's got a temper and a wrench." },
      },
      choices = {
        { text = "I'd like to talk about something else, Pozzik.", next = "BACK" },
      },
    },
    op_gnomes_r3 = {
      lines = {
        { id = "op_gnomes_r3", text = "Ha! All right, fair hit, and I'm puttin' that on a sign. Madness is great for ticket sales, kid." },
      },
      choices = {
        { text = "Can we turn to something else, Pozzik?", next = "BACK" },
      },
    },
    op_gnomes_r4 = {
      lines = {
        { id = "op_gnomes_r4", text = "Sure, sure, and when you do, I've got a cousin who'll sell ya cleaning supplies on very fair terms. I mean it, kid, good luck." },
      },
      choices = {
        { text = "I had something else on my mind, Pozzik.", next = "BACK" },
      },
    },
    xpt_pozzik = {
      big = true,
      lines = { { id = "xpt_pozzik_default", text = "The goblin car, obviously, because it's built by people who know what speed is for, which is getting paid. The gnomes build to show off, and they'll keep losing to us until they learn the difference." } },
      choices = {
        { text = "Hard work and hunger win races. Go goblins!", next = "BACK", reply = "Now you're talkin', kid, and if you put your coin where your mouth is, I'll even give you decent odds.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Gnomes build better, and my coin's on them.", next = "BACK", reply = "Your funeral, kid, but when the gnome car's in pieces on the salt, I'll still sell you a ticket to the next one.", fx = { align = { order = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Brains build the car, but muscle gets it out of the crater, and on this track that happens more than I'd like. Half my crew used to bust heads for the cartels, and they can change a wheel faster than any gnome with a wrench." } },
      choices = {
        { text = "Brains matter more. Muscle without a plan just breaks things.", next = "BACK", reply = "Try tellin' that to the engine that's sittin' on my driver, kid, because it doesn't care about plans, it cares about lifting.", fx = { align = { order = 1 } } },
        { text = "Muscle wins. A plan never lifted an engine.", next = "BACK", reply = "Exactly what I keep tellin' Fizzle, kid, and he keeps answering with diagrams, which have never once lifted anything.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Once, unofficially, when a vulture followed the gnome car all the way round and landed on the finish post first. I've been telling folks it was goblin-trained ever since, and nobody's been able to prove me wrong." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Not officially, but {pet} looks fast, real fast. Ever thought about racing it against Fizzle's car? We'd sell tickets, I'm just saying." },
      },
      choices = {
        { text = "That vulture won fair. Don't claim it for the goblins.", next = "BACK", reply = "Fair, schmair, kid, the vulture was wearing goblin colours as far as I'm concerned, and nobody's proved otherwise.", fx = { align = { honor = 1 } } },
        { text = "A good story beats the truth. I'd claim it too.", next = "BACK", reply = "Now you're a goblin at heart, kid, and if you ever want a job in marketing, my door's wide open.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "Disturb them? There's nothin' out here but salt, scorpids and vultures, kid, and the vultures love us, because every crash is lunch. The flats were dead long before I built a track on them, and now at least they turn a profit." } },
      choices = {
        { text = "Even salt flats have life. Race with some care.", next = "BACK", reply = "Care costs money, kid, and the scorpids don't buy tickets, but I'll tell the drivers to swerve when they can.", fx = { align = { light = 1 } } },
        { text = "Dead ground is fair ground. Race all you like.", next = "BACK", reply = "Music to my ears, kid, and if the druids come around, I'll send 'em to you for the speech.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Shame, because I've got a list, and the list pays. Still, honest folk are good for the track, kid, and goblins don't need sabotage when we've got better engineering anyway." } },
      choices = {
        { text = "Cheating ruins racing. Win it fairly.", next = "BACK", reply = "Fair's for gnomes, kid, but fine, fine, I'll win fair this season, and you can watch me do it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A good racer uses every trick he's got.", next = "BACK", reply = "There's a racer's heart in you, kid, and I've got a list of tricks that'll make you a legend on the salt.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else, Pozzik.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Faster, sure, until it melts the engine and sends the driver into orbit! Racing's about engineering, friend, and losing fair beats winning with a fireball in the fuel tank, mostly." } },
      choices = {
        { text = "Engineering's the true test. Keep it pure.", next = "BACK", reply = "Pure as salt, kid, and just as dry, but I'll keep it pure as long as the gnomes do, which won't be long.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Use every edge you can get.", next = "BACK", reply = "Every edge, sure, kid, but not the kind that melts my engine, because I've only got the one.", fx = { align = { order = -1 } } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Fair? I play to win, friend, and that's fairer than pretending you don't want to. The gnomes write long reports about honor and safety, and then they lose, so you tell me which of us has got it figured out." } },
      choices = {
        { text = "Winning by cheating isn't winning. Race them honestly.", next = "BACK", reply = "Honestly, kid? That's a gnome word, but I'll think about it, right after we win the next heat.", fx = { align = { honor = 1 } } },
        { text = "A race goes to the cleverest, not the nicest.", next = "BACK", reply = "Now you're thinkin' like a winner, kid, and the gnomes can keep their nice reports.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_pt_pozzik", tags = { "news" }, when = { party = { size = 4 } },
          text = "A whole crowd! Grab a spot on the rocks, and if any of you fancy a wager on the next heat, I'll tell you for free that the goblin car is the smart bet." },
        { id = "h_rivalfav", when = { rivalFavor = { min = 2 } },
          text = "Word around the pits is you've been handing the gnomes your best advice. Fine, it's a free track, but don't expect me to show you the new fuel mixture." },
        { id = "h_rivalfoe", when = { rivalFavor = { max = -2 } },
          text = "The gnomes have been grumbling about you all week, and anybody who ruins their week is welcome in my pit. What can I do for you?" },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "You've a fighter's arms! Ever think about crewing? I need somebody who can lift an engine off a driver without asking too many questions." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "A hunter! You don't happen to have a beast that can outrun a rocket car, do you? Because I'd love to see a gnome lose to a cat." },
        { id = "h_default", key = true,
          text = "Pozzik. I built this raceway with that gnome, Fizzle, to settle whose engineers are better, and the answer's goblins. We just have to prove it every day." },
        { id = "h_load", when = { questActive = TODO_QUEST("Load Lightening") },
          text = "Vulture bones, kid: light, strong, and the flats are covered in vultures. Bring me a sack and I'll pay a fair price, fair for me, which is the only kind of fair worth paying." },
        { id = "h_pilot", when = { questActive = TODO_QUEST("The Eighteenth Pilot") },
          text = "Razzeric's our pilot, the eighteenth, if you're counting, and the other seventeen are mostly fine. He does his own modifications, so try not to look surprised when you meet him, or at his eyebrows." },
        { id = "h_rizzle", when = { questActive = TODO_QUEST("Rizzle's Schematics") },
          text = "Rizzle's plans! Let me see them, for safety reasons; our safety, from losing." },
        { id = "h_ore", when = { questActive = TODO_QUEST("Indurium Ore") },
          text = "Indurium. The gnomes found it first, which is how they've been beating us, but not for much longer." },
        { id = "h_druidcl", when = { class = "DRUID" },
          text = "A druid at the raceway? Don't tell me the vultures sent you, because I only take the bones they're done with." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman! Can you talk the earth into staying flat? Every rumble on the Shimmering Flats knocks a bolt loose somewhere." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest! Say, do the gods take sides in racing? Because if they do, I'd like to know which ones, so I can thank them properly when we win." },
        { id = "h_hlock", when = { class = "WARLOCK", race = { "Orc", "Scourge" } }, text = "Is that a demon on your heel? I've never seen a demon race, but I'd sell tickets to it, so keep that in mind if your little friend gets restless." },
        { id = "h_roguecl", when = { class = "ROGUE" },
          text = "Hey, you've got that sneaky look! You're not working for that gnome Fizzle, are you? Because if you are, I'll double whatever he's paying, and you can sabotage his car instead." },
        { id = "h_magecl", when = { class = "MAGE" },
          text = "Whoa, a spellslinger! Don't go telling Fizzle you've got spells, because he'll want to strap you to his car, and I'll want to strap you to mine first." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "A paladin at my raceway! Don't look at the gnomes' car like that, look at mine, because ours is the one built with real goblin genius." },
      },
      again = {
        { id = "h_again", text = "Talk fast, kid, because the next heat's in ten minutes and every minute's a wager I'm not taking." },
        { id = "h_again2", text = "Still here? Good, because spectators who stay are spectators who bet, and spectators who bet are my favourite kind of people." },
      },
      choices = {
        { text = "Does the racing disturb the salt flats?", next = "druid_q", when = { class = "DRUID" } },
        { text = "Someone must win more often than not.", next = "wins" },
        { text = "What's the point of all this racing?", next = "why" },
        { text = "How do you make a rocket car faster?", next = "faster" },
        { text = "Somebody must pay for all this.", next = "sponsors" },
        { text = "I'm cheering for the goblins.", next = "cheer", when = { faction = "Horde" } },
        { text = "For all you know, I'm a gnome spy.", next = "spy", when = { race = "Gnome" } },
        { text = "Could a tauren even fit in one of those cars?", next = "x_tauren", when = { race = "Tauren" } },
        { text = "Do the earth spirits mind your raceway, Pozzik?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Does Fizzle's team use magic on their car?", next = "xhcast", when = { class = { "PRIEST", "WARLOCK" }, race = { "Orc", "Troll", "Scourge" } } },
        { text = "I'm not here for sabotage, Pozzik.", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Would magic make your car faster?", next = "xmage", when = { class = "MAGE" } },
        { text = "I doubt you play fair against the gnomes, Pozzik.", next = "xapala", when = { class = "PALADIN" } },
        { text = "Your crew seems to need strength more than brains, Pozzik.", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Have any beasts ever raced on your track, Pozzik?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Who do you think will win the next race, Pozzik?", next = "xpt_pozzik", when = { party = { size = 4 } } },
        { text = "You treat every gnome like a spy, Pozzik.", next = "pj_pozzik", when = { prejudiced = true } },
        { text = "Good luck out there.", next = "END" },
      },
    },
    wins = {
      lines = { { id = "w_default", text = "Depends who you ask. Ask me, and it's goblins; ask Fizzle, and he'll lie to you with a straight face and a crooked wrench." } },
      choices = {
        { text = "And lately?", next = "wins_lately" },
        { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "mirage_raceway" } } },
      },
    },
    wins_lately = {
      lines = { { id = "wl_default", text = "Lately the gnomes are faster, with the same designs, and nobody can say why. Rizzle Brassbolts has been scribbling something day and night. I'd love a look at it." } },
      choices = {
        { text = "I could get you a look at them.", next = "BACK", reply = "You could? Kid, if you bring me even a peek at those plans, I'll make it worth your while, on the quiet.", fx = { affinity = 2, align = { order = -1 } } },
        { text = "Stealing their plans would be cheating, Pozzik.", next = "BACK", reply = "Cheating's a strong word, kid, I'd call it competitive research, but have it your way.", fx = { align = { order = 1 } } },
        { text = "Maybe they're just better.", next = "BACK", fx = { affinity = -2, trait = { witty = 1 } } },
      },
    },
    why = {
      big = true,
      lines = { { id = "y_default", text = "Ever win an argument with a gnome by talking, kid? You need a mile of salt, two rockets and a crowd, plus wagers. Mostly wagers." } },
      choices = {
        { text = "I've an opinion on gnomes, if you want it.", next = "op_gnomes" },
        { text = "Makes a strange kind of sense.", next = "BACK", fx = { affinity = 2, learn = { "mirage_raceway" } } },
      },
    },
    faster = {
      lines = { { id = "f_default", text = "Every bit counts, kid: tension coils, power output, weight. We use vulture bones for the small frame work, because they're light and strong and cost nothin', and the sky here rains vultures." } },
      choices = {
        { text = "What about fuel?", next = "faster_fuel" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    faster_fuel = {
      lines = { { id = "ff_default", text = "Fuel's where races are won, and I'm fitting a new regulator, if it ever arrives. Fizzle's cooking his out of scorpid venom, I hear: brilliant and disgusting." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { trait = { curious = 1 } } } },
    },
    sponsors = {
      lines = { { id = "sp_default", text = "You'd be surprised who chips in. Gazlowe, over in Ratchet, finds us parts from all over. He even worked on one of our rigs once." } },
      choices = {
        { text = "He must be sending something new.", next = "sponsors_part" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    sponsors_part = {
      lines = { { id = "spp_default", text = "A prototype fuel regulator, weeks ago, and Gazlowe's never late. I wouldn't be pushy, except the gnomes are gaining, so ask him for me, if you're passing Ratchet?" } },
      choices = {
        { text = "I'll ask him.", next = "BACK", fx = { affinity = 2 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    cheer = {
      lines = { { id = "c_default", text = "Ha! Somebody with taste! Cheer loud; the gnomes' pit crew pretends not to hear it, but their ears go pink." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { affinity = 3 } } },
    },
    spy = {
      lines = { { id = "s_default", text = "A gnome spy would've stolen the plans already, not walked up and asked, unless that's the trick. Is that the trick, pal? Stand over there, just in case, where I can see your hands and my wallet." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } } },
    },
    x_tauren = {
      lines = {
        { id = "xt_default", text = "Fit? Sure, sure, if we took out the seat, the wheel and most of the car! But you'd make a fantastic counterweight, pal, and I've got a design in my head right now with your name on it, so don't go anywhere." },
      },
      choices = {
        { text = "Build it, and I'll ride it.", next = "BACK", fx = { affinity = 2, trait = { brave = 1 } } },
        { text = "I'll stay on the ground, thanks.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Fizzle swears they don't, but gnomes say that about everything right before it blows up. I'd love to know what's really in their engine, and a spellcaster could probably tell from a few feet away." } },
      choices = {
        { text = "I'll look, and maybe loosen a bolt while I'm there.", next = "BACK", reply = "Now you're my kind of spellcaster, kid, and if that bolt happens to fall off on the last lap, I'll never say a word.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I'll look, but I won't sabotage anyone.", next = "BACK", reply = "Fine, fine, a look is all I need, kid, and you can keep your hands clean while I do the dirty thinking.", fx = { align = { honor = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "If they mind, they've never filed a complaint, and I keep the noise down after sundown, mostly. The flats were nothing but empty salt before we came, so I figure we gave the spirits something worth watching." } },
      choices = {
        { text = "Respect the land, Pozzik, and it'll put up with the racing.", next = "BACK", reply = "I respect it fine, kid, from a very safe distance, and I keep the noise down after dark, mostly.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The spirits can watch, and buy a seat like everybody else.", next = "BACK", reply = "Ha, that's the spirit, kid, and I'll give 'em the spirits' discount, which is the same as everybody else's.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },


  topics = {
    knows = {
      { id = "tp_knows", text = "I know everything worth knowing about these flats, and most of it's about engines! Ask me about any of these." },
    },
    background = { { id = "tp_ba", text = "I grew up with grease under my nails and a stopwatch in my hand, kid, and now I own half a racetrack, the better half and the half that sells the tickets." } },
    advice = { { id = "tp_ad", text = "Never bet against a goblin on a straight line. Corners, maybe, but straight lines, never." } },
    mirage_raceway = { { id = "tp_raceway", text = "Best thing ever built on a salt flat! Also the only thing, but that counts." } },
    steamwheedle = { { id = "tp_cartel", text = "The Cartel likes anything that sells tickets. We sell tickets." } },
    gnomeregan = { { id = "tp_gnomeregan", text = "Gnomeregan's gone, and the gnomes ain't gettin' it back anytime soon, which is a shame, because I'd like to see 'em try. Until then, they race me, and they lose." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's the Cartel's best town, and the bookies there love my team. I'd love 'em back if they'd stop takin' bets on the gnomes." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay's where I got my first engine, pal, off a ship that sank in the harbour. It still smells of salt, and it still runs like a dream." } },
    venture_company = { { id = "tp_venture_company", text = "The Venture Company tried to buy my team once, pal, and I told 'em where to put their offer. They don't know a thing about speed, only about cutting down trees." } },
    _none = { { id = "tp_none", text = "Does it go fast? If not, kid, I don't follow it and I don't bet on it." } },
  },
}

P:NPC {
  key = "fizzle", id = TODO_NPC("Fizzle Brassbolts"), name = "Fizzle Brassbolts",
  rivals = { "pozzik", "razzeric" },
  bible = "bibles/thousandneedles.md", role = "questgiver", tier = "quest",
  communities = { "mirage_raceway" }, temper = { "excitable" }, values = { "proud", "curious" },
  notices = { "craft", "race", "lock_shards" },

  impression = {
    first = "He told me to stand very still before he said hello.",
    third = "{name} met Fizzle Brassbolts, the excitable gnome who runs the Mirage Raceway alongside his goblin rival.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are! Wonderful, wonderful, I've recalibrated the whole engine twice since you left, and I'd love your opinion!" },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. Oh dear. Please stand very still and don't touch anything, because I don't trust you near the fuel lines." },
    { id = "o_gn_soft", when = { gossip = { topic = "gnomes", stance = "soft" } }, text = "Pozzik has been telling everyone at the track that you think gnomes have no nerve. I have plenty of nerve! Stand still and I'll show you." },
    { id = "g_track", text = "Mind the track, and the fuel lines, and the nitro... actually, just stand very still!" },
    { id = "g_back", when = { metBefore = true }, text = "You, excellent! I've recalibrated everything since you were here, twice." },
  },

  notice = {
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "A fellow engineer, and from the gnomish school, I hope! No? Well, there's always time to improve." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome, splendid! Gnomeregan may be lost, but gnomish engineering still wins races... well, most of them." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 10 } },
      text = "Your bag is humming at about the same pitch as my fuel pump, which worries me, because the fuel pump hums like that right before it explodes. Are those soul shards? Keep them away from the engine, please." },
  },

  start = "hello",
  nodes = {
    op_goblins = {
      lines = {
        { id = "opgb_q", text = "Pozzik says goblins are better engineers, and Pozzik is wrong, but I like to collect data before I say so again. What do you think of goblins?" },
      },
      choices = {
        { text = "Reckless and greedy. Their machines work by accident.", next = "op_goblins_r1", fx = { affinity = 3, align = { order = 1 }, opinion = { goblins = "distrust" } } },
        { text = "They get results while gnomes are still drawing plans.", next = "op_goblins_r2", fx = { affinity = -2, align = { order = -1 }, opinion = { goblins = "useful" } } },
        { text = "Gazlowe built Ratchet out of nothing. I respect that.", next = "op_goblins_r3", fx = { opinion = { goblins = "respect" } } },
        { text = "I'd rather stay well out of this, Fizzle.", next = "BACK" },
      },
    },
    op_goblins_r1 = {
      lines = {
        { id = "op_goblins_r1", text = "By accident! I'm writing that down in the margin of the Indurium notes, and I'll read it out at the next race." },
      },
      choices = {
        { text = "Can we turn to something else, Fizzle?", next = "BACK" },
      },
    },
    op_goblins_r2 = {
      lines = {
        { id = "op_goblins_r2", text = "Results that explode, and the explosions aren't on purpose, which is the important difference! Very well, I'll take your data under advisement." },
      },
      choices = {
        { text = "I have another question for you, Fizzle.", next = "BACK" },
      },
    },
    op_goblins_r3 = {
      lines = {
        { id = "op_goblins_r3", text = "Ratchet, yes, and it's very nicely built, and I have absolutely no comment on it." },
      },
      choices = {
        { text = "Let me take this another way, Fizzle.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Very like, really, because both involve careful preparation followed by a loud noise and somebody shouting. The difference is that when my work goes wrong I lose a piston, and when yours goes wrong you lose rather more than that." } },
      choices = {
        { text = "Preparation matters in both. Plan first, then strike.", next = "BACK", reply = "Precisely, and I'm delighted you see it that way, because Pozzik thinks planning is something gnomes do instead of winning.", fx = { align = { order = 1 } } },
        { text = "Fighting is instinct. You can't plan for every swing.", next = "BACK", reply = "Ah, but even instinct follows patterns, and if you let me take some measurements of your swing, I could prove it!", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Constantly, and with what I can only call malice, because the scorpids nest in the exhaust and the vultures peck at anything shiny. I once found a tortoise asleep under the chassis, which explained why the car wouldn't go any faster than a tortoise." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Constantly, and {pet} would be no better, so keep it away from the fuel line, please. Venom fuel smells like dinner to a beast, and I've seen what happens when one decides to chew it." },
      },
      choices = {
        { text = "The creatures were here first. Build around them.", next = "BACK", reply = "I've tried, truly, and I even drew a tortoise crossing on the second turn, but the goblins painted over it.", fx = { align = { light = 1 } } },
        { text = "Clear them off. A track should be clean.", next = "BACK", reply = "That would be tidier, I admit, though I'd hate to evict a tortoise, they're very good at sitting still.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "Salty venom burns hot and clean, very efficient! I need dozens of tails a week, though, and I'll admit the scorpids are starting to look at me funny." } },
      choices = {
        { text = "Take fewer tails. The flats need their scorpids.", next = "BACK", reply = "Okay, okay, I've been rationing, really I have, though the engine's very fond of them, and frankly, so's its driver.", fx = { align = { light = 1 } } },
        { text = "There are plenty of scorpids. Keep racing.", next = "BACK", reply = "Wonderful, then I'll keep my order in, though I have noticed the scorpids following me home lately.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Help, maybe, but magic doesn't care about blueprints, and I care about blueprints very much! A spell that works once is a trick, but an engine that works every time is an achievement." } },
      choices = {
        { text = "You're right. Reliable beats brilliant.", next = "BACK", reply = "Exactly, and I'm so pleased you said it, because I'd like that sentence engraved on the hood of my next car.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Magic's brilliance is worth the risk.", next = "BACK", reply = "Worth the risk to a mage, perhaps, but my engine can't afford to explode, it's the only one I've got.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else, Fizzle?", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = { { id = "xlock_default", text = "That's exactly what the last warlock said, right before it happened! I'd ask you to keep your friend well back, because I've worked too hard on this engine to lose it to an imp's appetite." }, { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "That's exactly what the last warlock said, right before it happened, and his demon was standing just about where yours is now! Back it away from the engine, please, because I've worked too hard on this thing to lose it to a demon's appetite." } },
      choices = {
        { text = "I'll keep it away. Your work's safe, for now.", next = "BACK", reply = "Oh, thank you, and the engine thanks you too, though it's an engine, so it says so with a little hum.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "My demon goes where it pleases. So do I.", next = "BACK", reply = "Then please keep it pleasing itself far away from my workshop, because I've only got two spare pistons left.", fx = { align = { order = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Every single heat, and I've drawn up three hundred pages of safety improvements that Pozzik calls gnome nonsense. The goblins treat a crash like a party, but I've pulled drivers out of the wreckage, and there's nothing funny about it, not one bit." } },
      choices = {
        { text = "Keep pressing for safety. Every life matters, even a goblin's.", next = "BACK", reply = "I will, and I'll add a page on goblin safety, which will be very short but very important.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Racers know the risks. Let them crash if they want to.", next = "BACK", reply = "Pozzik says so too, but he's the first one running to the wreck, so I don't think he means it.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "I trust Pozzik to want to win more than anything else in the world, which isn't quite the same thing. Still, we built this raceway together, and when a car flips on the salt, he's the first one running to help, though I'd never tell him I noticed." } },
      choices = {
        { text = "Tell him so. A rival who respects you deserves honesty.", next = "BACK", reply = "I might, one day, though if I told him to his face he'd only laugh and charge me for the compliment.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Keep it to yourself. Never give a goblin an edge.", next = "BACK", reply = "Never, I promise you, because he'd use it to beat me by half a length, and then I'd never hear the end of it.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Kravel Koalbeard, if I had to bet, because he's always near the workshop and his story never quite adds up. But I can't prove it, and Pozzik would laugh himself sick if I accused a dwarf who works for both teams." } },
      choices = {
        { text = "I'll watch Kravel for you and bring you proof.", next = "BACK", reply = "Oh, would you? Thank you, and if you catch him, I'll name a gear after you, a very important gear.", fx = { align = { order = 1 } } },
        { text = "Forget proof. Throw him off the Flats.", next = "BACK", reply = "I'd love to, really I would, but without proof Pozzik would laugh at me, and that's worse than losing a race.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Constantly. The heat swells the pistons, the salt eats the gears and the lightning makes the compass spin, and every time Pozzik says it's my engineering. I'd love to know whether the elements here simply dislike machines." } },
      choices = {
        { text = "Respect the land, and it may treat your machines kinder.", next = "BACK", reply = "The shaman at Freewind said so too, so perhaps I'll leave a little offering by the track tomorrow.", fx = { align = { light = 1 } } },
        { text = "Build better machines. The elements don't care.", next = "BACK", reply = "Exactly my plan, and I've seventeen improvements drawn up, though the lightning keeps scrambling my compass.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_rivalfav", when = { rivalFavor = { min = 2 } },
          text = "The goblins tell everyone you're on their side now. I don't believe them, of course, but I've locked the blueprints away until you prove otherwise." },
        { id = "h_rivalfoe", when = { rivalFavor = { max = -2 } },
          text = "The goblins spent a whole morning complaining about you, which is a morning they didn't spend on their car. Thank you kindly; that's worth a lap at least." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "Oh dear, you're rather large! Please don't lean on anything, because everything in this tent is either more fragile than it looks or about to explode, and some of it's both." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "You keep beasts, don't you? Wonderful, because I'm told you lot are rather good at getting close to dangerous things, and the flats are full of them." },
        { id = "h_default", key = true,
          text = "Fizzle Brassbolts, engineer and proud member of MEGA! Pozzik and I built this raceway to see whose engineering is superior, and it's gnomish, obviously." },
        { id = "h_venom", when = { questActive = TODO_QUEST("Salt Flat Venom") },
          text = "That venom is going into the fuel mix, because the scorpids' venom is full of salt, and salt burns hot, very hot! Don't ask about the math." },
        { id = "h_martek", when = { questActive = TODO_QUEST("Martek the Exiled") },
          text = "Martek! Out in the Badlands, in a camp, with a goblin! He knows more about metal than anyone alive, and I need pistons that won't crack." },
        { id = "h_news", tags = { "news" }, when = { questActive = TODO_QUEST("News for Fizzle") },
          text = "News, for me, from Martek? Give it here!" },
        { id = "h_delivery", when = { questActive = TODO_QUEST("Delivery to the Gnomes") },
          text = "My hydro ratchets and repeater bolts! Let me check them for rattles, because rattles are bad, and ticking is worse." },
        { id = "h_druidcl", when = { class = "DRUID" },
          text = "Stand very still, druid, because the last time somebody turned into a bear near my pit, the whole piston rack fell over!" },
        { id = "h_magecl", when = { class = "MAGE" },
          text = "Ah, the arcane arts! Gnomes have studied the arcane as long as we've studied gears, you know, but on the track, engineering is king, and I'd thank you not to disagree." },
        { id = "h_lockcl", when = { class = "WARLOCK" },
          text = "Stand very still, please! The last time something like your little friend came near my car, it ate a valve and I had to rebuild the entire intake." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" },
          text = "Stand very still, priest, because that pipe is under pressure! There, now, hello, and if you happen to have any healing about you, Wizzle burned his hand on the manifold again this morning." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "Oh, a knight in plate! Stand still, please, because plate armor and an open fuel line are a combination I've only seen once, and I'd prefer not to see it again." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "Light-fingered, are you? I'll ask you straight, are you working for Pozzik? Because I've had three spanners and an indurium coil go missing this month, and I'm running out of suspects." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Are those totems on your belt? Now, I don't hold with spirits much, being an engineer, but I've seen a lightning storm melt a perfectly good engine, so I'll be polite." },
      },
      again = {
        { id = "h_again", text = "Yes? Yes? Quickly, the pistons are cooling!" },
        { id = "h_again2", text = "Another question? Splendid, I love questions, nearly as much as rockets!" },
      },
      choices = {
        { text = "Your fuel uses scorpid venom, Fizzle?", next = "druid_q", when = { class = "DRUID" } },
        { text = "I've never heard of MEGA.", next = "mega" },
        { text = "Why race the goblins?", next = "why" },
        { text = "What are you building now?", next = "engine" },
        { text = "I hear you build cars with your brothers.", next = "brothers" },
        { text = "Martek told me about indurium.", next = "indurium", when = { questDone = TODO_QUEST("News for Fizzle") } },
        { text = "I'm an engineer too.", next = "engineer", when = { profession = "Engineering" } },
        { text = "Could a haste spell help your rocket car?", next = "x_mage", when = { class = "MAGE" } },
        { text = "Couldn't magic help your engines, Fizzle?", next = "xmage", when = { class = "MAGE" } },
        { text = "My demon wouldn't eat your car, Fizzle. Unless I let it.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Do you ever worry someone will die on your track?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "I doubt Pozzik races honestly.", next = "xapala", when = { class = "PALADIN" } },
        { text = "Is engineering anything like fighting, Fizzle?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Do the flats' creatures ever damage your car, Fizzle?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Someone has been stealing from you, Fizzle.", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Do the elements ever interfere with your machines, Fizzle?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "I'll stand very still. Goodbye.", next = "END" },
      },
    },
    mega = {
      lines = { { id = "m_default", text = "The Mechanical Engineers' Guild of Azeroth! We meet, we argue, and we blow things up on purpose; it's very civilized." } },
      choices = {
        { text = "On purpose?", next = "mega_purpose" },
        { text = "I would rather hear about something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    mega_purpose = {
      lines = { { id = "mp_default", text = "Mostly! An explosion you planned is an experiment, and one you didn't is a lesson. Both are very educational for the eyebrows." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    why = {
      lines = { { id = "y_default", text = "They're there, and they're wrong. Mostly the second." } },
      choices = {
        { text = "What do you make of goblins, Fizzle?", next = "op_goblins" },
        { text = "Fair enough. Being wrong is a perfectly good reason.", next = "BACK", fx = { affinity = 1, learn = { "mirage_raceway" } } },
      },
    },
    engine = {
      big = true,
      lines = { { id = "e_default", text = "An engine so fast the car will fly, I know it! But every piston I make cracks under the stress, so I need metal that doesn't care how hot it gets." } },
      choices = {
        { text = "Cars aren't meant to fly.", next = "engine_fly", fx = { trait = { skeptical = 1 } } },
        { text = "Who could make that metal?", next = "engine_who" },
      },
    },
    engine_fly = {
      lines = { { id = "ef_default", text = "Neither were gnomes, and here we are, flying all over the place. Mostly downward, I grant you." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    engine_who = {
      lines = { { id = "ew_default", text = "Martek the Exiled! He's a smith, the best, far away in the Badlands, and nobody knows more about metal. Somebody should take him a letter... hint, hint." } },
      choices = {
        { text = "I'll take it.", next = "BACK", fx = { affinity = 2 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    brothers = {
      lines = { { id = "b_default", text = "The Brassbolts brothers, yes! Wizzle handles the shells and fins, Rizzle handles the plans, and I handle the genius. It's a very efficient arrangement." } },
      choices = {
        { text = "Pozzik wants Rizzle's plans, you know.", next = "brothers_plans", fx = { align = { honor = 1 } } },
        { text = "I'll keep what I know about Pozzik to myself.", next = "BACK", reply = "Good, because the less Pozzik knows about my plans, the more I'll enjoy beating him next season.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    brothers_plans = {
      lines = { { id = "bp_default", text = "Of course he does, everyone does! That's why Rizzle sleeps on them, well, near them, well, he means to." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { affinity = 2 } } },
    },
    indurium = {
      lines = { { id = "i_default", text = "Indurium! It laughs at heat, and Martek's a genius, but flakes won't do; I need true ore, and that's deep in Uldaman. Have you been to Uldaman? You'll love it, probably." } },
      choices = {
        { text = "I'll bring you ore.", next = "BACK", fx = { affinity = 2, learn = { "uldaman" } } },
        { text = "Let me ask you about something else.", next = "BACK", fx = { learn = { "uldaman" } } },
      },
    },
    engineer = {
      lines = { { id = "en_default", text = "Wonderful! Then you understand that 'it works' and 'it works twice' are entirely different claims. Keep your goggles on, always, even asleep." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 2 } } },
    },
    x_mage = {
      lines = {
        { id = "xm_default", text = "A spell, on my engine? Absolutely not, the tolerances are tuned to a hair, and one sparkle of arcane would throw off every gauge on the dash! Although, between us, if you could make the goblin car go slower, I'd call that science." },
        { id = "xm_orc", when = { race = "Orc", class = "MAGE" }, text = "An orc mage offering to hasten my engine? Marvelous, but absolutely not, because the tolerances are tuned to a hair. Please don't cast anything near the fuel." },
      },
      choices = {
        { text = "Slowing the goblins would be cheating, Fizzle.", next = "BACK", reply = "You're right, of course you are, and I didn't mean it, mostly, so let's pretend I never asked.", fx = { affinity = -1, align = { honor = 1 } } },
        { text = "Name a price, and their car will crawl.", next = "BACK", reply = "Oh dear, now I'm tempted, and I shouldn't be, so let me think about it until after the next heat.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },


  topics = {
    background = { { id = "tp_ba", text = "Gnome, engineer, and the brains of the Brassbolts brothers. My brothers would say otherwise, but they'd be wrong.", next = "brothers" } },
    advice = { { id = "tp_ad", text = "Goggles, always! I can't say it enough, and some of my colleagues can't see it at all, any more." } },
    mirage_raceway = { { id = "tp_raceway", text = "My finest achievement, shared, regrettably, with a goblin." } },
    gnomeregan = { { id = "tp_gnomeregan", text = "I'd rather not. Let's talk about rockets instead, because rockets go up, and things should go up." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan is a goblin town full of goblin engineering, which is to say it is held together with spit and hope. I visit only when I need parts, and I wash my hands afterward." } },
    magni = { { id = "tp_magni", text = "King Magni is a great friend to the gnomes, and he gave us a home in Ironforge when we had none. I'm grateful, though the forge noise does nothing for my concentration." } },
    steamwheedle = { { id = "tp_steamwheedle", text = "The Steamwheedle Cartel sponsors Pozzik's team, which gives them an unfair advantage in funding. We gnomes rely on superior engineering, which is much more reliable, if less well funded." } },
    troggs = { { id = "tp_troggs", text = "The troggs came up out of the deep earth and took Gnomeregan, and our own engineers made it worse trying to drive them out. I don't like to talk about it, and I like troggs even less." } },
    _none = { { id = "tp_none", text = "Not my department, unless it has an engine, in which case it's absolutely my department, and probably on fire!" } },
  },
}

P:NPC {
  key = "kravel", id = TODO_NPC("Kravel Koalbeard"), name = "Kravel Koalbeard",
  bible = "bibles/thousandneedles.md", role = "citizen", tier = "quest",
  communities = { "mirage_raceway" }, temper = { "sly" }, values = { "cunning", "ambitious" },
  notices = { "purse", "drink", "lock_stones" },

  impression = {
    first = "Neither racing crew should trust him, and I'd wager both do.",
    third = "{name} met Kravel Koalbeard, a sly dwarf who fetches parts and whispers tips at the Mirage Raceway.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my discreet friend returns! Come in, close the flap, an' let's have a wee word where the bettors cannae hear us." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Och, you again. Close the flap if ye're comin' in, an' mind ye keep yer voice down an' yer hands to yerself." },
    { id = "g_flap", text = "Close the flap behind ye. Walls have ears, an' at a racetrack the ears are usually bettin'." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, my discreet friend. Ye've kept quiet, I trust?" },
  },

  notice = {
    { id = "n_rich", cat = "purse", when = { money = { min = 500000 } },
      text = "That's a fine heavy purse. Ever had a sure thing on a race? I might know of one." },
    { id = "n_drunk", cat = "drink", when = { drunk = { min = 2 } },
      text = "Had a few, have ye? Grand, but who bought 'em for ye? Not me, I hope, for that'd be a waste." },
    { id = "n_lock_stones", cat = "lock_stones", when = { carrying = { 5512, 19004, 19005, 5511, 19006, 19007, 5509, 19008, 19009, 5510, 19010, 19011, 9421, 19012, 19013 } },
      text = "That's a warlock's healthstone, if I've ever seen one, glowin' like a cheap lantern in yer pack. I'd not eat it meself, but a racer who ate one before a crash, now there's a thought." },
  },

  start = "hello",
  nodes = {
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Only when they're losin', an' that's when they come tae me first, because I know which bruisers can keep their mouths shut. Nobody gets hurt that doesnae deserve it, mind, an' the winnin' car usually wins anyway." } },
      choices = {
        { text = "I don't hire out to rig races. Find someone else.", next = "BACK", reply = "Suit yerself, friend, but ye'll find honest work out here pays a lot less than standin' in the right place.", fx = { align = { honor = 1 } } },
        { text = "Coin's coin. If the crew pays, I'll stand where you say.", next = "BACK", reply = "There's a sensible head on ye, an' I'll send ye a note when there's a crew needs a bit o' standin' done.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Who walks intae the gnome tent after dark, who drinks wi' which goblin, an' who's got a new purse they shouldnae have. I watch it all, an' I make a decent livin' tellin' the right folk what I've seen." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Who walks intae the gnome tent after dark, mostly, an' that {pet} o' yours would see it too. A beast like that would be worth its weight in gold, keepin' watch outside the right tent." },
      },
      choices = {
        { text = "What I see, I keep to myself. I'm no informer.", next = "BACK", reply = "{g:A man|A woman} o' principle, eh, well, there's always room on the flats for one, though they don't usually last long.", fx = { align = { honor = 1 } } },
        { text = "Information is coin. I'd sell it too.", next = "BACK", reply = "Ye've got the right instincts, friend, an' if ye ever see somethin' worth sellin', I'll pay a fair rate.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Oh, just a little whisper here an' there, maybe a loose bolt that wasn't loose a minute ago. Nothin' that'd hurt anybody, mind, just enough to make the right car win." } },
      choices = {
        { text = "I don't fix races, Kravel.", next = "BACK", reply = "No? Well, that's a shame, friend, because ye've got the hands for it, an' the face nobody'd suspect.", fx = { align = { honor = 1 } } },
        { text = "Every race has a price, I suppose.", next = "BACK", reply = "Every one, an' I know most o' them by heart, so if ye ever want tae place a bet, come an' see old Kravel first.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Let's speak of something else, Kravel.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = { { id = "xlock_default", text = "I'm only sayin' it's possible, friend, and a dwarf can wonder aloud. The crews would never suspect a curse, an' I'd never suspect anyone who did it." }, { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I'm only sayin' it's possible, friend, an' your demon there's grinnin' like it already knows which car it'd pick. The crews would never suspect a curse, an' I'd never suspect anyone who did it, so let's both keep our voices down." } },
      choices = {
        { text = "Curses aren't for cheating at races.", next = "BACK", reply = "Maybe not, friend, but they work awfully well, an' I'm only sayin' it's an option, nothin' more.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A curse might be worth the coin. Name the car.", next = "BACK", reply = "Now ye're talkin', an' I'll keep it in mind for the next big heat, where the purse is worth the trouble.", fx = { align = { light = -1 } } },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Nothin' I'd tell a druid, or anyone else with a straight face. Let's say a car runs faster when the right man's paid, an' slower when the wrong man hasn't, an' leave the rest to the wind." } },
      choices = {
        { text = "Everyone cheats. At least you're honest about it.", next = "BACK", reply = "Honesty's my best policy, aye, which is why I'm so very good at the rest of it.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Cheating spoils the race. Stop it.", next = "BACK", reply = "Stop it? Friend, I'm only one dwarf, an' the wind's been fixin' races out here long before I arrived.", fx = { align = { honor = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_venom", when = { questDone = TODO_QUEST("Salt Flat Venom") },
          text = "Fizzle's been braggin' that you brought him enough venom to fuel his whole team for a week. Don't tell Pozzik I told ya, mind, because he'd pay good money to know, an' I'd hate to be the one who didn't charge him." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "A warrior. Big, strong an' noticeable, which is a fine thing in a fight an' a terrible thing in my line o' work." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "Ye've a patient look, hunter. Ye've got patient eyes, an' patience is worth more out here than any engine, believe me." },
        { id = "h_default", key = true,
          text = "Kravel Koalbeard. I fetch parts for the crews, pass along a word here an' there, an' now an' then the right car wins. Funny how that works." },
        { id = "h_parts", when = { any = { { questActive = TODO_QUEST("Rocket Car Parts") }, { questActive = TODO_QUEST("Parts for Kravel") } } },
          text = "There's bits of rocket all over the flats from cars that didnae finish. Bring 'em to me, an' both teams'll pay for 'em, separately." },
        { id = "h_rumors", tags = { "news" }, when = { any = { { questActive = TODO_QUEST("The Rumormonger") }, { questActive = TODO_QUEST("Rumors for Kravel") } } },
          text = "Krazek, in Booty Bay. That goblin sells rumors by the pound, an' I buy 'em by the ounce an' sell 'em by the word." },
        { id = "h_goblins", when = { questActive = TODO_QUEST("Get the Goblins Drunk") },
          text = "Here's the plan: the goblin pit boss gets a stout, on me, which is very generous of me. Tomorrow, his crew's a wee bit slow." },
        { id = "h_gnomes", when = { questActive = TODO_QUEST("Get the Gnomes Drunk") },
          text = "Now the gnomes, for fair's fair. If everybody's slow, nobody's slow, an' I collect on my wager." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Totems on yer belt, eh? A fella who talks to rocks probably hears things, an' I like a fella who hears things." },
        { id = "h_hmage", when = { class = "MAGE", race = { "Troll", "Scourge" } }, text = "Got a mage's eye, eh? Folk who can spot a spell on a car before the heat are worth a lot to me, an' I'd keep it quiet, if you catch my meanin'." },
        { id = "h_roguecl", when = { class = "ROGUE" },
          text = "Light feet an' quick hands, eh? Now there's someone I could do business with, quiet-like, if ye know what I mean. Both crews pay well for the right word in the right ear." },
        { id = "h_lockcl", when = { class = "WARLOCK" },
          text = "A warlock at the races! I'll bet ye've got ways of makin' a car go wrong that'd leave no tracks at all. Not that I'd ever ask, of course." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "Smellin' o' the woods, eh? Ye've a nose for things that aren't what they seem, so I'll keep me distance, if it's all the same to ye." },
      },
      again = {
        { id = "h_again", text = "Anythin' else? Quietly, now; the goblin in the next tent's got very big ears." },
        { id = "h_again2", text = "Aye? Lean in, the tent's thin, an' half the flats would pay tae hear what ye're about tae ask." },
      },
      choices = {
        { text = "What isn't what it seems on these flats, Kravel?", next = "xdruid", when = { class = "DRUID" } },
        { text = "You're rigging races. I could tell the crews.", tag = "Intimidate", next = "hush",
          check = { pass = { any = { { trait = "stern" }, { minLevel = 40 } } } },
          fail = { next = "laugh" } },
        { text = "What's the sure thing?", next = "sure" },
        { text = "You seem to sell a little of everything.", next = "trade" },
        { text = "What was in that stout?", next = "stout", when = { any = { { questActive = TODO_QUEST("Get the Goblins Drunk") }, { questActive = TODO_QUEST("Get the Gnomes Drunk") }, { questDone = TODO_QUEST("Get the Goblins Drunk") } } } },
        { text = "The Light frowns on rigged races.", next = "light", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "I didn't expect a dwarf out here among goblins.", next = "dwarf", when = { race = "Dwarf" } },
        { text = "One schemer to another: what's the angle?", next = "x_rogue", when = { class = "ROGUE" } },
        { text = "What would you pay to hear what the elements know, Kravel?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "What would a spellcaster be worth to you here?", next = "xhcast", when = { class = "MAGE", race = { "Orc", "Troll", "Scourge" } } },
        { text = "What kind of business, Kravel?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "You seem to want me to curse a car. It would cost you.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Do the racing crews ever hire muscle, Kravel?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "What would patient eyes see around the raceway, Kravel?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "I didn't hear any of this.", next = "END", fx = { affinity = 1 } },
      },
    },
    hush = {
      lines = { { id = "hu_default", text = "Now, now, nobody's rigged a thing, an' a friend wi' a short memory is a friend I'd remember kindly. We understand each other?" } },
      choices = {
        { text = "We do, Kravel.", next = "END", reply = "Good, I knew ye were a sensible sort, so off ye go, an' enjoy the races with a lighter heart an' a heavier purse.", fx = { affinity = -1, align = { order = -1 } } },
        { text = "No, Kravel. I saw what I saw.", next = "END", reply = "Suit yerself, friend, but memory's a funny thing out here, an' the sun has a way o' makin' folk forget.", fx = { align = { order = 1 } } },
      },
    },
    laugh = {
      lines = { { id = "la_default", text = "Tell 'em! Pozzik'll think I'm helpin' Fizzle, Fizzle'll think I'm helpin' Pozzik, an' both'll pay me to stop." } },
      choices = { { text = "...", next = "BACK" } },
    },
    sure = {
      lines = { { id = "s_default", text = "There's no such thing as a sure thing. That's why I make 'em." } },
      choices = {
        { text = "How?", next = "sure_how" },
        { text = "Of course you do.", next = "BACK", fx = { affinity = 1, trait = { skeptical = 1 } } },
      },
    },
    sure_how = {
      lines = { { id = "sh_default", text = "Little things, like a delivery that arrives one wee piece short. Who'd miss one small worthless piece? Only a car doin' its top speed, that's who." } },
      choices = {
        { text = "That's a racing crew's order you're shorting.", next = "BACK", reply = "Is it? Well, the crews have plenty o' parts, an' they'll never miss one wee bolt, I promise ye.", fx = { align = { honor = 1 }, affinity = -1 } },
        { text = "Clever, I'll grant you.", next = "BACK", reply = "Aye, it is, an' I'm glad someone appreciates the craft o' it, because the crews certainly don't.", fx = { affinity = 2, align = { order = -1 } } },
      },
    },
    trade = {
      lines = { { id = "t_default", text = "Parts, mostly, since there's rocket scattered all over these flats, an' errands, an' words. A word from Booty Bay is worth more here than a gear, if it's the right word." } },
      choices = {
        { text = "Who do you buy words from?", next = "trade_words" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    trade_words = {
      lines = { { id = "tw_default", text = "Krazek, in Booty Bay, an' a few others who'd rather I didnae say. Every rumor has a buyer, an' the trick's sellin' it twice." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { learn = { "steamwheedle" } } } },
    },
    stout = {
      lines = { { id = "st_default", text = "A Fool's Stout, an' a wee bit of somethin' extra from a friend in Booty Bay. Nothin' harmful, mostly; they'll wake up a touch slow an' very thirsty." } },
      choices = {
        { text = "That's poisoning, Kravel.", next = "BACK", reply = "Poisonin's a strong word, friend, I'd call it a wee hospitality, an' nobody's ever died of a slow mornin'.", fx = { align = { honor = 1 }, affinity = -2 } },
        { text = "Slow and thirsty sounds like fair racing to me.", next = "BACK", reply = "Now ye're seein' it my way, an' I'll pour ye a pint o' the plain stuff tae celebrate.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    light = {
      lines = { { id = "li_default", text = "Does it? Well, the Light's no' placin' bets, so it's no' my concern. Pray for the losers if ye like; they'll need it more than me." } },
      choices = {
        { text = "I'll pray for you too, Kravel.", next = "BACK", reply = "Pray all ye like, friend, an' if the Light picks a winner, I'd be obliged if ye passed on the tip.", fx = { affinity = -1, align = { light = 1 }, trait = { pious = 1 } } },
        { text = "The losers can pray for themselves, then.", next = "BACK", reply = "Ha, that's the spirit, an' I'll buy ye a drink for sayin' it, from my winnings.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    dwarf = {
      lines = { { id = "dw_default", text = "Ironforge has its forges an' its rules. Out here there's no rules, just goblins an' gnomes with more gold than sense. A dwarf could get used to it." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { affinity = 2 } } },
    },
    x_rogue = {
      lines = {
        { id = "xr_default", text = "Hush, friend, and your hands where I can see them, because I know exactly what you are. Nobody's rigged a thing out here, and if somebody had, the last soul they'd tell is a professional." },
      },
      choices = {
        { text = "Cut me in, or I talk to the crews.", next = "BACK", reply = "Ha, there's a professional, an' I'll cut ye in, but quietly, an' ye'll forget my name when ye leave.", fx = { affinity = -1, align = { honor = -1 } } },
        { text = "I'm not working today, Kravel. Relax.", next = "BACK", reply = "Good, good, then we're just two friends at the races, an' I'll stop watchin' yer hands, mostly.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "A fair bit, if they could tell me which engine's runnin' hot before the heat, an' nothin' at all if they talked about it after. Information's the only thing on these flats worth more than fuel." } },
      choices = {
        { text = "Name your price, Kravel, and I'll name mine.", next = "BACK", reply = "Now we're talkin', friend, an' I'll name mine over a pint, where the crews can't hear us.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I don't sell tips on rigged races.", next = "BACK", reply = "Suit yerself, friend, but the tips get sold whether ye like it or not, so ye might as well get paid.", fx = { align = { honor = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Depends what they know, don't it? If the wind tells you which car's runnin' rough before the heat, that's worth a coin or two, an' nobody needs to know where the tip came from." } },
      choices = {
        { text = "The spirits aren't for sale, Kravel, and certainly not to you.", next = "BACK", reply = "No offence meant, friend, an' I'll take my business tae the wind direct, if it ever learns tae talk.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Make me an offer, and we'll see what the wind says.", next = "BACK", reply = "Hah, aye, a shaman I can work with, an' I'll be waitin' for that whisper, with coin in hand.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },


  topics = {
    background = { { id = "tp_ba", text = "A dwarf who found the flats more profitable than the mountain. That's all the story ye need." } },
    advice = { { id = "tp_ad", text = "Never drink anythin' at a racetrack ye didnae pour yerself. Trust me on that one." } },
    mirage_raceway = { { id = "tp_raceway", text = "Two crews, one track, an' a crowd that'll bet on anything. Paradise." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's got the best bookies in Kalimdor, and I know them all by name. I'd tell you which ones to trust, but then I'd have to charge you." } },
    steamwheedle = { { id = "tp_steamwheedle", text = "The Cartel likes a sure thing, and so do I. I bet on both teams, and I always come out ahead." } },
    magni = { { id = "tp_magni", text = "King Magni is a fine dwarf, and he runs a fine city. I left it because the bets were too small." } },
    gnomeregan = { { id = "tp_gnomeregan", text = "The gnomes lost their city, and now they've got nothing to do but race. I bet on them sometimes, when the odds are good." } },
    _none = { { id = "tp_none", text = "That one's not for sale, an' the trouble is, I don't have it." } },
  },
}

-- Gnome Pit Boss
P:NPC {
  key = "tn_gnome_pit_boss", id = TODO_NPC("Gnome Pit Boss"), name = "Gnome Pit Boss",
  race = "Gnome", gender = "male", bible = "bibles/thousandneedles.md", role = "questgiver", tier = "quest",
  communities = { "mirage_raceway" }, temper = { "precise", "eager" }, values = { "craft", "ingenuity" },
  notices = { "craft", "class" },
  impression = {
    first = "He times the crew by the fall of a spanner.",
    third = "{name} met the Gnome Pit Boss, who times repairs on the Shimmering Flats.",
  },
  greetings = {
    { id = "g_default", text = "Please step over the line. We've just got the footprints in the right places." },
    { id = "g_back", when = { metBefore = true }, text = "Back in less time than it takes to change an axle, I hope!" },
  },
  notice = {
    { id = "n_craft", cat = "craft", when = { profession = "Engineering" }, text = "Another engineer! Perhaps you can settle a question about the ideal distance between a mechanic and a spanner." },
    { id = "n_class", cat = "class", when = { class = "MAGE" }, text = "If you conjure any water, please keep it well away from the timing marks. They're drawn in chalk." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "hello_default", text = "Fizzle wants a faster car. My crew can give him three more seconds without touching the engine, provided everybody puts the tools back exactly where they picked them up." },
        { id = "hello_beer", when = { questActive = TODO_QUEST("Get the Gnomes Drunk") }, tags = { "news" }, text = "Is that stout for the crew? Excellent! We can drink a toast to our fastest wheel change, just as soon as I've recorded the time." },
        { id = "hello_morning", when = { questDone = TODO_QUEST("Get the Gnomes Drunk") }, tags = { "news" }, text = "I've checked the clock twice since that toast. It seems to be ticking much louder than it used to." },
      },
      again = {
        { id = "h_again1", text = "I can listen while I reset the clock." },
        { id = "h_again2", text = "You have until the next practice stop." },
      },
      choices = {
        { text = "Show me where the three seconds go.", next = "seconds" },
        { text = "What does the salt do to the wheels?", next = "salt" },
        { text = "The goblins look ready to start.", next = "rival" },
        { text = "I'd put the spanners on a belt.", next = "tools", when = { profession = "Engineering" } },
        { text = "I'll stay behind the line.", next = "END" },
      },
    },
    seconds = {
      lines = { { id = "seconds_default", text = "Drop a spanner from waist height. Before it hits the ground, the next pair of hands should be closing around a fresh one. Now do that six times." } },
      choices = {
        { text = "Who picks up the first one?", next = "drop" },
        { text = "I can see how that adds up.", next = "BACK" },
      },
    },
    drop = {
      lines = { { id = "drop_default", text = "That's the clever part. It lands in a sling. The sling tips it into a tray, and the tray slides straight back to the first mechanic." } },
      choices = {
        { text = "What happens if the tray sticks?", next = "jam" },
        { text = "Fizzle ought to see that.", next = "BACK" },
      },
    },
    jam = {
      lines = { { id = "jam_default", text = "Then I crawl under the car and fetch it. The three seconds are an average, you understand." } },
      choices = {
        { text = "I'll stand clear of the tray.", next = "BACK" },
      },
    },
    salt = {
      lines = { { id = "salt_default", text = "It packs itself into every little gap. We brushed the hubs clean yesterday and had enough left over to draw the line you're standing beside." } },
      choices = {
        { text = "I'll be careful where I step.", next = "BACK" },
      },
    },
    rival = {
      lines = { { id = "rival_default", text = "They always look ready. Pozzik sends a fellow out to polish the nose of the car while the rest are still arguing over which way the wheels turn." } },
      choices = {
        { text = "I'd better check on the other pit.", next = "BACK" },
      },
    },
    tools = {
      lines = { { id = "tools_default", text = "We tried that. A short mechanic leaning over a spinning wheel should have absolutely nothing dangling from a belt. I'll spare you the figures." } },
      choices = {
        { text = "The tray sounds safer.", next = "BACK" },
      },
    },
  },
  topics = {
    gnomeregan = { { id = "tp_gnomeregan", text = "We used to time the trip between workshops by the tram bells. I miss having a clock the whole city could hear." } },
    _none = { { id = "tp__none", text = "We haven't tried that yet. Give me a pencil and about four heats." } },
  },
}

-- Goblin Pit Boss
P:NPC {
  key = "tn_goblin_pit_boss", id = TODO_NPC("Goblin Pit Boss"), name = "Goblin Pit Boss",
  race = "Goblin", gender = "male", bible = "bibles/thousandneedles.md", role = "questgiver", tier = "quest",
  communities = { "mirage_raceway" }, temper = { "bold", "shrewd" }, values = { "profit", "speed" },
  notices = { "craft", "class" },
  impression = {
    first = "He sells the same patch of paint twice.",
    third = "{name} discussed the price of speed with the Goblin Pit Boss.",
  },
  greetings = {
    { id = "g_default", text = "If you're standin' in the pit, pal, I need a wrench in your hand or a sponsor on your shirt." },
    { id = "g_back", when = { metBefore = true }, text = "There you are! I thought the gnomes had signed you while my back was turned." },
  },
  notice = {
    { id = "n_craft", cat = "craft", when = { profession = "Engineering" }, text = "You look handy with a wrench. How do you feel about gettin' paid in tickets?" },
    { id = "n_class", cat = "class", when = { class = "ROGUE" }, text = "Those are quick hands, friend. Use 'em on our wheels and keep 'em out of my till." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "hello_default", text = "See that little bare spot on the side of Pozzik's car? For a reasonable sum I can put your name there, big enough to read all the way across the Flats." },
        { id = "hello_beer", when = { questActive = TODO_QUEST("Get the Goblins Drunk") }, tags = { "news" }, text = "You're bringing my crew stout and you don't want a single copper? Somebody get this fine customer a cup before they change their mind!" },
        { id = "hello_after", when = { questDone = TODO_QUEST("Get the Goblins Drunk") }, tags = { "news" }, text = "Listen, pal, could you keep it down? I've got six mechanics asking for shade and a seventh trying to crawl under the salt." },
      },
      again = {
        { id = "h_again1", text = "Make it quick, the paint's drying." },
        { id = "h_again2", text = "Keep talking, pal. I can count copper by feel." },
      },
      choices = {
        { text = "That spot already has a name on it.", next = "spot" },
        { text = "Is that wheel meant to be over there?", next = "wheel" },
        { text = "The gnomes have a new way to save time.", next = "rivals" },
        { text = "I charge by the hour for repairs.", next = "wrench", when = { profession = "Engineering" } },
        { text = "I'll leave you to the race.", next = "END" },
      },
    },
    spot = {
      lines = { { id = "spot_default", text = "That's the morning sponsor. Turn the plate over and you're looking at the afternoon rate. Now, how would you like to own the sunset?" } },
      choices = {
        { text = "Who can read a name at that speed?", next = "view" },
        { text = "I'll pass on the sunset.", next = "BACK" },
      },
    },
    view = {
      lines = { { id = "view_default", text = "Everybody, if the engine goes. Last time we broke down in front of the stands the sponsor sent flowers." } },
      choices = {
        { text = "I'll think about it if you stall again.", next = "BACK" },
      },
    },
    wheel = {
      big = true,
      lines = { { id = "wheel_default", text = "That depends. If it's ours, I'd appreciate a hand rolling it back. If it's Fizzle's, I can get a tidy sum for express delivery." } },
      choices = {
        { text = "I'd give it straight back. A race ought to be fair.", next = "BACK", reply = "Fine, fine, I'll waive the delivery fee. They'll still owe me for storage.", fx = { align = { honor = 1 } } },
        { text = "Charge them double once the flag goes up.", next = "BACK", reply = "You ever thought about a career in management, pal?", fx = { align = { honor = -1 } } },
        { text = "I'll take a look at the hub first.", next = "BACK" },
      },
    },
    rivals = {
      lines = { { id = "rivals_default", text = "Good for them. Every minute they spend explaining it to spectators is another minute I can sell those spectators a seat." } },
      choices = {
        { text = "I'll let them know you're grateful.", next = "BACK" },
      },
    },
    wrench = {
      lines = { { id = "wrench_default", text = "An hour? Buddy, if the car's still in the pit in an hour, you're gonna have to pay me rent." } },
      choices = {
        { text = "I suppose we can talk about a flat fee.", next = "BACK" },
      },
    },
  },
  topics = {
    steamwheedle = { { id = "tp_steamwheedle", text = "The Cartel likes a fast car, but they love a crowd with nowhere else to spend its money." } },
    _none = { { id = "tp__none", text = "I could find out for a small fee, but you'd get a better price asking around yourself." } },
  },
}
