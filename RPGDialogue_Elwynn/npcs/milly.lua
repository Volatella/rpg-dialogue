-- Milly Osworth, Northshire Vineyards (her wagon is by the Abbey stable). Voice: bibles/milly.md
local P = RPGDialogueAPI:Pack("rpgd.elwynn")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "milly", id = TODO_NPC("Milly Osworth"), name = "Milly Osworth",
  bible = "bibles/milly.md", role = "questgiver", tier = "quest",
  communities = { "northshire" }, temper = { "steady" },
  notices = { "drink", "farmhand", "lock_armor" },
  impression = {
    first = "She counts the harvest the Defias cost her in weeks of bread.",
    third = "{name} met Milly Osworth, whose harvest for Northshire Abbey was carried off by the Defias.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you! Mind the vines, and come try the new vintage, it's lovely." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Mind the vines, and mind your step, and mind your manners." },
    { id = "g_vines", text = "Not the vines!" },
    { id = "g_crates", when = { questActive = TODO_QUEST("Milly's Harvest") }, text = "Have you any crates for me? Even a few would help." },
    { id = "g_thanks", when = { questDone = TODO_QUEST("Milly's Harvest") }, text = "There's my harvest hero. Hero or not, mind the vines." },
  },

  notice = {
    { id = "n_drunk", cat = "drink", when = { drunk = { min = 1 } },
      text = "Is that our wine on your breath? At least you've good taste." },
    { id = "n_farmhand", cat = "farmhand", when = { origin = "human_westfall_farmhand" },
      text = "You've worked a harvest. I can tell by the way you stand around a crate." },
    { id = "n_lock_armor", cat = "lock_armor", when = { class = "WARLOCK", aura = { 687, 696, 706, 1086, 11733, 11734, 11735 } },
      text = "That dark skin over your arms looks like something a gnoll would wear, if gnolls had money. It gives me the shivers, but if it keeps you alive long enough to bring my grapes home, wear it twice." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "They've taken weeks of bread's worth, because every grape they take is bread we don't eat. Your spirits would be welcome to help us take it back." } },
      choices = {
        { text = "I'll help take back your vineyard, Milly. That's a promise.", next = "BACK", reply = "I'll hold you to that, and I'll have a basket waiting when you do. Bless you.", fx = { align = { honor = 1 } } },
        { text = "The vineyard's lost. Plant somewhere else.", next = "BACK", reply = "Plant somewhere else? These vines are older than I am, and the soil's in my bones. I'll not be leaving.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "You could, if you can tell a grape from a bandit when they're all in the same row. The Defias have my crates in their camp, and I want each crate back, so freeze the thieves and leave the fruit alone." } },
      choices = {
        { text = "I'll bring back every crate, Milly.", next = "BACK", reply = "Every one, and I'll count them twice when you do. Thank you, truly.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll clear the bandits first. The grapes come second.", next = "BACK", reply = "Clear them however you like, so long as the crates come back in one piece. I've a winter to feed.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else, Milly.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "They trampled the north rows and cut whole branches for kindling, the brutes, because they couldn't be bothered to find dead wood. Vines that old take years to come back, and I'll be counting every lost branch." } },
      choices = {
        { text = "Then they'll answer for every vine, by the Marshal's law.", next = "BACK", reply = "They should, though the Marshal's got his hands full. I'll be glad of any justice going.", fx = { align = { order = 1 } } },
        { text = "Then I'll drive them out myself, and the Marshal can wait.", next = "BACK", reply = "I'll not stop you, and I'll not tell the Marshal either. Just mind the north rows, they've suffered enough.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Too many to count from the fence, and they've set a camp right on my grapes. They're not soldiers, but they've knives and they don't fight fair, so watch the ones you can't see." } },
      choices = {
        { text = "I'll take my harvest back, row by row.", next = "BACK", reply = "Row by row, and I'll be behind you with a basket. Watch the ones in the shadows.", fx = { align = { honor = 1 } } },
        { text = "I'll burn their camp out, grapes and all.", next = "BACK", reply = "Burn my grapes? You'll do no such thing, not after all the work they took. Find another way.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Through the north rows, where the vines are thickest. They watch the road and not the grapes, and I've crept past them myself to see what they'd taken, though I'd not do it twice." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Through the north rows, where the vines are thickest, because they watch the road and not the grapes. Bring your {pet} too, and if it barks, they'll think it's a stray and won't look twice." },
      },
      choices = {
        { text = "I'll go quietly and take back only your crates.", next = "BACK", reply = "Keep low in the north rows. They never look at the vines.", fx = { align = { honor = 1 } } },
        { text = "I'll go quietly and leave nobody standing.", next = "BACK", reply = "I'll not ask what you mean by that. Just bring my crates back.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "A rogue could slip into their camp and take back what's mine without the whole vineyard catching fire, which is more than the guards can promise. I don't care how it's done, so long as my grapes come home." } },
      choices = {
        { text = "I'll bring back your grapes, Milly, and take nothing else.", next = "BACK", reply = "That's all I ask, and you'll have my thanks and a basket of the best. Go quietly.", fx = { align = { honor = 1 } } },
        { text = "I'll bring back your grapes and whatever else they have.", next = "BACK", reply = "Whatever else they have came from some other poor soul, I'd wager. Bring it to the Marshal, at least.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I'd accept a gnoll's help if it brought my harvest back, though I'd count my fingers after. The Brothers would tell me to be careful who I trust, and I'll be careful, after the grapes are home." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I'd accept a gnoll's help if it brought my harvest back, and your servant there looks like it would frighten a whole camp of Defias off the field just by standing in it. The Brothers would tell me to be careful who I trust, and I'll be careful, after the grapes are home." },
      },
      choices = {
        { text = "Trust carefully, Milly. I'll earn yours fairly.", next = "BACK", reply = "I'll hold you to that, and I'll count my fingers anyway. It's nothing personal.", fx = { align = { light = 1 } } },
        { text = "Desperate folk can't be choosy. Take whatever help comes.", next = "BACK", reply = "I told myself the same, and here you are. Bring my grapes home and I'll not ask questions.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    voice_grapes = {
      rotating = true,
      lines = {
        { id = "voice_grapes_ask", narr = "Milly offers a grape with a small brown freckle on the skin.",
          text = "Try this one and tell me what you taste. The brothers at the abbey say all my wine tastes of sunshine. How am I supposed to pick the best grapes from that?" },
      },
      choices = {
        { text = "It tastes like the air just before it rains. Is that strange?", next = "BACK",
          reply = "No, wait, I know what you mean. It's stronger if you bite through the skin and hold it there a moment.",
          fx = { affinity = 1, trait = { curious = 1 }, npcFlag = { set = { "milly_grapes", "milly_grapes_rain" } } } },
        { text = "I'd sell it as vinegar and charge double.", next = "BACK",
          reply = "Half my buyers pickle onions, so you might have a point. I suppose you'd like a share of the profits?",
          fx = { trait = { greedy = 1 }, npcFlag = { set = { "milly_grapes", "milly_grapes_vinegar" } } } },
        { text = "It tastes like something I'd steal over a fence as a child.", next = "BACK",
          reply = "Over that fence in particular? There used to be a little path through the briars, and I'd leave the low bunches for whoever wore it there.",
          fx = { affinity = 1, trait = { kind = 1 }, npcFlag = { set = { "milly_grapes", "milly_grapes_home" } } } },
        { text = "The seeds are still green. I'd leave the rest on the vine.", next = "BACK", when = { profession = "Herbalism" },
          reply = "Now there's a pair of eyes worth having in a vineyard. Help me find a bunch that's had the sun all afternoon.",
          fx = { affinity = 1, trait = { curious = 1 }, npcFlag = { set = { "milly_grapes", "milly_grapes_skin" } } } },
        { text = "[Back]", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "q_milly_ready", priority = 25, when = { questReady = TODO_QUEST("Milly's Harvest") },
          text = "Are those my crates? Let me see the mark on the side." },
        { id = "voice_grapes_rain", once = true, priority = 32, when = { npcFlagBefore = "milly_grapes_rain" },
          text = "I tried your rain grapes on Brother Neals. He shut his eyes and told me he was nine again." },
        { id = "voice_grapes_vinegar", once = true, priority = 32, when = { npcFlagBefore = "milly_grapes_vinegar" },
          text = "I've got an order for vinegar from Goldshire. You can have your share in pickled onions." },
        { id = "voice_grapes_home", once = true, priority = 32, when = { npcFlagBefore = "milly_grapes_home" },
          text = "Somebody's worn a path under the fence again. I tied those briars back this morning." },
        { id = "voice_grapes_skin", once = true, priority = 32, when = { npcFlagBefore = "milly_grapes_skin" },
          text = "I split a few more grapes this morning. The seeds on the sunny side are going brown at last." },
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Milly's Harvest") } }, text = "The Defias walked into this vineyard like they owned it, and now they mostly do, with my harvest sitting in their camp." },
        { id = "q_harvest_active", when = { questActive = TODO_QUEST("Milly's Harvest"), ["not"] = { questReady = TODO_QUEST("Milly's Harvest") } },
          text = "Every crate you bring back is a week of bread for us. Mind the ones with the knives." },
        { id = "h_after", when = { questDone = TODO_QUEST("Milly's Harvest") }, text = "The crates are home and the cellar smells of grapes again, though the Defias still skulk in the far rows. They'll not have another harvest of mine." },
        { id = "q_harvest_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Milly's Harvest"), days = 2 } },
          text = "You found them! I'd hug you if my hands weren't sticky to the elbow." },
        { id = "q_manifest", when = { questActive = TODO_QUEST("Grape Manifest") },
          text = "Take that manifest to Brother Neals. He'll want to know exactly how much the Abbey's getting, to the last bushel." },
        { id = "o_contradict", tags = { "news" }, when = { contradiction = "defias" },
          text = "You told Marshal McBride one thing about the Defias and Deputy Willem another. Word gets around a valley this small. Which is it?" },
        { id = "e_dughan", tags = { "news" }, when = { heardLine = "dughan.d_common_thieves" },
          text = "Common thieves? Common thieves don't post a guard on a stolen grape crate. You tell Marshal Dughan that from me.",
          fx = { hear = "defias_trained" } },
        { id = "h_willem", when = { questRecent = { TODO_QUEST("Milly Osworth"), days = 1 } },
          text = "Deputy Willem sent you? Bless him, he'd come himself if they didn't keep him nailed to the Abbey door, and this trouble's past him anyway." },
        { id = "h_garrick_done", when = { questDone = TODO_QUEST("Bounty on Garrick Padfoot") },
          text = "Garrick Padfoot's gone from the shack past my rows, so I sleep a bit better, though the rest of his gang are still about." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "You've the look of someone who knows how the Defias think, and I'll not ask why, so long as you're on my side." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "There's something about you that makes the vines droop, and I don't like it, but I'll take any help I can get with the Defias." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior! Then you can carry crates, and you can carry them past the Defias, which is twice what I hoped for." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Hunter? You'll be quiet, then, and you'll get into the vineyard without them hearing, which is more than the recruits manage." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "A night elf, out here among the vines? If you can talk to grapes, tell them I'm coming back for them once the Defias are gone." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "Mage, can you burn out the Defias in my vineyard? Only, leave the grapes, if you can manage it." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Defias", min = 20 } }, text = "The Defias in my vineyard have gone quiet these last days, and I hear it's your doing. I'd sleep easier if you kept at it until there's none left to pick my grapes." },
        { id = "h_dshaman", when = { ["not"] = { questDone = TODO_QUEST("Milly's Harvest") }, class = "SHAMAN", faction = "Alliance" }, text = "Shaman, can your spirits chase the Defias out of our vineyard? They've taken it, and I'm counting the weeks of lost bread." },
      },
      again = {
        { id = "voice_grapes_again", text = "Give me your hand a moment. You've got a bit of vine caught on your sleeve." },
        { id = "h_again", text = "Pull up a crate and talk while I sort these." },
        { id = "h_again2", text = "My hands are busy, but my ears aren't." },
      },
      choices = {
        { text = "I brought your grapes back. Where do you want the crates?", next = "BACK",
          when = { questReady = TODO_QUEST("Milly's Harvest"), ["not"] = { npcFlag = "milly_report" } },
          reply = "In the shade by the wall, please. Oh, I can smell them from here! I was so sure I'd lost the lot.",
          fx = { trait = { kind = 1 }, npcFlag = "milly_report" } },
        { text = "I got them back. Next year, could you grow something lighter?", next = "BACK",
          when = { questReady = TODO_QUEST("Milly's Harvest"), ["not"] = { npcFlag = "milly_report" } },
          reply = "I'll plant you a nice little row of peas. You can shell them all winter while the rest of us drink wine.",
          fx = { trait = { witty = 1 }, npcFlag = "milly_report" } },
        { text = "Milly, why are you spitting out the ripest grapes?", next = "voice_grapes",
          when = { ["not"] = { npcFlag = "milly_grapes" } } },
        { text = "Let's see what the abbey needs from us.", next = "BUSINESS" },
        { text = "What happened, exactly?", next = "happened" },
        { text = "I'd have packed up and run by now. What's keeping you here?", next = "leave" },
        { text = "Someone must buy all those grapes.", next = "abbey" },
        { text = "I worked fields like these, before the Defias came.", next = "farm",
          when = { origin = "human_westfall_farmhand" } },
        { text = "I'll pray the Light watches over your vineyard.", next = "bless", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "Could a rogue help you get your harvest back?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Would you really take help from someone like me, Milly?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "There seem to be a good many Defias in the vineyard, Milly.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Can I come at the Defias quietly through the vineyard?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Have the Defias hurt the vines, or only stolen the grapes?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Could a mage help get your harvest back, Milly?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "The Defias seem to have taken most of your harvest, Milly.", next = "xdsham", when = { ["not"] = { questDone = TODO_QUEST("Milly's Harvest") }, class = "SHAMAN", faction = "Alliance" } },
        { text = "Good luck with the harvest.", next = "END" },
      },
    },
    happened = {
      lines = {
        { id = "hp_default", text = "They walked in right in the middle of the harvest. I'd most of the grapes in buckets and crates, and I left them in the rows to the southeast and ran for the guards." },
      },
      choices = {
        { text = "And the guards?", next = "happened_guards" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    happened_guards = {
      lines = {
        { id = "hg_default", text = "They promised to see to it, and then I lay awake picturing them chasing thugs through my rows in boots. If the Defias don't take the grapes, our own lot will tread them." },
      },
      choices = {
        { text = "I'll step carefully.", next = "BUSINESS", fx = { affinity = 2, trait = { cautious = 1 } } },
        { text = "So you'd rather lose the guards than the grapes.", next = "happened_grapes" },
      },
    },
    happened_grapes = {
      lines = {
        { id = "hgr_default", text = "The guards are paid either way, but the grapes are all I've got. We may be short of guards these days, but we'll not be short of grapes if I can help it." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    leave = {
      lines = {
        { id = "l_default", key = true, text = "Those vines were here before the Defias, and the abbey's counting on me to fill its cellar. If anybody's packing up, it's the bandits." },
        { id = "l_default_more", once = true, when = { heardLine = "milly.l_default" },
          text = "I did pack once. I got as far as the road, looked back and saw a man in a red scarf cutting grapes with my father's knife. I turned right around." },
      },
      choices = {
        { text = "Then I'll help them leave.", next = "BACK", fx = { trait = { brave = 1 }, standing = { northshire = 2 }, affinity = 1 } },
        { text = "No vineyard is worth dying for.", next = "leave_die", fx = { trait = { cautious = 1 }, affinity = -1 } },
      },
    },
    leave_die = {
      lines = { { id = "ld_default", text = "Tell that to Brother Neals come winter, with nothing to pour. I'll not die for it, but I'll not run from it either." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    abbey = {
      lines = {
        { id = "a_default", text = "The Abbey buys them. Brother Neals keeps their food and drink, and he counts every barrel twice and tastes it three times.",
          fx = { learn = { "northshire_abbey" } } },
      },
      choices = {
        { text = "Three times?", next = "abbey_neals" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    abbey_neals = {
      lines = { { id = "an_default", text = "Three times, and he does the tasting up the bell tower, where he thinks nobody can see him, though everybody can. He's a dear, mind; he'll bless every bushel and drink half of one." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    farm = {
      lines = { { id = "f_default", text = "You know what it is to lose a harvest. They say Westfall's lost to the Defias, so don't you let them say it about Northshire." } },
      choices = {
        { text = "I won't.", next = "BACK", fx = { affinity = 2, standing = { northshire = 1 } } },
        { text = "Westfall wasn't lost. It was left.", next = "farm_left" },
      },
    },
    farm_left = {
      lines = { { id = "fl_default", text = "Left, aye, that's the word Deputy Willem won't say. Well, nobody's leaving my vines, not while I've a wagon and two good hands.",
        fx = { learn = { "westfall" } } } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { affinity = 1, opinion = { defias = "hardline" } } } },
    },
    bless = {
      lines = { { id = "b_default", text = "Ask it to watch the pickers, not the vines. Vines are tougher than we are." } },
      choices = {
        { text = "The pickers, then.", next = "BACK", reply = "Bless you, and I'll tell them you said so. They'll pick faster for it.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "I'll leave the praying to the Abbey, Milly.", next = "BACK", reply = "That's fair, I suppose, and the Brothers do enough of it. I'll say a word myself tonight.", fx = { align = { light = -1 } } },
        { text = "Tougher how?", next = "bless_root" },
      },
    },
    bless_root = {
      lines = { { id = "bw_default", text = "Vines don't care who's king, and if you burn the top off they come back from the root. I like to think we're the same, in Northshire." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "The vines like you, I swear it. They grow better when you visit." },
    },
    grievance = {
      { id = "dp_gv", text = "You've been careless with my vines and careless with me. Be gentler." },
    },
    background = { { id = "tp_bg", text = "I grow grapes, the Abbey buys them, and this year the Defias took them. That's my whole story.", next = "happened" } },
    advice = { { id = "tp_ad", text = "Never leave a harvest in the field overnight, because the Defias will have it in sacks by dawn, and I've the empty rows to prove it." } },
    defias = { { id = "t_defias", text = "They took my harvest and my sleep. Ask me again when they give either back." } },
    northshire_abbey = { { id = "t_abbey", text = "The brothers buy our wine. Brother Neals counts every barrel twice." } },
    _none = { { id = "t_none", text = "Grapes I know, but that I don't." } },
    brotherhood_northshire = { { id = "tp_brotherhood_northshire", text = "The brothers buy my grapes for their wine and their table, and they pay fair and on time. I'd sooner they had my harvest than the Defias, though the Defias never ask." } },
    holy_light = { { id = "tp_holy_light", text = "I ask the Light for a good harvest, and the Defias don't ask for anything, they just take. I'd like to think I know which of us gets answered." } },
    stonemasons = { { id = "tp_stonemasons", text = "Folk say the Defias were stonemasons once, honest men cheated of their pay. Well, now I've been cheated of mine, and I haven't gone and put a sack on my head over it." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "I'd go to the Faire if I had anything left to sell there. Maybe next year, if the Defias leave me a grape." } },
  },
}
