-- Speaking your mind (0.82.0): after an "Ask about..." answer, the player can say what they
-- think of it, and the NPC answers that. One P:Views per topic (views_*.lua hold the named
-- topics). A view is a reply like any other: text (15 words or fewer), when, fx. Views with
-- fx.align are stances (statements, at least two opposing ones per topic); the player can
-- give one view per topic to each person. Its `replies` are how the NPC takes it, picked like
-- lines (conditions on the player: `faction`, `race`, `class`, `disposition`...); a reply's
-- fx (usually affinity) applies too. An NPC can add its own: `views = { [topic] = {...} }`
-- and `viewReplies = { [viewId] = { lines } }` on the NPC.
--
-- Here: "_shrug" (the fallback answer when no reply fits), "_any" (for every topic with no
-- views of its own) and the "Ask anyone" topics.
local P = RPGDialogueAPI:Pack("rpgd.world")

P:Views { topic = "_shrug", views = { { id = "shrug", text = "", replies = {
  { id = "s1", text = "Give me a moment. I thought I knew what you'd say, and I was wrong." },
  { id = "s2", text = "I'd like to hear the rest of that thought sometime." },
  { id = "s3", text = "I wish I could give you a better answer. I'm still making up my own mind." },
  { id = "s4", when = { faction = "Horde" }, text = "I know a few warriors who'd argue that with you all night. I'll leave you to it." },
  { id = "s5", when = { faction = "Alliance" }, text = "I think the whole street heard you, {g:lad|lass}. Come a little closer." },
} } } }

-- Every topic without views of its own.
P:Views { topic = "_any", views = {
  { id = "thanks", text = "I'll remember who took the time to tell me. Thank you.", fx = { trait = { kind = 1 } }, replies = {
    { id = "a", text = "You're welcome. I had to ask three different people before I got a straight answer myself.", fx = { affinity = 1 } },
    { id = "b", text = "Oh, stay a moment. Is there anything I ought to go over again?", fx = { affinity = 1 } },
    { id = "c", when = { disposition = { max = 34 } }, text = "A little courtesy helps. We still have a few things to settle, you and I." },
    { id = "goblin", when = { npcRace = "Goblin" }, text = "I usually charge for that sort of thing. Remember who gave you a bargain, too.", fx = { affinity = 1 } },
    { id = "dwarf", when = { npcRace = "Dwarf" }, text = "Aye, and if I left anything out you know where to find me.", fx = { affinity = 1 } },
    { id = "tauren", when = { npcRace = "Tauren" }, text = "When the next traveler asks, will you take a moment for them as well?", fx = { affinity = 1 } },
  } },
  { id = "doubt", text = "I've heard two versions now. I'm not sure I believe either one.", fx = { trait = { skeptical = 1 } }, replies = {
    { id = "a", text = "Who told you the other one? I'd like to know where we started telling it differently." },
    { id = "b", text = "Fair enough. I'd have asked around too if I had to act on it." },
    { id = "c", when = { disposition = { min = 60 } }, text = "Between us, there's a part I'm still unsure of. I'll ask again when I get the chance." },
    { id = "orc", when = { npcRace = "Orc" }, text = "If you think I lied to you, say it plainly. I can take it." },
    { id = "gnome", when = { npcRace = "Gnome" }, text = "Two versions? Tell me exactly where they differ, while I still remember what I said." },
    { id = "goblin", when = { npcRace = "Goblin" }, text = "I'd believe the one that costs you less, pal. What did the other fellow want for his trouble?" },
  } },
  { id = "go", text = "I want to see for myself. I won't drag you along, I promise.", fx = { trait = { brave = 1 } }, replies = {
    { id = "a", text = "You might have to drag me back if I went. Tell me how you get on, will you?" },
    { id = "b", text = "You have the look of someone who's already halfway out the door. Go carefully." },
    { id = "c", when = { maxLevel = 15 }, text = "I admire your nerve. Find someone who's been there before and take them along the first time." },
    { id = "troll", when = { npcRace = "Troll" }, text = "Good, mon. I got plans for these feet and they all involve staying right here." },
    { id = "scourge", when = { npcRace = "Scourge" }, text = "I'm quite content where I am. I've done enough dragging of feet for one lifetime." },
    { id = "nightelf", when = { npcRace = "NightElf" }, text = "Take your time when you get there. Sometimes you have to sit very still before you see anything at all." },
  } },
} }

-- "Their story" offers three choices. The middle one changes after the first visit
-- so that both the sympathetic and the dismissive stance stay within reach.
P:Views { topic = "background", views = {
  { id = "sorry", text = "I'm sorry. That must have been hard to live through.", fx = { align = { light = 1 }, trait = { kind = 1 } }, replies = {
    { id = "a", text = "I was hoping somebody would say that. I didn't expect it to be you.", fx = { affinity = 1 } },
    { id = "b", text = "Thank you for letting me finish. I usually stop well before I get to that part.", fx = { affinity = 1 } },
    { id = "c", when = { disposition = { max = 34 } }, text = "I didn't ask you to feel sorry for me. Let's leave it there." },
    { id = "scourge", when = { npcRace = "Scourge" }, text = "I used to think I would forget it all once I died. Here we are.", fx = { affinity = 1 } },
    { id = "dwarf", when = { npcRace = "Dwarf" }, text = "Aye, well, sit with me a little longer and we'll call that a start.", fx = { affinity = 1 } },
    { id = "orc", when = { npcRace = "Orc" }, text = "I would have sent them away. It took me a long time to learn to accept help.", fx = { affinity = 1 } },
  } },
  { id = "respect", when = { metBefore = true }, text = "You've earned my respect. I doubt I'd have managed half as well.", fx = { trait = { kind = 1 } }, replies = {
    { id = "a", text = "I had a good deal of help, and a few days I'd be ashamed to tell you about.", fx = { affinity = 1 } },
    { id = "b", text = "I used to wonder how I'd manage the next morning. I hadn't thought of that in years." },
    { id = "tauren", when = { npcRace = "Tauren" }, text = "My elders would tell you exactly how much help I needed. I hope you meet them." },
    { id = "gnome", when = { npcRace = "Gnome" }, text = "If you'd seen my first attempt, you might feel considerably better about your chances." },
    { id = "human", when = { npcRace = "Human" }, text = "I said much the same thing to someone once. I think I understand now why they looked so surprised." },
  } },
  { id = "mine", when = { metBefore = false }, text = "That sounds close to home. I've never quite managed to tell my own story.", fx = { trait = { honest = 1 } }, replies = {
    { id = "a", text = "You needn't tell me any more. It's a comfort to know you understand.", fx = { affinity = 1 } },
    { id = "b", text = "I wondered why you went so quiet just then. Take your time." },
    { id = "nightelf", when = { npcRace = "NightElf" }, text = "Then let us sit together for a moment. We have time." },
    { id = "troll", when = { npcRace = "Troll" }, text = "I know that look, friend. We can talk about something else till it passes." },
    { id = "scourge", when = { npcRace = "Scourge" }, text = "We can compare the parts we leave out some other time. I think I've said enough for today." },
  } },
  { id = "bored", text = "Save the sad story. I've heard worse before breakfast.", fx = { align = { light = -1 }, trait = { cruel = 1 } }, replies = {
    { id = "a", text = "Then why did you ask? I'll remember to spare you the trouble next time.", fx = { affinity = -1 } },
    { id = "b", text = "I thought you wanted to know me. I see I was wrong.", fx = { affinity = -1 } },
    { id = "orc", when = { npcRace = "Orc" }, text = "You asked for my story. Next time find someone with a happier one.", fx = { affinity = -1 } },
    { id = "goblin", when = { npcRace = "Goblin" }, text = "You want the short version? Next time you ask me anything, it's cash up front.", fx = { affinity = -1 } },
    { id = "dwarf", when = { npcRace = "Dwarf" }, text = "And here I was about to ask you to stay for supper. Off with you.", fx = { affinity = -1 } },
  } },
} }

-- "Their work".
P:Views { topic = "trade", views = {
  { id = "admire", text = "You make that look easy. I've a feeling it took years.", fx = { align = { order = 1 }, trait = { kind = 1 } }, replies = {
    { id = "a", text = "Long enough that I sometimes forget which parts used to give me trouble.", fx = { affinity = 1 } },
    { id = "b", text = "I'm glad you noticed. I've been trying to get a little faster at it." },
    { id = "gnome", when = { npcRace = "Gnome" }, text = "I've spent years finding ways to save a few seconds. Would you like to see the slow way?", fx = { affinity = 1 } },
    { id = "dwarf", when = { npcRace = "Dwarf" }, text = "Aye, and I can still remember the first day I managed it without help.", fx = { affinity = 1 } },
    { id = "troll", when = { npcRace = "Troll" }, text = "You see it on a good day, mon. Come back the morning after a feast.", fx = { affinity = 1 } },
  } },
  { id = "learn", text = "If you ever take on an apprentice, I'd like to try my hand.", fx = { trait = { curious = 1 } }, replies = {
    { id = "a", text = "Come early, then. You learn a great deal from watching how a day's work begins." },
    { id = "b", when = { class = { "WARRIOR", "ROGUE", "HUNTER" } }, text = "Let me see your hands. Some of those old blisters might actually be useful." },
    { id = "goblin", when = { npcRace = "Goblin" }, text = "I can teach you the first lesson for free. Always agree on your wages before you start." },
    { id = "nightelf", when = { npcRace = "NightElf" }, text = "My first teacher made me watch for a whole season. I should think a morning would be enough for you." },
    { id = "orc", when = { npcRace = "Orc" }, text = "I'd start you on the worst job I have. I still remember wanting to quit before the first meal." },
  } },
  { id = "dull", text = "I'd go mad doing that every day. I'd sooner fight a bear.", fx = { align = { order = -1 }, trait = { brave = 1 } }, replies = {
    { id = "a", text = "I've never had to explain to a healer why I picked a fight with a bear.", fx = { affinity = -1 } },
    { id = "b", text = "You might find you like having the same place to come home to every evening." },
    { id = "tauren", when = { npcRace = "Tauren" }, text = "The bear may already have plans for the day.", fx = { affinity = -1 } },
    { id = "scourge", when = { npcRace = "Scourge" }, text = "I have seen what a bear leaves behind. You'd be surprised how much of it we can put back together.", fx = { affinity = -1 } },
    { id = "gnome", when = { npcRace = "Gnome" }, text = "I've made a very careful study of my chances against a bear. I'll stick to my work.", fx = { affinity = -1 } },
  } },
} }

-- "A little advice".
P:Views { topic = "advice", views = {
  { id = "heed", text = "I'll take your advice. I've got enough scars from ignoring good sense.", fx = { align = { order = 1 }, trait = { cautious = 1 } }, replies = {
    { id = "a", text = "I can point to a few of my own if you ever need convincing.", fx = { affinity = 1 } },
    { id = "b", text = "Good. I was afraid I'd have to tell you how I learned that lesson." },
    { id = "orc", when = { npcRace = "Orc" }, text = "Show me the worst one sometime and I'll show you mine.", fx = { affinity = 1 } },
    { id = "scourge", when = { npcRace = "Scourge" }, text = "Hang on to the skin they're on. You'd miss it more than you think.", fx = { affinity = 1 } },
    { id = "nightelf", when = { npcRace = "NightElf" }, text = "I have one scar so old that I remember the warning better than the wound.", fx = { affinity = 1 } },
  } },
  { id = "own_way", text = "I'll risk it. You can tell me you were right when I get back.", fx = { align = { order = -1 }, trait = { brave = 1 } }, replies = {
    { id = "a", text = "Come back in one piece and I'll be happy to admit I was wrong." },
    { id = "b", when = { disposition = { max = 44 } }, text = "Why ask me if you'd already made up your mind?", fx = { affinity = -1 } },
    { id = "goblin", when = { npcRace = "Goblin" }, text = "Can I get that in writing? I know two people who'll bet good money you won't admit it." },
    { id = "dwarf", when = { npcRace = "Dwarf" }, text = "Aye, and ye can buy the first round while I tell you." },
    { id = "human", when = { npcRace = "Human" }, text = "I'll settle for seeing you walk back through here on your own two feet." },
  } },
  { id = "heard", text = "Someone I knew followed that advice and died. I'm wary of trying it.", fx = { trait = { skeptical = 1 } }, replies = {
    { id = "a", text = "I'm sorry. I wish you'd told me sooner, before I went on about it." },
    { id = "b", text = "What went wrong? If I've been giving people bad advice I need to know." },
    { id = "gnome", when = { npcRace = "Gnome" }, text = "Oh, dear. Could you go through what happened, one step at a time?" },
    { id = "tauren", when = { npcRace = "Tauren" }, text = "I would know their name, if you are willing to tell me. I will remember them whenever I speak of this." },
    { id = "scourge", when = { npcRace = "Scourge" }, text = "Did you get a chance to ask what went wrong? Around here we sometimes do." },
  } },
} }

-- "Latest rumors".
P:Views { topic = "rumors", views = {
  { id = "more", text = "I'll ask around. I want to know who told it first.", fx = { trait = { curious = 1 } }, replies = {
    { id = "a", text = "If you find out, come back and tell me. I've been wondering that myself.", fx = { affinity = 1 } },
    { id = "b", text = "Leave my name out of it, would you? I promised I wouldn't tell a soul." },
    { id = "troll", when = { npcRace = "Troll" }, text = "Ask three people and see which name you hear twice, mon.", fx = { affinity = 1 } },
    { id = "nightelf", when = { npcRace = "NightElf" }, text = "I may have heard it once before, years ago. Give me a little while to remember where.", fx = { affinity = 1 } },
    { id = "goblin", when = { npcRace = "Goblin" }, text = "When you find the source, send them my way. There's money in hearing things first.", fx = { affinity = 1 } },
  } },
  { id = "gossip", text = "I wouldn't bet a bent copper on that story.", fx = { align = { order = 1 }, trait = { skeptical = 1 } }, replies = {
    { id = "a", text = "Neither would I, but I thought you'd want to hear it before everyone else did." },
    { id = "b", text = "Fine, I'll keep the next one to myself.", fx = { affinity = -1 } },
    { id = "goblin", when = { npcRace = "Goblin" }, text = "Then we agree on the price. Did you notice how much I charged you?" },
    { id = "dwarf", when = { npcRace = "Dwarf" }, text = "I'd put a pint on the first half. I have my doubts about the rest." },
    { id = "human", when = { npcRace = "Human" }, text = "I nearly kept it to myself. It sounded a good deal more convincing when I heard it." },
  } },
  { id = "trouble", text = "If there's trouble brewing, I want first chance at the work.", fx = { align = { honor = -1, order = -1 }, trait = { brave = 1 } }, replies = {
    { id = "a", text = "You and three others so far. You'll have to get up early." },
    { id = "b", when = { class = { "PALADIN", "PRIEST" } }, text = "I was hoping you'd offer to help. Someone may need you before they've had time to find the money." },
    { id = "orc", when = { npcRace = "Orc" }, text = "You'll have to move quickly. Half the warriors here heard the same story." },
    { id = "tauren", when = { npcRace = "Tauren" }, text = "Go and see who needs your help before you begin naming a price." },
    { id = "troll", when = { npcRace = "Troll" }, text = "You heard the part about trouble, mon. Did you hear anybody offer to pay?" },
  } },
} }
