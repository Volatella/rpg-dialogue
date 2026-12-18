-- Lucien Sarkhoff, the Barovs' butler, a ghost at Caer Darrow beside his wife Eva. Voice: bibles/lucien.md
-- Trained never to show what he feels, and still trying, long after there's no one left to serve.
local P = RPGDialogueAPI:Pack("rpgd.westernplaguelands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "lucien", id = TODO_NPC("Lucien Sarkhoff"), name = "Lucien Sarkhoff",
  bible = "bibles/lucien.md", role = "questgiver", tier = "quest",
  communities = { "caer_darrow" }, temper = { "reserved" }, values = { "dutiful", "loyal" },
  notices = { "status", "class" },
  impression = {
    first = "He still stands like a butler waiting at a door.",
    third = "{name} met Lucien Sarkhoff, once butler to House Barov, now a ghost keeping vigil at Caer Darrow with his wife Eva.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Good day to you, friend. Eva will be so glad, and I confess I am too." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Good day. Eva is there, if you must." },
    { id = "g_formal", text = "Good day to you. If you've come to see my wife, she is just there, and she'll be glad of the company." },
    { id = "g_back", when = { metBefore = true }, text = "You've returned. Eva said you would, and Eva is generally right about such things." },
    { id = "g_butcher", when = { questActive = TODO_QUEST("Doctor Theolen Krastinov, the Butcher") }, text = "Krastinov. I would ask you to be careful, but I have seen his rooms, and careful is not enough." },
    { id = "g_away", when = { away = 14 }, text = "It has been {away}, I believe. Time is difficult to keep here, but I was trained to keep it, and old habits linger." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown formidable since you first came to the lake. Master Barov would have offered you a seat at table, and I would have poured." },
  },

  notice = {
    { id = "n_noble", cat = "status", when = { origin = "human_minor_noble" },
      text = "You carry yourself like someone who grew up with staff, if you'll forgive my saying so. I don't mean it unkindly; I can always tell, that's all." },
    { id = "n_warlock", cat = "class", when = { class = { "WARLOCK", "MAGE" } },
      text = "You study the arts. So did the young people who came to the house each evening, and they always wiped their boots very politely before going down to the cellars." },
  },

  start = "hello",
  nodes = {
    x3_town = {
      lines = {
        { id = "x3_town_1", text = "Poor souls, every day, and I see them from the keep's steps when the fog thins: the guardsman on his rounds, Rory at his nets, and the two children racing round the fountain as if the supper bell were about to ring. I used to send the kitchen's spare rolls down to that square." },
      },
      choices = {
        { text = "Do they know what happened to them?", next = "x3_town2" },
        { text = "You still care for them, I think. Something else.", next = "BACK", reply = "A butler cares for whoever is in the house, {g:sir|madam}, and the town was always half in the house. Old habits keep longer than flesh does." },
      },
    },
    x3_town2 = {
      lines = {
        { id = "x3_town2_1", text = "Some of them half know, and the boy Sammy more than most, for he was always a watchful child. I cannot bring myself to tell them, since it was this house that let the dark in, and it seems a poor sort of service to deliver the news as well." },
      },
      choices = {
        { text = "They deserve the truth, Lucien, even from this house.", next = "BACK", reply = "You may be right, and I suspect Eva would agree with you. I will think on it, which is as far as a butler goes without instruction.", fx = { align = { honor = 1 } } },
        { text = "Let them race. Not knowing is a mercy.", next = "BACK", reply = "Thank you. I had hoped someone would say it, so that I need not say it to myself every evening.", fx = { align = { honor = -1 } } },
        { text = "It isn't my place to say. Tell me something else.", next = "BACK" },
      },
    },
    x3_bell = {
      lines = {
        { id = "x3_bell_1", text = "Do I? Forgive me, it's the service bell from the study, and I still hear it at odd hours, though nobody has rung for me since Master Alexei took the Cult's bargain. A butler who lets a bell ring twice is no butler at all, so I listen for it even now." },
      },
      choices = {
        { text = "What would you do, if it rang?", next = "x3_bell2" },
        { text = "Old habits outlive us all, it seems. Something else.", next = "BACK" },
      },
    },
    x3_bell2 = {
      lines = {
        { id = "x3_bell2_1", text = "Go up, I suppose, and find out at last who was ringing for me all those years after the house fell. Eva says that is exactly the sort of thought that keeps a spirit from resting, and she is generally right, so I have promised her I'll stop listening once our bones are seen to." },
      },
      choices = {
        { text = "Then let's get them seen to. Something else, Lucien.", next = "BACK" },
        { text = "Good day, Lucien. I'll let you keep your post.", next = "END" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Lucien Sarkhoff, at your service, or at the service of whoever is left to serve. I was butler to House Barov, and my wife Eva was head maid, and we kept the house until it was no longer a house." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Doctor Theolen Krastinov, the Butcher") },
          text = "If you mean to help us, my wife will tell you how; she has always been better with requests than I have. I'll only say that we'd both like very much to stop being here." },
        { id = "h_bag", tags = { "news" }, when = { questRecent = { TODO_QUEST("Krastinov's Bag of Horrors"), days = 3 } },
          text = "You've brought his bag out of that place. I don't wish to see inside it, and I'd thank you not to describe it, but I'm grateful beyond what I can show." },
        { id = "h_herald", when = { questActive = TODO_QUEST("Kirtonos the Herald") },
          text = "Kirtonos the Herald comes when he is called, and the house will be ready for him, it always is. Please don't let him stay long." },
        { id = "h_done", tags = { "news" }, when = { questDone = TODO_QUEST("Kirtonos the Herald") },
          text = "The edges of things are going soft, as if we might finally be allowed to leave, and Eva is smiling, which I had nearly forgotten she could do. You have my deepest thanks, and I'm sorry I can't say it better." },
        { id = "h_forsaken", when = { race = "Scourge" },
          text = "You are one of the risen, but your eyes are your own. Forgive me if I keep a little distance; the last of your kind I saw up close were carrying my wife down the cellar stairs." },
      },
      again = {
        { id = "h_again", text = "Is there anything further? Take your time; the dead have little else." },
        { id = "h_again2", text = "Please, go on. Eva says I don't let people finish, and I'm trying to improve." },
      },
      choices = {
        { text = "House Barov must have been grand, before.", next = "house" },
        { text = "How did you and Eva come to be here?", next = "fate" },
        { text = "You let Eva do most of the talking.", next = "eva" },
        { text = "What became of the Barov family?", next = "sons" },
        { text = "I was raised in a house like this one.", next = "noble", when = { origin = "human_minor_noble" } },
        { text = "How can I help you?", next = "BUSINESS" },
        { text = "You still carry the keys to the house.", next = "w9_keys" },
        { text = "The ghosts in the town square still go about their day.", next = "x3_town" },
        { text = "You keep glancing at the door, as if for a bell.", next = "x3_bell" },
        { text = "Good day, Lucien.", next = "END" },
      },
    },

    w9_keys = {
      lines = { { id = "w9_keys_d", text = "Every one of them, the wine cellar, the silver closet and the master's study, because a butler who loses a key loses his position. I check them every morning, though I no longer know which doors are left to open." } },
      choices = {
        { text = "Which key matters most?", next = "w9_keys2" },
        { text = "You could set them down now.", next = "BACK", reply = "I could, and I have tried. They are back on my ring every morning, the cellar key most of all." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    w9_keys2 = {
      lines = { { id = "w9_keys2_d", text = "The cellar key, which I gave up to Master Alexei on the night he made his bargain, and then found again on my ring the morning after I died. I have never used it since, and I will not, whatever is waiting below." } },
      choices = {
        { text = "Keep it locked.", next = "BACK", reply = "I intend to. Eva says it's the only stubborn thing about me." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    house = {
      lines = { { id = "ho_default", text = "Grand, and orderly, and full of guests in the good years. Master Barov liked a table laid for twenty and the silver bright enough to read by, and I liked that he noticed when it was." } },
      choices = {
        { text = "When did it change?", next = "house_change" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    house_change = {
      lines = { { id = "hc_default", text = "When the new guests began arriving after dark and leaving before dawn, and Master Barov stopped asking me to set the table at all. A butler learns not to ask questions, and I was very good at my work." } },
      choices = {
        { text = "You seem to blame yourself for not asking.", next = "house_blame" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    house_blame = {
      big = true,
      lines = { { id = "hb_default", text = "Every evening, I think, though it's hard to tell evenings apart now. If I had asked, I'd have been dismissed and my questions forgotten, and if I hadn't asked, well, here we are." } },
      choices = {
        { text = "It wasn't your place. You did your duty.", next = "BACK", reply = "That is what I told myself, for a great many years. It is a comfort to hear someone else say it, though I'm not sure it's true.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "You should have asked. Duty isn't an excuse.", next = "BACK", reply = "Perhaps I should have. I'll carry that answer with me, as I carry the rest.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    fate = {
      lines = { { id = "fa_default", text = "Eva hid in the keep for months when we understood what the house had become, and I stayed near her as best I could. In the end Doctor Krastinov found us both, and I'll say no more than that, if you'll allow me." } },
      choices = {
        { text = "Of course. I'm sorry.", next = "fate_sorry" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    fate_sorry = {
      lines = { { id = "fs_default", text = "Thank you. We only want our remains seen to properly, so that we can stop keeping watch over a house that doesn't need us. It's a small request, I know, for a very large house." } },
      choices = {
        { text = "It isn't small. I'll see it done.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    eva = {
      lines = { { id = "ev_default", text = "I was trained not to speak unless spoken to, and to keep my face still whatever was said at table. Eva says I've earned the right to stop, but a lifetime is a long habit to break." } },
      choices = {
        { text = "You can stop now, Lucien.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    sons = {
      lines = { { id = "so_default", text = "Weldon still lives and Alexi walks with the Forsaken, I'm told, and they each blame the other for selling the house to the wrong people. They were very well-behaved boys at dinner, which I suppose tells you nothing at all." } },
      choices = {
        { text = "Do you blame them?", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    noble = {
      lines = { { id = "no_default", text = "Then you know there was always someone like me just behind the door, listening for the bell. I hope you were kind to yours; most of the families were, and the ones who weren't, we remembered." } },
      choices = {
        { text = "I tried to be. I hope I was.", next = "BACK", fx = { affinity = 1 } },
        { text = "I barely noticed them, to tell the truth.", next = "BACK", fx = { affinity = -1 } },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You've been kind to my wife and me, and kindness is rare in Caer Darrow." },
    },
    grievance = {
      { id = "dp_gv", text = "You've been unkind to my wife, and I'll not forgive that easily." },
    },
    background = { { id = "tp_bg", text = "I kept House Barov's silver and House Barov's secrets, and only one of those was ever worth keeping." } },
    advice = { { id = "tp_ad", text = "Watch who arrives after dark, and who stops asking you to set the table. It's not much, but it's what I learned too late." } },
    scholomance = { { id = "tp_scholo", text = "That is what they call the house now. I prefer not to." } },
    kelthuzad = { { id = "tp_kelthuzad", text = "The master of the house made his arrangement with Kel'Thuzad in the great hall, and I poured the wine. I have regretted that glass for a very long time." } },
    lordaeron = { { id = "tp_lordaeron", text = "I served House Barov when Lordaeron was whole, and the house was the finest on Darrowmere Lake. It is a school now, and I am still standing at its door." } },
    scourge = { { id = "tp_scourge", text = "The Scourge came to Caer Darrow as guests, and stayed as masters. I should have locked the gate, and I did not." } },
    _none = { { id = "tp_none", text = "I'm afraid I couldn't say. Eva may know; she always knew more of the household gossip than I did." } },
  },
}
