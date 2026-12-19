-- Out in the Badlands, away from Kargath: Lotwil's assistant Lucien Tosselwrench, and Garek, the Kirin Tor's quiet envoy near Dustwind Gulch. Voice: bibles/badlands_wanderers.md
local P = RPGDialogueAPI:Pack("rpgd.badlands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Lucien Tosselwrench: Lotwil Veriatus's loyal, pessimistic assistant and a good alchemist.
P:NPC {
  key = "bl_lucien", id = TODO_NPC("Lucien Tosselwrench"), name = "Lucien Tosselwrench",
  bible = "bibles/badlands_wanderers.md", role = "questgiver", tier = "quest",
  communities = { "badlands_camp" }, temper = { "anxious", "dry" }, values = { "loyal", "careful", "craft" },
  notices = { "craft", "race", "class" },

  impression = {
    first = "He expects every experiment to end badly and stays anyway.",
    third = "{name} met Lucien Tosselwrench, assistant to Lotwil Veriatus at his camp in the Badlands.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you, and I'm genuinely glad. You're the only visitor who's never once made Lotwil's experiments worse, and I've kept count." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. You. Please stand well back from the cart; I've enough trouble keeping its contents apart without you near it." },
    { id = "g_default", text = "Oh, a visitor. Please don't touch the cart; it's holding three things that don't like each other, and only one of them is Servo." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, hello again, and with all your fingers, which is a good sign in this camp. What can I do for you?" },
    { id = "g_away", when = { away = 14 }, text = "It's been {away}, and in that time Lotwil has started four experiments and finished none. I've been counting." },
    { id = "g_progress", when = { questActive = TODO_QUEST("Liquid Stone") }, text = "Lotwil is getting closer to finishing his binding, I'm afraid. Have you found those potions yet?" },
  },

  notice = {
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy" },
      text = "You smell of alchemy, the good kind, with a little scorch in it. Finally, someone out here who knows what a reagent is." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "Another gnome! Please tell me you're sensible, because I'm outnumbered by enthusiasm out here." },
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "Oh dear, a mage. Lotwil will want to ask you about elemental binding, and I'd be grateful if you said it was very dangerous, even if it isn't." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Lucien Tosselwrench, assistant to Lotwil Veriatus of the Enlightened Assembly. I keep the notes, mix the potions and stand far enough back when he tries something new, which is always." },
        { id = "h_liquid", tags = { "news" }, when = { questActive = TODO_QUEST("Liquid Stone") },
          text = "A healing potion and a lesser invisibility potion, that's all I need. If Lotwil's plan works, we'll want them, and if it doesn't, we'll want them more." },
        { id = "h_liquid_done", when = { questDone = TODO_QUEST("Liquid Stone") },
          text = "Thanks to you I've a few potions set by, and I sleep better for it, which is to say I sleep at all." },
        { id = "h_cloth", tags = { "news" }, when = { questActive = TODO_QUEST("Stone Is Better than Cloth") },
          text = "Bronze bracers, patterned ones, if you can find or make them. I've some thoughts about what stone can do for armour, and I'd like to test them on something other than my own wrists." },
        { id = "h_cog", tags = { "news" }, when = { questActive = TODO_QUEST("This Is Going to Be Hard") },
          text = "Lotwil wants cog number five for his machine, does he? Yes, I've been expecting that, and no, this isn't going to be good." },
        { id = "h_cog_done", when = { questDone = TODO_QUEST("This Is Going to Be Hard") },
          text = "Cog number five is in place, and the machine is doing what it does. I've moved my bedroll another twenty paces downhill." },
        { id = "h_horde", when = { faction = "Horde" },
          text = "Horde, are you? The Assembly doesn't take sides, mainly because it hasn't enough members to stand on more than one." },
        { id = "dd_rock", when = { questDone = TODO_QUEST("Study of the Elements: Rock") },
          text = "Lotwil hasn't stopped talking about the rock elemental samples you brought him, and I'm the one who has to label them. Thank you, I suppose, in the way one thanks a person for more homework." },
      },
      again = {
        { id = "h_again", text = "I've a mortar going, and Lotwil's humming, which is never a good sign." },
        { id = "h_again2", text = "If you hear a whine from the cart, lie flat. Otherwise, carry on." },
        { id = "h_again3", text = "Talk away. I'm always listening; it's how I know when to duck." },
      },
      choices = {
        { text = "What is Lotwil trying to do?", next = "plan" },
        { text = "Do you need help?", next = "work" },
        { text = "What's the Enlightened Assembly?", next = "assembly" },
        { text = "What's Servo?", next = "servo" },
        { text = "You expect the worst, yet you still work for him?", next = "why" },
        { text = "I'm an alchemist too.", next = "xalch", when = { profession = "Alchemy" } },
        { text = "Good day, Lucien.", next = "END" },
      },
    },

    plan = {
      lines = {
        { id = "pl_default", text = "To understand the elements well enough to bind them, starting with rock, because rock is the most polite. He's done well with it so far, I'll admit, and that's what worries me, because success makes him braver." },
      },
      choices = {
        { text = "Binding elementals sounds dangerous.", next = "plan_danger" },
        { text = "He's starting with rock?", next = "plan_rock" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    plan_danger = {
      lines = {
        { id = "pd_default", text = "Deadly, and I've told him, and he wrote it down in his notes as 'Lucien expresses concern.' There are eleven entries like that now, and he reads them aloud to me as a sort of joke." },
      },
      choices = {
        { text = "Knowledge always carries risk. He's right to press on.", next = "BACK", reply = "That's exactly what he says, and I'm sure he'll be delighted to have someone agree with him. I'll be the one sweeping up afterward, as usual.", fx = { align = { order = -1 } } },
        { text = "Some powers shouldn't be bound at all.", next = "BACK", reply = "Ha! I'll tell him you said so, and he'll write it down as entry number twelve, and then he'll carry on regardless.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    plan_rock = {
      lines = {
        { id = "pr_default", text = "He says it's honest, which I think means it doesn't explode as often. Fire would be next, if he had his way, and I've already decided where I'll stand when that happens." },
      },
      choices = {
        { text = "Where?", next = "plan_where" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    plan_where = {
      lines = {
        { id = "pw_default", text = "Kargath, I should think, though the orcs wouldn't have me. Failing that, behind Servo, who has survived two of Lotwil's accidents already and looks no worse for either." },
      },
      choices = {
        { text = "Servo sounds like a good friend.", next = "BACK", reply = "A very quiet friend, which is the best kind around Lotwil. It's never once complained about an experiment." },
        { text = "I would rather hear about something else.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },

    work = {
      big = true,
      lines = {
        { id = "wk_default", text = "Always, though mostly I need someone to bring things Lotwil forgot he'd need. I've a recipe I've been working on from his notes, a stoneshield draught, and if you'd fetch me a healing potion and a lesser invisibility potion, I'll share it." },
        { id = "wk_later", when = { questDone = TODO_QUEST("Liquid Stone") },
          text = "If you can find or make patterned bronze bracers, I've an idea about stone-treated armour I'd like to try. Lotwil calls it a 'side project', in the voice he uses for things he hasn't thought of himself." },
      },
      choices = {
        { text = "An invisibility potion? What for?", next = "work_invis" },
        { text = "I'll get you what you need.", next = "END", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    work_invis = {
      lines = {
        { id = "wi_default", text = "In case something Lotwil binds turns out to be less grateful than he expects. I'd like to be able to leave quietly, and I'd prefer the elemental not see which way I went." },
      },
      choices = {
        { text = "You'd leave Lotwil behind?", next = "work_leave" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    work_leave = {
      lines = {
        { id = "wl_default", text = "No, of course not, I'd make three: one for each of us, and a spare, because he'll drop his." },
      },
      choices = {
        { text = "Loyalty like that is rare.", next = "BACK", reply = "Rare, perhaps, or just stubborn, and I've never been able to tell which. He'd say it was loyalty and then ask me to hold something that sparks.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "I'd save myself first. No shame in it.", next = "BACK", reply = "No shame at all, and a great deal of sense. I've thought about it, believe me, but then who would catch him when he trips?", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    assembly = {
      lines = {
        { id = "as_default", text = "The Enlightened Assembly of Arcanology, Alchemy and Engineering Sciences. It has two members, one founder and a mechanical guardian, and its headquarters is a cart." },
      },
      choices = {
        { text = "That's a grand name for a cart.", next = "assembly_name" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    assembly_name = {
      lines = {
        { id = "an_default", text = "Lotwil chose it, and I suggested something shorter, and he said the length was the point. People remember a long name, he said, and they certainly remember it when it's printed on a crater." },
      },
      choices = {
        { text = "A grand name gives people something to aim for.", next = "BACK", reply = "I suppose so, if what they're aiming for is a very long sign. I've given up arguing; Lotwil always wins on length.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Let your work speak. Names are just noise.", next = "BACK", reply = "I couldn't agree more, though you'll never convince Lotwil of it. He thinks a name is half the invention.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    servo = {
      lines = {
        { id = "sv_default", text = "Lotwil's mechanical guardian, built to keep the camp safe, which it does by standing very still and looking large. It's never once complained about a single experiment, and I envy it." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    why = {
      lines = {
        { id = "wy_default", text = "He's brilliant, and brilliant people need someone to write down what they did before they forget it all. Besides, on the day it finally works, I'd like to have been standing there with my pencil." },
        { id = "wy_warm", when = { disposition = { min = 65 } },
          text = "When Gnomeregan fell, I was a junior clerk in the alchemy halls, and Lotwil was the only one who wrote to ask if I was alive. He offered me a job in the same letter. I've never found a reason to leave since." },
      },
      choices = {
        { text = "That's a good reason to stay.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    xalch = {
      lines = {
        { id = "xa_default", text = "The stoneshield draught should interest you: it's crushed elemental earth suspended in something that doesn't make you sick. Mostly doesn't, I should say, and I'd value a second opinion on the dosage." },
      },
      choices = {
        { text = "Test it slowly. Never rush a new brew.", next = "BACK", reply = "Slowly, yes, a drop at a time, and with a bucket nearby. You're a careful alchemist, and I like that very much.", fx = { align = { order = 1 }, trait = { cautious = 1 } } },
        { text = "Double the dose and see what happens.", next = "BACK", reply = "Please don't, and if you do, please don't do it here. The last person who doubled a dose is still looking for his eyebrows.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "There's not a jar in this camp I can't name, and I know roughly how far each one would throw you. Ask." } },
    background = { { id = "tp_bg", text = "I lived in Gnomeregan, once, mixing tonics for the engineers. Now I mix them for one man and a robot." } },
    advice = { { id = "tp_ad", text = "Always know where the nearest exit is, especially when someone says 'watch this.'" } },
    gnomeregan = { { id = "tp_gnomeregan", text = "I'd rather not, if it's all the same to you. I left a good laboratory there and a few better friends." } },
    _none = { { id = "tp_none", text = "That's beyond the Assembly's present research, I regret to say. Ask Lotwil; he'll guess, and confidently." } },
  },
}

-- Garek: a high elf sent by Krasus of the Kirin Tor, camped south of Dustwind Gulch.
P:NPC {
  key = "bl_garek", id = TODO_NPC("Garek"), name = "Garek",
  bible = "bibles/badlands_wanderers.md", role = "questgiver", tier = "quest",
  communities = { "badlands" }, temper = { "calm", "sharp" }, values = { "dutiful", "careful", "proud" },
  notices = { "race", "class" },

  impression = {
    first = "He is more worried than he lets his voice show.",
    third = "{name} met Garek, a high elf on a quiet mission for the Kirin Tor near Dustwind Gulch.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's you, and I'm glad. I've few enough visitors out here, and yours is the face I'm happiest to remember." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've come back, then. I'm busy, and I'm worried, and I'd rather not explain either to you, so be brief." },
    { id = "g_default", text = "You've found my camp, which means either you're lost or you're looking for something. I'd like to know which before we go further." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back to my fire. I've had few enough visitors that I'm starting to remember all of them." },
    { id = "g_away", when = { away = 14 }, text = "It's been {away}. The ground has trembled twice since you left, which I mention not to alarm you but because no one else here would care." },
    { id = "g_sign", when = { questActive = TODO_QUEST("Tremors of the Earth") }, text = "Any word of the Sign of the Earth? The ogres who took it don't stay in one place long, but Camp Boff is where I'd begin." },
  },

  notice = {
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "Mage-trained, by the look of those hands. I won't ask whose tower trained you, and I'd thank you not to ask who sent me, though I suspect you could guess." },
    { id = "n_elf", cat = "race", when = { race = "NightElf" },
      text = "Kaldorei. Our peoples parted a very long time ago, and I'll not pretend it was on happy terms, but I'm glad of the company." },
    { id = "n_human", cat = "race", when = { race = "Human" },
      text = "From Lordaeron or Stormwind? Either way, you've come a long way to stand in the dust with an elf." },
  },

  start = "hello",
  nodes = {
    x_mage = {
      lines = {
        { id = "xm_default", text = "Rarely, and never without cause. Dalaran has its own wounds to tend behind that dome, so when one of the Six spares a thought for the Badlands, you may take it that the matter is not small." },
      },
      choices = {
        { text = "Can you feel the binding from here?", next = "x_mage_bind" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    x_mage_bind = {
      lines = {
        { id = "xmb_default", text = "As you'd feel a rope fraying under your hand. The old wards in the ravine were Dark Iron work, earth and rune rather than anything a mage would weave, and they've grown thin. You've the training to sense it yourself, if you walk the rim at dusk." },
      },
      choices = {
        { text = "I'll walk it, and tell you what I find.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    x_dwarf = {
      lines = {
        { id = "xd_default", text = "One look and you'll know the Sign: black iron, heavy runes, and not one line more than it needs. I mean no insult to your kin when I say their exiled cousins were fine smiths, whatever else they became." },
      },
      choices = {
        { text = "None taken. A good forge is a good forge.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_hunter = {
      lines = {
        { id = "xh_default", text = "I did, in Quel'Thalas, when there were woods to hunt in. Here I only watch, and count the whelps against the day before, because a nest that's growing tells you more than any tremor." },
      },
      choices = {
        { text = "And is it growing?", next = "x_hunter_count" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    x_hunter_count = {
      lines = {
        { id = "xhc_default", text = "Slowly, yes. Two clutches this season, and the elders have stopped ranging far, which is what a pack does when it's guarding something. You've the eyes for it, so tell me if you see the pattern break." },
      },
      choices = {
        { text = "I'll keep count when I pass.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "My name is Garek, and I'm here on an errand for Krasus of the Kirin Tor, to put an end to a trouble in Lethlor Ravine. More than that I can't tell you, except that it matters far more than a few tents in the dust suggest." },
        { id = "h_sign", tags = { "news" }, when = { questActive = TODO_QUEST("Tremors of the Earth") },
          text = "A band of ogres stole the Sign of the Earth, and they drift from camp to camp across the Badlands. They've been seen near Camp Boff; begin there, and bring it back to me intact if you can." },
        { id = "h_sign_done", when = { questDone = TODO_QUEST("Tremors of the Earth") },
          text = "The Sign was made by the Dark Irons of Angor Fortress, to bind the twin lieutenants of Deathwing, Blacklash and Hematus. With it in hand, I can do what I was sent to do, though I'll need help." },
        { id = "h_twins_done", when = { killed = { name = "Hematus", min = 1 } },
          text = "Blacklash and Hematus are gone, and the ravine is quieter than it has been in years. I'll send word to Krasus tonight, and I'll be sure your part is in it." },
        { id = "h_horde", when = { faction = "Horde" },
          text = "Horde. I've no quarrel with you here, and I'd ask you keep it that way; neither of us came to the Badlands for each other." },
      },
      again = {
        { id = "h_again", text = "Is there something else? Speak freely; there's no one to overhear but the vultures." },
        { id = "h_again2", text = "I'll answer what I can, and I'll tell you plainly when I can't." },
        { id = "h_again3", text = "The fire's low, but there's tea, if you've a cup." },
      },
      choices = {
        { text = "Who is Krasus?", next = "krasus" },
        { text = "What's happening in Lethlor Ravine?", next = "ravine" },
        { text = "What is the Sign of the Earth?", next = "sign" },
        { text = "Why won't you tell me what you're really doing here?", next = "secret" },
        { text = "What's an elf doing out here alone?", next = "alone" },
        { text = "The Kirin Tor rarely send anyone this far south.", next = "x_mage", when = { class = "MAGE" } },
        { text = "My people know Dark Iron work when they see it.", next = "x_dwarf", when = { race = "Dwarf" } },
        { text = "A lone elf by a dragons' nest. You hunt, don't you?", next = "x_hunter", when = { class = "HUNTER" } },
        { text = "Good day, Garek.", next = "END" },
      },
    },

    krasus = {
      lines = {
        { id = "kr_default", text = "One of the Kirin Tor, a mage of Dalaran, and a quiet one, which is rare among them. He doesn't explain himself often, and when he asks a thing of you, you find you've agreed before he finished asking." },
      },
      choices = {
        { text = "That sounds like a dangerous kind of trust.", next = "krasus_trust" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    krasus_trust = {
      lines = {
        { id = "kt_default", text = "It may be. But I've known him a long time, and I've never once seen him ask for something that wasn't needed. I trust the work, if not always the silence around it." },
      },
      choices = {
        { text = "Good servants don't need every reason.", next = "BACK", reply = "No, they don't, though it helps to trust the one giving the orders. I've trusted Krasus with more than my life.", fx = { align = { order = 1 } } },
        { text = "I'd want the whole truth before I risked my life.", next = "BACK", reply = "You'd be wise to, in most cases, and I'd not fault you for it. But if I told you everything, you'd sleep no better than I do, and I sleep very little.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    ravine = {
      big = true,
      lines = {
        { id = "rv_default", text = "Something that has long slept there is stirring, and the earth itself has been trembling for weeks. Black dragons nest in Lethlor, and where they gather, there's usually a purpose worse than hunger." },
        { id = "rv_done", when = { killed = { name = "Hematus", min = 1 } },
          text = "The tremors have stopped, for now. The whelps are still there, and their elders, but the two that mattered most are gone." },
      },
      choices = {
        { text = "Black dragons? Why do they nest there?", next = "ravine_dragons" },
        { text = "Are you here to fight them?", next = "ravine_fight" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ravine_dragons = {
      lines = {
        { id = "rd_default", text = "They serve Deathwing still, or what's left of his will, and his old roosts lie close by. Old, cunning and very patient, the lot of them. Never believe one, whatever face it wears; that's the only advice I have." },
      },
      choices = {
        { text = "Then they should be hunted down, every one.", next = "BACK", reply = "Every one, yes, though that is a task for armies and not for one tired envoy. I'll settle for keeping them chained.", fx = { align = { light = -1 }, learn = { "black_dragonflight" } } },
        { text = "Even dragons may be turned from darkness.", next = "BACK", reply = "Turned? I have heard it said, and I would like to believe it. But I have not yet met the black dragon who wished to be turned.", fx = { align = { light = 1 }, learn = { "black_dragonflight" } } },
        { text = "Let me take this in another direction.", next = "BACK", fx = { learn = { "black_dragonflight" } } },
      },
    },
    ravine_fight = {
      lines = {
        { id = "rf_default", text = "Not all of them; I'm one elf, not an army. I'm here to see that one thing in particular doesn't wake up fully, and for that I need the Sign of the Earth." },
      },
      choices = {
        { text = "Tell me about the Sign.", next = "sign" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    sign = {
      big = true,
      lines = {
        { id = "sg_default", text = "A relic made by the Dark Irons of Angor Fortress, long ago, to bind two of Deathwing's lieutenants, the twins Blacklash and Hematus. Some ogres stole it, likely without the faintest idea what it is." },
        { id = "sg_have", when = { questDone = TODO_QUEST("Tremors of the Earth") },
          text = "It's here, safe, thanks to you, and I've felt the ground settle a little since it came. With it I can draw the twins out and see them finished, if you'll stand with me." },
      },
      choices = {
        { text = "Dark Irons made it? Odd allies for you.", next = "sign_dwarves" },
        { text = "What would ogres want with it?", next = "sign_ogres" },
        { text = "I'll find it.", next = "END", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    sign_dwarves = {
      lines = {
        { id = "sd_default", text = "I'd not call them allies, but even the Dark Irons have feared the black dragons in their time. Whatever else they were, the smiths of Angor knew how to make a thing that holds." },
      },
      choices = {
        { text = "Use whatever works, whoever made it.", next = "BACK", reply = "Whatever works, yes, and I'll admit the Dark Iron smiths knew their craft. I'd only ask that you keep your eyes open while you use it.", fx = { align = { honor = -1 } } },
        { text = "Tools made by evil hands carry their taint.", next = "BACK", reply = "They may, and I have wondered the same thing on long nights. Still, I'd rather see those two bound by a tainted chain than loose in the sky.", fx = { align = { honor = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    sign_ogres = {
      lines = {
        { id = "so_default", text = "They don't, I think; it's heavy and it shines, and that's enough for an ogre. Which is the only reason I'm hopeful, because something cleverer would have known to break it." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    secret = {
      lines = {
        { id = "sc_default", text = "I gave my word, and some things are safer the fewer people go looking for them. I know how that sounds. In your boots, I'd distrust me too." },
      },
      choices = {
        { text = "A promise kept is worth respecting.", next = "BACK", reply = "That means more than you know. My word is one of the few things I have left that's entirely mine.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Secrets like that get people killed.", next = "BACK", reply = "I've seen it happen. I'm sorry I can't say more, and I'll understand if you think less of me for it.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    alone = {
      lines = {
        { id = "al_default", text = "Waiting, mostly, and listening to the ground, and writing letters I can't send until I've something to put in them. I've been in worse places than the Badlands, though not many with less to drink." },
      },
      choices = {
        { text = "Where are your people now?", next = "alone_quel" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    alone_quel = {
      lines = {
        { id = "aq_default", text = "Scattered, since the Scourge came through Quel'Thalas. Some stayed to rebuild, some went to Dalaran, and some, like me, took whatever work kept us from thinking about it." },
      },
      choices = {
        { text = "I'm sorry for what your people lost.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I know a little about a great many old things, and more than I'd like about the black dragons. Ask, and I'll answer what I can." } },
    background = { { id = "tp_bg", text = "I was of Quel'Thalas, once. Now I go wherever Krasus needs a pair of eyes." } },
    advice = { { id = "tp_ad", text = "Never trust a voice in a ravine, however reasonable it sounds." } },
    black_dragonflight = { { id = "tp_bd", text = "They're old, patient and cruel, and fond of wearing other faces. Be careful whom you trust in these hills." } },
    dark_iron = { { id = "tp_di", text = "They're a troubled people, and gifted. Angor Fortress was theirs before it was anything else." } },
    _none = { { id = "tp_none", text = "I'm afraid I can't help you there. My errand keeps my thoughts on one thing." } },
  },
}
