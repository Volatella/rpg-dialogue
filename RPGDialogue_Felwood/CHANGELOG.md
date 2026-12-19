# RPG Dialogue: Felwood (pack changelog)

The pack's own version is `version` in `pack.lua`; bump both together.

## 1.50.0 (2026-12-19): Words in Their Own Mouths
- NPC answers no longer echo the player's question in one stock shape.

## 1.49.0 (2026-12-19): Hearthside Manners
- More stock openers speak in each NPC's own voice.

## 1.48.0 (2026-12-18): Who Goes There
- NPC introductions and sizing-ups open in each speaker's own voice.

## 1.47.0 (2026-12-18): Telling Tongues
- NPCs give their own reasons instead of stock 'Someone has to...' justifications.

## 1.46.0 (2026-12-18): Plain Speech
- Replies and greetings open in each NPC's own voice instead of stock phrases.

## 1.45.0 (2026-12-18): Many Mouths
- Class lines open in each NPC's own voice instead of 'A <class>.'

## 1.44.0 (2026-12-18): Words Taken to Heart
- Stances get a lead-in reply so the NPC answers what you said.

## 1.43.0 (2026-12-17): Answers That Fit
- Questions that shared someone else's answer now get one that fits.

## 1.42.0 (2026-12-17): Every Tongue Its Own
- Lines that leaned on someone else's opinion rewritten in each NPC's own words.

## 1.41.0 (2026-12-17): Small Hours
- New branches for quieter NPCs.

## 1.40.0 (2026-12-17): Tales by the Fire
- New branches for quieter NPCs.

## 1.39.0 (2026-12-17): Hearth and Hinterland
- New branches for quieter NPCs.

## 1.38.0 (2026-12-01): Small Lives, Long Roads
- New branches for quest NPCs.

## 1.37.0 (2026-11-30): Old Names, New Tales
- Back replies that named the speaker are whole sentences now.

## 1.36.0 (2026-11-30): Something Else to Say
- Back replies are whole sentences now; reply paging and warm/cold greetings for quest and service NPCs.

## 1.35.0 (2026-11-30): Promises Kept
- Deeper conversations, fixes to small dialogue errors, and replies that no longer contradict quests you've finished. See the main changelog.

## 1.34.0 (2026-11-27): Every Voice Its Own
Deeper conversations: new branches for the NPCs with the fewest, shopkeepers' and trainers' disposition lines written for each person, and repeated lines rewritten in each speaker's own voice. No new files in this pack.

## 1.33.0 (2026-11-27): Word Gets Around
Disposition greetings for shopkeepers, trainers and other service folk; reputation and holiday lines where they fit. No new files in this pack.

## 1.32.1 (2026-11-25): Mending the Seams
- Bug pass: lines and replies that never showed (wrong condition keys or values, unremembered "heard" lines, duplicate line ids, NPCs sharing one key) fixed; stance replies phrased as statements.

## 1.32.0 (2026-11-25): More to Say
- Thin conversations deepened: more topics, a longer thread, and a reply only some characters get.

## 1.31.0 (2026-11-24): Fewer Words, Same Voice
- NPC speeches over 60 words were trimmed so they fit the dialogue box; nothing they say was lost.

## 1.30.0 (2026-11-23): The Overlooked
- Characters who had no conversation now have one (core 0.105.0).

## 1.29.0 (2026-11-23)
- Lore fixes; NPCs that had no dialogue now talk (new file npcs/unwritten.lua: full game restart).

## 1.28.0 (2026-11-23): Truths from the Old Books
- Lore fixes and deeper quest-givers (core 0.101.0).

## 1.27.2 (2026-11-21)
- Fixed a load error (a missing quest reference) that dropped the NPCs after it in one file to generic lines.

## 1.27.1 (2026-11-20)
- Vartrus, Hastat and Stoma speak more like ancient trees.

## 1.27.0 (2026-11-20)
- Golhine the Hooded and Kelek Skykeeper talk about the Emerald Circle and Felwood's sick bears.

## 1.26.0 (2026-11-19)
- New: Hastat the Ancient and Stoma the Ancient. Vartrus has the Rhok'delar road and a Story ending; doubled NPCs removed.

## 1.25.0 (2026-11-19)
- Warlocks: NPCs react to the demon at your side, your Demon Armor, soul shards, soulstones and Fel Taint. Where warlockry is banned, warlocks speak in hints and people sense rather than name it; some NPCs openly dislike warlocks. Warlock trainers and quest-givers rewritten and deepened.

## 1.24.0 (2026-11-18)
- More named NPCs the earlier passes missed now have conversations, and thin ones have more to say. New files: restart the game fully.

## 1.23.0 (2026-11-18)
- Journal: the note about each person is one short sentence (12 words or fewer) and shows on the People page only, not in the diary.

## 1.22.0 (2026-11-18)
- NPCs notice what you have done: quests for their neighbours, notable kills, your deaths, rank and reputation.
- Writing pass: stance replies end on something concrete, fewer echoes and stock phrases.
- Druid greetings that assume a night elf or tauren no longer fire for other druid races.

## 1.21.0 (2026-11-18)
- Writing pass: repeated phrases cut and replaced with concrete detail.
- Clarity pass: answers answer the question, names are introduced, quest lines stand alone, fewer contradictions.
- NPCs who had only a few lines now have full conversations.
- NPCs answer each stance reply before the talk moves on.

## 1.20.0 (2026-11-17)
- Named NPCs answer many more "Ask about" topics (3 to 6 each, more for leaders), mostly the new world topics added in World 1.36.0.
- Stories (0.80.0): Greta Mosshoof greets you once the Felwood Story ends.
- New people to talk to: Gorn One Eye and Meilosh at Timbermaw Hold, Taronn Redfeather and Malygen at Talonbranch Glade, Lord Banehollow in Jaedenar. Golhine has more to say. New files: restart the game fully (a /reload won't load them).
- Prejudices (0.80.0): Arathandris Silversky (warlocks). They let it show, you can push back or win them round, and it fades as they warm to you. No new files: a /reload is enough.
- New people to talk to: Gorn One Eye, Kernda, Meilosh, Impsy, Malygen, Mylini Frostmoon. New files: restart the game fully (a /reload won't load them).
- New people to talk to: Taronn Redfeather, Kelek Skykeeper, Vartrus the Ancient, Kaerbrus, Malygen, Mylini Frostmoon, Gorn One Eye, Meilosh.
- New files: restart the game fully (a /reload won't load them).
- Origin nods (core 0.81.0): people here now notice the newer backgrounds from 0.70.0.

## 1.19.1 (2026-11-17)
- Small fixes; missing characters added to the file list where needed.

## 1.19.0 (2026-11-17)
- New people to talk to: Arei, Arko'narin, Dreka'Sur, Jessir Moonbow. New files: restart the game fully (a /reload won't load them).
- Writing pass: stock phrases ("Fair enough", "I won't pretend", "truly", neat little morals) rewritten in each speaker's own voice, and more grit and humour in the everyday lines.

## 1.18.0 (2026-11-17)
- The town's leading people greet you differently when you come back after a fortnight or more, notice how far you've come since they last saw you, and have heard what you did with their neighbours. Needs RPG Dialogue 0.67.0.

## 1.17.0 (2026-11-17)
- Some people here notice who you travel with: a greeting about your companions, a reply to bring them up, and a conversation with stances to take. Needs RPG Dialogue 0.59.0.

## 1.16.0 (2026-11-17)
- People with a stake in a nearby dungeon or raid react once you've cleared it: a greeting, a reply to bring it up, and a conversation about what it means to them, with stances to take. Needs RPG Dialogue 0.58.0.

## 1.15.0 (2026-11-17)
- Every class this place could plausibly meet now gets a greeting and its own conversation, including this server's Forsaken paladins and dwarf shamans where they'd be welcome. Some people here also notice when you've been thinning out the local trouble.

## 1.14.0 (2026-11-17)
- Druid replies for every named person here who had none: a greeting, a question and something to argue about. Night elf and tauren druids are both spoken to where it fits.

## 1.13.0 (2026-11-17)
- Warriors and hunters are noticed: 13 people greet a warrior or hunter as one, and have a question to ask and something to argue about; hunters with a beast at their side hear it named. No new files. Needs RPG Dialogue 0.49.0.

## 1.12.0 (2026-11-16)
- Troll and Forsaken priests are greeted as priests by 11 Horde, Timbermaw and Cenarion people in Felwood, who talk about the corruption.

## 1.11.0 (2026-11-16)
- Priests and paladins are noticed: 6 people greet an Alliance priest or paladin as one, and have something to ask and argue about.

## 1.10.0 (2026-11-16)
- Shaman are noticed: 9 people greet a shaman as one and have something to ask and argue about the land's elements.

## 1.9.0 (2026-11-16)
- Rogues, mages and warlocks are noticed: named people here greet them as such, with a question to ask and something to argue about. No new files. Needs RPG Dialogue 0.43.0.

## 1.8.0 (2026-11-16)
- New people with no quests, who had nothing to say until now: Mishellena, Brakkar, Bale.
- New files: exit the game fully and restart.

## 1.7.0 (2026-11-16)
- New people: Grazle and Nafien of the Timbermaw, and Niby the Almighty.
- New files: exit the game fully and restart.

## 1.6.0 (2026-11-15)
- Replies for the classes and races these people would really react to (warriors, hunters, rogues, mages, warlocks, druids, shamans, paladins; every race of the faction, and the Skyborne), each leading somewhere.

## 1.5.0 (2026-11-15)
- Every person here writes a first impression in your diary after you first talk (the journal's People page shows it too).

## 1.4.0 (2026-11-15)
- Persuade, Intimidate and Deceive checks on the major people here, each with its own success and failure; lines and replies that depend on how warmly they regard you (disposition); a lead-in for "What do you know?".

## 1.3.0 (2026-11-15)
- Alignment now comes only from statements, never questions, and every reply that shifts alignment has an opposing one beside it. Taking one stance with someone closes the others for good.

## 1.2.0 (2026-11-15)
- Depth for Bloodvenom Post and Maybess Riverbreeze: Winna Hazzard, Trull Failbane and Maybess, built from their Classic quests (Well of Corruption and Corrupted Sabers, Wild Guardians and Guarding Secrets, Cleansing Felwood and the salves).
- Winna on her kitten, the Constellas moonwell and why she'd use the corruption against the Alliance; Trull on Winterspring's wildkin and what they guard; Maybess on the salve, the Cenarion beacon and why she makes you kill elementals first.
- Replies for who you are: Forsaken, hunters and tauren (Winna), druids (Trull), herbalists, an Alliance player at the sanctuary, and players who've met Winna (Maybess).
- Fixes: Maybess's Cleansing Felwood line (the quest asks for blood amber); Winna's moonwell and saber lines (she corrupts her kitten on purpose, she isn't saving sick cubs); Trull's Guarding Secrets line (Winterspring).

## 1.1.2 (unreleased)
- Voice pass: the Emerald Sanctuary, Bloodvenom Post and Talonbranch Glade now talk in whole sentences instead of clipped fragments. Golhine is still a druid of few words and Winna still cackles, each in a sentence or two rather than a string of scraps.

## 1.1.1 (unreleased)
- Felwood's guards react only to beast shapes, never to a priest's Shadowform.

## 1.1.0 (unreleased)
- Depth: Eridan, Greta, Arathandris and Golhine, with their own story and advice.

## 1.0.0 (first release, unreleased)
- Emerald Sanctuary (both factions): Eridan Bluewind, Greta Mosshoof, Maybess Riverbreeze (Horde), Arathandris Silversky (Alliance).
- Bloodvenom Post (Horde): Winna Hazzard and her kitten, Trull Failbane; the Bloodvenom Post Braves.
- Talonbranch Glade (Alliance): Golhine the Hooded, druid trainer.
