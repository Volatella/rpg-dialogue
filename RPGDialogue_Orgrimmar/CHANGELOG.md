# RPG Dialogue: Orgrimmar (pack changelog)

The pack's own version is `version` in `pack.lua`; bump both together.

## 1.60.0 (2026-12-19): Words in Their Own Mouths
- NPC answers no longer echo the player's question in one stock shape.

## 1.59.0 (2026-12-19): Hearthside Manners
- More stock openers speak in each NPC's own voice.

## 1.58.0 (2026-12-18): Who Goes There
- NPC introductions and sizing-ups open in each speaker's own voice.

## 1.57.0 (2026-12-18): Telling Tongues
- NPCs give their own reasons instead of stock 'Someone has to...' justifications.

## 1.56.0 (2026-12-18): Plain Speech
- Replies and greetings open in each NPC's own voice instead of stock phrases.

## 1.55.0 (2026-12-18): Many Mouths
- Class lines open in each NPC's own voice instead of 'A <class>.'

## 1.54.0 (2026-12-18): Words Taken to Heart
- Stances get a lead-in reply so the NPC answers what you said.

## 1.53.0 (2026-12-17): Answers That Fit
- Plain remarks now get a reply of their own instead of a neighbouring question's answer.

## 1.52.0 (2026-12-17): Every Tongue Its Own
- Lines that leaned on someone else's opinion rewritten in each NPC's own words.

## 1.51.0 (2026-12-17): Small Hours
- New branches for quieter NPCs.

## 1.50.0 (2026-12-17): Tales by the Fire
- New branches for quieter NPCs.

## 1.49.0 (2026-12-17): Voices Under the Ruins
- New branches for Orgrimmar's trainers and vendors.

## 1.48.0 (2026-12-01): Small Lives, Long Roads
- New branches for quest NPCs.

## 1.47.0 (2026-11-30): Old Names, New Tales
- Back replies that named the speaker are whole sentences now.
- New branches for major NPCs.

## 1.46.0 (2026-11-30): Something Else to Say
- Back replies are whole sentences now; reply paging and warm/cold greetings for quest and service NPCs.

## 1.45.0 (2026-11-30): Promises Kept
- Deeper conversations, fixes to small dialogue errors, and replies that no longer contradict quests you've finished. See the main changelog.

## 1.44.0 (2026-11-27): Every Voice Its Own
Deeper conversations: new branches for the NPCs with the fewest, shopkeepers' and trainers' disposition lines written for each person, and repeated lines rewritten in each speaker's own voice. No new files in this pack.

## 1.43.0 (2026-11-27): Word Gets Around
Disposition greetings for shopkeepers, trainers and other service folk; reputation and holiday lines where they fit. No new files in this pack.

## 1.42.1 (2026-11-25): Mending the Seams
- Bug pass: lines and replies that never showed (wrong condition keys or values, unremembered "heard" lines, duplicate line ids, NPCs sharing one key) fixed; stance replies phrased as statements.

## 1.42.0 (2026-11-25): Friends, Foes and Fools
- Major characters answer the new friendly topics and grievances in their own voice.

## 1.41.0 (2026-11-24): Fewer Words, Same Voice
- NPC speeches over 60 words were trimmed so they fit the dialogue box; nothing they say was lost.

## 1.40.0 (2026-11-24): Old Grudges
- Major NPCs answer for a grudge you hold against them (or they against you), and let things slip when angry.
- Overlong speeches tightened.
- Frezza and Snurk Bucksquick removed here; they live in the Durotar pack, where the zeppelin tower stands.

## 1.39.0 (2026-11-23): The Overlooked
- Characters who had no conversation now have one (core 0.105.0).

## 1.38.0 (2026-11-23)
- 21 quest and service characters deepened.

## 1.37.0 (2026-11-23)
- Lore fixes; NPCs that had no dialogue now talk (new file npcs/unwritten.lua: full game restart).

## 1.36.1 (2026-11-23): Ghosts Set Right
- Lore fix: A Lich King line no longer reads as if he were dead.

## 1.36.0 (2026-11-23): Truths from the Old Books
- Lore fixes and deeper quest-givers (core 0.101.0).

## 1.35.0 (2026-11-20)
- Cenarion Emissary Blackhoof talks about Cenarion Hold and Malfurion with druids of 50 and up.

## 1.34.0 (2026-11-19)
- Mage patch: mage trainers, portal trainers and wizards here have mage-only branches and more depth; clipped lines rewritten; doubled NPCs removed where found.

## 1.33.0 (2026-11-19)
- Human patch: human players get their own branches with human NPCs, and other races here say what they think of humans (some can be talked round with Persuade).

## 1.32.0 (2026-11-19)
- Ormak Grimshot, Sian'dur, Xor'juul and Xao'tsu deepened along the hunter's road.

## 1.31.0 (2026-11-19)
- Warrior trainers Grezz Ragefist, Sorek and Zel'mak deepened. Fixed a load error in the trainers file.

## 1.30.0 (2026-11-19)
- Warlocks: NPCs react to the demon at your side, your Demon Armor, soul shards, soulstones and Fel Taint. Where warlockry is banned, warlocks speak in hints and people sense rather than name it; some NPCs openly dislike warlocks. Warlock trainers and quest-givers rewritten and deepened.

## 1.29.0 (2026-11-18)
- 29 more named NPCs have conversations: class and craft trainers, the banker Soran, Auctioneers Wabang and Grimful, and the Drag's shopkeepers. New file: restart the game fully.

## 1.28.0 (2026-11-18)
- More named NPCs the earlier passes missed now have conversations, and thin ones have more to say. New files: restart the game fully.
- Major NPCs answer Admire, Taunt and Intimidate in their own voice, and turn you down in their own words when they won't talk.

## 1.27.0 (2026-11-18)
- Thin NPCs deepened with more to say, and NPCs that were missed added.
- Journal: the note about each person is one short sentence (12 words or fewer) and shows on the People page only, not in the diary.

## 1.26.0 (2026-11-18)
- "Where is...?" directions for Orgrimmar (`directions.lua`, new file: restart the game fully).
- Thrall, Eitrigg and Galthuk have polite and blunt versions of your replies, and react to your tone. Thrall's lines have narration.

## 1.25.0 (2026-11-18)
- New NPCs from the Classic-era roster (`npcs/more_folk.lua`). New files: restart the game fully.
- NPCs notice what you have done: quests for their neighbours, notable kills, your deaths, rank and reputation.
- Writing pass: stance replies end on something concrete, fewer echoes and stock phrases.
- Druid greetings that assume a night elf or tauren no longer fire for other druid races.

## 1.24.0 (2026-11-18)
- Writing pass: repeated phrases cut and replaced with concrete detail.
- Clarity pass: answers answer the question, names are introduced, quest lines stand alone, fewer contradictions.
- Some NPCs of the opposite sex flirt with you, and remember how you answered (needs core 0.83.0).
- NPCs who had only a few lines now have full conversations.
- NPCs answer each stance reply before the talk moves on.

## 1.23.0 (2026-11-17)
- Named NPCs answer many more "Ask about" topics (3 to 6 each, more for leaders), mostly the new world topics added in World 1.36.0.
- Stories (0.80.0): Vol'jin decides how the Echo Isles Story ends, and greets you by that ending.
- Prejudices (0.80.0): Overlord Runthak (the Forsaken) and Kardris Dreamseeker (orc warlocks). They let it show, you can push back or win them round, and it fades as they warm to you. No new files: a /reload is enough.
- New: Galthuk, weapons merchant, calls the Forsaken "the corpses Thrall let in the door" and sneers at troll voodoo. Forsaken and trolls get their own conversations; a [Persuade] finds the brother he buried in Lordaeron.
- New file: needs a full game restart, not /reload.
- People here notice your other characters: kin, look-alikes, faces they remember (needs core 0.80.0).
- New Forever-only characters (new files: full game restart): Thatog, An'drak, Gruga Bloodblade, Mon'ye, the Valley of Wisdom children (Migi, Mogra, Puk) and the Skyborne Windshapers in Grommash Hold and the Cleft (Corswyn Aseril, Aeigelyges, Yiyo Nightwalker).
- New people to talk to: Craven Drok, Keldran, Therzok, Jes'rimon, Zilzibin Drumlore, Orokk Omosh, Gan'rul Bloodeye, Cazul, Zankaja.
- New files: restart the game fully (a /reload won't load them).
- Origin nods (core 0.81.0): people here now notice the newer backgrounds from 0.70.0.

## 1.22.0 (2026-11-17)
- 24 new people: Brakgul Deathbringer, Kildar, Shenthul, Dran Droffers, and the trainers and merchants of the Valley of Honor, the Cleft of Shadow, the Drag and the Valleys of Spirits and Wisdom. New files: restart the game fully (a /reload won't load them).
- Thrall asks what you make of the Apothecarium's new plague, and remembers your answer.

## 1.21.0 (2026-11-17)
- Goblins talk like goblins: a voice pass on this pack's goblin speakers (see the main changelog for 0.76.0).

## 1.20.1 (2026-11-17)
- Small fixes; missing characters added to the file list where needed.

## 1.20.0 (2026-11-17)
- New people to talk to: Belgrom Rockmaul, Eitrigg, Rashona Straglash, Zor Lonetree. New files: restart the game fully (a /reload won't load them).
- Writing pass: stock phrases ("Fair enough", "I won't pretend", "truly", neat little morals) rewritten in each speaker's own voice, and more grit and humour in the everyday lines.

## 1.19.0 (2026-11-17)
- Thrall has a great deal more to say: the Horde's peoples, his past from Durnholde to Hyjal, what he asks of you, and two new hard questions.
- People here now and then recognise where you come from (your origin) and react to it.

## 1.18.0 (2026-11-17)
- The town's leading people greet you differently when you come back after a fortnight or more, notice how far you've come since they last saw you, and have heard what you did with their neighbours. Needs RPG Dialogue 0.67.0.

## 1.17.0 (2026-11-17)
- Some people here notice who you travel with: a greeting about your companions, a reply to bring them up, and a conversation with stances to take. Needs RPG Dialogue 0.59.0.

## 1.16.0 (2026-11-17)
- People with a stake in a nearby dungeon or raid react once you've cleared it: a greeting, a reply to bring it up, and a conversation about what it means to them, with stances to take. Needs RPG Dialogue 0.58.0.

## 1.15.0 (2026-11-17)
- Every class this place could plausibly meet now gets a greeting and its own conversation, including this server's Forsaken paladins and dwarf shamans where they'd be welcome. Some people here also notice when you've been thinning out the local trouble.

## 1.14.0 (2026-11-17)
- Druids are noticed: 11 people greet a druid as one, with a question to ask and something to argue about. No new files. Needs RPG Dialogue 0.53.0.

## 1.13.0 (2026-11-17)
- Troll and Forsaken priests are noticed: 20 people greet a Horde priest as one, with a question to ask and something to argue about. No new files. Needs RPG Dialogue 0.52.0.

## 1.12.0 (2026-11-17)
- Warriors and hunters are noticed: about 35 new warrior and hunter conversations; people greet a warrior or hunter as one, with a question to ask and something to argue about, and hunters with a beast at their side hear it named. No new files. Needs RPG Dialogue 0.50.0.

## 1.11.0 (2026-11-16)
- Horde rogues, mages and warlocks get their own conversation with 19 people in Orgrimmar, Thrall and Vol'jin included.

## 1.10.0 (2026-11-16)
- Horde shaman get their own conversation with 16 people across Orgrimmar, from Gryshka's inn to the trainers.

## 1.9.0 (2026-11-16)
- Druids are noticed: nine people, Thrall and Vol'jin among them (tauren druids) greet a druid as one and have something to ask and argue about.

## 1.8.0 (2026-11-16)
- New people with no quests, who had nothing to say until now: Karus, Auctioneer Thathung, Doras, Urtrun Clanbringer, Overlord Runthak, Ogunaro Wolfrunner, Lumak, Makaru, Saru Steelfury, Nogg, Xon'cha.
- New files: exit the game fully and restart.

## 1.7.0 (2026-11-16)
- New people: Grezz Ragefist, Ormak Grimshot, Kardris Dreamseeker and Zevrost.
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
- Voice pass: Grommash Hold, the Cleft of Shadow and the Broken Tusk now talk in whole sentences instead of clipped fragments, each in their own voice (Thrall calm and honourable, Vol'jin's dropped verbs, Neeru's silk, Gryshka flustered about Zargh, Gamon's gentle resignation). Same lines, same facts, same conditions.

## 1.2.0 (unreleased)
- Depth pass: repeat visits bring personal lines (habits, worries, running jokes), and some NPCs get night-time lines. Gryshka after Meats to Orgrimmar, Gamon.

## 1.1.1 (unreleased)
- Thrall knows Gar'Thok at Razor Hill.

## 1.1.0 (2026-11-14)
- Vol'jin, chief of the Darkspear, at the Warchief's side. He knows if you've met Nimboya in Stranglethorn or Master Gadrin in Sen'jin.
- Thrall answers about the Burning Blade and the Echo Isles.

## 1.0.0 (first release, unreleased)
- Thrall, Warchief of the Horde; Neeru Fireblade in the Cleft of Shadow; Innkeeper Gryshka at the Broken Tusk (with news of a butcher at the Crossroads); and Gamon, who has made his peace with being attacked. Orgrimmar's grunts are in the World pack.
