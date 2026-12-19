-- Arathi folk we'd missed: Field Marshal Oslight (League of Arathor, Refuge Pointe), Deathmaster Dwire (the Defilers, Hammerfall),
-- Doctor Gregory Victor (Horde Trauma, Hammerfall), Narj Deepslice (butcher, Refuge Pointe), Tharlidun (stable master) and Keena (trade goods), Hammerfall.
-- Voice: bibles/arathi_folk.md
local P = RPGDialogueAPI:Pack("rpgd.arathi")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

local Q_AB = TODO_QUEST("The Battle for Arathi Basin!")
local Q_CTRL4 = TODO_QUEST("Control Four Bases")
local Q_CTRL5 = TODO_QUEST("Control Five Bases")
local Q_TAKE4 = TODO_QUEST("Take Four Bases")
local Q_TAKE5 = TODO_QUEST("Take Five Bases")
local Q_TRAUMA = TODO_QUEST("Horde Trauma")
local Q_TRIAGE = TODO_QUEST("Triage")

---------------------------------------------------------------------------
-- Field Marshal Oslight
---------------------------------------------------------------------------
P:NPC {
  key = "ar_oslight", id = TODO_NPC("Field Marshal Oslight"), name = "Field Marshal Oslight",
  bible = "bibles/arathi_folk.md", role = "soldier", tier = "quest",
  communities = { "refuge_pointe" }, temper = { "proud", "steady" }, values = { "dutiful", "honor" },
  prejudice = { class = "WARLOCK", amount = 11, why = "Arathi officer; his family's farm burned under orcish warlock fire in the Second War." },
  notices = { "race", "class", "reputation" },

  impression = {
    first = "He speaks of Stromgarde's lost farms the way men speak of children.",
    third = "{name} met Field Marshal Oslight, who leads the League of Arathor's fight to retake Arathi Basin for Stromgarde and the Alliance.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's you, and welcome back. Stand at the map with me, soldier, for you've helped win back more of Arathi than most of my men." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "State your name for the roll, then. No, I know it; say your business quickly, for I've farms to win back and little patience left for those who waste my time." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "I know a warlock when one walks into my camp. You'll find no welcome here from me." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "I fought the Horde when its warlocks burned the Arathi farms in the Second War. Say your business quickly." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You've fought for the League without bringing your arts to my table, and I've noticed. Stand at the map, then, but I'll keep an eye on you." },
    { id = "g_default", text = "Another sword for Arathi? Stand easy, soldier, and look at this map with me." },
    { id = "g_back", when = { metBefore = true }, text = "Back at the table, I see. The Basin has changed hands twice since you were last here." },
    { id = "g_honored", when = { reputation = { faction = "League of Arathor", min = "honored" } }, text = "One of the League's own, and a name I've heard at this table more than once. Welcome back, soldier." },
    { id = "g_horde", when = { faction = "Horde" }, text = "You've a nerve walking into Refuge Pointe. Say what you came to say and then leave the way you came." },
  },

  notice = {
    { id = "n_human", cat = "race", when = { race = "Human" },
      text = "Arathi blood, or near enough. Every human in this camp is fighting for a grandfather's field, whether they know it or not." },
    { id = "n_exalted", cat = "reputation", when = { reputation = { faction = "League of Arathor", min = "exalted" } },
      text = "The League has no higher friend than you, and I'll say so to anyone who asks." },
  },

  start = "hello",
  nodes = {
    w2_farms = {
      lines = {
        { id = "w2_farms_l", text = "Give them back to the families who worked them, if any are left, and to the soldiers who bled for them if none are. That's the promise the League made, and I'll see it kept or answer for it myself." },
      },
      choices = {
        { text = "Will the families come back?", next = "w2_farms2" },
        { text = "I had something else on my mind, Field Marshal.", next = "BACK" },
      },
    },
    w2_farms2 = {
      lines = {
        { id = "w2_farms2_l", text = "Some are already writing from Southshore and Menethil, asking after their fields by name. Trollbane's Gap, the old Hemet place, the mill on the river. I keep every letter, and I answer every one, even when the answer is not yet." },
        { id = "w2_farms2_l1", when = { race = "Human" }, text = "Some are already writing from Southshore and Menethil, asking after their fields by name. If your own folk ever held land in Arathi, soldier, write to me, and I'll see the claim is heard." },
      },
      choices = {
        { text = "Let me ask you about something else, Field Marshal.", next = "BACK" },
      },
    },
    dd_rep = {
      lines = { { id = "dd_rep_default", text = "Every name, living or fallen, goes in the League's rolls, and the rolls go back to Stromgarde when the day's done. Arathor was the first kingdom of men, {class}, and we mean to remember who helped it stand up again." } },
      choices = {
        { text = "I fight for Arathor's memory, Field Marshal, not for the rolls.", next = "BACK", reply = "Arathor's memory is what the rolls were made for, soldier. Keep fighting, and keep your head down at the stables.", fx = { align = { honor = 1 } } },
        { text = "I fight for the League's gear. The memory is a bonus.", next = "BACK", reply = "Honest, at least, and the quartermaster won't argue. Just make sure you earn it in the Basin.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind, Field Marshal.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "My father's farm was burned by orcish warlocks in the Second War, and I saw what their fire left behind. I'll take your sword for the League, but not your company at my table." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You've bled in the Basin for Arathor, and I'll not deny it. Speak, then, though I've not forgotten what you are." },
        { id = "h_default", key = true,
          text = "The League of Arathor has sworn to retake Arathi for the humans of Stromgarde and for the Alliance. It is a hard fight, and a fight worth having, and I mean to see it won before I'm too old to ride." },
        { id = "h_active", tags = { "news" }, when = { questActive = Q_AB },
          text = "You've your orders: take the Basin's holdings and hold them, the mine, the mill, the smithy, the stables and the farm. Bring me word of the fight and I'll see you rewarded for it." },
        { id = "h_done", when = { questDone = Q_AB },
          text = "You've fought in the Basin and come back, which is more than some can say. The Defilers felt it, and so did their masters in Undercity." },
        { id = "h_five", when = { questActive = Q_CTRL5 },
          text = "Now take all five at once, soldier, and put the Defilers' banners down across the whole Basin. It's never been done lightly, so pick your companions well." },
        { id = "h_rank", when = { pvpRank = 6 },
          text = "A ranked officer of the Alliance, by your insignia. Good, for the Basin needs leaders as much as it needs blades." },
        { id = "h_dd_rep", tags = { "news" }, when = { reputation = { faction = "League of Arathor", min = "honored" } },
          text = "The League has a long memory for those who fight in the Basin, and your name is written high in it. Stromgarde's old banners fly over the farms again, and you helped raise them." },
      },
      again = {
        { id = "h_again", text = "The map's not going anywhere, soldier, more's the pity." },
        { id = "h_again2", text = "I've a report to write for the Marshal, and any excuse to put it off is a welcome one." },
      },
      choices = {
        { text = "What is the League of Arathor?", next = "league" },
        { text = "Tell me about the Basin.", next = "basin" },
        { text = "Who are the Defilers?", next = "defilers" },
        { text = "How do I take four bases at once?", next = "tactics", when = { questActive = Q_CTRL4 } },
        { text = "My grandfather farmed near Stromgarde.", next = "kin", when = { race = "Human" } },
        { text = "What will you do with the farms once they're retaken?", next = "w2_farms" },
        { text = "I'll be on my way, Marshal.", next = "END" },
        { text = "Does the League remember all who fought in the Basin?", next = "dd_rep", when = { reputation = { faction = "League of Arathor", min = "honored" } } },
      },
    },

    league = {
      lines = { { id = "le_default", text = "Stromgarde's soldiers, what's left of them, and every Alliance volunteer willing to stand with them. Stromgarde was the heart of old Arathor, and when its king died and its walls broke, the rest of the Alliance was too busy to notice." } },
      choices = {
        { text = "Too busy? Or just unwilling?", next = "league_alliance" },
        { text = "Who leads Stromgarde now?", next = "league_lead" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    league_alliance = {
      big = true,
      lines = { { id = "la_default", text = "Stromgarde left the Alliance after the Second War, and Stormwind has a long memory for slights. I'd not say it so plainly in Stormwind, but in Refuge Pointe we say it every night over supper." } },
      choices = {
        { text = "The Alliance owed Stromgarde. It should have come when called.", next = "BACK", reply = "It should have, and I'll go on saying so in every letter I send. Thank you for agreeing.", fx = { align = { order = -1 } } },
        { text = "Stromgarde walked away first. The Alliance kept its word.", next = "BACK", reply = "We did, and we've paid for it with every farm in the Highlands. Perhaps you're right, but it's a hard truth to swallow.", fx = { align = { order = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    league_lead = {
      lines = { { id = "ll_default", text = "The old king is dead and his heirs are scattered, so the crown is a question nobody here can answer. Until there's a king, the League fights in Stromgarde's name, and I'll take my orders from the flag." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    basin = {
      lines = { { id = "ba_default", text = "The richest valley in Arathi: a gold mine, a lumber mill, a smithy, the stables and the great farm. Whoever holds them feeds and arms an army, and right now the Forsaken mean it to be theirs." } },
      choices = {
        { text = "What does the Horde want with farmland?", next = "basin_why" },
        { text = "What's it like down there?", next = "basin_fight" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    basin_why = {
      lines = { { id = "bw_default", text = "The Forsaken don't eat, soldier, so it isn't the grain they want. They want the mine and the timber for their war, and they want the land empty of the living, and that frightens me more than any army." } },
      choices = {
        { text = "Then we stop them in the Basin.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    basin_fight = {
      big = true,
      lines = { { id = "bf_default", text = "Fast and bloody and never finished, because a base held at dawn is lost by noon. Some of my officers say we should burn what we can't hold, and I've not yet decided if they're wise or only tired." } },
      choices = {
        { text = "Burn nothing. We're here to take it back whole.", next = "BACK", reply = "That's my view as well, and I'll keep my officers to it. Arathor deserves to be retaken, not razed.", fx = { align = { light = 1 } } },
        { text = "Burn it. I'd rather see ash than a Forsaken granary.", next = "BACK", reply = "Some of my officers would cheer you, and I'm not sure they're wrong. I'll take it under advisement.", fx = { align = { light = -1 } } },
      },
    },

    defilers = {
      lines = { { id = "df_default", text = "The Dark Lady's own, sent out of Hammerfall to claim the Basin for Undercity. They wear black and they don't tire, and their Deathmaster is said to have been an Arathi woman once." } },
      choices = {
        { text = "An Arathi woman? Do you know her name?", next = "defilers_name" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    defilers_name = {
      lines = { { id = "dn_default", text = "If I did, I'd not say it. Whoever she was died with this land, and what walks in Hammerfall wearing her face doesn't deserve to have her name in its mouth." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },

    tactics = {
      lines = { { id = "ta_default", text = "Don't spread thin, soldier, that's how the Defilers win. Take the stables and the mill on the high ground, hold them hard, and send your fastest riders for the rest when the enemy commits." } },
      choices = { { text = "Understood, Marshal.", next = "BACK", fx = { trait = { patient = 1 } } } },
    },

    kin = {
      lines = { { id = "ki_default", text = "So it's his field you're fighting for as much as the Alliance. I hope you'll see it ploughed again, and I hope I'll be there to see it with you." } },
      choices = { { text = "So do I, Marshal.", next = "BACK", fx = { affinity = 2 } } },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The Basin, the League, Stromgarde, and every farm between here and Thoradin's Wall." } },
    background = { { id = "tp_bg", text = "A Stromgarde soldier since I was old enough to lift a shield, and a marshal since there were few enough left to make me one.", next = "league" } },
    _none = { { id = "tp_none", text = "That's not the war, soldier, and the war takes all my thinking these days." } },
  },
}

---------------------------------------------------------------------------
-- Deathmaster Dwire
---------------------------------------------------------------------------
P:NPC {
  key = "ar_dwire", id = TODO_NPC("Deathmaster Dwire"), name = "Deathmaster Dwire",
  bible = "bibles/arathi_folk.md", role = "soldier", tier = "quest",
  communities = { "hammerfall" }, temper = { "sharp", "proud" }, values = { "loyal", "ruthless" },
  notices = { "race", "reputation" },

  impression = {
    first = "She calls Refuge Pointe a weed she hasn't had time to pull.",
    third = "{name} met Deathmaster Dwire, who leads the Defilers' campaign for Arathi Basin on behalf of the Dark Lady.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You've returned. Good. The Dark Lady keeps a list of those who serve her well, and your name sits near the top of it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've returned. Either the Basin spat you out or you've come for more, and I care very little which." },
    { id = "g_default", text = "Another of the living come to fight for the dead. Good, the Defilers take all sorts." },
    { id = "g_back", when = { metBefore = true }, text = "You've returned. Either the Basin spat you out, or you've come for more." },
    { id = "g_honored", when = { reputation = { faction = "The Defilers", min = "honored" } }, text = "One of ours, and a useful one. The Dark Lady keeps a list of those who serve her well, and your name is on it." },
  },

  notice = {
    { id = "n_undead", cat = "race", when = { race = "Scourge" },
      text = "One of the Forsaken. You'll understand the Basin better than the orcs do, I think." },
  },

  start = "hello",
  nodes = {
    w2_judge = {
      lines = {
        { id = "w2_judge_l", text = "By what they bring back from the Basin, not by what they say about it afterward. The orcs boast, the trolls sing, and my Forsaken simply drop the crate at my feet. I know which I prefer." },
      },
      choices = {
        { text = "And the ones who don't come back?", next = "w2_judge2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w2_judge2 = {
      lines = {
        { id = "w2_judge2_l", text = "Some of them do, eventually, in a cart from the Spirit Healer, and they go back in. That is the great advantage of the dead, and the League has never understood it. We are already past fearing the thing they fear most." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_orcs = {
      lines = {
        { id = "w2_orcs_l", text = "Drum Fel is loud and his grunts are louder, but they hold the fort, and they don't ask questions about what we keep in our crates. I can work with that. I can work with almost anything that doesn't breathe down my neck." },
      },
      choices = {
        { text = "Do they trust you?", next = "w2_orcs2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w2_orcs2 = {
      lines = {
        { id = "w2_orcs2_l", text = "Not in the least, and they're right not to. But they trust the Warchief, and the Warchief trusts the Dark Lady to keep her word. For now, that is enough to keep axes and blades pointed at the same enemy." },
      },
      choices = {
        { text = "The Horde stands because it keeps its pacts.", next = "BACK", reply = "An orc's creed, though I'll admit it's not a bad sentiment for the dead to borrow.", fx = { align = { order = 1 } } },
        { text = "Pacts last until someone stronger breaks them.", next = "BACK", reply = "Yes, and the Dark Lady knows it better than anyone. Say it quietly, though; the orcs have sharp ears.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "We must not allow the Alliance to swell their foothold in Arathi, and that tiny camp at Refuge Pointe will grow if nobody stamps on it. The Basin's mines and fields belong to the Dark Lady now, and the Defilers are here to make the living understand it." },
        { id = "h_active", tags = { "news" }, when = { questActive = Q_AB },
          text = "You've been sent into the Basin. Take the holdings, hold them, and leave the League's banners in the mud where they belong." },
        { id = "h_take5", when = { questActive = Q_TAKE5 },
          text = "Take all five bases at once and leave the League scattered and howling. Do that and even the orcs will remember your name." },
        { id = "h_done", when = { questDone = Q_AB },
          text = "You fought in the Basin and came back to tell me, and the League buried some of its own because of it. That pleases me more than it should." },
        { id = "h_orc", when = { race = "Orc" },
          text = "An orc, come to fight in the hills where Doomhammer fell. I'm told that means something to your people." },
        { id = "h_dd_rep", tags = { "news" }, when = { reputation = { faction = "The Defilers", min = "honored" } },
          text = "The Defilers know your name well by now, and the living in the Basin have begun to learn it. That's the right order of things." },
      },
      again = {
        { id = "h_again", text = "The dead are patient, but I am not. Speak." },
      },
      choices = {
        { text = "The Basin matters that much to the Forsaken?", next = "dw_basin" },
        { text = "Why does Undercity want the Basin?", next = "why" },
        { text = "Tell me about the League of Arathor.", next = "league" },
        { text = "What were you, before?", next = "before" },
        { text = "Any advice for taking four bases?", next = "tactics", when = { questActive = Q_TAKE4 } },
        { text = "Your fight is my fight, Deathmaster.", next = "loyal", when = { race = "Scourge" } },
        { text = "How do you judge a Defiler's worth?", next = "w2_judge" },
        { text = "What do you think of the orcs at Hammerfall?", next = "w2_orcs" },
        { text = "Farewell, Deathmaster.", next = "END" },
      },
    },

    dw_basin = {
      lines = {
        { id = "dwb_default", narr = "He stares down the valley toward the distant farms, his voice flat and cold.", text = "Many of us farmed it, before. These were human lands, and we were human. The League of Arathor calls us monsters for walking back onto our own fields. I call it coming home with a sharper scythe." },
      },
      choices = {
        { text = "Did you farm here yourself?", next = "dw_ba_farm" },
        { text = "What will you do with it, if you win?", next = "dw_ba_win" },
        { text = "Take back what was yours. The living lost their claim.", next = "dw_ba_take", fx = { align = { order = 1 } } },
        { text = "The past is gone. Fighting over it changes nothing.", next = "dw_ba_past", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    dw_ba_farm = {
      lines = {
        { id = "dwbf_default", text = "The mill, as it happens. My family ground grain there for four generations. Now a League sergeant sleeps in my father's bed. I intend to wake him." },
      },
      choices = {
        { text = "I'll help you wake him.", next = "BACK", reply = "Good. Then sign with the Defilers and bring me banners.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    dw_ba_win = {
      lines = {
        { id = "dwbw_default", text = "Grind grain again, perhaps. The dead don't need bread, but the Horde does, and the Dark Lady has promised the mills to those who take them. It is a strange thing, to want so ordinary a reward." },
      },
      choices = {
        { text = "Ordinary things matter.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    dw_ba_take = {
      lines = {
        { id = "dwbt_default", narr = "Something like satisfaction crosses his gaunt face.", text = "Yes. The plague took our lives. The League won't take our lands as well. Every flag we plant there is a gravestone turned right side up." },
      },
      choices = {
        { text = "Then let's plant flags.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    dw_ba_past = {
      lines = {
        { id = "dwbp_default", text = "Easy words for someone whose past still breathes. The dead have nothing but the past, friend. Take it from us and what remains? A corpse with nowhere to stand." },
      },
      choices = {
        { text = "I hadn't thought of it that way.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "wh_default", text = "Ore from the mine, timber from the mill and iron from the smithy, enough to arm Undercity for a generation. And because every acre the living hold is an acre that will one day send soldiers against us." } },
      choices = {
        { text = "What happens to the farmers?", next = "why_farmers" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    why_farmers = {
      big = true,
      lines = { { id = "wf_default", text = "There are none, only League soldiers in farmers' coats. Those who stay and lay down their arms may live, I suppose, though Undercity would find a use for them either way." } },
      choices = {
        { text = "Spare whoever surrenders. We're not the Scourge.", next = "BACK", reply = "We are not, and we do not pretend to be. Spare them, then, and I'll put them to work in the stables.", fx = { align = { light = 1 } } },
        { text = "A use either way. That sounds like the Dark Lady's mercy.", next = "BACK", reply = "You understand her mercy precisely. The living ones dig our ditches, and the dead ones go to the apothecaries, and none of it is wasted.", fx = { align = { light = -1 } } },
      },
    },

    league = {
      lines = { { id = "le_default", text = "Stromgarde's leftovers and whatever Alliance volunteers they can shame into joining them. They fight hard for land their king couldn't hold, and I respect it the way I'd respect a dog that bites." } },
      choices = {
        { text = "Do they ever win?", next = "league_win" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    league_win = {
      lines = { { id = "lw_default", text = "Some days, and on those days I write a letter to Undercity that nobody enjoys reading. Then we take it back, because they have to sleep and we do not." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },

    before = {
      lines = { { id = "be_default", text = "Something I don't discuss with the living, or with orcs, or with anyone who asks with that tone. I knew these fields once, and that's all you'll have from me." } },
      choices = {
        { text = "Does it hurt, fighting over your own fields?", next = "before_hurt" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    before_hurt = {
      big = true,
      lines = { { id = "bh_default", text = "Hurt is a word for the living. I feel something when I see the old farm wall by the stables, and I've decided it's anger, because anger is useful." } },
      choices = {
        { text = "Anger's useful. Keep it close.", next = "BACK", reply = "I intend to, and to aim it at the League's farms. They took mine first.", fx = { align = { order = -1 } } },
        { text = "Set the anger down. Duty serves the Dark Lady better.", next = "BACK", reply = "Duty, then, and the anger can wait. It waits better than I do.", fx = { align = { order = 1 } } },
      },
    },

    tactics = {
      lines = { { id = "ta_default", text = "The League always rushes the stables because it's nearest to their gate. Let them, then take the mine and the blacksmith while they're busy feeling clever." } },
      choices = { { text = "Understood.", next = "BACK", fx = { trait = { cunning = 1 } } } },
    },

    loyal = {
      lines = { { id = "lo_default", text = "Good. The orcs fight for glory and the trolls for their spirits, but we fight because the living will never let us rest. Remember that when they plead." } },
      choices = { { text = "I'll remember.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The Basin, the League, and the Dark Lady's will. Ask." } },
    background = { { id = "tp_bg", text = "I was Arathi once, and now I am the Dark Lady's, and that is all of it.", next = "before" } },
    _none = { { id = "tp_none", text = "That doesn't concern the Defilers, so it doesn't concern me." } },
  },
}

---------------------------------------------------------------------------
-- Doctor Gregory Victor
---------------------------------------------------------------------------
P:NPC {
  key = "ar_victor", id = TODO_NPC("Doctor Gregory Victor"), name = "Doctor Gregory Victor",
  title = "Trauma Surgeon",
  bible = "bibles/arathi_folk.md", role = "questgiver", tier = "quest",
  communities = { "hammerfall" }, temper = { "sharp", "brisk" }, values = { "craft", "care" },
  notices = { "craft", "kit", "race" },

  impression = {
    first = "Pass his examination and he calls you doctor, otherwise you are patient.",
    third = "{name} met Doctor Gregory Victor, head trauma surgeon of Horde Trauma in Hammerfall.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Doctor {name}, welcome back to Horde Trauma! Wash your hands and come in, for you're the one colleague I'm always glad to see." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "My tent again. Are you bleeding, or are you simply in the way? Either way, keep your hands off my instruments." },
    { id = "g_default", text = "Greetings, {name}. I am Doctor Gregory Victor, head trauma surgeon of Horde Trauma. Are you bleeding, or are you here to learn?" },
    { id = "g_back", when = { metBefore = true }, text = "Walking upright, I see. Excellent, that's one fewer patient cluttering up my tent." },
    { id = "g_doctor", when = { questDone = Q_TRIAGE }, text = "Doctor {name}, welcome back to Horde Trauma. Wash your hands before you touch anything." },
  },

  notice = {
    { id = "n_aid", cat = "craft", when = { profession = { name = "First Aid", min = 225 } },
      text = "Your bandaging is very nearly competent. Very nearly." },
    { id = "n_hurt", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Your armor is in pieces, which tells me whatever was under it is also in pieces. Sit on that cot." },
  },

  start = "hello",
  nodes = {
    dv_enemy = {
      lines = {
        { id = "dv_enemy_l", narr = "He pauses with a scalpel half wiped, and his jaw clicks.", text = "I have, once, and I would again, though the Deathmaster would rather I did not mention it. A League footman was left behind at the Basin's farm with an arrow in his thigh, and Mortis brought him to me for questioning. He could not answer questions while he was bleeding to death, so I stopped him bleeding first." },
      },
      choices = {
        { text = "What became of him afterwards?", next = "dv_en_after" },
        { text = "Did the Deathmaster punish you for it?", next = "dv_en_dwire" },
        { text = "A healer's duty is to every wounded body, friend or foe.", next = "dv_en_duty", fx = { align = { light = 1 } } },
        { text = "Let the enemy bleed. Our own wounded come first, always.", next = "dv_en_ours", fx = { align = { light = -1 } } },
        { text = "Let's leave the footman there. Something else.", next = "BACK" },
      },
    },
    dv_en_after = {
      lines = { { id = "dv_en_after_l", text = "He was exchanged for two of ours, which Twing tells me was a very good rate. He thanked me on the way out, then saw my face properly and was sick on my boots, which I have decided to count as a review." } },
      choices = {
        { text = "A mixed review, then.", next = "BACK", reply = "The best I have had from the living in years.", fx = { affinity = 1 } },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    dv_en_dwire = {
      lines = { { id = "dv_en_dwire_l", text = "Dwire called it a waste of thread, and I told her thread is cheaper than ignorance. A dead prisoner tells you nothing, while a living one told Mortis which roads the League's wagons use, and the Defilers ate well that week." } },
      choices = {
        { text = "So mercy paid for itself.", next = "BACK", reply = "It usually does, though nobody ever believes it.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    dv_en_duty = {
      lines = { { id = "dv_en_duty_l", text = "I wish more of the living thought so. Flesh is flesh on my table, whatever colours it wore that morning, and I swore an oath in Lordaeron that the plague did not unswear." } },
      choices = {
        { text = "Then the oath outlived you.", next = "BACK", reply = "Quite a few things did. That one I am glad of.", fx = { affinity = 1 } },
        { text = "Something else, Doctor.", next = "BACK" },
      },
    },
    dv_en_ours = {
      lines = { { id = "dv_en_ours_l", text = "Our own do come first, and if the tent is full, the footman waits outside with the crows. But an empty cot and a bleeding man is a sum even a grunt can do, and I am rather better at sums than most grunts." } },
      choices = {
        { text = "Fair. First our own, then the rest.", next = "BACK", reply = "Triage, exactly, and you have just passed the first lesson.", fx = { affinity = 1 } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    w2_tools = {
      lines = {
        { id = "w2_tools_l", text = "Boiling water, strong spirits and a great deal of shouting at grunts who touch them. The Highlands are filthy, and a wound that festers kills more slowly but more surely than any ogre club." },
      },
      choices = {
        { text = "Where do you get the spirits?", next = "w2_tools2" },
        { text = "Clean wounds, then. Something else.", next = "BACK" },
      },
    },
    w2_tools2 = {
      lines = {
        { id = "w2_tools2_l", text = "Kosco Copperpinch sells me his worst rum by the barrel, and I don't let anyone drink it. He thinks I have a terrible habit. I let him think so, since it keeps the price down." },
      },
      choices = {
        { text = "Clean wounds, then. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Horde Trauma takes the best healers of bandage and splint and teaches them to save lives that the Light and the spirits have given up on. If you've the skill, I'll test you, and if you pass, you'll be a doctor." },
        { id = "h_trauma", tags = { "news" }, when = { questActive = Q_TRAUMA },
          text = "Your trainer sent you, did they? Then you've reached the end of what bandages alone can teach, and it's time for an examination." },
        { id = "h_triage", when = { questActive = Q_TRIAGE },
          text = "Treat the critically injured first, then the badly injured, then the merely injured. Lose six and you fail, and I shan't be gentle with you about it." },
        { id = "h_done", when = { questRecent = { Q_TRIAGE, days = 7 } },
          text = "Miraculous work, doctor, simply miraculous. You've joined the most exclusive company in the Horde, and the only one that does any good." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "A tauren, and your people are gentle with the sick, which I appreciate. Gentleness is wasted on a man bleeding out, however, so I'll teach you to be quick." },
      },
      again = {
        { id = "h_again", text = "Talk while I sterilise these tools." },
      },
      choices = {
        { text = "Would you treat a wounded soldier of the League?", next = "dv_enemy" },
        { text = "What's the examination?", next = "exam", when = { questBefore = Q_TRIAGE } },
        { text = "A Forsaken doctor? Who were you before?", next = "past" },
        { text = "Does the Horde really need you here?", next = "need" },
        { text = "Do you heal the Forsaken differently?", next = "forsaken" },
        { text = "Who assists you here?", next = "gv_assist" },
        { text = "What's the worst wound you see in Arathi?", next = "gv_worst" },
        { text = "How do you keep the tools clean out here?", next = "w2_tools" },
        { text = "Goodbye, Doctor.", next = "END" },
      },
    },
    gv_assist = {
      lines = {
        { id = "gv_assist_1", text = "Whoever passes my examination and is foolish enough to stay. I've had orcs, trolls and one very gentle tauren, and the tauren was the best of them, for he never once flinched at the smell." },
      },
      choices = {
        { text = "Why was the tauren best?", next = "gv_tauren" },
        { text = "Orcs and trolls in a Forsaken surgery. Unusual.", next = "BACK", reply = "Necessary. The Horde bleeds in every colour." },
      },
    },
    gv_tauren = {
      lines = {
        { id = "gv_tauren_1", text = "Steady hands and no squeamishness about the dead, which the living find hard around me. He went back to Thunder Bluff to teach, and I miss him more than I would admit to any of my students." },
      },
      choices = {
        { text = "You just admitted it to me.", next = "BACK", fx = { affinity = 1 } },
        { text = "A good student is hard to lose. Something else.", next = "BACK" },
      },
    },
    gv_worst = {
      lines = {
        { id = "gv_worst_1", text = "Ogre clubs, for they don't cut, they crush, and a crushed limb is a puzzle even I can't always solve. The Boulderfist in the southern hills send me a grunt a week, and half of them I can save." },
      },
      choices = {
        { text = "And the other half?", next = "gv_half" },
        { text = "I'm a healer too. What becomes of the other half?", next = "gv_half", when = { class = { "PRIEST", "SHAMAN", "DRUID" } } },
      },
    },
    gv_half = {
      lines = {
        { id = "gv_half_1", text = "The other half go to the Spirit Healer, and I write their names in a book I keep under the table. I was a surgeon before the plague, and I have kept such a book ever since, though the Dark Lady's apothecaries think it sentimental." },
      },
      choices = {
        { text = "It's not sentimental. It's honourable.", next = "BACK" },
        { text = "A book of names. Something else, Doctor.", next = "BACK" },
      },
    },

    exam = {
      lines = { { id = "ex_default", text = "A field full of wounded soldiers and a bag of triage bandages, and fifteen of them must live. It's the closest thing to a real battle I can arrange without starting one." } },
      choices = {
        { text = "Real soldiers?", next = "exam_real" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    exam_real = {
      big = true,
      lines = { { id = "er_default", text = "Real enough to bleed, and the ones you don't reach in time will not get up again. Some of my students think that's cruel, and I think a doctor who has never lost a patient isn't a doctor yet." } },
      choices = {
        { text = "You're right. Better to learn it here than in the field.", next = "BACK", reply = "And the ones who learn it here live longer in the field. You'll do well in my class.", fx = { align = { order = 1 } } },
        { text = "That's cruel, Doctor. Surely there's a better way.", next = "BACK", reply = "There is a better way, and it's called being quick. Learn it, and nobody dies on my table.", fx = { align = { order = -1 } } },
      },
    },

    past = {
      lines = { { id = "pa_default", text = "A surgeon in Lordaeron, before the plague, with a practice and a lecture hall and a brass plate on the door. I taught young men to cut cleanly, and then I spent the plague cutting more than I'd ever imagined." } },
      choices = {
        { text = "Do you remember your patients?", next = "past_patients" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    past_patients = {
      lines = { { id = "pp_default", text = "Every one, and that's my curse and my qualification. The Dark Lady's apothecaries remember nothing but their formulae, and you can tell from their bedside manner." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { learn = { "new_plague" } } } },
    },

    need = {
      lines = { { id = "ne_default", text = "Count the fronts: Arathi, Ashenvale, Alterac. The shamans can't be everywhere. A grunt with a clean bandage lives long enough for a healer to find him, and that is what I teach." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    forsaken = {
      lines = { { id = "fo_default", text = "Stitch and pray, essentially, though prayer doesn't do much for us. Our flesh doesn't mend on its own, so a Forsaken soldier with a cut is a Forsaken soldier with a cut forever, unless somebody sews it shut." } },
      choices = {
        { text = "That's grim.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Wounds, bandages, triage, and a good deal of old Lordaeron anatomy." } },
    background = { { id = "tp_bg", text = "Surgeon in Lordaeron, then in the plague, and now head of Horde Trauma, which is the only promotion I ever wanted.", next = "past" } },
    _none = { { id = "tp_none", text = "Not a medical question, so I have no medical answer." } },
  },
}

---------------------------------------------------------------------------
-- Narj Deepslice
---------------------------------------------------------------------------
P:NPC {
  key = "ar_narj", id = TODO_NPC("Narj Deepslice"), name = "Narj Deepslice",
  title = "Butcher",
  bible = "bibles/arathi_folk.md", role = "vendor", tier = "service",
  communities = { "refuge_pointe" }, temper = { "hearty", "brisk" }, values = { "practical" },
  notices = { "hunger", "race" },

  impression = {
    first = "He complains about feeding the soldiers, loudly and fondly.",
    third = "{name} met Narj Deepslice, the dwarf who sells meat at Refuge Pointe.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's my best customer, an' I kept the fattest sausages under the cloth for ye, for I knew ye'd come sniffin'." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Buy yer supper an' eat it somewhere I cannae see ye." },
    { id = "g_default", text = "Hungry? Course ye are, for everyone in this camp's hungry, so step up an' let's see what I've got left." },
    { id = "g_back", when = { metBefore = true }, text = "Back for more! I knew ye would, my sausages have that effect." },
  },

  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A proper dwarf! At last, somebody who'll appreciate a well-salted haunch." },
  },

  start = "hello",
  nodes = {
    nj_cleaver = {
      lines = {
        { id = "nj_cleaver_l", narr = "He holds it up to the light, and the edge winks.", text = "Older than my da, even. My grandda forged it in Kharanos for butcherin' rams, an' then the Horde came over the mountains in the Second War, an' he found it took an orc's arm off near as clean. It's been in the family since, an' it's cut more mutton than any blade in Khaz Modan." },
      },
      choices = {
        { text = "Who taught you to use it?", next = "nj_cl_taught" },
        { text = "How do you keep the edge so fine?", next = "nj_cl_edge" },
        { text = "An heirloom like that belongs on a wall, not a chopping block.", next = "nj_cl_wall", fx = { align = { order = 1 } } },
        { text = "A blade's meant to work. Your grandda would agree.", next = "nj_cl_work", fx = { align = { order = -1 } } },
        { text = "Put the cleaver down. I've another question.", next = "BACK" },
      },
    },
    nj_cl_taught = {
      lines = { { id = "nj_cl_taught_l", text = "My da, wi' a whole ram an' a great deal o' shoutin'. He'd make me cut a joint, then cook it an' eat it, so I'd learn what a bad cut tasted like. I learned fast, for I was a hungry lad." } },
      choices = {
        { text = "Hunger's a fine teacher.", next = "BACK", reply = "The finest, an' the cheapest.", fx = { affinity = 1 } },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    nj_cl_edge = {
      lines = { { id = "nj_cl_edge_l", text = "A whetstone from Loch Modan an' an hour every night after the camp's eaten. Jannos offered tae grind it on his wheel once, an' I near took his hand off, so now he asks first." } },
      choices = {
        { text = "A wise smith, Jannos.", next = "BACK", reply = "Wise enough tae keep both hands, anyway.", fx = { affinity = 1 } },
        { text = "Something else, Narj.", next = "BACK" },
      },
    },
    nj_cl_wall = {
      lines = { { id = "nj_cl_wall_l", text = "My mam said the same, an' she hung it over the hearth for three years after Grandda passed. Then the meat went bad for want o' a proper cut, an' she took it down herself. Still, I'll hang it up when I'm done, an' no' a day before." } },
      choices = {
        { text = "That seems a fair bargain.", next = "BACK", reply = "Aye, fair it is, an' the cleaver hasnae complained yet.", fx = { affinity = 1 } },
        { text = "Let's leave it there. Something else.", next = "BACK" },
      },
    },
    nj_cl_work = {
      lines = { { id = "nj_cl_work_l", text = "He would, an' he'd box my ears for keepin' it idle. A blade that sits on a wall is a decoration, an' a dwarf who keeps decorations should've been born an elf." } },
      choices = {
        { text = "Spoken like a true dwarf.", next = "BACK", reply = "There's nae other kind worth speakin' like.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_fresh = {
      lines = {
        { id = "w2_fresh_l", text = "Salt, smoke an' the wind, which is the one thing the Highlands give for free. I hang the haunches on the north side o' the cliff, where the cold comes off the sea, an' they keep a fortnight." },
      },
      choices = {
        { text = "Doesn't anything steal them?", next = "w2_fresh2" },
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    w2_fresh2 = {
      lines = {
        { id = "w2_fresh2_l", text = "The buzzards try, an' I've a sling for them. Once a Witherbark scout tried, an' I've a cleaver for them. He's no' been back, an' I think he's told his friends, for the buzzards are all that come now." },
      },
      choices = {
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    w2_how = {
      lines = {
        { id = "w2_how_l", text = "I followed a contract. The League wanted a butcher an' paid in advance, an' I'd a mind tae see the Highlands. My da said I was a fool for it, an' he was right, but I've no' regretted it yet." },
      },
      choices = {
        { text = "Have you been paid since?", next = "w2_how2" },
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    w2_how2 = {
      lines = {
        { id = "w2_how2_l", text = "Once, at midsummer, an' in Stromgarde coin, which spends nowhere but here. I've a box o' it under my cot. When the war's won I'll have it melted down for a new cleaver an' call it square." },
      },
      choices = {
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Narj Deepslice, butcher, an' the only reason half these soldiers can still lift a sword. Haunches, chops, sausage, the lot, all good Highland meat." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "Bow on yer back, eh? If ye've any boar or raptor in yer bags, I'll no' say no tae a trade, but I'll still sell ye supper." },
      },
      again = {
        { id = "h_again", text = "I've a carcass waitin' on me, so quick now." },
      },
      choices = {
        { text = "That cleaver looks older than you, Narj.", next = "nj_cleaver" },
        { text = "Food in a hungry camp should be shared out fairly.", next = "BACK", reply = "Aye, an' that's how I ration it, a fair portion each, soldier or refugee.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell the best cuts to whoever pays most, and let the rest go hungry.", next = "BACK", reply = "Then ye'd have a riot by supper, an' I'd be the first one they'd come for.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Let me see your meat.", next = "BUSINESS" },
        { text = "Where does it come from?", next = "meat" },
        { text = "How do the soldiers eat?", next = "soldiers" },
        { text = "Who's the hungriest soldier in camp?", next = "nd_hungry" },
        { text = "What would you cook, given a proper kitchen?", next = "nd_kitchen" },
        { text = "How do you keep the meat fresh up here?", next = "w2_fresh" },
        { text = "How did a dwarf butcher end up at Refuge Pointe?", next = "w2_how" },
        { text = "Thanks, Narj.", next = "END" },
      },
    },
    nd_hungry = {
      lines = {
        { id = "nd_hungry_1", text = "Sergeant Maclear, without a doubt, for she eats like a dwarf an' fights like two. She comes in every mornin' for a slab o' boar an' tells me it's the best thing in the Highlands, which is the only reason I put up wi' her bill." },
      },
      choices = {
        { text = "He owes you money?", next = "nd_owe" },
        { text = "A sergeant who praises the cook is wise.", next = "BACK", reply = "Wise an' fed, which is the best kind o' sergeant." },
      },
    },
    nd_owe = {
      lines = {
        { id = "nd_owe_1", text = "The whole camp owes me money, for the League pays me late an' the soldiers eat on credit. I've a slate behind the counter wi' more names than the muster roll, an' I've stopped readin' it." },
      },
      choices = {
        { text = "Will they ever pay?", next = "nd_pay" },
        { text = "Food on credit. You're generous, Narj.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    nd_pay = {
      lines = {
        { id = "nd_pay_1", text = "When the war's won, they say, an' I say I'll be dead by then, an' they laugh. But a hungry soldier cannae fight, an' I'd sooner feed them than watch the ogres take the wall." },
      },
      choices = {
        { text = "That's a good man's choice.", next = "BACK" },
        { text = "Can we turn to something else, Narj?", next = "BACK" },
      },
    },
    nd_kitchen = {
      lines = {
        { id = "nd_kitchen_1", text = "A proper dwarven roast, a whole ram on a spit wi' Dun Morogh herbs, an' a barrel o' Thunderbrew tae wash it down. Instead I've a fire pit, a cleaver an' a great deal o' raptor." },
      },
      choices = {
        { text = "I'm a cook. Raptor can be good, done right.", next = "nd_raptor", when = { profession = "Cooking" } },
        { text = "Raptor can't be that bad.", next = "nd_raptor" },
      },
    },
    nd_raptor = {
      lines = {
        { id = "nd_raptor_1", text = "It can, for it tastes like an old boot, but I've learned a trick wi' it. Soak it overnight in vinegar an' salt, an' then fry it hot an' fast, an' it tastes like a slightly younger boot." },
      },
      choices = {
        { text = "A younger boot. That's progress.", next = "nd_boot" },
        { text = "I'll stick to boar, I think.", next = "BACK" },
      },
    },
    nd_boot = {
      lines = {
        { id = "nd_boot_1", text = "Progress, aye, an' the soldiers eat it without complainin', which is the best a cook can ask for out here. Bring me a fresh boar from the hills, mind, an' I'll show ye what a real cook can do." },
      },
      choices = {
        { text = "I'll bring you a boar.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this another way, Narj.", next = "BACK" },
      },
    },
    meat = {
      lines = { { id = "me_default", text = "Highland boar an' mountain goat, mostly, an' whatever the scouts drag in. Raptor if I'm desperate, though it tastes like an old boot fried in vinegar." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    soldiers = {
      big = true,
      lines = { { id = "so_default", text = "Not as well as they should. The League pays me late, an' the soldiers eat on credit, an' I've stopped keepin' count o' who owes me what." } },
      choices = {
        { text = "Keep counting. A debt's a debt, whoever owes it.", next = "BACK", reply = "I'd like tae, but every time I tally it up I end up feelin' worse. I'll keep a rough count in chalk on the block, at least.", fx = { align = { honor = -1 } } },
        { text = "Good. Men holding the line shouldn't owe for their supper.", next = "BACK", reply = "Aye, I keep sayin' as much tae the League, an' they keep payin' late. Well, I'll keep feedin' them.", fx = { affinity = 1, align = { honor = 1 } } },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Meat, salt, an' who in this camp eats the most, which is Jannos the macecrafter." } },
    _none = { { id = "tp_none", text = "I cut meat, friend, I don't cut gossip." } },
  },
}

---------------------------------------------------------------------------
-- Tharlidun
---------------------------------------------------------------------------
P:NPC {
  key = "ar_tharlidun", id = TODO_NPC("Tharlidun"), name = "Tharlidun",
  title = "Stable Master",
  bible = "bibles/arathi_folk.md", role = "stablemaster", tier = "service",
  communities = { "hammerfall" }, temper = { "steady" }, values = { "loyal", "practical" },
  notices = { "pet", "race" },

  impression = {
    first = "He is proud of every wolf bite on his arms.",
    third = "{name} met Tharlidun, the orc stable master of Hammerfall.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and your beast knew my voice before it saw me. Bring it in; I have the good fodder for it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I will feed your beast, because the beast has done nothing wrong." },
    { id = "g_default", text = "Bring your beast. I'll see it fed." },
    { id = "g_back", when = { metBefore = true }, text = "You return. Your beast remembers me, even if you don't." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { named = true } },
      text = "{pet} has good eyes. Keep them sharp, and your beast will keep you alive." },
  },

  start = "hello",
  nodes = {
    tl_orphans = {
      lines = {
        { id = "tl_orphans_l", narr = "He looks along the kennels and is silent for a long breath.", text = "They wait. A wolf will wait at the gate for a moon or more, and a cat will stop eating until I coax it with blood from Uttnar's block. I have three such beasts now, and I feed them first, because grief makes them weak." },
      },
      choices = {
        { text = "How long do you keep them?", next = "tl_or_long" },
        { text = "Do they ever take to a new master?", next = "tl_or_new" },
        { text = "Give them to young hunters who need a beast.", next = "tl_or_give", fx = { align = { order = 1 } } },
        { text = "Set them loose in the hills. They were wild once.", next = "tl_or_free", fx = { align = { order = -1 } } },
        { text = "Let them rest. I had another question.", next = "BACK" },
      },
    },
    tl_or_long = {
      lines = { { id = "tl_or_long_l", text = "Until they decide. One old wolf waited at the gate for two winters, and then one morning he walked out to the hills and did not come back. I did not stop him, for it was his choice to make." } },
      choices = {
        { text = "That was a kindness.", next = "BACK", reply = "It was what he asked of me, in the way wolves ask.", fx = { affinity = 1 } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    tl_or_new = {
      lines = { { id = "tl_or_new_l", text = "Some do, if the new hunter is patient and does not try to be the old one. A beast knows its master's smell, and it will not be fooled by a borrowed saddle. It must agree again, from the beginning." } },
      choices = {
        { text = "Trust must be earned twice, then.", next = "BACK", reply = "Twice, and the second time is harder.", fx = { affinity = 1 } },
        { text = "Something else, Tharlidun.", next = "BACK" },
      },
    },
    tl_or_give = {
      lines = { { id = "tl_or_give_l", text = "That is what I do, when a beast is ready. A young hunter needs a beast that knows the hills, and a grieving beast needs work, and the Horde needs both. It is a good trade, and nobody is cheated." } },
      choices = {
        { text = "A good trade for all of them.", next = "BACK", reply = "Yes. Even the beast thinks so, after a while.", fx = { affinity = 1 } },
        { text = "I have another question.", next = "BACK" },
      },
    },
    tl_or_free = {
      lines = { { id = "tl_or_free_l", text = "Some I do, the ones who will eat from no hand but the dead one's. The hills are hard, but they are free, and a wolf who chooses them is not lost to the Horde. He is only going home." } },
      choices = {
        { text = "Freedom is something every orc understands.", next = "BACK", reply = "It is. We were caged on this ground once, as you know.", fx = { affinity = 1 } },
        { text = "Let me take this another way.", next = "BACK" },
      },
    },
    w2_hard = {
      lines = {
        { id = "w2_hard_l", text = "A raptor a troll hunter left with me before he went east. It eats twice what a wolf eats and bites twice as often, and it has not forgiven me for taking its saddle off. I like it very much." },
      },
      choices = {
        { text = "Will its master come back?", next = "w2_hard2" },
        { text = "Patience and meat. That's simple enough.", next = "BACK" },
      },
    },
    w2_hard2 = {
      lines = {
        { id = "w2_hard2_l", text = "He has been gone two moons, into the Witherbark hills. If he does not come back by the third, the raptor is mine, and I will ride it to Thoradin's Wall and back to show it the country it was meant for." },
      },
      choices = {
        { text = "Patience and meat. That's simple enough.", next = "BACK" },
      },
    },
    w2_feed = {
      lines = {
        { id = "w2_feed_l", text = "Whatever Uttnar will not sell. Bones, gristle, the heads of buzzards. The wolves do not complain. The hunters' cats are fussier, and I have had to beg Slagg for scraps from his fire to keep them quiet." },
      },
      choices = {
        { text = "Does Slagg give them?", next = "w2_feed2" },
        { text = "Patience and meat. That's simple enough.", next = "BACK" },
      },
    },
    w2_feed2 = {
      lines = {
        { id = "w2_feed2_l", text = "He does, after a speech about wasting good meat on beasts. Then he watches the cats eat, and he smiles when he thinks I am not looking. Every orc in this fort is softer than he lets you see." },
        { id = "w2_feed2_l1", when = { class = "HUNTER" }, text = "He does, after a speech, and he would do it for your beast, too, hunter. Then he watches them eat, and smiles when he thinks I am not looking. Every orc in this fort is softer than he lets you see." },
      },
      choices = {
        { text = "Patience and meat. That's simple enough.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Tharlidun, and I keep the beasts of Hammerfall. Wolves, raptors, the hunters' pets, all of them eat before I do, so tell me what you need and let me get back to them." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "Hunters I like. Leave your beast with me and I'll treat it as my own, which is better than I treat most people." },
      },
      again = {
        { id = "h_again", text = "Something more? Speak plainly, and slowly. The grey one bites strangers who wave their hands about." },
      },
      choices = {
        { text = "What becomes of beasts whose masters never return?", next = "tl_orphans" },
        { text = "I need to stable my pet.", next = "BUSINESS" },
        { text = "How did you get those bites?", next = "bites" },
        { text = "Does Hammerfall mean anything to you?", next = "hammerfall" },
        { text = "How do you train a wolf?", next = "th_train" },
        { text = "What do the wolves think of the Forsaken?", next = "th_forsaken" },
        { text = "Which beast in your care is the hardest?", next = "w2_hard" },
        { text = "What do you feed so many animals?", next = "w2_feed" },
        { text = "Farewell, Tharlidun.", next = "END" },
      },
    },
    th_train = {
      lines = {
        { id = "th_train_1", text = "With patience and meat, and a willingness to be bitten. A wolf does not obey, it agrees, and once it agrees, it will follow you through fire. My wolves have carried riders from here to the Barrens and back." },
      },
      choices = {
        { text = "To the Barrens? That's a long ride.", next = "th_ride" },
        { text = "I'm a hunter. I know the price of trust.", next = "th_ride", when = { class = "HUNTER" } },
        { text = "Patience and meat. That's simple enough.", next = "BACK" },
      },
    },
    th_ride = {
      lines = {
        { id = "th_ride_1", text = "Then you know what a wolf is worth. It can run a message without stopping to eat, if the rider is light and the wolf is willing. The best of mine, Grey Tooth, carried a message from Hammerfall to Orgrimmar in four days once, and he came back as if he had only been for a walk." },
      },
      choices = {
        { text = "Grey Tooth sounds like a fine wolf.", next = "th_grey" },
        { text = "Four days to Orgrimmar. Remarkable.", next = "BACK" },
      },
    },
    th_grey = {
      lines = {
        { id = "th_grey_1", text = "He is the finest, and he knows it, and he will not let any other wolf eat before him. He is old now, but I keep him in the best kennel, by the wall, where the cages used to be." },
      },
      choices = {
        { text = "He's earned his place.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this another way, Tharlidun.", next = "BACK" },
      },
    },
    th_forsaken = {
      lines = {
        { id = "th_forsaken_1", text = "They do not like them, and I do not blame them, for the Forsaken smell of death and the wolves know it. But Doctor Victor comes to see them when they are sick, and they let him near, which is more than I expected." },
      },
      choices = {
        { text = "The doctor treats wolves too?", next = "th_doctor" },
        { text = "I'm Forsaken. Does the doctor treat wolves too?", next = "th_doctor", when = { race = "Scourge" } },
      },
    },
    th_doctor = {
      lines = {
        { id = "th_doctor_1", text = "He says a body is a body, whether it walks on two legs or four. He sewed up a wolf's leg after an ogre broke it, and the wolf is running again, so I do not argue with him about the smell." },
      },
      choices = {
        { text = "He's a good doctor, then.", next = "th_good" },
        { text = "A body is a body. That's wise.", next = "BACK" },
      },
    },
    th_good = {
      lines = {
        { id = "th_good_1", text = "The best in Arathi, though he would not say so. The orcs here did not trust him at first, but now they go to him before the shaman, and he is the only Forsaken I would trust with my wolves." },
      },
      choices = {
        { text = "High praise from you.", next = "BACK" },
        { text = "I had something else on my mind, then.", next = "BACK" },
      },
    },
    bites = {
      lines = { { id = "bi_default", text = "Wolves, every one, and each bite was a lesson. A wolf bites the hand that's afraid of it, so I stopped being afraid, and they stopped biting, mostly." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    hammerfall = {
      big = true,
      lines = { { id = "ha_default", text = "This was a camp where the humans kept our people in cages, and Doomhammer died breaking them open. I keep my wolves where the cages stood, so that every morning something free wakes up there." } },
      choices = {
        { text = "That's fitting. Let the past be remembered.", next = "BACK", reply = "It is. My wolves sleep where the cages stood, and they're free, and so are we.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Tear it all down. Nothing of the camps should remain.", next = "BACK", reply = "And forget why we fight? No, young one. The camp stays, so our children know what Thrall freed us from.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I know beasts, and wolves best of all." } },
    _none = { { id = "tp_none", text = "No answer from me on that. Ask the wolves; they know as much as I do." } },
  },
}

---------------------------------------------------------------------------
-- Keena
---------------------------------------------------------------------------
P:NPC {
  key = "ar_keena", id = TODO_NPC("Keena"), name = "Keena",
  title = "Trade Goods",
  bible = "bibles/arathi_folk.md", role = "vendor", tier = "service",
  communities = { "hammerfall" }, temper = { "shrewd", "brisk" }, values = { "practical" },
  notices = { "craft" },

  impression = {
    first = "She counts coin faster than anyone and won't let you forget it.",
    third = "{name} met Keena, who sells trade goods in Hammerfall.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "My quickest customer, and I am glad of it, because you pay quickly and you do not waste my time." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Buy what you need, and step aside for the next in line." },
    { id = "g_default", text = "Thread, dye, flux, salt. Buy something or step aside, because there's a line behind you." },
    { id = "g_back", when = { metBefore = true }, text = "Empty pouches again? What did you run out of this time?" },
  },

  notice = {
    { id = "n_craft", cat = "craft", when = { profession = { "Tailoring", "Leatherworking", "Blacksmithing", "Enchanting" } },
      text = "A crafter, good. Crafters always come back." },
  },

  start = "hello",
  nodes = {
    kg_gran = {
      lines = {
        { id = "kg_gran_l", narr = "She stops counting, which she does for very little.", text = "My grandmother, Gasha. In the internment camps she traded bone carvings and scraps of cloth with the human guards for salt and extra bread, and half our barracks lived through the winters on her bargains. She never lifted an axe, and she kept more orcs alive than any warrior I know." },
      },
      choices = {
        { text = "Did the guards ever cheat her?", next = "kg_gr_cheat" },
        { text = "Is she still living?", next = "kg_gr_alive" },
        { text = "Bargaining with jailers is beneath an orc. She should have fought.", next = "kg_gr_fight", fx = { align = { honor = 1 } } },
        { text = "She did right. A living people can take back its pride.", next = "kg_gr_right", fx = { align = { honor = -1 } } },
        { text = "Back to business. I had another question.", next = "BACK" },
      },
    },
    kg_gr_cheat = {
      lines = { { id = "kg_gr_cheat_l", text = "Always, and she let them, a little, so they would come back. A guard who thinks he is cheating you trades twice as often, she said, and you take your profit on the second trade." } },
      choices = {
        { text = "She sounds shrewder than the guards.", next = "BACK", reply = "She was shrewder than everyone. I am only fast.", fx = { affinity = 1 } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    kg_gr_alive = {
      lines = { { id = "kg_gr_alive_l", text = "She lives in Orgrimmar, in the Valley of Honor, and she sells nothing now but advice, which she charges for. Every caravan I send east carries a sack of Highland salt for her, and every one comes back with a letter telling me my prices are too low." } },
      choices = {
        { text = "Then your prices are her fault.", next = "BACK", reply = "Everything good about me is her fault. Tell no one.", fx = { affinity = 1 } },
        { text = "Something else, Keena.", next = "BACK" },
      },
    },
    kg_gr_fight = {
      lines = { { id = "kg_gr_fight_l", text = "Fight with what? Bare hands against human steel, while the lethargy sat on us like a sickness? Warriors said what you say, and many of them are buried by the camp walls. She chose to keep children fed, and I was one of them." } },
      choices = {
        { text = "I spoke too quickly. Forgive me.", next = "BACK", reply = "Hm. You are not the first, and at least you know it.", fx = { affinity = 1 } },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    kg_gr_right = {
      lines = { { id = "kg_gr_right_l", text = "That is what she said when the warriors spat at her, and then Thrall came, and the walls fell, and she was alive to see it. Pride can wait. Bread does not." } },
      choices = {
        { text = "Pride can wait. Bread does not. I'll remember it.", next = "BACK", reply = "Good. It is the only free thing I will ever sell you.", fx = { affinity = 1 } },
        { text = "Let me take this another way.", next = "BACK" },
      },
    },
    w2_late = {
      lines = {
        { id = "w2_late_l", text = "I raise my prices on what's left, and I write to Orgrimmar, and I complain to Drum Fel. In that order, because the first one's the only one that does me any good." },
      },
      choices = {
        { text = "Does Drum Fel ever help?", next = "w2_late2" },
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    w2_late2 = {
      lines = {
        { id = "w2_late2_l", text = "Once he sent three grunts to find a lost wagon, and they came back with the wagon and an ogre's head. The ogre had eaten the salt. I charged the fort for the salt anyway, and Drum paid, laughing." },
      },
      choices = {
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    w2_count = {
      lines = {
        { id = "w2_count_l", text = "A goblin in Ratchet, when I was young and carrying crates for her. She paid me a copper for every crate and took one back for every mistake I made in her ledger. I learned quickly." },
      },
      choices = {
        { text = "Did you ever beat her at it?", next = "w2_count2" },
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    w2_count2 = {
      lines = {
        { id = "w2_count2_l", text = "Once. She caught me shorting her by two coppers and laughed so hard she gave me the two coppers. Then she fired me. I came to Hammerfall the next season, and I have never been shorted since." },
      },
      choices = {
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I'm Keena, and I sell what crafters need: thread, dye, flux and salt, all of it shipped from Orgrimmar and carried over the hills. It costs what it costs, so don't haggle." },
      },
      again = {
        { id = "h_again", text = "The line's growing, and every one of them owes me money, so be quick." },
      },
      choices = {
        { text = "Was there a trader in your family before you?", next = "kg_gran" },
        { text = "A trader of the Horde keeps fair weights for her people.", next = "BACK", reply = "Good. The Horde is family, and a trader who cheats family is no orc of mine.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Cheat the travellers. Hammerfall's warriors won't care.", next = "BACK", reply = "They would care, and so would I, for a cheat brings shame on the whole fort.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your goods.", next = "BUSINESS" },
        { text = "How do the goods get here?", next = "supply" },
        { text = "Who buys the most?", next = "buyers" },
        { text = "Who's your best customer?", next = "ke_best" },
        { text = "Does trade suffer from the fighting?", next = "ke_fight" },
        { text = "What do you do when a shipment doesn't arrive?", next = "w2_late" },
        { text = "Who taught you to count so fast?", next = "w2_count" },
        { text = "Goodbye, Keena.", next = "END" },
      },
    },
    ke_best = {
      lines = {
        { id = "ke_best_1", text = "Tunkk, for he buys salt by the sack and pays on the day, which is more than I can say for the warriors. Jun'ha's second, for thread, and then the Forsaken from Horde Trauma, who buy linen for their bandages." },
      },
      choices = {
        { text = "The Forsaken buy linen?", next = "ke_linen" },
        { text = "Tunkk pays on the day. A rare customer.", next = "BACK", reply = "Rare and loud, but I'll take loud if it pays." },
      },
    },
    ke_linen = {
      lines = {
        { id = "ke_linen_1", text = "By the bolt, for Doctor Victor teaches the grunts to bandage, and they practise on each other. I sell him more linen than I sell anyone else, and he never once asks for a better price." },
      },
      choices = {
        { text = "A doctor who doesn't haggle.", next = "ke_doc" },
        { text = "Bandages keep the fort alive.", next = "BACK" },
      },
    },
    ke_doc = {
      lines = {
        { id = "ke_doc_1", text = "He says haggling is a waste of time, and he has better uses for it, like saving lives. I do not argue, for his coin is good, and I like a customer who knows what he wants." },
      },
      choices = {
        { text = "A good customer is a good friend.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind, Keena.", next = "BACK" },
      },
    },
    ke_fight = {
      lines = {
        { id = "ke_fight_1", text = "Every crate costs more when it's been shot at, and every one that reaches me has been. The Stromgarde riders watch the road from the Foothills, and the Syndicate rob anyone they can catch, so I charge what it costs, and nobody can complain." },
      },
      choices = {
        { text = "The Syndicate rob Horde caravans too?", next = "ke_syndicate" },
        { text = "I'm Horde. Do the Syndicate rob our caravans too?", next = "ke_syndicate", when = { faction = "Horde" } },
      },
    },
    ke_syndicate = {
      lines = {
        { id = "ke_syndicate_1", text = "They rob everyone, Horde and Alliance alike, for they care only for coin. They hide in the farms around Northfold, and Drum Fel would pay well for anyone who could clear them out." },
      },
      choices = {
        { text = "Then I'll speak to Drum Fel.", next = "ke_drum" },
        { text = "Bandits who rob everyone. Something else.", next = "BACK" },
      },
    },
    ke_drum = {
      lines = {
        { id = "ke_drum_1", text = "Do, and tell him Keena sent you, so he knows I've been helping. He's a hard orc to please, but he pays for results, and I like an orc who pays." },
      },
      choices = {
        { text = "I'll tell him.", next = "BACK" },
        { text = "Let me take this another way, then.", next = "BACK" },
      },
    },
    supply = {
      lines = { { id = "su_default", text = "Ship to the Undercity, wagon down through the Foothills, and then a long walk past Southshore's patrols. Every crate that reaches me has been shot at at least once." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    buyers = {
      big = true,
      lines = { { id = "bu_default", text = "The Forsaken buy salt by the barrel, and I don't ask what for. Their coin is good, and my grandmother would have said a trader who asks questions starves." } },
      choices = {
        { text = "Your grandmother was right. Coin is coin.", next = "BACK", reply = "She was a wise woman, and so am I. The coin buys bread for Hammerfall, and bread doesn't ask where it came from either.", fx = { align = { light = -1 } } },
        { text = "Ask them. You should know what you're selling into.", next = "BACK", reply = "And what would I do with the answer? I'd still need the coin. Better not to know, I think.", fx = { align = { light = 1 } } },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I know prices, roads, and who owes me money." } },
    _none = { { id = "tp_none", text = "If it's not for sale, I don't know about it." } },
  },
}
