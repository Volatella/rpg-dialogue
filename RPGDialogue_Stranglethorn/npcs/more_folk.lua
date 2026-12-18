-- More of Grom'gol Base Camp: the herbalism trainer, the cloth and leather armourer, the food and drink seller, the pet
-- trainer and the hunter trainer (Angrun, Hragran, Nargatt, Zudd, Kragg). Voice: bibles/more_folk.md
local P = RPGDialogueAPI:Pack("rpgd.stranglethorn")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Angrun (herbalism trainer)
---------------------------------------------------------------------------
P:NPC {
  key = "angrun", id = TODO_NPC("Angrun"), name = "Angrun", title = "Herbalism Trainer",
  bible = "bibles/more_folk.md", role = "trainer", tier = "service",
  communities = { "gromgol" }, temper = { "calm", "dry" }, values = { "craft", "patient" },
  notices = { "craft" },
  impression = {
    first = "He respects the plants that kill as much as those that heal.",
    third = "{name} met Angrun, the herbalism trainer at Grom'gol Base Camp.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back, and your fingers are still whole. Come, I will show you the night-blooming ones, because you have earned the patience." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You came back. I will teach you, because that is my task, but I will not warn you twice about the ones that kill." },
    { id = "g_x1", when = { timeOfDay = "night" }, text = "The night-blooming herbs are open now, and so are the eyes of everything that hunts. Pick near the walls until morning." },
    { id = "g_default", text = "You want to learn herbs, or you want to know which ones not to eat? Both lessons are worth your time here." },
    { id = "g_back", when = { metBefore = true }, text = "You came back, and with all your fingers. Good, you listened." },
  },
  notice = {
    { id = "n_x1", cat = "craft", when = { class = "SHAMAN" },
      text = "The plants speak to a shaman before they speak to me, and I will only tell you their names." },
    { id = "n_x2", cat = "craft", when = { race = "Tauren" },
      text = "Your people have picked herbs since before mine had axes. I would hear what the plains taught you, if you have time." },
    { id = "n_herb", cat = "craft", when = { profession = "Herbalism" },
      text = "Your hands are green to the wrist. Good, that is how an herbalist's hands should look in Stranglethorn." },
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy" },
      text = "An alchemist. Then you will want the purple lotus from the ruins, and you will want to watch for trolls while you pick it." },
  },
  start = "hello",
  nodes = {
    x7_patch = {
      lines = { { id = "x7_patch_l", text = "A small patch behind the tents, where the wall keeps off the raptors. Peacebloom and a little silverleaf, carried here in a sack of Durotar dirt, because nothing I plant in the jungle soil comes up the way it should." } },
      choices = {
        { text = "Durotar dirt? You carried it here?", next = "x7_patch2" },
        { text = "How do you even bring dirt across the sea?", next = "x7_patch2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_patch2 = {
      lines = { { id = "x7_patch2_l", text = "On the zeppelin, in a sack Squibby charged me double for, because he said dirt was cargo. The jungle soil is too rich; everything I plant grows tall and weak and rots before it flowers, like a warrior who has never been hungry." } },
      choices = {
        { text = "Hard ground makes strong roots.", next = "BACK", reply = "It does. Durotar taught every orc that, and the peacebloom too." },
        { text = "Let me ask you about something else, Angrun.", next = "BACK" },
      },
    },
    x7_kin = {
      lines = { { id = "x7_kin_l", text = "They work, and that is more than I can say for most cures. Kin'weelay knows things about the jungle venoms that no orc will ever learn, because the Darkspear have been bitten by them for longer than we have been on this world." } },
      choices = {
        { text = "You said his favours take a long time.", next = "x7_kin2" },
        { text = "Then you should learn from him.", next = "x7_kin2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_kin2 = {
      lines = {
        { id = "x7_kin2_l", text = "Years, sometimes, and they are never what you expect; he once asked me for a single feather from a jungle bird, and laughed for a week when I brought it. I trade him herbs for knowledge now, which suits us both, though he always wins the trade." },
        { id = "x7_kin2_tr", when = { race = "Troll" }, text = "You know your own people's ways, so you will not be surprised: he once asked me for a single feather from a jungle bird, and laughed for a week when I brought it. I trade him herbs for knowledge now, and he always wins the trade." },
      },
      choices = {
        { text = "Then the trade is worth it.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you, then.", next = "BACK" },
      },
    },
    w8_nt = {
      lines = { { id = "w8_nt_a", text = "Only near the walls, and only with a grunt beside me holding a torch and a spear. Some leaves only open after dark, but so do the eyes of the shadowmaw panthers, and they do not care that I am only kneeling." } },
      choices = {
        { text = "Which leaves open only at night?", next = "w8_nt2" },
        { text = "You could ask a hunter to guard you.", next = "BACK", reply = "Kragg sends me his students as guards sometimes, and they learn more about stillness kneeling beside me than they ever learn from him." },
        { text = "I'm a druid. The night jungle doesn't frighten me.", next = "w8_nt2_g", when = { class = "DRUID" } },
        { text = "Let's speak of something else, Angrun.", next = "BACK" },
      },
    },
    w8_nt2 = {
      lines = {
        { id = "w8_nt2_a", text = "A pale moss on the old troll stones that Kin'weelay wants for his fevers, and I do not ask him what else he wants it for. Kragg sends me his students as guards sometimes, and they learn more about stillness kneeling beside me than they ever learn from him." },
      },
      choices = {
        { text = "I'll keep an eye out for the moss.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w8_nt2_g = {
      lines = {
        { id = "w8_nt2_dr", when = { class = "DRUID" }, text = "Then you are either very strong or very foolish, and the jungle will tell me which soon enough. If you walk out there in the dark, druid, bring me the pale moss from the troll stones, because Kin'weelay pays well for it and I am tired of kneeling by torchlight." },
      },
      choices = {
        { text = "I'll keep an eye out for the moss.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", text = "I am Angrun, and I teach herbalism to those who will kneel in the mud long enough to learn it. This jungle grows more herbs than all of Durotar, and half of them would gladly poison you." },
        { id = "h_alliance", when = { faction = "Alliance" },
          text = "You are Alliance, in Grom'gol. Speak softly, and do not touch anything in my satchel, because some of it bites." },
      },
      again = {
        { id = "h_x_again1", text = "Kingsblood can wait a little. Speak." },
        { id = "h_again", text = "The leaves are drying, and I must turn them. Talk while I work." },
        { id = "h_again2", text = "I have patience, if not much time, so let us use it well." },
      },
      choices = {
        { text = "A healer should be told plainly which herbs can kill.", next = "BACK", reply = "Yes. A herb that heals at one dose kills at three, and a healer who does not know that is a poisoner by accident.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Keep the deadly ones secret; knowledge is a weapon.", next = "BACK", reply = "A weapon, yes, and the jungle trolls think as you do. I would sooner every grunt knew what not to chew.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "I want to train.", next = "BUSINESS", when = { profession = "Herbalism", faction = "Horde" } },
        { text = "What grows in this jungle worth picking?", next = "herbs" },
        { text = "Which herbs here would kill me?", next = "poison" },
        { text = "Odd work for an orc, picking leaves.", next = "odd" },
        { text = "Who taught an orc herbalism?", next = "taught" },
        { text = "The camp must depend on your herbs.", next = "depend" },
        { text = "Where should a skilled herbalist look here?", next = "skilled", when = { profession = "Herbalism" } },
        { text = "Do you ever pick herbs at night?", next = "w8_nt" },
        { text = "Do you grow anything here in camp?", next = "x7_patch" },
        { text = "What do you make of Kin'weelay's cures?", next = "x7_kin" },
        { text = "Farewell.", next = "END" },
      },
    },
    herbs = {
      lines = { { id = "he_default", text = "Liferoot along the rivers, kingsblood and goldthorn in the hills, and purple lotus in the old troll ruins. The ruins grow the best herbs, because nobody has picked there for a thousand years, and the trolls are why." } },
      choices = {
        { text = "The trolls guard the ruins?", next = "trolls" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    trolls = {
      lines = { { id = "tr_default", text = "The Bloodscalp and the Skullsplitter, yes, and they do not care that you only want a flower. Pick fast, keep your back to a wall, and never pick in the same place twice in one day." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    poison = {
      lines = { { id = "po_default", text = "Most of the bright ones, and some of the dull ones, and one small grey vine that looks like nothing at all. The trolls tip their spears with it, so if you are cut and your arm goes cold, come to me quickly." } },
      choices = {
        { text = "Do you have a cure?", next = "cure" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    cure = {
      lines = { { id = "cu_default", text = "Sometimes. Kin'weelay has better ones, though he will want a favour for them, and his favours take longer than the poison does." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    odd = {
      big = true,
      lines = { { id = "od_default", text = "The others laugh, until they are bitten by something and come to me. A warrior who knows herbs fights again tomorrow, and one who does not is buried tonight." } },
      choices = {
        { text = "Then your work is as worthy as any warrior's.", next = "BACK", reply = "Say that loudly in the camp, will you? They might believe it from you.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Glory is won with steel, not leaves.", next = "BACK", reply = "And glory is buried with the fool who won it. Come and see me when you are bitten.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    taught = {
      lines = {
        { id = "taught_1", text = "A troll, at Sen'jin, when the Horde first came to Durotar. She said an orc who could only kill was half a hunter, and she made me crawl through thornbush for a season to prove I wanted the other half." },
      },
      choices = {
        { text = "And did you?", next = "wanted" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    wanted = {
      lines = {
        { id = "wanted_1", text = "I did. In the camps we were given nothing to tend and nothing to learn, and a people who tend nothing forget what they are. I would rather kneel over a root than sit in that again." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    depend = {
      lines = {
        { id = "depend_1", text = "Plenty, more than the grunts admit. Far Seer Mok'thardin takes my liferoot for the wounded, and Kin'weelay takes my worst weeds for his own purposes, and Mudduk takes whatever is left for the pot." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    skilled = {
      lines = {
        { id = "skilled_1", text = "Go south, to the ruins of Jubuwal and Balal, where purple lotus grows in the broken stone. Further south there is Khadgar's whisker on the high ground, and it is worth the climb if the Skullsplitter are looking the other way." },
        { id = "skilled_2", when = { race = "Troll" }, text = "South, in the ruins your cousins hold, where the purple lotus grows. You will know better than I how to walk among Gurubashi stones without being seen." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    rumors = { { id = "tp_x_rumors", text = "The trolls of the north ruins have been cutting a red flower I do not know. I do not like herbs I cannot name." } },
    background = { { id = "tp_bg", text = "I learned herbs from shamans in Durotar, where nothing grows, and came here, where everything does." } },
    advice = { { id = "tp_ad", text = "If a plant is brighter than a jewel, do not lick your fingers after picking it." } },
    _none = { { id = "tp_none", text = "I do not know that. Ask me about leaves and roots." } },
  },
}

---------------------------------------------------------------------------
-- Hragran (cloth and leather armor)
---------------------------------------------------------------------------
P:NPC {
  key = "hragran", id = TODO_NPC("Hragran"), name = "Hragran", title = "Cloth & Leather Armor Merchant",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "gromgol" }, temper = { "gruff", "blunt" }, values = { "practical", "craft" },
  notices = { "kit" },
  impression = {
    first = "He believes the jungle is trying to rot his whole stock.",
    third = "{name} met Hragran, who sells cloth and leather armour at Grom'gol Base Camp.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again, and your gear is still dry, I see. You listen, and I like customers who listen." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hurry, then. Buy before the rot gets in, and before I lose my patience with you." },
    { id = "g_x1", when = { timeOfDay = "night" }, text = "Come under the awning, out of the wet. Night rain is the worst here, because nothing dries until noon." },
    { id = "g_default", text = "Cloth and leather, dry as I can keep it. Buy it before the jungle eats it." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Did the jungle rot your last jerkin already? It does that." },
  },
  notice = {
    { id = "n_x1", cat = "kit", when = { class = { "ROGUE", "DRUID", "HUNTER", "SHAMAN" } },
      text = "You already wear what I sell. Good. Then you know why it must be oiled, and I do not have to argue." },
    { id = "n_x2", cat = "kit", when = { class = { "MAGE", "PRIEST", "WARLOCK" } },
      text = "Cloth, in this jungle. It will be green by the week's end unless you hang it in smoke every night, so listen when I tell you how." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Your armour is falling off you in pieces. Either the trolls got you or the damp did, and in this place it is usually both." },
  },
  start = "hello",
  nodes = {
    x7_dark = {
      lines = { { id = "x7_dark_l", text = "Beads and bone, sewn into every seam, and holes left for feathers, because they say the loa should see them coming. I thought it was foolishness until a Darkspear scout told me the beads rattle when a seam is about to split." } },
      choices = {
        { text = "So the beads are a warning.", next = "x7_dark2" },
        { text = "Do you sew them in yourself?", next = "x7_dark2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_dark2 = {
      lines = {
        { id = "x7_dark2_l", text = "A warning, a prayer and a decoration, all at once, which is very like a troll. I sew them in myself now, for anyone who asks, and the grunts who laughed at it have started asking quietly." },
        { id = "x7_dark2_tr", when = { race = "Troll" }, text = "You would know better than I do, mon; I only sew them where your people tell me to. The grunts who laughed at it have started asking for beads quietly, and I sew them without saying a word." },
      },
      choices = {
        { text = "Old ways often hide good sense.", next = "BACK", reply = "They do. The trolls were here before us, and the jungle has taught them a great deal." },
        { text = "I'd like to talk about something else, Hragran.", next = "BACK" },
      },
    },
    x7_bay = {
      lines = { { id = "x7_bay_l", text = "Once, and never again. A goblin bought a dozen jerkins, haggled me down to the bone, and I saw them in a Booty Bay window the next week priced at three times what I asked." } },
      choices = {
        { text = "That's just goblin trade.", next = "BACK", reply = "So the goblins tell me, while they count my coin. I keep my leather on this side of the jungle now." },
        { text = "Did you go and complain?", next = "x7_bay2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_bay2 = {
      lines = { { id = "x7_bay2_l", text = "I went, and the goblin thanked me for my fine work and offered me a discount on my own jerkins. I walked out, and I have kept my leather on this side of the jungle ever since." } },
      choices = {
        { text = "You should have charged more to begin with.", next = "BACK", reply = "Perhaps. An orc's price is a promise, and a goblin's price is a guess." },
        { text = "I have another question for you, then.", next = "BACK" },
      },
    },
    w8_who = {
      lines = { { id = "w8_who_a", text = "The Darkspear and the shaman, because they want to move and to feel the wind, and the grunts who come back from the Mosh'Ogg mound with their mail torn open. A ripped mail shirt and a leather one beneath it is better than a ripped mail shirt alone." } },
      choices = {
        { text = "Do the trolls in camp ever complain about your work?", next = "w8_who2" },
        { text = "So even warriors come back to you in the end.", next = "BACK", reply = "They do, once the Mosh'Ogg have taught them what mail alone is worth. They grumble about the smell of the fat, and then they buy anyway." },
        { text = "I'm a shaman. Leather suits the spirits better.", next = "w8_who2_g", when = { class = "SHAMAN" } },
        { text = "Can we turn to something else, Hragran?", next = "BACK" },
      },
    },
    w8_who2 = {
      lines = {
        { id = "w8_who2_a", text = "They complain that it smells of crocolisk fat, which it does, and then they buy it anyway. Kin'weelay told me once that orcs make leather like they make war, all at once and too hard, and I have been trying to prove him wrong for a year." },
      },
      choices = {
        { text = "I'll come back when my mail tears.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w8_who2_g = {
      lines = {
        { id = "w8_who2_sh", when = { class = "SHAMAN" }, text = "So the shaman tell me, and the spirits must forgive the smell of fat, because the shaman keep buying. Stand still in this wind and you will hear the leather creak, shaman, and then you will know whether I stitched it well." },
      },
      choices = {
        { text = "I'll come back when my mail tears.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", text = "Hragran, armourer. I sell cloth and leather for those who would rather move quickly than clank, and I spend every day keeping the mould off it." },
        { id = "h_alliance", when = { faction = "Alliance" },
          text = "You are Alliance. I do not sell to you, and the grunts at the gate let you in by mistake, so be brief." },
      },
      again = {
        { id = "h_x_again1", text = "I have a rack to turn before the damp sets in, so speak quickly." },
        { id = "h_again", text = "Mould to scrape, always mould. Ask while I scrape it." },
        { id = "h_again2", text = "My brushes can wait a moment while you talk." },
      },
      choices = {
        { text = "Sell only cloth that's dry; damp goods cheat the buyer.", next = "BACK", reply = "That is my whole trade, keeping it dry. Anything that smells of the river goes in the fire, not on the table.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Dry the outside, and the inside's the buyer's problem.", next = "BACK", reply = "Then the buyer's jerkin rots off his back in a week, and he comes looking for me with an axe. I will keep my head, thank you.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your armour.", next = "BUSINESS", when = { faction = "Horde" } },
        { text = "The jungle rots leather that badly?", next = "rot" },
        { text = "You don't sell mail or plate here?", next = "plate" },
        { text = "Light armour is for cowards.", next = "coward" },
        { text = "Where do your hides come from?", next = "hides" },
        { text = "You fight mould the way grunts fight trolls.", next = "fight" },
        { text = "How would you cure a hide in this damp?", next = "cure", when = { profession = { "Leatherworking", "Tailoring" } } },
        { text = "Who buys the most from you here?", next = "w8_who" },
        { text = "Do the Darkspear ask for anything special in their leather?", next = "x7_dark" },
        { text = "Do you ever sell to the goblins at Booty Bay?", next = "x7_bay" },
        { text = "Farewell.", next = "END" },
      },
    },
    rot = {
      lines = { { id = "ro_default", text = "Leave a good jerkin in a tent for a week here and it grows a green beard. I brush everything every morning and oil it every evening, and still I lose a pair of boots a month." } },
      choices = {
        { text = "What do you oil it with?", next = "oil" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    oil = {
      lines = { { id = "oi_default", text = "Crocolisk fat, mostly, which keeps out the damp and keeps away customers, too, for the first day. After that the smell fades, or you stop noticing it." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    plate = {
      lines = { { id = "pl_default", text = "Have you seen a warrior in plate in this heat? He cooks like a boar on a spit. The smiths in Orgrimmar sell the heavy stuff to those who insist. I sell to those who have already tried it once." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    coward = {
      big = true,
      lines = { { id = "co_default", text = "Say that to a hunter who has stalked a tiger for three days, or a shaman who has stood in a troll ambush. Leather keeps you alive by keeping you quick, and quick is not cowardly." } },
      choices = {
        { text = "You're right. Speed is its own kind of courage.", next = "BACK", reply = "Good. Buy the boots, then, and run toward the fight, not away.", fx = { align = { honor = 1 } } },
        { text = "A real warrior stands and takes the blow.", next = "BACK", reply = "Then stand, and take it, and cook in your plate. I will sell your friends leather afterwards.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hides = {
      lines = {
        { id = "hides_1", text = "From the hunters of this camp, and from the raptors and tigers that were foolish enough to meet them. Brawn cures the best of it and teaches others to, and I sell what he approves, which is not everything." },
      },
      choices = {
        { text = "Brawn is hard to please?", next = "brawn" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    brawn = {
      lines = {
        { id = "brawn_1", text = "Brawn has thrown a finished jerkin into the sea because one seam wandered. He was right to do it, and I have not let a wandering seam onto my rack since." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    fight = {
      lines = {
        { id = "fight_1", text = "Hah! Yes, and trolls at least rest. The mould works day and night, and it cannot be frightened, and no one has ever sung a lok'vadnod for a merchant who beat it." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    cure = {
      lines = {
        { id = "cure_1", text = "Smoke first, for two days, over wet wood so that it smoulders. Then crocolisk fat, worked in by hand until your fingers ache, and never a drop of river water after." },
        { id = "cure_2", when = { profession = "Tailoring" }, text = "Cloth is harder than hide. Smoke it lightly, keep it in a waxed sack, and dry it by the fire each night, or the jungle will weave its own pattern into it in green." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    rumors = { { id = "tp_x_rumors", text = "The goblins of Booty Bay sell a powder that is meant to keep cloth dry. I bought some, and the mould ate the powder." } },
    gromgol = { { id = "tp_x_gromgol", text = "A wooden wall, a tower, and the sea at our backs. It is not Orgrimmar, but it is ours, and it has not fallen." } },
    background = { { id = "tp_bg", text = "I sold armour in Orgrimmar until the Commander needed someone here. Now I sell armour and fight mould." } },
    advice = { { id = "tp_ad", text = "Oil your leather every evening in this jungle, or lose it." } },
    _none = { { id = "tp_none", text = "I do not know that. I know leather and how to keep it dry." } },
  },
}

---------------------------------------------------------------------------
-- Nargatt (food and drink)
---------------------------------------------------------------------------
P:NPC {
  key = "nargatt", id = TODO_NPC("Nargatt"), name = "Nargatt", title = "Food & Drink",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "gromgol" }, temper = { "jovial", "gruff" }, values = { "practical", "friendly" },
  notices = { "hunger", "drink" },
  impression = {
    first = "He claims every drop of his water is cleaner than the river's.",
    third = "{name} met Nargatt, who sells food and drink at Grom'gol Base Camp.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back for water and bread, and I am glad, grunt. A traveller who comes back to my stall is one the jungle did not keep." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Thirsty again? Take your water and go, and do not tell me it tastes of the river." },
    { id = "g_x1", when = { timeOfDay = "night" }, text = "You travel at night? Then take water and bread now. Nothing I sell is worse than being lost and hungry in the dark." },
    { id = "g_default", text = "Food that keeps and water that won't make you sick. In this jungle, that is a rare thing, grunt." },
    { id = "g_back", when = { metBefore = true }, text = "Back for more? Of course you are. The jungle makes everyone hungry." },
  },
  notice = {
    { id = "n_x1", cat = "hunger", when = { class = "HUNTER" },
      text = "Feed your beast before you feed yourself. I sell dried meat for exactly that, and it keeps better than fresh in this heat." },
    { id = "n_x2", cat = "drink", when = { race = "Troll" },
      text = "A Darkspear. Your people drink things I would not sell, and thrive on them. I will stay with boiled water." },
    { id = "n_hunger", cat = "hunger", when = { durability = { max = 0.25 } },
      text = "You look half starved and half chewed. Eat something before the next troll mistakes you for a meal." },
    { id = "n_drink", cat = "drink", when = { drunk = true },
      text = "You have been in Thulbek's grog already, I can smell it. Drink some water before you go back out, or the river will drink you." },
  },
  start = "hello",
  nodes = {
    x7_fruit = {
      lines = { { id = "x7_fruit_l", text = "The yellow ones with thick skins, if a monkey has already bitten one; monkeys know. The red ones that grow by the river will turn your belly inside out for two days, and every new grunt eats one anyway." } },
      choices = {
        { text = "Why do they eat them, if they're warned?", next = "x7_fruit2" },
        { text = "Monkeys as tasters. Clever.", next = "BACK", reply = "Cleverer than the new grunts, I will say that. A monkey never eats the red ones twice." },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_fruit2 = {
      lines = { { id = "x7_fruit2_l", text = "Young grunts hear a warning and think it is a challenge. The week after a zeppelin brings new ones, I sell more bread than in any other week. None of them can keep anything else down." } },
      choices = {
        { text = "So the red fruit is good for business.", next = "BACK", reply = "Do not say that near Squibby, or he will start selling them." },
        { text = "Let me take this another way, Nargatt.", next = "BACK" },
      },
    },
    x7_dead = {
      lines = {
        { id = "x7_dead_l", text = "Water, sometimes, and salt, but never bread. I asked one why, and she told me she only wanted to remember what it felt like to buy bread, and then she paid and gave it back." },
        { id = "x7_dead_s", when = { race = "Scourge" }, text = "You would know better than me why your people buy water and salt and never bread. I asked one once, and she said she only wanted to remember what it felt like to buy bread, and then she paid and gave it back." },
      },
      choices = {
        { text = "That's a sad sort of custom.", next = "BACK", reply = "It is, and I have never sold bread to anyone who looked at it the way she did. I gave it to the next scout going south, and he came back, so perhaps it was lucky bread." },
        { text = "What did you do with the bread?", next = "x7_dead2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_dead2 = {
      lines = { { id = "x7_dead2_l", text = "I gave it to the next scout going south, and told him it was from the Undercity. He did not believe me, but he ate it, and he came back, so perhaps it was lucky bread." } },
      choices = {
        { text = "Lucky bread from the dead. I like that.", next = "BACK", reply = "So do I. I keep a loaf aside now whenever the zeppelin comes in." },
        { text = "Can we turn to something else, then?", next = "BACK" },
      },
    },
    w8_sc = {
      lines = { { id = "w8_sc_a", text = "Bread, salt and a waterskin each, and a little extra for the scout who goes as far as the Booty Bay road. The ones who go south to the Mosh'Ogg mound take nothing heavy, because a scout who has to run cannot carry dinner." } },
      choices = {
        { text = "Do they all come back?", next = "w8_sc2" },
        { text = "You worry about them like a mother.", next = "BACK", reply = "Mudduk laughs at me for it, but he saves them a bowl too, and we both pretend not to notice." },
        { text = "Can we turn to something else, Nargatt?", next = "BACK" },
      },
    },
    w8_sc2 = {
      lines = { { id = "w8_sc2_a", text = "Most of them, and the ones who do not, I keep their bread for a few days anyway, in case. Mudduk laughs at me for it, but he saves them a bowl too, and we both pretend not to notice." } },
      choices = {
        { text = "That's a kindness, Nargatt.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", text = "I am Nargatt, and I sell bread, dried meat and clean water, the things that keep a warrior on their feet between Mudduk's hot meals. Mudduk says his pot feeds the camp, but my bread is what you carry into the jungle." },
        { id = "h_alliance", when = { faction = "Alliance" },
          text = "Alliance, here? You are brave or lost. I will not sell to you, but I will tell you the river water will make you sick." },
      },
      again = {
        { id = "h_x_again1", text = "The bread will not stay fresh while we talk, so be brief." },
        { id = "h_again", text = "Talk while I count the barrels; I can do both." },
        { id = "h_again2", text = "Food is quick to sell, but talk is free, so stay and talk." },
      },
      choices = {
        { text = "Clean water should be sold fair; men die without it.", next = "BACK", reply = "Yes, and I boil every jug of it myself. I could charge more, but a dead grunt buys nothing.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Water's scarce, so charge what the thirsty will pay.", next = "BACK", reply = "The goblins at Booty Bay think as you do. In Grom'gol we are Horde, and the Horde does not bleed its own for a drink.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your food.", next = "BUSINESS", when = { faction = "Horde" } },
        { text = "What's wrong with drinking from the river?", next = "water" },
        { text = "You and Mudduk don't get along?", next = "mudduk" },
        { text = "Hunters should live off the jungle, not bought bread.", next = "live" },
        { text = "How do you keep bread in this heat?", next = "bread" },
        { text = "You feed a whole camp from one stall.", next = "camp" },
        { text = "What would you carry for a week's march?", next = "march", when = { profession = "Cooking" } },
        { text = "What do the scouts take when they head south?", next = "w8_sc" },
        { text = "Which jungle fruit is safe to eat?", next = "x7_fruit" },
        { text = "Do the Forsaken off the zeppelin buy from you?", next = "x7_dead" },
        { text = "Farewell.", next = "END" },
      },
    },
    water = {
      lines = { { id = "wa_default", text = "Drink from the river and you spend the next day in a ditch. It has crocolisks in it, and dead things upstream, and troll filth from the ruins. I boil mine." } },
      choices = {
        { text = "Where does the clean water come from?", next = "source" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    source = {
      lines = { { id = "so_default", text = "Rain, mostly, caught in barrels on the roofs. Stranglethorn gives plenty of that, sometimes all day long, and at least it falls clean." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    mudduk = {
      lines = { { id = "mu_default", text = "We get along fine, as long as nobody asks whose food is better. His stew is good, I admit it, but you cannot carry a pot of stew into the jungle on your back." } },
      choices = {
        { text = "I'll tell him you admitted it.", next = "BACK", reply = "Do not. He will never let me forget it, and he will put more pepper in mine.", fx = { trait = { witty = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    live = {
      big = true,
      lines = { { id = "li_default", text = "Some do, and some come back thin and feverish from eating the wrong fruit. A warrior who carries bread wastes no time foraging, and spends it fighting instead." } },
      choices = {
        { text = "Be prepared. Carry what you need.", next = "BACK", reply = "Wise, and good for my business, which is wiser still. Take two loaves.", fx = { align = { order = 1 } } },
        { text = "The jungle provides for those strong enough to take it.", next = "BACK", reply = "It provides fevers, mostly. Come back when you have tasted the wrong berry.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    bread = {
      lines = {
        { id = "bread_1", text = "I bake it hard, twice, the way it was done on the march from the camps. It will break a tooth if you bite it dry, but soak it in water and it is food again, and no mould will touch it." },
      },
      choices = {
        { text = "You baked on the march from the camps?", next = "camps" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    camps = {
      lines = {
        { id = "camps_1", text = "I carried flour for Thrall's army when we left Lordaeron, and I learned then that warriors remember who fed them. The humans gave us scraps in the camps, and I swore no orc would beg bread from me." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    camp = {
      lines = {
        { id = "camp_1", text = "The grunts on the wall, the hunters, the peons, and whoever steps off the zeppelin with an empty belly. Uthok sells them rope and flint, and I sell them the strength to use it." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    march = {
      lines = {
        { id = "march_1", text = "Twice-baked bread, dried raptor meat, and salt, and two skins of water for every one you think you need. Leave the fruit on the trees, because half of it here is medicine and the other half is poison." },
        { id = "march_2", when = { race = "Tauren" }, text = "Twice-baked bread and salt, and more water than you believe. I have no grain cakes such as your people make, though I have asked every tauren who passes to teach me, and you are welcome to be the one." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    rumors = { { id = "tp_x_rumors", text = "The zeppelin goblins say a shipment of grain went missing at Booty Bay. With goblins, missing means sold twice." } },
    gromgol = { { id = "tp_x_gromgol", text = "Small, wet and stubborn. I have fed armies in worse places." } },
    background = { { id = "tp_bg", text = "I fed grunts in Durotar, and now I feed them here. The bread is the same, but the rain is worse." } },
    advice = { { id = "tp_ad", text = "Never drink from the river, not even once, not even when you are dying of thirst." } },
    _none = { { id = "tp_none", text = "I do not know that. Ask me about bread, or water." } },
  },
}

---------------------------------------------------------------------------
-- Zudd (pet trainer)
---------------------------------------------------------------------------
P:NPC {
  key = "zudd", id = TODO_NPC("Zudd"), name = "Zudd", title = "Pet Trainer",
  bible = "bibles/more_folk.md", role = "trainer", tier = "service",
  communities = { "gromgol" }, temper = { "eager", "blunt" }, values = { "craft", "loyal" },
  notices = { "pet" },
  impression = {
    first = "He judges a hunter entirely by the state of their companion.",
    third = "{name} met Zudd, the pet trainer at Grom'gol Base Camp.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are, and your companion knows me now; see how it lowers its head. Come, we have work to do together." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Bring me the beast, and keep yourself at a distance. It is the better student of the two of you." },
    { id = "g_x1", when = { class = "HUNTER", race = "Troll" }, text = "A Darkspear and a beast together. Your people do this well. Come, let me see how it stands." },
    { id = "g_default", text = "Bring me your beast, hunter. I will teach it things you never thought it could learn." },
    { id = "g_back", when = { metBefore = true }, text = "Back, and your companion looks stronger. Good, the lessons are holding." },
  },
  notice = {
    { id = "n_x1", cat = "pet", when = { pet = { family = "Raptor" } },
      text = "A raptor. Good. They are proud, like orcs. Do not shame it before others, and it will die for you." },
    { id = "n_x2", cat = "pet", when = { pet = { family = "Gorilla" } },
      text = "A gorilla, here, at my post. It is strong, and it knows it. You must be stronger in will, or it will lead and you will follow." },
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Your {pet} is watching the jungle, not me. Good instincts, and I can work with that." },
    { id = "n_cat", cat = "pet", when = { pet = { family = "Cat" } },
      text = "A great cat! The tigers here would teach yours a thing or two, if they didn't eat it first." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I am Zudd, and I train the beasts that fight beside our hunters, and a hunter is only as good as the animal at their side. Bring yours here, and I will make it better." },
        { id = "h_nothunter", when = { class = { "WARRIOR", "MAGE", "PRIEST", "ROGUE", "SHAMAN", "WARLOCK", "DRUID", "PALADIN" } },
          text = "You are no hunter, and you have no beast, so I have nothing to teach you. But you may talk, if you like animals." },
      },
      again = {
        { id = "h_x_again1", text = "Be brief, because your beast is pulling at its lead and wants to be out hunting again." },
        { id = "h_again", text = "A raptor in the pen is waiting for its lesson, so ask quickly." },
        { id = "h_again2", text = "The beasts are patient, even if I am not, so say your piece." },
      },
      choices = {
        { text = "Train a beast with patience, never with the whip.", next = "BACK", reply = "Good. A whipped beast obeys until the day it bites, and in this jungle that day always comes.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Break a beast's spirit and it will never turn on you.", next = "BACK", reply = "You are wrong, and many dead hunters were wrong before you. A broken beast is only waiting.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Teach my companion.", next = "BUSINESS", when = { class = "HUNTER", faction = "Horde" } },
        { text = "What beasts in Stranglethorn are worth taming?", next = "beasts" },
        { text = "How do you teach a beast anything?", next = "teach" },
        { text = "A beast only obeys out of hunger.", next = "hunger" },
        { text = "You trained wolves for the clans.", next = "wolves" },
        { text = "Which beast is hardest to teach?", next = "hardest" },
        { text = "My companion won't hold when I call it back.", next = "hold", when = { class = "HUNTER" } },
        { text = "How do I keep a beast loyal in this jungle, Zudd?", next = "hp", when = { class = "HUNTER", faction = "Horde" } },
        { text = "I have a beast from far away, beyond the sky.", next = "hp_sky", when = { race = "Skyborne", class = "HUNTER" } },
        { text = "Farewell.", next = "END" },
      },
    },
    hp = {
      hub = true,
      lines = {
        { id = "hp_default", text = "The same as anywhere, but harder, because the jungle makes beasts hungry and nervous. Feed it before every hunt, mend it when it bleeds, and do not let it die if you can help it, because each time it dies it trusts you a little less." },
        { id = "hp_pet", when = { pet = { type = "Beast" } }, text = "Your {pet} is panting, hunter, and the heat here is cruel to any beast that was not born in it. Feed it, give it water, and do not let it die for you if you can help it, because each time it dies it trusts you a little less." },
      },
      again = { { id = "hp_again", text = "Look how your companion paces while we talk. It wants teaching, not talking, but I will answer." } },
      choices = {
        { text = "What should I feed a beast here?", next = "hp_feed" },
        { text = "What happens if my beast leaves me?", next = "hp_leave" },
        { text = "Let's speak of something else, Zudd.", next = "hello" },
      },
    },
    hp_feed = {
      lines = { { id = "hpf_default", text = "Meat for the cats and the raptors, fish for the bears and the crocolisks, and nothing that has gone soft in the heat, because a sick beast is useless. The tigers here are good meat, and the stripes make a fine rug if you are a human, which you are not." } },
      choices = {
        { text = "I'll hunt its food fresh every day.", next = "BACK", reply = "Good. A beast fed by its own hunter fights for that hunter.", fx = { align = { light = 1 } } },
        { text = "It eats what I can spare.", next = "BACK", reply = "Then it will fight with what it can spare, and you will not like the difference.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hp_leave = {
      lines = { { id = "hpl_default", text = "Then it has decided you are not worth following, and it is right. I have seen a raptor walk out of Grom'gol in the night and never look back, and the troll who kept it starved it for a week before. I did not stop it." } },
      choices = {
        { text = "Good. A beast should be free to choose.", next = "BACK", reply = "Yes. That is why the ones that stay are worth so much.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hp_sky = {
      lines = { { id = "hps_default", text = "Then it has come a long way, and so have you. I do not know the beasts of your home, but this one is still a beast, and it still wants food and a hunter who keeps it alive, so bring it to me and I will see what it can learn." } },
      choices = {
        { text = "Thank you, Zudd.", next = "BACK", reply = "Thank me when it bites harder.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    beasts = {
      lines = { { id = "be_default", text = "The tigers and panthers, if you can find them before they find you, and the raptors in the north if you like a beast with a temper. The gorillas are strong, but they sulk, and a sulking ape is no use in a fight." } },
      choices = {
        { text = "What about the panthers?", next = "panther" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    panther = {
      lines = { { id = "pa_default", text = "Quiet and quick, and the black ones fight like shadows. The humans at Nesingwary's camp hunt them for sport, which is a waste of good animals, if you ask me." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    teach = {
      lines = { { id = "te_default", text = "The same way you teach a grunt: show it, praise it, show it again. A beast learns faster than most grunts, and complains less." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    hunger = {
      big = true,
      lines = { { id = "hu_default", text = "Hunger brings it to you, but it does not keep it. I have seen beasts stand over a fallen hunter for a day and a night, with meat in reach, and not eat." } },
      choices = {
        { text = "Then the bond is real. That's worth honouring.", next = "BACK", reply = "It is. Honour it, and your beast will honour you.", fx = { align = { light = 1 } } },
        { text = "Loyalty is useful. Feelings don't matter.", next = "BACK", reply = "You will never understand why your beast does what it does. A pity, but it will still fight for you.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    wolves = {
      lines = {
        { id = "wolves_1", text = "For the Frostwolves' cousins, in the old days, before the camps. A wolf and its rider ate together and slept together, and when one fell the other was never the same. That is what I try to teach here, with tigers." },
      },
      choices = {
        { text = "What became of your wolves?", next = "became" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    became = {
      lines = {
        { id = "became_1", text = "The humans killed them when they took us, because a wolf will not be a prisoner. I did not train another beast until Thrall freed us, and the first one I touched after that, I wept, and I am not ashamed of it." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hardest = {
      lines = {
        { id = "hardest_1", text = "The crocolisk. It is old and cold, and it does not care whether you are pleased. You teach it one thing in a season, and then it does that one thing until the world ends." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hold = {
      lines = {
        { id = "hold_1", text = "Then it does not yet believe you will come for it if it waits. Call it back when there is no danger, a hundred times, and reward it each time, and on the day there is danger it will remember the hundred." },
        { id = "hold_2", when = { pet = { family = "Cat" } }, text = "A cat chases what runs; it is in the blood. Call {pet} back a hundred times when nothing is at stake, and feed it from your hand each time, and it will learn that you are better prey than what flees." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    rumors = { { id = "tp_x_rumors", text = "Kragg has seen a white tiger in the south. I would give a year of my life to see it stand beside a hunter of the Horde." } },
    gromgol = { { id = "tp_x_gromgol", text = "The jungle sends us its beasts every night. Some we fight, and some we keep." } },
    background = { { id = "tp_bg", text = "I trained wolves for the clans. Now I train whatever the hunters bring me." } },
    advice = { { id = "tp_ad", text = "Feed your beast before yourself, and praise it more than you scold it." } },
    _none = { { id = "tp_none", text = "I do not know that. Ask me about beasts." } },
  },
}

---------------------------------------------------------------------------
-- Kragg (hunter trainer)
---------------------------------------------------------------------------
P:NPC {
  key = "kragg", id = TODO_NPC("Kragg"), name = "Kragg", title = "Hunter Trainer",
  bible = "bibles/more_folk.md", role = "trainer", tier = "service",
  communities = { "gromgol" }, temper = { "steady", "proud" }, values = { "craft", "proud" },
  notices = { "class", "pet" },
  impression = {
    first = "He has no patience for humans who hunt for trophies.",
    third = "{name} met Kragg, the hunter trainer at Grom'gol Base Camp.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Lok'tar, hunter! You return with the jungle's mark on you and still standing, and that is the kind of student I want." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. The jungle has not killed you yet, and I will not pretend that pleases me." },
    { id = "g_x1", when = { class = "HUNTER", race = "Orc" }, text = "Lok'tar, hunter. You carry yourself as the wolf-riders did. Let us see if the jungle agrees." },
    { id = "g_default", text = "Hunter! Stranglethorn is the greatest hunting ground in the world, and the most likely to kill you. Ready to learn?" },
    { id = "g_back", when = { metBefore = true }, text = "You are still alive. Good, the jungle has not taught you its last lesson yet." },
  },
  notice = {
    { id = "n_x1", cat = "class", when = { class = "HUNTER", race = "Tauren" },
      text = "A hunter of the plains. You will find the trees crowd you at first, as they did me. Give it a moon, and you will hear through them." },
    { id = "n_x2", cat = "pet", when = { pet = { family = "Raptor" } },
      text = "A raptor at your side. They are clever, and they remember an insult, so do not strike {pet} in anger." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER", race = "Troll" },
      text = "A Darkspear hunter. Your people hunted this jungle before mine ever crossed the sea; perhaps you will teach me something." },
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Your {pet} moves well. Keep it close in the jungle, because the tigers like to pick off the one at the back." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I am Kragg, and I train the hunters of the Horde who come to Stranglethorn. Here you learn to track a tiger through the rain and to hear a troll before he hears you." },
        { id = "h_nothunter", when = { class = { "WARRIOR", "MAGE", "PRIEST", "ROGUE", "SHAMAN", "WARLOCK", "DRUID", "PALADIN" } },
          text = "You are no hunter, so I cannot train you. But sit, if you want to hear about the jungle; there is no harm in listening." },
        { id = "h_alliance", when = { faction = "Alliance" },
          text = "You are Alliance, and you are in the wrong camp. Nesingwary's humans are to the north, if you want to hunt with them." },
      },
      again = {
        { id = "h_x_again1", text = "Let us finish before dusk, hunter, because I teach while there is still light to aim by." },
        { id = "h_again", text = "The jungle is waiting, and it does not wait well. Ask." },
        { id = "h_again2", text = "There is time until dusk, hunter, and I will spend some of it on you." },
      },
      choices = {
        { text = "Hunt for food and for the fight, never for trophies.", next = "BACK", reply = "Yes! The humans at Nesingwary's camp shoot tigers to hang on their walls, but an orc hunts to eat and to test himself.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "A trophy proves the kill, and that's all that matters.", next = "BACK", reply = "Then go to Nesingwary and his humans, and hang your heads on their walls. You will learn nothing from me that way.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Train me.", next = "BUSINESS", when = { class = "HUNTER", faction = "Horde" } },
        { text = "The greatest hunting ground? What sets Stranglethorn apart?", next = "ground" },
        { text = "What do you make of Nesingwary's camp?", next = "nesingwary" },
        { text = "What's the hardest hunt here?", next = "hardest" },
        { text = "How do you hear a troll before he hears you?", next = "hear" },
        { text = "You hunt to defend the camp as well.", next = "defend" },
        { text = "What should I tame while I'm here?", next = "tame", when = { class = "HUNTER" } },
        { text = "What lies ahead for a hunter of the Horde, Kragg?", next = "hp", when = { class = "HUNTER", faction = "Horde" } },
        { text = "My people hunted these jungles long before the orcs came.", next = "hp_troll", when = { race = "Troll", class = "HUNTER" } },
        { text = "The Earth Mother gives the hunt. We take only what we need.", next = "hp_tauren", when = { race = "Tauren", class = "HUNTER" } },
        { text = "Orcs hunted with wolves in Draenor, didn't they?", next = "hp_orc", when = { race = "Orc", class = "HUNTER" } },
        { text = "Farewell.", next = "END" },
      },
    },
    hp = {
      hub = true,
      lines = {
        { id = "hp_default", text = "You stand in the jungle now, so you are halfway. You have your beast and your aspects and your stings, and you have learned to drop and lie still when the fight turns, and soon you will wear mail and hunt the beasts that hunt other hunters. After that the road leads to places the Horde does not go lightly." },
        { id = "hp_low", when = { maxLevel = 33 }, text = "You are young for this jungle, hunter, so keep your beast fed and in front of you, and keep your traps ready. Learn to play dead, if you have not, because the tigers here do not stop for a cry of pain." },
      },
      again = { { id = "hp_again", text = "There is more to learn than one evening holds, hunter. What else would you ask of me?" } },
      choices = {
        { text = "How do I hunt a tiger that hunts me?", next = "hp_tiger" },
        { text = "When should I wear mail?", next = "hp_mail", when = { minLevel = 34 } },
        { text = "What waits at the end of the road?", next = "hp_end", when = { minLevel = 50 } },
        { text = "I'd like to talk about something else, Kragg.", next = "hello" },
      },
    },
    hp_tiger = {
      lines = { { id = "hpt_default", text = "You let it think it is winning. Lay your trap where it will come, send your beast to meet it, and when it turns on you, drop and lie still until it turns back to your beast. Then you rise and finish it, and you thank its spirit, because it was a better hunter than you for most of the fight." } },
      choices = {
        { text = "I'll honour every beast I kill.", next = "BACK", reply = "Good. That is the difference between us and Nesingwary's men.", fx = { align = { honor = 1 } } },
        { text = "A dead tiger needs no thanks.", next = "BACK", reply = "The humans to the north hunt like that, and the jungle will notice.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hp_mail = {
      lines = { { id = "hpm_default", text = "At forty, as soon as you are able, and not before, because it will drag at you. The trolls here throw spears that go through leather like rain through leaves, and I have buried hunters who were too proud to slow down." } },
      choices = {
        { text = "I'll take the weight over the spear.", next = "BACK", reply = "Good. Weight can be carried, and a spear cannot be pulled out cleanly.", fx = { trait = { cautious = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hp_end = {
      big = true,
      lines = { { id = "hpe_default", text = "Armour taken from the dead in the Scholomance and Stratholme and the spire in Blackrock, the Beaststalker mail, which the best of us wear. And they say an ancient of the night elves in Felwood will grow a bow for a hunter who proves worthy, though I do not know if he grows them for the Horde." } },
      choices = {
        { text = "Then I'll make him grow one for the Horde.", next = "BACK", reply = "Lok'tar! If you do, I will hear of it even here in the jungle.", fx = { trait = { brave = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hp_troll = {
      lines = { { id = "hptr_default", text = "They did, and I do not forget it. Your people know these trees as I never will, and I would ask you to teach my young hunters what the Gurubashi have not burned into the ground yet." } },
      choices = {
        { text = "The jungle remembers my people. I'll teach them.", next = "BACK", reply = "Then the Horde is stronger for it, and so am I.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hp_tauren = {
      lines = { { id = "hpta_default", text = "That is a good way to hunt, and the humans to the north have never heard of it. Take what you need here, and no more, and the jungle will let you leave it alive." } },
      choices = {
        { text = "May the Earth Mother guard your hunt.", next = "BACK", reply = "And yours, tauren. I will remember it.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hp_orc = {
      lines = { { id = "hpo_default", text = "They did, before the demon blood. The Frostwolves still remember how, and Thrall rides one, and I am glad to see the wolf-way come back to us. A hunter with a beast is the oldest thing our people know, older than the axe." } },
      choices = {
        { text = "Then we'll keep the old way alive.", next = "BACK", reply = "Throm-ka. That is what I teach for.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ground = {
      lines = { { id = "gr_default", text = "Tigers, raptors, crocolisks, trolls: everything here hunts, and everything here is hunted. The jungle makes a hunter sharper than any plain ever could." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    nesingwary = {
      big = true,
      lines = { { id = "ne_default", text = "They hunt for trophies and for the pages of their books, and they kill far more than they eat. I hunt to eat and to defend the camp, and I take what I need, but they will strip the jungle bare for the sake of a stuffed head." } },
      choices = {
        { text = "Hunting for sport is a dishonour to the beast.", next = "BACK", reply = "Yes. The beast gives its life; it deserves better than to hang on a wall.", fx = { align = { honor = 1 } } },
        { text = "A kill is a kill. Why it's done hardly matters.", next = "BACK", reply = "It matters to the beast, and it matters to the jungle. Spend more time here, and you will see.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hardest = {
      lines = { { id = "ha_default", text = "The great tigers in the south, the ones the trolls say are spirits. I have seen one, once, and I did not draw my bow, because I knew it had already seen me." } },
      choices = {
        { text = "Were they spirits?", next = "spirit" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    spirit = {
      lines = { { id = "sp_default", text = "Ask Kin'weelay. He will tell you more than you want to know about spirits. I only know it walked away, and I was glad." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    hear = {
      lines = {
        { id = "hear_1", text = "You stop listening for the troll, because he makes no sound. You listen for the birds that go quiet around him, and for the space in the noise that moves through the trees toward you." },
      },
      choices = {
        { text = "Who taught you that?", next = "who" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    who = {
      lines = {
        { id = "who_1", text = "A Bloodscalp, without meaning to. He stalked me for half a day along the river, and I only knew because the frogs stopped. I have his tusks, and I have listened to frogs ever since." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    defend = {
      lines = {
        { id = "defend_1", text = "Every dawn I walk the treeline with two of Commander Aggro'gosh's grunts. Tigers come for the camp's scraps and trolls come for the camp, and it is better to meet both a hundred paces out." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    tame = {
      lines = {
        { id = "tame_1", text = "A Stranglethorn tigress, if you are patient, or one of the lashtail raptors, if you are not. Zudd will teach what you tame to fight properly, and I will teach you not to get in its way." },
        { id = "tame_2", when = { class = "HUNTER", minLevel = 40 }, text = "For one as seasoned as you, there is a great cat the trolls call Bangalash, white as bone, on the high ground to the south. I do not say tame it; I say you are the first I have told where it walks." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    rumors = { { id = "tp_x_rumors", text = "The dwarf Nesingwary has put a price on the great beasts by name. I would like to reach them first, and leave them alive." } },
    gromgol = { { id = "tp_x_gromgol", text = "The Warchief wanted eyes on this coast, and we are the eyes. I hunt so the eyes may eat." } },
    background = { { id = "tp_bg", text = "I hunted in Durotar, where game is scarce, and came here, where it is plentiful and angry." } },
    advice = { { id = "tp_ad", text = "Hunt at dawn, when the tigers are tired and the trolls asleep." } },
    _none = { { id = "tp_none", text = "I do not know that. Ask me about tracking." } },
  },
}

-- Krakk: sells mail and plate at Grom'gol Base Camp.
P:NPC {
  key = "krakk", id = TODO_NPC("Krakk"), name = "Krakk", title = "Superior Armorer",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "gromgol" }, temper = { "gruff", "proud" }, values = { "strength", "honor" },
  notices = { "kit", "class" },
  impression = {
    first = "Krakk sells heavy armour at Grom'gol and will not hear that the jungle is too hot for it. He taps every breastplate with a hammer before it leaves his stall and listens to the ring.",
    third = "{name} met Krakk, the superior armorer of Grom'gol Base Camp.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and your armour still rings true when I strike it. Come, {class}, stand still and let me listen again." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. Stand still while I look at your armour, and say nothing, because I have no wish to hear it." },
    { id = "g_default", text = "Stand still, {class}. Let me see what you wear, and whether it will turn a troll's axe or only slow it." },
    { id = "g_2", when = { metBefore = true }, text = "You return, and you are still in one piece. Then the armour did its work, or you ran well." },
    { id = "g_3", when = { faction = "Alliance" }, text = "I do not sell to the Alliance. Look if you must, and then walk back to wherever your kind is tolerated." },
  },
  notice = {
    { id = "n_1", cat = "kit", when = { durability = { max = 0.3 } },
      text = "That armour is finished. Another blow and you will be wearing it in pieces, so buy something whole before you leave these walls." },
    { id = "n_2", cat = "class", when = { class = { "WARRIOR", "SHAMAN" } },
      text = "Good. One who stands in the front and wears iron to do it. Too many in this camp think speed will save them." },
    { id = "n_3", cat = "class", when = { race = "Tauren" },
      text = "Your people are hard to fit, and worth the trouble. I have a hauberk let out at the shoulders that no orc could fill." },
  },
  start = "hello",
  nodes = {
    w8_bst = {
      lines = { { id = "w8_bst_a", text = "None, and Durik would break my arm if I tried. A hunter asked me once for a breastplate for his wolf, and I made him one, and the wolf lay down in the mud and would not get up until it was off." } },
      choices = {
        { text = "So you wasted good steel.", next = "w8_bst2" },
        { text = "A wolf knows what it wants.", next = "w8_bst2" },
        { text = "My beast fights better without anything on it.", next = "w8_bst2_g", when = { class = "HUNTER" } },
        { text = "I have another question for you, Krakk.", next = "BACK" },
      },
    },
    w8_bst2 = {
      lines = {
        { id = "w8_bst2_a", text = "Not wasted; I cut it down for the commander's raptor saddle, and the raptor bit me for it, and so I am done with beasts. Steel is for orcs, and fur and teeth are for everything else." },
      },
      choices = {
        { text = "Steel for orcs. I'll remember.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w8_bst2_g = {
      lines = {
        { id = "w8_bst2_hu", when = { class = "HUNTER" }, text = "As it should, and you are wiser than the hunter who asked me. Keep your beast fed and your own armour good, {class}, because when the beast falls it is you who must stand." },
      },
      choices = {
        { text = "Steel for orcs. I'll remember.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    d6_ring = {
      lines = { { id = "d6_ring_a", text = "It does speak, if you know how to hear it. Good plate rings long and clean under the hammer, and plate with a crack inside it rings dead and short, like a warrior who has been hit too many times and will not say so." } },
      choices = {
        { text = "What do you do with the dead ones?", next = "d6_ring2" },
        { text = "So that is why you tap them twice.", next = "BACK", reply = "Twice, yes, because one strike can lie and two rarely do. The dead ones go back to Orgrimmar to be melted down." },
        { text = "I have another question for you, Krakk.", next = "BACK" },
      },
    },
    d6_ring2 = {
      lines = { { id = "d6_ring2_a", text = "They go back to Orgrimmar on the zeppelin to be melted down, and I pay the goblin to carry them both ways. The zeppelin's rattling cracks one piece in ten on the way here, and I have told Squibby so, and he has told me to buy a softer crate." } },
      choices = {
        { text = "Every crack you catch is a grunt who lives.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d6_bare = {
      lines = { { id = "d6_bare_a", text = "They wear bone, paint and their own speed, and they are hard to hit because of it. But I have seen what an axe does to a troll who trusted his speed, and I have never yet seen a troll outrun one that was already falling." } },
      choices = {
        { text = "Would you put mail on a troll?", next = "d6_bare2" },
        { text = "The Darkspear move better without your iron.", next = "d6_bare2_g", when = { race = "Troll" } },
        { text = "Enough of trolls. Something else.", next = "BACK" },
      },
    },
    d6_bare2 = {
      lines = {
        { id = "d6_bare2_a", text = "I tried, once, with Kin'weelay, and he laughed until he had to sit down. The Darkspear take a leather jerkin from Brawn and a helm from me, and nothing more, and I have stopped arguing with them about it." },
      },
      choices = {
        { text = "A helm, then. I'll think on it.", next = "BACK" },
        { text = "Let's speak of something else, armorer.", next = "BACK" },
      },
    },
    d6_bare2_g = {
      lines = {
        { id = "d6_bare2_troll", when = { race = "Troll" }, text = "Kin'weelay told me the same, and then he laughed until he had to sit down. Take a helm at least, troll, because the Skullsplitter aim for the head, and speed does not help a skull that is already split." },
      },
      choices = {
        { text = "A helm, then. I'll think on it.", next = "BACK" },
        { text = "Let's speak of something else, armorer.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "hello_1", text = "I am Krakk, and I sell mail and plate to those with the strength to carry it. Hragran will tell you that iron cooks a warrior in this heat, and he tells you that because he sells leather." },
        { id = "hello_2", when = { class = { "MAGE", "PRIEST", "WARLOCK", "ROGUE", "DRUID" } }, text = "I am Krakk, and I sell mail and plate. You could not lift most of what hangs here, and I do not say it to shame you; every clan needs those who strike from behind the shield wall." },
      },
      again = {
        { id = "hello_again1", text = "I have rust to scour. Talk while I scour it." },
        { id = "hello_again2", text = "Work and listening go together fine, so talk while I hammer." },
        { id = "hello_again3", text = "Stand where I can see your armour while you talk, and I'll tell you what's wrong with it." },
      },
      choices = {
        { text = "An armourer should tell a warrior plainly when the plate is weak.", next = "BACK", reply = "With this hammer, and the ring tells the truth even when I do not want to hear it. A warrior should know before the troll does.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell the flawed plate anyway; a grunt only dies once.", next = "BACK", reply = "A grunt dies once, and then his brothers come to my stall. I would not live long, selling that.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your armour.", next = "BUSINESS" },
        { text = "Where is your armour forged?", next = "forged" },
        { text = "Doesn't the heat make plate a burden?", next = "heat" },
        { text = "Armour is for those who fear wounds.", next = "fear" },
        { text = "How do you keep iron from rusting here?", next = "rust", when = { profession = "Blacksmithing" } },
        { text = "What would you put on a warrior bound for the troll ruins?", next = "ruins", when = { class = "WARRIOR" } },
        { text = "Who in this camp wears your work?", next = "wears" },
        { text = "You listen to every breastplate as if it spoke.", next = "d6_ring" },
        { text = "The Bloodscalp wear hardly any armour at all.", next = "d6_bare" },
        { text = "What armour would you put on a beast?", next = "w8_bst" },
        { text = "Farewell.", next = "END" },
      },
    },
    forged = {
      lines = {
        { id = "forged_1", text = "In Orgrimmar, in the Valley of Honor, by smiths who learned on the anvils of the old clans. It comes south by zeppelin, and I pay the goblin for every pound, and I check every rivet when it lands." },
      },
      choices = {
        { text = "And Vharr, at the forge here?", next = "vharr" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    vharr = {
      lines = {
        { id = "vharr_1", text = "Vharr makes blades, and good ones. I have told him that a blade without a breastplate behind it is half a warrior, and he has told me the same thing the other way round, and we drink together regardless." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    heat = {
      lines = {
        { id = "heat_1", text = "It is a burden. So is an axe, and so is honour. The trolls here throw spears from the trees before you ever see them, and a warrior who sweats in mail lives to complain about it." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    fear = {
      big = true,
      lines = {
        { id = "fear_1", text = "I have heard that said, mostly by the young. I wore no armour once, when the demon blood told us we could not be hurt, and I buried better warriors than myself because of it." },
      },
      choices = {
        { text = "There's wisdom in that. Strength should be protected.", next = "BACK", reply = "Yes. A warrior who lives fights a hundred battles for the Horde, not one.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "A true warrior trusts their fury, not their breastplate.", next = "BACK", reply = "That is the blood-haze speaking. I have heard it before, and from the dead.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    rust = {
      lines = {
        { id = "rust_1", text = "Oil at dawn and at dusk, and sand between. I hang nothing against the wall, where the damp gathers, and I keep a brazier under the racks through the rains, which Hragran says is cheating." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ruins = {
      lines = {
        { id = "ruins_1", text = "Mail on the body, plate on the shoulders and the head, and nothing that rattles. The Bloodscalp aim for the throat and the Skullsplitter for the skull, as you would guess, so spend your coin from the neck up." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    wears = {
      lines = {
        { id = "wears_1", text = "Commander Aggro'gosh, whose pauldrons I refitted twice after he broke them on trolls, and every grunt on the wall. The Far Seer wears mail I sold him and says the spirits do not mind the weight." },
        { id = "wears_2", when = { class = "SHAMAN" }, text = "The Commander, the grunts, and Far Seer Mok'thardin, who wears my mail under his furs. Ask him whether the elements object to iron; he told me they object more to a dead shaman." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    kurzen = { { id = "tp_y_kurzen", text = "The human deserters in the hills wear good Stormwind steel. When the grunts bring some back, I reforge it into something with honour." } },
    background = { { id = "tp_background", text = "I was a grunt before I was a merchant. A spear through the knee ended one trade and began the other." } },
    gromgol = { { id = "tp_gromgol", text = "A wall of logs and a hundred warriors. I have armoured most of them, and I know which ones listened." } },
    rumors = { { id = "tp_rumors", text = "The zeppelin brought word that the humans are strengthening their camp to the north. Let them. Better armour will be needed, and I sell it." } },
    advice = { { id = "tp_advice", text = "Buy the helm first. A warrior can fight with a wounded arm, but not with a split head." } },
    _none = { { id = "tp_none", text = "I do not know this. I know iron." } },
  },
}

-- Brawn: teaches leatherworking at Grom'gol Base Camp and has not forgiven the humans for the internment camps.
P:NPC {
  key = "brawn", id = TODO_NPC("Brawn"), name = "Brawn", title = "Leatherworking Trainer",
  bible = "bibles/more_folk.md", role = "trainer", tier = "service",
  communities = { "gromgol" }, temper = { "bitter", "exacting" }, values = { "vengeance", "craft" },
  notices = { "craft", "race" },
  impression = {
    first = "Brawn teaches leatherworking at Grom'gol and holds every seam to a standard few can meet. He speaks of the humans' camps as if he left them yesterday, and of the day the Horde will take the rest of this coast.",
    third = "{name} met Brawn, the leatherworking trainer of Grom'gol Base Camp.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You are back, and your stitching is cleaner than before, which tells me you worked while you were gone. I will teach a student like that." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You are back. Show me your hands, and then show yourself the door when we are done." },
    { id = "g_default", text = "You come to learn, or to waste hide? Show me your hands, and I will know which." },
    { id = "g_2", when = { metBefore = true }, text = "You are back. Let me see your stitching before you say anything." },
    { id = "g_3", when = { faction = "Alliance" }, text = "Human lands end at our wall. I teach nothing to your side, and you would be wise to leave before I remember more." },
  },
  notice = {
    { id = "n_1", cat = "craft", when = { profession = "Leatherworking" },
      text = "You have the calluses of the trade. Good. Then we can skip the part where I tell you which end of the awl is sharp." },
    { id = "n_2", cat = "craft", when = { profession = "Skinning" },
      text = "A skinner. Cut cleaner than the last one who came through here, and I will have work for every hide you bring." },
    { id = "n_3", cat = "race", when = { race = "Scourge" },
      text = "One of the Forsaken. You were human once, and the humans cast you out. Then you understand something about them that I did not need to be taught twice." },
  },
  start = "hello",
  nodes = {
    w8_own = {
      lines = { { id = "w8_own_a", text = "Nothing, because I wear the jerkin I made in the first month after the camps were broken. It is ugly and it has been mended a hundred times, and it is the best thing I ever made, because I made it free." } },
      choices = {
        { text = "May I see it?", next = "w8_own2" },
        { text = "A new one would serve you better.", next = "BACK", reply = "A new one would fit better, but it would teach nothing. Every bad seam on this one is a lesson, and I teach from it still." },
        { text = "I made my first armor after the camps too.", next = "w8_own2_g", when = { race = "Orc" } },
        { text = "Let me take this another way, Brawn.", next = "BACK" },
      },
    },
    w8_own2 = {
      lines = {
        { id = "w8_own2_a", text = "Look, then, and say nothing about the stitching on the left shoulder, because I know. Every bad seam on it is a lesson, and I teach from it still, so every student here has learned from my worst work before my best." },
      },
      choices = {
        { text = "I'll remember that lesson.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w8_own2_g = {
      lines = {
        { id = "w8_own2_orc", when = { race = "Orc" }, text = "Then you know why I keep it. Wear yours until it falls apart, and when it does, keep a piece of it, so your hands remember what they made when they were no longer in chains." },
      },
      choices = {
        { text = "I'll remember that lesson.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    d6_wet = {
      lines = { { id = "d6_wet_a", text = "It rots in a week if you let it, and the mould gets into the grain and never comes out. I cure everything with Nerrist's salt and hang it over a smoking fire of green wood, and the hides come out smelling like a burned village, but they last." } },
      choices = {
        { text = "My hides crack when they dry. What am I doing wrong?", next = "d6_wet2_g", when = { profession = "Leatherworking" } },
        { text = "Did you learn that smoking trick here?", next = "d6_wet2" },
        { text = "I have another question for you, Brawn.", next = "BACK" },
      },
    },
    d6_wet2 = {
      lines = {
        { id = "d6_wet2_a", text = "From the Darkspear, and I do not say that often. They rub the inside with the oil of a palm nut before the smoke, so the leather stays soft, and I have not found a better way, though I have looked." },
      },
      choices = {
        { text = "Palm oil and smoke. I'll remember it.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    d6_wet2_g = {
      lines = {
        { id = "d6_wet2_lw", when = { profession = "Leatherworking" }, text = "You are drying them in the sun, like a peon, and the sun here cooks the skin before the inside has dried. Hang them in the shade over smoke, and rub the inside with palm oil the way the Darkspear do, and they will stop cracking." },
      },
      choices = {
        { text = "Palm oil and smoke. I'll remember it.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    d6_skins = {
      lines = { { id = "d6_skins_a", text = "They peel the heads for trophies and sell the rest to the goblins at Booty Bay, and the goblins sell it back to us at three times the price. I have bought tiger hide that a human shot, and I have hated every stitch I put through it." } },
      choices = {
        { text = "Good hide is good hide, whoever shot it.", next = "BACK", reply = "To a goblin, maybe. To me, every stitch through it is a stitch in a human's trophy, and my hands know the difference." },
        { text = "Couldn't you hunt the tigers yourself?", next = "d6_skins2" },
        { text = "Let me ask you about something else, Brawn.", next = "BACK" },
      },
    },
    d6_skins2 = {
      lines = { { id = "d6_skins2_a", text = "Hunters hunt; trainers teach. The Horde needs leatherworkers more than one more hunter, and a trainer who leaves his bench is not teaching. Kragg's students bring me what they can. When they bring too little, I buy from the goblins and say nothing kind about it." } },
      choices = {
        { text = "Then I'll bring you hides when I'm out there.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "hello_1", text = "I am Brawn, and I teach the working of leather. We have only a small foothold on this coast, but a warrior fights in what I teach others to make, and one day that will carry us further than this wall." },
        { id = "hello_2", when = { profession = "Leatherworking" }, text = "I am Brawn. You know the trade already, so I will not flatter you; whatever you were taught elsewhere, the jungle will show you what was left out." },
      },
      again = {
        { id = "hello_again1", text = "The hides are drying, and I have time while they do." },
        { id = "hello_again2", text = "These hands are busy, but my ears are not, so carry on." },
        { id = "hello_again3", text = "Mind the hides while we talk, and I'll answer what I can." },
      },
      choices = {
        { text = "Make every seam well, even on gear for the lowliest grunt.", next = "BACK", reply = "Yes. A grunt's jerkin should be as good as a chieftain's, because the grunt is the one who stands in front.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "A rough seam's good enough for gear that gets cut apart anyway.", next = "BACK", reply = "A human peasant works that way, and the jerkin will fail you like one. Do it again, properly.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Teach me leatherworking.", next = "BUSINESS" },
        { text = "What hides are worth working here?", next = "hides" },
        { text = "Hragran says you threw a jerkin into the sea.", next = "jerkin" },
        { text = "The camps are behind you. Let the hatred go.", next = "camps" },
        { text = "What should I make from tiger and raptor?", next = "make", when = { profession = "Leatherworking" } },
        { text = "Were you in the camps, Brawn?", next = "orc", when = { race = "Orc" } },
        { text = "Do the trolls of the camp work leather your way?", next = "trolls" },
        { text = "Leather must rot fast in this wet jungle.", next = "d6_wet" },
        { text = "What do Nesingwary's hunters do with their skins?", next = "d6_skins" },
        { text = "What do you make for yourself, Brawn?", next = "w8_own" },
        { text = "Farewell.", next = "END" },
      },
    },
    hides = {
      lines = {
        { id = "hides_1", text = "Raptor for scale and toughness, tiger and panther for work that must be quiet, and crocolisk when you want something no blade will open. The gorillas have a thick hide too, though it is poor work for the trouble." },
      },
      choices = {
        { text = "Who brings them in?", next = "brings" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    brings = {
      lines = {
        { id = "brings_1", text = "Kragg and the hunters he trains, and the grunts, who ruin half of what they kill by using an axe where a knife was wanted. I have told the Commander that a warrior who spoils a hide should wear it as it is." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    jerkin = {
      lines = {
        { id = "jerkin_1", text = "I did. The seam ran off true by the width of a thorn. A thorn's width is where the rain enters, and where the spear point catches, and I will not put my mark on a thing that fails an orc in battle." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    camps = {
      big = true,
      lines = {
        { id = "camps_1", text = "Behind me? I wore their chains for years, and I watched strong orcs sit in the mud and forget their own names. The humans called that mercy. I do not let go of what was done; I work, and I wait." },
      },
      choices = {
        { text = "Remember it, but don't let it rule you. Thrall asks better.", next = "BACK", reply = "The Warchief does ask it. For him, I try. Do not ask me to succeed.", fx = { align = { light = 1 } } },
        { text = "You're right to hate them. They'd do it again.", next = "BACK", reply = "They would. So we will be strong enough that they cannot.", fx = { align = { light = -1 }, affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    make = {
      lines = {
        { id = "make_1", text = "From raptor, bracers and a belt, which take the hard wear. From tiger, a hood and leggings for a scout. Leave crocolisk until your hands are stronger, because it will break three needles before it takes one stitch." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    orc = {
      lines = {
        { id = "orc_1", text = "In Durnholde's shadow, like many. I was young, and I made shoes for the guards out of scraps, because it was the only work that kept my hands from shaking. That is where I learned the awl, and I have never thanked them for it." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    trolls = {
      lines = {
        { id = "trolls_1", text = "The Darkspear have their own way, with bone needles and gut thread, and it is lighter than mine and nearly as strong. I have learned two stitches from them, and they have learned to stop putting feathers on everything." },
        { id = "trolls_2", when = { race = "Troll" }, text = "Your people sew with bone and gut, and it holds, I grant it. Show me the knot your mothers use at the shoulder, and I will show you how an orc double-seams a belt." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    kurzen = { { id = "tp_y_kurzen", text = "Humans who turned on their own king. I would respect that, if they had done it for any reason but greed." } },
    background = { { id = "tp_background", text = "A leatherworker of the Horde. I learned the trade in chains and perfected it free, and that is all I will say." } },
    gromgol = { { id = "tp_gromgol", text = "A foothold. The humans have a kingdom to the north, and we have a wall of logs, and I know which of us is hungrier." } },
    rumors = { { id = "tp_rumors", text = "The human rebels to the north fight their own kin as well as us. A people who chain others will chain each other in the end." } },
    advice = { { id = "tp_advice", text = "Wax your thread, double your seams, and never work a hide the same day it was taken." } },
    _none = { { id = "tp_none", text = "I do not know, and I do not care to guess. Ask me about leather." } },
  },
}

-- Jaxin Chong: teaches alchemy at Boucher's Cauldron on the top level of Booty Bay; buys his herbs from Glyx Brewright.
P:NPC {
  key = "jaxin_chong", id = TODO_NPC("Jaxin Chong"), name = "Jaxin Chong", title = "Alchemy Trainer", gender = "male",
  bible = "bibles/more_folk.md", role = "trainer", tier = "service",
  communities = { "booty_bay" }, temper = { "harried", "sharp" }, values = { "profit", "craft" },
  notices = { "craft", "purse" },
  impression = {
    first = "Jaxin Chong teaches alchemy at Boucher's Cauldron in Booty Bay and complains about the price of herbs in the same breath as he quotes his own fees. Something on his bench is always about to boil over.",
    third = "{name} met Jaxin Chong, the alchemy trainer of Booty Bay.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "My favourite student, eyebrows and all! Come round the bench, pal; the green one's calmed down, and I think it likes you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Lessons by the hour, breakages by the item, and with you I'm keepin' a very close count." },
    { id = "g_default", text = "Don't touch that, or that either! Sorry, pal, it's a reflex. Jaxin Chong, alchemy, lessons by the hour and breakages by the item." },
    { id = "g_2", when = { metBefore = true }, text = "Back at the cauldron! Good, good, you've still got both eyebrows, so something I said stuck." },
    { id = "g_3", when = { profession = "Alchemy" }, text = "A practitioner, finally! Come round this side of the bench, friend, and mind the green one, it's in a mood." },
  },
  notice = {
    { id = "n_1", cat = "craft", when = { profession = "Herbalism" },
      text = "You pick your own herbs? Pal, do you know what Glyx charges me for a pouch of crumpled kingsblood? Sit down, let's talk about cutting out a middleman." },
    { id = "n_2", cat = "craft", when = { profession = "Alchemy" },
      text = "You've got the stained fingers, so I'll skip the safety lecture, which is a shame, because it's my best material." },
    { id = "n_3", cat = "purse", when = { money = { min = 500000 } },
      text = "Now that's a customer who can afford the advanced course. I say that with respect, friend, and with a price list." },
  },
  start = "hello",
  nodes = {
    w8_cau = {
      lines = { { id = "w8_cau_a", text = "Downstairs it's all rope sellers and the odd tailor, pal, and they hate me, because every time something goes pop up here the dust comes down on their stock. I've got an arrangement where I pay for the dust, which I call rent and they call blackmail." } },
      choices = {
        { text = "Has anything ever come through the floor?", next = "w8_cau2" },
        { text = "Maybe you should move somewhere with fewer neighbours.", next = "BACK", reply = "And leave the best view of the bay? I'll keep my neighbours, friend, and a bucket under the bench for whatever comes through the floor." },
        { text = "I'm an alchemist too. What's your worst explosion?", next = "w8_cau2_g", when = { profession = "Alchemy" } },
        { text = "Let's speak of something else, Jaxin.", next = "BACK" },
      },
    },
    w8_cau2 = {
      lines = {
        { id = "w8_cau2_a", text = "Once, a flask of something green, straight through the planks and into a crate of linen, and the linen's still glowing a little. The tailor sold it as 'enchanted' to a mage from Stormwind, so if you ask me, I did him a favour." },
      },
      choices = {
        { text = "Everyone profits in Booty Bay, even from disasters.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w8_cau2_g = {
      lines = {
        { id = "w8_cau2_alc", when = { profession = "Alchemy" }, text = "A colleague, so you'll understand this: I mixed a fire oil one degree too warm and it went through the floor, through a crate of linen, and out the other side into the bay. The tailor sold the singed linen as 'enchanted' and made more off it than I did." },
      },
      choices = {
        { text = "Everyone profits in Booty Bay, even from disasters.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    d6_herbs = {
      lines = { { id = "d6_herbs_a", text = "Kingsblood, liferoot, Khadgar's whisker if you're lucky, and purple lotus if you're very lucky and a little stupid. The lotus grows round the old troll stones inland, pal, and the trolls who live in those stones don't like visitors with sacks." } },
      choices = {
        { text = "My potions keep clouding. Any advice?", next = "d6_herbs2_g", when = { profession = "Alchemy" } },
        { text = "Purple lotus sounds worth a few trolls.", next = "d6_herbs2" },
        { text = "Let's speak of something else, Jaxin.", next = "BACK" },
      },
    },
    d6_herbs2 = {
      lines = {
        { id = "d6_herbs2_a", text = "Worth it to you, maybe, since you're the one gettin' speared, and worth it to me, since I'm the one buyin'. Bring it fresh, though, because lotus starts to brown in a day in this heat, and brown lotus makes a potion that tastes like a boot." },
      },
      choices = {
        { text = "Fresh lotus, boiled water. Got it.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d6_herbs2_g = {
      lines = {
        { id = "d6_herbs2_alc", when = { profession = "Alchemy" }, text = "You're usin' the harbor water, ain't ya? Everybody does once, and it's full of salt and worse, and the salt clouds the flask every time. Boil rainwater and let it cool, and that'll cost ya nothin', which is the last free thing you'll get from me." },
      },
      choices = {
        { text = "Fresh lotus, boiled water. Got it.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d6_both = {
      lines = { { id = "d6_both_a", text = "Same recipes, same fees, different hours, pal. The Horde gets mornings and the Alliance gets afternoons, on account of the time an orc and a dwarf both reached for the last vial of the same reagent on my stairs." } },
      choices = {
        { text = "What happened on the stairs?", next = "d6_both2" },
        { text = "I'd guess the dwarf lost.", next = "d6_both2" },
        { text = "Let me ask you about something else, Jaxin.", next = "BACK" },
      },
    },
    d6_both2 = {
      lines = { { id = "d6_both2_a", text = "Nobody lost but me, friend, because they knocked the vial off the landing and it took the railing with it. The Bruisers came up, the Baron's men billed me for the railing, and now I keep a sand timer on the bench and a schedule on the door." } },
      choices = {
        { text = "Booty Bay bills everyone for everything.", next = "BACK", fx = { learn = { "steamwheedle" } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "hello_1", text = "Jaxin Chong, alchemy trainer, Boucher's Cauldron, top level, mind the stairs. I teach the mixing, the measuring and the not dying, and I charge for all three because all three cost me something to learn." },
        { id = "hello_2", when = { faction = "Horde" }, text = "Jaxin Chong, alchemy trainer. Horde coin, Alliance coin, it all dissolves the same in aqua regia, pal, so step up and let's see what you already know." },
      },
      again = {
        { id = "hello_again1", text = "Talk fast, pal, because the flask's nearly at temperature." },
        { id = "hello_again2", text = "Keep talking; I can stir and listen at once." },
        { id = "hello_again3", text = "Yeah? Ask, but stand back a step." },
      },
      choices = {
        { text = "Label every flask truthfully, even the failed batches.", next = "BACK", reply = "Every flask, pal, because the failed ones are the ones that explode. Honest labels keep my customers alive and payin'.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell the failed batches as tonics; nobody reads the label.", next = "BACK", reply = "Somebody always drinks it, pal, and then somebody comes lookin' for me. The herbs cost enough without the funeral fees.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Teach me alchemy.", next = "BUSINESS" },
        { text = "What's this understanding with Glyx Brewright?", next = "glyx" },
        { text = "Is alchemy really that dangerous?", next = "danger" },
        { text = "You overcharge for knowledge anyone could find.", next = "charge" },
        { text = "What sells best off your bench?", next = "sells", when = { profession = "Alchemy" } },
        { text = "I could supply you herbs directly.", next = "supply", when = { profession = "Herbalism" } },
        { text = "What grows out there that's worth the risk?", next = "d6_herbs" },
        { text = "Do you teach Horde and Alliance the same recipes?", next = "d6_both" },
        { text = "Who else shares Boucher's Cauldron with you?", next = "w8_cau" },
        { text = "I'll leave you to it.", next = "END" },
      },
    },
    glyx = {
      lines = {
        { id = "glyx_1", text = "He keeps me supplied and I keep him rich, that's the whole understanding. He's got the only herb stall on the boardwalk, so he names a price and I pay it, and then I go home and scream into a pillow like a professional." },
      },
      choices = {
        { text = "Why not buy elsewhere?", next = "elsewhere" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    elsewhere = {
      lines = {
        { id = "elsewhere_1", text = "From who, pal? The jungle's full of herbs and it's also full of trolls, tigers and Venture Company thugs, and Glyx has people who go out there so I don't have to. I'm paying for the herbs and for the funerals, when you think about it." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    danger = {
      lines = {
        { id = "danger_1", text = "Friend, I've had three benches, and I didn't sell the first two. You measure wrong by a pinch and the best case is a bad smell, and the worst case is the Baron sends me a bill for somebody's roof." },
      },
      choices = {
        { text = "Has that happened?", next = "roof" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    roof = {
      lines = {
        { id = "roof_1", text = "Once, pal, one time! It was a small roof, it was mostly thatch, and I maintain the fire was already going when my flask landed on it. I paid, though. In Booty Bay you pay the Baron or you swim." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    charge = {
      big = true,
      lines = {
        { id = "charge_1", text = "Sure, anyone could find it, the way I found it, which is by blowing up two benches and losing the feeling in this thumb. What I sell is the part where you skip that, pal, and I think it's cheap at the price." },
      },
      choices = {
        { text = "Fair. Hard-won knowledge is worth paying for.", next = "BACK", reply = "See, that's a student who's gonna keep all ten fingers.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Knowledge should be shared freely, not sold.", next = "BACK", reply = "And rent should be free and herbs should fall from the sky, friend. Meantime, I've got a price list.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    sells = {
      lines = {
        { id = "sells_1", text = "Healing draughts to the sailors, swiftness potions to folks leaving town in a hurry, and anything that cures a hangover, which in this port outsells the other two together. I teach all three, and I'd learn the third one first." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    supply = {
      lines = {
        { id = "supply_1", text = "Now you're talking my language! I can't put it in writing, on account of Glyx reads, but you bring me kingsblood and liferoot at a fair rate and I'll remember your face very fondly. Quietly, pal, quietly." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    venture_company = { { id = "tp_y_venture_company", text = "They strip the jungle for whatever sells and leave the herbs trampled. Bad neighbours, pal, and worse for my supply costs." } },
    bloodsail = { { id = "tp_y_bloodsail", text = "Pirates buy swiftness potions by the case, friend, and I've never once asked which direction they're plannin' to run." } },
    background = { { id = "tp_background", text = "Steamwheedle trained, self-employed, fully insured since the roof thing. I've been on this boardwalk nine years and I've only been asked to move twice." } },
    steamwheedle = { { id = "tp_steamwheedle", text = "The Cartel keeps the port open and takes its cut, and in return nobody shoots anybody on the boardwalk. For a goblin town, that's practically a monastery." } },
    rumors = { { id = "tp_rumors", text = "Somebody's been buying up every vial in town, crates of 'em, for delivery up the coast to Duskwood. I didn't ask, pal, and neither should you." } },
    advice = { { id = "tp_advice", text = "Label everything, and never taste to check. That's two rules, and I learned each one separately." } },
    _none = { { id = "tp_none", text = "Not my field, friend. If it doesn't bubble, I can't help ya." } },
  },
}

-- McGavan: a smith of the Mithril Order in Booty Bay, who judges armorsmiths and sends the worthy to Galvan the Ancient.
P:NPC {
  key = "mcgavan", id = TODO_NPC("McGavan"), name = "McGavan", title = "The Mithril Order", gender = "male",
  bible = "bibles/more_folk.md", role = "questgiver", tier = "quest",
  communities = { "booty_bay" }, temper = { "stern", "measured" }, values = { "craft", "honor" },
  notices = { "craft", "race" },
  impression = {
    first = "McGavan stands for the Mithril Order in Booty Bay and looks at a smith's hands before hearing a word. Those he approves of go into the jungle to find Galvan the Ancient; the rest are told to come back with more callus.",
    third = "{name} met McGavan of the Mithril Order in Booty Bay.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You're back, and the hammer arm looks stronger. Good. The Order speaks well of you, and I'm glad to say so." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You're back. Show me your hands, and then tell me why I should waste my time on you again." },
    { id = "g_default", text = "Good day. If you've come about the Order, show me your hands; if you haven't, the taverns are that way." },
    { id = "g_2", when = { metBefore = true }, text = "You're back. Has the hammer arm improved, or only the stories?" },
    { id = "g_3", when = { questActive = TODO_QUEST("The Mithril Order") }, text = "You have my word for Galvan. Go north, past the arena and the lake, and look for forge smoke south of the troll city's gates." },
  },
  notice = {
    { id = "n_1", cat = "craft", when = { profession = "Blacksmithing" },
      text = "A smith, and one who works at it, by those forearms. The Order may have use for you, depending on what you've made and how honestly you'll speak of its faults." },
    { id = "n_2", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf at a goblin port. Galvan will be glad of it; he says the Order's best have always come down from Khaz Modan with an anvil on their backs." },
    { id = "n_3", cat = "craft", when = { profession = "Mining" },
      text = "You dig your own ore. That's the half of smithing most forget, and the first thing Galvan asks about." },
  },
  start = "hello",
  nodes = {
    w8_turn = {
      lines = { { id = "w8_turn_a", text = "Many, and I'll do it again. A gnome came last season with a breastplate so pretty it belonged on a wall, and when I struck it with my hammer it cracked across the middle, so I sent him home to learn the difference." } },
      choices = {
        { text = "That's harsh for one mistake.", next = "w8_turn2", reply = "Harsh, maybe, but a gnome learns more from a cracked breastplate than from a kind word, and this one did learn.", fx = { align = { order = -1 } } },
        { text = "Good. Armor that cracks gets people killed.", next = "w8_turn2", reply = "That's the whole of it, and to his credit, the gnome took the lesson to heart.", fx = { align = { order = 1 } } },
        { text = "Did he come back?", next = "w8_turn2" },
        { text = "Let me ask you about something else, McGavan.", next = "BACK" },
      },
    },
    w8_turn2 = {
      lines = { { id = "w8_turn2_a", text = "He wrote to me from Ironforge three months later, and enclosed a drawing of a plain, ugly breastplate that he swore would take a hammer blow. If it's half what he says, I'll send him to Galvan myself, and he'll have earned the walk." } },
      choices = {
        { text = "So the Order gives second chances.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    d6_mith = {
      lines = { { id = "d6_mith_a", text = "It is light enough to fight in and hard enough to trust, and no other metal gives you both. Iron is heavy and honest, truesilver beautiful and difficult. Mithril forgives a good smith and punishes a lazy one, which is exactly what an Order wants." } },
      choices = {
        { text = "I wear plate every day. What makes mithril better?", next = "d6_mith2_g", when = { class = "WARRIOR" } },
        { text = "Where does Booty Bay get its mithril?", next = "d6_mith2" },
        { text = "I'd like to talk about something else, McGavan.", next = "BACK" },
      },
    },
    d6_mith2 = {
      lines = {
        { id = "d6_mith2_a", text = "From miners who come down from the Badlands and the Hinterlands with packs on their backs, and from goblins who buy from those miners and sell to me. The goblins add a third to the price for carrying it, and I pay it, because a smith without ore is only a man with a hammer." },
      },
      choices = {
        { text = "Light and hard both. I see the appeal.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    d6_mith2_g = {
      lines = {
        { id = "d6_mith2_war", when = { class = "WARRIOR" }, text = "You'll feel it at the end of a long fight, when your arms would drop iron but can still lift mithril. It turns a blade nearly as well as steel twice its weight, and a warrior who isn't tired is a warrior who sees the next blow coming." },
      },
      choices = {
        { text = "Light and hard both. I see the appeal.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    d6_horde = {
      lines = { { id = "d6_horde_a", text = "The Order takes smiths, and steel has no banner. Galvan has taught an orc and a dwarf at the same anvil, and he shouted at both of them equally, which he would tell you is the only fairness that matters." } },
      choices = {
        { text = "That can't sit well with everyone in the Order.", next = "d6_horde2" },
        { text = "Booty Bay is a fair place to keep such a rule.", next = "d6_horde2" },
        { text = "I had something else on my mind, McGavan.", next = "BACK" },
      },
    },
    d6_horde2 = {
      lines = { { id = "d6_horde2_a", text = "It doesn't, and some have left over it. But a breastplate saves whoever is wearing it, and I'd rather send home a smith who makes good armour for the wrong side than one who makes bad armour for the right one." } },
      choices = {
        { text = "That's an honest view of the trade.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "hello_1", text = "I am McGavan, of the Mithril Order. We are armorsmiths, a small company and a strict one, and my part is to stand in this port and decide who is worth sending on to our master in the jungle." },
        { id = "hello_2", when = { questDone = TODO_QUEST("The Mithril Order") }, text = "McGavan, of the Mithril Order, and you've been to Galvan and back. He sent word of you by a trader, and it was three sentences long, which from him is a speech." },
        { id = "hello_3", when = { profession = "Blacksmithing" }, text = "I am McGavan, of the Mithril Order, and you are a smith, so we may talk plainly. The Order takes armorsmiths of proven skill and makes them better, and it takes no one who thinks they've nothing left to learn." },
      },
      again = {
        { id = "hello_again1", text = "The Order keeps a careful ledger of what is owed it. Is there anything further you wish to ask?" },
        { id = "hello_again2", text = "Between ships, I've time enough for you." },
        { id = "hello_again3", text = "If it's about steel, take all day; if not, keep it brief." },
      },
      choices = {
        { text = "What is the Mithril Order?", next = "order" },
        { text = "Who is Galvan the Ancient?", next = "galvan" },
        { text = "Any smith can make armour. Why an Order?", next = "why" },
        { text = "I work a forge. Would the Order have me?", next = "have", when = { profession = "Blacksmithing" } },
        { text = "I've met Galvan. He's as loud as you said.", next = "met", when = { questDone = TODO_QUEST("The Mithril Order") } },
        { text = "You wait in Booty Bay for smiths to come to you?", next = "port" },
        { text = "Why mithril, of all the metals?", next = "d6_mith" },
        { text = "Does the Order take smiths of the Horde?", next = "d6_horde" },
        { text = "Have you ever turned a smith away?", next = "w8_turn" },
        { text = "Good day, McGavan.", next = "END" },
      },
    },
    order = {
      lines = {
        { id = "order_1", text = "A brotherhood of armorsmiths who hold that mithril is the noblest metal a hammer can meet, and that it deserves better than most smiths give it. We keep the old methods, and we pass them to those who earn them, and to nobody for coin." },
      },
      choices = {
        { text = "How does a smith earn them?", next = "earn" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    earn = {
      lines = {
        { id = "earn_1", text = "By work, and by honesty about it. A master of the trade who has chosen armour over blades comes to me, and if I judge the choice was made for love of the craft, I send {g:him|her} on. The rest is between the smith and Galvan." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    galvan = {
      lines = {
        { id = "galvan_1", text = "Our master, and the finest armorsmith I've known. He spent a decade in the Alterac peaks learning what truesilver will and won't do, and he has a camp now in the north of this jungle, near the old troll city, because he says the quiet suits the work." },
        { id = "galvan_2", when = { race = "Dwarf" }, text = "Our master, and a kinsman of yours, though he's been south so long he's half jungle. A decade in the Alterac peaks over truesilver, and a forge now near the old troll city; he'll call you cousin and then find fault with your tongs." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    why = {
      big = true,
      lines = {
        { id = "why_1", text = "Any smith can make a thing shaped like armour. The Order exists because there's a difference between that and a breastplate someone will stake a life on, and because that difference dies with a master unless he's made to hand it down." },
      },
      choices = {
        { text = "A craft kept to a high standard is worth guarding.", next = "BACK", reply = "It is. I'm glad to hear it said by someone outside the Order.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Closed brotherhoods hoard what everyone should be free to learn.", next = "BACK", reply = "We turn away the unready, not the unknown. But I've heard the charge before.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    have = {
      lines = {
        { id = "have_1", text = "That's Galvan's judgement in the end, but I'll tell you how I make mine. Bring me to believe you'd sooner scrap a flawed piece than sell it, and that you mine or know your ore, and you'll have my word to carry north." },
        { id = "have_2", when = { questActive = TODO_QUEST("The Mithril Order") }, text = "You've my word already, and it's in your pack. Don't stand here polishing your case; the man you need to convince is at a forge in the jungle." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    met = {
      lines = {
        { id = "met_1", text = "I said he was a great smith. I may have left the volume for you to discover. Did he tell you truesilver was a liar? He tells everyone, and he's not wrong, and he's never forgiven it." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    port = {
      lines = {
        { id = "port_1", text = "Sooner or later, every smith on two continents passes through this port, for ore or for passage. The trainers in the great cities know to send their best to me, and the Baron doesn't care who stands on his boardwalk so long as they pay for their supper." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_background", text = "A smith of Stormwind, once, and of the Order since Galvan threw my first breastplate in a river. He was right to." } },
    steamwheedle = { { id = "tp_steamwheedle", text = "The goblins keep the peace here for their own profit, and that suits the Order. We take smiths from either side of the war." } },
    rumors = { { id = "tp_rumors", text = "There's a smith in Gadgetzan named Lighthammer that Galvan calls his finest pupil. I'd not say it in front of the others he's taught." } },
    advice = { { id = "tp_advice", text = "Scrap the flawed piece. If you can't bring yourself to, you're a merchant and not a smith." } },
    _none = { { id = "tp_none", text = "I couldn't say. My knowledge begins at the anvil and ends at the quench." } },
  },
}

-- Riggle Bassbait: runs the Stranglethorn Fishing Extravaganza from a dock in Booty Bay each Sunday, with his assistant Jang and the Fishbot 5000.
P:NPC {
  key = "riggle_bassbait", id = TODO_NPC("Riggle Bassbait"), name = "Riggle Bassbait", title = "Fishmaster", gender = "male",
  bible = "bibles/more_folk.md", role = "questgiver", tier = "quest",
  communities = { "booty_bay" }, temper = { "loud", "showman" }, values = { "profit", "sport" },
  notices = { "craft", "purse" },
  impression = {
    first = "Riggle Bassbait runs the Stranglethorn Fishing Extravaganza from a Booty Bay dock and announces everything as if a crowd were listening. On Sundays one is; the rest of the week he practises on whoever walks past.",
    third = "{name} met Riggle Bassbait, the fishmaster who runs Booty Bay's fishing tournament.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ladies and gentlemen, my favourite angler returns! Come on over, champ, and tell me you've got a tastyfish story for me." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, you. Look, pal, there's a contest to run and a line of anglers behind you, so either fish or move aside." },
    { id = "g_default", text = "Step right up, step right up! Riggle Bassbait, Fishmaster, home of the Stranglethorn Fishing Extravaganza, every Sunday, rain or pirates!" },
    { id = "g_2", when = { metBefore = true }, text = "Back again, champ! You've got the look of somebody who's been practisin' their cast." },
    { id = "g_3", when = { questDone = TODO_QUEST("Master Angler") }, text = "Ladies and gentlemen, a Master Angler walks among us! Sorry, pal, force of habit. Good to see ya." },
  },
  notice = {
    { id = "n_1", cat = "craft", when = { profession = "Fishing" },
      text = "Now that's an angler's squint if I ever saw one! Pal, you and I need to talk about Sunday, and what you're doin' with it." },
    { id = "n_2", cat = "craft", when = { profession = "Cooking" },
      text = "A cook! You know what a Speckled Tastyfish does in a hot pan, friend? Neither do I, I sell 'em too fast, but Jang swears by it." },
    { id = "n_3", cat = "purse", when = { money = { max = 1000 } },
      text = "Light purse, huh? Pal, the tournament's free to enter and the prizes ain't, which is the best arithmetic you'll hear in this port." },
  },
  start = "hello",
  nodes = {
    w8_best = {
      lines = { { id = "w8_best_a", text = "A tauren, champ, a big quiet fella from Mulgore who sat on the rocks like a boulder and pulled in forty Tastyfish before the gnome next to him had his line untangled! Never said a word, never smiled, just took the prize and walked off into the jungle." } },
      choices = {
        { text = "What was his secret?", next = "w8_best2" },
        { text = "Patience beats cleverness on the water.", next = "w8_best2" },
        { text = "I fish. Think I could beat him?", next = "w8_best2_g", when = { profession = "Fishing" } },
        { text = "I'd like to talk about something else, Riggle.", next = "BACK" },
      },
    },
    w8_best2 = {
      lines = {
        { id = "w8_best2_a", text = "Jang reckons he never moved his line once, pal, while everybody else was flappin' about and scarin' the schools off. I reckon it was the size of the hands, but Jang's usually right and I'm usually loud, so there you go." },
      },
      choices = {
        { text = "I'll see you on Sunday.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w8_best2_g = {
      lines = {
        { id = "w8_best2_fish", when = { profession = "Fishing" }, text = "Beat him? Champ, with that confidence you're halfway there already! Come Sunday, sit still, keep your line quiet and let the others splash, and we'll see who I'm shoutin' about next year." },
      },
      choices = {
        { text = "I'll see you on Sunday.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    d6_fish = {
      lines = { { id = "d6_fish_a", text = "Jang buys up the spares at a fair rate, pal, and the taverns fry 'em by the barrel, and for a week after the contest you can't get a meal in this town that wasn't speckled. The winner's forty go on display, then they go in a pot, because the Baron don't waste nothin'." } },
      choices = {
        { text = "Any tips for an angler entering Sunday?", next = "d6_fish2_g", when = { profession = "Fishing" } },
        { text = "Are they actually any good to eat?", next = "d6_fish2" },
        { text = "I had something else on my mind, Riggle.", next = "BACK" },
      },
    },
    d6_fish2 = {
      lines = {
        { id = "d6_fish2_a", text = "Best fish on the coast, champ, sweet and firm, and that's not the announcer talkin', that's my stomach. A cook who knows the trade grills 'em with a little lime off the jungle trees, and I've seen hard men weep over that plate." },
      },
      choices = {
        { text = "Now I'm hungry. Something else.", next = "BACK" },
        { text = "I'll remember that on Sunday.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    d6_fish2_g = {
      lines = {
        { id = "d6_fish2_fish", when = { profession = "Fishing" }, text = "Scout your spot Saturday, keep your line light and your bait fresh, and don't fight the crowd for the big schools, since half of 'em are tangled with the fella next to 'em. A quiet school off a rock nobody likes is worth three crowded ones." },
      },
      choices = {
        { text = "Now I'm hungry. Something else.", next = "BACK" },
        { text = "I'll remember that on Sunday.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    d6_coast = {
      lines = { { id = "d6_coast_a", text = "Murlocs on the beaches, sharks off the reefs and Bloodsail on the Wild Shore, pal, and every one of 'em adds a little excitement to the proceedings. The crowd loves a contestant who comes back with forty fish and a murloc still hangin' off one boot." } },
      choices = {
        { text = "Has anyone been badly hurt?", next = "d6_coast2" },
        { text = "You're selling danger as entertainment.", next = "d6_coast2" },
        { text = "I'd like to talk about something else, Riggle.", next = "BACK" },
      },
    },
    d6_coast2 = {
      lines = { { id = "d6_coast2_a", text = "Bitten, stung, robbed and dunked, sure, but the Baron's Bruisers walk the nearest beaches on contest day, and the healers at the inn keep the bandages warm. Nobody's gone missin' on my watch that didn't turn up later in a tavern, and I aim to keep it that way." } },
      choices = {
        { text = "Good to know someone is watching the beaches.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "hello_1", text = "Riggle Bassbait, Fishmaster to Baron Revilgaz's own Booty Bay! Every Sunday afternoon the call goes up along the whole coast, and the first angler to slap forty Speckled Tastyfish on this dock is the Master Angler, with a prize to prove it." },
        { id = "hello_2", when = { profession = "Fishing" }, text = "Riggle Bassbait, Fishmaster, and you fish, so listen close. Sunday afternoon, forty Speckled Tastyfish, first one back to this dock wins, and there's rare fish out there worth a prize of their own if your line finds 'em." },
      },
      again = {
        { id = "hello_again1", text = "Make it snappy, champ, I've got a crowd to imagine." },
        { id = "hello_again2", text = "Take your time; the fish aren't goin' anywhere till Sunday." },
        { id = "hello_again3", text = "Fire away, pal, but if it ain't about fish I might have to make somethin' up!" },
      },
      choices = {
        { text = "How does the tournament work?", next = "works" },
        { text = "Who are Jang and the Fishbot?", next = "crew" },
        { text = "It's a great deal of fuss over fish.", next = "fuss" },
        { text = "Where do the Tastyfish school?", next = "school", when = { profession = "Fishing" } },
        { text = "I won your tournament. What now?", next = "won", when = { questDone = TODO_QUEST("Master Angler") } },
        { text = "What does the Baron get out of a fishing contest?", next = "baron" },
        { text = "What happens to all those Tastyfish afterwards?", next = "d6_fish" },
        { text = "The coast is full of murlocs and sharks.", next = "d6_coast" },
        { text = "Who's the best angler you've ever seen?", next = "w8_best" },
        { text = "I'll see you Sunday, maybe.", next = "END" },
      },
    },
    works = {
      lines = {
        { id = "works_1", text = "Simple, pal, which is why it's beautiful. The shout goes up, the schools of Tastyfish show along the coast, and everybody with a pole goes mad for two hours. First to bring me forty wins, and everybody else sells their catch to Jang and tells me they nearly had it." },
      },
      choices = {
        { text = "And the rare fish?", next = "rare" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    rare = {
      lines = {
        { id = "rare_1", text = "There's a few oddities swimmin' with the schools, a rockfish, a swordfish, a big ugly bass, and the Fishbot 5000 pays out for the largest of each. So even if you're slow, friend, you might be lucky, and I'm told lucky spends the same." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    crew = {
      lines = {
        { id = "crew_1", text = "Jang's my apprentice, buys up the spare Tastyfish and keeps the tally, and never smiles, which is good for business since nobody argues with her. The Fishbot 5000 weighs the rare ones, on account of a machine can't be bribed, or anyway nobody's found where to put the coin." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    fuss = {
      big = true,
      lines = {
        { id = "fuss_1", text = "Fuss? Pal, for two hours every Sunday, orcs and humans stand on the same beach and the only thing they fight over is a fishing hole. The Baron's bruisers get an afternoon off. You show me anything else on this coast that does that." },
      },
      choices = {
        { text = "A contest that keeps the peace is worth the noise.", next = "BACK", reply = "That's goin' on the poster, champ, word for word.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "It's a goblin scheme to sell fish and drinks.", next = "BACK", reply = "It's that too, friend! I never said it wasn't. A thing can be two things.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    school = {
      lines = {
        { id = "school_1", text = "All along the coast, pal, from the Wild Shore up to the Savage Coast by Grom'gol and round to Yojamba Isle. Look for the water boilin' with fins, get there before the other fella, and don't waste a cast in open water on a Sunday." },
        { id = "school_2", when = { faction = "Horde" }, text = "All along the coast, and you've got the Grom'gol shore right there, friend, which the Alliance has to swim past. Look for the water boilin' with fins, and get there first." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    won = {
      lines = {
        { id = "won_1", text = "Now you come back next Sunday and defend it, champ! And the one after. I've got anglers who've won a dozen times and still row out at dawn to scout the schools, because once you've heard me shout your name, pal, nothing else does it." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    baron = {
      lines = {
        { id = "baron_1", text = "Every angler who comes for the contest eats in his taverns, sleeps in his inn and gets their boots fixed at his smith. The prizes cost a little, the port takes in a lot, and the Baron likes any sum that comes out that way round." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_background", text = "Born on a Steamwheedle trawler, pal, and I was guttin' fish before I could count the profit on 'em. The Baron gave me the dock, and I gave him Sundays." } },
    steamwheedle = { { id = "tp_steamwheedle", text = "The Cartel sponsors the Extravaganza, friend, and the Cartel never sponsors a loss. Read into that what ya like." } },
    bloodsail = { { id = "tp_bloodsail", text = "Pirates can fish in my contest same as anybody, if they can get to my dock before the bruisers get to them. That's why I stand out on the end of it." } },
    advice = { { id = "tp_advice", text = "Scout the schools Saturday night, and fish the far ones first. Everybody runs to the near one." } },
    _none = { { id = "tp_none", text = "If it hasn't got fins, pal, I've got no patter for it." } },
  },
}

-- Cowardly Crosby: a freewheeling trader selling tailoring supplies in a Bloodsail camp on the Wild Shore.
P:NPC {
  key = "cowardly_crosby", id = TODO_NPC("Cowardly Crosby"), name = "Cowardly Crosby", title = "Tailoring Supplies", gender = "male",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = {}, temper = { "nervous", "wheedling" }, values = { "survival", "profit" },
  notices = { "kit", "craft" },
  impression = {
    first = "Cowardly Crosby sells thread and cloth in a pirate camp on the Wild Shore and flinches whenever a Bloodsail walks behind him. He says he is a neutral trader, loudly, several times a day, in case anyone has forgotten.",
    third = "{name} met Cowardly Crosby, a trader selling tailoring supplies among the Bloodsail on the Wild Shore.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, thank goodness, it's you, my favourite customer! Come in, come in, quickly, and stand between me and the bosun if you would." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. I'll sell to you, I'll sell to anybody, but please don't stand behind me while you do it." },
    { id = "g_default", text = "Don't shoot! I'm a trader, an independent trader, I'm with nobody at all. Oh, you're a customer. Good, good, come closer, but not quickly." },
    { id = "g_2", when = { metBefore = true }, text = "Oh, thank goodness, it's only you. I thought you were the bosun wanting his shirt." },
    { id = "g_3", when = { class = "ROGUE" }, text = "I didn't see you there, which I'm sure is the point. I've nothing worth stealing, friend, only thread, and I'll sell it to you very cheaply." },
  },
  notice = {
    { id = "n_1", cat = "kit", when = { durability = { max = 0.3 } },
      text = "You've been fighting your way along this beach, haven't you? Please tell me it wasn't with anyone who knows I'm here." },
    { id = "n_2", cat = "craft", when = { profession = "Tailoring" },
      text = "A tailor! Oh, that's a relief, somebody who only wants thread. I've a pattern or two the pirates don't know I kept back." },
    { id = "n_3", cat = "kit", when = { minLevel = 40 },
      text = "You look as though you could clear this whole camp. I'm not asking you to, mind, I'm only observing it, as a neutral party." },
  },
  start = "hello",
  nodes = {
    w8_pay = {
      lines = { { id = "w8_pay_a", text = "In a manner of speaking, friend, they pay me by not throwing me overboard, which I consider very generous wages. Now and then a captain tosses me a coin after a good raid, and I keep every one of them in my boot for the day I run." } },
      choices = {
        { text = "How many coins have you saved?", next = "w8_pay2" },
        { text = "That's not wages, that's slavery.", next = "BACK", reply = "Don't say that word near the deck, please, they don't like it. They call it wages, and I call it wages, and I keep saving every coin I can." },
        { text = "I had something else on my mind, Crosby.", next = "BACK" },
      },
    },
    w8_pay2 = {
      lines = { { id = "w8_pay2_a", text = "Eleven, and a button I thought was a coin in the dark, so call it eleven and a half. That's enough for passage from Booty Bay to Ratchet if I don't eat, and I've been practising not eating, just in case." } },
      choices = {
        { text = "I hope you make it out.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    d6_capt = {
      lines = { { id = "d6_capt_a", text = "Three captains, friend, Keelhaul, Stillwater and Fleet Master Firallon over the both of them, and each one thinks the others are stealing from him, which they are. I mend all three captains' coats and I make very sure nobody sees whose I mend first." } },
      choices = {
        { text = "Which of them frightens you most?", next = "d6_capt2" },
        { text = "I could slip you out past the guards tonight.", next = "d6_capt2_g", when = { class = "ROGUE" } },
        { text = "Let me ask you about something else, Crosby.", next = "BACK" },
      },
    },
    d6_capt2 = {
      lines = {
        { id = "d6_capt2_a", text = "Firallon, and it isn't close. Keelhaul shouts and Stillwater sulks, but Firallon is polite to me, and a pirate who is polite to his tailor is a pirate who has already decided what to do with him later." },
      },
      choices = {
        { text = "Then I'll see what I can do about their ships.", next = "BACK", fx = { learn = { "bloodsail" } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    d6_capt2_g = {
      lines = {
        { id = "d6_capt2_rogue", when = { class = "ROGUE" }, text = "Oh, don't, don't say it so loudly! If you got me out tonight they'd know by dawn, and Fleet Master Firallon would come looking for whoever sold them thread, and I'm the only one who does. Ask me again when their ships are on the bottom of the bay." },
      },
      choices = {
        { text = "Then I'll see what I can do about their ships.", next = "BACK", fx = { learn = { "bloodsail" } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    d6_sew = {
      lines = { { id = "d6_sew_a", text = "A shroud, friend, for a man they pulled out of the water. Sailors sew their dead into a hammock and put the last stitch through the nose, to be certain, and the captain made me do it because I was the only one aboard with a needle." } },
      choices = {
        { text = "That must have been a hard thing to do.", next = "d6_sew2" },
        { text = "Through the nose? Pirates are grim folk.", next = "d6_sew2" },
        { text = "I'd like to talk about something else, Crosby.", next = "BACK" },
      },
    },
    d6_sew2 = {
      lines = { { id = "d6_sew2_a", text = "Hardest thing I've done, and it wasn't even a pirate; it was one of the merchant's crew I came in with. I knew his name, and none of the Bloodsail did, so I said it over him when they let him go over the side, and that's the bravest thing I've done in this camp." } },
      choices = {
        { text = "That was brave, Crosby. I mean it.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "hello_1", text = "Crosby's the name. They call me Cowardly, and I've decided to take it as a description of my business methods, which are cautious. I sell thread, cloth and patterns to anyone, and I mend sails for the Bloodsail so that they go on letting me." },
        { id = "hello_2", when = { profession = "Tailoring" }, text = "Crosby, and you're of the trade, so I'll show you the good bolts. I'd sooner sell to a tailor than stitch another skull and crossbones, though I'd thank you not to repeat that near the tents." },
      },
      again = {
        { id = "hello_again1", text = "Was there something else? Quietly, if you would." },
        { id = "hello_again2", text = "Would you keep an eye over my shoulder for me while we talk?" },
        { id = "hello_again3", text = "Yes? Yes, what is it?" },
      },
      choices = {
        { text = "Stay neutral, Crosby, and tell both sides the same truth.", next = "BACK", reply = "Six times a day, I tell everyone I'm neutral! The truth's the only thing I've got that nobody wants to steal.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Tell each side what it wants to hear, and live longer.", next = "BACK", reply = "Oh, I've tried that, and it turns out the Bloodsail compare notes. I'm not built for it, friend; my nerves can't take it.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me what you've got.", next = "BUSINESS" },
        { text = "How did you end up trading in a pirate camp?", next = "why" },
        { text = "How did you get that name?", next = "name" },
        { text = "You're no neutral. You're supplying pirates.", next = "supply" },
        { text = "What patterns did you keep back?", next = "patterns", when = { profession = "Tailoring" } },
        { text = "I'm looking into the Bloodsail for Booty Bay.", next = "spy", when = { questActive = TODO_QUEST("The Bloodsail Buccaneers") } },
        { text = "Have you thought of escaping?", next = "escape" },
        { text = "Who gives the orders in this camp?", next = "d6_capt" },
        { text = "What's the worst thing you've had to sew?", next = "d6_sew" },
        { text = "Do the pirates ever pay you for your work?", next = "w8_pay" },
        { text = "I'll leave you to it.", next = "END" },
      },
    },
    why = {
      lines = {
        { id = "why_1", text = "I didn't choose it, friend. I was on a merchantman bound for Booty Bay with a hold full of cloth, and the Bloodsail took the ship, and when they found I could sew they kept me and the cloth both." },
      },
      choices = {
        { text = "And they let you sell to strangers?", next = "let" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    let = {
      lines = {
        { id = "let_1", text = "So long as they get a share, and so long as their sails get mended first. A pirate's a practical man about anything that brings in coin, and I've made very sure I bring in a little." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    name = {
      lines = {
        { id = "name_1", text = "When they boarded, the captain asked who'd fight and who'd serve, and I'm told I answered before he'd finished asking. The crew thought it was the funniest thing they'd seen that voyage, and the name's kept me alive since, so I've stopped minding." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    supply = {
      big = true,
      lines = {
        { id = "supply_1", text = "I mend their sails, yes, and I'd be at the bottom of the bay if I didn't. I've not lifted a blade for them, and I never will. A man can be frightened and still not be one of them, can't he?" },
      },
      choices = {
        { text = "You're a prisoner doing what you must to survive.", next = "BACK", reply = "That's it exactly, and thank you. It's been a long while since anyone said so.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Every sail you mend carries them to another ship.", next = "BACK", reply = "I know it. I think about it every night, and in the morning I thread the needle again.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    patterns = {
      lines = {
        { id = "patterns_1", text = "An admiral's hat, which the crew think is only for officers, and a swashbuckler's shirt in red that's finer than anything this crew deserves. Buy what you like, only don't wear the hat within sight of the camp." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    spy = {
      lines = {
        { id = "spy_1", text = "For the Baron? Then you didn't hear this from me. They've three ships lying off the coast to the south, and the captains row ashore to argue over who strikes Booty Bay first. Now please, buy something, so this looks like trade." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    escape = {
      lines = {
        { id = "escape_1", text = "Every night, friend, in great detail. Booty Bay is just round the cape, and I can see its lamps from the tide line. But there are Bloodsail between here and there, and sharks besides, and I've never claimed to be anything but what they call me." },
        { id = "escape_2", when = { minLevel = 40 }, text = "Every night. And you look like someone who could walk me out of here past the whole camp, which I'm not asking you to do. I've mended their sails, you see, and the Baron's men might not stop to hear why." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    rumors = { { id = "tp_y_rumors", text = "The crew say there's a Booty Bay man who's gone over to their side. I sew his sort of shirt for nobody here, so I can't tell you who." } },
    background = { { id = "tp_background", text = "A cloth merchant's clerk from Stormwind. I took one sea voyage to see the world, and this is the part of the world I've seen." } },
    bloodsail = { { id = "tp_bloodsail", text = "They're at war with Booty Bay, and they talk of little else. I nod, and I sew, and I agree with whoever's nearest." } },
    steamwheedle = { { id = "tp_steamwheedle", text = "If the Baron's bruisers ever come for this camp, I mean to be the first one with my hands up." } },
    advice = { { id = "tp_advice", text = "When armed men ask you a question, answer quickly. It's worked for me so far." } },
    _none = { { id = "tp_none", text = "I don't know, and I'd rather not be seen thinking about it." } },
  },
}

-- Knaz Blunderflame: a gnome selling engineering supplies from a hidden hilltop camp south of the Mosh'Ogg ogre mound.
P:NPC {
  key = "knaz_blunderflame", id = TODO_NPC("Knaz Blunderflame"), name = "Knaz Blunderflame", title = "Engineering Supplies", gender = "male",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = {}, temper = { "cheerful", "scattered" }, values = { "invention", "curiosity" },
  notices = { "craft", "race" },
  impression = {
    first = "Knaz Blunderflame sells engineering supplies from a hilltop above the Mosh'Ogg ogres, which he chose for the view and the privacy. He is delighted and slightly alarmed that anyone found the path.",
    third = "{name} met Knaz Blunderflame, a gnome engineer hidden on a hill above the Mosh'Ogg ogre mound.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You found the path again, which makes you my most reliable visitor by a wide margin! Come in, and step over the tripwire as a courtesy to the bell." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, you found the path again. I'll be adjusting the camouflage netting after you leave, I think." },
    { id = "g_default", text = "Oh! A visitor! You found the path, which means either you're very observant or my camouflage netting has a fault, and I'd like to know which." },
    { id = "g_2", when = { metBefore = true }, text = "You found it twice! That rules out luck, statistically. Come in, come in, mind the tripwire, it only rings a bell." },
    { id = "g_3", when = { profession = "Engineering" }, text = "Is that a gyromatic spanner on your belt? A colleague! Oh, this is splendid, I haven't talked torque with anyone in weeks." },
  },
  notice = {
    { id = "n_1", cat = "craft", when = { profession = "Engineering" },
      text = "You've got solder burns in exactly the places I have. I've schematics up here you won't find in any shop, because no shop would insure them." },
    { id = "n_2", cat = "race", when = { race = "Gnome" },
      text = "A fellow gnome, all the way out here! Have you news of Tinker Town? I get it third-hand from goblins, and I adjust for bias, but the error bars are enormous." },
    { id = "n_3", cat = "craft", when = { profession = "Mining" },
      text = "A miner! There's a rather good mithril seam on the north face of this very hill, about forty feet below an ogre, which I mention for completeness." },
  },
  start = "hello",
  nodes = {
    w8_nes = {
      lines = { { id = "w8_nes_a", text = "Oh, regularly, and they're my best customers for shot and powder, though they keep asking me to make their rifles quieter, which defeats the whole charm of a rifle! Old Hemet himself came up once and talked about panthers for two hours, and I took notes." } },
      choices = {
        { text = "What did you learn about panthers?", next = "w8_nes2" },
        { text = "A quieter rifle sounds useful to me.", next = "BACK", reply = "Useful to you, maybe, but every quiet rifle I've built has either exploded or refused to fire. Panthers were the easier study." },
        { text = "I could build a silencer for their rifles.", next = "w8_nes2_g", when = { profession = "Engineering" } },
        { text = "I'd like to talk about something else, Knaz.", next = "BACK" },
      },
    },
    w8_nes2 = {
      lines = {
        { id = "w8_nes2_a", text = "That they're ninety percent muscle and ten percent bad temper, and that old Hemet loves them more than most people love their children, which is a strange way to feel about something you shoot. I put it all in a notebook labelled 'Panthers, Social Behaviour of', and it's my most-read volume." },
      },
      choices = {
        { text = "I'll think about it.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w8_nes2_g = {
      lines = {
        { id = "w8_nes2_eng", when = { profession = "Engineering" }, text = "A colleague with ambition! I've tried three, and the first one worked, the second one exploded and the third one was so quiet the rifle wouldn't fire at all. If you crack it, bring me the schematic, and I'll put your name on the patent next to mine, slightly smaller." },
      },
      choices = {
        { text = "I'll think about it.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    d6_ogre = {
      lines = { { id = "d6_ogre_a", text = "That they're extremely regular, which nobody expects! They wake at noon, they fight each other until supper, and their magi sit in a ring by the stones muttering spells, and I've noted a forty percent rise in muttering whenever anything near the mound catches fire." } },
      choices = {
        { text = "Have you ever tested anything on them?", next = "d6_ogre2" },
        { text = "Mekkatorque would want you home, not watching ogres.", next = "d6_ogre2_g", when = { race = "Gnome" } },
        { text = "Let's speak of something else, Knaz.", next = "BACK" },
      },
    },
    d6_ogre2 = {
      lines = {
        { id = "d6_ogre2_a", text = "Only accidentally, and I've written each accident up very carefully, so it counts as science. A rocket boot went down the hill on day sixty and an ogre wore the rest of it for a week, and I must say he seemed very proud of it." },
      },
      choices = {
        { text = "An ogre in a rocket boot. Of course.", next = "BACK", fx = { learn = { "mosh_ogg" } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    d6_ogre2_g = {
      lines = {
        { id = "d6_ogre2_gnome", when = { race = "Gnome" }, text = "The High Tinker has ten thousand of us to worry about, and one gnome on a hill is a very small percentage of his problem! I send my notes to Tinker Town with Gnaz's caravans, so I'm contributing, only from a safe and scenic distance." },
      },
      choices = {
        { text = "An ogre in a rocket boot. Of course.", next = "BACK", fx = { learn = { "mosh_ogg" } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    d6_lift = {
      lines = { { id = "d6_lift_a", text = "A rope, a pulley and a counterweight of my own design, which works eighty-seven percent of the time! Gnaz sends crates up from Booty Bay with whoever's going this way, and the thirteen percent of crates that fall are mostly tinned fish, which bounces." } },
      choices = {
        { text = "Who buys from you way out here?", next = "d6_lift2" },
        { text = "Eighty-seven percent isn't a number I'd trust.", next = "BACK", reply = "Then don't trust it, friend, trust the other thirteen percent, because that's the part that gets you up the hill in a hurry!" },
        { text = "I'd like to talk about something else, Knaz.", next = "BACK" },
      },
    },
    d6_lift2 = {
      lines = { { id = "d6_lift2_a", text = "Nesingwary's hunters buy shot and powder, and the soldiers at the rebel camp buy flares, and once a very lost orc bought a whole crate of fuses without asking what they were for. Everybody who comes up here needs something to go bang, so business is steady!" } },
      choices = {
        { text = "That orc must have had an interesting week.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "hello_1", text = "Knaz Blunderflame, engineering supplies, field office! I sell parts, powder and one or two schematics of my own devising, and I chose this hill because nothing I test up here can damage anything that belongs to anyone I like." },
        { id = "hello_2", when = { faction = "Horde" }, text = "Knaz Blunderflame, engineering supplies. You're Horde, and I'm a gnome on a hill with a great many explosives, so let's agree that science is neutral and that you'd like to buy something." },
      },
      again = {
        { id = "hello_again1", text = "The fuse is running, but it's a long one." },
        { id = "hello_again2", text = "Proceed! I'm listening with at least sixty percent of my attention!" },
        { id = "hello_again3", text = "Yes? Ask, ask, I don't mind." },
      },
      choices = {
        { text = "Sell supplies honestly, even up here where nobody's watching.", next = "BACK", reply = "Especially up here! The ogres can't read a price tag, but I'd know, and I'd never sleep for it.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Out here nobody can complain, so charge what you like.", next = "BACK", reply = "Hmm, that's true, statistically, but the people who climb this far are my only customers. Fleecing them would be poor engineering.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your supplies.", next = "BUSINESS" },
        { text = "You set up shop right above an ogre mound?", next = "why" },
        { text = "What are you testing up here?", next = "testing" },
        { text = "This is reckless. You'll get yourself killed.", next = "reckless" },
        { text = "What schematics won't a shop insure?", next = "schematics", when = { profession = "Engineering" } },
        { text = "Why aren't you in Ironforge with the rest of us?", next = "ironforge", when = { race = "Gnome" } },
        { text = "Are you kin to Gnaz Blunderflame, in Booty Bay?", next = "gnaz" },
        { text = "What have you learned about the Mosh'Ogg?", next = "d6_ogre" },
        { text = "How do you get supplies up this hill?", next = "d6_lift" },
        { text = "Do the hunters at Nesingwary's camp visit you?", next = "w8_nes" },
        { text = "I'll find my own way down.", next = "END" },
      },
    },
    why = {
      lines = {
        { id = "why_1", text = "Three reasons! One, it's level on top. Two, the ogres never look up, which I've verified over one hundred and twelve days of observation. Three, when something does go wrong, the debris falls on ogres, and nobody has ever sent me a bill for an ogre." },
      },
      choices = {
        { text = "Don't the ogres ever climb up?", next = "climb" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    climb = {
      lines = {
        { id = "climb_1", text = "One did, on day forty-one. He ate a crate of blasting powder, thinking it was pepper, and then sat rather too close to my campfire. The others seem to have drawn a conclusion from it, which I hadn't thought ogres did." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    testing = {
      lines = {
        { id = "testing_1", text = "A deepdive helmet, for breathing underwater, which works beautifully provided you don't need to see, and a rocket boot improvement that I'd describe as eighty percent boot. Also a new fuse compound, which is what that hissing is, and don't worry about it." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    reckless = {
      big = true,
      lines = {
        { id = "reckless_1", text = "Reckless would be doing this in a city! I've put four miles and an ogre tribe between my work and anybody it could hurt. I call that the most responsible laboratory in the Eastern Kingdoms, and the least visited, and those two facts are related." },
      },
      choices = {
        { text = "You've thought it through. Bold work needs room to fail.", next = "BACK", reply = "Exactly! Failure is just a result with a louder report.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Some things shouldn't be built, however far away you build them.", next = "BACK", reply = "Oh dear. That's what the High Tinker's safety board said. I do take the point, a little.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    schematics = {
      lines = {
        { id = "schematics_1", text = "The deepdive helmet, for one, and a goblin-pattern rocket fuel I reverse-engineered from a zeppelin that came down nearby. That one I sell with a signed waiver, and the waiver is longer than the schematic." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ironforge = {
      lines = {
        { id = "ironforge_1", text = "I was, in Tinker Town, after Gnomeregan. But it's very hard to think with ten thousand of us in one cavern, all grieving and all inventing at once, and the dwarves have rules about detonations indoors. So I came where the only neighbours are ogres." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    gnaz = {
      lines = {
        { id = "gnaz_1", text = "Gnaz! Yes, we're family, and he has the sensible shop on the boardwalk with a counter and a roof. He sends up powder and tinned fish, and I send down anything I've made that's safe to sell in a town, which is about one item in six." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    steamwheedle = { { id = "tp_y_steamwheedle", text = "Goblin engineering is fast, cheap and loud, and gnomish engineering is slow, dear and loud. Gnaz says we've more in common than either side will admit." } },
    rumors = { { id = "tp_y_rumors", text = "A goblin trader told me somebody in Booty Bay has lost a whole ship to a navigation device. I'd love to see the device, and I'd hate to have been on the ship." } },
    background = { { id = "tp_background", text = "Gnomeregan born, Tinker Town briefly, and now here. I count this as my third laboratory and the only one I haven't had to evacuate." } },
    gnomeregan = { { id = "tp_gnomeregan", text = "We lost it to our own mistakes, you know, and I think about that with every fuse I cut. It's why I work where I can only hurt myself." } },
    venture_company = { { id = "tp_venture_company", text = "Their shredders are crude, wasteful and very fast, and I'd dearly love to take one apart. I've asked several adventurers to bring me a piece." } },
    advice = { { id = "tp_advice", text = "Cut your fuse twice as long as you think you need, and then run as though you'd cut it half." } },
    _none = { { id = "tp_none", text = "I've no data on that, I'm afraid, and I never speculate without data. Well, rarely." } },
  },
}

-- Corporal Kaleb: cooks for the Rebel Camp in northern Stranglethorn; his mechanical pot, built by the goblin Krazek, has broken.
P:NPC {
  key = "corporal_kaleb", id = TODO_NPC("Corporal Kaleb"), name = "Corporal Kaleb", gender = "male",
  bible = "bibles/more_folk.md", role = "questgiver", tier = "quest",
  communities = { "rebel_camp" }, temper = { "weary", "good-natured" }, values = { "duty", "comrades" },
  notices = { "hunger", "craft", "soldier" },
  impression = {
    first = "Corporal Kaleb cooks for the Rebel Camp over an open fire and misses his mechanical cooking pot more than he misses Stormwind. He judges the camp's spirits by how much is left in the bowls.",
    third = "{name} met Corporal Kaleb, the Rebel Camp's cook, in northern Stranglethorn.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again! Sit down, there's a bowl for you, and I made it with something other than boiled raptor for once." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back at the fire? There's stew if you want it, but I've no time to chat, because the lads are hungry and the pot's still broken." },
    { id = "g_default", text = "Welcome to the Rebel Camp. If you're hungry, there's stew, and if you've eaten army stew before, you'll know not to ask what's in it." },
    { id = "g_2", when = { metBefore = true }, text = "Back again? There's a bowl for you, if you can face it." },
    { id = "g_3", when = { questActive = TODO_QUEST("Krazek's Cookery") }, text = "Any luck with Krazek? The lads have had boiled raptor three nights running, and the grumbling's getting organised." },
    { id = "g_4", when = { questDone = TODO_QUEST("Return to Corporal Kaleb") }, text = "There {g:he|she} is, the saviour of supper! Sit down, and taste what a proper pot can do." },
  },
  notice = {
    { id = "n_1", cat = "craft", when = { profession = "Cooking" },
      text = "You cook, don't you? You winced at the smell before you were through the gate. Don't judge me by tonight, friend; I'm working with a campfire and a bent kettle." },
    { id = "n_2", cat = "hunger", when = { durability = { max = 0.25 } },
      text = "You look as if the jungle's had the better of you. Sit by the fire and eat something before you report to the Lieutenant." },
    { id = "n_3", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "A proper soldier. Then you know an army marches on its stomach, and you'll forgive me for saying ours has been limping." },
  },
  start = "hello",
  nodes = {
    w8_feed = {
      lines = { { id = "w8_feed_a", text = "Sergeant Yohwa, without a doubt, because she eats standing up, finishes before the bowl's cool, and tells me exactly what was wrong with it. Then she comes back for seconds, which is the only compliment I've had out of her in three years." } },
      choices = {
        { text = "That sounds like respect, in its way.", next = "w8_feed2" },
        { text = "Maybe the stew really is that bad.", next = "BACK", reply = "Bad? The stew's the only thing in this camp that's never deserted, friend. The lads grumble, and then they hold out their bowls." },
        { text = "I cook too. Any tricks for jungle meat?", next = "w8_feed2_g", when = { profession = "Cooking" } },
        { text = "I have another question for you, Corporal.", next = "BACK" },
      },
    },
    w8_feed2 = {
      lines = {
        { id = "w8_feed2_a", text = "Respect's the word, and I'll take it. Out here a cook can't fix the war or bring the lads home, but he can put something hot in their hands at the end of the day, and that's worth a sergeant's grumbling." },
      },
      choices = {
        { text = "Keep the pot warm, Corporal.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w8_feed2_g = {
      lines = {
        { id = "w8_feed2_cook", when = { profession = "Cooking" }, text = "Salt it the night before and cook it slow, and if it's raptor, beat it with the flat of a shield first, which the lads enjoy more than they should. Krazek's pot does the slow part on its own, which is why I'd have sold my boots to get it mended." },
      },
      choices = {
        { text = "Keep the pot warm, Corporal.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    d6_kurzen = {
      lines = { { id = "d6_kurzen_a", text = "We came south with him to fight the trolls, and somewhere in the jungle he stopped being the man who'd led us. He started talking of an empire of his own, and the men who stayed with him started looking at us like strangers, so we walked out with Lieutenant Doren and made this camp." } },
      choices = {
        { text = "Can Kurzen's men still be saved?", next = "d6_kurzen2" },
        { text = "You did right to walk away.", next = "BACK", reply = "I tell myself so most nights. Some of the men over the hill shared my fire for years, though, and I'd like to believe they can be brought back." },
        { text = "Can we turn to something else, Corporal?", next = "BACK" },
      },
    },
    d6_kurzen2 = {
      lines = { { id = "d6_kurzen2_a", text = "Some of them shared my fire for years, and I'd like to believe it. The lieutenant thinks Kurzen's got something more than orders holding them, some trick of his medicine men, and if that's so then the men over the hill aren't wholly to blame for what they've become." } },
      choices = {
        { text = "Then I'll keep that in mind when I meet them.", next = "BACK", fx = { learn = { "kurzen" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d6_home = {
      lines = { { id = "d6_home_a", text = "Twice a season, in hard biscuit and orders, so it remembers us that much. Letters go up by the Booty Bay boats when a man has the coin, and they come back slower, and most of the lads have stopped waiting at the gate for them." } },
      choices = {
        { text = "Does Brother Nimetz look after the men's spirits?", next = "d6_home2_g", when = { class = "PRIEST" } },
        { text = "Who keeps the men going, then?", next = "d6_home2" },
        { text = "Let's speak of something else, Corporal.", next = "BACK" },
      },
    },
    d6_home2 = {
      lines = {
        { id = "d6_home2_a", text = "The lieutenant does, and Sergeant Yohwa, and Brother Nimetz when a man needs more than a kind word. And supper does too, which is why I took it so hard when the pot broke, since a cold camp is a camp that starts thinking about home." },
      },
      choices = {
        { text = "A hot meal is its own kind of prayer.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    d6_home2_g = {
      lines = {
        { id = "d6_home2_priest", when = { class = "PRIEST" }, text = "He does his best, and he's tired, same as the rest of us. He prays with the men who've lost friends to Kurzen's lot, and he blesses my kettle every morning, which I've noticed hasn't stopped me burning the porridge." },
      },
      choices = {
        { text = "A hot meal is its own kind of prayer.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "hello_1", when = { ["not"] = { questDone = TODO_QUEST("Return to Corporal Kaleb") } }, text = "Corporal Kaleb, and I feed this camp, or I did. I'd a mechanical cooking pot from a goblin named Krazek, a marvel of a thing that stewed and stirred on its own, and it's broken, and I'm back to a kettle over a fire like my grandmother." },
        { id = "hello_2", when = { questDone = TODO_QUEST("Return to Corporal Kaleb") }, text = "Corporal Kaleb, and thanks to you I'm a cook again and not a man burning things in a kettle. The pot's back on the fire, and the lads have stopped looking at me like I'd betrayed the crown." },
        { id = "hello_3", when = { questActive = TODO_QUEST("Krazek's Cookery") }, text = "Corporal Kaleb. You've got my pot, so I'll say it again; Krazek's at Nesingwary's camp, down the road and across the river, and he's the only one alive who knows what's inside the thing." },
      },
      again = {
        { id = "hello_again1", text = "Something else? The kettle wants watching." },
        { id = "hello_again2", text = "Pull up a log, friend. The pot wants stirring by hand now that Krazek's contraption has given up, so I've nothing but time." },
        { id = "hello_again3", text = "Aye, what is it?" },
      },
      choices = {
        { text = "Tell me about this cooking pot.", next = "pot" },
        { text = "What does the camp eat out here?", next = "eat" },
        { text = "How are the men holding up?", next = "men" },
        { text = "A cook is wasted in a place like this.", next = "wasted" },
        { text = "What would you make of jungle game, with a good pot?", next = "game", when = { profession = "Cooking" } },
        { text = "How's the pot working since Krazek mended it?", next = "mended", when = { questDone = TODO_QUEST("Return to Corporal Kaleb") } },
        { text = "What happened with Colonel Kurzen?", next = "d6_kurzen" },
        { text = "Does Stormwind remember you're out here?", next = "d6_home" },
        { text = "Who's the hardest man in camp to feed?", next = "w8_feed" },
        { text = "Carry on, Corporal.", next = "END" },
      },
    },
    pot = {
      lines = {
        { id = "pot_1", text = "Krazek built it, and I bought it off him with a month's pay when we first came south. You put in meat, water and whatever grows, and you wind it, and it keeps an even heat and stirs itself while you're off on patrol." },
      },
      choices = {
        { text = "How did it break?", next = "broke" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    broke = {
      lines = {
        { id = "broke_1", text = "One of the privates wound it too tight, wanting his supper faster, and something inside went off like a crossbow. I don't blame the lad, much. But I can't mend it, and Krazek's with the dwarf's hunting party to the south, so I need somebody to carry it to him." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    eat = {
      lines = {
        { id = "eat_1", text = "Raptor, mostly, and tiger when the patrols are lucky, and a root Brother Nimetz swears is safe. Stormwind sends us hard biscuit twice a season, and the weevils in it are the freshest meat we get from home." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    men = {
      lines = {
        { id = "men_1", text = "Tired, and angry, since it's our own old comrades we're fighting up in those hills. Lieutenant Doren keeps them sharp and Sergeant Yohwa keeps them moving, and I keep them fed, and of the three I'm the one they complain to." },
        { id = "men_2", when = { questDone = TODO_QUEST("Colonel Kurzen") }, text = "Better than they've been in a year, since word came that Kurzen's dead. They sat up half the night by my fire and hardly spoke, and nobody left a scrap in the pot.", fx = { learn = { "kurzen" } } },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    wasted = {
      big = true,
      lines = {
        { id = "wasted_1", text = "That's kind, I suppose, but look at it from the fire. A man who's fought his old friends all day and comes back to a hot bowl has one thing in the world that's gone right. I'd not trade that post for a kitchen in Stormwind." },
      },
      choices = {
        { text = "You're doing as much for this camp as any sword.", next = "BACK", reply = "The Lieutenant says so, when the stew's good. Thank you.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "They need another fighter more than they need a cook.", next = "BACK", reply = "I take my turn on the wall, friend. Then I come back and they still want feeding.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    game = {
      lines = {
        { id = "game_1", text = "Tiger wants long, slow stewing with something sour, and raptor's better seared quick or it goes to leather. With the pot, I could do both at once and be on patrol besides, which is what I keep telling the Lieutenant it's for." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    mended = {
      lines = {
        { id = "mended_1", text = "Better than new. Krazek's put a little stop on the winding key, so nobody can do it again, and he sent a note saying the next repair costs double. Sergeant Yohwa had two bowls last night, and she's never had two of anything." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_background", text = "I was a cook's boy in the Stormwind barracks before I was a soldier. Colonel Kurzen's expedition wanted both, so I came south, and when he turned, I stayed with those who didn't." } },
    kurzen = { { id = "tp_kurzen", text = "We marched down here under him, and he was a good officer, once. Now he's up in that compound with the men who followed him, and we eat down here with our backs to the river." } },
    rumors = { { id = "tp_rumors", text = "The patrols say Kurzen's men have ogres fighting for them now. I'd like to know what he's feeding them, professionally speaking." } },
    advice = { { id = "tp_advice", text = "Boil the river water, and then boil it again. I've lost more men to that river than to arrows." } },
    _none = { { id = "tp_none", text = "Can't help you there. Ask the Lieutenant, he's the one who's meant to know things." } },
  },
}
