-- Sen'jin Village: the Darkspear's shore, within sight of the isles they lost. Voice: bibles/durotar.md
local P = RPGDialogueAPI:Pack("rpgd.durotar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "gadrin", id = TODO_NPC("Master Gadrin"), name = "Master Gadrin",
  prejudice = { race = "Scourge", amount = 8, why = "Zalazane raises dead Darkspear as puppets on the Echo Isles; walking corpses are personal for him." },
  bible = "bibles/durotar.md", role = "priest", tier = "major",
  communities = { "senjin" }, temper = { "folksy" }, values = { "wise", "proud" },
  race = "Troll", likesTone = "polite",
  notices = { "race", "class", "origin" },
  impression = {
    first = "He taught Vol'jin and Zalazane both, and only one makes him proud.",
    third = "{name} met Master Gadrin at Sen'jin Village, the old Darkspear witch doctor who once taught both Vol'jin and Zalazane.",
  },

  greetings = {
    { id = "g_prej", when = { prejudiced = true }, text = "Ah, mon, you be one of the dead who walk. Gadrin be honest with you: Zalazane make our dead walk on the Echo Isles, and when Gadrin see a dead face moving, his old heart jump like a frightened lizard." },
    { id = "g_prej_over", when = { prejudiced = "overcome" }, text = "Come, come, sit. Gadrin been thinking about you, dead one, and he decide the loa sent you to teach an old troll something about walking dead who keep their own mind." },
    { id = "g_hut", text = "Come, come, Gadrin don't bite. Not anymore, anyway; the teeth be too old." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, you visit the old man again. Sit; the fire be warm." },
    { id = "g_away", when = { away = 14 }, text = "Ah, you been gone {away}, and the old man worried a little, though he won't tell you how much. Sit by the fire, mon." },
    { id = "g_away_long", when = { away = 60 }, text = "You been away {away}, mon, and Gadrin started to fear he lost another student. Sit, and let the old man have a look at you." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You got stronger since we last talk, mon, and Gadrin can see it in how you stand. A teacher likes that, even when it's not his teaching." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "The village say somebody caught you in a lie. Gadrin had a student once who lied with a smile, so forgive him if he watches your face a while." },
    { id = "g_apprentice", when = { origin = "troll_witch_doctor_apprentice" }, text = "Ah, the root-grinder! You still got the green under your nails, mon, and the old witch doctor you served still tell me you was the only apprentice who never let the pot boil over." },
  },

  notice = {
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear child! Let me look at you, so strong. You going to do the tribe proud, I can tell." },
    { id = "n_shaman", cat = "class", when = { class = { "SHAMAN", "PRIEST", "MAGE" } },
      text = "You got the spark, eh? Careful with it. I teach two boys with the spark once, and only one of them listen." },
    { id = "n_sailed", cat = "origin", when = { origin = "troll_sailed_with_thrall" },
      text = "You was on the boats when the Warchief come, eh? I see it in how you stand by the water, never with your back to it. Sen'jin swear our debt to the Horde that day, and you and me both hear him do it." },
  },

  start = "hello",
  nodes = {
    dd_deaths = {
      lines = {
        { id = "dd_de_default", text = "It changes everybody, mon, but slowly, like the tide on a rock. The spirit healers send you back, and the loa watch you come, and Bwonsamdi counts you every time you pass him by. He be patient, dat one, and he never forget a name." },
      },
      choices = {
        { text = "Let him count. I'll keep walking past him.", next = "BACK", reply = "Brave words, and I like dem, but say dem quieter. The loa of death hear better than he let on.", fx = { align = { order = -1 } } },
        { text = "I'll be more careful. I don't want him counting me.", next = "BACK", reply = "Good, because careful be how a troll gets old, and I be very old. Learn it from me now and save yourself the lesson later.", fx = { align = { order = 1 } } },
        { text = "Can we turn to something else, Master?", next = "BACK" },
      },
    },
    prej_gadrin = {
      big = true,
      lines = { { id = "prej_gadrin_default", text = "Gadrin do, and it shame him a little. Zalazane take our dead from the burning grounds, put his hex on them and send them walking against their own kin, and they don't know their own names no more. Gadrin know you not the same, but his eyes, they don't listen to his head so good." } },
      choices = {
        { text = "I'm no puppet. Nobody pulls my strings, old man.", next = "BACK", reply = "No, child, you aren't, and Gadrin be glad of it. Forgive an old man his fears, because they be earned on the burning grounds.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "I serve the Dark Lady. Her will is mine.", next = "BACK", reply = "Her will, eh? Then Gadrin pray she use it gentler than Zalazane use his. The loa watch all masters, child.", fx = { align = { order = 1 } } },
        { text = "I'll help you free them, if I can.", next = "prej_gadrin_calm", fx = { affinity = 1 } },
        { text = "Were any of Zalazane's dead people you knew?", next = "prej_gadrin_why" },
      },
    },
    prej_gadrin_why = {
      lines = { { id = "prej_gadrin_why_default", text = "Gadrin's sister's boy, mon, a good fisher with a crooked tusk. Gadrin see him on the Isles last year, standing in the surf with Zalazane's mark on him, and he looked right at Gadrin and didn't know him at all." } },
      choices = { { text = "I see. Let me answer you, then.", next = "prej_gadrin" }, { text = "I would rather hear about something else.", next = "BACK" } },
    },
    prej_gadrin_calm = {
      lines = { { id = "prej_gadrin_calm_default", text = "Ah, now that be a thing Gadrin didn't expect from a dead one. The loa got a sense of humour, mon, and Gadrin starting to like the joke." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    xcl_zf = {
      big = true,
      lines = { { id = "xcl_zf_default", text = "You see what Zalazane be wantin' to make of the Echo Isles. The Sandfury witch doctors drag their dead up to guard the walls and call it devotion, but a spirit pulled back into rotten flesh never be grateful for it. I teach that the dead deserve rest, and Zul'Farrak be a whole city that forget it." } },
      choices = {
        { text = "The dead deserve their rest, whoever raised them.", next = "BACK", reply = "Gadrin be glad to hear you say it. Rest be the last gift we give our dead, and Zalazane steal even that.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "If the dead can still fight, it's a waste not to use them.", next = "BACK", reply = "A waste, you say, like the dead be tools on a shelf. That be how Zalazane talk, child, before he fall.", fx = { align = { light = -1 } } },
        { text = "You must have known the Sandfury witch doctors.", next = "xcl_zf2" },
      },
    },
    xcl_zf2 = {
      lines = { { id = "xcl_zf2_default", text = "No, mon, and Gadrin be glad of it. The Darkspear and the Sandfury both learn the old voodoo, but they learn different lessons from it, and the Sandfury lesson be that power over the dead be power enough. That be the same lesson Zalazane learn, and look where it take him." } },
      choices = { { text = "Then I'll remember the right lesson, Master Gadrin.", next = "BACK" } },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Fear you? No, mon, but watch you, yes. Zalazane twist the dead on the Echo Isles into his slaves, and you be dead with a power he never touch. Maybe that make you safe, maybe not. The loa decide, and I listen." } },
      choices = {
        { text = "I'll prove I'm no one's slave, Master.", next = "BACK", reply = "Then prove it, child, and Gadrin will watch with hope instead of fear. The loa love a spirit that chooses itself.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I serve the Dark Lady and the Horde. Ask no more.", next = "BACK", reply = "Fair, child, and Gadrin will ask no more. But the loa ask what they like, and they don't need permission.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "He take what the loa give for healin' and turn it to bindin' his own people, mon. Now the Echo Isles be full of Darkspear with his hex on them, and I wake up some nights thinkin' I should have seen it in him when he was small." } },
      choices = {
        { text = "Then I'll use the loa's gifts as they were meant.", next = "BACK", reply = "That be what they were meant for, healing and helping, not binding. Bless you, child, and may the loa guide your hands.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Power given is power to use as you see fit.", next = "BACK", reply = "That be what Zalazane said, word for word, when he was young. Be careful, child, because the loa remember how you use their gifts.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Gently, if you can, and that be what a warrior find hardest. Zalazane's voodoo turn our own people against us, and when the hex break they wake up confused and ashamed, so knock them down if you must, but don't kill a troll who can still come home." } },
      choices = {
        { text = "I'll spare the hexed ones, Master Gadrin.", next = "BACK", reply = "Good, warrior, and the loa will thank you for every one. They be family under that hex, and they will wake.", fx = { align = { honor = 1 } } },
        { text = "A spear in my face is a spear. I'll do what I must.", next = "BACK", reply = "Gadrin understand, and he won't blame you for living. But try, warrior, try, because the hex break and they wake up.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Maybe, though Zalazane hides on the Echo Isles behind his voodoo and his hexed Darkspear, and they be our own people under the spell. Cut the witch doctor if you can reach him, but spare the hexed ones, because they be family still." },
      },
      choices = {
        { text = "I'll spare the hexed. They're Darkspear, after all.", next = "BACK", reply = "De loa see your kindness, child. Cut the witch doctor, and let the rest of them wake.", fx = { align = { light = 1 } } },
        { text = "In a fight, I can't stop to ask who's hexed.", next = "BACK", reply = "No, you can't, and Gadrin know it. Strike as you must, but strike the witch doctor first, and the rest might be saved.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "The spirits, yes, once Zalazane be dead and his voodoo with him. The trolls he twisted, I don't know, and I pray to the loa every night that I find out." } },
      choices = {
        { text = "Then save every troll you can.", next = "BACK", reply = "Gadrin will try, child, every one he can reach. The loa willing, some of them come home to Sen'jin.", fx = { align = { light = 1 } } },
        { text = "His slaves are lost. End them cleanly.", next = "BACK", reply = "Some be lost, child, but Gadrin will not give up on them yet. End them cleanly if you must, and pray for their spirits.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xorig_seacall = {
      lines = { { id = "xsc_default", text = "The old women know more than any orc far seer, though don't you tell the orcs I said it. Zalazane's poison be in the water now, so when you call the sea spirits, do they come gladly, or do they come sick?" } },
      choices = {
        { text = "They come sick, Master, and grieving.", next = "BACK", fx = { trait = { pious = 1 }, learn = { "echo_isles" } } },
        { text = "They come gladly. They want us home.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
      },
    },
    hu_view = {
      lines = {
        { id = "hum_v_default", text = "Gadrin make them loud, mon, and quick, and very sure of themselves for people who live no longer than a raptor. The Kul Tiran ships came to the Echo Isles with guns and drums, and Gadrin watched the young ones fall on the sand before Thrall came." },
        { id = "hum_v_troll", when = { race = "Troll" },
          text = "You heard Gadrin tell it at the fire, little one, but you hear it again. The Kul Tiran ships came to the isles with guns and drums, and Gadrin watched our young ones fall on the sand before Thrall came." },
      },
      choices = {
        { text = "Do the loa have anything to say about them?", next = "hu_stance" },
        { text = "The Amani fought humans long before that, didn't they?", next = "BACK", reply = "For a thousand years, Arathor against the forest trolls, and the Amani still sing about it. Darkspear be jungle folk, though, and we only met the humans when they came looking for us.", fx = { learn = { "humans" } } },
        { text = "Let's speak of something else, Master.", next = "BACK" },
      },
    },
    hu_stance = {
      lines = {
        { id = "hum_s_default", text = "Bwonsamdi say he take humans the same as trolls, and he never once complain about the taste. Gadrin hate the ones who shot his students, mon, but hate be a heavy bag for an old troll, so he only carry it on the bad days." },
      },
      choices = {
        { text = "Put the bag down, Master. You've carried it long enough.", next = "BACK", reply = "You sound like Vol'jin when he was small, telling his teacher what to do. Maybe you be right, and maybe Gadrin put it down tomorrow.", fx = { align = { light = 1 }, opinion = { humans = "mixed" }, affinity = 1 } },
        { text = "Carry it, and pass it on. The tribe should remember.", next = "BACK", reply = "The tribe remember, don't you worry, because Gadrin tell it at every fire. But remembering and hating be two different spirits, little one.", fx = { align = { light = -1 }, opinion = { humans = "hate" } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    voice_shell = {
      rotating = true,
      lines = {
        { id = "voice_shell_ask", narr = "Gadrin scratches a circle around a tiny striped shell with his heel.",
          text = "I leave it here when I go inside and find it at my door when I come out. Old Gadrin's got a visitor who won't show his face. How would you greet a guest like that?" },
      },
      choices = {
        { text = "I'd leave a scrap of fish and turn my back.", next = "BACK",
          reply = "A little tail of snapper ought to do. You turn around too, or we be standin' here till the moon comes up.",
          fx = { affinity = 1, trait = { generous = 1 }, npcFlag = { set = { "gadrin_shell", "gadrin_shell_meal" } } } },
        { text = "I'd sit in the doorway with a stick and wait.", next = "BACK",
          reply = "You can have my stick, but you got to promise old Gadrin one thing. Give the guest a chance to speak first.",
          fx = { trait = { skeptical = 1 }, npcFlag = { set = { "gadrin_shell", "gadrin_shell_watch" } } } },
        { text = "I'd say my own name first. It's his sand as much as mine.", next = "BACK",
          reply = "You got better manners than I had at your age. I've been telling him to go round the back.",
          fx = { affinity = 1, trait = { pious = 1 }, npcFlag = { set = { "gadrin_shell", "gadrin_shell_invite" } } } },
        { text = "My auntie sang for shy company. Do you know the one about the boat?", next = "BACK", when = { race = "Troll" },
          reply = "Which auntie, child? Half the Darkspear sing that boat safe home and the other half sink it for the sake of the rhyme.",
          fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "gadrin_shell", "gadrin_shell_song" } } } },
        { text = "[Back]", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "voice_shell_meal", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "gadrin_shell_meal" },
          text = "A crab no bigger than my thumb dragged that fish halfway to the door. Had to help him over the sill." },
        { id = "voice_shell_watch", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "gadrin_shell_watch" },
          text = "I sat up half the night for a crab. He took hold of my stick and wouldn't give it back." },
        { id = "voice_shell_invite", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "gadrin_shell_invite" },
          text = "The little fellow came out of his shell when I gave my name. I never did learn how a crab says his." },
        { id = "voice_shell_song", once = true, tags = { "news" }, priority = 90, when = { npcFlagBefore = "gadrin_shell_song" },
          text = "I sang the long verse and a little crab came walkin' out. Seems he belongs to the half that sinks the boat." },
        { id = "h_dd_drowned", when = { deathCause = "drowning" },
          text = "You come back to me smellin' of brine, and I know dat look on a face, mon. The water between here and the Echo Isles takes more Darkspear than Zalazane ever did, so don't you try to swim it again without your breath." },
        { id = "h_dd_deaths", when = { deaths = { min = 8 } },
          text = "The spirit healers know your face by now, I think, and so do I. Every death leaves a little cold in a body, and you be carryin' plenty of it, so sit by my fire a while." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead one wieldin' the Light. I teach witch doctors, and I tell them always to watch the dead careful. You be the strangest dead I ever see." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "You be a priest I didn't teach, mon. That be good, because the last few I taught don't make me proud." },
        { id = "h_default", key = true,
          text = "I be Master Gadrin, and I teach the Darkspear witch doctors. I teach Vol'jin once, and Zalazane, and one of them I be proud of." },
        { id = "h_op_sylv", when = { opinion = { topic = "sylvanas", stance = "distrust" } },
          text = "Vol'jin tell me you watch the Dark Lady the way he do. Good, child, because the dead that walk on their own make old Gadrin's bones itch." },
        { id = "h_skull", when = { questActive = TODO_QUEST("Minshina's Skull") },
          text = "Minshina be a Darkspear witch doctor long gone, and her skull sit on the isles in Zalazane's hands. Bring it home to me, because she deserve better." },
        { id = "h_cl_zf", tags = { "news" }, when = { cleared = "Zul'Farrak", faction = "Horde" }, text = "You been to Zul'Farrak and back, eh? The Sandfury be cousins of a sort, mon, but cousins who raise their own dead to guard the gates, so Gadrin won't weep for them." },
        { id = "h_zalazane", tags = { "news" }, when = { questActive = TODO_QUEST("Zalazane") },
          text = "Zalazane be my student once, and now he be the shame of my years. End him, and maybe this old man sleep through the night." },
        { id = "h_hexed_resolved", tags = { "news" }, when = { thread = { id = "darkspear_isles", state = "resolved" } },
          text = "Vol'jin send word that the hexed be Darkspear still, and now the village say their names at the fire every night. Gadrin know some of those names from the lessons, child, and he be glad to say them aloud again." },
        { id = "h_hexed_soured", when = { thread = { id = "darkspear_isles", state = "soured" } },
          text = "Vol'jin tell the warriors to strike the hexed without lookin' at their faces, and he tell Gadrin it was a stranger's counsel. The old man don't ask whose, but he think he can guess." },
        { id = "h_orgnil", when = { questActive = TODO_QUEST("Report to Orgnil") },
          text = "Orgnil in Razor Hill need strong arms against the Burning Blade. Go to him, and tell him Gadrin say you be useful." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "A druid come to Sen'jin! The loa of the islands and your Earth Mother be old friends, I think, but Zalazane be twisting the spirits on the Echo Isles so bad that they barely know each other now." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "You move quiet as a raptor in the grass, mon. Zalazane's hexed ones never hear you coming, I bet." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "Good, a warrior, mon, because the hexed Darkspear on the Echo Isles still swing their spears, even when Zalazane be the one pullin' the strings." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Hexed", min = 20 } }, text = "Fewer of the hexed trolls stagger about the Echo Isles now, and my people say a stranger been givin' them rest. Zalazane gonna feel dat, and he won't like it, no." },
        { id = "h_echo", when = { origin = "troll_echo_isles" }, text = "You born on the isles, child, I remember, and you cry the whole way across the water when we leave. Now you come back with a weapon on your back, and Gadrin think maybe the isles be crying for you instead." },
      },
      choices = {
        { text = "You keep putting that shell back in the sand.", next = "voice_shell",
          when = { ["not"] = { npcFlag = "gadrin_shell" } } },
        { text = "What do you make of humans, Master Gadrin?", next = "hu_view" },
        { text = "I've died more than once, Master. Does it change me?", next = "dd_deaths", when = { deaths = { min = 8 } } },
        { text = "You look at me the way you'd look at Zalazane's puppets.", next = "prej_gadrin", when = { prejudiced = true } },
        { text = "What did Zalazane do with the loa's gifts, Master Gadrin?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Can Zalazane's corruption be undone, Master Gadrin?", next = "druid_q", when = { class = "DRUID" } },
        { text = "What did you leave behind on the Echo Isles, Master?", next = "isles" },
        { text = "Was Vol'jin any easier to teach than I am?", next = "voljin" },
        { text = "What do the Darkspear remember of the night elves?", next = "kaldorei" },
        { text = "The loa been talking to me again, Master. Loudly.", next = "xloa", when = { origin = "troll_loa_speaker" } },
        { text = "What does the loa want from me, Master? I never asked.", next = "xwant", when = { origin = "troll_witch_doctor_apprentice" } },
        { text = "I hear a voice, Master, and it isn't a loa.", next = "warlock", when = { race = "Troll", class = "WARLOCK" } },
        { text = "The spirits answer me now. Teach me to listen better.", next = "shaman", when = { class = "SHAMAN" } },
        { text = "I studied the arcane, Master. Is that so strange?", next = "mage", when = { race = "Troll", class = "MAGE" } },
        { text = "I hunt heads for the tribe, the old way.", next = "headhunter", when = { race = "Troll", class = "HUNTER" } },
        { text = "A rogue could help you against Zalazane.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "How do I fight the hexed Darkspear, Master Gadrin?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Should a troll fear a Forsaken paladin, Master?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I've been to the heart of Zul'Farrak, Master Gadrin.", next = "xcl_zf", when = { cleared = "Zul'Farrak", faction = "Horde" } },
        { text = "The old women on the shore taught me to call the sea, Master.", next = "xorig_seacall", when = { origin = "troll_sea_spirit_caller" } },
        { text = "Thank you, Master.", next = "END" },
      },
      again = {
        { id = "voice_shell_again", text = "Sit upwind of the smoke, child. I need to see your face." },
        { id = "h_again", text = "Old Gadrin got nothin' but time and a warm fire, child." },
        { id = "h_again2", text = "Questions keep dis old head from rustin'." },
      },
    },
    kaldorei = {
      lines = {
        { id = "kd_default", text = "Oh, dey remember, child, more dan they remember of us, and that be saying something. Before the world broke, the troll empires ruled from Zul'Aman to the Gurubashi jungles, and the young kaldorei with their magic and their moon pushed against us for land, and the old songs still name them." },
        { id = "kd_tauren", when = { race = "Tauren" },
          text = "Your people walked beside them once, child, so you hear a kinder song than Gadrin does. Ours be older, from when the troll empires ruled and the young kaldorei pushed against us with their magic and their moon." },
        { id = "kd_orc", when = { race = "Orc" },
          text = "You orcs got your grudge with them from Grom's axe, child, and that be only a few winters old. Ours be from before the world broke, when the troll empires ruled and the young kaldorei pushed against us for land." },
      },
      choices = {
        { text = "What do the old songs say of them?", next = "kaldorei_songs" },
        { text = "That was ten thousand years ago, Master.", next = "kaldorei_long" },
        { text = "I had something else on my mind, Master.", next = "BACK" },
      },
    },
    kaldorei_songs = {
      lines = {
        { id = "ks_default", text = "Dey say the elves drank from a well of magic until it drank them back, and when it broke, it broke the whole world with it. The trolls lost land to the sea that night same as the elves did, and the elves still walk about like it be somebody else's fault." },
      },
      choices = {
        { text = "Their pride broke the world. They should answer for it.", next = "BACK", reply = "Gadrin think so too, on his sour days. But careful, child, because a grudge carried too long get heavier than the spear you carry with it.", fx = { align = { light = -1 }, opinion = { night_elves = "responsible" } } },
        { text = "They lost as much as anyone. Grief isn't a debt.", next = "BACK", reply = "A gentle answer, and the loa like gentle answers more than old Gadrin does. Maybe you be right, child, and maybe the elves need to hear it from a troll someday.", fx = { align = { light = 1 }, opinion = { night_elves = "mixed" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    kaldorei_long = {
      lines = {
        { id = "kl_default", text = "For you, child, not for a kaldorei. They live long enough to remember their grandfathers' wars with their own eyes, so they never forget a troll, and Gadrin tell you to remember them back, because a people that forget their old enemies get surprised by them." },
      },
      choices = {
        { text = "Old grudges make new wars. I'll judge them fresh.", next = "BACK", reply = "Fresh eyes be a gift, child, and Vol'jin had them too at your age. Keep them open, though, because the elves won't judge you fresh.", fx = { align = { honor = 1 } } },
        { text = "I'll remember, Master. Trolls don't forget.", next = "BACK", reply = "Good, child. Remember them, and remember Zalazane too, because Gadrin learned that the enemy you forget be the one who hurt you worst.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    warlock = {
      big = true,
      lines = {
        { id = "wl_default", text = "Ah, child, sit down, because now I be afraid for you. Zalazane hear a voice that wasn't a loa too, and he tell me it was only power, and look at the isles now." },
        { id = "wl_other", when = { origin = "troll_other_voice" },
          text = "You hear it since you was small, eh? Zalazane too, and I tell him it be nothing. I don't make that mistake twice, so you tell me every time it speak." },
      },
      choices = {
        { text = "I'm not Zalazane. I command it, not the other way.", next = "warlock_command" },
        { text = "Then I'll come to you whenever it speaks.", next = "BACK", reply = "Good, child, and come often, because that voice be patient. Gadrin will listen, and the loa will listen too.", fx = { affinity = 3, align = { light = 1 } } },
        { text = "The power's mine to use, Master, voice or no voice.", next = "BACK", reply = "That be what he said, child, those exact words. Come back to Gadrin before it be too late to come back at all.", fx = { affinity = -2, align = { light = -1 } } },
      },
    },
    warlock_command = {
      lines = { { id = "wc_default", text = "He say that too, in this same hut, sitting where you sit. I believe you mean it, child, and I believe he meant it, and that be what keep me up at night." } },
      choices = { { text = "Then watch me, Master. I'll prove it.", next = "BACK", fx = { affinity = 1 } } },
    },
    shaman = {
      lines = {
        { id = "sh_default", text = "Good, good! The Warchief bring the old ways back to the orcs, and now they come back to us too. You listen to the water first, because on this shore the sea always talk loudest." },
        { id = "sh_orc", when = { race = "Orc" },
          text = "An orc shaman, coming to an old troll for listening lessons, eh? The Warchief's teachers be good, but the sea here, it speak troll, and I translate." },
      },
      choices = {
        { text = "What does the sea say about the isles?", next = "shaman_sea" },
        { text = "I'll listen to the water.", next = "BACK", fx = { affinity = 2 } },
      },
    },
    shaman_sea = {
      lines = { { id = "ss_default", text = "It say the isles be sick, and the sickness spread a little every tide. Zalazane's magic poison the water spirits too, so a shaman who help free the isles heal more than the Darkspear." } },
      choices = { { text = "Then I'll help free them.", next = "BACK", fx = { affinity = 2, learn = { "echo_isles" } } } },
    },
    mage = {
      lines = { { id = "ma_default", text = "Strange? A little, yes, because the Darkspear got the loa and the witch doctors and never need human books. But a sharp mind be a sharp mind, and Zalazane prove a witch doctor can go wrong too, so I judge the student and not the school." } },
      choices = {
        { text = "The tribe needs every kind of power it can get.", next = "BACK", reply = "Vol'jin say the same, child. Learn your books, and bring what you learn home to the tribe.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I'll keep the old ways close, beside the new.", next = "BACK", reply = "That be wisdom, child, more than most young ones have. The loa will watch over you, books and all.", fx = { affinity = 2, align = { order = 1 } } },
      },
    },
    headhunter = {
      lines = { { id = "hd_default", text = "The old way, eh? That be good to hear, child, so bring the tribe's enemies down clean and give their spirits to the loa proper, and never take a head for pride, because that be how a hunter turns into something else." } },
      choices = { { text = "Clean, and never for pride.", next = "BACK", reply = "The loa will be pleased with you, child. Go out clean, and come home clean to Sen'jin.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "A head taken for pride still scares the enemy.", next = "BACK", reply = "It scares them, ya, but it scares the hunter's spirit too, after a while. Be careful, child, because pride be a hungry loa.", fx = { align = { honor = -1 } } } },
    },
    isles = {
      big = true,
      lines = {
        { id = "i_default", key = true, text = "My home, child, and people I knew by name. Zalazane used his magic to take their minds from them. We fled the Echo Isles before he could do the same to the rest of us." },
        { id = "i_default_more", once = true, when = { heardLine = "gadrin.i_default" },
          text = "I left my cooking pot on the fire. Funny what a man remembers about the day he ran from his own people. Zalazane had taken their minds, and he turned them against us." },
      },
      choices = {
        { text = "We'll take it back.", next = "END", reply = "Ya, child, one day we take them back, and Gadrin pray he live to see the Echo Isles again. Go with the loa.", fx = { affinity = 2, align = { honor = 1 }, learn = { "echo_isles" } } },
        { text = "Your people matter more than the isles, so let Zalazane keep them.", next = "END", reply = "Maybe you be right, child, and maybe not. Gadrin still dream of the isles every night, and he pray you never lose a home.", fx = { align = { honor = -1 }, learn = { "echo_isles" } } },
        { text = "I'm sorry.", next = "END", fx = { affinity = 2, trait = { kind = 1 }, learn = { "echo_isles" } } },
      },
    },
    voljin = {
      lines = {
        { id = "vj_default", text = "Vol'jin always listened, even when he thought old Gadrin was wrong. Zalazane listened too, but to voices I couldn't hear. Now Vol'jin stands beside the Warchief and I watch the islands for him." },
      },
      choices = {
        { text = "He chose well.", next = "END", fx = { affinity = 2 } },
        { text = "Do the Darkspear truly belong in the orcs' Horde?", next = "horde_op" },
        { text = "And the student you aren't proud of?", tag = "Persuade", next = "zalazane_blame",
          check = { pass = { any = { { disposition = { min = 65 } }, { race = "Troll" }, { trait = "kind" } } } },
          fail = { next = "zalazane_shame", fx = { affinity = -1 } } },
      },
    },
    horde_op = {
      lines = { { id = "ho_default", text = "That be the question the old ones chew on around the fire every night, child. The orcs save us from the sea witch and give us this shore, and some say that make us family, and some say it make us servants, so you tell Gadrin what you think." } },
      choices = {
        { text = "The Horde saved your people. That debt is worth honoring.", next = "ho_loyal", fx = { affinity = 1, align = { honor = 1 }, opinion = { horde = "loyal", darkspear = "ally" } } },
        { text = "The Darkspear should look to themselves, not to orcs.", next = "ho_alone", fx = { align = { honor = -1 }, opinion = { orcs = "distrust" } } },
        { text = "The orcs are good allies, but the isles come first.", next = "ho_isles", fx = { affinity = 2, opinion = { darkspear = "first" } } },
        { text = "Thrall stood with us. I'd stand with him anywhere.", next = "ho_thrall", when = { race = "Troll" }, fx = { affinity = 1, opinion = { warchief = "trust" } } },
        { text = "I'm still learning, Master.", next = "BACK" },
      },
    },
    ho_loyal = {
      lines = { { id = "hol_default", text = "Vol'jin say the same, and he say it with his father's blood on that beach, so Gadrin don't argue. A debt paid proper make you family in the end, mon." } },
      choices = { { text = "Let's speak of something else, Master.", next = "BACK" } },
    },
    ho_alone = {
      lines = { { id = "hoa_default", text = "Zalazane say that too, child, right before he go looking for power of his own. Be careful whose words come out of your mouth." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    ho_isles = {
      lines = { { id = "hoi_default", text = "Ha! Now that be a Darkspear answer, whoever you are. The orcs be good friends, but friends don't bury our ancestors for us." } },
      choices = { { text = "Can we turn to something else, Master?", next = "BACK" } },
    },
    ho_thrall = {
      lines = { { id = "hot_default", text = "Your chief's student more dan mine, and that make this old man proud twice over." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    zalazane_blame = {
      lines = {
        { id = "zb_default", text = "Zalazane be the quicker of the two boys, quicker than Vol'jin even. I see the hunger in him early, and I teach him anyway, because I be proud to have such a clever student. So when you hear the isles be cursed, you remember an old fool help it happen." },
        { id = "zb_troll", when = { race = "Troll" },
          text = "You be Darkspear, so I tell you what I don't tell the chief. I see Zalazane reach too far and I say nothing, because he make me proud. Every puppet on those isles, I count as partly mine." },
      },
      choices = {
        { text = "You couldn't have known, Master.", next = "BACK", fx = { affinity = 2 } },
        { text = "Then help us undo it.", next = "BACK", fx = { affinity = 1, learn = { "echo_isles" } } },
      },
    },
    zalazane_shame = {
      lines = {
        { id = "zs_default", text = "That be an old man's business, and an old man's shame, and not for a stranger to pick at." },
        { id = "zs_easy", text = "Ha, you ask the hard question first, eh? Gadrin answer only the easy ones today." },
      },
      choices = { { text = "Another time, then.", next = "BACK" } },
    },
    xloa = {
      big = true,
      lines = {
        { id = "xl_default", text = "Loudly, eh? Then they be laughing at something, because the loa only shout when the joke be on somebody. You tell people what they say, sometimes, and I tell you this as an old man who did the same: the loa's truth be sharp, so you choose who you cut with it." },
      },
      choices = {
        { text = "I tell what the loa say. Softening it is lying.", next = "BACK", reply = "Truth be truth, child, but it can cut both ways. Speak it, then, and be ready for what it cut.", fx = { affinity = -1, align = { order = -1 }, trait = { stern = 1 } } },
        { text = "I keep most of it to myself, Master, like you taught.", next = "BACK", reply = "Good, child, you listened. The loa tell old Gadrin a great many things, and most of them he takes to his grave unspoken.", fx = { affinity = 2, align = { order = 1 }, trait = { cautious = 1 } } },
        { text = "Who are they laughing at this time?", next = "xloa_who" },
      },
    },
    xloa_who = {
      lines = {
        { id = "xlw_default", text = "Zalazane, I hope, because he think the spirits on the isles belong to him now, and no loa ever belong to anybody. Maybe they laugh at old Gadrin too, for waiting so long, and that be fair, mon, so Gadrin laugh along." },
      },
      choices = {
        { text = "Then I'll listen for the end of the joke.", next = "BACK", fx = { affinity = 1, learn = { "echo_isles" } } },
        { text = "Let me ask you about something else, Master.", next = "BACK" },
      },
    },
    xwant = {
      lines = {
        { id = "xw_default", text = "Ha! Your old master teach you to ask before you ask, and now you ask about yourself, eh? Every loa want something, child, and the ones who come to you without being called usually want you to finish something somebody else start, so think hard about what in your life be unfinished." },
      },
      choices = {
        { text = "The isles. That's unfinished for all of us.", next = "BACK", fx = { affinity = 2, learn = { "echo_isles" }, trait = { brave = 1 } } },
        { text = "I'll think on it before I answer, Master.", next = "BACK", fx = { affinity = 1, trait = { patient = 1 } } },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "Heh heh, you be buttering up an old witch doctor, and he be liking it more than he should. Come and sit closer, because kind words be rare as rain in Durotar." },
        { id = "s2", text = "Ah, now dat be a thing Gadrin don't hear often enough. The loa be smiling on those who honor their elders, yes." },
      },
      fail = {
        { id = "f1", text = "Vol'jin himself tried flattering Gadrin when he was a boy wanting out of his lessons, and it didn't work then. It not gonna work for you now, no." },
        { id = "f2", text = "Sweet words, sweet words, and nothing behind them but wind. An old troll can smell dat from across the village." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha ha! You be teasing old Gadrin like he was one of the young ones, and it make these bones feel lighter. You got spirit, and the loa like spirit." },
        { id = "s2", text = "Oh ho, such cheek, and to a witch doctor too. Careful, mon, or I be starting to like you." },
      },
      fail = {
        { id = "f1", text = "You be mocking a troll who can make your teeth fall out with a little powder and a song. I not saying I would, but I be thinking about it." },
        { id = "f2", text = "The young always think the old be soft, and the old always remember who said so. Mind yourself in my hut." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "All right, all right, Gadrin see you be someone to step lightly around. Even the spirits in dis hut gone quiet, and they don't do dat for just anybody." },
        { id = "s2", text = "Hoo, you got a dark cloud on you when you want to, and this old troll be feeling it in his knees. No need to show me again, yes?" },
      },
      fail = {
        { id = "f1", text = "Gadrin watched Zalazane turn his own kin to puppets across dat water, so a scowl not gonna move him much. Sit down before you hurt yourself." },
        { id = "f2", text = "You want to frighten a witch doctor, you be needing more than a loud voice. I got jars on the shelf scarier than you." },
      },
    },
  },
  confides = {
    { id = "cnf_1", text = "Zalazane's hexes break if he fall, but his puppets fight hardest when they hear his drums, so strike him in the quiet after the drumming stops." },
    { id = "cnf_2", text = "The narrow strait between Sen'jin and the Echo Isles be shallow enough to wade at low tide, if you don't mind the makrura." },
    { id = "cnf_3", text = "The fishers of Sen'jin know which tide brings Zalazane's hexed trolls down to the beach, and dey will tell anybody who come with Gadrin's blessing." },
  },
  blurts = {
    { id = "bl1", text = "Zalazane hide on the Echo Isles and keep his hexed trolls close around him. Strike the witch doctor himself, and his hexes break with him." },
    { id = "bl2", text = "Sen'jin, Vol'jin's father, died in a sea witch's cage before he ever saw Durotar. Vol'jin don't speak of it, and you won't either." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "Old Gadrin can see spirits better than he see faces these days, child, and yours be a bright one." },
      { id = "rg_2", when = { fondness = "tone" }, text = "You speak to an old troll with manners, and dat warm my bones more than the sun on the shore. Not many young ones bother." },
      { id = "rg_3", when = { race = "Troll" }, text = "You be Darkspear through and through, and you make your people proud. I see Sen'jin's stubbornness in you, mon, and I mean it kindly." },
      { id = "rg_al", when = { alignment = { axis = "light", min = 30 } }, text = "Dere be a warmth in you the loa like, child, a light dat don't burn. Keep it, because Zalazane lost his and never found it again." },
    },
    confide = {
      { id = "cf_1", text = "I taught Zalazane everything he know about hexes, child, and he was the quicker of my two students. Vol'jin had the heart, and Zalazane had the hunger, and I fed the wrong one too long." },
      { id = "cf_2", text = "Some nights I hear my old students' voices on the wind from the Echo Isles. Dey be calling for help, and I can't tell if it be the loa or my own guilt talking." },
    },
    trust = {
      { id = "tr_1", text = "Trust Vol'jin, because he got the heart of his father and the patience Sen'jin never had. Trust Gar'Thok in Razor Hill, who be gruff but straight as a spear." },
      { id = "tr_2", text = "Don't trust a troll who come back from the Echo Isles sayin' Zalazane let him go. Zalazane don't let nobody go, mon." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the water near the Echo Isles, child, because the makrura crawl up out of the surf at night and dey pinch harder than they look." },
      { id = "wo_2", text = "If you see a Darkspear walkin' stiff with his eyes gone dull, don't turn your back on him. Zalazane's hexes make puppets of our own." },
    },
    worries = {
      { id = "wy_1", text = "I worry I won't live to see the Echo Isles free, child. Old Gadrin got more yesterdays than tomorrows now." },
      { id = "wy_2", text = "I worry the young trolls be forgetting the old songs here in Durotar. The orcs be good friends, but dey don't sing to the loa." },
    },
    hopes = {
      { id = "hp_1", text = "Spirits willing, I'll sit on the shore of the Echo Isles one more time, child, and teach a new student, one with a good heart, before the loa call me home." },
      { id = "hp_2", text = "May Vol'jin outlive all the trouble Zalazane made. He deserve to rule a people who be home, not waiting." },
    },
    favor = {
      { id = "fv_1", text = "Go to the Echo Isles, child, and bring an end to Zalazane. He was my student, and he should fall by a better hand than the one dat taught him." },
      { id = "fv_2", text = "Come sit with old Gadrin now and then, and tell me what you see out in the world. My legs, dey don't carry me far no more." },
    },
    friendship = {
      { id = "fr_1", text = "Of course you be my friend, child. The loa brought you to my fire more than once, and the loa don't make mistakes like dat." },
      { id = "fr_2", when = { fondness = { best = "earned" } }, text = "You helped my people with your own two hands, mon, and old Gadrin don't forget a kindness. You be family now, whether you want it or not." },
    },
    never_told = {
      { id = "nt_1", text = "When Zalazane first turn his hex on our own, Gadrin go to the Echo Isles alone to stop him, and he couldn't raise his hand against his own student. He come back and tell Vol'jin he never found him." },
      { id = "nt_2", text = "I was there the night the sea witch came for Sen'jin, child, and I ran. Everybody think I was off the island, and I let dem think it." },
    },
    grievance = {
      { id = "gv1", text = "Gadrin be an old troll, and old trolls don't waste smiles. You be making Gadrin waste a frown instead." },
      { id = "gv_prejud", when = { grudge = { worst = "prejudice" } }, text = "You be dead and walking, child, like the puppets Zalazane raises from our own kin on the Echo Isles. Gadrin can't look at you without seeing them." },
      { id = "gv_values", when = { grudge = "values" }, text = "You be scorning the loa and the old ways both. Gadrin taught Zalazane once, and he scorned them too." },
      { id = "gv_tone", when = { grudge = "tone", tone = "blunt" }, text = "You be talking to Gadrin like he a boar in the road. The Darkspear keep their manners, even when they keep nothing else." },
    },
    amends = {
      { id = "am1", text = "Help the Darkspear take back the Echo Isles, and then Gadrin think on it, yes." },
      { id = "am_prejud", when = { grudge = "prejudice" }, text = "Gadrin be trying, child. Fight Zalazane's dead beside us, and maybe the loa make it easier." },
    },
    spite = {
      { id = "sp1", text = "Gadrin think you be the kind of student he had once before, all hunger and no wisdom. He named that one Zalazane." },
      { id = "sp_prejud", when = { grudge = "prejudice" }, text = "Gadrin think you be one of Zalazane's puppets who forgot whose strings you wear." },
    },
    _gated = {
      { id = "gt1", text = "No, no, dat be a story Gadrin only tell to friends, and you not be one just yet. Help the village some more and come ask again." },
      { id = "gt2", text = "An old witch doctor be allowed to keep a few things to himself. I know the answer well enough, but I not be giving it to you today." },
    },
    knows = {
      { id = "tp_knows", text = "Old Gadrin hear everything eventually, because everybody come to the witch doctor sooner or later. Ask me about these, child." },
      { id = "tp_knows_warm", when = { disposition = { min = 65 } }, text = "You be good to this old man, so sit, and I tell you all of it, the long way round." },
    },
    echo_isles = { { id = "tp_isles", text = "Every morning I look at the Echo Isles across the water, and every morning they still there, waitin' for us." } },
    burning_blade = { { id = "tp_blade", text = "Orcs playing with demons, eh? Bad magic be bad magic, whoever play with it, and Orgnil in Razor Hill know that." } },
    voljin = { { id = "tp_voljin", text = "Vol'jin be my best student, never the quickest, but he always listen. He lead the Darkspear now, and Gadrin be prouder of him than of anything he ever do." } },
    darkspear = { { id = "tp_darkspear", text = "The Darkspear were a small tribe, and the sea nearly ended us, and Thrall saved what was left. Now we be strong again, but we remember what it was to be few." } },
    thrall = { { id = "tp_thrall", text = "The Warchief take us in when nobody else would, and he never ask us to forget who we be. Dat be a rare kind of chieftain, and the trolls know it." } },
    the_elements = { { id = "tp_the_elements", text = "The spirits of the sea and sky talk to me still, though my ears be getting old. They say the Echo Isles are sick, and I believe them." } },
    zul_gurub = {
      { id = "tp_zul_gurub", text = "The Gurubashi empire be dead, child, and the blood god's priests tryin' to wake it again in Stranglethorn. The Darkspear want nothin' to do with Hakkar, and Gadrin pray to the loa he stay asleep." },
      { id = "tp_zul_gurub2", when = { race = "Troll" }, text = "You know the stories as well as I do, child, because your grandmother told them to you. Hakkar want blood, and the Gurubashi be fools to give it." },
    },
    _none = { { id = "tp_none", text = "Even an old witch doctor don't know everything, though he know most things, yes." } },
  },
}
