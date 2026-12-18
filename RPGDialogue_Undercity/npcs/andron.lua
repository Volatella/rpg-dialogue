-- Andron Gant, at his shop by the Apothecarium. Voice: bibles/andron.md
-- A cheerful drunk who deals in curiosities, talks too much, and has friends outside the city he shouldn't.
local P = RPGDialogueAPI:Pack("rpgd.undercity")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "andron", id = TODO_NPC("Andron Gant"), name = "Andron Gant",
  bible = "bibles/andron.md", role = "vendor", tier = "quest",
  communities = { "undercity" }, temper = { "jovial" }, values = { "greedy", "generous" },
  notices = { "drink", "purse" },
  impression = {
    first = "His carelessness about his business partners made me uneasy.",
    third = "{name} met Andron Gant, a tipsy dealer in curiosities near the Undercity's Apothecarium.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my friend! Come in, come in, and pardon the... hic... the smell, as always." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, you. Come in, I suppose, and pardon the smell, or don't." },
    { id = "g_hic", text = "Well, isn't this a surprise? Come in, come in, and pardon the... hic... the smell." },
    { id = "g_back", when = { metBefore = true }, text = "My friend! I remember you, I think, or someone with your face. Sit down, there's a stool somewhere." },
    { id = "g_tablet", when = { questActive = TODO_QUEST("Delivery to Andron Gant") }, text = "Is that the tablet Jediga sent from Azshara? Oh, the scholars upstairs will weep, if they still can." },
    { id = "g_away", when = { away = 14 }, text = "Where've you been these {away}? I've had nobody to drink at but the rats, and they never buy a round." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've come up in the world since I saw you last, haven't you? I can always tell a rising star, it's my one talent." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "People are saying nice things about you around the quarter, which is more than they say about me. Drink to that?" },
  },

  notice = {
    { id = "n_drunk", cat = "drink", when = { drunk = { min = 1 } },
      text = "You've had a few too! Oh, that's lovely, I hate drinking alone, and I do so much of it." },
    { id = "n_purse", cat = "purse", when = { money = { min = 50000 } },
      text = "You jingle when you walk, friend. Careful, because in this city that's the loudest sound there is." },
  },

  start = "hello",
  nodes = {
    dd_syndicate = {
      lines = { { id = "dd_syndicate_default", text = "Nervous? Me? I'm a merchant, friend, and merchants are always a little nervous; it's good for business. It's only that some of my suppliers come down from the Alterac hills, and they've been paying late since you started your little hunt." } },
      choices = {
        { text = "Then perhaps you should find better suppliers.", next = "BACK", reply = "Perhaps I should, and perhaps you'll keep that remark between the two of us. Is that a deal? Lovely.", fx = { align = { honor = 1 } } },
        { text = "I could keep my blade away from your suppliers, for a price.", next = "BACK", reply = "Now you're talking like a proper Undercity shopkeeper. I'll think on it, and you'll forget we spoke, won't you?", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind, Andron.", next = "BACK" },
      },
    },

    op_alterac = {
      big = true,
      lines = {
        { id = "opal_default", text = "I deal with everyone, friend, though I don't paint the Syndicate's name on my sign. Some say Alterac's old lords had a fair grievance when Terenas took their lands, and some say Perenolde sold his allies to the orcs and his heirs ought to hang. Where do you stand?" },
      },
      choices = {
        { text = "Perenolde betrayed his allies. His heirs deserve nothing.", next = "op_alterac_r1", fx = { align = { honor = 1 }, opinion = { alterac = "traitors" } } },
        { text = "Lords lose their lands. Taking them back is only sensible.", next = "op_alterac_r2", fx = { affinity = 1, align = { honor = -1 }, opinion = { alterac = "sympathy", syndicate = "sympathy" } } },
        { text = "Alterac stood with the Horde once. I won't spit on them.", next = "op_alterac_r3", fx = { opinion = { alterac = "useful" } }, when = { race = "Orc" } },
        { text = "Dead kingdoms don't interest me, Andron.", next = "BACK" },
      },
    },
    op_alterac_r1 = {
      lines = { { id = "opal_r1", text = "Soldiers make terrible customers, and you sound like one. I'll keep my friends' names to myself, then." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    op_alterac_r2 = {
      lines = { { id = "opal_r2", text = "Now there's a reasonable sort of person, and I know people who like reasonable sorts. Keep that thought, friend, and keep it quiet." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    op_alterac_r3 = {
      lines = { { id = "opal_r3", text = "Ha! You know your history, and so do my acquaintances, though they'd much rather you didn't mention it in company." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Andron Gant, dealer in old and interesting things, at your service. The apothecaries upstairs pay very well for curiosities, and I know some people who know where curiosities are." },
        { id = "h_tablet_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Delivery to Andron Gant"), days = 3 } },
          text = "The Tablet of Markri, in my own hands! Take this note to Jediga, and the payment with it. I think I counted it right; I usually do, mostly." },
        { id = "h_messenger", when = { questActive = TODO_QUEST("The Deathstalkers"), class = "ROGUE" },
          text = "Ah, yes, I've been expecting you. I trust our mutual acquaintances are pleased with what I've sent them so far, though I don't suppose they'd tell the messenger, would they?" },
        { id = "h_after", when = { questDone = TODO_QUEST("The Deathstalkers"), class = "ROGUE" },
          text = "My favorite messenger! I told them I'd rather they kept sending you, and here you are. Somebody's finally listening to me." },
        { id = "h_mage", when = { class = "MAGE" },
          text = "Ah, a mage, a discerning eye! You'll like my stock, or the bits I'm allowed to show you. Old highborne stuff, mostly, and some of it still hums." },
        { id = "h_dd_syndicate", tags = { "news" }, when = { killed = { name = "Syndicate", min = 30 } },
          text = "Oh, it's you, the one who's been killing all those Syndicate fellows in the hills. Not that I'd know any of them, of course, but do be careful who you're seen with, friend." },
      },
      again = {
        { id = "h_again", text = "I'm in no hurry, friend, and the bottle isn't either." },
        { id = "h_again2", text = "Yes, yes, I'm listening. Mostly." },
      },
      choices = {
        { text = "What sort of things do you deal in?", next = "trade" },
        { text = "You seem to know a great many people.", next = "friends" },
        { text = "You drink a lot for a dead man.", next = "drink" },
        { text = "Tell me about the Tablet of Markri.", next = "markri", when = { questDone = TODO_QUEST("Delivery to Andron Gant") } },
        { text = "Our acquaintances want more from you, Andron.", next = "ledger", when = { questActive = TODO_QUEST("The Deathstalkers"), class = "ROGUE" } },
        { text = "Let's do business.", next = "BUSINESS" },
        { text = "I'll leave you to your bottle.", next = "END" },
        { text = "You seem nervous about those Syndicate kills, Andron.", next = "dd_syndicate", when = { killed = { name = "Syndicate", min = 30 } } },
      },
    },

    trade = {
      lines = { { id = "tr_default", text = "Old books, old stones, old anything, really, as long as some scholar upstairs thinks it'll tell him how the world works. I don't ask what they do with it, because the answers are always longer than the questions." } },
      choices = {
        { text = "You must travel far to find these things.", next = "trade_find" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    trade_find = {
      lines = { { id = "tf_default", text = "I don't find anything, friend, I hardly leave the city! People bring them to me, goblins and travelers and sorts like you, and I pay them, and the apothecaries pay me a little more." } },
      choices = {
        { text = "A good business, if it's honest.", next = "trade_honest" },
        { text = "Do you ever deal with the Syndicate?", next = "op_alterac" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    trade_honest = {
      big = true,
      lines = { { id = "th_default", text = "Honest enough, honest enough. Everyone gets paid, nobody gets hurt, and if a few of my friends are people the Dark Lady wouldn't invite to dinner, well, she doesn't invite me either." } },
      choices = {
        { text = "Careful, Andron. Somebody might be listening.", next = "BACK", reply = "Somebody's always listening, friend, that's half my business. Keep your voice down and buy something.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Who's to know? Keep your friends quiet and rich.", next = "BACK", reply = "A person after my own heart! Quiet and rich, the best kind of friends, and I'll introduce you to a few.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    friends = {
      lines = { { id = "fr_default", text = "Oh, all sorts! There's Jediga out in Azshara, who's very sharp, and some gentlemen up in the Alterac hills who like to know what goes on in the city. They're very generous for gentlemen in the hills." } },
      choices = {
        { text = "What do they want to know?", next = "friends_know" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    friends_know = {
      lines = { { id = "fk_default", text = "Little things, nothing important! Who's coming and going, what the Apothecarium's buying, that sort of gossip. I write it all down in a book so I don't forget, because I do forget, terribly." } },
      choices = {
        { text = "You write it down? That seems unwise.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    drink = {
      lines = { { id = "dr_default", text = "I can't taste a thing, friend, not since the plague, but I remember that it used to make the room warm. I keep drinking in case it remembers too." } },
      choices = {
        { text = "That's sad, Andron.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Then pour me one.", next = "BACK", fx = { affinity = 2 } },
      },
    },

    markri = {
      lines = { { id = "ma_default", text = "A highborne tablet, and Markri was very good at calling things up, elementals especially. Some of the mages upstairs want to learn the old spells, and they'll pay a fortune to be the first to try them." } },
      choices = {
        { text = "Is that safe?", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    ledger = {
      lines = { { id = "le_default", text = "Of course they do. The ledger's on the bookshelf behind me; take it with my regards, and tell them I'd like it to be you who comes next time, because you've a trustworthy face." } },
      choices = {
        { text = "I'll be sure to tell them.", next = "BACK", fx = { trait = { discreet = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You're good company, my friend, and I've had little of it since the... hic." },
    },
    grievance = {
      { id = "dp_gv", text = "You've been rude, and I'm too drunk to pretend I didn't notice." },
    },
    background = { { id = "tp_bg", text = "A merchant before the plague, and a merchant after, only now I can't taste the wine. That's the whole tragedy, really." } },
    advice = { { id = "tp_ad", text = "Always count the coin twice, friend, and if you can't, find someone sober to do it." } },
    syndicate = { { id = "tp_syndicate", text = "The Syndicate? Never heard of them, no, not at all. Is that the time?" } },
    forsaken = { { id = "tp_forsaken", text = "Oh, the Forsaken are wonderful customers, my friend, they never haggle over the price of a dead man's ring because they know exactly what it's worth! I've made more friends down here than I ever did up top." } },
    lordaeron = { { id = "tp_lordaeron", text = "Lordaeron left a great many treasures lying about when it fell, and somebody ought to find them good homes. I like to think of myself as a sort of librarian." } },
    dalaran = { { id = "tp_dalaran", text = "The mages of Dalaran have the finest curios in the world locked away behind their shields. If they ever open those gates, I'll be first in line with a cart." } },
    alterac = { { id = "tp_alterac", text = "Alterac's nobles were never short of pretty things, and some of them were never short of debts either. I'd say no more about that, if I were you." } },
    _none = { { id = "tp_none", text = "No idea, friend, but I know someone who might, for a price. Everybody knows someone." } },
  },
}
