# RPG Dialogue: Undercity (pack changelog)

The pack's own version is `version` in `pack.lua`; bump both together.

## 1.56.0 (2026-12-20): A Longer Memory
- Captain Truman's description of Garithos now has its own line ID.

## 1.55.0 (2026-12-19): Words in Their Own Mouths
- NPC answers no longer echo the player's question in one stock shape.

## 1.54.0 (2026-12-19): Hearthside Manners
- More stock openers speak in each NPC's own voice.

## 1.53.0 (2026-12-18): Who Goes There
- NPC introductions and sizing-ups open in each speaker's own voice.

## 1.52.0 (2026-12-18): Telling Tongues
- NPCs give their own reasons instead of stock 'Someone has to...' justifications.

## 1.51.0 (2026-12-18): Plain Speech
- Replies and greetings open in each NPC's own voice instead of stock phrases.

## 1.50.0 (2026-12-18): Many Mouths
- Class lines open in each NPC's own voice instead of 'A <class>.'

## 1.49.0 (2026-12-18): Loose Threads
- Smoothed NPC lines that still answered a different choice.

## 1.48.0 (2026-12-18): Words Taken to Heart
- Stances get a lead-in reply so the NPC answers what you said.

## 1.47.0 (2026-12-17): Answers That Fit
- Questions that shared someone else's answer now get one that fits.

## 1.46.0 (2026-12-17): Every Tongue Its Own
- Lines that leaned on someone else's opinion rewritten in each NPC's own words.

## 1.45.0 (2026-12-17): Small Hours
- New branches for quieter NPCs.

## 1.44.0 (2026-12-17): Hearth and Hinterland
- New branches for quieter NPCs.

## 1.43.0 (2026-12-17): Voices Under the Ruins
- New branches for the Undercity's trainers, priests, vendors and banker.

## 1.42.0 (2026-12-01): Small Lives, Long Roads
- New branches for quest NPCs.

## 1.41.0 (2026-11-30): Old Names, New Tales
- Back replies that named the speaker are whole sentences now.
- New branches for major NPCs.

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

## 1.33.0 (2026-11-23)
- Lore fixes; NPCs that had no dialogue now talk (new file npcs/unwritten.lua: full game restart).

## 1.32.0 (2026-11-23): Truths from the Old Books
- Lore fixes and deeper quest-givers (core 0.101.0).

## 1.31.1 (2026-11-21)
- Fixed a load error (a missing quest reference) that dropped the NPCs after it in one file to generic lines.

## 1.31.0 (2026-11-19)
- Mage patch: mage trainers, portal trainers and wizards here have mage-only branches and more depth; clipped lines rewritten; doubled NPCs removed where found.

## 1.30.0 (2026-11-19)
- Human patch: human players get their own branches with human NPCs, and other races here say what they think of humans (some can be talked round with Persuade).

## 1.29.0 (2026-11-19)
- Some folk here now have a view of the night elves, with their own words for a night elf player.

## 1.28.0 (2026-11-19)
- Warrior trainers Angela Curthas, Christoph Walker and Baltus Fowler deepened.

## 1.27.0 (2026-11-19)
- Warlocks: NPCs react to the demon at your side, your Demon Armor, soul shards, soulstones and Fel Taint. Where warlockry is banned, warlocks speak in hints and people sense rather than name it; some NPCs openly dislike warlocks. Warlock trainers and quest-givers rewritten and deepened.

## 1.26.0 (2026-11-18)
- More named NPCs the earlier passes missed now have conversations, and thin ones have more to say. New files: restart the game fully.
- Major NPCs answer Admire, Taunt and Intimidate in their own voice, and turn you down in their own words when they won't talk.

## 1.25.0 (2026-11-18)
- Thin NPCs deepened with more to say, and NPCs that were missed added.
- Journal: the note about each person is one short sentence (12 words or fewer) and shows on the People page only, not in the diary.

## 1.24.0 (2026-11-18)
- "Where is...?" directions for the Undercity (`directions.lua`, new file: restart the game fully).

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
- Prejudices (0.80.0): Royal Overseer Bauhaus (the living). They let it show, you can push back or win them round, and it fades as they warm to you. No new files: a /reload is enough.
- New: Gordon Wendham, weapon merchant, holds every living thing in contempt, Horde allies included, since his apprentice joined the Scarlets and shot him. Undead players get a warmer welcome; a [Persuade] can crack him.
- New file: needs a full game restart, not /reload.
- People here notice your other characters: kin, look-alikes, faces they remember (needs core 0.80.0).
- New Forever-only characters (new files: full game restart): Fourteen Forever residents: Morbin Lightbane, Tanis Alderwood, Garen Largo, Glix Xizzix, Rugbul Boomfirst (Darkspear Islands), Alyz, Barrelmaker Ishtar, Malus, Angela Ward, Faith Duggins, Rakkamar, Anya Rince, Chadsworth, Zeglo Kruptorr.
- New people to talk to: Chemist Cuely, Chemist Fuely, Parqual Fintallas, Sharlindra, Jorah Annison, Patrick Garrett, Raleigh Andrean, Velora Nitely.
- New files: restart the game fully (a /reload won't load them).
- Origin nods (core 0.81.0): people here now notice the newer backgrounds from 0.70.0.

## 1.20.0 (2026-11-17)
- 24 new people: Carendin Halgar, Jeremiah Payson, Aelthalyste, and the trainers, merchants and banker of every quarter. New files: restart the game fully (a /reload won't load them).

## 1.19.1 (2026-11-17)
- Writing pass on the characters added in 0.74.0: stock phrases ("fair enough", "truly", "worth more than") rewritten.

## 1.19.0 (2026-11-17)
- New people to talk to (see the main changelog for 0.74.0). New files: restart the game fully (a /reload won't load them).

## 1.18.0 (2026-11-17)
- Writing pass: stock phrases ("Fair enough", "I won't pretend", "truly", neat little morals) rewritten in each speaker's own voice, and more grit and humour in the everyday lines.

## 1.17.0 (2026-11-17)
- Lady Sylvanas has a great deal more to say: her kingdom, the Apothecarium, the Scarlet Crusade, her past and the Horde, with a new Persuade.
- People here now and then recognise where you come from (your origin) and react to it.

## 1.16.0 (2026-11-17)
- The town's leading people greet you differently when you come back after a fortnight or more, notice how far you've come since they last saw you, and have heard what you did with their neighbours. Needs RPG Dialogue 0.67.0.

## 1.15.1 (2026-11-17)
- Norman the innkeeper no longer repeats his full greeting when you come back to his questions. Dalaran is now spoken of as rebuilding, not sealed under its dome.

## 1.15.0 (2026-11-17)
- Some people here notice who you travel with: a greeting about your companions, a reply to bring them up, and a conversation with stances to take. Needs RPG Dialogue 0.59.0.

## 1.14.0 (2026-11-17)
- People with a stake in a nearby dungeon or raid react once you've cleared it: a greeting, a reply to bring it up, and a conversation about what it means to them, with stances to take. Needs RPG Dialogue 0.58.0.

## 1.13.0 (2026-11-17)
- Every class this place could plausibly meet now gets a greeting and its own conversation, including this server's Forsaken paladins and dwarf shamans where they'd be welcome. Some people here also notice when you've been thinning out the local trouble.

## 1.12.0 (2026-11-17)
- Troll and Forsaken priests are noticed: 17 people greet a Horde priest as one, with a question to ask and something to argue about. No new files. Needs RPG Dialogue 0.52.0.

## 1.11.0 (2026-11-17)
- Warriors and hunters are noticed: about 28 new warrior and hunter conversations; people greet a warrior or hunter as one, with a question to ask and something to argue about, and hunters with a beast at their side hear it named. No new files. Needs RPG Dialogue 0.50.0.

## 1.10.0 (2026-11-16)
- Horde rogues, mages and warlocks get their own conversation with 17 people in the Undercity, Sylvanas included.

## 1.9.0 (2026-11-16)
- Horde shaman and tauren druids get their own conversations with all 18 named people in the Undercity, Sylvanas included.

## 1.8.0 (2026-11-16)
- Horde hunters with a beast out hear their companion named by the people who already talked hunting.
- Innkeeper Norman now has replies for Horde warriors and hunters.

## 1.7.0 (2026-11-16)
- Horde warriors and hunters get their own question and short conversation with several people here.

## 1.6.0 (2026-11-16)
- New people with no quests, who had nothing to say until now: William Montague, Anya Maulray, Archibald, James Van Brunt, Brom Killian, Lavinia Crowe, Carolyn Ward, Ezekiel Graves, Mary Edras, Armand Cromwell.
- New files: exit the game fully and restart.

## 1.5.0 (2026-11-16)
- New people: Michael Garrett, Anastasia Hartwell and Apothecary Zinge.
- New files: exit the game fully and restart.

## 1.4.0 (2026-11-15)
- Replies for the classes and races these people would really react to (warriors, hunters, rogues, mages, warlocks, druids, shamans, paladins; every race of the faction, and the Skyborne), each leading somewhere.

## 1.3.0 (2026-11-15)
- Every person here writes a first impression in your diary after you first talk (the journal's People page shows it too).

## 1.2.0 (2026-11-15)
- Persuade, Intimidate and Deceive checks on the major people here, each with its own success and failure; lines and replies that depend on how warmly they regard you (disposition); a lead-in for "What do you know?".

## 1.1.1 (unreleased)
- Voice pass: the Royal Quarter, the Apothecarium, the Magic Quarter and Norman's inn now talk in whole sentences instead of clipped fragments, each in their own voice (Sylvanas cold and controlled, Varimathras silky, Faranell gleeful, Bethor grieving, Norman dry). Same lines, same facts, same conditions.

## 1.1.0 (unreleased)
- Depth pass: repeat visits bring personal lines (habits, worries, running jokes), and some NPCs get night-time lines. Norman.

## 1.0.1 (unreleased)
- Sylvanas knows Executor Zygand's work in Tirisfal; Bethor hears Renferrel keeps finding Thule's name in Silverpine.

## 1.0.0 (first release, unreleased)
- Lady Sylvanas Windrunner and Varimathras in the Royal Quarter; Master Apothecary Faranell in the Apothecarium; Bethor Iceshard in the Magic Quarter; Innkeeper Norman. The Undercity's guards are in the World pack.
