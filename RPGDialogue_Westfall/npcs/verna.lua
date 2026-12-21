-- Verna Furlbrow, by the broken wagon at the Jansen Stead. Voice: bibles/verna.md
-- Practical, warm, and devoted to one exhausted horse.
local P = RPGDialogueAPI:Pack("rpgd.westfall")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "verna", id = TODO_NPC("Verna Furlbrow"), name = "Verna Furlbrow",
  bible = "bibles/verna.md", role = "farmer", tier = "quest",
  communities = { "westfall_farms" }, temper = { "steady" }, values = { "kind", "honest" },
  notices = { "animal", "craft", "lock_shadow" },
  impression = {
    first = "She worries more for their tired horse Blanchy than for herself.",
    third = "{name} met Verna Furlbrow, who cares for her husband and their weary horse Blanchy beside a broken wagon.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's you. Come, sit by the wagon; I'll find you something to eat." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The wagon's broken, and so's my patience." },
    { id = "hum_g1", when = { race = "Human" }, priority = 5,
      text = "Oh, you've the look of an Elwynn child, dear. Mind Blanchy, she's tired, but she'll still have your sleeve if you stand too close." },
    { id = "g_wagon", text = "Careful round the wagon, dear. It's held up with string and prayer." },
    { id = "g_oats", when = { questActive = TODO_QUEST("Poor Old Blanchy"), ["not"] = { questReady = TODO_QUEST("Poor Old Blanchy") } }, text = "Any oats? She's been looking at me like I've forgotten her." },
    { id = "g_after", when = { questDone = TODO_QUEST("Poor Old Blanchy") }, text = "Blanchy's put on a little weight, thanks to you. Don't tell her I said so." },
    { id = "g_away", when = { away = 14 }, text = "There you are, dear, after {away}! Blanchy's been looking up the road for somebody, and I think it was you." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "My, you've grown since you brought oats for Blanchy, dear. You stand like someone folk can lean on, and Westfall has need of that." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "I've been hearing kind things about you from the neighbours, dear, and it's done my heart good. There's little enough to smile about out here." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Somebody round the farms is cross with you, dear, and I'm sure there's two sides to it. Do try to mend it, because we're all we've got out here." },
  },

  notice = {
    { id = "n_pet", cat = "animal", when = { pet = { type = "Beast" } },
      text = "Oh, what a sweet thing. Is {pet} eating properly? Animals out here go thin so fast." },
    { id = "n_horse", cat = "animal", when = { mounted = true },
      text = "Get down and let that poor creature breathe a minute. Blanchy, look, company." },
    { id = "n_cook", cat = "craft", when = { profession = "Cooking" },
      text = "You cook? Then you'll know a goretusk liver's no good past a day. Folk never believe me." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "Blanchy's laid her ears back, and she never does that, not even for the Defias, so I'd guess it's the shadow on you. Don't take it hard, because she bit Theodore last week." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "They might, dear, if anything could. She's worn to the bone and frightened of sparks, so go gently. Your spirits must have a soft side." } },
      choices = {
        { text = "I'll be gentle with her, Verna. She deserves kindness.", next = "BACK", reply = "Bless you, dear, she does, and she'll know it from your hands. She's been more patient with us than we've any right to.", fx = { align = { light = 1 } } },
        { text = "She's old. Spirits won't fix tiredness.", next = "BACK", reply = "No, I suppose not, and I know she's old, dear. But a kind word costs nothing, and she's given us everything she had.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "A little, I'll admit, though I've seen worse than you come up this road in the last year, and they wore red masks. Theodore says we can't be choosy about who helps us anymore, and for once I think he's right." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "A little, I'll admit, and that thing of yours sniffing round our wagon doesn't help. Still, Theodore says we can't be choosy about who helps us anymore, and I've seen worse than the pair of you come up this road in red masks." },
      },
      choices = {
        { text = "I'll help where I can, Verna, and keep it gentle.", next = "BACK", reply = "That's all anyone could ask, dear, and more than most have offered. Blanchy might even let you near her, if you're very gentle.", fx = { align = { light = 1 } } },
        { text = "Theodore's right. Choosy folk don't keep their farms.", next = "BACK", reply = "He'll be insufferable now, you know, if he hears you agreeing with him. Still, it's the truth, and I'll not argue with it.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, Verna.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Every morning, and I'll not pretend otherwise. But if a warrior could take it back from the thieves, I'd want to go home, and Theodore would want to go home, and Blanchy would want her stall back." } },
      choices = {
        { text = "I'll help you take your farm back.", next = "BACK", reply = "Oh, dear, don't say that unless you mean it, because Theodore will start packing tonight. But thank you, truly, thank you.", fx = { align = { honor = 1 } } },
        { text = "The farm's gone, Verna. Make a home here.", next = "BACK", reply = "You're right, dear, I just haven't said it aloud. Here or there, as long as we're together, I'll make it a home.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      lines = { { id = "xro_default", text = "That's sweet of you, though Theodore will grumble that he's watching it himself, and he'll be asleep before the moon's up. If you sit out there in the dark, mind Blanchy, because she'll kick at anything she can't see." } },
      choices = {
        { text = "I'll guard your family, Verna. You have my word.", next = "BACK", reply = "Oh, you're good to us, and I'll sleep easier knowing it. Do mind Blanchy, though, she won't care whose side you're on.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "If anyone comes, they won't be leaving.", next = "BACK", reply = "Goodness, that sounds frightening, and I'll thank you not to tell Theodore. He'll want to stay up and watch.", fx = { align = { honor = -1 } } },
        { text = "Is there anything else you need?", next = "BACK" },
      },
    },
    xmage = {
      lines = { { id = "xma_default", text = "Oh, she'd like that, she's been shivering since the fog came off the sea. Only go gently, because she's old and frightened of sparks, the poor dear." } },
      choices = {
        { text = "Gently, then. Slow and steady.", next = "BACK", reply = "Slow and steady, dear, just like I do with the stew. She'll warm right through and never know it was magic.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A little fire never hurt a horse.", next = "BACK", reply = "It's not the fire, dear, it's what the fire reminds her of. Please, gently, for my sake if not hers.", fx = { align = { order = -1 } } },
        { text = "How is Blanchy holding up?", next = "blanchy" },
      },
    },
    druid_talk = {
      lines = { { id = "dt_default", text = "Bless you, if you think there is any to find. The verges have been picked clean by everyone fleeing the farms, and the Defias take the rest. If you know a root that will stretch a stew, I will gladly learn it." } },
      choices = {
        { text = "Thank you. Let me ask something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "By counting what's left, dear, which is Theodore and Blanchy and a good stew. The Light didn't take our farm, the thieves did, and I'll not blame the one for what the other did." } },
      choices = {
        { text = "That's wise faith, Verna. Hold on to it.", next = "BACK", reply = "I'll try, dear, though some nights it's harder than others. Thank you for saying so, it helps more than you'd think.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Your Light let it happen. I'd blame it a little.", next = "BACK", reply = "Perhaps a little, on the bad nights. But blame doesn't fill a pot, and the stew needs stirring.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else, Verna.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Oh, you're sweet to say it, but there's a dozen of them in our house and only one of you. If you do go up there, mind you bring out Theodore's pocket watch first, because he'd sooner have that than the walls." } },
      choices = {
        { text = "I'll bring back what's yours, Verna. That's a promise.", next = "BACK", reply = "Oh, the pocket watch, really? He'd weep, you know, though he'd pretend it was the dust. Thank you, dear.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Some things are better left lost, Verna.", next = "BACK", reply = "Better lost, perhaps, but that watch was my father's. Still, I'd rather have you back whole than the watch.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else, Verna.", next = "BACK" },
      },
    },
    hu_home = {
      lines = {
        { id = "hum_home", key = true,
          text = "I mean to, dear, and so does Theodore, though he'd sooner eat his hat than say it plainly. Our people have been losing homes and building them again since before Stormwind had walls, and I don't see why the Furlbrows should be any different." },
      },
      choices = {
        { text = "Does losing a home ever get easier?", next = "hu_home2" },
        { text = "I had something else on my mind, Verna.", next = "BACK" },
      },
    },
    hu_home2 = {
      big = true,
      lines = {
        { id = "hum_home2",
          text = "No, dear, it never does, but you learn to pack lighter. When the thieves came, I took the good pot, my mother's quilt and Blanchy, and I'd do it again in that order, though don't you tell Blanchy she came third." },
      },
      choices = {
        { text = "Some things are worth more than any farm, Verna.", next = "BACK",
          reply = "Blanchy, mostly, and Theodore on a good day. You've a sensible head on you, dear.",
          fx = { align = { honor = -1 } } },
        { text = "I'd have stayed and fought for the farm.", next = "BACK",
          reply = "Theodore said the same, dear, and he'd have been killed for it, and I'd have had a farm and no husband. Fight when you must, and pack the pot when you mustn't.",
          fx = { align = { honor = 1 } } },
        { text = "Goodbye for now, Verna.", next = "END" },
      },
    },
    hello = {
      lines = {
        { id = "visit_first", key = true, priority = 34, when = { metBefore = false,
          ["not"] = { any = { { questActive = TODO_QUEST("Poor Old Blanchy") }, { questDone = TODO_QUEST("Poor Old Blanchy") } } } },
          text = "Mind where you put that bag, dear. Blanchy's had so little to eat she'll stick her nose in anything that rustles." },
        { id = "visit_kind", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Poor Old Blanchy"), npcFlagBefore = "verna_intro_kind", ["not"] = { npcFlag = "verna_report" } },
          text = "You found the oats! Let me get a bucket before she scatters them all over the road." },
        { id = "visit_witty", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Poor Old Blanchy"), npcFlagBefore = "verna_intro_witty", ["not"] = { npcFlag = "verna_report" } },
          text = "You can put your map away, dear. She can smell those oats through the bag." },
        { id = "visit_ready", priority = 25, when = { questReady = TODO_QUEST("Poor Old Blanchy"), ["not"] = { npcFlag = "verna_report" } },
          text = "Blanchy's got her ears up. Have you brought her something to eat?" },
        { id = "hum_h1", when = { race = "Human" },
          text = "You'll know how it is, dear, to have a home you can't go back to. Half the folk in the kingdom do these days, between the Horde and the plague and the thieves, and we humans do seem to make a habit of it." },
        { id = "dd_heirloom_v", when = { questDone = TODO_QUEST("The Forgotten Heirloom") },
          text = "Theodore has his pocket watch back, and he winds it every evening by the wagon as though the farm were still ours. My father gave him that watch, and I can't tell you how much it means to see it in his hand again." },

        { id = "h_druidx", when = { class = "DRUID" },
          text = "Well, aren't you a tall one, and smelling of moss besides. Sit down if you like; the stew's nearly done." },
        { id = "h_default", text = "Verna Furlbrow. That's Theodore on the porch, pretending he isn't worried, and that's Blanchy, who's the only one of us honest about being tired." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Poor Old Blanchy") },
          text = "I fed her before we left the farm. Then the wagon broke, and we've been here since, and she's eaten everything that's grass, so now she needs oats." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Poor Old Blanchy"), ["not"] = { questReady = TODO_QUEST("Poor Old Blanchy") } },
          text = "There are sacks of oats lying about the old farms. The thieves don't bother with them. Bring me a few handfuls, dear." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Poor Old Blanchy"), days = 3 } },
          text = "Look at her eat! That's the first time she's lifted her head properly in a week. Thank you, and mind she doesn't start on your sleeve." },
        { id = "h_stew", when = { questActive = TODO_QUEST("Westfall Stew") },
          text = "Stew for Salma, is it? Good, because that woman could feed an army on a turnip, and some days she has to." },
        { id = "h_pie_done", when = { questDone = TODO_QUEST("Goretusk Liver Pie") },
          text = "So there was pie after all, and good. Whoever made it, don't tell the other one it was better; that's how friendships last out here." },
        { id = "h_pie", when = { metBefore = true }, text = "I made a pumpkin pie from memory last night, dear, with no pumpkins in it at all, just the memory. Theodore ate two slices anyway, bless him." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "You've a weary look about you, warrior. Sit and eat; the stew's for anyone, and you look like you've earned it." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Sit down, dear, because I've been saying prayers for Blanchy and I'm not sure I'm saying them right." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Theodore will stand up straighter just looking at you, bless him." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "Oh, you've a little fellow with you, haven't you? Keep him away from Blanchy, dear, she's frightened enough as it is." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A dwarf shaman! Blanchy's been nervous all day, dear. Do your spirits speak to old horses, by any chance?" },
      },
      again = {
        { id = "h_again", text = "Anything else, dear? Ask, but mind Blanchy; she's been looking hungrily at your sleeve." },
        { id = "h_again2", text = "Blanchy's not going anywhere, and neither am I." },
      },
      choices = {
        { text = "Where can I find her some oats?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "verna.visit_first", ["not"] = { npcFlag = "verna_intro" } },
          reply = "The farmers left sacks of oats in the fields. Even a few handfuls from each would do her good.",
          fx = { trait = { kind = 1 }, npcFlag = { set = { "verna_intro", "verna_intro_kind" } } } },
        { text = "If she eats my map, can she take me to Sentinel Hill?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "verna.visit_first", ["not"] = { npcFlag = "verna_intro" } },
          reply = "She could take you there in the dark, dear. I'd give her some oats first, though.",
          fx = { trait = { witty = 1 }, npcFlag = { set = { "verna_intro", "verna_intro_witty" } } } },
        { text = "Here are the oats. May I feed her?", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Poor Old Blanchy"), ["not"] = { npcFlag = "verna_report" } },
          reply = "Of course, dear. Hold your hand out flat and she'll take them as gently as you please.",
          fx = { trait = { kind = 1 }, npcFlag = "verna_report" } },
        { text = "I think Blanchy knows what I've brought. She's counting my fingers.", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Poor Old Blanchy"), ["not"] = { npcFlag = "verna_report" } },
          reply = "She's hoping you've got another handful in the other hand. She always checks both.",
          fx = { trait = { witty = 1 }, npcFlag = "verna_report" } },
        { text = "You have been on this road a long while. Shall I find you forage?", next = "druid_talk", when = { class = "DRUID" } },
        { text = "Tell me about Blanchy.", next = "blanchy" },
        { text = "You look tired, Verna.", next = "luck" },
        { text = "Salma says the stew's your recipe.", next = "stew", when = { heardLine = "salma.re_default" } },
        { text = "How's your husband holding up?", next = "theodore" },
        { text = "I know animals. Let me look at her.", next = "blanchy_look", when = { class = { "HUNTER", "DRUID" } } },
        { text = "Shall I say a prayer for Blanchy?", next = "pray", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "Can I help?", next = "BUSINESS" },
        { text = "I'll watch your wagon tonight. Nobody will see me.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "I could warm Blanchy with a little spell.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "You must miss the farm, Verna.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "How do you keep your faith, Verna, after losing so much?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Shall I take your farm back from the thieves, Verna?", next = "xapala", when = { class = "PALADIN" } },
        { text = "My sort seems to frighten you, Verna.", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Could my spirits calm Blanchy, Verna?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "You'll go home to your farm one day, Verna.", next = "hu_home", when = { race = "Human" } },
        { text = "Goodbye, Verna.", next = "END" },
      },
    },
    blanchy = {
      lines = {
        { id = "b_default", key = true, text = "She's pulled our cart since Theodore had all his hair. She's slow and stubborn and the best thing on four legs in Westfall." },
      },
      choices = {
        { text = "She's lucky to have you.", next = "BACK", fx = { affinity = 2, learn = { "old_blanchy" }, trait = { kind = 1 } } },
        { text = "Maybe it's time to let her rest.", next = "rest", fx = { learn = { "old_blanchy" } } },
      },
    },
    rest = {
      lines = { { id = "r_default", text = "She'll rest when we're home. All three of us will." } },
      choices = { { text = "I hope that's soon.", next = "BACK", fx = { affinity = 1 } } },
    },
    luck = {
      lines = { { id = "lu_default", text = "Bad luck follows us like a stray dog, dear. First the farm, then the wagon. I keep waiting to find out what's third." } },
      choices = {
        { text = "Where will you go now?", next = "elwynn" },
        { text = "Maybe your luck's turning.", next = "BACK", reply = "Oh, I'd like to think so, dear, and with you here, perhaps it is. Blanchy seems to think so too.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Luck like that doesn't turn. Get to Elwynn quickly.", next = "BACK", reply = "No, it doesn't, does it? We'll go as soon as the wheel's fixed, and not a day later.", fx = { align = { light = -1 } } },
      },
    },
    elwynn = {
      big = true,
      lines = { { id = "el_default", text = "Theodore says we'll start over, as if a farm were a coat you could take off. Elwynn isn't what I want, dear; it's what's left." } },
      choices = {
        { text = "Salma thinks you'll love the city.", next = "BACK", fx = { trait = { curious = 1 } }, when = { heardLine = "salma.rv_default" } },
        { text = "Then don't give up on the farm.", next = "BACK", fx = { affinity = 2, trait = { brave = 1 } } },
      },
    },
    stew = {
      lines = { { id = "st_default", text = "It's mine, whatever she tells you! I wrote it out so it wouldn't leave Westfall with us, because a recipe belongs where its ingredients are." } },
      choices = {
        { text = "Murloc eyes, though?", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "You two seem to argue about food constantly.", next = "bicker" },
      },
    },
    bicker = {
      lines = { { id = "bi_default", text = "As long as I've known her, dear. We'd neither of us know what to do without it. Don't let her win the pie argument." } },
      choices = { { text = "I'll stay out of it.", next = "BACK", fx = { affinity = 1, trait = { cautious = 1 } } } },
    },
    theodore = {
      lines = { { id = "th_default", text = "He's ashamed, and he's frightened, and he's sure the one makes the other worse. Be gentle with him, dear; he was brave once, and he'll remember how." } },
      choices = {
        { text = "Brave once? When?", next = "theodore_brave" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    theodore_brave = {
      big = true,
      lines = { { id = "tb_default", text = "The night they came, he had me out the back door before he'd his own boots on. He's forgotten that part, but I haven't." } },
      choices = {
        { text = "You should tell him.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    blanchy_look = {
      lines = { { id = "bl_default", text = "Would you? She's not lame, I think, just worn to the bone, so mind her back legs." } },
      choices = {
        { text = "She's old and tired, nothing worse. Oats will help.", next = "BACK", fx = { affinity = 2, learn = { "old_blanchy" } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    pray = {
      lines = { { id = "pr_default", text = "For a horse? Oh, dear, yes, please do. She's carried us this far, and she's earned a prayer twice over, carrying us all the way from the farm." } },
      choices = {
        { text = "Light keep you, Blanchy.", next = "BACK", reply = "Oh, she's pricked her ears at that, dear. I think she likes you.", fx = { affinity = 3, align = { light = 1 }, learn = { "old_blanchy" } } },
        { text = "Perhaps oats would serve her better.", next = "BACK", reply = "Ha, you're not wrong, she'd tell you so herself. A prayer and a handful of oats, then, and she'll be right as rain.", fx = { align = { light = -1 }, trait = { witty = 1 } } },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You've been kind to us, and we'll not forget it." },
    },
    grievance = {
      { id = "dp_gv", text = "You've been rude, and we've had enough rudeness since the farm." },
    },
    holy_light = { { id = "tp_holy_light", text = "I pray to the Light every night for Theodore, for Blanchy and for whatever's left of our farm. I don't ask for much, and I think that's why it keeps listening." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "Theodore bought me a little carved horse at the Darkmoon Faire once, years ago, and I still keep it in my apron pocket. It looks a little like Blanchy, if you squint and love her." } },
    deadmines = { { id = "tp_deadmines", text = "The Defias are hiding in the old Moonbrook mines, I hear, and that's where our grain and our tools have gone. I don't want them back so much as I want the Defias to have to carry them." } },
    theramore = { { id = "tp_theramore", text = "Theodore heard Lady Proudmoore's giving land in Theramore and talked about it for a week. I told him Blanchy would never survive a boat, and he went quiet, and that was the end of it." } },
    knows = {
      { id = "tp_knows", text = "You hear all sorts when you're stuck by the road waiting on a wagon wheel, dear. Ask me about any of this." },
    },
    background = { { id = "tp_bg", text = "I'm a pumpkin farmer's wife, a horse's nursemaid, and the one in this family who remembers where things are." } },
    advice = { { id = "tp_ad", text = "Feed the animal first, dear, because it can't ask and you can." } },
    old_blanchy = {
      { id = "tp_blanchy", text = "She's over by the wagon, dear, but mind her back legs. She kicks when she's hungry, and she's always hungry." },
      { id = "tp_blanchy2", text = "My Blanchy? Ask away, dear.", next = "blanchy" },
    },
    defias = { { id = "tp_defias", text = "They took our farm and Theodore's nerve. I've decided they'll not have mine." } },
    harvest_watchers = { { id = "tp_watchers", text = "Those Harvest Watchers are nasty things, and they're stuffed with oats, you know, which is a waste of good oats." } },
    westfall = { { id = "tp_westfall", text = "It's home, dear, even now. Especially now." } },
    _none = { { id = "tp_none", text = "Couldn't say, dear. Ask Salma; she hears everything over that stove." } },
  },
}
