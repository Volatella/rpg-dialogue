# RPG Dialogue: Hillsbrad Foothills (pack changelog)

The pack's own version is `version` in `pack.lua`; bump both together.

## 1.62.0 (2026-12-19): Words in Their Own Mouths
- NPC answers no longer echo the player's question in one stock shape.

## 1.61.0 (2026-12-19): Hearthside Manners
- More stock openers speak in each NPC's own voice.

## 1.60.0 (2026-12-18): Who Goes There
- NPC introductions and sizing-ups open in each speaker's own voice.

## 1.59.0 (2026-12-18): Telling Tongues
- NPCs give their own reasons instead of stock 'Someone has to...' justifications.

## 1.58.0 (2026-12-18): Plain Speech
- Replies and greetings open in each NPC's own voice instead of stock phrases.

## 1.57.0 (2026-12-18): Many Mouths
- Class lines open in each NPC's own voice instead of 'A <class>.'

## 1.56.0 (2026-12-18): Loose Threads
- Gated questions get their own answer instead of hijacking the plain one.

## 1.55.0 (2026-12-18): Words Taken to Heart
- Stances get a lead-in reply so the NPC answers what you said.

## 1.54.0 (2026-12-17): Answers That Fit
- Questions that shared someone else's answer now get one that fits.

## 1.53.0 (2026-12-17): Every Tongue Its Own
- Lines that leaned on someone else's opinion rewritten in each NPC's own words.

## 1.52.0 (2026-12-17): Small Hours
- Many NPCs answer in their own voice instead of the same "Because..." cadence.

## 1.51.0 (2026-12-17): Tales by the Fire
- New branches for quieter NPCs.

## 1.50.0 (2026-12-17): Hearth and Hinterland
- New branches for Burnside, Whitesteed, Darla Harris and Theodore Mont Claire.

## 1.49.0 (2026-12-17): Voices Under the Ruins
- Magistrate Burnside and Clerk Whitesteed.

## 1.48.0 (2026-11-30): Old Names, New Tales
- Back replies that named the speaker are whole sentences now.
- New branches for major NPCs.

## 1.47.0 (2026-11-30): Something Else to Say
- Back replies are whole sentences now; reply paging and warm/cold greetings for quest and service NPCs.

## 1.46.0 (2026-11-30): Promises Kept
- Deeper conversations, fixes to small dialogue errors, and replies that no longer contradict quests you've finished. See the main changelog.

## 1.45.0 (2026-11-27): Every Voice Its Own
Deeper conversations: new branches for the NPCs with the fewest, shopkeepers' and trainers' disposition lines written for each person, and repeated lines rewritten in each speaker's own voice. No new files in this pack.

## 1.44.0 (2026-11-27): Word Gets Around
Disposition greetings for shopkeepers, trainers and other service folk; reputation and holiday lines where they fit. No new files in this pack.

## 1.43.1 (2026-11-25): Mending the Seams
- Bug pass: lines and replies that never showed (wrong condition keys or values, unremembered "heard" lines, duplicate line ids, NPCs sharing one key) fixed; stance replies phrased as statements.

## 1.43.0 (2026-11-25): Friends, Foes and Fools
- Major characters answer the new friendly topics and grievances in their own voice.

## 1.42.0 (2026-11-24): Fewer Words, Same Voice
- NPC speeches over 60 words were trimmed so they fit the dialogue box; nothing they say was lost.

## 1.41.0 (2026-11-24): Old Grudges
- Major NPCs answer for a grudge you hold against them (or they against you), and let things slip when angry.
- Overlong speeches tightened.
- Jekyll Flandring removed here; he stands in Alterac Mountains (Dalaran pack).

## 1.40.0 (2026-11-23): The Overlooked
- Characters who had no conversation now have one (core 0.105.0).

## 1.39.0 (2026-11-23)
- Sergeant Hartman, the Strange Snowman, Voggah Deathgrip and the Hillsbrad tailor deepened.

## 1.38.0 (2026-11-23)
- Lore fixes; NPCs that had no dialogue now talk (new file npcs/unwritten.lua: full game restart).

## 1.37.0 (2026-11-23): Truths from the Old Books
- Lore fixes and deeper quest-givers (core 0.101.0).

## 1.36.0 (2026-11-19)
- Mage patch: mage trainers, portal trainers and wizards here have mage-only branches and more depth; clipped lines rewritten; doubled NPCs removed where found.

## 1.35.0 (2026-11-19)
- Human patch: human players get their own branches with human NPCs, and other races here say what they think of humans (some can be talked round with Persuade).

## 1.34.0 (2026-11-19)
- Some folk here now have a view of the night elves, with their own words for a night elf player.

## 1.33.0 (2026-11-19)
- Warlocks: NPCs react to the demon at your side, your Demon Armor, soul shards, soulstones and Fel Taint. Where warlockry is banned, warlocks speak in hints and people sense rather than name it; some NPCs openly dislike warlocks. Warlock trainers and quest-givers rewritten and deepened.

## 1.32.0 (2026-11-18)
- More named NPCs the earlier passes missed now have conversations, and thin ones have more to say. New files: restart the game fully.
- Major NPCs answer Admire, Taunt and Intimidate in their own voice, and turn you down in their own words when they won't talk.

## 1.31.0 (2026-11-18)
- Thin NPCs deepened with more to say, and NPCs that were missed added.
- Journal: the note about each person is one short sentence (12 words or fewer) and shows on the People page only, not in the diary.

## 1.30.0 (2026-11-18)
- New NPCs from the Classic-era roster (`npcs/more_folk.lua`). New files: restart the game fully.
- NPCs notice what you have done: quests for their neighbours, notable kills, your deaths, rank and reputation.
- Writing pass: stance replies end on something concrete, fewer echoes and stock phrases.
- Druid greetings that assume a night elf or tauren no longer fire for other druid races.

## 1.29.0 (2026-11-18)
- Writing pass: repeated phrases cut and replaced with concrete detail.
- Clarity pass: answers answer the question, names are introduced, quest lines stand alone, fewer contradictions.
- NPCs answer each stance reply before the talk moves on.

## 1.28.0 (2026-11-17)
- Named NPCs answer many more "Ask about" topics (3 to 6 each, more for leaders), mostly the new world topics added in World 1.36.0.
- Prejudices (0.80.0): Raleigh the Devout (warlocks) and High Executor Darthalia (the living Horde). They let it show, you can push back or win them round, and it fades as they warm to you. No new files: a /reload is enough.
- New: Hal McAllister on Southshore's jetty hates the Forsaken (and warlocks), and Christoph Jeffcoat in Tarren Mill, Southshore-born, hates orcs and the town that turned him away. Each can be softened with a [Persuade].
- New file: needs a full game restart, not /reload.
- New people to talk to: Monika Sengutz, Christoph Jeffcoat, Theodore Mont Claire, Ott, Darla Harris, Wesley, Hal McAllister, Neema.
- New files: restart the game fully (a /reload won't load them).
- Origin nods (core 0.81.0): people here now notice the newer backgrounds from 0.70.0.

## 1.27.0 (2026-11-17)
- Goblins talk like goblins: a voice pass on this pack's goblin speakers (see the main changelog for 0.76.0).

## 1.26.1 (2026-11-17)
- Writing pass on the characters added in 0.74.0: stock phrases ("fair enough", "truly", "worth more than") rewritten.

## 1.26.0 (2026-11-17)
- New people to talk to (see the main changelog for 0.74.0). New files: restart the game fully (a /reload won't load them).

## 1.25.0 (2026-11-17)
- New people to talk to: Keeper Bel'varil, Magus Wordeen Voidglare, Melisara. New files: restart the game fully (a /reload won't load them).
- Writing pass: stock phrases ("Fair enough", "I won't pretend", "truly", neat little morals) rewritten in each speaker's own voice, and more grit and humour in the everyday lines.

## 1.24.0 (2026-11-17)
- People here now and then recognise where you come from (your origin) and react to it.

## 1.23.0 (2026-11-17)
- The town's leading people greet you differently when you come back after a fortnight or more, notice how far you've come since they last saw you, and have heard what you did with their neighbours. Needs RPG Dialogue 0.67.0.

## 1.22.1 (2026-11-17)
- Dalaran's dome has opened in Forever: Archmage Ansirem and the Southshore, Tarren Mill and roadside folk now talk about a city rebuilding and slow to open its gates, not one sealed away.

## 1.22.0 (2026-11-17)
- Archmage Ansirem now stands at Dalaran's opened gate, not outside a sealed dome.

## 1.21.0 (2026-11-17)
- Some people here notice who you travel with: a greeting about your companions, a reply to bring them up, and a conversation with stances to take. Needs RPG Dialogue 0.59.0.

## 1.20.0 (2026-11-17)
- People with a stake in a nearby dungeon or raid react once you've cleared it: a greeting, a reply to bring it up, and a conversation about what it means to them, with stances to take. Needs RPG Dialogue 0.58.0.

## 1.19.0 (2026-11-17)
- Every class this place could plausibly meet now gets a greeting and its own conversation, including this server's Forsaken paladins and dwarf shamans where they'd be welcome. Some people here also notice when you've been thinning out the local trouble.

## 1.18.0 (2026-11-17)
- Druid replies for every named person here who had none: a greeting, a question and something to argue about. Night elf and tauren druids are both spoken to where it fits.

## 1.17.0 (2026-11-17)
- Marshal Redpath and Magistrate Maleb are rivals: siding with one cools the other, and each greets you accordingly. No new files. Needs RPG Dialogue 0.55.0.

## 1.16.0 (2026-11-17)
- Warriors and hunters are noticed: 32 people greet a warrior or hunter as one, and have a question to ask and something to argue about; hunters with a beast at their side hear it named. No new files. Needs RPG Dialogue 0.49.0.

## 1.15.0 (2026-11-16)
- Priests and paladins are noticed: 17 people greet an Alliance priest or paladin as one, and have something to ask and argue about.

## 1.14.0 (2026-11-16)
- Horde priests are noticed: 12 people greet a Forsaken or troll priest as one and have something to ask and argue about. Some also gain lines for Horde mages, warlocks or rogues where they had none.

## 1.13.0 (2026-11-16)
- Rogues, mages and warlocks are noticed: named people here greet them as such, with a question to ask and something to argue about. No new files. Needs RPG Dialogue 0.43.0.

## 1.12.0 (2026-11-16)
- Horde shaman get their own conversation with 13 people in Tarren Mill and Alterac, Ravenholdt included.

## 1.11.0 (2026-11-16)
- Druids are noticed: eight people in Southshore, Tarren Mill and Alterac greet a druid as one and have something to ask and argue about.
- Horde hunters with a beast out hear their companion named by the people who already talked hunting.

## 1.10.0 (2026-11-16)
- Horde warriors and hunters get their own question and short conversation with several people here.

## 1.9.0 (2026-11-16)
- New people with no quests, who had nothing to say until now: Lindea Rabonne, Nandar Branson, Micha Yance, Zixil.
- New files: exit the game fully and restart.

## 1.8.0 (2026-11-16)
- New people: Alterac: Lord Jorach Ravenholdt, Archmage Ansirem Runeweaver, Gol'dir; Serge Hinott in Tarren Mill.
- New files: exit the game fully and restart.

## 1.7.0 (2026-11-16)
- Tarren Mill: Krusk, Novice Thaivand, Deathguard Humbert, Deathguard Samsa, Tallow, Zarise and Kayren Soothallow; Innkeeper Shay has much more to say.
- New files: exit the game fully and restart.

## 1.6.0 (2026-11-15)
- Replies for the classes and races these people would really react to (warriors, hunters, rogues, mages, warlocks, druids, shamans, paladins; every race of the faction, and the Skyborne), each leading somewhere.

## 1.5.0 (2026-11-15)
- 8 new people in Southshore: Emissary Jacques, Kundric Zanden, Barkeep Kelly, Phin Odelic, Darren Malvew, Chef Jessen, Merideth Carlson, Donald Rabonne.
- First impressions in your diary. New file: restart the game.

## 1.4.0 (2026-11-15)
- Persuade, Intimidate and Deceive checks on the major people here, each with its own success and failure; lines and replies that depend on how warmly they regard you (disposition); a lead-in for "What do you know?".

## 1.3.0 (2026-11-15)
- Alignment now comes only from statements, never questions, and every reply that shifts alignment has an opposing one beside it. Taking one stance with someone closes the others for good.

## 1.2.0 (unreleased)
- Depth rewrite: every Southshore and Tarren Mill NPC now has a conversation to explore (a hub with branches two or three deep, "what else?" lines, Ask-about takes on their own story and advice). All nine meet the depth standard.
- Marshal Redpath: the boats from Stormwind, Lothar and Khadgar; the Crushridge ogres in Alterac's ruins, the Syndicate in Durnholde's rubble, Tarren Mill across the valley; the town and who lives in it; what he really thinks of Farren. Lordaeron refugees are told there's room; paladins hear what became of Southshore's old knights; priests hear how the town buries its dead now; after the Warmongers he asks how the old city looks.
- Magistrate Maleb: his murdered predecessor, the Syndicate's nobles and their supply list (stolen Southshore uniforms among it), signet rings, the Argus Wake behind them, and Baron Vardus's contract on his life. Replies for rogues and for minor nobles.
- Lieutenant Farren Orinelle: murlocs, naga and promotion, the City Guard and Major Samuelson, a conscience somewhere; soldiers can tell him to get out of his chair, and anyone fresh from Stormwind gets asked about the canal lamps.
- Brewmeister Bilger: the Silver Hand's end, Foggy MacKreel's moonshine debts; paladins, Silver Hand squires, priests and dwarves each get their own conversation.
- Loremaster Dibbs: the Arm of Gri'lek, the ogres as critics, Prospector Stormpike and the Syndicate's ciphers; mages and Lordaeron refugees get their own replies.
- Innkeeper Anderson: the regulars, Farren's usual, the missing horses.
- Tarren Mill: High Executor Darthalia's orders (the farms, then the smith, then Southshore), the Syndicate and Durnholde, Varimathras; Forsaken, orcs, trolls and tauren each get a reply. Apothecary Lydon's Umpi, the new plague, his misery at the fresh air, his reagents for alchemists; tauren, trolls and Forsaken get their own replies. Innkeeper Shay remembers the old town like a map.
- Raleigh the Devout, upstairs at the Southshore inn: the Scarlet Crusade from the inside, Brother Anton's letter and the Monastery (the Scarlet Path throughline).
- Voice pass: every line in the pack, Raleigh's included, now reads as whole sentences in the speaker's own voice (Bilger's hiccups fold into his sentences, Darthalia's chill and Lydon's gloom stay) instead of clipped fragments. Same meanings, facts and line ids.

## 1.1.0 (unreleased)
- Depth pass: repeat visits bring personal lines (habits, worries, running jokes), and some NPCs get night-time lines. Shay, Dibbs, Farren, Maleb, Bilger, Anderson.

## 1.0.0 (first release, unreleased)
- Southshore: Magistrate Henry Maleb, Marshal Redpath (who met Lothar and Khadgar off the boats), Lieutenant Farren Orinelle (who'd rather be anywhere else), Brewmeister Bilger (once of the Silver Hand), Loremaster Dibbs, Innkeeper Anderson. Tarren Mill: High Executor Darthalia, Apothecary Lydon and his frog, Innkeeper Shay.
