-- Shadowprey Village, the Horde's fishing village on the Desolace coast: Taiga Wisemane (Hand of Iruxos),
-- Vark Battlescar (Vyletongue Corruption), Drulzegar Skraghook (Other Fish to Fry), Jinar'Zillen (Fish in a Bucket),
-- Innkeeper Sikewa. Voice: bibles/shadowprey.md
local P = RPGDialogueAPI:Pack("rpgd.desolace")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Jinar'Zillen
---------------------------------------------------------------------------
P:NPC {
  key = "jinarzillen", id = TODO_NPC("Jinar'Zillen"), name = "Jinar'Zillen",
  bible = "bibles/shadowprey.md", role = "questgiver", tier = "quest",
  communities = { "shadowprey" }, temper = { "lazy", "cheerful" }, values = { "comfort", "trade" },
  notices = { "race", "class" },

  impression = {
    first = "He has arranged his whole life around doing as little as possible.",
    third = "{name} met Jinar'Zillen, a lazy troll at Shadowprey Village who trades fish for the shellfish in his traps.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ey, my favourite swimmer! Sit down, mon, the sun be warm and the traps be full, so dere be no hurry." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it be you again. I be restin', mon, so if you want somethin', make it quick and make it easy." },
    { id = "g_hello", text = "Ey, mon! You look like somebody who likes to swim. I got just the thing for you." },
    { id = "g_back", when = { metBefore = true }, text = "My favorite swimmer comes back! The traps be full, mon, they always be full." },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "Hey, spirit-talker! You got water spirits that let you breathe down there? Then you be the perfect friend for me, mon." },
  },

  start = "hello",
  nodes = {
    x8_dry = {
      lines = {
        { id = "x8_dry_1", text = "Pretty, mon, and very sad, which be a bad mix for a fisherman, because dey sing at de sea at sunset and de fish don't bite after. I took one of dem a basket of shellfish once, to be neighbourly, and she thanked me and put dem all back in de water." },
      },
      choices = {
        { text = "Why would she do that?", next = "x8_dry2" },
        { text = "A dryad freeing your catch. That's almost funny.", next = "x8_dry2" },
        { text = "Leave the dryads to their singing. Ask you something else.", next = "BACK" },
      },
    },
    x8_dry2 = {
      lines = {
        { id = "x8_dry2_1", text = "She said de little ones had done nothin' to her, mon, so who was she to eat dem? I said dey had done nothin' to me either and I was gonna eat dem anyway, and she looked at me like I was the saddest thing on de whole strand." },
      },
      choices = {
        { text = "She might have a point, Jinar.", next = "BACK", reply = "Maybe, mon, but a point don't fill a belly. Now go fill me some traps." },
        { text = "Some folk just don't understand a good supper.", next = "BACK", reply = "Ya, mon! Finally somebody talkin' sense on dis beach." },
      },
    },
    x8_cent = {
      lines = {
        { id = "x8_cent_1", text = "Not often, mon, because de Magram and de Gelkis be too busy killin' each other up de valley to bother wit' trolls. Sometimes a Gelkis comes wit' a stone charm to trade for fish, and I take it, because a lazy troll don't pick sides in somebody else's war." },
        { id = "x8_cent_2", when = { race = "Troll" }, text = "Not often, cousin, because de Magram and de Gelkis be too busy killin' each other up de valley. You know how it was on de isles: when two big tribes fight, de smart troll goes fishin' till it be over." },
      },
      choices = {
        { text = "I've been running errands for one of the clans.", next = "x8_cent2" },
        { text = "Not picking sides is a side too.", next = "x8_cent2" },
      },
    },
    x8_cent2 = {
      lines = {
        { id = "x8_cent2_1", text = "Ah, so you be one of dem busy ones, mon, runnin' up and down de hills makin' one clan love you and de other hate you. Just don't bring dem here when dey come to settle it, eh? My hammock only holds one." },
      },
      choices = {
        { text = "I'll keep them away from your hammock.", next = "BACK", reply = "Good, mon, dat be all a troll asks of de world.", fx = { affinity = 1 } },
        { text = "No promises. Some fights find you anyway.", next = "BACK", reply = "Den I'll sleep wit' one eye open, which be very tirin', mon, so thanks for nothin'." },
      },
    },

    hu_view = {
      lines = {
        { id = "hum_v_default", text = "Humans? They swim like rocks, mon, all armor and no sense! I seen Kul Tiran sailors go over the side in the old days, and they sink before they even finish yelling." },
        { id = "hum_v_troll", when = { race = "Troll" },
          text = "You remember de isles, eh, cousin? The Kul Tiran sailors went over the side in dey armor and sank before they even finish yellin', and we laughed all the way to the reef." },
      },
      choices = {
        { text = "You fought them on the Echo Isles?", next = "hu_stance" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hu_stance = {
      lines = {
        { id = "hum_s_default", text = "Fought them, ran from them, hid in the reef from them, mon, all of it. My brother never came out of the water that day, so Jinar'Zillen laughs at them now, because laughing be easier than the other thing." },
      },
      choices = {
        { text = "Laugh, then. They don't deserve your tears.", next = "BACK", reply = "Ha! That be the spirit, mon. Now go check my traps, and if you find a Kul Tiran down there, leave him.", fx = { align = { light = -1 }, opinion = { humans = "hate" } } },
        { text = "Grieve him properly. Laughing won't hold forever.", next = "BACK", reply = "Hmm. You be a serious one, eh? Maybe tonight Jinar'Zillen light a candle for him on the dock, but don't you tell nobody.", fx = { align = { light = 1 }, opinion = { humans = "mixed" } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I be Jinar'Zillen, mon, and I'll tell you my philosophy: do as little as you can, and pay somebody else to do the rest. Under these docks be my shellfish traps, and every five shellfish you bring me get you a nice fat Bloodbelly fish." },
        { id = "h_active", when = { questActive = TODO_QUEST("Fish in a Bucket") },
          text = "The traps be right under the docks, mon, down in the water. Bring me five and I'll find you a fish, and if you bring me ten I'll find you two." },
        { id = "h_done", when = { questDone = TODO_QUEST("Fish in a Bucket") },
          text = "You came back for more work! That be the most beautiful thing a lazy troll ever saw, mon." },
      },
      again = {
        { id = "h_again", text = "Talking be the only work I enjoy, mon." },
        { id = "h_again2", text = "I'm not going anywhere, mon. I'm never going anywhere." },
      },
      choices = {
        { text = "What do you make of humans, Jinar'Zillen?", next = "hu_view" },
        { text = "Shouldn't you be checking your own traps?", next = "lazy" },
        { text = "How can I breathe that deep?", next = "secret" },
        { text = "What's a Bloodbelly fish?", next = "fish" },
        { text = "Is the water dangerous?", next = "danger" },
        { text = "I'll get your shellfish.", next = "BUSINESS" },
        { text = "Who gets the shellfish once you have them?", next = "w7_shell" },
        { text = "What do you make of the dryads down the strand?", next = "x8_dry" },
        { text = "Do the centaur ever come down to Shadowprey?", next = "x8_cent" },
        { text = "Farewell, Jinar'Zillen.", next = "END" },
      },
    },
    w7_shell = {
      lines = {
        { id = "w7_shell_l1", text = "Sikewa buys dem for her stew, Wulan buys de best ones for himself, and de rest I trade to de Gizelton caravan for things I be too lazy to make. Everybody eats, mon, and I never once got my feet wet." },
      },
      choices = {
        { text = "How did you learn about the bubble fissures?", next = "w7_shell2" },
        { text = "Somebody should make you check your own traps.", next = "w7_shell3" },
        { text = "Let me ask you about something else, Jinar'Zillen.", next = "BACK" },
      },
    },
    w7_shell2 = {
      lines = {
        { id = "w7_shell2_l1", text = "My father showed me, years back, on a calm mornin'. He said de good fishin' was near de bubbles and I should never tell anybody, and here I be tellin' everybody, mon, because a secret dat earns shellfish be a better secret." },
        { id = "w7_shell2_l2", when = { race = "Troll" }, text = "A Darkspear fisherman told me, mon, de same way it was told on de Echo Isles: quiet, by a fire, after too much rum. Now you know it too, so don't go tellin' de orcs or dey'll all want traps." },
      },
      choices = {
        { text = "Your secret's safe.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w7_shell3 = {
      lines = {
        { id = "w7_shell3_l1", text = "Dey tried, mon! Lui'Mala threw me off de dock once, and I just floated dere on my back till de tide carried me home. Some trolls be born to work, and some be born to float." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    lazy = {
      lines = { { id = "la_default", text = "Ahh, de hammock be warm, mon, and de water be cold. I worked hard once already, when I was young, and it didn't agree with me." } },
      choices = {
        { text = "That's no way to live.", next = "lazy_stance" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    lazy_stance = {
      big = true,
      lines = { { id = "ls_default", text = "It be the best way to live, mon! Everybody gets what they want: you get fish, I get shellfish, and nobody gets wet that don't want to. Drulzegar down the dock says I be shameful, but Drulzegar don't smile." } },
      choices = {
        { text = "A man should earn his own bread.", next = "BACK", reply = "Earn it? Mon, I do earn it, by bein' smart enough not to work, and dat takes a lot of thinkin'.", fx = { align = { order = 1 } } },
        { text = "You've got it figured out, Jinar.", next = "BACK", reply = "Ya, mon, finally somebody sees it, and you can tell Drulzegar dat next time he frowns at me.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    secret = {
      lines = { { id = "se_default", text = "I'll let you in on a little secret, mon, but keep it between us. Deep in the water there be bubbly cracks in the sand, and you can breathe at them as long as you like." } },
      choices = {
        { text = "Surely telling one fisher wouldn't hurt?", next = "secret_why" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    secret_why = {
      lines = { { id = "sw_default", text = "Tell one fisher and what happens, mon? Soon everybody puts down shellfish traps, and then where am I? Working, dat be where, and we already talked about how I feel about dat." } },
      choices = {
        { text = "I won't tell a soul.", next = "BACK", fx = { affinity = 1, trait = { discreet = 1 } } },
        { text = "Drulzegar already told me.", next = "BACK", fx = { trait = { witty = 1 } }, when = { heardLine = "drulzegar.bu_default" } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    fish = {
      lines = { { id = "fi_default", text = "Red in the belly, sweet in the meat, and they make you breathe better under water for a while. Very useful, mon, for somebody going down to collect shellfish, if you see where I'm going." } },
      choices = {
        { text = "That's clever.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    danger = {
      lines = { { id = "da_default", text = "Under the docks? Some crabs, mon, and they pinch, but they don't hate you personally. Up north be the naga, and they hate everybody, so stay here where it be friendly." } },
      choices = {
        { text = "Good to know.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "My wisdom be traps, fish, hammocks, and how to make other people do the swimming. That be a lot of wisdom, mon." } },
    advice = { { id = "tp_ad", text = "Never stand when you can sit, mon, and never sit when you can lie down." } },
    _none = { { id = "tp_none", text = "That sounds like work to know about, mon, so I don't." } },
  },
}
