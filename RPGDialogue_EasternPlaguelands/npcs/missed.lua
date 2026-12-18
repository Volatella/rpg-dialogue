-- Eastern Plaguelands, one an earlier pass missed: Adon, the high elf who waits with his trunk at the sealed
-- gate of Quel'Thalas, at the top of the Thalassian Pass. Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.easternplaguelands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Adon: high elf at the entrance to Quel'Thalas.
P:NPC {
  key = "adon", id = TODO_NPC("Adon"), name = "Adon", gender = "male",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "thalassian_pass" }, temper = { "proud", "wry" }, values = { "patient", "proud" },
  notices = { "race" },
  impression = {
    first = "Adon is a high elf who waits beside a travelling trunk at the sealed gate of Quel'Thalas, at the far northern end of the Plaguelands. He talks of going home as a man talks of a ship that is late, and will not say how long he has stood there.",
    third = "{name} met Adon, a high elf waiting at the closed gate of Quel'Thalas in the Thalassian Pass.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my faithful visitor returns! The gate remains closed, but your company makes the wait a little shorter, {class}." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. The gate is still closed, and frankly, I'd prefer its company to yours." },
    { id = "g_default", text = "You have come a long way north to find a locked door, {class}. I should know, for I have been admiring it rather longer than you have." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, the traveller again. No, it has not opened, though I thank you for the hope in your face." },
  },
  notice = {
    { id = "n_scourge", cat = "race", when = { race = "Scourge" },
      text = "One of the Banshee Queen's people. She was Ranger-General of Silvermoon when I last saw this gate open, and I do not know whether to bow to you or to weep." },
    { id = "n_nelf", cat = "race", when = { race = "NightElf" },
      text = "A cousin from across the sea, and one with a long memory, I expect. Let us agree that our ancestors quarrelled quite enough for both of us." },
  },
  start = "hello",
  nodes = {
    x3_lodge = {
      lines = {
        { id = "x3_lodge_1", text = "Quel'Lithien Lodge, where the rangers kept their hounds and the hunting parties from Silvermoon wintered. I stopped there on my way north and found the Scourge had made a den of it, and I will not tell you what they had done with the hounds." },
      },
      choices = {
        { text = "Did any of the rangers come through it alive?", next = "x3_lodge2" },
        { text = "A hunter's lodge with no hounds. That's a cruel thing.", next = "BACK", when = { class = "HUNTER" }, reply = "You would feel it more than most, with a beast at your heel. Keep yours close if you go that way, because the things in the lodge have a taste for them." },
        { text = "Then I won't ask. Let's speak of something kinder.", next = "BACK" },
      },
    },
    x3_lodge2 = {
      lines = {
        { id = "x3_lodge2_1", text = "None that I found, though the first lesson a ranger learns is how not to be found. I cut a mark into the lintel in the old hand-sign, the one that means \"I came home and waited,\" in case one of them passes after me." },
      },
      choices = {
        { text = "That's a good thing to leave behind. Tell me something else.", next = "BACK" },
        { text = "Only ghouls will ever read it, Adon.", next = "BACK", reply = "Perhaps, but ghouls do not read, so the mark will keep until someone comes who can. I have a great deal of time to be hopeful in.", fx = { trait = { skeptical = 1 } } },
      },
    },
    x3_ask = {
      lines = {
        { id = "x3_ask_1", text = "Very little, and most of it concerns the Scourge, which I could tell you myself. You have travelled, though, so let me ask you something in return: have you seen any of my people, the quel'dorei, anywhere on your roads?" },
      },
      choices = {
        { text = "Yes, at Quel'Danil Lodge in the Hinterlands.", next = "BACK", reply = "Quel'Danil, out among the Wildhammer hills? Then some of the rangers' kin made it south before the end, and I will hold on to that tonight.", fx = { affinity = 1 } },
        { text = "Only a few, scattered through the human cities.", next = "BACK", reply = "Scattered is still alive, and alive is more than I had dared to count on. Thank you for that, truly." },
        { text = "None, I'm afraid. Does that frighten you?", next = "x3_ask2" },
        { text = "I haven't looked. I've had troubles of my own.", next = "BACK", reply = "An honest answer, and a fair one. Everyone in this land is carrying something, and I will not ask you to carry my worry as well.", fx = { trait = { honest = 1 } } },
      },
    },
    x3_ask2 = {
      lines = {
        { id = "x3_ask2_1", text = "It frightens me less than the gate does, since an empty road may only mean the survivors stayed home. The Argent Dawn's people say a few elves still pass through Light's Hope with the caravans, and I make myself believe they are travelling north, and not away." },
      },
      choices = {
        { text = "Then keep believing it. I'll ask about something else.", next = "BACK" },
        { text = "I'll leave you to your watch, Adon.", next = "END" },
      },
    },
    yabroad = {
      lines = { { id = "yabroad_x", text = "In Dalaran, studying among the humans, and complaining of their cooking. The news came late, as news does, and by the time I had ridden north the forests were ash and the roads were full of things I once called neighbours." } },
      choices = {
        { text = "You must have heard of Dalaran's fall, too.", next = "ydalaran" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ydalaran = {
      lines = { { id = "ydalaran_x", text = "I watched the lich's army burn the city's spires from a hill outside it. Some of my teachers stayed and died. I ran. I have wondered since whether a scholar owes his life to his school or to himself. What would you say?" } },
      choices = {
        { text = "To the school. You should have stood with them.", next = "BACK", reply = "Then I have been a coward twice, once at each gate. I will try not to make it three.", fx = { align = { honor = 1 } } },
        { text = "To yourself. A dead scholar teaches no one.", next = "BACK", reply = "That is what I tell myself, in the evenings. It sounds better in your voice.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ynever = {
      lines = { { id = "ynever_x", text = "Then I will grow old at it, which for my people is a very long time. The Argent Dawn at Light's Hope offered me a bed and work. I said I would come when the gate had given me its answer." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    yhope = {
      lines = { { id = "yhope_x", text = "My mother tended the gardens near Silvermoon, and my younger sister was a ranger under Sylvanas Windrunner. I hear the ranger-general fell defending the gates. I do not like to imagine what became of her rangers." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Adon, of Quel'Thalas, which lies on the other side of that gate. I was abroad when the Scourge marched through my homeland, and by the time I returned the way was shut, so here I wait with my trunk like a guest who has arrived on the wrong day." },
        { id = "yh_mage", when = { class = "MAGE" }, text = "I am Adon, of Quel'Thalas, beyond that gate. A mage, I see. You will have felt it, then, the thread of the Sunwell's power that no longer reaches this far south. I was abroad when the Scourge came, and I have been waiting to go home since." },
      },
      again = {
        { id = "h_again", text = "A man with nothing but time can always spare some of it." },
        { id = "h_again2", text = "Do go on. Conversation is rare at this end of the road." },
      },
      choices = {
        { text = "The gate's closed against you?", next = "gate" },
        { text = "What happened to Quel'Thalas?", next = "fall" },
        { text = "What do you carry in the trunk?", next = "trunk" },
        { text = "Where were you when the Scourge came?", next = "yabroad" },
        { text = "What will you do if the gate never opens?", next = "ynever" },
        { text = "Who do you hope is still inside?", next = "yhope" },
        { text = "How do you pass the days here?", next = "w9_days" },
        { text = "I passed an old elven lodge near Northdale, gone to ruin.", next = "x3_lodge" },
        { text = "You can't hear much news, waiting up here.", next = "x3_ask" },
        { text = "I hope it opens for you.", next = "END" },
      },
    },

    w9_days = {
      lines = {
        { id = "w9_days_d", text = "I write letters to my mother, which I cannot send, and I read them aloud to the gate, which cannot answer. On fine days I practise the cantrips I learned as a boy, the little lights and the warming charms, so that I will not forget how home feels." },
        { id = "w9_days_v1", when = { class = "MAGE" }, text = "Much as you might, I expect: I practise the small magics of my childhood, the little lights and the warming charms, so I do not forget how home feels. The rest of the time I write to my mother, though there is no one to carry the letters." },
      },
      choices = {
        { text = "How many letters have you written?", next = "w9_days2" },
        { text = "That sounds lonely.", next = "BACK", reply = "Lonely, yes, though the letters help." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    w9_days2 = {
      lines = { { id = "w9_days2_d", text = "Two hundred and eleven, folded in the trunk, and in every one I tell her the gate will open soon. I have stopped believing that myself, but I will not tell her so, for a son should give his mother hope even when he has none to spare." } },
      choices = {
        { text = "Keep writing.", next = "BACK", reply = "I will. It is the only conversation the gate allows." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    gate = {
      lines = { { id = "gate_default", text = "I cannot blame them. Those who survived within have no reason left to trust what walks up from the south, and I walked up from the south myself, and I saw what else is on the road." } },
      choices = {
        { text = "Have you called to them?", next = "called" },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    called = {
      lines = { { id = "c_default", text = "Until my voice gave out, in the first weeks. Either nobody stands watch on the far side, or the watch has been told to hear nothing, and I honestly cannot say which I would find the easier to bear." } },
      choices = { { text = "There's another matter I'd like to raise.", next = "BACK" } },
    },
    fall = {
      lines = { { id = "f_default", text = "The prince of Lordaeron came north with an army of the dead, wanting the Sunwell for his master's purposes. He burned the forests my people had tended for seven thousand years and broke Silvermoon to reach it, and most of the high elves in the world died in his path." } },
      choices = {
        { text = "And yet you want to go back.", next = "back" },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    back = {
      lines = { { id = "b_default", text = "It is my home, and one does not stop having a home because it has been ruined. If there are a dozen of my kin alive behind that gate, I would sooner be the thirteenth among them than the last elf in the Plaguelands." } },
      choices = { { text = "I understand. Another matter.", next = "BACK", fx = { affinity = 1 } } },
    },
    trunk = {
      lines = { { id = "t_default", text = "Everything I took abroad with me, which is everything I now own. There are books, a few clothes, and a bottle of Silvermoon wine I have been saving for the day the gate opens, and I should warn you that I know its weight to the ounce." } },
      choices = { { text = "I wouldn't dream of it. Another matter.", next = "BACK" } },
    },
  },
  topics = {
    dalaran = { { id = "ytp_dal", text = "I studied in Dalaran, among humans and their terrible soups. I would give much to taste one again." } },
    sylvanas = { { id = "ytp_syl", text = "The ranger-general died at her own gates, they say. My sister served her. I pray they both found rest." } },
    background = { { id = "tp_bg", text = "A son of Quel'Thalas who was away from it at the worst possible time. I have been trying to return ever since." } },
    quelthalas = { { id = "tp_qt", text = "The kingdom of the high elves, beyond this gate. The Scourge left little of it standing, and what remains has shut itself in." } },
    _none = { { id = "tp_none", text = "I fear very little news reaches this gate, and none at all comes out of it." } },
  },
}
