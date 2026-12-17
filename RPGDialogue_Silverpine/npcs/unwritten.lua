-- Silverpine spirits no earlier pass reached: the Minor Manifestation of Water on the North Tide's Run,
-- freed of its corruption during the shaman's Call of Water. Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.silverpine")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Minor Manifestation of Water: North Tide's Run, west of the Sepulcher.
P:NPC {
  key = "sp_minor_manifestation_water", id = TODO_NPC("Minor Manifestation of Water"), name = "Minor Manifestation of Water",
  bible = "bibles/missed.md", role = "questgiver", tier = "quest",
  communities = { "north_tides_run" }, temper = { "calm", "slow" }, values = { "patient" },
  impression = {
    first = "The water elemental rises out of the shallows of the North Tide's Run, clear now where it was dark, and its voice sounds like a tide drawing back over stones.",
    third = "{name} met a minor manifestation of water on the Silverpine coast, freed from the corruption that fouled it.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "The water knows you, mortal, and rises gladly at your coming. You have cleansed it before, and it does not forget." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "The water remembers you, mortal, and it draws back from your feet. Speak your business, and do not foul the tide." },
    { id = "g_default", text = "You stand at the edge of the tide, mortal. The water remembers who comes to it, and it remembers whether they come with clean hands." },
    { id = "g_shaman", when = { class = "SHAMAN" }, text = "A child of the elements walks to the shore. The water has been waiting for you, shaman, longer than you know." },
  },
  start = "hello",
  nodes = {
    x3_go = {
      lines = {
        { id = "x3_go_1", text = "Out past the beaches and into the cold sea, where the currents meet and remember one another. Whatever I carried down from the land goes with me, so the poison here is not only a sickness of this shore but a gift I give to every tide that follows." },
      },
      choices = {
        { text = "Can the sea cleanse what you carry?", next = "x3_go2" },
        { text = "Then the whole sea is at stake. Let me ask something else.", next = "BACK" },
      },
    },
    x3_go2 = {
      lines = {
        { id = "x3_go2_1", text = "In time, as stone is cleansed by grinding it to sand. The sea is patient and very large, but it is not endless, and the deep currents have begun to taste of the land's dead, which they did not before the plague came." },
      },
      choices = {
        { text = "I'll remember that, the next time I fill a waterskin.", next = "BACK" },
        { text = "Mortals rarely think past the shore. Something else.", next = "BACK" },
      },
    },
    x3_you = {
      lines = {
        { id = "x3_you_1", text = "I am the same as they were, until they were bent, as I was bent. Water does not choose to drown a sailor or to rot a field, it only goes where it is pushed. Tell me, little walker, when you strike down a raging spirit, is it an enemy to you, or something sick?" },
        { id = "x3_you_2", when = { class = "SHAMAN" }, text = "I am the same as they were, until they were bent, as you know better than most, shaman. Water does not choose to drown a sailor; it goes where it is pushed. So tell me, when you strike down a raging spirit, is it an enemy to you, or something sick?" },
      },
      choices = {
        { text = "Something sick. I'd rather heal it than destroy it.", next = "BACK", reply = "You listen as the shaman listen, whether or not you carry their totems. The water will remember that of you.", fx = { align = { light = 1 } } },
        { text = "An enemy. It strikes at me, so I strike back.", next = "BACK", reply = "That is honest, and the stone and the fire would agree with you. Water forgives more slowly, but it does forgive.", fx = { align = { light = -1 } } },
        { text = "What does it matter, if it's trying to kill me?", next = "x3_you2" },
      },
    },
    x3_you2 = {
      lines = {
        { id = "x3_you2_1", text = "To you, very little, in the moment of the blow. Afterwards the enemy is gone but the sickness is still in the stream, and it bends the next spirit and the next, so those who only fight are always fighting." },
      },
      choices = {
        { text = "Then I'll look to the source. Something else.", next = "BACK" },
        { text = "I'll think on that. Farewell.", next = "END" },
      },
    },
    w3_bent = {
      lines = {
        { id = "w3_bent_1", text = "Like a current running the wrong way, mortal, pulling against the slope of the land. I knew the shore and the fish and the reeds, and I struck at them all, and I could not tell why, only that I was too heavy with something that was not mine." },
        { id = "w3_bent_2", when = { class = "SHAMAN" }, text = "You know, shaman, for you have felt an element pulled out of its nature. I was a current running against the slope, striking at the reeds and the fish I loved, heavy with something that was never water." },
      },
      choices = {
        { text = "And now that it's gone?", next = "w3_gone" },
        { text = "I'm sorry you suffered.", next = "BACK", reply = "Water does not suffer as you do, mortal. It remembers, which is slower, and lasts longer." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w3_gone = {
      lines = {
        { id = "w3_gone_1", text = "Now I am light again, and I carry only what the rain gives me. But the poison is still on the land above, and every rain will bring a little down to me, until those who brew it learn to keep it." },
      },
      choices = {
        { text = "Then I'll carry that warning. Something else.", next = "BACK" },
      },
    },
    ywar = {
      lines = {
        { id = "ybspminormanifestationwater1", text = "The water remembers every war. Men in armour fell into the lake, and orcs, and the dead. Their blood ran into me, and I carried it to the sea. I am still carrying some of it." },
        { id = "ybspminormanifestationwater2", when = { class = "SHAMAN" }, text = "You feel it too, shaman. The water is heavy with what it has seen." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yold = {
      lines = {
        { id = "yspminormanifestationwater1", text = "As old as the first rain on these hills, and as young as this morning's dew. I am both, and neither. The great sea gave me a voice, but I am only a small part of its song." },
        { id = "yspminormanifestationwater2", when = { class = "SHAMAN" }, text = "You know this already. The elements are old beyond counting, and still they are reborn each day." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ysee = {
      lines = {
        { id = "yspminormanifestationwater3", text = "Fish that sicken, weeds that blacken, and the bones of drowned men from a war long past. And beneath them all, the slow heart of the water, which still beats, though more faintly than it did." },
      },
      choices = {
        { text = "Can it be healed?", next = "yheal" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yheal = {
      lines = {
        { id = "yspminormanifestationwater4", text = "If the poison stops. If the hands that foul it learn to keep it clean. But mortals do not learn quickly, and water does not wait." },
      },
      choices = {
        { text = "Then I'll help cleanse it.", next = "BACK", reply = "The tide thanks you, mortal. Remember this promise.", fx = { align = { light = 1 } } },
        { text = "Mortals must live. Some poison is the price.", next = "BACK", reply = "Then the water will remember that too, and it will not forget.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am a small voice of a great sea. Something foul ran into these waters from the land, and it bent me until I struck at anyone who came near." },
        { id = "h_shaman_q", when = { questActive = TODO_QUEST("Call of Water") }, text = "You have done what was needed, and the darkness has gone out of me. Now listen, shaman, and I will tell you how to carry the water's favour." },
      },
      again = { { id = "h_again", text = "Ask, and the tide will answer." }, { id = "h_again2", text = "The water is patient. Speak." } },
      choices = {
        { text = { normal = "What corrupted you?", polite = "Will you tell me what corrupted you?", blunt = "What fouled the water?" }, next = "foul" },
        { text = "You seem calm now.", next = "calm" },
        { text = "What must I do to earn the water's favour?", next = "favour", when = { class = "SHAMAN" } },
        { text = "How old are you?", next = "yold" },
        { text = "What do you see in the lake?", next = "ysee" },
        { text = "Do you remember the war?", next = "ywar" },
        { text = "What was it like, to be bent by the poison?", next = "w3_bent" },
        { text = "Where does your water go, once it leaves this shore?", next = "x3_go" },
        { text = "You're not like the elementals I've had to fight.", next = "x3_you" },
        { text = "I'll leave you to the tide.", next = "END" },
      },
    },
    foul = {
      lines = { { id = "f_default", text = "Poison seeped down from the land where the dead brew their tinctures, and from the wizards' works across the lake. Water carries everything that is poured into it, mortal, and it cannot choose what it carries." } },
      choices = {
        { text = "The Forsaken poisoned you?", next = "forsaken" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    forsaken = {
      lines = { { id = "fo_default", text = "Some of them, and the gnolls and the Dalaran mages, and every careless hand that dumps its waste in a river. I do not judge them as you judge one another; I only know that the stream tasted of death." } },
      choices = {
        { text = "Those who foul the water should answer for it.", next = "BACK", reply = "*the water stills and darkens* That is the voice of a flood, and floods do not forgive.", fx = { align = { order = 1 } } },
        { text = "Nature heals itself in time.", next = "BACK", reply = "In time, yes, but time is long for a stream and short for a fish.", fx = { align = { order = -1 } } },
      },
    },
    calm = {
      lines = { { id = "c_default", text = "Calm as still water, for now. The tide will rise again and fall again, and when it falls I will be quiet, and when it rises I will remember you." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    favour = {
      lines = { { id = "fa_default", text = "Carry clean water from this place to the one who sent you, and the water will know your hand is honest. A totem of water is not made with wood, shaman, but with trust." } },
      choices = {
        { text = "Who sent me, in your eyes?", next = "sender" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    sender = {
      lines = { { id = "s_default", text = "One who listens to the elements and taught you to listen too. When you bring the water back, they will see that the sea has spoken to you, and they will teach you to speak back." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },
  topics = {
    sea = { { id = "yspminormanifestationwater5", text = "The great sea, whose small voice I am." } },
    poison = { { id = "yspminormanifestationwater6", text = "From the land of the dead, and the wizards' works across the lake." } },
    _none = { { id = "tp_none", text = "That is a matter for earth or fire, mortal. Water knows only what flows." } },
  },
}

---------------------------------------------------------------------------
-- Silverpine Deathguard: Forsaken soldiers of the Sepulcher and the roads.
---------------------------------------------------------------------------
P:NPC {
  key = "sil_deathguard", id = 7489, name = "Silverpine Deathguard",
  role = "guard", tier = "service",
  communities = { "sepulcher" }, temper = { "dry", "watchful" }, values = { "the Dark Lady", "duty" },
  impression = {
    first = "A Forsaken soldier in grey mail, standing guard among the pines as if he has forgotten how to be tired.",
    third = "{name} spoke with a Silverpine Deathguard on the roads around the Sepulcher.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You again, and still in one piece. The Sepulcher could use more errand-runners like you, and fewer of the other kind." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Keep to the road and make no trouble near the Sepulcher, because the Deathguard are watching you." },
    { id = "g_default", text = "Walk carefully in Silverpine. The worgen don't care which side of death you're on." },
    { id = "g_alive", when = { race = "Orc" }, text = "Orc. Keep to the road and you'll keep your skin. The woods are less polite than we are." },
    { id = "g_back", when = { metBefore = true }, text = "You again. Still in one piece, which is more than most of the Dark Lady's errand-runners manage." },
  },
  start = "hello",
  nodes = {
    w3_worst = {
      lines = {
        { id = "w3_worst_1", text = "The night the Moonrage came down the road in a pack of twenty, howling under a full moon, and we held the gate with eight. They didn't break through, because they weren't trying to; they were just letting us know they could." },
      },
      choices = {
        { text = "Why would they do that?", next = "w3_why" },
        { text = "Eight against twenty is a good stand.", next = "BACK", reply = "It's a good story, now. At the time it felt like waiting to be eaten, which it was." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w3_why = {
      lines = {
        { id = "w3_why_1", text = "Arugal's teaching them, I think, the way a cruel man teaches a dog. Wolves don't taunt, but men do, and those things are still men enough to enjoy our fear." },
      },
      choices = {
        { text = "Then don't give them any. Something else.", next = "BACK" },
      },
    },
    ygilneans = {
      lines = {
        { id = "ybsildeathguard1", text = "They shut their wall while Lordaeron burned. I stood on the gate and watched refugees die who could have fled south to them. If Greymane's wall ever comes down, I'll be first through it." },
        { id = "ybsildeathguard2", when = { race = "Human" }, text = "No offence meant, living one. Your people aren't all Greymane's." },
      },
      choices = {
        { text = "The Dark Lady's law is all that keeps us from being Scourge again.", next = "BACK", reply = "It is. Without her order we'd be mindless things in the pines, and I'll not go back to that.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "Out here among the pines, the Undercity's laws hardly matter.", next = "BACK", reply = "They matter as much as the Deathguard say they do, and we're out here too. Remember that.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ylife = {
      lines = {
        { id = "ysildeathguard1", text = "A guardsman in Lordaeron's capital, on the gate. I saw Arthas ride in with his father's crown in his hand, and I saluted him. I've never forgiven myself for that salute, and I never will." },
        { id = "ysildeathguard2", when = { race = "Scourge" }, text = "You'll have your own memory of that day, perhaps. We all do. Most of us don't speak of it." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "The Deathguard hold the Sepulcher and the roads around it for the Dark Lady. Between the worgen, the Scourge and Gilneas behind its wall, we're never short of work." },
      },
      again = { { id = "h_again", text = "I'm on watch, and the pines are never quiet for long." } },
      choices = {
        { text = "What's it like holding the Sepulcher?", next = "xsep" },
        { text = "Do you fear the worgen?", next = "xfear" },
        { text = "I'm newly risen. Any advice for Silverpine?", next = "xnew", when = { race = "Scourge" } },
        { text = "What are the worgen?", next = "worgen" },
        { text = "What lies beyond the Greymane Wall?", next = "gilneas" },
        { text = "How did you come to serve Sylvanas?", next = "serve" },
        { text = "Who were you, in life?", next = "ylife" },
        { text = "What do you think of the Gilneans?", next = "ygilneans" },
        { text = "What's the worst watch you've stood out here?", next = "w3_worst" },
        { text = "Carry on, Deathguard.", next = "END" },
      },
    },
    worgen = {
      lines = { { id = "wo_default", text = "Wolf-men, out of Shadowfang Keep and the woods round about. Arugal brought them here, the mad wizard, and now they hunt anything that moves. We've lost good soldiers to their teeth." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    gilneas = {
      lines = { { id = "gi_default", text = "Gilneas, sealed up tight behind Greymane's wall. They shut the door on Lordaeron when we needed them, and they've not opened it since. I'd like a word with their king one day." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    serve = {
      lines = { { id = "se_default", text = "She broke the Lich King's hold on us and gave us back our own minds. A debt like that, you pay with your whole unlife and count yourself lucky." } },
      choices = {
        { text = "That's loyalty worth having.", next = "BACK", reply = "It is. Remember it, if you ever think of crossing her.", fx = { align = { order = 1 } } },
        { text = "Trading one master for another is no freedom.", next = "BACK", reply = "Careful. Not everyone here will take that as a joke.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xsep = {
      lines = {
        { id = "xs1", text = "Damp, dark and quiet, which suits most of us. High Executor Hadrec keeps the place tight, and Dalar Dawnweaver keeps the books, and the rest of us keep the road between them and the worgen." },
      },
      choices = {
        { text = "Who's Dalar Dawnweaver?", next = "xdalar" },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    xdalar = {
      lines = {
        { id = "xd1", text = "A mage, or he was, before he died. He's got his nose in Dalaran's business up at Ambermill, and I don't envy any mage who gets on his wrong side." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xfear = {
      lines = {
        { id = "xf1", text = "Fear's a living thing, mostly, and I left most of it in the grave. But I've seen a worgen tear a Deathguard in two and keep coming, and I'll own that I walk faster past the Keep at night." },
      },
      choices = {
        { text = "Burn the woods and smoke the worgen out.", next = "BACK", reply = "Tempting. We'd lose the Sepulcher's cover too, mind.", fx = { align = { order = -1 } } },
        { text = "Hold the road, and let the worgen come to you.", next = "BACK", reply = "That's the High Executor's order, and he's usually right.", fx = { align = { order = 1 } } },
      },
    },
    xnew = {
      lines = {
        { id = "xn1", text = "Stay on the road, keep away from Shadowfang, and don't trust anything that howls. If you see Pyrewood village at dusk, don't wait for night to see what the villagers turn into." },
      },
      choices = {
        { text = "What happens at Pyrewood?", next = "xpyre" },
        { text = "Thanks. Something else.", next = "BACK" },
      },
    },
    xpyre = {
      lines = {
        { id = "xp1", text = "By day they're Gilneans farming the fields, and by night they're something else. Arugal's curse got into them, and they don't know it, or they won't say." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    arthas = { { id = "ysildeathguard3", text = "The prince who came home. I saluted him. I'll never forgive myself." } },
    arugal = { { id = "xtp_ar", text = "The mad wizard of Shadowfang. He called the worgen, and now they're everyone's problem." } },
    hadrec = { { id = "xtp_ha", text = "High Executor Hadrec. He runs the Sepulcher like a tomb, which I suppose it is." } },
  },
}
