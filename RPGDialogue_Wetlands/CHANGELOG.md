# RPG Dialogue: Wetlands (pack changelog)

The pack's own version is `version` in `pack.lua`; bump both together.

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

## 1.42.0 (2026-12-17): Hearth and Hinterland
- New branches for quieter NPCs.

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

## 1.35.0 (2026-11-24): Fewer Words, Same Voice
- NPC speeches over 60 words were trimmed so they fit the dialogue box; nothing they say was lost.

## 1.34.0 (2026-11-24): Old Grudges
- Major NPCs answer for a grudge you hold against them (or they against you), and let things slip when angry.
- Overlong speeches tightened.

## 1.33.0 (2026-11-24): Letters from Afar
- Sylessa Duskwhisper gets her own dialogue.

## 1.32.0 (2026-11-23): The Overlooked
- Characters who had no conversation now have one (core 0.105.0).

## 1.31.0 (2026-11-23)
- Lore fixes; NPCs that had no dialogue now talk (new file npcs/unwritten.lua: full game restart).

## 1.30.0 (2026-11-23): Truths from the Old Books
- Lore fixes and deeper quest-givers (core 0.101.0).

## 1.29.0 (2026-11-19)
- Human patch: human players get their own branches with human NPCs, and other races here say what they think of humans (some can be talked round with Persuade).

## 1.28.0 (2026-11-19)
- Some folk here now have a view of the night elves, with their own words for a night elf player.

## 1.27.0 (2026-11-19)
- Seven Wetlands dwarves deepened (Longbraid, Flagongut, Helbrek...); five doubled NPCs removed.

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
- NPCs answer each stance reply before the talk moves on.

## 1.21.0 (2026-11-17)
- Named NPCs answer many more "Ask about" topics (3 to 6 each, more for leaders), mostly the new world topics added in World 1.36.0.
- Prejudices (0.80.0): Rethiel the Greenwarden (dwarves). They let it show, you can push back or win them round, and it fades as they warm to you. No new files: a /reload is enough.
- New Forever-only characters (new files: full game restart): Agriel Firebrew, Ardin Grassman, and the Horde's Deathstalker Agent.
- New people to talk to: Tapoke \, Fremal Doohickey, Telurinon Moonshadow, Bethaine Flinthammer, Stuart Fleming, Brahnmar.
- New files: restart the game fully (a /reload won't load them).

## 1.20.0 (2026-11-17)
- New story "The broken Span": tell Rhag Garmason what King Magni said about Dun Modr; Mikhail reacts to "The missing diplomat".

## 1.19.0 (2026-11-17)
- New people to talk to: James Halloran, Merrin Rockweaver, Rethiel the Greenwarden, Rhag Garmason. New files: restart the game fully (a /reload won't load them).
- Writing pass: stock phrases ("Fair enough", "I won't pretend", "truly", neat little morals) rewritten in each speaker's own voice, and more grit and humour in the everyday lines.

## 1.18.0 (2026-11-17)
- People here now and then recognise where you come from (your origin) and react to it.

## 1.17.0 (2026-11-17)
- The town's leading people greet you differently when you come back after a fortnight or more, notice how far you've come since they last saw you, and have heard what you did with their neighbours. Needs RPG Dialogue 0.67.0.

## 1.16.0 (2026-11-17)
- Some people here notice who you travel with: a greeting about your companions, a reply to bring them up, and a conversation with stances to take. Needs RPG Dialogue 0.59.0.

## 1.15.0 (2026-11-17)
- People with a stake in a nearby dungeon or raid react once you've cleared it: a greeting, a reply to bring it up, and a conversation about what it means to them, with stances to take. Needs RPG Dialogue 0.58.0.

## 1.14.0 (2026-11-17)
- Every class this place could plausibly meet now gets a greeting and its own conversation, including this server's Forsaken paladins and dwarf shamans where they'd be welcome. Some people here also notice when you've been thinning out the local trouble.

## 1.13.0 (2026-11-17)
- Druids are noticed: 17 people greet a druid as one, with a question to ask and something to argue about. No new files. Needs RPG Dialogue 0.53.0.

## 1.12.0 (2026-11-17)
- Priests and paladins are noticed: all 24 people greet an Alliance priest or a paladin as one, with a question to ask and something to argue about. No new files. Needs RPG Dialogue 0.51.0.

## 1.11.0 (2026-11-17)
- Warriors and hunters are noticed: about 43 new warrior and hunter conversations; people greet a warrior or hunter as one, with a question to ask and something to argue about, and hunters with a beast at their side hear it named. No new files. Needs RPG Dialogue 0.50.0.

## 1.10.0 (2026-11-16)
- Rogues, mages and warlocks get their own conversation with 18 people in Menethil Harbor and the marsh roads.

## 1.9.0 (2026-11-16)
- Druids get their own greeting, question and short conversation with several people here.

## 1.8.0 (2026-11-16)
- New people with no quests, who had nothing to say until now: Shellei Brondir, Murndan Derth, Neal Allen, Samor Festivus.
- New files: exit the game fully and restart.

## 1.7.0 (2026-11-16)
- New people: Longbraid the Grim, Motley Garmason, Ormer Ironbraid and Prospector Whelgar.
- New files: exit the game fully and restart.

## 1.6.0 (2026-11-15)
- Replies for the classes and races these people would really react to (warriors, hunters, rogues, mages, warlocks, druids, shamans, paladins; every race of the faction, and the Skyborne), each leading somewhere.

## 1.5.0 (2026-11-15)
- 8 new people in Menethil Harbor: Valstag Ironjaw, Tarrel Rockweaver, Vincent Hyal, Red Jack Flint, Sida, Harold Riggs, Camerick Jongleur, Unger Statforth.
- First impressions in your diary. New file: restart the game.

## 1.4.0 (2026-11-15)
- Persuade, Intimidate and Deceive checks on the major people here, each with its own success and failure; lines and replies that depend on how warmly they regard you (disposition); a lead-in for "What do you know?".

## 1.3.0 (2026-11-15)
- Alignment now comes only from statements, never questions, and every reply that shifts alignment has an opposing one beside it. Taking one stance with someone closes the others for good.

## 1.2.0 (unreleased)
- Depth rewrite: every Menethil NPC now has a conversation to explore (a hub with branches two or three deep, "what else?" lines, Ask-about takes on their own story and advice). All eight meet the depth standard.
- Captain Stoutfist: the Dragonmaw and Nek'rosh's grudge against the red dragons, Grim Batol behind its dragonkin, the harbour as the Alliance's back door and the king's name on the gate, the Dark Irons in the north, the night watch. Replies for dwarves (Ironforge's frontier), gnomes (the catapults), priests (the wounded and the dead), Lordaeron refugees (Terenas's name), and after Nek'rosh falls; the statuette goes straight to Fordragon (Forever's A Friend of the Family).
- First Mate Fitzsimmons: his dreams, the two wrecks and Captain Halyndor's strongbox, the Greenwarden (leave your purse with him), a flagon of mead; a toast if you've been drinking, a prayer if you're a priest, and what he hears after the Eye is cleansed.
- Glorin Steelbrow: the Third Fleet and the Flying Osprey's lightforge iron (for Bishop Farthing's errand, and Grimand Elmore in Stormwind), what an Eye of Paleth is and why he can't clean it, Fitzsimmons and the mead; he asks a priest where they trained.
- Harlo Barnaby: the Thandol Span ambush, Longbraid's horn, the wound; a priest can pray over it, a dwarf can promise Ironforge will hear, and news that Longbraid lives (or that Balgaras is dead) lands.
- Karl Boran: the Bluegill raid on the Blind Princess and the statuette of a young King Terenas (a Lordaeron refugee answers differently), the boats and the marines on payday, night elves off the Auberdine boat.
- Innkeeper Helbrek, Archaeologist Flagongut (the Stone of Relu in a raptor, the conference that laughed; League apprentices and night elves get their own replies) and Mikhail (the room he watches, Samor Festivus upstairs, Elling's errand, a rogue's eye).
- Corrected: the Dragonmaw camp is in the hills (Angerfang), and raptors, not orcs, sit on Whelgar's dig.
- Voice pass: every line in the pack, Menethil's guards included, now reads as whole sentences in the speaker's own voice (a dwarf's burr, a drunk sailor's run-ons, a retired spy's dry asides) instead of clipped fragments. Same meanings, facts and line ids.

## 1.1.0 (unreleased)
- Depth pass: repeat visits bring personal lines (habits, worries, running jokes), and some NPCs get night-time lines. Helbrek.

## 1.0.0 (first release, unreleased)
- Menethil Harbor: Captain Stoutfist and the Dragonmaw, First Mate Fitzsimmons and the drowned Third Fleet, Glorin Steelbrow, Harlo Barnaby (out of Dun Modr with an axe in his back), Karl Boran, Innkeeper Helbrek, Archaeologist Flagongut, and Mikhail behind the bar. Menethil's guards.
