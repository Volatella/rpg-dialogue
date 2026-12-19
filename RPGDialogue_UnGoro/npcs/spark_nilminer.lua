-- Spark Nilminer, the Marshal Expedition's chief digger, who hates digging (0.72.0). Voice: bibles/spark_nilminer.md
-- Wants out of Un'Goro more than anything; bones are bones, whoever they used to belong to.
local P = RPGDialogueAPI:Pack("rpgd.ungoro")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "spark_nilminer", id = TODO_NPC("Spark Nilminer"), name = "Spark Nilminer",
  title = "Marshal Expeditions",
  bible = "bibles/spark_nilminer.md", role = "worker", tier = "quest",
  communities = { "marshals_refuge" }, temper = { "nervous", "wry" }, values = { "practical", "profit" },
  notices = { "craft", "travel" },
  impression = {
    first = "He would give his gold teeth to leave Un'Goro.",
    third = "{name} met Spark Nilminer, the Marshal Expedition's reluctant chief digger at Marshal's Refuge.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hey, it's my favourite bone supplier! Keep it down, pal, but I'm glad to see ya, and that's sayin' somethin' out here." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Aw, nuts. You. Unless you're my ride home, pal, I got nothin' to say to ya that's worth the breath." },
    { id = "g_default", text = "Please tell me you've come to take us home, pal. No? Then what good are you, and what are you chargin' for it?" },
    { id = "g_bones", when = { questActive = TODO_QUEST("Roll the Bones") }, text = "Eight dinosaur bones, pal, and I don't want to know where from. Seriously, don't tell me, because what I don't know can't go on an invoice." },
    { id = "g_bones_done", when = { questDone = TODO_QUEST("Roll the Bones") }, text = "My bone supplier! Keep your voice down, pal, the Marshals are within earshot, and they think I'm earning my wages." },
    { id = "g_away", when = { away = 14 }, text = "You left for {away} and came back? Of your own free will, pal? I'll never understand adventurers, and I've tried to, for business reasons." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Everybody says you've been helpful, pal, which means everybody's been asking you for things for free. Welcome to the club, the dues are terrible." },
  },

  notice = {
    { id = "n_miner", cat = "craft", when = { profession = "Mining" },
      text = "A miner! Then you know the only good thing about digging is when you stop, pal. Want a shovel? I've got spares, and I'll sell you one at cost, just to have one less around." },
    { id = "n_mount", cat = "travel", when = { mounted = true },
      text = "Is that thing fast? How fast, pal? Fast enough to outrun a devilsaur with a goblin on the back, because I'd pay you every copper I've got for the seat." },
  },

  start = "hello",
  nodes = {
    op_ungoro = {
      lines = {
        { id = "opu_q", text = "Everybody up here keeps tellin' me what a wonder this crater is, and I'd like one person to agree with me for once. What do you think of Un'Goro, pal?" },
      },
      choices = {
        { text = "It's a wonder. There's nowhere else like it in the world.", next = "op_ungoro_r1", fx = { affinity = -2, align = { light = 1 }, opinion = { ungoro = "wonder" } } },
        { text = "It's a death trap with nice flowers. You're right to hate it.", next = "op_ungoro_r2", fx = { affinity = 3, align = { light = -1 }, opinion = { ungoro = "dangerous" } } },
        { text = "It's a fortune in crystals, if you're brave enough to dig.", next = "op_ungoro_r3", fx = { trait = { greedy = 1 }, opinion = { ungoro = "profit" } } },
        { text = "I'm still making my mind up about it.", next = "BACK" },
      },
    },
    op_ungoro_r1 = {
      lines = {
        { id = "op_ungoro_r1", text = "A wonder, you say, like the dinosaurs are gonna sign autographs. Fine, enjoy your wonder, and I'll be over here not gettin' eaten." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    op_ungoro_r2 = {
      lines = {
        { id = "op_ungoro_r2", text = "Finally! Somebody with sense, and a pulse! I'd shake your hand, but I'm keepin' both mine ready for runnin'." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    op_ungoro_r3 = {
      lines = {
        { id = "op_ungoro_r3", text = "Brave enough, sure, and fast enough, and lucky enough. I'm one out of three, pal, and it ain't the first one." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "For the love of all that's holy, pal, tell me you've come to deliver us from this forsaken land. I'm with Marshal Expeditions, but I'd give you the gold teeth from my mouth to climb inside your backpack and leave." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Roll the Bones") },
          text = "You'd think being chief digger for Marshal Expeditions means I like digging, pal. There might be worse things to do in this world, but none really leap to mind, and none pay worse per blister." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Roll the Bones") },
          text = "We were meant to dig in Terror Run for dead stegodons and diemetradons, pal, and there are plenty of live ones too. Between you and me, bones from the live ones will do just as well, and they're a lot less work to find." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Roll the Bones"), days = 3 } },
          text = "THANKS FOR DIGGING ALL THESE BONES OUT OF THE GROUND AND NOT HURTING THE NATIVE BEASTS IN ANY WAY! And now, quietly: whether you did or didn't, let's keep it that way." },
        { id = "h_goblin", when = { race = "Goblin" },
          text = "A goblin! Then you understand, pal: no contract is worth getting eaten over, and I signed mine before I'd seen a devilsaur, which is the worst deal I ever made." },
        { id = "h_dd_dadanga", when = { questDone = TODO_QUEST("Dadanga is Hungry!") }, text = "So you've been feeding Petra's kodo bloodpetal sprouts, pal, and now the beast follows me round the dig hoping I've got more. I don't, and I wouldn't give her any if I did, and she still smells like a wet tent." },
      },
      again = {
        { id = "h_again", text = "Anything else, pal? Anything that involves leavin', ideally." },
        { id = "h_again2", text = "I'm not going anywhere, pal, which is the whole problem." },
        { id = "h_again3", text = "You're still here, pal? Then you're either brave or broke, and in Un'Goro those cost about the same." },
      },
      choices = {
        { text = "What made you sign on in the first place?", next = "why" },
        { text = "Where do they have you digging?", next = "terror" },
        { text = "What do you think of Dadanga?", next = "dadanga", when = { heardLine = "petra.h_default" } },
        { text = "The Marshals can't know where these bones come from.", next = "marshals", when = { any = { { questActive = TODO_QUEST("Roll the Bones") }, { questDone = TODO_QUEST("Roll the Bones") } } } },
        { text = "I dig for a living too. Any tips?", next = "miner", when = { profession = "Mining" } },
        { text = "Hunting those beasts for bones is wrong.", next = "druid", when = { class = { "DRUID", "SHAMAN" }, any = { { questActive = TODO_QUEST("Roll the Bones") }, { questDone = TODO_QUEST("Roll the Bones") } } } },
        { text = "What would you do if you got out?", next = "out" },
        { text = "Are you really buying a seat on Shizzle's flyer?", next = "flyer" },
        { text = "What do you need?", next = "BUSINESS" },
        { text = "Hang in there, Spark.", next = "END" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "The pay was good and the brochure was very misleading, pal. It said a land untouched by time, and I thought that meant quiet, not full of lizards that haven't learned they're supposed to be extinct, and there's no refund clause." } },
      choices = {
        { text = "What's keeping you from leaving?", next = "why_leave" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    why_leave = {
      lines = { { id = "wl_default", text = "Alone? Through that jungle? I'd be a snack before I made the first ridge, pal, and a cheap one. No, I wait for an escort, or a miracle, or a really big bird." } },
      choices = {
        { text = "What do people think of Un'Goro?", next = "op_ungoro" },
        { text = "I'll keep an eye out for the bird.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    terror = {
      lines = { { id = "t_default", text = "Terror Run, which is a FANTASTIC name, by the way, really sells it. Stegodons, diemetradons and all their bones, pal, and most of the bones are still walking around inside them." } },
      choices = {
        { text = "So you want me to kill them for bones?", next = "terror_stance" },
        { text = "What do the Marshals want with bones?", next = "terror_stance" },
      },
    },
    terror_stance = {
      big = true,
      lines = { { id = "ts_default", text = "Wil and Hol want to study the crater's history, pal, and a bone's a bone to a scholar. They won't care whether it's from an ancient stegodon or one that tried to eat us last Tuesday, and the Expedition pays the same either way." } },
      choices = {
        { text = "Fair trade. Those beasts would eat you.", next = "BACK", reply = "See? You get it, pal! A bone's a bone, and a goblin who gets eaten for authenticity doesn't get paid at all.", fx = { align = { honor = -1 } } },
        { text = "Lying to your own leaders is shameful, Spark.", next = "BACK", reply = "Shameful, sure, but shame doesn't have teeth, pal, and the devilsaurs do. I'll feel bad about it later, from somewhere far away.", fx = { align = { honor = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    dadanga = {
      lines = { { id = "d_default", key = true, text = "Yeah, yeah, I know Dadanga dislikes smoke. From the smell of it, pal, Dadanga also dislikes bathing, and I'd pay good money to change that." } },
      choices = {
        { text = "That's unkind.", next = "dadanga_unkind" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    dadanga_unkind = {
      lines = { { id = "du_default", text = "It's honest, pal, which is different. Petra's lovely, the kodo's lovely, and I'd still rather sleep upwind of both of 'em." } },
      choices = { { text = "Upwind of both. I'll remember that.", next = "BACK", fx = { affinity = 1 } } },
    },
    marshals = {
      lines = { { id = "m_default", text = "Officially, they think the bones are dug up, the old-fashioned way, by me. Unofficially, pal, I'm a very good digger when you're the one doing the digging, and I'm a very good manager when it comes to taking the credit." } },
      choices = { { text = "Your secret's safe with me.", next = "BACK", fx = { affinity = 1 } } },
    },
    out = {
      lines = { { id = "o_default", text = "Gadgetzan first, pal, for a bath, a bed and a drink with ice in it. Then I'd go somewhere cold and boring, like Everlook, and sell shovels to people who don't know any better." } },
      choices = {
        { text = "And the expedition? You'd just leave them?", next = "out_stance" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    out_stance = {
      big = true,
      lines = { { id = "os_default", text = "Look, pal, I like the Marshals fine, but liking somebody isn't a reason to get eaten next to 'em. My contract says chief digger, not chief martyr, and I've read the small print twice." } },
      choices = {
        { text = "You signed on. See the job through.", next = "BACK", reply = "See it through? Pal, the job's gonna see me through a raptor's gullet if I stay. I'll think about it, but I'm keepin' my bags packed.", fx = { align = { honor = 1 } } },
        { text = "Fair. Nobody's owed your life for a wage.", next = "BACK", reply = "Finally, somebody with a head for contracts! My life's not on the payroll, pal, and I've read the fine print twice.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    flyer = {
      lines = { { id = "fl_default", text = "I called it a flaming coffin once, pal, and I stand by that, but a flaming coffin that leaves the crater beats a comfy tent that doesn't. Shizzle's asking forty gold a seat, which is robbery, and I'm still thinkin' about it." } },
      choices = { { text = "Wait until it lands somewhere safe twice.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
    miner = {
      lines = { { id = "mi_default", text = "Dig where somebody else already dug, pal, and bring a big friend. That's the whole art, and it's served me well and cheap." } },
      choices = { { text = "Words to live by, I suppose.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    druid = {
      lines = { { id = "dr_default", text = "Wrong? They try to eat us every day, pal! If it makes you feel better, bring me bones from the ones that charge first, because that's self-defence, and I'll write it down in the ledger if you like." } },
      choices = { { text = "That's not how it works, Spark.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Chief digger, Marshal Expeditions, pal. It sounded important when I signed, and it means I hold the shovel and the blame." } },
    advice = { { id = "tp_ad", text = "Read the brochure carefully, pal, and then assume everything it doesn't mention wants to eat you and isn't covered." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's got cold drinks and a bank and no dinosaurs, pal, and I'd give everything I've got to be sitting there right now. I'd even pay full price." } },
    booty_bay = { { id = "tp_booty_bay", text = "In Booty Bay I could at least drown in style, buddy. Here I'm going to get eaten by something with a bill I can't pay." } },
    steamwheedle = { { id = "tp_steamwheedle", text = "The Cartel's lawyers drew up my contract, and I read every word of it, and it still somehow says I'm stuck here. That's craftsmanship, that is." } },
    explorers_league = { { id = "tp_explorers_league", text = "The League wants bones, the boss wants bones, and I dig bones, and nobody ever asks what the bones want. The bones want to stay buried, pal, I'm sure of it." } },
    _none = { { id = "tp_none", text = "Couldn't tell you, pal. I've been in this crater so long I've forgotten what the rest of the world looks like, and what a decent wage looks like too." } },
  },
}
