# RPG Dialogue: Dustwallow Marsh (pack changelog)

The pack's own version is `version` in `pack.lua`; bump both together.

## 1.57.0 (2026-12-19): Words in Their Own Mouths
- NPC answers no longer echo the player's question in one stock shape.

## 1.56.0 (2026-12-19): Hearthside Manners
- More stock openers speak in each NPC's own voice.

## 1.55.0 (2026-12-18): Who Goes There
- NPC introductions and sizing-ups open in each speaker's own voice.

## 1.54.0 (2026-12-18): Telling Tongues
- NPCs give their own reasons instead of stock 'Someone has to...' justifications.

## 1.53.0 (2026-12-18): Plain Speech
- Replies and greetings open in each NPC's own voice instead of stock phrases.

## 1.52.0 (2026-12-18): Many Mouths
- Class lines open in each NPC's own voice instead of 'A <class>.'

## 1.51.0 (2026-12-18): Loose Threads
- Gated questions get their own answer instead of hijacking the plain one.

## 1.50.0 (2026-12-18): Words Taken to Heart
- Stances get a lead-in reply so the NPC answers what you said.

## 1.49.0 (2026-12-17): Answers That Fit
- Questions that shared someone else's answer now get one that fits.

## 1.48.0 (2026-12-17): Every Tongue Its Own
- Lines that leaned on someone else's opinion rewritten in each NPC's own words.

## 1.47.0 (2026-12-17): Small Hours
- Many NPCs answer in their own voice instead of the same "Because..." cadence.

## 1.46.0 (2026-12-17): Tales by the Fire
- New branches for quieter NPCs.

## 1.45.0 (2026-11-30): Old Names, New Tales
- Back replies that named the speaker are whole sentences now.
- New branches for major NPCs.

## 1.44.0 (2026-11-30): Something Else to Say
- Back replies are whole sentences now; reply paging and warm/cold greetings for quest and service NPCs.

## 1.43.0 (2026-11-30): Promises Kept
- Deeper conversations, fixes to small dialogue errors, and replies that no longer contradict quests you've finished. See the main changelog.

## 1.42.0 (2026-11-27): Every Voice Its Own
Deeper conversations: new branches for the NPCs with the fewest, shopkeepers' and trainers' disposition lines written for each person, and repeated lines rewritten in each speaker's own voice. No new files in this pack.

## 1.41.0 (2026-11-27): Word Gets Around
Disposition greetings for shopkeepers, trainers and other service folk; reputation and holiday lines where they fit. No new files in this pack.

## 1.40.1 (2026-11-25): Mending the Seams
- Bug pass: lines and replies that never showed (wrong condition keys or values, unremembered "heard" lines, duplicate line ids, NPCs sharing one key) fixed; stance replies phrased as statements.

## 1.40.0 (2026-11-25): Friends, Foes and Fools
- Major characters answer the new friendly topics and grievances in their own voice.

## 1.39.0 (2026-11-24): Fewer Words, Same Voice
- NPC speeches over 60 words were trimmed so they fit the dialogue box; nothing they say was lost.

## 1.38.0 (2026-11-24): Old Grudges
- Major NPCs answer for a grudge you hold against them (or they against you), and let things slip when angry.
- Overlong speeches tightened.

## 1.37.0 (2026-11-23): The Overlooked
- Characters who had no conversation now have one (core 0.105.0).

## 1.36.0 (2026-11-23)
- Lore fixes; NPCs that had no dialogue now talk (new file npcs/unwritten.lua: full game restart).

## 1.35.1 (2026-11-20)
- Theramore first aid: the healer's question and reply no longer assume the Light, so they fit druids and shamans.

## 1.35.0 (2026-11-19)
- Mage patch: mage trainers, portal trainers and wizards here have mage-only branches and more depth; clipped lines rewritten; doubled NPCs removed where found.

## 1.34.0 (2026-11-19)
- Human patch: human players get their own branches with human NPCs, and other races here say what they think of humans (some can be talked round with Persuade).

## 1.33.0 (2026-11-19)
- Some folk here now have a view of the night elves, with their own words for a night elf player.

## 1.32.0 (2026-11-19)
- Captain Evencane deepened for warriors; clipped lines rewritten.

## 1.31.0 (2026-11-19)
- Warlocks: NPCs react to the demon at your side, your Demon Armor, soul shards, soulstones and Fel Taint. Where warlockry is banned, warlocks speak in hints and people sense rather than name it; some NPCs openly dislike warlocks. Warlock trainers and quest-givers rewritten and deepened.

## 1.30.0 (2026-11-18)
- More named NPCs the earlier passes missed now have conversations, and thin ones have more to say. New files: restart the game fully.
- Major NPCs answer Admire, Taunt and Intimidate in their own voice, and turn you down in their own words when they won't talk.

## 1.29.0 (2026-11-18)
- Thin NPCs deepened with more to say, and NPCs that were missed added.
- Journal: the note about each person is one short sentence (12 words or fewer) and shows on the People page only, not in the diary.

## 1.28.0 (2026-11-18)
- New NPCs from the Classic-era roster (`npcs/more_folk.lua`). New files: restart the game fully.
- NPCs notice what you have done: quests for their neighbours, notable kills, your deaths, rank and reputation.
- Writing pass: stance replies end on something concrete, fewer echoes and stock phrases.
- Druid greetings that assume a night elf or tauren no longer fire for other druid races.

## 1.27.0 (2026-11-18)
- Writing pass: repeated phrases cut and replaced with concrete detail.
- Clarity pass: answers answer the question, names are introduced, quest lines stand alone, fewer contradictions.
- Some NPCs of the opposite sex flirt with you, and remember how you answered (needs core 0.83.0).
- NPCs who had only a few lines now have full conversations.
- NPCs answer each stance reply before the talk moves on.

## 1.26.0 (2026-11-17)
- Named NPCs answer many more "Ask about" topics (3 to 6 each, more for leaders), mostly the new world topics added in World 1.36.0.
- Prejudices (0.80.0): Nat Pagle (gnomes) and Overlord Mok'Morokk (orcs). They let it show, you can push back or win them round, and it fades as they warm to you. No new files: a /reload is enough.
- New Forever-only characters (new files: full game restart): Doraan.
- New people to talk to: \, Shardi, Commander Samaul, Caz Twosprocket, Torq Ironblast.
- New files: restart the game fully (a /reload won't load them).

## 1.25.1 (2026-11-17)
- Fix: one of Do'gol's replies about the burned inn was a question carrying alignment; it's a statement now.

## 1.25.0 (2026-11-17)
- New people to talk to: Do'gol, Mudcrush Durtfeet, Nat Pagle, Tharg. New files: restart the game fully (a /reload won't load them).
- Writing pass: stock phrases ("Fair enough", "I won't pretend", "truly", neat little morals) rewritten in each speaker's own voice, and more grit and humour in the everyday lines.

## 1.24.0 (2026-11-17)
- Lady Jaina has a great deal more to say: harder questions about Thrall, Bolvar, Magni, Tyrande and Stratholme (a Persuade), and what she wants from you.

## 1.23.0 (2026-11-17)
- The town's leading people greet you differently when you come back after a fortnight or more, notice how far you've come since they last saw you, and have heard what you did with their neighbours. Needs RPG Dialogue 0.67.0.

## 1.22.0 (2026-11-17)
- Some people here notice who you travel with: a greeting about your companions, a reply to bring them up, and a conversation with stances to take. Needs RPG Dialogue 0.59.0.

## 1.21.0 (2026-11-17)
- People with a stake in a nearby dungeon or raid react once you've cleared it: a greeting, a reply to bring it up, and a conversation about what it means to them, with stances to take. Needs RPG Dialogue 0.58.0.

## 1.20.0 (2026-11-17)
- Every class this place could plausibly meet now gets a greeting and its own conversation, including this server's Forsaken paladins and dwarf shamans where they'd be welcome. Some people here also notice when you've been thinning out the local trouble.

## 1.19.0 (2026-11-17)
- Druid replies for every named person here who had none: a greeting, a question and something to argue about. Night elf and tauren druids are both spoken to where it fits.
- Jaina's warm greeting now shows to a traveller she thinks well of (it had been tucked inside another line).

## 1.18.0 (2026-11-17)
- Warriors and hunters are noticed: 18 people greet a warrior or hunter as one, and have a question to ask and something to argue about; hunters with a beast at their side hear it named. No new files. Needs RPG Dialogue 0.49.0.

## 1.17.0 (2026-11-16)
- Priests and paladins are noticed: 8 people greet an Alliance priest or paladin as one, and have something to ask and argue about.

## 1.16.0 (2026-11-16)
- Horde priests are noticed: 5 people greet a Forsaken or troll priest as one and have something to ask and argue about. Some also gain lines for Horde mages, warlocks or rogues where they had none.

## 1.15.0 (2026-11-16)
- Rogues, mages and warlocks are noticed: named people here greet them as such, with a question to ask and something to argue about. No new files. Needs RPG Dialogue 0.43.0.

## 1.14.0 (2026-11-16)
- Horde shaman get their own conversation with 5 people at Brackenwall and in the marsh.

## 1.13.0 (2026-11-16)
- Druids are noticed: nine people in Theramore, Brackenwall and the marsh greet a druid as one and have something to ask and argue about.

## 1.12.0 (2026-11-16)
- New people with no quests, who had nothing to say until now: Charity Mipsy, Hans Weston, Piter Verance.
- New files: exit the game fully and restart.

## 1.11.0 (2026-11-16)
- New people: Tabetha, "Swamp Eye" Jarl, Ogron, Private Hendel, Overlord Mok'Morokk and Draz'Zilb.
- New files: exit the game fully and restart.

## 1.10.0 (2026-11-16)
- Theramore: Baldruc, Morgan Stern and Doctor Gustaf VanHowzen (Triage); Janene and Tesoran on Kul Tiras and Daelin's men.
- New files: exit the game fully and restart.

## 1.9.0 (2026-11-15)
- Replies for the classes and races these people would really react to (warriors, hunters, rogues, mages, warlocks, druids, shamans, paladins; every race of the faction, and the Skyborne), each leading somewhere.

## 1.8.0 (2026-11-15)
- Every person here writes a first impression in your diary after you first talk (the journal's People page shows it too).

## 1.7.0 (2026-11-15)
- Persuade, Intimidate and Deceive checks on the major people here, each with its own success and failure; lines and replies that depend on how warmly they regard you (disposition); a lead-in for "What do you know?".

## 1.6.0 (2026-11-15)
- Alignment now comes only from statements, never questions, and every reply that shifts alignment has an opposing one beside it. Taking one stance with someone closes the others for good.

## 1.5.0 (2026-11-15)
- Depth for Brackenwall Village: Krog and Nazeer Bloodpike, built from the Shady Rest investigation (hoofprints, Paval Reethe's badge, the black shield and Mosarn, Ogron and Reethe's death) and Nazeer's Marg Nighteye chain (the lost report, the severed head, the muckshell and the noble's pendant, Zor Lonetree).
- Replies for who you are: tauren (Krog), rogues (Nazeer); replies after Reethe is silenced and after Marg speaks, and for players who've heard Nazeer or met Kin'weelay.
- New quest lines for Suspicious Hoofprints, Lieutenant Paval Reethe, The Black Shield, Return to Krog, Marg Speaks and Theramore Spies.

## 1.4.0 (unreleased)
- Voice pass: Jaina, Tervosh, Vimes, Tesoran, Janene, Krog, Nazeer and Theramore's guards now talk in whole sentences instead of clipped fragments, each in their own voice; what they say is unchanged.

## 1.3.0 (unreleased)
- For a priest: ask Jaina whether the Light still answers her; sit with James Hyal for Captain Vimes. Jaina notices Shadowform.

## 1.2.0 (unreleased)
- Depth: Jaina (the peace, Lordaeron and the crossing, the city, replies for mages, Lordaeron refugees, Skyborne and anyone who's met Thrall), Tervosh, Vimes (the Hyals, the taverns, orcish, reading the tracks), Tesoran and Janene; everyone answers Their story and A little advice.

## 1.1.0 (unreleased)
- Depth pass: repeat visits bring personal lines (habits, worries, running jokes), and some NPCs get night-time lines. Janene, Tesoran, Tervosh, Nazeer.

## 1.0.0 (first release, unreleased)
- Theramore (Alliance): Lady Jaina Proudmoore, Archmage Tervosh, Captain Garran Vimes, Adjutant Tesoran and Innkeeper Janene. The Theramore Guard.
- Brackenwall Village (Horde): Krog and Nazeer Bloodpike.
