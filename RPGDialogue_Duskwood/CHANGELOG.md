# RPG Dialogue: Duskwood (pack changelog)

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
- Many NPCs answer in their own voice instead of the same "Because..." cadence.

## 1.40.0 (2026-11-30): Old Names, New Tales
- Back replies that named the speaker are whole sentences now.

## 1.39.0 (2026-11-30): Something Else to Say
- Back replies are whole sentences now; reply paging and warm/cold greetings for quest and service NPCs.

## 1.38.0 (2026-11-30): Promises Kept
- Deeper conversations, fixes to small dialogue errors, and replies that no longer contradict quests you've finished. See the main changelog.

## 1.37.0 (2026-11-27): Every Voice Its Own
Deeper conversations: new branches for the NPCs with the fewest, shopkeepers' and trainers' disposition lines written for each person, and repeated lines rewritten in each speaker's own voice. No new files in this pack.

## 1.36.0 (2026-11-27): Word Gets Around
Disposition greetings for shopkeepers, trainers and other service folk; reputation and holiday lines where they fit. No new files in this pack.

## 1.35.1 (2026-11-25): Mending the Seams
- Bug pass: lines and replies that never showed (wrong condition keys or values, unremembered "heard" lines, duplicate line ids, NPCs sharing one key) fixed; stance replies phrased as statements.

## 1.35.0 (2026-11-25): Friends, Foes and Fools
- Major characters answer the new friendly topics and grievances in their own voice.

## 1.34.0 (2026-11-24): Fewer Words, Same Voice
- NPC speeches over 60 words were trimmed so they fit the dialogue box; nothing they say was lost.

## 1.33.0 (2026-11-24): Old Grudges
- Major NPCs answer for a grudge you hold against them (or they against you), and let things slip when angry.
- Overlong speeches tightened.

## 1.32.0 (2026-11-23)
- Deathstalker Zraedus deepened.

## 1.31.0 (2026-11-23)
- Lore fixes; NPCs that had no dialogue now talk (new file npcs/unwritten.lua: full game restart).

## 1.30.1 (2026-11-21)
- Fixed a load error (a missing quest reference) that dropped the NPCs after it in one file to generic lines.

## 1.30.0 (2026-11-19)
- Human patch: human players get their own branches with human NPCs, and other races here say what they think of humans (some can be talked round with Persuade).

## 1.29.0 (2026-11-19)
- Calor's worgen hunts deepened for hunters.

## 1.28.0 (2026-11-19)
- Warlocks: NPCs react to the demon at your side, your Demon Armor, soul shards, soulstones and Fel Taint. Where warlockry is banned, warlocks speak in hints and people sense rather than name it; some NPCs openly dislike warlocks. Warlock trainers and quest-givers rewritten and deepened.

## 1.27.0 (2026-11-18)
- More named NPCs the earlier passes missed now have conversations, and thin ones have more to say. New files: restart the game fully.
- Major NPCs answer Admire, Taunt and Intimidate in their own voice, and turn you down in their own words when they won't talk.

## 1.26.0 (2026-11-18)
- Thin NPCs deepened with more to say, and NPCs that were missed added.
- Journal: the note about each person is one short sentence (12 words or fewer) and shows on the People page only, not in the diary.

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
- Prejudices (0.80.0): Commander Althea Ebonlocke (rogues). They let it show, you can push back or win them round, and it fades as they warm to you. No new files: a /reload is enough.
- New people to talk to: Town Crier, Finbus Geargrind, Malissa, Blind Mary, Watcher Dodds.
- New files: restart the game fully (a /reload won't load them).
- Origin nods (core 0.81.0): people here now notice the newer backgrounds from 0.70.0.

## 1.22.0 (2026-11-17)
- Goblins talk like goblins: a voice pass on this pack's goblin speakers (see the main changelog for 0.76.0).

## 1.21.0 (2026-11-17)
- New people to talk to (see the main changelog for 0.74.0). New files: restart the game fully (a /reload won't load them).

## 1.20.0 (2026-11-17)
- New people to talk to: Role Dreuger, Watcher Backus, Watcher Ladimore. New files: restart the game fully (a /reload won't load them).
- Writing pass: stock phrases ("Fair enough", "I won't pretend", "truly", neat little morals) rewritten in each speaker's own voice, and more grit and humour in the everyday lines.

## 1.19.0 (2026-11-17)
- The town's leading people greet you differently when you come back after a fortnight or more, notice how far you've come since they last saw you, and have heard what you did with their neighbours. Needs RPG Dialogue 0.67.0.

## 1.18.0 (2026-11-17)
- People with a stake in a nearby dungeon or raid react once you've cleared it: a greeting, a reply to bring it up, and a conversation about what it means to them, with stances to take. Needs RPG Dialogue 0.58.0.

## 1.17.0 (2026-11-17)
- Every class this place could plausibly meet now gets a greeting and its own conversation, including this server's Forsaken paladins and dwarf shamans where they'd be welcome. Some people here also notice when you've been thinning out the local trouble.

## 1.16.0 (2026-11-17)
- Lord Ello and Commander Althea are rivals: siding with one cools the other, and each greets you accordingly. No new files. Needs RPG Dialogue 0.55.0.

## 1.15.0 (2026-11-17)
- Druids are noticed: 24 people greet a druid as one, with a question to ask and something to argue about. No new files. Needs RPG Dialogue 0.53.0.

## 1.14.0 (2026-11-17)
- Priests and paladins are noticed: 29 people greet an Alliance priest or a paladin as one, with a question to ask and something to argue about. No new files. Needs RPG Dialogue 0.51.0.

## 1.13.0 (2026-11-17)
- Warriors and hunters are noticed: about 58 new warrior and hunter conversations; people greet a warrior or hunter as one, with a question to ask and something to argue about, and hunters with a beast at their side hear it named. No new files. Needs RPG Dialogue 0.50.0.

## 1.12.0 (2026-11-16)
- Rogues, mages and warlocks get their own conversation with 28 people in Darkshire and the woods.

## 1.11.0 (2026-11-16)
- Druids get their own greeting, question and short conversation with several people here.

## 1.10.0 (2026-11-16)
- New people with no quests, who had nothing to say until now: Mabel Solaj, Gunder Thornbush, Morg Gnarltree, Matt Johnson, Danielle Zipstitch, Sheri Zipstitch, Hogan Ference, Kzixx.
- New files: exit the game fully and restart.

## 1.9.0 (2026-11-16)
- New people: Felicia Maline and Gavin Gnarltree in Darkshire.
- New files: exit the game fully and restart.

## 1.8.0 (2026-11-15)
- Replies for the classes and races these people would really react to (warriors, hunters, rogues, mages, warlocks, druids, shamans, paladins; every race of the faction, and the Skyborne), each leading somewhere.

## 1.7.0 (2026-11-15)
- 7 new people in Darkshire: Elaine Carevin, Watchmaster Sorigal, Barkeep Hann, Alyssa Eva, Herble Baubbletump, Farrin Daris, Steven Black.
- First impressions in your diary. New file: restart the game.

## 1.6.0 (2026-11-15)
- Persuade, Intimidate and Deceive checks on the major people here, each with its own success and failure; lines and replies that depend on how warmly they regard you (disposition); a lead-in for "What do you know?".

## 1.5.0 (2026-11-15)
- Alignment now comes only from statements, never questions, and every reply that shifts alignment has an opposing one beside it. Taking one stance with someone closes the others for good.

## 1.4.0 (2026-11-15)
- Madame Eva's cards react to what the spirit healer told you: another hand in your file, the lantern lit, the door past the mist.

## 1.3.0 (unreleased)
- Voice: every line in the pack, the Night Watch included, now speaks in whole sentences instead of clipped fragments. Jitters still stammers and Sven is still curt, but each as one nervous or blunt sentence rather than a string of scraps.
- Depth: every Darkshire and Raven Hill NPC is now a conversation to explore, with several subjects that each go two or three steps deep and come back with "Something else". Ello, Althea and Smitts have the most; Trelayne and Clarise a little more than before.
- For a priest: Ello and the untended graves of Raven Hill, Althea's wounded watchers, a blessing for Smitts' regulars, Eva's question (do the dead answer you?), praying with Jitters for the woman whose name he never knew, Sven ("the Light can have the nights"), Abercrombie refusing rites at his wife's grave, Jonathan's "Glory under the Light", Calor's one-line prayer, Sirra on the priest who sent Morgan Ladimore to the graves.
- Others who get their own replies: paladins and warriors (Ello, Calor), warlocks (Eva, Abercrombie), rogues (Jitters), mages (Sirra), druids (Jonathan), gnomes (Viktori), alchemists, cooks and engineers, minor nobles (Ello, Millstipe), Lordaeron refugees (Sirra), Westfall farmhands (Sven).
- Quests: the Morbent Fel chain (Sven's Revenge, Proving Your Worth, Seeking Wisdom and Bishop Farthing, the lightforge bane), Abercrombie's errands (Ogre Thieves, Supplies from Darkshire, Ghost Hair Thread and Blind Mary), The Shadowy Search Continues, Raven Hill, Morgan Ladimore and Mor'Ladim get new lines while they're under way or once they're done.
- Fixes for Classic: Ello doesn't know Abercrombie and can't read his note; Stitches and the Embalmer's heart now follow Translation to Ello and Bride of the Embalmer (The Embalmer's Revenge is a later quest), for the watchers too; Sven's "it's done" follows the quest Morbent Fel, not Sven's Revenge; Daltry's book line follows The Shadowy Search Continues; Sirra hands over the book on Morgan Ladimore rather than having written it.
- "Ask about": everyone has their own story and advice, and takes on Morbent Fel, the Embalmer, the Dark Riders and Morgan Ladimore where they'd have one.

## 1.2.0 (unreleased)
- Depth pass: repeat visits bring personal lines (habits, worries, running jokes), and some NPCs get night-time lines. Ello, Althea, Daltry, Jitters, Sven, Smitts, Madame Eva.

## 1.1.0 (unreleased)
- Darkshire's other households: Jonathan Carevin and Calor, Sirra Von'Indi the historian, Viktori the stargazer, Chef Grual, Councilman Millstipe, Innkeeper Trelayne and Clarise Gnarltree.
- Sirra recognises Abercrombie's note; Thelwater in Stormwind hears about Millstipe's prisoner.

## 1.0.1 (unreleased)
- Smitts, Eva, Althea, Ello, Abercrombie and Jitters react to Skyborne visitors.

## 1.0.0 (first release, unreleased)
- Darkshire: Lord Ello Ebonlocke, Commander Althea Ebonlocke, Tavernkeep Smitts, Madame Eva and Clerk Daltry. Raven Hill and beyond: Jitters, Sven Yorgen and Abercrombie (who is much nicer than he ought to be). Each with a voice bible.
- Night Watch pool; Darkshire's inn talk; the Stalvan throughline from the Scarlet Raven to Goldshire and Eastvale.
