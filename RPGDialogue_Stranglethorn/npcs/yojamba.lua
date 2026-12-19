-- Yojamba Isle (patch 1.7): the Zandalar Tribe's camp off the northern coast, gathering heroes against Hakkar.
-- Molthor (Hand of Rastakhan), Exzhal (Servitor of Rastakhan), Vinchaxa (Servitor of Zanza), Jin'rokh the Breaker.
-- Kept consistent with the Zandalarian Emissary in booty_bay_visitors.lua. Voice: bibles/yojamba.md
local P = RPGDialogueAPI:Pack("rpgd.stranglethorn")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

local ZT = "Zandalar Tribe"

---------------------------------------------------------------------------
-- Molthor, Hand of Rastakhan
---------------------------------------------------------------------------
P:NPC {
  key = "molthor", id = TODO_NPC("Molthor"), name = "Molthor",
  title = "Hand of Rastakhan",
  bible = "bibles/yojamba.md", role = "questgiver", tier = "quest",
  communities = {}, temper = { "proud", "grave" }, values = { "devout", "duty" },
  notices = { "race", "rep" },

  impression = {
    first = "He eyes me like a recruit he has already decided to spend.",
    third = "{name} met Molthor, the Hand of King Rastakhan, who gathers heroes on Yojamba Isle to drive the Soulflayer from the world.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, slayer, and you are welcome at my fire. De Zandalar honour dose who stand against de Soulflayer, and you have stood." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return to Yojamba. Stand straight, stranger, because you stand on Zandalari ground, and I have not forgotten you." },
    { id = "dp_rep_zt_f", when = { rep = { faction = "Zandalar Tribe", min = "Friendly" } }, text = "De Zandalar count you a friend now, mon. Hakkar be our enemy, and you stand with us against him." },
    { id = "dp_rep_zt_r", when = { rep = { faction = "Zandalar Tribe", min = "Revered" } }, text = "De ancestors of Zandalar know your name, mon. Few outsiders ever be spoken of so." },
    { id = "g_default", when = { ["not"] = { questDone = TODO_QUEST("The Heart of Hakkar") } }, text = "You stand on Zandalari ground, stranger, so stand straight. De blood god has returned to dis world, and I have no time for anyone who has come only to look." },
    { id = "g_back", when = { metBefore = true }, text = "You return to Yojamba. Good, for every blade dat comes back to dis island is one de Soulflayer has not taken." },
    { id = "g_hero", when = { questDone = TODO_QUEST("The Heart of Hakkar") }, text = "Slayer of de Soulflayer, you are welcome at my fire for as long as de Zandalar keep one on dis shore." },
  },

  notice = {
    { id = "n_troll", cat = "race", when = { race = "Troll" }, place = "before",
      text = "Darkspear. Your people left de old ways long ago, but your blood has not forgotten whose children you are." },
    { id = "n_rep", cat = "rep", when = { reputation = { faction = ZT, min = "revered" } },
      text = "De tribe speaks your name at de evening fires now, and dey do not speak outsiders' names lightly." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("The Heart of Hakkar") } }, key = true,
          text = "I am Molthor, de Hand of King Rastakhan, and I speak for de Zandalar on dis shore. De Gurubashi priests have called Hakkar de Soulflayer back into Zul'Gurub, and if he grows strong enough to leave it, every troll and every outsider in dis world will bleed to feed him." },
        { id = "h_hand", tags = { "news" }, when = { questActive = TODO_QUEST("The Hand of Rastakhan") },
          text = "You were sent by Ironboot, de dwarf prospector? He was wise to send you here. Speak with all of my people on dis isle, and heed dem, for de task before you is soaked in blood." },
        { id = "h_low", when = { maxLevel = 55 },
          text = "You are young yet, and Zul'Gurub would swallow you whole. Go, grow strong, and come back when de jungle has stopped frightening you, for I will still be here." },
        { id = "h_heart_ready", tags = { "news" }, when = { questActive = TODO_QUEST("The Heart of Hakkar") },
          text = "You carry de heart of Hakkar. I can feel it from here, beating where no heart should beat. Give it to me, quickly, before it learns your name." },
        { id = "h_heart_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("The Heart of Hakkar"), days = 3 } },
          text = "De Soulflayer's heart is in Zandalari hands, and de Spirit of Zandalar has been called down over dis whole coast. You did dat, and every troll who remembers de old empire will know it." },
        { id = "h_after", when = { questDone = TODO_QUEST("The Heart of Hakkar") }, text = "I am Molthor, de Hand of King Rastakhan. De Soulflayer's heart is in Zandalari hands, but Zul'Gurub still hides his priests, and de Zandalar will keep watch on dis shore until de last of dem is gone." },
        { id = "h_cleared", when = { cleared = "Zul'Gurub" },
          text = "Hakkar is cast out of dis world, for now. My people will sing of it, but de Zandalar have long memories, and we remember dat gods do not stay dead." },
      },
      again = {
        { id = "h_again", text = "Be quick, for de priests in Zul'Gurub are not waiting for us to finish talking." },
        { id = "h_again2", text = "Use plain words, for I have little patience for riddles dat are not mine." },
        { id = "h_again3", text = "I hear you, and I am counting de hours." },
      },
      choices = {
        { text = "Who is Hakkar the Soulflayer?", next = "hakkar" },
        { text = "What brings the Zandalar here?", next = "why" },
        { text = "What must be done in Zul'Gurub?", next = "zg" },
        { text = "Tell me about your people on this isle.", next = "isle" },
        { text = "Do you trust outsiders with this, Molthor?", next = "outsiders" },
        { text = "What do the Zandalar make of the night elves?", next = "kaldorei" },
        { text = "You look at me as if you know my people, Molthor.", next = "xnelf", when = { race = "NightElf" } },
        { text = "My people were Gurubashi once, Molthor.", next = "darkspear", when = { race = "Troll" } },
        { text = "Hakkar's heart is in your hands now.", next = "heart", when = { questDone = TODO_QUEST("The Heart of Hakkar") } },
        { text = "I will return when I am ready.", next = "END" },
      },
    },

    hakkar = {
      lines = { { id = "hk_default", text = "A god of blood, worshipped by de Gurubashi when deir empire ruled dis jungle. He fed on deir sacrifices and grew fat on dem, and when he began to eat his own priests, de Gurubashi rose up and cast him out, and deir empire broke apart in de doing." } },
      choices = {
        { text = "And now his priests have brought him back.", next = "hakkar_back" },
        { text = "Let's speak of something else, Molthor.", next = "BACK" },
      },
    },
    hakkar_back = {
      lines = { { id = "hb_default", text = "The Atal'ai began it, and de Gurubashi of Zul'Gurub finished it. They have bound the power of our own gods, the loa of bat, snake, tiger and the rest, through their high priests, and dey pour it into Hakkar like water into a cracked jar." } },
      choices = {
        { text = "Then the priests must die first.", next = "priests" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    priests = {
      big = true,
      lines = { { id = "pr_default", text = "Yes, every one of dem, and when they fall the power they stole goes back to de loa, and Hakkar grows weaker. Some of my people would rather capture the priests and free them of the god's grip, but I have seen what a man becomes when Hakkar has held him, and dere is nothing left to save." } },
      choices = {
        { text = "Then kill them cleanly. Mercy is wasted on them now.", next = "BACK", reply = "Dat is de warrior's answer, and maybe de right one, but de priests were our brothers once. I will remember dem as dey were, even as I cut dem down.", fx = { align = { light = -1 } } },
        { text = "If any can be saved, they should be. Try first.", next = "BACK", reply = "A gentle heart for dis work, I see, and I will not mock it, for some of my elders say de same. Try if you can, but do not die trying, because Hakkar will not wait.", fx = { align = { light = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    why = {
      lines = { { id = "wh_default", text = "De Zandalar are de eldest of all trolls, and every troll empire dat ever rose remembers us as deir first teachers. A troll god loosed upon de world is our shame, and so it is our war, whether de other tribes thank us for it or not." } },
      choices = {
        { text = "And yet you need outsiders to fight it.", next = "outsiders" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    zg = {
      hub = true,
      lines = { { id = "zg_default", text = "Zul'Gurub is a city of temples, and each temple holds a high priest who channels a loa into de Soulflayer. Kill de priests, break de bindings, and go up de great stair to Hakkar himself, and if you live, bring me his heart." } },
      again = {
        { id = "zg_again", text = "Zul'Gurub has more to teach you, and de more you know, de longer you live dere." },
      },
      choices = {
        { text = "How many should go?", next = "zg_many" },
        { text = "What should I bring back besides the heart?", next = "zg_spoils" },
        { text = "Enough about the city.", next = "hello" },
      },
    },
    zg_many = {
      lines = { { id = "zm_default", text = "Many, and all of dem seasoned, twenty at de least. De Gurubashi were an empire, and what is left of dem in dat city could still hold off an army, so do not go in with a handful and expect a song." } },
      choices = {
        { text = "Twenty it is.", next = "BACK" },
      },
    },
    zg_spoils = {
      lines = { { id = "zs_default", text = "The coins and bijous of de old empire, which my people here on the isle will trade for. Speak with them, and with Exzhal, for each of my people has a part in dis, and they will tell you that part better dan I can." } },
      choices = {
        { text = "I'll speak with them.", next = "BACK" },
      },
    },

    isle = {
      lines = { { id = "is_default", text = "Exzhal speaks for de king, Vinchaxa tends de altar of Zanza, and Jin'rokh deals with warriors because he is one. Al'tabim, Maywiki and Falthir trade with dose who walk other paths, and Rin'wosho sells to any friend of de tribe, and does not let you forget it." } },
      choices = {
        { text = "You chose this island over all the others?", next = "isle_why" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    isle_why = {
      lines = { { id = "iw_default", text = "Hakkar's servants do not swim well, and de water lies between us and Zul'Gurub. De orcs at Grom'gol and de goblins at Booty Bay are near enough to send heroes, and far enough dat deir quarrels do not land on my beach." } },
      choices = {
        { text = "A wise choice.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    outsiders = {
      big = true,
      lines = { { id = "ou_default", text = "I trust what you do, not what you are. Orc, human, dwarf or elf, I do not care, so long as de priests die. Some of my elders think it a disgrace dat Zandalari must beg help from strangers, and dey are not entirely wrong." } },
      choices = {
        { text = "Pride is a poor weapon. You were right to ask.", next = "BACK", reply = "Dese are wise words from an outsider, and I will carry dem to de elders who grumble. Pride never stopped a god, but heroes might.", fx = { align = { honor = 1 } } },
        { text = "Then pay us well, and keep your pride.", next = "BACK", reply = "Ha! You talk like a goblin, but at least you talk honest. De Zandalar pay in what de Zandalar have, and our pride we keep in our own pockets.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    kaldorei = {
      lines = {
        { id = "ka_default", text = "We remember dem as children, stranger. When de troll empires were already old, de kaldorei were a young people gathered round a well of magic, and dey grew proud and greedy on it until it swallowed half de world." },
        { id = "ka_nelf", when = { race = "NightElf" },
          text = "I remember your people as children, elf, and I do not say it to insult you. When de troll empires were already old, yours was young, and it grew proud on its well of magic until de well swallowed half de world." },
        { id = "ka_troll", when = { race = "Troll" },
          text = "Ask your own elders, Darkspear, for de songs of de old empires still name dem. When our empires were already old, de kaldorei were children round a well of magic, and dey grew proud on it until it swallowed half de world." },
      },
      choices = {
        { text = "Were the trolls and the elves at war?", next = "kaldorei_war" },
        { text = "These days they speak of balance and nature.", next = "kaldorei_balance" },
        { text = "Can we turn to something else, Molthor?", next = "BACK" },
      },
    },
    kaldorei_war = {
      lines = {
        { id = "kw_default", text = "For land and for pride, as every war is, and de young kaldorei had sorceries our priests could not match. De Gurubashi and de Amani gave ground to dem, and de elves never once asked whose ground it was." },
      },
      choices = {
        { text = "That was ten thousand years ago. Let it lie.", next = "BACK", reply = "De Zandalar do not let things lie, stranger, which is why we are on dis beach and not asleep at home. But I will not ask you to carry our grudges for us; carry your blade instead.", fx = { align = { light = 1 } } },
        { text = "Then the elves owe the trolls a reckoning.", next = "BACK", reply = "Dey do, and de Zandalar keep de account, as we keep all of dem. Hakkar first, though, and de old debts after.", fx = { align = { light = -1 }, opinion = { night_elves = "distrust" } } },
        { text = "My people paid for that pride when the world broke.", next = "BACK", when = { race = "NightElf" }, reply = "You did, and de Zandalar do not deny it. De sea took from both our peoples dat night, and it did not ask who was to blame." },
      },
    },
    kaldorei_balance = {
      lines = {
        { id = "kb_default", text = "Dey do, and they plant a great tree and send their druids to sleep in its roots and call it wisdom. Perhaps it is, but de Zandalar remember what they were before they learned to be humble, and we do not trust a lesson learned only at the bottom of the sea." },
      },
      choices = {
        { text = "A lesson learned late is still learned.", next = "BACK", reply = "Perhaps. De Zandalar will watch and see if it holds, for we have time, and so do dey.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xnelf = {
      lines = {
        { id = "xn_default", text = "I know dem from songs older dan your Teldrassil, elf, and old songs are not kind. Do not fear it, for on dis island I ask only dat de priests of Hakkar die, and I will take your glaive for dat work as gladly as any troll's spear." },
      },
      choices = {
        { text = "Old enmities can wait. Hakkar threatens us all.", next = "BACK", reply = "Dat is de answer I hoped for, and not de one I expected. Fight well in Zul'Gurub, and de Zandalar will remember your name before your people's.", fx = { align = { honor = 1 } } },
        { text = "My ancestors were right to drive yours back.", next = "BACK", reply = "Den we understand each other, and dat is better dan pretending. Kill de priests all de same, elf, and we can argue about de old wars after.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you, Molthor.", next = "BACK" },
      },
    },
    darkspear = {
      lines = { { id = "dk_default", text = "They were, long ago, before they were driven to de islands and found their orc chieftain. Dat is no shame. The Gurubashi of today would sacrifice you on their altars, so you owe them nothing, and the Zandalar ask only that you remember your blood when you go up dat stair." } },
      choices = {
        { text = "I'll remember.", next = "BACK", fx = { affinity = 1, learn = { "echo_isles" } } },
        { text = "My blood is Horde now.", next = "BACK", fx = { trait = { stern = 1 } } },
      },
    },

    heart = {
      lines = { { id = "he_default", text = "In my hands, and it will never beat in dis world again if de Zandalar can help it. We will take it home to Zandalar, where it will be watched by people who have watched such things for longer dan your kingdoms have had names." } },
      choices = {
        { text = "And what will you do now?", next = "after" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    after = {
      lines = { { id = "af_default", text = "Wait, and watch, and go home when de king calls us home. De jungle will be quieter for a time, and I have learned to be grateful for a time." } },
      choices = {
        { text = "May it be a long one.", next = "BACK", fx = { affinity = 1 } },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Dat is not my concern while Hakkar lives. Ask me again when he is gone." } },
  },
}

---------------------------------------------------------------------------
-- Exzhal, Servitor of Rastakhan
---------------------------------------------------------------------------
P:NPC {
  key = "exzhal", id = TODO_NPC("Exzhal"), name = "Exzhal",
  title = "Servitor of Rastakhan",
  bible = "bibles/yojamba.md", role = "questgiver", tier = "quest",
  communities = {}, temper = { "pompous", "ruthless" }, values = { "proud", "devout" },
  notices = { "class" },

  impression = {
    first = "He speaks as though the king might be listening through his mouth.",
    third = "{name} met Exzhal on Yojamba Isle, who speaks for King Rastakhan and collects the heads of Hakkar's high priests.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and de Servitor of Rastakhan is pleased. De king hears of dose who serve de Zandalar well, and he has heard of you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Again you come before me. Exzhal speaks for de king, and de king is not impressed by what he has seen of you so far." },
    { id = "dp_rep_zt_h", when = { rep = { faction = "Zandalar Tribe", min = "Honored" } }, text = "De Zandalar honour you, mon, and I see why. Come, I teach you a little more today." },
    { id = "g_default", text = "Greetings, {class}. I am Exzhal, Servitor of Rastakhan, and when I speak, de king of de Zandalar has spoken first." },
    { id = "g_back", when = { metBefore = true }, text = "You return. I hope you have brought me something heavier dan your excuses." },
  },

  notice = {
    { id = "n_priest", cat = "class", when = { class = { "PRIEST", "SHAMAN" } },
      text = "You serve a power yourself, I see. Then you understand what it means to speak for someone greater, though I doubt yours wears a crown." },
  },

  start = "hello",
  nodes = {
    ez_home = {
      lines = {
        { id = "ezh_default", narr = "He lifts his chin, as though the island were visible across the sea.", text = "Zandalar is de first place, outsider, where de trolls were trolls before dere were any tribes to quarrel. De temples dere are older dan any city your people have built, and de priests still speak de old tongue in dem as dey did when de world was young. Every Zandalari who leaves carries it with him, and I carry it heavier dan most." },
      },
      choices = {
        { text = "Did you leave family behind on Zandalar?", next = "ez_ho_kin" },
        { text = "What do your temples hold?", next = "ez_ho_temple" },
        { text = "The old ways kept your people whole. Keep them close.", next = "ez_ho_old", fx = { align = { order = 1 } } },
        { text = "Ways that never change can leave a people behind.", next = "ez_ho_new", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else, Servitor.", next = "BACK" },
      },
    },
    ez_ho_kin = {
      lines = {
        { id = "ezhk_default", text = "A mother who has buried three husbands, and a brother who carves masks for de priests and says I talk too much. Dat is all you need to know, for a servitor's family is de king's household now. Still, I bring my brother a mask from every land I visit, and he has never once admitted dat any of dem are good." },
      },
      choices = {
        { text = "Bring him one from Stranglethorn.", next = "BACK", reply = "I have one already, carved by a Gurubashi before dey fell. He will hate it, and he will keep it.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ez_ho_temple = {
      lines = {
        { id = "ezht_default", text = "Records, mostly, cut in stone and kept in de memory of de priests, of every tribe and every god and every war since de first. When de Gurubashi priests began bargaining with Hakkar, de Zandalar knew de shape of it before anyone, because it had happened before and our priests had written it down. Dat is why we came." },
      },
      choices = {
        { text = "Memory is a weapon, then.", next = "BACK", reply = "De sharpest we have, outsider. Swords break, and records do not." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    ez_ho_old = {
      lines = {
        { id = "ezho_default", narr = "He nods slowly, approving.", text = "You speak sense, for an outsider. De Gurubashi forgot what our priests remembered, and now dey kneel to de Soulflayer in deir own city. A tribe dat keeps de old ways keeps its gods, and a tribe dat forgets dem will feed dem to whoever is hungriest." },
      },
      choices = {
        { text = "Then remember well, Servitor.", next = "BACK", reply = "I forget nothing. It is why de king chose me." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ez_ho_new = {
      lines = {
        { id = "ezhn_default", text = "Behind, you say, as though de world were a race and de Zandalar were slow in it. Molthor would agree with you, I think, for he likes your people's quick new ways more dan I do. But tell me, outsider, which of your young kingdoms will still remember Hakkar's name in ten thousand years?" },
      },
      choices = {
        { text = "Perhaps none of them. That's a fair point.", next = "BACK" },
        { text = "Let me take this another way.", next = "BACK" },
      },
    },
    w8_rep = {
      lines = { { id = "w8_rep_a", text = "Dat depends entirely on you, outsider, and on how many heads you bring me. So far I have written dat you are useful and dat you talk too much, and both are true." } },
      choices = {
        { text = "Who reads these reports?", next = "w8_rep2" },
        { text = "Write that I talk too much and kill well.", next = "BACK", reply = "I will write de second part, outsider, and de king's speakers can guess de first from de length of de report." },
        { text = "Let me ask you about something else, Exzhal.", next = "BACK" },
      },
    },
    w8_rep2 = {
      lines = { { id = "w8_rep2_a", text = "De king's speakers on Zandalar, and if dey are pleased, de king himself, who has never once in his long life read de name of an outsider. Bring me de priests' heads, and perhaps you will be de first, and you will have Exzhal to thank for it." } },
      choices = {
        { text = "I'd settle for being remembered.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    d6_molthor = {
      lines = { { id = "d6_molthor_a", text = "Molthor is de Hand of Rastakhan, and I am his servitor, so on dis isle de Hand commands. But de Hand is soft with prisoners and slow with heads, and when de king reads my report he will know who did de work." } },
      choices = {
        { text = "You and Molthor don't agree much.", next = "d6_molthor2" },
        { text = "I am Darkspear. The Zandalar are my elders too.", next = "d6_molthor2_g", when = { race = "Troll" } },
        { text = "Let me ask you about something else, Exzhal.", next = "BACK" },
      },
    },
    d6_molthor2 = {
      lines = {
        { id = "d6_molthor2_a", text = "We agree dat Hakkar must fall, and dat is enough for an army. Molthor wants de outsiders to love us, and I want dem to fear us a little, and between de two of us dey come back with heads, so de king is served either way." },
      },
      choices = {
        { text = "Then I'll earn it.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    d6_molthor2_g = {
      lines = {
        { id = "d6_molthor2_troll", when = { race = "Troll" }, text = "Elders, yes, and elders expect respect, young Darkspear. Molthor would tell you dat your tribe is welcome here, and he would mean it, and I would tell you dat welcome is earned one priest's head at a time." },
      },
      choices = {
        { text = "Then I'll earn it.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    d6_priests = {
      lines = { { id = "d6_priests_a", text = "Jeklik of de bat, Venoxis of de snake, Mar'li of de spider, Thekal of de tiger and Arlokk of de panther. Each one bound his own loa to de Soulflayer, and each one must die before de god himself can be reached." } },
      choices = {
        { text = "Which of them is the worst?", next = "d6_priests2" },
        { text = "Five priests and a god. That's a war.", next = "BACK", reply = "A war, outsider, and de worst of it is not de five priests. Jin'do de Hexxer sang Hakkar back, and his is de head de king wants most." },
        { text = "Let me take this another way, Exzhal.", next = "BACK" },
      },
    },
    d6_priests2 = {
      lines = { { id = "d6_priests2_a", text = "None of de five, outsider, but Jin'do de Hexxer, who is no high priest at all. He is de one who sang Hakkar back into dis world, and de priests only follow where he led, so when you find him, his head is de one de king wants most." } },
      choices = {
        { text = "Jin'do the Hexxer. I'll remember the name.", next = "BACK", fx = { learn = { "hakkar" } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("A Collection of Heads") } }, key = true,
          text = "Hakkar now dwells in Zul'Gurub, bathing in de power of our gods, and his high priests feed it to him. I want deir heads, all of dem, strung on one cord, so dat de king may see what his servants have done in his name." },
        { id = "h_heads", tags = { "news" }, when = { questActive = TODO_QUEST("A Collection of Heads") },
          text = "You have de sacred cord. Do not tie anything else to it, and do not let any of de heads touch de ground, for dey were priests once, however far dey fell." },
        { id = "h_heads_done", tags = { "news" }, when = { questDone = TODO_QUEST("A Collection of Heads") },
          text = "De heads hang where de king's envoys will see dem when dey come. You will be remembered in my report, {class}, which is more dan most outsiders can say." },
      },
      again = {
        { id = "h_again", text = "For you, de king's servant has a moment, no more." },
        { id = "h_again2", text = "De prisoner is not going anywhere, and neither am I. Ask." },
      },
      choices = {
        { text = "What is your homeland of Zandalar like?", next = "ez_home" },
        { text = "Who is the prisoner in the circle?", next = "prisoner" },
        { text = "What do you do with the heads?", next = "heads" },
        { text = "What is King Rastakhan like?", next = "king" },
        { text = "You speak very highly of yourself.", next = "pride" },
        { text = "Do the Zandalar look down on the Darkspear?", next = "darkspear", when = { race = "Troll" } },
        { text = "Who leads here, you or Molthor?", next = "d6_molthor" },
        { text = "Tell me about the high priests of Zul'Gurub.", next = "d6_priests" },
        { text = "What will you write about me in your report?", next = "w8_rep" },
        { text = "I will go.", next = "END" },
      },
    },

    prisoner = {
      lines = { { id = "pr_default", text = "A Hakkari zealot, taken on de road to Zul'Gurub. He is bound in de Circle of Binding, and every day he tells us a little more about de temples, whether he means to or not." } },
      choices = {
        { text = "How do you make him talk?", next = "prisoner_how" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    prisoner_how = {
      big = true,
      lines = { { id = "ph_default", text = "De circle does most of it, and fear does de rest. Molthor says I am too hard on him, and I say dat a man who would feed his own children to de Soulflayer has given up any claim to gentleness." } },
      choices = {
        { text = "Whatever he did, torture shames the one who does it.", next = "BACK", reply = "Molthor would kiss you for dat, outsider, and maybe he is right. But Molthor has not looked into dis man's eyes and seen what he fed to de Soulflayer.", fx = { align = { light = 1 } } },
        { text = "Wring every word out of him. He's earned it.", next = "BACK", reply = "Dat is my thinking, and it is good to hear it from someone not of my tribe. He gave his children to Hakkar, so let him give de rest of his secrets to me.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    heads = {
      lines = { { id = "hd_default", text = "De king must see proof, and de priests must be seen to fall. A head on a cord is a message every troll understands, from de Gurubashi to de Amani in de north, and de message is dat de Zandalar still rule de old ways." } },
      choices = {
        { text = "That sounds more like politics than war.", next = "heads_politics" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    heads_politics = {
      lines = { { id = "hp_default", text = "War is politics with blood on it, outsider, and de Zandalar have practised both for longer dan your people have had walls. When dis is done, every tribe will know who came to de jungle when de god returned, and who did not." } },
      choices = {
        { text = "You think far ahead.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    king = {
      lines = { { id = "ki_default", text = "Rastakhan is old, and wise, and he does not leave Zandalar for anything less dan de end of de world, and so he sent me. He chose me because I do not forget a word he says, and I will not forget yours either." } },
      choices = {
        { text = "Then I'll choose my words carefully.", next = "BACK", fx = { trait = { patient = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    darkspear = {
      lines = { { id = "dk_default", text = "Look down? De Zandalar look down on every tribe, young one, because every tribe stands lower dan de first. But your Darkspear chose deir own road and walked it without begging, and de king has said dat is worth something, so I say it too." } },
      choices = {
        { text = "We need no king's approval.", next = "BACK", fx = { trait = { stern = 1 } } },
        { text = "Then tell your king we remember.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    pride = {
      lines = { { id = "pd_default", text = "I speak highly of de king, because his voice is de one you hear when I speak. If you hear pride in dat, you are hearing de king's, not mine, and you would be wise not to mock it." } },
      choices = {
        { text = "No mockery meant, Servitor.", next = "BACK", fx = { affinity = 1 } },
        { text = "I hear a little of yours too.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "I do not concern myself with dat. De king's business is Hakkar, and so is mine." } },
  },
}

---------------------------------------------------------------------------
-- Vinchaxa, Servitor of Zanza
---------------------------------------------------------------------------
P:NPC {
  key = "vinchaxa", id = TODO_NPC("Vinchaxa"), name = "Vinchaxa",
  title = "Servitor of Zanza",
  bible = "bibles/yojamba.md", role = "questgiver", tier = "quest",
  communities = {}, temper = { "calm", "devout" }, values = { "devout", "tradition" },
  notices = { "class", "rep" },

  impression = {
    first = "Each old Gurubashi coin is spoken of like an unfinished prayer.",
    third = "{name} met Vinchaxa, servitor of the loa Zanza, who trades the Zandalar's honor tokens for the coins of the old troll empire.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back to de altar, and Zanza smiles. Peace, traveller, for you have honoured de loa, and I am glad to see you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You come back to de altar. Zanza remembers, traveller, and de loa do not always remember kindly." },
    { id = "dp_rep_zt_f", when = { rep = { faction = "Zandalar Tribe", min = "Friendly" } }, text = "You be a friend of de Zandalar now. Dat mean I trade fair, mon, mostly." },
    { id = "g_default", text = "Peace, traveller. Behind me is de Altar of Zanza, and you stand close enough to it now dat de loa can hear you, so speak gently." },
    { id = "g_back", when = { metBefore = true }, text = "You come back to de altar. Zanza remembers dose who come back." },
  },

  notice = {
    { id = "n_rep", cat = "rep", when = { reputation = { faction = ZT, min = "honored" } },
      text = "De tribe has grown fond of you, I can tell, for even de enforcers nod when you pass. Dat is rare enough dat I mention it." },
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "A priest of de outsiders. Your Light is a strange thing to us, but dere is room at an altar for more dan one kind of prayer." },
  },

  start = "hello",
  nodes = {
    vx_fallen = {
      lines = {
        { id = "vxf_default", narr = "He touches a string of small bone beads at his wrist.", text = "We burn dem on de shore at dusk, and I speak Zanza's words over de fire so dat deir spirits do not wander into de city by mistake. Hakkar is hungry for souls, traveller, even de souls of his enemies. I wear one bead on dis string for each one I have sent home, and de string grows long." },
      },
      choices = {
        { text = "Why would their spirits wander into the city?", next = "vx_fa_wander" },
        { text = "Do you remember every name on that string?", next = "vx_fa_beads" },
        { text = "Their ashes belong on Zandalar, beside their ancestors.", next = "vx_fa_home", fx = { align = { order = 1 } } },
        { text = "Let them rest here, where they fought and fell.", next = "vx_fa_here", fx = { align = { order = -1 } } },
        { text = "I would ask you about something else.", next = "BACK" },
      },
    },
    vx_fa_wander = {
      lines = {
        { id = "vxfw_default", text = "Think of a man waking in a strange hut: confused, he goes toward de strongest voice he hears. A spirit newly loosed is de same. In dis jungle, dat voice be de Soulflayer's, and he would make a feast of a Zandalari warrior. De fire and de prayer give dem a louder voice to follow, and dat voice is Zanza's." },
      },
      choices = {
        { text = "Then your prayers guard the dead as well.", next = "BACK", reply = "Dat is most of what a servitor does, mon. De living can guard demselves.", fx = { affinity = 1 } },
        { text = "Let us speak of something else.", next = "BACK" },
      },
    },
    vx_fa_beads = {
      lines = {
        { id = "vxfb_default", text = "Every one, and I say dem over when I cannot sleep. Dis one was Zen'tari, who laughed too loud and threw a spear better dan anyone on de isle, and dis one was his sister, who went into de city to find him and did not come back either. You see why I do not want more beads, traveller." },
      },
      choices = {
        { text = "I'll try to keep your string short.", next = "BACK", reply = "Den Zanza will bless your road, and so will I.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    vx_fa_home = {
      lines = {
        { id = "vxfh_default", narr = "He bows his head, pleased.", text = "Dat is de old custom, and de elders would bless you for saying it. When Hakkar is gone we will gather every jar of ash on dis isle and carry dem across de sea, and de priests of Zandalar will sing dem into de ground beside deir grandmothers. Until den dey wait in de hut behind de altar, and I sweep it every morning." },
      },
      choices = {
        { text = "Then they'll go home in the end.", next = "BACK", reply = "Dey will. Dat is a promise I made to each one." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    vx_fa_here = {
      lines = {
        { id = "vxfr_default", text = "Some of de young warriors say de same, dat a Zandalari who falls fighting de Blood God should lie where he fell, so de jungle remembers what he did. It is not de old way, and de elders do not like it. But when I look at dis isle, I think a spirit might be content anywhere Hakkar is not." },
      },
      choices = {
        { text = "Anywhere Hakkar is not. I like that.", next = "BACK" },
        { text = "Can we speak of something else?", next = "BACK" },
      },
    },
    w8_pray = {
      lines = { { id = "w8_pray_a", text = "Every night, mon, though Exzhal says I waste Zanza's ears on traitors. De Gurubashi in dat city are trolls, and dey were our children once, and many of dem did not choose de priests who now feed dem to a god." } },
      choices = {
        { text = "Can any of them still be saved?", next = "w8_pray2" },
        { text = "They chose Hakkar. They deserve no prayers.", next = "w8_pray2", reply = "Many on dis isle would agree, and still I pray, because I do not know who in de city is past savin'.", fx = { align = { order = 1 } } },
        { text = "Mercy for the common folk is right, even in war.", next = "w8_pray2", reply = "Dat is my hope too, though I do not know who in de city is past savin'.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w8_pray2 = {
      lines = { { id = "w8_pray2_a", text = "Zanza does not tell me, and I do not ask him, because a servitor's prayer is a gift and not a bargain. When de priests fall and de loa go home, we will see who is left in Zul'Gurub, and den we will know." } },
      choices = {
        { text = "Then I'll help the priests fall.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    d6_elix3 = {
      lines = { { id = "d6_elix3_a", text = "He sleeps for a day and wakes up thinking he can wrestle a tiger, and sometimes he tries. Zanza's strength does not leave a body gently, so de Zandalar drink one, fight, and rest, and we laugh at de outsiders who do it de other way." } },
      choices = {
        { text = "I'll be one of the careful outsiders.", next = "BACK" },
        { text = "Let us speak of something else.", next = "BACK" },
      },
    },
    d6_elix = {
      lines = { { id = "d6_elix_a", text = "De potion is only water and herbs until de prayer is spoken over it, and den it carries a little of Zanza's strength. Rin'wosho sells dem, and I bless dem, and neither of us takes credit for what de loa does." } },
      choices = {
        { text = "Is it safe for an outsider to drink?", next = "d6_elix2" },
        { text = "It sounds like alchemy with a prayer on top.", next = "BACK", reply = "Dat is not far wrong, outsider, though de prayer is de part dat matters. Zanza does not care whose mouth it goes into, only dat it is used against Hakkar." },
        { text = "Let me ask you about something else, Vinchaxa.", next = "BACK" },
      },
    },
    d6_elix2 = {
      lines = { { id = "d6_elix2_a", text = "Safe enough, for Zanza does not ask whose mouth de elixir goes into, only dat it is used against Hakkar. Do not drink two at once, though, for de spirit's strength is a heavy thing to carry, and I have seen a strong orc fall over from it." } },
      choices = {
        { text = "One at a time, then.", next = "BACK" },
        { text = "What happens to someone who drinks two?", next = "d6_elix3" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d6_fall = {
      lines = { { id = "d6_fall_a", text = "It fell when its priests called up Hakkar and de god began to eat its own people. The Atal'ai who served him were driven out, and the tribes who were left could not forgive each other, so the empire broke into Skullsplitter, Bloodscalp and the rest, all fightin' over de stones." } },
      choices = {
        { text = "And the Darkspear?", next = "d6_fall2" },
        { text = "My people were driven out in that breaking.", next = "d6_fall2_g", when = { race = "Troll" } },
        { text = "I have another question for you, Vinchaxa.", next = "BACK" },
      },
    },
    d6_fall2 = {
      lines = {
        { id = "d6_fall2_a", text = "Driven off by de bigger tribes, and dey went to de islands and found a new road with de orcs. Some of my people call dat shameful, and I call it wise, for de Darkspear are still alive and free, which is more dan de Gurubashi can say." },
      },
      choices = {
        { text = "The Darkspear chose better.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    d6_fall2_g = {
      lines = {
        { id = "d6_fall2_troll", when = { race = "Troll" }, text = "Driven out, yes, and you went to de islands and found de orcs, and you are still alive and free. De Gurubashi who stayed are now kneeling to Hakkar, so tell me, young Darkspear, which tribe chose better?" },
      },
      choices = {
        { text = "The Darkspear chose better.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Vinchaxa, servitor of Zanza. We pray here to bolster our resolve before de war with the Blood God, and any who destroy a Hakkari bijou upon dis altar prove themselves to the tribe. Bring me the old empire's coins, too, in the sets I seek, and I will trade you the honor tokens of de Zandalar." },
        { id = "h_bijou", tags = { "news" }, when = { questActive = TODO_QUEST("A Bijou for Zanza") },
          text = "You carry a bijou, I can feel its mojo from here. Place it on de altar and let Zanza unmake it, and de tribe will know what you have done." },
        { id = "h_rep", when = { reputation = { faction = ZT, min = "revered" } },
          text = "Revered of de tribe, and you still come to de altar yourself instead of sending a servant. Zanza notices such things, and so do I." },
      },
      again = {
        { id = "h_again", text = "Take your time. De altar is patient, and so am I." },
        { id = "h_again2", text = "Even with de god stirring, dere is time here for talk." },
      },
      choices = {
        { text = "What becomes of the Zandalar who fall at Zul'Gurub?", next = "vx_fallen" },
        { text = "Who is Zanza?", next = "zanza" },
        { text = "Tell me about the old coins you're after.", next = "coins" },
        { text = "What happens to a bijou on the altar?", next = "bijou" },
        { text = "May an outsider pray at your altar?", next = "pray", when = { class = { "PRIEST", "SHAMAN", "DRUID" } } },
        { text = "How does Zanza's blessing get into a potion?", next = "d6_elix" },
        { text = "How did the Gurubashi Empire fall?", next = "d6_fall" },
        { text = "Do you ever pray for the Gurubashi themselves?", next = "w8_pray" },
        { text = "I'll come back with coins.", next = "END" },
      },
    },

    zanza = {
      lines = { { id = "za_default", text = "A loa of de Zandalar, de keeper of elixirs and of de spirit's strength. De potions Rin'wosho sells carry Zanza's blessing, and dey are why some of your heroes walk into Zul'Gurub laughing and walk out again." } },
      choices = {
        { text = "Do your loa answer outsiders too?", next = "zanza_out" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    zanza_out = {
      big = true,
      lines = { { id = "zo_default", text = "Dey answer whoever feeds dem, and dat is de danger, for it is how de Gurubashi priests came to bind our gods to Hakkar. Some of my people say outsiders should never be taught de loa's names at all, and I am not sure dey are wrong." } },
      choices = {
        { text = "Keep your gods' names to yourselves. It's safer.", next = "BACK", reply = "Dat is de careful way, and de elders who say it are not fools. But silence did not save de Gurubashi gods, so I am not sure it will save ours.", fx = { align = { order = 1 } } },
        { text = "Knowledge hidden is knowledge stolen. Teach whoever asks.", next = "BACK", reply = "You speak like a scholar of de Zandalar, and I am glad to hear it. Knowledge kept in de dark grows teeth, and de Gurubashi priests showed us whose teeth.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    coins = {
      lines = { { id = "co_default", text = "Gurubashi, Vilebranch and Witherbark; Sandfury, Skullsplitter and Bloodscalp; Zulian, Razzashi and Hakkari. Each set is a piece of de empire dat broke apart when Hakkar was first cast out, and bringing dem together again here is a kind of prayer." } },
      choices = {
        { text = "The Bloodscalp and Skullsplitter are here in this jungle.", next = "coins_tribes" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    coins_tribes = {
      lines = { { id = "ct_default", text = "Yes, and dey would kill you for asking about deir grandfathers' coins, and dey would be right to be angry. But deir grandfathers' coins lie in Zul'Gurub's vaults, and dey have no more claim to dem dan de dead do." } },
      choices = {
        { text = "I'll see what I can find.", next = "BACK", fx = { affinity = 1, learn = { "yenniku" } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    pray = {
      lines = { { id = "py_default", text = "You may kneel, and Zanza may listen, but do not ask de loa for anything. A loa who grants an outsider a favor will one day come to collect, and you will not like de price." } },
      choices = {
        { text = "Then I'll only give thanks.", next = "BACK", fx = { affinity = 1, trait = { patient = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    bijou = {
      lines = { { id = "bi_default", text = "It breaks, and de mojo in it goes back to de loa it was stolen from, and so de bijou screams a little when it dies. Do not listen too closely, and do not try to keep one, for dey whisper to dose who carry dem too long." } },
      choices = {
        { text = "I'll be quick about it.", next = "BACK", fx = { trait = { patient = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "I do not know, traveller. Ask de loa, and see if dey answer you more kindly dan I can." } },
  },
}

---------------------------------------------------------------------------
-- Jin'rokh the Breaker
---------------------------------------------------------------------------
P:NPC {
  key = "jinrokh", id = TODO_NPC("Jin'rokh the Breaker"), name = "Jin'rokh the Breaker",
  bible = "bibles/yojamba.md", role = "questgiver", tier = "quest",
  communities = {}, temper = { "blunt", "fierce" }, values = { "strength", "proud" },
  notices = { "class", "race" },

  impression = {
    first = "He deals only with warriors, and I had better be one.",
    third = "{name} met Jin'rokh the Breaker on Yojamba Isle, a Zandalari warrior who arms warriors and paladins for Zul'Gurub.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, de warrior return, and you smell of battle. Good. Jin'rokh does not waste words on many, but he will waste a few on you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again, mon. Did you kill anything since I last saw you, or did you only talk? Speak, and be brief." },
    { id = "dp_rep_zt_h", when = { rep = { faction = "Zandalar Tribe", min = "Honored" } }, text = "De Zandalar honour you, and so Jin'rokh honour you. Come, see what I forge." },
    { id = "g_default", text = "I am Jin'rokh de Breaker, warrior of de Zandalar. My dealings are with warriors and paladins, so tell me which you are." },
    { id = "g_back", when = { metBefore = true }, text = "So you come back, mon. Did you kill anything since I last saw you, or only talk?" },
  },

  notice = {
    { id = "n_warrior", cat = "class", when = { class = { "WARRIOR", "PALADIN" } },
      text = "Good, you carry heavy steel and you carry it well. De gear of de tribe will sit right on shoulders like dose." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Ha, a big one! You and I could stand on de great stair of Zul'Gurub and block it between us." },
  },

  start = "hello",
  nodes = {
    w8_forge = {
      lines = { { id = "w8_forge_a", text = "We brought de smiths and the anvils across the sea in the long canoes, and we burn driftwood and Gurubashi bones in the forge. The bones burn hot, and de mojo in dem goes into the steel, which is why I tell you to bring me what you find." } },
      choices = {
        { text = "You burn their bones? That's grim.", next = "w8_forge2" },
        { text = "Then the enemy forges your armor for you.", next = "w8_forge2" },
        { text = "A paladin wonders if such steel is cursed.", next = "w8_forge2_g", when = { class = "PALADIN" } },
        { text = "I'd like to talk about something else, Jin'rokh.", next = "BACK" },
      },
    },
    w8_forge2 = {
      lines = {
        { id = "w8_forge2_a", text = "Grim is a soft word for war, and de Gurubashi used our gods first. Every breastplate from my forge has a little of Hakkar's stolen strength turned against him, and Jin'rokh likes dat very much." },
      },
      choices = {
        { text = "Then forge me something worth wearing.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w8_forge2_g = {
      lines = {
        { id = "w8_forge2_pal", when = { class = "PALADIN" }, text = "Cursed to Hakkar, maybe, but not to you, Light-warrior. De mojo in my steel hates de Blood God more dan you do, and it will be glad to sit on your shoulders while you crack his priests." },
      },
      choices = {
        { text = "Then forge me something worth wearing.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    d6_only3 = {
      lines = { { id = "d6_only3_a", text = "Falthir de Sightless sees to de rogues and hunters, and he sees more blind dan Exzhal does with two eyes. Maywiki of Zuldazar sees to de druids and shamans, and she talks to de spirits so much dat I have stopped trying to talk to her." } },
      choices = {
        { text = "A blind servitor who sees more. Interesting.", next = "BACK" },
        { text = "Enough of them. Something else.", next = "BACK" },
      },
    },
    d6_fought = {
      lines = { { id = "d6_fought_a", text = "At the gates and a little past dem, with the first party Molthor sent. De Gurubashi berserkers do not stop when they should be dead, and that is the first lesson of dat city, so hit them twice and den once more." } },
      choices = {
        { text = "What should a warrior fear most in there?", next = "d6_fought2" },
        { text = "I've fought Bloodscalp and Skullsplitter already.", next = "d6_fought2_g", when = { class = "WARRIOR" } },
        { text = "Let me ask you about something else, Jin'rokh.", next = "BACK" },
      },
    },
    d6_fought2 = {
      lines = {
        { id = "d6_fought2_a", text = "Bloodlord Mandokir, de Gurubashi's champion, who rides a great raptor named Ohgan. He watches de fight and picks one to kill, and when he kills, he grows stronger, so do not stand where he is looking." },
      },
      choices = {
        { text = "What happens if he kills one of us?", next = "d6_fought3" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    d6_fought2_g = {
      lines = {
        { id = "d6_fought2_war", when = { class = "WARRIOR" }, text = "Den you know dey are fast and dey are many, and dat is good. But in de city you meet Bloodlord Mandokir, who rides a great raptor named Ohgan and grows stronger with every kill, and he is not a jungle tribe; he is de whole empire's champion." },
      },
      choices = {
        { text = "What happens if he kills one of us?", next = "d6_fought3" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    d6_fought3 = {
      lines = { { id = "d6_fought3_a", text = "De spirit rises and de priests' magic keeps it near, and a healer may call it back, if de healer is quick. Kill de raptor first if you can, because Mandokir mourns his beast, and a grieving troll fights badly." } },
      choices = {
        { text = "Kill the raptor first. Understood.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    d6_only = {
      lines = { { id = "d6_only_a", text = "Mail and plate be my craft, mon, and de rest go to dose who know deirs. Al'tabim de All-Seeing serves de mages and priests and warlocks, Falthir and Maywiki see to de rest, and none of us steal from de others." } },
      choices = {
        { text = "What makes a warrior worthy in your eyes?", next = "d6_only2" },
        { text = "So everyone fights for the Zandalar in their own way.", next = "BACK", reply = "In deir own way, yes, but de way dat counts is comin' back, again and again, and bringin' de pieces with you." },
        { text = "Who are Falthir and Maywiki?", next = "d6_only3" },
        { text = "Let me take this another way, Jin'rokh.", next = "BACK" },
      },
    },
    d6_only2 = {
      lines = { { id = "d6_only2_a", text = "Dat he comes back, again and again, and brings de pieces with him. De ones who fall once and do not return were never warriors, only brave, and bravery is cheap in dis jungle." } },
      choices = {
        { text = "Strength alone wins wars. The rest is talk.", next = "BACK", reply = "Strength wins de fight in front of you, and dat is enough for me. Let de priests talk of what comes after.", fx = { align = { order = -1 } } },
        { text = "Strength without discipline gets warriors killed.", next = "BACK", reply = "Hmph, you sound like Molthor, but you are not wrong. De berserkers of de city are strong, and dey are dead, and discipline is why.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Paragons of Power are de old mojo of the Gurubashi Empire, and the Zandalar will take that mojo for our own, so the Blood God cannot. Seek the coins, the bijous and the primal things in Zul'Gurub, bring dem to de tribe, and earn our respect and our battle gear." },
        { id = "h_warrior", when = { class = "WARRIOR" },
          text = "Finally, someone worth my time. De tribe makes armor for fighters like you, and I give it out, and I do not give it to anyone soft." },
        { id = "h_paladin", when = { class = "PALADIN" },
          text = "One of de Light's warriors, a paladin. You heal and you hit, which I do not understand, but de tribe makes armor for you too, if you earn it." },
        { id = "h_rep", when = { reputation = { faction = ZT, min = "honored" } },
          text = "De tribe trusts you now, and so do I, a little. Bring me de pieces and I will see you armored like a Zandalari champion." },
      },
      again = {
        { id = "h_again", text = "Speak quick. Talkin' is not fightin'." },
        { id = "h_again2", text = "I be listenin', but I am not sittin' down." },
      },
      choices = {
        { text = "What are the Paragons of Power?", next = "paragons" },
        { text = "What is this Mugamba your armor is named for?", next = "mugamba" },
        { text = "What is a dire troll?", next = "dire" },
        { text = "What armor does the tribe make for my kind?", next = "armor", when = { class = { "WARRIOR", "PALADIN" } } },
        { text = "Have you fought inside Zul'Gurub yourself?", next = "d6_fought" },
        { text = "You only serve warriors and paladins?", next = "d6_only" },
        { text = "How does the tribe forge armor this far from Zandalar?", next = "w8_forge" },
        { text = "I'll bring you what you want.", next = "END" },
      },
    },

    paragons = {
      lines = { { id = "pa_default", text = "Powerful mojo from de old empire, coins and bijous and primal things, and each holds a trace of de magic de Gurubashi used when dey ruled. We take dem, we make armor from deir strength, and we give dat armor to dose who fought for it." } },
      choices = {
        { text = "Why give it away at all?", next = "paragons_why" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    paragons_why = {
      big = true,
      lines = { { id = "pw_default", text = "A dead hero takes nothing to his grave, so let dem wear it. Exzhal says de tribe's craft should stay with de tribe, but armor on a shelf kills nobody." } },
      choices = {
        { text = "Gear belongs on whoever fights hardest. You're right.", next = "BACK", reply = "Ha! Dat is what I tell Exzhal every morning, and he scowls at me every morning. Fight hard, hero, and de armor will find you.", fx = { align = { order = -1 } } },
        { text = "A tribe's craft is its own. Exzhal has a point.", next = "BACK", reply = "Exzhal will be very pleased to hear an outsider say so, and he will never let me forget it. But a craft dat sits in a chest does not save anyone from Hakkar.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    mugamba = {
      lines = { { id = "mu_default", text = "Mount Mugamba, de great mountain of Zandalar, where our warriors climb to prove dey are worthy. De armor I give carries its name, so whoever wears it carries a little of dat mountain on dem. Wear it like you earned it." } },
      choices = {
        { text = "Is that a compliment?", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    armor = {
      lines = {
        { id = "ar_default", text = "Bracers first, when de tribe calls you friend, den a belt when it honors you, and de breastplate when it reveres you. Nothing comes free, and nothing comes early, so do not ask me twice." },
        { id = "ar_paladin", when = { class = "PALADIN" }, text = "For you, de Freethinker's pieces, bracers and belt and breastplate, one at a time as de tribe trusts you more. De name was not my idea, so do not ask me what it means." },
        { id = "ar_warrior", when = { class = "WARRIOR" }, text = "For you, de Vindicator's pieces, armguards, belt and breastplate, one at a time as de tribe trusts you more. Each one is heavy, and each one is worth it." },
      },
      choices = {
        { text = "I'll earn every piece.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    dire = {
      lines = { { id = "di_default", text = "A troll who has grown big and hard because de loa made him so. Small trolls laugh at us until we stand up, and den dey stop laughing, and dat is all you need to know." } },
      choices = {
        { text = "I'll remember not to laugh.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "I do not know, mon. Go and hit somethin', and maybe it will tell you." } },
  },
}
