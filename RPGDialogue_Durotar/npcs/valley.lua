-- The Valley of Trials: where young orcs (and trolls) become the Horde. Voice: bibles/durotar.md
local P = RPGDialogueAPI:Pack("rpgd.durotar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- A message between the cook and the lumber camp. No game items change hands.
P:Errand {
  id = "galgar_second_pot", npc = "galgar",
  when = { faction = "Horde", questDone = TODO_QUEST("Galgar's Cactus Apple Surprise") },
  offerChoice = "I'll find out why the peons keep missing supper.",
  offer = "Thazz'ril's peons come in so late they're scraping the bottom of my pot. Ask Foreman Thazz'ril by the lumber in the Valley of Trials if he'll spare a runner or let them come in pairs. Tell me which before I put the boar on.",
  need = { talk = "thazzril" },
  answers = {
    { id = "runner",
      text = "Galgar wants your lads fed. Send a runner for a pot of stew.",
      reply = "One peon to fetch supper, eh? I know just the fellow, mon. He can sleep through an axe stroke, but he wakes at the scrape of a spoon. Tell Galgar to save him a pot.",
      doneChoice = "Thazz'ril will send a runner. Set a pot aside.",
      thanks = "Then the little iron pot goes to the lumber camp. I'll tie the ladle to the handle this time. Last one came back with an axe head on it.",
      reward = { flag = "galgar_runner" },
      journal = { first = "I arranged for one of Thazz'ril's peons to fetch a pot of stew from Galgar for the whole camp.",
                  third = "{name} arranged for a runner to carry Galgar's stew to the lumber camp." } },
    { id = "pairs",
      text = "Send two peons at a time. Galgar can feed them by the fire.",
      reply = "Two at a time might work, mon. If one falls asleep on the way, the other can drag him back by the ankle. Tell Galgar to set out two bowls.",
      doneChoice = "Set out two bowls. Thazz'ril will send them in pairs.",
      thanks = "Two bowls I can manage. And if they eat here, I can hear for myself which of them keeps telling the recruits my stew killed a scorpid.",
      reward = { flag = "galgar_pairs" },
      journal = { first = "Thazz'ril agreed to send the peons to Galgar in pairs.",
                  third = "{name} arranged for Thazz'ril's peons to take turns eating at Galgar's fire." } },
  },
  reward = { affinity = 2, standing = { valley_of_trials = 2 } },
}

P:NPC {
  key = "kaltunk", id = TODO_NPC("Kaltunk"), name = "Kaltunk",
  bible = "bibles/durotar.md", role = "questgiver", tier = "quest",
  communities = { "valley_of_trials" }, temper = { "gruff" }, values = { "dutiful" },
  notices = { "greenness", "lock_shadow" },
  impression = {
    first = "He has not forgotten what it was to arrive with nothing.",
    third = "{name} met Kaltunk, the gruff orc who greets new blood at the mouth of the Valley of Trials.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ha! The new recruits could stand to see what one of us looks like after a little seasoning, so walk tall, {class}." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Still loitering about the valley? It has enough idlers, and I've no time to spare for one more, so move along." },
    { id = "g_road", text = "Fresh off the road, are you? Good. The Horde is a family, and it has room for you, if you earn it with your hands." },
    { id = "g_back", when = { metBefore = true }, text = "Still in the valley? Then you've still got work to do, so go on." },
    { id = "g_away", when = { away = 14 }, text = "The valley's had a dozen new recruits through in the {away} you were on the road. Go on and show them what one looks like after it." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "I remember you walking into this valley with nothing, and look at you now. Somebody greeted you right, I'd say." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The recruits say you've been helping around the valley. That's how it starts; you earn your place in the Horde one chore at a time." },
  },

  notice = {
    { id = "n_green", cat = "greenness", when = { maxLevel = 3 },
      text = "You've never swung a weapon at something that swings back, have you? You will, and probably today." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The recruits stepped back when you came up the path, and so did the boars in their pen. Whatever you carry with you, the Valley can feel it, so go and do some good with it." },
  },

  start = "hello",
  nodes = {
    dd_sarkoth = {
      lines = {
        { id = "dd_sk_default", text = "Wouldn't you, if a scorpid had laid you out and a recruit had to finish what you started? He'll never say he was beaten, mind you, only that he softened it up for you. Let him have that, because it costs you nothing." },
      },
      choices = {
        { text = "He can tell it however he likes. The scorpid's dead.", next = "BACK", reply = "You'll get along well in the Horde. Pride's cheap to give and dear to lose.", fx = { align = { honor = 1 } } },
        { text = "I'll tell it my way when people ask me.", next = "BACK", reply = "That's your right, and I'd likely do the same. Just don't do it within earshot of Hana'zua.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else, Kaltunk.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Every recruit belongs here until they prove otherwise. When I came out of the camps the humans kept, I had nothing, and someone took me in anyway. You come with the Light that guarded those camps, and I'm taking you in anyway. Remember that." } },
      choices = {
        { text = "I'll remember, and I'll prove worthy of it.", next = "BACK", reply = "Remembering is half of what the Den teaches, so you'll do well here. The other half is killing boars, and you'll get plenty of that.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I didn't ask for anyone's charity, Kaltunk.", next = "BACK", reply = "Nobody asks for it, recruit, and nobody refuses it either if they're smart. Take it, and pass it on someday.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "A few each season, mostly trolls, and the odd Forsaken who walked a long way to get here. They're quieter than the orcs and they take longer to settle, but by the time they leave the valley the grunts are asking for them by name." } },
      choices = {
        { text = "I'll earn that name, Kaltunk.", next = "BACK", reply = "You will, if you keep at it. The grunts never forget a healer who stays in the fight when it turns bad.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I don't need the grunts' approval to do my work.", next = "BACK", reply = "You'll get it whether you need it or not, and it makes the work easier. Trust me on that.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Stand wrong and a mottled boar will knock you flat; that's the first lesson every warrior needs. Gornek will put you to work, and once the boars stop knocking you over, the scorpids and the Burning Blade in the caves will teach you the rest." } },
      choices = {
        { text = "Then I'll start with boars and learn properly.", next = "BACK", reply = "Good, that's the right way to start. Gornek will be pleased, though he won't show it.", fx = { align = { order = 1 } } },
        { text = "Boars are beneath me. Send me to the caves now.", next = "BACK", reply = "Beneath you, are they? Then the first boar that knocks you flat will teach you otherwise. Start with boars.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Whatever stands still long enough to let you, though most start with a boar because a boar forgives mistakes. The scorpids are tougher and meaner, and Thotar, the hunter trainer in Razor Hill, will tell you when you're ready to try either." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Whatever stands still long enough to let you, though most start with a boar because a boar forgives mistakes. Your {pet} looks like it's still learning too. You'll learn together, which is how all the good pairs start." },
      },
      choices = {
        { text = "I'll earn a beast's trust when the time comes.", next = "BACK", reply = "A hunter's answer, and Thotar will be glad to hear it. Go and see him at Razor Hill when you've grown a little.", fx = { align = { honor = 1 } } },
        { text = "I'll take the strongest beast I can catch.", next = "BACK", reply = "The strongest beast you can catch might catch you first. Start with the scorpids, and work your way up.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "A different kind of work, and Thrall himself owes his freedom partly to a few locks picked in the dark. Learn your trade with Kaplak, the rogue trainer in Razor Hill, when you're ready, but first do the work Gornek gives you, because every recruit starts there." },
      },
      choices = {
        { text = "I'll start with Gornek's work, like everyone else.", next = "BACK", reply = "Everyone starts there, even the ones who end up in the shadows. Do whatever Gornek asks, and watch who you meet along the way.", fx = { align = { order = 1 } } },
        { text = "I'll do my own work. Gornek's chores can wait.", next = "BACK", reply = "Later, then, with Gornek shouting at you. He made me haul water for a week when I tried the same.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Some trust it well enough, and some remember too much of the fel to trust any magic they can't feel in the earth. Show them your fire burns the Burning Blade and not the Horde, and you'll win them over sooner than you think." },
      },
      choices = {
        { text = "I'll show them. My fire's for the Horde.", next = "BACK", reply = "They'll see it soon enough. Point it at Burning Blade robes and nobody will ask you questions.", fx = { align = { honor = 1 } } },
        { text = "Their trust doesn't matter. My spells work either way.", next = "BACK", reply = "They work either way, sure, but the grunts will be guarding your back, so their trust matters. Win them over.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "It was quiet, and not the good kind. We had the warlocks and their demons, and then the camps, and then nothing at all, and an orc with nothing to pray to is an orc who drinks. Thrall gave us the spirits back, and I'll not hear a word against him for it." } },
      choices = {
        { text = "The old ways are worth holding to, Kaltunk.", next = "BACK", reply = "I'm glad to hear it from a young one. Thrall gave us back something precious.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The past is gone. The Horde should find its own way.", next = "BACK", reply = "I'll take the spirits over the fel any day. Find your way, but don't forget where we've been.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Clear a few boars and nobody asks where you came from; that's what the Den is for. Show Gornek what you can do and he'll stop calling you new, and that's as warm a welcome as he gives." } },
      choices = {
        { text = "I'll earn my place the same way as every other recruit.", next = "BACK", reply = "Same as everyone, and Gornek will notice. Clear a few boars, and you're one of us.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I didn't come for Gornek's approval. I'll find my own way.", next = "BACK", reply = "Find it, then, but the Den's a good place to start. Even Gornek's approval has its uses.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Remember, he lived through what demon magic did to the Horde, and so did I, near enough. The Warchief says one who serves the Horde is better than one who serves the Burning Blade at Skull Rock, so go and prove him right." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "He's old enough to remember what demon magic did to the Horde, and so am I, near enough, which is why I don't like that thing looking at me. The Warchief says a warlock who serves the Horde is better than one who serves the Burning Blade, so go and prove him right." },
      },
      choices = {
        { text = "I'll serve the Horde and prove the Warchief right.", next = "BACK", reply = "Good, then you'll have friends here soon enough. Go to Skull Rock when you're ready and show them what you can do for the Horde.", fx = { align = { order = 1 } } },
        { text = "I serve my own power, and the Horde benefits anyway.", next = "BACK", reply = "As long as the Horde benefits, I won't complain. But Gornek will be watching, and so will I.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hu_view = {
      lines = {
        { id = "hum_v_default", text = "Half the orcs here were born behind the fences of human prison camps. The other half grew up hearing how fast the gates shut. Ask a grunt about humans and that's where he'll start." },
        { id = "hum_v_troll", when = { race = "Troll" },
          text = "Your Darkspear met them on the Echo Isles with guns, so you have your own story. Mine is shorter: half the orcs in this valley were born behind a human palisade, and the rest were raised by orcs who were." },
        { id = "hum_v_undead", when = { race = "Scourge" },
          text = "You'd know more about them than I would, I expect, seeing as you were one. Just don't be surprised if the grunts look at you sideways, because half of them were born behind a human palisade." },
      },
      choices = {
        { text = "Were you born in a camp, Kaltunk?", next = "hu_stance" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hu_stance = {
      lines = {
        { id = "hum_s_default", text = "Born in one, yes, and the first thing I ever owned was a human's cast-off boot. The Warchief broke the camps open when I was young, and now I stand on this road and welcome orcs who never wore a chain, which is the best work I've ever had." },
      },
      choices = {
        { text = "Then the camps are behind us. Let them lie.", next = "BACK", reply = "Behind us, aye, as long as somebody remembers where they are. Go on, now, Gornek's waiting at the Den.", fx = { align = { light = 1 }, opinion = { humans = "mixed" } } },
        { text = "I'll make them pay for every orc born in chains.", next = "BACK", reply = "Then grow strong enough to do it, because they're not small. Start with Gornek, and the boars, and work up.", fx = { align = { light = -1 }, opinion = { humans = "hate" } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    voice_scar = {
      rotating = true,
      lines = {
        { id = "voice_scar_ask", narr = "Kaltunk runs a thumb over a deep gouge in the wood.",
          text = "See that cut in the post? An orc your height swung his axe, clipped the wood and lost his grip. When Gornek asked where the axe had gone, the fool pointed straight up." },
      },
      choices = {
        { text = "I'd have moved. You're welcome to stand there admiring the throw.", next = "BACK",
          reply = "Good, and if you have the wind for it, shout a warning to the rest of us on your way past.",
          fx = { affinity = 1, trait = { cautious = 1 }, npcFlag = { set = { "kaltunk_scar", "kaltunk_scar_run" } } } },
        { text = "I'd tell Gornek the bird was farther off than I thought.", next = "BACK",
          reply = "Gornek will ask which bird. Think carefully, because he knows every vulture that circles this valley.",
          fx = { affinity = 1, trait = { witty = 1 }, npcFlag = { set = { "kaltunk_scar", "kaltunk_scar_claim" } } } },
        { text = "I'd catch it. I'll gladly show you.", next = "BACK",
          reply = "You'll show me with a stick. The last fool who said that still needs help lacing his boots.",
          fx = { affinity = -1, trait = { brave = 1 }, npcFlag = { set = { "kaltunk_scar", "kaltunk_scar_catch" } } } },
        { text = "I'd have checked the handle for grease before the first swing.", next = "BACK", when = { class = "WARRIOR" },
          reply = "Then check this one. We rub the heads with fat against the salt air and it runs in the heat.",
          fx = { affinity = 1, trait = { stern = 1 }, npcFlag = { set = { "kaltunk_scar", "kaltunk_scar_grip" } } } },
        { text = "[Back]", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "voice_scar_run", once = true, priority = 32, when = { npcFlagBefore = "kaltunk_scar_run" },
          text = "I told the new blood to follow your example. Half the line scattered before I even got to the axe." },
        { id = "voice_scar_claim", once = true, priority = 32, when = { npcFlagBefore = "kaltunk_scar_claim" },
          text = "Gornek says the vulture accepts your surrender. He took the trouble to send a feather down with the message." },
        { id = "voice_scar_catch", once = true, priority = 32, when = { npcFlagBefore = "kaltunk_scar_catch" },
          text = "I found a stick for you. I shaved the knots off so you can keep your teeth when you catch it." },
        { id = "voice_scar_grip", once = true, priority = 32, when = { npcFlagBefore = "kaltunk_scar_grip" },
          text = "I put your lesson first this morning. Six warriors wiped their hands on the seventh one's shirt." },
        { id = "h_dd_sarkoth", tags = { "news" }, when = { killed = { name = "Sarkoth" } },
          text = "Hana'zua is still telling anyone who'll listen how you went up to the plateau and finished Sarkoth. He's a proud troll, so if he's praising you to strangers, you must have done it properly." },
        { id = "h_dd_peons", when = { questDone = TODO_QUEST("Lazy Peons") },
          text = "Foreman Thazz'ril's peons are working again, and he says it was you who woke them up. I'll admit I've wanted to do that myself more than once." },
        { id = "h_alt_kin", tags = { "news" }, when = { alt = { kin = true } },
          text = "I'd swear I already sent you down to Gornek once, but that was {alt}, wasn't it? You two could be littermates, so go on down and give him his turn with you." },
        { id = "h_alt_far", tags = { "news" }, when = { alt = { notKin = true } },
          text = "A {altrace} came through here before you, {alt} by name, and I gave them the same speech I'm about to give you. They went on to do well, so listen this time and I won't have to repeat myself." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead paladin walks into the Valley of Trials. Someone greeted me once when I came out of the camps, so I'll greet you, glow and all." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Another priest, walking into the valley like everyone else. I'll send you to Gornek the same as the rest, but I'm glad you came." },
        { id = "h_default", key = true,
          text = "I'm Kaltunk, and every recruit who walks into this valley starts with me. I send you to Gornek in the Den, and he sends you to work." },
        { id = "h_place", tags = { "news" }, when = { questActive = TODO_QUEST("Your Place In The World") },
          text = "Gornek's in the Den, the cave just ahead. Tell him Kaltunk sent you, and stand up straight when you do." },
        { id = "h_dust", when = { metBefore = true }, text = "I came off a ship with nothing but my axe and Durotar's dust in my teeth, and that was enough. It's enough for you too." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "When I came off the ship there wasn't an orc among us who'd talk to the spirits, shaman, and now the Warchief sends your kind to me by the dozen." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "Durotar won't feel green or gentle to a druid, but the Den takes everyone, and Gornek will find work for you anyhow." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "Don't try your tricks on Gornek, rogue, because he catches every one, and he'll make you carry water for it." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "A mage, fresh to the Valley. You'll want Un'Thuwa, the mage trainer in Sen'jin Village, eventually, but every recruit starts with Gornek." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "Every warrior fresh in the valley thinks they'll lead a warband by the end of the week, and every one of you starts with boars." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "You'll walk alone for now, hunter, but the day will come when a beast walks with you, and you'll wonder how you managed without it." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "Fresh in the valley, and already there's sulphur on you. Gornek won't like it, and neither do I, but the Warchief says your sort can serve, so you'll serve." },
      },
      choices = {
        { text = "Kaltunk, are you measuring me against that post?", next = "voice_scar",
          when = { ["not"] = { npcFlag = "kaltunk_scar" } } },
        { text = "What do the older orcs want me to remember about humans?", next = "hu_view" },
        { text = "Hana'zua talks about Sarkoth a lot, does he?", next = "dd_sarkoth", when = { killed = { name = "Sarkoth" } } },
        { text = "Are there many priests among the recruits, Kaltunk?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "It must have been hard when the orcs had no shamans.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Will a druid find a place in the Den, Kaltunk?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "You look like you've come a long way to Durotar.", next = "came" },
        { text = "How much of me do you expect back from these trials?", next = "valley" },
        { text = "I doubt the Darkspear get the same welcome as orcs.", next = "troll", when = { race = "Troll" } },
        { text = "I was born in the camps too.", next = "campborn", when = { origin = "orc_camp_born" } },
        { text = "I wasn't sure the Horde had a place for rogues.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "The orcs here don't seem to trust the arcane.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "What makes boars the first lesson for warriors, Kaltunk?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "What should a new hunter tame first, Kaltunk?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Why won't Gornek like me, Kaltunk?", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Do I belong in the Valley of Trials, Kaltunk?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I'm on my way.", next = "END" },
      },
      again = {
        { id = "voice_scar_again", text = "You have my attention until the next pair of boots comes up that rise." },
        { id = "h_again", text = "Something else? Ask it quickly; there's more new blood coming up the road behind you." },
        { id = "h_again2", text = "Gornek can wait a moment, but that stays between us." },
      },
    },
    troll = {
      lines = {
        { id = "tr_default", text = "The same welcome, and the same boars, and the same Gornek shouting at you. Your people bled beside us on the crossing, troll, and nobody in this valley gets to forget it." },
        { id = "tr_sailed", when = { origin = "troll_sailed_with_thrall" },
          text = "You were on the ships with us? Then you've earned your welcome twice over, and if any orc in the Den says otherwise, send him to me." },
      },
      choices = {
        { text = "Then the Darkspear will earn it again.", next = "BACK", reply = "The valley will remember it. The Darkspear bled for Thrall on the Echo Isles, and no orc here forgets that.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "Welcomes are words. I'll trust the orcs who fight beside me.", next = "BACK", reply = "Then fight beside them, and they'll trust you back. Every grunt in this valley earned his trust the same way, troll.", fx = { align = { honor = -1 }, trait = { skeptical = 1 } } },
        { text = "You must have known some Darkspear on the crossing.", next = "troll_crossing" },
      },
    },
    troll_crossing = {
      lines = { { id = "tc_default", text = "One, a tall fellow who could gut a fish faster than I could draw breath. He's at Sen'jin now, I think. Ask Master Gadrin; he knows every troll who came ashore." } },
      choices = { { text = "I'll ask him.", next = "BACK" } },
    },
    campborn = {
      lines = { { id = "cb_default", text = "You know the smell of those pens, and you know why I stand at this gate. Somebody greeted me when the humans opened the doors, and I swore that every orc who came after would get the same, a name and a road." } },
      choices = { { text = "Thank you, Kaltunk.", next = "BACK", fx = { affinity = 3 } } },
    },
    valley = {
      lines = {
        { id = "v_default", key = true, text = "All of you, if you can manage it. You'll face boars, scorpids and the cultists in the northern caves. I want you back here with enough breath to tell the next recruit how you did it." },
        { id = "v_default_more", once = true, when = { heardLine = "kaltunk.v_default" },
          text = "I expect you back on your own feet. The boars will try to take you off them, the scorpids sting, and the cultists up north have worse things waiting in their caves." },
      },
      choices = { { text = "I will.", next = "BACK", fx = { affinity = 2, trait = { brave = 1 } } } },
    },
    came = {
      lines = {
        { id = "c_camps", text = "Out of the camps, like most of us, and then across the sea to this red land with the Warchief. I've been greeting new blood ever since, because somebody greeted me once, and I remember who." },
      },
      choices = { { text = "I'll remember you, then.", next = "END", fx = { affinity = 2 } } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Ask Gornek; I just point the way. Lok'tar, recruit." } },
    thrall = { { id = "tp_thrall", text = "The Warchief wants every new orc to start here, where the land tests you before the enemy does. So here I stand, greeting them, and I've not grown tired of it yet." } },
    internment = { { id = "tp_internment", text = "I came out of the camps with nothing, and somebody met me at the gate with water and bread. I don't remember his name, but I remember his face, and I try to be him." } },
    burning_legion = { { id = "tp_burning_legion", text = "The Burning Blade are in the caves to the north, and they still worship the demons who cursed us. Kill them, and you'll be doing the whole Horde a favour." } },
    darkspear = { { id = "tp_darkspear", text = "The trolls are our allies now, and you'll find them sharing the valley with you. Be polite, and they'll be polite back." } },
  },
}

P:NPC {
  key = "gornek", id = TODO_NPC("Gornek"), name = "Gornek",
  bible = "bibles/durotar.md", role = "soldier", tier = "major",
  communities = { "valley_of_trials" }, temper = { "hard" }, values = { "stern", "dutiful" },
  race = "Orc", likesTone = "blunt",
  notices = { "greenness", "class", "origin" },
  impression = {
    first = "The first lesson, to him, is getting back up.",
    third = "{name} met Gornek, the hard orc who runs the Den in the Valley of Trials and makes Horde out of whoever walks in.",
  },

  greetings = {
    { id = "g_den", text = "Stand up straight, recruit. The valley is watching you, and so am I." },
    { id = "g_back", when = { metBefore = true }, text = "You're back on your feet, and that's the first lesson. Most never learn it." },
    { id = "g_away", when = { away = 14 }, text = "Back after {away}, are you? You're still on your feet, so the lesson stuck." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You walked out of my Den a whelp and now you're carrying scars worth having. Don't let it go to your head, because the next lesson is harder." },
    { id = "g_word_intimidated", when = { word = "intimidated" }, text = "The recruits say you made someone in the valley back down. A hard stare is a good tool, but don't mistake it for strength." },
  },

  notice = {
    { id = "n_green", cat = "greenness", when = { maxLevel = 4 },
      text = "Soft hands, I see. That'll change, along with everything else soft about you, here." },
    { id = "n_warlock", cat = "class", when = { class = "WARLOCK" },
      text = "There's a stink of sulphur in my Den. The Burning Blade wear that smell in the caves north of here, so prove you aren't one of them." },
    { id = "n_frostwolf", cat = "origin", when = { origin = "orc_frostwolf" },
      text = "Frostwolf, by the fur on you and the way you sniff the wind. Your clan never drank the blood, so you'll be the only one in my Den who doesn't need the first lesson on what the old ways were." },
  },

  start = "hello",
  nodes = {
    dd_tiragarde = {
      lines = {
        { id = "dd_tir_default", text = "I heard, and I told the new recruits about it too, so they'd know what the Den turns out when it does its job. You came in here swinging at boars, and now the humans on our coast fear you. How did it feel to fight real soldiers?" },
      },
      choices = {
        { text = "It felt right. That's what the Den trained me for.", next = "BACK", reply = "The Den did its work, and so did you. Go on, and keep making me look good in front of Gar'Thok.", fx = { align = { order = 1 } } },
        { text = "Harder than boars, and not as clean as the Den taught.", next = "BACK", reply = "It's never clean, recruit, and anyone who tells you otherwise has never stood in a shield wall. You'll learn the rest the way we all did.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else, Gornek?", next = "BACK" },
      },
    },
    xalt_gornek = {
      lines = {
        { id = "xalt_gornek_default", text = "Hundreds come through the Den, and I forget most of them by the next moon. The one you mean did the work without complaining, so I remember them, and few recruits earn that." },
        { id = "xalt_gornek_kin", when = { alt = { kin = true } }, text = "{alt} grumbled about the scorpids the whole time but brought back every tail I asked for. If you're kin, I expect the same, and I'll be counting." },
      },
      choices = {
        { text = "Hard work is the only honest way to earn a place.", next = "BACK", reply = "That's right, and you'll go far for knowing it. Do the work, and I'll remember you too.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "There's always a quicker way, if you look for it.", next = "BACK", reply = "There usually is, and it usually bites you later. Do the work, recruit, or I'll find you more.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else, Gornek.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "It's made Horde of stranger things than you. The Silver Hand made orcs into prisoners, and the Valley makes prisoners' sons into warriors. If it can turn the Light into something that serves the Horde, then it's done its best work yet." } },
      choices = {
        { text = "Then I'll serve the Horde with the Light.", next = "BACK", reply = "Then the Valley's done its best work yet. Serve well, and I'll stop calling you new.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The Light serves no Horde. It serves me.", next = "BACK", reply = "The Light can serve you all it likes, but you serve the Horde in my Den. Don't forget it.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "The same as everyone, which is getting back up after you're knocked down, and helping the next one up after you. A priest who can do both will never want for friends in the Horde, though I'll still shout at you." } },
      choices = {
        { text = "Then I'll help the next one up, every time.", next = "BACK", reply = "Now you sound like the Horde. Frang will still shout, but he'll mean it kindly.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll get up myself. Others can manage on their own.", next = "BACK", reply = "And alone when you can't. Help the next one, recruit, and they'll help you.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Same work, different approach, because the Den doesn't care how you get it done. Kill what needs killing and bring back what I ask for, and nobody in the Valley will ask whether you did it in the open." },
      },
      choices = {
        { text = "Same work, done honestly. I'll not cut corners.", next = "BACK", reply = "I'll respect that. The last recruit who cut corners in this valley spent a week cleaning boar pens for it.", fx = { align = { honor = 1 } } },
        { text = "However it gets done, it gets done. That's all.", next = "BACK", reply = "That's the Den's way, and you'll fit in fine. Bring me what I asked for.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "That you can tell the spirits' voice from your own anger. The ones who drank Mannoroth's blood thought the power was theirs, and the whole Horde paid for their pride, so I'll be watching to see that you ask before you take." } },
      choices = {
        { text = "I'll ask the spirits humbly, and never simply take.", next = "BACK", reply = "Humbly, aye. That's the kind of shaman Thrall wants. Go and ask, and listen hard when they answer.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Power answers whoever is strong enough to grab it.", next = "BACK", reply = "Ner'zhul thought so too, and look where it got us. Ask first, shaman, or you'll learn the hard way.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "The same as it expects of anyone, which is that you work, you fight and you don't complain about the food. Druid or grunt, a recruit who does all three becomes Horde, and one who doesn't goes back the way they came." } },
      choices = {
        { text = "Then I'll work and fight like any other recruit.", next = "BACK", reply = "That's all I ask of you. Do the work, take the knocks, and you'll be Horde soon enough.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll serve the Horde, but in my own way, not the Den's.", next = "BACK", reply = "Your own way, then, but in my Den you do it the Den's way. Learn that first.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hu_view = {
      lines = {
        { id = "hum_v_default", text = "I make them the reason I shout at recruits. In the camps I watched strong orcs sit down in the mud and never get up again, and the humans only laughed and counted them, so in my Den you get back up." },
        { id = "hum_v_undead", when = { race = "Scourge" },
          text = "You were one of them once, and now you're in my Den, which is a joke the spirits must enjoy. In the camps I watched strong orcs sit in the mud and never get up, and your people counted them and laughed." },
      },
      choices = {
        { text = "That was the lethargy, wasn't it?", next = "hu_stance" },
        { text = "I'll get back up, Gornek. Always.", next = "BACK", reply = "Good, because that's the whole lesson, and I've no other. Now go and prove it on the scorpids.", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hu_stance = {
      lines = {
        { id = "hum_s_default", text = "The lethargy, and some still say the humans poisoned us with it, though I never believed that. We did it to ourselves with demon blood, and they were only too glad to keep us that way, which is a worse sin than poison." },
      },
      choices = {
        { text = "Then the shame is ours, and the strength must be too.", next = "BACK", reply = "Right answer, recruit. Don't wait for a human to free you, and don't wait for an orc either; get up yourself.", fx = { align = { light = 1 }, opinion = { humans = "mixed" } } },
        { text = "They kept us sick on purpose. I'll never forgive that.", next = "BACK", reply = "Nor should you, and nor do I. Keep that anger and turn it into strength, and leave the weeping for the elves.", fx = { align = { light = -1 }, opinion = { humans = "hate" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_tiragarde", tags = { "news" }, when = { questDone = TODO_QUEST("Vanquish the Betrayers") },
          text = "Gar'Thok's runner says one of my recruits helped clear the Kul Tirans out of Tiragarde Keep, and I'd wager my axe it was you. The Den made you, so don't shame it now that you've got a name." },
        { id = "h_alt_kin", tags = { "news" }, when = { alt = { kin = true } },
          text = "Another {altrace} with your face came through the Den, a {altclass} named {alt}, and I made them clear a whole nest of scorpids before I let them leave. If that's your kin, they'll have warned you I don't go easy." },
        { id = "h_alt_higher", tags = { "news" }, when = { alt = { higher = true } },
          text = "I still hear {alt}'s name now and then, the {altclass} I put to work in this valley before they went on to bigger things. Every recruit who makes something of themselves makes my job look easier." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin. The Valley makes Horde out of whatever walks in, and today that's you. Let's see how long it takes." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "The Den makes Horde out of whatever walks in, priest, and I'll be glad when what walks in can mend the rest of them." },
        { id = "h_default", key = true,
          text = "I'm Gornek, and I run the Den. The Valley of Trials makes Horde out of whatever walks in, though some days that takes longer than others." },
        { id = "h_weapons", tags = { "news" }, when = { questActive = TODO_QUEST("Wayward Weapons") },
          text = "Recruits keep dropping their training weapons out among the boars, and Kzan Thornslash, our weaponsmith, needs every one back. Go and pick up after your betters." },
        { id = "h_sarkoth", when = { questActive = TODO_QUEST("Sarkoth") },
          text = "Sarkoth, the big scorpid on the plateau, has been killing recruits for too long. If you've seen what he did to Hana'zua, you've seen why it ends with you." },
        { id = "h_parchment", when = { any = { { questActive = TODO_QUEST("Glyphic Parchment") }, { questActive = TODO_QUEST("Tainted Tablet") } } },
          text = "Your trainer left word for you. Read it, then go and find them. The Horde has a place for what you can do." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "The first lesson still holds for a shaman, because the spirits won't pick you up when you fall, so learn to get up yourself." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "The first lesson holds even for someone who can grow claws, druid, because a bear that can't get back up is only a rug." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "Every season I get a few rogues who think the Den's for warriors only, and every season they prove me wrong somewhere in the scrub." },
      },
      choices = {
        { text = "What was your own first trial, Gornek?", next = "go_own" },
        { text = "What do you make of humans, Gornek?", next = "hu_view" },
        { text = "I helped Gar'Thok at Tiragarde Keep, Gornek.", next = "dd_tiragarde", when = { questDone = TODO_QUEST("Vanquish the Betrayers") } },
        { text = "Someone close to me came through the Den, Gornek.", next = "xalt_gornek", when = { alt = true } },
        { text = "What does the Den expect from a priest, Gornek?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "What should a young shaman prove to you, Gornek?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "What does the Den expect of a druid, Gornek?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "What do I need to prove?", next = "prove" },
        { text = "What do the grunts say about the Forsaken?", next = "forsaken_op" },
        { text = "Teach me to fight, then. That's what I came for.", next = "warrior", when = { class = "WARRIOR" } },
        { text = "I'm no cultist, Gornek. What I hold answers to me.", next = "warlock", when = { class = "WARLOCK" } },
        { text = "An orc with a spellbook. Say what you're thinking.", next = "orcmage", when = { race = "Orc", class = "MAGE" } },
        { text = "My people hunted the jungles long before this valley.", next = "headhunter", when = { race = "Troll", class = "HUNTER" } },
        { text = "I'd guess a rogue gets different work than a warrior.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Can the Valley make Horde of a paladin, Gornek?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I'll get to work.", next = "END", fx = { affinity = 1, standing = { valley_of_trials = 1 } } },
      },
      again = {
        { id = "h_again", text = "Something else, recruit? Make it quick, because the boars aren't going to wait for you." },
        { id = "h_again2", text = "Speak. I'd rather hear it now than find out later you were too proud to ask." },
      },
    },
    go_own = {
      lines = {
        { id = "goo_default", narr = "He grunts, and for a moment his stern face softens into something like a grin.", text = "There was no valley for me, pup. I was born in a human camp. My first trial was stealing bread from a guard's table without being whipped for it. I failed. I tried again the next night, and the night after that." },
      },
      choices = {
        { text = "Did you ever succeed?", next = "go_ow_succeed" },
        { text = "How did you get out of the camp?", next = "go_ow_out" },
        { text = "The young here have it easy by comparison.", next = "go_ow_easy", fx = { align = { honor = -1 } } },
        { text = "Then you know why these trials matter.", next = "go_ow_matter", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    go_ow_succeed = {
      lines = {
        { id = "goos_default", text = "On the ninth night. I split the bread with the three orcs in my pen, and none of us got more than a mouthful. It was the best meal I ever had. A Horde is that: nine tries and a shared crust." },
      },
      choices = {
        { text = "That's a good lesson.", next = "BACK", reply = "Remember it when you've got a full belly and a friend who doesn't.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    go_ow_out = {
      lines = {
        { id = "gooo_default", text = "The Warchief came. Thrall and his Frostwolves broke the walls one night, and we ran out under the stars. I'd never seen so many. I stood there staring at the sky until a grunt kicked me to keep moving." },
      },
      choices = {
        { text = "That's a night to remember.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    go_ow_easy = {
      lines = {
        { id = "gooe_default", narr = "His eyes narrow.", text = "Easy? Good. That's what we bled for. I want every pup in this valley to grow up thinking a scorpid is the worst thing in the world. Let them stay that soft as long as the world allows." },
      },
      choices = {
        { text = "I didn't think of it that way.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    go_ow_matter = {
      lines = {
        { id = "goom_default", text = "Aye. The trial isn't about scorpids or boars. It's about getting up the ninth time. Anyone can fight. A true member of the Horde keeps fighting after he's lost." },
      },
      choices = {
        { text = "I'll remember that.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    warrior = {
      lines = {
        { id = "wa_default", text = "Before anyone else, you'll hear it from me: a warrior who swings first and thinks second dies in his first real fight, so you'll learn to take a blow on the shield before I let you near anything that bleeds." },
        { id = "wa_grunt", when = { origin = "orc_razor_hill_grunt" },
          text = "Razor Hill already has its eye on you, I hear. Good, but Gar'Thok won't want a grunt who falls over, so we start with standing up again." },
      },
      choices = {
        { text = "Shield before the blade? I'd have thought the reverse.", next = "warrior_why" },
        { text = "A good warrior ends the fight before it starts.", next = "BACK", reply = "Ending it before it starts is good, but you need to know how to take a hit first. Shield up.", fx = { align = { honor = -1 } } },
        { text = "I'll take the hits and stay standing.", next = "BACK", reply = "First lesson, and the hardest. The boars out there hit harder than I do, so stay on your feet.", fx = { affinity = 2, align = { honor = 1 } } },
      },
    },
    warrior_why = {
      lines = { { id = "ww_default", text = "In the camps the guards beat us until we stopped getting up, and the Warchief was the first one I saw who never stopped. Getting back up is the first lesson, and every warrior I train learns it before anything else." } },
      choices = { { text = "Then I'll learn it first.", next = "BACK", fx = { affinity = 2 } } },
    },
    warlock = {
      big = true,
      lines = {
        { id = "wl_default", text = "So every cultist in that coven told himself, right up until it started answering to something else. I watched orcs drink that fire once, and I'm still burying the ones it ruined." },
        { id = "wl_troll", when = { race = "Troll" },
          text = "A troll who whispers to demons, and that's new to me. The Darkspear had their witch doctors, but I never heard of one calling up imps, and I'd like to know who taught you." },
      },
      choices = {
        { text = "I'll use it against the Blade and nothing else.", next = "BACK", reply = "I'll be watching to make sure, every day you're in my valley.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Power is power. The Horde should use what it has.", next = "BACK", reply = "That's exactly what the old Shadow Council said, and I buried their victims. Watch yourself.", fx = { affinity = -2, align = { light = -1 } } },
        { text = "What did you see it do to them?", next = "warlock_saw" },
      },
    },
    warlock_saw = {
      lines = { { id = "ws_default", text = "Green eyes in faces I'd known all my life, and a hunger that never filled. Zureetha uses the same art you do and hates the Blade more than I do, so go and listen to her before you listen to them." } },
      choices = { { text = "I'll speak with Zureetha.", next = "BACK" } },
    },
    orcmage = {
      lines = {
        { id = "om_default", text = "I'm thinking our people already burned once for reaching after power we didn't understand. You'll get no trouble from me if you work hard, but the grunts will test you, so don't give them a reason." },
        { id = "om_primer", when = { origin = "orc_camp_primer" },
          text = "A human guard's primer, I heard, read by candle stub in the camps. Clever, and the grunts will hate that you learned it from them, so you'd better be good with it." },
      },
      choices = {
        { text = "It's a tool, like an axe. I'll prove it.", next = "BACK", reply = "Prove it, then, and I'll stop thinking about the old days. Work hard, and the grunts will come around.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let them test me. I'll do things my own way.", next = "BACK", reply = "Oh, they'll test you, and you'll learn something about the Horde from it. Your own way is fine, as long as it works.", fx = { align = { order = -1 } } },
      },
    },
    headhunter = {
      lines = { { id = "hh_default", text = "I've seen your people throw a spear, and I wouldn't want to be the boar. Kill clean out there and show these orc recruits how it's done, and they might stop complaining about trolls in the Den." } },
      choices = { { text = "They'll see.", next = "BACK", fx = { affinity = 2 } } },
    },
    forsaken_op = {
      lines = { { id = "fo_default", text = "Plenty, and most of it not fit for the Den. The Warchief says the Dark Lady's dead are Horde now, and some of my grunts won't spar with anything that smells of the grave, so tell me, recruit: would you stand shoulder to shoulder with one?" } },
      choices = {
        { text = "If they bleed for the Horde, they're Horde.", next = "fo_trust", fx = { affinity = 2, align = { order = 1 }, opinion = { forsaken = "trust" } } },
        { text = "The dead fight for the dead. I'd watch my back.", next = "fo_distrust", fx = { align = { order = -1 }, opinion = { forsaken = "distrust" } } },
        { text = "I'd stand with anyone who gets back up.", next = "fo_up", fx = { affinity = 2, opinion = { horde = "loyal" } } },
        { text = "I'll ask the Forsaken that, once I've met one.", next = "BACK" },
      },
    },
    fo_trust = {
      lines = { { id = "fot_default", text = "Good, then you can spar with the first one that comes through the Den, and show the others it doesn't rub off." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    fo_distrust = {
      lines = { { id = "fod_default", text = "Watch your back by all means, recruit, but watch it from the same side of the line as them. The Scourge won't care which of you it eats first." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    fo_up = {
      lines = { { id = "fou_default", text = "Ha! The dead got back up once already, so by that rule they're the best recruits I'll ever have. I'll tell the grunts you said it." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    prove = {
      big = true,
      lines = {
        { id = "p_default", text = "That you'll get back up. Strength comes later. Anyone can swing an axe; not everyone stands again after the first one hits them." },
      },
      choices = {
        { text = "I'll stand, and I won't run.", next = "BACK", reply = "Good, that's all the Den asks of anyone. Stand, and keep standing when the boars charge.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "I'd rather not get hit in the first place.", next = "BACK", reply = "So would everyone, recruit, but it doesn't work that way. You'll get hit, so learn to stand after.", fx = { align = { honor = -1 } } },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "Hm. I don't hear much of that from recruits, and I'll admit it's not unwelcome. Now put that respect into your work and we'll get along." },
        { id = "s2", text = "You know how to honor those who came before you, and that tells me someone raised you right. I'll remember it, recruit." },
      },
      fail = {
        { id = "f1", text = "Flattery won't get you out of the valley any faster, recruit. The scorpids don't care how sweetly you talk, and I care even less." },
        { id = "f2", text = "I've trained a hundred whelps, and the ones who licked my boots were always the first to run. Stop talking and go earn your place." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! A recruit with a tongue as sharp as that might just have the nerve to match it. I like a bit of fire, so long as you carry it into the fight." },
        { id = "s2", text = "You'd mock your own trainer, in your first days in the valley? Good, because the Horde has no use for the timid, and you're plainly not that." },
      },
      fail = {
        { id = "f1", text = "You've killed a few boars and now you think you can bare your teeth at me. Watch your mouth, recruit, or you'll be hauling water with the peons until you learn respect." },
        { id = "f2", text = "I was fighting for the Horde before you could lift an axe, and I'll not be laughed at by a green whelp. Do that again and we'll settle it in the dirt." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "Well. There's more in you than I took you for, recruit, and I don't say that lightly. You'll have no more hard words from me today." },
        { id = "s2", text = "I've seen that look on grunts twice your age, and it usually meant someone was about to bleed. All right, {class}, you've shown me you're no whelp." },
      },
      fail = {
        { id = "f1", text = "You think to frighten me, recruit, in my own valley? I've stared down ogres, and you're a long way short of an ogre." },
        { id = "f2", text = "Save that for the Burning Blade in their cave, because they're the ones who ought to fear you. I'm the one who decides whether you're fit to leave this valley." },
      },
    },
  },
  confides = {
    { id = "cnf_1", text = "Yarrog Baneshadow keeps to the deepest chamber of the cave north of the Den, and his imps stay with him, so clear the cultists by the entrance before you go any further." },
    { id = "cnf_2", text = "The scorpid Sarkoth hides up on the plateau and only comes out when there's fresh prey, so bring a boar carcass and wait." },
    { id = "cnf_3", text = "The peons in the Valley know where every cache of supplies is buried, because they're the ones who dig them, and they'll tell you if you're kind to them." },
  },
  blurts = {
    { id = "bl1", text = "The Burning Blade coven in the cave to the north answers to a warlock called Yarrog Baneshadow. Kill him, and the rest are just frightened cultists." },
    { id = "bl2", text = "There's a scorpid called Sarkoth up on the plateau that nearly killed Hana'zua, and nobody has gone back for it." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "Every time the Valley knocked you down, you got back up, and that's all I ever ask of a recruit. You've done more than that since." },
      { id = "rg_2", when = { fondness = "earned" }, text = "You came out of the Den green and made something of yourself without leaning on anyone. I've watched a lot of recruits, and you're one I'd send to the Warchief by name." },
      { id = "rg_3", when = { fondness = "tone" }, text = "You speak plain and you don't whine, which already makes you better than half the Den. Don't lose that." },
      { id = "rg_al", when = { alignment = { axis = "order", min = 30 } }, text = "You take orders and keep your gear clean and your word cleaner. Discipline like that keeps a Horde standing when the drums stop." },
    },
    confide = {
      { id = "cf_1", text = "I'm hard on the recruits because I buried too many who were coddled. The Valley of Trials is the gentlest thing they'll ever face, and most of them never believe me." },
      { id = "cf_2", text = "Every recruit who's passed through the Den goes on my tally. The ones who died on their first trip to the Barrens, I keep a second tally for, and I read it more often." },
    },
    trust = {
      { id = "tr_1", text = "Trust Zureetha and Galgar here in the Valley, and trust Gar'Thok in Razor Hill. They're hard, the same as me, and hard folk don't lie to recruits." },
      { id = "tr_2", text = "Don't trust any recruit who says he can handle a fight alone. That one gets the rest of his squad killed." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the Burning Blade coven in the cave to the north, and don't go in until you've cut down a few boars and know your own limits. Yarrog's imps go for the weak first." },
      { id = "wo_2", text = "Scorpids in the canyon sting worse when they're cornered, so give them room to run. A cornered scorpid will take you down with it." },
    },
    worries = {
      { id = "wy_1", text = "I worry the recruits think the war's over because the Warchief made peace. It's never over, it only takes a rest." },
      { id = "wy_2", text = "Every season I get more recruits and fewer veterans to train them. One day the Den will be run by grunts who never saw a real fight, and that worries me more than any cultist." },
    },
    hopes = {
      { id = "hp_1", text = "Someday, one of my recruits will stand at the Warchief's side. I'd tell the Den about it for the rest of my life." },
      { id = "hp_2", text = "Just once, I'd like to see the Valley of Trials quiet for a season, with no cultists in the caves and no scorpids in the canyon. Just recruits learning, and nobody dying." },
    },
    favor = {
      { id = "fv_1", text = "When you pass through the Valley, say a word to the green ones. They'll listen to a veteran who got out alive sooner than to an old grunt who never leaves the Den." },
      { id = "fv_2", text = "If you hear of a recruit from the Valley who fell in the Barrens, send me word. I'd rather know than wonder." },
    },
    friendship = {
      { id = "fr_1", text = "Friend's not a word I use with recruits, but you stopped being a recruit a long time ago. Aye, you're a friend." },
      { id = "fr_2", when = { fondness = { best = "earned" } }, text = "You proved yourself in the Valley and everywhere after. I'd trust you at my back, and I don't say that to many." },
    },
    never_told = {
      { id = "nt_1", text = "I hauled stone in the camps and never held a blade, and I picked up an axe for the first time the night Thrall broke us out. I've never told the recruits, because they'd stop believing I was born hard." },
      { id = "nt_2", text = "The first recruit I ever lost was a girl who reminded me of my sister, who died in the camps. I was too soft with her, and the Barrens took her anyway." },
    },
    grievance = {
      { id = "gv1", text = "You've been trouble since you crawled into my Den. Recruits are supposed to get easier to deal with, not harder." },
      { id = "gv_values", when = { grudge = "values" }, text = "You fight for yourself and no one else. The Horde doesn't need that kind, and the Den didn't make you that way." },
      { id = "gv_enemy", when = { grudge = "enemy" }, text = "You're Alliance, standing in the Valley where we raise our young. Don't ask me what my problem is." },
    },
    amends = {
      { id = "am1", text = "Go back out and kill what Zureetha and the others tell you to kill. Do it well and I'll stop frowning when I see you." },
      { id = "am_values", when = { grudge = "values" }, text = "Fight for someone besides yourself. That's the first thing the Den teaches, and you skipped it." },
    },
    spite = {
      { id = "sp1", text = "You never learned to get back up, whelp. One day you'll fall and stay down." },
      { id = "sp_values", when = { grudge = "values" }, text = "I think the Burning Blade would take you in a heartbeat, and you'd go with them." },
    },
    _gated = {
      { id = "gt1", text = "You've not earned that answer yet, recruit. Do the work I give you, and then we'll see what I tell you." },
      { id = "gt2", text = "That's not something I share with a whelp who's barely bloodied. Come back when the valley knows your name." },
    },
    knows = {
      { id = "tp_knows", text = "Recruits talk in the Den when they think I'm asleep, and I never am. Ask about these, and then listen." },
    },
    burning_blade = { { id = "tp_blade", text = "There are cultists in the coven to the north, calling up imps. Zureetha deals with them, and you'll help her." } },
    thrall = { { id = "tp_thrall", text = "The Warchief sends every new recruit to me, and he expects each of them to get back up. I've never let him down yet, and I don't intend to start with you." } },
    second_war = { { id = "tp_second_war", text = "I fought in the Second War, and I was in the camps after. The Den is better than either, though the recruits don't believe me." } },
    internment = { { id = "tp_internment", text = "The camps were a sickness of the spirit, not just the body, and many orcs never woke from it. Thrall woke us, and I will serve him until I fall." } },
    darkspear = { { id = "tp_darkspear", text = "The Darkspear came with Thrall from the islands, and they train with us here in the Den. Treat them as brothers, because the Warchief does." } },
    centaur = { { id = "tp_centaur", text = "The Kolkar are beyond the ridge, and you'll meet them soon enough. Learn here first, and learn it well, because the centaur won't wait for you." } },
    _none = { { id = "tp_none", text = "That's not your concern yet, recruit. Finish the valley first, and let your deeds do your asking." } },
  },
}

P:NPC {
  key = "zureetha", id = TODO_NPC("Zureetha Fargaze"), name = "Zureetha Fargaze",
  bible = "bibles/durotar.md", role = "questgiver", tier = "quest",
  communities = { "valley_of_trials" }, temper = { "watchful" }, values = { "sharp", "dutiful" },
  notices = { "class" },
  impression = {
    first = "Her contempt for cultists who want the old fire back is fierce.",
    third = "{name} met Zureetha Fargaze, who watches the Burning Blade's caves in the Valley of Trials and sends recruits to thin their ranks.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "The valley hasn't eaten you, then. Good. I'd trust you with what the Burning Blade are doing before I'd trust half the valley." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back already? Tell me what you saw out there, and be quick, because the cult does not wait while you dawdle." },
    { id = "g_blade", text = "The Burning Blade crawl out of their caves after dark, and last week they cut a peon's throat over a sack of cactus apples. Help me put a stop to it." },
    { id = "g_back", when = { metBefore = true }, text = "You've been north? Tell me what you saw, all of it." },
    { id = "g_bb_unfolding", when = { thread = { id = "burning_blade", state = "unfolding" } }, text = "Orgnil Soulscar sent word from Razor Hill that the cult's orders come written in a careful, educated hand, and I suspect it belongs to someone in Orgrimmar. Tell me what else you've seen." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, and the Blade has been busy in that time. Tell me you've seen something useful." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Someone in the valley went away furious after talking with you. I don't much care who you anger, so long as it isn't the people fighting the Blade." },
  },

  notice = {
    { id = "n_warlock", cat = "class", when = { class = "WARLOCK" },
      text = "The Blade will try to tempt you, the way they try with every one of us who walks this road. Say no, and keep saying it." },
  },

  start = "hello",
  nodes = {
    w2watch = {
      lines = { { id = "w2wt_default", text = "Since the Den was built, and the Blade moved in a month after, as if they'd been waiting for neighbours. I sleep in the day, in pieces, and I've learned the cultists' habits better than I know my own." } },
      choices = {
        { text = "What have you learned about them?", next = "w2watch2" },
        { text = "Sleeping in pieces sounds dreadful.", next = "BACK", reply = "Dreadful, yes, but a watchman who sleeps whole might not wake up at all." },
        { text = "I'd like to talk about something else, Zureetha.", next = "BACK" },
      },
    },
    w2watch2 = {
      lines = { { id = "w2wt2_default", text = "They're afraid, mostly. They change the guard too often, they light too many fires, and they argue in loud voices about who will be favoured when the old power returns. Frightened orcs are dangerous, but they make mistakes, and I count every one." } },
      choices = { { text = "Then their mistakes are yours.", next = "BACK" }, { text = "Can we turn to something else?", next = "BACK" } },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Every power is dangerous if you let it own you. The Burning Blade let the fel own them; the Silver Hand let the Light make them jailers. Don't let it own you, and point it at the caves to the north." } },
      choices = {
        { text = "I'll master it, and burn the cultists.", next = "BACK", reply = "Master it, then, and point it at the Blade. They taught half their imps to bite the ones who called them.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The Light owns me already. I'm glad of it.", next = "BACK", reply = "Then be glad, but watch it closely. Every warlock I've buried told me they were glad of it once.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Prayer alone won't, but a priest who keeps the recruits alive while they burn out the caves will do more than any prayer. I've watched too many young ones die in that smoke, so if you're going north, keep them breathing." } },
      choices = {
        { text = "Then I'll keep them breathing until the caves are clean.", next = "BACK", reply = "The young ones will be grateful, priest. Keep them breathing, and I'll handle the cultists.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The weak ones die in the smoke. That's the valley's way.", next = "BACK", reply = "I hate that way. Keep them breathing if you can, priest, because the valley needs every one.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Cultists, imps and Yarrog Baneshadow, if I'm right about who leads them, and I usually am. They chant over their fires and call imps in the dark, so go in with your blade ready, and don't let any of them finish a spell." } },
      choices = {
        { text = "I'll cut them down for the Horde's honour.", next = "BACK", reply = "The Horde will remember it. Cut them down before they finish their chants, or you'll be fighting their imps as well.", fx = { align = { honor = 1 } } },
        { text = "I'll take what they've hoarded and leave the rest.", next = "BACK", reply = "Then take it, but kill them first. Their hoard won't do you any good with an imp at your throat.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "I've missed where the imps go at night, mostly, because they slip out of the caves and come back with things in their claws. A tracker could follow them up the ridges and tell me if the Burning Blade have another way in, and that would be worth more to me than a dozen dead cultists." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "I've missed where the imps go at night, mostly, because they slip out of the caves and come back with things in their claws. Keep your {pet} quiet up on the ridge. Imps squeal at the smell of a beast, and then the whole cave knows you're there." },
      },
      choices = {
        { text = "I'll follow the imps and report back, nothing more.", next = "BACK", reply = "That's exactly what I need. Follow carefully, and come back alive.", fx = { align = { order = 1 } } },
        { text = "Why follow them? I'll kill them where they stand.", next = "BACK", reply = "Kill them, then, but the next imp will find another way. I need to know where they go.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Their numbers, and the name of whoever leads them, though I suspect it's Yarrog Baneshadow. Bring me what you learn, and don't start a fight you can't finish, because the imps in there swarm the careless." },
      },
      choices = {
        { text = "Numbers and a name. I'll report back carefully.", next = "BACK", reply = "Numbers and a name, that's all I need. Leave the killing to the ones I send after.", fx = { align = { order = 1 } } },
        { text = "I'll finish Yarrog myself if I get the chance.", next = "BACK", reply = "If you get the chance, take it, but don't go looking for it. Yarrog's dangerous.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "It could, because the Blade's imps burn just as well as anything else. I keep my own demons watching them too, though, so don't be surprised if I trust my own hand over yours when it counts." },
      },
      choices = {
        { text = "Fair. Together, we'll keep the Valley safe.", next = "BACK", reply = "Then we're agreed. Two hands are better than one, even if I trust my own more.", fx = { align = { honor = 1 } } },
        { text = "My hand will be the one that ends it.", next = "BACK", reply = "Then make sure it's the right one, and don't miss. I'll be watching.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "The scrub around the cave mouths has gone grey and brittle, and the beasts that drink from the pools there come out wrong. The Blade want the old fire back, and this is what it does to a land, so they're showing us exactly what they'd make of Durotar." } },
      choices = {
        { text = "They'll get a clean fight and a quick end, nothing crueller.", next = "BACK", reply = "Clean is enough, and more than they deserve. End them quickly.", fx = { align = { honor = 1 } } },
        { text = "Burn them out of those caves however it has to be done.", next = "BACK", reply = "However it has to be done, then. The land will thank you either way.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_alt_kin", tags = { "news" }, when = { alt = { kin = true } },
          text = "You've the same look about the eyes as {alt}, who went up into the Burning Blade's caves for me and came back smelling of brimstone. I hope you're as stubborn, because those cultists haven't gotten any friendlier." },
        { id = "h_alt_lock", tags = { "news" }, when = { alt = { class = "WARLOCK" } },
          text = "That {altclass} {alt} watched the Burning Blade's rituals a little too closely for my liking when they came through. I'll say to you what I said to them: study the fel if you must, but never let it study you back." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin. I watch cultists who want the old fire back, so I know a dangerous power when it walks in." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "The Burning Blade want the old fire back, priest, the one that nearly burned us down, and I'd like to see what your prayers make of that." },
        { id = "h_default", key = true,
          text = "I'm Zureetha Fargaze. The Burning Blade have taken the caves to the north and they're spilling into the valley, so I watch them, and I send recruits to thin them." },
        { id = "h_familiars", when = { questActive = TODO_QUEST("Vile Familiars") },
          text = "The Blade's pet imps swarm the north end of the valley. Kill them before they set the scrub alight." },
        { id = "h_medallion", tags = { "news" }, when = { questActive = TODO_QUEST("Burning Blade Medallion") },
          text = "Their leader in the coven wears a medallion. Bring it to me. I want to see whose mark is on it." },
        { id = "h_senjin", when = { questActive = TODO_QUEST("Report to Sen'jin Village") },
          text = "Your time in the valley is done. Go south to Sen'jin and find Master Gadrin, and try not to embarrass us." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "A rogue! Good, because the Burning Blade have sentries in the caves and I need someone who can get past them unseen." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "Your magic is a cleaner thing than the Blade's, mage, and I'll be glad of it beside me while we watch the caves." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "The Burning Blade in the caves to the north won't fall to watching, warrior, so you're exactly what I needed." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "Sharp eyes, I hope, hunter. I've watched those caves for days, and I could use someone who notices what I've missed." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "The Burning Blade's fel magic is souring the ground around those caves to the north, druid, and you'll feel it there, if your kind feel what they say they do." },
      },
      choices = {
        { text = "The fel sickness around the caves looks bad, Zureetha.", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Prayer can stand against the Burning Blade's fire, Zureetha.", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Who are the Burning Blade?", next = "blade" },
        { text = "You draw on the same power the Blade do, don't you?", next = "warlock", when = { class = "WARLOCK" } },
        { text = "The spirits here feel sick near those caves.", next = "shaman", when = { class = "SHAMAN" } },
        { text = "What do you need from inside the Blade's caves?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Could the arcane help you fight the Burning Blade?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "What waits in the Burning Blade caves, Zureetha?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "What have you missed in the caves, Zureetha?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Some say the Light is dangerous, Zureetha.", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "How long have you watched these caves?", next = "w2watch" },
        { text = "I'll go north.", next = "END" },
      },
      again = {
        { id = "h_again", text = "The imps are thicker after sundown, so be quick." },
        { id = "h_again2", text = "I'd rather you knew too much about the Blade than too little." },
      },
    },
    warlock = {
      big = true,
      lines = {
        { id = "wl_default", text = "The same power, yes, and that's exactly why I hate them. They've made every orc who touches the dark a suspect, and I'll spend my life proving a warlock can bind a demon without kneeling to it." },
        { id = "wl_cleft", when = { origin = "orc_cleft_initiate" },
          text = "You've been down to the Cleft of Shadow already? Then you've met the smiling ones there, and you'll know some of them miss the old fire far too much. Learn their spells, but keep your own counsel." },
        { id = "wl_troll", when = { race = "Troll", class = "WARLOCK" },
          text = "A Darkspear warlock, which the old orcs will find stranger than I do. If the voice you listen to isn't a loa, be very sure you know what it is before you answer it." },
      },
      choices = {
        { text = "A demon is a tool. I bind it, it serves, and that's all.", next = "warlock_bind" },
        { text = "I'll never kneel. You have my word.", next = "BACK", reply = "Few ever keep it. I'll hold you to that word.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Maybe the Blade understands something the rest of us fear.", next = "BACK", reply = "They understand that power is hungry, and they feed it with their own people. I saw what that did to the clans, and I'll not watch it again.", fx = { affinity = -2, align = { light = -1 } } },
      },
    },
    warlock_bind = {
      lines = { { id = "wb_default", text = "The first warlocks said so, back in Draenor, and they said it right up until the day they woke up serving. Bind it, yes, but never forget it's waiting for you to slip." } },
      choices = { { text = "I won't forget.", next = "BACK", fx = { affinity = 1 } } },
    },
    shaman = {
      lines = { { id = "sh_default", text = "They would be, with the Blade calling fel things up through the rock. Thrall's shamans are trying to heal this land, and the Blade are tearing holes in it, so every imp you kill is a stitch in the wound." } },
      choices = { { text = "Then I'll stitch it closed.", next = "BACK", fx = { affinity = 2 } } },
    },
    blade = {
      big = true,
      lines = {
        { id = "b_default", text = "Orcs who never let go of the old fire. The Warchief broke the demons' hold on us, and these fools want it back. I won't let them have it." },
      },
      choices = {
        { text = "Neither will I.", next = "BACK", reply = "Good, then we stand together. Go to the coven and burn them out.", fx = { affinity = 2, align = { light = 1 }, learn = { "burning_blade" } } },
        { text = "The old fire made the Horde strong, whatever it cost.", next = "END", reply = "Strong, and cursed, and enslaved. Get out of my sight, and pray I never find you in those caves.", fx = { align = { light = -1 }, learn = { "burning_blade" } } },
      },
    },
  },

  topics = {
    burning_blade = { { id = "tp_blade", text = "They hide in caves because they know what we'd do to them in daylight." } },
    burning_legion = { { id = "tp_burning_legion", text = "The Burning Blade wants the demons back, the same ones whose blood we drank, and who gave us fire for it. I'd sooner drink scorpid venom." } },
    thrall = { { id = "tp_thrall", text = "The Warchief cleansed us of the demon curse, and every cultist in those caves is spitting on his gift. I'll see them burned for that." } },
    dark_portal = { { id = "tp_dark_portal", text = "We came through the Dark Portal from a dying world, and the demons came with us, quietly. Some of them never left, and the Burning Blade are their children." } },
    _none = { { id = "tp_none", text = "That's past my knowing, but I know the Blade, so ask me about them." } },
  },
}

P:NPC {
  key = "thazzril", id = TODO_NPC("Foreman Thazz'ril"), name = "Foreman Thazz'ril",
  bible = "bibles/durotar.md", role = "worker", tier = "quest",
  communities = { "valley_of_trials" }, temper = { "exasperated" }, values = { "practical" },
  notices = { "idle", "lock_shadow" },
  impression = {
    first = "His peons' talent for napping exasperates and almost impresses him.",
    third = "{name} met Foreman Thazz'ril, who struggles to keep the sleepy peons of the Valley of Trials gathering lumber.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it be you, de one who stay awake! Come, come, mon, you be de best ting I see in dis camp all day." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "What you want, mon? If you not be workin', you be as useless to me as my peons, and dey at least be sleepin' quietly." },
    { id = "g_peon", text = "You! You not be a peon, are you? Good, mon, because I got plenty of those, and they all be asleep." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, the one who can stay awake. A rare sight in dis camp, mon." },
  },

  notice = {
    { id = "n_peon", cat = "idle", when = { race = "Orc", maxLevel = 3 },
      text = "Hmm. You got the look of someone who'd nap behind a lumber pile, mon. Prove me wrong." },
    { id = "n_peon_orc", cat = "idle", when = { resting = true },
      text = "You look rested, mon, and I don't trust it. Nobody in dis valley gets rested by honest means." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "Every one of my peons woke from his nap the moment you walked by, mon, which be a first. Maybe you stand near the lumber pile a while, and Thazz'ril finally get a day's work out of them." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Ha! I'd pay to see it, mon. But don't, because half of them were born to parents who remember the Light in the camps, and I'd have a riot instead of a nap. Just walk past and look holy, and they'll work out of nerves." } },
      choices = {
        { text = "I'll leave them in peace. They've earned rest.", next = "BACK", reply = "Ha! A kind one, by the loa, and the peons will love you for it. Walk soft past them.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A little fright will do them good.", next = "BACK", reply = "By the loa, I'd love to see it, but I'd lose a week of lumber. Go on, then, give them a little scare.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "If it gets them gathering lumber, you can pray over them all day. They'd sleep through it, mind, because I once watched one nap through a scorpid crawling up his back, and by the loa, I was almost proud of him." } },
      choices = {
        { text = "Let them rest, Foreman. Tired hands make poor work.", next = "BACK", reply = "Dat be peon talk, mon, but maybe you're right. Let them nap, and I'll shout later.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Work comes first. Wake them, and I'll pray after.", next = "BACK", reply = "Ha! Now we talk the same language, mon. Wake them, and pray all you like.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Bother them? The peons sleep through boar charges, which tells you everything. The beasts leave my workers alone because they're too dull to be worth biting, so the only thing that wakes them is me shouting, and even that's wearing off." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Bother them? The peons sleep through boar charges, mon, but your {pet} could make itself useful. One good snarl and half my lumber crew would be on their feet." },
      },
      choices = {
        { text = "Treat the peons kindly, Foreman, and they'll work harder.", next = "BACK", reply = "Kindly? I tried kindly, mon, and they slept through it. But maybe you have a gentler hand.", fx = { align = { honor = 1 } } },
        { text = "Set my beast on them, then. That'll teach them.", next = "BACK", reply = "By the loa, they'd sleep through a raptor, mon. Try it if you like, but I won't hold my breath.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "No, not much, because peons who are frightened work slower, and then they nap more to recover. Still, if you could conjure a little fresh water for them, it might help them stay awake." },
      },
      choices = {
        { text = "Water, then. No fires for the peons.", next = "BACK", reply = "That be a kindness, mon, and the peons will thank you, between naps. Water's good.", fx = { align = { light = 1 } } },
        { text = "A little fire would wake them. They'd thank me later.", next = "BACK", reply = "They'd thank you, sure, after they put out the fire. Water, mon, please.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Far more, because every peon grew up hearing about the fel and the old curse, and they can smell it on you. If you want them to work, keep that thing out of sight, and let them think about lumber instead of nightmares." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Far more, and you can see why, because every peon in the yard dropped his axe when your demon walked in. If you want them to work, get it out of sight and let them think about lumber instead of nightmares, or I'll be the one carrying the timber." },
      },
      choices = {
        { text = "Out of sight, then. I'll let them work.", next = "BACK", reply = "Good, mon, and they'll work better for it. Your little friend can sit by the fire and sulk.", fx = { align = { light = 1 } } },
        { text = "Fear makes them work faster than sleep does.", next = "BACK", reply = "Faster, maybe, but they'd never come back. Keep it out of sight, mon.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Hard, sure. But you not seen how deep these peons sleep, mon. I tried shouting and I tried the blackjack, and if the sky itself can't wake them I give up and let them have the lumber camp." } },
      choices = {
        { text = "Let them nap. Working peons to the bone helps no one.", next = "BACK", reply = "You got a soft heart, mon, and maybe that be the right way. Let them nap, then, and I'll pretend I didn't see.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'll save some thunder for them. They've earned a fright.", next = "BACK", reply = "Ha! Save some for me too, mon. If thunder can't wake them, nothin' can.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Hardly, because they spend more time asleep against the trees than chopping them, and the valley's barely noticed. But there's not much timber in Durotar, and if my peons ever wake up properly, somebody ought to plant some back." } },
      choices = {
        { text = "Lumber builds the Horde's walls. Keep them chopping.", next = "BACK", reply = "They'll chop, mon, eventually. Gornek wants his palisade, and the peons need a lot of shoutin' before they get it built.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let the trees be. Your peons might have the right idea.", next = "BACK", reply = "Ha! Maybe they do, mon, but the walls still need building. Plant some trees, if you like.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    voice_snore = {
      rotating = true,
      lines = {
        { id = "voice_snore_ask", narr = "Thazz'ril holds up a hand. The sound stops a heartbeat after the chopping does.",
          text = "One of my woodcutters is asleep behind that tree, mon. His brother's chopping enough for two, so I get my wood either way. Should I wake him?" },
      },
      choices = {
        { text = "Pay me for the snoring and I'll take the next turn.", next = "BACK",
          reply = "You got a fine opinion of your snore, mon. Let me hear it over two axes and a saw before we talk wages.",
          fx = { trait = { greedy = 1 }, npcFlag = { set = { "thazzril_snore", "thazzril_snore_deal" } } } },
        { text = "If the wood's coming in, let the brothers work it out.", next = "BACK",
          reply = "The pile is high enough, true. I'll mark it here and come back when the sun reaches the notch.",
          fx = { affinity = 1, trait = { kind = 1 }, npcFlag = { set = { "thazzril_snore", "thazzril_snore_share" } } } },
        { text = "Tell his brother to stop chopping. Let's hear the sleeper explain that snoring.", next = "BACK",
          reply = "Oh, you got a mean little mind. Stand by the stump where he can see your boots when he opens one eye.",
          fx = { affinity = 1, trait = { stern = 1 }, npcFlag = { set = { "thazzril_snore", "thazzril_snore_axe" } } } },
        { text = "Perhaps the tree wants a rest too. I'll ask it.", next = "BACK", when = { class = "SHAMAN" },
          reply = "Ask softly, shaman. I've got enough trouble without the whole grove hearing it can ask for a rest.",
          fx = { affinity = 1, trait = { pious = 1 }, npcFlag = { set = { "thazzril_snore", "thazzril_snore_spirit" } } } },
        { text = "[Back]", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "q_thazzril_ready", priority = 25, when = { questReady = TODO_QUEST("Lazy Peons") },
          text = "I can hear axes again. Did the peons give you any trouble?" },
        { id = "voice_snore_deal", once = true, priority = 32, when = { npcFlagBefore = "thazzril_snore_deal" },
          text = "The boys want to hear the snore I nearly paid for. I hope you've been practicing." },
        { id = "voice_snore_share", once = true, priority = 32, when = { npcFlagBefore = "thazzril_snore_share" },
          text = "Would you believe they change places every hour? I found the other brother asleep in exactly the same dent." },
        { id = "voice_snore_axe", once = true, priority = 32, when = { npcFlagBefore = "thazzril_snore_axe" },
          text = "He said the axe was tired. I've been waiting all day to tell you that, mon." },
        { id = "voice_snore_spirit", once = true, priority = 32, when = { npcFlagBefore = "thazzril_snore_spirit" },
          text = "I put my ear to that trunk after the boys went home. There's something humming down in the roots." },
        { id = "h_stew_runner", once = true, tags = { "news" }, priority = 100, when = { flag = "galgar_runner" },
          text = "That runner of mine came back with Galgar's pot, mon, and every axe in the valley fell quiet. Then the lad struck the pot with the spoon, and up they all came. I be keeping that spoon." },
        { id = "h_stew_pairs", once = true, tags = { "news" }, priority = 100, when = { flag = "galgar_pairs" },
          text = "I sent the first two off to Galgar and they came back for the next pair. All day they kept count for me, mon. Turns out a hungry peon can count better than his foreman." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead paladin! Perfect, mon. Maybe your glow wake my peons up, because nothing else has." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "You wouldn't happen to know a prayer for waking up lazy peons, would you, priest, because I've tried everything else." },
        { id = "h_default", key = true,
          text = "I be Foreman Thazz'ril of the Darkspear. My peons be meant to gather lumber, but mostly they gather naps." },
        { id = "h_lazy", tags = { "news" }, when = { questActive = TODO_QUEST("Lazy Peons"), ["not"] = { questReady = TODO_QUEST("Lazy Peons") } },
          text = "Take dis blackjack, mon. Find a sleeping peon, give him a tap, and watch him remember he got a job." },
        { id = "h_pick", when = { questActive = TODO_QUEST("Thazz'ril's Pick") },
          text = "I left my pick in the coven while I was surveying, and it's enchanted, so don't let those cultists keep it." },
        { id = "h_peons", when = { metBefore = true }, text = "I found three peons asleep in the mine cart this morning, mon, in the cart, while it was moving. Even a witch doctor couldn't hex a body that still, and I be almost impressed." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Can you call a little thunder over the lumber pile, shaman? The blackjack works, but a bolt out of a clear sky would keep my peons awake for a week." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "Can you make the trees grow faster, druid? Then my peons would have less to chop and less excuse to nap, though I doubt it would stop them trying." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "Could you wake up my peons with a spell, mage? A small fire, perhaps, or a cold breeze? I'm only half joking." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "Keep whatever's lurking behind you away from my peons; they're frightened enough of me already, and I need them awake, not trembling." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "A hunter, eh? If your beast could wake a sleeping peon, I'd hire it on the spot." },
      },
      choices = {
        { text = "They're working again. You might give them a longer break in this heat.", next = "BACK",
          when = { questReady = TODO_QUEST("Lazy Peons"), ["not"] = { npcFlag = "thazzril_report" } },
          reply = "Aye, I saw one of them fall asleep standing up. I'll let them rest in the shade when the next load comes in.",
          fx = { trait = { kind = 1 }, npcFlag = "thazzril_report" } },
        { text = "They're awake. One of them tried to tell me he was praying.", next = "BACK",
          when = { questReady = TODO_QUEST("Lazy Peons"), ["not"] = { npcFlag = "thazzril_report" } },
          reply = "That one again, mon? Ask him who he prays to and see how long it takes him to name a tree.",
          fx = { trait = { witty = 1 }, npcFlag = "thazzril_report" } },
        { text = "Foreman, I think that tree is snoring.", next = "voice_snore",
          when = { ["not"] = { npcFlag = "thazzril_snore" } } },
        { text = "Should I pray over your sleeping peons, Foreman?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "The spirits should be called for better things than peons.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Your peons might cut more than this valley can spare.", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "I've done worse for a little shade. Let them sleep.", next = "rest" },
        { text = "I know a few ways to wake a sleeper, Foreman.", next = "rogue", when = { class = "ROGUE" } },
        { text = "Want me to shout them awake instead?", next = "warrior", when = { class = "WARRIOR" } },
        { text = "Would you really want me to frighten your peons?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "The beasts here must bother your peons, Foreman.", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Do the peons fear me more than you, Foreman?", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Shall I wake your peons with the Light, Foreman?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "How far do they have to haul the next load?", next = "trees" },
        { text = "You were surveying near the Burning Blade's cave.", next = "survey" },
        { text = "You've a camp full of orcs and a troll in charge.", next = "foreman" },
        { text = "I'll let you get back to work, Foreman.", next = "END" },
      },
      again = {
        { id = "voice_snore_again", text = "Keep one eye on dat stump for me while we talk." },
        { id = "h_again", text = "Fast, mon, before another one of dem nods off." },
        { id = "h_again2", text = "You still be awake, mon, which puts you ahead of my whole crew. What else?" },
        { id = "h_again3", text = "Talk quick, I just heard a snore from behind de woodpile." },
      },
    },
    rogue = {
      lines = { { id = "ro_default", text = "Do you now? Then you'll know it's a tap you want, not a crack, because a peon who can't stand up can't haul lumber either. Show them some of that light touch your sort is famous for." } },
      choices = {
        { text = "Just a light tap, then. Understood.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Where's the fun in a light tap?", next = "BACK", fx = { affinity = -1, trait = { cruel = 1 } } },
      },
    },
    warrior = {
      lines = { { id = "wr_default", text = "I've tried shouting, and they sleep through it, and I've tried a war drum, and two of them used it as a pillow. Go and try your battle shout on them if you like, but bring the blackjack anyway." } },
      choices = { { text = "Ha. I'll bring both.", next = "BACK", fx = { affinity = 1 } } },
    },
    rest = {
      lines = {
        { id = "r_default", key = true, text = "I'd let them sleep till supper if Orgrimmar could wait that long for its walls, mon. I've got an order for lumber and a whole hillside of snoring." },
        { id = "r_default_more", once = true, when = { heardLine = "thazzril.r_default" },
          text = "Orgrimmar needs lumber for its walls, mon. Last time I let the crew rest, one of them made a pillow out of the order." },
      },
      choices = {
        { text = "What is all the lumber for?", next = "rest2" },
        { text = "Ha.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    rest2 = {
      lines = { { id = "r2_default", text = "For everything, mon. Orgrimmar be still half built, Razor Hill wants a new palisade, and every watchtower from here to de Southfury started as a pile my peons were supposed to cut. De Horde be a young nation, and young nations eat wood." } },
      choices = {
        { text = "And if the wood doesn't come?", next = "rest3" },
        { text = "I'd like to talk about something else, Foreman.", next = "BACK" },
      },
    },
    rest3 = {
      big = true,
      lines = { { id = "r3_default", text = "Den some grunt on some wall got a gap beside him where a timber should be, and one day somethin' comes through it. I don't tap my peons because I be cruel, mon, I tap dem because dat grunt can't." } },
      choices = {
        { text = "Then the blackjack is a kindness. Keep them working.", next = "BACK", reply = "A kindness with a lump on it, but yes, mon. You understand de job better dan most who laugh at it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Work got by the stick is poor work.", next = "BACK", reply = "Could be, mon, and I'd pay dem in honey if honey woke dem up. Bring me a better way and I throw de blackjack in de river.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    trees = {
      lines = { { id = "t_default", text = "Farther every week, and the overseers in Orgrimmar still want the same load by sundown. We cut what we can along the valley walls. The big orders go north to the Warsong in Ashenvale." } },
      choices = {
        { text = "Then why keep a lumber camp here at all?", next = "trees2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    trees2 = {
      lines = { { id = "t2_default", text = "Kaltunk gets de recruits and I get de peons, and I think he got de easier job. Peons need trainin' same as warriors, and better dey learn to swing an axe here, where de only thing dey can hurt be a dead tree." } },
      choices = { { text = "Can we turn to something else, Foreman?", next = "BACK" } },
    },
    survey = {
      lines = {
        { id = "sv_default", text = "I was lookin' for iron in de rock up dere, before de cultists moved in like rats. Now de Burnin' Blade got de cave and a good seam besides, and Zureetha Fargaze be sendin' recruits in to clear dem out a few at a time." },
        { id = "sv_done", when = { questDone = TODO_QUEST("Thazz'ril's Pick") }, text = "I was lookin' for iron up dere, and thanks to you I got my pick back to look again some day. De seam be still under dem cultists, mon, so I wait for Zureetha's recruits to finish what you started." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { learn = { "burning_blade" } } } },
    },
    foreman = {
      lines = { { id = "fm_default", text = "Dat be de Warchief's Horde for you, mon. De orc foremen kept fallin' asleep beside deir own crews, so somebody asked who in de Darkspear was too stubborn to nap, and every troll in Sen'jin pointed at me." } },
      choices = {
        { text = "The Horde is stronger for mixing its peoples.", next = "BACK", reply = "True enough, mon, even on de days my crew makes me doubt everything else.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Orcs should answer to orcs, and trolls to trolls.", next = "BACK", reply = "Den you go wake dem, mon, and I go home to de beach. No? I thought not.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    burning_blade = { { id = "tp_blade", text = "Dey took my surveyin' cave and dey kept my pick, mon. I don't know deir demons, and I don't want to, but I know thieves." } },
    warsong = { { id = "tp_warsong", text = "De Warsong cut more in a day in Ashenvale dan my crew cuts in a season. Dey also got night elves shootin' at dem, so I don't complain too loud." } },
    _none = { { id = "tp_none", text = "Don't ask me, mon; ask a peon, and wake him up first." } },
    thrall = { { id = "tp_thrall", text = "The Warchief says peons are the backbone of the Horde. I'd like to see him get them to stay awake." } },
    darkspear = { { id = "tp_darkspear", text = "The trolls work harder than my peons, and they don't even get paid. I don't tell my peons that, because they'd stop working entirely." } },
    second_war = { { id = "tp_second_war", text = "In the Second War, peons built the whole Horde from mud and wood. Now they build naps, and they're very good at it." } },
  },
}

P:NPC {
  key = "galgar", id = TODO_NPC("Galgar"), name = "Galgar",
  bible = "bibles/durotar.md", role = "worker", tier = "quest",
  communities = { "valley_of_trials" }, temper = { "longsuffering" }, values = { "practical", "generous" },
  notices = { "hunger", "lock_stones" },
  impression = {
    first = "Nobody thanks the cook, he says, until the pot is empty.",
    third = "{name} met Galgar, the long-suffering cook who feeds the recruits, grunts and peons of the Valley of Trials.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Here you are again! Sit down, I saved you a bowl from the good boar, and I'll even let you help with the pot." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back by my pot? It's not empty and I've no help coming, so either peel something or stand out of the way." },
    { id = "g_cook", text = "Hungry? Of course you are; everyone in this valley is hungry. The boar's a bit stringy, and I picked most of the scorpid out of it." },
    { id = "g_back", when = { metBefore = true }, text = "Here for seconds? Help me with thirds and we'll talk." },
  },

  notice = {
    { id = "n_cook", cat = "hunger", when = { profession = "Cooking" },
      text = "A cook! Then you know nobody thanks us, and everybody notices when we stop." },
    { id = "n_thin", cat = "hunger", when = { maxLevel = 3 },
      text = "You're all elbows, recruit. Sit down before Gornek sends you out, because I'll not have it said you fainted on an empty belly." },
    { id = "n_lock_stones", cat = "lock_stones", when = { class = "WARLOCK", carrying = { 5522, 13602, 13603, 1254, 13699, 13700, 13701 } },
      text = "That stone at your hip glows like coals, so keep it away from my pot. The last time a warlock leaned over the stew, it tasted of brimstone for a week." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "I'd feed anyone. The Silver Hand fed us in the camps, gruel and grudges both, and I swore my pot would never be like theirs. Eat or don't, but sit by the fire. That much nobody here will refuse you." } },
      choices = {
        { text = "I'll sit, and thank you for the kindness.", next = "BACK", reply = "You're welcome, and the stew is hot. Sit as long as you like.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll keep my distance. I'm not your guest.", next = "BACK", reply = "Suit yourself, but the fire's warm and the pot's full. The offer stands.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "They eat the same, but they complain less, which is a blessing of its own. The trolls always say a word over their bowls, and I've started saying one over the pot too, though I'd thank you not to tell Gornek." } },
      choices = {
        { text = "A blessing honours the food and the cook, Galgar.", next = "BACK", reply = "I'll keep saying it over every pot. Just don't tell Gornek I've gone soft.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Food is food. A prayer won't make it taste better.", next = "BACK", reply = "Maybe not, but it doesn't hurt either. Eat your stew, and stop complaining.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Scorpid meat, boar ribs and whatever the recruits bring back that isn't too charred to eat. A warrior who fights on an empty belly fights badly, so every one of Gornek's grunts gets a bowl before he goes out, whether he thanks me or not." } },
      choices = {
        { text = "Thank you for the meal, Galgar. It matters.", next = "BACK", reply = "You're welcome. Come back when you're hungry.", fx = { align = { honor = 1 } } },
        { text = "Cooks don't win battles. I'll eat what I find.", next = "BACK", reply = "They win warriors back. Eat what you find, but my bowl's always here.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Not a bit, because I've heard conjured bread tastes like nothing at all. Come and eat with the grunts sometime, and you'll learn more about the Horde over one bowl of stew than in a year of spells." },
      },
      choices = {
        { text = "I'll eat with the grunts. It's worth learning.", next = "BACK", reply = "You'll be glad you did. Sit with the grunts long enough, and they'll tell you who's worth trusting.", fx = { align = { honor = 1 } } },
        { text = "Conjured bread is fine. I'll eat alone.", next = "BACK", reply = "Suit yourself, but you're missing the best stew in the valley. Come anytime.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Hunger doesn't care what you are, so neither does my pot, and I feed everyone who walks into this Den. Just keep that little horror out of the kitchen, and I'll fill your bowl like anyone's." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I feed everyone who walks into this Den, because hunger doesn't care what you are, but your demon is already nosing toward my kitchen. Keep it back there by the door, and I'll fill your bowl like anyone's." },
      },
      choices = {
        { text = "Agreed. It stays away from your pot.", next = "BACK", reply = "We'll get along, then. Your little friend can lick the pot outside when the grunts are done.", fx = { align = { order = 1 } } },
        { text = "What's mine eats where it likes, cook.", next = "BACK", reply = "It eats outside, and you eat with it. My kitchen, my rules.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "My mother did, every night, until the camps took her pot and her fire both. I've got out of the habit, but now and then I toss a scrap of scorpid in the coals, and the fire's never once burned my stew." } },
      choices = {
        { text = "Keep feeding the fire, Galgar. The old ways were good ones.", next = "BACK", reply = "Every morning. I'm glad someone remembers. My mother would be pleased.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The fire burns for whoever cooks on it, not for offerings.", next = "BACK", reply = "My stew's never burned once, all the same. I'll keep feeding it.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Boar, when the recruits bring it back whole, and cactus apples when the season's kind, though it usually isn't. Durotar gives you what it gives you, and a cook who wanted better should have stayed somewhere greener." } },
      choices = {
        { text = "Make do with what Durotar gives. That's the Horde's way.", next = "BACK", reply = "Right, and the recruits are tougher for it. Durotar makes us strong.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Ask for better. The recruits deserve more than scorpid tail.", next = "BACK", reply = "Ask who, the cactus? I ask every season, and the land answers the same. Bring me better, and I'll cook it.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "They all try, and they all think I don't notice, but the cook always knows when the pot's lighter. Bring me cactus apples from the valley instead, and you can eat your fill without sneaking." },
      },
      choices = {
        { text = "I'll bring you the apples honestly, Galgar.", next = "BACK", reply = "Good, then you'll eat your fill and nobody sneaks behind my back. That's the best kind of meal.", fx = { align = { honor = 1 } } },
        { text = "A rogue who gets caught isn't much of a rogue.", next = "BACK", reply = "Ha! Then you're not much of one, because I caught you before you started. Bring the apples.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_peon_supper", once = true, tags = { "news" }, priority = 65,
          when = { faction = "Horde", questDone = TODO_QUEST("Galgar's Cactus Apple Surprise"),
            ["not"] = { any = { { flag = "galgar_runner" }, { flag = "galgar_pairs" } } } },
          text = "Look at those bowls by the fire. I set them out for the woodcutters at sundown, and by the time that lot gets here I'll be feeding them hot water." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead paladin. I don't suppose you eat, but nobody thanks the cook anyway, so I'll offer you scorpid tail and see what happens." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest at my fire! Bless the pot if you like; it could use the help, and so could the scorpid tails." },
        { id = "h_default", key = true,
          text = "I'm Galgar, and I feed the Den: recruits, grunts and peons alike. Nobody thanks the cook, but everybody notices when the pot's empty." },
        { id = "h_apples", tags = { "news" }, when = { questActive = TODO_QUEST("Galgar's Cactus Apple Surprise") },
          text = "I need cactus apples from the plants around the valley. It's an easy job, and I make it easy on purpose, because you'll get harder ones soon enough." },
        { id = "h_recipe", when = { metBefore = true }, text = "Scorpid tail, fried, with a pinch of cactus. Don't make that face; you'll be asking for it by next week." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "You know fire better than I do, shaman, so don't tell me how to cook with it, and I won't tell you how to call it." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "A druid at my fire! You'll know which roots out in the scrub are good to eat, I hope, because I'm running out of ways to cook scorpid tail." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "You can conjure your own bread, mage, I hear, so you won't be wanting my cooking. Your loss, because my scorpid tail is famous." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "Keep that little fire-spitter of yours away from my pot. The last one spat in my stew, and the grunts haven't forgiven me." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "You'll eat twice what a hunter does and complain half as much, warrior, which makes you my favourite kind of customer." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "A rogue, eh? Keep your fingers out of the pot, because I count every scorpid tail in it." },
      },
      choices = {
        { text = "Do the recruits eat better after a priest blesses the food?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "You should thank the fire spirits for your cookfire.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Do you ever cook anything that didn't have a stinger, Galgar?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Where did you learn to cook?", next = "cook" },
        { text = "What's the surprise?", next = "surprise", when = { any = { { questActive = TODO_QUEST("Galgar's Cactus Apple Surprise") }, { questDone = TODO_QUEST("Galgar's Cactus Apple Surprise") } } } },
        { text = "Have you got anything my pet would eat?", next = "pet", when = { class = "HUNTER", pet = { type = "Beast" } } },
        { text = "Tauren don't eat scorpid where I come from.", next = "tauren", when = { race = "Tauren" } },
        { text = "Do you mind that mages can conjure their own food?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "What do you feed the recruits, Galgar?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Would you still feed me, Galgar, knowing what follows me?", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Rogues must steal from your pot, Galgar.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Would you feed a paladin, Galgar?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "That pot looks older than half the recruits.", next = "pot" },
        { text = "Zlagk sells meat a few steps from your fire.", next = "zlagk" },
        { text = "The valley can't be an easy larder.", next = "larder" },
        { text = "Thanks, Galgar.", next = "END" },
      },
      again = {
        { id = "h_again", text = "Something else? Talk while I stir; the pot doesn't stop for anybody." },
        { id = "h_again2", text = "Still here? Then hand me that ladle and keep talking." },
        { id = "h_again3", text = "The stew wants another hour, and so do I." },
      },
    },
    pet = {
      lines = { { id = "pe_default", text = "{pet}, is it? Ha, I've got a whole bucket of boar scraps the recruits won't touch, and that one looks like it isn't fussy. Hunters' beasts are the only ones in this valley who've ever thanked me for a meal." } },
      choices = {
        { text = "A beast that's fed well fights well.", next = "BACK", fx = { affinity = 2 } },
        { text = "It hunts for itself. Keep the scraps.", next = "BACK" },
      },
    },
    tauren = {
      lines = { { id = "ta_default", text = "A tauren this far east! I hear your people eat mostly plains fowl and roots, so you'll find scorpid a bit crunchy. Give it a week, though, and you'll be asking for the tail like everyone else." } },
      choices = { { text = "I'll try one, but only one.", next = "BACK", fx = { affinity = 2 } } },
    },
    surprise = {
      lines = { { id = "s_default", text = "The surprise is that it tastes good. Nobody expects that from a cactus." } },
      choices = { { text = "...", next = "BACK", fx = { affinity = 1 } } },
    },
    cook = {
      lines = {
        { id = "c_camp", text = "In the camps, where you learn to make something out of nothing or you starve. Out here we've got scorpids, and that's not nothing; that's practically a feast." },
      },
      choices = {
        { text = "What did you cook with in the camps?", next = "cook2" },
        { text = "I'll try the scorpid.", next = "BACK", fx = { affinity = 2 } },
      },
    },
    cook2 = {
      lines = { { id = "c2_default", text = "Grain husks the guards threw out, rats when we could catch them, and once a boot, which I don't recommend. There were orcs beside me who had stopped caring whether they ate at all, and getting a bowl into their hands was the whole of my day." } },
      choices = {
        { text = "The lethargy took their hunger too?", next = "cook3" },
        { text = "I have another question for you, Galgar.", next = "BACK" },
      },
    },
    cook3 = {
      big = true,
      lines = { { id = "c3_default", text = "It took everything, and hunger was the last thing to go and the first to come back. When the Warchief broke the gates, the first sign any of us were waking was that somebody finally complained about my cooking, and I nearly wept." } },
      choices = {
        { text = "Then every complaint here is a kind of thanks.", next = "BACK", reply = "Ha! I've never thought of it so, and now I'll never hear them grumble the same way. Have a bowl, on the strength of that.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "They should be made to thank you properly.", next = "BACK", reply = "You can't make an orc thankful, and I'd not want the kind of thanks that's been ordered. Let them grumble and eat.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    pot = {
      lines = { { id = "po_default", text = "It is. That pot came over the sea with the fleet from Lordaeron, and it has fed orcs on three shores since. I've mended the handle twice and the bottom once, and Kzan Thornslash has orders to beat a new one out of scrap the day it finally cracks." } },
      choices = {
        { text = "How many does it feed in a day?", next = "pot2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    pot2 = {
      lines = { { id = "po2_default", text = "Forty on a quiet day, and more when Kaltunk gets a fresh lot through. The recruits eat first because they're going out, the grunts second because they've been out, and the peons last, though Thazz'ril's lot would eat first, middle and last if I let them." } },
      choices = { { text = "I have another question for you, Galgar.", next = "BACK" } },
    },
    zlagk = {
      lines = { { id = "zl_default", text = "Good cuts, too. Zlagk butchers what the recruits bring in and I stew what he can't sell, so between us nothing in this valley dies for nothing. He scowls at my scorpid, but he's never once left any in his bowl." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    larder = {
      lines = { { id = "la_default", text = "It's boar, scorpid and cactus, and after that it's whatever Duokna can get carted in from Razor Hill. I used to dream of the green fields we could see through the camp fence, and now I've a whole valley and not one apple that doesn't bite back." } },
      choices = {
        { text = "A hard land of your own beats a soft one behind a fence.", next = "BACK", reply = "Any day of the week. I'd not trade one cactus for every field I ever saw through that fence.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "The Horde could have taken better land than this.", next = "BACK", reply = "Could have, but the Warchief wanted land nobody would come to take back. Looking at Durotar, I'd say he found it.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    internment = { { id = "tp_internment", text = "I cooked in the camps with nothing, for people who wanted nothing. I'll take a valley of ungrateful recruits over that, any day you like." } },
    quilboar = { { id = "tp_quilboar", text = "The Razormane come down for the same cactus apples I want. I've sent more recruits to argue with them over fruit than Gornek has over land." } },
    _none = { { id = "tp_none", text = "Cooking, I know. Ask me about cactus apples." } },
    thrall = { { id = "tp_thrall", text = "The Warchief ate my scorpid stew once, and he said it was very filling. I've chosen to take that as praise." } },
    darkspear = { { id = "tp_darkspear", text = "The trolls eat anything, and I mean anything, and they always come back for seconds. I like a troll in my kitchen." } },
    centaur = { { id = "tp_centaur", text = "I've never cooked centaur, and I'm not about to start. Some meat is just too close to people." } },
  },
}

P:NPC {
  key = "kzan", id = TODO_NPC("Kzan Thornslash"), name = "Kzan Thornslash",
  bible = "bibles/durotar.md", role = "vendor", tier = "service",
  communities = { "valley_of_trials" }, temper = { "curt" }, values = { "practical" },
  notices = { "kit", "lock_armor" },
  impression = {
    first = "He is curt and charges for everything, but he knows his trade.",
    third = "{name} met Kzan Thornslash, the curt weaponsmith who keeps the recruits of the Valley of Trials armed.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "You. Good. Repairs today are on the house, this once." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Weapons or repairs. Pick one, pay, move along." },
    { id = "g_shop", text = "Weapons or repairs, so pick one, pay, and move along. And don't bleed on the grindstone, grunt; blood rusts it." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Look at the state of that. Hand it over, and no, I'm not doing it for free." },
    { id = "n_lock_armor", cat = "lock_armor", when = { class = "WARLOCK", aura = { 687, 696, 706, 1086, 11733, 11734, 11735 } },
      text = "That's a demon's hide you're wearing, and it's twitching like it wants to be somewhere else. Keep it away from my racks, because I've enough trouble with things walking off." },
  },

  start = "hello",
  nodes = {
    x4_source = {
      lines = {
        { id = "x4_source_1", text = "Razor Hill's forge, and the seconds Orgrimmar's smiths won't put on their own racks. A blade with a crooked guard still cuts boar, and a recruit can't tell the difference until he's sold enough hides to care." },
      },
      choices = {
        { text = "So you sell them the rejects.", next = "x4_source2" },
        { text = "A crooked guard still cuts. Fair enough.", next = "x4_source2" },
        { text = "I'll check my guard. Something else.", next = "BACK" },
      },
    },
    x4_source2 = {
      lines = {
        { id = "x4_source2_1", text = "I sell them what they can afford, which is different. When they come back from the Barrens with real coin, they can buy straight steel in the city and complain about my prices to someone else." },
      },
      choices = {
        { text = "That's honest, in its way.", next = "BACK", reply = "It's business. Honest is extra, and I don't charge for it." },
        { text = "You could warn them.", next = "BACK", reply = "I do. They never listen, because they want the axe." },
      },
    },
    x4_scrub = {
      lines = {
        { id = "x4_scrub_1", text = "Half of what they carry, and the peons find it when they clear the brush, and I buy it back from the peons for a copper and sell it to the next recruit for ten. The scorpids don't seem to mind either way." },
      },
      choices = {
        { text = "That's a tidy profit.", next = "BACK", reply = "Tidy enough, and nobody's complained yet, not even the scorpids." },
        { text = "Selling the same axe twice?", next = "x4_scrub2" },
        { text = "I'll hold on to mine. Something else.", next = "BACK" },
      },
    },
    x4_scrub2 = {
      lines = {
        { id = "x4_scrub2_1", text = "Three times, once. An axe I sold in spring came back to me by midsummer and went out again before the harvest. Tell me, recruit, how many weapons have you lost so far?" },
      },
      choices = {
        { text = "None. I take care of my steel.", next = "BACK", reply = "None? That's a first. Don't make a habit of it, or I'll go hungry.", fx = { trait = { cautious = 1 } } },
        { text = "One or two. Maybe three.", next = "BACK", reply = "Honest, at least. Check the scrub behind the Den before you buy another.", fx = { trait = { witty = 1 } } },
        { text = "That's none of your business.", next = "BACK", reply = "Everything you drop is my business, recruit.", fx = { trait = { reserved = 1 } } },
      },
    },
    w2wreck = {
      lines = { { id = "w2wk_default", text = "A practice axe with a scorpid still stuck to the head, alive, and the recruit holding it at arm's length asking whether I did repairs. I charged him for the axe and the scorpid both, and I sold the scorpid to Kagil for the plates." } },
      choices = {
        { text = "That's ruthless.", next = "w2wreck2" },
        { text = "Fair, all things considered.", next = "w2wreck2" },
        { text = "Let me take this another way, Kzan.", next = "BACK" },
      },
    },
    w2wreck2 = {
      lines = { { id = "w2wk2_default", text = "It's business, and it's the only way they learn to pull the blade out of what they hit. That recruit's in the Barrens now, and I hear he cleans his axe every single night, so the lesson took." } },
      choices = { { text = "An expensive lesson.", next = "BACK" }, { text = "I had something else on my mind.", next = "BACK" } },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "I arm anyone with coin. Plenty of recruits have dropped weapons in the scrub, and I suspect you'll drop yours too. The old grunts won't like seeing a paladin's hammer in the Valley, but they don't buy from me, so I don't care." } },
      choices = {
        { text = "I'll pay a fair price for a good hammer.", next = "BACK", reply = "A fair price buys a good hammer. I don't sell a bad one to anybody, not even the goblins.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Give me the cheapest one. I'll make it holy.", next = "BACK", reply = "Make it holy, sure, but it'll still break on the first scorpid. Pay a little more.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Everyone asks that, and the answer's no, because a discount for one is a discount for all. That said, a healer who's kept my customers alive has kept my trade alive, so I'll throw in a strap for your mace and call it even." } },
      choices = {
        { text = "A fair price is fair to everyone. I'll pay it.", next = "BACK", reply = "Good. You're welcome back at my stall any time, then.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Healers deserve better than your fair price, Kzan.", next = "BACK", reply = "Maybe they do, but I've a family in Orgrimmar to feed, and fair is all I can do.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Arrows, a spare bowstring and something sharp for when the boar gets past your beast, which it will. The recruits drop their weapons in the scrub all day long, but hunters lose arrows faster than anyone, so buy more than you think you'll need." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Arrows, a spare bowstring and something sharp for when the boar gets past your beast, which it will. Your {pet} keeps sniffing my crates. There's nothing to eat in there, I promise, unless it likes leather straps." },
      },
      choices = {
        { text = "I'll gather my arrows back. Waste helps no one.", next = "BACK", reply = "A careful hunter. You'll save more coin than the others, and you won't lose half your quiver in the cactus.", fx = { align = { order = 1 } } },
        { text = "Arrows are cheap. I'll shoot and move on.", next = "BACK", reply = "Every week back here, then, and I'll be glad of it. Shoot all you like.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "I'd say mages think about it less than the recruits do, which is saying something, because they don't think about weapons until they need them. Buy a staff, keep it close, and don't leave it in the scrub where the quilboar will chew it." },
      },
      choices = {
        { text = "A staff, kept close. I'll take your advice.", next = "BACK", reply = "Keep it close, then. Quilboar love to chew on staves, and you'll want it in your hands when they do.", fx = { align = { order = 1 } } },
        { text = "Spells are my weapon. A staff is decoration.", next = "BACK", reply = "Decoration until a boar reaches you, and then it's the best thing you own. Buy one anyway.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I sell to anyone the Den trusts, and Gornek's let you in, so you'll get the same price as anybody. Just keep those claws off my stock, because I've enough trouble with recruits dropping things." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I sell to anyone the Den trusts, and Gornek's let you in, so you'll get the same price as anybody. But your demon's had its face in my shelves since you walked up, and I've enough trouble with recruits dropping things without that thing knocking them over." },
      },
      choices = {
        { text = "Fair. I'll keep its claws to itself.", next = "BACK", reply = "Same price as anybody, then. Keep its claws off my anvil.", fx = { align = { order = 1 } } },
        { text = "What's mine does as it pleases, Kzan.", next = "BACK", reply = "It pays for anything it breaks, and so do you. Keep it away from my stock.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Often enough, because a mace that's been struck by its owner's lightning comes back to me blackened and cracked at the haft. I mend them, and then I tell the shaman to stop hitting things with the sky and the hammer at the same time." } },
      choices = {
        { text = "A good weapon deserves care. I'll be gentler with mine.", next = "BACK", reply = "Good, that means I'll be mending fewer cracked hafts, and you'll be swinging a straighter one.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Weapons break, Kzan, and that's what smiths are for.", next = "BACK", reply = "And I'll mend them, at my price. But a careful shaman visits my anvil a good deal less often.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "A staff across the snout buys you the moment you need, druid. The boars in this valley don't wait for you to finish changing shape, and if you lose it in the scrub like the recruits do, you'll be buying another, at the same price." } },
      choices = {
        { text = "Fair price for fair work. I'll pay it.", next = "BACK", reply = "That's all I ask. Keep it oiled and dry, and you won't need another for a long while.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll take one off a dead quilboar instead, and pay nothing.", next = "BACK", reply = "Off a quilboar? They don't give up their staves easily. Good luck.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead paladin. You'll want a hammer, I suppose, and you'll pay for it like everyone else." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "I'll sell you a mace, priest, and I'll charge you for it, because the Light or the loa don't pay my rent." },
        { id = "h_default", key = true,
          text = "I'm Kzan Thornslash, and I keep the recruits armed while they keep dropping their weapons in the scrub. One of those jobs is harder than the other." },
        { id = "h_weapons", tags = { "news" }, when = { questActive = TODO_QUEST("Wayward Weapons") },
          text = "Gornek sent you about the training weapons? Good. Bring me six and I'll mend them for the next lot of recruits." },
        { id = "h_edge", when = { metBefore = true }, text = "Let me see that blade. Still in one piece? Good. That means you're using the edge and not the flat." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman, and you'll want a mace, not one of those training axes the recruits keep losing. I'll sell you one, but you'll pay full price like everyone else." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "A druid. You'll want a staff, then, and you'll pay full price for it, claws or no claws." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "A mage in my shop. I'll not sell you an axe, because you'll drop it, so how about a staff?" },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "Your little friend's eyeing my blades. Tell it I'll sell to you, not to it." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "Keep your arrows in the quiver and your beast out of my stock, hunter, and we'll get along fine." },
      },
      choices = {
        { text = "A smith should keep the warriors armed.", next = "BACK", reply = "He should. That's my work.", fx = { align = { order = 1 } } },
        { text = "Smiths charge too much for repairs.", next = "BACK", reply = "Then fix it yourself.", fx = { align = { order = -1 } } },
        { text = "Do you ever give the healers a better price, Kzan?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Shamans can't bring you many weapons to mend.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "What good is a staff to a druid, Kzan?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "What should a warrior carry out of this valley?", next = "warrior", when = { class = "WARRIOR" } },
        { text = "Do you sell anything for a rogue's hand?", next = "rogue", when = { class = "ROGUE" } },
        { text = "I'd guess mages rarely drop their weapons.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "What does a hunter need from you, Kzan?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "I'd guess you don't sell freely to my sort.", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Would you arm a Forsaken paladin, Kzan?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "What's the worst state a training weapon has come back in?", next = "w2wreck" },
        { text = "Where do your weapons come from?", next = "x4_source" },
        { text = "Your recruits must drop a lot of gear out in the scrub.", next = "x4_scrub" },
        { text = "Back to the scrub, then.", next = "END" },
      },
      again = {
        { id = "h_again", text = "Anything else, grunt? Every word you spend here is a copper you haven't spent on that blunt blade of yours." },
      },
    },
    warrior = {
      lines = { { id = "wa_default", text = "Something heavy that you can keep swinging, and a shield if you've got the sense. Recruits all want a big axe, and then they drop it in the scrub because their arms gave out." } },
      choices = { { text = "Sense, then. I'll take a shield.", next = "BACK", fx = { affinity = 1 } } },
    },
    rogue = {
      lines = { { id = "ro_default", text = "Daggers, two of them, and keep them sharp, since you'll be striking where the armor isn't. I don't ask what you use them for, and I'd thank you not to tell me." } },
      choices = { { text = "Two daggers, then.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "If it's not a weapon, I don't sell it. Steel is the only thing an orc needs to bargain over." } },
    centaur = { { id = "tp_centaur", text = "Kolkar spears are long, so you'll want something that reaches. I've got a few, and they cost what they cost." } },
    thrall = { { id = "tp_thrall", text = "The Warchief's hammer is older than this valley, and it's never once been dropped in the scrub. Take a lesson from it." } },
    darkspear = { { id = "tp_darkspear", text = "The Darkspear buy my spears and then make them better with feathers and bone. I've stopped being offended, because they do look nicer." } },
  },
}
