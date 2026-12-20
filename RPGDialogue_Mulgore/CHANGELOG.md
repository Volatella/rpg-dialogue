# RPG Dialogue: Mulgore (pack changelog)

The pack's own version is `version` in `pack.lua`; bump both together.

## 1.54.0 (2026-12-20): In Your Own Words
- When you return from the Rite of Strength, you can tell Chief Hawkwind you stood your ground or admit you nearly turned back.
- Watch a young tracker with Chief Hawkwind, help Baine write to his father, whistle with Ahab or share Kauth's supper. Each has something new to tell you when you return.

## 1.53.0 (2026-12-19): Words in Their Own Mouths
- NPC answers no longer echo the player's question in one stock shape.

## 1.52.0 (2026-12-19): Hearthside Manners
- More stock openers speak in each NPC's own voice.

## 1.51.0 (2026-12-18): Who Goes There
- NPC introductions and sizing-ups open in each speaker's own voice.

## 1.50.0 (2026-12-18): Telling Tongues
- NPCs give their own reasons instead of stock 'Someone has to...' justifications.

## 1.49.0 (2026-12-18): Plain Speech
- Replies and greetings open in each NPC's own voice instead of stock phrases.

## 1.48.0 (2026-12-18): Many Mouths
- Class lines open in each NPC's own voice instead of 'A <class>.'

## 1.47.0 (2026-12-18): Loose Threads
- Gated questions get their own answer instead of hijacking the plain one.

## 1.46.0 (2026-12-18): Words Taken to Heart
- Stances get a lead-in reply so the NPC answers what you said.

## 1.45.0 (2026-12-17): Answers That Fit
- Questions that shared someone else's answer now get one that fits.

## 1.44.0 (2026-12-17): Every Tongue Its Own
- Lines that leaned on someone else's opinion rewritten in each NPC's own words.

## 1.43.0 (2026-12-17): Small Hours
- Many NPCs answer in their own voice instead of the same "Because..." cadence.

## 1.42.0 (2026-12-01): Small Lives, Long Roads
- New branches for quest NPCs.

## 1.41.0 (2026-11-30): Old Names, New Tales
- Back replies that named the speaker are whole sentences now.

## 1.40.0 (2026-11-30): Something Else to Say
- Back replies are whole sentences now; reply paging and warm/cold greetings for quest and service NPCs.

## 1.39.0 (2026-11-30): Promises Kept
- Deeper conversations, fixes to small dialogue errors, and replies that no longer contradict quests you've finished. See the main changelog.

## 1.38.0 (2026-11-27): Every Voice Its Own
Deeper conversations: new branches for the NPCs with the fewest, shopkeepers' and trainers' disposition lines written for each person, and repeated lines rewritten in each speaker's own voice. No new files in this pack.

## 1.37.0 (2026-11-27): Word Gets Around
Disposition greetings for shopkeepers, trainers and other service folk; reputation and holiday lines where they fit. No new files in this pack.

## 1.36.1 (2026-11-25): Mending the Seams
- Bug pass: lines and replies that never showed (wrong condition keys or values, unremembered "heard" lines, duplicate line ids, NPCs sharing one key) fixed; stance replies phrased as statements.

## 1.36.0 (2026-11-25): Friends, Foes and Fools
- Major characters answer the new friendly topics and grievances in their own voice.

## 1.35.0 (2026-11-25): More to Say
- Thin conversations deepened: more topics, a longer thread, and a reply only some characters get.

## 1.34.0 (2026-11-24): Fewer Words, Same Voice
- NPC speeches over 60 words were trimmed so they fit the dialogue box; nothing they say was lost.

## 1.33.0 (2026-11-24): Old Grudges
- Major NPCs answer for a grudge you hold against them (or they against you), and let things slip when angry.
- Overlong speeches tightened.

## 1.32.0 (2026-11-23): The Overlooked
- Characters who had no conversation now have one (core 0.105.0).

## 1.31.0 (2026-11-23)
- Lore fixes; NPCs that had no dialogue now talk (new file npcs/unwritten.lua: full game restart).

## 1.30.0 (2026-11-20)
- Gart Mistrunner and Gennia Runetotem teach young tauren druids the basics and send them on to Turak.

## 1.29.0 (2026-11-19)
- Human patch: human players get their own branches with human NPCs, and other races here say what they think of humans (some can be talked round with Persuade).

## 1.28.0 (2026-11-19)
- Yaw Sharpmane, Lanka Farshot and Reban Freerunner deepened for hunters; a doubled Reban removed.

## 1.27.0 (2026-11-19)
- Warrior trainers Harutt Thunderhorn and Krang Stonehoof deepened.

## 1.26.0 (2026-11-19)
- Warlocks: NPCs react to the demon at your side, your Demon Armor, soul shards, soulstones and Fel Taint. Where warlockry is banned, warlocks speak in hints and people sense rather than name it; some NPCs openly dislike warlocks. Warlock trainers and quest-givers rewritten and deepened.

## 1.25.0 (2026-11-18)
- More named NPCs the earlier passes missed now have conversations, and thin ones have more to say. New files: restart the game fully.
- Major NPCs answer Admire, Taunt and Intimidate in their own voice, and turn you down in their own words when they won't talk.

## 1.24.0 (2026-11-18)
- Thin NPCs deepened with more to say, and NPCs that were missed added.
- Journal: the note about each person is one short sentence (12 words or fewer) and shows on the People page only, not in the diary.

## 1.23.0 (2026-11-18)
- New NPCs from the Classic-era roster (`npcs/more_folk.lua`). New files: restart the game fully.
- NPCs notice what you have done: quests for their neighbours, notable kills, your deaths, rank and reputation.
- Writing pass: stance replies end on something concrete, fewer echoes and stock phrases.
- Druid greetings that assume a night elf or tauren no longer fire for other druid races.

## 1.22.0 (2026-11-18)
- Writing pass: repeated phrases cut and replaced with concrete detail.
- Clarity pass: answers answer the question, names are introduced, quest lines stand alone, fewer contradictions.
- Some NPCs of the opposite sex flirt with you, and remember how you answered (needs core 0.83.0).
- NPCs who had only a few lines now have full conversations.
- NPCs answer each stance reply before the talk moves on.

## 1.21.0 (2026-11-17)
- Named NPCs answer many more "Ask about" topics (3 to 6 each, more for leaders), mostly the new world topics added in World 1.36.0.
- Prejudices (0.80.0): Harken Windtotem (the Forsaken). They let it show, you can push back or win them round, and it fades as they warm to you. No new files: a /reload is enough.
- People here notice your other characters: kin, look-alikes, faces they remember (needs core 0.80.0).
- New Forever-only characters (new files: full game restart): Camp Narache's Forever trainers: Karne Grayhoof, Garan Sunstrider, Nawka Wildsong, Vartha Rockmane.
- New people to talk to: Skorn Whitecloud, Varg Windwhisper, Var'jun, Kar Stormsinger, Seikwa, Twizwick Sprocketgrind.
- New files: restart the game fully (a /reload won't load them).
- Origin nods (core 0.81.0): people here now notice the newer backgrounds from 0.70.0.

## 1.20.0 (2026-11-17)
- New story "The Venture Company's reach": Baine asks your counsel on the Venture Company, and remembers it.

## 1.19.1 (2026-11-17)
- Small fixes; missing characters added to the file list where needed.

## 1.19.0 (2026-11-17)
- New people to talk to: Brave Windfeather, Lorekeeper Raintotem, Ruul Eagletalon, Seer Graytongue. New files: restart the game fully (a /reload won't load them).
- Writing pass: stock phrases ("Fair enough", "I won't pretend", "truly", neat little morals) rewritten in each speaker's own voice, and more grit and humour in the everyday lines.

## 1.18.0 (2026-11-17)
- People here now and then recognise where you come from (your origin) and react to it.

## 1.17.0 (2026-11-17)
- The town's leading people greet you differently when you come back after a fortnight or more, notice how far you've come since they last saw you, and have heard what you did with their neighbours. Needs RPG Dialogue 0.67.0.

## 1.16.1 (2026-11-17)
- Kauth at Bloodhoof no longer repeats his full greeting when you come back to his questions.

## 1.16.0 (2026-11-17)
- People with a stake in a nearby dungeon or raid react once you've cleared it: a greeting, a reply to bring it up, and a conversation about what it means to them, with stances to take. Needs RPG Dialogue 0.58.0.

## 1.15.0 (2026-11-17)
- Every class this place could plausibly meet now gets a greeting and its own conversation, including this server's Forsaken paladins and dwarf shamans where they'd be welcome. Some people here also notice when you've been thinning out the local trouble.

## 1.14.0 (2026-11-17)
- Druids are noticed: 12 people greet a druid as one, with a question to ask and something to argue about. No new files. Needs RPG Dialogue 0.53.0.

## 1.13.0 (2026-11-17)
- Troll and Forsaken priests are noticed: 20 people greet a Horde priest as one, with a question to ask and something to argue about. No new files. Needs RPG Dialogue 0.52.0.

## 1.12.0 (2026-11-17)
- Warriors and hunters are noticed: about 30 new warrior and hunter conversations; people greet a warrior or hunter as one, with a question to ask and something to argue about, and hunters with a beast at their side hear it named. No new files. Needs RPG Dialogue 0.50.0.

## 1.11.0 (2026-11-16)
- Horde rogues, mages and warlocks get their own conversation with 16 people in Bloodhoof and Mulgore.

## 1.10.0 (2026-11-16)
- A player reply that asked a question while taking a stance now reads as a plain statement.

## 1.9.0 (2026-11-16)
- Horde shaman get their own conversation with 16 people in Mulgore, Baine and Bloodhoof among them.

## 1.8.0 (2026-11-16)
- New people with no quests, who had nothing to say until now: Harutt Thunderhorn, Meela Dawnstrider, Gart Mistrunner, Krang Stonehoof, Mahnott Roughwound, Jhawna Oatwind.
- New files: exit the game fully and restart.

## 1.7.0 (2026-11-16)
- New people: Morin Cloudstalker on the road, Gennia Runetotem and Yaw Sharpmane.
- New files: exit the game fully and restart.

## 1.6.0 (2026-11-15)
- Replies for the classes and races these people would really react to (warriors, hunters, rogues, mages, warlocks, druids, shamans, paladins; every race of the faction, and the Skyborne), each leading somewhere.

## 1.5.0 (2026-11-15)
- Every person here writes a first impression in your diary after you first talk (the journal's People page shows it too).

## 1.4.0 (2026-11-15)
- Persuade, Intimidate and Deceive checks on the major people here, each with its own success and failure; lines and replies that depend on how warmly they regard you (disposition); a lead-in for "What do you know?".

## 1.3.0 (2026-11-15)
- Alignment now comes only from statements, never questions, and every reply that shifts alignment has an opposing one beside it. Taking one stance with someone closes the others for good.

## 1.2.1 (unreleased)
- Voice pass: Camp Narache, Bloodhoof Village and Camp Gev'rek now talk in whole sentences instead of clipped fragments, slow and deliberate the tauren way (Hawkwind's resolve, Baine's diplomacy, Zarlman's calm, Mull's worry, Ahab's fretting over Kyle, Ayessa's steadiness). Same lines, same facts, same conditions.

## 1.2.0 (unreleased)
- Neighbours remark on each other: Kauth on Mull, Harken on Maur.

## 1.1.0 (unreleased)
- Depth pass: repeat visits now bring personal lines (habits, worries, opinions of the neighbours), night-time lines, and a question or two about the person themselves, not only their quests.
- Bloodhoof: Baine on how the tauren came to Mulgore, Zarlman, Harken, Maur's name, Mull, Ahab and Kyle, Kauth's stew, Kaga. The Venture Company topic.

## 1.0.0 (first release, unreleased)
- Camp Narache: Chief Hawkwind and Grull Hawkwind. The camp's braves.
- Bloodhoof Village: Baine Bloodhoof, Zarlman Two-Moons, Harken Windtotem, Maur Raincaller, Mull Thunderhorn, Ahab Wheathoof (back in Forever, still missing his dog) and Innkeeper Kauth. The village's braves.
- Camp Gev'rek: Ayessa Dawnsinger of the Windshapers (Skyborne facts from the lore brief only).
