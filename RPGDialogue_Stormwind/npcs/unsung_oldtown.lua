-- Old Town tradesfolk with no quests: Heavy Handed Weapons, the Protective Hide's skinner,
-- supplier and bag seller, and the recipe man upstairs at the Pig and Whistle.
-- Voice: bibles/unsung.md
local P = RPGDialogueAPI:Pack("rpgd.stormwind")
local TODO_NPC = P.TODO_NPC

-- Gerik Koen: two-handed weapons; a big man who sells big steel and likes soldiers.
P:NPC {
  key = "gerik_koen", id = TODO_NPC("Gerik Koen"), name = "Gerik Koen", title = "Two Handed Weapon Merchant",
  bible = "bibles/unsung.md", role = "vendor", tier = "service",
  communities = { "stormwind" }, temper = { "hearty" }, values = { "strength", "honest" },
  notices = { "class", "kit", "lock_armor" },
  impression = {
    first = "He sells nothing that can be swung with one hand.",
    third = "{name} met Gerik Koen of Heavy Handed Weapons in Old Town.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again, soldier! I've a new greatsword in that's just your weight, and I'd love to see you swing it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Lift what you like, pay for what you take, and don't swing it near the window." },
    { id = "g_default", text = "Welcome! If you can lift it, I'll sell it to you, and if you can't, I'll sell it to you anyway." },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Still swinging that blade with both hands, I hope." },
  },
  notice = {
    { id = "n_warrior", cat = "class", when = { class = { "WARRIOR", "PALADIN" } }, place = "before",
      text = "Now there's a pair of shoulders made for a greatsword. Come here and try this one, and tell me it doesn't feel like it was waiting for you." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } }, place = "before",
      text = "That weapon's nearly done for, friend. Have it mended at a smith before you trust your life to it again." },
    { id = "n_lock_trance", cat = "lock_armor", when = { class = "WARLOCK", aura = { 17941 } },
      text = "Your hands are smoking, and not from any fire, so don't you go picking up a greatsword while they're like that. I've seen what happens to a grip when shadow gets into the leather." },
  },
  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "The good ones do. A shaman with a greatsword would be a sight. Come back and I'll find you one." } },
      choices = {
        { text = "A weapon merchant should tell the buyer if a blade's too heavy.", next = "BACK", reply = "Course I tell them, friend, though I'll still sell it to them if they insist.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell the heaviest sword to the weakest recruit; it costs more.", next = "BACK", reply = "And then he drops it in the first fight, and some orc picks it up and uses it on him.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "A good weapon earns its place in battle. I'll look.", next = "BACK", reply = "That's the spirit! I've a two-hander in the back that'd look grand next to your totems.", fx = { align = { honor = 1 } } },
        { text = "Greatswords are slow. I'll stick with my axe.", next = "BACK", reply = "Slow, aye, but when it lands, nobody's getting up. Still, a good axe is a fine choice.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Once, a Defias lad who got it as far as the door and then couldn't lift it over the step. The Watch found him sitting on it in the street, too proud to leave it and too tired to carry it." } },
      choices = {
        { text = "Poor lad. I hope the Watch went easy on him.", next = "BACK", reply = "They did, mostly, and I'll admit I laughed. He bought a dagger from me a month later.", fx = { align = { light = 1 } } },
        { text = "The Stockade's full of fools like that, and rightly so.", next = "BACK", reply = "Full and getting fuller, and some of them are my customers. I'll not complain about the Stockade's business.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Only as something for that big friend of yours to hide behind, I'd think. I've heard the voidwalkers carry their own fists, and I've no wish to meet whoever taught one to swing an axe." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Only as something for your demon to stand behind, I'd think, though looking at yours, it doesn't seem the sort to need one. I've no wish to meet the warlock who taught a thing like that to swing an axe, so keep it away from my racks, in case it learns by watching." },
      },
      choices = {
        { text = "I'll keep my large, quiet friend away from your axes.", next = "BACK", reply = "Thank you kindly. I've seen what one of those does to a display rack.", fx = { align = { light = 1 } } },
        { text = "My friend with an axe would be something to see, Gerik.", next = "BACK", reply = "It would, and I'd sell it the axe, and then I'd lock the door behind it.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "A greatsword ends an argument before it starts, and a maul ends it before the other fellow's even finished thinking. A shield's a fine thing, but some days you need to hit something harder than it can bear." } },
      choices = {
        { text = "A shield protects others. I'll keep mine.", next = "BACK", reply = "Fair enough, and good on you. Somebody has to stand in front of the others.", fx = { align = { order = 1 } } },
        { text = "Give me the biggest maul you've got.", next = "BACK", reply = "Now we're talking! I've a maul in the back that would flatten a gnoll's whole family.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "The clever ones do, because a polearm keeps the beast at arm's length while the arrows do their work. A boar spear's the oldest hunting weapon in Elwynn, and it's still one of the best." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "The clever ones do, because a polearm keeps the beast at arm's length while the arrows do their work. Your {pet} would hold a beast in place while you drive the spear home, I'd bet. A good team, the pair of you." },
      },
      choices = {
        { text = "A spear and a steady hand. That's the old way.", next = "BACK", reply = "The old way's the best, and the boars haven't changed much either. I'll find you a good one.", fx = { align = { order = 1 } } },
        { text = "Arrows are enough. I don't need a spear.", next = "BACK", reply = "Until the boar's on top of you, aye. Keep it in mind.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "If you like, though most of my customers would rather have them sharpened than blessed. Still, a blessing can't hurt, and a soldier going into Westfall needs all the help he can get." } },
      choices = {
        { text = "Every blade that protects the innocent deserves a blessing.", next = "BACK", reply = "That's a fine thought, and I'll ask a priest to bless the next lot. Good for business, too.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A sharp edge does more than any blessing, Gerik.", next = "BACK", reply = "You sound like my customers, and I agree with you. Still, I'll take a blessing if it's free.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Strength, mostly, and the sense to know when not to swing. I've sold greatswords to fools who cut down their own banners, so I look for buyers who think first." } },
      choices = {
        { text = "Strength without restraint is no strength at all.", next = "BACK", reply = "That's the wisest thing anyone's said in this shop all week. Pick something heavy.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "In battle there's no time to think. Swing hard and true.", next = "BACK", reply = "Greatsword talk, that. Swing hard all you like, but mind your own banner.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest in my shop! You'll not lift anything here, I'd wager, but if you've come to bless the blades, I won't turn you away." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin! Now here's someone who'll appreciate a proper two-hander, and I've a hammer in the back that's waited a long while for a worthy arm." },
        { id = "h_default", text = "Gerik Koen, of Heavy Handed Weapons. Greatswords, great axes, mauls and polearms, and nothing you can hold in one hand, because one-handed folk can shop at Weller's." },
        { id = "h_priest", when = { class = { "PRIEST", "MAGE", "WARLOCK" } }, text = "You've wandered into the wrong shop, I think, unless you're buying for a friend. A greatsword would only drag you over, but you're welcome to look." },
        { id = "h_druid", when = { class = "DRUID" }, text = "A druid! I've a fine staff or two at the back, heavy enough to put a bear to sleep, though I suppose you'd rather be the bear." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "A rogue in a shop full of greatswords? You'll want daggers, friend, and Weller sells those, because nothing in here fits up a sleeve." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior! Now you're in the right shop. Nothing in here fits in one hand, and nothing in here is for the faint of heart." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter! I've polearms that'll keep a boar at bay and great axes for when it gets through, though most hunters stick with something lighter." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman! Swing a two-hander, do you? Your spirits would love the weight of it." },
      },
      again = {
        { id = "h_again", text = "Mind the edges on that rack, friend, and tell me what you're after." },
        { id = "h_again2", text = "I've nothing to do but polish, so ask." },
        { id = "h_again3", text = "Anything else on your mind? Talk while I oil this blade; it's good company for both of us." },
      },
      choices = {
        { text = "Show me your weapons.", next = "BUSINESS" },
        { text = "Why only two-handed weapons?", next = "why" },
        { text = "I'd guess all sorts buy blades from you.", next = "buyers" },
        { text = "What's the finest piece in the shop?", next = "finest" },
        { text = "How did you come by a shop like this?", next = "shop" },
        { text = "What's Old Town like, for those who live here?", next = "oldtown" },
        { text = "Those hands have swung a few of these themselves.", next = "hands" },
        { text = "Dwarven steel would put half these blades to shame.", next = "xdwarf", when = { race = "Dwarf" } },
        { text = "I served in the city guard before this.", next = "xguard", when = { origin = "human_city_guard" } },
        { text = "I sold my sword arm in Stromgarde for years.", next = "xsellsword", when = { origin = "human_stromgarde_sellsword" } },
        { text = "The heaviest thing I ever swung was a Westfall scythe.", next = "xfarmhand", when = { origin = "human_westfall_farmhand" } },
        { text = "Has anyone ever tried to steal a greatsword?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "What draws you to a two-handed weapon, Gerik?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "I doubt hunters have much use for polearms, Gerik.", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Would a greatsword serve someone who lets others do the fighting?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Shall I bless your greatswords, Gerik?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "What makes an arm worthy of your weapons, Gerik?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do soldiers prefer greatswords, Gerik?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good day, Gerik.", next = "END" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Big steel is what I'm good at, and a man ought to be good at one thing. A shield is for people who expect to lose, and I've never liked selling to people who expect to lose." } },
      choices = {
        { text = "Shields have saved a lot of lives.", next = "why2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    why2 = {
      lines = { { id = "w2_default", text = "So they have, and I'm being unfair, but a man's allowed to love his own shop. Tell me straight, what would you rather carry into a fight?" } },
      choices = {
        { text = "A shield, because I'd rather survive first and win second.", next = "BACK", reply = "A sensible choice, and Ander would be proud. I'll grudgingly sell you a shield.", fx = { align = { order = 1 }, trait = { cautious = 1 } } },
        { text = "Something big, so I can hit first and hit hard.", next = "BACK", reply = "Ha! That's the right answer. Let's find you something enormous.", fx = { align = { order = -1 }, trait = { brave = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    buyers = {
      lines = { { id = "b_default", text = "Warriors from the hall across the way, paladins from the Cathedral, and any soldier home from Redridge who's decided a sword wasn't enough. They come in tired and go out grinning." } },
      choices = {
        { text = "What's happening in Redridge, that soldiers come home so tired?", next = "buyers_redridge" },
        { text = "Do they ever come back?", next = "buyers_story" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    buyers_redridge = {
      lines = { { id = "br_default", text = "Orcs, friend, Blackrock orcs coming down out of the mountains, and gnolls in the hills besides. The lads tell me Lakeshire's holding, but only just, and the bridge has been half-built for longer than I've had this shop.",
          fx = { learn = { "blackrock", "redridge_gnolls" } } } },
      choices = {
        { text = "The crown should send more soldiers to Lakeshire.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    buyers_story = {
      lines = { { id = "bs_default", text = "Some come back to have their blade sharpened and tell me what it did, which I like. One came back last spring to sell me the sword I'd sold him, because he'd lost the arm that swung it, and he said he wanted it to go to someone who could use it properly." } },
      choices = {
        { text = "That's a hard sale to make.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    -- The finest piece
    finest = {
      lines = { { id = "f_default", text = "That one, over the counter, the claymore with the blue steel. Dwarven work from Ironforge, heavier than anything else in the shop, and four strong men have tried it and put it down again with a polite cough." } },
      choices = {
        { text = "What's the use of a sword nobody can swing?", next = "finest_story" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    finest_story = {
      lines = { { id = "fs_default", text = "One day someone will walk in who can, and I want to see their face when they lift it. A weapon like that is waiting for its owner, and it's not my place to hurry it." },
        { id = "fs_strong", when = { class = { "WARRIOR", "PALADIN" }, minLevel = 40 }, text = "One day someone will walk in who can, and I'll be honest, friend, you've the look of it. Lift it if you like; if you put it down with a cough, I'll not tell a soul." },
      },
      choices = {
        { text = "Maybe one day it'll be me.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    -- The shop and Old Town
    shop = {
      lines = { { id = "sh_default", text = "My father kept a forge on this street before the First War, and when the city came back up out of the ashes, I came back with it. I can't forge to save my life, so I sell what better men make, and I'm not ashamed of it." } },
      choices = {
        { text = "Who makes your steel, then?", next = "shop_smith" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    shop_smith = {
      big = true,
      lines = { { id = "ss_default", text = "Dwarves, mostly, from the District and from Ironforge, because nobody folds steel like a dwarf. A few pieces come from Stormwind's own smiths, and they're honest work, though I've had customers turn their noses up at anything that wasn't made under a mountain." } },
      choices = {
        { text = "Stormwind should arm its own soldiers with Stormwind steel.", next = "BACK", reply = "It should, aye, and someday it might. Until then, I'll buy dwarven and grumble.", fx = { align = { order = 1 } } },
        { text = "Buy the best steel, whoever forged it. Pride's no edge.", next = "BACK", reply = "There's sense in that, and the dwarves would agree. Pride's never sharpened anything.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    oldtown = {
      lines = { { id = "o_default", text = "Loud, crowded and honest, mostly, with the barracks at one end and the Pig and Whistle in the middle. There's a building round the corner full of very quiet people who never buy anything, and I've learned not to ask who they are." } },
      choices = {
        { text = "Quiet people? Who are they?", next = "oldtown_si7" },
        { text = "What's the Pig and Whistle like?", next = "oldtown_pig" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    oldtown_si7 = {
      big = true,
      lines = { { id = "os_default", text = "The crown's own eyes and ears, they say, though nobody says it loudly. They keep the city safe, I'm sure, and they know what every man on this street had for breakfast, and I can't decide whether that comforts me or not." } },
      choices = {
        { text = "A kingdom needs its spies. Better they watch than we burn.", next = "BACK", reply = "That's how I see it, most days. I'd rather they knew my business than the Defias did.", fx = { align = { order = 1 } } },
        { text = "Honest folk shouldn't be watched by their own crown.", next = "BACK", reply = "They shouldn't, but they are, and I keep my books clean for it. Mind your voice on this street.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    oldtown_pig = {
      lines = { { id = "op_default", text = "Full of soldiers and cooks and soldiers who think they're cooks, and the ale's honest even if the stew isn't. Kendor upstairs sells recipes, and he'll talk your ear off about pies if you let him." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    -- An observation
    hands = {
      lines = { { id = "ha_default", text = "A few, aye, in the Second War, in the pike line when the Horde came up through Hillsbrad. I carried a shield then, a good one, and an orc's axe split it like kindling, and the man beside me with a greatsword is the only reason I'm here selling them." } },
      choices = {
        { text = "So that's why you've no love for shields.", next = "hands_war" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hands_war = {
      big = true,
      lines = { { id = "hw_default", text = "That's the whole of it, and I know it's not fair to every shield in the world. The orcs who lived were penned in camps after the war, and now they've broken out and gone over the sea, and I never know what I think of it." } },
      choices = {
        { text = "After what they did, they should have stayed caged.", next = "BACK", reply = "Maybe they should have. I walk past the guards and I still remember what the orcs did.", fx = { align = { light = -1 } } },
        { text = "The war was over. Caging them forever was never justice.", next = "BACK", reply = "That's a brave thing to say in Old Town, and maybe a true one. I've no answer to it.", fx = { align = { light = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    -- Who the player is
    xdwarf = {
      lines = { { id = "xd_default", text = "Half of them are dwarven steel, friend, so you're shaming your own cousins. I'll not argue the point; the best piece in this shop came from a forge in Ironforge, and I tell everyone so." } },
      choices = {
        { text = "Then you've good taste, for a human.", next = "BACK", fx = { affinity = 1 } },
        { text = "Show me the dwarven pieces, then.", next = "finest" },
      },
    },
    xguard = {
      lines = { { id = "xg_default", text = "I'd wager you've carried one of my halberds on the gate, because the barracks buys them from me by the dozen. Heavy on a long watch, aren't they? Every guard says so, and every guard comes back for another." } },
      choices = {
        { text = "Heavy as sin. I'd not have traded it.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xsellsword = {
      lines = { { id = "xs_default", text = "Stromgarde, where they swing greatswords like other folk swing walking sticks! I've heard the old kingdom's in a bad way now, with ogres and the Syndicate in the hills, and the men you fought beside scattered." } },
      choices = {
        { text = "Scattered, or dead. I came south for honest work.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xfarmhand = {
      lines = { { id = "xf_default", text = "Ha! Then you've a better swing than most of the recruits I see, because a scythe's no toy and a harvest's a long day. I'm sorry for Westfall, friend, with all my heart; I hear there's more swinging out there now than any harvest needs." } },
      choices = {
        { text = "The Defias swing for nothing but themselves.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    second_war = { { id = "tp_second_war", text = "The orcs swung greataxes in the Second War, and only a man with a two-hander could meet them blow for blow. I sell nothing that can be swung with one hand, and I'm proud of it." } },
    gurubashi_arena = { { id = "tp_gurubashi_arena", text = "The fighters of the Gurubashi Arena buy greatswords from me now and then, and I've heard a few of them have won. I've also heard a few of them haven't, and I don't sell refunds." } },
    dark_iron = { { id = "tp_dark_iron", text = "The Dark Irons make greataxes that would split a shield in one blow, and I'd like to own one. I'd not sell it, mind, because I'd want it on my own wall." } },
    background = { { id = "tp_bg", text = "I've sold heavy steel in Old Town for years, in the one part of the city the Horde never managed to burn." } },
    _none = { { id = "tp_none", text = "No idea, friend. Greatswords, now, I could bore you with those until the lamps are lit." } },
  },
}

-- Maris Granger: skinning trainer; impatient, unsentimental, secretly glad of a real student.
P:NPC {
  key = "maris_granger", id = TODO_NPC("Maris Granger"), name = "Maris Granger", title = "Skinning Trainer",
  bible = "bibles/unsung.md", role = "trainer", tier = "service",
  communities = { "stormwind" }, temper = { "impatient" }, values = { "practical", "craft" },
  notices = { "craft", "class", "lock_soulstone" },
  impression = {
    first = "She has no time for tourists, only for those who mean it.",
    third = "{name} met Maris Granger, the impatient skinning trainer of the Protective Hide.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You again, and you've a steady knife now. Come in; I've a hide that's worth your time, for once." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Tell me what you need, make it quick, and then get out of my light." },
    { id = "g_default", text = "Tell me what you need, and make it quick." },
    { id = "g_back", when = { metBefore = true }, text = "You again. Good; the tourists never come back." },
  },
  notice = {
    { id = "n_skin", cat = "craft", when = { profession = "Skinning" }, place = "before",
      text = "Let me see your knife. Hm, it's sharp, at least, and most knives that come through that door couldn't cut butter." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" }, place = "before",
      text = "A hunter. Finally, somebody who brings in pelts that aren't full of holes." },
    { id = "n_lock_soulstone", cat = "lock_soulstone", when = { aura = { 20707, 20762, 20763, 20764, 20765 } },
      text = "Somebody's bound your soul in a stone, and I can see the shine of it on you like grease on a hide. Must be nice, knowing you'll get up again, so try not to be careless with my knives." },
  },
  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Some do, I'd guess. The spirits might object, but the leather won't skin itself." } },
      choices = {
        { text = "A skinner learns by working every hide, clean and proper.", next = "BACK", reply = "That's the only way, and I'll not teach any other, so don't ask.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Hack the hide off any way you can; it sells the same.", next = "BACK", reply = "It sells for half, and the tanner curses you for it, and so do I.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Take only what you need, Maris. Respect the beast.", next = "BACK", reply = "Always, love. Nothing's wasted in my shop, and nothing's taken for sport.", fx = { align = { honor = 1 } } },
        { text = "Leather's leather. The spirits can deal with it.", next = "BACK", reply = "I say the same, though I'd mind the spirits when you say it.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "As much use as to anyone with a knife and a strong stomach, and your sort tend to have both, I've noticed. Just keep that thing of yours away from my hides, because the last little horned beast that came in here chewed through a whole stack of light leather before its master noticed." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "As much use as to anyone with a knife and a strong stomach, and your sort tend to have both. I asked the last warlock to keep his demon away from my hides and he didn't, so if your {pet} takes one step nearer that stack of leather, you're buying the whole stack." },
      },
      choices = {
        { text = "My companion stays outside, then. Teach me properly.", next = "BACK", reply = "Good. Pick up a knife, and let's see what you've got.", fx = { align = { order = 1 } } },
        { text = "What follows me goes where I go, Maris.", next = "BACK", reply = "Then it can sit in the street, and you can learn from the doorway. My hides, my rules.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else, Maris.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "If it was already dead and nobody claimed it, yes, because leaving a good hide to rot is a waste, whatever your goddess says. If it was alive and you asked me nicely, I'd think about it, which is more than most would." } },
      choices = {
        { text = "Waste nothing. A hide put to use is the sensible way.", next = "BACK", reply = "There's a druid with sense. I'll show you how to take a hide clean.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Some beasts should go back to the soil whole, Maris.", next = "BACK", reply = "Then I'll not teach you, love, and you'll not stop me. We'll each keep our own way.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "It's slower, and the beast's already dead, which is the main difference I can see. A skinner and a cutpurse both live by a steady blade, but only one of us does honest work." } },
      choices = {
        { text = "Then I'll learn the honest kind, Maris.", next = "BACK", reply = "Good. Slower, but you'll sleep better at night, I promise.", fx = { align = { honor = 1 } } },
        { text = "Honest work doesn't pay the way a purse does.", next = "BACK", reply = "It pays the way a rope does, eventually. Stick with the leather.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Ever tried to skin a boar a mage has cooked from the inside? I've had more charred leather from fireballs than I can count. If you want a clean pelt, use frost, or better still, let someone else do the killing." } },
      choices = {
        { text = "Then I'll hunt properly, with a clean kill.", next = "BACK", reply = "Good. Frost or a clean arrow, and you'll have pelts worth selling.", fx = { align = { order = 1 } } },
        { text = "I'll kill how I like. The pelts are secondary.", next = "BACK", reply = "Charred hides and empty pockets, that's what you'll get. Suit yourself.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Every warrior who travels should, because a hide's worth coin and a carcass is worth nothing but flies. You'll be killing wolves and bears whether you mean to or not, so you may as well get something for it." } },
      choices = {
        { text = "Waste nothing. I'll learn the trade.", next = "BACK", reply = "That's the way. A warrior who skins comes home from Redridge with coin in the pocket as well as scars.", fx = { align = { honor = 1 } } },
        { text = "I fight, I don't skin. Leave the hides for someone else.", next = "BACK", reply = "Then the flies will thank you, and so will I, for leaving the leather to my students.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "A sharp knife, a steady hand and the patience to do it right, because a torn hide's worth half a whole one. Most hunters rush it, and I can always tell, because they bring me ragged pelts and expect full price." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "A sharp knife, a steady hand and the patience to do it right, because a torn hide's worth half a whole one. Your {pet} has a good coat, and don't look at me like that; I'm only saying, as a professional. Keep it brushed." },
      },
      choices = {
        { text = "I'll take my time and do it right.", next = "BACK", reply = "Good. You'll get twice the price for it, and I'll stop scowling.", fx = { align = { honor = 1 } } },
        { text = "Fast work pays better than careful work.", next = "BACK", reply = "A torn hide fetches half, love, and I don't make the rules; the tanners do.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Not the work, no, because the beast's already dead and wasting it would be worse. It's the hunters who kill for sport I can't abide, and I'll tell them so to their faces." } },
      choices = {
        { text = "Every life deserves respect, even a beast's.", next = "BACK", reply = "I'll say that to anyone who'll listen. Waste nothing, kill nothing for sport.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A beast is meat and hide. There's no sin in sport.", next = "BACK", reply = "I'll not say a word, but you'll read it plain on my face. I'd rather not teach you, all the same.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "The road doesn't care about your oath, and a knight who can't feed himself is a burden on everyone around him. Learn to skin, and you'll never have to beg a farmer for supper." } },
      choices = {
        { text = "Discipline means being ready for anything. I'll learn.", next = "BACK", reply = "That's the kind of knight I'd like to see more of. Pick up a knife.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll manage as I go. Skinning can wait.", next = "BACK", reply = "It can, until you're hungry in the Redridge hills. Come back then.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest in a skinning shop. Don't faint, and don't preach, and we'll get along fine." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin. You'll not have much use for skinning, I'd guess, but since you're here, you might as well learn something useful." },
        { id = "h_default", text = "Maris Granger. Do I look like I have the time to coddle every tourist who wanders through that door? I teach skinning, and I don't get many skinners asking, so if you're serious, I'll teach you." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "A rogue. You've a knife already, so you're halfway to a skinner, if you can stomach the rest of it." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage, in my shop? You'll be wanting to skin something you've already roasted, I expect, and I'll tell you now that it doesn't work." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior. You'll be skinning nothing, I'd wager, and you'll leave your kills to rot on the road, which is a waste I can't abide." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter! Finally, someone who might actually be serious about skinning. Don't waste my time and I won't waste yours." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid at the skinning table. I'll not ask you to watch if you'd rather not, but I won't stop working for you either." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "Smells like the Lamb's cellar in here, suddenly. If you're here to skin something you called up, the answer is no, because it doesn't leave a hide, it leaves a smell." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman, is it? I've no time for tourists, so if you're here to learn, then learn; if not, go and talk to your spirits elsewhere." },
      },
      again = {
        { id = "h_again", text = "Still here? Then say what you need while I sharpen this knife." },
        { id = "h_again2", text = "Out with it, then." },
      },
      choices = {
        { text = "Teach me skinning.", next = "BUSINESS" },
        { text = "You don't get many skinners, then?", next = "why" },
        { text = "I'd welcome some advice for a beginner.", next = "advice" },
        { text = "Skinning can't be so different from my trade.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Why can't I skin something I've burned?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "A warrior hardly needs to learn skinning, Maris.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Good skinning takes a knack, I'd guess, Maris.", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Does skinning ever trouble you, Maris?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Does a paladin need to learn skinning, Maris?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Would you skin a beast I'd asked you to leave whole, Maris?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Would skinning be any use to someone like me, Maris?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Do shamans skin the animals they hunt, Maris?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "I'll leave you be.", next = "END" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Squeamishness. It's bloody work, and city folk would rather buy leather from Jillian than see where it comes from. They want the boots without the boar, and I find that a little dishonest." } },
      choices = {
        { text = "Not everyone has the stomach for it.", next = "why2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    why2 = {
      lines = { { id = "w2_default", text = "Then they shouldn't wear it so proudly. Someone has to do the dirty part of every trade, and I'd like a little respect for it." } },
      choices = {
        { text = "You're right, and honest work deserves respect.", next = "BACK", reply = "Thank you, love. That's more than most of my customers have said in a year.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "People pay so they don't have to see it.", next = "BACK", reply = "Never think twice about it, either. I'd still like a nod now and then.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    advice = {
      lines = { { id = "a_default", text = "Cut along the belly, never across, and keep your knife sharp, because a dull one tears the hide and you'll sell it for scraps. Then bring your best pelts to Simon's people here, and they'll pay you fairly." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
  },
  topics = {
    timbermaw = { { id = "tp_timbermaw", text = "The Timbermaw furbolgs skin their beasts with a care I've never seen anywhere else, so the hunters say. I'd like to learn their way, though I'm told they don't take to tourists." } },
    booty_bay = { { id = "tp_booty_bay", text = "The raptor hides that come up from Booty Bay are the toughest I've ever worked. I've no time for tourists, but I've time for anyone who brings me a raptor hide." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Darkmoon Faire's beast-keeper asked me to skin a dead bear once, and I did it for nothing, because it was the finest pelt I'd ever seen. I've not told anyone that till now." } },
    background = { { id = "tp_bg", text = "I've skinned since I was a girl on a farm in Elwynn. Now I teach it in the city, which pays better and smells worse." } },
    _none = { { id = "tp_none", text = "I don't know and I don't much care, so is there anything else?" } },
  },
}

-- Jillian Tanner: leatherworking supplies; prices are set, no haggling.
P:NPC {
  key = "jillian_tanner", id = TODO_NPC("Jillian Tanner"), name = "Jillian Tanner", title = "Leatherworking Supplies",
  bible = "bibles/unsung.md", role = "vendor", tier = "service",
  communities = { "stormwind" }, temper = { "firm" }, values = { "honest", "craft" },
  notices = { "craft", "class", "lock_stones" },
  impression = {
    first = "Her prices are set, and she says haggling is for goblins.",
    third = "{name} met Jillian Tanner, who sells leatherworking supplies at the Protective Hide.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again. Prices haven't changed, but I've kept a bundle of the good thread back, and it's yours if you want it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. The prices are set, and my patience with you is set lower still." },
    { id = "g_default", text = "Only the best supplies, tested and true, and the prices are set. If you want to haggle, go and find a goblin." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Prices haven't changed, in case you were hoping." },
  },
  notice = {
    { id = "n_lw", cat = "craft", when = { profession = "Leatherworking" }, place = "before",
      text = "A leatherworker. You'll be wanting salt for curing, then, and more thread than you think you need." },
    { id = "n_lock_spellstone", cat = "lock_stones", when = { class = "WARLOCK", carrying = { 5522, 13602, 13603, 1254, 13699, 13700, 13701 } },
      text = "That's a spellstone glowing through your pack, and it's the same red as the dye your sort buy from me. I'd always wondered what the dye was for, and now I think I'd rather not know." },
  },
  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Never, because a fixed price is fair to everyone. Your spirits might bend; I don't." } },
      choices = {
        { text = "Set prices are fair prices, and fair to every crafter.", next = "BACK", reply = "That's exactly why I set them, and why I won't haggle with anyone.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Haggle hard; every merchant hides a little margin.", next = "BACK", reply = "Go and haggle with a goblin, then, because you'll get nowhere with me.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Fixed prices are honest. I'll pay what's fair.", next = "BACK", reply = "Exactly. Everyone pays the same, and everyone sleeps better.", fx = { align = { order = 1 } } },
        { text = "Everything bends. Even you, Jillian.", next = "BACK", reply = "Not on prices, I don't. Try me, and see how far you get.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Thread for mending robes, and dye if you're vain about the colour, which most of your lot are, I've found. I sold a mage a whole spool of rune thread once and he complained the price was robbery, so I told him to go to the goblins and he came back the next day and paid it." },
      },
      choices = {
        { text = "I'll pay the price you set, Jillian.", next = "BACK", reply = "Good. You'll find it's fair, and you'll find it's the same tomorrow.", fx = { align = { honor = 1 } } },
        { text = "The goblins would have given me a better deal.", next = "BACK", reply = "Then go to the goblins, and come back when their thread snaps. It always does.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind, Jillian.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "I'd sell to anyone who pays, because thread doesn't know who's sewing with it. If the Watch wants to chase thieves, that's their trade, and mine is thread, dye and a fair price." } },
      choices = {
        { text = "The Watch can't do it alone. Merchants should help.", next = "BACK", reply = "Maybe they should, but I've a shop to keep. I'll leave the chasing to the Watch.", fx = { align = { order = 1 } } },
        { text = "Right enough. A merchant's no constable.", next = "BACK", reply = "Right enough. I sell thread, and that's all I'll be asked to do.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Felcloth thread, mostly, and a dark red dye they won't say what it's for. They're polite enough, and they pay, unlike Bartleby's crowd, who still owe me for the summer." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Felcloth thread, mostly, and a dark red dye they won't say what it's for, though I wonder if your demon knows, the way it's staring at the dye pots. They're polite enough, and they pay, unlike Bartleby's crowd, so I'll put up with being watched." },
      },
      choices = {
        { text = "I'd use your dye for honest work, Jillian.", next = "BACK", reply = "You're welcome to it, and I'll not ask what you mean by honest.", fx = { align = { light = 1 } } },
        { text = "Better you don't know what the red's for.", next = "BACK", reply = "You're probably right. I'll keep selling it, and keep not knowing.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Plenty, in the grips, the straps, the boots and the jerkins under their mail. Simon says a warrior wears more leather than a hunter, and I've yet to prove him wrong." } },
      choices = {
        { text = "Then I'll take care of my leather as well as my steel.", next = "BACK", reply = "There's a sensible warrior. Leather's the bit that keeps the steel on.", fx = { align = { order = 1 } } },
        { text = "Leather's leather. It wears out, I buy more.", next = "BACK", reply = "Buy it from me often, then, and I'll not complain.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "A good handful for every hide, and more in summer, when the flies are bad. The hunters who bring Simon the best pelts always buy their salt from me, and the ones who don't bring him rotten ones." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "A good handful for every hide, and more in summer, when the flies are bad. Your {pet} is sniffing my salt bags, and I don't mind, as long as it doesn't lick them. Salt's not good for beasts." },
      },
      choices = {
        { text = "I'll salt every hide properly. A good pelt deserves it.", next = "BACK", reply = "Good. Simon will pay you double for a properly salted hide.", fx = { align = { honor = 1 } } },
        { text = "I'll sell the hides fast and skip the salt.", next = "BACK", reply = "Then the flies will thank you, and Simon will pay you half.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "I do give, I just don't do it at the counter, because then every customer wants a sad story and a lower price. The Cathedral gets a share of my profits every month, and nobody needs to know about it." } },
      choices = {
        { text = "Quiet charity is the truest kind, Jillian.", next = "BACK", reply = "The only kind I've ever practised, truth be told. Thank you for seeing it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Charity's only worth doing if people see it done.", next = "BACK", reply = "Mine goes unseen, so you'll think me hard. I can live with that.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Most are, and the ones who aren't stand out like a cracked hide. A knight tried to talk me down once, and I told him the Light was watching, and he paid in full." } },
      choices = {
        { text = "An honest price deserves an honest buyer.", next = "BACK", reply = "Exactly, and that's what I said to the knight. He paid, in the end.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Haggling isn't dishonest, Jillian. It's just trade.", next = "BACK", reply = "It's trade, but it's not my trade. The tag price stands.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest. Prices are set, haggling is for goblins, and I'll not be shamed into charity, so we understand each other." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin. My prices are fair and fixed, {class}, so I'll trust you not to haggle, since your order's supposed to be honest." },
        { id = "h_default", text = "Jillian Tanner. Simon teaches the craft, Randal helps, and I sell the thread, the dye and the salt, at a price that's fair and doesn't move." },
        { id = "h_druid", when = { class = "DRUID" }, text = "A druid in a leather shop. I've seen your sort wince at the pelts, so I'll say plainly that we waste nothing and kill nothing for sport." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "A rogue, so you'll want soft leather and dark dye, and plenty of both. I sell them at the same price to everyone, thieves included." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "There's a sulphur smell on you. I've dye for every colour except the one your friends leave on a rug, so mind where yours stands." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior. You'll need leather for your grips and straps, and I'll sell you the dye, the salt and the thread at a fair price." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter! You'll be bringing hides to Simon, I hope, and you'll want salt to keep them on the road; I've got plenty." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "A mage, at the Protective Hide. Thread and dye I have, and salt, and the price is the price." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman. My prices are set; haggling is for goblins. Your spirits won't change them." },
      },
      again = {
        { id = "h_again", text = "Anything else, love? The hides won't tan themselves." },
        { id = "h_again2", text = "Anything more? Prices still haven't moved, mind." },
        { id = "h_again3", text = "Talking's free, which is the only thing in this shop that is. What is it?" },
      },
      choices = {
        { text = "Show me your supplies.", next = "BUSINESS" },
        { text = "Surely the price is open to haggling.", next = "haggle" },
        { text = "You and Simon must be related.", next = "simon" },
        { text = "What does a leatherworker run short of most?", next = "supplies" },
        { text = "Who else works here at the Protective Hide?", next = "hide" },
        { text = "Your hands are stained right up to the wrist.", next = "hands" },
        { text = "I've seen what your trade does to the beasts.", next = "xdruid", when = { class = "DRUID" } },
        { text = "I work leather myself. Any advice for a fellow crafter?", next = "xlw", when = { profession = "Leatherworking" } },
        { text = "My family's steward would have haggled you down, surely.", next = "xnoble", when = { origin = "human_minor_noble" } },
        { text = "You'd sell to a thief knowingly, then, Jillian.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Warriors can't use much leather, Jillian.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "How much salt does a hunter need, Jillian?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Do the Lamb's cellar folk buy much from you, Jillian?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "You won't give charity at the counter, Jillian?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Do you think paladins are honest, Jillian?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Does a mage need anything from a leather shop, Jillian?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Do you ever bend your prices, Jillian?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good day, Jillian.", next = "END" },
      },
    },
    haggle = {
      lines = { { id = "h_default2", text = "The price on the tag is the price for everyone, noble or farmhand. Haggling only rewards the loudest customer, and the quiet ones deserve the same price." } },
      choices = {
        { text = "That's fair, if everyone pays the same.", next = "BACK", reply = "Everyone pays the same, noble or not. That's the only way I'll have it.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "A good bargain is half the fun of buying.", next = "BACK", reply = "Haggling's for the market stalls, love. My prices are fixed, and they stay fixed.", fx = { align = { order = -1 } } },
        { text = "Where did you learn to price like that?", next = "haggle_mother" },
        { text = "Has anyone ever talked you down?", next = "haggle_goblin" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    haggle_mother = {
      lines = { { id = "hm_default", text = "From my mother, who sold hides in the Elwynn markets and was haggled down to nothing by every noble's steward who passed her stall. She'd come home with half what the hides were worth and a headache, and I swore I'd never let anyone do that to me." } },
      choices = {
        { text = "She'd be proud of the price tags, I think.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    haggle_goblin = {
      lines = { { id = "hg_default", text = "Never, though a goblin from Gadgetzan gave it a very good try, with charts. He talked for the better part of an hour about markets and margins, and I said the price is on the tag, and he went away looking like a man who'd lost a fight to a wall." } },
      choices = {
        { text = "I'd have paid to watch that.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    simon = {
      lines = { { id = "s_default", text = "We share a name and a shop, and that's all you need to know. People ask, and it amuses me to let them wonder." } },
      choices = {
        { text = "Then who's Randal?", next = "randal" },
        { text = "Sister, then. You've the same frown.", next = "simon_guess" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    simon_guess = {
      lines = { { id = "sg_default", text = "Sister, wife, cousin, I've heard every guess there is, and I've a jar under the counter where I put a copper each time someone tries. It's very nearly full, and when it is, I'm buying myself a new pair of boots." } },
      choices = {
        { text = "Then here's another guess for the jar.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    randal = {
      lines = { { id = "r_default", text = "Randal Worth, Simon's apprentice, who spends half his day looking at himself in the polished buckles. He's good with a needle, though, so we keep him." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },

    -- Supplies
    supplies = {
      lines = { { id = "su_default", text = "Thread, always, because every leatherworker thinks they've enough until the last stitch of a pair of boots. After that it's salt for curing and dye for the vain, and I sell far more dye than anyone admits to buying." } },
      choices = {
        { text = "Where does all your salt come from?", next = "supplies_salt" },
        { text = "Who buys all that dye, then?", next = "supplies_dye" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    supplies_salt = {
      big = true,
      lines = { { id = "ss_default", text = "From the coast past Westfall, by cart, and these days one cart in three arrives, because the Defias have taken a liking to anything that moves on that road. I've had to put my salt up twice this year, and I hated doing it.",
          fx = { learn = { "defias", "westfall" } } } },
      choices = {
        { text = "The crown should guard the Westfall road properly.", next = "BACK", reply = "They've promised it for a year now, and still one cart in three never reaches me.", fx = { align = { order = 1 } } },
        { text = "The crown made Westfall what it is. Don't expect help.", next = "BACK", reply = "It did, and it won't be fixing it any time soon. I'll keep buying salt anyway.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    supplies_dye = {
      lines = { { id = "sd_default", text = "Soldiers who want their jerkins to match their captain's, ladies who want their gloves to match their shoes, and rogues who want everything to match the dark. Black outsells every other colour three to one, and I don't ask why." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    -- The shop
    hide = {
      lines = { { id = "hd_default", text = "Maris Granger teaches skinning and hasn't a kind word for anyone, Seoman Griffith makes the armour, and Alyssa Griffith sells the bags, and she'll talk you into one whether you need it or not. Simon teaches the craft, and Randal stands about looking handsome." } },
      choices = {
        { text = "Maris doesn't seem to like anyone.", next = "hide_maris" },
        { text = "Alyssa talked me into a bag already.", next = "hide_alyssa" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hide_maris = {
      lines = { { id = "hma_default", text = "She doesn't, but she likes a clean pelt, and that's nearly the same thing with Maris. She grew up skinning on an Elwynn farm and she's no patience for anyone who learned it from a book." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hide_alyssa = {
      lines = { { id = "hal_default", text = "Of course she did; she's the only one of us who could sell water to a murloc. She'll tell you some story about a soldier and a healing potion, and the trouble is, it's true." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    -- An observation
    hands = {
      lines = { { id = "ha_default", text = "Dye doesn't wash out and tannin doesn't either, so I've had brown hands since I was twelve. My mother had them too, and I used to think they were the finest hands in Elwynn." } },
      choices = {
        { text = "Did you ever work in a tannery?", next = "hands_tannery" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hands_tannery = {
      lines = { { id = "ht_default", text = "Two years by the canals, before they moved the tanneries downstream because the nobles complained of the smell. I can still tell you which week of curing a hide's in by sniffing it, which is a gift nobody has ever once envied." } },
      choices = {
        { text = "That's a useful nose, I'll say.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    -- Who the player is
    xdruid = {
      big = true,
      lines = { { id = "xd_default", text = "Have you seen what hunger does to them too, and what wolves do to a sheepfold? Every hide in here was a beast someone ate or a beast that would have eaten someone, and we waste none of it." } },
      choices = {
        { text = "Using all of it honours the beast. I can accept that.", next = "BACK", reply = "I tell myself the same every morning. Thank you for understanding.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "The wild owes your trade nothing. Hunt less.", next = "BACK", reply = "Half the city would go cold in winter, love, and you with them. I'll keep my trade.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xlw = {
      lines = { { id = "xl_default", text = "Buy more thread than you think, salt the hide the day it's off the beast, and never let Randal near your work with a mirror in reach. Simon will tell you the rest, at length, and most of it's true." } },
      choices = {
        { text = "Thank you, Jillian. That's useful.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xnoble = {
      lines = { { id = "xn_default", text = "He'd have tried, and he'd have paid the price on the tag in the end, same as the farmer before him. I've turned stewards away for asking twice, and I'd turn your father away too, with respect." } },
      choices = {
        { text = "My father would have deserved it.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    booty_bay = { { id = "tp_booty_bay", text = "The goblins of Booty Bay haggle over every copper, and that's why I don't. My prices are set, and if you want to haggle, go and find a goblin." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "A goblin from Gadgetzan tried to haggle me down once, and I wouldn't budge. He left very confused, and I've never been prouder of myself." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Darkmoon Faire's dyes are the brightest I've ever seen, and they won't tell anyone how they make them. I've tried, and all I've made is a very purple hand." } },
    background = { { id = "tp_bg", text = "I've sold supplies at the Protective Hide for years. It's an honest trade in an honest corner of Old Town." } },
    _none = { { id = "tp_none", text = "That's not my business, but ask me about thread and I'll help." } },
  },
}

-- Alyssa Griffith: bags at the Protective Hide; proud of her stitching, also won't haggle.
P:NPC {
  key = "alyssa_griffith", id = TODO_NPC("Alyssa Griffith"), name = "Alyssa Griffith", title = "Bag Vendor",
  bible = "bibles/unsung.md", role = "vendor", tier = "service",
  communities = { "stormwind" }, temper = { "cheerful" }, values = { "craft", "practical" },
  notices = { "greenness", "kit", "lock_shards" },
  impression = {
    first = "She believes most troubles come from carrying too little.",
    third = "{name} met Alyssa Griffith, who sells bags at the Protective Hide in Old Town.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again, and full up already, I'll bet! I've a new bag in with a double stitch, and it's just your sort." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. The bags are on the shelf, and the prices are set, so don't try your luck." },
    { id = "g_default", text = "Bags! Sturdy, tested and true, and the prices are set, so don't try your luck." },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Full up already, I'll bet." },
  },
  notice = {
    { id = "n_green", cat = "greenness", when = { maxLevel = 12 }, place = "before",
      text = "You've got the look of somebody whose pack is stuffed with wolf meat and linen. You'll want another bag, love, and you'll want it today." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 20 } },
      text = "I can hear those shards clinking from here, which means you never bought the felt-lined bag I tell your sort about. Twenty of them rattling at your hip, and every guard in Old Town knows what you are." },
  },
  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "The biggest one I have, love, for the totems, the reagents and the rations. Carrying too little is the start of all trouble." } },
      choices = {
        { text = "A bag should be stitched to hold, whatever the price.", next = "BACK", reply = "Every one of mine will hold an anvil, friend, and I've tested a few.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell thin bags at a thick price; travellers can't tell.", next = "BACK", reply = "They can tell when the bottom falls out in Duskwood, friend, and that's my name gone with it.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "You're right, Alyssa. A prepared traveller is a safe one.", next = "BACK", reply = "Exactly so! Carrying too little is how heroes end up sleeping in ditches.", fx = { align = { order = 1 } } },
        { text = "I travel light. Spirits carry the rest.", next = "BACK", reply = "Lucky you, with better spirits than most of my customers. Still, a bag never hurt.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "A sturdy one with a felt lining, so the shards don't clink and give you away, and a strap long enough that the bag sits at your hip and not your back. Your sort always come back for a second bag inside a month, because you underestimate how much you'll gather, and I don't mind because it's good business." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "A sturdy one with a felt lining, so the shards don't clink and give you away, and a strap long enough that the bag sits at your hip. Your servant's been eyeing my bags as though it can smell shards in them already, and I don't keep any, so I'd rather it waited by the door." },
      },
      choices = {
        { text = "A lined bag, then, Alyssa. I'll take your advice.", next = "BACK", reply = "Good choice. Nobody likes a customer who rattles.", fx = { align = { order = 1 } } },
        { text = "I'll carry what I like, however it rattles.", next = "BACK", reply = "They'll hear you a mile off. Your choice, love.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else, Alyssa.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "On a strap round the neck, of course, with a buckle a paw can manage, and I've been sketching it for a month. Nobody's bought one yet, but your people keep coming in, so I keep hoping." } },
      choices = {
        { text = "Make it, Alyssa. Every druid could use one.", next = "BACK", reply = "I will, and I'll name it after you if you buy the first one.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A bear carries nothing, Alyssa. That's the point of being a bear.", next = "BACK", reply = "Ha! Fair point, love, but the bear's friends still need somewhere to put their snacks.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "The loudest thing about any thief is what they've just stolen, and I've seen more than one caught by the jingle in their pack. A good bag keeps its secrets, which is the whole point of a bag." } },
      choices = {
        { text = "My pack holds nothing I'd need to hide, Alyssa.", next = "BACK", reply = "Of course not, love. It's a lovely bag all the same, and very quiet.", fx = { align = { honor = 1 } } },
        { text = "A quiet bag is worth its weight in coin.", next = "BACK", reply = "There's a customer who understands. I'll find you one that won't clink.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "If you could, I'd be out of business and so would the Sanctum's tailors, because they sew the enchanted bags. Until someone conjures a pocket that holds its shape, you'll carry your things like everyone else." } },
      choices = {
        { text = "Then I'll pack carefully and plan ahead.", next = "BACK", reply = "That's the spirit. A spare waterskin, a spare bowstring and dry socks, and you'll outlast half the heroes in Goldshire.", fx = { align = { order = 1 } } },
        { text = "I travel light and trust my wits on the road.", next = "BACK", reply = "Wits are lovely, love, but they don't carry spare socks.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Bandages, almost always, because they think the priest will have some. Half of what goes wrong on the road goes wrong because somebody had to leave something behind, and for warriors it's usually the bandages." } },
      choices = {
        { text = "I'll carry bandages for myself and anyone else who needs them.", next = "BACK", reply = "Good. Somebody has to, and the priest is usually busy keeping you alive.", fx = { align = { honor = 1 } } },
        { text = "The priest can carry the bandages. I'll carry the sword.", next = "BACK", reply = "And when the priest runs dry halfway across Westfall, who'll be bleeding? Take a few bandages, love.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Bigger than you think, because you'll run out halfway through a fight with a pack of wolves. I sell quivers that hold twice what the market stalls sell, and I've never had a hunter bring one back for being too big." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Bigger than you think, because you'll run out halfway through a fight with a pack of wolves. Your {pet} needs carrying room too, you know: a bit of meat and a water skin. Don't leave it hungry on the road." },
      },
      choices = {
        { text = "Always carry more than I need. I'll buy the big quiver.", next = "BACK", reply = "There's a smart hunter. Twice the arrows, half the trouble.", fx = { align = { order = 1 } } },
        { text = "I travel light. I'll make do with less.", next = "BACK", reply = "Light packs run empty halfway through the wolves. I'll be here when you come back for more.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Clean water, extra linen and their own supper, because they're always thinking of everyone else first. I've sold a hundred bags to priests, and I've never seen one packed with anything for themselves." } },
      choices = {
        { text = "Caring for others first is part of the calling.", next = "BACK", reply = "Part of it, and I'm proud to sell to them. I just wish they'd eat their own suppers.", fx = { align = { light = 1 } } },
        { text = "You're right. A healer who starves heals no one.", next = "BACK", reply = "Exactly! That's what I keep telling them, and they keep giving theirs away.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Everything that isn't a weapon, usually, and then they're surprised when their armour rusts. The ones who pack well come back, and the ones who don't come back with stories about how they should have." } },
      choices = {
        { text = "Preparation is part of duty. I'll pack properly.", next = "BACK", reply = "Good. You'll come back, and I'll sell you another bag when you do.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll travel light and trust the road. It's served me so far.", next = "BACK", reply = "It has so far, love. The road's not always so kind.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest! You'll want a bag for bandages, I expect, because healers always run out of room before they run out of wounded." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin! You'll want a stout bag for plate oil and spare straps, because they always break at the worst moment." },
        { id = "h_default", text = "Alyssa Griffith. I sell bags, and I'll tell you for nothing that half of what goes wrong on the road goes wrong because somebody had to leave something behind." },
        { id = "h_hunter", when = { class = "HUNTER" }, text = "A hunter! You'll want a quiver as well as a bag, and you'll need both bigger than you think." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "A rogue, so you'll want a bag that doesn't rattle. I've a few lined with felt, and they're the quietest in the city." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage, and you'll need room for reagents, scrolls and three days of conjured bread, I expect. Mages always pack like they're leaving forever." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior! You'll want a bag big enough for bandages, rations and whatever you take off the gnolls, and I've got just the one." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid, and carrying nothing, as usual for your people. I'll not let that stand, because even a bear needs a bag for the walk home." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "Shards in your pocket, love? You'll want a proper bag, I expect, and do line it, or they'll rattle all the way to Duskwood." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman! Totems are heavy, so you'll need a big bag, trust me." },
      },
      again = {
        { id = "h_again", text = "Is there more, love? I've bags enough for every question." },
        { id = "h_again2", text = "Talk all you like; I'm only stitching." },
      },
      choices = {
        { text = "Show me your bags.", next = "BUSINESS" },
        { text = "People have left all sorts behind, I expect.", next = "left" },
        { text = "I'd guess there's a trick to a good bag.", next = "good" },
        { text = "Is a rattling bag really such a danger to a rogue?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "I could carry everything with a spell.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Warriors must forget to carry something, Alyssa.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "How big a quiver should a hunter carry, Alyssa?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "What do healers forget to carry, Alyssa?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "What does a paladin forget to pack, Alyssa?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Where would a bear even put a bag, Alyssa?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "What sort of bag keeps certain shards from clinking, Alyssa?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "What bag would you recommend for a shaman, Alyssa?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good day, Alyssa.", next = "END" },
      },
    },
    left = {
      lines = { { id = "l_default", text = "A soldier told me he left his last healing potion in Duskwood to carry a wolf pelt home, and nearly died for it. Now he buys a new bag every time he's paid." } },
      choices = {
        { text = "Some things are worth carrying home.", next = "left2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    left2 = {
      lines = { { id = "l2_default", text = "Maybe so, but a pelt won't save your life. Tell me, if it came to it, would you drop the treasure or the potion?" } },
      choices = {
        { text = "I'd drop the treasure, because my life's worth more.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "The potion. I'd trust my own luck.", next = "BACK", fx = { trait = { brave = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    good = {
      lines = { { id = "gd_default", text = "Double stitching at the bottom, because that's where it fails, and a strap that won't cut your shoulder. Everything else is decoration, and I don't charge for decoration." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },
  topics = {
    booty_bay = { { id = "tp_booty_bay", text = "Every adventurer who goes south to Booty Bay comes back wishing they'd carried more, and I tell them so before they leave. Most don't listen, and most come back to buy a bigger bag." } },
    deadmines = { { id = "tp_deadmines", text = "The adventurers headed for the Deadmines always buy the biggest bag I have, and they always say they won't need it. They come back with it full, every time." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Darkmoon Faire gives away bags as prizes, and they're terrible, and they fall apart in a week. I sell more bags the week after the Faire than any other time." } },
    background = { { id = "tp_bg", text = "I've stitched bags at the Protective Hide for years, alongside Seoman, who sells the leather armour." } },
    _none = { { id = "tp_none", text = "No idea, love, but ask me about bags and I'll talk till closing." } },
  },
}

-- Kendor Kabonka: cooking recipes, upstairs at the Pig and Whistle; a collector of dishes.
P:NPC {
  key = "kendor_kabonka", id = TODO_NPC("Kendor Kabonka"), name = "Kendor Kabonka", title = "Master of Cooking Recipes",
  bible = "bibles/unsung.md", role = "vendor", tier = "service",
  communities = { "stormwind" }, temper = { "jovial" }, values = { "food", "community" },
  notices = { "craft", "hunger", "lock_stones" },
  impression = {
    first = "He collects dishes the way some men collect coins.",
    third = "{name} met Kendor Kabonka, who sells recipes upstairs at the Pig and Whistle.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back up the stairs again! I've a new recipe from a kitchen in Lakeshire, and I've been saving it for you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. The recipes are on the shelf, and you can read them yourself without my help." },
    { id = "g_default", text = "Up the stairs and you've found me! Recipes, friend, from every kitchen between here and Westfall." },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Did you cook the last one, or are you still working up the courage?" },
  },
  notice = {
    { id = "n_cook", cat = "craft", when = { profession = "Cooking" }, place = "before",
      text = "A cook, I can smell it on you, and it smells like boar. Come, I've a recipe that'll do that boar justice." },
    { id = "n_lock_healthstone", cat = "lock_stones", when = { carrying = { 5512, 19004, 19005, 5511, 19006, 19007, 5509, 19008, 19009, 5510, 19010, 19011, 9421, 19012, 19013 } },
      text = "Is that a healthstone? I've always wondered what one tastes like, because a cook wants to know everything that can be eaten, and Stephen says I'm mad for asking." },
  },
  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Very nearly, my friend! I've dishes from Westfall, Lakeshire and Darkshire, but never a shaman's dish, so come back with one." } },
      choices = {
        { text = "A recipe should be credited to the kitchen it came from.", next = "BACK", reply = "Always, friend, because every cook deserves their due, even the grumpy ones.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Swap a few herbs and claim the recipe as your own.", next = "BACK", reply = "Then the cook it came from will come up these stairs with a cleaver, I promise you.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "I'll share one gladly, Kendor. Food is meant for sharing.", next = "BACK", reply = "Splendid, my friend! I'll put it in the book with your name on the page.", fx = { align = { light = 1 } } },
        { text = "Recipes are secrets. You'll have to pay.", next = "BACK", reply = "Then I'll pay what I must, my friend, and gladly. A good recipe's worth the coin.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Something small that keeps, like the dried meat the Westfall farmers used to pack for the harvest, and nothing with garlic, because garlic gives you away at fifty paces. I had a fellow up here once who asked for the quietest recipe I had, and I've never laughed so hard in my life." },
      },
      choices = {
        { text = "Then sell me the Westfall recipe, Kendor, at your price.", next = "BACK", reply = "For you, my friend, a fair price, and a warning about the garlic.", fx = { align = { honor = 1 } } },
        { text = "I'll just take what I need from the kitchen.", next = "BACK", reply = "Then I'll be watching my kitchen, my friend. Recipes taste better when they're bought.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else, Kendor.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Nobody here has ever seen a moonberry, and the sailors who bring the juice drink it before they dock! I'd write a whole chapter on the things if I could only taste one fresh." } },
      choices = {
        { text = "I'll bring you some fresh moonberries next time I'm home.", next = "BACK", reply = "Would you? Splendid, my friend! I'll write the whole chapter in your honour.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Some flavours belong to Darnassus alone, Kendor.", next = "BACK", reply = "Then I'll dream about them, my friend, and keep the chapter blank.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "A Westfall stew that the old farmers cooked over embers for a whole day, before the Defias burned half their kitchens. I've got the words but not the patience, and I suspect a mage could hold the heat steadier than I ever could." } },
      choices = {
        { text = "Keep the farmers' recipes alive. They've lost enough.", next = "BACK", reply = "They have, my friend, and I'll keep the stew alive for them. It's the least a cook can do.", fx = { align = { light = 1 } } },
        { text = "A recipe's a recipe. Who made it hardly matters.", next = "BACK", reply = "It matters to me, my friend. A recipe's a story, and somebody's grandmother wrote it.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Stephen says I'm mad, and he's probably right. But a cook wants to know whether his food can please anyone at all, and a demon must be the hardest critic in the world, so I'd still like to see the little thing's face." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "A cook wants to know if his food can please anyone, and a demon must be the hardest critic in the world, and here's one at my stall. Stephen says I'm mad, and he's probably right, but I'd give a lot to know whether your servant would taste my stew or only stare at me like it's doing now." },
      },
      choices = {
        { text = "Don't feed it, Kendor. It'll only want more than food.", next = "BACK", reply = "You're probably right, my friend. I'll stick to customers who pay in coin.", fx = { align = { light = 1 } } },
        { text = "I'll bring it by. Feed it whatever you like.", next = "BACK", reply = "Splendid! I'll make my best stew, my friend, and stand very far back.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "A good stew, made from whatever you've got and cooked slow, and a hard biscuit that won't go off in a week. I gathered my best camp recipes from soldiers who fought in the Second War, and they knew what kept a man on his feet." } },
      choices = {
        { text = "A good meal keeps the whole camp together.", next = "BACK", reply = "Right you are. I've watched a pot of stew end more quarrels than any sergeant ever did.", fx = { align = { order = 1 } } },
        { text = "I'll eat whatever's quickest. Cooking wastes time.", next = "BACK", reply = "Hard biscuit for the rest of your days, my friend. Pity.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Goretusk liver, if you can stand the smell while it's cooking, and Elwynn boar for everything else. I got the goretusk recipe from a farmer in Westfall before the Defias drove him off, and I think of him every time I sell it." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Goretusk liver, if you can stand the smell while it's cooking, and Elwynn boar for everything else. Your {pet} looks well fed, I'm glad to see. Some hunters give their beasts the scraps; you've given it the good cuts, I can tell." },
      },
      choices = {
        { text = "My pet eats as well as I do. It's earned it.", next = "BACK", reply = "Good! A fed pet's a loyal pet, my friend. I'll write you the goretusk recipe.", fx = { align = { light = 1 } } },
        { text = "Scraps are good enough for a beast.", next = "BACK", reply = "Scraps, my friend? The beast saves your life; give it a proper supper.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "There is, and they won't part with it, not for coin or for three of my best recipes. Brother Joshua says it's blessed, but I say it's the extra butter, and one day I'll prove it." } },
      choices = {
        { text = "Some things should stay sacred, Kendor, even bread.", next = "BACK", reply = "Perhaps, my friend, though I'd still like to taste it. The butter, I'm sure of it.", fx = { align = { light = 1 } } },
        { text = "Recipes should be shared. Blessings don't make bread better.", next = "BACK", reply = "That's my view exactly, my friend. Tell Brother Joshua, would you?", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Plain stew, dark bread and whatever the local farmers gave them, which was usually more than they asked for. A good knight eats humbly, they say, though I've met a few who'd argue the point." } },
      choices = {
        { text = "A knight should eat humbly and leave the best for others.", next = "BACK", reply = "That's the old knightly way, my friend, and the farmers loved them for it.", fx = { align = { honor = 1 } } },
        { text = "A knight fights hard and should eat well for it.", next = "BACK", reply = "Ha! A knight after my own heart. I'll cook you something hearty, my friend.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest! You'll know the Cathedral's famous bread, I expect, and I've been trying to get the recipe out of the brothers for years." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin! You'll want a good hearty stew for the march, and I've a recipe from the Silver Hand's old kitchens that's never failed." },
        { id = "h_default", text = "Kendor Kabonka. Stephen downstairs teaches the cooking, and I sell the recipes I've gathered from every farm kitchen and soldier's camp in the kingdom." },
        { id = "h_dwarf", when = { race = "Dwarf" }, text = "A dwarf! I'd trade three of my best recipes for one of your people's ale-and-meat secrets, and nobody from Ironforge will ever take me up on it." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage! I've a recipe that wants a very steady flame, and I can't get it right on a stove to save my life, so you might be the one to try it." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "Is that a little creature at your heel? Does it eat, I wonder? I've always wanted to cook for something that's never tasted a proper meal." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior! You'll want recipes for the camp, I'd think, because the Barracks cooks don't teach anyone anything except how to suffer." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter! I've recipes for every kind of game in the kingdom, from Elwynn boar to Westfall chicken to Redridge goretusk." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "A druid! I've been dying to ask one of your people about moonberry juice, because nobody in Stormwind can make it properly." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "Ah, a quiet one! You'll be wanting a recipe for something you can eat on the move, I'd wager, and I've got just the thing." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman! Do dwarven shamans have special recipes? I collect them, you know. Spirit stew, perhaps?" },
      },
      again = {
        { id = "h_again", text = "I'm in no hurry, friend, not with the kitchen smelling like that." },
        { id = "h_again2", text = "The stew downstairs won't be ready for an hour, so you've my ear till then." },
      },
      choices = {
        { text = "Show me your recipes.", next = "BUSINESS" },
        { text = "You've gathered these from all over, by the look of it.", next = "find" },
        { text = "I'd wager you have a favourite dish.", next = "favourite" },
        { text = "Some recipe must need a mage's flame.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "A warrior on the march needs simple food, Kendor.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Which game makes the best dish, Kendor?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "You'd truly cook for my little companion, Kendor?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Is there really a secret Cathedral bread recipe, Kendor?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "What did the Silver Hand eat in the old days, Kendor?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Why can't anyone in Stormwind make moonberry juice, Kendor?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "What recipe would suit someone in my line, Kendor?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Is there a recipe from every corner of the kingdom, Kendor?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good day, Kendor.", next = "END" },
      },
    },
    find = {
      lines = { { id = "f_default", text = "I ask, mostly, and I buy, and once or twice I've traded a good bottle for a grandmother's stew. A farmer's wife in Westfall gave me her best recipe the week before she had to leave her farm, and I think of her every time I sell it." } },
      choices = {
        { text = "I wonder what became of her.", next = "find2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    find2 = {
      lines = { { id = "f2_default", text = "I've heard she's sleeping by the canals with the other refugees, and I've meant to go and find her. I'm ashamed to say I haven't yet." } },
      choices = {
        { text = "Go and find her. She'd be glad of a friend.", next = "BACK", reply = "You're right, my friend, and I'll go this evening. I'll take her a stew.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Leave it be, because you can't help everyone.", next = "BACK", reply = "Perhaps, my friend, but I knew her. I'll go anyway, when I can.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    favourite = {
      lines = { { id = "fa_default", text = "Stephen's ribs, and I'll never get that recipe out of him, though I've tried for years. Of my own, a good crab cake, because it reminds me of the coast." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  },
  topics = {
    booty_bay = { { id = "tp_booty_bay", text = "The cooks of Booty Bay put crocolisk in everything, and I've collected seven of their recipes. I've tried them all, and I've liked four, which is a good ratio for crocolisk." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "The goblins of Gadgetzan cook with cactus, and they swear it's delicious. I've a recipe, and I've tried it, and I'd swear it's not." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Darkmoon Faire sells food from every corner of the world, and I've bought a recipe from every stall. My collection's grown by a third since the first time I went, and my waist by a little more." } },
    gilneas = { { id = "tp_gilneas", text = "Gilnean cooking was the finest in the Seven Kingdoms, and they've taken all their recipes behind that wall. I've a single one, a mutton pie, and I guard it like gold." } },
    background = { { id = "tp_bg", text = "I've collected recipes all my life and sold them from this room for many years. It's a happy life, and a well-fed one." } },
    _none = { { id = "tp_none", text = "Couldn't tell you, friend, unless it goes in a pot." } },
  },
}
