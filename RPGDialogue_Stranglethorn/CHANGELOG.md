# RPG Dialogue: Stranglethorn Vale (pack changelog)

The pack's own version is `version` in `pack.lua`; bump both together.

## 1.65.0 (2026-12-19): Words in Their Own Mouths
- NPC answers no longer echo the player's question in one stock shape.

## 1.64.0 (2026-12-19): Hearthside Manners
- More stock openers speak in each NPC's own voice.

## 1.63.0 (2026-12-18): Who Goes There
- NPC introductions and sizing-ups open in each speaker's own voice.

## 1.62.0 (2026-12-18): Telling Tongues
- NPCs give their own reasons instead of stock 'Someone has to...' justifications.

## 1.61.0 (2026-12-18): Plain Speech
- Replies and greetings open in each NPC's own voice instead of stock phrases.

## 1.60.0 (2026-12-18): Many Mouths
- Class lines open in each NPC's own voice instead of 'A <class>.'

## 1.59.0 (2026-12-18): Loose Threads
- Gated questions get their own answer instead of hijacking the plain one.

## 1.58.0 (2026-12-18): Words Taken to Heart
- Stances get a lead-in reply so the NPC answers what you said.

## 1.57.0 (2026-12-17): Answers That Fit
- Questions that shared someone else's answer now get one that fits.

## 1.56.0 (2026-12-17): Every Tongue Its Own
- Lines that leaned on someone else's opinion rewritten in each NPC's own words.

## 1.55.0 (2026-12-17): Small Hours
- Many NPCs answer in their own voice instead of the same "Because..." cadence.

## 1.54.0 (2026-12-17): Hearth and Hinterland
- New branches for quieter NPCs.

## 1.53.0 (2026-12-01): Small Lives, Long Roads
- New branches for quest NPCs.

## 1.52.0 (2026-11-30): Old Names, New Tales
- Back replies that named the speaker are whole sentences now.
- New branches for major NPCs.

## 1.51.0 (2026-11-30): Something Else to Say
- Back replies are whole sentences now; reply paging and warm/cold greetings for quest and service NPCs.

## 1.50.0 (2026-11-30): Promises Kept
- Deeper conversations, fixes to small dialogue errors, and replies that no longer contradict quests you've finished. See the main changelog.

## 1.49.0 (2026-11-27): Every Voice Its Own
Deeper conversations: new branches for the NPCs with the fewest, shopkeepers' and trainers' disposition lines written for each person, and repeated lines rewritten in each speaker's own voice. No new files in this pack.

## 1.48.0 (2026-11-27): Word Gets Around
Disposition greetings for shopkeepers, trainers and other service folk; reputation and holiday lines where they fit. No new files in this pack.

## 1.47.1 (2026-11-25): Mending the Seams
- Bug pass: lines and replies that never showed (wrong condition keys or values, unremembered "heard" lines, duplicate line ids, NPCs sharing one key) fixed; stance replies phrased as statements.

## 1.47.0 (2026-11-25): Friends, Foes and Fools
- Major characters answer the new friendly topics and grievances in their own voice.

## 1.46.0 (2026-11-24): Fewer Words, Same Voice
- NPC speeches over 60 words were trimmed so they fit the dialogue box; nothing they say was lost.

## 1.45.0 (2026-11-24): Old Grudges
- Major NPCs answer for a grudge you hold against them (or they against you), and let things slip when angry.
- Overlong speeches tightened.

## 1.44.0 (2026-11-23): The Overlooked
- Characters who had no conversation now have one (core 0.105.0).

## 1.43.0 (2026-11-23)
- Lore fixes; NPCs that had no dialogue now talk (new file npcs/unwritten.lua: full game restart).

## 1.42.0 (2026-11-23): Truths from the Old Books
- Lore fixes and deeper quest-givers (core 0.101.0).

## 1.41.1 (2026-11-21)
- Fixed a load error (a missing quest reference) that dropped the NPCs after it in one file to generic lines.

## 1.41.0 (2026-11-19)
- Human patch: human players get their own branches with human NPCs, and other races here say what they think of humans (some can be talked round with Persuade).

## 1.40.0 (2026-11-19)
- Hemet Nesingwary now speaks plain English throughout; Nesingwary's camp, Kragg and Zudd gain hunter branches.

## 1.39.0 (2026-11-19)
- Warlocks: NPCs react to the demon at your side, your Demon Armor, soul shards, soulstones and Fel Taint. Where warlockry is banned, warlocks speak in hints and people sense rather than name it; some NPCs openly dislike warlocks. Warlock trainers and quest-givers rewritten and deepened.

## 1.38.0 (2026-11-18)
- More named NPCs the earlier passes missed now have conversations, and thin ones have more to say. New files: restart the game fully.
- Major NPCs answer Admire, Taunt and Intimidate in their own voice, and turn you down in their own words when they won't talk.

## 1.37.0 (2026-11-18)
- Journal: the note about each person is one short sentence (12 words or fewer) and shows on the People page only, not in the diary.

## 1.36.0 (2026-11-18)
- New NPCs from the Classic-era roster (`npcs/more_folk.lua`). New files: restart the game fully.
- NPCs notice what you have done: quests for their neighbours, notable kills, your deaths, rank and reputation.
- Writing pass: stance replies end on something concrete, fewer echoes and stock phrases.
- Druid greetings that assume a night elf or tauren no longer fire for other druid races.

## 1.35.0 (2026-11-18)
- Writing pass: repeated phrases cut and replaced with concrete detail.
- Clarity pass: answers answer the question, names are introduced, quest lines stand alone, fewer contradictions.
- Some NPCs of the opposite sex flirt with you, and remember how you answered (needs core 0.83.0).
- NPCs who had only a few lines now have full conversations.
- NPCs answer each stance reply before the talk moves on.

## 1.34.0 (2026-11-17)
- Named NPCs answer many more "Ask about" topics (3 to 6 each, more for leaders), mostly the new world topics added in World 1.36.0.
- Prejudices (0.80.0): Krazek (gnomes). They let it show, you can push back or win them round, and it fades as they warm to you. No new files: a /reload is enough.
- People here notice your other characters: kin, look-alikes, faces they remember (needs core 0.80.0).
- New people to talk to: Durik, Squibby Overspeck, Vharr, Mudduk, Nerrist, Corporal Sethman, Private Merle, Corporal Bluth, Molthor, Exzhal, Vinchaxa, Jin'rokh the Breaker.
- New files: restart the game fully (a /reload won't load them).
- Origin nods (core 0.81.0): people here now notice the newer backgrounds from 0.70.0.

## 1.33.0 (2026-11-17)
- Every Booty Bay NPC now talks: 26 new people (trainers, armorers, the Salty Sailor's Raiders, the wharf vendors, the stable master, Scooty, the auctioneers, the Zandalarian Emissary, Dudd, Rix, Bloads, Ruzzgot, Grizzlowe, Flora Silverwind). New files: restart the game fully (a /reload won't load them).
- New story "The eye on the docks": tell Seahorn who the Bloodsail spy is, or keep the Baron's secret; Ian Strom reacts.

## 1.32.0 (2026-11-17)
- Goblins talk like goblins: a voice pass on this pack's goblin speakers (see the main changelog for 0.76.0).

## 1.31.0 (2026-11-17)
- New in Booty Bay: Ian Strom, Tokal, Elril Everlight, Captain Aransas and Markel Smythe. New files: restart the game fully (a /reload won't load them).
- Much more from Seahorn, Crazz and Fin; a conversation for unnamed Booty Bay townsfolk.

## 1.30.1 (2026-11-17)
- Writing pass on the characters added in 0.74.0: stock phrases ("fair enough", "truly", "worth more than") rewritten.

## 1.30.0 (2026-11-17)
- New people to talk to (see the main changelog for 0.74.0). New files: restart the game fully (a /reload won't load them).
- Fix: one of Galvan's replies was a question carrying alignment; it's a statement now.

## 1.29.0 (2026-11-17)
- Writing pass: stock phrases ("Fair enough", "I won't pretend", "truly", neat little morals) rewritten in each speaker's own voice, and more grit and humour in the everyday lines.

## 1.28.0 (2026-11-17)
- Booty Bay's bruisers can be talked to properly: the town's rules, the Baron, the Bloodsail, and the Cartel's neutrality.
- People here now and then recognise where you come from (your origin) and react to it.

## 1.27.0 (2026-11-17)
- The town's leading people greet you differently when you come back after a fortnight or more, notice how far you've come since they last saw you, and have heard what you did with their neighbours. Needs RPG Dialogue 0.67.0.

## 1.26.0 (2026-11-17)
- Some people here notice who you travel with: a greeting about your companions, a reply to bring them up, and a conversation with stances to take. Needs RPG Dialogue 0.59.0.

## 1.25.0 (2026-11-17)
- People with a stake in a nearby dungeon or raid react once you've cleared it: a greeting, a reply to bring it up, and a conversation about what it means to them, with stances to take. Needs RPG Dialogue 0.58.0.

## 1.24.0 (2026-11-17)
- Every class this place could plausibly meet now gets a greeting and its own conversation, including this server's Forsaken paladins and dwarf shamans where they'd be welcome. Some people here also notice when you've been thinning out the local trouble.

## 1.23.0 (2026-11-17)
- Druid replies for every named person here who had none: a greeting, a question and something to argue about. Night elf and tauren druids are both spoken to where it fits.

## 1.22.0 (2026-11-17)
- Hemet Nesingwary and Kebok are rivals: siding with one cools the other, and each greets you accordingly. No new files. Needs RPG Dialogue 0.55.0.

## 1.21.0 (2026-11-17)
- Warriors and hunters are noticed: 47 people greet a warrior or hunter as one, and have a question to ask and something to argue about; hunters with a beast at their side hear it named. No new files. Needs RPG Dialogue 0.49.0.

## 1.20.0 (2026-11-16)
- Priests and paladins are noticed: 23 people greet an Alliance priest or paladin as one, and have something to ask and argue about.

## 1.19.0 (2026-11-16)
- Horde priests are noticed: 39 people greet a Forsaken or troll priest as one and have something to ask and argue about. Some also gain lines for Horde mages, warlocks or rogues where they had none.

## 1.18.0 (2026-11-16)
- Rogues, mages and warlocks are noticed: named people here greet them as such, with a question to ask and something to argue about. No new files. Needs RPG Dialogue 0.43.0.

## 1.17.0 (2026-11-16)
- Horde shaman get their own conversation with 41 people at Grom'gol, Booty Bay and Nesingwary's camp.

## 1.16.0 (2026-11-16)
- Horde hunters with a beast out hear their companion named by the people who already talked hunting.

## 1.15.0 (2026-11-16)
- Druids get their own greeting, question and short conversation with several people here.
- Horde warriors and hunters get their own question and short conversation with several people here.

## 1.14.0 (2026-11-16)
- New people with no quests, who had nothing to say until now: Kizz Bluntstrike, Rikqiz, Glyx Brewright, Jansen Underwood, Rickle Goldgrubber, Qixdi Goodstitch, Jaquilina Dramet, Kelsey Yance, Gnaz Blunderflame.
- New files: exit the game fully and restart.

## 1.13.0 (2026-11-16)
- New people: Booty Bay's docks: Old Man Heming, Mazk Snipeshot and Haren Kanmae.
- New files: exit the game fully and restart.

## 1.12.0 (2026-11-16)
- Booty Bay: Gyll, Gringer, Viznik Goldgrubber, Jutak, Zarena Cromwind, Narkk, Nixxrax Fillamug, Xizk Goodstitch; Skindle answers both factions. Grom'gol: Nez'raz, Thysta, Uthok; Thulbek knows who keeps the camp.
- New files: exit the game fully and restart.

## 1.11.0 (2026-11-15)
- Replies for the classes and races these people would really react to (warriors, hunters, rogues, mages, warlocks, druids, shamans, paladins; every race of the faction, and the Skyborne), each leading somewhere.

## 1.10.0 (2026-11-15)
- Every person here writes a first impression in your diary after you first talk (the journal's People page shows it too).

## 1.9.0 (2026-11-15)
- Persuade, Intimidate and Deceive checks on the major people here, each with its own success and failure; lines and replies that depend on how warmly they regard you (disposition); a lead-in for "What do you know?".

## 1.8.0 (2026-11-15)
- Alignment now comes only from statements, never questions, and every reply that shifts alignment has an opposing one beside it. Taking one stance with someone closes the others for good.

## 1.7.0 (2026-11-15)
- Depth for Grom'gol: Commander Aggro'gosh, Nimboya, Kin'weelay, Far Seer Mok'thardin and Innkeeper Thulbek now each open on a hub with several branches two or three deep, "again" lines and replies that return to the hub, built from their Classic quests (the Defense of Grom'gol, the Yenniku chain from the tusks to the soul gem, the Vile Reef and Gri'lek's tablet, the Bloodscalp and Skullsplitter necklaces, Mai'Zoth and the Mind's Eye, Mok'thardin's choker and the Holy Spring, the Witherbark pike).
- Replies for who you are: Darkspear trolls (Nimboya, Aggro'gosh), troll warlocks (Kin'weelay), orc mages (Aggro'gosh, Mok'thardin), shamans, Skyborne Windshapers, Forsaken off the zeppelin; replies after Saving Yenniku, while carrying Marg Nighteye's head from Dustwallow, and for players who've met Ruag in Stonard or Brother Nimetz at the rebel camp.
- New lines: Kin'weelay on the Split Bone Necklace, the Mind's Eye and Marg's angry spirit; Nimboya on the clan heads, the freed soul and Trol'kalar's arrival; Aggro'gosh and Mok'thardin after their quests.
- Fixes: Kin'weelay's Bloody Bone Necklaces line named the Skullsplitter (it's the Bloodscalp) and the Vile Reef's guards as sharks (murlocs); Nimboya's first two quest lines now match the quests (hunt for tusks, inspect the heads), and Yenniku was given to Zul'Gurub by custom rather than "swallowed by the trees".
- "Their story" and "A little advice" answers for all five.

## 1.6.0 (unreleased)
- Voice pass: everyone in Booty Bay, Grom'gol, the Rebel Camp and Nesingwary's Expedition now talks in whole sentences instead of clipped fragments, each in their own voice (the Baron's dry ledger talk, Seahorn's bluster, Smotts' stubborn pride, Krazek's sales patter, Hemet's burr, Erlgadin's regret, Doren's weariness). Same lines, same facts, same conditions.

## 1.5.0 (unreleased)
- For a priest: pray over Lieutenant Doren's dead, say words for Captain Smotts' crew, answer Sir Erlgadin about forgiveness, look for a chapel in Booty Bay. Brother Nimetz notices Shadowform.

## 1.4.0 (unreleased)
- Ask about: every Alliance and neutral NPC here answers "Their story" and "A little advice" in their own words; Doren, Hemet, Ajeck, Erlgadin, Seahorn, Smotts and Sprogger's story leads into the matching branch of their conversation.

## 1.3.0 (unreleased)
- Depth: the Rebel Camp, Nesingwary's Expedition and every Booty Bay NPC rewritten as hub-and-branch conversations (4 to 7 subjects each, two or three exchanges deep, "again" lines on return), with replies for particular classes, races, origins, factions and quest history. Needs core 0.26.0 for BACK and again lines.

## 1.2.0 (unreleased)
- Nesingwary's Expedition: Hemet Nesingwary, Barnil Stonepot (and the scattered pages of The Green Hills of Stranglethorn), Ajeck Rouack (tigers, Sin'Dall), Sir S. J. Erlgadin (panthers, and why he left the House of Nobles).
- Booty Bay: Sprogger (Smotts's cook, the other survivor), Fin Fizracket (Stranglethorn Fever), Wharfmaster Lozgil; the Rebel Camp: Private Thorsen.
- Booty Bay: Captain Hecklebury Smotts and his three sea giants, "Shaky" Phillipe, First Mate Crazz, Crank Fizzlebub (and his arrangement with Kravel at the Raceway), Whiskey Slim, Drizzlik.
- Repeat-visit and night lines for everyone already here: Revilgaz, Seahorn, Krazek, MacKinley, Kebok, Aggro'gosh, Nimboya, Kin'weelay, Mok'thardin, Thulbek, Doren, Nimetz. Neighbours remark on each other (Seahorn on Crazz, Krazek on Smotts, Shaky on MacKinley, Erlgadin on Hemet).

## 1.1.0 (unreleased)
- Depth pass: repeat visits bring personal lines (habits, worries, running jokes), and some NPCs get night-time lines. Skindle.

## 1.0.1 (unreleased)
- MacKinley knows when you've found Stoley; Krazek knows when you've met his cousin Tran'rek.

## 1.0.0 (first release, unreleased)
- Booty Bay (neutral): Baron Revilgaz, Fleet Master Seahorn, Krazek, "Sea Wolf" MacKinley, Kebok and Innkeeper Skindle. The Booty Bay Bruisers.
- Grom'gol Base Camp (Horde): Commander Aggro'gosh, Nimboya, Kin'weelay, Far Seer Mok'thardin and Innkeeper Thulbek.
- The Rebel Camp (Alliance): Lieutenant Doren and Brother Nimetz.
